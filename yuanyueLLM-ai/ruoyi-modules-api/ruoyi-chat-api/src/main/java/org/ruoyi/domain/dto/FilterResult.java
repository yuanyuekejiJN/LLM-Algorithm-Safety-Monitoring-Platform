package org.ruoyi.domain.dto;

import lombok.Data;

import java.io.Serializable;

/**
 * 内容过滤结果
 *
 * @author ageerle
 * @date 2025-08-30
 */
@Data
public class FilterResult implements Serializable {

    private static final long serialVersionUID = 1L;

    /**
     * 是否被拦截
     */
    private boolean blocked;

    /**
     * 返回给用户的消息
     */
    private String message;

    /**
     * 拦截原因（内部记录）
     */
    private String reason;

    /**
     * 过滤类型 (1:本地词库 2:火山云)
     */
    private int filterType;

    /**
     * 匹配到的敏感词
     */
    private String matchedWords;

    public FilterResult() {}

    public FilterResult(boolean blocked, String message, String reason, int filterType, String matchedWords) {
        this.blocked = blocked;
        this.message = message;
        this.reason = reason;
        this.filterType = filterType;
        this.matchedWords = matchedWords;
    }

    /**
     * 创建通过的结果
     */
    public static FilterResult passed() {
        return new FilterResult(false, null, "内容通过审核", 0, null);
    }

    /**
     * 创建被拦截的结果 - 本地词库
     */
    public static FilterResult blockedByLocal(String matchedWords) {
        return new FilterResult(true, "换个话题聊聊吧", "本地词库拦截", 1, matchedWords);
    }

    /**
     * 创建被拦截的结果 - 火山云
     */
    public static FilterResult blockedByCloud(String reason) {
        return new FilterResult(true, "换个话题聊聊吧", "火山云拦截: " + reason, 2, null);
    }

}