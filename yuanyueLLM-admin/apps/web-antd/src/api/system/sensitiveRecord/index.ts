import type {
  MarkProcessedParam,
  SensitiveRecordDetailVO,
  SensitiveRecordListVO,
  SensitiveRecordQuery,
  SensitiveRecordStatistics,
} from './model';

import type { IDS, PageResult } from '#/api/common';

import { commonExport } from '#/api/helper';
import { requestClient } from '#/api/request';

/**
 * 查询敏感记录列表
 * @param params 查询参数
 * @returns 敏感记录列表
 */
export function sensitiveRecordList(params?: SensitiveRecordQuery) {
  return requestClient.get<PageResult<SensitiveRecordListVO>>('/system/sensitiveRecord/list', {
    params,
  });
}

/**
 * 获取敏感记录详情
 * @param id 记录ID
 * @returns 敏感记录详情
 */
export function sensitiveRecordDetail(id: string) {
  return requestClient.get<SensitiveRecordDetailVO>(`/system/sensitiveRecord/${id}`);
}

/**
 * 删除敏感记录
 * @param ids 记录ID数组（逗号分隔字符串）
 * @returns void
 */
export function sensitiveRecordRemove(ids: IDS) {
  return requestClient.deleteWithMsg<void>(`/system/sensitiveRecord/${ids}`);
}

/**
 * 导出敏感记录列表
 * @param params 查询参数
 * @returns Excel文件下载
 */
export function sensitiveRecordExport(params?: SensitiveRecordQuery) {
  return commonExport('/system/sensitiveRecord/export', params ?? {});
}

/**
 * 获取敏感记录统计信息
 * @returns 统计数据
 */
export function getSensitiveRecordStatistics() {
  return requestClient.get<SensitiveRecordStatistics>('/system/sensitiveRecord/statistics');
}

/**
 * 批量标记为已处理
 * @param data 标记参数
 * @returns void
 */
export function markProcessed(data: MarkProcessedParam) {
  return requestClient.postWithMsg<void>(`/system/sensitiveRecord/markProcessed/${data.ids.join(',')}`, {
    remark: data.remark,
  });
}

/**
 * 获取敏感词类型列表
 * @returns 敏感词类型列表
 */
export function getSensitiveTypeList() {
  return requestClient.get<string[]>('/system/sensitiveRecord/types');
}