package org.ruoyi.service;

import org.ruoyi.core.page.PageQuery;
import org.ruoyi.core.page.TableDataInfo;
import org.ruoyi.domain.bo.ConversationQueryBo;
import org.ruoyi.domain.vo.ConversationDetailVo;
import org.ruoyi.domain.vo.ConversationListVo;

import java.util.List;

/**
 * 会话管理Service接口
 *
 * @author ageerle
 * @date 2025-08-30
 */
public interface IConversationService {

    /**
     * 查询会话列表（分页）
     *
     * @param bo        查询条件
     * @param pageQuery 分页参数
     * @return 会话列表
     */
    TableDataInfo<ConversationListVo> selectConversationList(ConversationQueryBo bo, PageQuery pageQuery);

    /**
     * 查询会话详情
     *
     * @param conversationId 会话组ID
     * @return 会话详情
     */
    ConversationDetailVo selectConversationDetail(String conversationId);

    /**
     * 删除会话（包含所有session和message）
     *
     * @param conversationIds 会话组ID数组
     * @return 是否成功
     */
    Boolean deleteByConversationIds(String[] conversationIds);

    /**
     * 导出会话列表
     *
     * @param bo 查询条件
     * @return 导出数据
     */
    List<ConversationListVo> exportConversationList(ConversationQueryBo bo);

    /**
     * 获取所有模型列表（用于下拉选择）
     *
     * @return 模型列表
     */
    List<String> selectModelList();

}