import { verifyAccessToken } from '~/utils/jwt-utils';
import { unAuthorizedResponse, useResponseSuccess } from '~/utils/response';

export default eventHandler(async (event) => {
  const userinfo = verifyAccessToken(event);
  if (!userinfo) {
    return unAuthorizedResponse(event);
  }

  const body = await readBody(event);
  const { ids, approved, remark } = body;

  if (!ids || !Array.isArray(ids) || ids.length === 0) {
    throw createError({
      statusCode: 400,
      statusMessage: '请选择要审核的记录',
    });
  }

  // 模拟批量审核处理
  console.log(`批量审核 ${ids.length} 条记录: ${approved ? '通过' : '拒绝'}, 备注: ${remark || '无'}`);
  
  // 模拟处理延时
  await new Promise(resolve => setTimeout(resolve, 1000));

  return useResponseSuccess(
    null, 
    `批量${approved ? '通过' : '拒绝'} ${ids.length} 条审核记录成功`
  );
});