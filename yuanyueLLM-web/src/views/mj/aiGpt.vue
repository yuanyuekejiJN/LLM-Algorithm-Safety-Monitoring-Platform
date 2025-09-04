<script setup lang='ts'>
import { computed, ref, watch, onUnmounted } from 'vue'
import { useRoute } from 'vue-router'
import { useChat } from '../chat/hooks/useChat'
import { homeStore, useChatStore } from '@/store'
import {
    getInitChat, mlog, subModel, getSystemMessage, localSaveAny, canVisionModel
    , isTTS, subTTS, file2blob, whisperUpload, getHistoryMessage, checkDisableGpt4, chatSetting, isCanBase64Model,
} from '@/api'
import { getReviewStatus } from '@/api/user'
import { Role } from '@/api/sse/types'
//import { isNumber } from '@/utils/is'
import { useMessage } from "naive-ui";
import { t } from "@/locales";

const emit = defineEmits(['finished']);
const { addChat, updateChatSome } = useChat()
const chatStore = useChatStore()
const st = ref({ uuid: '1002', index: -1, chatType: 0, appId: '' });
const controller = ref<AbortController>();;// new AbortController();
const dataSources = computed(() => chatStore.getChatByUuid(+st.value.uuid))
const ms = useMessage();
const textRz = ref<string[]>([]);

// 审核轮询相关状态
const reviewPollingTimers = ref<Map<string, NodeJS.Timeout>>(new Map()) // 存储轮询计时器
const reviewingMessages = ref<Set<string>>(new Set()) // 正在审核的消息ID
const reviewPollingStartTime = ref<Map<string, number>>(new Map()) // 轮询开始时间

// 启动审核轮询
const startReviewPolling = (messageId: string, uuid: number, messageIndex: number, sessionId?: string) => {
    if (reviewingMessages.value.has(messageId)) {
        return // 已在审核中，避免重复轮询
    }
    
    reviewingMessages.value.add(messageId)
    reviewPollingStartTime.value.set(messageId, Date.now())
    console.log('🔍 启动静默审核轮询', { messageId, sessionId, uuid, messageIndex })
    mlog('🔍 启动静默审核轮询', { messageId, sessionId, uuid, messageIndex })
    
    const pollReviewStatus = async () => {
        try {
            mlog('🔄 执行审核轮询检查', { messageId, sessionId })
            
            // 检查轮询是否超时 (5分钟超时)
            const startTime = reviewPollingStartTime.value.get(messageId) || 0
            const currentTime = Date.now()
            const maxPollingDuration = 5 * 60 * 1000 // 5分钟
            
            if (currentTime - startTime > maxPollingDuration) {
                mlog('⏰ 审核轮询超时，停止轮询 messageId:', messageId)
                stopReviewPolling(messageId)
                return
            }
            
            // 使用传入的sessionId（用户提问的消息ID）
            const currentMessage = dataSources.value[messageIndex]
            const currentSessionId = sessionId // 直接使用传入的用户消息ID
            
            // 确保有有效的sessionId
            if (!currentSessionId) {
                mlog('❌ 缺少用户消息sessionId，跳过本次审核')
                return
            }
            
            // 确保有消息内容再进行审核
            if (!currentMessage?.text || currentMessage.text === t('mj.thinking')) {
                mlog('⏭️ 消息内容为空或思考中，等待下次轮询', { 
                    currentText: currentMessage?.text,
                    thinkingText: t('mj.thinking')
                })
                return
            }
            
            const response = await getReviewStatus(messageId, currentSessionId)
            const reviewStatus = response.data?.reviewStatus
            
            mlog('🔍 审核状态检查:', { 
                messageId, 
                sessionId: currentSessionId, 
                reviewStatus, 
                轮询时长: `${Math.floor((currentTime - startTime) / 1000)}秒` 
            })
            
            if (reviewStatus === 2) {
                // 审核通过，静默停止轮询，保持原内容显示
                stopReviewPolling(messageId)
                mlog('✅ 审核通过，保持原内容 messageId:', messageId)
            } else if (reviewStatus === 3) {
                // 审核失败，无感知替换内容
                if (currentMessage && currentMessage.text !== '我们换个话题聊聊') {
                    updateChatSome(uuid, messageIndex, { 
                        text: '我们换个话题聊聊',
                        dateTime: new Date().toLocaleString(),
                        error: false // 确保不显示为错误状态
                    })
                    mlog('🔄 审核失败，已无感知替换内容 messageId:', messageId)
                }
                stopReviewPolling(messageId)
            }
            // reviewStatus === 1 (审核中) 或其他状态时继续轮询
        } catch (error) {
            mlog('❌ 审核状态查询失败:', error)
            // 网络错误时继续轮询，确保审核机制的健壮性
        }
    }
    
    // 延迟1秒后开始首次检查，让AI有时间开始回复
    setTimeout(pollReviewStatus, 1000)
    
    // 设置定时轮询（10秒间隔）
    const timerId = setInterval(pollReviewStatus, 10000)
    reviewPollingTimers.value.set(messageId, timerId)
}

// 停止审核轮询
const stopReviewPolling = (messageId: string) => {
    const timerId = reviewPollingTimers.value.get(messageId)
    if (timerId) {
        clearInterval(timerId)
        reviewPollingTimers.value.delete(messageId)
        mlog('🛑 已清理审核轮询定时器 messageId:', messageId)
    }
    reviewingMessages.value.delete(messageId)
    reviewPollingStartTime.value.delete(messageId)
    mlog('🛑 停止审核轮询 messageId:', messageId)
}

// 清理所有轮询
const clearAllReviewPolling = () => {
    reviewPollingTimers.value.forEach((timerId, messageId) => {
        clearInterval(timerId)
        mlog('🧹 清理轮询 messageId:', messageId)
    })
    reviewPollingTimers.value.clear()
    reviewingMessages.value.clear()
    reviewPollingStartTime.value.clear()
    mlog('🧹 已清理所有审核轮询状态')
}
const goFinish = () => {
    //let dindex = st.value.index>=0? st.value.index : dataSources.value.length - 1;
    //return ;
    updateChatSome(+st.value.uuid, st.value.index, { dateTime: new Date().toLocaleString(), loading: false })
    //scrollToBottom();
    emit('finished');

    homeStore.setMyData({ act: 'scrollToBottomIfAtBottom' });
    mlog('🐞 goFinish2', st.value.uuid);
    
    // 审核轮询已在AI开始回复时启动，这里无需重复启动
    // setTimeout(() => {

    //    if(textRz.value.length>0 )  textRz.value = [];
    // }, 200 );
}

const getMessage = async (start = 1000, loadingCnt = 3) => {
    return getHistoryMessage(dataSources.value, loadingCnt, start);
}
watch(() => textRz.value, (n) => {
    //mlog('🐞 textRz',n);
    if (n.length == 0) return;
    updateChatSome(+st.value.uuid, st.value.index, { dateTime: new Date().toLocaleString(), text: n.join('') })
    //scrollToBottom();
    homeStore.setMyData({ act: 'scrollToBottomIfAtBottom' })
    //homeStore.setMyData({act:'scrollToBottom'})
}, { deep: true })
const { uuid } = useRoute().params as { uuid: string }
watch(() => homeStore.myData.act, async (n) => {

    if (n == 'gpt.submit' || n == 'gpt.whisper') {
        console.log('🚀 进入 gpt.submit 分支');
        mlog('🚀 进入 gpt.submit 分支');
        const dd: any = homeStore.myData.actData;
        let uuid2 = dd.uuid ?? uuid;
        st.value.uuid = uuid2;
        st.value.chatType = dd.chatType;
        st.value.appId = dd.appId ?? '';
        const chatSet = new chatSetting(+st.value.uuid);
        const nGptStore = chatSet.getGptConfig();
        mlog('gpt.submit', dd, dd.uuid, nGptStore);
        let model = nGptStore.model;//gptConfigStore.myData.model

        if (checkDisableGpt4(model)) {
            ms.error(t('mj.disableGpt4'));
            return false;
        }

        let promptMsg = getInitChat(dd.prompt);
        if (dd.fileBase64 && dd.fileBase64.length > 0) {
            if (!canVisionModel(model)) model = 'gpt-image';
            try {
                let images = await localSaveAny(JSON.stringify(dd.fileBase64));
                mlog('key', images);
                promptMsg.opt = { images: [images] }
            } catch (e) {
                mlog('localSaveAny error', e);
            }
        }
        if (n == 'gpt.whisper') {
            //model='whisper-1';
            try {
                let bb = await file2blob(dd.file);
                // bb.blob
                let lkey = await localSaveAny(bb);
                mlog('key', lkey);
                promptMsg.opt = { lkey }
                promptMsg.text = 'Loading...'
                promptMsg.model = 'whisper-1';
                if (dd.duration && dd.duration > 0) {
                    promptMsg.text = `${t('mj.lang')} ${dd.duration.toFixed(2)}s`;
                }
                addChat(+uuid2, promptMsg);
                homeStore.setMyData({ act: 'scrollToBottom' });
            } catch (e) {
                mlog('localSaveAny error', e);
                ms.error(t('mj.noSupperChrom'));
                return;
            }

            try {
                const formData = new FormData();
                formData.append('file', dd.file);
                formData.append('model', 'whisper-1');
                const whisper = await whisperUpload(formData);
                mlog('whisper 内容>> ', whisper);
                let opt = { duration: 0, ...promptMsg.opt };
                opt.duration = dd.duration ?? 0;
                updateChatSome(+uuid2, dataSources.value.length - 1, { text: whisper.text, opt });
                dd.prompt = whisper.text;
                //return ;
            } catch (e) {
                updateChatSome(+uuid2, dataSources.value.length - 1, { text: `${t('mj.fail')}：${e}` });
                return;
            }

        } else {
            addChat(+uuid2, promptMsg);
            homeStore.setMyData({ act: 'scrollToBottom' });
        }
        let outMsg: Chat.Chat = {
            dateTime: new Date().toLocaleString(),
            text: t('mj.thinking'),//'思考中...',
            loading: true,
            inversion: false,
            error: false,
            conversationOptions: null,
            requestOptions: { prompt: dd.prompt, options: {} },
            uuid: +uuid2,
            model,
            myid: `${Date.now()}`
        }
        // if(gptConfigStore.myData.gpts){
        //     outMsg.logo= gptConfigStore.myData.gpts.logo ;
        // }
        //  const chatSet = new chatSetting(   +st.value.uuid  );
        // const nGptStore =   chatSet.getGptConfig()  ;
        //chatSet
        if (nGptStore.gpts) {
            outMsg.logo = nGptStore.gpts.logo;
        }
        addChat(+uuid2, outMsg)
        st.value.index = dataSources.value.length - 1;
        if (textRz.value.length >= 0) textRz.value = [];

        console.log('✅ AI消息已创建，等待后台元数据启动审核轮询')
        mlog('✅ AI消息已创建，等待后台元数据启动审核轮询')

        homeStore.setMyData({ act: 'scrollToBottom' })
        let historyMesg = await getMessage();
        mlog('historyMesg', historyMesg);
        //return ;
        // let message= [ {  "role": "system", "content": getSystemMessage(  +uuid2) },
        //         ...historyMesg ];
        let message = [...historyMesg];

        if (dd.fileBase64 && dd.fileBase64.length > 0) {
            if (isCanBase64Model(model)) {
                let obj = {
                    "role": "user" as Role,
                    "content": [] as any
                }
                obj.content.push({ "type": "text", "text": dd.prompt });
                dd.fileBase64.forEach((f: any) => {
                    obj.content.push({ "type": "image_url", "image_url": { url: f } });
                });
                message.push(obj);
            } else {
                let cc = dd.prompt;
                //附件需要时远程的图片链接 或者文件 链接
                let arr = dd.fileBase64.filter((ff: string) => ff.indexOf('http') > -1);
                if (arr.length > 0) cc = arr.join(' ') + ' ' + cc;
                message.push({ "role": "user" as Role, "content": cc })
            }
        } else {
            message.push({ "role": "user" as Role, "content": dd.prompt })
        }
        let opt = {};
        if (n == 'gpt.whisper') {
            opt = {
                file: dd.file
            }
        }
        submit(model, message, opt);
    } else if (n == 'abort') {
        controller.value && controller.value.abort();
    } else if (n == 'gpt.resubmit') {
        //  if(checkDisableGpt4(gptConfigStore.myData.model)){
        //     ms.error( t('mj.disableGpt4') );
        //     return false;
        // }
        const dd: any = homeStore.myData.actData;
        let uuid2 = dd.uuid ?? uuid;
        st.value.uuid = uuid2;
        st.value.index = +dd.index;

        mlog('gpt.resubmit', dd);
        let historyMesg = await getMessage((+dd.index) - 1, 1); //
        mlog('gpt.resubmit historyMesg', historyMesg);
        let nobj = dataSources.value[dd.index];
        //mlog('gpt.resubmit model', nobj.model  );
        let model = nobj.model as string

        if (checkDisableGpt4(model)) {
            ms.error(t('mj.disableGpt4'));
            return false;
        }
        //return ;
        if (['whisper-1', 'midjourney'].indexOf(model) > -1) {
            ms.error(t('mj.noSuppertModel'));
            return;
        }

        controller.value = new AbortController();
        let message = [{ "role": "system", "content": getSystemMessage(+st.value.uuid) },
        ...historyMesg];
        textRz.value = [];

        submit(model, message);

    } else if (n == 'gpt.ttsv2') {
        const actData: any = homeStore.myData.actData;
        mlog('gpt.ttsv2', actData);
        st.value.index = actData.index;
        st.value.uuid = actData.uuid;
        ms.info(t('mj.ttsLoading'));
        const chatSet = new chatSetting(+st.value.uuid);
        const nGptStore = chatSet.getGptConfig();

        subTTS({ model: 'tts-1', input: actData.text, voice: nGptStore.tts_voice }).then(d => {
            ms.success(t('mj.ttsSuccess'));
            mlog('subTTS', d);
            //d.player.play();
            //textRz.value.push('ok');
            updateChatSome(+st.value.uuid, st.value.index
                , {
                    dateTime: new Date().toLocaleString(), loading: false

                    , opt: { duration: d.duration, lkey: d.saveID }
                });
            // goFinish();
            setTimeout(() => {
                homeStore.setMyData({ act: 'playtts', actData: { saveID: d.saveID } });
            }, 100);
        }).catch(e => {
            let emsg = (JSON.stringify(e.reason ? JSON.parse(e.reason) : e, null, 2));
            if (e.message != 'canceled' && emsg.indexOf('aborted') == -1) textRz.value.push("\n" + t('mjchat.failReason') + " \n```\n" + emsg + "\n```\n");
            //goFinish();
        });
    }
})

const submit = (model: string, message: any[], opt?: any) => {
    mlog('提交Model', model, message, opt);
    const chatSet = new chatSetting(+st.value.uuid);
    const nGptStore = chatSet.getGptConfig();
    controller.value = new AbortController();
    if (model == 'whisper-1') {
        //mlog('whisper-12323',opt  );
        const formData = new FormData();
        formData.append('file', opt.file);
        formData.append('model', 'whisper-1');
        //GptUploader('/v1/audio/transcriptions',formData).then(r=>{
        whisperUpload(formData).then(r => {
            //mlog('语音识别成功', r );
            textRz.value.push(r.text);
            goFinish();
        }).catch(e => {
            let emsg = ((e.message ?? JSON.stringify(e)));
            textRz.value.push("\n" + t('mj.failOcr') + ":\n```\n" + emsg + "\n```\n");
            goFinish();
        });
        return;
    } else if (isTTS(model)) {
        let text = message[message.length - 1].content;
        mlog('whisper-tts', message[message.length - 1], text);
        subTTS({ model, input: text, voice: nGptStore.tts_voice }).then(d => {
            mlog('subTTS', d);
            //d.player.play();
            //textRz.value.push('ok');
            updateChatSome(+st.value.uuid, st.value.index
                , {
                    dateTime: new Date().toLocaleString(), loading: false
                    , text: 'ok'
                    , opt: { duration: d.duration, lkey: d.saveID }
                });
            goFinish();
            setTimeout(() => {
                homeStore.setMyData({ act: 'playtts', actData: { saveID: d.saveID } });
            }, 100);
        }).catch(e => {
            let emsg = (JSON.stringify(e.reason ? JSON.parse(e.reason) : e, null, 2));
            if (e.message != 'canceled' && emsg.indexOf('aborted') == -1) textRz.value.push("\n" + t('mjchat.failReason') + " \n```\n" + emsg + "\n```\n");
            goFinish();
        });

    } else {
        // 获取当前聊天的conversationId (Long类型)
        const conversationId = chatStore.getCurrentConversationId || undefined
        // 获取当前聊天的标题
        const conversationTitle = chatStore.getCurrentConversationTitle || undefined
        
        // 调试信息：打印conversationId和标题
        mlog('🔍 conversationId:', conversationId)
        mlog('🔍 conversationTitle:', conversationTitle)
        mlog('🔍 当前会话UUID:', st.value.uuid)
        
        subModel({
            message, model,
            uuid: st.value.uuid //当前会话
            , onMessage: (d) => {
                mlog('🐞消息', d)
                
                // 处理元数据（包含messageId和sessionId）
                if (d.metadata && d.metadata.messageId && d.metadata.sessionId) {
                    console.log('🚀 接收到元数据，启动审核轮询', {
                        messageId: d.metadata.messageId,
                        sessionId: d.metadata.sessionId
                    });
                    
                    // 使用后台返回的正确ID启动审核轮询
                    if (!reviewingMessages.value.has(d.metadata.messageId)) {
                        startReviewPolling(d.metadata.messageId, +st.value.uuid, st.value.index, d.metadata.sessionId);
                    }
                } 
                
                // 处理文本内容
                if (d.text) {
                    textRz.value.push(d.text)
                }
                
                // 处理被拒绝的内容
                if (d.isRefused) {
                    console.log('❌ 内容被后台直接拒绝');
                }
            },
            onError: (e: any) => {
                mlog('onError', e)
                let emsg = (JSON.stringify(e.reason ? JSON.parse(e.reason) : e, null, 2))
                //if(emsg=='{}' ) emsg= JSON.stringify(e );
                if (e.message != 'canceled' && emsg.indexOf('aborted') == -1) textRz.value.push("\n" + t('mjchat.failReason') + "\n```\n" + emsg + "\n```\n")
                goFinish()
            },
            signal: controller.value.signal,
            kid: '',
            chatType: st.value.chatType,
            appId: st.value.appId,
            conversationId: conversationId,  // 传递conversationId
            conversationTitle: conversationTitle  // 新增：传递会话标题
        }).then(() => goFinish()).catch(e => {
            if (e.message != 'canceled') textRz.value.push("\n" + t('mj.fail') + ":\n```\n" + (e.reason ?? JSON.stringify(e, null, 2)) + "\n```\n")
            goFinish();
        });
    }
}

// 组件销毁时清理所有轮询
onUnmounted(() => {
    clearAllReviewPolling();
    mlog('🧹 组件销毁，已清理所有审核轮询');
});

homeStore.setMyData({ isLoader: false });
</script>
<template>

</template>
