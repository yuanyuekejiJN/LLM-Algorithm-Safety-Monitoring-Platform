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
  {
    component: 'Input',
    fieldName: 'interception',
    label: '拦截方式',
  },
];

export const columns: VxeGridProps['columns'] = [
  { type: 'checkbox', width: 60 },
  {
    title: '用户编号',
    field: 'userId',
    width: 180,
  },
  {
    title: '使用模型',
    field: 'model',
    width: 180,
  },
  {
    title: '触发来源',
    field: 'triggerSource',
    formatter: ({ row }) => {
      // 0: 用户消息, 1: 模型消息
      return row.triggerSource == 0 ? '用户消息' : '模型消息';
    },
    width: 180,
  },
  {
    title: '敏感语句',
    field: 'sensitiveContent',
  },
  {
    title: '拦截方式',
    field: 'interception',
    width: 220,
  },
  {
    title: '最近一次触发',
    field: 'lastTriggersTime',
    width: 220,
  },
  {
    title: '创建时间',
    field: 'createTime',
    width: 220,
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
    fieldName: 'sensitiveContent',
    label: '敏感语句',
    rules: 'required',
  },
];
