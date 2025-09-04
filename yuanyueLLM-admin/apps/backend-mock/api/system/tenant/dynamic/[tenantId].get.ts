export default defineEventHandler(async (event) => {
  const tenantId = getRouterParam(event, 'tenantId');

  if (!tenantId) {
    throw createError({
      statusCode: 400,
      statusMessage: '租户ID不能为空',
    });
  }

  return {
    code: 200,
    msg: '切换租户成功',
    data: null,
  };
});