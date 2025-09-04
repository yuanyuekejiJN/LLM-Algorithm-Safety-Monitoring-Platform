import request from '@/utils/request/req';

export const subPromptForCheck = (params: any ) => {
    console.log('subPromptForCheck', params);
    return request({
        url: '/chat/promptCheck',
        method: 'post',
        data: params
    })
}