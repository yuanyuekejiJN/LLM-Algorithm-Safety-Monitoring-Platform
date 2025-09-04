import type { Sensitive } from './model';

import type { IDS, PageQuery } from '#/api/common';

import { requestClient } from '#/api/request';

enum Api {
  chatSensitiveList = '/monitor/chatSensitive/list',
  root = '/monitor/chatSensitive',
}

/**
 * 敏感词分页
 * @param params 分页参数
 * @returns 分页结果
 */
export function chatSensitiveList(params?: PageQuery) {
  return requestClient.get<Sensitive[]>(Api.chatSensitiveList, { params });
}

/**
 * 敏感词删除
 * @param ids
 */
export function chatSensitiveRemove(ids: IDS) {
  return requestClient.deleteWithMsg<void>(`${Api.root}/${ids}`);
}
