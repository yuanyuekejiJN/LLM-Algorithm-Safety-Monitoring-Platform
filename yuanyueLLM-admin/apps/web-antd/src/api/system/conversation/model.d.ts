import type { BaseEntity, PageQuery } from '#/api/common';

/**
 * 会话列表查询参数
 */
export interface ConversationQuery extends PageQuery {
  /**
   * 会话组ID
   */
  conversationId?: string;
  
  /**
   * 用户ID
   */
  userId?: number;
  
  /**
   * 用户名（模糊查询）
   */
  userName?: string;
  
  /**
   * 模型名称
   */
  model?: string;
  
  /**
   * 会话标题（模糊查询）
   */
  title?: string;
  
  /**
   * 开始时间-开始
   */
  startTimeBegin?: string;
  
  /**
   * 开始时间-结束
   */
  startTimeEnd?: string;
  
  /**
   * 最后活动时间-开始
   */
  lastTimeBegin?: string;
  
  /**
   * 最后活动时间-结束
   */
  lastTimeEnd?: string;
  
  /**
   * 状态
   */
  status?: string;
}

/**
 * 会话列表返回数据
 */
export interface ConversationListVO {
  /**
   * 会话组ID
   */
  conversationId: string;
  
  /**
   * 会话标题
   */
  title: string;
  
  /**
   * 用户名
   */
  userName: string;
  
  /**
   * 用户ID
   */
  userId: number;
  
  /**
   * 模型名称
   */
  model: string;
  
  /**
   * 对话轮数
   */
  sessionCount: number;
  
  /**
   * 消息数量
   */
  messageCount: number;
  
  /**
   * 开始时间
   */
  startTime: string;
  
  /**
   * 最后活动时间
   */
  lastTime: string;
  
  /**
   * 状态
   */
  status: string;
  
  /**
   * 备注
   */
  remark?: string;
}

/**
 * 会话内的单个对话
 */
export interface SessionItem {
  /**
   * 会话ID
   */
  sessionId: number;
  
  /**
   * 会话标题
   */
  sessionTitle: string;
  
  /**
   * 用户输入内容
   */
  sessionContent: string;
  
  /**
   * 创建时间
   */
  createTime: string;
  
  /**
   * 对应的AI回答
   */
  messages: MessageItem[];
}

/**
 * AI回答消息
 */
export interface MessageItem {
  /**
   * 消息ID
   */
  id: number;
  
  /**
   * 消息内容
   */
  content: string;
  
  /**
   * 消息类型
   */
  type: string;
  
  /**
   * 创建时间
   */
  createTime: string;
}

/**
 * 会话详情返回数据
 */
export interface ConversationDetailVO {
  /**
   * 会话组ID
   */
  conversationId: string;
  
  /**
   * 会话标题
   */
  title: string;
  
  /**
   * 用户名
   */
  userName: string;
  
  /**
   * 用户ID
   */
  userId: number;
  
  /**
   * 模型名称
   */
  model: string;
  
  /**
   * 会话开始时间
   */
  startTime: string;
  
  /**
   * 最后活动时间
   */
  lastTime: string;
  
  /**
   * 对话轮数
   */
  sessionCount: number;
  
  /**
   * 消息数量
   */
  messageCount: number;
  
  /**
   * 会话内的所有对话
   */
  sessions: SessionItem[];
}

/**
 * 会话统计数据
 */
export interface ConversationStatistics {
  /**
   * 总会话数
   */
  totalCount: number;
}