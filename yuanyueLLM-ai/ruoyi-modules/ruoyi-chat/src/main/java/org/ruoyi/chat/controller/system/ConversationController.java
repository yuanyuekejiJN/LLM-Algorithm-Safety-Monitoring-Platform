package org.ruoyi.chat.controller.system;

import cn.dev33.satoken.annotation.SaCheckPermission;
import cn.dev33.satoken.annotation.SaIgnore;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.validation.constraints.NotEmpty;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.ruoyi.common.core.domain.R;
import org.ruoyi.common.excel.utils.ExcelUtil;
import org.ruoyi.common.log.annotation.Log;
import org.ruoyi.common.log.enums.BusinessType;
import org.ruoyi.common.web.core.BaseController;
import org.ruoyi.core.page.PageQuery;
import org.ruoyi.core.page.TableDataInfo;
import org.ruoyi.domain.bo.ConversationQueryBo;
import org.ruoyi.domain.vo.ConversationDetailVo;
import org.ruoyi.domain.vo.ConversationListVo;
import org.ruoyi.service.IConversationService;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * 会话管理控制器
 *
 * @author ageerle  
 * @date 2025-08-30
 */
@Slf4j
@Validated
@RequiredArgsConstructor
@RestController
@RequestMapping("/system/conversation")
public class ConversationController extends BaseController {

    private final IConversationService conversationService;

    /**
     * 查询会话列表
     */
    @GetMapping("/list")
    @SaCheckPermission("system:conversation:list")
    public TableDataInfo<ConversationListVo> list(ConversationQueryBo bo, PageQuery pageQuery) {
        return conversationService.selectConversationList(bo, pageQuery);
    }

    /**
     * 获取会话详情
     */
    @GetMapping("/{conversationId}")
    @SaCheckPermission("system:conversation:detail")
    public R<ConversationDetailVo> getInfo(@PathVariable String conversationId) {
        ConversationDetailVo detail = conversationService.selectConversationDetail(conversationId);
        if (detail == null) {
            return R.fail("会话不存在");
        }
        return R.ok(detail);
    }

    /**
     * 删除会话
     */
    @Log(title = "会话管理", businessType = BusinessType.DELETE)
    @DeleteMapping("/{conversationIds}")
    @SaCheckPermission("system:conversation:remove")
    public R<Void> remove(@PathVariable @NotEmpty(message = "会话ID不能为空") String[] conversationIds) {
        Boolean result = conversationService.deleteByConversationIds(conversationIds);
        if (result) {
            return R.ok();
        } else {
            return R.fail("删除失败");
        }
    }

    /**
     * 导出会话列表
     */
    @Log(title = "会话管理", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    @SaCheckPermission("system:conversation:export")
    public void export(ConversationQueryBo bo, HttpServletResponse response) {
        List<ConversationListVo> list = conversationService.exportConversationList(bo);
        ExcelUtil.exportExcel(list, "会话数据", ConversationListVo.class, response);
    }

    /**
     * 获取模型列表（用于下拉选择）
     */
    @GetMapping("/modelList")
    @SaIgnore  // 这个接口不需要权限
    public R<List<String>> getModelList() {
        List<String> modelList = conversationService.selectModelList();
        return R.ok(modelList);
    }

    /**
     * 获取会话统计信息
     */
    @GetMapping("/statistics")
    @SaCheckPermission("system:conversation:query")
    public R<Object> getStatistics() {
        // 可以添加统计信息，如总会话数、活跃用户数等
        ConversationQueryBo bo = new ConversationQueryBo();
        PageQuery pageQuery = new PageQuery(1, 1);
        TableDataInfo<ConversationListVo> result = conversationService.selectConversationList(bo, pageQuery);
        
        // 创建统计数据对象
        java.util.Map<String, Object> statistics = new java.util.HashMap<>();
        statistics.put("totalCount", result.getTotal());
        
        return R.ok(statistics);
    }

}