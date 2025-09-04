package org.ruoyi.common.chat.utils;


import com.alibaba.fastjson2.JSONObject;
import org.springframework.http.HttpEntity;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Component;
import org.springframework.web.client.RestTemplate;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * 抖音敏感词拦截
 */
@Component
public class CheckContentUtil {
    private static String accessToken;
    private static long expiresAt;

    private final static String jsonStr = "{\"checked\":false,\"content\":\"\"}";

    private static void refreshTokenIfNeeded() {
        // 检查token是否过期
        if (accessToken == null || System.currentTimeMillis() >= expiresAt) {
            String tokenUrl = "https://developer.toutiao.com/api/apps/v2/token";
            HttpHeaders headers = new HttpHeaders();
            headers.setContentType(MediaType.APPLICATION_JSON);

            Map<String, String> params = new HashMap<>();
            params.put("appid", "");
            params.put("secret", "");
            params.put("grant_type", "client_credential");

            HttpEntity<Map<String, String>> requestEntity = new HttpEntity<>(params, headers);
            RestTemplate restTemplate=new RestTemplate();
            ResponseEntity<Map> responseEntity = restTemplate.postForEntity(tokenUrl, requestEntity, Map.class);
            Map<String, Object> response = responseEntity.getBody();

            if (response != null && response.get("err_no").equals(0)) {
                Map<String, Object> data = (Map<String, Object>) response.get("data");
                accessToken = (String) data.get("access_token");
                Integer expiresIn = (Integer) data.get("expires_in");
                expiresAt = System.currentTimeMillis() + expiresIn * 1000L; // 将expires_in转换为毫秒并加到当前时间
            }
        }
    }

    public String getAccessToken() {
        refreshTokenIfNeeded();
        return accessToken;
    }

    public static JSONObject sendAntiDirtRequest(String content) {
        JSONObject rs = JSONObject.parseObject(jsonStr);
        refreshTokenIfNeeded();
        String requestUrl = "https://developer.toutiao.com/api/v2/tags/text/antidirt";
        HttpHeaders headers = new HttpHeaders();
        headers.setContentType(MediaType.APPLICATION_JSON);
        headers.set("X-Token", accessToken);
        Map<String, Object> task = new HashMap<>();
        task.put("content", content);

        Map<String, Object> body = new HashMap<>();
        body.put("tasks", new Map[]{task});

        HttpEntity<Map<String, Object>> requestEntity = new HttpEntity<>(body, headers);
        RestTemplate restTemplate=new RestTemplate();
        ResponseEntity<Map> responseEntity = restTemplate.postForEntity(requestUrl, requestEntity, Map.class);

        /*if (data == null) {
            System.out.println("resp is null");
            continue;
        }else if(data.getDecision().getErrCode()==-4005){
            rs.put("checked", true);
            rs.put("content", content);
            return rs;
        }*/


        if (responseEntity.getStatusCode().is2xxSuccessful()) {
            Map<String, Object> responseBody = responseEntity.getBody();
            if (responseBody != null) {
                List<Map<String, Object>> data = (List<Map<String, Object>>) responseBody.get("data");
                if (data != null && !data.isEmpty()) {
                    List predicts = ((List) data.get(0).get("predicts"));
                    if (predicts != null && !predicts.isEmpty()) {
                        Boolean hit = (Boolean) ((Map<String, Object>)predicts.get(0)).get("hit");
                        //return hit != null && hit;

                        rs.put("checked", hit != null && hit);
                        rs.put("content", content);
                        return rs;
                    }
                }
            }
        }
        return rs;
    }


    public static void main(String[] args) {
        System.out.println(sendAntiDirtRequest("你好"));
    }
}