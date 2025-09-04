package org.ruoyi.domain;

import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.io.Serial;
import java.io.Serializable;
import java.util.Date;

/**
 * 用户敏感词拦截记录对象 user_sensitive_records
 *
 * @author ageerle
 * @date 2025-08-30
 */
@Data
@TableName("user_sensitive_records")
public class UserSensitiveRecord implements Serializable {

    @Serial
    private static final long serialVersionUID = 1L;

    /**
     * 主键
     */
    @TableId(value = "id")
    private Long id;

    /**
     * 用户ID
     */
    private Long userId;

    /**
     * 会话ID
     */
    private Long sessionId;

    /**
     * 会话组ID
     */
    private String conversationId;

    /**
     * 敏感内容
     */
    private String sensitiveContent;

    /**
     * 过滤类型(1:本地词库 2:火山云)
     */
    private Integer filterType;

    /**
     * 拦截原因
     */
    private String filterReason;

    /**
     * 匹配到的敏感词
     */
    private String matchedWords;

    /**
     * 用户IP
     */
    private String userIp;

    /**
     * 用户代理
     */
    private String userAgent;

    /**
     * 创建时间
     */
    private Date createTime;

    /**
     * 是否已处理(0:未处理 1:已处理)
     */
    private Boolean processed;

    /**
     * 审核状态(0=无需审核,1=待审核,2=审核通过,3=审核拒绝)
     */
    private Integer reviewStatus;

    /**
     * 审核类型(0=无,1=人工审核,2=AI审核)
     */
    private Integer reviewType;

    /**
     * 审核员ID
     */
    private Long reviewerId;

    /**
     * 审核时间
     */
    private Date reviewTime;

    /**
     * 审核备注
     */
    private String reviewRemark;

    /**
     * 内容类型(1=用户输入,2=AI回复)
     */
    private Integer contentType;

}