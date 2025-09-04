package org.ruoyi.chat.controller.system;

import cn.dev33.satoken.annotation.SaCheckPermission;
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
import org.ruoyi.domain.bo.UserSensitiveRecordQueryBo;
import org.ruoyi.domain.vo.UserSensitiveRecordVo;
import org.ruoyi.service.IUserSensitiveRecordService;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * 用户敏感记录管理控制器
 *
 * @author ageerle
 * @date 2025-08-30
 */
@Slf4j
@Validated
@RequiredArgsConstructor
@RestController
@RequestMapping("/system/sensitiveRecord")
public class UserSensitiveRecordController extends BaseController {

    private final IUserSensitiveRecordService userSensitiveRecordService;

    /**
     * 查询敏感记录列表
     */
    @GetMapping("/list")
    @SaCheckPermission("system:sensitiveRecord:list")
    public TableDataInfo<UserSensitiveRecordVo> list(UserSensitiveRecordQueryBo bo, PageQuery pageQuery) {
        return userSensitiveRecordService.selectSensitiveRecordList(bo, pageQuery);
    }

    /**
     * 获取敏感记录详情
     */
    @GetMapping("/{id}")
    @SaCheckPermission("system:sensitiveRecord:query")
    public R<UserSensitiveRecordVo> getInfo(@PathVariable Long id) {
        UserSensitiveRecordVo record = userSensitiveRecordService.selectById(id);
        if (record == null) {
            return R.fail("记录不存在");
        }
        return R.ok(record);
    }

    /**
     * 删除敏感记录
     */
    @Log(title = "敏感记录管理", businessType = BusinessType.DELETE)
    @DeleteMapping("/{ids}")
    @SaCheckPermission("system:sensitiveRecord:remove")
    public R<Void> remove(@PathVariable @NotEmpty(message = "记录ID不能为空") Long[] ids) {
        Boolean result = userSensitiveRecordService.deleteByIds(ids);
        if (result) {
            return R.ok();
        } else {
            return R.fail("删除失败");
        }
    }

    /**
     * 导出敏感记录列表
     */
    @Log(title = "敏感记录管理", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    @SaCheckPermission("system:sensitiveRecord:export")
    public void export(UserSensitiveRecordQueryBo bo, HttpServletResponse response) {
        List<UserSensitiveRecordVo> list = userSensitiveRecordService.exportSensitiveRecordList(bo);
        ExcelUtil.exportExcel(list, "敏感记录数据", UserSensitiveRecordVo.class, response);
    }

    /**
     * 获取过滤类型统计
     */
    @GetMapping("/statistics")
    @SaCheckPermission("system:sensitiveRecord:query")
    public R<Object> getStatistics() {
        java.util.Map<String, Object> statistics = userSensitiveRecordService.getStatistics();
        return R.ok(statistics);
    }

}