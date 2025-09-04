package org.ruoyi.chat.listener;


import cn.hutool.core.collection.CollectionUtil;
import com.alibaba.fastjson2.JSONObject;
import com.coze.openapi.service.service.chat.ChatMessageService;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.rometools.utils.Strings;
import lombok.RequiredArgsConstructor;
import lombok.SneakyThrows;
import lombok.extern.slf4j.Slf4j;
import okhttp3.Response;
import okhttp3.ResponseBody;
import okhttp3.sse.EventSource;
import okhttp3.sse.EventSourceListener;
import org.jetbrains.annotations.NotNull;
import org.ruoyi.chat.service.chat.IChatCostService;
import org.ruoyi.chat.util.ModelStreamFilter;
import org.ruoyi.common.chat.entity.chat.ChatCompletionResponse;
import org.ruoyi.common.chat.entity.chat.Message;
import org.ruoyi.common.chat.utils.HSYCheckUtils;
import org.ruoyi.common.chat.utils.SensitiveFilter;
import org.ruoyi.common.core.utils.SpringUtils;
import org.apache.commons.lang3.StringUtils;
import org.ruoyi.domain.bo.ChatMessageBo;
import org.ruoyi.service.IChatMessageService;
import org.ruoyi.system.service.IChatRealTimeService;
import org.ruoyi.system.service.IChatSensitiveService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;
import org.springframework.web.servlet.mvc.method.annotation.SseEmitter;

import java.io.IOException;
import java.util.Objects;

/**
 *  OpenAIEventSourceListener
 *
 * @author https:www.unfbx.com
 * @date 2023-02-22
 */
@Slf4j
@RequiredArgsConstructor
@Component
public class SSEEventSourceListener extends EventSourceListener {

    private IChatSensitiveService chatSensitiveService;

    private IChatRealTimeService chatRealTimeService;

    private SseEmitter emitter;

    private String prompt;

    private Long userId;

    private Long sessionId;

    private boolean isComplete = false;

    @Autowired(required = false)
    public SSEEventSourceListener(SseEmitter emitter, Long userId, Long sessionId) {
        this.emitter = emitter;
        this.userId = userId;
        this.sessionId = sessionId;
    }

    @Autowired(required = false)
    public SSEEventSourceListener(IChatSensitiveService chatSensitiveService, IChatRealTimeService chatRealTimeService, SseEmitter emitter,String prompt, Long userId, Long sessionId) {
        this.chatSensitiveService = chatSensitiveService;
        this.chatRealTimeService = chatRealTimeService;
        this.emitter = emitter;
        this.userId = userId;
        this.sessionId = sessionId;
        this.prompt = prompt;
    }

    private StringBuilder stringBuffer = new StringBuilder();

    private String modelName;

    private static final  IChatMessageService chatMessageService = SpringUtils.getBean(IChatMessageService.class);;

    /**
     * {@inheritDoc}
     */
    @Override
    public void onOpen(EventSource eventSource, Response response) {
        log.info("OpenAI建立sse连接...");
    }

    /**
     * {@inheritDoc}
     */
    @SneakyThrows
    @Override
    public void onEvent(@NotNull EventSource eventSource, String id, String type, String data) {
        if(!isComplete) {
            try {
                if ("[DONE]".equals(data)) {
                    //成功响应
                    // 记录模型回复并获取messageId
                    Long messageId = insertChatMessage(stringBuffer);
                    
                    // 在完成前发送元数据
                    try {
                        String metadata = String.format("{\"type\":\"metadata\",\"sessionId\":\"%s\",\"messageId\":\"%s\"}", 
                            sessionId, messageId);
                        log.info("准备发送SSE元数据(SSE) - sessionId: {}, messageId: {}, metadata: {}", 
                            sessionId, messageId, metadata);
                        emitter.send(SseEmitter.event()
                            .name("[METADATA]")
                            .data(metadata));
                        log.info("SSE元数据发送成功(SSE) - sessionId: {}, messageId: {}", sessionId, messageId);
                    } catch (Exception e) {
                        log.error("发送元数据失败 - sessionId: {}, messageId: {}, error: {}", 
                            sessionId, messageId, e.getMessage());
                    }
                    
                    emitter.complete();
                    //记录
                    toStatistics();
                    return;
                }

                ObjectMapper mapper = new ObjectMapper();
                ChatCompletionResponse completionResponse = mapper.readValue(data, ChatCompletionResponse.class);
                if(completionResponse == null || CollectionUtil.isEmpty(completionResponse.getChoices())){
                    return;
                }
                Object content = completionResponse.getChoices().get(0).getDelta().getContent();

                if(StringUtils.isEmpty(modelName)){
                    modelName = completionResponse.getModel();
                }

                //校验提问
                if(promptHasSensitive()){
                    toStatistics();
                    return;
                }

                if(content!=null && Strings.isNotEmpty(content.toString()) ){
                    //双触发机制过滤
                    if(null != chatSensitiveService && null != chatRealTimeService){
                        data = ModelStreamFilter.processChunk(chatSensitiveService,chatRealTimeService,userId,modelName,content.toString());
                        if ("[REFUSE]".equals(data)) {
                            emitter.send(data);
                            emitter.complete();
                            isComplete = true;
                            return;
                        }
                    }
                    stringBuffer.append(content);
                    emitter.send(data);
                }
            } catch (Exception e) {
                log.error(e.getMessage(), e);
            }
        }
    }

    private Long insertChatMessage(StringBuilder stringBuffer) {
        ChatMessageBo chatMessage = new ChatMessageBo();
        chatMessage.setUserId(userId);
        chatMessage.setSessionId(sessionId);
        chatMessage.setContent(stringBuffer.toString());
        chatMessage.setRole(Message.Role.SYSTEM.getName());
        chatMessage.setModelName(modelName);
        
        log.info("准备插入AI回复消息(SSE) - userId: {}, sessionId: {}, modelName: {}, contentLength: {}", 
            userId, sessionId, modelName, stringBuffer.length());
            
        Long messageId = chatMessageService.insertByBoWithId(chatMessage);
        
        log.info("AI回复消息插入结果(SSE) - userId: {}, sessionId: {}, messageId: {}, 插入后BO的ID: {}", 
            userId, sessionId, messageId, chatMessage.getId());
            
        return messageId;
    }

    //提示词拦截
    private boolean promptHasSensitive() throws IOException {
        boolean isHasSensitive = false;
        prompt = prompt.trim();
        String mgc = SensitiveFilter.check(prompt);
        if(StringUtils.isNotEmpty(mgc)){
            // 记录本地拦截
            chatSensitiveService.insertSensitivePrompt(userId, mgc, modelName,0,"本地词库拦截");
            isHasSensitive = true;
        }else{
            JSONObject rs = HSYCheckUtils.toCheckLLMPrompt(prompt);
            if(rs.getBoolean("checked")){
                chatSensitiveService.insertSensitivePrompt(userId,prompt,modelName,0,"火山云拦截");
            }
            isHasSensitive = rs.getBoolean("checked");
        }
        if(isHasSensitive){
            emitter.send("尊敬的用户您好，让我们换个话题再聊聊吧。");
            //emitter.send("[用户提问]"+prompt);
            emitter.complete();
            isComplete = true;
        }
        return isHasSensitive;
    }

    public void toStatistics(){
        //统计
        chatRealTimeService.insertRealTimeData(userId, modelName,0,1);
    }

    @Override
    public void onClosed(EventSource eventSource) {
        log.info("OpenAI关闭sse连接...");
    }

    @SneakyThrows
    @Override
    public void onFailure(EventSource eventSource, Throwable t, Response response) {
        if (Objects.isNull(response)) {
            return;
        }
        ResponseBody body = response.body();
        if (Objects.nonNull(body)) {
            log.error("OpenAI  sse连接异常data：{}，异常：{}", body.string(), t);
        } else {
            log.error("OpenAI  sse连接异常data：{}，异常：{}", response, t);
        }
        eventSource.cancel();
    }

}
