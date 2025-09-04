<script setup lang="ts">
import type { ConversationDetailVO, SessionItem } from '#/api/system/conversation/model';

import { computed, onMounted, ref } from 'vue';
import { useRoute, useRouter } from 'vue-router';

import { Page } from '@vben/common-ui';

import {
  Avatar,
  Card,
  Col,
  Descriptions,
  DescriptionsItem,
  Empty,
  List,
  ListItem,
  ListItemMeta,
  Row,
  Space,
  Tag,
  Timeline,
  TimelineItem,
  Typography,
} from 'ant-design-vue';

import { conversationDetail } from '#/api/system/conversation';

const { Paragraph, Text, Title } = Typography;

const route = useRoute();
const router = useRouter();

// 会话详情数据
const detailData = ref<ConversationDetailVO | null>(null);
const loading = ref(false);

// 获取会话ID
const conversationId = computed(() => route.params.id as string);

// 加载会话详情
async function loadDetail() {
  if (!conversationId.value) return;
  
  loading.value = true;
  try {
    detailData.value = await conversationDetail(conversationId.value);
  } catch (error) {
    console.error('加载会话详情失败:', error);
  } finally {
    loading.value = false;
  }
}

// 返回列表
function goBack() {
  router.push('/system/conversation/index');
}

// 格式化时间
function formatTime(time: string) {
  return new Date(time).toLocaleString();
}

// 状态标签颜色
const getStatusColor = (status: string) => {
  return status === '0' ? 'success' : 'error';
};

// 状态标签文本  
const getStatusText = (status: string) => {
  return status === '0' ? '正常' : '停用';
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
      <div class="mb-4">
        <a-button @click="goBack">
          <template #icon>
            <i class="i-mdi:arrow-left" />
          </template>
          返回列表
        </a-button>
      </div>

      <!-- 会话基本信息 -->
      <Card class="mb-4" title="会话信息">
        <Row :gutter="16">
          <Col :span="12">
            <Descriptions :column="1" bordered>
              <DescriptionsItem label="会话ID">
                <Text code>{{ detailData.conversationId }}</Text>
              </DescriptionsItem>
              <DescriptionsItem label="会话标题">
                <Title :level="4" class="!mb-0">{{ detailData.title }}</Title>
              </DescriptionsItem>
              <DescriptionsItem label="用户信息">
                <Space>
                  <Avatar :size="24">{{ detailData.userName.charAt(0) }}</Avatar>
                  <Text>{{ detailData.userName }} (ID: {{ detailData.userId }})</Text>
                </Space>
              </DescriptionsItem>
              <DescriptionsItem label="模型">
                <Tag color="blue">{{ detailData.model }}</Tag>
              </DescriptionsItem>
            </Descriptions>
          </Col>
          <Col :span="12">
            <Descriptions :column="1" bordered>
              <DescriptionsItem label="对话轮数">
                <Text strong>{{ detailData.sessionCount }} 轮</Text>
              </DescriptionsItem>
              <DescriptionsItem label="消息数量">
                <Text strong>{{ detailData.messageCount }} 条</Text>
              </DescriptionsItem>
              <DescriptionsItem label="开始时间">
                {{ formatTime(detailData.startTime) }}
              </DescriptionsItem>
              <DescriptionsItem label="最后活动时间">
                {{ formatTime(detailData.lastTime) }}
              </DescriptionsItem>
            </Descriptions>
          </Col>
        </Row>
      </Card>

      <!-- 对话记录 -->
      <Card title="对话记录">
        <div v-if="detailData.sessions?.length">
          <Timeline>
            <TimelineItem
              v-for="session in detailData.sessions"
              :key="session.sessionId"
              class="pb-6"
            >
              <template #dot>
                <Avatar :size="32" class="bg-blue-500">
                  {{ detailData.userName.charAt(0) }}
                </Avatar>
              </template>
              
              <div class="ml-4">
                <!-- 用户输入 -->
                <Card class="mb-4" size="small">
                  <template #title>
                    <Space>
                      <Text strong>{{ detailData.userName }}</Text>
                      <Text type="secondary" class="text-sm">
                        {{ formatTime(session.createTime) }}
                      </Text>
                    </Space>
                  </template>
                  
                  <div class="bg-gray-50 p-3 rounded">
                    <Paragraph class="!mb-0" :ellipsis="{ rows: 3, expandable: true }">
                      {{ session.sessionContent }}
                    </Paragraph>
                  </div>
                </Card>

                <!-- AI 回复 -->
                <div v-if="session.messages?.length" class="ml-8">
                  <Card
                    v-for="message in session.messages"
                    :key="message.id"
                    size="small"
                    class="mb-2"
                  >
                    <template #title>
                      <Space>
                        <Avatar :size="24" class="bg-green-500">AI</Avatar>
                        <Text strong>{{ detailData.model }}</Text>
                        <Text type="secondary" class="text-sm">
                          {{ formatTime(message.createTime) }}
                        </Text>
                      </Space>
                    </template>
                    
                    <div class="bg-green-50 p-3 rounded">
                      <Paragraph class="!mb-0" :ellipsis="{ rows: 5, expandable: true }">
                        {{ message.content }}
                      </Paragraph>
                    </div>
                  </Card>
                </div>
              </div>
            </TimelineItem>
          </Timeline>
        </div>
        
        <Empty v-else description="暂无对话记录" />
      </Card>
    </div>
    
    <Empty v-else description="会话不存在或加载失败" />
  </Page>
</template>

<style scoped>
:deep(.ant-timeline-item-content) {
  width: 100%;
}

:deep(.ant-card-head-title) {
  font-size: 14px;
}

.bg-gray-50 {
  background-color: #f9fafb;
}

.bg-green-50 {
  background-color: #f0f9ff;
}

.bg-blue-500 {
  background-color: #3b82f6;
}

.bg-green-500 {
  background-color: #10b981;
}
</style>