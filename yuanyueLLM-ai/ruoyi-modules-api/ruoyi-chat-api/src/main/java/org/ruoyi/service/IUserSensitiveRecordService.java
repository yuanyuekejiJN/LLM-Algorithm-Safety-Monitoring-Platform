package org.ruoyi.service;

import jakarta.servlet.http.HttpServletRequest;
import org.ruoyi.core.page.PageQuery;
import org.ruoyi.core.page.TableDataInfo;
import org.ruoyi.domain.UserSensitiveRecord;
import org.ruoyi.domain.bo.UserSensitiveRecordQueryBo;
import org.ruoyi.domain.vo.UserSensitiveRecordVo;

import java.util.List;
import java.util.Map;

/**
 * 用户敏感词拦截记录Service接口
 *
 * @author ageerle
 * @date 2025-08-30
 */
public interface IUserSensitiveRecordService {

    /**
     * 记录敏感内容拦截
     *
     * @param userId 用户ID
     * @param sensitiveContent 敏感内容
     * @param filterType 过滤类型(1:本地词库 2:火山云)
     * @param filterReason 拦截原因
     * @param matchedWords 匹配到的敏感词
     * @param request HTTP请求对象
     * @return 是否记录成功
     */
    boolean recordSensitiveContent(Long userId, String sensitiveContent, Integer filterType, 
                                 String filterReason, String matchedWords, HttpServletRequest request);

    /**
     * 记录敏感内容拦截（带会话信息）
     *
     * @param userId 用户ID
     * @param sessionId 会话ID
     * @param conversationId 会话组ID
     * @param sensitiveContent 敏感内容
     * @param filterType 过滤类型
     * @param filterReason 拦截原因
     * @param matchedWords 匹配到的敏感词
     * @param request HTTP请求对象
     * @return 是否记录成功
     */
    boolean recordSensitiveContentWithSession(Long userId, Long sessionId, String conversationId,
                                            String sensitiveContent, Integer filterType,
                                            String filterReason, String matchedWords, 
                                            HttpServletRequest request);

    /**
     * 新增敏感词记录
     *
     * @param record 敏感词记录
     * @return 是否成功
     */
    boolean insertUserSensitiveRecord(UserSensitiveRecord record);

    /**
     * 查询敏感记录列表
     *
     * @param bo 查询条件
     * @param pageQuery 分页参数
     * @return 敏感记录列表
     */
    TableDataInfo<UserSensitiveRecordVo> selectSensitiveRecordList(UserSensitiveRecordQueryBo bo, PageQuery pageQuery);

    /**
     * 根据ID查询敏感记录详情
     *
     * @param id 记录ID
     * @return 敏感记录详情
     */
    UserSensitiveRecordVo selectById(Long id);

    /**
     * 批量删除敏感记录
     *
     * @param ids 记录ID数组
     * @return 是否删除成功
     */
    Boolean deleteByIds(Long[] ids);

    /**
     * 导出敏感记录列表
     *
     * @param bo 查询条件
     * @return 敏感记录列表
     */
    List<UserSensitiveRecordVo> exportSensitiveRecordList(UserSensitiveRecordQueryBo bo);

    /**
     * 获取统计信息
     *
     * @return 统计数据
     */
    Map<String, Object> getStatistics();


    /**
     * 根据ID获取敏感记录（用于审核）
     *
     * @param id 记录ID
     * @return 敏感记录
     */
    UserSensitiveRecord getById(Long id);

    /**
     * 更新敏感记录
     *
     * @param record 敏感记录
     * @return 是否更新成功
     */
    Boolean updateById(UserSensitiveRecord record);

    /**
     * 记录敏感内容拦截（带审核信息）
     *
     * @param userId 用户ID
     * @param sessionId 会话ID
     * @param conversationId 会话组ID
     * @param sensitiveContent 敏感内容
     * @param filterType 过滤类型(1:本地词库 2:火山云)
     * @param filterReason 拦截原因
     * @param matchedWords 匹配到的敏感词
     * @param request HTTP请求对象
     * @param reviewStatus 审核状态
     * @param reviewType 审核类型
     * @param contentType 内容类型
     * @return 记录ID
     */
    Long recordSensitiveContentWithSessionForReview(Long userId, Long sessionId, String conversationId,
                                                   String sensitiveContent, Integer filterType, String filterReason, 
                                                   String matchedWords, HttpServletRequest request,
                                                   Integer reviewStatus, Integer reviewType, Integer contentType);

}