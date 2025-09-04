package org.ruoyi.service.impl;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.ruoyi.core.page.PageQuery;
import org.ruoyi.core.page.TableDataInfo;
import org.ruoyi.domain.bo.ConversationQueryBo;
import org.ruoyi.domain.vo.ChatMessageVo;
import org.ruoyi.domain.vo.ConversationDetailVo;
import org.ruoyi.domain.vo.ConversationListVo;
import org.ruoyi.mapper.ChatMessageMapper;
import org.ruoyi.mapper.ConversationMapper;
import org.ruoyi.service.IConversationService;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

/**
 * 会话管理Service业务层处理
 *
 * @author ageerle
 * @date 2025-08-30
 */
@Slf4j
@RequiredArgsConstructor
@Service
public class ConversationServiceImpl implements IConversationService {

    private final ConversationMapper conversationMapper;
    private final ChatMessageMapper chatMessageMapper;

    /**
     * 查询会话列表（分页）
     */
    @Override
    public TableDataInfo<ConversationListVo> selectConversationList(ConversationQueryBo bo, PageQuery pageQuery) {
        Page<ConversationListVo> page = new Page<>(pageQuery.getPageNum(), pageQuery.getPageSize());
        Page<ConversationListVo> result = conversationMapper.selectConversationList(page, bo);
        return TableDataInfo.build(result);
    }

    /**
     * 查询会话详情
     */
    @Override
    public ConversationDetailVo selectConversationDetail(String conversationId) {
        // 获取会话基本信息
        ConversationDetailVo detail = conversationMapper.selectConversationDetail(conversationId);
        if (detail == null) {
            return null;
        }

        // 获取会话内的所有session
        List<ConversationDetailVo.SessionDetailVo> sessions = conversationMapper.selectSessionsByConversationId(conversationId);
        
        // 为每个session获取对应的messages
        for (ConversationDetailVo.SessionDetailVo session : sessions) {
            List<ChatMessageVo> messages = chatMessageMapper.selectBySessionId(session.getSessionId());
            session.setMessages(messages);
        }
        
        detail.setSessions(sessions);
        return detail;
    }

    /**
     * 删除会话（包含所有session和message）
     */
    @Override
    @Transactional(rollbackFor = Exception.class)
    public Boolean deleteByConversationIds(String[] conversationIds) {
        try {
            // 先删除相关的messages
            int messageCount = conversationMapper.deleteMessagesByConversationIds(conversationIds);
            log.info("删除消息记录数: {}", messageCount);
            
            // 再删除sessions
            int sessionCount = conversationMapper.deleteSessionsByConversationIds(conversationIds);
            log.info("删除会话记录数: {}", sessionCount);
            
            return sessionCount > 0;
        } catch (Exception e) {
            log.error("删除会话失败: {}", e.getMessage(), e);
            throw new RuntimeException("删除会话失败: " + e.getMessage());
        }
    }

    /**
     * 导出会话列表
     */
    @Override
    public List<ConversationListVo> exportConversationList(ConversationQueryBo bo) {
        // 不分页，查询所有数据用于导出
        Page<ConversationListVo> page = new Page<>(1, Integer.MAX_VALUE);
        Page<ConversationListVo> result = conversationMapper.selectConversationList(page, bo);
        return result.getRecords();
    }

    /**
     * 获取所有模型列表（用于下拉选择）
     */
    @Override
    public List<String> selectModelList() {
        // 这里可以根据实际需求从数据库或配置中获取模型列表
        // 暂时返回常见的模型列表
        return List.of("qwenmodel", "gpt-3.5-turbo", "gpt-4", "claude-3", "chatglm");
    }

}