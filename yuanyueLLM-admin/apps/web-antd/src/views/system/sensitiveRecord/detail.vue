<script setup lang="ts">
import type { SensitiveRecordDetailVO } from '#/api/system/sensitiveRecord/model';

import { computed, onMounted, ref } from 'vue';
import { useRoute, useRouter } from 'vue-router';

import { Page, useVbenModal } from '@vben/common-ui';

import {
  Avatar,
  Button,
  Card,
  Col,
  Descriptions,
  DescriptionsItem,
  Empty,
  Input,
  Row,
  Space,
  Tag,
  Typography,
} from 'ant-design-vue';

import { markProcessed, sensitiveRecordDetail } from '#/api/system/sensitiveRecord';

const { Paragraph, Text, Title } = Typography;

const route = useRoute();
const router = useRouter();

// 详情数据
const detailData = ref<SensitiveRecordDetailVO | null>(null);
const loading = ref(false);

// 处理模态框
const [ProcessModal, processModalApi] = useVbenModal({
  title: '标记为已处理',
  width: 500,
});

const processRemark = ref('');

// 获取记录ID
const recordId = computed(() => route.params.id as string);

// 加载详情数据
async function loadDetail() {
  if (!recordId.value) return;
  
  loading.value = true;
  try {
    detailData.value = await sensitiveRecordDetail(recordId.value);
  } catch (error) {
    console.error('加载敏感记录详情失败:', error);
  } finally {
    loading.value = false;
  }
}

// 返回列表
function goBack() {
  router.push('/system/sensitiveRecord/index');
}

// 标记为已处理
function handleMarkProcessed() {
  if (!detailData.value) return;
  
  processRemark.value = '';
  processModalApi.open();
}

// 确认处理
async function confirmProcess() {
  if (!detailData.value) return;
  
  await markProcessed({
    ids: [detailData.value.id],
    remark: processRemark.value,
  });
  
  processModalApi.close();
  await loadDetail(); // 重新加载数据
}

// 格式化时间
function formatTime(time: string) {
  return new Date(time).toLocaleString();
}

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
  loadDetail();
});
</script>

<template>
  <Page :auto-content-height="true">
    <div v-if="loading" class="flex justify-center items-center h-64">
      <a-spin size="large" />
    </div>
    
    <div v-else-if="detailData">
      <!-- 返回按钮 -->
      <div class="mb-4 flex justify-between items-center">
        <a-button @click="goBack">
          <template #icon>
            <i class="i-mdi:arrow-left" />
          </template>
          返回列表
        </a-button>
        
        <Space>
          <Button 
            v-if="!detailData.processed"
            type="primary" 
            @click="handleMarkProcessed"
            v-access:code="['system:sensitiveRecord:process']"
          >
            标记为已处理
          </Button>
        </Space>
      </div>

      <!-- 基本信息 -->
      <Card class="mb-4" title="敏感记录详情">
        <Row :gutter="16">
          <Col :span="12">
            <Descriptions :column="1" bordered>
              <DescriptionsItem label="记录ID">
                <Text code>{{ detailData.id }}</Text>
              </DescriptionsItem>
              <DescriptionsItem label="用户信息">
                <Space>
                  <Avatar :size="32">{{ detailData.userName.charAt(0) }}</Avatar>
                  <div>
                    <div class="font-medium">{{ detailData.userName }}</div>
                    <div class="text-sm text-gray-500">ID: {{ detailData.userId }}</div>
                  </div>
                </Space>
              </DescriptionsItem>
              <DescriptionsItem label="对话ID">
                <Text code>{{ detailData.conversationId }}</Text>
              </DescriptionsItem>
              <DescriptionsItem label="创建时间">
                {{ formatTime(detailData.createTime) }}
              </DescriptionsItem>
            </Descriptions>
          </Col>
          <Col :span="12">
            <Descriptions :column="1" bordered>
              <DescriptionsItem label="处理状态">
                <Tag :color="detailData.processed ? 'success' : 'warning'">
                  {{ detailData.processedName }}
                </Tag>
              </DescriptionsItem>
              <DescriptionsItem label="过滤类型">
                <Tag :color="getFilterTypeColor(detailData.filterType)">
                  {{ detailData.filterTypeName }}
                </Tag>
              </DescriptionsItem>
              <DescriptionsItem label="过滤原因">
                {{ detailData.filterReason }}
              </DescriptionsItem>
              <DescriptionsItem label="用户IP">
                <Text code>{{ detailData.userIp }}</Text>
              </DescriptionsItem>
            </Descriptions>
          </Col>
        </Row>
      </Card>

      <!-- 敏感词信息 -->
      <Card class="mb-4" title="敏感词详情">
        <div class="mb-4">
          <Text strong>匹配的敏感词: </Text>
          <Tag color="red" class="ml-2">
            {{ detailData.matchedWords }}
          </Tag>
        </div>
      </Card>

      <!-- 敏感内容 -->
      <Card class="mb-4" title="敏感内容">
        <div class="p-4 bg-red-50 border border-red-200 rounded">
          <div class="text-red-600 text-sm mb-2 flex items-center">
            <i class="i-mdi:alert mr-1" />
            敏感内容
          </div>
          <Paragraph class="content-text">
            {{ detailData.sensitiveContent }}
          </Paragraph>
        </div>
        
        <div class="mt-4">
          <Text type="secondary">内容长度: </Text>
          <Text>{{ detailData.sensitiveContent.length }} 字符</Text>
        </div>
      </Card>

      <!-- 技术信息 -->
      <Card title="技术信息">
        <Descriptions :column="2" bordered>
          <DescriptionsItem label="用户代理">
            <Paragraph :ellipsis="{ rows: 2, expandable: true }" class="!mb-0">
              {{ detailData.userAgent }}
            </Paragraph>
          </DescriptionsItem>
          <DescriptionsItem label="会话ID" v-if="detailData.sessionId">
            <Text code>{{ detailData.sessionId }}</Text>
          </DescriptionsItem>
        </Descriptions>
      </Card>
    </div>
    
    <Empty v-else description="记录不存在或加载失败" />

    <!-- 处理模态框 -->
    <ProcessModal>
      <div class="p-4">
        <div class="mb-4">
          <label class="block text-sm font-medium mb-2">处理备注</label>
          <Input.TextArea
            v-model:value="processRemark"
            :rows="4"
            placeholder="请输入处理备注（可选）"
          />
        </div>
        <div class="flex justify-end space-x-2">
          <a-button @click="processModalApi.close()">取消</a-button>
          <a-button type="primary" @click="confirmProcess">确认处理</a-button>
        </div>
      </div>
    </ProcessModal>
  </Page>
</template>

<style scoped>
.content-text {
  line-height: 1.6;
  word-break: break-word;
}

.bg-red-50 {
  background-color: #fef2f2;
}

.border-red-200 {
  border-color: #fecaca;
}

.text-red-600 {
  color: #dc2626;
}

.text-gray-600 {
  color: #4b5563;
}
</style>