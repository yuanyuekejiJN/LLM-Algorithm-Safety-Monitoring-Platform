import { verifyAccessToken } from '~/utils/jwt-utils';
import { unAuthorizedResponse } from '~/utils/response';

export default eventHandler(async (event) => {
  const userinfo = verifyAccessToken(event);
  if (!userinfo) {
    return unAuthorizedResponse(event);
  }

  // 模拟Excel文件内容
  const excelContent = `会话ID,标题,用户名,模型,对话轮数,消息数量,开始时间,最后活动时间,状态
abc-123,关于React开发的问题,张三,gpt-4,5,12,2024-01-15 10:30:00,2024-01-15 11:45:00,正常
def-456,Python数据分析,李四,claude-3,8,20,2024-01-16 09:15:00,2024-01-16 10:30:00,正常`;

  setHeader(event, 'Content-Type', 'application/vnd.ms-excel; charset=utf-8');
  setHeader(event, 'Content-Disposition', 'attachment; filename=conversations.csv');
  
  return excelContent;
});