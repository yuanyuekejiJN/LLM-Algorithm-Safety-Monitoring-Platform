package org.ruoyi.service;

/**
 * 审核结果推送服务接口
 *
 * @author ageerle
 * @date 2025-09-02
 */
public interface IReviewNotificationService {

    /**
     * 向指定会话推送审核结果
     *
     * @param sessionId 会话ID
     * @param conversationId 会话组ID
     * @param approved 审核是否通过
     */
    void notifyReviewResult(Long sessionId, String conversationId, boolean approved);

    /**
     * 注册SSE连接
     *
     * @param sessionId 会话ID
     * @param conversationId 会话组ID
     * @param emitter SSE发射器
     */
    void registerSseConnection(Long sessionId, String conversationId, Object emitter);

    /**
     * 移除SSE连接
     *
     * @param sessionId 会话ID
     * @param conversationId 会话组ID
     */
    void removeSseConnection(Long sessionId, String conversationId);
}