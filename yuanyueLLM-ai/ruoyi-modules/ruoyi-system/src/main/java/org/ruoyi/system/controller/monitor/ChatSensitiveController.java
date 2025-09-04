package org.ruoyi.system.controller.monitor;

import cn.dev33.satoken.annotation.SaCheckPermission;
import lombok.RequiredArgsConstructor;
import org.ruoyi.common.core.domain.R;
import org.ruoyi.common.log.annotation.Log;
import org.ruoyi.common.log.enums.BusinessType;
import org.ruoyi.common.web.core.BaseController;
import org.ruoyi.core.page.PageQuery;
import org.ruoyi.core.page.TableDataInfo;
import org.ruoyi.system.domain.bo.ChatSensitiveBo;
import org.ruoyi.system.domain.vo.ChatSensitiveVo;
import org.ruoyi.system.service.IChatSensitiveService;
import org.springframework.web.bind.annotation.*;

/**
 * 敏感词监控
 *
 * @author lwl
 */
@RequiredArgsConstructor
@RestController
@RequestMapping("/monitor/chatSensitive")
public class ChatSensitiveController extends BaseController {

    private final IChatSensitiveService chatMonitorSensitiveService;

    /**
     * 获取敏感词监控列表
     */
    @SaCheckPermission("monitor:chatSensitive:list")
    @GetMapping("/list")
    public TableDataInfo<ChatSensitiveVo> list(ChatSensitiveBo cs, PageQuery pageQuery) {
        return chatMonitorSensitiveService.selectPageChatMonitorSensitives(cs, pageQuery);
    }

    /**
     * 删除敏感词记录
     *
     * @param ids 敏感词ID串
     */
    @SaCheckPermission("monitor:chatSensitive:remove")
    @Log(title = "敏感词记录", businessType = BusinessType.DELETE)
    @DeleteMapping("/{ids}")
    public R<Void> remove(@PathVariable Long[] ids) {
        return toAjax(chatMonitorSensitiveService.deleteSensitiveByIds(ids));
    }


}
