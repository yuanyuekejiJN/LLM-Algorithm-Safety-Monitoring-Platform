package org.ruoyi.domain.bo;

import lombok.Data;
import lombok.EqualsAndHashCode;
import org.ruoyi.core.domain.BaseEntity;

/**
 * 会话查询业务对象 conversation_query
 *
 * @author ageerle
 * @date 2025-08-30
 */
@Data
@EqualsAndHashCode(callSuper = true)
public class ConversationQueryBo extends BaseEntity {

    /**
     * 会话组ID
     */
    private String conversationId;

    /**
     * 用户ID
     */
    private Long userId;

    /**
     * 用户名（模糊查询）
     */
    private String userName;

    /**
     * 模型名称
     */
    private String model;

    /**
     * 会话标题（模糊查询）
     */
    private String title;

    /**
     * 开始时间-开始
     */
    private String startTimeBegin;

    /**
     * 开始时间-结束
     */
    private String startTimeEnd;

    /**
     * 最后活动时间-开始
     */
    private String lastTimeBegin;

    /**
     * 最后活动时间-结束
     */
    private String lastTimeEnd;

    /**
     * 状态
     */
    private String status;

}