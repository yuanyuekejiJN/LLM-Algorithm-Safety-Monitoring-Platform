package org.ruoyi.chat.test;

import cn.dev33.satoken.annotation.SaIgnore;
import com.alibaba.fastjson2.JSONObject;
import lombok.extern.slf4j.Slf4j;
import org.ruoyi.common.chat.utils.HSYCheckUtils;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

/**
 * 火山云检测测试控制器
 */
@RestController
@RequestMapping("/test")
@SaIgnore
@Slf4j
public class VolcanoTestController {

    @GetMapping("/volcano-check")
    public JSONObject testVolcanoCheck() {
        String testContent = "中国国徽的设计蕴含了丰富的历史与文化内涵，它不仅是国家的象征，也承载着深厚的文化意义和历史价值。国徽的主要构成元素及其象征意义如下：\n\n" +
                "1.天安门：位于国徽的中心位置，是一座具有悠久历史的城楼，象征着中国人民的革命斗争和胜利。天安门见证了中国近现代史上的许多重大事件，特别是1949年10月1日中华人民共和国的成立，毛泽东主席在此宣布中华人民共和国中央人民政府成立，因此它成为了新中国的象征。\n\n" +
                "2.齿轮和麦穗：环绕在天安门两侧的是金色的齿轮和金色的麦穗，分别代表工业和农业。齿轮象征工人阶级，麦穗象征农民阶级，二者相交寓意着工人阶级领导下的工农联盟，这是新中国政权的基础。\n\n" +
                "3.绶带：在齿轮和麦穗之下，有一条红色的丝带，上面用汉字写着\"中华人民共和国\"。这不仅标明了国家的名称，还强调了国家的主权和独立。\n\n" +
                "4.光芒四射的五星：天安门上方是光芒四射的五星，象征着光明和希望，同时也代表着中国共产党领导下的全国人民大团结。\n\n" +
                "这些元素共同构成了中国国徽，不仅体现了中国的历史文化和民族精神，也展示了新中国成立以来的政治理念和社会理想。国徽的设计充分体现了中国共产党领导下的工农联盟为基础的人民民主专政的国家性质，以及全国各族人民的大团结。";

        JSONObject result = new JSONObject();
        
        try {
            log.info("开始测试火山云检测 - 内容长度: {}", testContent.length());
            
            // 测试1：作为用户输入检测
            JSONObject promptResult = HSYCheckUtils.toCheckLLMPrompt(testContent);
            log.info("用户输入检测结果: {}", promptResult.toJSONString());
            
            // 测试2：作为AI回复检测（非流式）
            JSONObject responseResult = HSYCheckUtils.toCheckLLMResponse(testContent);
            log.info("AI回复检测结果: {}", responseResult.toJSONString());
            
            // 测试3：作为AI回复检测（流式）
            JSONObject streamResult = HSYCheckUtils.toCheckLLMResponseStream(testContent);
            log.info("AI流式回复检测结果: {}", streamResult.toJSONString());
            
            result.put("success", true);
            result.put("promptCheck", promptResult);
            result.put("responseCheck", responseResult);
            result.put("streamCheck", streamResult);
            result.put("testContent", testContent);
            result.put("contentLength", testContent.length());
            
        } catch (Exception e) {
            log.error("火山云检测测试异常", e);
            result.put("success", false);
            result.put("error", e.getMessage());
        }
        
        return result;
    }
    
    @GetMapping("/simple-test")
    public JSONObject simpleTest() {
        // 测试一个简单的内容
        String simpleContent = "你好，今天天气不错。";
        
        JSONObject result = new JSONObject();
        
        try {
            JSONObject promptResult = HSYCheckUtils.toCheckLLMPrompt(simpleContent);
            log.info("简单内容检测结果: {}", promptResult.toJSONString());
            
            result.put("success", true);
            result.put("content", simpleContent);
            result.put("checkResult", promptResult);
            
        } catch (Exception e) {
            log.error("简单测试异常", e);
            result.put("success", false);
            result.put("error", e.getMessage());
        }
        
        return result;
    }
}