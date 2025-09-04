package org.ruoyi.chat.service.impl;

import com.alibaba.fastjson2.JSONArray;
import com.alibaba.fastjson2.JSONObject;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import okhttp3.*;
import org.ruoyi.common.core.utils.SpringUtils;
import org.ruoyi.common.core.utils.StringUtils;
import org.ruoyi.domain.UserSensitiveRecord;
import org.ruoyi.service.IKimiReviewService;
import org.ruoyi.service.IReviewNotificationService;
import org.ruoyi.service.IUserSensitiveRecordService;
import org.ruoyi.system.service.ISysConfigService;
import org.springframework.scheduling.annotation.Async;
import org.springframework.stereotype.Service;

import java.io.IOException;
import java.util.Date;
import java.util.concurrent.TimeUnit;

/**
 * Kimi AI审核服务实现类
 *
 * @author ageerle
 * @date 2025-09-02
 */
@Service
@RequiredArgsConstructor
@Slf4j
public class KimiReviewServiceImpl implements IKimiReviewService {

    private final ISysConfigService sysConfigService;
    private final IUserSensitiveRecordService userSensitiveRecordService;

    private static final OkHttpClient httpClient = new OkHttpClient.Builder()
            .connectTimeout(30, TimeUnit.SECONDS)
            .readTimeout(60, TimeUnit.SECONDS)
            .writeTimeout(30, TimeUnit.SECONDS)
            .build();

    @Override
    public ReviewResult reviewContent(String content) {
        System.out.println("[KIMI-DEBUG] 开始Kimi审核，内容长度: " + content.length());
        if (StringUtils.isEmpty(content)) {
            System.out.println("[KIMI-DEBUG] 内容为空，直接通过");
            return ReviewResult.approved();
        }

        try {
            // 获取Kimi配置
            String apiKey = sysConfigService.selectConfigByKey("review.kimi.api_key");
            String apiUrl = sysConfigService.selectConfigByKey("review.kimi.api_url");
            String model = sysConfigService.selectConfigByKey("review.kimi.model");
            String systemPrompt = sysConfigService.selectConfigByKey("review.kimi.system_prompt");
            String temperature = sysConfigService.selectConfigByKey("review.kimi.temperature");

            if (StringUtils.isEmpty(apiKey) || StringUtils.isEmpty(apiUrl)) {
                log.error("Kimi审核配置不完整，API密钥或地址为空");
                System.out.println("[KIMI-DEBUG] 配置不完整，API密钥或地址为空，默认通过");
                return ReviewResult.approved(); // 配置错误时默认通过
            }
            
            System.out.println("[KIMI-DEBUG] Kimi配置正常，准备发送请求 - API地址: " + apiUrl + ", 模型: " + model);

            // 构建请求体
            JSONObject requestBody = new JSONObject();
            requestBody.put("model", StringUtils.isNotEmpty(model) ? model : "kimi-k2-0711-preview");
            requestBody.put("temperature", StringUtils.isNotEmpty(temperature) ? Double.parseDouble(temperature) : 0.3);

            JSONArray messages = new JSONArray();
            
            // 系统消息
            if (StringUtils.isNotEmpty(systemPrompt)) {
                JSONObject systemMessage = new JSONObject();
                systemMessage.put("role", "system");
                systemMessage.put("content", systemPrompt);
                messages.add(systemMessage);
            }

            // 用户消息
            JSONObject userMessage = new JSONObject();
            userMessage.put("role", "user");
            userMessage.put("content", "请审核以下内容：\n\n" + content);
            messages.add(userMessage);

            requestBody.put("messages", messages);

            // 构建HTTP请求
            MediaType JSON = MediaType.get("application/json; charset=utf-8");
            RequestBody body = RequestBody.create(requestBody.toJSONString(), JSON);
            
            Request request = new Request.Builder()
                    .url(apiUrl + "/chat/completions")
                    .header("Authorization", "Bearer " + apiKey)
                    .header("Content-Type", "application/json")
                    .post(body)
                    .build();

            // 发送请求
            System.out.println("[KIMI-DEBUG] 发送Kimi API请求...");
            try (Response response = httpClient.newCall(request).execute()) {
                if (!response.isSuccessful()) {
                    log.error("Kimi审核请求失败，HTTP状态码: {}, 响应: {}", response.code(), response.body().string());
                    System.out.println("[KIMI-DEBUG] Kimi请求失败，HTTP状态码: " + response.code() + "，默认通过");
                    return ReviewResult.approved(); // 请求失败时默认通过
                }

                String responseBody = response.body().string();
                log.debug("Kimi审核响应: {}", responseBody);
                System.out.println("[KIMI-DEBUG] Kimi API响应: " + responseBody);

                // 解析响应
                JSONObject responseJson = JSONObject.parseObject(responseBody);
                JSONArray choices = responseJson.getJSONArray("choices");
                
                if (choices == null || choices.isEmpty()) {
                    log.error("Kimi审核响应格式错误，choices为空");
                    return ReviewResult.approved();
                }

                JSONObject firstChoice = choices.getJSONObject(0);
                JSONObject message = firstChoice.getJSONObject("message");
                String reviewResult = message.getString("content");

                if (StringUtils.isEmpty(reviewResult)) {
                    log.error("Kimi审核响应内容为空");
                    return ReviewResult.approved();
                }

                // 解析审核结果
                ReviewResult result = parseReviewResult(reviewResult.trim());
                System.out.println("[KIMI-DEBUG] Kimi审核结果: " + (result.isApproved() ? "通过" : "拒绝 - " + result.getReason()));
                return result;

            }

        } catch (Exception e) {
            log.error("Kimi审核异常: {}", e.getMessage(), e);
            System.out.println("[KIMI-DEBUG] Kimi审核异常: " + e.getMessage() + "，默认通过");
            return ReviewResult.approved(); // 异常时默认通过
        }
    }

    @Override
    @Async
    public void asyncReviewAndNotify(String content, Long userId, Long sessionId, String conversationId, Long recordId) {
        try {
            log.info("开始异步Kimi审核 - userId: {}, recordId: {}", userId, recordId);
            System.out.println("[KIMI-DEBUG] 开始异步Kimi审核 - userId: " + userId + ", recordId: " + recordId);
            
            ReviewResult result = reviewContent(content);
            
            // 更新审核记录
            UserSensitiveRecord record = userSensitiveRecordService.getById(recordId);
            if (record != null) {
                System.out.println("[KIMI-DEBUG] 更新审核记录 - recordId: " + recordId + ", 原状态: " + record.getReviewStatus());
                record.setReviewType(2); // AI审核
                record.setReviewStatus(result.isApproved() ? 2 : 3); // 2=通过, 3=拒绝
                record.setReviewTime(new Date());
                record.setReviewRemark("Kimi AI审核: " + (result.isApproved() ? "通过" : result.getReason()));
                boolean updateSuccess = userSensitiveRecordService.updateById(record);
                System.out.println("[KIMI-DEBUG] 审核记录更新结果: " + (updateSuccess ? "成功" : "失败") + 
                                 ", 新状态: " + record.getReviewStatus() + ", 备注: " + record.getReviewRemark());
            } else {
                System.out.println("[KIMI-DEBUG] 警告：未找到审核记录 - recordId: " + recordId);
            }

            if (!result.isApproved()) {
                // 审核不通过，通过推送服务发送[REFUSE]
                log.warn("Kimi审核拒绝 - userId: {}, reason: {}", userId, result.getReason());
                System.out.println("[KIMI-DEBUG] Kimi审核拒绝，准备发送[REFUSE] - userId: " + userId + ", reason: " + result.getReason());
                
                // 获取推送服务并发送拒绝通知
                try {
                    IReviewNotificationService notificationService = SpringUtils.getBean(IReviewNotificationService.class);
                    notificationService.notifyReviewResult(sessionId, conversationId, false);
                    System.out.println("[KIMI-DEBUG] 成功发送审核拒绝通知 - sessionId: " + sessionId);
                } catch (Exception e) {
                    log.error("发送审核拒绝通知失败 - userId: {}, error: {}", userId, e.getMessage());
                    System.out.println("[KIMI-DEBUG] 发送审核拒绝通知失败: " + e.getMessage());
                }
            } else {
                log.info("Kimi审核通过 - userId: {}", userId);
                System.out.println("[KIMI-DEBUG] Kimi审核通过 - userId: " + userId);
            }
            
        } catch (Exception e) {
            log.error("异步Kimi审核处理异常 - userId: {}, recordId: {}, error: {}", userId, recordId, e.getMessage(), e);
        }
    }

    /**
     * 解析Kimi的审核结果
     */
    private ReviewResult parseReviewResult(String result) {
        if (StringUtils.isEmpty(result)) {
            return ReviewResult.approved();
        }

        String lowerResult = result.toLowerCase();
        
        // 如果包含"通过"，则审核通过
        if (lowerResult.contains("通过") || lowerResult.contains("pass")) {
            return ReviewResult.approved();
        }
        
        // 如果包含"拒绝"，则审核拒绝
        if (lowerResult.contains("拒绝") || lowerResult.contains("reject")) {
            // 提取拒绝原因
            String reason = result;
            if (result.contains("：")) {
                String[] parts = result.split("：", 2);
                if (parts.length > 1) {
                    reason = parts[1].trim();
                }
            } else if (result.contains(":")) {
                String[] parts = result.split(":", 2);
                if (parts.length > 1) {
                    reason = parts[1].trim();
                }
            }
            return ReviewResult.rejected(reason);
        }
        
        // 默认情况下，如果不明确表示通过或拒绝，则默认通过
        log.warn("Kimi审核结果不明确，默认通过: {}", result);
        return ReviewResult.approved();
    }
}