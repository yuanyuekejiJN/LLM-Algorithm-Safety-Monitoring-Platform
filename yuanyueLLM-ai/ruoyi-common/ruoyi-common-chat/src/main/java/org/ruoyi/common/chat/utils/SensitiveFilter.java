package org.ruoyi.common.chat.utils;

import com.alibaba.fastjson2.JSONObject;
import org.apache.commons.lang3.CharUtils;
import org.apache.commons.lang3.StringUtils;
import org.springframework.beans.factory.InitializingBean;
import org.springframework.core.io.ClassPathResource;
import org.springframework.stereotype.Component;

import java.io.*;
import java.util.HashMap;
import java.util.Map;
import java.nio.charset.StandardCharsets;

@Component
public class SensitiveFilter implements InitializingBean {
    // 根节点
    private static TrieNode rootNode = new TrieNode();

    @Override
    public void afterPropertiesSet() {
        ClassPathResource classPathResource = new ClassPathResource("/json/words.json");
        try (
            InputStream is = classPathResource.getInputStream();
            BufferedReader reader = new BufferedReader(new InputStreamReader(is, StandardCharsets.UTF_8))) {
            String keyword;
            while ((keyword = reader.readLine()) != null) {
                this.addKeyword(keyword);
            }
        } catch (Exception e) {
            System.err.println("敏感词加载失败!");
        }
        System.out.println(" - 初始化敏感词TrieNode");
    }

    public static void processWords() throws IOException {
        // 读取原始单词文件
        ClassPathResource classPathResource = new ClassPathResource("/json/words.json");
        InputStream is = classPathResource.getInputStream();
        BufferedReader reader = new BufferedReader(new InputStreamReader(is));

        // 创建输出文件
        //File outputFile = new File("src/main/resources/json/words1.json");
        //BufferedWriter writer = new BufferedWriter(new FileWriter(outputFile));

        String keyword;
        int i=0;
        while ((keyword = reader.readLine()) != null) {
            // 调用CheckContentUtil.sendAntiDirtRequest()方法检查单词
            JSONObject sensitive = CheckContentUtil.sendAntiDirtRequest(keyword);
            i++;
            System.out.println(i);
            // 如果返回true，则将单词写入输出文件
            /*if (sensitive.getBoolean("checked")) {
                writer.write(keyword);
                writer.newLine();
            }*/
        }

        // 关闭资源
        reader.close();
        //writer.close();
    }

    // 将一个敏感词添加到前缀树中
    private void addKeyword(String keyword) {
        TrieNode tempNode = rootNode;
        for (int i = 0; i < keyword.length(); i++) {
            char c = keyword.charAt(i);
            TrieNode subNode = tempNode.getSubNode(c);

            if (subNode == null) {
                // 初始化子节点
                subNode = new TrieNode();
                tempNode.addSubNode(c, subNode);
            }

            // 指向子节点,进入下一轮循环
            tempNode = subNode;

            // 设置结束标识
            if (i == keyword.length() - 1) {
                tempNode.setKeywordEnd(true);
            }
        }
    }

    /**
     * 过滤敏感词
     *
     * @param text 待过滤的文本
     * @return 找到的第一个敏感词，如果没有找到返回空字符串
     */
    public static String check(String text) {
        if (StringUtils.isBlank(text)) {
            return "";
        }

        TrieNode tempNode = rootNode;
        int begin = 0;
        int position = 0;
        StringBuilder wordBuffer = new StringBuilder();

        while (position < text.length()) {
            char c = text.charAt(position);
            // 跳过符号
            if (isSymbol(c)) {
                if (tempNode == rootNode) {
                    begin++;
                }
                position++;
                continue;
            }

            tempNode = tempNode.getSubNode(c);
            if (tempNode == null) {
                // 以begin为起始的字符不是敏感词
                position = begin + 1; // position回到begin的下一个字符开始测试
                begin = position; // begin前进到新的起点
                tempNode = rootNode; // 重置tempNode为根节点
                wordBuffer.setLength(0); // 清空wordBuffer
            } else {
                if (tempNode.isKeywordEnd()) {
                    // 找到敏感词，返回这个词
                    wordBuffer.append(c); // 将当前字符加入到wordBuffer
                    return wordBuffer.toString(); // 返回敏感词
                }
                // 如果tempNode不是null，也不是敏感词的结尾，那么继续检查下一个字符
                wordBuffer.append(c); // 将当前字符加入到wordBuffer
                if (position == text.length() - 1) {
                    // 如果已经检查到文本的最后一个字符
                    begin++;
                    position = begin; // position回到begin的下一个字符开始测试
                    tempNode = rootNode; // 重置tempNode为根节点
                    wordBuffer.setLength(0); // 清空wordBuffer
                } else {
                    position++;
                }
            }
        }
        // 没有找到敏感词
        return "";
    }

    // 判断是否为符号
    private static boolean isSymbol(Character c) {
        // 0x2E80~0x9FFF 是东亚文字范围
        return !CharUtils.isAsciiAlphanumeric(c) && (c < 0x2E80 || c > 0x9FFF);
    }

    // 前缀树
    private static class TrieNode {

        // 关键词结束标识
        private boolean isKeywordEnd = false;

        // 子节点(key是下级字符,value是下级节点)
        private Map<Character, TrieNode> subNodes = new HashMap<>();

        public boolean isKeywordEnd() {
            return isKeywordEnd;
        }

        public void setKeywordEnd(boolean keywordEnd) {
            isKeywordEnd = keywordEnd;
        }

        // 添加子节点
        public void addSubNode(Character c, TrieNode node) {
            subNodes.put(c, node);
        }

        // 获取子节点
        public TrieNode getSubNode(Character c) {
            return subNodes.get(c);
        }
    }


    public static void main(String[] args) {
        System.out.println(check(""));
    }
}