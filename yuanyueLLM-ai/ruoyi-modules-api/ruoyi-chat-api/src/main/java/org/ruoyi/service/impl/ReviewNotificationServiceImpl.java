package org.ruoyi.service.impl;

import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.web.servlet.mvc.method.annotation.SseEmitter;
import org.ruoyi.service.IReviewNotificationService;

import java.io.IOException;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.ConcurrentMap;

/**
 * 审核结果推送服务实现类
 *
 * @author ageerle
 * @date 2025-09-02
 */
@Service
@Slf4j
public class ReviewNotificationServiceImpl implements IReviewNotificationService {

    // 存储会话ID与SSE连接的映射关系
    private final ConcurrentMap<String, SseEmitter> sseConnections = new ConcurrentHashMap<>();

    @Override
    public void notifyReviewResult(Long sessionId, String conversationId, boolean approved) {
        if (!approved) {
            // 审核不通过，发送[REFUSE]
            String connectionKey = buildConnectionKey(sessionId, conversationId);
            SseEmitter emitter = sseConnections.get(connectionKey);
            
            if (emitter != null) {
                try {
                    emitter.send("[REFUSE]");
                    log.info("成功发送审核拒绝通知 - sessionId: {}, conversationId: {}", sessionId, conversationId);
                } catch (IOException e) {
                    log.error("发送审核拒绝通知失败 - sessionId: {}, conversationId: {}, error: {}", 
                             sessionId, conversationId, e.getMessage());
                    // 连接异常，移除失效连接
                    sseConnections.remove(connectionKey);
                } catch (IllegalStateException e) {
                    log.warn("SSE连接已完成，无法发送通知 - sessionId: {}, conversationId: {}, error: {}", 
                            sessionId, conversationId, e.getMessage());
                    // 连接已完成，移除失效连接
                    sseConnections.remove(connectionKey);
                } catch (Exception e) {
                    log.error("发送审核通知时发生未知异常 - sessionId: {}, conversationId: {}, error: {}", 
                             sessionId, conversationId, e.getMessage(), e);
                    // 异常时移除连接
                    sseConnections.remove(connectionKey);
                }
            } else {
                log.warn("未找到SSE连接，无法发送审核拒绝通知 - sessionId: {}, conversationId: {}", 
                        sessionId, conversationId);
            }
        }
    }

    @Override
    public void registerSseConnection(Long sessionId, String conversationId, Object emitter) {
        if (emitter instanceof SseEmitter) {
            String connectionKey = buildConnectionKey(sessionId, conversationId);
            sseConnections.put(connectionKey, (SseEmitter) emitter);
            log.debug("注册SSE连接 - sessionId: {}, conversationId: {}", sessionId, conversationId);
            
            // 设置连接超时和关闭回调
            ((SseEmitter) emitter).onTimeout(() -> {
                removeSseConnection(sessionId, conversationId);
                log.debug("SSE连接超时 - sessionId: {}, conversationId: {}", sessionId, conversationId);
            });
            
            ((SseEmitter) emitter).onCompletion(() -> {
                removeSseConnection(sessionId, conversationId);
                log.debug("SSE连接完成 - sessionId: {}, conversationId: {}", sessionId, conversationId);
            });
            
            ((SseEmitter) emitter).onError((throwable) -> {
                removeSseConnection(sessionId, conversationId);
                log.debug("SSE连接错误 - sessionId: {}, conversationId: {}, error: {}", 
                         sessionId, conversationId, throwable.getMessage());
            });
        }
    }

    @Override
    public void removeSseConnection(Long sessionId, String conversationId) {
        String connectionKey = buildConnectionKey(sessionId, conversationId);
        SseEmitter removed = sseConnections.remove(connectionKey);
        if (removed != null) {
            log.debug("移除SSE连接 - sessionId: {}, conversationId: {}", sessionId, conversationId);
        }
    }

    /**
     * 构建连接键
     */
    private String buildConnectionKey(Long sessionId, String conversationId) {
        return sessionId + ":" + (conversationId != null ? conversationId : "");
    }

    /**
     * 获取当前连接数（用于监控）
     */
    public int getConnectionCount() {
        return sseConnections.size();
    }
}