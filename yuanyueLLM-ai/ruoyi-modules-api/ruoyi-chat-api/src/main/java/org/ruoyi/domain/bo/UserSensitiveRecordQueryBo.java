package org.ruoyi.domain.bo;

import lombok.Data;
import lombok.EqualsAndHashCode;
import org.ruoyi.core.domain.BaseEntity;

/**
 * 用户敏感记录查询业务对象 user_sensitive_record_query
 *
 * @author ageerle
 * @date 2025-08-30
 */
@Data
@EqualsAndHashCode(callSuper = true)
public class UserSensitiveRecordQueryBo extends BaseEntity {

    /**
     * 用户ID
     */
    private Long userId;

    /**
     * 用户名（模糊查询）
     */
    private String userName;

    /**
     * 会话ID
     */
    private Long sessionId;

    /**
     * 会话组ID
     */
    private String conversationId;

    /**
     * 过滤类型(1:本地词库 2:火山云)
     */
    private Integer filterType;

    /**
     * 敏感内容（模糊查询）
     */
    private String sensitiveContent;

    /**
     * 匹配到的敏感词（模糊查询）
     */
    private String matchedWords;

    /**
     * 用户IP
     */
    private String userIp;

    /**
     * 创建时间-开始
     */
    private String createTimeBegin;

    /**
     * 创建时间-结束
     */
    private String createTimeEnd;

    /**
     * 是否已处理
     */
    private Boolean processed;

    /**
     * 审核状态(0=无需审核,1=待审核,2=审核通过,3=审核拒绝)
     */
    private Integer reviewStatus;

    /**
     * 审核状态数组（用于批量查询）
     */
    private Integer[] reviewStatusIn;

    /**
     * 审核类型(0=无,1=人工审核,2=AI审核)
     */
    private Integer reviewType;

    /**
     * 内容类型(1=用户输入,2=AI回复)
     */
    private Integer contentType;

    /**
     * 审核员ID
     */
    private Long reviewerId;

    /**
     * 审核时间-开始
     */
    private String reviewTimeBegin;

    /**
     * 审核时间-结束
     */
    private String reviewTimeEnd;

}