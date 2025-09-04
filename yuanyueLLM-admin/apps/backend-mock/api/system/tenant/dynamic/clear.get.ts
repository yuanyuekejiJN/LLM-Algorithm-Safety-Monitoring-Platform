export default defineEventHandler(async (event) => {
  return {
    code: 200,
    msg: '清除动态租户成功',
    data: null,
  };
});