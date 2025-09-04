export default defineEventHandler(async (event) => {
  const query = getQuery(event);
  const { tenantId, packageId } = query;

  if (!tenantId) {
    throw createError({
      statusCode: 400,
      statusMessage: '租户ID不能为空',
    });
  }

  if (!packageId) {
    throw createError({
      statusCode: 400,
      statusMessage: '套餐ID不能为空',
    });
  }

  return {
    code: 200,
    msg: '同步租户套餐成功',
    data: null,
  };
});