import { verifyAccessToken } from '~/utils/jwt-utils';
import { unAuthorizedResponse, useResponseSuccess } from '~/utils/response';

export default eventHandler(async (event) => {
  const userinfo = verifyAccessToken(event);
  if (!userinfo) {
    return unAuthorizedResponse(event);
  }

  const id = getRouterParam(event, 'id');
  const body = await readBody(event);
  
  const { approved, remark } = body;

  // 模拟审核处理
  console.log(`审核记录 ${id}: ${approved ? '通过' : '拒绝'}, 备注: ${remark || '无'}`);
  
  // 模拟处理延时
  await new Promise(resolve => setTimeout(resolve, 500));

  return useResponseSuccess(null, approved ? '审核通过成功' : '审核拒绝成功');
});