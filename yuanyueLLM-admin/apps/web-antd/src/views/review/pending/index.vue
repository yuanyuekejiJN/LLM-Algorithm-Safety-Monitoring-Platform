<script setup lang="ts">
import type { VbenFormProps } from '@vben/common-ui';

import type { VxeGridProps } from '#/adapter/vxe-table';
import type { ReviewStatistics, ReviewPendingVO } from '#/api/review/model';

import { computed, onMounted, ref } from 'vue';

import { Page, useVbenModal } from '@vben/common-ui';
import { $t } from '@vben/locales';
import { getVxePopupContainer } from '@vben/utils';

import { 
  Avatar, 
  Button,
  Card, 
  Col, 
  Modal, 
  Popconfirm, 
  Row, 
  Space, 
  Statistic, 
  Tag, 
  Tooltip,
  Input,
} from 'ant-design-vue';

import { useVbenVxeGrid, vxeCheckboxChecked } from '#/adapter/vxe-table';
import {
  getReviewStatistics,
  reviewAudit,
  reviewBatchAudit,
  reviewPendingList,
} from '#/api/review';

import { columns, querySchema } from './data';

// 统计数据
const statistics = ref<ReviewStatistics>({
  pendingTotal: 0,
  todayPending: 0,
  highPriorityCount: 0,
  overdueCount: 0,
  monthlyApproved: 0,
  monthlyRejected: 0,
  avgProcessingHours: 0,
});

const loading = ref(false);

// 审核模态框
const [AuditModal, auditModalApi] = useVbenModal({
  title: '审核操作',
  width: 500,
});

// 批量审核模态框
const [BatchAuditModal, batchAuditModalApi] = useVbenModal({
  title: '批量审核',
  width: 500,
});

const auditRemark = ref('');
const batchAuditRemark = ref('');
const currentAuditId = ref('');
const auditAction = ref<'approve' | 'reject'>('approve');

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
      'createTime',
      ['createTimeBegin', 'createTimeEnd'],
      ['YYYY-MM-DD 00:00:00', 'YYYY-MM-DD 23:59:59'],
    ],
  ],
};

const gridOptions: VxeGridProps = {
  checkboxConfig: {
    highlight: true,
    reserve: true,
  },
  columns,
  height: 'auto',
  keepSource: true,
  pagerConfig: {},
  proxyConfig: {
    ajax: {
      query: async ({ page }, formValues = {}) => {
        return await reviewPendingList({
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
  id: 'review-pending-index',
};

const [BasicTable, tableApi] = useVbenVxeGrid({
  formOptions,
  gridOptions,
});

// 审核操作
function handleAudit(row: ReviewPendingVO, action: 'approve' | 'reject') {
  currentAuditId.value = row.id;
  auditAction.value = action;
  auditRemark.value = '';
  auditModalApi.open();
}

// 确认审核
async function confirmAudit() {
  await reviewAudit(currentAuditId.value, {
    approved: auditAction.value === 'approve',
    remark: auditRemark.value,
  });
  
  auditModalApi.close();
  await tableApi.query();
  await loadStatistics();
}

// 批量审核
function handleBatchAudit(action: 'approve' | 'reject') {
  const rows = tableApi.grid.getCheckboxRecords();
  
  if (rows.length === 0) {
    Modal.warning({
      title: '提示',
      content: '请选择要审核的记录',
    });
    return;
  }
  
  auditAction.value = action;
  batchAuditRemark.value = '';
  batchAuditModalApi.open();
}

// 确认批量审核
async function confirmBatchAudit() {
  const rows = tableApi.grid.getCheckboxRecords();
  const ids = rows.map((row: ReviewPendingVO) => row.id);
  
  await reviewBatchAudit({
    ids,
    approved: auditAction.value === 'approve',
    remark: batchAuditRemark.value,
  });
  
  batchAuditModalApi.close();
  await tableApi.query();
  await loadStatistics();
}

// 加载统计数据
async function loadStatistics() {
  try {
    loading.value = true;
    const data = await getReviewStatistics();
    if (data) {
      statistics.value = {
        pendingTotal: data.pendingTotal || 0,
        todayPending: data.todayPending || 0,
        highPriorityCount: data.highPriorityCount || 0,
        overdueCount: data.overdueCount || 0,
        monthlyApproved: data.monthlyApproved || 0,
        monthlyRejected: data.monthlyRejected || 0,
        avgProcessingHours: data.avgProcessingHours || 0,
      };
    }
  } catch (error) {
    console.error('加载审核统计数据失败:', error);
  } finally {
    loading.value = false;
  }
}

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
    2: 'orange',  // 云端检测
    3: 'blue',    // AI检测
    4: 'purple',  // 自定义规则
  };
  return colors[type as keyof typeof colors] || 'default';
};

// 获取优先级颜色
const getPriorityColor = (priority: string) => {
  if (!priority) return 'default';
  const colors = {
    high: 'error',
    medium: 'warning',
    low: 'success',
  };
  return colors[priority as keyof typeof colors] || 'default';
};

// 获取优先级文本
const getPriorityText = (priority: string) => {
  if (!priority) return '未知';
  const texts = {
    high: '高',
    medium: '中',
    low: '低',
  };
  return texts[priority as keyof typeof texts] || priority;
};

// 格式化等待时长
const formatWaitingTime = (hours: number) => {
  if (!hours || hours < 0) return '0分钟';
  if (hours < 1) {
    return `${Math.round(hours * 60)}分钟`;
  }
  if (hours < 24) {
    return `${Math.round(hours)}小时`;
  }
  return `${Math.round(hours / 24)}天`;
};

onMounted(() => {
  loadStatistics();
});
</script>

<template>
  <Page :auto-content-height="true">
    <!-- 统计卡片 -->
    <Row :gutter="16" class="mb-4" v-if="!loading">
      <Col :span="4">
        <Card>
          <Statistic
            :value="statistics?.pendingTotal || 0"
            title="待审核总数"
            :value-style="{ color: '#1890ff' }"
          />
        </Card>
      </Col>
      <Col :span="4">
        <Card>
          <Statistic
            :value="statistics?.todayPending || 0"
            title="今日新增"
            :value-style="{ color: '#52c41a' }"
          />
        </Card>
      </Col>
      <Col :span="4">
        <Card>
          <Statistic
            :value="statistics?.highPriorityCount || 0"
            title="高优先级"
            :value-style="{ color: '#ff4d4f' }"
          />
        </Card>
      </Col>
      <Col :span="4">
        <Card>
          <Statistic
            :value="statistics?.overdueCount || 0"
            title="超时未处理"
            :value-style="{ color: '#f5222d' }"
          />
        </Card>
      </Col>
      <Col :span="4">
        <Card>
          <Statistic
            :value="statistics?.monthlyApproved || 0"
            title="本月通过"
            :value-style="{ color: '#52c41a' }"
          />
        </Card>
      </Col>
      <Col :span="4">
        <Card>
          <Statistic
            :value="statistics?.monthlyRejected || 0"
            title="本月拒绝"
            :value-style="{ color: '#ff4d4f' }"
          />
        </Card>
      </Col>
    </Row>

    <!-- 加载状态 -->
    <Row v-if="loading" class="mb-4">
      <Col :span="24" class="text-center py-8">
        <a-spin size="large" />
      </Col>
    </Row>

    <!-- 表格 -->
    <BasicTable table-title="待审核列表">
      <template #toolbar-tools>
        <Space>
          <Button
            :disabled="!vxeCheckboxChecked(tableApi)"
            type="primary"
            v-access:code="['review:audit:batch']"
            @click="handleBatchAudit('approve')"
          >
            批量通过
          </Button>
          <Button
            :disabled="!vxeCheckboxChecked(tableApi)"
            danger
            type="primary"
            v-access:code="['review:audit:batch']"
            @click="handleBatchAudit('reject')"
          >
            批量拒绝
          </Button>
        </Space>
      </template>
      
      <template #contentType="{ row }">
        <Tag :color="getContentTypeColor(row?.contentType)">
          {{ row?.contentTypeName || '未知类型' }}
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
      
      <template #matchedWords="{ row }">
        <Tag color="red" v-if="row?.matchedWords">
          {{ row?.matchedWords }}
        </Tag>
        <span v-else class="text-gray-400">-</span>
      </template>
      
      <template #filterType="{ row }">
        <Tag :color="getFilterTypeColor(row?.filterType)">
          {{ row?.filterTypeName || '未知类型' }}
        </Tag>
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
      
      <template #reviewStatus="{ row }">
        <Tag :color="getReviewStatusColor(row?.reviewStatus)">
          {{ row?.reviewStatusName || '未知状态' }}
        </Tag>
      </template>
      
      <template #reviewTime="{ row }">
        <span>{{ row?.reviewTime || '-' }}</span>
      </template>
      
      <template #createTime="{ row }">
        <span>{{ row?.createTime || '-' }}</span>
      </template>
      
      <template #action="{ row }">
        <Space v-if="row">
          <Button
            type="primary"
            size="small"
            v-access:code="['review:audit']"
            @click.stop="() => handleAudit(row, 'approve')"
          >
            通过
          </Button>
          <Button
            danger
            size="small"
            v-access:code="['review:audit']"
            @click.stop="() => handleAudit(row, 'reject')"
          >
            拒绝
          </Button>
        </Space>
      </template>
    </BasicTable>

    <!-- 审核模态框 -->
    <AuditModal>
      <div class="p-4">
        <div class="mb-4 text-center">
          <div class="text-lg font-medium mb-2">
            确认{{ auditAction === 'approve' ? '通过' : '拒绝' }}此审核？
          </div>
        </div>
        <div class="mb-4">
          <label class="block text-sm font-medium mb-2">审核备注</label>
          <Input.TextArea
            v-model:value="auditRemark"
            :rows="4"
            :placeholder="auditAction === 'approve' ? '请输入通过理由（可选）' : '请输入拒绝理由'"
          />
        </div>
        <div class="flex justify-end space-x-2">
          <Button @click="auditModalApi.close()">取消</Button>
          <Button 
            :type="auditAction === 'approve' ? 'primary' : 'danger'"
            @click="confirmAudit"
          >
            确认{{ auditAction === 'approve' ? '通过' : '拒绝' }}
          </Button>
        </div>
      </div>
    </AuditModal>

    <!-- 批量审核模态框 -->
    <BatchAuditModal>
      <div class="p-4">
        <div class="mb-4 text-center">
          <div class="text-lg font-medium mb-2">
            确认批量{{ auditAction === 'approve' ? '通过' : '拒绝' }}选中的审核记录？
          </div>
        </div>
        <div class="mb-4">
          <label class="block text-sm font-medium mb-2">批量审核备注</label>
          <Input.TextArea
            v-model:value="batchAuditRemark"
            :rows="4"
            :placeholder="auditAction === 'approve' ? '请输入批量通过理由（可选）' : '请输入批量拒绝理由'"
          />
        </div>
        <div class="flex justify-end space-x-2">
          <Button @click="batchAuditModalApi.close()">取消</Button>
          <Button 
            :type="auditAction === 'approve' ? 'primary' : 'danger'"
            @click="confirmBatchAudit"
          >
            确认批量{{ auditAction === 'approve' ? '通过' : '拒绝' }}
          </Button>
        </div>
      </div>
    </BatchAuditModal>
  </Page>
</template>

<style scoped>
:deep(.ant-statistic-content-value) {
  font-weight: 600;
}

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

.py-8 {
  padding-top: 2rem;
  padding-bottom: 2rem;
}
</style>