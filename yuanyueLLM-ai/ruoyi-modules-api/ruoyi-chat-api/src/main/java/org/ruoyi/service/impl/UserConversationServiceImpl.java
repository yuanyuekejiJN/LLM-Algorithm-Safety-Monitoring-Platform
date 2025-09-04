package org.ruoyi.service.impl;

import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.ruoyi.common.core.utils.StringUtils;
import org.ruoyi.domain.UserConversation;
import org.ruoyi.mapper.UserConversationMapper;
import org.ruoyi.service.IUserConversationService;
import org.springframework.stereotype.Service;

/**
 * 用户会话Service业务层处理
 *
 * @author ageerle
 * @date 2025-08-30
 */
@Service
@RequiredArgsConstructor
@Slf4j
public class UserConversationServiceImpl implements IUserConversationService {

    private final UserConversationMapper userConversationMapper;

    @Override
    public void handleConversation(Long userId, String conversationId, String conversationTitle) {
        if (userId == null || StringUtils.isEmpty(conversationId)) {
            log.warn("用户ID或会话组ID为空，跳过处理");
            return;
        }

        // 查询是否已存在该会话
        UserConversation existingConversation = selectByUserIdAndConversationId(userId, conversationId);
        
        if (existingConversation != null) {
            // 存在则更新标题（只有当标题不为空时才更新）
            if (StringUtils.isNotEmpty(conversationTitle)) {
                updateConversationTitle(userId, conversationId, conversationTitle);
                log.info("更新会话标题成功 - userId: {}, conversationId: {}, title: {}", userId, conversationId, conversationTitle);
            }
        } else {
            // 不存在则新增
            UserConversation newConversation = new UserConversation();
            newConversation.setUserId(userId);
            newConversation.setConversationId(conversationId);
            newConversation.setConversationTitle(StringUtils.isNotEmpty(conversationTitle) ? conversationTitle : "新对话");
            newConversation.setIsCurrent(0);
            newConversation.setSortOrder(0);
            
            insertUserConversation(newConversation);
            log.info("新增会话成功 - userId: {}, conversationId: {}, title: {}", userId, conversationId, newConversation.getConversationTitle());
        }
    }

    @Override
    public UserConversation selectByUserIdAndConversationId(Long userId, String conversationId) {
        return userConversationMapper.selectByUserIdAndConversationId(userId, conversationId);
    }

    @Override
    public boolean insertUserConversation(UserConversation userConversation) {
        return userConversationMapper.insert(userConversation) > 0;
    }

    @Override
    public boolean updateConversationTitle(Long userId, String conversationId, String conversationTitle) {
        return userConversationMapper.updateConversationTitle(userId, conversationId, conversationTitle) > 0;
    }

}