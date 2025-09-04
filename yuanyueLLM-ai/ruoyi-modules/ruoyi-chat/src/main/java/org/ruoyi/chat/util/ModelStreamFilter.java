package org.ruoyi.chat.util;

import com.alibaba.fastjson2.JSONObject;
import org.ruoyi.common.chat.utils.AliModerationPlusUtil;
import org.ruoyi.common.chat.utils.CheckContentUtil;
import org.ruoyi.common.chat.utils.HSYCheckUtils;
import org.ruoyi.common.chat.utils.SensitiveFilter;
import org.ruoyi.common.core.utils.StringUtils;
import org.ruoyi.system.service.IChatRealTimeService;
import org.ruoyi.system.service.IChatSensitiveService;

public class ModelStreamFilter {

    private static StringBuilder buffer = new StringBuilder(1024);;

    private static JSONObject jsonObject;
    /**
     * 双触发机制结合
     * @param data
     * @return
     */
    public static String processChunk(IChatSensitiveService chatSensitiveService, IChatRealTimeService chatRealTimeService, Long userId, String modelName, String data) {
        buffer.append(data);
        // 分隔符触发（如遇到句号、问号或换行）
        if (buffer.length() > 0 && SentenceUtils.isLastCharPunctuation(buffer.toString())) {
            JSONObject jsonRs = filterAndFlush(chatSensitiveService,chatRealTimeService,userId,modelName);
            if(jsonRs.getBoolean("checked")){
                return "[REFUSE]" + jsonRs.getString("content");
            }
        }else if (buffer.length() >= 500) {// 阈值触发
            JSONObject jsonRs = filterAndFlush(chatSensitiveService,chatRealTimeService,userId,modelName);
            if(jsonRs.getBoolean("checked")){
                return "[REFUSE]" + jsonRs.getString("content");
            }
        }
        return data; // 一面继续缓冲，一面将文字输出
    }

    private static JSONObject filterAndFlush(IChatSensitiveService chatSensitiveService, IChatRealTimeService chatRealTimeService, Long userId, String modelName) {
        String content = buffer.toString().trim();
        JSONObject jsonObject = getJSONObject();
        String filtered ="";
        if(null != chatSensitiveService && null != chatRealTimeService){
            String mgc = SensitiveFilter.check(content.trim());
            if(StringUtils.isNotEmpty(mgc)){
                // 记录本地拦截
                chatSensitiveService.insertSensitivePrompt(userId,mgc,modelName,0,"本地词库拦截");
                jsonObject.put("checked",true);
                //jsonObject.put("content","[本地拦截]："+mgc);
            }
            else{
                JSONObject rs = HSYCheckUtils.toCheckLLMResponseStream(content.trim());
                //JSONObject rs = CheckContentUtil.sendAntiDirtRequest(content.trim());
                if(rs.getBoolean("checked")){
                    chatSensitiveService.insertSensitivePrompt(userId,content.trim(),modelName,0,"火山云拦截");
                }
                jsonObject.put("checked",rs.getBoolean("checked"));
                //jsonObject.put("content","[火山拦截]："+ rs.getString("content"));
            }
        }
        // 保留尾部片段（防敏感词跨分片）
        buffer.setLength(0);
        return jsonObject;
    }

    private static JSONObject getJSONObject(){
        if(jsonObject == null){
            jsonObject = new JSONObject();
        }
        jsonObject.put("checked",false);
        jsonObject.put("content","");
        return jsonObject;
    }

    /**
     * 检测内容中是否包含敏感词
     * @param content
     * @return
     */
    public static boolean validContentBeforeSend(IChatSensitiveService chatSensitiveService, IChatRealTimeService chatRealTimeService, Long userId, String modelName, Object content) {
        boolean isHasSensitive = false;
        if(StringUtils.isNotEmpty(SensitiveFilter.check(content.toString()))){
            // 记录本地拦截
            chatSensitiveService.insertSensitivePrompt(userId,content.toString(),modelName,0,"本地敏感词库拦截");
            isHasSensitive = true;
        }else{
            if(AliModerationPlusUtil.forCheckRequest(content.toString())){
                // 记录抖音头条拦截
                chatSensitiveService.insertSensitivePrompt(userId,content.toString(),modelName,0,"阿里模型拦截");
                isHasSensitive = true;
            }
        }
        //统计
        if(isHasSensitive){
            chatRealTimeService.insertRealTimeData(userId, modelName,1,1);
        }
        return isHasSensitive;
    }
}
