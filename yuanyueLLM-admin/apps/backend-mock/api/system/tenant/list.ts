import { faker } from '@faker-js/faker/locale/zh_CN';

const tenants = Array.from({ length: 50 }, (_, index) => ({
  id: index + 1,
  tenantId: `tenant_${String(index + 1).padStart(3, '0')}`,
  companyName: faker.company.name(),
  contactUserName: faker.person.fullName(),
  contactPhone: faker.phone.number(),
  accountCount: faker.number.int({ min: 1, max: 1000 }),
  address: faker.location.streetAddress(),
  domain: faker.internet.domainName(),
  packageId: `package_${faker.number.int({ min: 1, max: 10 })}`,
  expireTime: faker.date.future().toISOString(),
  status: faker.helpers.arrayElement(['0', '1']), // 0-正常 1-停用
  intro: faker.lorem.paragraph(),
  remark: faker.lorem.sentence(),
  licenseNumber: faker.string.alphanumeric(18),
  createTime: faker.date.past().toISOString(),
}));

export default defineEventHandler(async (event) => {
  const query = getQuery(event);
  const { 
    pageNum = 1, 
    pageSize = 20,
    companyName,
    contactUserName,
    status,
    expireTime,
  } = query;

  let filteredTenants = [...tenants];

  // 过滤条件
  if (companyName) {
    filteredTenants = filteredTenants.filter(tenant => 
      tenant.companyName.includes(String(companyName))
    );
  }

  if (contactUserName) {
    filteredTenants = filteredTenants.filter(tenant => 
      tenant.contactUserName.includes(String(contactUserName))
    );
  }

  if (status !== undefined && status !== '') {
    filteredTenants = filteredTenants.filter(tenant => 
      tenant.status === String(status)
    );
  }

  if (expireTime) {
    const expireTimeArray = Array.isArray(expireTime) ? expireTime : [expireTime];
    if (expireTimeArray.length === 2) {
      const [startTime, endTime] = expireTimeArray;
      filteredTenants = filteredTenants.filter(tenant => {
        const tenantExpireTime = new Date(tenant.expireTime);
        return tenantExpireTime >= new Date(String(startTime)) && 
               tenantExpireTime <= new Date(String(endTime));
      });
    }
  }

  // 分页
  const total = filteredTenants.length;
  const start = (Number(pageNum) - 1) * Number(pageSize);
  const end = start + Number(pageSize);
  const records = filteredTenants.slice(start, end);

  return {
    code: 200,
    msg: '查询成功',
    data: {
      records,
      total,
      size: Number(pageSize),
      current: Number(pageNum),
      pages: Math.ceil(total / Number(pageSize)),
    },
  };
});