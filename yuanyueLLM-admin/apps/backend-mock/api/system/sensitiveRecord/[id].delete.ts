import { verifyAccessToken } from '~/utils/jwt-utils';
import { unAuthorizedResponse, useResponseSuccess } from '~/utils/response';

export default eventHandler(async (event) => {
  const userinfo = verifyAccessToken(event);
  if (!userinfo) {
    return unAuthorizedResponse(event);
  }

  const recordIds = getRouterParam(event, 'id');
  
  if (!recordIds) {
    return useResponseSuccess(null, '记录ID不能为空', 400);
  }

  // 模拟删除操作
  const ids = recordIds.split(',');
  console.log(`模拟删除敏感记录: ${ids.join(', ')}`);
  
  return useResponseSuccess(null, `成功删除${ids.length}条敏感记录`);
});