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

// 生成模拟敏感记录数据
function generateMockSensitiveRecords(count: number) {
  const dataList = [];
  const users = [
    { userId: 1, userName: 'admin', nickName: '管理员' },
    { userId: 2, userName: 'zhangsan', nickName: '张三' },
    { userId: 3, userName: 'lisi', nickName: '李四' },
    { userId: 4, userName: 'wangwu', nickName: '王五' },
    { userId: 5, userName: 'zhaoliu', nickName: '赵六' },
  ];
  
  const sensitiveTypes = ['political', 'porn', 'violence', 'spam', 'illegal', 'other'];
  const riskLevels = ['high', 'medium', 'low'];
  const processStatuses = ['pending', 'processed'];
  
  const sensitiveWordsByType = {
    political: ['敏感政治词汇', '政治相关', '敏感内容'],
    porn: ['色情词汇', '不当内容', '违规内容'],
    violence: ['暴力词汇', '威胁内容', '危险信息'],
    spam: ['广告词汇', '垃圾信息', '推广内容'],
    illegal: ['违法词汇', '非法信息', '禁止内容'],
    other: ['其他敏感词', '敏感信息', '不当言论'],
  };

  const originalContents = [
    '这里包含一些政治相关的敏感内容，需要进行审核处理。',
    '用户发布了包含色情词汇的不当内容，违反了平台规定。',
    '评论中出现了暴力威胁的言论，存在安全风险。',
    '这是一条包含广告推广的垃圾信息，影响用户体验。',
    '发现违法信息相关的内容，需要立即处理。',
    '其他类型的敏感言论，包含不当表达。',
    '用户在聊天中使用了不文明用语和敏感词汇。',
    '论坛帖子包含了多个违规关键词，需要审查。',
  ];

  for (let i = 0; i < count; i++) {
    const user = faker.helpers.arrayElement(users);
    const sensitiveType = faker.helpers.arrayElement(sensitiveTypes);
    const riskLevel = faker.helpers.arrayElement(riskLevels);
    const processStatus = faker.helpers.arrayElement(processStatuses);
    const triggerTime = faker.date.between({ from: '2024-01-01', to: new Date() });
    
    const sensitiveWords = faker.helpers.arrayElements(
      sensitiveWordsByType[sensitiveType as keyof typeof sensitiveWordsByType] || ['敏感词'],
      { min: 1, max: 3 }
    );
    
    const originalContent = faker.helpers.arrayElement(originalContents);
    // 对敏感词进行脱敏处理
    let maskedContent = originalContent;
    sensitiveWords.forEach(word => {
      maskedContent = maskedContent.replace(new RegExp(word, 'g'), '*'.repeat(word.length));
    });
    // 如果没有敏感词被替换，使用通用脱敏规则
    if (maskedContent === originalContent) {
      maskedContent = originalContent.replace(/敏感|政治|色情|暴力|广告|违法|不当|相关|内容|词汇|信息/g, '***');
    }
    
    const dataItem = {
      id: faker.string.uuid(),
      userId: faker.string.uuid(),
      userName: user.userName,
      sessionId: faker.helpers.maybe(() => faker.string.uuid(), { probability: 0.5 }),
      conversationId: faker.string.numeric({ length: 13 }),
      sensitiveContent: originalContent,
      filterType: faker.helpers.arrayElement([1, 2, 3, 4]),
      filterTypeName: faker.helpers.arrayElement(['本地词库', '火山云', 'AI检测', '自定义规则']),
      filterReason: '本地词库拦截',
      matchedWords: faker.helpers.arrayElement(sensitiveWords),
      userIp: faker.internet.ip(),
      userAgent: 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36',
      createTime: formatDateTime(triggerTime),
      processed: processStatus === 'processed',
      processedName: processStatus === 'processed' ? '已处理' : '待处理',
    };
    
    dataList.push(dataItem);
  }

  return dataList.sort((a, b) => new Date(b.createTime).getTime() - new Date(a.createTime).getTime());
}

const mockData = generateMockSensitiveRecords(80);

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
    filterType,
    processed,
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
  
  if (filterType) {
    filteredData = filteredData.filter(item => item.filterType === Number(filterType));
  }
  
  if (processed !== undefined) {
    filteredData = filteredData.filter(item => item.processed === (processed === 'true'));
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