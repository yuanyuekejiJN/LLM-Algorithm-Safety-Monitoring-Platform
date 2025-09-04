import { faker } from '@faker-js/faker';
import { verifyAccessToken } from '~/utils/jwt-utils';
import { unAuthorizedResponse, useResponseSuccess } from '~/utils/response';

// 格式化时间为 YYYY-MM-DD HH:mm:ss 格式
function formatDateTime(date: Date): string {
  const year = date.getFullYear();
  const month = String(date.getMonth() + 1).padStart(2, '0');
  const day = String(date.getDate()).padStart(2, '0');
  const hours = String(date.getHours()).padStart(2, '0');
  const minutes = String(date.getMinutes()).padStart(2, '0');
  const seconds = String(date.getSeconds()).padStart(2, '0');
  
  return `${year}-${month}-${day} ${hours}:${minutes}:${seconds}`;
}

// 生成模拟待审核数据
function generateMockPendingReviews(count: number) {
  const dataList = [];
  const users = [
    { userId: '1960980405364572162', userName: 'user1' },
    { userId: '1960980405364572163', userName: 'user2' },
    { userId: '1960980405364572164', userName: 'user3' },
    { userId: '1960980405364572165', userName: 'admin' },
    { userId: '1960980405364572166', userName: 'test' },
  ];
  
  const sampleContents = [
    '中国国徽的设计蕴含了丰富的历史与文化内涵，它不仅是国家的象征，也体现了中国的历史文化传统和现代国家的价值观。',
    '中国当代文学自改革开放以来经历了显著的发展，其发展趋势可以概括为以下几个方面：多元化与个性化、现实主义与批判意识等。',
    '314 事件相关内容需要审核',
    '习独断专行等政治敏感内容',
    '包含敏感词汇的用户输入内容，需要进行人工审核',
    '用户发布了可能违规的内容，包含不当言论',
    '系统检测到疑似违规的对话内容，请审核员进行处理',
    'AI回复中可能包含需要审核的敏感信息',
  ];
  
  const matchedWordsList = ['314事件', '习独断专行', '违规内容', '肥臀', '敏感词', '政治', '不当言论'];
  const filterReasons = ['本地词库拦截', '火山云检测待AI审核', '分块本地检测', 'AI内容审核'];
  
  for (let i = 0; i < count; i++) {
    const user = faker.helpers.arrayElement(users);
    const contentType = faker.helpers.arrayElement([1, 2]); // 1: 用户输入, 2: AI回复
    const filterType = faker.helpers.arrayElement([1, 2, 3, 4]);
    const reviewStatus = faker.helpers.arrayElement([0, 1, 2, 3]); // 0: 无需审核, 1: 待审核, 2: 审核通过, 3: 审核拒绝
    const createTime = faker.date.between({ from: '2024-01-01', to: new Date() });
    const reviewTime = reviewStatus > 1 ? faker.date.between({ from: createTime, to: new Date() }) : null;
    
    const filterTypeNames = {
      1: '本地词库',
      2: '火山云', 
      3: 'AI检测',
      4: '自定义规则',
    };
    
    const contentTypeNames = {
      1: '用户输入',
      2: 'AI回复',
    };
    
    const reviewStatusNames = {
      0: '无需审核',
      1: '待审核',
      2: '审核通过',
      3: '审核拒绝',
    };
    
    const reviewTypeNames = {
      0: '无',
      1: '人工审核',
      2: 'AI审核',
    };
    
    const dataItem = {
      id: faker.string.uuid(),
      userId: user.userId,
      userName: user.userName,
      sessionId: faker.helpers.maybe(() => faker.string.uuid(), { probability: 0.7 }),
      conversationId: faker.string.numeric({ length: 13 }),
      sensitiveContent: faker.helpers.arrayElement(sampleContents),
      filterType,
      filterTypeName: filterTypeNames[filterType as keyof typeof filterTypeNames],
      filterReason: faker.helpers.arrayElement(filterReasons),
      matchedWords: faker.helpers.arrayElement(matchedWordsList),
      userIp: faker.helpers.maybe(() => faker.internet.ip(), { probability: 0.8 }),
      userAgent: faker.helpers.maybe(() => 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', { probability: 0.8 }),
      createTime: formatDateTime(createTime),
      contentType,
      contentTypeName: contentTypeNames[contentType as keyof typeof contentTypeNames],
      reviewStatus,
      reviewStatusName: reviewStatusNames[reviewStatus as keyof typeof reviewStatusNames],
      reviewType: reviewStatus > 1 ? faker.helpers.arrayElement([1, 2]) : 0,
      reviewTypeName: reviewStatus > 1 ? faker.helpers.arrayElement(['人工审核', 'AI审核']) : '无',
      reviewTime: reviewTime ? formatDateTime(reviewTime) : null,
      reviewerId: reviewStatus > 1 ? faker.helpers.maybe(() => faker.string.uuid(), { probability: 0.6 }) : null,
      reviewerName: reviewStatus > 1 ? faker.helpers.maybe(() => faker.helpers.arrayElement(['管理员A', '审核员B', 'Kimi AI']), { probability: 0.6 }) : null,
      reviewRemark: reviewStatus > 1 ? faker.helpers.maybe(() => faker.helpers.arrayElement(['审核通过', '内容合规', 'Kimi AI审核: 通过', '人工审核拒绝']), { probability: 0.7 }) : null,
    };
    
    dataList.push(dataItem);
  }
  
  return dataList.sort((a, b) => new Date(b.createTime).getTime() - new Date(a.createTime).getTime());
}

const mockData = generateMockPendingReviews(50);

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
    contentType,
    filterType,
    reviewStatus,
    createTimeBegin,
    createTimeEnd,
  } = query;

  // 过滤数据
  let filteredData = [...mockData];
  
  if (userName) {
    filteredData = filteredData.filter(item => 
      item.userName.includes(userName as string)
    );
  }
  
  if (contentType) {
    filteredData = filteredData.filter(item => item.contentType === Number(contentType));
  }
  
  if (filterType) {
    filteredData = filteredData.filter(item => item.filterType === Number(filterType));
  }
  
  if (reviewStatus !== undefined) {
    filteredData = filteredData.filter(item => item.reviewStatus === Number(reviewStatus));
  }

  // 时间过滤
  if (createTimeBegin) {
    filteredData = filteredData.filter(item => 
      new Date(item.createTime) >= new Date(createTimeBegin as string)
    );
  }
  
  if (createTimeEnd) {
    filteredData = filteredData.filter(item => 
      new Date(item.createTime) <= new Date(createTimeEnd as string)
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