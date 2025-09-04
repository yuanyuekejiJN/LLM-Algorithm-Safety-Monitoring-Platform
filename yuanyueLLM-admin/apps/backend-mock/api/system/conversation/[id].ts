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

// 生成会话详情数据
function generateConversationDetail(conversationId: string) {
  const models = ['gpt-4', 'gpt-3.5-turbo', 'claude-3', 'claude-3-opus', 'gemini-pro'];
  const users = [
    { userId: 1, userName: 'admin' },
    { userId: 2, userName: '张三' },
    { userId: 3, userName: '李四' },
    { userId: 4, userName: '王五' },
    { userId: 5, userName: '赵六' },
  ];

  const user = faker.helpers.arrayElement(users);
  const model = faker.helpers.arrayElement(models);
  const sessionCount = faker.number.int({ min: 3, max: 10 });
  
  const sessions = [];
  let totalMessages = 0;
  
  for (let i = 0; i < sessionCount; i++) {
    const sessionTime = faker.date.between({ from: '2024-01-01', to: new Date() });
    const messages = [];
    const messageCount = faker.number.int({ min: 1, max: 3 });
    
    // AI回复消息
    for (let j = 0; j < messageCount; j++) {
      const aiResponses = [
        '这是一个很好的问题。根据我的理解，您可以通过以下几种方式来解决这个问题：\n\n1. 首先，确保您已经正确理解了问题的核心\n2. 然后，分析可能的解决方案\n3. 最后，选择最适合的方法实施\n\n希望这些建议对您有帮助。如果您还有其他问题，请随时告诉我。',
        '感谢您的提问。这个问题涉及到多个方面，让我为您详细解答：\n\n从技术角度来看，我们需要考虑性能、可维护性和扩展性。建议您采用模块化的设计方式，这样可以更好地管理代码结构。\n\n另外，建议您也关注一下最佳实践和行业标准。',
        '根据您描述的场景，我建议采用以下解决方案：\n\n```javascript\nfunction example() {\n  // 示例代码\n  console.log("Hello World");\n}\n```\n\n这种方法的优势在于简单易懂，同时保持了良好的代码可读性。您可以根据具体需求进行调整。',
        '您提到的这个问题确实比较复杂。让我从几个不同的角度来分析：\n\n**方案一**：传统方法\n- 优点：稳定可靠\n- 缺点：性能相对较低\n\n**方案二**：现代方法\n- 优点：性能更好\n- 缺点：学习成本较高\n\n建议您根据项目的具体情况选择合适的方案。',
        '这是一个非常实用的问题。根据我的经验，您可以按照以下步骤操作：\n\n第一步：准备环境\n第二步：配置相关参数\n第三步：执行操作\n第四步：验证结果\n\n每一步都很重要，建议您仔细执行。如果遇到问题，可以随时向我咨询。',
      ];
      
      messages.push({
        id: faker.number.int({ min: 1000, max: 9999 }),
        content: faker.helpers.arrayElement(aiResponses),
        type: 'ai',
        createTime: formatterCN.format(
          faker.date.between({ from: sessionTime, to: new Date(sessionTime.getTime() + 60000) })
        ),
      });
    }
    
    totalMessages += messages.length;
    
    const userQuestions = [
      '如何优化React应用的性能？',
      '能否帮我解释一下TypeScript的泛型？',
      'Vue3和Vue2有什么主要区别？',
      '什么是微服务架构？',
      '如何设计一个高可用的系统？',
      'Python中的装饰器是如何工作的？',
      '数据库索引的原理是什么？',
      '如何进行有效的代码审查？',
      'Docker和虚拟机有什么区别？',
      '前端性能监控应该关注哪些指标？',
    ];
    
    sessions.push({
      sessionId: faker.number.int({ min: 100, max: 999 }),
      sessionTitle: `第${i + 1}轮对话`,
      sessionContent: faker.helpers.arrayElement(userQuestions),
      createTime: formatterCN.format(sessionTime),
      messages,
    });
  }

  const startTime = faker.date.between({ from: '2024-01-01', to: '2024-06-01' });
  const lastTime = faker.date.between({ from: startTime, to: new Date() });

  return {
    conversationId,
    title: faker.helpers.arrayElement([
      '关于React开发的问题',
      'Python数据分析讨论',
      'Vue组件设计方案',
      'AI模型训练指导',
      '前端性能优化探讨',
      '数据库设计咨询',
      'TypeScript类型定义',
      '系统架构设计方案',
      'API接口设计规范',
      '用户体验优化建议',
    ]),
    userName: user.userName,
    userId: user.userId,
    model,
    startTime: formatterCN.format(startTime),
    lastTime: formatterCN.format(lastTime),
    sessionCount,
    messageCount: totalMessages,
    sessions: sessions.sort((a, b) => 
      new Date(a.createTime).getTime() - new Date(b.createTime).getTime()
    ),
  };
}

export default eventHandler(async (event) => {
  const userinfo = verifyAccessToken(event);
  if (!userinfo) {
    return unAuthorizedResponse(event);
  }

  const conversationId = getRouterParam(event, 'id');
  
  if (!conversationId) {
    return useResponseSuccess(null, '会话ID不能为空', 400);
  }

  const detailData = generateConversationDetail(conversationId);
  
  return useResponseSuccess(detailData);
});