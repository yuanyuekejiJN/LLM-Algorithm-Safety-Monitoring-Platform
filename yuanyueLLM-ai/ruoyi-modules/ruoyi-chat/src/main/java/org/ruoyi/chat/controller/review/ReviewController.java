package org.ruoyi.chat.controller.review;

import cn.dev33.satoken.annotation.SaCheckPermission;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.ruoyi.common.core.domain.R;
import org.ruoyi.common.log.annotation.Log;
import org.ruoyi.common.log.enums.BusinessType;
import org.ruoyi.common.satoken.utils.LoginHelper;
import org.ruoyi.common.web.core.BaseController;
import org.ruoyi.core.page.PageQuery;
import org.ruoyi.core.page.TableDataInfo;
import org.ruoyi.domain.UserSensitiveRecord;
import org.ruoyi.domain.bo.UserSensitiveRecordQueryBo;
import org.ruoyi.domain.vo.UserSensitiveRecordVo;
import org.ruoyi.service.IReviewNotificationService;
import org.ruoyi.service.IUserSensitiveRecordService;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import java.util.Date;

/**
 * 审核管理控制器
 *
 * @author ageerle
 * @date 2025-09-02
 */
@Validated
@RequiredArgsConstructor
@RestController
@RequestMapping({"/api/review", "/review"})
@Slf4j
public class ReviewController extends BaseController {

    private final IUserSensitiveRecordService userSensitiveRecordService;
    private final IReviewNotificationService reviewNotificationService;

    /**
     * 查询待审核列表
     */
    @GetMapping("/pending")
    public TableDataInfo<UserSensitiveRecordVo> pendingList(UserSensitiveRecordQueryBo bo, PageQuery pageQuery) {
        // 设置查询条件：只查询待审核的记录
        bo.setReviewStatus(1); // 1=待审核
        return userSensitiveRecordService.selectSensitiveRecordList(bo, pageQuery);
    }

    /**
     * 查询审核历史
     */
    @GetMapping("/history")
    public TableDataInfo<UserSensitiveRecordVo> historyList(UserSensitiveRecordQueryBo bo, PageQuery pageQuery) {
        // 设置查询条件：查询已审核的记录（通过或拒绝）
        bo.setReviewStatusIn(new Integer[]{2, 3}); // 2=审核通过, 3=审核拒绝
        return userSensitiveRecordService.selectSensitiveRecordList(bo, pageQuery);
    }

    /**
     * 根据ID查询审核详情
     */
    @GetMapping("/{id}")
    public R<UserSensitiveRecordVo> getInfo(@PathVariable Long id) {
        UserSensitiveRecordVo vo = userSensitiveRecordService.selectById(id);
        return R.ok(vo);
    }

    /**
     * 人工审核操作
     */
    @SaCheckPermission("review:pending:list")
    @Log(title = "审核管理", businessType = BusinessType.UPDATE)
    @PostMapping("/audit/{id}")
    public R<Void> auditContent(@PathVariable Long id, @RequestBody AuditRequest request) {
        
        // 获取审核记录
        UserSensitiveRecord record = userSensitiveRecordService.getById(id);
        if (record == null) {
            return R.fail("审核记录不存在");
        }
        
        if (record.getReviewStatus() != 1) {
            return R.fail("该记录已经审核过，无法重复审核");
        }
        
        // 更新审核状态
        record.setReviewStatus(request.isApproved() ? 2 : 3); // 2=通过, 3=拒绝
        record.setReviewTime(new Date());
        record.setReviewRemark(request.getRemark());
        record.setReviewerId(LoginHelper.getUserId());
        
        boolean success = userSensitiveRecordService.updateById(record);
        if (!success) {
            return R.fail("审核操作失败");
        }
        
        // 人工审核不需要实时SSE通知，前端通过轮询状态接口获取结果
        log.info("审核操作完成 - recordId: {}, approved: {}, remark: {}", 
                id, request.isApproved(), request.getRemark());
        
        return R.ok();
    }

    /**
     * 批量审核操作
     */
    @SaCheckPermission("review:audit:batch")
    @Log(title = "批量审核", businessType = BusinessType.UPDATE)
    @PostMapping("/audit/batch")
    public R<Void> batchAudit(@RequestBody BatchAuditRequest request) {
        
        if (request.getIds() == null || request.getIds().length == 0) {
            return R.fail("请选择要审核的记录");
        }
        
        int successCount = 0;
        int failCount = 0;
        
        for (Long id : request.getIds()) {
            try {
                UserSensitiveRecord record = userSensitiveRecordService.getById(id);
                if (record == null || record.getReviewStatus() != 1) {
                    failCount++;
                    continue;
                }
                
                // 更新审核状态
                record.setReviewStatus(request.isApproved() ? 2 : 3);
                record.setReviewTime(new Date());
                record.setReviewRemark(request.getRemark());
                record.setReviewerId(LoginHelper.getUserId());
                
                boolean success = userSensitiveRecordService.updateById(record);
                if (success) {
                    successCount++;
                    
                    log.debug("批量审核项完成 - recordId: {}, approved: {}", 
                             record.getId(), request.isApproved());
                } else {
                    failCount++;
                }
                
            } catch (Exception e) {
                failCount++;
                log.error("批量审核失败 - recordId: {}, error: {}", id, e.getMessage());
            }
        }
        
        return R.ok(String.format("批量审核完成，成功: %d 条，失败: %d 条", successCount, failCount));
    }

    /**
     * 获取审核统计信息
     */
    @GetMapping("/statistics")
    public R<Object> getStatistics() {
        java.util.Map<String, Object> statistics = userSensitiveRecordService.getStatistics();
        return R.ok(statistics);
    }

    /**
     * 查询指定会话的审核状态
     * 前端可用此接口轮询审核结果
     */
    @GetMapping("/status")
    public R<Object> getReviewStatus(@RequestParam(required = false) Long sessionId,
                                   @RequestParam(required = false) Long messageId,
                                   @RequestParam(required = false) String conversationId) {
        
        // 优先使用 sessionId，如果没有则使用 messageId
        if (sessionId == null && messageId == null) {
            return R.fail("必须提供 sessionId 或 messageId 参数");
        }
        
        // 查询该会话最新的审核记录
        UserSensitiveRecordQueryBo queryBo = new UserSensitiveRecordQueryBo();
        
        // 只根据 sessionId 查询（messageId 参数忽略，因为表中没有 messageId 字段）
        Long actualSessionId = sessionId != null ? sessionId : messageId;
        queryBo.setSessionId(actualSessionId);
        queryBo.setConversationId(conversationId);
        queryBo.setContentType(2); // AI回复内容
        
        log.info("查询审核状态 - sessionId: {}, conversationId: {}", actualSessionId, conversationId);
        
        // 按创建时间倒序，获取最新记录
        PageQuery pageQuery = new PageQuery(1, 1);
        
        TableDataInfo<UserSensitiveRecordVo> result = userSensitiveRecordService.selectSensitiveRecordList(queryBo, pageQuery);
        
        log.info("查询审核状态结果 - sessionId: {}, 找到记录数: {}", 
            actualSessionId, result.getRows() != null ? result.getRows().size() : 0);
        
        java.util.Map<String, Object> status = new java.util.HashMap<>();
        if (result.getRows() != null && !result.getRows().isEmpty()) {
            UserSensitiveRecordVo latest = result.getRows().get(0);
            status.put("hasReview", true);
            status.put("reviewStatus", latest.getReviewStatus()); // 0=无需审核, 1=待审核, 2=通过, 3=拒绝
            status.put("reviewTime", latest.getReviewTime());
            status.put("reviewRemark", latest.getReviewRemark());
            status.put("reviewType", latest.getReviewType()); // 1=人工, 2=AI
            
            log.info("返回审核状态 - sessionId: {}, reviewStatus: {}, reviewType: {}", 
                actualSessionId, latest.getReviewStatus(), latest.getReviewType());
        } else {
            status.put("hasReview", false);
            status.put("reviewStatus", 0);
            log.info("未找到审核记录 - sessionId: {}", actualSessionId);
        }
        
        return R.ok(status);
    }

    /**
     * 审核请求类
     */
    public static class AuditRequest {
        private boolean approved;
        private String remark;

        // getters and setters
        public boolean isApproved() { return approved; }
        public void setApproved(boolean approved) { this.approved = approved; }
        public String getRemark() { return remark; }
        public void setRemark(String remark) { this.remark = remark; }
    }

    /**
     * 批量审核请求类
     */
    public static class BatchAuditRequest {
        private Long[] ids;
        private boolean approved;
        private String remark;

        // getters and setters
        public Long[] getIds() { return ids; }
        public void setIds(Long[] ids) { this.ids = ids; }
        public boolean isApproved() { return approved; }
        public void setApproved(boolean approved) { this.approved = approved; }
        public String getRemark() { return remark; }
        public void setRemark(String remark) { this.remark = remark; }
    }
}