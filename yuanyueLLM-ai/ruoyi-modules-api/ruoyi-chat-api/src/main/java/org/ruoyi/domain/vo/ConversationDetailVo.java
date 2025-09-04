package org.ruoyi.domain.vo;

import lombok.Data;

import java.io.Serial;
import java.io.Serializable;
import java.util.Date;
import java.util.List;

/**
 * 会话详情视图对象 conversation_detail
 *
 * @author ageerle
 * @date 2025-08-30
 */
@Data
public class ConversationDetailVo implements Serializable {

    @Serial
    private static final long serialVersionUID = 1L;

    /**
     * 会话组ID
     */
    private String conversationId;

    /**
     * 会话标题
     */
    private String title;

    /**
     * 用户名
     */
    private String userName;

    /**
     * 用户ID
     */
    private Long userId;

    /**
     * 模型名称
     */
    private String model;

    /**
     * 会话开始时间
     */
    private Date startTime;

    /**
     * 最后活动时间
     */
    private Date lastTime;

    /**
     * 对话轮数
     */
    private Integer sessionCount;

    /**
     * 消息数量
     */
    private Integer messageCount;

    /**
     * 会话内的所有对话
     */
    private List<SessionDetailVo> sessions;

    /**
     * 单个对话详情
     */
    @Data
    public static class SessionDetailVo implements Serializable {

        @Serial
        private static final long serialVersionUID = 1L;

        /**
         * 会话ID
         */
        private Long sessionId;

        /**
         * 会话标题
         */
        private String sessionTitle;

        /**
         * 用户输入内容
         */
        private String sessionContent;

        /**
         * 创建时间
         */
        private Date createTime;

        /**
         * 对应的AI回答
         */
        private List<ChatMessageVo> messages;
    }
}