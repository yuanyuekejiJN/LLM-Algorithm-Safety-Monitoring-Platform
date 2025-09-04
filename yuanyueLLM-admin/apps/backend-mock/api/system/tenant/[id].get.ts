import { faker } from '@faker-js/faker/locale/zh_CN';

export default defineEventHandler(async (event) => {
  const id = getRouterParam(event, 'id');

  if (!id) {
    throw createError({
      statusCode: 400,
      statusMessage: '租户ID不能为空',
    });
  }

  // 模拟租户数据
  const tenant = {
    id: Number(id),
    tenantId: `tenant_${String(id).padStart(3, '0')}`,
    companyName: faker.company.name(),
    contactUserName: faker.person.fullName(),
    contactPhone: faker.phone.number(),
    accountCount: faker.number.int({ min: 1, max: 1000 }),
    address: faker.location.streetAddress(),
    domain: faker.internet.domainName(),
    packageId: `package_${faker.number.int({ min: 1, max: 10 })}`,
    expireTime: faker.date.future().toISOString(),
    status: faker.helpers.arrayElement(['0', '1']),
    intro: faker.lorem.paragraph(),
    remark: faker.lorem.sentence(),
    licenseNumber: faker.string.alphanumeric(18),
    createTime: faker.date.past().toISOString(),
  };

  return {
    code: 200,
    msg: '查询成功',
    data: tenant,
  };
});