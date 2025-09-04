package org.ruoyi.service.impl;

import cn.hutool.core.util.ObjectUtil;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import jakarta.servlet.http.HttpServletRequest;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.ruoyi.common.core.utils.ServletUtils;
import org.ruoyi.common.core.utils.StringUtils;
import org.ruoyi.core.page.PageQuery;
import org.ruoyi.core.page.TableDataInfo;
import org.ruoyi.domain.UserSensitiveRecord;
import org.ruoyi.domain.bo.UserSensitiveRecordQueryBo;
import org.ruoyi.domain.vo.UserSensitiveRecordVo;
import org.ruoyi.mapper.UserSensitiveRecordMapper;
import org.ruoyi.service.IUserSensitiveRecordService;
import org.springframework.stereotype.Service;

import java.util.Arrays;
import java.util.Date;
import java.util.List;
import java.util.Map;

/**
 * 用户敏感词拦截记录Service业务层处理
 *
 * @author ageerle
 * @date 2025-08-30
 */
@Service
@RequiredArgsConstructor
@Slf4j
public class UserSensitiveRecordServiceImpl implements IUserSensitiveRecordService {

    private final UserSensitiveRecordMapper userSensitiveRecordMapper;

    @Override
    public boolean recordSensitiveContent(Long userId, String sensitiveContent, Integer filterType, 
                                        String filterReason, String matchedWords, HttpServletRequest request) {
        return recordSensitiveContentWithSession(userId, null, null, sensitiveContent, 
                                                filterType, filterReason, matchedWords, request);
    }

    @Override
    public boolean recordSensitiveContentWithSession(Long userId, Long sessionId, String conversationId,
                                                   String sensitiveContent, Integer filterType,
                                                   String filterReason, String matchedWords, 
                                                   HttpServletRequest request) {
        try {
            UserSensitiveRecord record = new UserSensitiveRecord();
            record.setUserId(userId);
            record.setSessionId(sessionId);
            record.setConversationId(conversationId);
            record.setSensitiveContent(sensitiveContent);
            record.setFilterType(filterType);
            record.setFilterReason(filterReason);
            record.setMatchedWords(matchedWords);
            
            // 获取用户IP和User-Agent
            if (request != null) {
                record.setUserIp(ServletUtils.getClientIP(request));
                record.setUserAgent(request.getHeader("User-Agent"));
            }
            
            record.setCreateTime(new Date());
            record.setProcessed(false); // 默认未处理
            
            return insertUserSensitiveRecord(record);
            
        } catch (Exception e) {
            log.error("记录敏感内容失败 - userId: {}, content: {}, error: {}", 
                     userId, sensitiveContent, e.getMessage(), e);
            return false;
        }
    }

    @Override
    public boolean insertUserSensitiveRecord(UserSensitiveRecord record) {
        try {
            int result = userSensitiveRecordMapper.insert(record);
            if (result > 0) {
                log.info("敏感内容记录成功 - userId: {}, filterType: {}, reason: {}", 
                        record.getUserId(), record.getFilterType(), record.getFilterReason());
                return true;
            }
            return false;
        } catch (Exception e) {
            log.error("插入敏感词记录失败: {}", e.getMessage(), e);
            return false;
        }
    }

    @Override
    public TableDataInfo<UserSensitiveRecordVo> selectSensitiveRecordList(UserSensitiveRecordQueryBo bo, PageQuery pageQuery) {
        Page<UserSensitiveRecordVo> page = new Page<>(pageQuery.getPageNum(), pageQuery.getPageSize());
        Page<UserSensitiveRecordVo> result = userSensitiveRecordMapper.selectSensitiveRecordList(page, bo);
        return TableDataInfo.build(result);
    }

    @Override
    public UserSensitiveRecordVo selectById(Long id) {
        return userSensitiveRecordMapper.selectSensitiveRecordById(id);
    }

    @Override
    public Boolean deleteByIds(Long[] ids) {
        try {
            int result = userSensitiveRecordMapper.deleteBatchIds(Arrays.asList(ids));
            return result > 0;
        } catch (Exception e) {
            log.error("删除敏感记录失败: {}", e.getMessage(), e);
            return false;
        }
    }

    @Override
    public List<UserSensitiveRecordVo> exportSensitiveRecordList(UserSensitiveRecordQueryBo bo) {
        return userSensitiveRecordMapper.selectSensitiveRecordListNoPage(bo);
    }

    @Override
    public Map<String, Object> getStatistics() {
        return userSensitiveRecordMapper.selectStatistics();
    }


    @Override
    public UserSensitiveRecord getById(Long id) {
        try {
            return userSensitiveRecordMapper.selectById(id);
        } catch (Exception e) {
            log.error("根据ID查询敏感记录失败: {}", e.getMessage(), e);
            return null;
        }
    }

    @Override
    public Boolean updateById(UserSensitiveRecord record) {
        try {
            int result = userSensitiveRecordMapper.updateById(record);
            return result > 0;
        } catch (Exception e) {
            log.error("更新敏感记录失败: {}", e.getMessage(), e);
            return false;
        }
    }

    @Override
    public Long recordSensitiveContentWithSessionForReview(Long userId, Long sessionId, String conversationId,
                                                          String sensitiveContent, Integer filterType, String filterReason,
                                                          String matchedWords, HttpServletRequest request,
                                                          Integer reviewStatus, Integer reviewType, Integer contentType) {
        try {
            UserSensitiveRecord record = new UserSensitiveRecord();
            record.setUserId(userId);
            record.setSessionId(sessionId);
            record.setConversationId(conversationId);
            record.setSensitiveContent(sensitiveContent);
            record.setFilterType(filterType);
            record.setFilterReason(filterReason);
            record.setMatchedWords(matchedWords);
            record.setCreateTime(new Date());
            record.setProcessed(false);
            
            // 设置审核相关字段
            record.setReviewStatus(reviewStatus);
            record.setReviewType(reviewType);
            record.setContentType(contentType);
            
            // 设置用户IP和User-Agent
            if (request != null) {
                record.setUserIp(ServletUtils.getClientIP(request));
                record.setUserAgent(request.getHeader("User-Agent"));
            }
            
            userSensitiveRecordMapper.insert(record);
            log.info("记录敏感内容成功 - userId: {}, reviewType: {}, recordId: {}", userId, reviewType, record.getId());
            System.out.println("[RECORD-DEBUG] 创建审核记录 - recordId: " + record.getId() + 
                             ", reviewStatus: " + reviewStatus + ", reviewType: " + reviewType + ", contentType: " + contentType);
            return record.getId();
            
        } catch (Exception e) {
            log.error("记录敏感内容失败 - userId: {}, error: {}", userId, e.getMessage(), e);
            return null;
        }
    }

}