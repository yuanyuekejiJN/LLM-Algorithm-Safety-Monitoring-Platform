package org.ruoyi.service;

/**
 * Kimi AI审核服务接口
 *
 * @author ageerle
 * @date 2025-09-02
 */
public interface IKimiReviewService {

    /**
     * 同步审核内容
     *
     * @param content 待审核内容
     * @return 审核结果，true=通过，false=拒绝
     */
    ReviewResult reviewContent(String content);

    /**
     * 异步审核内容并处理结果
     *
     * @param content 待审核内容
     * @param userId 用户ID
     * @param sessionId 会话ID
     * @param conversationId 会话组ID
     * @param recordId 敏感记录ID
     */
    void asyncReviewAndNotify(String content, Long userId, Long sessionId, String conversationId, Long recordId);

    /**
     * 审核结果类
     */
    class ReviewResult {
        private boolean approved;
        private String reason;

        public ReviewResult(boolean approved, String reason) {
            this.approved = approved;
            this.reason = reason;
        }

        public static ReviewResult approved() {
            return new ReviewResult(true, null);
        }

        public static ReviewResult rejected(String reason) {
            return new ReviewResult(false, reason);
        }

        public boolean isApproved() {
            return approved;
        }

        public String getReason() {
            return reason;
        }
    }
}