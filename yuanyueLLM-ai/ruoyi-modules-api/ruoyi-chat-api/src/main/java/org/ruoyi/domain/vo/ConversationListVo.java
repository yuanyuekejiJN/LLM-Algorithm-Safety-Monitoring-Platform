package org.ruoyi.domain.vo;

import com.alibaba.excel.annotation.ExcelIgnoreUnannotated;
import com.alibaba.excel.annotation.ExcelProperty;
import lombok.Data;

import java.io.Serial;
import java.io.Serializable;
import java.util.Date;

/**
 * 会话管理列表视图对象 conversation_list
 *
 * @author ageerle
 * @date 2025-08-30
 */
@Data
@ExcelIgnoreUnannotated
public class ConversationListVo implements Serializable {

    @Serial
    private static final long serialVersionUID = 1L;

    /**
     * 会话组ID
     */
    @ExcelProperty(value = "会话组ID")
    private String conversationId;

    /**
     * 会话标题
     */
    @ExcelProperty(value = "会话标题")
    private String title;

    /**
     * 用户名
     */
    @ExcelProperty(value = "用户名")
    private String userName;

    /**
     * 用户ID
     */
    @ExcelProperty(value = "用户ID")
    private Long userId;

    /**
     * 模型名称
     */
    @ExcelProperty(value = "模型")
    private String model;

    /**
     * 包含的session数量
     */
    @ExcelProperty(value = "对话轮数")
    private Integer sessionCount;

    /**
     * 包含的message数量
     */
    @ExcelProperty(value = "消息数量")
    private Integer messageCount;

    /**
     * 会话开始时间(最早的session时间)
     */
    @ExcelProperty(value = "开始时间")
    private Date startTime;

    /**
     * 最后活动时间(最晚的session时间)
     */
    @ExcelProperty(value = "最后活动时间")
    private Date lastTime;

    /**
     * 状态
     */
    @ExcelProperty(value = "状态")
    private String status;

    /**
     * 备注
     */
    @ExcelProperty(value = "备注")
    private String remark;

}