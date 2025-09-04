import type { ChatRealTime } from './model';

import type { IDS, PageQuery } from '#/api/common';

import { requestClient } from '#/api/request';

enum Api {
  chatRealTimeList = '/monitor/chatRealTime/list',
  root = '/monitor/chatRealTime',
}

/**
 * 敏感词分页
 * @param params 分页参数
 * @returns 分页结果
 */
export function chatRealTimeList(params?: PageQuery) {
  return requestClient.get<ChatRealTime[]>(Api.chatRealTimeList, { params });
}

/**
 * 敏感词删除
 * @param ids
 */
export function chatRealTimeRemove(ids: IDS) {
  return requestClient.deleteWithMsg<void>(`${Api.root}/${ids}`);
}
