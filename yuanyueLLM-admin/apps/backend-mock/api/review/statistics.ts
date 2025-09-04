import { faker } from '@faker-js/faker';
import { verifyAccessToken } from '~/utils/jwt-utils';
import { unAuthorizedResponse, useResponseSuccess } from '~/utils/response';

export default eventHandler(async (event) => {
  const userinfo = verifyAccessToken(event);
  if (!userinfo) {
    return unAuthorizedResponse(event);
  }

  // 生成模拟统计数据
  const statistics = {
    pendingTotal: faker.number.int({ min: 10, max: 100 }),
    todayPending: faker.number.int({ min: 2, max: 20 }),
    highPriorityCount: faker.number.int({ min: 1, max: 15 }),
    overdueCount: faker.number.int({ min: 0, max: 8 }),
    monthlyApproved: faker.number.int({ min: 50, max: 200 }),
    monthlyRejected: faker.number.int({ min: 10, max: 50 }),
    avgProcessingHours: faker.number.float({ min: 0.5, max: 24, fractionDigits: 1 }),
  };

  return useResponseSuccess(statistics);
});