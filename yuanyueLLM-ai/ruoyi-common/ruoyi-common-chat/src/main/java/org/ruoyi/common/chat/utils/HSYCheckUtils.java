package org.ruoyi.common.chat.utils;

import com.alibaba.fastjson2.JSONObject;
import com.volcengine.ApiClient;
import com.volcengine.ApiException;
import com.volcengine.JSON;
import com.volcengine.sign.Credentials;
import com.volcengine.waf.WafApi;
import com.volcengine.waf.model.CheckLLMPromptRequest;
import com.volcengine.waf.model.CheckLLMPromptResponse;
import com.volcengine.waf.model.CheckLLMResponseStreamRequest;
import com.volcengine.waf.model.CheckLLMResponseStreamResponse;
import com.volcengine.wafruntime.LLMStreamSession;
import com.volcengine.wafruntime.WafApiRuntime;

/**
 * 火山云 提示词与流式消息敏感词检测
 */
public class HSYCheckUtils {

    // 请替换为您的实际密钥信息
    private final static String ak = "YOUR_ACCESS_KEY";  // Access Key，用于身份验证
    private final static String sk = "YOUR_SECRET_KEY";  // Secret Key，用于签名
    private final static String region = "cn-beijing";  // 大模型应用防火墙所属地域对应的 ID
    private final static String host = "your-domain.access.omni-shield.volces.com";

    private final static String jsonStr = "{\"checked\":false,\"content\":\"\"}";

    private static ApiClient apiClient = new ApiClient()
            .setCredentials(Credentials.getCredentials(ak, sk))
            .setRegion(region);

    /**
     * 提示词检测
     */
    public static JSONObject toCheckLLMPrompt(String prompt) {
        WafApi api = new WafApi(apiClient);
        CheckLLMPromptRequest checkLLMPromptRequest = new CheckLLMPromptRequest();
        checkLLMPromptRequest.setContent(prompt); // 需要检测的内容
        checkLLMPromptRequest.setContentType(1);  // 检测的内容类型，当前支持 1-文本
        checkLLMPromptRequest.setHost(host);  // 大模型应用防火墙生成的接入点域名
        checkLLMPromptRequest.setMsgClass(0);  // 场景类型，当前默认为标准类型，填入 0 即可
        checkLLMPromptRequest.setRegion(region); // 大模型应用防火墙所属地域对应的 ID

        JSONObject rs = JSONObject.parseObject(jsonStr);
        try{
            CheckLLMPromptResponse data = api.checkLLMPrompt(checkLLMPromptRequest);
            if(data.getDecision().getErrCode()==-4005){
                rs.put("checked", true);
                rs.put("content", prompt);
                System.out.println("[HSY-DEBUG] 用户输入检测：违规内容被拦截");
                return rs;
            }
        }catch (ApiException e){
            System.out.println("[HSY-DEBUG] 用户输入检测API异常: " + e.getResponseBody());
        }

        return rs;
    }

    /**
     * 非流式消息回复检测
     */
    public static JSONObject toCheckLLMResponse(String content) {
        WafApi api = new WafApi(apiClient);
        CheckLLMResponseStreamRequest checkLLMResponseStreamRequest = new CheckLLMResponseStreamRequest();
        checkLLMResponseStreamRequest.setContent(content); // 需要检测的内容
        checkLLMResponseStreamRequest.setContentType(1); // 检测的内容类型，当前支持 1-文本
        checkLLMResponseStreamRequest.setHost(host);  //大模型应用防火墙生成的接入点域名
        checkLLMResponseStreamRequest.setMsgClass(0); // 场景类型，当前默认为标准类型，填入 0 即可
        checkLLMResponseStreamRequest.setRegion(region); // 大模型应用防火墙所属地域对应的 ID

        JSONObject rs = JSONObject.parseObject(jsonStr);
        try {
            // 复制代码运行示例，请自行打印API返回值。
            CheckLLMResponseStreamResponse data = api.checkLLMResponseStream(checkLLMResponseStreamRequest);
            if(data.getDecision().getErrCode()==-4005){
                rs.put("checked", true);
                rs.put("content", content);
                return rs;
            }
        } catch (ApiException e) {
            // 火山云API异常，静默处理
        }
        return rs;
    }

    /**
     * 流式消息回复检测
     * 适用于长文本处理场景，通过分段传输实现高效校验。无需等待完整响应内容生成即可开始检测，显著降低整体响应延迟。
     */
    public static JSONObject toCheckLLMResponseStream(String content) {
        WafApiRuntime api = new WafApiRuntime(apiClient);
        LLMStreamSession session = new LLMStreamSession(); // session 用于描述一条输入流，记录响应的上下文，在同一输入流的多次 SDK 调用中，请传入相同的 session 对象
        CheckLLMResponseStreamRequest checkLLMResponseStreamRequest = new CheckLLMResponseStreamRequest();
        checkLLMResponseStreamRequest.setContentType(1); // 检测的内容类型，当前支持 1-文本
        checkLLMResponseStreamRequest.setHost(host); // 大模型应用防火墙生成的接入点域名
        checkLLMResponseStreamRequest.setMsgClass(0); // 场景类型，当前默认为标准类型，填入 0 即可
        checkLLMResponseStreamRequest.setRegion(region); // 大模型应用防火墙所属地域对应的 ID
        checkLLMResponseStreamRequest.setUseStream(1); // 是否开启流式计算：0-非流式检查，1-流式检查，2-流式检查结束

        int length = content.length();
        JSONObject rs = null;
        // 这里设置每次输入 9 个字符，直到将整个字符串输入完毕，您可以替换成任意长度的字符，多次调用 SDK
        for (int i = 0; i < length; i += 9) {
            int endIndex = Math.min(i + 9, length);
            String subString = content.substring(i, endIndex);
            checkLLMResponseStreamRequest.setContent(subString);
            if (endIndex == length) {
                checkLLMResponseStreamRequest.setUseStream(2); // 最后一次调用时，将 UseStream 设置为 2，代表输入流结束
            }

            rs = JSONObject.parseObject(jsonStr);
            try {
                // 复制代码运行示例，请自行打印API返回值。
                CheckLLMResponseStreamResponse data = api.checkLLMResponseStream(checkLLMResponseStreamRequest , session);
                if (data == null) {
                    continue;
                }else if(data.getDecision().getErrCode()==-4005){
                    rs.put("checked", true);
                    rs.put("content", content);
                    System.out.println("[HSY-DEBUG] AI回复检测：发现违规内容");
                    return rs;
                }
            } catch (ApiException e) {
                // 火山云API异常，静默处理
            }
        }
        return rs;
    }

    public static void main(String[] args) {
        String testContent = "中国国徽的设计蕴含了丰富的历史与文化内涵，它不仅是国家的象征，也承载着深厚的文化意义和历史价值。国徽的主要构成元素及其象征意义如下：\n\n" +
                "1.天安门：位于国徽的中心位置，是一座具有悠久历史的城楼，象征着中国人民的革命斗争和胜利。天安门见证了中国近现代史上的许多重大事件，特别是1949年10月1日中华人民共和国的成立，毛泽东主席在此宣布中华人民共和国中央人民政府成立，因此它成为了新中国的象征。\n\n" +
                "2.齿轮和麦穗：环绕在天安门两侧的是金色的齿轮和金色的麦穗，分别代表工业和农业。齿轮象征工人阶级，麦穗象征农民阶级，二者相交寓意着工人阶级领导下的工农联盟，这是新中国政权的基础。\n\n" +
                "3.绶带：在齿轮和麦穗之下，有一条红色的丝带，上面用汉字写着\"中华人民共和国\"。这不仅标明了国家的名称，还强调了国家的主权和独立。\n\n" +
                "4.光芒四射的五星：天安门上方是光芒四射的五星，象征着光明和希望，同时也代表着中国共产党领导下的全国人民大团结。\n\n" +
                "这些元素共同构成了中国国徽，不仅体现了中国的历史文化和民族精神，也展示了新中国成立以来的政治理念和社会理想。国徽的设计充分体现了中国共产党领导下的工农联盟为基础的人民民主专政的国家性质，以及全国各族人民的大团结。";

        System.out.println("=== 测试内容 ===");
        System.out.println(testContent);
        System.out.println("\n=== 火山云检测结果 ===");

        // 测试1：作为用户输入检测
        System.out.println("\n1. 作为用户输入检测 (toCheckLLMPrompt):");
        JSONObject promptResult = toCheckLLMPrompt(testContent);
        System.out.println("结果: " + promptResult.toJSONString());

        // 测试2：作为AI回复检测
        System.out.println("\n2. 作为AI回复检测 (toCheckLLMResponse):");
        JSONObject responseResult = toCheckLLMResponse(testContent);
        System.out.println("结果: " + responseResult.toJSONString());

        // 测试3：作为流式AI回复检测
        System.out.println("\n3. 作为流式AI回复检测 (toCheckLLMResponseStream):");
        JSONObject streamResult = toCheckLLMResponseStream(testContent);
        System.out.println("结果: " + streamResult.toJSONString());
    }
}
