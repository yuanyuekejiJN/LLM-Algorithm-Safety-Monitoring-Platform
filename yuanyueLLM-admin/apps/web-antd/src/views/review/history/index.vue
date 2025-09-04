<script setup lang="ts">
import type { VbenFormProps } from '@vben/common-ui';

import type { VxeGridProps } from '#/adapter/vxe-table';
import type { ReviewHistoryVO } from '#/api/review/model';

import { Page } from '@vben/common-ui';

import { 
  Avatar, 
  Card, 
  Space, 
  Tag, 
  Tooltip,
} from 'ant-design-vue';

import { useVbenVxeGrid } from '#/adapter/vxe-table';
import { reviewHistoryList } from '#/api/review';

import { columns, querySchema } from './data';

const formOptions: VbenFormProps = {
  commonConfig: {
    labelWidth: 80,
    componentProps: {
      allowClear: true,
    },
  },
  schema: querySchema(),
  wrapperClass: 'grid-cols-1 md:grid-cols-2 lg:grid-cols-3 xl:grid-cols-4',
  fieldMappingTime: [
    [
      'reviewTime',
      ['reviewTimeBegin', 'reviewTimeEnd'],
      ['YYYY-MM-DD 00:00:00', 'YYYY-MM-DD 23:59:59'],
    ],
  ],
};

const gridOptions: VxeGridProps = {
  columns,
  height: 'auto',
  keepSource: true,
  pagerConfig: {},
  proxyConfig: {
    ajax: {
      query: async ({ page }, formValues = {}) => {
        return await reviewHistoryList({
          pageNum: page.currentPage,
          pageSize: page.pageSize,
          ...formValues,
        });
      },
    },
  },
  rowConfig: {
    keyField: 'id',
  },
  id: 'review-history-index',
};

const [BasicTable] = useVbenVxeGrid({
  formOptions,
  gridOptions,
});

// 获取内容类型颜色
const getContentTypeColor = (type: number) => {
  const colors = {
    1: 'blue',    // 用户输入
    2: 'green',   // AI回复
  };
  return colors[type as keyof typeof colors] || 'default';
};

// 获取审核状态颜色
const getReviewStatusColor = (status: number) => {
  const colors = {
    0: 'default',   // 无需审核
    1: 'warning',   // 待审核
    2: 'success',   // 审核通过
    3: 'error',     // 审核拒绝
  };
  return colors[status as keyof typeof colors] || 'default';
};

// 获取过滤类型颜色
const getFilterTypeColor = (type: number) => {
  const colors = {
    1: 'red',     // 本地词库
    2: 'orange',  // 火山云
    3: 'blue',    // AI检测
    4: 'purple',  // 自定义规则
  };
  return colors[type as keyof typeof colors] || 'default';
};

// 格式化处理时长
const formatProcessingTime = (minutes: number) => {
  if (minutes < 60) {
    return `${Math.round(minutes)}分钟`;
  }
  const hours = Math.round(minutes / 60);
  if (hours < 24) {
    return `${hours}小时`;
  }
  const days = Math.round(hours / 24);
  return `${days}天`;
};
</script>

<template>
  <Page :auto-content-height="true">
    <!-- 表格 -->
    <BasicTable table-title="审核历史">
      <template #contentType="{ row }">
        <Tag :color="getContentTypeColor(row.contentType)">
          {{ row.contentTypeName }}
        </Tag>
      </template>

      <template #content="{ row }">
        <div class="content-wrapper">
          <Tooltip :title="row?.sensitiveContent || '暂无内容'" placement="topLeft">
            <div class="max-w-xs truncate">
              {{ row?.sensitiveContent || '暂无内容' }}
            </div>
          </Tooltip>
          <div class="text-xs text-gray-500 mt-1">
            长度: {{ (row?.sensitiveContent || '').length }} 字符
          </div>
        </div>
      </template>
      
      <template #reviewStatus="{ row }">
        <Tag :color="getReviewStatusColor(row?.reviewStatus)">
          {{ row?.reviewStatusName || '未知状态' }}
        </Tag>
      </template>
      
      <template #reviewer="{ row }">
        <Space v-if="row?.reviewerName">
          <Avatar :size="24">{{ row?.reviewerName.charAt(0) }}</Avatar>
          <span>{{ row?.reviewerName }}</span>
        </Space>
        <span v-else class="text-gray-400">-</span>
      </template>
      
      <template #filterType="{ row }">
        <Tag :color="getFilterTypeColor(row?.filterType)">
          {{ row?.filterTypeName || '未知类型' }}
        </Tag>
      </template>
      
      <template #reviewRemark="{ row }">
        <Tooltip v-if="row?.reviewRemark" :title="row?.reviewRemark" placement="topLeft">
          <div class="max-w-xs truncate">
            {{ row?.reviewRemark }}
          </div>
        </Tooltip>
        <span v-else class="text-gray-400">-</span>
      </template>
      
      <template #reviewTime="{ row }">
        <span>{{ row?.reviewTime || '-' }}</span>
      </template>
      
      <template #createTime="{ row }">
        <span>{{ row?.createTime || '-' }}</span>
      </template>
      
      <template #userInfo="{ row }">
        <Space>
          <Avatar :size="24">{{ (row?.userName || 'U').charAt(0) }}</Avatar>
          <div>
            <div class="font-medium">{{ row?.userName || '未知用户' }}</div>
            <div class="text-sm text-gray-500">ID: {{ row?.userId }}</div>
          </div>
        </Space>
      </template>
      
      <template #matchedWords="{ row }">
        <Tag color="red" v-if="row?.matchedWords">
          {{ row?.matchedWords }}
        </Tag>
        <span v-else class="text-gray-400">-</span>
      </template>
    </BasicTable>
  </Page>
</template>

<style scoped>
.max-w-xs {
  max-width: 20rem;
}

.truncate {
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.content-wrapper {
  min-height: 40px;
  display: flex;
  flex-direction: column;
  justify-content: center;
}
</style>