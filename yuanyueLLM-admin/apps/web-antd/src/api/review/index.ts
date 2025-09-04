import type { 
  ReviewPendingQuery,
  ReviewHistoryQuery, 
  ReviewPendingVO,
  ReviewHistoryVO,
  ReviewAuditParam,
  ReviewBatchAuditParam,
  ReviewStatistics
} from './model';

import { requestClient } from '#/api/request';

/**
 * 查询待审核列表
 */
export async function reviewPendingList(params?: ReviewPendingQuery) {
  return requestClient.get<{
    total: number;
    rows: ReviewPendingVO[];
  }>('/review/pending', { params });
}

/**
 * 查询审核历史
 */
export async function reviewHistoryList(params?: ReviewHistoryQuery) {
  return requestClient.get<{
    total: number;
    rows: ReviewHistoryVO[];
  }>('/review/history', { params });
}

/**
 * 人工审核操作
 */
export async function reviewAudit(id: string, data: ReviewAuditParam) {
  return requestClient.post<void>(`/review/audit/${id}`, data);
}

/**
 * 批量审核
 */
export async function reviewBatchAudit(data: ReviewBatchAuditParam) {
  return requestClient.post<void>('/review/audit/batch', data);
}

/**
 * 获取审核统计数据
 */
export async function getReviewStatistics() {
  return requestClient.get<ReviewStatistics>('/review/statistics');
}