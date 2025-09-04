package org.ruoyi.domain.vo;

import com.alibaba.excel.annotation.ExcelIgnoreUnannotated;
import com.alibaba.excel.annotation.ExcelProperty;
import lombok.Data;

import java.io.Serial;
import java.io.Serializable;
import java.util.Date;

/**
 * 用户敏感记录视图对象 user_sensitive_record
 *
 * @author ageerle
 * @date 2025-08-30
 */
@Data
@ExcelIgnoreUnannotated
public class UserSensitiveRecordVo implements Serializable {

    @Serial
    private static final long serialVersionUID = 1L;

    /**
     * 主键
     */
    @ExcelProperty(value = "记录ID")
    private Long id;

    /**
     * 用户ID
     */
    @ExcelProperty(value = "用户ID")
    private Long userId;

    /**
     * 用户名
     */
    @ExcelProperty(value = "用户名")
    private String userName;

    /**
     * 会话ID
     */
    @ExcelProperty(value = "会话ID")
    private Long sessionId;

    /**
     * 会话组ID
     */
    @ExcelProperty(value = "会话组ID")
    private String conversationId;

    /**
     * 敏感内容
     */
    @ExcelProperty(value = "敏感内容")
    private String sensitiveContent;

    /**
     * 过滤类型(1:本地词库 2:火山云)
     */
    @ExcelProperty(value = "过滤类型")
    private Integer filterType;

    /**
     * 过滤类型名称
     */
    @ExcelProperty(value = "过滤方式")
    private String filterTypeName;

    /**
     * 拦截原因
     */
    @ExcelProperty(value = "拦截原因")
    private String filterReason;

    /**
     * 匹配到的敏感词
     */
    @ExcelProperty(value = "敏感词")
    private String matchedWords;

    /**
     * 用户IP
     */
    @ExcelProperty(value = "用户IP")
    private String userIp;

    /**
     * 用户代理
     */
    @ExcelProperty(value = "用户代理")
    private String userAgent;

    /**
     * 创建时间
     */
    @ExcelProperty(value = "拦截时间")
    private Date createTime;

    /**
     * 内容类型(1:用户输入 2:AI回复)
     */
    @ExcelProperty(value = "内容类型")
    private Integer contentType;

    /**
     * 内容类型名称
     */
    @ExcelProperty(value = "内容类型")
    private String contentTypeName;

    /**
     * 审核状态(0:无需审核 1:待审核 2:审核通过 3:审核拒绝)
     */
    @ExcelProperty(value = "审核状态")
    private Integer reviewStatus;

    /**
     * 审核状态名称
     */
    @ExcelProperty(value = "审核状态")
    private String reviewStatusName;

    /**
     * 审核类型(0:无 1:人工审核 2:AI审核)
     */
    @ExcelProperty(value = "审核类型")
    private Integer reviewType;

    /**
     * 审核类型名称
     */
    @ExcelProperty(value = "审核类型")
    private String reviewTypeName;

    /**
     * 审核时间
     */
    @ExcelProperty(value = "审核时间")
    private Date reviewTime;

    /**
     * 审核员ID
     */
    @ExcelProperty(value = "审核员ID")
    private Long reviewerId;

    /**
     * 审核员姓名
     */
    @ExcelProperty(value = "审核员")
    private String reviewerName;

    /**
     * 审核备注
     */
    @ExcelProperty(value = "审核备注")
    private String reviewRemark;

}