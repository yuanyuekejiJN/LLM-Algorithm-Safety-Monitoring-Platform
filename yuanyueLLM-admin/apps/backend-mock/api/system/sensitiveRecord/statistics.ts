import { faker } from '@faker-js/faker';
import { verifyAccessToken } from '~/utils/jwt-utils';
import { unAuthorizedResponse, useResponseSuccess } from '~/utils/response';

export default eventHandler(async (event) => {
  const userinfo = verifyAccessToken(event);
  if (!userinfo) {
    return unAuthorizedResponse(event);
  }

  // 模拟统计数据
  const totalCount = faker.number.int({ min: 150, max: 500 });
  const pendingCount = faker.number.int({ min: 20, max: 80 });
  const todayCount = faker.number.int({ min: 5, max: 25 });
  
  const high = faker.number.int({ min: 10, max: 50 });
  const medium = faker.number.int({ min: 30, max: 100 });
  const low = totalCount - high - medium;

  const statistics = {
    totalCount,
    pendingCount,
    todayCount,
    riskLevelDistribution: {
      high,
      medium,
      low,
    },
    typeDistribution: [
      { type: 'political', count: faker.number.int({ min: 5, max: 30 }) },
      { type: 'porn', count: faker.number.int({ min: 10, max: 40 }) },
      { type: 'violence', count: faker.number.int({ min: 8, max: 25 }) },
      { type: 'spam', count: faker.number.int({ min: 20, max: 60 }) },
      { type: 'illegal', count: faker.number.int({ min: 3, max: 15 }) },
      { type: 'other', count: faker.number.int({ min: 10, max: 35 }) },
    ],
  };

  return useResponseSuccess(statistics);
});