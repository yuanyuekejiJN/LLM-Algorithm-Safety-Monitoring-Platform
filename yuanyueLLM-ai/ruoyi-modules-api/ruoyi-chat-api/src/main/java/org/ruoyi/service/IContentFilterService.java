package org.ruoyi.service;

import jakarta.servlet.http.HttpServletRequest;
import org.ruoyi.domain.dto.FilterResult;

/**
 * 内容过滤服务接口
 *
 * @author ageerle
 * @date 2025-08-30
 */
public interface IContentFilterService {

    /**
     * 过滤用户输入内容
     * 1. 本地关键词过滤
     * 2. 火山云审核
     * 
     * @param content 待过滤的内容
     * @param userId 用户ID
     * @param request HTTP请求对象
     * @return 过滤结果
     */
    FilterResult filterUserContent(String content, Long userId, HttpServletRequest request);

    /**
     * 过滤用户输入内容（带会话信息）
     * 
     * @param content 待过滤的内容
     * @param userId 用户ID
     * @param sessionId 会话ID
     * @param conversationId 会话组ID
     * @param request HTTP请求对象
     * @return 过滤结果
     */
    FilterResult filterUserContentWithSession(String content, Long userId, Long sessionId, 
                                            String conversationId, HttpServletRequest request);

    /**
     * 过滤AI回复内容
     * 1. 分块本地敏感词检测
     * 2. 整体本地敏感词检测  
     * 3. 火山云审核（1次调用）
     * 
     * @param content AI回复内容
     * @param userId 用户ID
     * @param sessionId 会话ID
     * @param conversationId 会话组ID
     * @return 过滤结果
     */
    FilterResult filterAIResponse(String content, Long userId, Long sessionId, String conversationId);

}