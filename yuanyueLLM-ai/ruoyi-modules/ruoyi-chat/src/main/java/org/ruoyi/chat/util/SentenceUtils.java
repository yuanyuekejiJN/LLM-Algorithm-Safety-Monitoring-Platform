package org.ruoyi.chat.util;

import java.util.regex.Pattern;

public class SentenceUtils {
    /// 中英文标点正则（包含常见14种中文标点和ASCII英文标点）
    private static final String PUNCTUATION_PATTERN =
    //        "[，。、；：？！“”‘’（）【】…—\\x21-\\x2F\\x3A-\\x40\\x5B-\\x60\\x7B-\\x7E]";
            "[。；？！]";

    /**
     * 检测字符串最后一个字符是否为标点符号
     * @param text 待检测字符串
     * @return 末尾是标点返回true，否则false
     */
    public static boolean isLastCharPunctuation(String text) {
        if (text == null || text.isEmpty()) {
            return false;
        }
        char lastChar = text.charAt(text.length() - 1);
        return Pattern.matches(PUNCTUATION_PATTERN, String.valueOf(lastChar));
    }

    public static void main(String[] args) {
        String[] testCases = {"Hello!", "测试。", "NoPunct", ""};
        for (String str : testCases) {
            System.out.printf("\"%s\" 末尾是标点：%b\n",
                    str, isLastCharPunctuation(str));
        }
    }
}
