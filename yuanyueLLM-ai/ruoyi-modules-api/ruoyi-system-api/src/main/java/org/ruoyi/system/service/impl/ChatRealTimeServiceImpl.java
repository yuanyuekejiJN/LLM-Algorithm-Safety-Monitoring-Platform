package org.ruoyi.system.service.impl;

import cn.hutool.core.util.ObjectUtil;
import com.baomidou.mybatisplus.core.conditions.Wrapper;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.core.toolkit.Wrappers;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import lombok.RequiredArgsConstructor;
import org.apache.commons.lang3.time.DateUtils;
import org.ruoyi.common.core.constant.UserConstants;
import org.ruoyi.common.core.utils.MapstructUtils;
import org.ruoyi.common.core.utils.StreamUtils;
import org.ruoyi.common.core.utils.StringUtils;
import org.ruoyi.common.satoken.utils.LoginHelper;
import org.ruoyi.core.page.PageQuery;
import org.ruoyi.core.page.TableDataInfo;
import org.ruoyi.helper.DataBaseHelper;
import org.ruoyi.system.domain.*;
import org.ruoyi.system.domain.bo.ChatRealTimeBo;
import org.ruoyi.system.domain.bo.SysUserBo;
import org.ruoyi.system.domain.vo.ChatRealTimeVo;
import org.ruoyi.system.mapper.ChatRealTimeMapper;
import org.ruoyi.system.mapper.SysUserMapper;
import org.ruoyi.system.service.IChatRealTimeService;
import org.springframework.stereotype.Service;

import java.util.*;

/**
 * 消息监控 业务层处理
 *
 * @author lwl
 */
@RequiredArgsConstructor
@Service
public class ChatRealTimeServiceImpl implements IChatRealTimeService {

    private final ChatRealTimeMapper chatRealTimeMapper;

    private final SysUserMapper sysUserMapper;

    @Override
    public TableDataInfo<ChatRealTimeVo> selectPageChatMonitorSensitives(ChatRealTimeBo cr, PageQuery pageQuery) {
        LambdaQueryWrapper<ChatRealTime> lqw = buildQueryWrapper(cr);
        Page<ChatRealTimeVo> page = chatRealTimeMapper.selectVoPage(pageQuery.build(), lqw);
        return TableDataInfo.build(page);
    }

    @Override
    public int deleteChatRealTimeByIds(Long[] ids) {
        return chatRealTimeMapper.deleteBatchIds(Arrays.asList(ids));
    }

    /**
     *
     * @param userId
     * @param model
     * @param msgType       0:正常消息；   1：敏感词消息
     * @param sendFrom      0:用户发送消息；1:模型返回消息
     * @return
     */
    @Override
    public Boolean  insertRealTimeData(Long userId, String model, int msgType, int sendFrom) {

        //获取用户信息
        SysUser sysUser = sysUserMapper.selectById(userId);

        if(null == sysUser){
            return true;
        }

        //获取当前次数
        ChatRealTime chatRealTime = chatRealTimeMapper.selectOne(
                new LambdaQueryWrapper<ChatRealTime>()
                        .eq(ChatRealTime::getUserId, userId)
                        .eq(ChatRealTime::getModel, model)
                        .last("limit 1"));

        boolean isExist = chatRealTime != null;

        if(isExist){
            //存在，执行更新操作

            //正常且用户发送消息
            Long sessionCount = (0==msgType && 0==sendFrom)?chatRealTime.getSessionCount()+1:chatRealTime.getSessionCount();
            //正常且模型发送消息
            Long messageCount = (0==msgType && 1==sendFrom)?chatRealTime.getMessageCount()+1:chatRealTime.getMessageCount();
            //用户触发敏感词
            Long userTriggersCount = (1==msgType && 0==sendFrom)?chatRealTime.getUserTriggersCount()+1:chatRealTime.getUserTriggersCount();
            //模型触发总消息数+1
            Long modelTriggersCount = (1==msgType && 1==sendFrom)?chatRealTime.getModelTriggersCount()+1:chatRealTime.getModelTriggersCount();

            chatRealTime.setStatus(sysUser.getStatus());
            chatRealTime.setSessionCount(sessionCount);
            chatRealTime.setMessageCount(messageCount);
            chatRealTime.setUserTriggersCount(userTriggersCount);
            chatRealTime.setModelTriggersCount(modelTriggersCount);
            chatRealTime.setUpdateTime(new Date());
            return chatRealTimeMapper.updateById(chatRealTime)>0;
        }else{

            //正常且用户发送消息初始化0
            Long sessionCount = (0==msgType && 0==sendFrom)?1L:0L;
            //正常且模型发送消息初始化0
            Long messageCount = (0==msgType && 1==sendFrom)?1L:0L;
            //用户触发敏感词初始化0
            Long userTriggersCount = (1==msgType && 0==sendFrom)?1L:0L;
            //模型触发敏感词初始化0
            Long modelTriggersCount = (1==msgType && 1==sendFrom)?1L:0L;

            //执行插入操作
            ChatRealTime chatRealTimePo = new ChatRealTime();
            chatRealTimePo.setUserId(userId);
            chatRealTimePo.setModel(model);
            chatRealTimePo.setStatus(sysUser.getStatus());
            chatRealTimePo.setSessionCount(sessionCount);
            chatRealTimePo.setMessageCount(messageCount);
            chatRealTimePo.setUserTriggersCount(userTriggersCount);
            chatRealTimePo.setModelTriggersCount(modelTriggersCount);
            chatRealTimePo.setCreateTime(new Date());
            return chatRealTimeMapper.insert(chatRealTimePo)>0;
        }
    }

    private LambdaQueryWrapper<ChatRealTime> buildQueryWrapper(ChatRealTimeBo bo) {
        LambdaQueryWrapper<ChatRealTime> lqw = Wrappers.lambdaQuery();
        lqw.like(ObjectUtil.isNotNull(bo.getUserId()), ChatRealTime::getUserId, bo.getUserId());
        lqw.like(StringUtils.isNotBlank(bo.getModel()), ChatRealTime::getModel, bo.getModel());
        return lqw;
    }
}
