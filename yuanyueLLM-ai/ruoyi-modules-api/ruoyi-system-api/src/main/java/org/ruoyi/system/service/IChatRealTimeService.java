package org.ruoyi.system.service;

import org.ruoyi.core.page.PageQuery;
import org.ruoyi.core.page.TableDataInfo;
import org.ruoyi.system.domain.bo.ChatRealTimeBo;
import org.ruoyi.system.domain.vo.ChatRealTimeVo;

/**
 * 敏感词监控 业务层
 *
 * @author lwl
 */
public interface IChatRealTimeService {

    TableDataInfo<ChatRealTimeVo> selectPageChatMonitorSensitives(ChatRealTimeBo cs, PageQuery pageQuery);

    int deleteChatRealTimeByIds(Long[] ids);

    Boolean insertRealTimeData(Long userId, String model, int msgType, int sendFrom);
}
