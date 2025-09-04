import type { BaseEntity, PageQuery } from '#/api/common';

export interface SessionVO {
  /**
   * 主键
   */
  id: number | string;

  /**
   * 用户id
   */
  userId: number | string;

  /**
   * 模型
   */
  model: string;

  /**
   * 消息标题
   */
  sessionTitle?: string;

  /**
   * 消息内容
   */
  sessionContent: string;

  /**
   * 备注
   */
  remark: string;
}

export interface SessionForm extends BaseEntity {
  /**
   * 主键
   */
  id?: number | string;

  /**
   * 用户id
   */
  userId?: number | string;

  /**
   * 模型名称
   */
  model?: string;

  /**
   * 消息标题
   */
  sessionTitle?: string;

  /**
   * 消息内容
   */
  sessionContent?: string;

  /**
   * 备注
   */
  remark?: string;
}

export interface SessionQuery extends PageQuery {
  /**
   * 主键
   */
  id?: number | string;

  /**
   * 用户id
   */
  userId?: number | string;

  /**
   * 模型名称
   */
  model?: string;

  /**
   * 消息标题
   */
  sessionTitle?: string;

  /**
   * 消息内容
   */
  sessionContent?: string;

  /**
   * 日期范围参数
   */
  params?: any;
}
