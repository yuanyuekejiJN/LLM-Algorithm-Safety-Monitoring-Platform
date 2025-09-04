import { verifyAccessToken } from '~/utils/jwt-utils';
import { unAuthorizedResponse, useResponseSuccess } from '~/utils/response';

const modelList = [
  'gpt-4',
  'gpt-3.5-turbo',
  'gpt-3.5-turbo-16k', 
  'claude-3',
  'claude-3-opus',
  'claude-3-sonnet',
  'claude-3-haiku',
  'gemini-pro',
  'gemini-1.5-pro',
  'llama2-70b',
  'llama2-13b',
  'qwen-turbo',
  'qwen-plus',
  'chatglm3-6b',
  'baichuan2-13b',
];

export default eventHandler(async (event) => {
  const userinfo = verifyAccessToken(event);
  if (!userinfo) {
    return unAuthorizedResponse(event);
  }

  return useResponseSuccess(modelList);
});