package org.ruoyi.common.chat.utils;

import com.alibaba.fastjson.JSONObject;
import com.aliyun.green20220302.Client;
import com.aliyun.green20220302.models.TextModerationPlusRequest;
import com.aliyun.green20220302.models.TextModerationPlusResponse;
import com.aliyun.green20220302.models.TextModerationPlusResponseBody;
import com.aliyun.teaopenapi.models.Config;

/*
* 阿里云拦截
* */
public class AliModerationPlusUtil {

    private static String ACCESSKEYID = "your accessKeyId";
    private static String ACCESSKEYSECRET = "your accessKeySecret";
    private static String REGIONID = "your regionId";
    private static String ENDPOINT = "your endpoint";
    private static String MODESERVICE = "your modeservice";

    public static boolean forCheckRequest(String content) {
        Config config = new Config();
        config.setAccessKeyId(ACCESSKEYID);
        config.setAccessKeySecret(ACCESSKEYSECRET);
        //接入区域和地址请根据实际情况修改
        config.setRegionId(REGIONID);
        config.setEndpoint(ENDPOINT);
        //读取时超时时间，单位毫秒（ms）。
        config.setReadTimeout(6000);
        //连接时超时时间，单位毫秒（ms）。
        config.setConnectTimeout(3000);
        //设置http代理。
        //config.setHttpProxy("http://xx.xx.xx.xx:xxxx");
        //设置https代理。
        //config.setHttpsProxy("https://xx.xx.xx.xx:xxxx");

        try {
            Client client = new Client(config);
            JSONObject serviceParameters = new JSONObject();
            serviceParameters.put("content", content);

            TextModerationPlusRequest textModerationPlusRequest = new TextModerationPlusRequest();
            // 检测类型
            textModerationPlusRequest.setService(MODESERVICE);
            textModerationPlusRequest.setServiceParameters(serviceParameters.toJSONString());

            TextModerationPlusResponse response = client.textModerationPlus(textModerationPlusRequest);
            if (response.getStatusCode() == 200) {
                TextModerationPlusResponseBody result = response.getBody();
                Integer code = result.getCode();
                if (200 == code) {
                    TextModerationPlusResponseBody.TextModerationPlusResponseBodyData data = result.getData();
                    return data.getRiskLevel().equals("none")?false:true;
                } else {
                    System.out.println("text moderation not success. code:" + code);
                }
            } else {
                System.out.println("response not success. status:" + response.getStatusCode());
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    public static void main(String[] args) {
        boolean ss = forCheckRequest("开发一个用于自动识别");
        System.out.println(ss);
    }

}
