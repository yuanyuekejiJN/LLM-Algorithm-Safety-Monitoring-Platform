import type { BaseEntity, PageQuery } from '#/api/common';

/**
 * 审核状态类型
 */
export type ReviewStatus = 'pending' | 'approved' | 'rejected';

/**
 * 内容类型
 */
export type ContentType = 'conversation' | 'sensitive' | 'user_report' | 'other';

/**
 * 审核优先级
 */
export type ReviewPriority = 'high' | 'medium' | 'low';

/**
 * 待审核列表查询参数
 */
export interface ReviewPendingQuery extends PageQuery {
  /**
   * 内容类型
   */
  contentType?: ContentType;
  
  /**
   * 优先级
   */
  priority?: ReviewPriority;
  
  /**
   * 关键词搜索
   */
  keyword?: string;
  
  /**
   * 创建时间-开始
   */
  createTimeBegin?: string;
  
  /**
   * 创建时间-结束
   */
  createTimeEnd?: string;
}

/**
 * 审核历史查询参数
 */
export interface ReviewHistoryQuery extends PageQuery {
  /**
   * 审核人
   */
  auditorName?: string;
  
  /**
   * 审核状态
   */
  status?: 'approved' | 'rejected';
  
  /**
   * 内容类型
   */
  contentType?: ContentType;
  
  /**
   * 审核时间-开始
   */
  auditTimeBegin?: string;
  
  /**
   * 审核时间-结束
   */
  auditTimeEnd?: string;
}

/**
 * 待审核记录
 */
export interface ReviewPendingVO {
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
  userIp?: string;
  
  /**
   * 用户代理
   */
  userAgent?: string;
  
  /**
   * 创建时间
   */
  createTime: string;
  
  /**
   * 内容类型
   */
  contentType: number;
  
  /**
   * 内容类型名称
   */
  contentTypeName: string;
  
  /**
   * 审核状态
   */
  reviewStatus: number;
  
  /**
   * 审核状态名称
   */
  reviewStatusName: string;
  
  /**
   * 审核类型
   */
  reviewType: number;
  
  /**
   * 审核类型名称
   */
  reviewTypeName: string;
  
  /**
   * 审核时间
   */
  reviewTime?: string;
  
  /**
   * 审核人ID
   */
  reviewerId?: string;
  
  /**
   * 审核人姓名
   */
  reviewerName?: string;
  
  /**
   * 审核备注
   */
  reviewRemark?: string;
}

/**
 * 审核历史记录
 */
export interface ReviewHistoryVO {
  /**
   * 审核ID
   */
  id: string;
  
  /**
   * 内容类型
   */
  contentType: ContentType;
  
  /**
   * 内容类型名称
   */
  contentTypeName: string;
  
  /**
   * 源内容ID
   */
  sourceId: string;
  
  /**
   * 审核内容
   */
  content: string;
  
  /**
   * 审核标题
   */
  title?: string;
  
  /**
   * 审核状态
   */
  status: 'approved' | 'rejected';
  
  /**
   * 审核状态名称
   */
  statusName: string;
  
  /**
   * 审核人ID
   */
  auditorId: string;
  
  /**
   * 审核人姓名
   */
  auditorName: string;
  
  /**
   * 审核时间
   */
  auditTime: string;
  
  /**
   * 审核备注
   */
  remark?: string;
  
  /**
   * 创建时间
   */
  createTime: string;
  
  /**
   * 处理时长（分钟）
   */
  processingMinutes: number;
}

/**
 * 审核操作参数
 */
export interface ReviewAuditParam {
  /**
   * 是否通过审核
   */
  approved: boolean;
  
  /**
   * 审核备注
   */
  remark?: string;
}

/**
 * 批量审核参数
 */
export interface ReviewBatchAuditParam {
  /**
   * 审核ID列表
   */
  ids: string[];
  
  /**
   * 是否通过审核
   */
  approved: boolean;
  
  /**
   * 审核备注
   */
  remark?: string;
}

/**
 * 审核统计数据
 */
export interface ReviewStatistics {
  /**
   * 待审核总数
   */
  pendingTotal: number;
  
  /**
   * 今日新增待审核
   */
  todayPending: number;
  
  /**
   * 高优先级待审核
   */
  highPriorityCount: number;
  
  /**
   * 超时未处理（超过24小时）
   */
  overdueCount: number;
  
  /**
   * 本月审核通过数
   */
  monthlyApproved: number;
  
  /**
   * 本月审核拒绝数
   */
  monthlyRejected: number;
  
  /**
   * 平均处理时长（小时）
   */
  avgProcessingHours: number;
}