package org.ruoyi.system.domain.bo;

import com.baomidou.mybatisplus.annotation.TableField;
import com.fasterxml.jackson.annotation.JsonInclude;
import io.github.linpeilie.annotations.AutoMapper;
import lombok.Data;
import lombok.NoArgsConstructor;
import org.ruoyi.system.domain.ChatSensitive;

import java.util.Date;
import java.util.HashMap;
import java.util.Map;

@Data
@NoArgsConstructor
@AutoMapper(target = ChatSensitive.class, reverseConvertGenerate = false)
public class ChatRealTimeBo {

    /**
     * 用户编号
     */
    private Long id;

    /**
     * 用户编号
     */
    private Long userId;

    /**
     * 使用的模型
     */
    private String model;

    /**
     * 用户账号状态
     */
    private String status;

    /**
     * 用户发送消息数
     */
    private Long sessionCount;

    /**
     * 模型返回信息数
     */
    private Long messageCount;

    /**
     * 模型触发敏感词数
     */
    private Long userTriggersCount;

    /**
     * 模型触发敏感词数
     */
    private Long modelTriggersCount;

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
