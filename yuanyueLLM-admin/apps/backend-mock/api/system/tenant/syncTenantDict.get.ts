export default defineEventHandler(async (event) => {
  const query = getQuery(event);
  const { tenantId } = query;

  return {
    code: 200,
    msg: '同步租户字典成功',
    data: null,
  };
});