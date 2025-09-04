import { verifyAccessToken } from '~/utils/jwt-utils';
import { unAuthorizedResponse, useResponseSuccess } from '~/utils/response';

export default eventHandler(async (event) => {
  const userinfo = verifyAccessToken(event);
  if (!userinfo) {
    return unAuthorizedResponse(event);
  }

  const ids = getRouterParam(event, 'ids');
  const body = await readBody(event);
  
  if (!ids) {
    return useResponseSuccess(null, '记录ID不能为空', 400);
  }

  // 模拟批量标记处理操作
  const recordIds = ids.split(',');
  const remark = body?.remark || '';
  
  console.log(`模拟批量标记处理: ${recordIds.join(', ')}, 备注: ${remark}`);
  
  return useResponseSuccess(null, `成功标记${recordIds.length}条记录为已处理`);
});