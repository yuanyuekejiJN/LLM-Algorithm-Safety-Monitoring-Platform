import { verifyAccessToken } from '~/utils/jwt-utils';
import { unAuthorizedResponse, useResponseSuccess } from '~/utils/response';

export default eventHandler(async (event) => {
  const userinfo = verifyAccessToken(event);
  if (!userinfo) {
    return unAuthorizedResponse(event);
  }

  const conversationIds = getRouterParam(event, 'id');
  
  if (!conversationIds) {
    return useResponseSuccess(null, '会话ID不能为空', 400);
  }

  // 模拟删除操作
  const ids = conversationIds.split(',');
  console.log(`模拟删除会话: ${ids.join(', ')}`);
  
  return useResponseSuccess(null, `成功删除${ids.length}个会话`);
});