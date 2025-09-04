package org.ruoyi.system.service;

import org.ruoyi.core.page.PageQuery;
import org.ruoyi.core.page.TableDataInfo;
import org.ruoyi.system.domain.bo.ChatSensitiveBo;
import org.ruoyi.system.domain.vo.ChatSensitiveVo;

/**
 * 敏感词监控 业务层
 *
 * @author lwl
 */
public interface IChatSensitiveService {

    TableDataInfo<ChatSensitiveVo> selectPageChatMonitorSensitives(ChatSensitiveBo cs, PageQuery pageQuery);

    int deleteSensitiveByIds(Long[] ids);

    Boolean insertSensitivePrompt(Long userId, String prompt, String model, int triggerSource, String type);
}
