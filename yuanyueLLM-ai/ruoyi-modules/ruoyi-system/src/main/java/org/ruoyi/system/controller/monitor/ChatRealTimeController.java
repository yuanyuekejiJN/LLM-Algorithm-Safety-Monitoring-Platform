package org.ruoyi.system.controller.monitor;

import cn.dev33.satoken.annotation.SaCheckPermission;
import lombok.RequiredArgsConstructor;
import org.ruoyi.common.core.domain.R;
import org.ruoyi.common.log.annotation.Log;
import org.ruoyi.common.log.enums.BusinessType;
import org.ruoyi.common.web.core.BaseController;
import org.ruoyi.core.page.PageQuery;
import org.ruoyi.core.page.TableDataInfo;
import org.ruoyi.system.domain.bo.ChatRealTimeBo;
import org.ruoyi.system.domain.vo.ChatRealTimeVo;
import org.ruoyi.system.service.IChatRealTimeService;
import org.springframework.web.bind.annotation.*;

/**
 * 消息监控
 *
 * @author lwl
 */
@RequiredArgsConstructor
@RestController
@RequestMapping("/monitor/chatRealTime")
public class ChatRealTimeController extends BaseController {

    private final IChatRealTimeService chatRealTimeService;

    /**
     * 获取敏感词监控列表
     */
    @SaCheckPermission("monitor:chatRealTime:list")
    @GetMapping("/list")
    public TableDataInfo<ChatRealTimeVo> list(ChatRealTimeBo cs, PageQuery pageQuery) {
        return chatRealTimeService.selectPageChatMonitorSensitives(cs, pageQuery);
    }

    /**
     * 删除敏感词记录
     *
     * @param ids 敏感词ID串
     */
    @SaCheckPermission("monitor:chatRealTime:remove")
    @Log(title = "敏感词记录", businessType = BusinessType.DELETE)
    @DeleteMapping("/{ids}")
    public R<Void> remove(@PathVariable Long[] ids) {
        return toAjax(chatRealTimeService.deleteChatRealTimeByIds(ids));
    }


}
