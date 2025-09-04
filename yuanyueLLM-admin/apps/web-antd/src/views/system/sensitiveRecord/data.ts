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
    fieldName: 'filterType',
    label: '过滤类型',
    componentProps: {
      placeholder: '请选择过滤类型',
      allowClear: true,
      options: [
        { label: '本地词库', value: 1 },
        { label: '云端检测', value: 2 },
        { label: 'AI检测', value: 3 },
        { label: '自定义规则', value: 4 },
      ],
    },
  },
  {
    component: 'RangePicker',
    fieldName: 'createTime',
    label: '创建时间',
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
    title: '记录ID',
    field: 'id',
    width: 180,
    showOverflow: true,
  },
  {
    title: '用户信息',
    field: 'userName',
    width: 150,
    slots: { default: 'userInfo' },
  },
  {
    title: '敏感内容',
    field: 'sensitiveContent',
    width: 300,
    showOverflow: true,
    slots: { default: 'content' },
  },
  {
    title: '匹配敏感词',
    field: 'matchedWords',
    width: 150,
    showOverflow: true,
    slots: { default: 'matchedWords' },
  },
  {
    title: '过滤类型',
    field: 'filterTypeName',
    width: 120,
    slots: { default: 'filterType' },
  },
  {
    title: '过滤原因',
    field: 'filterReason',
    width: 150,
    showOverflow: true,
  },
  {
    title: '创建时间',
    field: 'createTime',
    width: 180,
    slots: { default: 'createTime' },
  },
  {
    title: 'IP地址',
    field: 'userIp',
    width: 120,
  },
  {
    field: 'action',
    fixed: 'right',
    slots: { default: 'action' },
    title: '操作',
    width: 200,
  },
];