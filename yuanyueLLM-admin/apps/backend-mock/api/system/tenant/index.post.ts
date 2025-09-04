export default defineEventHandler(async (event) => {
  const body = await readBody(event);

  // 验证必要字段
  if (!body.companyName) {
    throw createError({
      statusCode: 400,
      statusMessage: '公司名称不能为空',
    });
  }

  if (!body.contactUserName) {
    throw createError({
      statusCode: 400,
      statusMessage: '联系人不能为空',
    });
  }

  if (!body.contactPhone) {
    throw createError({
      statusCode: 400,
      statusMessage: '联系电话不能为空',
    });
  }

  // 模拟创建成功
  return {
    code: 200,
    msg: '新增租户成功',
    data: null,
  };
});