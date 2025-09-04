import type {
  ConversationDetailVO,
  ConversationListVO,
  ConversationQuery,
  ConversationStatistics,
} from './model';

import type { IDS, PageResult } from '#/api/common';

import { commonExport } from '#/api/helper';
import { requestClient } from '#/api/request';

/**
 * 查询会话列表
 * @param params 查询参数
 * @returns 会话列表
 */
export function conversationList(params?: ConversationQuery) {
  return requestClient.get<PageResult<ConversationListVO>>('/system/conversation/list', {
    params,
  });
}

/**
 * 获取会话详情
 * @param conversationId 会话组ID
 * @returns 会话详情
 */
export function conversationDetail(conversationId: string) {
  return requestClient.get<ConversationDetailVO>(`/system/conversation/${conversationId}`);
}

/**
 * 删除会话
 * @param conversationIds 会话ID数组（逗号分隔字符串）
 * @returns void
 */
export function conversationRemove(conversationIds: IDS) {
  return requestClient.deleteWithMsg<void>(`/system/conversation/${conversationIds}`);
}

/**
 * 导出会话列表
 * @param params 查询参数
 * @returns Excel文件下载
 */
export function conversationExport(params?: ConversationQuery) {
  return commonExport('/system/conversation/export', params ?? {});
}

/**
 * 获取模型列表
 * @returns 模型名称列表
 */
export function getModelList() {
  return requestClient.get<string[]>('/system/conversation/modelList');
}

/**
 * 获取会话统计信息
 * @returns 会话统计数据
 */
export function getConversationStatistics() {
  return requestClient.get<ConversationStatistics>('/system/conversation/statistics');
}