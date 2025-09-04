export default defineEventHandler(async (event) => {
  const body = await readBody(event);

  if (!body.id) {
    throw createError({
      statusCode: 400,
      statusMessage: '租户ID不能为空',
    });
  }

  if (body.status === undefined) {
    throw createError({
      statusCode: 400,
      statusMessage: '状态不能为空',
    });
  }

  // 不允许停用系统租户
  if (body.id === 1 && body.status === '1') {
    throw createError({
      statusCode: 400,
      statusMessage: '不能停用系统租户',
    });
  }

  return {
    code: 200,
    msg: '状态更新成功',
    data: null,
  };
});