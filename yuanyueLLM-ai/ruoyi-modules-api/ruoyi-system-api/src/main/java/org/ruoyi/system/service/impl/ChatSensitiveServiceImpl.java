package org.ruoyi.system.service.impl;

import cn.hutool.core.util.ObjectUtil;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.toolkit.Wrappers;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import lombok.RequiredArgsConstructor;
import org.ruoyi.common.core.utils.MapstructUtils;
import org.ruoyi.common.core.utils.StringUtils;
import org.ruoyi.core.page.PageQuery;
import org.ruoyi.core.page.TableDataInfo;
import org.ruoyi.system.domain.ChatSensitive;
import org.ruoyi.system.domain.bo.ChatSensitiveBo;
import org.ruoyi.system.domain.vo.ChatSensitiveVo;
import org.ruoyi.system.mapper.ChatSensitiveMapper;
import org.ruoyi.system.service.IChatSensitiveService;
import org.springframework.stereotype.Service;

import java.util.Arrays;
import java.util.Date;

/**
 * 敏感词监控 业务层处理
 *
 * @author lwl
 */
@RequiredArgsConstructor
@Service
public class ChatSensitiveServiceImpl implements IChatSensitiveService {

    private final ChatSensitiveMapper chatMonitorSensitiveMapper;

    @Override
    public TableDataInfo<ChatSensitiveVo> selectPageChatMonitorSensitives(ChatSensitiveBo cs, PageQuery pageQuery) {
        LambdaQueryWrapper<ChatSensitive> lqw = buildQueryWrapper(cs);
        Page<ChatSensitiveVo> page = chatMonitorSensitiveMapper.selectVoPage(pageQuery.build(), lqw);
        return TableDataInfo.build(page);
    }

    @Override
    public int deleteSensitiveByIds(Long[] ids) {
        return chatMonitorSensitiveMapper.deleteBatchIds(Arrays.asList(ids));
    }

    @Override
    public Boolean insertSensitivePrompt(Long userId, String prompt, String model, int triggerSource, String type) {
        ChatSensitiveBo bo = new ChatSensitiveBo();
        bo.setUserId(userId);
        bo.setModel(model);
        bo.setTriggerSource(triggerSource);
        bo.setSensitiveContent(prompt);
        bo.setInterception(type);
        bo.setLastTriggersTime(new Date());
        bo.setCreateTime(new Date());
        ChatSensitive add = MapstructUtils.convert(bo, ChatSensitive.class);
        boolean flag = chatMonitorSensitiveMapper.insert(add) > 0;
        if (flag) {
            bo.setId(add.getId());
        }
        return flag;
    }

    private LambdaQueryWrapper<ChatSensitive> buildQueryWrapper(ChatSensitiveBo bo) {
        LambdaQueryWrapper<ChatSensitive> lqw = Wrappers.lambdaQuery();
        lqw.eq(ObjectUtil.isNotNull(bo.getUserId()), ChatSensitive::getUserId, bo.getUserId());
        lqw.like(StringUtils.isNotBlank(bo.getModel()), ChatSensitive::getModel, bo.getModel());
        lqw.like(StringUtils.isNotBlank(bo.getInterception()), ChatSensitive::getInterception, bo.getInterception());
        lqw.orderByDesc(ChatSensitive::getCreateTime);
        return lqw;
    }
}
