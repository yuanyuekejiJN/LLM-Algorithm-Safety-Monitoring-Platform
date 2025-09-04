package org.ruoyi.system.domain.vo;

import com.alibaba.excel.annotation.ExcelIgnoreUnannotated;
import io.github.linpeilie.annotations.AutoMapper;
import lombok.Data;
import org.ruoyi.system.domain.ChatSensitive;

import java.util.Date;

@Data
@ExcelIgnoreUnannotated
@AutoMapper(target = ChatSensitive.class)
public class ChatSensitiveVo {

    /**
     * 主键
     */
    private Long id;

    /**
     * 用户编号
     */
    private Long userId;

    /**
     * 模型
     */
    private String model;

    /**
     * 触发来源（0:用户；1：模型）
     */
    private int triggerSource;

    /**
     * 拦截语句
     */
    private String sensitiveContent;

    /**
     * 拦截方式
     */
    private String interception;

    /**
     * 触发次数
     */
    private Long triggersCount;

    /**
     * 最后一次触发时间
     */
    private Date lastTriggersTime;

    /**
     * 创建时间
     */
    private Date createTime;

    /**
     * 更新时间
     */
    private Date updateTime;

    /**
     * 备注
     */
    private String remark;

}
