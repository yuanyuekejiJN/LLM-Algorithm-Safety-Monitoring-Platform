package org.ruoyi.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import org.apache.ibatis.annotations.Param;
import org.ruoyi.domain.ChatSession;
import org.ruoyi.domain.bo.ConversationQueryBo;
import org.ruoyi.domain.vo.ConversationDetailVo;
import org.ruoyi.domain.vo.ConversationListVo;

import java.util.List;

/**
 * 会话管理Mapper接口
 *
 * @author ageerle
 * @date 2025-08-30
 */
public interface ConversationMapper extends BaseMapper<ChatSession> {

    /**
     * 查询会话列表（按conversationId分组）
     *
     * @param page 分页参数
     * @param bo   查询条件
     * @return 会话列表
     */
    Page<ConversationListVo> selectConversationList(@Param("page") Page<ConversationListVo> page, 
                                                     @Param("bo") ConversationQueryBo bo);

    /**
     * 查询会话详情（包含所有session和message）
     *
     * @param conversationId 会话组ID
     * @return 会话详情
     */
    ConversationDetailVo selectConversationDetail(@Param("conversationId") String conversationId);

    /**
     * 查询会话内的所有session详情
     *
     * @param conversationId 会话组ID
     * @return session详情列表
     */
    List<ConversationDetailVo.SessionDetailVo> selectSessionsByConversationId(@Param("conversationId") String conversationId);

    /**
     * 根据conversationId删除所有相关的session
     *
     * @param conversationIds 会话组ID数组
     * @return 删除的记录数
     */
    int deleteSessionsByConversationIds(@Param("conversationIds") String[] conversationIds);

    /**
     * 根据conversationId删除所有相关的message
     *
     * @param conversationIds 会话组ID数组
     * @return 删除的记录数
     */
    int deleteMessagesByConversationIds(@Param("conversationIds") String[] conversationIds);

    /**
     * 根据conversationId查询所有sessionId
     *
     * @param conversationIds 会话组ID数组
     * @return sessionId列表
     */
    List<Long> selectSessionIdsByConversationIds(@Param("conversationIds") String[] conversationIds);

}