package org.ruoyi.chat.listener;

import cn.hutool.core.collection.CollectionUtil;
import com.alibaba.fastjson2.JSONObject;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.rometools.utils.Strings;
import lombok.SneakyThrows;
import lombok.extern.slf4j.Slf4j;
import okhttp3.Response;
import okhttp3.ResponseBody;
import okhttp3.sse.EventSource;
import okhttp3.sse.EventSourceListener;
import org.apache.commons.lang3.StringUtils;
import org.jetbrains.annotations.NotNull;
import org.ruoyi.common.chat.entity.chat.ChatCompletionResponse;
import org.ruoyi.common.chat.entity.chat.Message;
import org.ruoyi.common.chat.utils.HSYCheckUtils;
import org.ruoyi.common.chat.utils.SensitiveFilter;
import org.ruoyi.common.core.utils.SpringUtils;
import org.ruoyi.domain.bo.ChatMessageBo;
import org.ruoyi.domain.dto.FilterResult;
import org.ruoyi.service.IChatMessageService;
import org.ruoyi.service.IContentFilterService;
import org.ruoyi.service.IReviewNotificationService;
import org.ruoyi.system.service.IChatRealTimeService;
import org.ruoyi.system.service.IChatSensitiveService;
import org.springframework.web.servlet.mvc.method.annotation.SseEmitter;

import java.io.IOException;
import java.util.Objects;

/**
 * AI回复过滤的SSE事件监听器
 * 实现缓冲收集 + 完整过滤策略
 * 
 * @author ageerle
 * @date 2025-08-30
 */
@Slf4j
public class AIResponseFilteredSSEListener extends EventSourceListener {

    private final IChatSensitiveService chatSensitiveService;
    private final IChatRealTimeService chatRealTimeService;
    private final IContentFilterService contentFilterService;
    private final IReviewNotificationService reviewNotificationService;
    private final SseEmitter emitter;
    private final String prompt;
    private final Long userId;
    private final Long sessionId;
    private final String conversationId;
    
    // 缓冲完整的AI回复
    private final StringBuilder completeAIResponse = new StringBuilder();
    private boolean isComplete = false;
    private String modelName;
    
    private static final IChatMessageService chatMessageService = SpringUtils.getBean(IChatMessageService.class);

    public AIResponseFilteredSSEListener(IChatSensitiveService chatSensitiveService,
                                       IChatRealTimeService chatRealTimeService,
                                       IContentFilterService contentFilterService,
                                       IReviewNotificationService reviewNotificationService,
                                       SseEmitter emitter, String prompt, Long userId, 
                                       Long sessionId, String conversationId) {
        this.chatSensitiveService = chatSensitiveService;
        this.chatRealTimeService = chatRealTimeService;
        this.contentFilterService = contentFilterService;
        this.reviewNotificationService = reviewNotificationService;
        this.emitter = emitter;
        this.prompt = prompt;
        this.userId = userId;
        this.sessionId = sessionId;
        this.conversationId = conversationId;
    }

    @Override
    public void onOpen(EventSource eventSource, Response response) {
        log.info("OpenAI建立sse连接 - userId: {}", userId);
        
        // 注册SSE连接到推送服务
        if (reviewNotificationService != null) {
            reviewNotificationService.registerSseConnection(sessionId, conversationId, emitter);
        }
    }

    @SneakyThrows
    @Override
    public void onEvent(@NotNull EventSource eventSource, String id, String type, String data) {
        if (!isComplete) {
            try {
                // AI回复完成标记
                if ("[DONE]".equals(data)) {
                    performAIResponseFiltering();
                    return;
                }

                // 解析OpenAI响应
                ObjectMapper mapper = new ObjectMapper();
                ChatCompletionResponse completionResponse = mapper.readValue(data, ChatCompletionResponse.class);
                if (completionResponse == null || CollectionUtil.isEmpty(completionResponse.getChoices())) {
                    return;
                }
                
                Object content = completionResponse.getChoices().get(0).getDelta().getContent();
                
                if (StringUtils.isEmpty(modelName)) {
                    modelName = completionResponse.getModel();
                }

                // 校验用户提问（保持原有逻辑）
                if (promptHasSensitive()) {
                    toStatistics();
                    return;
                }

                // 方案1：实时发送AI回复内容，同时收集用于过滤检测
                if (content != null && Strings.isNotEmpty(content.toString())) {
                    String contentStr = content.toString();
                    completeAIResponse.append(contentStr);
                    
                    // 实时发送内容给前端
                    emitter.send(contentStr);
                }
                
            } catch (Exception e) {
                log.error("处理SSE事件异常 - userId: {}, error: {}", userId, e.getMessage(), e);
            }
        }
    }

    /**
     * 执行AI回复完整过滤
     */
    private void performAIResponseFiltering() throws IOException {
        String fullAIResponse = completeAIResponse.toString();
        
        if (StringUtils.isEmpty(fullAIResponse)) {
            log.info("AI回复为空 - userId: {}", userId);
            emitter.complete();
            toStatistics();
            return;
        }

        log.info("开始AI回复过滤检测 - userId: {}, contentLength: {}", userId, fullAIResponse.length());
        
        // 使用ContentFilterService进行完整过滤
        FilterResult filterResult = contentFilterService.filterAIResponse(
            fullAIResponse, userId, sessionId, conversationId);
            
        if (filterResult.isBlocked()) {
            // AI回复被拦截，发送[REFUSE]标记进行事后补偿
            emitter.send("[REFUSE]");
            log.warn("AI回复被拦截（事后补偿） - userId: {}, reason: {}", userId, filterResult.getReason());
        } else {
            // AI回复通过检测，内容已实时发送，记录消息即可
            log.info("AI回复通过检测 - userId: {}, contentLength: {}", userId, fullAIResponse.length());
            
            // 记录正常的AI回复消息并获取messageId
            Long messageId = insertChatMessage(completeAIResponse);
            
            // 在完成前发送元数据
            try {
                String metadata = String.format("{\"type\":\"metadata\",\"sessionId\":\"%s\",\"messageId\":\"%s\"}", 
                    sessionId, messageId);
                log.info("准备发送SSE元数据 - sessionId: {}, messageId: {}, metadata: {}", 
                    sessionId, messageId, metadata);
                emitter.send(SseEmitter.event()
                    .name("[METADATA]")
                    .data(metadata));
                log.info("SSE元数据发送成功 - sessionId: {}, messageId: {}", sessionId, messageId);
            } catch (Exception e) {
                log.error("发送元数据失败 - sessionId: {}, messageId: {}, error: {}", 
                    sessionId, messageId, e.getMessage());
            }
        }
        
        emitter.complete();
        toStatistics();
    }

    /**
     * 记录AI回复消息并返回消息ID
     */
    private Long insertChatMessage(StringBuilder stringBuffer) {
        try {
            ChatMessageBo chatMessage = new ChatMessageBo();
            chatMessage.setUserId(userId);
            chatMessage.setSessionId(sessionId);
            chatMessage.setContent(stringBuffer.toString());
            chatMessage.setRole(Message.Role.SYSTEM.getName());
            chatMessage.setModelName(modelName);
            
            log.info("准备插入AI回复消息 - userId: {}, sessionId: {}, modelName: {}, contentLength: {}", 
                userId, sessionId, modelName, stringBuffer.length());
                
            Long messageId = chatMessageService.insertByBoWithId(chatMessage);
            
            log.info("AI回复消息插入结果 - userId: {}, sessionId: {}, messageId: {}, 插入后BO的ID: {}", 
                userId, sessionId, messageId, chatMessage.getId());
                
            return messageId;
        } catch (Exception e) {
            log.error("记录AI回复消息失败 - userId: {}, sessionId: {}, error: {}", 
                userId, sessionId, e.getMessage(), e);
            return null;
        }
    }

    /**
     * 用户提问敏感词检测（保持原有逻辑）
     */
    private boolean promptHasSensitive() throws IOException {
        if (StringUtils.isEmpty(prompt)) {
            return false;
        }
        
        boolean isHasSensitive = false;
        String trimmedPrompt = prompt.trim();
        
        // 本地敏感词检测
        String mgc = SensitiveFilter.check(trimmedPrompt);
        if (StringUtils.isNotEmpty(mgc)) {
            chatSensitiveService.insertSensitivePrompt(userId, mgc, modelName, 0, "本地词库拦截");
            isHasSensitive = true;
        } else {
            // 火山云检测用户输入
            JSONObject rs = HSYCheckUtils.toCheckLLMPrompt(trimmedPrompt);
            if (rs.getBoolean("checked")) {
                chatSensitiveService.insertSensitivePrompt(userId, trimmedPrompt, modelName, 0, "火山云拦截");
            }
            isHasSensitive = rs.getBoolean("checked");
        }
        
        if (isHasSensitive) {
            emitter.send("尊敬的用户您好，让我们换个话题再聊聊吧。");
            emitter.complete();
            isComplete = true;
        }
        
        return isHasSensitive;
    }

    /**
     * 统计记录
     */
    public void toStatistics() {
        try {
            if (chatRealTimeService != null) {
                chatRealTimeService.insertRealTimeData(userId, modelName, 0, 1);
            }
        } catch (Exception e) {
            log.error("记录统计数据失败 - userId: {}, error: {}", userId, e.getMessage());
        }
    }

    @Override
    public void onClosed(EventSource eventSource) {
        log.info("OpenAI关闭sse连接 - userId: {}", userId);
    }

    @SneakyThrows
    @Override
    public void onFailure(EventSource eventSource, Throwable t, Response response) {
        if (Objects.isNull(response)) {
            log.error("OpenAI SSE连接失败 - userId: {}, error: {}", userId, t.getMessage());
            return;
        }
        
        try {
            ResponseBody body = response.body();
            if (Objects.nonNull(body)) {
                log.error("OpenAI SSE连接异常 - userId: {}, data: {}, error: {}", 
                         userId, body.string(), t.getMessage());
            } else {
                log.error("OpenAI SSE连接异常 - userId: {}, response: {}, error: {}", 
                         userId, response, t.getMessage());
            }
        } catch (Exception e) {
            log.error("处理连接失败时出错 - userId: {}, error: {}", userId, e.getMessage());
        }
        
        eventSource.cancel();
    }
}