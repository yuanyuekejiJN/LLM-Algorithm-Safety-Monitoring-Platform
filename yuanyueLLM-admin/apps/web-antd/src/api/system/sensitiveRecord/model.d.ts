import type { BaseEntity, PageQuery } from '#/api/common';

/**
 * 风险等级类型
 */
export type RiskLevel = 'high' | 'medium' | 'low';

/**
 * 处理状态类型
 */
export type ProcessStatus = 'pending' | 'processed';

/**
 * 敏感记录列表查询参数
 */
export interface SensitiveRecordQuery extends PageQuery {
  /**
   * 用户名（模糊查询）
   */
  userName?: string;
  
  /**
   * 敏感词类型
   */
  sensitiveType?: string;
  
  /**
   * 处理状态
   */
  processStatus?: ProcessStatus;
  
  /**
   * 风险等级
   */
  riskLevel?: RiskLevel;
  
  /**
   * 触发时间-开始
   */
  triggerTimeBegin?: string;
  
  /**
   * 触发时间-结束
   */
  triggerTimeEnd?: string;
}

/**
 * 用户基本信息
 */
export interface UserBasicInfo {
  /**
   * 用户ID
   */
  userId: number;
  
  /**
   * 用户名
   */
  userName: string;
  
  /**
   * 昵称
   */
  nickName?: string;
  
  /**
   * 头像
   */
  avatar?: string;
  
  /**
   * 邮箱
   */
  email?: string;
}

/**
 * 敏感词信息
 */
export interface SensitiveWordInfo {
  /**
   * 敏感词ID
   */
  id: number;
  
  /**
   * 敏感词内容
   */
  word: string;
  
  /**
   * 敏感词类型
   */
  type: string;
  
  /**
   * 风险等级
   */
  riskLevel: RiskLevel;
  
  /**
   * 在内容中的位置
   */
  position: {
    start: number;
    end: number;
  };
}

/**
 * 处理记录
 */
export interface ProcessRecord {
  /**
   * 处理ID
   */
  id: number;
  
  /**
   * 处理人ID
   */
  processorId: number;
  
  /**
   * 处理人姓名
   */
  processorName: string;
  
  /**
   * 处理时间
   */
  processTime: string;
  
  /**
   * 处理动作
   */
  action: string;
  
  /**
   * 处理备注
   */
  remark?: string;
}

/**
 * 敏感记录列表返回数据
 */
export interface SensitiveRecordListVO {
  /**
   * 记录ID
   */
  id: string;
  
  /**
   * 用户ID
   */
  userId: string;
  
  /**
   * 用户名
   */
  userName: string;
  
  /**
   * 会话ID
   */
  sessionId?: string;
  
  /**
   * 对话ID
   */
  conversationId: string;
  
  /**
   * 敏感内容
   */
  sensitiveContent: string;
  
  /**
   * 过滤类型
   */
  filterType: number;
  
  /**
   * 过滤类型名称
   */
  filterTypeName: string;
  
  /**
   * 过滤原因
   */
  filterReason: string;
  
  /**
   * 匹配的敏感词
   */
  matchedWords: string;
  
  /**
   * 用户IP
   */
  userIp: string;
  
  /**
   * 用户代理
   */
  userAgent: string;
  
  /**
   * 创建时间
   */
  createTime: string;
  
  /**
   * 是否已处理
   */
  processed: boolean;
  
  /**
   * 处理状态名称
   */
  processedName: string;
}

/**
 * 敏感记录详情返回数据
 */
export interface SensitiveRecordDetailVO {
  /**
   * 记录ID
   */
  id: string;
  
  /**
   * 用户ID
   */
  userId: string;
  
  /**
   * 用户名
   */
  userName: string;
  
  /**
   * 会话ID
   */
  sessionId?: string;
  
  /**
   * 对话ID
   */
  conversationId: string;
  
  /**
   * 敏感内容
   */
  sensitiveContent: string;
  
  /**
   * 过滤类型
   */
  filterType: number;
  
  /**
   * 过滤类型名称
   */
  filterTypeName: string;
  
  /**
   * 过滤原因
   */
  filterReason: string;
  
  /**
   * 匹配的敏感词
   */
  matchedWords: string;
  
  /**
   * 用户IP
   */
  userIp: string;
  
  /**
   * 用户代理
   */
  userAgent: string;
  
  /**
   * 创建时间
   */
  createTime: string;
  
  /**
   * 是否已处理
   */
  processed: boolean;
  
  /**
   * 处理状态名称
   */
  processedName: string;
}

/**
 * 敏感记录统计数据
 */
export interface SensitiveRecordStatistics {
  /**
   * 总记录数
   */
  totalCount: number;
  
  /**
   * 未处理数量
   */
  pendingCount: number;
  
  /**
   * 今日新增
   */
  todayCount: number;
  
  /**
   * 风险等级分布
   */
  riskLevelDistribution: {
    high: number;
    medium: number;
    low: number;
  };
  
  /**
   * 敏感词类型分布
   */
  typeDistribution: Array<{
    type: string;
    count: number;
  }>;
}

/**
 * 批量标记为已处理的参数
 */
export interface MarkProcessedParam {
  /**
   * 记录ID列表
   */
  ids: string[];
  
  /**
   * 处理备注
   */
  remark?: string;
}