export default defineEventHandler(async (event) => {
  const ids = getRouterParam(event, 'ids');

  if (!ids) {
    throw createError({
      statusCode: 400,
      statusMessage: '删除ID不能为空',
    });
  }

  const idArray = ids.split(',');
  
  // 检查是否包含系统租户(ID为1)
  if (idArray.includes('1')) {
    throw createError({
      statusCode: 400,
      statusMessage: '不能删除系统租户',
    });
  }

  return {
    code: 200,
    msg: '删除成功',
    data: null,
  };
});