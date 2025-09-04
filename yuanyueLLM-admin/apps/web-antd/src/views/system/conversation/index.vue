<script setup lang="ts">
import type { VbenFormProps } from '@vben/common-ui';

import type { VxeGridProps } from '#/adapter/vxe-table';
import type { ConversationListVO } from '#/api/system/conversation/model';

import { computed, onMounted, ref } from 'vue';
import { useRouter } from 'vue-router';

import { Page } from '@vben/common-ui';
import { $t } from '@vben/locales';
import { getVxePopupContainer } from '@vben/utils';

import { Card, Col, Modal, Popconfirm, Row, Space, Statistic } from 'ant-design-vue';

import { useVbenVxeGrid, vxeCheckboxChecked } from '#/adapter/vxe-table';
import {
  conversationExport,
  conversationList,
  conversationRemove,
  getConversationStatistics,
} from '#/api/system/conversation';
import { commonDownloadExcel } from '#/utils/file/download';

import { columns, querySchema } from './data';

// 统计数据
const statistics = ref({ totalCount: 0 });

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
      'startTime',
      ['startTimeBegin', 'startTimeEnd'],
      ['YYYY-MM-DD 00:00:00', 'YYYY-MM-DD 23:59:59'],
    ],
    [
      'lastTime', 
      ['lastTimeBegin', 'lastTimeEnd'],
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
        return await conversationList({
          pageNum: page.currentPage,
          pageSize: page.pageSize,
          ...formValues,
        });
      },
    },
  },
  rowConfig: {
    keyField: 'conversationId',
  },
  id: 'system-conversation-index',
};

const [BasicTable, tableApi] = useVbenVxeGrid({
  formOptions,
  gridOptions,
});

const router = useRouter();

// 跳转到详情页面
function handleViewDetail(row: ConversationListVO) {
  router.push(`/system/conversation/detail/${row.conversationId}`);
}

// 删除单个会话
async function handleDelete(row: ConversationListVO) {
  await conversationRemove(row.conversationId);
  await tableApi.query();
  await loadStatistics();
}

// 批量删除会话
function handleMultiDelete() {
  const rows = tableApi.grid.getCheckboxRecords();
  const ids = rows.map((row: ConversationListVO) => row.conversationId);
  Modal.confirm({
    title: '提示',
    okType: 'danger',
    content: `确认删除选中的${ids.length}条会话记录吗？`,
    onOk: async () => {
      await conversationRemove(ids.join(','));
      await tableApi.query();
      await loadStatistics();
    },
  });
}

// 导出Excel
function handleDownloadExcel() {
  commonDownloadExcel(
    conversationExport,
    '会话管理数据',
    tableApi.formApi.form.values,
    {
      fieldMappingTime: formOptions.fieldMappingTime,
    },
  );
}

// 加载统计数据
async function loadStatistics() {
  try {
    const data = await getConversationStatistics();
    statistics.value = data;
  } catch (error) {
    console.error('加载统计数据失败:', error);
  }
}


onMounted(() => {
  loadStatistics();
});
</script>

<template>
  <Page :auto-content-height="true">
    <!-- 统计卡片 -->
    <Row :gutter="16" class="mb-4">
      <Col :span="6">
        <Card>
          <Statistic
            :value="statistics.totalCount"
            title="总会话数"
            :value-style="{ color: '#1890ff' }"
          />
        </Card>
      </Col>
    </Row>

    <!-- 表格 -->
    <BasicTable table-title="会话管理">
      <template #toolbar-tools>
        <Space>
          <a-button
            v-access:code="['system:conversation:export']"
            @click="handleDownloadExcel"
          >
            {{ $t('pages.common.export') }}
          </a-button>
          <a-button
            :disabled="!vxeCheckboxChecked(tableApi)"
            danger
            type="primary"
            v-access:code="['system:conversation:remove']"
            @click="handleMultiDelete"
          >
            {{ $t('pages.common.delete') }}
          </a-button>
        </Space>
      </template>
      
      
      <template #startTime="{ row }">
        <span>{{ row?.startTime || '-' }}</span>
      </template>
      
      <template #lastTime="{ row }">
        <span>{{ row?.lastTime || '-' }}</span>
      </template>
      
      <template #action="{ row }">
        <Space>
          <ghost-button
            v-access:code="['system:conversation:detail']"
            @click.stop="handleViewDetail(row)"
          >
            查看详情
          </ghost-button>
          <Popconfirm
            :get-popup-container="getVxePopupContainer"
            placement="left"
            title="确认删除此会话？"
            @confirm="handleDelete(row)"
          >
            <ghost-button
              danger
              v-access:code="['system:conversation:remove']"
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
</style>