package org.ruoyi.controller;

import cn.dev33.satoken.annotation.SaIgnore;
import org.ruoyi.common.chat.utils.SensitiveFilter;
import org.ruoyi.common.core.utils.StringUtils;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.bind.annotation.RestController;

/**
 * 首页
 *
 * @author Lion Li
 */
@SaIgnore
@RestController
public class IndexController {

    /**
     * 访问首页，提示语
     */
    @GetMapping("/")
    public String index() {
        return "RuoYi AI启动成功！";
    }

    /**
     * 敏感词测试
     * @param text
     * @return
     */
    @GetMapping("/forTest")
    public String test(String text){
        String sensitive = SensitiveFilter.check(text);
        if(StringUtils.isNotEmpty(sensitive)){
            return "发现敏感词："+sensitive;
        }else{
            return "未发现敏感词";
        }
    }

}
