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

// 生成敏感记录详情数据
function generateSensitiveRecordDetail(recordId: string) {
  const users = [
    { userId: 1, userName: 'admin', nickName: '管理员', avatar: '', email: 'admin@example.com' },
    { userId: 2, userName: 'zhangsan', nickName: '张三', avatar: '', email: 'zhangsan@example.com' },
    { userId: 3, userName: 'lisi', nickName: '李四', avatar: '', email: 'lisi@example.com' },
    { userId: 4, userName: 'wangwu', nickName: '王五', avatar: '', email: 'wangwu@example.com' },
    { userId: 5, userName: 'zhaoliu', nickName: '赵六', avatar: '', email: 'zhaoliu@example.com' },
  ];

  const sensitiveTypes = ['political', 'porn', 'violence', 'spam', 'illegal', 'other'];
  const riskLevels = ['high', 'medium', 'low'];
  const processStatuses = ['pending', 'processed'];

  const userInfo = faker.helpers.arrayElement(users);
  const sensitiveType = faker.helpers.arrayElement(sensitiveTypes);
  const riskLevel = faker.helpers.arrayElement(riskLevels);
  const processStatus = faker.helpers.arrayElement(processStatuses);
  const triggerTime = faker.date.between({ from: '2024-01-01', to: new Date() });

  // 根据类型生成敏感词
  const sensitiveWordsByType = {
    political: [
      { word: '政治敏感词', type: 'political', riskLevel: 'high' },
      { word: '敏感政治内容', type: 'political', riskLevel: 'medium' },
    ],
    porn: [
      { word: '色情词汇', type: 'porn', riskLevel: 'high' },
      { word: '不当内容', type: 'porn', riskLevel: 'medium' },
    ],
    violence: [
      { word: '暴力威胁', type: 'violence', riskLevel: 'high' },
      { word: '危险言论', type: 'violence', riskLevel: 'medium' },
    ],
    spam: [
      { word: '广告推广', type: 'spam', riskLevel: 'low' },
      { word: '垃圾信息', type: 'spam', riskLevel: 'medium' },
    ],
    illegal: [
      { word: '违法信息', type: 'illegal', riskLevel: 'high' },
      { word: '非法内容', type: 'illegal', riskLevel: 'high' },
    ],
    other: [
      { word: '其他敏感词', type: 'other', riskLevel: 'low' },
      { word: '不当言论', type: 'other', riskLevel: 'medium' },
    ],
  };

  const originalContents = {
    political: '这里包含一些政治敏感词相关的内容，涉及敏感政治内容，需要进行严格审核和处理。',
    porn: '用户发布了包含色情词汇和不当内容的违规信息，严重违反了平台的社区规定。',
    violence: '评论中出现了暴力威胁和危险言论，对其他用户造成了心理威胁，存在安全风险。',
    spam: '这是一条包含广告推广和垃圾信息的违规内容，严重影响了正常用户的使用体验。',
    illegal: '发现了包含违法信息和非法内容的严重违规行为，需要立即采取处理措施。',
    other: '其他类型的敏感言论，包含其他敏感词和不当言论，需要进行审核处理。',
  };

  const originalContent = originalContents[sensitiveType as keyof typeof originalContents];
  const maskedContent = originalContent.replace(/敏感词|政治敏感词|敏感政治内容|色情词汇|不当内容|暴力威胁|危险言论|广告推广|垃圾信息|违法信息|非法内容|其他敏感词|不当言论/g, '***');

  const sensitiveWordsList = sensitiveWordsByType[sensitiveType as keyof typeof sensitiveWordsByType] || [];
  const selectedWords = faker.helpers.arrayElements(sensitiveWordsList, { min: 1, max: 2 });
  
  const sensitiveWords = selectedWords.map((wordInfo, index) => ({
    id: index + 1,
    word: wordInfo.word,
    type: wordInfo.type,
    riskLevel: wordInfo.riskLevel,
    position: {
      start: originalContent.indexOf(wordInfo.word),
      end: originalContent.indexOf(wordInfo.word) + wordInfo.word.length,
    },
  }));

  // 生成处理历史
  const processHistory = [];
  if (processStatus === 'processed') {
    processHistory.push({
      id: 1,
      processorId: faker.number.int({ min: 1, max: 5 }),
      processorName: faker.helpers.arrayElement(['管理员A', '管理员B', '审核员C', '系统管理员', '内容审核员']),
      processTime: formatterCN.format(faker.date.between({ from: triggerTime, to: new Date() })),
      action: '标记已处理',
      remark: faker.helpers.arrayElement([
        '经审核，内容已处理完毕',
        '违规内容已删除，用户已警告',
        '敏感内容已脱敏处理',
        '已联系用户进行整改',
        '',
      ]),
    });
  }

  return {
    id: recordId,
    userInfo,
    originalContent,
    maskedContent,
    sensitiveWords,
    contextContent: faker.helpers.arrayElement([
      '用户在群聊中发表了上述言论，引起了其他成员的不适...',
      '该内容出现在用户的个人动态中，已被多人举报...',
      '评论区出现的违规内容，影响了正常的讨论氛围...',
      '私信中包含的敏感信息，可能涉及违规行为...',
      '',
    ]),
    triggerTime: formatterCN.format(triggerTime),
    riskLevel,
    processStatus,
    processHistory,
    source: {
      type: faker.helpers.arrayElement(['chat', 'comment', 'post', 'message', 'forum']),
      sourceId: faker.string.uuid(),
      title: faker.helpers.arrayElement([
        '用户群聊记录',
        '商品评论',
        '动态发布',
        '私信对话',
        '论坛帖子',
        '直播间聊天',
      ]),
    },
  };
}

export default eventHandler(async (event) => {
  const userinfo = verifyAccessToken(event);
  if (!userinfo) {
    return unAuthorizedResponse(event);
  }

  const recordId = getRouterParam(event, 'id');
  
  if (!recordId) {
    return useResponseSuccess(null, '记录ID不能为空', 400);
  }

  const detailData = generateSensitiveRecordDetail(recordId);
  
  return useResponseSuccess(detailData);
});