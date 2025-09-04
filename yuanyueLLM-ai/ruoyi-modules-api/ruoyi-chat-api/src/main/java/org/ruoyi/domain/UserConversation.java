package org.ruoyi.domain;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.io.Serial;
import java.io.Serializable;
import java.util.Date;

/**
 * 用户会话对象 user_conversations
 *
 * @author ageerle
 * @date 2025-08-30
 */
@Data
@TableName("user_conversations")
public class UserConversation implements Serializable {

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
     * 会话标题
     */
    private String conversationTitle;

    /**
     * 会话组ID
     */
    private String conversationId;

    /**
     * 关联的chat_session ID
     */
    private Long sessionId;

    /**
     * 是否为当前活跃会话(0:否 1:是)
     */
    private Integer isCurrent;

    /**
     * 排序权重
     */
    private Integer sortOrder;

    /**
     * 创建时间
     */
    private Date createTime;

    /**
     * 更新时间
     */
    private Date updateTime;

}