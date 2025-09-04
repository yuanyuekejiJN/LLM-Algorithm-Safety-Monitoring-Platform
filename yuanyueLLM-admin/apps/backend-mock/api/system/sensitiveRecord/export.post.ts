import { verifyAccessToken } from '~/utils/jwt-utils';
import { unAuthorizedResponse } from '~/utils/response';

export default eventHandler(async (event) => {
  const userinfo = verifyAccessToken(event);
  if (!userinfo) {
    return unAuthorizedResponse(event);
  }

  // 模拟Excel文件内容
  const excelContent = `记录ID,用户名,昵称,敏感词类型,风险等级,触发时间,处理状态,处理人,处理时间,脱敏内容
abc-123,zhangsan,张三,政治敏感,高风险,2024-01-15 10:30:00,已处理,管理员A,2024-01-15 11:45:00,"包含***的敏感内容"
def-456,lisi,李四,色情内容,中风险,2024-01-16 09:15:00,未处理,,,包含***的违规内容
ghi-789,wangwu,王五,暴力内容,高风险,2024-01-17 14:20:00,已处理,审核员C,2024-01-17 15:30:00,包含***的威胁言论`;

  setHeader(event, 'Content-Type', 'application/vnd.ms-excel; charset=utf-8');
  setHeader(event, 'Content-Disposition', 'attachment; filename=sensitive-records.csv');
  
  return excelContent;
});