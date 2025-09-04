package org.ruoyi.mapper;

import org.apache.ibatis.annotations.Param;
import org.ruoyi.core.mapper.BaseMapperPlus;
import org.ruoyi.domain.ChatMessage;
import org.ruoyi.domain.vo.ChatMessageVo;

import java.util.List;

/**
 * 聊天消息Mapper接口
 *
 * @author ageerle
 * @date 2025-04-08
 */
public interface ChatMessageMapper extends BaseMapperPlus<ChatMessage, ChatMessageVo> {

    /**
     * 根据sessionId查询消息列表
     *
     * @param sessionId 会话ID
     * @return 消息列表
     */
    List<ChatMessageVo> selectBySessionId(@Param("sessionId") Long sessionId);

}
