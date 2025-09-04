/* eslint-disable eqeqeq */
import type { FormSchemaGetter } from '#/adapter/form';
import type { VxeGridProps } from '#/adapter/vxe-table';

export const querySchema: FormSchemaGetter = () => [
  {
    component: 'Input',
    fieldName: 'userId',
    label: '用户编号',
  },
  {
    component: 'Input',
    fieldName: 'model',
    label: '模型',
  },
];

export const columns: VxeGridProps['columns'] = [
  { type: 'checkbox', width: 60 },
  {
    title: '用户编号',
    field: 'userId',
  },
  {
    title: '模型',
    field: 'model',
  },
  {
    field: 'status',
    title: '用户状态',
    formatter: ({ row }) => {
      // 0: 正常, 1: 停用
      return row.status == 0 ? '正常' : '停用';
    },
  },
  {
    title: '用户消息数',
    field: 'sessionCount',
  },
  {
    title: '模型消息数',
    field: 'messageCount',
  },
  {
    title: '用户触发敏感词数',
    field: 'userTriggersCount',
  },
  {
    title: '模型触发敏感词数',
    field: 'modelTriggersCount',
  },
  {
    title: '创建时间',
    field: 'createTime',
  },
  {
    title: '更新时间',
    field: 'updateTime',
    formatter: ({ row }) => {
      // 0: 正常, 1: 停用
      return row.updateTime ?? '未更新';
    },
  },
  {
    field: 'action',
    fixed: 'right',
    slots: { default: 'action' },
    title: '操作',
    width: 180,
  },
];

export const modalSchema: FormSchemaGetter = () => [
  {
    component: 'Input',
    fieldName: 'userId',
    label: '用户编号',
    rules: 'required',
  },
  {
    component: 'Input',
    fieldName: 'model',
    label: '模型',
    rules: 'required',
  },
];
