package org.ruoyi.mapper;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import org.apache.ibatis.annotations.Param;
import org.ruoyi.core.mapper.BaseMapperPlus;
import org.ruoyi.domain.UserSensitiveRecord;
import org.ruoyi.domain.bo.UserSensitiveRecordQueryBo;
import org.ruoyi.domain.vo.UserSensitiveRecordVo;

import java.util.List;
import java.util.Map;

/**
 * 用户敏感词拦截记录Mapper接口
 *
 * @author ageerle
 * @date 2025-08-30
 */
public interface UserSensitiveRecordMapper extends BaseMapperPlus<UserSensitiveRecord, UserSensitiveRecord> {

    /**
     * 查询敏感记录列表
     *
     * @param page 分页参数
     * @param bo 查询条件
     * @return 敏感记录列表
     */
    Page<UserSensitiveRecordVo> selectSensitiveRecordList(Page<UserSensitiveRecordVo> page, @Param("bo") UserSensitiveRecordQueryBo bo);

    /**
     * 查询敏感记录列表（不分页）
     *
     * @param bo 查询条件
     * @return 敏感记录列表
     */
    List<UserSensitiveRecordVo> selectSensitiveRecordListNoPage(@Param("bo") UserSensitiveRecordQueryBo bo);

    /**
     * 根据ID查询敏感记录详情
     *
     * @param id 记录ID
     * @return 敏感记录详情
     */
    UserSensitiveRecordVo selectSensitiveRecordById(@Param("id") Long id);

    /**
     * 获取统计信息
     *
     * @return 统计数据
     */
    Map<String, Object> selectStatistics();


}