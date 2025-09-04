package org.ruoyi.mapper;

import org.apache.ibatis.annotations.Param;
import org.ruoyi.core.mapper.BaseMapperPlus;
import org.ruoyi.domain.UserConversation;

/**
 * 用户会话Mapper接口
 *
 * @author ageerle
 * @date 2025-08-30
 */
public interface UserConversationMapper extends BaseMapperPlus<UserConversation, UserConversation> {

    /**
     * 根据用户ID和会话组ID查询会话
     *
     * @param userId 用户ID
     * @param conversationId 会话组ID
     * @return 用户会话
     */
    UserConversation selectByUserIdAndConversationId(@Param("userId") Long userId, @Param("conversationId") String conversationId);

    /**
     * 更新会话标题
     *
     * @param userId 用户ID
     * @param conversationId 会话组ID
     * @param conversationTitle 会话标题
     * @return 更新行数
     */
    int updateConversationTitle(@Param("userId") Long userId, @Param("conversationId") String conversationId, @Param("conversationTitle") String conversationTitle);

}