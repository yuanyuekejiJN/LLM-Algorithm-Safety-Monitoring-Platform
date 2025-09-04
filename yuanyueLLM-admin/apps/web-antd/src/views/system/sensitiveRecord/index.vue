<script setup lang="ts">
import type { VbenFormProps } from '@vben/common-ui';

import type { VxeGridProps } from '#/adapter/vxe-table';
import type { SensitiveRecordListVO } from '#/api/system/sensitiveRecord/model';

import { computed, onMounted, ref } from 'vue';
import { useRouter } from 'vue-router';

import { Page } from '@vben/common-ui';
import { $t } from '@vben/locales';
import { getVxePopupContainer } from '@vben/utils';

import { 
  Avatar, 
  Card, 
  Col, 
  Modal, 
  Popconfirm, 
  Row, 
  Space, 
  Statistic, 
  Tag, 
  Tooltip,
} from 'ant-design-vue';

import { useVbenVxeGrid, vxeCheckboxChecked } from '#/adapter/vxe-table';
import {
  getSensitiveRecordStatistics,
  sensitiveRecordExport,
  sensitiveRecordList,
  sensitiveRecordRemove,
} from '#/api/system/sensitiveRecord';
import { commonDownloadExcel } from '#/utils/file/download';

import { columns, querySchema } from './data';

// 统计数据
const statistics = ref({
  totalCount: 0,
  todayCount: 0,
  riskLevelDistribution: {
    high: 0,
    medium: 0,
    low: 0,
  },
  typeDistribution: [],
});


const formOptions: VbenFormProps = {
  commonConfig: {
    labelWidth: 80,
    componentProps: {
      allowClear: true,
    },
  },
  schema: querySchema(),
  wrapperClass: 'grid-cols-1 md:grid-cols-2 lg:grid-cols-3 xl:grid-cols-4',
  // 处理区间选择器RangePicker时间格式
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
        return await sensitiveRecordList({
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
  id: 'system-sensitive-record-index',
};

const [BasicTable, tableApi] = useVbenVxeGrid({
  formOptions,
  gridOptions,
});

const router = useRouter();

// 跳转到详情页面
function handleViewDetail(row: SensitiveRecordListVO) {
  router.push(`/system/sensitiveRecord/detail/${row.id}`);
}

// 删除单个记录
async function handleDelete(row: SensitiveRecordListVO) {
  await sensitiveRecordRemove(row.id);
  await tableApi.query();
  await loadStatistics();
}

// 批量删除记录
function handleMultiDelete() {
  const rows = tableApi.grid.getCheckboxRecords();
  const ids = rows.map((row: SensitiveRecordListVO) => row.id);
  Modal.confirm({
    title: '提示',
    okType: 'danger',
    content: `确认删除选中的${ids.length}条敏感记录吗？`,
    onOk: async () => {
      await sensitiveRecordRemove(ids.join(','));
      await tableApi.query();
      await loadStatistics();
    },
  });
}


// 导出Excel
function handleDownloadExcel() {
  commonDownloadExcel(
    sensitiveRecordExport,
    '敏感记录数据',
    tableApi.formApi.form.values,
    {
      fieldMappingTime: formOptions.fieldMappingTime,
    },
  );
}

// 加载统计数据
async function loadStatistics() {
  try {
    const data = await getSensitiveRecordStatistics();
    statistics.value = data;
  } catch (error) {
    console.error('加载统计数据失败:', error);
  }
}

// 获取风险等级颜色
const getRiskLevelColor = (level: string) => {
  const colors = {
    high: 'error',
    medium: 'warning', 
    low: 'success',
  };
  return colors[level as keyof typeof colors] || 'default';
};

// 获取风险等级文本
const getRiskLevelText = (level: string) => {
  const texts = {
    high: '高风险',
    medium: '中风险',
    low: '低风险',
  };
  return texts[level as keyof typeof texts] || level;
};


// 获取敏感词类型颜色
const getSensitiveTypeColor = (type: string) => {
  const colors = {
    political: 'red',
    porn: 'purple',
    violence: 'orange',
    spam: 'blue',
    illegal: 'magenta',
    other: 'default',
  };
  return colors[type as keyof typeof colors] || 'default';
};

// 获取敏感词类型文本
const getSensitiveTypeText = (type: string) => {
  const texts = {
    political: '政治敏感',
    porn: '色情内容',
    violence: '暴力内容',
    spam: '广告垃圾',
    illegal: '违法信息',
    other: '其他',
  };
  return texts[type as keyof typeof texts] || type;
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

onMounted(() => {
  loadStatistics();
});
</script>

<template>
  <Page :auto-content-height="true">
    <!-- 统计卡片 -->
    <Row :gutter="16" class="mb-4">
      <Col :span="8">
        <Card>
          <Statistic
            :value="statistics.totalCount"
            title="总记录数"
            :value-style="{ color: '#1890ff' }"
          />
        </Card>
      </Col>
      <Col :span="8">
        <Card>
          <Statistic
            :value="statistics.todayCount"
            title="今日新增"
            :value-style="{ color: '#52c41a' }"
          />
        </Card>
      </Col>
      <Col :span="8">
        <Card>
          <Statistic
            :value="statistics.riskLevelDistribution?.high || 0"
            title="高风险"
            :value-style="{ color: '#ff4d4f' }"
          />
        </Card>
      </Col>
    </Row>

    <!-- 表格 -->
    <BasicTable table-title="敏感记录管理">
      <template #toolbar-tools>
        <Space>
          <a-button
            v-access:code="['system:sensitiveRecord:export']"
            @click="handleDownloadExcel"
          >
            {{ $t('pages.common.export') }}
          </a-button>
          <a-button
            :disabled="!vxeCheckboxChecked(tableApi)"
            danger
            type="primary"
            v-access:code="['system:sensitiveRecord:remove']"
            @click="handleMultiDelete"
          >
            {{ $t('pages.common.delete') }}
          </a-button>
        </Space>
      </template>
      
      <template #userInfo="{ row }">
        <Space>
          <Avatar :size="32">{{ (row.userName || 'U').charAt(0) }}</Avatar>
          <div>
            <div class="font-medium">{{ row.userName || '未知用户' }}</div>
            <div class="text-sm text-gray-500">ID: {{ row.userId }}</div>
          </div>
        </Space>
      </template>

      <template #content="{ row }">
        <Tooltip :title="row.sensitiveContent || '暂无内容'" placement="topLeft">
          <div class="max-w-xs truncate">
            {{ row.sensitiveContent || '暂无内容' }}
          </div>
        </Tooltip>
        <div class="text-xs text-gray-500 mt-1">
          长度: {{ (row.sensitiveContent || '').length }} 字符
        </div>
      </template>
      
      <template #matchedWords="{ row }">
        <Tag color="red" v-if="row.matchedWords">
          {{ row.matchedWords }}
        </Tag>
        <span v-else class="text-gray-400">-</span>
      </template>
      
      <template #filterType="{ row }">
        <Tag :color="getFilterTypeColor(row.filterType)">
          {{ row.filterTypeName || '未知类型' }}
        </Tag>
      </template>
      
      
      
      <template #createTime="{ row }">
        <span>{{ row.createTime || '-' }}</span>
      </template>
      
      <template #action="{ row }">
        <Space>
          <ghost-button
            v-access:code="['system:sensitiveRecord:detail']"
            @click.stop="handleViewDetail(row)"
          >
            查看详情
          </ghost-button>
          <Popconfirm
            :get-popup-container="getVxePopupContainer"
            placement="left"
            title="确认删除此记录？"
            @confirm="handleDelete(row)"
          >
            <ghost-button
              danger
              v-access:code="['system:sensitiveRecord:remove']"
              @click.stop=""
            >
              {{ $t('pages.common.delete') }}
            </ghost-button>
          </Popconfirm>
        </Space>
      </template>
    </BasicTable>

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
</style>