export default defineEventHandler(async (event) => {
  const body = await readBody(event);

  // 模拟导出功能，这里返回下载URL或文件流
  return {
    code: 200,
    msg: '导出成功',
    data: {
      url: '/api/download/tenant-export.xlsx',
      filename: `租户数据_${new Date().toISOString().split('T')[0]}.xlsx`,
    },
  };
});