export default defineEventHandler(async (event) => {
  const body = await readBody(event);

  // 验证必要字段
  if (!body.id) {
    throw createError({
      statusCode: 400,
      statusMessage: '租户ID不能为空',
    });
  }

  if (!body.companyName) {
    throw createError({
      statusCode: 400,
      statusMessage: '公司名称不能为空',
    });
  }

  // 模拟更新成功
  return {
    code: 200,
    msg: '更新租户成功',
    data: null,
  };
});