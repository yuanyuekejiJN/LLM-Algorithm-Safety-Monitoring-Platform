import type { SessionForm, SessionQuery, SessionVO } from './model';

import type { ID, IDS, PageResult } from '#/api/common';

import { commonExport } from '#/api/helper';
import { requestClient } from '#/api/request';

/**
 * 查询聊天消息列表
 * @param params
 * @returns 聊天消息列表
 */
export function sessionList(params?: SessionQuery) {
  return requestClient.get<PageResult<SessionVO>>('/system/session/list', {
    params,
  });
}

/**
 * 导出聊天消息列表
 * @param params
 * @returns 聊天消息列表
 */
export function sessionExport(params?: SessionQuery) {
  return commonExport('/system/session/export', params ?? {});
}

/**
 * 查询聊天消息详情
 * @param id id
 * @returns 聊天消息详情
 */
export function sessionInfo(id: ID) {
  return requestClient.get<SessionVO>(`/system/session/${id}`);
}

/**
 * 新增聊天消息
 * @param data
 * @returns void
 */
export function sessionAdd(data: SessionForm) {
  return requestClient.postWithMsg<void>('/system/session', data);
}

/**
 * 更新聊天消息
 * @param data
 * @returns void
 */
export function sessionUpdate(data: SessionForm) {
  return requestClient.putWithMsg<void>('/system/session', data);
}

/**
 * 删除聊天消息
 * @param id id
 * @returns void
 */
export function sessionRemove(id: ID | IDS) {
  return requestClient.deleteWithMsg<void>(`/system/session/${id}`);
}
