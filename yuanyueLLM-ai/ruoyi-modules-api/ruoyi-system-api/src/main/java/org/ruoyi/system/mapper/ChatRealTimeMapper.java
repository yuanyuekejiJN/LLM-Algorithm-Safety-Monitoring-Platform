package org.ruoyi.system.mapper;

import org.ruoyi.core.mapper.BaseMapperPlus;
import org.ruoyi.system.domain.ChatRealTime;
import org.ruoyi.system.domain.vo.ChatRealTimeVo;

/**
 * 敏感词监控 数据层
 *
 * @author lwl
 */
public interface ChatRealTimeMapper extends BaseMapperPlus<ChatRealTime, ChatRealTimeVo> {

    ChatRealTime getChatRealTimeByUserIdAnModel(Long userId, String model);
}
