package org.ruoyi.chat.service.impl;

import com.alibaba.fastjson2.JSONObject;
import jakarta.servlet.http.HttpServletRequest;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.ruoyi.common.chat.utils.HSYCheckUtils;
import org.ruoyi.common.chat.utils.SensitiveFilter;
import org.ruoyi.common.core.utils.StringUtils;
import org.ruoyi.domain.dto.FilterResult;
import org.ruoyi.service.IContentFilterService;
import org.ruoyi.service.IKimiReviewService;
import org.ruoyi.service.IUserSensitiveRecordService;
import org.ruoyi.system.service.ISysConfigService;
import org.springframework.stereotype.Service;

/**
 * 内容过滤服务实现类
 *
 * @author ageerle
 * @date 2025-08-30
 */
@Service
@RequiredArgsConstructor
@Slf4j
public class ContentFilterServiceImpl implements IContentFilterService {

    private final IUserSensitiveRecordService userSensitiveRecordService;
    private final ISysConfigService sysConfigService;
    private final IKimiReviewService kimiReviewService;

    @Override
    public FilterResult filterUserContent(String content, Long userId, HttpServletRequest request) {
        return filterUserContentWithSession(content, userId, null, null, request);
    }

    @Override
    public FilterResult filterUserContentWithSession(String content, Long userId, Long sessionId, 
                                                   String conversationId, HttpServletRequest request) {
        if (StringUtils.isEmpty(content) || userId == null) {
            return FilterResult.passed();
        }

        try {
            // 第一步：本地关键词过滤
            String matchedSensitive = SensitiveFilter.check(content.trim());
            if (StringUtils.isNotEmpty(matchedSensitive)) {
                log.warn("本地词库拦截 - userId: {}, conversationId: {}, matchedWord: {}", 
                        userId, conversationId, matchedSensitive);
                
                // 记录到数据库（敏感内容被拦截时，sessionId通常为null，这是正常的）
                userSensitiveRecordService.recordSensitiveContentWithSession(
                    userId, sessionId, conversationId, content, 1, 
                    "本地词库拦截", matchedSensitive, request
                );
                
                return FilterResult.blockedByLocal(matchedSensitive);
            }

            // 第二步：火山云审核
            try {
                JSONObject hsyResult = HSYCheckUtils.toCheckLLMPrompt(content.trim());
                if (hsyResult != null && hsyResult.getBoolean("checked")) {
                    String reason = hsyResult.getString("reason");
                    if (StringUtils.isEmpty(reason)) {
                        reason = "内容违规";
                    }
                    
                    log.warn("火山云拦截 - userId: {}, reason: {}", userId, reason);
                    
                    // 记录到数据库
                    userSensitiveRecordService.recordSensitiveContentWithSession(
                        userId, sessionId, conversationId, content, 2, 
                        "火山云拦截", reason, request
                    );
                    
                    return FilterResult.blockedByCloud(reason);
                }
            } catch (Exception e) {
                log.error("火山云审核调用异常 - userId: {}, error: {}", userId, e.getMessage());
                // 火山云异常时，不影响正常聊天，只记录日志
                // 可以根据业务需求决定是否在此处进行降级处理
            }

            // 通过所有检查
            log.debug("内容过滤通过 - userId: {}", userId);
            return FilterResult.passed();
            
        } catch (Exception e) {
            log.error("内容过滤服务异常 - userId: {}, error: {}", userId, e.getMessage(), e);
            // 异常情况下，为了不影响用户体验，默认通过
            return FilterResult.passed();
        }
    }

    @Override
    public FilterResult filterAIResponse(String content, Long userId, Long sessionId, String conversationId) {
        if (StringUtils.isEmpty(content) || userId == null) {
            return FilterResult.passed();
        }

        try {
            // === 第一层：分块本地敏感词检测 ===
            FilterResult chunkResult = performChunkedLocalFiltering(content, userId, sessionId, conversationId);
            if (chunkResult.isBlocked()) {
                log.info("AI回复被本地分块检测拦截 - userId: {}, 跳过火山云检测", userId);
                return chunkResult;
            }

            // === 第二层：整体本地敏感词检测 ===
            FilterResult overallResult = performOverallLocalFiltering(content, userId, sessionId, conversationId);
            if (overallResult.isBlocked()) {
                log.info("AI回复被本地整体检测拦截 - userId: {}, 跳过火山云检测", userId);
                return overallResult;
            }

            // === 第三层：火山云检测（支持审核模式） ===
            // 只有本地检测通过后才进行火山云检测，节省API调用
            log.debug("本地检测通过，开始火山云检测 - userId: {}", userId);
            FilterResult volcanoResult = performVolcanoFiltering(content, userId, sessionId, conversationId);
            if (volcanoResult.isBlocked()) {
                return volcanoResult;
            }

            // 通过所有检测
            log.debug("AI回复通过所有过滤检测 - userId: {}, contentLength: {}", userId, content.length());
            return FilterResult.passed();

        } catch (Exception e) {
            log.error("AI回复过滤异常 - userId: {}, error: {}", userId, e.getMessage(), e);
            // 异常时允许内容通过，保证服务可用性
            return FilterResult.passed();
        }
    }

    /**
     * 分块本地敏感词检测
     */
    private FilterResult performChunkedLocalFiltering(String content, Long userId, Long sessionId, String conversationId) {
        // 按自然语言分块：句号、问号、感叹号、换行符
        /**
         * 
         * 
         */
        String[] chunks = content.split("[。！？\\n]+");
        
        for (int i = 0; i < chunks.length; i++) {
            String chunk = chunks[i].trim();
            if (StringUtils.isEmpty(chunk)) {
                continue;
            }

            String matchedSensitive = SensitiveFilter.check(chunk);
            if (StringUtils.isNotEmpty(matchedSensitive)) {
                log.warn("AI回复分块检测拦截 - userId: {}, chunkIndex: {}, matchedWord: {}", 
                        userId, i, matchedSensitive);
                
                // 记录到数据库
                userSensitiveRecordService.recordSensitiveContentWithSession(
                    userId, sessionId, conversationId, content, 1, 
                    "分块本地检测", matchedSensitive, null);
                
                return FilterResult.blockedByLocal("分块检测: " + matchedSensitive);
            }
        }
        
        return FilterResult.passed();
    }

    /**
     * 整体本地敏感词检测
     */
    private FilterResult performOverallLocalFiltering(String content, Long userId, Long sessionId, String conversationId) {
        String matchedSensitive = SensitiveFilter.check(content.trim());
        if (StringUtils.isNotEmpty(matchedSensitive)) {
            log.warn("AI回复整体检测拦截 - userId: {}, matchedWord: {}", userId, matchedSensitive);
            
            // 记录到数据库
            userSensitiveRecordService.recordSensitiveContentWithSession(
                userId, sessionId, conversationId, content, 1,
                "整体本地检测", matchedSensitive, null);
            
            return FilterResult.blockedByLocal("整体检测: " + matchedSensitive);
        }
        
        return FilterResult.passed();
    }

    /**
     * 火山云检测（支持审核模式）
     */
    private FilterResult performVolcanoFiltering(String content, Long userId, Long sessionId, String conversationId) {
        try {
            JSONObject volcanoResult = HSYCheckUtils.toCheckLLMResponseStream(content);
            if (volcanoResult.getBoolean("checked")) {
                String reason = volcanoResult.getString("reason");
                if (reason == null) reason = "违规内容";
                
                // 获取审核模式
                String reviewMode = sysConfigService.selectConfigByKey("review.mode");
                if (StringUtils.isEmpty(reviewMode)) {
                    reviewMode = "volcano"; // 默认火山云模式
                }
                
                log.warn("AI回复火山云检测发现问题 - userId: {}, reason: {}, reviewMode: {}", userId, reason, reviewMode);
                System.out.println("[REVIEW-DEBUG] 火山云检测到违规内容，审核模式: " + reviewMode + ", 用户ID: " + userId);
                
                if ("manual".equals(reviewMode)) {
                    // 人工审核模式：记录待审核，但返回通过让内容继续输出
                    Long recordId = recordForManualReview(content, userId, sessionId, conversationId, reason);
                    log.info("进入人工审核队列 - userId: {}, recordId: {}", userId, recordId);
                    System.out.println("[REVIEW-DEBUG] 记录人工审核 - recordId: " + recordId);
                    return FilterResult.passed(); // 继续输出，等待人工审核
                    
                } else if ("ai".equals(reviewMode)) {
                    // AI审核模式：记录并启动Kimi审核，但返回通过让内容继续输出  
                    Long recordId = recordForAIReview(content, userId, sessionId, conversationId, reason);
                    System.out.println("[REVIEW-DEBUG] 记录AI审核 - recordId: " + recordId + ", 准备启动Kimi审核");
                    // 异步Kimi审核
                    kimiReviewService.asyncReviewAndNotify(content, userId, sessionId, conversationId, recordId);
                    log.info("启动AI审核 - userId: {}, recordId: {}", userId, recordId);
                    System.out.println("[REVIEW-DEBUG] 已调用Kimi异步审核服务");
                    return FilterResult.passed(); // 继续输出，等待AI审核结果
                    
                } else {
                    // volcano模式：保持原逻辑，直接拦截
                    userSensitiveRecordService.recordSensitiveContentWithSession(
                        userId, sessionId, conversationId, content, 2,
                        "火山云检测", reason, null);
                    return FilterResult.blockedByCloud(reason);
                }
            }
        } catch (Exception e) {
            log.error("火山云检测异常 - userId: {}, error: {}", userId, e.getMessage());
            // 火山云检测失败时，允许内容通过（降级策略）
        }
        
        return FilterResult.passed();
    }
    
    /**
     * 记录待人工审核内容
     */
    private Long recordForManualReview(String content, Long userId, Long sessionId, String conversationId, String volcanoReason) {
        return userSensitiveRecordService.recordSensitiveContentWithSessionForReview(
            userId, sessionId, conversationId, content, 2, // filterType=2 火山云
            "火山云检测", volcanoReason, null,
            1, 1, 2 // reviewStatus=1 待审核, reviewType=1 人工审核, contentType=2 AI回复
        );
    }
    
    /**
     * 记录待AI审核内容
     */
    private Long recordForAIReview(String content, Long userId, Long sessionId, String conversationId, String volcanoReason) {
        return userSensitiveRecordService.recordSensitiveContentWithSessionForReview(
            userId, sessionId, conversationId, content, 2, // filterType=2 火山云
            "火山云检测", volcanoReason, null,
            1, 2, 2 // reviewStatus=1 待审核, reviewType=2 AI审核, contentType=2 AI回复
        );
    }

}