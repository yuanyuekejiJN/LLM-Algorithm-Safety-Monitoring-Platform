import { faker } from '@faker-js/faker';
import { verifyAccessToken } from '~/utils/jwt-utils';
import { unAuthorizedResponse, useResponseSuccess } from '~/utils/response';

const formatterCN = new Intl.DateTimeFormat('zh-CN', {
  timeZone: 'Asia/Shanghai',
  year: 'numeric',
  month: '2-digit',
  day: '2-digit',
  hour: '2-digit',
  minute: '2-digit',
  second: '2-digit',
});

// 生成模拟会话数据
function generateMockConversationList(count: number) {
  const dataList = [];
  const models = ['gpt-4', 'gpt-3.5-turbo', 'claude-3', 'claude-3-opus', 'gemini-pro'];
  const users = [
    { userId: 1, userName: 'admin' },
    { userId: 2, userName: '张三' },
    { userId: 3, userName: '李四' },
    { userId: 4, userName: '王五' },
    { userId: 5, userName: '赵六' },
  ];

  for (let i = 0; i < count; i++) {
    const user = faker.helpers.arrayElement(users);
    const startTime = faker.date.between({ from: '2024-01-01', to: new Date() });
    const lastTime = faker.date.between({ from: startTime, to: new Date() });
    
    const dataItem = {
      conversationId: faker.string.uuid(),
      title: faker.helpers.arrayElement([
        '关于React开发的问题',
        'Python数据分析',
        'Vue组件设计',
        'AI模型训练',
        '前端性能优化',
        '数据库设计',
        'TypeScript类型定义',
        '系统架构设计',
        'API接口设计',
        '用户体验优化',
      ]),
      userName: user.userName,
      userId: user.userId,
      model: faker.helpers.arrayElement(models),
      sessionCount: faker.number.int({ min: 1, max: 20 }),
      messageCount: faker.number.int({ min: 2, max: 50 }),
      startTime: formatterCN.format(startTime),
      lastTime: formatterCN.format(lastTime),
      remark: faker.lorem.sentence(),
    };
    dataList.push(dataItem);
  }

  return dataList.sort((a, b) => new Date(b.lastTime).getTime() - new Date(a.lastTime).getTime());
}

const mockData = generateMockConversationList(50);

export default eventHandler(async (event) => {
  const userinfo = verifyAccessToken(event);
  if (!userinfo) {
    return unAuthorizedResponse(event);
  }

  const query = getQuery(event);
  const { 
    pageNum = 1, 
    pageSize = 10,
    userName,
    model,
    title,
    startTimeBegin,
    startTimeEnd,
    lastTimeBegin,
    lastTimeEnd,
  } = query;

  // 过滤数据
  let filteredData = [...mockData];
  
  if (userName) {
    filteredData = filteredData.filter(item => 
      item.userName.includes(userName as string)
    );
  }
  
  if (model) {
    filteredData = filteredData.filter(item => item.model === model);
  }
  
  if (title) {
    filteredData = filteredData.filter(item => 
      item.title.includes(title as string)
    );
  }

  // 分页处理
  const total = filteredData.length;
  const start = (Number(pageNum) - 1) * Number(pageSize);
  const end = start + Number(pageSize);
  const rows = filteredData.slice(start, end);

  return useResponseSuccess({
    total,
    rows,
  });
});