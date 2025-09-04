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
    fieldName: 'contentType',
    label: '内容类型',
    componentProps: {
      placeholder: '请选择内容类型',
      allowClear: true,
      options: [
        { label: '用户输入', value: 1 },
        { label: 'AI回复', value: 2 },
      ],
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
        { label: '火山云', value: 2 },
        { label: 'AI检测', value: 3 },
        { label: '自定义规则', value: 4 },
      ],
    },
  },
  {
    component: 'Select',
    fieldName: 'reviewStatus',
    label: '审核状态',
    componentProps: {
      placeholder: '请选择审核状态',
      allowClear: true,
      options: [
        { label: '无需审核', value: 0 },
        { label: '待审核', value: 1 },
        { label: '审核通过', value: 2 },
        { label: '审核拒绝', value: 3 },
      ],
    },
  },
  {
    component: 'RangePicker',
    fieldName: 'reviewTime',
    label: '审核时间',
    componentProps: {
      valueFormat: 'YYYY-MM-DD HH:mm:ss',
      format: 'YYYY-MM-DD HH:mm:ss',
      showTime: true,
      placeholder: ['开始时间', '结束时间'],
    },
  },
];

export const columns: VxeGridProps['columns'] = [
  {
    title: '记录ID',
    field: 'id',
    width: 180,
    showOverflow: true,
  },
  {
    title: '用户信息',
    field: 'userName',
    width: 120,
    slots: { default: 'userInfo' },
  },
  {
    title: '内容类型',
    field: 'contentTypeName',
    width: 120,
    slots: { default: 'contentType' },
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
    title: '审核状态',
    field: 'reviewStatusName',
    width: 120,
    slots: { default: 'reviewStatus' },
  },
  {
    title: '审核人',
    field: 'reviewerName',
    width: 120,
    slots: { default: 'reviewer' },
  },
  {
    title: '审核时间',
    field: 'reviewTime',
    width: 180,
    slots: { default: 'reviewTime' },
  },
  {
    title: '审核备注',
    field: 'reviewRemark',
    width: 200,
    showOverflow: true,
    slots: { default: 'reviewRemark' },
  },
  {
    title: '创建时间',
    field: 'createTime',
    width: 180,
    slots: { default: 'createTime' },
  },
];