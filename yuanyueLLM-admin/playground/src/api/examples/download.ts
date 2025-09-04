import type { RequestResponse } from '@vben/request';

import { requestClient } from '../request';

/**
 * 下载文件，获取Blob
 * @returns Blob
 */
async function downloadFile1() {
  return requestClient.download<Blob>(
    'https://pic1.imgdb.cn/item/686e1ba358cb8da5c89806a1.png',
  );
}

/**
 * 下载文件，获取完整的Response
 * @returns RequestResponse<Blob>
 */
async function downloadFile2() {
  return requestClient.download<RequestResponse<Blob>>(
    'https://pic1.imgdb.cn/item/686e1ba358cb8da5c89806a1.png',
    {
      responseReturn: 'raw',
    },
  );
}

export { downloadFile1, downloadFile2 };
