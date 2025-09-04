package org.ruoyi.service;

import org.ruoyi.domain.UserConversation;

/**
 * 用户会话Service接口
 *
 * @author ageerle
 * @date 2025-08-30
 */
public interface IUserConversationService {

    /**
     * 处理会话信息（插入或更新）
     *
     * @param userId 用户ID
     * @param conversationId 会话组ID
     * @param conversationTitle 会话标题
     */
    void handleConversation(Long userId, String conversationId, String conversationTitle);

    /**
     * 根据用户ID和会话组ID查询会话
     *
     * @param userId 用户ID
     * @param conversationId 会话组ID
     * @return 用户会话
     */
    UserConversation selectByUserIdAndConversationId(Long userId, String conversationId);

    /**
     * 新增用户会话
     *
     * @param userConversation 用户会话
     * @return 结果
     */
    boolean insertUserConversation(UserConversation userConversation);

    /**
     * 更新会话标题
     *
     * @param userId 用户ID
     * @param conversationId 会话组ID
     * @param conversationTitle 会话标题
     * @return 结果
     */
    boolean updateConversationTitle(Long userId, String conversationId, String conversationTitle);

}