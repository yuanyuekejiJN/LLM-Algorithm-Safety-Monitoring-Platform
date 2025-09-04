import type { FormSchemaGetter } from '#/adapter/form';
import type { VxeGridProps } from '#/adapter/vxe-table';

export const querySchema: FormSchemaGetter = () => [
  {
    component: 'Input',
    fieldName: 'userName',
    label: '用户名',
    componentProps: {
      placeholder: '请输入用户名',
    },
  },
  {
    component: 'Select',
    fieldName: 'model',
    label: '模型',
    componentProps: {
      placeholder: '请选择模型',
      allowClear: true,
      options: [
        { label: 'GPT-4', value: 'gpt-4' },
        { label: 'GPT-3.5 Turbo', value: 'gpt-3.5-turbo' },
        { label: 'Claude-3', value: 'claude-3' },
        { label: 'Claude-3 Opus', value: 'claude-3-opus' },
        { label: 'Gemini Pro', value: 'gemini-pro' },
        { label: 'Qwen Turbo', value: 'qwen-turbo' },
      ],
    },
  },
  {
    component: 'Input',
    fieldName: 'title',
    label: '会话标题',
    componentProps: {
      placeholder: '请输入会话标题',
    },
  },
  {
    component: 'RangePicker',
    fieldName: 'startTime',
    label: '开始时间',
    componentProps: {
      valueFormat: 'YYYY-MM-DD HH:mm:ss',
      format: 'YYYY-MM-DD HH:mm:ss',
      showTime: true,
      placeholder: ['开始时间', '结束时间'],
    },
  },
  {
    component: 'RangePicker',
    fieldName: 'lastTime',
    label: '最后活动时间',
    componentProps: {
      valueFormat: 'YYYY-MM-DD HH:mm:ss',
      format: 'YYYY-MM-DD HH:mm:ss',
      showTime: true,
      placeholder: ['开始时间', '结束时间'],
    },
  },
];

export const columns: VxeGridProps['columns'] = [
  { type: 'checkbox', width: 60 },
  {
    title: '会话ID',
    field: 'conversationId',
    width: 200,
    showOverflow: true,
  },
  {
    title: '会话标题',
    field: 'title',
    width: 250,
    showOverflow: true,
  },
  {
    title: '用户名',
    field: 'userName',
    width: 120,
  },
  {
    title: '模型',
    field: 'model',
    width: 150,
  },
  {
    title: '对话轮数',
    field: 'sessionCount',
    width: 100,
    align: 'center',
  },
  {
    title: '消息数量',
    field: 'messageCount',
    width: 100,
    align: 'center',
  },
  {
    title: '开始时间',
    field: 'startTime',
    width: 180,
    slots: { default: 'startTime' },
  },
  {
    title: '最后活动时间',
    field: 'lastTime',
    width: 180,
    slots: { default: 'lastTime' },
  },
  {
    field: 'action',
    fixed: 'right',
    slots: { default: 'action' },
    title: '操作',
    width: 150,
  },
];