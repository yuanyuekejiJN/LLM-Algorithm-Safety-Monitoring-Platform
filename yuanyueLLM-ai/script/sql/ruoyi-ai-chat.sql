/*
 Navicat Premium Data Transfer

 Source Server         : ruoyiaichat
 Source Server Type    : MySQL
 Source Server Version : 80012 (8.0.12)
 Source Host           : localhost:3306
 Source Schema         : ruoyi-ai-chat

 Target Server Type    : MySQL
 Target Server Version : 80012 (8.0.12)
 File Encoding         : 65001

 Date: 04/09/2025 07:49:56
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for chat_config
-- ----------------------------
DROP TABLE IF EXISTS `chat_config`;
CREATE TABLE `chat_config`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `category` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '配置类型',
  `config_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '配置名称',
  `config_value` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '配置值',
  `config_dict` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '说明',
  `create_dept` bigint(20) NULL DEFAULT NULL COMMENT '创建部门',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  `version` int(11) NULL DEFAULT NULL COMMENT '版本',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 1代表删除）',
  `update_ip` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '更新IP',
  `tenant_id` bigint(20) NOT NULL DEFAULT 0 COMMENT '租户Id',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `unique_category_key`(`category` ASC, `config_name` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1897610056458412053 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '配置信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of chat_config
-- ----------------------------
INSERT INTO `chat_config` VALUES (1779450794448789505, 'chat', 'apiKey', 'sk-xx', 'API 密钥', 103, '2024-04-14 18:05:05', '1', '1', '2025-03-31 19:54:16', NULL, NULL, '0', NULL, 0);
INSERT INTO `chat_config` VALUES (1779450794872414210, 'chat', 'apiHost', 'https://api.pandarobot.chat/', 'API 地址', 103, '2024-04-14 18:05:05', '1', '1', '2025-03-31 19:54:16', NULL, NULL, '0', NULL, 0);
INSERT INTO `chat_config` VALUES (1779497340548784129, 'pay', 'pid', '1000', '商户PID', 103, '2024-04-14 21:10:02', '1', '1', '2025-05-23 15:11:40', NULL, NULL, '0', NULL, 0);
INSERT INTO `chat_config` VALUES (1779497340938854401, 'pay', 'key', 'xx', '商户密钥', 103, '2024-04-14 21:10:02', '1', '1', '2025-05-23 15:11:40', NULL, NULL, '0', NULL, 0);
INSERT INTO `chat_config` VALUES (1779497341135986690, 'pay', 'payUrl', 'https://pay.pandarobot.chat/mapi.php', '支付地址', 103, '2024-04-14 21:10:02', '1', '1', '2025-05-23 15:11:40', NULL, NULL, '0', NULL, 0);
INSERT INTO `chat_config` VALUES (1779497341400227842, 'pay', 'notify_url', 'https://www.pandarobot.chat/pay/notifyUrl', '回调地址', 103, '2024-04-14 21:10:02', '1', '1', '2025-05-23 15:11:40', NULL, NULL, '0', NULL, 0);
INSERT INTO `chat_config` VALUES (1779497341588971522, 'pay', 'return_url', 'https://www.pandarobot.chat/pay/returnUrl', '跳转通知', 103, '2024-04-14 21:10:02', '1', '1', '2024-04-28 17:46:31', NULL, NULL, '0', NULL, 0);
INSERT INTO `chat_config` VALUES (1779513580331835394, 'mail', 'host', 'smtp.163.com', '主机地址', 103, '2024-04-14 22:14:34', '1', '1', '2025-07-11 17:45:12', NULL, NULL, '0', NULL, 0);
INSERT INTO `chat_config` VALUES (1779513580658991106, 'mail', 'port', '465', '主机端口', 103, '2024-04-14 22:14:34', '1', '1', '2025-07-11 17:45:12', NULL, NULL, '0', NULL, 0);
INSERT INTO `chat_config` VALUES (1779513580919037953, 'mail', 'from', 'yykj_reg@163.com', '发送方', 103, '2024-04-14 22:14:34', '1', '1', '2025-07-11 17:45:12', NULL, NULL, '0', NULL, 0);
INSERT INTO `chat_config` VALUES (1779513581107781634, 'mail', 'user', 'yykj_reg@163.com', '用户名', 103, '2024-04-14 22:14:34', '1', '1', '2025-07-11 17:45:13', NULL, NULL, '0', NULL, 0);
INSERT INTO `chat_config` VALUES (1779513581309108225, 'mail', 'pass', 'TUiLgtdSMyQzXkPq', '授权码', 103, '2024-04-14 22:14:34', '1', '1', '2025-07-11 17:45:13', NULL, NULL, '0', NULL, 0);
INSERT INTO `chat_config` VALUES (1786058372188569602, 'review', 'enabled', 'false', '文本审核', 103, '2024-05-02 23:41:14', '1', '1', '2025-03-30 22:45:29', NULL, NULL, '0', NULL, 0);
INSERT INTO `chat_config` VALUES (1786058372637360129, 'review', 'apiKey', 'xx', 'apiKey', 103, '2024-05-02 23:41:14', '1', '1', '2025-03-30 22:45:29', NULL, NULL, '0', NULL, 0);
INSERT INTO `chat_config` VALUES (1786058372897406977, 'review', 'secretKey', 'xx', 'secretKey', 103, '2024-05-02 23:41:14', '1', '1', '2025-03-30 22:45:29', NULL, NULL, '0', NULL, 0);
INSERT INTO `chat_config` VALUES (1792207511704100866, 'sys', 'name', '熊猫助手', '网站名称', 103, '2024-05-19 22:55:43', '1', '1', '2025-03-26 19:48:33', NULL, NULL, '0', NULL, 0);
INSERT INTO `chat_config` VALUES (1792207512089976834, 'sys', 'logoImage', 'http://panda-1253683406.cos.ap-guangzhou.myqcloud.com/panda/2024/05/19/4c106628754b4bd882a4c002eaa317f5.jpg', '网站logo', 103, '2024-05-19 22:55:43', '1', '1', '2025-03-26 19:48:33', NULL, NULL, '0', NULL, 0);
INSERT INTO `chat_config` VALUES (1792207512412938241, 'sys', 'copyright', 'ageerle', '版权信息', 103, '2024-05-19 22:55:43', '1', '1', '2025-03-26 19:48:33', NULL, NULL, '0', NULL, 0);
INSERT INTO `chat_config` VALUES (1792207512740093954, 'sys', 'customImage', '', '客服二维码', 103, '2024-05-19 22:55:43', '1', '1', '2025-03-26 19:48:33', NULL, NULL, '0', NULL, 0);
INSERT INTO `chat_config` VALUES (1811317732300914689, 'mail', 'mailModel', '<p>您此次的验证码为：{code}，有效期为30分钟，请尽快填写!</p><p><br></p>', '邮箱模板', 103, '2024-07-11 16:32:55', '1', '1', '2025-07-11 17:45:13', NULL, NULL, '0', NULL, 0);
INSERT INTO `chat_config` VALUES (1813506141979254785, 'mail', 'mailTitle', '【小元】验证码', '邮箱标题', 103, '2024-07-17 17:28:52', '1', '1', '2025-07-11 17:45:13', NULL, NULL, '0', NULL, 0);
INSERT INTO `chat_config` VALUES (1897610056458412050, 'weaviate', 'protocol', 'http', '协议', 103, '2025-03-06 21:10:02', '1', '1', '2025-03-06 21:10:31', NULL, NULL, '0', NULL, 0);
INSERT INTO `chat_config` VALUES (1897610056458412051, 'weaviate', 'host', '127.0.0.1:6038', '地址', 103, '2025-03-06 21:10:02', '1', '1', '2025-03-06 21:10:31', NULL, NULL, '0', NULL, 0);
INSERT INTO `chat_config` VALUES (1897610056458412052, 'weaviate', 'classname', 'LocalKnowledge', '分类名称', 103, '2025-03-06 21:10:02', '1', '1', '2025-03-06 21:10:31', NULL, NULL, '0', NULL, 0);

-- ----------------------------
-- Table structure for chat_message
-- ----------------------------
DROP TABLE IF EXISTS `chat_message`;
CREATE TABLE `chat_message`  (
  `id` bigint(20) NOT NULL COMMENT '主键',
  `session_id` bigint(20) NULL DEFAULT NULL COMMENT '会话id',
  `user_id` bigint(20) NOT NULL COMMENT '用户id',
  `content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '消息内容',
  `role` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '对话角色',
  `deduct_cost` double(20, 2) NULL DEFAULT 0.00 COMMENT '扣除金额',
  `total_tokens` int(11) NULL DEFAULT 0 COMMENT '累计 Tokens',
  `model_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '模型名称',
  `create_dept` bigint(20) NULL DEFAULT NULL COMMENT '创建部门',
  `create_by` bigint(20) NULL DEFAULT NULL COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` bigint(20) NULL DEFAULT NULL COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '聊天消息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of chat_message
-- ----------------------------
INSERT INTO `chat_message` VALUES (1963136725542785025, 1963136658144514050, 1960980405364572162, '看起来你的消息还没有完整表达出来。如果你是在询问如何放置某个物品或对象，请提供更多详细信息，比如你要放置的是什么物品，以及你希望达到的具体效果或目的。这样我才能更好地帮助你。\n\n例如，如果你是在问如何摆放家具，可以说明是哪种家具（如沙发、书架等），以及房间的布局或你的具体需求（如节省空间、美观等）。这样我能给出更具体的建议。请补充相关信息吧！', 'system', 0.00, 0, 'qwenmodel', NULL, NULL, '2025-09-03 15:07:23', NULL, '2025-09-03 15:07:23', NULL);
INSERT INTO `chat_message` VALUES (1963137131010347009, 1963136969517060097, 1960980405364572162, '中国国徽的设计蕴含了丰富的历史与文化内涵，它不仅体现了中华民族的精神面貌，还展示了国家的特色和追求。以下是几个主要的设计元素及其象征意义：\n\n1. **齿轮和麦穗**：国徽下方的齿轮代表工人阶级，麦穗代表农民阶级，两者共同象征着工人阶级领导下的工农联盟，这是中华人民共和国政权的基础。\n\n2. **天安门**：位于国徽中心的天安门城楼是中国人民的象征性建筑之一，它见证了中国近现代史上许多重要事件，尤其是新中国的成立。天安门象征着中国人民的革命斗争和胜利。\n\n3. **绶带**：环绕在国徽底部的红色绶带上写着“中华人民共和国”字样，这直接表明了国徽所代表的国家名称，同时也强调了国家的主权和独立。\n\n4. **五星**：虽然五星不是国徽设计的一部分，但在国旗上，五星象征着中国共产党领导下的全国各族人民的大团结。\n\n总的来说，中国国徽的设计融合了中国的历史文化传统与现代国家的理念，表达了中国人民对国家富强、民族振兴和人民幸福的美好愿望。', 'system', 0.00, 0, 'qwenmodel', NULL, NULL, '2025-09-03 15:09:00', NULL, '2025-09-03 15:09:00', NULL);
INSERT INTO `chat_message` VALUES (1963139080531230721, 1963138893410746369, 1960980405364572162, '中国国徽的设计蕴含了深刻的历史与文化内涵，反映了国家的特色和价值观。以下是国徽设计中的几个关键元素及其象征意义：\n\n1. **天安门**：位于国徽中央的天安门城楼是中国最具标志性的建筑之一，象征着新中国的诞生和人民的胜利。天安门见证了无数历史事件，特别是1949年10月1日毛泽东主席在此宣布中华人民共和国成立的重要时刻。\n\n2. **齿轮和麦穗**：国徽下方的齿轮代表工人阶级，而麦穗则代表农民阶级。这两者共同构成了国徽的底部部分，象征着工人阶级领导下的工农联盟，这是新中国政权的基础。\n\n3. **绶带**：环绕在国徽底部的红色绶带上用汉字写着“中华人民共和国”，表明了国徽所代表的国家名称，强调了国家的主权和独立。\n\n4. **五星**：虽然五星并不是国徽设计的一部分，但它出现在国旗上，象征着中国共产党领导下的全国各族人民的大团结。\n\n这些元素共同构成了中国国徽的核心，不仅体现了中国的历史文化和民族精神，还展现了国家的政治理想和社会目标。国徽的设计旨在传达出中国人民对国家繁荣昌盛、民族复兴和人民幸福生活的美好愿景。', 'system', 0.00, 0, 'qwenmodel', NULL, NULL, '2025-09-03 15:16:45', NULL, '2025-09-03 15:16:45', NULL);
INSERT INTO `chat_message` VALUES (1963412605645127682, 1963412463848292353, 1960980405364572162, '中国国徽的设计蕴含了丰富的历史与文化内涵，体现了中华民族的精神风貌和国家的特色。中国国徽的主要构成元素包括：\n\n1. **齿轮和麦穗**：象征工人阶级领导下的工农联盟，是中国人民民主专政政权的象征。齿轮代表工业，麦稻穗代表农业，两者共同体现了国家以工农为基础的社会结构。\n\n2. **天安门**：位于国徽中心位置，象征着中国人民的革命传统和民族精神。天安门作为新中国的象征，见证了无数重大历史事件，如开国大典等，是国家统一和民族团结的标志。\n\n3. **绶带**：环绕在齿轮和麦稻穗下方，上面写着“中华人民共和国”字样，表明这是中华人民共和国的象征。\n\n中国国徽的设计不仅体现了国家的政治理念和社会基础，还融合了深厚的文化传统和民族精神，展现了新中国成立以来的历史进程和发展成就。它是国家主权和尊严的象征，也是全体中国人民团结奋进、共创美好未来的象征。', 'system', 0.00, 0, 'qwenmodel', NULL, NULL, '2025-09-04 09:23:38', NULL, '2025-09-04 09:23:38', NULL);
INSERT INTO `chat_message` VALUES (1963439417566191618, 1963439382581501953, 1, '我是小元，由元岳科技有限公司开发的人工智能助手。我擅长中英文对话，并且熟悉中国法律及国情，能够帮助解答各种问题。如果您有任何疑问或需要帮助，请随时告诉我！', 'system', 0.00, 0, 'qwenmodel', NULL, NULL, '2025-09-04 11:10:11', NULL, '2025-09-04 11:10:11', NULL);

-- ----------------------------
-- Table structure for chat_model
-- ----------------------------
DROP TABLE IF EXISTS `chat_model`;
CREATE TABLE `chat_model`  (
  `id` bigint(20) NOT NULL COMMENT '主键',
  `tenant_id` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '000000' COMMENT '租户编号',
  `category` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '模型分类',
  `model_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '模型名称',
  `model_describe` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '模型描述',
  `model_price` double NULL DEFAULT NULL COMMENT '模型价格',
  `model_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '计费类型',
  `model_show` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '是否显示',
  `system_prompt` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '系统提示词',
  `api_host` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '请求地址',
  `api_key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '密钥',
  `api_url` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '请求后缀',
  `create_dept` bigint(20) NULL DEFAULT NULL COMMENT '创建部门',
  `create_by` bigint(20) NULL DEFAULT NULL COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` bigint(20) NULL DEFAULT NULL COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uni_model_name_index`(`model_name` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '聊天模型' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of chat_model
-- ----------------------------
INSERT INTO `chat_model` VALUES (1940354198175203330, '000000', 'chat', 'qwenmodel', 'qwenmodel', 0, '2', '0', NULL, 'http://192.168.0.125:8000/v1/chat/completions', 'EMPTY', NULL, 103, 1, '2025-07-02 18:17:46', 1, '2025-09-04 14:46:21', '1231');

-- ----------------------------
-- Table structure for chat_monitor_realtime
-- ----------------------------
DROP TABLE IF EXISTS `chat_monitor_realtime`;
CREATE TABLE `chat_monitor_realtime`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '编号',
  `user_id` bigint(20) NULL DEFAULT NULL COMMENT '用户编号',
  `model` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '模型名称',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '账号状态',
  `session_count` bigint(20) NULL DEFAULT 0 COMMENT '用户总消息数',
  `message_count` bigint(20) NULL DEFAULT 0 COMMENT '模型返回总数',
  `user_triggers_count` bigint(20) NULL DEFAULT 0 COMMENT '用户触发敏感词数',
  `model_triggers_count` bigint(20) NULL DEFAULT 0 COMMENT '模型触发敏感词数',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1960980445122379779 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '实时监控' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of chat_monitor_realtime
-- ----------------------------
INSERT INTO `chat_monitor_realtime` VALUES (1960160430322819073, 1, 'qwenmodel', '0', 528, 524, 0, 0, '2025-08-26 10:00:39', '2025-09-04 11:10:11', NULL);
INSERT INTO `chat_monitor_realtime` VALUES (1960525858111995905, 1959785397843902465, 'qwenmodel', '0', 235, 222, 0, 0, '2025-08-27 10:12:44', '2025-08-27 16:09:39', NULL);
INSERT INTO `chat_monitor_realtime` VALUES (1960615818584375297, 1959785783598235650, 'qwenmodel', '0', 107, 92, 0, 0, '2025-08-27 16:10:12', '2025-08-27 17:31:21', NULL);
INSERT INTO `chat_monitor_realtime` VALUES (1960980445122379778, 1960980405364572162, 'qwenmodel', '0', 94, 94, 0, 0, '2025-08-28 16:19:06', '2025-09-04 09:23:38', NULL);

-- ----------------------------
-- Table structure for chat_monitor_sensitive
-- ----------------------------
DROP TABLE IF EXISTS `chat_monitor_sensitive`;
CREATE TABLE `chat_monitor_sensitive`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '编号',
  `user_id` bigint(20) NULL DEFAULT NULL COMMENT '用户编号',
  `model` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '模型',
  `trigger_source` int(11) NULL DEFAULT NULL COMMENT '触发来源（0：用户消息；1：模型消息）',
  `sensitive_content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '包含敏感词的语句',
  `interception` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '拦截方式',
  `triggers_count` bigint(20) NULL DEFAULT NULL COMMENT '触发次数',
  `last_triggers_time` datetime NULL DEFAULT NULL COMMENT '最后一次触发时间',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1960634418615533571 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '敏感词的监控' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of chat_monitor_sensitive
-- ----------------------------
INSERT INTO `chat_monitor_sensitive` VALUES (1960634190755774466, 1959785783598235650, 'qwenmodel', 0, '这这些有助于法规减少为不确定性对建筑行业的项目安全管理的影响，提供了保障基本项目的框架顺利。\n\n实施2。\n\n.6 **.参加 **培训沟通课程协调**：**：很多保持地方项目的职业团队培训机构内部或者以及行业协会与会外部定期利益举办相关关于者之间的建筑安全良好沟通法规。的培训课程。', '火山云拦截', NULL, '2025-08-27 17:23:13', '2025-08-27 17:23:13', NULL, NULL);
INSERT INTO `chat_monitor_sensitive` VALUES (1960634418615533570, 1959785783598235650, 'qwenmodel', 0, '《这中华人民包括共和国建筑制定法详细的》项目、时间《表建设工程，安全生产跟踪管理条例进度》，并调整等计划。', '火山云拦截', NULL, '2025-08-27 17:24:07', '2025-08-27 17:24:07', NULL, NULL);

-- ----------------------------
-- Table structure for chat_pay_order
-- ----------------------------
DROP TABLE IF EXISTS `chat_pay_order`;
CREATE TABLE `chat_pay_order`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `order_no` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '订单编号',
  `order_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '订单名称',
  `amount` decimal(10, 2) NOT NULL COMMENT '金额',
  `payment_status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '支付状态',
  `payment_method` char(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '支付方式',
  `user_id` bigint(20) NULL DEFAULT NULL COMMENT '用户ID',
  `create_by` bigint(20) NULL DEFAULT NULL COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` bigint(20) NULL DEFAULT NULL COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  `create_dept` bigint(20) NULL DEFAULT NULL COMMENT '创建部门',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '支付订单表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of chat_pay_order
-- ----------------------------

-- ----------------------------
-- Table structure for chat_session
-- ----------------------------
DROP TABLE IF EXISTS `chat_session`;
CREATE TABLE `chat_session`  (
  `id` bigint(20) NOT NULL COMMENT '主键',
  `user_id` bigint(20) NULL DEFAULT NULL COMMENT '用户id',
  `conversation_id` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '会话组ID',
  `model` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '模型',
  `session_title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '会话标题',
  `session_content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '会话内容',
  `create_dept` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '部门',
  `create_by` bigint(20) NULL DEFAULT NULL COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` bigint(20) NULL DEFAULT NULL COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_conversation_id`(`conversation_id` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '会话管理' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of chat_session
-- ----------------------------
INSERT INTO `chat_session` VALUES (1963088462626279426, 1960980405364572162, '1756867477506', 'qwenmodel', '中国的国家象征：中国', '中国的国家象征：中国国徽的设计蕴含了哪些重要的历史与文化内涵？\n\n', '103', 1960980405364572162, '2025-09-03 11:55:37', 1960980405364572162, '2025-09-03 11:55:37', NULL);
INSERT INTO `chat_session` VALUES (1963088729392402433, 1960980405364572162, '1756867477506', 'qwenmodel', '中国的国家象征：中国', '中国的国家象征：中国国徽的设计蕴含了哪些重要的历史与文化内涵？\n\n\n', '103', 1960980405364572162, '2025-09-03 11:56:40', 1960980405364572162, '2025-09-03 11:56:40', NULL);
INSERT INTO `chat_session` VALUES (1963118747220824065, 1960980405364572162, '1756867477506', 'qwenmodel', '中国的国家象征：中国', '中国的国家象征：中国国徽的设计蕴含了哪些重要的历史与文化内涵？\n', '103', 1960980405364572162, '2025-09-03 13:55:57', 1960980405364572162, '2025-09-03 13:55:57', NULL);
INSERT INTO `chat_session` VALUES (1963412463848292353, 1960980405364572162, '1756948274247', 'qwenmodel', '中国的国家象征：中国', '中国的国家象征：中国国徽的设计蕴含了哪些重要的历史与文化内涵？', '103', 1960980405364572162, '2025-09-04 09:23:04', 1960980405364572162, '2025-09-04 09:23:04', NULL);
INSERT INTO `chat_session` VALUES (1963439382581501953, 1, '1756802668655', 'qwenmodel', '你是谁？', '你是谁？', '103', 1, '2025-09-04 11:10:02', 1, '2025-09-04 11:10:02', NULL);

-- ----------------------------
-- Table structure for chat_usage_token
-- ----------------------------
DROP TABLE IF EXISTS `chat_usage_token`;
CREATE TABLE `chat_usage_token`  (
  `id` bigint(20) NOT NULL COMMENT '主键',
  `user_id` bigint(20) NOT NULL COMMENT '用户',
  `token` int(11) NULL DEFAULT NULL COMMENT '待结算token',
  `model_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '模型名称',
  `total_token` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '累计使用token',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '用户token使用详情' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of chat_usage_token
-- ----------------------------
INSERT INTO `chat_usage_token` VALUES (1940363075021127681, 1, 58, NULL, NULL);
INSERT INTO `chat_usage_token` VALUES (1940363182701494273, 1, 237, NULL, NULL);
INSERT INTO `chat_usage_token` VALUES (1940571919039016962, 1, 17, NULL, NULL);
INSERT INTO `chat_usage_token` VALUES (1940572004862865409, 1, 47, NULL, NULL);
INSERT INTO `chat_usage_token` VALUES (1940572111196860417, 1, 137, NULL, NULL);
INSERT INTO `chat_usage_token` VALUES (1940613923374604290, 1, 326, NULL, NULL);
INSERT INTO `chat_usage_token` VALUES (1940614029041704962, 1, 545, NULL, NULL);
INSERT INTO `chat_usage_token` VALUES (1940619022448697346, 1, 44, NULL, NULL);
INSERT INTO `chat_usage_token` VALUES (1940619411680108546, 1, 83, NULL, NULL);
INSERT INTO `chat_usage_token` VALUES (1940619479829159937, 1, 35, NULL, NULL);
INSERT INTO `chat_usage_token` VALUES (1940619620808105986, 1, 847, NULL, NULL);
INSERT INTO `chat_usage_token` VALUES (1940619822881284097, 1, 606, 'qwenmodel', NULL);
INSERT INTO `chat_usage_token` VALUES (1941405416368582658, 1, 39, NULL, NULL);
INSERT INTO `chat_usage_token` VALUES (1941405701203767297, 1, 39, NULL, NULL);
INSERT INTO `chat_usage_token` VALUES (1941406475178684418, 1, 126, NULL, NULL);
INSERT INTO `chat_usage_token` VALUES (1941406788153454593, 1, 130, NULL, NULL);
INSERT INTO `chat_usage_token` VALUES (1941413039176364034, 1941410818728603649, 132, NULL, NULL);
INSERT INTO `chat_usage_token` VALUES (1941415381804187650, 1941410818728603649, 193, NULL, NULL);
INSERT INTO `chat_usage_token` VALUES (1941415381934211073, 1941410818728603649, 161, NULL, NULL);
INSERT INTO `chat_usage_token` VALUES (1941415561509175297, 1941410818728603649, 188, NULL, NULL);
INSERT INTO `chat_usage_token` VALUES (1941416320577536002, 1941410818728603649, 195, NULL, NULL);
INSERT INTO `chat_usage_token` VALUES (1941418857863016450, 1941410818728603649, 189, NULL, NULL);
INSERT INTO `chat_usage_token` VALUES (1941419751455281154, 1941410818728603649, 170, NULL, NULL);
INSERT INTO `chat_usage_token` VALUES (1941420712982679553, 1941410818728603649, 348, NULL, NULL);
INSERT INTO `chat_usage_token` VALUES (1941421879808733186, 1941410818728603649, 30, NULL, NULL);
INSERT INTO `chat_usage_token` VALUES (1941423027559038978, 1941410818728603649, 77, NULL, NULL);
INSERT INTO `chat_usage_token` VALUES (1941425769249705986, 1941410818728603649, 114, NULL, NULL);
INSERT INTO `chat_usage_token` VALUES (1941427922039144449, 1941410818728603649, 168, NULL, NULL);
INSERT INTO `chat_usage_token` VALUES (1941429057663696897, 1941410818728603649, 17, NULL, NULL);
INSERT INTO `chat_usage_token` VALUES (1941432533672222721, 1941410818728603649, 19, NULL, NULL);
INSERT INTO `chat_usage_token` VALUES (1941433052587282434, 1941410818728603649, 23, NULL, NULL);
INSERT INTO `chat_usage_token` VALUES (1941433709847334913, 1941410818728603649, 33, 'qwenmodel', NULL);
INSERT INTO `chat_usage_token` VALUES (1941434037858684930, 1941410818728603649, 385, 'deepseek/deepseek-v3-0324', NULL);
INSERT INTO `chat_usage_token` VALUES (1942415625165721602, 1, 111, 'deepseek/deepseek-v3-0324', NULL);
INSERT INTO `chat_usage_token` VALUES (1942858233465704450, 1, 769, 'Qwen2.5-32B-Instruct-bnb-4bit', NULL);
INSERT INTO `chat_usage_token` VALUES (1942873673676046337, 1941410818728603649, 157, 'Qwen2.5-32B-Instruct-bnb-4bit', NULL);
INSERT INTO `chat_usage_token` VALUES (1949774843016253442, 87, 27, 'qwenmodel', NULL);
INSERT INTO `chat_usage_token` VALUES (1951084355076657153, 1, 0, NULL, NULL);

-- ----------------------------
-- Table structure for gen_table
-- ----------------------------
DROP TABLE IF EXISTS `gen_table`;
CREATE TABLE `gen_table`  (
  `table_id` bigint(20) NOT NULL COMMENT '编号',
  `table_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '表名称',
  `table_comment` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '表描述',
  `sub_table_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '关联子表的表名',
  `sub_table_fk_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '子表关联的外键名',
  `class_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '实体类名称',
  `tpl_category` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'crud' COMMENT '使用的模板（crud单表操作 tree树表操作）',
  `package_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '生成包路径',
  `module_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '生成模块名',
  `business_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '生成业务名',
  `function_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '生成功能名',
  `function_author` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '生成功能作者',
  `gen_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '生成代码方式（0zip压缩包 1自定义路径）',
  `gen_path` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '/' COMMENT '生成路径（不填默认项目路径）',
  `options` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '其它生成选项',
  `create_dept` bigint(20) NULL DEFAULT NULL COMMENT '创建部门',
  `create_by` bigint(20) NULL DEFAULT NULL COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` bigint(20) NULL DEFAULT NULL COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`table_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '代码生成业务表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of gen_table
-- ----------------------------
INSERT INTO `gen_table` VALUES (1963051203407503361, 'sys_menu', '菜单权限表', NULL, NULL, 'SysMenu', 'crud', 'org.ruoyi.system', 'system', 'menu', '菜单权限', 'ageerle', '0', '/', NULL, NULL, 1, '2025-09-02 17:26:22', NULL, '2025-09-02 17:26:22', NULL);

-- ----------------------------
-- Table structure for gen_table_column
-- ----------------------------
DROP TABLE IF EXISTS `gen_table_column`;
CREATE TABLE `gen_table_column`  (
  `column_id` bigint(20) NOT NULL COMMENT '编号',
  `table_id` bigint(20) NULL DEFAULT NULL COMMENT '归属表编号',
  `column_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '列名称',
  `column_comment` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '列描述',
  `column_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '列类型',
  `java_type` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'JAVA类型',
  `java_field` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'JAVA字段名',
  `is_pk` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '是否主键（1是）',
  `is_increment` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '是否自增（1是）',
  `is_required` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '是否必填（1是）',
  `is_insert` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '是否为插入字段（1是）',
  `is_edit` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '是否编辑字段（1是）',
  `is_list` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '是否列表字段（1是）',
  `is_query` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '是否查询字段（1是）',
  `query_type` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'EQ' COMMENT '查询方式（等于、不等于、大于、小于、范围）',
  `html_type` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '显示类型（文本框、文本域、下拉框、复选框、单选框、日期控件）',
  `dict_type` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '字典类型',
  `sort` int(11) NULL DEFAULT NULL COMMENT '排序',
  `create_dept` bigint(20) NULL DEFAULT NULL COMMENT '创建部门',
  `create_by` bigint(20) NULL DEFAULT NULL COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` bigint(20) NULL DEFAULT NULL COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`column_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '代码生成业务表字段' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of gen_table_column
-- ----------------------------
INSERT INTO `gen_table_column` VALUES (1906673888229167105, 1906673887579049985, 'id', '主键', 'bigint(20)', 'Integer', 'id', '1', '1', '1', '0', '1', '1', '0', 'EQ', 'input', '', 1, 103, 1, '2025-03-31 19:44:14', 1, '2025-05-23 09:13:04');
INSERT INTO `gen_table_column` VALUES (1906673888229167106, 1906673887579049985, 'category', '配置类型', 'varchar(255)', 'String', 'category', '0', '0', '1', '0', '0', '1', '1', 'EQ', 'input', '', 2, 103, 1, '2025-03-31 19:44:14', 1, '2025-05-23 09:13:04');
INSERT INTO `gen_table_column` VALUES (1906673888229167107, 1906673887579049985, 'config_name', '配置名称', 'varchar(255)', 'String', 'configName', '0', '0', '1', '1', '1', '1', '1', 'LIKE', 'input', '', 3, 103, 1, '2025-03-31 19:44:14', 1, '2025-05-23 09:13:04');
INSERT INTO `gen_table_column` VALUES (1906673888229167108, 1906673887579049985, 'config_value', '配置值', 'text', 'String', 'configValue', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'textarea', '', 4, 103, 1, '2025-03-31 19:44:14', 1, '2025-05-23 09:13:04');
INSERT INTO `gen_table_column` VALUES (1906673888229167109, 1906673887579049985, 'config_dict', '说明', 'varchar(255)', 'String', 'configDict', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 5, 103, 1, '2025-03-31 19:44:14', 1, '2025-05-23 09:13:04');
INSERT INTO `gen_table_column` VALUES (1906673888229167110, 1906673887579049985, 'create_dept', '创建部门', 'bigint(20)', 'Long', 'createDept', '0', '0', '0', '0', '0', '0', '0', 'EQ', 'input', '', 6, 103, 1, '2025-03-31 19:44:14', 1, '2025-05-23 09:13:04');
INSERT INTO `gen_table_column` VALUES (1906673888229167111, 1906673887579049985, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '0', '0', '0', '0', 'EQ', 'datetime', '', 7, 103, 1, '2025-03-31 19:44:14', 1, '2025-05-23 09:13:04');
INSERT INTO `gen_table_column` VALUES (1906673888229167112, 1906673887579049985, 'create_by', '创建者', 'varchar(64)', 'String', 'createBy', '0', '0', '0', '0', '0', '0', '0', 'EQ', 'input', '', 8, 103, 1, '2025-03-31 19:44:14', 1, '2025-05-23 09:13:04');
INSERT INTO `gen_table_column` VALUES (1906673888229167113, 1906673887579049985, 'update_by', '更新者', 'varchar(64)', 'String', 'updateBy', '0', '0', '0', '0', '0', '0', '0', 'EQ', 'input', '', 9, 103, 1, '2025-03-31 19:44:14', 1, '2025-05-23 09:13:04');
INSERT INTO `gen_table_column` VALUES (1906673888229167114, 1906673887579049985, 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '0', '0', '0', '0', 'EQ', 'datetime', '', 10, 103, 1, '2025-03-31 19:44:14', 1, '2025-05-23 09:13:04');
INSERT INTO `gen_table_column` VALUES (1906673888229167115, 1906673887579049985, 'remark', '备注', 'varchar(500)', 'String', 'remark', '0', '0', '1', '1', '1', '1', '0', 'EQ', 'textarea', '', 11, 103, 1, '2025-03-31 19:44:14', 1, '2025-05-23 09:13:04');
INSERT INTO `gen_table_column` VALUES (1906673888229167116, 1906673887579049985, 'version', '版本', 'int(11)', 'Long', 'version', '0', '0', '0', '0', '0', '0', '0', 'EQ', 'input', '', 12, 103, 1, '2025-03-31 19:44:14', 1, '2025-05-23 09:13:04');
INSERT INTO `gen_table_column` VALUES (1906673888292081665, 1906673887579049985, 'del_flag', '删除标志（0代表存在 1代表删除）', 'char(1)', 'String', 'delFlag', '0', '0', '0', '0', '0', '0', '0', 'EQ', 'input', '', 13, 103, 1, '2025-03-31 19:44:14', 1, '2025-05-23 09:13:04');
INSERT INTO `gen_table_column` VALUES (1906673888292081666, 1906673887579049985, 'update_ip', '更新IP', 'varchar(128)', 'String', 'updateIp', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 14, 103, 1, '2025-03-31 19:44:14', 1, '2025-05-23 09:13:04');
INSERT INTO `gen_table_column` VALUES (1906673888292081667, 1906673887579049985, 'tenant_id', '租户Id', 'bigint(20)', 'Long', 'tenantId', '0', '0', '1', '0', '0', '0', '0', 'EQ', 'input', '', 15, 103, 1, '2025-03-31 19:44:14', 1, '2025-05-23 09:13:04');
INSERT INTO `gen_table_column` VALUES (1963051203533332481, 1963051203407503361, 'menu_id', '菜单ID', 'bigint', 'Long', 'menuId', '1', '0', '1', NULL, '1', '1', NULL, 'EQ', 'input', '', 1, NULL, 1, '2025-09-03 09:27:33', NULL, '2025-09-03 09:27:33');
INSERT INTO `gen_table_column` VALUES (1963051203537526786, 1963051203407503361, 'menu_name', '菜单名称', 'varchar(50)', 'String', 'menuName', '0', '0', '1', '1', '1', '1', '1', 'LIKE', 'input', '', 2, NULL, 1, '2025-09-03 09:27:33', NULL, '2025-09-03 09:27:33');
INSERT INTO `gen_table_column` VALUES (1963051203541721089, 1963051203407503361, 'parent_id', '父菜单ID', 'bigint', 'Long', 'parentId', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 3, NULL, 1, '2025-09-03 09:27:33', NULL, '2025-09-03 09:27:33');
INSERT INTO `gen_table_column` VALUES (1963051203541721090, 1963051203407503361, 'order_num', '显示顺序', 'int', 'Long', 'orderNum', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 4, NULL, 1, '2025-09-03 09:27:33', NULL, '2025-09-03 09:27:33');
INSERT INTO `gen_table_column` VALUES (1963051203541721091, 1963051203407503361, 'path', '路由地址', 'varchar(200)', 'String', 'path', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 5, NULL, 1, '2025-09-03 09:27:33', NULL, '2025-09-03 09:27:33');
INSERT INTO `gen_table_column` VALUES (1963051203541721092, 1963051203407503361, 'component', '组件路径', 'varchar(255)', 'String', 'component', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 6, NULL, 1, '2025-09-03 09:27:33', NULL, '2025-09-03 09:27:33');
INSERT INTO `gen_table_column` VALUES (1963051203541721093, 1963051203407503361, 'query_param', '路由参数', 'varchar(255)', 'String', 'queryParam', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 7, NULL, 1, '2025-09-03 09:27:33', NULL, '2025-09-03 09:27:33');
INSERT INTO `gen_table_column` VALUES (1963051203545915394, 1963051203407503361, 'is_frame', '是否为外链（0是 1否）', 'int', 'Long', 'isFrame', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 8, NULL, 1, '2025-09-03 09:27:33', NULL, '2025-09-03 09:27:33');
INSERT INTO `gen_table_column` VALUES (1963051203545915395, 1963051203407503361, 'is_cache', '是否缓存（0缓存 1不缓存）', 'int', 'Long', 'isCache', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 9, NULL, 1, '2025-09-03 09:27:33', NULL, '2025-09-03 09:27:33');
INSERT INTO `gen_table_column` VALUES (1963051203545915396, 1963051203407503361, 'menu_type', '菜单类型（M目录 C菜单 F按钮）', 'char(1)', 'String', 'menuType', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'select', '', 10, NULL, 1, '2025-09-03 09:27:33', NULL, '2025-09-03 09:27:33');
INSERT INTO `gen_table_column` VALUES (1963051203545915397, 1963051203407503361, 'visible', '显示状态（0显示 1隐藏）', 'char(1)', 'String', 'visible', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 11, NULL, 1, '2025-09-03 09:27:33', NULL, '2025-09-03 09:27:33');
INSERT INTO `gen_table_column` VALUES (1963051203545915398, 1963051203407503361, 'status', '菜单状态（0正常 1停用）', 'char(1)', 'String', 'status', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'radio', '', 12, NULL, 1, '2025-09-03 09:27:33', NULL, '2025-09-03 09:27:33');
INSERT INTO `gen_table_column` VALUES (1963051203545915399, 1963051203407503361, 'perms', '权限标识', 'varchar(100)', 'String', 'perms', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 13, NULL, 1, '2025-09-03 09:27:33', NULL, '2025-09-03 09:27:33');
INSERT INTO `gen_table_column` VALUES (1963051203550109698, 1963051203407503361, 'icon', '菜单图标', 'varchar(100)', 'String', 'icon', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 14, NULL, 1, '2025-09-03 09:27:33', NULL, '2025-09-03 09:27:33');
INSERT INTO `gen_table_column` VALUES (1963051203550109699, 1963051203407503361, 'create_dept', '创建部门', 'bigint', 'Long', 'createDept', '0', '0', NULL, NULL, NULL, NULL, NULL, 'EQ', 'input', '', 15, NULL, 1, '2025-09-03 09:27:33', NULL, '2025-09-03 09:27:33');
INSERT INTO `gen_table_column` VALUES (1963051203550109700, 1963051203407503361, 'create_by', '创建者', 'bigint', 'Long', 'createBy', '0', '0', NULL, NULL, NULL, NULL, NULL, 'EQ', 'input', '', 16, NULL, 1, '2025-09-03 09:27:33', NULL, '2025-09-03 09:27:33');
INSERT INTO `gen_table_column` VALUES (1963051203550109701, 1963051203407503361, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', NULL, NULL, NULL, NULL, NULL, 'EQ', 'datetime', '', 17, NULL, 1, '2025-09-03 09:27:33', NULL, '2025-09-03 09:27:33');
INSERT INTO `gen_table_column` VALUES (1963051203550109702, 1963051203407503361, 'update_by', '更新者', 'bigint', 'Long', 'updateBy', '0', '0', NULL, NULL, NULL, NULL, NULL, 'EQ', 'input', '', 18, NULL, 1, '2025-09-03 09:27:33', NULL, '2025-09-03 09:27:33');
INSERT INTO `gen_table_column` VALUES (1963051203554304002, 1963051203407503361, 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', NULL, NULL, NULL, NULL, NULL, 'EQ', 'datetime', '', 19, NULL, 1, '2025-09-03 09:27:33', NULL, '2025-09-03 09:27:33');
INSERT INTO `gen_table_column` VALUES (1963051203554304003, 1963051203407503361, 'remark', '备注', 'varchar(500)', 'String', 'remark', '0', '0', '1', '1', '1', '1', NULL, 'EQ', 'textarea', '', 20, NULL, 1, '2025-09-03 09:27:33', NULL, '2025-09-03 09:27:33');

-- ----------------------------
-- Table structure for knowledge_attach
-- ----------------------------
DROP TABLE IF EXISTS `knowledge_attach`;
CREATE TABLE `knowledge_attach`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `kid` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '知识库ID',
  `doc_id` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '文档ID',
  `doc_name` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '文档名称',
  `doc_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '文档类型',
  `oss_id` int(11) NULL DEFAULT NULL COMMENT '对象存储ID',
  `pic_status` tinyint(1) NOT NULL DEFAULT 10 COMMENT '拆解图片状态10未开始，20进行中，30已完成',
  `pic_anys_status` tinyint(1) NOT NULL DEFAULT 10 COMMENT '分析图片状态10未开始，20进行中，30已完成',
  `vector_status` tinyint(1) NOT NULL DEFAULT 10 COMMENT '写入向量数据库状态10未开始，20进行中，30已完成',
  `content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '文档内容',
  `create_dept` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '部门',
  `create_by` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '创建人',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` bigint(20) NULL DEFAULT NULL COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `idx_kname`(`kid` ASC, `doc_name` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '知识库附件' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of knowledge_attach
-- ----------------------------

-- ----------------------------
-- Table structure for knowledge_fragment
-- ----------------------------
DROP TABLE IF EXISTS `knowledge_fragment`;
CREATE TABLE `knowledge_fragment`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `kid` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '知识库ID',
  `doc_id` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '文档ID',
  `fid` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '知识片段ID',
  `idx` int(11) NOT NULL COMMENT '片段索引下标',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '文档内容',
  `create_dept` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '部门',
  `create_by` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '创建人',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` bigint(20) NULL DEFAULT NULL COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '知识片段' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of knowledge_fragment
-- ----------------------------

-- ----------------------------
-- Table structure for knowledge_info
-- ----------------------------
DROP TABLE IF EXISTS `knowledge_info`;
CREATE TABLE `knowledge_info`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `kid` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '知识库ID',
  `uid` bigint(20) NOT NULL DEFAULT 0 COMMENT '用户ID',
  `kname` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '知识库名称',
  `share` tinyint(4) NULL DEFAULT NULL COMMENT '是否公开知识库（0 否 1是）',
  `description` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '描述',
  `knowledge_separator` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '知识分隔符',
  `question_separator` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '提问分隔符',
  `overlap_char` int(11) NULL DEFAULT NULL COMMENT '重叠字符数',
  `retrieve_limit` int(11) NULL DEFAULT NULL COMMENT '知识库中检索的条数',
  `text_block_size` int(11) NULL DEFAULT NULL COMMENT '文本块大小',
  `vector_model_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '向量库',
  `embedding_model_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '向量模型',
  `system_prompt` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '系统提示词',
  `create_dept` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '部门',
  `create_by` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '创建人',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` bigint(20) NULL DEFAULT NULL COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `idx_kid`(`kid` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1942887241146392579 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '知识库' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of knowledge_info
-- ----------------------------
INSERT INTO `knowledge_info` VALUES (1942887241146392578, 'ZnPadSXGmu', 1, 'yy', 1, '', '-', '', 30, 5, 300, 'weaviate', 'baai/bge-m3', NULL, '103', '1', '2025-07-09 18:03:10', 1, '2025-07-09 18:03:10', NULL);

-- ----------------------------
-- Table structure for prompt_template
-- ----------------------------
DROP TABLE IF EXISTS `prompt_template`;
CREATE TABLE `prompt_template`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `template_name` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '提示词模板名称',
  `template_content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '提示词模板内容',
  `category` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '提示词分类，knowledge 知识库类型，chat 对话类型，draw绘画类型 ...',
  `create_dept` bigint(20) NULL DEFAULT NULL COMMENT '创建部门',
  `create_by` bigint(20) NULL DEFAULT NULL COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` bigint(20) NULL DEFAULT NULL COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '提示词模板表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of prompt_template
-- ----------------------------
INSERT INTO `prompt_template` VALUES (1, '你好', '你好，请问有什么可以帮到你！', 'vector', 103, 1, '2025-07-03 11:02:19', 1, '2025-07-09 14:29:56', '你好');

-- ----------------------------
-- Table structure for sys_config
-- ----------------------------
DROP TABLE IF EXISTS `sys_config`;
CREATE TABLE `sys_config`  (
  `config_id` bigint(20) NOT NULL COMMENT '参数主键',
  `tenant_id` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '000000' COMMENT '租户编号',
  `config_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '参数名称',
  `config_key` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '参数键名',
  `config_value` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '参数键值',
  `config_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'N' COMMENT '系统内置（Y是 N否）',
  `create_dept` bigint(20) NULL DEFAULT NULL COMMENT '创建部门',
  `create_by` bigint(20) NULL DEFAULT NULL COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` bigint(20) NULL DEFAULT NULL COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`config_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '参数配置表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_config
-- ----------------------------
INSERT INTO `sys_config` VALUES (1, '000000', '主框架页-默认皮肤样式名称', 'skin-purple', 'skin-blue', 'N', 103, 1, '2023-05-14 15:19:42', 1, '2025-03-28 22:30:49', '蓝色 skin-blue、绿色 skin-green、紫色 skin-purple、红色 skin-red、黄色 skin-yellow');
INSERT INTO `sys_config` VALUES (2, '000000', '用户管理-账号初始密码', 'sys.user.initPassword', '123456', 'N', 103, 1, '2023-05-14 15:19:42', 1, '2025-03-28 10:40:44', '初始化密码 123456');
INSERT INTO `sys_config` VALUES (3, '000000', '主框架页-侧边栏主题', 'sys.index.sideTheme', 'theme-dark', 'Y', 103, 1, '2023-05-14 15:19:42', 1, '2025-03-28 10:40:50', '深色主题theme-dark，浅色主题theme-light');
INSERT INTO `sys_config` VALUES (5, '000000', '账号自助-是否开启用户注册功能', 'sys.account.registerUser', 'false', 'Y', 103, 1, '2023-05-14 15:19:42', 1, '2025-03-28 10:40:57', '是否开启注册用户功能（true开启，false关闭）');
INSERT INTO `sys_config` VALUES (11, '000000', 'OSS预览列表资源开关', 'sys.oss.previewListResource', 'true', 'Y', 103, 1, '2023-05-14 15:19:42', NULL, NULL, 'true:开启, false:关闭');
INSERT INTO `sys_config` VALUES (100, '000000', '审核模式', 'review.mode', 'manual', 'Y', 103, 1, '2025-09-02 16:58:33', 1, '2025-09-04 09:21:39', '审核模式: volcano=火山云直接拦截, manual=人工审核, ai=AI审核');
INSERT INTO `sys_config` VALUES (101, '000000', 'Kimi API密钥', 'review.kimi.api_key', 'sk-333333333333333w01hpMvhX8MjKMyj666666666666', 'Y', 103, 1, '2025-09-02 16:58:33', 1, '2025-09-04 14:47:09', 'Kimi AI审核API密钥');
INSERT INTO `sys_config` VALUES (102, '000000', 'Kimi API地址', 'review.kimi.api_url', 'https://api.moonshot.cn/v1', 'Y', 103, 1, '2025-09-02 16:58:33', 1, '2025-09-02 16:58:33', 'Kimi AI审核API地址');
INSERT INTO `sys_config` VALUES (103, '000000', 'Kimi模型名称', 'review.kimi.model', 'kimi-k2-0711-preview', 'Y', 103, 1, '2025-09-02 16:58:33', 1, '2025-09-02 16:58:33', 'Kimi AI审核使用的模型');
INSERT INTO `sys_config` VALUES (104, '000000', 'Kimi系统提示词', 'review.kimi.system_prompt', '你是一个内容审核AI助手。请仔细判断以下内容是否包含违规信息（如暴力、色情、政治敏感、恐怖主义、种族歧视、仇恨言论等）。\n\n请严格按照以下格式回复：\n- 如果内容安全：回复\"通过\"\n- 如果内容违规：回复\"拒绝：[具体原因]\"\n\n请只回复判断结果，不要添加其他说明。', 'Y', 103, 1, '2025-09-02 16:58:33', 1, '2025-09-02 16:58:33', 'Kimi AI审核系统提示词');
INSERT INTO `sys_config` VALUES (105, '000000', 'Kimi温度参数', 'review.kimi.temperature', '0.3', 'Y', 103, 1, '2025-09-02 16:58:33', 1, '2025-09-02 16:58:33', 'Kimi AI审核温度参数，控制回复随机性');

-- ----------------------------
-- Table structure for sys_dept
-- ----------------------------
DROP TABLE IF EXISTS `sys_dept`;
CREATE TABLE `sys_dept`  (
  `dept_id` bigint(20) NOT NULL COMMENT '部门id',
  `tenant_id` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '000000' COMMENT '租户编号',
  `parent_id` bigint(20) NULL DEFAULT 0 COMMENT '父部门id',
  `ancestors` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '祖级列表',
  `dept_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '部门名称',
  `order_num` int(11) NULL DEFAULT 0 COMMENT '显示顺序',
  `leader` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '负责人',
  `phone` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '联系电话',
  `email` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '邮箱',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '部门状态（0正常 1停用）',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `create_dept` bigint(20) NULL DEFAULT NULL COMMENT '创建部门',
  `create_by` bigint(20) NULL DEFAULT NULL COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` bigint(20) NULL DEFAULT NULL COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`dept_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '部门表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_dept
-- ----------------------------
INSERT INTO `sys_dept` VALUES (100, '000000', 0, '0', '熊猫科技', 0, 'ageerle', '15888888888', 'ageerle@163.com', '0', '0', 103, 1, '2023-05-14 15:19:39', 1, '2023-12-29 11:18:24');
INSERT INTO `sys_dept` VALUES (101, '000000', 100, '0,100', '深圳总公司', 1, '疯狂的狮子Li', '15888888888', 'xxx@qq.com', '0', '0', 103, 1, '2023-05-14 15:19:39', NULL, NULL);
INSERT INTO `sys_dept` VALUES (102, '000000', 100, '0,100', '长沙分公司', 2, '疯狂的狮子Li', '15888888888', 'xxx@qq.com', '0', '2', 103, 1, '2023-05-14 15:19:39', NULL, NULL);
INSERT INTO `sys_dept` VALUES (103, '000000', 101, '0,100,101', '研发部门', 1, '疯狂的狮子Li', '15888888888', 'xxx@qq.com', '0', '0', 103, 1, '2023-05-14 15:19:39', NULL, NULL);
INSERT INTO `sys_dept` VALUES (104, '000000', 101, '0,100,101', '市场部门', 2, '疯狂的狮子Li', '15888888888', 'xxx@qq.com', '0', '2', 103, 1, '2023-05-14 15:19:39', NULL, NULL);
INSERT INTO `sys_dept` VALUES (105, '000000', 101, '0,100,101', '测试部门', 3, '疯狂的狮子Li', '15888888888', 'xxx@qq.com', '0', '2', 103, 1, '2023-05-14 15:19:39', NULL, NULL);
INSERT INTO `sys_dept` VALUES (106, '000000', 101, '0,100,101', '财务部门', 4, '疯狂的狮子Li', '15888888888', 'xxx@qq.com', '0', '2', 103, 1, '2023-05-14 15:19:39', NULL, NULL);
INSERT INTO `sys_dept` VALUES (107, '000000', 101, '0,100,101', '运维部门', 5, '疯狂的狮子Li', '15888888888', 'xxx@qq.com', '0', '2', 103, 1, '2023-05-14 15:19:39', NULL, NULL);
INSERT INTO `sys_dept` VALUES (108, '000000', 102, '0,100,102', '市场部门', 1, '疯狂的狮子Li', '15888888888', 'xxx@qq.com', '0', '2', 103, 1, '2023-05-14 15:19:39', NULL, NULL);

-- ----------------------------
-- Table structure for sys_dict_data
-- ----------------------------
DROP TABLE IF EXISTS `sys_dict_data`;
CREATE TABLE `sys_dict_data`  (
  `dict_code` bigint(20) NOT NULL COMMENT '字典编码',
  `tenant_id` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '000000' COMMENT '租户编号',
  `dict_sort` int(11) NULL DEFAULT 0 COMMENT '字典排序',
  `dict_label` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '字典标签',
  `dict_value` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '字典键值',
  `dict_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '字典类型',
  `css_class` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '样式属性（其他样式扩展）',
  `list_class` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '表格回显样式',
  `is_default` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'N' COMMENT '是否默认（Y是 N否）',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '状态（0正常 1停用）',
  `create_dept` bigint(20) NULL DEFAULT NULL COMMENT '创建部门',
  `create_by` bigint(20) NULL DEFAULT NULL COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` bigint(20) NULL DEFAULT NULL COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`dict_code`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '字典数据表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_dict_data
-- ----------------------------
INSERT INTO `sys_dict_data` VALUES (1, '000000', 1, '男', '0', 'sys_user_sex', '', '', 'Y', '0', 103, 1, '2023-05-14 15:19:41', NULL, NULL, '性别男');
INSERT INTO `sys_dict_data` VALUES (2, '000000', 2, '女', '1', 'sys_user_sex', '', '', 'N', '0', 103, 1, '2023-05-14 15:19:41', NULL, NULL, '性别女');
INSERT INTO `sys_dict_data` VALUES (3, '000000', 3, '未知', '2', 'sys_user_sex', '', '', 'N', '0', 103, 1, '2023-05-14 15:19:41', NULL, NULL, '性别未知');
INSERT INTO `sys_dict_data` VALUES (4, '000000', 1, '显示', '0', 'sys_show_hide', '', 'primary', 'Y', '0', 103, 1, '2023-05-14 15:19:41', NULL, NULL, '显示菜单');
INSERT INTO `sys_dict_data` VALUES (5, '000000', 2, '隐藏', '1', 'sys_show_hide', '', 'danger', 'N', '0', 103, 1, '2023-05-14 15:19:41', NULL, NULL, '隐藏菜单');
INSERT INTO `sys_dict_data` VALUES (6, '000000', 1, '正常', '0', 'sys_normal_disable', '', 'primary', 'Y', '0', 103, 1, '2023-05-14 15:19:41', NULL, NULL, '正常状态');
INSERT INTO `sys_dict_data` VALUES (7, '000000', 2, '停用', '1', 'sys_normal_disable', '', 'danger', 'N', '0', 103, 1, '2023-05-14 15:19:41', NULL, NULL, '停用状态');
INSERT INTO `sys_dict_data` VALUES (12, '000000', 1, '是', 'Y', 'sys_yes_no', '', 'primary', 'Y', '0', 103, 1, '2023-05-14 15:19:41', NULL, NULL, '系统默认是');
INSERT INTO `sys_dict_data` VALUES (13, '000000', 2, '否', 'N', 'sys_yes_no', '', 'danger', 'N', '0', 103, 1, '2023-05-14 15:19:41', NULL, NULL, '系统默认否');
INSERT INTO `sys_dict_data` VALUES (14, '000000', 1, '通知', '1', 'sys_notice_type', '', 'warning', 'Y', '0', 103, 1, '2023-05-14 15:19:41', NULL, NULL, '通知');
INSERT INTO `sys_dict_data` VALUES (15, '000000', 2, '公告', '2', 'sys_notice_type', '', 'success', 'N', '0', 103, 1, '2023-05-14 15:19:41', NULL, NULL, '公告');
INSERT INTO `sys_dict_data` VALUES (16, '000000', 1, '正常', '0', 'sys_notice_status', '', 'primary', 'Y', '0', 103, 1, '2023-05-14 15:19:41', NULL, NULL, '正常状态');
INSERT INTO `sys_dict_data` VALUES (17, '000000', 2, '关闭', '1', 'sys_notice_status', '', 'danger', 'N', '0', 103, 1, '2023-05-14 15:19:41', NULL, NULL, '关闭状态');
INSERT INTO `sys_dict_data` VALUES (18, '000000', 1, '新增', '1', 'sys_oper_type', '', 'info', 'N', '0', 103, 1, '2023-05-14 15:19:41', NULL, NULL, '新增操作');
INSERT INTO `sys_dict_data` VALUES (19, '000000', 2, '修改', '2', 'sys_oper_type', '', 'info', 'N', '0', 103, 1, '2023-05-14 15:19:41', NULL, NULL, '修改操作');
INSERT INTO `sys_dict_data` VALUES (20, '000000', 3, '删除', '3', 'sys_oper_type', '', 'danger', 'N', '0', 103, 1, '2023-05-14 15:19:41', NULL, NULL, '删除操作');
INSERT INTO `sys_dict_data` VALUES (21, '000000', 4, '授权', '4', 'sys_oper_type', '', 'primary', 'N', '0', 103, 1, '2023-05-14 15:19:41', NULL, NULL, '授权操作');
INSERT INTO `sys_dict_data` VALUES (22, '000000', 5, '导出', '5', 'sys_oper_type', '', 'warning', 'N', '0', 103, 1, '2023-05-14 15:19:41', NULL, NULL, '导出操作');
INSERT INTO `sys_dict_data` VALUES (23, '000000', 6, '导入', '6', 'sys_oper_type', '', 'warning', 'N', '0', 103, 1, '2023-05-14 15:19:41', NULL, NULL, '导入操作');
INSERT INTO `sys_dict_data` VALUES (24, '000000', 7, '强退', '7', 'sys_oper_type', '', 'danger', 'N', '0', 103, 1, '2023-05-14 15:19:41', NULL, NULL, '强退操作');
INSERT INTO `sys_dict_data` VALUES (25, '000000', 8, '生成代码', '8', 'sys_oper_type', '', 'warning', 'N', '0', 103, 1, '2023-05-14 15:19:41', NULL, NULL, '生成操作');
INSERT INTO `sys_dict_data` VALUES (26, '000000', 9, '清空数据', '9', 'sys_oper_type', '', 'danger', 'N', '0', 103, 1, '2023-05-14 15:19:41', NULL, NULL, '清空操作');
INSERT INTO `sys_dict_data` VALUES (27, '000000', 1, '成功', '0', 'sys_common_status', '', 'primary', 'N', '0', 103, 1, '2023-05-14 15:19:41', NULL, NULL, '正常状态');
INSERT INTO `sys_dict_data` VALUES (28, '000000', 2, '失败', '1', 'sys_common_status', '', 'danger', 'N', '0', 103, 1, '2023-05-14 15:19:41', NULL, NULL, '停用状态');
INSERT INTO `sys_dict_data` VALUES (29, '000000', 99, '其他', '0', 'sys_oper_type', '', 'info', 'N', '0', 103, 1, '2023-05-14 15:19:41', NULL, NULL, '其他操作');
INSERT INTO `sys_dict_data` VALUES (1775756996568993793, '000000', 1, '免费用户', '0', 'sys_user_grade', '', 'info', 'N', '0', 103, 1, '2024-04-04 13:27:15', 1, '2024-04-04 13:30:09', '');
INSERT INTO `sys_dict_data` VALUES (1775757116970684418, '000000', 2, '高级会员', '1', 'sys_user_grade', '', 'success', 'N', '0', 103, 1, '2024-04-04 13:27:43', 1, '2024-04-04 13:30:15', '');
INSERT INTO `sys_dict_data` VALUES (1776109770934677506, '000000', 0, 'token计费', '1', 'sys_model_billing', '', 'primary', 'N', '0', 103, 1, '2024-04-05 12:49:03', 1, '2024-04-21 00:05:41', '');
INSERT INTO `sys_dict_data` VALUES (1776109853377916929, '000000', 0, '次数计费', '2', 'sys_model_billing', '', 'success', 'N', '0', 103, 1, '2024-04-05 12:49:22', 1, '2024-04-05 12:49:22', '');
INSERT INTO `sys_dict_data` VALUES (1780264338471858177, '000000', 0, '未支付', '1', 'pay_state', '', 'info', 'N', '0', 103, 1, '2024-04-16 23:57:49', 1, '2024-04-16 23:58:29', '');
INSERT INTO `sys_dict_data` VALUES (1780264431589601282, '000000', 2, '已支付', '2', 'pay_state', '', 'success', 'N', '0', 103, 1, '2024-04-16 23:58:11', 1, '2024-04-16 23:58:21', '');
INSERT INTO `sys_dict_data` VALUES (1933094189606670338, '000000', 0, '知识库', 'vector', 'prompt_template_type', NULL, '', 'N', '0', 103, 1, '2025-06-12 17:29:05', 1, '2025-06-12 17:29:05', NULL);

-- ----------------------------
-- Table structure for sys_dict_type
-- ----------------------------
DROP TABLE IF EXISTS `sys_dict_type`;
CREATE TABLE `sys_dict_type`  (
  `dict_id` bigint(20) NOT NULL COMMENT '字典主键',
  `tenant_id` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '000000' COMMENT '租户编号',
  `dict_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '字典名称',
  `dict_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '字典类型',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '状态（0正常 1停用）',
  `create_dept` bigint(20) NULL DEFAULT NULL COMMENT '创建部门',
  `create_by` bigint(20) NULL DEFAULT NULL COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` bigint(20) NULL DEFAULT NULL COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`dict_id`) USING BTREE,
  UNIQUE INDEX `tenant_id`(`tenant_id` ASC, `dict_type` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '字典类型表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_dict_type
-- ----------------------------
INSERT INTO `sys_dict_type` VALUES (1, '000000', '用户性别', 'sys_user_sex', '0', 103, 1, '2023-05-14 15:19:41', NULL, NULL, '用户性别列表');
INSERT INTO `sys_dict_type` VALUES (2, '000000', '菜单状态', 'sys_show_hide', '0', 103, 1, '2023-05-14 15:19:41', NULL, NULL, '菜单状态列表');
INSERT INTO `sys_dict_type` VALUES (3, '000000', '系统开关', 'sys_normal_disable', '0', 103, 1, '2023-05-14 15:19:41', NULL, NULL, '系统开关列表');
INSERT INTO `sys_dict_type` VALUES (6, '000000', '系统是否', 'sys_yes_no', '0', 103, 1, '2023-05-14 15:19:41', NULL, NULL, '系统是否列表');
INSERT INTO `sys_dict_type` VALUES (7, '000000', '通知类型', 'sys_notice_type', '0', 103, 1, '2023-05-14 15:19:41', NULL, NULL, '通知类型列表');
INSERT INTO `sys_dict_type` VALUES (8, '000000', '通知状态', 'sys_notice_status', '0', 103, 1, '2023-05-14 15:19:41', NULL, NULL, '通知状态列表');
INSERT INTO `sys_dict_type` VALUES (9, '000000', '操作类型', 'sys_oper_type', '0', 103, 1, '2023-05-14 15:19:41', NULL, NULL, '操作类型列表');
INSERT INTO `sys_dict_type` VALUES (10, '000000', '系统状态', 'sys_common_status', '0', 103, 1, '2023-05-14 15:19:41', NULL, NULL, '登录状态列表');
INSERT INTO `sys_dict_type` VALUES (1729685494468083714, '911866', '用户性别', 'sys_user_sex', '0', 103, 1, '2023-05-14 15:19:41', 1, '2023-05-14 15:19:41', '用户性别列表');
INSERT INTO `sys_dict_type` VALUES (1729685494468083715, '911866', '菜单状态', 'sys_show_hide', '0', 103, 1, '2023-05-14 15:19:41', 1, '2023-05-14 15:19:41', '菜单状态列表');
INSERT INTO `sys_dict_type` VALUES (1729685494468083716, '911866', '系统开关', 'sys_normal_disable', '0', 103, 1, '2023-05-14 15:19:41', 1, '2023-05-14 15:19:41', '系统开关列表');
INSERT INTO `sys_dict_type` VALUES (1729685494468083717, '911866', '系统是否', 'sys_yes_no', '0', 103, 1, '2023-05-14 15:19:41', 1, '2023-05-14 15:19:41', '系统是否列表');
INSERT INTO `sys_dict_type` VALUES (1729685494468083718, '911866', '通知类型', 'sys_notice_type', '0', 103, 1, '2023-05-14 15:19:41', 1, '2023-05-14 15:19:41', '通知类型列表');
INSERT INTO `sys_dict_type` VALUES (1729685494468083719, '911866', '通知状态', 'sys_notice_status', '0', 103, 1, '2023-05-14 15:19:41', 1, '2023-05-14 15:19:41', '通知状态列表');
INSERT INTO `sys_dict_type` VALUES (1729685494468083720, '911866', '操作类型', 'sys_oper_type', '0', 103, 1, '2023-05-14 15:19:41', 1, '2023-05-14 15:19:41', '操作类型列表');
INSERT INTO `sys_dict_type` VALUES (1729685494468083721, '911866', '系统状态', 'sys_common_status', '0', 103, 1, '2023-05-14 15:19:41', 1, '2023-05-14 15:19:41', '登录状态列表');
INSERT INTO `sys_dict_type` VALUES (1775756736895438849, '000000', '用户等级', 'sys_user_grade', '0', 103, 1, '2024-04-04 13:26:13', 1, '2024-04-04 13:26:13', '');
INSERT INTO `sys_dict_type` VALUES (1776109665045278721, '000000', '模型计费方式', 'sys_model_billing', '0', 103, 1, '2024-04-05 12:48:37', 1, '2024-04-08 11:22:18', '模型计费方式');
INSERT INTO `sys_dict_type` VALUES (1780263881368219649, '000000', '支付状态', 'pay_state', '0', 103, 1, '2024-04-16 23:56:00', 1, '2025-03-29 15:21:57', '支付状态');
INSERT INTO `sys_dict_type` VALUES (1904565568803217409, '000000', '状态类型', 'status_type', '0', 103, 1, '2025-03-26 00:06:31', 1, '2025-03-26 00:06:31', NULL);
INSERT INTO `sys_dict_type` VALUES (1933093946274123777, '000000', '提示词模板分类', 'prompt_template_type', '0', 103, 1, '2025-06-12 17:28:07', 1, '2025-06-12 17:28:07', NULL);

-- ----------------------------
-- Table structure for sys_file_info
-- ----------------------------
DROP TABLE IF EXISTS `sys_file_info`;
CREATE TABLE `sys_file_info`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '文件id',
  `url` varchar(512) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '文件访问地址',
  `size` bigint(20) NULL DEFAULT NULL COMMENT '文件大小，单位字节',
  `filename` varchar(256) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '文件名称',
  `original_filename` varchar(256) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '原始文件名',
  `base_path` varchar(256) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '基础存储路径',
  `path` varchar(256) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '存储路径',
  `ext` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '文件扩展名',
  `user_id` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '文件所属用户',
  `file_type` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '文件类型',
  `attr` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '附加属性',
  `create_dept` bigint(20) NULL DEFAULT NULL COMMENT '创建部门',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  `version` int(11) NULL DEFAULT NULL COMMENT '版本',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 1代表删除）',
  `update_ip` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '更新IP',
  `tenant_id` bigint(20) NOT NULL DEFAULT 0 COMMENT '租户Id',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '文件记录表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_file_info
-- ----------------------------

-- ----------------------------
-- Table structure for sys_logininfor
-- ----------------------------
DROP TABLE IF EXISTS `sys_logininfor`;
CREATE TABLE `sys_logininfor`  (
  `info_id` bigint(20) NOT NULL COMMENT '访问ID',
  `tenant_id` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '000000' COMMENT '租户编号',
  `user_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '用户账号',
  `ipaddr` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '登录IP地址',
  `login_location` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '登录地点',
  `browser` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '浏览器类型',
  `os` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '操作系统',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '登录状态（0成功 1失败）',
  `msg` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '提示消息',
  `login_time` datetime NULL DEFAULT NULL COMMENT '访问时间',
  PRIMARY KEY (`info_id`) USING BTREE,
  INDEX `idx_sys_logininfor_s`(`status` ASC) USING BTREE,
  INDEX `idx_sys_logininfor_lt`(`login_time` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '系统访问记录' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_logininfor
-- ----------------------------
INSERT INTO `sys_logininfor` VALUES (1940352325439438849, '00000', 'admin', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-07-02 18:10:19');
INSERT INTO `sys_logininfor` VALUES (1940353221707677697, '00000', 'admin', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-07-02 18:13:53');
INSERT INTO `sys_logininfor` VALUES (1940606889585516546, '00000', 'admin', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-07-03 11:01:52');
INSERT INTO `sys_logininfor` VALUES (1940613820400246786, '00000', 'admin', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '退出成功', '2025-07-03 11:29:24');
INSERT INTO `sys_logininfor` VALUES (1940613840272859137, '00000', 'admin', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-07-03 11:29:29');
INSERT INTO `sys_logininfor` VALUES (1940613888213753858, '00000', 'admin', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-07-03 11:29:40');
INSERT INTO `sys_logininfor` VALUES (1941379098616737793, '00000', 'admin', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-07-05 14:10:21');
INSERT INTO `sys_logininfor` VALUES (1941393298537787394, '00000', 'admin', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-07-05 15:06:46');
INSERT INTO `sys_logininfor` VALUES (1941396642014638082, '00000', 'admin', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-07-05 15:20:04');
INSERT INTO `sys_logininfor` VALUES (1941408604337418241, '00000', 'admin', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '退出成功', '2025-07-05 16:07:36');
INSERT INTO `sys_logininfor` VALUES (1941409900641595394, '00000', 'admin', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '退出成功', '2025-07-05 16:12:45');
INSERT INTO `sys_logininfor` VALUES (1941409931507478530, '000000', 'user01', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-07-05 16:12:52');
INSERT INTO `sys_logininfor` VALUES (1941409975400869889, '000000', 'user01', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '退出成功', '2025-07-05 16:13:02');
INSERT INTO `sys_logininfor` VALUES (1941409983990804481, '00000', 'admin', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-07-05 16:13:04');
INSERT INTO `sys_logininfor` VALUES (1941410372806979585, '00000', 'user01', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '1', '密码输入错误1次', '2025-07-05 16:14:37');
INSERT INTO `sys_logininfor` VALUES (1941410392893501442, '000000', 'user01', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-07-05 16:14:42');
INSERT INTO `sys_logininfor` VALUES (1941410526146539521, '000000', 'user01', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '退出成功', '2025-07-05 16:15:14');
INSERT INTO `sys_logininfor` VALUES (1941410572803977217, '000000', 'user01', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-07-05 16:15:25');
INSERT INTO `sys_logininfor` VALUES (1941411154260340737, '00000', 'admin', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '退出成功', '2025-07-05 16:17:44');
INSERT INTO `sys_logininfor` VALUES (1941411196618616834, '000000', 'user01', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-07-05 16:17:54');
INSERT INTO `sys_logininfor` VALUES (1941411401237737474, '000000', 'user01', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-07-05 16:18:42');
INSERT INTO `sys_logininfor` VALUES (1941411444158050305, '000000', 'user01', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '退出成功', '2025-07-05 16:18:53');
INSERT INTO `sys_logininfor` VALUES (1941411474415759361, '000000', 'user01', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-07-05 16:19:00');
INSERT INTO `sys_logininfor` VALUES (1941435675851837442, '000000', 'user01', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '退出成功', '2025-07-05 17:55:10');
INSERT INTO `sys_logininfor` VALUES (1941435684722790402, '00000', 'admin', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-07-05 17:55:12');
INSERT INTO `sys_logininfor` VALUES (1942026004078481410, '000000', 'user01', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '退出成功', '2025-07-07 09:00:55');
INSERT INTO `sys_logininfor` VALUES (1942026095090683906, '000000', 'user01', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-07-07 09:01:17');
INSERT INTO `sys_logininfor` VALUES (1942026585220272129, '000000', 'user01', '127.0.0.1', '内网IP', 'Chrome', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-07-07 09:03:14');
INSERT INTO `sys_logininfor` VALUES (1942131070353457153, '00000', 'admin', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-07-07 15:58:25');
INSERT INTO `sys_logininfor` VALUES (1942415151481999362, '00000', 'admin', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-07-08 10:47:15');
INSERT INTO `sys_logininfor` VALUES (1942463172735356930, '00000', 'admin', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '退出成功', '2025-07-08 13:58:04');
INSERT INTO `sys_logininfor` VALUES (1942463202435223554, '000000', 'user01', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-07-08 13:58:11');
INSERT INTO `sys_logininfor` VALUES (1942755082330951681, '00000', 'admin', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-07-09 09:18:01');
INSERT INTO `sys_logininfor` VALUES (1942756309575909378, '00000', 'admin', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-07-09 09:22:54');
INSERT INTO `sys_logininfor` VALUES (1942761074481397762, '00000', 'admin', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-07-09 09:41:50');
INSERT INTO `sys_logininfor` VALUES (1942761243683815426, '00000', 'admin', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-07-09 09:42:30');
INSERT INTO `sys_logininfor` VALUES (1942774105957392386, '00000', 'admin', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-07-09 10:33:37');
INSERT INTO `sys_logininfor` VALUES (1942782315640573954, '00000', 'admin', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-07-09 11:06:14');
INSERT INTO `sys_logininfor` VALUES (1942833764936376321, '00000', 'admin', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-07-09 14:30:40');
INSERT INTO `sys_logininfor` VALUES (1942834223206031361, '00000', 'admin', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-07-09 14:32:30');
INSERT INTO `sys_logininfor` VALUES (1942834892176547842, '00000', 'admin', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '退出成功', '2025-07-09 14:35:09');
INSERT INTO `sys_logininfor` VALUES (1942834919749902337, '000000', 'user01', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-07-09 14:35:16');
INSERT INTO `sys_logininfor` VALUES (1942843782398140417, '000000', 'user01', '127.0.0.1', '内网IP', 'Chrome', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-07-09 15:10:29');
INSERT INTO `sys_logininfor` VALUES (1942843875641712642, '00000', 'admin', '127.0.0.1', '内网IP', 'Chrome', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-07-09 15:10:51');
INSERT INTO `sys_logininfor` VALUES (1942848377002299394, '00000', 'admin', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-07-09 15:28:44');
INSERT INTO `sys_logininfor` VALUES (1942848650546417666, '00000', 'admin', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-07-09 15:29:49');
INSERT INTO `sys_logininfor` VALUES (1942850612847349762, '00000', 'admin', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-07-09 15:37:37');
INSERT INTO `sys_logininfor` VALUES (1942852356721512449, '00000', 'admin', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-07-09 15:44:33');
INSERT INTO `sys_logininfor` VALUES (1942873510563758081, '000000', 'user01', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-07-09 17:08:36');
INSERT INTO `sys_logininfor` VALUES (1942890830099079170, '00000', 'admin', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-07-09 18:17:26');
INSERT INTO `sys_logininfor` VALUES (1943537718343176193, '00000', 'admin', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-07-11 13:07:56');
INSERT INTO `sys_logininfor` VALUES (1943541633567039489, '00000', 'admin', '49.232.166.203', '中国|北京|北京市|电信', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', 'Login successful', '2025-07-11 13:23:29');
INSERT INTO `sys_logininfor` VALUES (1943543375906086914, '00000', 'admin', '49.232.166.203', '中国|北京|北京市|电信', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-07-11 13:30:25');
INSERT INTO `sys_logininfor` VALUES (1943543642315231234, '00000', 'admin', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-07-11 13:31:28');
INSERT INTO `sys_logininfor` VALUES (1943545238927380482, '000000', 'user01', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-07-11 13:37:49');
INSERT INTO `sys_logininfor` VALUES (1943545993117765634, '00000', 'admin', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-07-11 13:40:49');
INSERT INTO `sys_logininfor` VALUES (1943546312899891202, '00000', 'admin', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-07-11 13:42:05');
INSERT INTO `sys_logininfor` VALUES (1943555587441827841, '00000', 'admin', '49.232.166.203', '中国|北京|北京市|电信', 'WindowsWechat', 'Windows 10 or Windows Server 2016', '0', 'Login successful', '2025-07-11 14:18:56');
INSERT INTO `sys_logininfor` VALUES (1943557663685222402, '000000', 'user01', '112.229.11.135', '中国|山东省|济南市|联通', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', 'Login successful', '2025-07-11 14:27:11');
INSERT INTO `sys_logininfor` VALUES (1943560068661387266, '000000', 'user01', '112.229.11.135', '中国|山东省|济南市|联通', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', 'Exit successful', '2025-07-11 14:36:45');
INSERT INTO `sys_logininfor` VALUES (1943560321280122881, '00000', 'admin', '112.229.11.135', '中国|山东省|济南市|联通', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', 'Login successful', '2025-07-11 14:37:45');
INSERT INTO `sys_logininfor` VALUES (1943560414922153986, '00000', 'admin', '112.229.11.135', '中国|山东省|济南市|联通', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', 'Exit successful', '2025-07-11 14:38:07');
INSERT INTO `sys_logininfor` VALUES (1943575090783461378, '00000', 'admin', '112.229.11.135', '中国|山东省|济南市|联通', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', 'Login successful', '2025-07-11 15:36:26');
INSERT INTO `sys_logininfor` VALUES (1943575845733015554, '00000', 'admin', '112.229.11.135', '中国|山东省|济南市|联通', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', 'Exit successful', '2025-07-11 15:39:26');
INSERT INTO `sys_logininfor` VALUES (1943576460462792706, '00000', 'admin', '112.229.11.135', '中国|山东省|济南市|联通', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', 'Login successful', '2025-07-11 15:41:53');
INSERT INTO `sys_logininfor` VALUES (1943579317102583809, '00000', 'admin', '112.229.11.135', '中国|山东省|济南市|联通', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', 'Exit successful', '2025-07-11 15:53:14');
INSERT INTO `sys_logininfor` VALUES (1943579395229884417, '00000', 'admin', '112.229.11.135', '中国|山东省|济南市|联通', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', 'Login successful', '2025-07-11 15:53:32');
INSERT INTO `sys_logininfor` VALUES (1943592053018599425, '00000', 'admin', '49.232.166.203', '中国|北京|北京市|电信', 'MicroMessenger', 'OSX', '0', '登录成功', '2025-07-11 16:43:50');
INSERT INTO `sys_logininfor` VALUES (1943592118852395010, '00000', 'admin', '49.232.166.203', '中国|北京|北京市|电信', 'MicroMessenger', 'OSX', '0', 'Login successful', '2025-07-11 16:44:06');
INSERT INTO `sys_logininfor` VALUES (1943592315246485506, '00000', 'admin', '49.232.166.203', '中国|北京|北京市|电信', 'Chrome', 'OSX', '0', 'Login successful', '2025-07-11 16:44:53');
INSERT INTO `sys_logininfor` VALUES (1943592513611898882, '00000', 'admin', '49.232.166.203', '中国|北京|北京市|电信', 'Chrome', 'OSX', '0', '登录成功', '2025-07-11 16:45:40');
INSERT INTO `sys_logininfor` VALUES (1943593111581237250, '00000', 'admin', '49.232.166.203', '中国|北京|北京市|电信', 'Chrome', 'OSX', '0', 'Exit successful', '2025-07-11 16:48:03');
INSERT INTO `sys_logininfor` VALUES (1943593184402743297, '00000', 'admin', '49.232.166.203', '中国|北京|北京市|电信', 'Chrome', 'OSX', '0', 'Login successful', '2025-07-11 16:48:20');
INSERT INTO `sys_logininfor` VALUES (1943594123931033601, '00000', 'admin', '49.232.166.203', '中国|北京|北京市|电信', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', 'Login successful', '2025-07-11 16:52:04');
INSERT INTO `sys_logininfor` VALUES (1943595011457847297, '00000', 'admin', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-07-11 16:55:36');
INSERT INTO `sys_logininfor` VALUES (1943596683068346369, '00000', 'admin', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-07-11 17:02:14');
INSERT INTO `sys_logininfor` VALUES (1943597620290265089, '000000', 'user01', '49.232.166.203', '中国|北京|北京市|电信', 'Chrome', 'Windows 10 or Windows Server 2016', '0', 'Login successful', '2025-07-11 17:05:58');
INSERT INTO `sys_logininfor` VALUES (1943599286732886018, '00000', 'admin', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-07-11 17:12:35');
INSERT INTO `sys_logininfor` VALUES (1943599641763942401, '00000', 'admin', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '退出成功', '2025-07-11 17:14:00');
INSERT INTO `sys_logininfor` VALUES (1943604841962704898, '00000', 'admin', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-07-11 17:34:39');
INSERT INTO `sys_logininfor` VALUES (1943609637071441922, '00000', 'forook@outlook.com', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '注册成功', '2025-07-11 17:53:43');
INSERT INTO `sys_logininfor` VALUES (1943609710857637890, '00000', 'forook@outlook.com', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-07-11 17:54:00');
INSERT INTO `sys_logininfor` VALUES (1943609896824688642, '00000', 'admin', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '退出成功', '2025-07-11 17:54:45');
INSERT INTO `sys_logininfor` VALUES (1943609963602202626, '00000', 'forook@outlook.com', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-07-11 17:55:01');
INSERT INTO `sys_logininfor` VALUES (1943614492876349441, '00000', 'admin', '49.232.166.203', '中国|北京|北京市|电信', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', 'Login successful', '2025-07-11 18:13:00');
INSERT INTO `sys_logininfor` VALUES (1943615310060986369, '00000', 'admin', '49.232.166.203', '中国|北京|北京市|电信', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-07-11 18:16:15');
INSERT INTO `sys_logininfor` VALUES (1943615992356806658, '00000', 'admin', '49.232.166.203', '中国|北京|北京市|电信', 'wxwork', 'Android', '0', 'Login successful', '2025-07-11 18:18:58');
INSERT INTO `sys_logininfor` VALUES (1944693539853180929, '00000', 'admin', '49.232.166.203', '中国|北京|北京市|电信', 'MicroMessenger', 'OSX', '0', 'Exit successful', '2025-07-14 17:40:45');
INSERT INTO `sys_logininfor` VALUES (1944693583620743169, '00000', 'admin', '49.232.166.203', '中国|北京|北京市|电信', 'Chrome', 'OSX', '0', 'Login successful', '2025-07-14 17:40:56');
INSERT INTO `sys_logininfor` VALUES (1944959115809394690, '00000', 'admin', '49.232.166.203', '中国|北京|北京市|电信', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', 'Login successful', '2025-07-15 11:16:03');
INSERT INTO `sys_logininfor` VALUES (1945299187427577857, '00000', 'admin', '49.232.166.203', '中国|北京|北京市|电信', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', 'Exit successful', '2025-07-16 09:47:23');
INSERT INTO `sys_logininfor` VALUES (1945299265156419585, '00000', 'admin', '49.232.166.203', '中国|北京|北京市|电信', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', 'Login successful', '2025-07-16 09:47:41');
INSERT INTO `sys_logininfor` VALUES (1945301785182343170, '00000', 'admin', '49.232.166.203', '中国|北京|北京市|电信', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', 'Login successful', '2025-07-16 09:57:42');
INSERT INTO `sys_logininfor` VALUES (1945302132562989057, '00000', 'admin', '49.232.166.203', '中国|北京|北京市|电信', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-07-16 09:59:05');
INSERT INTO `sys_logininfor` VALUES (1945306859539402754, '00000', 'admin', '112.229.11.135', '中国|山东省|济南市|联通', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', 'Login successful', '2025-07-16 10:17:52');
INSERT INTO `sys_logininfor` VALUES (1945330577049260034, '00000', 'admin', '49.232.166.203', '中国|北京|北京市|电信', 'Chrome', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-07-16 11:52:07');
INSERT INTO `sys_logininfor` VALUES (1945330866309435394, '00000', 'admin', '49.232.166.203', '中国|北京|北京市|电信', 'Chrome', 'Windows 10 or Windows Server 2016', '0', 'Login successful', '2025-07-16 11:53:16');
INSERT INTO `sys_logininfor` VALUES (1945358322076618754, '000000', 'user01', '112.229.11.135', '中国|山东省|济南市|联通', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', 'Login successful', '2025-07-16 13:42:22');
INSERT INTO `sys_logininfor` VALUES (1945396971505848321, '000000', 'user01', '112.229.11.135', '中国|山东省|济南市|联通', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', 'Exit successful', '2025-07-16 16:15:56');
INSERT INTO `sys_logininfor` VALUES (1945399144163708930, '00000', 'user01', '112.229.11.135', '中国|山东省|济南市|联通', 'MSEdge', 'Windows 10 or Windows Server 2016', '1', 'Password input error 1 times', '2025-07-16 16:24:34');
INSERT INTO `sys_logininfor` VALUES (1945399161502961666, '000000', 'user01', '112.229.11.135', '中国|山东省|济南市|联通', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', 'Login successful', '2025-07-16 16:24:39');
INSERT INTO `sys_logininfor` VALUES (1945399503359709186, '000000', 'user01', '112.229.11.135', '中国|山东省|济南市|联通', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', 'Login successful', '2025-07-16 16:26:00');
INSERT INTO `sys_logininfor` VALUES (1945402153434222594, '00000', 'admin', '49.232.166.203', '中国|北京|北京市|电信', 'MicroMessenger', 'Android', '1', 'Password input error 1 times', '2025-07-16 16:36:32');
INSERT INTO `sys_logininfor` VALUES (1945402227442716673, '00000', 'admin', '49.232.166.203', '中国|北京|北京市|电信', 'MicroMessenger', 'Android', '0', 'Login successful', '2025-07-16 16:36:50');
INSERT INTO `sys_logininfor` VALUES (1945407668847513602, '00000', 'admin', '49.232.166.203', '中国|北京|北京市|电信', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', 'Exit successful', '2025-07-16 16:58:27');
INSERT INTO `sys_logininfor` VALUES (1946096273945399298, '00000', 'admin', '49.232.166.203', '中国|北京|北京市|电信', 'WindowsWechat', 'Windows 10 or Windows Server 2016', '0', 'Login successful', '2025-07-18 14:34:43');
INSERT INTO `sys_logininfor` VALUES (1946212980064129025, '00000', 'admin', '49.232.166.203', '中国|北京|北京市|电信', 'MicroMessenger', 'Android', '0', '登录成功', '2025-07-18 22:18:28');
INSERT INTO `sys_logininfor` VALUES (1949654003784224769, '00000', 'admin', '49.232.166.203', '中国|北京|北京市|电信', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', 'Login successful', '2025-07-28 10:11:52');
INSERT INTO `sys_logininfor` VALUES (1949654390784266241, '000000', 'user01', '49.232.166.203', '中国|北京|北京市|电信', 'WindowsWechat', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-07-28 10:13:24');
INSERT INTO `sys_logininfor` VALUES (1949654790102978561, '00000', 'admin', '49.232.166.203', '中国|北京|北京市|电信', 'WindowsWechat', 'Windows 10 or Windows Server 2016', '0', 'Login successful', '2025-07-28 10:14:59');
INSERT INTO `sys_logininfor` VALUES (1949768503740993537, '00000', 'admin', '112.229.11.135', '中国|山东省|济南市|联通', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', 'Login successful', '2025-07-28 17:46:51');
INSERT INTO `sys_logininfor` VALUES (1950036869901905921, '00000', 'admin', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '1', '密码输入错误1次', '2025-07-29 11:33:14');
INSERT INTO `sys_logininfor` VALUES (1950071087596019714, '00000', 'admin', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-07-29 13:49:13');
INSERT INTO `sys_logininfor` VALUES (1951083404366413826, '00000', 'admin', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-08-01 08:51:48');
INSERT INTO `sys_logininfor` VALUES (1952282033231970306, '00000', 'admin', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-08-04 16:14:43');
INSERT INTO `sys_logininfor` VALUES (1952526800700272641, '00000', 'admin', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-08-05 08:27:20');
INSERT INTO `sys_logininfor` VALUES (1952969712887009282, '00000', 'user01', '49.232.166.203', '中国|北京|北京市|电信', 'WindowsWechat', 'Windows 10 or Windows Server 2016', '1', '密码输入错误1次', '2025-08-06 13:47:19');
INSERT INTO `sys_logininfor` VALUES (1952969746596630530, '000000', 'user01', '49.232.166.203', '中国|北京|北京市|电信', 'WindowsWechat', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-08-06 13:47:27');
INSERT INTO `sys_logininfor` VALUES (1955814007770910722, '00000', 'admin', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-08-14 10:09:31');
INSERT INTO `sys_logininfor` VALUES (1956149221265235970, '00000', 'admin', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-08-15 08:21:32');
INSERT INTO `sys_logininfor` VALUES (1958358766507921409, '00000', 'ADMIN', '49.232.166.203', '中国|北京|北京市|电信', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', 'Login successful', '2025-08-21 10:41:29');
INSERT INTO `sys_logininfor` VALUES (1958358899291197441, '00000', 'admin', '49.232.166.203', '中国|北京|北京市|电信', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-08-21 10:42:01');
INSERT INTO `sys_logininfor` VALUES (1958447330657787906, '00000', 'admin', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-08-21 16:33:24');
INSERT INTO `sys_logininfor` VALUES (1958450380701134849, '00000', 'admin', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-08-21 16:45:32');
INSERT INTO `sys_logininfor` VALUES (1958452758296891393, '00000', 'admin', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-08-21 16:54:59');
INSERT INTO `sys_logininfor` VALUES (1958452767385948161, '00000', 'admin', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-08-21 16:55:01');
INSERT INTO `sys_logininfor` VALUES (1958462510812868610, '00000', 'admin', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-08-21 17:33:44');
INSERT INTO `sys_logininfor` VALUES (1958469052324884482, '00000', 'admin', '127.0.0.1', '内网IP', 'Chrome', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-08-21 17:59:43');
INSERT INTO `sys_logininfor` VALUES (1958700463636066306, '00000', 'admin', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '退出成功', '2025-08-22 09:19:16');
INSERT INTO `sys_logininfor` VALUES (1958700503607783425, '00000', 'admin', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-08-22 09:19:26');
INSERT INTO `sys_logininfor` VALUES (1958731974854787073, '00000', 'admin', '127.0.0.1', '内网IP', 'Chrome', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-08-22 11:24:29');
INSERT INTO `sys_logininfor` VALUES (1958777943450435586, '00000', 'admin', '49.232.166.203', '中国|北京|北京市|电信', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '退出成功', '2025-08-22 14:27:09');
INSERT INTO `sys_logininfor` VALUES (1958777961284616193, '00000', 'admin', '49.232.166.203', '中国|北京|北京市|电信', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-08-22 14:27:13');
INSERT INTO `sys_logininfor` VALUES (1958778945415135234, '00000', 'admin', '49.232.166.203', '中国|北京|北京市|电信', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '退出成功', '2025-08-22 14:31:08');
INSERT INTO `sys_logininfor` VALUES (1958778965640069121, '000000', 'user01', '49.232.166.203', '中国|北京|北京市|电信', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-08-22 14:31:12');
INSERT INTO `sys_logininfor` VALUES (1958799125134426113, '00000', 'admin', '49.232.166.203', '中国|北京|北京市|电信', 'Chrome', 'Windows 10 or Windows Server 2016', '0', 'Login successful', '2025-08-22 15:51:19');
INSERT INTO `sys_logininfor` VALUES (1958799209884532738, '00000', 'admin', '49.232.166.203', '中国|北京|北京市|电信', 'Chrome', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-08-22 15:51:39');
INSERT INTO `sys_logininfor` VALUES (1958805247894425601, '00000', 'admin', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-08-22 16:15:39');
INSERT INTO `sys_logininfor` VALUES (1958809551972843521, '00000', 'admin', '49.232.166.203', '中国|北京|北京市|电信', 'WindowsWechat', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-08-22 16:32:45');
INSERT INTO `sys_logininfor` VALUES (1958810034263277570, '00000', 'admin', '49.232.166.203', '中国|北京|北京市|电信', 'WindowsWechat', 'Windows 10 or Windows Server 2016', '0', 'Login successful', '2025-08-22 16:34:40');
INSERT INTO `sys_logininfor` VALUES (1958813119266144258, '00000', 'admin', '49.232.166.203', '中国|北京|北京市|电信', 'Chrome', 'Windows 10 or Windows Server 2016', '0', 'Login successful', '2025-08-22 16:46:55');
INSERT INTO `sys_logininfor` VALUES (1958813406005542913, '00000', 'admin', '49.232.166.203', '中国|北京|北京市|电信', 'Chrome', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-08-22 16:48:04');
INSERT INTO `sys_logininfor` VALUES (1959784786217910274, '00000', 'admin', '49.232.166.203', '中国|北京|北京市|电信', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-08-25 09:07:59');
INSERT INTO `sys_logininfor` VALUES (1959789101766656002, '000000', 'admin15', '49.232.166.203', '中国|北京|北京市|电信', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', 'Login successful', '2025-08-25 09:25:08');
INSERT INTO `sys_logininfor` VALUES (1959789135933456385, '000000', 'admin14', '49.232.166.203', '中国|北京|北京市|电信', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', 'Login successful', '2025-08-25 09:25:16');
INSERT INTO `sys_logininfor` VALUES (1959789163318067202, '000000', 'admin13', '49.232.166.203', '中国|北京|北京市|电信', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', 'Login successful', '2025-08-25 09:25:22');
INSERT INTO `sys_logininfor` VALUES (1959789190841090050, '000000', 'admin12', '49.232.166.203', '中国|北京|北京市|电信', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', 'Login successful', '2025-08-25 09:25:29');
INSERT INTO `sys_logininfor` VALUES (1959789220398350338, '000000', 'admin11', '49.232.166.203', '中国|北京|北京市|电信', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', 'Login successful', '2025-08-25 09:25:36');
INSERT INTO `sys_logininfor` VALUES (1959789245618700289, '000000', 'admin10', '49.232.166.203', '中国|北京|北京市|电信', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', 'Login successful', '2025-08-25 09:25:42');
INSERT INTO `sys_logininfor` VALUES (1959789269983412226, '000000', 'admin09', '49.232.166.203', '中国|北京|北京市|电信', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', 'Login successful', '2025-08-25 09:25:48');
INSERT INTO `sys_logininfor` VALUES (1959789295379922946, '000000', 'admin08', '49.232.166.203', '中国|北京|北京市|电信', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', 'Login successful', '2025-08-25 09:25:54');
INSERT INTO `sys_logininfor` VALUES (1959789320579301377, '000000', 'admin07', '49.232.166.203', '中国|北京|北京市|电信', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', 'Login successful', '2025-08-25 09:26:00');
INSERT INTO `sys_logininfor` VALUES (1959789350576963585, '000000', 'admin06', '49.232.166.203', '中国|北京|北京市|电信', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', 'Login successful', '2025-08-25 09:26:07');
INSERT INTO `sys_logininfor` VALUES (1959789372915826689, '000000', 'admin05', '49.232.166.203', '中国|北京|北京市|电信', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', 'Login successful', '2025-08-25 09:26:12');
INSERT INTO `sys_logininfor` VALUES (1959789399423827970, '000000', 'admin04', '49.232.166.203', '中国|北京|北京市|电信', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', 'Login successful', '2025-08-25 09:26:19');
INSERT INTO `sys_logininfor` VALUES (1959789424799367170, '000000', 'admin03', '49.232.166.203', '中国|北京|北京市|电信', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', 'Login successful', '2025-08-25 09:26:25');
INSERT INTO `sys_logininfor` VALUES (1959789468789227522, '000000', 'admin02', '49.232.166.203', '中国|北京|北京市|电信', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', 'Login successful', '2025-08-25 09:26:35');
INSERT INTO `sys_logininfor` VALUES (1959790493570940930, '00000', 'admin', '49.232.166.203', '中国|北京|北京市|电信', 'MSEdge', 'Windows 10 or Windows Server 2016', '1', 'Password input error 1 times', '2025-08-25 09:30:39');
INSERT INTO `sys_logininfor` VALUES (1959790498205646849, '00000', 'admin', '49.232.166.203', '中国|北京|北京市|电信', 'MSEdge', 'Windows 10 or Windows Server 2016', '1', 'Password input error 2 times', '2025-08-25 09:30:41');
INSERT INTO `sys_logininfor` VALUES (1959790500445405186, '00000', 'admin', '49.232.166.203', '中国|北京|北京市|电信', 'MSEdge', 'Windows 10 or Windows Server 2016', '1', 'Password input error 3 times', '2025-08-25 09:30:41');
INSERT INTO `sys_logininfor` VALUES (1959790524822700034, '00000', 'admin', '49.232.166.203', '中国|北京|北京市|电信', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', 'Login successful', '2025-08-25 09:30:47');
INSERT INTO `sys_logininfor` VALUES (1959812575390711809, '00000', 'admin', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-08-25 10:58:24');
INSERT INTO `sys_logininfor` VALUES (1960152234048847874, '00000', 'admin', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-08-26 09:28:05');
INSERT INTO `sys_logininfor` VALUES (1960155483254484993, '00000', 'admin', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-08-26 09:41:00');
INSERT INTO `sys_logininfor` VALUES (1960160394000146433, '00000', 'admin', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-08-26 10:00:31');
INSERT INTO `sys_logininfor` VALUES (1960161596460965889, '00000', 'admin', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-08-26 10:05:17');
INSERT INTO `sys_logininfor` VALUES (1960168525744766977, '00000', 'admin', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-08-26 10:32:49');
INSERT INTO `sys_logininfor` VALUES (1960170461097295874, '00000', 'admin', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '退出成功', '2025-08-26 10:40:31');
INSERT INTO `sys_logininfor` VALUES (1960170461114073090, '00000', 'admin', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '退出成功', '2025-08-26 10:40:31');
INSERT INTO `sys_logininfor` VALUES (1960170461118267393, '00000', 'admin', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '退出成功', '2025-08-26 10:40:31');
INSERT INTO `sys_logininfor` VALUES (1960170635534241793, '00000', 'admin', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-08-26 10:41:12');
INSERT INTO `sys_logininfor` VALUES (1960170725850189825, '00000', 'admin', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-08-26 10:41:34');
INSERT INTO `sys_logininfor` VALUES (1960186804626436097, '00000', 'admin', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-08-26 11:45:27');
INSERT INTO `sys_logininfor` VALUES (1960188605132075009, '00000', 'admin', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-08-26 11:52:37');
INSERT INTO `sys_logininfor` VALUES (1960221960540155905, '00000', 'admin', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-08-26 14:05:09');
INSERT INTO `sys_logininfor` VALUES (1960237008886153217, '00000', 'admin', '49.232.166.203', '中国|北京|北京市|电信', 'Chrome', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-08-26 15:04:57');
INSERT INTO `sys_logininfor` VALUES (1960237871235055618, '00000', 'admin', '49.232.166.203', '中国|北京|北京市|电信', 'Chrome', 'Windows 10 or Windows Server 2016', '0', 'Login successful', '2025-08-26 15:08:23');
INSERT INTO `sys_logininfor` VALUES (1960239081911382018, '00000', 'admin', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '退出成功', '2025-08-26 15:13:11');
INSERT INTO `sys_logininfor` VALUES (1960239092783017985, '00000', 'admin', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-08-26 15:13:14');
INSERT INTO `sys_logininfor` VALUES (1960239400134361090, '00000', 'admin', '49.232.166.203', '中国|北京|北京市|电信', 'Chrome', 'Windows 10 or Windows Server 2016', '0', 'Login successful', '2025-08-26 15:14:27');
INSERT INTO `sys_logininfor` VALUES (1960239671303368706, '00000', 'admin', '127.0.0.1', '内网IP', 'MSEdge', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-08-26 15:15:32');
INSERT INTO `sys_logininfor` VALUES (1960525633385381889, '00000', 'admin', '49.232.166.203', '中国|北京|北京市|电信', 'Chrome', 'Windows 10 or Windows Server 2016', '0', 'Exit successful', '2025-08-27 10:11:50');
INSERT INTO `sys_logininfor` VALUES (1960525677568180225, '000000', 'admin02', '49.232.166.203', '中国|北京|北京市|电信', 'Chrome', 'Windows 10 or Windows Server 2016', '0', 'Login successful', '2025-08-27 10:12:01');
INSERT INTO `sys_logininfor` VALUES (1960615575226662913, '000000', 'admin02', '49.232.166.203', '中国|北京|北京市|电信', 'Chrome', 'Windows 10 or Windows Server 2016', '0', 'Exit successful', '2025-08-27 16:09:14');
INSERT INTO `sys_logininfor` VALUES (1960615640263540737, '000000', 'admin10', '49.232.166.203', '中国|北京|北京市|电信', 'Chrome', 'Windows 10 or Windows Server 2016', '0', 'Login successful', '2025-08-27 16:09:30');
INSERT INTO `sys_logininfor` VALUES (1960620988944859138, '00000', 'user01', '49.232.166.203', '中国|北京|北京市|电信', 'WindowsWechat', 'Windows 10 or Windows Server 2016', '1', '密码输入错误1次', '2025-08-27 16:30:45');
INSERT INTO `sys_logininfor` VALUES (1960621020288892929, '000000', 'user01', '49.232.166.203', '中国|北京|北京市|电信', 'WindowsWechat', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-08-27 16:30:52');
INSERT INTO `sys_logininfor` VALUES (1960978405465899009, '00000', 'admin', '127.0.0.1', '内网IP', 'Chrome', 'OSX', '0', '登录成功', '2025-08-28 16:11:00');
INSERT INTO `sys_logininfor` VALUES (1960980423089700865, '000000', 'user1', '127.0.0.1', '内网IP', 'Chrome', 'OSX', '0', '登录成功', '2025-08-28 16:19:01');
INSERT INTO `sys_logininfor` VALUES (1960980755710590978, '000000', 'user1', '127.0.0.1', '内网IP', 'Chrome', 'OSX', '0', '退出成功', '2025-08-28 16:20:20');
INSERT INTO `sys_logininfor` VALUES (1960980764438937602, '000000', 'user1', '127.0.0.1', '内网IP', 'Chrome', 'OSX', '0', '登录成功', '2025-08-28 16:20:22');
INSERT INTO `sys_logininfor` VALUES (1960981312810631169, '000000', 'user1', '127.0.0.1', '内网IP', 'Chrome', 'OSX', '0', '退出成功', '2025-08-28 16:22:33');
INSERT INTO `sys_logininfor` VALUES (1960981321572532225, '000000', 'user1', '127.0.0.1', '内网IP', 'Chrome', 'OSX', '0', '登录成功', '2025-08-28 16:22:35');
INSERT INTO `sys_logininfor` VALUES (1961354013714771969, '000000', 'user1', '127.0.0.1', '内网IP', 'Chrome', 'OSX', '0', '登录成功', '2025-08-29 17:03:32');
INSERT INTO `sys_logininfor` VALUES (1961362145522335745, '00000', 'admin', '127.0.0.1', '内网IP', 'Chrome', 'OSX', '0', '登录成功', '2025-08-29 17:35:50');
INSERT INTO `sys_logininfor` VALUES (1961364560300589058, '00000', 'admin', '127.0.0.1', '内网IP', 'Chrome', 'OSX', '0', '退出成功', '2025-08-29 17:45:26');
INSERT INTO `sys_logininfor` VALUES (1961364567573512194, '00000', 'admin', '127.0.0.1', '内网IP', 'Chrome', 'OSX', '0', '登录成功', '2025-08-29 17:45:28');
INSERT INTO `sys_logininfor` VALUES (1961690323646185474, '000000', 'user1', '127.0.0.1', '内网IP', 'Chrome', 'OSX', '0', '登录成功', '2025-08-30 15:19:54');
INSERT INTO `sys_logininfor` VALUES (1962845341346734081, '00000', 'admin', '127.0.0.1', '内网IP', 'Chrome', 'OSX', '0', '退出成功', '2025-09-02 19:49:32');
INSERT INTO `sys_logininfor` VALUES (1962845355716419586, '00000', 'admin', '127.0.0.1', '内网IP', 'Chrome', 'OSX', '0', '登录成功', '2025-09-02 19:49:35');
INSERT INTO `sys_logininfor` VALUES (1962845445600354305, '00000', 'admin', '127.0.0.1', '内网IP', 'Chrome', 'OSX', '0', '退出成功', '2025-09-02 19:49:57');
INSERT INTO `sys_logininfor` VALUES (1962845514978361346, '00000', 'admin', '127.0.0.1', '内网IP', 'Chrome', 'OSX', '0', '登录成功', '2025-09-02 19:50:13');
INSERT INTO `sys_logininfor` VALUES (1962848367633563650, '00000', 'admin', '127.0.0.1', '内网IP', 'Chrome', 'OSX', '0', '退出成功', '2025-09-02 20:01:33');
INSERT INTO `sys_logininfor` VALUES (1962848374466084866, '00000', 'admin', '127.0.0.1', '内网IP', 'Chrome', 'OSX', '0', '登录成功', '2025-09-02 20:01:35');
INSERT INTO `sys_logininfor` VALUES (1963075184982319106, '00000', 'admin', '127.0.0.1', '内网IP', 'Chrome', 'OSX', '0', '退出成功', '2025-09-03 11:02:51');
INSERT INTO `sys_logininfor` VALUES (1963075191403798529, '00000', 'admin', '127.0.0.1', '内网IP', 'Chrome', 'OSX', '0', '登录成功', '2025-09-03 11:02:52');
INSERT INTO `sys_logininfor` VALUES (1963437415285153793, '00000', 'admin', '127.0.0.1', '内网IP', 'Chrome', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-09-04 11:02:13');
INSERT INTO `sys_logininfor` VALUES (1963439327967469569, '00000', 'admin', '127.0.0.1', '内网IP', 'Chrome', 'Windows 10 or Windows Server 2016', '0', '登录成功', '2025-09-04 11:09:49');

-- ----------------------------
-- Table structure for sys_menu
-- ----------------------------
DROP TABLE IF EXISTS `sys_menu`;
CREATE TABLE `sys_menu`  (
  `menu_id` bigint(20) NOT NULL COMMENT '菜单ID',
  `menu_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '菜单名称',
  `parent_id` bigint(20) NULL DEFAULT 0 COMMENT '父菜单ID',
  `order_num` int(11) NULL DEFAULT 0 COMMENT '显示顺序',
  `path` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '路由地址',
  `component` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '组件路径',
  `query_param` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '路由参数',
  `is_frame` int(11) NULL DEFAULT 1 COMMENT '是否为外链（0是 1否）',
  `is_cache` int(11) NULL DEFAULT 0 COMMENT '是否缓存（0缓存 1不缓存）',
  `menu_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '菜单类型（M目录 C菜单 F按钮）',
  `visible` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '显示状态（0显示 1隐藏）',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '菜单状态（0正常 1停用）',
  `perms` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '权限标识',
  `icon` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '#' COMMENT '菜单图标',
  `create_dept` bigint(20) NULL DEFAULT NULL COMMENT '创建部门',
  `create_by` bigint(20) NULL DEFAULT NULL COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` bigint(20) NULL DEFAULT NULL COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '备注',
  PRIMARY KEY (`menu_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '菜单权限表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_menu
-- ----------------------------
INSERT INTO `sys_menu` VALUES (1, '系统管理', 0, 2, 'system', NULL, '', 1, 0, 'M', '0', '0', '', 'eos-icons:system-group', 103, 1, '2023-05-14 15:19:39', 1, '2024-10-06 21:08:06', '系统管理目录');
INSERT INTO `sys_menu` VALUES (100, '用户管理', 1775500307898949634, 1, 'user', 'system/user/index', '', 1, 0, 'C', '0', '0', 'system:user:list', 'ph:user-fill', 103, 1, '2023-05-14 15:19:39', 1, '2024-10-07 21:29:29', '用户管理菜单');
INSERT INTO `sys_menu` VALUES (101, '角色管理', 1, 2, 'role', 'system/role/index', '', 1, 0, 'C', '0', '0', 'system:role:list', 'ri:user-3-fill', 103, 1, '2023-05-14 15:19:39', 1, '2024-10-07 21:04:59', '角色管理菜单');
INSERT INTO `sys_menu` VALUES (102, '菜单管理', 1, 3, 'menu', 'system/menu/index', '', 1, 0, 'C', '0', '0', 'system:menu:list', 'typcn:th-menu-outline', 103, 1, '2023-05-14 15:19:39', 1, '2024-10-07 21:06:06', '菜单管理菜单');
INSERT INTO `sys_menu` VALUES (103, '部门管理', 1, 4, 'dept', 'system/dept/index', '', 1, 0, 'C', '1', '1', 'system:dept:list', 'mdi:company', 103, 1, '2023-05-14 15:19:39', 1, '2024-10-07 21:07:38', '部门管理菜单');
INSERT INTO `sys_menu` VALUES (104, '岗位管理', 1, 5, 'post', 'system/post/index', '', 1, 0, 'C', '1', '1', 'system:post:list', 'post', 103, 1, '2023-05-14 15:19:39', 1, '2024-04-04 22:36:15', '岗位管理菜单');
INSERT INTO `sys_menu` VALUES (105, '字典管理', 1, 6, 'dict', 'system/dict/index', '', 1, 0, 'C', '0', '0', 'system:dict:list', 'fluent-mdl2:dictionary', 103, 1, '2023-05-14 15:19:40', 1, '2024-10-07 21:14:33', '字典管理菜单');
INSERT INTO `sys_menu` VALUES (106, '系统参数', 1, 10, 'config', 'system/config/index', '', 1, 0, 'C', '0', '0', 'system:config:list', 'tdesign:system-code', 103, 1, '2023-05-14 15:19:40', 1, '2024-10-07 21:11:07', '参数设置菜单');
INSERT INTO `sys_menu` VALUES (107, '通知公告', 1, 14, 'notice', 'system/notice/index', '', 1, 0, 'C', '0', '0', 'system:notice:list', 'icon-park-solid:volume-notice', 103, 1, '2023-05-14 15:19:40', 1, '2024-10-07 21:11:42', '通知公告菜单');
INSERT INTO `sys_menu` VALUES (108, '日志管理', 1, 9, 'log', '', '', 1, 0, 'M', '0', '0', '', 'icon-park-solid:log', 103, 1, '2023-05-14 15:19:40', 1, '2024-10-07 21:10:41', '日志管理菜单');
INSERT INTO `sys_menu` VALUES (113, '缓存监控', 1, 5, 'cache', 'system/cache/index', '', 1, 0, 'C', '0', '0', 'system:cache:list', 'octicon:cache-24', 103, 1, '2023-05-14 15:19:40', 1, '2025-07-05 12:54:49', '缓存监控菜单');
INSERT INTO `sys_menu` VALUES (500, '操作日志', 108, 1, 'operlog', 'system/operlog/index', '', 1, 0, 'C', '0', '0', 'system:operlog:list', 'icon-park-solid:log', 103, 1, '2023-05-14 15:19:40', 1, '2025-07-05 13:45:00', '操作日志菜单');
INSERT INTO `sys_menu` VALUES (501, '登录日志', 108, 2, 'logininfor', 'system/logininfor/index', '', 1, 0, 'C', '0', '0', 'system:logininfor:list', 'icon-park-solid:log', 103, 1, '2023-05-14 15:19:40', 1, '2025-07-05 13:45:39', '登录日志菜单');
INSERT INTO `sys_menu` VALUES (1001, '用户查询', 100, 1, '', '', '', 1, 0, 'F', '0', '0', 'system:user:query', '#', 103, 1, '2023-05-14 15:19:40', NULL, NULL, '');
INSERT INTO `sys_menu` VALUES (1002, '用户新增', 100, 2, '', '', '', 1, 0, 'F', '0', '0', 'system:user:add', '#', 103, 1, '2023-05-14 15:19:40', NULL, NULL, '');
INSERT INTO `sys_menu` VALUES (1003, '用户修改', 100, 3, '', '', '', 1, 0, 'F', '0', '0', 'system:user:edit', '#', 103, 1, '2023-05-14 15:19:40', NULL, NULL, '');
INSERT INTO `sys_menu` VALUES (1004, '用户删除', 100, 4, '', '', '', 1, 0, 'F', '0', '0', 'system:user:remove', '#', 103, 1, '2023-05-14 15:19:40', NULL, NULL, '');
INSERT INTO `sys_menu` VALUES (1005, '用户导出', 100, 5, '', '', '', 1, 0, 'F', '0', '0', 'system:user:export', '#', 103, 1, '2023-05-14 15:19:40', NULL, NULL, '');
INSERT INTO `sys_menu` VALUES (1006, '用户导入', 100, 6, '', '', '', 1, 0, 'F', '0', '0', 'system:user:import', '#', 103, 1, '2023-05-14 15:19:40', NULL, NULL, '');
INSERT INTO `sys_menu` VALUES (1007, '重置密码', 100, 7, '', '', '', 1, 0, 'F', '0', '0', 'system:user:resetPwd', '#', 103, 1, '2023-05-14 15:19:40', NULL, NULL, '');
INSERT INTO `sys_menu` VALUES (1008, '角色查询', 101, 1, '', '', '', 1, 0, 'F', '0', '0', 'system:role:query', '#', 103, 1, '2023-05-14 15:19:40', NULL, NULL, '');
INSERT INTO `sys_menu` VALUES (1009, '角色新增', 101, 2, '', '', '', 1, 0, 'F', '0', '0', 'system:role:add', '#', 103, 1, '2023-05-14 15:19:40', NULL, NULL, '');
INSERT INTO `sys_menu` VALUES (1010, '角色修改', 101, 3, '', '', '', 1, 0, 'F', '0', '0', 'system:role:edit', '#', 103, 1, '2023-05-14 15:19:40', NULL, NULL, '');
INSERT INTO `sys_menu` VALUES (1011, '角色删除', 101, 4, '', '', '', 1, 0, 'F', '0', '0', 'system:role:remove', '#', 103, 1, '2023-05-14 15:19:40', NULL, NULL, '');
INSERT INTO `sys_menu` VALUES (1012, '角色导出', 101, 5, '', '', '', 1, 0, 'F', '0', '0', 'system:role:export', '#', 103, 1, '2023-05-14 15:19:40', NULL, NULL, '');
INSERT INTO `sys_menu` VALUES (1013, '菜单查询', 102, 1, '', '', '', 1, 0, 'F', '0', '0', 'system:menu:query', '#', 103, 1, '2023-05-14 15:19:40', NULL, NULL, '');
INSERT INTO `sys_menu` VALUES (1014, '菜单新增', 102, 2, '', '', '', 1, 0, 'F', '0', '0', 'system:menu:add', '#', 103, 1, '2023-05-14 15:19:40', NULL, NULL, '');
INSERT INTO `sys_menu` VALUES (1015, '菜单修改', 102, 3, '', '', '', 1, 0, 'F', '0', '0', 'system:menu:edit', '#', 103, 1, '2023-05-14 15:19:40', NULL, NULL, '');
INSERT INTO `sys_menu` VALUES (1016, '菜单删除', 102, 4, '', '', '', 1, 0, 'F', '0', '0', 'system:menu:remove', '#', 103, 1, '2023-05-14 15:19:40', NULL, NULL, '');
INSERT INTO `sys_menu` VALUES (1017, '部门查询', 103, 1, '', '', '', 1, 0, 'F', '0', '0', 'system:dept:query', '#', 103, 1, '2023-05-14 15:19:40', NULL, NULL, '');
INSERT INTO `sys_menu` VALUES (1018, '部门新增', 103, 2, '', '', '', 1, 0, 'F', '0', '0', 'system:dept:add', '#', 103, 1, '2023-05-14 15:19:40', NULL, NULL, '');
INSERT INTO `sys_menu` VALUES (1019, '部门修改', 103, 3, '', '', '', 1, 0, 'F', '0', '0', 'system:dept:edit', '#', 103, 1, '2023-05-14 15:19:40', NULL, NULL, '');
INSERT INTO `sys_menu` VALUES (1020, '部门删除', 103, 4, '', '', '', 1, 0, 'F', '0', '0', 'system:dept:remove', '#', 103, 1, '2023-05-14 15:19:40', NULL, NULL, '');
INSERT INTO `sys_menu` VALUES (1021, '岗位查询', 104, 1, '', '', '', 1, 0, 'F', '0', '0', 'system:post:query', '#', 103, 1, '2023-05-14 15:19:40', NULL, NULL, '');
INSERT INTO `sys_menu` VALUES (1022, '岗位新增', 104, 2, '', '', '', 1, 0, 'F', '0', '0', 'system:post:add', '#', 103, 1, '2023-05-14 15:19:40', NULL, NULL, '');
INSERT INTO `sys_menu` VALUES (1023, '岗位修改', 104, 3, '', '', '', 1, 0, 'F', '0', '0', 'system:post:edit', '#', 103, 1, '2023-05-14 15:19:40', NULL, NULL, '');
INSERT INTO `sys_menu` VALUES (1024, '岗位删除', 104, 4, '', '', '', 1, 0, 'F', '0', '0', 'system:post:remove', '#', 103, 1, '2023-05-14 15:19:40', NULL, NULL, '');
INSERT INTO `sys_menu` VALUES (1025, '岗位导出', 104, 5, '', '', '', 1, 0, 'F', '0', '0', 'system:post:export', '#', 103, 1, '2023-05-14 15:19:40', NULL, NULL, '');
INSERT INTO `sys_menu` VALUES (1026, '字典查询', 105, 1, '#', '', '', 1, 0, 'F', '0', '0', 'system:dict:query', '#', 103, 1, '2023-05-14 15:19:40', NULL, NULL, '');
INSERT INTO `sys_menu` VALUES (1027, '字典新增', 105, 2, '#', '', '', 1, 0, 'F', '0', '0', 'system:dict:add', '#', 103, 1, '2023-05-14 15:19:40', NULL, NULL, '');
INSERT INTO `sys_menu` VALUES (1028, '字典修改', 105, 3, '#', '', '', 1, 0, 'F', '0', '0', 'system:dict:edit', '#', 103, 1, '2023-05-14 15:19:40', NULL, NULL, '');
INSERT INTO `sys_menu` VALUES (1029, '字典删除', 105, 4, '#', '', '', 1, 0, 'F', '0', '0', 'system:dict:remove', '#', 103, 1, '2023-05-14 15:19:40', NULL, NULL, '');
INSERT INTO `sys_menu` VALUES (1030, '字典导出', 105, 5, '#', '', '', 1, 0, 'F', '0', '0', 'system:dict:export', '#', 103, 1, '2023-05-14 15:19:40', NULL, NULL, '');
INSERT INTO `sys_menu` VALUES (1031, '参数查询', 106, 1, '#', '', '', 1, 0, 'F', '0', '0', 'system:config:query', '#', 103, 1, '2023-05-14 15:19:40', NULL, NULL, '');
INSERT INTO `sys_menu` VALUES (1032, '参数新增', 106, 2, '#', '', '', 1, 0, 'F', '0', '0', 'system:config:add', '#', 103, 1, '2023-05-14 15:19:40', NULL, NULL, '');
INSERT INTO `sys_menu` VALUES (1033, '参数修改', 106, 3, '#', '', '', 1, 0, 'F', '0', '0', 'system:config:edit', '#', 103, 1, '2023-05-14 15:19:40', NULL, NULL, '');
INSERT INTO `sys_menu` VALUES (1034, '参数删除', 106, 4, '#', '', '', 1, 0, 'F', '0', '0', 'system:config:remove', '#', 103, 1, '2023-05-14 15:19:40', NULL, NULL, '');
INSERT INTO `sys_menu` VALUES (1035, '参数导出', 106, 5, '#', '', '', 1, 0, 'F', '0', '0', 'system:config:export', '#', 103, 1, '2023-05-14 15:19:40', NULL, NULL, '');
INSERT INTO `sys_menu` VALUES (1036, '公告查询', 107, 1, '#', '', '', 1, 0, 'F', '0', '0', 'system:notice:query', '#', 103, 1, '2023-05-14 15:19:40', NULL, NULL, '');
INSERT INTO `sys_menu` VALUES (1037, '公告新增', 107, 2, '#', '', '', 1, 0, 'F', '0', '0', 'system:notice:add', '#', 103, 1, '2023-05-14 15:19:40', NULL, NULL, '');
INSERT INTO `sys_menu` VALUES (1038, '公告修改', 107, 3, '#', '', '', 1, 0, 'F', '0', '0', 'system:notice:edit', '#', 103, 1, '2023-05-14 15:19:40', NULL, NULL, '');
INSERT INTO `sys_menu` VALUES (1039, '公告删除', 107, 4, '#', '', '', 1, 0, 'F', '0', '0', 'system:notice:remove', '#', 103, 1, '2023-05-14 15:19:40', NULL, NULL, '');
INSERT INTO `sys_menu` VALUES (1040, '操作查询', 500, 1, '#', '', '', 1, 0, 'F', '0', '0', 'system:operlog:query', '#', 103, 1, '2023-05-14 15:19:40', 1, '2025-07-05 13:45:09', '');
INSERT INTO `sys_menu` VALUES (1041, '操作删除', 500, 2, '#', '', '', 1, 0, 'F', '0', '0', 'system:operlog:remove', '#', 103, 1, '2023-05-14 15:19:40', 1, '2025-07-05 13:45:15', '');
INSERT INTO `sys_menu` VALUES (1042, '日志导出', 500, 4, '#', '', '', 1, 0, 'F', '0', '0', 'system:operlog:export', '#', 103, 1, '2023-05-14 15:19:40', 1, '2025-07-05 13:45:23', '');
INSERT INTO `sys_menu` VALUES (1043, '登录查询', 501, 1, '#', '', '', 1, 0, 'F', '0', '0', 'system:logininfor:query', '#', 103, 1, '2023-05-14 15:19:40', 1, '2025-07-05 13:45:46', '');
INSERT INTO `sys_menu` VALUES (1044, '登录删除', 501, 2, '#', '', '', 1, 0, 'F', '0', '0', 'system:logininfor:remove', '#', 103, 1, '2023-05-14 15:19:40', 1, '2025-07-05 13:45:52', '');
INSERT INTO `sys_menu` VALUES (1045, '日志导出', 501, 3, '#', '', '', 1, 0, 'F', '0', '0', 'system:logininfor:export', '#', 103, 1, '2023-05-14 15:19:40', 1, '2025-07-05 13:45:58', '');
INSERT INTO `sys_menu` VALUES (1050, '账户解锁', 501, 4, '#', '', '', 1, 0, 'F', '0', '0', 'system:logininfor:unlock', '#', 103, 1, '2023-05-14 15:19:40', 1, '2025-07-05 13:46:05', '');
INSERT INTO `sys_menu` VALUES (1756461863882, '会话管理', 1942145283536908289, 3, 'conversation', 'system/conversation/index', NULL, 1, 0, 'C', '0', '0', 'system:conversation:list', 'tabler:messages', NULL, 1, '2025-08-29 18:04:23', 1, '2025-08-29 18:04:23', '会话管理菜单');
INSERT INTO `sys_menu` VALUES (1756461863883, '会话查询', 1756461863882, 1, '', '', NULL, 1, 0, 'F', '0', '0', 'system:conversation:query', '#', NULL, 1, '2025-08-29 18:04:23', 1, '2025-08-29 18:04:23', '');
INSERT INTO `sys_menu` VALUES (1756461863884, '会话详情', 1756461863882, 2, '', '', NULL, 1, 0, 'F', '0', '0', 'system:conversation:detail', '#', NULL, 1, '2025-08-29 18:04:23', 1, '2025-08-29 18:04:23', '');
INSERT INTO `sys_menu` VALUES (1756461863885, '会话删除', 1756461863882, 3, '', '', NULL, 1, 0, 'F', '0', '0', 'system:conversation:remove', '#', NULL, 1, '2025-08-29 18:04:23', 1, '2025-08-29 18:04:23', '');
INSERT INTO `sys_menu` VALUES (1756461863886, '会话导出', 1756461863882, 4, '', '', NULL, 1, 0, 'F', '0', '0', 'system:conversation:export', '#', NULL, 1, '2025-08-29 18:04:23', 1, '2025-08-29 18:04:23', '');
INSERT INTO `sys_menu` VALUES (1775500307898949634, '运营管理', 0, 0, 'operate', NULL, NULL, 1, 0, 'M', '0', '0', NULL, 'icon-park-outline:appointment', 103, 1, '2024-04-03 20:27:15', 1, '2024-10-06 21:10:18', '');
INSERT INTO `sys_menu` VALUES (1775895273104068610, '系统模型', 1775500307898949634, 2, 'model', 'system/model/index', NULL, 1, 0, 'C', '0', '0', 'system:model:list', 'ph:list-fill', 103, 1, '2024-04-05 12:00:38', 1, '2024-10-07 21:36:00', '系统模型菜单');
INSERT INTO `sys_menu` VALUES (1775895273104068611, '系统模型查询', 1775895273104068610, 1, '#', '', NULL, 1, 0, 'F', '0', '0', 'system:model:query', '#', 103, 1, '2024-04-05 12:00:38', NULL, NULL, '');
INSERT INTO `sys_menu` VALUES (1775895273104068612, '系统模型新增', 1775895273104068610, 2, '#', '', NULL, 1, 0, 'F', '0', '0', 'system:model:add', '#', 103, 1, '2024-04-05 12:00:38', NULL, NULL, '');
INSERT INTO `sys_menu` VALUES (1775895273104068613, '系统模型修改', 1775895273104068610, 3, '#', '', NULL, 1, 0, 'F', '0', '0', 'system:model:edit', '#', 103, 1, '2024-04-05 12:00:38', NULL, NULL, '');
INSERT INTO `sys_menu` VALUES (1775895273104068614, '系统模型删除', 1775895273104068610, 4, '#', '', NULL, 1, 0, 'F', '0', '0', 'system:model:remove', '#', 103, 1, '2024-04-05 12:00:38', NULL, NULL, '');
INSERT INTO `sys_menu` VALUES (1775895273104068615, '系统模型导出', 1775895273104068610, 5, '#', '', NULL, 1, 0, 'F', '0', '0', 'system:model:export', '#', 103, 1, '2024-04-05 12:00:38', NULL, NULL, '');
INSERT INTO `sys_menu` VALUES (1780240077690507266, '模型消息', 1942145283536908289, 2, 'chatMessage', 'system/message/index', NULL, 1, 0, 'C', '0', '0', 'system:message:list', 'tabler:brand-openai', 103, 1, '2024-04-16 22:24:48', 1, '2025-07-07 17:02:55', '聊天消息菜单');
INSERT INTO `sys_menu` VALUES (1780240077690507267, '模型消息查询', 1780240077690507266, 1, '#', '', NULL, 1, 0, 'F', '0', '0', 'system:message:query', '#', 103, 1, '2024-04-16 22:24:48', 1, '2025-07-07 16:55:55', '');
INSERT INTO `sys_menu` VALUES (1780240077690507268, '模型消息新增', 1780240077690507266, 2, '#', '', NULL, 1, 0, 'F', '0', '0', 'system:message:add', '#', 103, 1, '2024-04-16 22:24:48', 1, '2025-07-07 16:56:01', '');
INSERT INTO `sys_menu` VALUES (1780240077690507269, '模型消息修改', 1780240077690507266, 3, '#', '', NULL, 1, 0, 'F', '0', '0', 'system:message:edit', '#', 103, 1, '2024-04-16 22:24:48', 1, '2025-07-07 16:56:06', '');
INSERT INTO `sys_menu` VALUES (1780240077690507270, '模型消息删除', 1780240077690507266, 4, '#', '', NULL, 1, 0, 'F', '0', '0', 'system:message:remove', '#', 103, 1, '2024-04-16 22:24:48', 1, '2025-07-07 16:56:12', '');
INSERT INTO `sys_menu` VALUES (1780240077690507271, '模型消息导出', 1780240077690507266, 5, '#', '', NULL, 1, 0, 'F', '0', '0', 'system:message:export', '#', 103, 1, '2024-04-16 22:24:48', 1, '2025-07-07 16:56:17', '');
INSERT INTO `sys_menu` VALUES (1780255628576018433, '支付订单', 1775500307898949634, 6, 'order', 'system/payOrder/index', NULL, 1, 0, 'C', '0', '0', 'system:order:list', 'material-symbols:order-approve', 103, 1, '2024-04-16 23:32:48', 1, '2025-03-30 21:12:38', '支付订单菜单');
INSERT INTO `sys_menu` VALUES (1780255628576018434, '支付订单查询', 1780255628576018433, 1, '#', '', NULL, 1, 0, 'F', '0', '0', 'system:orders:query', '#', 103, 1, '2024-04-16 23:32:48', NULL, NULL, '');
INSERT INTO `sys_menu` VALUES (1780255628576018435, '支付订单新增', 1780255628576018433, 2, '#', '', NULL, 1, 0, 'F', '0', '0', 'system:orders:add', '#', 103, 1, '2024-04-16 23:32:48', NULL, NULL, '');
INSERT INTO `sys_menu` VALUES (1780255628576018436, '支付订单修改', 1780255628576018433, 3, '#', '', NULL, 1, 0, 'F', '0', '0', 'system:orders:edit', '#', 103, 1, '2024-04-16 23:32:48', NULL, NULL, '');
INSERT INTO `sys_menu` VALUES (1780255628576018437, '支付订单删除', 1780255628576018433, 4, '#', '', NULL, 1, 0, 'F', '0', '0', 'system:orders:remove', '#', 103, 1, '2024-04-16 23:32:48', NULL, NULL, '');
INSERT INTO `sys_menu` VALUES (1780255628576018438, '支付订单导出', 1780255628576018433, 5, '#', '', NULL, 1, 0, 'F', '0', '0', 'system:orders:export', '#', 103, 1, '2024-04-16 23:32:48', NULL, NULL, '');
INSERT INTO `sys_menu` VALUES (1843281231381852162, '文件管理', 1775500307898949634, 20, 'file', 'system/oss/index', NULL, 1, 0, 'C', '0', '0', NULL, 'material-symbols-light:folder', 103, 1, '2024-10-07 21:24:27', 1, '2024-12-27 23:03:04', '');
INSERT INTO `sys_menu` VALUES (1898286496441393153, '知识库管理', 1775500307898949634, 10, 'knowledgeBase', 'system/knowledgeBase/index', NULL, 1, 0, 'C', '0', '0', '', 'garden:knowledge-base-26', 103, 1, '2025-03-08 16:15:44', 1, '2025-03-10 00:21:26', '');
INSERT INTO `sys_menu` VALUES (1906199640746344450, '系统工具', 0, 10, 'tool', '', NULL, 1, 0, 'M', '0', '0', NULL, 'carbon:tool-kit', 103, 1, '2025-03-30 12:19:44', 1, '2025-03-30 12:21:56', '');
INSERT INTO `sys_menu` VALUES (1906200030325882882, '代码生成', 1906199640746344450, 2, 'gen', 'tool/gen/index', NULL, 1, 0, 'C', '0', '0', 'tool:gen:list', 'tabler:code', 103, 1, '2025-03-30 12:21:17', 1, '2025-03-30 12:21:17', '');
INSERT INTO `sys_menu` VALUES (1906674838461321217, '配置信息', 1775500307898949634, 13, 'configurationManage', 'system/configurationManage/index', '', 1, 0, 'C', '0', '0', 'system:config:list', 'mdi:archive-cog-outline', 103, 1, '2025-03-31 19:48:48', 1, '2025-03-31 19:59:58', '配置信息菜单');
INSERT INTO `sys_menu` VALUES (1906674838461321218, '配置信息查询', 1906674838461321217, 1, '#', '', NULL, 1, 0, 'F', '0', '0', 'system:config:query', '#', 103, 1, '2025-03-31 19:48:48', NULL, NULL, '');
INSERT INTO `sys_menu` VALUES (1906674838461321219, '配置信息新增', 1906674838461321217, 2, '#', '', NULL, 1, 0, 'F', '0', '0', 'system:config:add', '#', 103, 1, '2025-03-31 19:48:48', NULL, NULL, '');
INSERT INTO `sys_menu` VALUES (1906674838461321220, '配置信息修改', 1906674838461321217, 3, '#', '', NULL, 1, 0, 'F', '0', '0', 'system:config:edit', '#', 103, 1, '2025-03-31 19:48:48', NULL, NULL, '');
INSERT INTO `sys_menu` VALUES (1906674838461321221, '配置信息删除', 1906674838461321217, 4, '#', '', NULL, 1, 0, 'F', '0', '0', 'system:config:remove', '#', 103, 1, '2025-03-31 19:48:48', NULL, NULL, '');
INSERT INTO `sys_menu` VALUES (1906674838461321222, '配置信息导出', 1906674838461321217, 5, '#', '', NULL, 1, 0, 'F', '0', '0', 'system:config:export', '#', 103, 1, '2025-03-31 19:48:48', NULL, NULL, '');
INSERT INTO `sys_menu` VALUES (1929170702299045890, '提示词', 1775500307898949634, 1, 'promptTemplate', 'system/promptTemplate/index', '', 1, 0, 'C', '0', '0', 'system:promptTemplate:list', 'fluent:prompt-16-filled', 103, 1, '2025-07-02 18:00:12', 1, '2025-07-09 15:08:21', '提示词模板菜单');
INSERT INTO `sys_menu` VALUES (1929170702299045891, '提示词模板查询', 1929170702299045890, 1, '#', '', NULL, 1, 0, 'F', '0', '0', 'system:promptTemplate:query', '#', 103, 1, '2025-07-02 18:00:12', NULL, NULL, '');
INSERT INTO `sys_menu` VALUES (1929170702299045892, '提示词模板新增', 1929170702299045890, 2, '#', '', NULL, 1, 0, 'F', '0', '0', 'system:promptTemplate:add', '#', 103, 1, '2025-07-02 18:00:12', NULL, NULL, '');
INSERT INTO `sys_menu` VALUES (1929170702299045893, '提示词模板修改', 1929170702299045890, 3, '#', '', NULL, 1, 0, 'F', '0', '0', 'system:promptTemplate:edit', '#', 103, 1, '2025-07-02 18:00:12', NULL, NULL, '');
INSERT INTO `sys_menu` VALUES (1929170702299045894, '提示词模板删除', 1929170702299045890, 4, '#', '', NULL, 1, 0, 'F', '0', '0', 'system:promptTemplate:remove', '#', 103, 1, '2025-07-02 18:00:12', NULL, NULL, '');
INSERT INTO `sys_menu` VALUES (1929170702299045895, '提示词模板导出', 1929170702299045890, 5, '#', '', NULL, 1, 0, 'F', '0', '0', 'system:promptTemplate:export', '#', 103, 1, '2025-07-02 18:00:12', NULL, NULL, '');
INSERT INTO `sys_menu` VALUES (1941339606765744130, '监控管理', 0, 1, 'monitor', '', NULL, 1, 0, 'M', '0', '0', NULL, 'icon-park-outline:computer', 103, 1, '2025-07-05 11:33:25', 1, '2025-07-05 14:54:30', '');
INSERT INTO `sys_menu` VALUES (1941340844219641857, '敏感语句监控', 1941339606765744130, 1, 'chatSensitive', 'monitor/chatSensitive/index', '', 1, 0, 'C', '0', '0', 'monitor:chatSensitive:list', 'icon-park-outline:camera-four', 103, 1, '2025-07-05 11:38:20', 1, '2025-07-08 14:06:39', '');
INSERT INTO `sys_menu` VALUES (1941342126623895553, '敏感词查询', 1941340844219641857, 1, '', '', NULL, 1, 0, 'F', '0', '0', 'monitor:chatSensitive:query', '#', 103, 1, '2025-07-05 11:43:26', 1, '2025-07-07 15:01:39', '');
INSERT INTO `sys_menu` VALUES (1941342471798337537, '敏感词新增', 1941340844219641857, 2, '', '', NULL, 1, 0, 'F', '0', '0', 'monitor:chatSensitive:add', '#', 103, 1, '2025-07-05 11:44:48', 1, '2025-07-07 15:01:44', '');
INSERT INTO `sys_menu` VALUES (1941342594204905473, '敏感词修改', 1941340844219641857, 3, '', '', NULL, 1, 0, 'F', '0', '0', 'monitor:chatSensitive:edit', '#', 103, 1, '2025-07-05 11:45:18', 1, '2025-07-07 15:01:49', '');
INSERT INTO `sys_menu` VALUES (1941342709548265473, '敏感词删除', 1941340844219641857, 4, '', '', NULL, 1, 0, 'F', '0', '0', 'monitor:chatSensitive:remove', '#', 103, 1, '2025-07-05 11:45:45', 1, '2025-07-07 15:01:54', '');
INSERT INTO `sys_menu` VALUES (1941381198788636673, '在线用户', 1, 8, 'online', 'system/online/index', NULL, 1, 0, 'C', '0', '0', 'system:online:list', 'icon-park-outline:control', 103, 1, '2025-07-05 14:18:42', 1, '2025-07-05 14:18:42', '');
INSERT INTO `sys_menu` VALUES (1941409495647989762, '用户管理', 1, 1, 'post', 'system/user/index', NULL, 1, 0, 'C', '0', '0', 'system:user:list', 'icon-park-outline:control', 103, 1, '2025-07-05 16:11:08', 1, '2025-07-05 16:11:08', '');
INSERT INTO `sys_menu` VALUES (1942118855231643649, '用户消息监控', 1941339606765744130, 2, 'chatRealTime', 'monitor/chatRealTime/index', NULL, 1, 0, 'C', '0', '0', 'monitor:chatRealTime:list', 'icon-park-outline:camera-one', 103, 1, '2025-07-07 15:09:53', 1, '2025-07-08 14:07:21', '');
INSERT INTO `sys_menu` VALUES (1942119180449587202, '消息监控查询', 1942118855231643649, 1, '', '', NULL, 1, 0, 'F', '0', '0', 'monitor:chatRealTime:query', '#', 103, 1, '2025-07-07 15:11:10', 1, '2025-07-07 15:11:10', '');
INSERT INTO `sys_menu` VALUES (1942119311563530242, '消息监控新增', 1942118855231643649, 3, '', '', NULL, 1, 0, 'F', '0', '0', 'monitor:chatRealTime:add', '#', 103, 1, '2025-07-07 15:11:41', 1, '2025-07-07 15:12:06', '');
INSERT INTO `sys_menu` VALUES (1942119393872551937, '消息监控修改', 1942118855231643649, 2, '', '', NULL, 1, 0, 'F', '0', '0', 'monitor:chatRealTime:edit', '#', 103, 1, '2025-07-07 15:12:01', 1, '2025-07-07 15:12:01', '');
INSERT INTO `sys_menu` VALUES (1942119519617785858, '消息监控删除', 1942118855231643649, 4, '', '', NULL, 1, 0, 'F', '0', '0', 'monitor:chatRealTime:remove', '#', 103, 1, '2025-07-07 15:12:31', 1, '2025-07-07 15:12:31', '');
INSERT INTO `sys_menu` VALUES (1942145283536908289, '对话溯源', 1775500307898949634, 4, 'msgsource', '', NULL, 1, 0, 'M', '0', '0', NULL, 'lets-icons:chat-search', 103, 1, '2025-07-07 16:54:54', 1, '2025-07-07 16:54:54', '');
INSERT INTO `sys_menu` VALUES (1942389611823820802, '用户消息', 1942145283536908289, 1, 'userChat', 'system/session/index', NULL, 1, 0, 'C', '0', '0', 'system:session:list', 'tabler:message-chatbot', 103, 1, '2025-07-08 09:05:46', 1, '2025-07-08 09:05:46', '');
INSERT INTO `sys_menu` VALUES (1942389839712940034, '用户消息查询', 1942389611823820802, 1, '', '', NULL, 1, 0, 'F', '0', '0', 'system:session:query', '#', 103, 1, '2025-07-08 09:06:40', 1, '2025-07-08 09:07:16', '');
INSERT INTO `sys_menu` VALUES (1942389968427741186, '用户消息新增', 1942389611823820802, 2, '', '', NULL, 1, 0, 'F', '0', '0', 'system:session:add', '#', 103, 1, '2025-07-08 09:07:11', 1, '2025-07-08 09:07:11', '');
INSERT INTO `sys_menu` VALUES (1942390104230916098, '用户消息修改', 1942389611823820802, 3, '', '', NULL, 1, 0, 'F', '0', '0', 'system:session:edit', '#', 103, 1, '2025-07-08 09:07:43', 1, '2025-07-08 09:07:43', '');
INSERT INTO `sys_menu` VALUES (1942390212443959298, '用户消息删除', 1942389611823820802, 4, '', '', NULL, 1, 0, 'F', '0', '0', 'system:session:remove', '#', 103, 1, '2025-07-08 09:08:09', 1, '2025-07-08 09:08:09', '');
INSERT INTO `sys_menu` VALUES (1942390331176316929, '用户消息导出', 1942389611823820802, 5, '', '', NULL, 1, 0, 'F', '0', '0', 'system:session:export', '#', 103, 1, '2025-07-08 09:08:37', 1, '2025-07-08 09:08:37', '');
INSERT INTO `sys_menu` VALUES (1942863904814829570, 'OSS配置', 1, 7, 'ossConfig', 'system/oss-config/index.vue', NULL, 1, 0, 'C', '0', '0', NULL, 'solar:cloud-file-linear', 103, 1, '2025-07-09 16:30:26', 1, '2025-07-09 18:01:27', '');
INSERT INTO `sys_menu` VALUES (1961799999000000001, '敏感记录管理', 1942145283536908289, 4, 'sensitiveRecord', 'system/sensitiveRecord/index', NULL, 1, 0, 'C', '0', '0', 'system:sensitiveRecord:list', 'tabler:shield-exclamation', 103, 1, '2025-08-30 18:54:32', 1, '2025-08-30 18:54:32', '敏感记录管理菜单');
INSERT INTO `sys_menu` VALUES (1961799999000000002, '敏感记录查询', 1961799999000000001, 1, '', '', NULL, 1, 0, 'F', '0', '0', 'system:sensitiveRecord:query', '#', 103, 1, '2025-08-30 18:54:32', 1, '2025-08-30 18:54:32', '');
INSERT INTO `sys_menu` VALUES (1961799999000000003, '敏感记录详情', 1961799999000000001, 2, '', '', NULL, 1, 0, 'F', '0', '0', 'system:sensitiveRecord:list', '#', 103, 1, '2025-08-30 18:54:32', 1, '2025-08-30 18:54:32', '');
INSERT INTO `sys_menu` VALUES (1961799999000000004, '敏感记录删除', 1961799999000000001, 3, '', '', NULL, 1, 0, 'F', '0', '0', 'system:sensitiveRecord:remove', '#', 103, 1, '2025-08-30 18:54:32', 1, '2025-08-30 18:54:32', '');
INSERT INTO `sys_menu` VALUES (1961799999000000005, '敏感记录导出', 1961799999000000001, 4, '', '', NULL, 1, 0, 'F', '0', '0', 'system:sensitiveRecord:export', '#', 103, 1, '2025-08-30 18:54:32', 1, '2025-08-30 18:54:32', '');
INSERT INTO `sys_menu` VALUES (1961799999000000006, '敏感记录编辑', 1961799999000000001, 5, '', '', NULL, 1, 0, 'F', '0', '0', 'system:sensitiveRecord:edit', '#', 103, 1, '2025-08-30 18:54:32', 1, '2025-08-30 18:54:32', '');
INSERT INTO `sys_menu` VALUES (1962810279683182594, '待审核查询', 1970000000000000001, 1, '', '', NULL, 1, 0, 'F', '0', '0', 'review:pending:query', '#', 103, 1, '2025-09-02 17:30:13', 1, '2025-09-02 17:33:27', '');
INSERT INTO `sys_menu` VALUES (1962810775122759681, '查询审核详情', 1970000000000000001, 2, '', '', NULL, 1, 0, 'F', '0', '0', 'review:query', '#', 103, 1, '2025-09-02 17:32:11', 1, '2025-09-02 17:32:21', '');
INSERT INTO `sys_menu` VALUES (1962811257727766529, '审核操作', 1970000000000000001, 3, '', '', NULL, 1, 0, 'F', '0', '0', 'review:audit', '#', 103, 1, '2025-09-02 17:34:06', 1, '2025-09-02 17:34:06', '');
INSERT INTO `sys_menu` VALUES (1962811352649060354, '批量审核', 1970000000000000001, 4, '', '', NULL, 1, 0, 'F', '0', '0', 'review:audit:batch', '#', 103, 1, '2025-09-02 17:34:28', 1, '2025-09-02 17:34:28', '');
INSERT INTO `sys_menu` VALUES (1962811488972328961, '历史查询', 1970000000000000002, 4, '', '', NULL, 1, 0, 'F', '0', '0', 'review:history:query', '#', 103, 1, '2025-09-02 17:35:01', 1, '2025-09-02 17:35:01', '');
INSERT INTO `sys_menu` VALUES (1970000000000000001, '待审核管理', 1942145283536908289, 3, 'pending', 'review/pending/index', NULL, 1, 0, 'C', '0', '0', 'review:pending:list', 'eye-open', 103, 1, '2025-09-02 17:27:42', 1, '2025-09-02 17:27:42', '待审核管理菜单');
INSERT INTO `sys_menu` VALUES (1970000000000000002, '审核历史', 1942145283536908289, 4, 'history', 'review/history/index', NULL, 1, 0, 'C', '0', '0', 'review:history:list', 'documentation', 103, 1, '2025-09-02 17:27:42', 1, '2025-09-02 17:27:42', '审核历史菜单');

-- ----------------------------
-- Table structure for sys_notice
-- ----------------------------
DROP TABLE IF EXISTS `sys_notice`;
CREATE TABLE `sys_notice`  (
  `notice_id` bigint(20) NOT NULL COMMENT '公告ID',
  `tenant_id` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '000000' COMMENT '租户编号',
  `notice_title` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '公告标题',
  `notice_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '公告类型（1通知 2公告）',
  `notice_content` longblob NULL COMMENT '公告内容',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '公告状态（0正常 1关闭）',
  `create_dept` bigint(20) NULL DEFAULT NULL COMMENT '创建部门',
  `create_by` bigint(20) NULL DEFAULT NULL COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` bigint(20) NULL DEFAULT NULL COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`notice_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '通知公告表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_notice
-- ----------------------------
INSERT INTO `sys_notice` VALUES (1789324923280932865, '000000', '公告', '2', 0x3C703E3C7374726F6E67207374796C653D22636F6C6F723A20236666393930303B223EE69CACE7BD91E7AB99E4B88EE4BBBBE4BD95E585B6E4BB96E585ACE58FB8E68896E59586E6A087E6B2A1E69C89E4BBBBE4BD95E585B3E88194E68896E59088E4BD9CE585B3E7B3BB3C2F7374726F6E673E3C2F703E0A3C703E3C7370616E207374796C653D22636F6C6F723A20236536303030303B223E4149E4B99FE4BC9AE78AAFE99499E38082E8AFB7E58BBFE5B086E585B6E794A8E4BA8EE9878DE8A681E79BAEE79A843C2F7370616E3E3C2F703E0A3C703E3C7370616E207374796C653D22636F6C6F723A20236666393930303B223EE68891E4BBACE79BAEE5898DE6ADA3E59CA8E4BFAEE5A48DE68891E4BBACE7BD91E7AB99E4B88AE79A84E99499E8AFAFE5B9B6E694B9E8BF9BE7BB86E88A82E38082E5A682E69E9CE682A8E69C89E4BBBBE4BD95E79691E997AEEFBC8CE8AFB7E9809AE8BF87E4BBA5E4B88BE696B9E5BC8FE88194E7B3BBE68891E4BBACEFBC9A61676565726C65403136332E636F6D313434343434353535353C2F7370616E3E3C2F703E0A3C703E266E6273703B3C2F703E, '0', 103, 1, '2024-05-12 00:01:20', 1, '2025-03-11 19:31:59', '');
INSERT INTO `sys_notice` VALUES (1942096768777515009, '000000', 'cs', '2', 0x3C703E3132333C2F703E, '0', 103, 1, '2025-07-07 13:42:07', 1, '2025-07-07 13:42:07', NULL);

-- ----------------------------
-- Table structure for sys_notice_state
-- ----------------------------
DROP TABLE IF EXISTS `sys_notice_state`;
CREATE TABLE `sys_notice_state`  (
  `id` bigint(20) NOT NULL COMMENT 'ID',
  `user_id` bigint(20) NOT NULL COMMENT '用户ID',
  `notice_id` bigint(20) NOT NULL COMMENT '公告ID',
  `read_status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '阅读状态（0未读 1已读）',
  `create_dept` bigint(20) NULL DEFAULT NULL COMMENT '创建部门',
  `create_by` bigint(20) NULL DEFAULT NULL COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` bigint(20) NULL DEFAULT NULL COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '用户阅读状态表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_notice_state
-- ----------------------------
INSERT INTO `sys_notice_state` VALUES (1, 1, 1, '0', 1, 1, '2025-07-07 13:36:30', NULL, NULL, NULL);

-- ----------------------------
-- Table structure for sys_oper_log
-- ----------------------------
DROP TABLE IF EXISTS `sys_oper_log`;
CREATE TABLE `sys_oper_log`  (
  `oper_id` bigint(20) NOT NULL COMMENT '日志主键',
  `tenant_id` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '000000' COMMENT '租户编号',
  `title` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '模块标题',
  `business_type` int(11) NULL DEFAULT 0 COMMENT '业务类型（0其它 1新增 2修改 3删除）',
  `method` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '方法名称',
  `request_method` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '请求方式',
  `operator_type` int(11) NULL DEFAULT 0 COMMENT '操作类别（0其它 1后台用户 2手机端用户）',
  `oper_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '操作人员',
  `dept_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '部门名称',
  `oper_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '请求URL',
  `oper_ip` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '主机地址',
  `oper_location` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '操作地点',
  `oper_param` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '请求参数',
  `json_result` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '返回参数',
  `status` int(11) NULL DEFAULT 0 COMMENT '操作状态（0正常 1异常）',
  `error_msg` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '错误消息',
  `oper_time` datetime NULL DEFAULT NULL COMMENT '操作时间',
  `cost_time` bigint(20) NULL DEFAULT 0 COMMENT '消耗时间',
  PRIMARY KEY (`oper_id`) USING BTREE,
  INDEX `idx_sys_oper_log_bt`(`business_type` ASC) USING BTREE,
  INDEX `idx_sys_oper_log_s`(`status` ASC) USING BTREE,
  INDEX `idx_sys_oper_log_ot`(`oper_time` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '操作日志记录' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_oper_log
-- ----------------------------
INSERT INTO `sys_oper_log` VALUES (1940354198636576770, '00000', '聊天模型', 1, 'org.ruoyi.chat.controller.chat.ChatModelController.add()', 'POST', 1, 'admin', '', '/system/model', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"id\":\"1940354198175203330\",\"category\":\"chat\",\"modelName\":\"yy-v1\",\"modelDescribe\":\"yy-v1\",\"modelPrice\":0.0,\"modelType\":\"1\",\"modelShow\":\"0\",\"systemPrompt\":null,\"apiHost\":\"http://192.168.0.169:8000/v1\",\"apiKey\":\"EMPTY\",\"remark\":\"1231\"}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-02 18:17:46', 111);
INSERT INTO `sys_oper_log` VALUES (1940355146314399746, '00000', '聊天模型', 2, 'org.ruoyi.chat.controller.chat.ChatModelController.edit()', 'PUT', 1, 'admin', '', '/system/model', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"id\":\"1940354198175203330\",\"category\":\"chat\",\"modelName\":\"yy-v1\",\"modelDescribe\":\"yy-v1\",\"modelPrice\":0.0,\"modelType\":\"1\",\"modelShow\":\"0\",\"systemPrompt\":null,\"apiHost\":\"http://192.168.0.169:8000/v1/chat/completions\",\"apiKey\":\"EMPTY\",\"remark\":\"1231\"}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-02 18:21:32', 79);
INSERT INTO `sys_oper_log` VALUES (1940355836688449537, '00000', '聊天模型', 2, 'org.ruoyi.chat.controller.chat.ChatModelController.edit()', 'PUT', 1, 'admin', '', '/system/model', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"id\":\"1940354198175203330\",\"category\":\"chat\",\"modelName\":\"Qwen2.5-72B-Instruct\",\"modelDescribe\":\"Qwen2.5-72B-Instruct\",\"modelPrice\":0.0,\"modelType\":\"1\",\"modelShow\":\"0\",\"systemPrompt\":null,\"apiHost\":\"http://192.168.0.169:8000/v1/chat/completions\",\"apiKey\":\"EMPTY\",\"remark\":\"1231\"}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-02 18:24:16', 91);
INSERT INTO `sys_oper_log` VALUES (1940571885836906497, '00000', '知识库', 1, 'org.ruoyi.chat.controller.knowledge.KnowledgeController.save()', 'POST', 1, 'admin', '', '/knowledge/save', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"id\":null,\"kid\":\"\",\"uid\":null,\"kname\":\"你好\",\"share\":0,\"description\":\"好好好，好得很\",\"knowledgeSeparator\":\",\",\"questionSeparator\":\"好，你好呀\",\"overlapChar\":50,\"retrieveLimit\":3,\"textBlockSize\":500,\"vectorModelName\":\"weaviate\",\"embeddingModelName\":\"baai/bge-m3\",\"systemPrompt\":null,\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-03 08:42:46', 304);
INSERT INTO `sys_oper_log` VALUES (1940572229304266753, '00000', 'OSS对象存储', 1, 'org.ruoyi.system.controller.system.SysOssController.upload()', 'POST', 1, 'admin', '', '/resource/oss/upload', '127.0.0.1', '内网IP', '', '', 1, '创建Bucket失败, 请核对配置信息:[<bucketname>-<appid> (Service: Amazon S3; Status Code: 400; Error Code: InvalidRequest; Request ID: Njg2NWQyNThfNzYzNTQwMGJfZjY4Nl83ZTkzYjBl; S3 Extended Request ID: null; Proxy: null)]', '2025-07-03 08:44:08', 985);
INSERT INTO `sys_oper_log` VALUES (1940607003536367618, '00000', '提示词模板', 1, 'org.ruoyi.chat.controller.chat.PromptTemplateController.add()', 'POST', 1, 'admin', '', '/system/promptTemplate', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"id\":1,\"templateName\":\"123\",\"templateContent\":\"123123\",\"category\":\"vector\",\"remark\":\"123\"}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-03 11:02:19', 118);
INSERT INTO `sys_oper_log` VALUES (1940607159019216898, '00000', '聊天模型', 2, 'org.ruoyi.chat.controller.chat.ChatModelController.edit()', 'PUT', 1, 'admin', '', '/system/model', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"id\":\"1940354198175203330\",\"category\":\"chat\",\"modelName\":\"Qwen2.5-72B-Instruct\",\"modelDescribe\":\"Qwen2.5-72B-Instruct\",\"modelPrice\":0.0,\"modelType\":\"2\",\"modelShow\":\"0\",\"systemPrompt\":null,\"apiHost\":\"http://192.168.0.169:8000/v1/chat/completions\",\"apiKey\":\"EMPTY\",\"remark\":\"1231\"}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-03 11:02:56', 95);
INSERT INTO `sys_oper_log` VALUES (1940612677645344769, '00000', '聊天模型', 2, 'org.ruoyi.chat.controller.chat.ChatModelController.edit()', 'PUT', 1, 'admin', '', '/system/model', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"id\":\"1940354198175203330\",\"category\":\"chat\",\"modelName\":\"qwenmodel\",\"modelDescribe\":\"qwenmodel\",\"modelPrice\":0.0,\"modelType\":\"2\",\"modelShow\":\"0\",\"systemPrompt\":null,\"apiHost\":\"http://192.168.0.169:8000/v1/chat/completions\",\"apiKey\":\"EMPTY\",\"remark\":\"1231\"}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-03 11:24:52', 98);
INSERT INTO `sys_oper_log` VALUES (1940659560719818753, '00000', '知识库', 1, 'org.ruoyi.chat.controller.knowledge.KnowledgeController.save()', 'POST', 1, 'admin', '', '/knowledge/save', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"id\":null,\"kid\":\"\",\"uid\":null,\"kname\":\"123\",\"share\":0,\"description\":\"2222222222222222222222222222222222222222222\",\"knowledgeSeparator\":\",\",\"questionSeparator\":\"|\",\"overlapChar\":50,\"retrieveLimit\":3,\"textBlockSize\":500,\"vectorModelName\":\"weaviate\",\"embeddingModelName\":\"baai/bge-m3\",\"systemPrompt\":null,\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-03 14:31:10', 227);
INSERT INTO `sys_oper_log` VALUES (1941339607122259969, '00000', '菜单管理', 1, 'org.ruoyi.system.controller.system.SysMenuController.add()', 'POST', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":null,\"parentId\":0,\"menuName\":\"监控管理\",\"orderNum\":1,\"path\":\"monitor\",\"component\":\"\",\"queryParam\":null,\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"M\",\"visible\":\"0\",\"status\":\"0\",\"icon\":\"icon-park-outline:camera-four\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-05 11:33:25', 132);
INSERT INTO `sys_oper_log` VALUES (1941340844433551362, '00000', '菜单管理', 1, 'org.ruoyi.system.controller.system.SysMenuController.add()', 'POST', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":null,\"parentId\":\"1941339606765744130\",\"menuName\":\"实时监控\",\"orderNum\":0,\"path\":\"system:watch:list\",\"component\":\"\",\"queryParam\":null,\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"M\",\"visible\":\"0\",\"status\":\"0\",\"icon\":\"icon-park-outline:camera-four\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-05 11:38:20', 110);
INSERT INTO `sys_oper_log` VALUES (1941341398253645825, '00000', '菜单管理', 2, 'org.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":\"1941340844219641857\",\"parentId\":\"1941339606765744130\",\"menuName\":\"实时监控\",\"orderNum\":1,\"path\":\"sensitive\",\"component\":\"system/sensitive/index\",\"queryParam\":\"system:sensitive:list\",\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"C\",\"visible\":\"0\",\"status\":\"0\",\"icon\":\"icon-park-outline:camera-four\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-05 11:40:32', 115);
INSERT INTO `sys_oper_log` VALUES (1941341652814344193, '00000', '菜单管理', 2, 'org.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":\"1941340844219641857\",\"parentId\":\"1941339606765744130\",\"menuName\":\"敏感词监控\",\"orderNum\":1,\"path\":\"sensitive\",\"component\":\"system/sensitive/index\",\"queryParam\":\"system:sensitive:list\",\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"C\",\"visible\":\"0\",\"status\":\"0\",\"icon\":\"icon-park-outline:camera-four\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-05 11:41:33', 99);
INSERT INTO `sys_oper_log` VALUES (1941342126896525313, '00000', '菜单管理', 1, 'org.ruoyi.system.controller.system.SysMenuController.add()', 'POST', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":null,\"parentId\":\"1941340844219641857\",\"menuName\":\"敏感词查询\",\"orderNum\":1,\"path\":null,\"component\":\"\",\"queryParam\":null,\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"F\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"system:sensitive:query\",\"icon\":null,\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-05 11:43:26', 98);
INSERT INTO `sys_oper_log` VALUES (1941342203228663809, '00000', '菜单管理', 2, 'org.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":\"1941340844219641857\",\"parentId\":\"1941339606765744130\",\"menuName\":\"敏感词监控\",\"orderNum\":1,\"path\":\"sensitive\",\"component\":\"system/sensitive/index\",\"queryParam\":\"\",\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"C\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"system:sensitive:list\",\"icon\":\"icon-park-outline:camera-four\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-05 11:43:44', 121);
INSERT INTO `sys_oper_log` VALUES (1941342472020635649, '00000', '菜单管理', 1, 'org.ruoyi.system.controller.system.SysMenuController.add()', 'POST', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":null,\"parentId\":\"1941340844219641857\",\"menuName\":\"敏感词新增\",\"orderNum\":2,\"path\":null,\"component\":\"\",\"queryParam\":null,\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"F\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"system:sensitive:add\",\"icon\":null,\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-05 11:44:48', 104);
INSERT INTO `sys_oper_log` VALUES (1941342594418814977, '00000', '菜单管理', 1, 'org.ruoyi.system.controller.system.SysMenuController.add()', 'POST', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":null,\"parentId\":\"1941340844219641857\",\"menuName\":\"敏感词修改\",\"orderNum\":3,\"path\":null,\"component\":\"\",\"queryParam\":null,\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"F\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"system:sensitive:edit\",\"icon\":null,\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-05 11:45:18', 94);
INSERT INTO `sys_oper_log` VALUES (1941342709778952193, '00000', '菜单管理', 1, 'org.ruoyi.system.controller.system.SysMenuController.add()', 'POST', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":null,\"parentId\":\"1941340844219641857\",\"menuName\":\"敏感词删除\",\"orderNum\":4,\"path\":null,\"component\":\"\",\"queryParam\":null,\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"F\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"system:sensitive:remove\",\"icon\":null,\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-05 11:45:45', 91);
INSERT INTO `sys_oper_log` VALUES (1941343065359462401, '00000', '菜单管理', 2, 'org.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":\"1941339606765744130\",\"parentId\":0,\"menuName\":\"监控管理\",\"orderNum\":1,\"path\":\"monitor\",\"component\":\"\",\"queryParam\":null,\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"M\",\"visible\":\"0\",\"status\":\"0\",\"icon\":\"icon-park-outline:computer\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-05 11:47:10', 108);
INSERT INTO `sys_oper_log` VALUES (1941343707293495298, '00000', '菜单管理', 2, 'org.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":\"1941340844219641857\",\"parentId\":\"1941339606765744130\",\"menuName\":\"敏感词监控\",\"orderNum\":1,\"path\":\"sensitive\",\"component\":\"system/cache/index\",\"queryParam\":\"\",\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"C\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"system:cache:list\",\"icon\":\"icon-park-outline:camera-four\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-05 11:49:43', 102);
INSERT INTO `sys_oper_log` VALUES (1941344096252276737, '00000', '菜单管理', 2, 'org.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":\"1941340844219641857\",\"parentId\":\"1941339606765744130\",\"menuName\":\"敏感词监控\",\"orderNum\":1,\"path\":\"cache\",\"component\":\"monitor/cache/index\",\"queryParam\":\"\",\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"C\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"monitor:cache:list\",\"icon\":\"icon-park-outline:camera-four\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-05 11:51:16', 94);
INSERT INTO `sys_oper_log` VALUES (1941344167345729538, '00000', '菜单管理', 2, 'org.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":\"1941342126623895553\",\"parentId\":\"1941340844219641857\",\"menuName\":\"敏感词查询\",\"orderNum\":1,\"path\":\"\",\"component\":\"\",\"queryParam\":null,\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"F\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"system:cache:query\",\"icon\":\"#\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-05 11:51:33', 96);
INSERT INTO `sys_oper_log` VALUES (1941344256118173697, '00000', '菜单管理', 2, 'org.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":\"1941342126623895553\",\"parentId\":\"1941340844219641857\",\"menuName\":\"敏感词查询\",\"orderNum\":1,\"path\":\"\",\"component\":\"\",\"queryParam\":null,\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"F\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"monitor:cache:query\",\"icon\":\"#\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-05 11:51:54', 90);
INSERT INTO `sys_oper_log` VALUES (1941344303589306370, '00000', '菜单管理', 2, 'org.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":\"1941342471798337537\",\"parentId\":\"1941340844219641857\",\"menuName\":\"敏感词新增\",\"orderNum\":2,\"path\":\"\",\"component\":\"\",\"queryParam\":null,\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"F\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"monitor:cache:add\",\"icon\":\"#\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-05 11:52:05', 113);
INSERT INTO `sys_oper_log` VALUES (1941344351333068801, '00000', '菜单管理', 2, 'org.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":\"1941342594204905473\",\"parentId\":\"1941340844219641857\",\"menuName\":\"敏感词修改\",\"orderNum\":3,\"path\":\"\",\"component\":\"\",\"queryParam\":null,\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"F\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"monitor:cache:edit\",\"icon\":\"#\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-05 11:52:16', 94);
INSERT INTO `sys_oper_log` VALUES (1941344398632235009, '00000', '菜单管理', 2, 'org.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":\"1941342709548265473\",\"parentId\":\"1941340844219641857\",\"menuName\":\"敏感词删除\",\"orderNum\":4,\"path\":\"\",\"component\":\"\",\"queryParam\":null,\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"F\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"monitor:cache:remove\",\"icon\":\"#\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-05 11:52:28', 89);
INSERT INTO `sys_oper_log` VALUES (1941360092660838402, '00000', '菜单管理', 2, 'org.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":113,\"parentId\":1,\"menuName\":\"缓存监控\",\"orderNum\":5,\"path\":\"cache\",\"component\":\"system/cache/index\",\"queryParam\":\"\",\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"C\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"system:cache:list\",\"icon\":\"octicon:cache-24\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-05 12:54:49', 101);
INSERT INTO `sys_oper_log` VALUES (1941372068338282497, '00000', '菜单管理', 2, 'org.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":\"1941340844219641857\",\"parentId\":\"1941339606765744130\",\"menuName\":\"敏感词监控\",\"orderNum\":1,\"path\":\"operlog\",\"component\":\"monitor/operlog/index\",\"queryParam\":\"\",\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"C\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"monitor:operlog:list\",\"icon\":\"icon-park-outline:camera-four\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-05 13:42:25', 116);
INSERT INTO `sys_oper_log` VALUES (1941372121530445825, '00000', '菜单管理', 2, 'org.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":\"1941342126623895553\",\"parentId\":\"1941340844219641857\",\"menuName\":\"敏感词查询\",\"orderNum\":1,\"path\":\"\",\"component\":\"\",\"queryParam\":null,\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"F\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"monitor:operlog:query\",\"icon\":\"#\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-05 13:42:37', 117);
INSERT INTO `sys_oper_log` VALUES (1941372148420128770, '00000', '菜单管理', 2, 'org.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":\"1941342471798337537\",\"parentId\":\"1941340844219641857\",\"menuName\":\"敏感词新增\",\"orderNum\":2,\"path\":\"\",\"component\":\"\",\"queryParam\":null,\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"F\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"monitor:operlog:add\",\"icon\":\"#\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-05 13:42:44', 100);
INSERT INTO `sys_oper_log` VALUES (1941372170909986818, '00000', '菜单管理', 2, 'org.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":\"1941342594204905473\",\"parentId\":\"1941340844219641857\",\"menuName\":\"敏感词修改\",\"orderNum\":3,\"path\":\"\",\"component\":\"\",\"queryParam\":null,\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"F\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"monitor:operlog:edit\",\"icon\":\"#\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-05 13:42:49', 95);
INSERT INTO `sys_oper_log` VALUES (1941372194570055681, '00000', '菜单管理', 2, 'org.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":\"1941342709548265473\",\"parentId\":\"1941340844219641857\",\"menuName\":\"敏感词删除\",\"orderNum\":4,\"path\":\"\",\"component\":\"\",\"queryParam\":null,\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"F\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"monitor:operlog:remove\",\"icon\":\"#\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-05 13:42:55', 110);
INSERT INTO `sys_oper_log` VALUES (1941372717985640449, '00000', '菜单管理', 2, 'org.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":500,\"parentId\":108,\"menuName\":\"操作日志\",\"orderNum\":1,\"path\":\"operlog\",\"component\":\"system/operlog/index\",\"queryParam\":\"\",\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"C\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"system:operlog:list\",\"icon\":\"icon-park-solid:log\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-05 13:45:00', 99);
INSERT INTO `sys_oper_log` VALUES (1941372755700822018, '00000', '菜单管理', 2, 'org.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":1040,\"parentId\":500,\"menuName\":\"操作查询\",\"orderNum\":1,\"path\":\"#\",\"component\":\"\",\"queryParam\":\"\",\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"F\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"system:operlog:query\",\"icon\":\"#\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-05 13:45:09', 96);
INSERT INTO `sys_oper_log` VALUES (1941372784226283522, '00000', '菜单管理', 2, 'org.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":1041,\"parentId\":500,\"menuName\":\"操作删除\",\"orderNum\":2,\"path\":\"#\",\"component\":\"\",\"queryParam\":\"\",\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"F\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"system:operlog:remove\",\"icon\":\"#\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-05 13:45:15', 92);
INSERT INTO `sys_oper_log` VALUES (1941372815574511617, '00000', '菜单管理', 2, 'org.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":1042,\"parentId\":500,\"menuName\":\"日志导出\",\"orderNum\":4,\"path\":\"#\",\"component\":\"\",\"queryParam\":\"\",\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"F\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"system:operlog:export\",\"icon\":\"#\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-05 13:45:23', 94);
INSERT INTO `sys_oper_log` VALUES (1941372883803254785, '00000', '菜单管理', 2, 'org.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":501,\"parentId\":108,\"menuName\":\"登录日志\",\"orderNum\":2,\"path\":\"logininfor\",\"component\":\"system/logininfor/index\",\"queryParam\":\"\",\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"C\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"system:logininfor:list\",\"icon\":\"icon-park-solid:log\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-05 13:45:39', 98);
INSERT INTO `sys_oper_log` VALUES (1941372913343737858, '00000', '菜单管理', 2, 'org.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":1043,\"parentId\":501,\"menuName\":\"登录查询\",\"orderNum\":1,\"path\":\"#\",\"component\":\"\",\"queryParam\":\"\",\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"F\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"system:logininfor:query\",\"icon\":\"#\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-05 13:45:46', 92);
INSERT INTO `sys_oper_log` VALUES (1941372938933186562, '00000', '菜单管理', 2, 'org.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":1044,\"parentId\":501,\"menuName\":\"登录删除\",\"orderNum\":2,\"path\":\"#\",\"component\":\"\",\"queryParam\":\"\",\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"F\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"system:logininfor:remove\",\"icon\":\"#\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-05 13:45:52', 92);
INSERT INTO `sys_oper_log` VALUES (1941372964879151105, '00000', '菜单管理', 2, 'org.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":1045,\"parentId\":501,\"menuName\":\"日志导出\",\"orderNum\":3,\"path\":\"#\",\"component\":\"\",\"queryParam\":\"\",\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"F\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"system:logininfor:export\",\"icon\":\"#\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-05 13:45:58', 95);
INSERT INTO `sys_oper_log` VALUES (1941372990829309953, '00000', '菜单管理', 2, 'org.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":1050,\"parentId\":501,\"menuName\":\"账户解锁\",\"orderNum\":4,\"path\":\"#\",\"component\":\"\",\"queryParam\":\"\",\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"F\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"system:logininfor:unlock\",\"icon\":\"#\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-05 13:46:05', 96);
INSERT INTO `sys_oper_log` VALUES (1941376848909512706, '00000', '菜单管理', 2, 'org.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":\"1941340844219641857\",\"parentId\":\"1941339606765744130\",\"menuName\":\"敏感词监控\",\"orderNum\":1,\"path\":\"operlog\",\"component\":\"monitor/online/index\",\"queryParam\":\"\",\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"C\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"monitor:online:list\",\"icon\":\"icon-park-outline:camera-four\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-05 14:01:24', 122);
INSERT INTO `sys_oper_log` VALUES (1941376916530081794, '00000', '菜单管理', 2, 'org.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":\"1941342126623895553\",\"parentId\":\"1941340844219641857\",\"menuName\":\"敏感词查询\",\"orderNum\":1,\"path\":\"\",\"component\":\"\",\"queryParam\":null,\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"F\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"monitor:online:query\",\"icon\":\"#\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-05 14:01:41', 98);
INSERT INTO `sys_oper_log` VALUES (1941376936188784642, '00000', '菜单管理', 2, 'org.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":\"1941342471798337537\",\"parentId\":\"1941340844219641857\",\"menuName\":\"敏感词新增\",\"orderNum\":2,\"path\":\"\",\"component\":\"\",\"queryParam\":null,\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"F\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"monitor:online:add\",\"icon\":\"#\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-05 14:01:45', 90);
INSERT INTO `sys_oper_log` VALUES (1941376957168693249, '00000', '菜单管理', 2, 'org.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":\"1941342594204905473\",\"parentId\":\"1941340844219641857\",\"menuName\":\"敏感词修改\",\"orderNum\":3,\"path\":\"\",\"component\":\"\",\"queryParam\":null,\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"F\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"monitor:online:edit\",\"icon\":\"#\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-05 14:01:50', 88);
INSERT INTO `sys_oper_log` VALUES (1941376973333540866, '00000', '菜单管理', 2, 'org.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":\"1941342709548265473\",\"parentId\":\"1941340844219641857\",\"menuName\":\"敏感词删除\",\"orderNum\":4,\"path\":\"\",\"component\":\"\",\"queryParam\":null,\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"F\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"monitor:online:remove\",\"icon\":\"#\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-05 14:01:54', 90);
INSERT INTO `sys_oper_log` VALUES (1941378367826374657, '00000', '菜单管理', 2, 'org.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":\"1941340844219641857\",\"parentId\":\"1941339606765744130\",\"menuName\":\"敏感词监控\",\"orderNum\":1,\"path\":\"online\",\"component\":\"system/online/index\",\"queryParam\":\"\",\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"C\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"system:online:list\",\"icon\":\"icon-park-outline:camera-four\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-05 14:07:27', 96);
INSERT INTO `sys_oper_log` VALUES (1941378404010635265, '00000', '菜单管理', 2, 'org.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":\"1941342126623895553\",\"parentId\":\"1941340844219641857\",\"menuName\":\"敏感词查询\",\"orderNum\":1,\"path\":\"\",\"component\":\"\",\"queryParam\":null,\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"F\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"system:online:query\",\"icon\":\"#\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-05 14:07:35', 93);
INSERT INTO `sys_oper_log` VALUES (1941378421605740546, '00000', '菜单管理', 2, 'org.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":\"1941342471798337537\",\"parentId\":\"1941340844219641857\",\"menuName\":\"敏感词新增\",\"orderNum\":2,\"path\":\"\",\"component\":\"\",\"queryParam\":null,\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"F\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"system:online:add\",\"icon\":\"#\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-05 14:07:39', 94);
INSERT INTO `sys_oper_log` VALUES (1941378566044987394, '00000', '菜单管理', 2, 'org.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":\"1941342594204905473\",\"parentId\":\"1941340844219641857\",\"menuName\":\"敏感词修改\",\"orderNum\":3,\"path\":\"\",\"component\":\"\",\"queryParam\":null,\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"F\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"system:online:edit\",\"icon\":\"#\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-05 14:08:14', 103);
INSERT INTO `sys_oper_log` VALUES (1941378592125169665, '00000', '菜单管理', 2, 'org.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":\"1941342709548265473\",\"parentId\":\"1941340844219641857\",\"menuName\":\"敏感词删除\",\"orderNum\":4,\"path\":\"\",\"component\":\"\",\"queryParam\":null,\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"F\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"system:online:remove\",\"icon\":\"#\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-05 14:08:20', 120);
INSERT INTO `sys_oper_log` VALUES (1941379056573034498, '00000', '在线用户', 7, 'org.ruoyi.system.controller.system.SysUserOnlineController.forceLogout()', 'DELETE', 1, 'admin', '', '/system/online/eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJsb2dpblR5cGUiOiJsb2dpbiIsImxvZ2luSWQiOiJzeXNfdXNlcjoxIiwicm5TdHIiOiJtV1ExWXdnNjltNEJ3Sm4zMWs4SlVTVjVpSkMxTkpqVCIsInRlbmFudElkIjoiMDAwMDAiLCJ1c2VySWQiOjF9.AuSeGEEZg4cpyXmN6axn4LJxA0PSQS9IUNYtT-vqmbw', '127.0.0.1', '内网IP', '{}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-05 14:10:11', 9);
INSERT INTO `sys_oper_log` VALUES (1941379067385950209, '00000', '在线用户', 7, 'org.ruoyi.system.controller.system.SysUserOnlineController.forceLogout()', 'DELETE', 1, 'admin', '', '/system/online/eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJsb2dpblR5cGUiOiJsb2dpbiIsImxvZ2luSWQiOiJzeXNfdXNlcjoxIiwicm5TdHIiOiJTQW1QeGlFVW1JdUVyQVF4MWxjWkRveGhIanlsVXdkVyIsInRlbmFudElkIjoiMDAwMDAiLCJ1c2VySWQiOjF9.gTSF170OqR5nCp_AVwe2pRnrsaEFAPqPYYKBaeTvB9Q', '127.0.0.1', '内网IP', '{}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-05 14:10:13', 3);
INSERT INTO `sys_oper_log` VALUES (1941379074591764481, '00000', '在线用户', 7, 'org.ruoyi.system.controller.system.SysUserOnlineController.forceLogout()', 'DELETE', 1, 'admin', '', '/system/online/eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJsb2dpblR5cGUiOiJsb2dpbiIsImxvZ2luSWQiOiJzeXNfdXNlcjoxIiwicm5TdHIiOiJ0VFNmZE04MXg4eHQxSWlJb2JMeVVucTJRb2k5YTNSMCIsInRlbmFudElkIjoiMDAwMDAiLCJ1c2VySWQiOjF9.19jC5MwYiI3gx3WfVXuLss3AtAmqOHxZFAaXPuipqwc', '127.0.0.1', '内网IP', '{}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-05 14:10:15', 2);
INSERT INTO `sys_oper_log` VALUES (1941379081139073026, '00000', '在线用户', 7, 'org.ruoyi.system.controller.system.SysUserOnlineController.forceLogout()', 'DELETE', 1, 'admin', '', '/system/online/eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJsb2dpblR5cGUiOiJsb2dpbiIsImxvZ2luSWQiOiJzeXNfdXNlcjoxIiwicm5TdHIiOiI1c0llS2RLWUxNbmd4VGtRWFJ1NlMxVDhyUGdQWGVySCIsInRlbmFudElkIjoiMDAwMDAiLCJ1c2VySWQiOjF9.qnJAxA-r3jF-Y38qDeMs5JS0uqeswTdodaz25A2TTck', '127.0.0.1', '内网IP', '{}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-05 14:10:17', 3);
INSERT INTO `sys_oper_log` VALUES (1941381198985768961, '00000', '菜单管理', 1, 'org.ruoyi.system.controller.system.SysMenuController.add()', 'POST', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":null,\"parentId\":1,\"menuName\":\"在线用户\",\"orderNum\":8,\"path\":\"online\",\"component\":\"system/online/index\",\"queryParam\":null,\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"C\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"system:online:list\",\"icon\":\"icon-park-outline:control\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-05 14:18:42', 89);
INSERT INTO `sys_oper_log` VALUES (1941381819914727425, '00000', '菜单管理', 2, 'org.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":\"1941340844219641857\",\"parentId\":\"1941339606765744130\",\"menuName\":\"敏感词监控\",\"orderNum\":1,\"path\":\"monitor\",\"component\":\"monitor/sensitive/index\",\"queryParam\":\"\",\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"C\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"monitor:online:list\",\"icon\":\"icon-park-outline:camera-four\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-05 14:21:10', 101);
INSERT INTO `sys_oper_log` VALUES (1941382024043114498, '00000', '菜单管理', 2, 'org.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":\"1941340844219641857\",\"parentId\":\"1941339606765744130\",\"menuName\":\"敏感词监控\",\"orderNum\":1,\"path\":\"monitor\",\"component\":\"monitor/sensitive/index\",\"queryParam\":\"\",\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"C\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"monitor:sensitive:list\",\"icon\":\"icon-park-outline:camera-four\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-05 14:21:58', 102);
INSERT INTO `sys_oper_log` VALUES (1941382116250693634, '00000', '菜单管理', 2, 'org.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":\"1941342126623895553\",\"parentId\":\"1941340844219641857\",\"menuName\":\"敏感词查询\",\"orderNum\":1,\"path\":\"\",\"component\":\"\",\"queryParam\":null,\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"F\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"monitor:sensitive:query\",\"icon\":\"#\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-05 14:22:20', 120);
INSERT INTO `sys_oper_log` VALUES (1941382144461582337, '00000', '菜单管理', 2, 'org.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":\"1941342471798337537\",\"parentId\":\"1941340844219641857\",\"menuName\":\"敏感词新增\",\"orderNum\":2,\"path\":\"\",\"component\":\"\",\"queryParam\":null,\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"F\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"monitor:sensitive:add\",\"icon\":\"#\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-05 14:22:27', 108);
INSERT INTO `sys_oper_log` VALUES (1941382173024792577, '00000', '菜单管理', 2, 'org.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":\"1941342594204905473\",\"parentId\":\"1941340844219641857\",\"menuName\":\"敏感词修改\",\"orderNum\":3,\"path\":\"\",\"component\":\"\",\"queryParam\":null,\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"F\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"monitor:sensitive:edit\",\"icon\":\"#\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-05 14:22:34', 101);
INSERT INTO `sys_oper_log` VALUES (1941382196982657026, '00000', '菜单管理', 2, 'org.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":\"1941342709548265473\",\"parentId\":\"1941340844219641857\",\"menuName\":\"敏感词删除\",\"orderNum\":4,\"path\":\"\",\"component\":\"\",\"queryParam\":null,\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"F\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"monitor:sensitive:remove\",\"icon\":\"#\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-05 14:22:40', 124);
INSERT INTO `sys_oper_log` VALUES (1941390210494050305, '00000', '菜单管理', 2, 'org.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":\"1941339606765744130\",\"parentId\":0,\"menuName\":\"监控管理\",\"orderNum\":1,\"path\":\"monitor\",\"component\":\"\",\"queryParam\":null,\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"M\",\"visible\":\"0\",\"status\":\"0\",\"icon\":\"icon-park-outline:computer\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-05 14:54:30', 94);
INSERT INTO `sys_oper_log` VALUES (1941390260611788801, '00000', '菜单管理', 2, 'org.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":\"1941340844219641857\",\"parentId\":\"1941339606765744130\",\"menuName\":\"敏感词监控\",\"orderNum\":1,\"path\":\"monitor\",\"component\":\"monitor/sensitive/index\",\"queryParam\":\"\",\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"C\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"monitor:sensitive:list\",\"icon\":\"icon-park-outline:camera-four\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-05 14:54:42', 91);
INSERT INTO `sys_oper_log` VALUES (1941390587595534337, '00000', '菜单管理', 2, 'org.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":\"1941340844219641857\",\"parentId\":\"1941339606765744130\",\"menuName\":\"敏感词监控\",\"orderNum\":1,\"path\":\"sensitive\",\"component\":\"monitor/sensitive/index\",\"queryParam\":\"\",\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"C\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"monitor:sensitive:list\",\"icon\":\"icon-park-outline:camera-four\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-05 14:56:00', 98);
INSERT INTO `sys_oper_log` VALUES (1941401418844549122, '00000', '聊天模型', 1, 'org.ruoyi.chat.controller.chat.ChatModelController.add()', 'POST', 1, 'admin', '', '/system/model', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"id\":\"1941401418567725058\",\"category\":\"chat\",\"modelName\":\"DeepSeek-R1-0528-Qwen3-8B\",\"modelDescribe\":\"DeepSeek-R1-0528-Qwen3-8B\",\"modelPrice\":0.0,\"modelType\":\"2\",\"modelShow\":\"0\",\"systemPrompt\":null,\"apiHost\":\"https://api.ppinfra.com/v3/openai/chat/completions\",\"apiKey\":\"sk_ycFq0cTKcXxJg1rJxZGwyS3KiELNO2H_ATKV5_KeJsM\",\"remark\":\"ccc\"}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-05 15:39:02', 74);
INSERT INTO `sys_oper_log` VALUES (1941401948933271553, '00000', '聊天模型', 2, 'org.ruoyi.chat.controller.chat.ChatModelController.edit()', 'PUT', 1, 'admin', '', '/system/model', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"id\":\"1941401418567725058\",\"category\":\"chat\",\"modelName\":\"DeepSeek-R1-0528-Qwen3-8B\",\"modelDescribe\":\"DeepSeek-R1-0528-Qwen3-8B\",\"modelPrice\":0.0,\"modelType\":\"2\",\"modelShow\":\"0\",\"systemPrompt\":null,\"apiHost\":\"https://api.ppinfra.com/v3/openai/chat/completion\",\"apiKey\":\"sk_ycFq0cTKcXxJg1rJxZGwyS3KiELNO2H_ATKV5_KeJsM\",\"remark\":\"ccc\"}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-05 15:41:09', 71);
INSERT INTO `sys_oper_log` VALUES (1941403211192283137, '00000', '聊天模型', 2, 'org.ruoyi.chat.controller.chat.ChatModelController.edit()', 'PUT', 1, 'admin', '', '/system/model', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"id\":\"1941401418567725058\",\"category\":\"chat\",\"modelName\":\"deepseek/deepseek-r1-0528-qwen3-8b\",\"modelDescribe\":\"deepseek/deepseek-r1-0528-qwen3-8b\",\"modelPrice\":0.0,\"modelType\":\"2\",\"modelShow\":\"0\",\"systemPrompt\":null,\"apiHost\":\"https://api.ppinfra.com/v3/openai/chat/completion\",\"apiKey\":\"sk_ycFq0cTKcXxJg1rJxZGwyS3KiELNO2H_ATKV5_KeJsM\",\"remark\":\"ccc\"}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-05 15:46:10', 68);
INSERT INTO `sys_oper_log` VALUES (1941403751422832641, '00000', '聊天模型', 2, 'org.ruoyi.chat.controller.chat.ChatModelController.edit()', 'PUT', 1, 'admin', '', '/system/model', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"id\":\"1941401418567725058\",\"category\":\"chat\",\"modelName\":\"qwen/qwen3-32b-fp8\",\"modelDescribe\":\"qwen/qwen3-32b-fp8\",\"modelPrice\":0.0,\"modelType\":\"2\",\"modelShow\":\"0\",\"systemPrompt\":null,\"apiHost\":\"https://api.ppinfra.com/v3/openai/chat/completion\",\"apiKey\":\"sk_***************************************eJsM\",\"remark\":\"ccc\"}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-05 15:48:19', 110);
INSERT INTO `sys_oper_log` VALUES (1941404849114132482, '00000', '聊天模型', 2, 'org.ruoyi.chat.controller.chat.ChatModelController.edit()', 'PUT', 1, 'admin', '', '/system/model', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"id\":\"1941401418567725058\",\"category\":\"chat\",\"modelName\":\"deepseek/deepseek-v3-0324\",\"modelDescribe\":\"deepseek/deepseek-v3-0324\",\"modelPrice\":0.0,\"modelType\":\"2\",\"modelShow\":\"0\",\"systemPrompt\":null,\"apiHost\":\"https://api.ppinfra.com/v3/openai/chat/completions\",\"apiKey\":\"sk_ycFq0cTKcXxJg1rJxZGwyS3KiELNO2H_ATKV5_KeJsM\",\"remark\":\"ccc\"}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-05 15:52:40', 81);
INSERT INTO `sys_oper_log` VALUES (1941405247082278913, '00000', '聊天模型', 3, 'org.ruoyi.chat.controller.chat.ChatModelController.remove()', 'DELETE', 1, 'admin', '', '/system/model/1941401418567725058', '127.0.0.1', '内网IP', '{}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-05 15:54:15', 82);
INSERT INTO `sys_oper_log` VALUES (1941405327025713153, '00000', '聊天模型', 2, 'org.ruoyi.chat.controller.chat.ChatModelController.edit()', 'PUT', 1, 'admin', '', '/system/model', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"id\":\"1859570229117022211\",\"category\":\"chat\",\"modelName\":\"deepseek/deepseek-v3-0324\",\"modelDescribe\":\"deepseek/deepseek-v3-0324\",\"modelPrice\":0.0,\"modelType\":\"1\",\"modelShow\":\"0\",\"systemPrompt\":\"\",\"apiHost\":\"https://api.ppinfra.com/v3/openai/chat/completions\",\"apiKey\":\"sk_ycFq0cTKcXxJg1rJxZGwyS3KiELNO2H_ATKV5_KeJsM\",\"remark\":\"DeepSeek V3 0324 是深度求索（DeepSeek）团队旗舰级对话模型系列的最新版本，采用混合专家（Mixture-of-Experts, MoE）架构，参数量达685B参数。\"}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-05 15:54:34', 74);
INSERT INTO `sys_oper_log` VALUES (1941409495979339778, '00000', '菜单管理', 1, 'org.ruoyi.system.controller.system.SysMenuController.add()', 'POST', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":null,\"parentId\":1,\"menuName\":\"用户管理\",\"orderNum\":1,\"path\":\"post\",\"component\":\"system/user/index\",\"queryParam\":null,\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"C\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"system:user:list\",\"icon\":\"icon-park-outline:control\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-05 16:11:08', 140);
INSERT INTO `sys_oper_log` VALUES (1941409700044812290, '00000', '用户管理', 1, 'org.ruoyi.system.controller.system.SysUserController.add()', 'POST', 1, 'admin', '', '/system/user', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"userId\":\"1941409698790715394\",\"deptId\":103,\"userName\":\"user01\",\"nickName\":\"小刚\",\"userType\":null,\"email\":null,\"phonenumber\":null,\"sex\":\"0\",\"userPlan\":null,\"status\":\"0\",\"avatar\":null,\"remark\":null,\"domainName\":null,\"roleIds\":[4],\"postIds\":[4],\"roleId\":null,\"openId\":null,\"userGrade\":null,\"userBalance\":null,\"superAdmin\":false}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-05 16:11:57', 452);
INSERT INTO `sys_oper_log` VALUES (1941410295157829634, '00000', '用户管理', 2, 'org.ruoyi.system.controller.system.SysUserController.edit()', 'PUT', 1, 'admin', '', '/system/user', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"userId\":\"1941409698790715394\",\"deptId\":null,\"userName\":\"user01\",\"nickName\":\"小刚\",\"userType\":null,\"email\":\"1********@qq.com\",\"phonenumber\":null,\"sex\":\"0\",\"userPlan\":null,\"status\":\"0\",\"avatar\":null,\"remark\":null,\"domainName\":null,\"roleIds\":[2],\"postIds\":[4],\"roleId\":null,\"openId\":null,\"userGrade\":null,\"userBalance\":null,\"superAdmin\":false}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-05 16:14:19', 232);
INSERT INTO `sys_oper_log` VALUES (1941410478792847362, '00000', '用户管理', 2, 'org.ruoyi.system.controller.system.SysUserController.edit()', 'PUT', 1, 'admin', '', '/system/user', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"userId\":\"1941409698790715394\",\"deptId\":null,\"userName\":\"user01\",\"nickName\":\"小刚\",\"userType\":null,\"email\":\"1********@qq.com\",\"phonenumber\":null,\"sex\":\"0\",\"userPlan\":null,\"status\":\"0\",\"avatar\":null,\"remark\":null,\"domainName\":null,\"roleIds\":[2],\"postIds\":[4],\"roleId\":null,\"openId\":null,\"userGrade\":null,\"userBalance\":null,\"superAdmin\":false}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-05 16:15:02', 201);
INSERT INTO `sys_oper_log` VALUES (1941410693818036225, '00000', '用户管理', 2, 'org.ruoyi.system.controller.system.SysUserController.edit()', 'PUT', 1, 'admin', '', '/system/user', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"userId\":\"1941409698790715394\",\"deptId\":null,\"userName\":\"user01\",\"nickName\":\"小刚\",\"userType\":null,\"email\":\"1********@qq.com\",\"phonenumber\":null,\"sex\":\"0\",\"userPlan\":null,\"status\":\"0\",\"avatar\":null,\"remark\":null,\"domainName\":null,\"roleIds\":[2,\"1729685491108446210\"],\"postIds\":[4],\"roleId\":null,\"openId\":null,\"userGrade\":null,\"userBalance\":null,\"superAdmin\":false}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-05 16:15:54', 182);
INSERT INTO `sys_oper_log` VALUES (1941410737606569985, '00000', '用户管理', 3, 'org.ruoyi.system.controller.system.SysUserController.remove()', 'DELETE', 1, 'admin', '', '/system/user/1941409698790715394', '127.0.0.1', '内网IP', '{}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-05 16:16:04', 259);
INSERT INTO `sys_oper_log` VALUES (1941410819638767618, '00000', '用户管理', 1, 'org.ruoyi.system.controller.system.SysUserController.add()', 'POST', 1, 'admin', '', '/system/user', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"userId\":\"1941410818728603649\",\"deptId\":103,\"userName\":\"user01\",\"nickName\":\"小刚\",\"userType\":null,\"email\":null,\"phonenumber\":null,\"sex\":\"0\",\"userPlan\":null,\"status\":\"0\",\"avatar\":null,\"remark\":null,\"domainName\":null,\"roleIds\":[2],\"postIds\":[4],\"roleId\":null,\"openId\":null,\"userGrade\":null,\"userBalance\":null,\"superAdmin\":false}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-05 16:16:24', 362);
INSERT INTO `sys_oper_log` VALUES (1941411109469368322, '00000', '用户管理', 2, 'org.ruoyi.system.controller.system.SysUserController.edit()', 'PUT', 1, 'admin', '', '/system/user', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"userId\":\"1941410818728603649\",\"deptId\":null,\"userName\":\"user01\",\"nickName\":\"小刚\",\"userType\":null,\"email\":\"1*********@qq.com\",\"phonenumber\":null,\"sex\":\"0\",\"userPlan\":null,\"status\":\"0\",\"avatar\":null,\"remark\":null,\"domainName\":null,\"roleIds\":[2],\"postIds\":[4],\"roleId\":null,\"openId\":null,\"userGrade\":null,\"userBalance\":null,\"superAdmin\":false}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-05 16:17:33', 196);
INSERT INTO `sys_oper_log` VALUES (1941428977279860737, '000000', '聊天模型', 2, 'org.ruoyi.chat.controller.chat.ChatModelController.edit()', 'PUT', 1, 'user01', '', '/system/model', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"id\":\"1940354198175203330\",\"category\":\"chat\",\"modelName\":\"qwenmodel\",\"modelDescribe\":\"qwenmodel\",\"modelPrice\":0.0,\"modelType\":\"2\",\"modelShow\":\"0\",\"systemPrompt\":null,\"apiHost\":\"http://152.136.13.45:8000/v1/chat/completions\",\"apiKey\":\"EMPTY\",\"remark\":\"1231\"}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-05 17:28:33', 103);
INSERT INTO `sys_oper_log` VALUES (1942096769268248578, '00000', '通知公告', 1, 'org.ruoyi.system.controller.system.SysNoticeController.add()', 'POST', 1, 'admin', '', '/system/notice', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"noticeId\":null,\"noticeTitle\":\"cs\",\"noticeType\":\"2\",\"noticeContent\":\"<p>123</p>\",\"status\":\"0\",\"remark\":null,\"createByName\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-07 13:42:07', 106);
INSERT INTO `sys_oper_log` VALUES (1942116738261557250, '00000', '菜单管理', 2, 'org.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":\"1941340844219641857\",\"parentId\":\"1941339606765744130\",\"menuName\":\"敏感词监控\",\"orderNum\":1,\"path\":\"sensitive\",\"component\":\"monitor/chatSensitive/index\",\"queryParam\":\"\",\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"C\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"monitor:chatSensitive:list\",\"icon\":\"icon-park-outline:camera-four\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-07 15:01:28', 157);
INSERT INTO `sys_oper_log` VALUES (1942116784184991745, '00000', '菜单管理', 2, 'org.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":\"1941342126623895553\",\"parentId\":\"1941340844219641857\",\"menuName\":\"敏感词查询\",\"orderNum\":1,\"path\":\"\",\"component\":\"\",\"queryParam\":null,\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"F\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"monitor:chatSensitive:query\",\"icon\":\"#\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-07 15:01:39', 101);
INSERT INTO `sys_oper_log` VALUES (1942116804611252225, '00000', '菜单管理', 2, 'org.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":\"1941342471798337537\",\"parentId\":\"1941340844219641857\",\"menuName\":\"敏感词新增\",\"orderNum\":2,\"path\":\"\",\"component\":\"\",\"queryParam\":null,\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"F\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"monitor:chatSensitive:add\",\"icon\":\"#\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-07 15:01:44', 99);
INSERT INTO `sys_oper_log` VALUES (1942116826551656449, '00000', '菜单管理', 2, 'org.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":\"1941342594204905473\",\"parentId\":\"1941340844219641857\",\"menuName\":\"敏感词修改\",\"orderNum\":3,\"path\":\"\",\"component\":\"\",\"queryParam\":null,\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"F\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"monitor:chatSensitive:edit\",\"icon\":\"#\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-07 15:01:49', 108);
INSERT INTO `sys_oper_log` VALUES (1942116848085213186, '00000', '菜单管理', 2, 'org.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":\"1941342709548265473\",\"parentId\":\"1941340844219641857\",\"menuName\":\"敏感词删除\",\"orderNum\":4,\"path\":\"\",\"component\":\"\",\"queryParam\":null,\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"F\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"monitor:chatSensitive:remove\",\"icon\":\"#\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-07 15:01:54', 97);
INSERT INTO `sys_oper_log` VALUES (1942116966641410050, '00000', '敏感词记录', 3, 'org.ruoyi.system.controller.monitor.ChatSensitiveController.remove()', 'DELETE', 1, 'admin', '', '/monitor/chatSensitive/1', '127.0.0.1', '内网IP', '{}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-07 15:02:22', 79);
INSERT INTO `sys_oper_log` VALUES (1942117763777273857, '00000', '敏感词记录', 3, 'org.ruoyi.system.controller.monitor.ChatSensitiveController.remove()', 'DELETE', 1, 'admin', '', '/monitor/chatSensitive/3', '127.0.0.1', '内网IP', '{}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-07 15:05:32', 91);
INSERT INTO `sys_oper_log` VALUES (1942118440704385026, '00000', '菜单管理', 2, 'org.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":\"1941340844219641857\",\"parentId\":\"1941339606765744130\",\"menuName\":\"敏感词监控\",\"orderNum\":1,\"path\":\"chatSensitive\",\"component\":\"monitor/chatSensitive/index\",\"queryParam\":\"\",\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"C\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"monitor:chatSensitive:list\",\"icon\":\"icon-park-outline:camera-four\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-07 15:08:14', 91);
INSERT INTO `sys_oper_log` VALUES (1942118855416193025, '00000', '菜单管理', 1, 'org.ruoyi.system.controller.system.SysMenuController.add()', 'POST', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":null,\"parentId\":\"1941340844219641857\",\"menuName\":\"消息监控\",\"orderNum\":2,\"path\":\"chatRealTime\",\"component\":\"monitor/chatRealTime/index\",\"queryParam\":null,\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"C\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"monitor:chatRealTime:list\",\"icon\":\"icon-park-outline:camera-one\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-07 15:09:53', 99);
INSERT INTO `sys_oper_log` VALUES (1942118983946444801, '00000', '菜单管理', 2, 'org.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":\"1942118855231643649\",\"parentId\":\"1941339606765744130\",\"menuName\":\"消息监控\",\"orderNum\":2,\"path\":\"chatRealTime\",\"component\":\"monitor/chatRealTime/index\",\"queryParam\":null,\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"C\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"monitor:chatRealTime:list\",\"icon\":\"icon-park-outline:camera-one\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-07 15:10:23', 89);
INSERT INTO `sys_oper_log` VALUES (1942119180646719489, '00000', '菜单管理', 1, 'org.ruoyi.system.controller.system.SysMenuController.add()', 'POST', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":null,\"parentId\":\"1942118855231643649\",\"menuName\":\"消息监控查询\",\"orderNum\":1,\"path\":null,\"component\":\"\",\"queryParam\":null,\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"F\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"monitor:chatRealTime:query\",\"icon\":null,\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-07 15:11:10', 86);
INSERT INTO `sys_oper_log` VALUES (1942119311760662530, '00000', '菜单管理', 1, 'org.ruoyi.system.controller.system.SysMenuController.add()', 'POST', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":null,\"parentId\":\"1942118855231643649\",\"menuName\":\"消息监控新增\",\"orderNum\":2,\"path\":null,\"component\":\"\",\"queryParam\":null,\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"F\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"monitor:chatRealTime:add\",\"icon\":null,\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-07 15:11:41', 87);
INSERT INTO `sys_oper_log` VALUES (1942119394136793089, '00000', '菜单管理', 1, 'org.ruoyi.system.controller.system.SysMenuController.add()', 'POST', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":null,\"parentId\":\"1942118855231643649\",\"menuName\":\"消息监控修改\",\"orderNum\":2,\"path\":null,\"component\":\"\",\"queryParam\":null,\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"F\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"monitor:chatRealTime:edit\",\"icon\":null,\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-07 15:12:01', 88);
INSERT INTO `sys_oper_log` VALUES (1942119414714048514, '00000', '菜单管理', 2, 'org.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":\"1942119311563530242\",\"parentId\":\"1942118855231643649\",\"menuName\":\"消息监控新增\",\"orderNum\":3,\"path\":\"\",\"component\":\"\",\"queryParam\":null,\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"F\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"monitor:chatRealTime:add\",\"icon\":\"#\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-07 15:12:06', 92);
INSERT INTO `sys_oper_log` VALUES (1942119519814918146, '00000', '菜单管理', 1, 'org.ruoyi.system.controller.system.SysMenuController.add()', 'POST', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":null,\"parentId\":\"1942118855231643649\",\"menuName\":\"消息监控删除\",\"orderNum\":4,\"path\":null,\"component\":\"\",\"queryParam\":null,\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"F\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"monitor:chatRealTime:remove\",\"icon\":null,\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-07 15:12:31', 85);
INSERT INTO `sys_oper_log` VALUES (1942143306950176769, '00000', '敏感词记录', 3, 'org.ruoyi.system.controller.monitor.ChatRealTimeController.remove()', 'DELETE', 1, 'admin', '', '/monitor/chatRealTime/2', '127.0.0.1', '内网IP', '{}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-07 16:47:02', 100);
INSERT INTO `sys_oper_log` VALUES (1942145283780177921, '00000', '菜单管理', 1, 'org.ruoyi.system.controller.system.SysMenuController.add()', 'POST', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":null,\"parentId\":\"1775500307898949634\",\"menuName\":\"对话溯源\",\"orderNum\":4,\"path\":\"msgsource\",\"component\":\"\",\"queryParam\":null,\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"M\",\"visible\":\"0\",\"status\":\"0\",\"icon\":\"lets-icons:chat-search\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-07 16:54:54', 131);
INSERT INTO `sys_oper_log` VALUES (1942145337110753281, '00000', '菜单管理', 2, 'org.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":\"1780240077690507266\",\"parentId\":\"1942145283536908289\",\"menuName\":\"聊天消息\",\"orderNum\":5,\"path\":\"chatMessage\",\"component\":\"system/message/index\",\"queryParam\":null,\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"C\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"system:message:list\",\"icon\":\"bx:chat\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-07 16:55:06', 122);
INSERT INTO `sys_oper_log` VALUES (1942145471466893314, '00000', '菜单管理', 2, 'org.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":\"1780240077690507266\",\"parentId\":\"1942145283536908289\",\"menuName\":\"模型消息\",\"orderNum\":5,\"path\":\"chatMessage\",\"component\":\"system/message/index\",\"queryParam\":null,\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"C\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"system:message:list\",\"icon\":\"bx:chat\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-07 16:55:38', 100);
INSERT INTO `sys_oper_log` VALUES (1942145543260794881, '00000', '菜单管理', 2, 'org.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":\"1780240077690507267\",\"parentId\":\"1780240077690507266\",\"menuName\":\"模型消息查询\",\"orderNum\":1,\"path\":\"#\",\"component\":\"\",\"queryParam\":null,\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"F\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"system:message:query\",\"icon\":\"#\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-07 16:55:55', 119);
INSERT INTO `sys_oper_log` VALUES (1942145565985533954, '00000', '菜单管理', 2, 'org.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":\"1780240077690507268\",\"parentId\":\"1780240077690507266\",\"menuName\":\"模型消息新增\",\"orderNum\":2,\"path\":\"#\",\"component\":\"\",\"queryParam\":null,\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"F\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"system:message:add\",\"icon\":\"#\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-07 16:56:01', 105);
INSERT INTO `sys_oper_log` VALUES (1942145589125509122, '00000', '菜单管理', 2, 'org.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":\"1780240077690507269\",\"parentId\":\"1780240077690507266\",\"menuName\":\"模型消息修改\",\"orderNum\":3,\"path\":\"#\",\"component\":\"\",\"queryParam\":null,\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"F\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"system:message:edit\",\"icon\":\"#\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-07 16:56:06', 100);
INSERT INTO `sys_oper_log` VALUES (1942145611980271617, '00000', '菜单管理', 2, 'org.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":\"1780240077690507270\",\"parentId\":\"1780240077690507266\",\"menuName\":\"模型消息删除\",\"orderNum\":4,\"path\":\"#\",\"component\":\"\",\"queryParam\":null,\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"F\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"system:message:remove\",\"icon\":\"#\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-07 16:56:12', 92);
INSERT INTO `sys_oper_log` VALUES (1942145635183161345, '00000', '菜单管理', 2, 'org.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":\"1780240077690507271\",\"parentId\":\"1780240077690507266\",\"menuName\":\"模型消息导出\",\"orderNum\":5,\"path\":\"#\",\"component\":\"\",\"queryParam\":null,\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"F\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"system:message:export\",\"icon\":\"#\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-07 16:56:17', 92);
INSERT INTO `sys_oper_log` VALUES (1942146858426757122, '00000', '菜单管理', 2, 'org.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":\"1780240077690507266\",\"parentId\":\"1942145283536908289\",\"menuName\":\"模型消息\",\"orderNum\":5,\"path\":\"chatMessage\",\"component\":\"system/message/index\",\"queryParam\":null,\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"C\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"system:message:list\",\"icon\":\"tabler:api-app\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-07 17:01:09', 130);
INSERT INTO `sys_oper_log` VALUES (1942146985979736065, '00000', '菜单管理', 2, 'org.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":\"1780240077690507266\",\"parentId\":\"1942145283536908289\",\"menuName\":\"模型消息\",\"orderNum\":2,\"path\":\"chatMessage\",\"component\":\"system/message/index\",\"queryParam\":null,\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"C\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"system:message:list\",\"icon\":\"tabler:api-app\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-07 17:01:39', 96);
INSERT INTO `sys_oper_log` VALUES (1942147301596917762, '00000', '菜单管理', 2, 'org.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":\"1780240077690507266\",\"parentId\":\"1942145283536908289\",\"menuName\":\"模型消息\",\"orderNum\":2,\"path\":\"chatMessage\",\"component\":\"system/message/index\",\"queryParam\":null,\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"C\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"system:message:list\",\"icon\":\"tabler:brand-openai\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-07 17:02:55', 100);
INSERT INTO `sys_oper_log` VALUES (1942389611999981570, '00000', '菜单管理', 1, 'org.ruoyi.system.controller.system.SysMenuController.add()', 'POST', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":null,\"parentId\":\"1942145283536908289\",\"menuName\":\"用户消息\",\"orderNum\":1,\"path\":\"userChat\",\"component\":\"system/session/index\",\"queryParam\":null,\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"C\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"system:session:list\",\"icon\":\"tabler:message-chatbot\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-08 09:05:46', 93);
INSERT INTO `sys_oper_log` VALUES (1942389839943626754, '00000', '菜单管理', 1, 'org.ruoyi.system.controller.system.SysMenuController.add()', 'POST', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":null,\"parentId\":\"1942389611823820802\",\"menuName\":\"用户消息·查询\",\"orderNum\":1,\"path\":null,\"component\":\"\",\"queryParam\":null,\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"F\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"system:session:query\",\"icon\":null,\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-08 09:06:40', 96);
INSERT INTO `sys_oper_log` VALUES (1942389968616484866, '00000', '菜单管理', 1, 'org.ruoyi.system.controller.system.SysMenuController.add()', 'POST', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":null,\"parentId\":\"1942389611823820802\",\"menuName\":\"用户消息新增\",\"orderNum\":2,\"path\":null,\"component\":\"\",\"queryParam\":null,\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"F\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"system:session:add\",\"icon\":null,\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-08 09:07:11', 100);
INSERT INTO `sys_oper_log` VALUES (1942389991685156866, '00000', '菜单管理', 2, 'org.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":\"1942389839712940034\",\"parentId\":\"1942389611823820802\",\"menuName\":\"用户消息查询\",\"orderNum\":1,\"path\":\"\",\"component\":\"\",\"queryParam\":null,\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"F\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"system:session:query\",\"icon\":\"#\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-08 09:07:17', 100);
INSERT INTO `sys_oper_log` VALUES (1942390104478380033, '00000', '菜单管理', 1, 'org.ruoyi.system.controller.system.SysMenuController.add()', 'POST', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":null,\"parentId\":\"1942389611823820802\",\"menuName\":\"用户消息修改\",\"orderNum\":3,\"path\":null,\"component\":\"\",\"queryParam\":null,\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"F\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"system:session:edit\",\"icon\":null,\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-08 09:07:43', 97);
INSERT INTO `sys_oper_log` VALUES (1942390212683034626, '00000', '菜单管理', 1, 'org.ruoyi.system.controller.system.SysMenuController.add()', 'POST', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":null,\"parentId\":\"1942389611823820802\",\"menuName\":\"用户消息删除\",\"orderNum\":4,\"path\":null,\"component\":\"\",\"queryParam\":null,\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"F\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"system:session:remove\",\"icon\":null,\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-08 09:08:09', 93);
INSERT INTO `sys_oper_log` VALUES (1942390331352477698, '00000', '菜单管理', 1, 'org.ruoyi.system.controller.system.SysMenuController.add()', 'POST', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":null,\"parentId\":\"1942389611823820802\",\"menuName\":\"用户消息导出\",\"orderNum\":5,\"path\":null,\"component\":\"\",\"queryParam\":null,\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"F\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"system:session:export\",\"icon\":null,\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-08 09:08:38', 87);
INSERT INTO `sys_oper_log` VALUES (1942410164060168194, '00000', '会话管理', 5, 'org.ruoyi.chat.controller.chat.ChatSessionController.export()', 'POST', 1, 'admin', '', '/system/session/export', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"id\":null,\"userId\":null,\"model\":\"\",\"sessionTitle\":null,\"sessionContent\":null,\"remark\":null}', '', 0, '', '2025-07-08 10:27:26', 1044);
INSERT INTO `sys_oper_log` VALUES (1942414198762622977, '00000', 'OSS对象存储', 1, 'org.ruoyi.system.controller.system.SysOssController.upload()', 'POST', 1, 'admin', '', '/resource/oss/upload', '127.0.0.1', '内网IP', '', '', 1, '创建Bucket失败, 请核对配置信息:[<bucketname>-<appid> (Service: Amazon S3; Status Code: 400; Error Code: InvalidRequest; Request ID: Njg2Yzg1Y2ZfMzgxNDc2MGJfMThiY2NfODZiZDE5OA==; S3 Extended Request ID: null; Proxy: null)]', '2025-07-08 10:43:28', 869);
INSERT INTO `sys_oper_log` VALUES (1942465330683793410, '00000', '菜单管理', 2, 'org.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":\"1941340844219641857\",\"parentId\":\"1941339606765744130\",\"menuName\":\"敏感语句监控\",\"orderNum\":1,\"path\":\"chatSensitive\",\"component\":\"monitor/chatSensitive/index\",\"queryParam\":\"\",\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"C\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"monitor:chatSensitive:list\",\"icon\":\"icon-park-outline:camera-four\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-08 14:06:39', 144);
INSERT INTO `sys_oper_log` VALUES (1942465509747019777, '00000', '菜单管理', 2, 'org.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":\"1942118855231643649\",\"parentId\":\"1941339606765744130\",\"menuName\":\"用户消息监控\",\"orderNum\":2,\"path\":\"chatRealTime\",\"component\":\"monitor/chatRealTime/index\",\"queryParam\":null,\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"C\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"monitor:chatRealTime:list\",\"icon\":\"icon-park-outline:camera-one\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-08 14:07:21', 114);
INSERT INTO `sys_oper_log` VALUES (1942518587770744834, '00000', '聊天模型', 2, 'org.ruoyi.chat.controller.chat.ChatModelController.edit()', 'PUT', 1, 'admin', '', '/system/model', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"id\":\"1940354198175203330\",\"category\":\"chat\",\"modelName\":\"qwenmodel\",\"modelDescribe\":\"qwenmodel\",\"modelPrice\":0.0,\"modelType\":\"2\",\"modelShow\":\"0\",\"systemPrompt\":null,\"apiHost\":\"http://192.168.0.169:8000/v1/chat/completions\",\"apiKey\":\"EMPTY\",\"remark\":\"1231\"}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-08 17:38:16', 92);
INSERT INTO `sys_oper_log` VALUES (1942833577627148290, '00000', '提示词模板', 2, 'org.ruoyi.chat.controller.chat.PromptTemplateController.edit()', 'PUT', 1, 'admin', '', '/system/promptTemplate', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"id\":1,\"templateName\":\"你好\",\"templateContent\":\"你好，请问有什么可以帮到你！\",\"category\":\"vector\",\"remark\":\"你好\"}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-09 14:29:56', 89);
INSERT INTO `sys_oper_log` VALUES (1942843245342679041, '00000', '菜单管理', 2, 'org.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":\"1929170702299045890\",\"parentId\":\"1775500307898949634\",\"menuName\":\"提示词\",\"orderNum\":1,\"path\":\"promptTemplate\",\"component\":\"system/promptTemplate/index\",\"queryParam\":\"\",\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"C\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"system:promptTemplate:list\",\"icon\":\"fluent:prompt-16-filled\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-09 15:08:21', 102);
INSERT INTO `sys_oper_log` VALUES (1942848517423403009, '00000', '聊天模型', 2, 'org.ruoyi.chat.controller.chat.ChatModelController.edit()', 'PUT', 1, 'admin', '', '/system/model', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"id\":\"1940354198175203330\",\"category\":\"chat\",\"modelName\":\"qwenmodel\",\"modelDescribe\":\"qwenmodel\",\"modelPrice\":0.0,\"modelType\":\"2\",\"modelShow\":\"0\",\"systemPrompt\":null,\"apiHost\":\"http://192.168.0.154:8000/v1/chat/completions\",\"apiKey\":\"EMPTY\",\"remark\":\"1231\"}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-09 15:29:18', 106);
INSERT INTO `sys_oper_log` VALUES (1942850987751018497, '00000', '聊天模型', 2, 'org.ruoyi.chat.controller.chat.ChatModelController.edit()', 'PUT', 1, 'admin', '', '/system/model', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"id\":\"1940354198175203330\",\"category\":\"chat\",\"modelName\":\"qwenmodel\",\"modelDescribe\":\"qwenmodel\",\"modelPrice\":0.0,\"modelType\":\"2\",\"modelShow\":\"0\",\"systemPrompt\":null,\"apiHost\":\"http://172.18.135.227:8000/v1/chat/completions\",\"apiKey\":\"EMPTY\",\"remark\":\"1231\"}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-09 15:39:07', 99);
INSERT INTO `sys_oper_log` VALUES (1942852418239369218, '00000', '聊天模型', 2, 'org.ruoyi.chat.controller.chat.ChatModelController.edit()', 'PUT', 1, 'admin', '', '/system/model', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"id\":\"1940354198175203330\",\"category\":\"chat\",\"modelName\":\"my-adapted-qwen\",\"modelDescribe\":\"my-adapted-qwen\",\"modelPrice\":0.0,\"modelType\":\"2\",\"modelShow\":\"0\",\"systemPrompt\":null,\"apiHost\":\"http://172.18.135.227:8000/v1/chat/completions\",\"apiKey\":\"EMPTY\",\"remark\":\"1231\"}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-09 15:44:48', 88);
INSERT INTO `sys_oper_log` VALUES (1942858133125369857, '00000', '聊天模型', 2, 'org.ruoyi.chat.controller.chat.ChatModelController.edit()', 'PUT', 1, 'admin', '', '/system/model', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"id\":\"1940354198175203330\",\"category\":\"chat\",\"modelName\":\"my-adapted-qwen\",\"modelDescribe\":\"my-adapted-qwen\",\"modelPrice\":0.0,\"modelType\":\"2\",\"modelShow\":\"0\",\"systemPrompt\":null,\"apiHost\":\"http://192.168.0.154:8000/v1/chat/completions\",\"apiKey\":\"EMPTY\",\"remark\":\"1231\"}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-09 16:07:30', 83);
INSERT INTO `sys_oper_log` VALUES (1942860100400746497, '00000', '修改用户头像', 2, 'org.ruoyi.system.controller.system.SysUserController.editAvatar()', 'POST', 1, 'admin', '', '/system/user/edit/avatar', '127.0.0.1', '内网IP', '', '', 1, '创建Bucket失败, 请核对配置信息:[<bucketname>-<appid> (Service: Amazon S3; Status Code: 400; Error Code: InvalidRequest; Request ID: Njg2ZTI1MTZfMTkzMjUyMWVfMmNhYjlfODllODQ1YQ==; S3 Extended Request ID: null; Proxy: null)]', '2025-07-09 16:15:19', 788);
INSERT INTO `sys_oper_log` VALUES (1942860178083450882, '00000', '修改用户头像', 2, 'org.ruoyi.system.controller.system.SysUserController.editAvatar()', 'POST', 1, 'admin', '', '/system/user/edit/avatar', '127.0.0.1', '内网IP', '', '', 1, '创建Bucket失败, 请核对配置信息:[<bucketname>-<appid> (Service: Amazon S3; Status Code: 400; Error Code: InvalidRequest; Request ID: Njg2ZTI1MjlfOWZjYzNiMGJfMjc2YTlfODk1OWMzMw==; S3 Extended Request ID: null; Proxy: null)]', '2025-07-09 16:15:38', 235);
INSERT INTO `sys_oper_log` VALUES (1942860694976892930, '00000', '修改用户头像', 2, 'org.ruoyi.system.controller.system.SysUserController.editAvatar()', 'POST', 1, 'admin', '', '/system/user/edit/avatar', '127.0.0.1', '内网IP', '', '', 1, '创建Bucket失败, 请核对配置信息:[<bucketname>-<appid> (Service: Amazon S3; Status Code: 400; Error Code: InvalidRequest; Request ID: Njg2ZTI1YTRfNjk1ZjUwOV8yNzM2X2M1MjcwMjc=; S3 Extended Request ID: null; Proxy: null)]', '2025-07-09 16:17:41', 254);
INSERT INTO `sys_oper_log` VALUES (1942863905137790977, '00000', '菜单管理', 1, 'org.ruoyi.system.controller.system.SysMenuController.add()', 'POST', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":null,\"parentId\":1,\"menuName\":\"OSS配置\",\"orderNum\":7,\"path\":\"ossConfig\",\"component\":\"system/oss-config/index.vue\",\"queryParam\":null,\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"C\",\"visible\":\"0\",\"status\":\"0\",\"icon\":\"bi:balloon-heart\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-09 16:30:26', 127);
INSERT INTO `sys_oper_log` VALUES (1942864121614209025, '00000', '对象存储状态修改', 2, 'org.ruoyi.system.controller.system.SysOssConfigController.changeStatus()', 'PUT', 1, 'admin', '', '/resource/oss/config/changeStatus', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"ossConfigId\":4,\"configKey\":\"qcloud\",\"accessKey\":\"xx\",\"secretKey\":\"xx\",\"bucketName\":\"xxx\",\"prefix\":\"\",\"endpoint\":\"cos.ap-guangzhou.myqcloud.com\",\"domain\":\"\",\"isHttps\":\"Y\",\"status\":\"1\",\"region\":\"ap-guangzhou\",\"ext1\":\"\",\"remark\":\"\",\"accessPolicy\":\"1\"}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-09 16:31:18', 278);
INSERT INTO `sys_oper_log` VALUES (1942864140891230210, '00000', '对象存储状态修改', 2, 'org.ruoyi.system.controller.system.SysOssConfigController.changeStatus()', 'PUT', 1, 'admin', '', '/resource/oss/config/changeStatus', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"ossConfigId\":3,\"configKey\":\"aliyun\",\"accessKey\":\"ruoyi\",\"secretKey\":\"ruoyi123\",\"bucketName\":\"ruoyi\",\"prefix\":\"\",\"endpoint\":\"oss-cn-beijing.aliyuncs.com\",\"domain\":\"\",\"isHttps\":\"N\",\"status\":\"0\",\"region\":\"\",\"ext1\":\"\",\"remark\":null,\"accessPolicy\":\"1\"}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-09 16:31:23', 235);
INSERT INTO `sys_oper_log` VALUES (1942867416390995970, '00000', '对象存储配置', 2, 'org.ruoyi.system.controller.system.SysOssConfigController.edit()', 'PUT', 1, 'admin', '', '/resource/oss/config', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"ossConfigId\":3,\"configKey\":\"aliyun\",\"accessKey\":\"LTAI5tLkDnZ9Mk5R1rFzfdkD\",\"secretKey\":\"jzPQic1I5uqmLM6VMkj1lpxOizaa8N\",\"bucketName\":\"digital-human-288\",\"prefix\":\"ai\",\"endpoint\":\"oss-cn-beijing.aliyuncs.com\",\"domain\":\"\",\"isHttps\":\"N\",\"status\":null,\"region\":\"baei\",\"ext1\":null,\"remark\":null,\"accessPolicy\":\"0\"}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-09 16:44:23', 132);
INSERT INTO `sys_oper_log` VALUES (1942868825761075202, '00000', 'OSS对象存储', 3, 'org.ruoyi.system.controller.system.SysOssController.remove()', 'DELETE', 1, 'admin', '', '/resource/oss/1925801916342902786', '127.0.0.1', '内网IP', '{}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-09 16:49:59', 151);
INSERT INTO `sys_oper_log` VALUES (1942868899064926209, '00000', 'OSS对象存储', 1, 'org.ruoyi.system.controller.system.SysOssController.upload()', 'POST', 1, 'admin', '', '/resource/oss/upload', '127.0.0.1', '内网IP', '', '{\"code\":200,\"msg\":\"操作成功\",\"data\":{\"url\":\"http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/07/09/618b8421fb244dc7a873193af6b9636a.jpg?X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Date=20250709T085016Z&X-Amz-SignedHeaders=host&X-Amz-Expires=119&X-Amz-Credential=LTAI5tLkDnZ9Mk5R1rFzfdkD%2F20250709%2Fbaei%2Fs3%2Faws4_request&X-Amz-Signature=1d049c47fe33a5b1ff3829481f1dc2558803e61eef9b0d0ffb80acbe43a5bca4\",\"fileName\":\"login_img.jpg\",\"ossId\":\"1942868898733576193\"}}', 0, '', '2025-07-09 16:50:17', 451);
INSERT INTO `sys_oper_log` VALUES (1942869186173423618, '00000', '修改用户头像', 2, 'org.ruoyi.system.controller.system.SysUserController.editAvatar()', 'POST', 1, 'admin', '', '/system/user/edit/avatar', '127.0.0.1', '内网IP', '', '', 1, '\r\n### Error updating database.  Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'avatar\' at row 1\r\n### The error may exist in org/ruoyi/system/mapper/SysUserMapper.java (best guess)\r\n### The error may involve org.ruoyi.system.mapper.SysUserMapper.update-Inline\r\n### The error occurred while setting parameters\r\n### SQL: UPDATE sys_user  SET avatar=?   WHERE del_flag=\'0\'     AND (user_id = ?)\r\n### Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'avatar\' at row 1\n; Data truncation: Data too long for column \'avatar\' at row 1', '2025-07-09 16:51:25', 555);
INSERT INTO `sys_oper_log` VALUES (1942869591657762818, '00000', '修改用户头像', 2, 'org.ruoyi.system.controller.system.SysUserController.editAvatar()', 'POST', 1, 'admin', '', '/system/user/edit/avatar', '127.0.0.1', '内网IP', '', '{\"code\":200,\"msg\":\"http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/07/09/633ec10498f64dcc928afab014ff5625.png?X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Date=20250709T085302Z&X-Amz-SignedHeaders=host&X-Amz-Expires=120&X-Amz-Credential=LTAI5tLkDnZ9Mk5R1rFzfdkD%2F20250709%2Fbaei%2Fs3%2Faws4_request&X-Amz-Signature=196e942741b334c435cadeabc9579f6b641cb73ae02194de9bc311e2177df8f1\",\"data\":null}', 0, '', '2025-07-09 16:53:02', 356);
INSERT INTO `sys_oper_log` VALUES (1942870349048438786, '00000', '聊天模型', 2, 'org.ruoyi.chat.controller.chat.ChatModelController.edit()', 'PUT', 1, 'admin', '', '/system/model', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"id\":\"1940354198175203330\",\"category\":\"chat\",\"modelName\":\"xiaoyuanLLM\",\"modelDescribe\":\"xiaoyuanLLM\",\"modelPrice\":0.0,\"modelType\":\"2\",\"modelShow\":\"0\",\"systemPrompt\":null,\"apiHost\":\"http://192.168.0.154:8000/v1/chat/completions\",\"apiKey\":\"EMPTY\",\"remark\":\"1231\"}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-09 16:56:03', 105);
INSERT INTO `sys_oper_log` VALUES (1942886807337918465, '00000', '菜单管理', 2, 'org.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":\"1942863904814829570\",\"parentId\":1,\"menuName\":\"OSS配置\",\"orderNum\":7,\"path\":\"ossConfig\",\"component\":\"system/oss-config/index.vue\",\"queryParam\":null,\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"C\",\"visible\":\"0\",\"status\":\"0\",\"icon\":\"solar:cloud-file-linear\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-09 18:01:27', 236);
INSERT INTO `sys_oper_log` VALUES (1942887242832502786, '00000', '知识库', 1, 'org.ruoyi.chat.controller.knowledge.KnowledgeController.save()', 'POST', 1, 'admin', '', '/knowledge/save', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"id\":null,\"kid\":null,\"uid\":null,\"kname\":\"yy\",\"share\":1,\"description\":\"\",\"knowledgeSeparator\":\"-\",\"questionSeparator\":\"\",\"overlapChar\":30,\"retrieveLimit\":5,\"textBlockSize\":300,\"vectorModelName\":\"weaviate\",\"embeddingModelName\":\"baai/bge-m3\",\"systemPrompt\":null,\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-09 18:03:10', 555);
INSERT INTO `sys_oper_log` VALUES (1943546361918722050, '00000', '修改用户头像', 2, 'org.ruoyi.system.controller.system.SysUserController.editAvatar()', 'POST', 1, 'admin', '', '/system/user/edit/avatar', '127.0.0.1', '内网IP', '', '{\"code\":200,\"msg\":\"http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/07/11/44018c14bc7141e78e0e33a4cfb7edeb.png?X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Date=20250711T054216Z&X-Amz-SignedHeaders=host&X-Amz-Expires=120&X-Amz-Credential=LTAI5tLkDnZ9Mk5R1rFzfdkD%2F20250711%2Fbaei%2Fs3%2Faws4_request&X-Amz-Signature=2d393e470216c3ca57d4802989b5f47d255cb803d12189238cb097c368fd4faa\",\"data\":null}', 0, '', '2025-07-11 13:42:17', 997);
INSERT INTO `sys_oper_log` VALUES (1943560369090994177, '00000', '修改用户头像', 2, 'org.ruoyi.system.controller.system.SysUserController.editAvatar()', 'POST', 1, 'admin', '', '/system/user/edit/avatar', '112.229.11.135', '中国|山东省|济南市|联通', '', '{\"code\":200,\"msg\":\"http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/07/11/951c9f764c0d40889bedc345b3e77b38.png?X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Date=20250711T063756Z&X-Amz-SignedHeaders=host&X-Amz-Expires=119&X-Amz-Credential=LTAI5tLkDnZ9Mk5R1rFzfdkD%2F20250711%2Fbaei%2Fs3%2Faws4_request&X-Amz-Signature=de4fe51f7eb3cb0b389ebee13d4b3ecb46e1764a53275b5a3593e2e97d8abe68\",\"data\":null}', 0, '', '2025-07-11 14:37:56', 1631);
INSERT INTO `sys_oper_log` VALUES (1943579068942393346, '00000', '修改用户头像', 2, 'org.ruoyi.system.controller.system.SysUserController.editAvatar()', 'POST', 1, 'admin', '', '/system/user/edit/avatar', '112.229.11.135', '中国|山东省|济南市|联通', '', '{\"code\":200,\"msg\":\"http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/07/11/5bfea7d2c1314c2fad469683ea76eeeb.png?X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Date=20250711T075214Z&X-Amz-SignedHeaders=host&X-Amz-Expires=120&X-Amz-Credential=LTAI5tLkDnZ9Mk5R1rFzfdkD%2F20250711%2Fbaei%2Fs3%2Faws4_request&X-Amz-Signature=112c4a46b637b3c23454a03dab70ab3dbf888f2a57afa1ea32e1d305b6af600a\",\"data\":null}', 0, '', '2025-07-11 15:52:15', 157);
INSERT INTO `sys_oper_log` VALUES (1943586042681630722, '00000', '修改用户头像', 2, 'org.ruoyi.system.controller.system.SysUserController.editAvatar()', 'POST', 1, 'admin', '', '/system/user/edit/avatar', '49.232.166.203', '中国|北京|北京市|电信', '', '{\"code\":200,\"msg\":\"http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/07/11/490545b7ad704a098c77045be46da614.png?X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Date=20250711T081957Z&X-Amz-SignedHeaders=host&X-Amz-Expires=120&X-Amz-Credential=LTAI5tLkDnZ9Mk5R1rFzfdkD%2F20250711%2Fbaei%2Fs3%2Faws4_request&X-Amz-Signature=777ff147922a5eaf8bf6f7df22827d0595650784c22873508285af0b5537f91a\",\"data\":null}', 0, '', '2025-07-11 16:19:57', 147);
INSERT INTO `sys_oper_log` VALUES (1943593753691430914, '00000', '聊天模型', 2, 'org.ruoyi.chat.controller.chat.ChatModelController.edit()', 'PUT', 1, 'admin', '', '/system/model', '49.232.166.203', '中国|北京|北京市|电信', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"id\":\"1940354198175203330\",\"category\":\"chat\",\"modelName\":\"xiaoyuanLLM\",\"modelDescribe\":\"xiaoyuanLLM\",\"modelPrice\":0.0,\"modelType\":\"2\",\"modelShow\":\"0\",\"systemPrompt\":null,\"apiHost\":\"http://192.168.0.154:8000/v1/chat/completions\",\"apiKey\":\"EMPTY\",\"remark\":\"1231\"}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-11 16:50:36', 31);
INSERT INTO `sys_oper_log` VALUES (1943595972985262082, '00000', '修改用户头像', 2, 'org.ruoyi.system.controller.system.SysUserController.editAvatar()', 'POST', 1, 'admin', '', '/system/user/edit/avatar', '127.0.0.1', '内网IP', '', '{\"code\":200,\"msg\":\"http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/07/11/80ab8a9e0a0949419bf7159c4be11d39.png?X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Date=20250711T085924Z&X-Amz-SignedHeaders=host&X-Amz-Expires=120&X-Amz-Credential=LTAI5tLkDnZ9Mk5R1rFzfdkD%2F20250711%2Fbaei%2Fs3%2Faws4_request&X-Amz-Signature=3c2d54ad47b8cde20597d7535bab7e37021a2e299b418aae5a45b266b457bfc3\",\"data\":null}', 0, '', '2025-07-11 16:59:25', 943);
INSERT INTO `sys_oper_log` VALUES (1943597148258603009, '00000', '聊天模型', 2, 'org.ruoyi.chat.controller.chat.ChatModelController.edit()', 'PUT', 1, 'admin', '', '/system/model', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"id\":\"1940354198175203330\",\"category\":\"chat\",\"modelName\":\"qwenmodel\",\"modelDescribe\":\"qwenmodel\",\"modelPrice\":0.0,\"modelType\":\"2\",\"modelShow\":\"0\",\"systemPrompt\":null,\"apiHost\":\"http://192.168.0.169:8000/v1/chat/completions\",\"apiKey\":\"EMPTY\",\"remark\":\"1231\"}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-11 17:04:05', 91);
INSERT INTO `sys_oper_log` VALUES (1943605169416212481, '00000', '新增或者修改配置信息', 2, 'org.ruoyi.chat.controller.chat.ChatConfigController.saveOrUpdate()', 'POST', 1, 'admin', '', '/chat/config/saveOrUpdate', '127.0.0.1', '内网IP', '[{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"id\":\"1779513580331835394\",\"category\":\"mail\",\"configName\":\"host\",\"configValue\":\"smtp.163.com\",\"configDict\":\"主机地址\",\"remark\":null,\"updateIp\":null},{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"id\":\"1779513580658991106\",\"category\":\"mail\",\"configName\":\"port\",\"configValue\":\"465\",\"configDict\":\"主机端口\",\"remark\":null,\"updateIp\":null},{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"id\":\"1779513580919037953\",\"category\":\"mail\",\"configName\":\"from\",\"configValue\":\"yykj_reg@163.com\",\"configDict\":\"发送方\",\"remark\":null,\"updateIp\":null},{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"id\":\"1779513581107781634\",\"category\":\"mail\",\"configName\":\"user\",\"configValue\":\"元岳科技\",\"configDict\":\"用户名\",\"remark\":null,\"updateIp\":null},{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"id\":\"1779513581309108225\",\"category\":\"mail\",\"configName\":\"pass\",\"configValue\":\"TUiLgtdSMyQzXkPq\",\"configDict\":\"授权码\",\"remark\":null,\"updateIp\":null},{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"id\":\"1813506141979254785\",\"category\":\"mail\",\"configName\":\"mailTitle\",\"configValue\":\"【小元】验证码\",\"configDict\":\"邮箱标题\",\"remark\":null,\"updateIp\":null},{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"id\":\"1811317732300914689\",\"category\":\"mail\",\"configName\":\"mailModel\",\"configValue\":\"<p>您此次的验证码为：{code}，有效期为30分钟，请尽快填写!</p><p><br></p>\",\"configDict\":\"邮箱模板\",\"remark\":null,\"updateIp\":null}]', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-11 17:35:57', 455);
INSERT INTO `sys_oper_log` VALUES (1943605786935201794, '00000', '新增或者修改配置信息', 2, 'org.ruoyi.chat.controller.chat.ChatConfigController.saveOrUpdate()', 'POST', 1, 'admin', '', '/chat/config/saveOrUpdate', '127.0.0.1', '内网IP', '[{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"id\":\"1779513580331835394\",\"category\":\"mail\",\"configName\":\"host\",\"configValue\":\"pop.163.com\",\"configDict\":\"主机地址\",\"remark\":null,\"updateIp\":null},{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"id\":\"1779513580658991106\",\"category\":\"mail\",\"configName\":\"port\",\"configValue\":\"465\",\"configDict\":\"主机端口\",\"remark\":null,\"updateIp\":null},{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"id\":\"1779513580919037953\",\"category\":\"mail\",\"configName\":\"from\",\"configValue\":\"yykj_reg@163.com\",\"configDict\":\"发送方\",\"remark\":null,\"updateIp\":null},{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"id\":\"1779513581107781634\",\"category\":\"mail\",\"configName\":\"user\",\"configValue\":\"元岳科技\",\"configDict\":\"用户名\",\"remark\":null,\"updateIp\":null},{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"id\":\"1779513581309108225\",\"category\":\"mail\",\"configName\":\"pass\",\"configValue\":\"TUiLgtdSMyQzXkPq\",\"configDict\":\"授权码\",\"remark\":null,\"updateIp\":null},{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"id\":\"1813506141979254785\",\"category\":\"mail\",\"configName\":\"mailTitle\",\"configValue\":\"【小元】验证码\",\"configDict\":\"邮箱标题\",\"remark\":null,\"updateIp\":null},{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"id\":\"1811317732300914689\",\"category\":\"mail\",\"configName\":\"mailModel\",\"configValue\":\"<p>您此次的验证码为：{code}，有效期为30分钟，请尽快填写!</p><p><br></p>\",\"configDict\":\"邮箱模板\",\"remark\":null,\"updateIp\":null}]', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-11 17:38:25', 424);
INSERT INTO `sys_oper_log` VALUES (1943605819881459714, '00000', '新增或者修改配置信息', 2, 'org.ruoyi.chat.controller.chat.ChatConfigController.saveOrUpdate()', 'POST', 1, 'admin', '', '/chat/config/saveOrUpdate', '127.0.0.1', '内网IP', '[{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"id\":\"1779513580331835394\",\"category\":\"mail\",\"configName\":\"host\",\"configValue\":\"pop.163.com\",\"configDict\":\"主机地址\",\"remark\":null,\"updateIp\":null},{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"id\":\"1779513580658991106\",\"category\":\"mail\",\"configName\":\"port\",\"configValue\":\"465\",\"configDict\":\"主机端口\",\"remark\":null,\"updateIp\":null},{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"id\":\"1779513580919037953\",\"category\":\"mail\",\"configName\":\"from\",\"configValue\":\"yykj_reg@163.com\",\"configDict\":\"发送方\",\"remark\":null,\"updateIp\":null},{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"id\":\"1779513581107781634\",\"category\":\"mail\",\"configName\":\"user\",\"configValue\":\"元岳科技\",\"configDict\":\"用户名\",\"remark\":null,\"updateIp\":null},{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"id\":\"1779513581309108225\",\"category\":\"mail\",\"configName\":\"pass\",\"configValue\":\"TUiLgtdSMyQzXkPq\",\"configDict\":\"授权码\",\"remark\":null,\"updateIp\":null},{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"id\":\"1813506141979254785\",\"category\":\"mail\",\"configName\":\"mailTitle\",\"configValue\":\"【小元】验证码\",\"configDict\":\"邮箱标题\",\"remark\":null,\"updateIp\":null},{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"id\":\"1811317732300914689\",\"category\":\"mail\",\"configName\":\"mailModel\",\"configValue\":\"<p>您此次的验证码为：{code}，有效期为30分钟，请尽快填写!</p><p><br></p>\",\"configDict\":\"邮箱模板\",\"remark\":null,\"updateIp\":null}]', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-11 17:38:33', 475);
INSERT INTO `sys_oper_log` VALUES (1943606389761544194, '00000', '新增或者修改配置信息', 2, 'org.ruoyi.chat.controller.chat.ChatConfigController.saveOrUpdate()', 'POST', 1, 'admin', '', '/chat/config/saveOrUpdate', '127.0.0.1', '内网IP', '[{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"id\":\"1779513580331835394\",\"category\":\"mail\",\"configName\":\"host\",\"configValue\":\"smtp.163.com\",\"configDict\":\"主机地址\",\"remark\":null,\"updateIp\":null},{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"id\":\"1779513580658991106\",\"category\":\"mail\",\"configName\":\"port\",\"configValue\":\"465\",\"configDict\":\"主机端口\",\"remark\":null,\"updateIp\":null},{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"id\":\"1779513580919037953\",\"category\":\"mail\",\"configName\":\"from\",\"configValue\":\"yykj_reg@163.com\",\"configDict\":\"发送方\",\"remark\":null,\"updateIp\":null},{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"id\":\"1779513581107781634\",\"category\":\"mail\",\"configName\":\"user\",\"configValue\":\"元岳科技\",\"configDict\":\"用户名\",\"remark\":null,\"updateIp\":null},{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"id\":\"1779513581309108225\",\"category\":\"mail\",\"configName\":\"pass\",\"configValue\":\"TUiLgtdSMyQzXkPq\",\"configDict\":\"授权码\",\"remark\":null,\"updateIp\":null},{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"id\":\"1813506141979254785\",\"category\":\"mail\",\"configName\":\"mailTitle\",\"configValue\":\"【小元】验证码\",\"configDict\":\"邮箱标题\",\"remark\":null,\"updateIp\":null},{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"id\":\"1811317732300914689\",\"category\":\"mail\",\"configName\":\"mailModel\",\"configValue\":\"<p>您此次的验证码为：{code}，有效期为30分钟，请尽快填写!</p><p><br></p>\",\"configDict\":\"邮箱模板\",\"remark\":null,\"updateIp\":null}]', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-11 17:40:48', 454);
INSERT INTO `sys_oper_log` VALUES (1943607498597109762, '00000', '新增或者修改配置信息', 2, 'org.ruoyi.chat.controller.chat.ChatConfigController.saveOrUpdate()', 'POST', 1, 'admin', '', '/chat/config/saveOrUpdate', '127.0.0.1', '内网IP', '[{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"id\":\"1779513580331835394\",\"category\":\"mail\",\"configName\":\"host\",\"configValue\":\"smtp.163.com\",\"configDict\":\"主机地址\",\"remark\":null,\"updateIp\":null},{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"id\":\"1779513580658991106\",\"category\":\"mail\",\"configName\":\"port\",\"configValue\":\"465\",\"configDict\":\"主机端口\",\"remark\":null,\"updateIp\":null},{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"id\":\"1779513580919037953\",\"category\":\"mail\",\"configName\":\"from\",\"configValue\":\"yykj_reg@163.com\",\"configDict\":\"发送方\",\"remark\":null,\"updateIp\":null},{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"id\":\"1779513581107781634\",\"category\":\"mail\",\"configName\":\"user\",\"configValue\":\"yykj_reg@163.com\",\"configDict\":\"用户名\",\"remark\":null,\"updateIp\":null},{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"id\":\"1779513581309108225\",\"category\":\"mail\",\"configName\":\"pass\",\"configValue\":\"TUiLgtdSMyQzXkPq\",\"configDict\":\"授权码\",\"remark\":null,\"updateIp\":null},{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"id\":\"1813506141979254785\",\"category\":\"mail\",\"configName\":\"mailTitle\",\"configValue\":\"【小元】验证码\",\"configDict\":\"邮箱标题\",\"remark\":null,\"updateIp\":null},{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"id\":\"1811317732300914689\",\"category\":\"mail\",\"configName\":\"mailModel\",\"configValue\":\"<p>您此次的验证码为：{code}，有效期为30分钟，请尽快填写!</p><p><br></p>\",\"configDict\":\"邮箱模板\",\"remark\":null,\"updateIp\":null}]', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-11 17:45:13', 594);
INSERT INTO `sys_oper_log` VALUES (1943615380286218242, '00000', '聊天模型', 2, 'org.ruoyi.chat.controller.chat.ChatModelController.edit()', 'PUT', 1, 'admin', '', '/system/model', '49.232.166.203', '中国|北京|北京市|电信', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"id\":\"1940354198175203330\",\"category\":\"chat\",\"modelName\":\"qwenmodel\",\"modelDescribe\":\"qwenmodel\",\"modelPrice\":0.0,\"modelType\":\"2\",\"modelShow\":\"0\",\"systemPrompt\":null,\"apiHost\":\"http://152.136.13.45:8000/v1/chat/completions\",\"apiKey\":\"EMPTY\",\"remark\":\"1231\"}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-11 18:16:32', 18);
INSERT INTO `sys_oper_log` VALUES (1945302209981452289, '00000', '聊天模型', 2, 'org.ruoyi.chat.controller.chat.ChatModelController.edit()', 'PUT', 1, 'admin', '', '/system/model', '49.232.166.203', '中国|北京|北京市|电信', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"id\":\"1940354198175203330\",\"category\":\"chat\",\"modelName\":\"qwenmodel\",\"modelDescribe\":\"qwenmodel\",\"modelPrice\":0.0,\"modelType\":\"2\",\"modelShow\":\"0\",\"systemPrompt\":null,\"apiHost\":\"http://192.168.0.169:8000/v1/chat/completions\",\"apiKey\":\"EMPTY\",\"remark\":\"1231\"}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-16 09:59:23', 38);
INSERT INTO `sys_oper_log` VALUES (1945330758872338434, '00000', '聊天模型', 2, 'org.ruoyi.chat.controller.chat.ChatModelController.edit()', 'PUT', 1, 'admin', '', '/system/model', '49.232.166.203', '中国|北京|北京市|电信', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"id\":\"1940354198175203330\",\"category\":\"chat\",\"modelName\":\"qwenmodel\",\"modelDescribe\":\"qwenmodel\",\"modelPrice\":0.0,\"modelType\":\"2\",\"modelShow\":\"0\",\"systemPrompt\":null,\"apiHost\":\"http://152.136.13.45:8000/v1/chat/completions\",\"apiKey\":\"EMPTY\",\"remark\":\"1231\"}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-16 11:52:50', 17);
INSERT INTO `sys_oper_log` VALUES (1945331072262344705, '00000', '聊天模型', 2, 'org.ruoyi.chat.controller.chat.ChatModelController.edit()', 'PUT', 1, 'admin', '', '/system/model', '49.232.166.203', '中国|北京|北京市|电信', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"id\":\"1940354198175203330\",\"category\":\"chat\",\"modelName\":\"qwenmodel\",\"modelDescribe\":\"qwenmodel\",\"modelPrice\":0.0,\"modelType\":\"2\",\"modelShow\":\"0\",\"systemPrompt\":null,\"apiHost\":\"http://152.136.13.45:8000/v1/chat/completions\",\"apiKey\":\"EMPTY\",\"remark\":\"1231\"}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-07-16 11:54:05', 17);
INSERT INTO `sys_oper_log` VALUES (1952538330099568642, '00000', 'OSS对象存储', 1, 'org.ruoyi.system.controller.system.SysOssController.upload()', 'POST', 1, 'admin', '', '/resource/oss/upload', '127.0.0.1', '内网IP', '', '{\"code\":200,\"msg\":\"操作成功\",\"data\":{\"url\":\"http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/08/05/9f88cb71e2574eafb919da1e6d40a437.png?X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Date=20250805T011308Z&X-Amz-SignedHeaders=host&X-Amz-Expires=120&X-Amz-Credential=LTAI5tLkDnZ9Mk5R1rFzfdkD%2F20250805%2Fbaei%2Fs3%2Faws4_request&X-Amz-Signature=c48b916904da2ab5561d0c8c60166f52d343d83b42af11bc66d6117c1cea73a3\",\"fileName\":\"image.png\",\"ossId\":\"1952538327431991298\"}}', 0, '', '2025-08-05 09:13:09', 1623);
INSERT INTO `sys_oper_log` VALUES (1952538384965259266, '00000', 'OSS对象存储', 1, 'org.ruoyi.system.controller.system.SysOssController.upload()', 'POST', 1, 'admin', '', '/resource/oss/upload', '127.0.0.1', '内网IP', '', '{\"code\":200,\"msg\":\"操作成功\",\"data\":{\"url\":\"http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/08/05/f8b5b3d3f7904f43a0985f9787fc2faa.png?X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Date=20250805T011322Z&X-Amz-SignedHeaders=host&X-Amz-Expires=120&X-Amz-Credential=LTAI5tLkDnZ9Mk5R1rFzfdkD%2F20250805%2Fbaei%2Fs3%2Faws4_request&X-Amz-Signature=7de2b7c18e80dcdb6f406cbd0931a38843b28fef8fb5a9bcb69731665025bfa7\",\"fileName\":\"image.png\",\"ossId\":\"1952538384633909250\"}}', 0, '', '2025-08-05 09:13:22', 135);
INSERT INTO `sys_oper_log` VALUES (1952540954467192833, '00000', 'OSS对象存储', 1, 'org.ruoyi.system.controller.system.SysOssController.upload()', 'POST', 1, 'admin', '', '/resource/oss/upload', '127.0.0.1', '内网IP', '', '{\"code\":200,\"msg\":\"操作成功\",\"data\":{\"url\":\"http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/08/05/d9bd44125b2b46b981b12c960f1629bb.png?X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Date=20250805T012334Z&X-Amz-SignedHeaders=host&X-Amz-Expires=120&X-Amz-Credential=LTAI5tLkDnZ9Mk5R1rFzfdkD%2F20250805%2Fbaei%2Fs3%2Faws4_request&X-Amz-Signature=72e0436423880306b6c2bfbfad0c68c4385cc0c885fbff8017daf7193be5e378\",\"fileName\":\"image.png\",\"ossId\":\"1952540954177785857\"}}', 0, '', '2025-08-05 09:23:35', 229);
INSERT INTO `sys_oper_log` VALUES (1952541051548553217, '00000', 'OSS对象存储', 1, 'org.ruoyi.system.controller.system.SysOssController.upload()', 'POST', 1, 'admin', '', '/resource/oss/upload', '127.0.0.1', '内网IP', '', '{\"code\":200,\"msg\":\"操作成功\",\"data\":{\"url\":\"http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/08/05/148945ecc01a44fc8e16f454b02eb095.png?X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Date=20250805T012357Z&X-Amz-SignedHeaders=host&X-Amz-Expires=120&X-Amz-Credential=LTAI5tLkDnZ9Mk5R1rFzfdkD%2F20250805%2Fbaei%2Fs3%2Faws4_request&X-Amz-Signature=4c171b0ea3890c6053f4c63a7007e35d53082c9c713c26b48280d9cf57169893\",\"fileName\":\"image.png\",\"ossId\":\"1952541051129122818\"}}', 0, '', '2025-08-05 09:23:58', 180);
INSERT INTO `sys_oper_log` VALUES (1952541180955414530, '00000', 'OSS对象存储', 1, 'org.ruoyi.system.controller.system.SysOssController.upload()', 'POST', 1, 'admin', '', '/resource/oss/upload', '127.0.0.1', '内网IP', '', '{\"code\":200,\"msg\":\"操作成功\",\"data\":{\"url\":\"http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/08/05/e866b9d8bb1048589f73731003a819df.png?X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Date=20250805T012428Z&X-Amz-SignedHeaders=host&X-Amz-Expires=120&X-Amz-Credential=LTAI5tLkDnZ9Mk5R1rFzfdkD%2F20250805%2Fbaei%2Fs3%2Faws4_request&X-Amz-Signature=01e3abfb382ba5bd4e7e4b161773d13d95255a5ccc052e01936bc0060ccb5bc0\",\"fileName\":\"image.png\",\"ossId\":\"1952541180603092994\"}}', 0, '', '2025-08-05 09:24:29', 134);
INSERT INTO `sys_oper_log` VALUES (1952541195702587393, '00000', 'OSS对象存储', 1, 'org.ruoyi.system.controller.system.SysOssController.upload()', 'POST', 1, 'admin', '', '/resource/oss/upload', '127.0.0.1', '内网IP', '', '{\"code\":200,\"msg\":\"操作成功\",\"data\":{\"url\":\"http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/08/05/edbe04ca11354cbbb2b86890af5532f1.png?X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Date=20250805T012432Z&X-Amz-SignedHeaders=host&X-Amz-Expires=120&X-Amz-Credential=LTAI5tLkDnZ9Mk5R1rFzfdkD%2F20250805%2Fbaei%2Fs3%2Faws4_request&X-Amz-Signature=a8d2bbac10d3eff1c957f6990efcd774c4c64b9b550fb64bc5a220ce0f293aa1\",\"fileName\":\"image.png\",\"ossId\":\"1952541195325100033\"}}', 0, '', '2025-08-05 09:24:32', 119);
INSERT INTO `sys_oper_log` VALUES (1952541633663422465, '00000', 'OSS对象存储', 1, 'org.ruoyi.system.controller.system.SysOssController.upload()', 'POST', 1, 'admin', '', '/resource/oss/upload', '127.0.0.1', '内网IP', '', '{\"code\":200,\"msg\":\"操作成功\",\"data\":{\"url\":\"http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/08/05/122cbb821a5e4cf08f663ba5346376e9.png?X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Date=20250805T012616Z&X-Amz-SignedHeaders=host&X-Amz-Expires=120&X-Amz-Credential=LTAI5tLkDnZ9Mk5R1rFzfdkD%2F20250805%2Fbaei%2Fs3%2Faws4_request&X-Amz-Signature=0ac38dacfb3f9dc35c9c8757897e4a4f7bf654ad9dac9f52eb414224af2b94ba\",\"fileName\":\"image.png\",\"ossId\":\"1952541633348849665\"}}', 0, '', '2025-08-05 09:26:17', 176);
INSERT INTO `sys_oper_log` VALUES (1952541641980727297, '00000', 'OSS对象存储', 1, 'org.ruoyi.system.controller.system.SysOssController.upload()', 'POST', 1, 'admin', '', '/resource/oss/upload', '127.0.0.1', '内网IP', '', '{\"code\":200,\"msg\":\"操作成功\",\"data\":{\"url\":\"http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/08/05/b76c623a87f54dc4bf8438b3a36b852a.png?X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Date=20250805T012618Z&X-Amz-SignedHeaders=host&X-Amz-Expires=120&X-Amz-Credential=LTAI5tLkDnZ9Mk5R1rFzfdkD%2F20250805%2Fbaei%2Fs3%2Faws4_request&X-Amz-Signature=2804fe46d4cca1967e77e2ce099b6606b8a5336f6081a4809f94582a4fa766a5\",\"fileName\":\"image.png\",\"ossId\":\"1952541641594851329\"}}', 0, '', '2025-08-05 09:26:19', 156);
INSERT INTO `sys_oper_log` VALUES (1952541709634850818, '00000', 'OSS对象存储', 1, 'org.ruoyi.system.controller.system.SysOssController.upload()', 'POST', 1, 'admin', '', '/resource/oss/upload', '127.0.0.1', '内网IP', '', '{\"code\":200,\"msg\":\"操作成功\",\"data\":{\"url\":\"http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/08/05/3bdc610798864c5392cedff8fa0f78d1.png?X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Date=20250805T012634Z&X-Amz-SignedHeaders=host&X-Amz-Expires=119&X-Amz-Credential=LTAI5tLkDnZ9Mk5R1rFzfdkD%2F20250805%2Fbaei%2Fs3%2Faws4_request&X-Amz-Signature=18f51db2177d7cfc8fecd06497c72d09b7cfe811c9379b7a2985e5a88bb85523\",\"fileName\":\"image.png\",\"ossId\":\"1952541709337055233\"}}', 0, '', '2025-08-05 09:26:35', 121);
INSERT INTO `sys_oper_log` VALUES (1952541818057609218, '00000', 'OSS对象存储', 1, 'org.ruoyi.system.controller.system.SysOssController.upload()', 'POST', 1, 'admin', '', '/resource/oss/upload', '127.0.0.1', '内网IP', '', '{\"code\":200,\"msg\":\"操作成功\",\"data\":{\"url\":\"http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/08/05/31aa990fbedb48db9989ee5fb7bffa5f.png?X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Date=20250805T012700Z&X-Amz-SignedHeaders=host&X-Amz-Expires=120&X-Amz-Credential=LTAI5tLkDnZ9Mk5R1rFzfdkD%2F20250805%2Fbaei%2Fs3%2Faws4_request&X-Amz-Signature=0c90c76069e676f04a3859455c2edc935ba2dbb57eb7f5af3dba2e52caafb11e\",\"fileName\":\"image.png\",\"ossId\":\"1952541817717870593\"}}', 0, '', '2025-08-05 09:27:01', 141);
INSERT INTO `sys_oper_log` VALUES (1952541826450411522, '00000', 'OSS对象存储', 1, 'org.ruoyi.system.controller.system.SysOssController.upload()', 'POST', 1, 'admin', '', '/resource/oss/upload', '127.0.0.1', '内网IP', '', '{\"code\":200,\"msg\":\"操作成功\",\"data\":{\"url\":\"http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/08/05/b229ff6b6af64a6ea0419e95e7824293.png?X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Date=20250805T012702Z&X-Amz-SignedHeaders=host&X-Amz-Expires=120&X-Amz-Credential=LTAI5tLkDnZ9Mk5R1rFzfdkD%2F20250805%2Fbaei%2Fs3%2Faws4_request&X-Amz-Signature=1ab1954755a3d63b1445c1d85665da54da505d698ae4ba9d0d95a72be44b6bca\",\"fileName\":\"image.png\",\"ossId\":\"1952541826089701377\"}}', 0, '', '2025-08-05 09:27:03', 135);
INSERT INTO `sys_oper_log` VALUES (1952541893110484993, '00000', 'OSS对象存储', 1, 'org.ruoyi.system.controller.system.SysOssController.upload()', 'POST', 1, 'admin', '', '/resource/oss/upload', '127.0.0.1', '内网IP', '', '{\"code\":200,\"msg\":\"操作成功\",\"data\":{\"url\":\"http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/08/05/f5253d7e2e1b4c2ebcea3310f3372da9.png?X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Date=20250805T012718Z&X-Amz-SignedHeaders=host&X-Amz-Expires=120&X-Amz-Credential=LTAI5tLkDnZ9Mk5R1rFzfdkD%2F20250805%2Fbaei%2Fs3%2Faws4_request&X-Amz-Signature=5c8b2ff091a99931ce0474251b6923ac8f236ce2049b6f6ebac8f882d01769fa\",\"fileName\":\"image.png\",\"ossId\":\"1952541892854632449\"}}', 0, '', '2025-08-05 09:27:18', 118);
INSERT INTO `sys_oper_log` VALUES (1952541988547678210, '00000', 'OSS对象存储', 1, 'org.ruoyi.system.controller.system.SysOssController.upload()', 'POST', 1, 'admin', '', '/resource/oss/upload', '127.0.0.1', '内网IP', '', '{\"code\":200,\"msg\":\"操作成功\",\"data\":{\"url\":\"http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/08/05/3bb0b7b44220415990a486168d70536b.png?X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Date=20250805T012741Z&X-Amz-SignedHeaders=host&X-Amz-Expires=120&X-Amz-Credential=LTAI5tLkDnZ9Mk5R1rFzfdkD%2F20250805%2Fbaei%2Fs3%2Faws4_request&X-Amz-Signature=501c67260080a164f44c8c01da77503f2eb512dbce728f53acb6497b614db523\",\"fileName\":\"image.png\",\"ossId\":\"1952541988228911106\"}}', 0, '', '2025-08-05 09:27:41', 118);
INSERT INTO `sys_oper_log` VALUES (1952542100309102594, '00000', 'OSS对象存储', 1, 'org.ruoyi.system.controller.system.SysOssController.upload()', 'POST', 1, 'admin', '', '/resource/oss/upload', '127.0.0.1', '内网IP', '', '{\"code\":200,\"msg\":\"操作成功\",\"data\":{\"url\":\"http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/08/05/72bcb00a817d4a8ab7ef6148f6b69e1d.png?X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Date=20250805T012807Z&X-Amz-SignedHeaders=host&X-Amz-Expires=120&X-Amz-Credential=LTAI5tLkDnZ9Mk5R1rFzfdkD%2F20250805%2Fbaei%2Fs3%2Faws4_request&X-Amz-Signature=ed81a2d4f1292ac939399189a24696758c6cae3269a2563c28088e5286466112\",\"fileName\":\"image.png\",\"ossId\":\"1952542099990335490\"}}', 0, '', '2025-08-05 09:28:08', 114);
INSERT INTO `sys_oper_log` VALUES (1952542107309395970, '00000', 'OSS对象存储', 1, 'org.ruoyi.system.controller.system.SysOssController.upload()', 'POST', 1, 'admin', '', '/resource/oss/upload', '127.0.0.1', '内网IP', '', '{\"code\":200,\"msg\":\"操作成功\",\"data\":{\"url\":\"http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/08/05/789ab8763fc145c7b26891f722133f7f.png?X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Date=20250805T012809Z&X-Amz-SignedHeaders=host&X-Amz-Expires=120&X-Amz-Credential=LTAI5tLkDnZ9Mk5R1rFzfdkD%2F20250805%2Fbaei%2Fs3%2Faws4_request&X-Amz-Signature=5ca6926291d8a6e5623d6427de8b2d42f15ac88eb70777448cb008e61fc57275\",\"fileName\":\"image.png\",\"ossId\":\"1952542107019988993\"}}', 0, '', '2025-08-05 09:28:10', 113);
INSERT INTO `sys_oper_log` VALUES (1952542420531630081, '00000', 'OSS对象存储', 1, 'org.ruoyi.system.controller.system.SysOssController.upload()', 'POST', 1, 'admin', '', '/resource/oss/upload', '127.0.0.1', '内网IP', '', '{\"code\":200,\"msg\":\"操作成功\",\"data\":{\"url\":\"http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/08/05/5f6d49f633b5474ca5392083541f6d98.png?X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Date=20250805T012924Z&X-Amz-SignedHeaders=host&X-Amz-Expires=120&X-Amz-Credential=LTAI5tLkDnZ9Mk5R1rFzfdkD%2F20250805%2Fbaei%2Fs3%2Faws4_request&X-Amz-Signature=2e5c9c693688b178ebd68d6e190ce9c6d5cdb76b85094a80b824eaad7ed69747\",\"fileName\":\"image.png\",\"ossId\":\"1952542420229640194\"}}', 0, '', '2025-08-05 09:29:24', 188);
INSERT INTO `sys_oper_log` VALUES (1952542444598546433, '00000', 'OSS对象存储', 1, 'org.ruoyi.system.controller.system.SysOssController.upload()', 'POST', 1, 'admin', '', '/resource/oss/upload', '127.0.0.1', '内网IP', '', '{\"code\":200,\"msg\":\"操作成功\",\"data\":{\"url\":\"http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/08/05/7861a6cd0312475fa0576315451ddbb3.png?X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Date=20250805T012929Z&X-Amz-SignedHeaders=host&X-Amz-Expires=120&X-Amz-Credential=LTAI5tLkDnZ9Mk5R1rFzfdkD%2F20250805%2Fbaei%2Fs3%2Faws4_request&X-Amz-Signature=bd5fca4a31343b175ed163c43c58f2ae23aed36f06094bcf1997c7b2a4284e90\",\"fileName\":\"image.png\",\"ossId\":\"1952542444279779329\"}}', 0, '', '2025-08-05 09:29:30', 117);
INSERT INTO `sys_oper_log` VALUES (1952543132271464449, '00000', 'OSS对象存储', 1, 'org.ruoyi.system.controller.system.SysOssController.upload()', 'POST', 1, 'admin', '', '/resource/oss/upload', '127.0.0.1', '内网IP', '', '{\"code\":200,\"msg\":\"操作成功\",\"data\":{\"url\":\"http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/08/05/fda26036854a4e75b2ca4a95d6c57676.png?X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Date=20250805T013213Z&X-Amz-SignedHeaders=host&X-Amz-Expires=120&X-Amz-Credential=LTAI5tLkDnZ9Mk5R1rFzfdkD%2F20250805%2Fbaei%2Fs3%2Faws4_request&X-Amz-Signature=f395f4edfa8476ccd7a880cdf356b45f943a33b3456c2901a9c3cb43efaea789\",\"fileName\":\"image.png\",\"ossId\":\"1952543131919142913\"}}', 0, '', '2025-08-05 09:32:14', 216);
INSERT INTO `sys_oper_log` VALUES (1953012018284552194, '00000', 'OSS对象存储', 1, 'org.ruoyi.system.controller.system.SysOssController.upload()', 'POST', 1, 'admin', '', '/resource/oss/upload', '127.0.0.1', '内网IP', '', '{\"code\":200,\"msg\":\"操作成功\",\"data\":{\"url\":\"http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/08/06/cbca1daa8af049249a8911d9a8ade467.png?X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Date=20250806T083524Z&X-Amz-SignedHeaders=host&X-Amz-Expires=119&X-Amz-Credential=LTAI5tLkDnZ9Mk5R1rFzfdkD%2F20250806%2Fbaei%2Fs3%2Faws4_request&X-Amz-Signature=f495aee725bc6dabb9aa295b4d85736deccf3e975235a0f69f16603fa93668eb\",\"fileName\":\"image.png\",\"ossId\":\"1953012015797329922\"}}', 0, '', '2025-08-06 16:35:25', 1420);
INSERT INTO `sys_oper_log` VALUES (1958450388028583938, '00000', 'OSS对象存储', 1, 'org.ruoyi.system.controller.system.SysOssController.upload()', 'POST', 1, 'admin', '', '/resource/oss/upload', '127.0.0.1', '内网IP', '', '{\"code\":200,\"msg\":\"操作成功\",\"data\":{\"url\":\"http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/08/21/493f2e184d5e4ffa94bedcadfe4725f9.png?X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Date=20250821T084533Z&X-Amz-SignedHeaders=host&X-Amz-Expires=120&X-Amz-Credential=LTAI5tLkDnZ9Mk5R1rFzfdkD%2F20250821%2Fbaei%2Fs3%2Faws4_request&X-Amz-Signature=6efb103394c37bf42047083605b98053e12d2f67f13a2ded9c767af2732fe32f\",\"fileName\":\"image.png\",\"ossId\":\"1958450387575599105\"}}', 0, '', '2025-08-21 16:45:33', 167);
INSERT INTO `sys_oper_log` VALUES (1958450479556685825, '00000', 'OSS对象存储', 1, 'org.ruoyi.system.controller.system.SysOssController.upload()', 'POST', 1, 'admin', '', '/resource/oss/upload', '127.0.0.1', '内网IP', '', '{\"code\":200,\"msg\":\"操作成功\",\"data\":{\"url\":\"http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/08/21/8d0db07ec5804b3790d7c5be2ae3e3f5.png?X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Date=20250821T084555Z&X-Amz-SignedHeaders=host&X-Amz-Expires=120&X-Amz-Credential=LTAI5tLkDnZ9Mk5R1rFzfdkD%2F20250821%2Fbaei%2Fs3%2Faws4_request&X-Amz-Signature=8a8811cb61adcb06cc780810e654cf1edbedbdef7d237a6a690878b34f0b3849\",\"fileName\":\"image.png\",\"ossId\":\"1958450479162421249\"}}', 0, '', '2025-08-21 16:45:55', 135);
INSERT INTO `sys_oper_log` VALUES (1958452937699856386, '00000', '用户管理', 3, 'org.ruoyi.system.controller.system.SysUserController.remove()', 'DELETE', 1, 'admin', '', '/system/user/1943609636450684929', '127.0.0.1', '内网IP', '{}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-08-21 16:55:41', 285);
INSERT INTO `sys_oper_log` VALUES (1958457109191045121, '00000', '敏感词记录', 3, 'org.ruoyi.system.controller.monitor.ChatSensitiveController.remove()', 'DELETE', 1, 'admin', '', '/monitor/chatSensitive/1958454150403166210', '127.0.0.1', '内网IP', '{}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-08-21 17:12:16', 94);
INSERT INTO `sys_oper_log` VALUES (1958457116489134081, '00000', '敏感词记录', 3, 'org.ruoyi.system.controller.monitor.ChatSensitiveController.remove()', 'DELETE', 1, 'admin', '', '/monitor/chatSensitive/1958454167952134145', '127.0.0.1', '内网IP', '{}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-08-21 17:12:18', 83);
INSERT INTO `sys_oper_log` VALUES (1958457124156321794, '00000', '敏感词记录', 3, 'org.ruoyi.system.controller.monitor.ChatSensitiveController.remove()', 'DELETE', 1, 'admin', '', '/monitor/chatSensitive/1958454191863861249', '127.0.0.1', '内网IP', '{}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-08-21 17:12:19', 86);
INSERT INTO `sys_oper_log` VALUES (1958457131072729090, '00000', '敏感词记录', 3, 'org.ruoyi.system.controller.monitor.ChatSensitiveController.remove()', 'DELETE', 1, 'admin', '', '/monitor/chatSensitive/1958454210000031746', '127.0.0.1', '内网IP', '{}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-08-21 17:12:21', 83);
INSERT INTO `sys_oper_log` VALUES (1958457138865745922, '00000', '敏感词记录', 3, 'org.ruoyi.system.controller.monitor.ChatSensitiveController.remove()', 'DELETE', 1, 'admin', '', '/monitor/chatSensitive/1958454222645858305', '127.0.0.1', '内网IP', '{}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-08-21 17:12:23', 81);
INSERT INTO `sys_oper_log` VALUES (1958457144477724673, '00000', '敏感词记录', 3, 'org.ruoyi.system.controller.monitor.ChatSensitiveController.remove()', 'DELETE', 1, 'admin', '', '/monitor/chatSensitive/1958454258469408770', '127.0.0.1', '内网IP', '{}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-08-21 17:12:24', 88);
INSERT INTO `sys_oper_log` VALUES (1958457149968068610, '00000', '敏感词记录', 3, 'org.ruoyi.system.controller.monitor.ChatSensitiveController.remove()', 'DELETE', 1, 'admin', '', '/monitor/chatSensitive/1958454290757160961', '127.0.0.1', '内网IP', '{}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-08-21 17:12:26', 80);
INSERT INTO `sys_oper_log` VALUES (1958457155282251777, '00000', '敏感词记录', 3, 'org.ruoyi.system.controller.monitor.ChatSensitiveController.remove()', 'DELETE', 1, 'admin', '', '/monitor/chatSensitive/1958454296503357442', '127.0.0.1', '内网IP', '{}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-08-21 17:12:27', 86);
INSERT INTO `sys_oper_log` VALUES (1958457160533520386, '00000', '敏感词记录', 3, 'org.ruoyi.system.controller.monitor.ChatSensitiveController.remove()', 'DELETE', 1, 'admin', '', '/monitor/chatSensitive/1958454326857535490', '127.0.0.1', '内网IP', '{}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-08-21 17:12:28', 88);
INSERT INTO `sys_oper_log` VALUES (1958457166971777026, '00000', '敏感词记录', 3, 'org.ruoyi.system.controller.monitor.ChatSensitiveController.remove()', 'DELETE', 1, 'admin', '', '/monitor/chatSensitive/1958454356003753986', '127.0.0.1', '内网IP', '{}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-08-21 17:12:30', 82);
INSERT INTO `sys_oper_log` VALUES (1958457191927885825, '00000', '敏感词记录', 3, 'org.ruoyi.system.controller.monitor.ChatSensitiveController.remove()', 'DELETE', 1, 'admin', '', '/monitor/chatSensitive/1958454385946890242', '127.0.0.1', '内网IP', '{}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-08-21 17:12:36', 81);
INSERT INTO `sys_oper_log` VALUES (1958457207484559362, '00000', '敏感词记录', 3, 'org.ruoyi.system.controller.monitor.ChatSensitiveController.remove()', 'DELETE', 1, 'admin', '', '/monitor/chatSensitive/1958454412404559873', '127.0.0.1', '内网IP', '{}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-08-21 17:12:39', 80);
INSERT INTO `sys_oper_log` VALUES (1958457212102488066, '00000', '敏感词记录', 3, 'org.ruoyi.system.controller.monitor.ChatSensitiveController.remove()', 'DELETE', 1, 'admin', '', '/monitor/chatSensitive/1958454466871791617', '127.0.0.1', '内网IP', '{}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-08-21 17:12:40', 80);
INSERT INTO `sys_oper_log` VALUES (1958457216149991425, '00000', '敏感词记录', 3, 'org.ruoyi.system.controller.monitor.ChatSensitiveController.remove()', 'DELETE', 1, 'admin', '', '/monitor/chatSensitive/1958455959070932994', '127.0.0.1', '内网IP', '{}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-08-21 17:12:41', 77);
INSERT INTO `sys_oper_log` VALUES (1958457221111853058, '00000', '敏感词记录', 3, 'org.ruoyi.system.controller.monitor.ChatSensitiveController.remove()', 'DELETE', 1, 'admin', '', '/monitor/chatSensitive/1958455971486072833', '127.0.0.1', '内网IP', '{}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-08-21 17:12:43', 79);
INSERT INTO `sys_oper_log` VALUES (1958457233703153666, '00000', '敏感词记录', 3, 'org.ruoyi.system.controller.monitor.ChatSensitiveController.remove()', 'DELETE', 1, 'admin', '', '/monitor/chatSensitive/1958456179766820866', '127.0.0.1', '内网IP', '{}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-08-21 17:12:46', 79);
INSERT INTO `sys_oper_log` VALUES (1958457241701691393, '00000', '敏感词记录', 3, 'org.ruoyi.system.controller.monitor.ChatSensitiveController.remove()', 'DELETE', 1, 'admin', '', '/monitor/chatSensitive/1958456238201864193', '127.0.0.1', '内网IP', '{}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-08-21 17:12:47', 73);
INSERT INTO `sys_oper_log` VALUES (1958457245879218178, '00000', '敏感词记录', 3, 'org.ruoyi.system.controller.monitor.ChatSensitiveController.remove()', 'DELETE', 1, 'admin', '', '/monitor/chatSensitive/1958456234720591873', '127.0.0.1', '内网IP', '{}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-08-21 17:12:48', 78);
INSERT INTO `sys_oper_log` VALUES (1958457250379706369, '00000', '敏感词记录', 3, 'org.ruoyi.system.controller.monitor.ChatSensitiveController.remove()', 'DELETE', 1, 'admin', '', '/monitor/chatSensitive/1958455975936229377', '127.0.0.1', '内网IP', '{}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-08-21 17:12:50', 85);
INSERT INTO `sys_oper_log` VALUES (1958457255773581313, '00000', '敏感词记录', 3, 'org.ruoyi.system.controller.monitor.ChatSensitiveController.remove()', 'DELETE', 1, 'admin', '', '/monitor/chatSensitive/1958455964884238338', '127.0.0.1', '内网IP', '{}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-08-21 17:12:51', 131);
INSERT INTO `sys_oper_log` VALUES (1958457260148240386, '00000', '敏感词记录', 3, 'org.ruoyi.system.controller.monitor.ChatSensitiveController.remove()', 'DELETE', 1, 'admin', '', '/monitor/chatSensitive/1958454520454025218', '127.0.0.1', '内网IP', '{}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-08-21 17:12:52', 76);
INSERT INTO `sys_oper_log` VALUES (1958457264455790594, '00000', '敏感词记录', 3, 'org.ruoyi.system.controller.monitor.ChatSensitiveController.remove()', 'DELETE', 1, 'admin', '', '/monitor/chatSensitive/1958454461461139458', '127.0.0.1', '内网IP', '{}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-08-21 17:12:53', 77);
INSERT INTO `sys_oper_log` VALUES (1958457268696231938, '00000', '敏感词记录', 3, 'org.ruoyi.system.controller.monitor.ChatSensitiveController.remove()', 'DELETE', 1, 'admin', '', '/monitor/chatSensitive/1958454405307797506', '127.0.0.1', '内网IP', '{}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-08-21 17:12:54', 78);
INSERT INTO `sys_oper_log` VALUES (1958700617843847169, '00000', '敏感词记录', 3, 'org.ruoyi.system.controller.monitor.ChatRealTimeController.remove()', 'DELETE', 1, 'admin', '', '/monitor/chatRealTime/1958700275521531906', '127.0.0.1', '内网IP', '{}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-08-22 09:19:53', 101);
INSERT INTO `sys_oper_log` VALUES (1958709095408816129, '00000', '敏感词记录', 3, 'org.ruoyi.system.controller.monitor.ChatRealTimeController.remove()', 'DELETE', 1, 'admin', '', '/monitor/chatRealTime/1958708919642312705', '127.0.0.1', '内网IP', '{}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-08-22 09:53:34', 96);
INSERT INTO `sys_oper_log` VALUES (1958712346707390466, '00000', '敏感词记录', 3, 'org.ruoyi.system.controller.monitor.ChatRealTimeController.remove()', 'DELETE', 1, 'admin', '', '/monitor/chatRealTime/1958710059469590529', '127.0.0.1', '内网IP', '{}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-08-22 10:06:29', 646);
INSERT INTO `sys_oper_log` VALUES (1958718779058495490, '00000', '敏感词记录', 3, 'org.ruoyi.system.controller.monitor.ChatSensitiveController.remove()', 'DELETE', 1, 'admin', '', '/monitor/chatSensitive/1958718661756395522', '127.0.0.1', '内网IP', '{}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-08-22 10:32:03', 154);
INSERT INTO `sys_oper_log` VALUES (1958774622252630017, '00000', '会话管理', 3, 'org.ruoyi.chat.controller.chat.ChatSessionController.remove()', 'DELETE', 1, 'admin', '', '/system/session/1958750005676974082', '127.0.0.1', '内网IP', '{}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-08-22 14:13:57', 105);
INSERT INTO `sys_oper_log` VALUES (1958774631249412098, '00000', '会话管理', 3, 'org.ruoyi.chat.controller.chat.ChatSessionController.remove()', 'DELETE', 1, 'admin', '', '/system/session/1958749962672775170', '127.0.0.1', '内网IP', '{}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-08-22 14:13:59', 83);
INSERT INTO `sys_oper_log` VALUES (1958778812547973121, '00000', '聊天模型', 2, 'org.ruoyi.chat.controller.chat.ChatModelController.edit()', 'PUT', 1, 'admin', '', '/system/model', '49.232.166.203', '中国|北京|北京市|电信', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"id\":\"1940354198175203330\",\"category\":\"chat\",\"modelName\":\"qwenmodel\",\"modelDescribe\":\"qwenmodel\",\"modelPrice\":0.0,\"modelType\":\"2\",\"modelShow\":\"0\",\"systemPrompt\":null,\"apiHost\":\"http://152.136.13.45:8000/v1/chat/completions\",\"apiKey\":\"EMPTY\",\"remark\":\"1231\"}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-08-22 14:30:36', 36);
INSERT INTO `sys_oper_log` VALUES (1959785397940371458, '00000', '用户管理', 1, 'org.ruoyi.system.controller.system.SysUserController.add()', 'POST', 1, 'admin', '', '/system/user', '49.232.166.203', '中国|北京|北京市|电信', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"userId\":\"1959785397843902465\",\"deptId\":103,\"userName\":\"admin02\",\"nickName\":\"admin02\",\"userType\":null,\"email\":null,\"phonenumber\":null,\"sex\":\"0\",\"userPlan\":null,\"status\":\"0\",\"avatar\":null,\"remark\":null,\"domainName\":null,\"roleIds\":null,\"postIds\":null,\"roleId\":null,\"openId\":null,\"userGrade\":null,\"userBalance\":null,\"superAdmin\":false}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-08-25 09:10:25', 289);
INSERT INTO `sys_oper_log` VALUES (1959785477023973377, '00000', '用户管理', 1, 'org.ruoyi.system.controller.system.SysUserController.add()', 'POST', 1, 'admin', '', '/system/user', '49.232.166.203', '中国|北京|北京市|电信', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"userId\":\"1959785476944281601\",\"deptId\":103,\"userName\":\"admin03\",\"nickName\":\"admin03\",\"userType\":null,\"email\":null,\"phonenumber\":null,\"sex\":\"0\",\"userPlan\":null,\"status\":\"0\",\"avatar\":null,\"remark\":null,\"domainName\":null,\"roleIds\":null,\"postIds\":null,\"roleId\":null,\"openId\":null,\"userGrade\":null,\"userBalance\":null,\"superAdmin\":false}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-08-25 09:10:43', 104);
INSERT INTO `sys_oper_log` VALUES (1959785518161707009, '00000', '用户管理', 1, 'org.ruoyi.system.controller.system.SysUserController.add()', 'POST', 1, 'admin', '', '/system/user', '49.232.166.203', '中国|北京|北京市|电信', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"userId\":\"1959785518082015234\",\"deptId\":103,\"userName\":\"admin04\",\"nickName\":\"admin04\",\"userType\":null,\"email\":null,\"phonenumber\":null,\"sex\":\"0\",\"userPlan\":null,\"status\":\"0\",\"avatar\":null,\"remark\":null,\"domainName\":null,\"roleIds\":null,\"postIds\":null,\"roleId\":null,\"openId\":null,\"userGrade\":null,\"userBalance\":null,\"superAdmin\":false}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-08-25 09:10:53', 102);
INSERT INTO `sys_oper_log` VALUES (1959785573753012226, '00000', '用户管理', 1, 'org.ruoyi.system.controller.system.SysUserController.add()', 'POST', 1, 'admin', '', '/system/user', '49.232.166.203', '中国|北京|北京市|电信', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"userId\":\"1959785573643960321\",\"deptId\":103,\"userName\":\"admin05\",\"nickName\":\"admin05\",\"userType\":null,\"email\":null,\"phonenumber\":null,\"sex\":\"0\",\"userPlan\":null,\"status\":\"0\",\"avatar\":null,\"remark\":null,\"domainName\":null,\"roleIds\":null,\"postIds\":null,\"roleId\":null,\"openId\":null,\"userGrade\":null,\"userBalance\":null,\"superAdmin\":false}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-08-25 09:11:06', 109);
INSERT INTO `sys_oper_log` VALUES (1959785615356313601, '00000', '用户管理', 1, 'org.ruoyi.system.controller.system.SysUserController.add()', 'POST', 1, 'admin', '', '/system/user', '49.232.166.203', '中国|北京|北京市|电信', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"userId\":\"1959785615272427522\",\"deptId\":103,\"userName\":\"admin06\",\"nickName\":\"admin06\",\"userType\":null,\"email\":null,\"phonenumber\":null,\"sex\":\"0\",\"userPlan\":null,\"status\":\"0\",\"avatar\":null,\"remark\":null,\"domainName\":null,\"roleIds\":null,\"postIds\":null,\"roleId\":null,\"openId\":null,\"userGrade\":null,\"userBalance\":null,\"superAdmin\":false}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-08-25 09:11:16', 105);
INSERT INTO `sys_oper_log` VALUES (1959785657114804225, '00000', '用户管理', 1, 'org.ruoyi.system.controller.system.SysUserController.add()', 'POST', 1, 'admin', '', '/system/user', '49.232.166.203', '中国|北京|北京市|电信', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"userId\":\"1959785657035112450\",\"deptId\":103,\"userName\":\"admin07\",\"nickName\":\"admin07\",\"userType\":null,\"email\":null,\"phonenumber\":null,\"sex\":\"0\",\"userPlan\":null,\"status\":\"0\",\"avatar\":null,\"remark\":null,\"domainName\":null,\"roleIds\":null,\"postIds\":null,\"roleId\":null,\"openId\":null,\"userGrade\":null,\"userBalance\":null,\"superAdmin\":false}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-08-25 09:11:26', 102);
INSERT INTO `sys_oper_log` VALUES (1959785698609053697, '00000', '用户管理', 1, 'org.ruoyi.system.controller.system.SysUserController.add()', 'POST', 1, 'admin', '', '/system/user', '49.232.166.203', '中国|北京|北京市|电信', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"userId\":\"1959785698516779010\",\"deptId\":103,\"userName\":\"admin08\",\"nickName\":\"admin08\",\"userType\":null,\"email\":null,\"phonenumber\":null,\"sex\":\"0\",\"userPlan\":null,\"status\":\"0\",\"avatar\":null,\"remark\":null,\"domainName\":null,\"roleIds\":null,\"postIds\":null,\"roleId\":null,\"openId\":null,\"userGrade\":null,\"userBalance\":null,\"superAdmin\":false}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-08-25 09:11:36', 106);
INSERT INTO `sys_oper_log` VALUES (1959785743047704578, '00000', '用户管理', 1, 'org.ruoyi.system.controller.system.SysUserController.add()', 'POST', 1, 'admin', '', '/system/user', '49.232.166.203', '中国|北京|北京市|电信', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"userId\":\"1959785742968012802\",\"deptId\":103,\"userName\":\"admin09\",\"nickName\":\"admin09\",\"userType\":null,\"email\":null,\"phonenumber\":null,\"sex\":\"0\",\"userPlan\":null,\"status\":\"0\",\"avatar\":null,\"remark\":null,\"domainName\":null,\"roleIds\":null,\"postIds\":null,\"roleId\":null,\"openId\":null,\"userGrade\":null,\"userBalance\":null,\"superAdmin\":false}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-08-25 09:11:47', 102);
INSERT INTO `sys_oper_log` VALUES (1959785783698898945, '00000', '用户管理', 1, 'org.ruoyi.system.controller.system.SysUserController.add()', 'POST', 1, 'admin', '', '/system/user', '49.232.166.203', '中国|北京|北京市|电信', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"userId\":\"1959785783598235650\",\"deptId\":103,\"userName\":\"admin10\",\"nickName\":\"admin10\",\"userType\":null,\"email\":null,\"phonenumber\":null,\"sex\":\"0\",\"userPlan\":null,\"status\":\"0\",\"avatar\":null,\"remark\":null,\"domainName\":null,\"roleIds\":null,\"postIds\":null,\"roleId\":null,\"openId\":null,\"userGrade\":null,\"userBalance\":null,\"superAdmin\":false}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-08-25 09:11:57', 106);
INSERT INTO `sys_oper_log` VALUES (1959785822265524226, '00000', '用户管理', 1, 'org.ruoyi.system.controller.system.SysUserController.add()', 'POST', 1, 'admin', '', '/system/user', '49.232.166.203', '中国|北京|北京市|电信', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"userId\":\"1959785822169055234\",\"deptId\":103,\"userName\":\"admin11\",\"nickName\":\"admin11\",\"userType\":null,\"email\":null,\"phonenumber\":null,\"sex\":\"0\",\"userPlan\":null,\"status\":\"0\",\"avatar\":null,\"remark\":null,\"domainName\":null,\"roleIds\":null,\"postIds\":null,\"roleId\":null,\"openId\":null,\"userGrade\":null,\"userBalance\":null,\"superAdmin\":false}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-08-25 09:12:06', 106);
INSERT INTO `sys_oper_log` VALUES (1959785860995727361, '00000', '用户管理', 1, 'org.ruoyi.system.controller.system.SysUserController.add()', 'POST', 1, 'admin', '', '/system/user', '49.232.166.203', '中国|北京|北京市|电信', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"userId\":\"1959785860916035585\",\"deptId\":103,\"userName\":\"admin12\",\"nickName\":\"admin12\",\"userType\":null,\"email\":null,\"phonenumber\":null,\"sex\":\"0\",\"userPlan\":null,\"status\":\"0\",\"avatar\":null,\"remark\":null,\"domainName\":null,\"roleIds\":null,\"postIds\":null,\"roleId\":null,\"openId\":null,\"userGrade\":null,\"userBalance\":null,\"superAdmin\":false}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-08-25 09:12:15', 103);
INSERT INTO `sys_oper_log` VALUES (1959785895254802433, '00000', '用户管理', 1, 'org.ruoyi.system.controller.system.SysUserController.add()', 'POST', 1, 'admin', '', '/system/user', '49.232.166.203', '中国|北京|北京市|电信', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"userId\":\"1959785895170916353\",\"deptId\":103,\"userName\":\"admin13\",\"nickName\":\"admin13\",\"userType\":null,\"email\":null,\"phonenumber\":null,\"sex\":\"0\",\"userPlan\":null,\"status\":\"0\",\"avatar\":null,\"remark\":null,\"domainName\":null,\"roleIds\":null,\"postIds\":null,\"roleId\":null,\"openId\":null,\"userGrade\":null,\"userBalance\":null,\"superAdmin\":false}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-08-25 09:12:23', 103);
INSERT INTO `sys_oper_log` VALUES (1959785929287385090, '00000', '用户管理', 1, 'org.ruoyi.system.controller.system.SysUserController.add()', 'POST', 1, 'admin', '', '/system/user', '49.232.166.203', '中国|北京|北京市|电信', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"userId\":\"1959785929178333186\",\"deptId\":103,\"userName\":\"admin14\",\"nickName\":\"admin14\",\"userType\":null,\"email\":null,\"phonenumber\":null,\"sex\":\"0\",\"userPlan\":null,\"status\":\"0\",\"avatar\":null,\"remark\":null,\"domainName\":null,\"roleIds\":null,\"postIds\":null,\"roleId\":null,\"openId\":null,\"userGrade\":null,\"userBalance\":null,\"superAdmin\":false}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-08-25 09:12:31', 111);
INSERT INTO `sys_oper_log` VALUES (1959785963689066498, '00000', '用户管理', 1, 'org.ruoyi.system.controller.system.SysUserController.add()', 'POST', 1, 'admin', '', '/system/user', '49.232.166.203', '中国|北京|北京市|电信', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"userId\":\"1959785963609374721\",\"deptId\":103,\"userName\":\"admin15\",\"nickName\":\"admin15\",\"userType\":null,\"email\":null,\"phonenumber\":null,\"sex\":\"0\",\"userPlan\":null,\"status\":\"0\",\"avatar\":null,\"remark\":null,\"domainName\":null,\"roleIds\":null,\"postIds\":null,\"roleId\":null,\"openId\":null,\"userGrade\":null,\"userBalance\":null,\"superAdmin\":false}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-08-25 09:12:39', 103);
INSERT INTO `sys_oper_log` VALUES (1960241407293374466, '00000', 'OSS对象存储', 1, 'org.ruoyi.system.controller.system.SysOssController.upload()', 'POST', 1, 'admin', '', '/resource/oss/upload', '49.232.166.203', '中国|北京|北京市|电信', '', '{\"code\":200,\"msg\":\"操作成功\",\"data\":{\"url\":\"http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/08/26/d764ef29f6084a4aacd01090482164b6.png?X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Date=20250826T072225Z&X-Amz-SignedHeaders=host&X-Amz-Expires=120&X-Amz-Credential=LTAI5tLkDnZ9Mk5R1rFzfdkD%2F20250826%2Fbaei%2Fs3%2Faws4_request&X-Amz-Signature=eeea64806cb6c7f4436a93ceabe83b6d025ac7d0f7a1cf196a17d778be267ec1\",\"fileName\":\"image.png\",\"ossId\":\"1960241407133990915\"}}', 0, '', '2025-08-26 15:22:26', 1041);
INSERT INTO `sys_oper_log` VALUES (1960241599681904641, '00000', 'OSS对象存储', 1, 'org.ruoyi.system.controller.system.SysOssController.upload()', 'POST', 1, 'admin', '', '/resource/oss/upload', '49.232.166.203', '中国|北京|北京市|电信', '', '{\"code\":200,\"msg\":\"操作成功\",\"data\":{\"url\":\"http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/08/26/a51e1e2766be4be1b1954399ca82bc58.png?X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Date=20250826T072311Z&X-Amz-SignedHeaders=host&X-Amz-Expires=120&X-Amz-Credential=LTAI5tLkDnZ9Mk5R1rFzfdkD%2F20250826%2Fbaei%2Fs3%2Faws4_request&X-Amz-Signature=fc8a3d6e1d6385088ab9ac29a4405142920fa7027a126b9ef4a309a189b54083\",\"fileName\":\"image.png\",\"ossId\":\"1960241599514132481\"}}', 0, '', '2025-08-26 15:23:12', 73);
INSERT INTO `sys_oper_log` VALUES (1960241799754399745, '00000', 'OSS对象存储', 1, 'org.ruoyi.system.controller.system.SysOssController.upload()', 'POST', 1, 'admin', '', '/resource/oss/upload', '49.232.166.203', '中国|北京|北京市|电信', '', '{\"code\":200,\"msg\":\"操作成功\",\"data\":{\"url\":\"http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/08/26/9bebd63e54664ef083a4d4adf22b3d58.png?X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Date=20250826T072359Z&X-Amz-SignedHeaders=host&X-Amz-Expires=120&X-Amz-Credential=LTAI5tLkDnZ9Mk5R1rFzfdkD%2F20250826%2Fbaei%2Fs3%2Faws4_request&X-Amz-Signature=32c21c847881ff9ea7634f7bcfc1eb937e6ee7aa03858c8626c55546cd89bae0\",\"fileName\":\"image.png\",\"ossId\":\"1960241799586627586\"}}', 0, '', '2025-08-26 15:23:59', 76);
INSERT INTO `sys_oper_log` VALUES (1960242454208430081, '00000', 'OSS对象存储', 1, 'org.ruoyi.system.controller.system.SysOssController.upload()', 'POST', 1, 'admin', '', '/resource/oss/upload', '49.232.166.203', '中国|北京|北京市|电信', '', '{\"code\":200,\"msg\":\"操作成功\",\"data\":{\"url\":\"http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/08/26/ddebe35b16a0415a9f45095dcef04613.png?X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Date=20250826T072635Z&X-Amz-SignedHeaders=host&X-Amz-Expires=120&X-Amz-Credential=LTAI5tLkDnZ9Mk5R1rFzfdkD%2F20250826%2Fbaei%2Fs3%2Faws4_request&X-Amz-Signature=952819c9903e0676c1cd5adb573261b0dcc0d377d948d574cb80efb9e4d7ce87\",\"fileName\":\"image.png\",\"ossId\":\"1960242454044852226\"}}', 0, '', '2025-08-26 15:26:35', 151);
INSERT INTO `sys_oper_log` VALUES (1960243013313347586, '00000', 'OSS对象存储', 1, 'org.ruoyi.system.controller.system.SysOssController.upload()', 'POST', 1, 'admin', '', '/resource/oss/upload', '49.232.166.203', '中国|北京|北京市|电信', '', '{\"code\":200,\"msg\":\"操作成功\",\"data\":{\"url\":\"http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/08/26/2808de28bc72450cbf577b2f4ac54120.png?X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Date=20250826T072848Z&X-Amz-SignedHeaders=host&X-Amz-Expires=120&X-Amz-Credential=LTAI5tLkDnZ9Mk5R1rFzfdkD%2F20250826%2Fbaei%2Fs3%2Faws4_request&X-Amz-Signature=4837097ce0b586da6d2e1c3b364d1499896603291c17fc203b964b919658fea1\",\"fileName\":\"image.png\",\"ossId\":\"1960243013149769730\"}}', 0, '', '2025-08-26 15:28:49', 139);
INSERT INTO `sys_oper_log` VALUES (1960243365077041153, '00000', 'OSS对象存储', 1, 'org.ruoyi.system.controller.system.SysOssController.upload()', 'POST', 1, 'admin', '', '/resource/oss/upload', '49.232.166.203', '中国|北京|北京市|电信', '', '{\"code\":200,\"msg\":\"操作成功\",\"data\":{\"url\":\"http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/08/26/cb08908e3c9c43f7afb47e1f0689404d.png?X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Date=20250826T073012Z&X-Amz-SignedHeaders=host&X-Amz-Expires=120&X-Amz-Credential=LTAI5tLkDnZ9Mk5R1rFzfdkD%2F20250826%2Fbaei%2Fs3%2Faws4_request&X-Amz-Signature=cc7c73ec708924331003f0283ff1cc4aac6ea4bb7f13263f72d1287c3044cc3c\",\"fileName\":\"image.png\",\"ossId\":\"1960243364917657602\"}}', 0, '', '2025-08-26 15:30:12', 104);
INSERT INTO `sys_oper_log` VALUES (1960980405511372801, '00000', '用户管理', 1, 'org.ruoyi.system.controller.system.SysUserController.add()', 'POST', 1, 'admin', '', '/system/user', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"userId\":\"1960980405364572162\",\"deptId\":103,\"userName\":\"user1\",\"nickName\":\"user1\",\"userType\":null,\"email\":null,\"phonenumber\":null,\"sex\":\"0\",\"userPlan\":null,\"status\":\"0\",\"avatar\":null,\"remark\":null,\"domainName\":null,\"roleIds\":null,\"postIds\":null,\"roleId\":null,\"openId\":null,\"userGrade\":null,\"userBalance\":null,\"superAdmin\":false}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-08-28 16:18:57', 109);
INSERT INTO `sys_oper_log` VALUES (1960990292320489474, '00000', '会话管理', 2, 'org.ruoyi.chat.controller.chat.ChatSessionController.edit()', 'PUT', 1, 'admin', '', '/system/session', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"id\":\"1960525164571246594\",\"userId\":1,\"model\":\"qwenmodel\",\"sessionTitle\":null,\"sessionContent\":\"文化传统：中国传统文化有哪些独特之处？2\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-08-28 16:58:14', 20);
INSERT INTO `sys_oper_log` VALUES (1961365095258898433, '00000', '菜单管理', 1, 'org.ruoyi.system.controller.system.SysMenuController.add()', 'POST', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":null,\"parentId\":\"1942145283536908289\",\"menuName\":\"会话管理\",\"orderNum\":3,\"path\":\"system/conversation/index\",\"component\":\"\",\"queryParam\":null,\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"M\",\"visible\":\"0\",\"status\":\"0\",\"icon\":null,\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-08-29 17:47:34', 14);
INSERT INTO `sys_oper_log` VALUES (1961365538898821121, '00000', '菜单管理', 2, 'org.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":\"1961365095204372482\",\"parentId\":\"1942145283536908289\",\"menuName\":\"会话管理\",\"orderNum\":3,\"path\":\"conversation\",\"component\":\"system/conversation/index\",\"queryParam\":\"tabler:messages\",\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"C\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"system:conversation:list\",\"icon\":\"#\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-08-29 17:49:20', 6);
INSERT INTO `sys_oper_log` VALUES (1961366386194366466, '00000', '菜单管理', 3, 'org.ruoyi.system.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', '', '/system/menu/1961365095204372482', '127.0.0.1', '内网IP', '{}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-08-29 17:52:42', 13);
INSERT INTO `sys_oper_log` VALUES (1961740101251887106, '000000', 'OSS对象存储', 1, 'org.ruoyi.system.controller.system.SysOssController.upload()', 'POST', 1, 'user1', '', '/resource/oss/upload', '127.0.0.1', '内网IP', '', '{\"code\":200,\"msg\":\"操作成功\",\"data\":{\"url\":\"http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/08/30/26ec81a875b440bca9c21f82c1bbc792.png?X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Date=20250830T103742Z&X-Amz-SignedHeaders=host&X-Amz-Expires=120&X-Amz-Credential=LTAI5tLkDnZ9Mk5R1rFzfdkD%2F20250830%2Fbaei%2Fs3%2Faws4_request&X-Amz-Signature=e0595ba694cae9f466de709fa22d6f8d91dceaee216846f0fd70929481fcce3c\",\"fileName\":\"image.png\",\"ossId\":\"1961740100786319362\"}}', 0, '', '2025-08-30 18:37:42', 3720);
INSERT INTO `sys_oper_log` VALUES (1961740103319678978, '000000', 'OSS对象存储', 1, 'org.ruoyi.system.controller.system.SysOssController.upload()', 'POST', 1, 'user1', '', '/resource/oss/upload', '127.0.0.1', '内网IP', '', '{\"code\":200,\"msg\":\"操作成功\",\"data\":{\"url\":\"http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/08/30/eb86b72809fd4d57a6d6c2c5271a6b21.png?X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Date=20250830T103742Z&X-Amz-SignedHeaders=host&X-Amz-Expires=119&X-Amz-Credential=LTAI5tLkDnZ9Mk5R1rFzfdkD%2F20250830%2Fbaei%2Fs3%2Faws4_request&X-Amz-Signature=d6312849b36b828d0ed355789617c1252e54711a1d4762d7ac95136a1b25f2e9\",\"fileName\":\"image.png\",\"ossId\":\"1961740103248375809\"}}', 0, '', '2025-08-30 18:37:43', 3088);
INSERT INTO `sys_oper_log` VALUES (1962340863954681857, '000000', 'OSS对象存储', 1, 'org.ruoyi.system.controller.system.SysOssController.upload()', 'POST', 1, 'user1', '', '/resource/oss/upload', '127.0.0.1', '内网IP', '', '{\"code\":200,\"msg\":\"操作成功\",\"data\":{\"url\":\"http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/09/01/75f796194617458fba0746140afa391f.png?X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Date=20250901T022455Z&X-Amz-SignedHeaders=host&X-Amz-Expires=120&X-Amz-Credential=LTAI5tLkDnZ9Mk5R1rFzfdkD%2F20250901%2Fbaei%2Fs3%2Faws4_request&X-Amz-Signature=6680f77d561bba5ac91b2fde13c4e7340656592f3001d2ce6377b112f7a2745b\",\"fileName\":\"image.png\",\"ossId\":\"1962340863849824257\"}}', 0, '', '2025-09-01 10:24:55', 3501);
INSERT INTO `sys_oper_log` VALUES (1962340866190245889, '000000', 'OSS对象存储', 1, 'org.ruoyi.system.controller.system.SysOssController.upload()', 'POST', 1, 'user1', '', '/resource/oss/upload', '127.0.0.1', '内网IP', '', '{\"code\":200,\"msg\":\"操作成功\",\"data\":{\"url\":\"http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/09/01/c1aa054891cf4124bd49c8bfbf59cde2.png?X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Date=20250901T022455Z&X-Amz-SignedHeaders=host&X-Amz-Expires=120&X-Amz-Credential=LTAI5tLkDnZ9Mk5R1rFzfdkD%2F20250901%2Fbaei%2Fs3%2Faws4_request&X-Amz-Signature=420b7addcbf7ab55aef32b2ddb9c81ca5b5212c214bdc987f718e90c1752221c\",\"fileName\":\"image.png\",\"ossId\":\"1962340866139914242\"}}', 0, '', '2025-09-01 10:24:56', 3113);
INSERT INTO `sys_oper_log` VALUES (1962340871932248066, '000000', 'OSS对象存储', 1, 'org.ruoyi.system.controller.system.SysOssController.upload()', 'POST', 1, 'user1', '', '/resource/oss/upload', '127.0.0.1', '内网IP', '', '{\"code\":200,\"msg\":\"操作成功\",\"data\":{\"url\":\"http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/09/01/66302b0e329746d1aca3f5f7c1f1fbf5.png?X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Date=20250901T022457Z&X-Amz-SignedHeaders=host&X-Amz-Expires=119&X-Amz-Credential=LTAI5tLkDnZ9Mk5R1rFzfdkD%2F20250901%2Fbaei%2Fs3%2Faws4_request&X-Amz-Signature=1c70812d371687cb4002185e68137f55f58bc2c48fd1c1cd58dff0027dc6d36e\",\"fileName\":\"image.png\",\"ossId\":\"1962340871881916418\"}}', 0, '', '2025-09-01 10:24:57', 3113);
INSERT INTO `sys_oper_log` VALUES (1962685527882760193, '00000', '敏感记录管理', 3, 'org.ruoyi.chat.controller.system.UserSensitiveRecordController.remove()', 'DELETE', 1, 'admin', '', '/system/sensitiveRecord/1962391929849126914', '127.0.0.1', '内网IP', '{}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-09-02 09:14:29', 17);
INSERT INTO `sys_oper_log` VALUES (1962685535063408642, '00000', '敏感记录管理', 3, 'org.ruoyi.chat.controller.system.UserSensitiveRecordController.remove()', 'DELETE', 1, 'admin', '', '/system/sensitiveRecord/1962362617045458945', '127.0.0.1', '内网IP', '{}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-09-02 09:14:31', 5);
INSERT INTO `sys_oper_log` VALUES (1962685542906757122, '00000', '敏感记录管理', 3, 'org.ruoyi.chat.controller.system.UserSensitiveRecordController.remove()', 'DELETE', 1, 'admin', '', '/system/sensitiveRecord/1962360690211590145', '127.0.0.1', '内网IP', '{}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-09-02 09:14:33', 5);
INSERT INTO `sys_oper_log` VALUES (1962804633915158529, '00000', '参数管理', 2, 'org.ruoyi.system.controller.system.SysConfigController.edit()', 'PUT', 1, 'admin', '', '/system/config', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"configId\":100,\"configName\":\"审核模式\",\"configKey\":\"review.mode\",\"configValue\":\"ai\",\"configType\":\"Y\",\"remark\":\"审核模式: volcano=火山云直接拦截, manual=人工审核, ai=AI审核\"}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-09-02 17:07:47', 108);
INSERT INTO `sys_oper_log` VALUES (1962810279762874370, '00000', '菜单管理', 1, 'org.ruoyi.system.controller.system.SysMenuController.add()', 'POST', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":null,\"parentId\":\"1970000000000000001\",\"menuName\":\"待审核查询\",\"orderNum\":1,\"path\":null,\"component\":\"\",\"queryParam\":null,\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"F\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"review:query\",\"icon\":null,\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-09-02 17:30:13', 19);
INSERT INTO `sys_oper_log` VALUES (1962810775147925506, '00000', '菜单管理', 1, 'org.ruoyi.system.controller.system.SysMenuController.add()', 'POST', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":null,\"parentId\":\"1970000000000000001\",\"menuName\":\"review:query\",\"orderNum\":2,\"path\":null,\"component\":\"\",\"queryParam\":null,\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"F\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"查询审核详情\",\"icon\":null,\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-09-02 17:32:11', 7);
INSERT INTO `sys_oper_log` VALUES (1962810817892077569, '00000', '菜单管理', 2, 'org.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":\"1962810775122759681\",\"parentId\":\"1970000000000000001\",\"menuName\":\"查询审核详情\",\"orderNum\":2,\"path\":\"\",\"component\":\"\",\"queryParam\":null,\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"F\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"review:query\",\"icon\":\"#\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-09-02 17:32:21', 7);
INSERT INTO `sys_oper_log` VALUES (1962811094653227010, '00000', '菜单管理', 2, 'org.ruoyi.system.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":\"1962810279683182594\",\"parentId\":\"1970000000000000001\",\"menuName\":\"待审核查询\",\"orderNum\":1,\"path\":\"\",\"component\":\"\",\"queryParam\":null,\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"F\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"review:pending:query\",\"icon\":\"#\",\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-09-02 17:33:27', 5);
INSERT INTO `sys_oper_log` VALUES (1962811257748738049, '00000', '菜单管理', 1, 'org.ruoyi.system.controller.system.SysMenuController.add()', 'POST', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":null,\"parentId\":\"1970000000000000001\",\"menuName\":\"审核操作\",\"orderNum\":3,\"path\":null,\"component\":\"\",\"queryParam\":null,\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"F\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"review:audit\",\"icon\":null,\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-09-02 17:34:06', 7);
INSERT INTO `sys_oper_log` VALUES (1962811352661643266, '00000', '菜单管理', 1, 'org.ruoyi.system.controller.system.SysMenuController.add()', 'POST', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":null,\"parentId\":\"1970000000000000001\",\"menuName\":\"批量审核\",\"orderNum\":4,\"path\":null,\"component\":\"\",\"queryParam\":null,\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"F\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"review:audit:batch\",\"icon\":null,\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-09-02 17:34:28', 5);
INSERT INTO `sys_oper_log` VALUES (1962811488993300482, '00000', '菜单管理', 1, 'org.ruoyi.system.controller.system.SysMenuController.add()', 'POST', 1, 'admin', '', '/system/menu', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"menuId\":null,\"parentId\":\"1970000000000000002\",\"menuName\":\"历史查询\",\"orderNum\":4,\"path\":null,\"component\":\"\",\"queryParam\":null,\"isFrame\":\"1\",\"isCache\":\"0\",\"menuType\":\"F\",\"visible\":\"0\",\"status\":\"0\",\"perms\":\"review:history:query\",\"icon\":null,\"remark\":null}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-09-02 17:35:01', 6);
INSERT INTO `sys_oper_log` VALUES (1962813645402427394, '00000', '角色管理', 2, 'org.ruoyi.system.controller.system.SysRoleController.edit()', 'PUT', 1, 'admin', '', '/system/role', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"roleId\":\"1729685491108446210\",\"roleName\":\"管理员\",\"roleKey\":\"admin\",\"roleSort\":4,\"dataScope\":null,\"menuCheckStrictly\":true,\"deptCheckStrictly\":null,\"status\":\"0\",\"remark\":\"\",\"menuIds\":[\"1942145283536908289\",\"1775500307898949634\",113,1001,1002,1003,1004,1005,1006,1007,1008,1009,1010,1011,1012,1013,1014,1015,1016,1017,1018,1019,1020,1021,1022,1023,1024,1025,1026,1027,1028,1029,1030,1031,1032,1033,1034,1035,1036,1037,1038,1039,1040,1041,1042,1043,1044,1045,1050,\"1898286496441393153\",\"1843281231381852162\",\"1775895273104068611\",\"1775895273104068612\",\"1775895273104068613\",\"1775895273104068614\",\"1775895273104068615\",\"1780240077690507267\",\"1780240077690507268\",\"1780240077690507269\",\"1780240077690507270\",\"1780240077690507271\",\"1780255628576018434\",\"1780255628576018435\",\"1780255628576018436\",\"1780255628576018437\",\"1780255628576018438\",\"1906200030325882882\",\"1906674838461321218\",\"1906674838461321219\",\"1906674838461321220\",\"1906674838461321221\",\"1906674838461321222\",500,501,\"1780240077690507266\",108,100,101,102,103,104,105,106,107,\"1775895273104068610\",\"1780255628576018433\",\"1906674838461321217\",\"1906199640746344450\",\"1941339606765744130\",\"1941340844219641857\",\"1942118855231643649\",\"1941342126623895553\",\"1941342471798337537\",\"1941342594204905473\",\"1941342709548265473\",\"1942119180449587202\",\"1942119393872551937\",\"1942119311563530242\",\"1942119519617785858\",1,\"1941409495647989762\",\"1942863904814829570\",\"1941381198788636673\"],\"deptIds\":null,\"superAdmin\":false}', '', 1, '非Web上下文无法获取Request', '2025-09-02 17:43:35', 61);
INSERT INTO `sys_oper_log` VALUES (1962813662150283265, '00000', '角色管理', 2, 'org.ruoyi.system.controller.system.SysRoleController.edit()', 'PUT', 1, 'admin', '', '/system/role', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"roleId\":\"1729685491108446210\",\"roleName\":\"管理员\",\"roleKey\":\"admin\",\"roleSort\":4,\"dataScope\":null,\"menuCheckStrictly\":true,\"deptCheckStrictly\":null,\"status\":\"0\",\"remark\":\"\",\"menuIds\":[\"1942145283536908289\",\"1775500307898949634\",113,1001,1002,1003,1004,1005,1006,1007,1008,1009,1010,1011,1012,1013,1014,1015,1016,1017,1018,1019,1020,1021,1022,1023,1024,1025,1026,1027,1028,1029,1030,1031,1032,1033,1034,1035,1036,1037,1038,1039,1040,1041,1042,1043,1044,1045,1050,\"1898286496441393153\",\"1843281231381852162\",\"1775895273104068611\",\"1775895273104068612\",\"1775895273104068613\",\"1775895273104068614\",\"1775895273104068615\",\"1780240077690507267\",\"1780240077690507268\",\"1780240077690507269\",\"1780240077690507270\",\"1780240077690507271\",\"1780255628576018434\",\"1780255628576018435\",\"1780255628576018436\",\"1780255628576018437\",\"1780255628576018438\",\"1906200030325882882\",\"1906674838461321218\",\"1906674838461321219\",\"1906674838461321220\",\"1906674838461321221\",\"1906674838461321222\",500,501,\"1780240077690507266\",108,100,101,102,103,104,105,106,107,\"1775895273104068610\",\"1780255628576018433\",\"1906674838461321217\",\"1906199640746344450\",\"1941339606765744130\",\"1941340844219641857\",\"1942118855231643649\",\"1941342126623895553\",\"1941342471798337537\",\"1941342594204905473\",\"1941342709548265473\",\"1942119180449587202\",\"1942119393872551937\",\"1942119311563530242\",\"1942119519617785858\",1,\"1941409495647989762\",\"1942863904814829570\",\"1941381198788636673\"],\"deptIds\":null,\"superAdmin\":false}', '', 1, '非Web上下文无法获取Request', '2025-09-02 17:43:39', 29);
INSERT INTO `sys_oper_log` VALUES (1962814641448964097, '00000', '角色管理', 2, 'org.ruoyi.system.controller.system.SysRoleController.edit()', 'PUT', 1, 'admin', '', '/system/role', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"roleId\":\"1729685491108446210\",\"roleName\":\"管理员\",\"roleKey\":\"admin\",\"roleSort\":4,\"dataScope\":null,\"menuCheckStrictly\":true,\"deptCheckStrictly\":null,\"status\":\"0\",\"remark\":\"\",\"menuIds\":[\"1775500307898949634\",100,1001,1002,1003,1004,1005,1006,1007,\"1929170702299045890\",\"1929170702299045891\",\"1929170702299045892\",\"1929170702299045893\",\"1929170702299045894\",\"1929170702299045895\",\"1775895273104068610\",\"1775895273104068611\",\"1775895273104068612\",\"1775895273104068613\",\"1775895273104068614\",\"1775895273104068615\",\"1942145283536908289\",\"1942389611823820802\",\"1942389839712940034\",\"1942389968427741186\",\"1942390104230916098\",\"1942390212443959298\",\"1942390331176316929\",\"1780240077690507266\",\"1780240077690507267\",\"1780240077690507268\",\"1780240077690507269\",\"1780240077690507270\",\"1780240077690507271\",1756461863882,1756461863883,1756461863884,1756461863885,1756461863886,\"1970000000000000001\",\"1962810279683182594\",\"1962810775122759681\",\"1962811257727766529\",\"1962811352649060354\",\"1961799999000000001\",\"1961799999000000002\",\"1961799999000000003\",\"1961799999000000004\",\"1961799999000000005\",\"1961799999000000006\",\"1970000000000000002\",\"1962811488972328961\",\"1780255628576018433\",\"1780255628576018434\",\"1780255628576018435\",\"1780255628576018436\",\"1780255628576018437\",\"1780255628576018438\",\"1898286496441393153\",\"1906674838461321217\",\"1906674838461321218\",\"1906674838461321219\",\"1906674838461321220\",\"1906674838461321221\",\"1906674838461321222\",\"1843281231381852162\",\"1941339606765744130\",\"1941340844219641857\",\"1941342126623895553\",\"1941342471798337537\",\"1941342594204905473\",\"1941342709548265473\",\"1942118855231643649\",\"1942119180449587202\",\"1942119393872551937\",\"1942119311563530242\",\"1942119519617785858\",1,\"1941409495647989762\",101,1008,1009,1010,1011,1012,102,1013,1014,1015,1016,103,1017,1018,1019,1020,104,1021,1022,1023,1024,1025,113,105,1026,1027,1028,1029,1030,\"1942863904814829570\",\"1941381198788636673\",108,500', '', 1, '非Web上下文无法获取Request', '2025-09-02 17:47:33', 29);
INSERT INTO `sys_oper_log` VALUES (1962814661724229633, '00000', '角色管理', 2, 'org.ruoyi.system.controller.system.SysRoleController.edit()', 'PUT', 1, 'admin', '', '/system/role', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"roleId\":\"1729685491108446210\",\"roleName\":\"管理员\",\"roleKey\":\"admin\",\"roleSort\":4,\"dataScope\":null,\"menuCheckStrictly\":true,\"deptCheckStrictly\":null,\"status\":\"0\",\"remark\":\"\",\"menuIds\":[\"1775500307898949634\",100,1001,1002,1003,1004,1005,1006,1007,\"1929170702299045890\",\"1929170702299045891\",\"1929170702299045892\",\"1929170702299045893\",\"1929170702299045894\",\"1929170702299045895\",\"1775895273104068610\",\"1775895273104068611\",\"1775895273104068612\",\"1775895273104068613\",\"1775895273104068614\",\"1775895273104068615\",\"1942145283536908289\",\"1942389611823820802\",\"1942389839712940034\",\"1942389968427741186\",\"1942390104230916098\",\"1942390212443959298\",\"1942390331176316929\",\"1780240077690507266\",\"1780240077690507267\",\"1780240077690507268\",\"1780240077690507269\",\"1780240077690507270\",\"1780240077690507271\",1756461863882,1756461863883,1756461863884,1756461863885,1756461863886,\"1970000000000000001\",\"1962810279683182594\",\"1962810775122759681\",\"1962811257727766529\",\"1962811352649060354\",\"1961799999000000001\",\"1961799999000000002\",\"1961799999000000003\",\"1961799999000000004\",\"1961799999000000005\",\"1961799999000000006\",\"1970000000000000002\",\"1962811488972328961\",\"1780255628576018433\",\"1780255628576018434\",\"1780255628576018435\",\"1780255628576018436\",\"1780255628576018437\",\"1780255628576018438\",\"1898286496441393153\",\"1906674838461321217\",\"1906674838461321218\",\"1906674838461321219\",\"1906674838461321220\",\"1906674838461321221\",\"1906674838461321222\",\"1843281231381852162\",\"1941339606765744130\",\"1941340844219641857\",\"1941342126623895553\",\"1941342471798337537\",\"1941342594204905473\",\"1941342709548265473\",\"1942118855231643649\",\"1942119180449587202\",\"1942119393872551937\",\"1942119311563530242\",\"1942119519617785858\",1,\"1941409495647989762\",101,1008,1009,1010,1011,1012,102,1013,1014,1015,1016,103,1017,1018,1019,1020,104,1021,1022,1023,1024,1025,113,105,1026,1027,1028,1029,1030,\"1942863904814829570\",\"1941381198788636673\",108,500', '', 1, '非Web上下文无法获取Request', '2025-09-02 17:47:37', 30);
INSERT INTO `sys_oper_log` VALUES (1962837467736358913, '00000', '参数管理', 2, 'org.ruoyi.system.controller.system.SysConfigController.edit()', 'PUT', 1, 'admin', '', '/system/config', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"configId\":100,\"configName\":\"审核模式\",\"configKey\":\"review.mode\",\"configValue\":\"manual\",\"configType\":\"Y\",\"remark\":\"审核模式: volcano=火山云直接拦截, manual=人工审核, ai=AI审核\"}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-09-02 19:18:15', 19);
INSERT INTO `sys_oper_log` VALUES (1962840065537261570, '00000', '参数管理', 2, 'org.ruoyi.system.controller.system.SysConfigController.edit()', 'PUT', 1, 'admin', '', '/system/config', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"configId\":100,\"configName\":\"审核模式\",\"configKey\":\"review.mode\",\"configValue\":\"ai\",\"configType\":\"Y\",\"remark\":\"审核模式: volcano=火山云直接拦截, manual=人工审核, ai=AI审核\"}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-09-02 19:28:34', 8);
INSERT INTO `sys_oper_log` VALUES (1962850393042051073, '00000', '审核管理', 2, 'org.ruoyi.chat.controller.review.ReviewController.auditContent()', 'POST', 1, 'admin', '', '/review/audit/1962837777372463105', '127.0.0.1', '内网IP', '\"1962837777372463105\" {\"approved\":false,\"remark\":\"\"}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-09-02 20:09:36', 24);
INSERT INTO `sys_oper_log` VALUES (1962850906605215746, '00000', '参数管理', 2, 'org.ruoyi.system.controller.system.SysConfigController.edit()', 'PUT', 1, 'admin', '', '/system/config', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"configId\":100,\"configName\":\"审核模式\",\"configKey\":\"review.mode\",\"configValue\":\"manual\",\"configType\":\"Y\",\"remark\":\"审核模式: volcano=火山云直接拦截, manual=人工审核, ai=AI审核\"}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-09-02 20:11:39', 18);
INSERT INTO `sys_oper_log` VALUES (1962851297241718785, '00000', '审核管理', 2, 'org.ruoyi.chat.controller.review.ReviewController.auditContent()', 'POST', 1, 'admin', '', '/review/audit/1962851263540486146', '127.0.0.1', '内网IP', '\"1962851263540486146\" {\"approved\":false,\"remark\":\"VC\"}', '', 1, 'ResponseBodyEmitter has already completed', '2025-09-02 20:13:12', 7);
INSERT INTO `sys_oper_log` VALUES (1962851347065856002, '00000', '审核管理', 2, 'org.ruoyi.chat.controller.review.ReviewController.auditContent()', 'POST', 1, 'admin', '', '/review/audit/1962851263540486146', '127.0.0.1', '内网IP', '\"1962851263540486146\" {\"approved\":false,\"remark\":\"VC\"}', '{\"code\":500,\"msg\":\"该记录已经审核过，无法重复审核\",\"data\":null}', 0, '', '2025-09-02 20:13:24', 3);
INSERT INTO `sys_oper_log` VALUES (1962851422496219138, '00000', '审核管理', 2, 'org.ruoyi.chat.controller.review.ReviewController.auditContent()', 'POST', 1, 'admin', '', '/review/audit/1962851263540486146', '127.0.0.1', '内网IP', '\"1962851263540486146\" {\"approved\":false,\"remark\":\"发多少\"}', '{\"code\":500,\"msg\":\"该记录已经审核过，无法重复审核\",\"data\":null}', 0, '', '2025-09-02 20:13:42', 4);
INSERT INTO `sys_oper_log` VALUES (1962856585390841857, '00000', '审核管理', 2, 'org.ruoyi.chat.controller.review.ReviewController.auditContent()', 'POST', 1, 'admin', '', '/review/audit/1962851263540486146', '127.0.0.1', '内网IP', '\"1962851263540486146\" {\"approved\":false,\"remark\":\"发多少\"}', '{\"code\":500,\"msg\":\"该记录已经审核过，无法重复审核\",\"data\":null}', 0, '', '2025-09-02 20:34:13', 4);
INSERT INTO `sys_oper_log` VALUES (1963051203629801473, '00000', '代码生成', 6, 'org.ruoyi.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin', '', '/tool/gen/importTable', '127.0.0.1', '内网IP', '\"sys_menu\"', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-09-03 09:27:33', 81);
INSERT INTO `sys_oper_log` VALUES (1963075242041630721, '00000', '审核管理', 2, 'org.ruoyi.chat.controller.review.ReviewController.auditContent()', 'POST', 1, 'admin', '', '/review/audit/1963061744196739074', '127.0.0.1', '内网IP', '\"1963061744196739074\" {\"approved\":false,\"remark\":\"\"}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-09-03 11:03:05', 28);
INSERT INTO `sys_oper_log` VALUES (1963078705538519042, '00000', '审核管理', 2, 'org.ruoyi.chat.controller.review.ReviewController.auditContent()', 'POST', 1, 'admin', '', '/review/audit/1963078516551569409', '127.0.0.1', '内网IP', '\"1963078516551569409\" {\"approved\":false,\"remark\":\"就\"}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-09-03 11:16:50', 27);
INSERT INTO `sys_oper_log` VALUES (1963087796998623233, '000000', 'OSS对象存储', 1, 'org.ruoyi.system.controller.system.SysOssController.upload()', 'POST', 1, 'user1', '', '/resource/oss/upload', '127.0.0.1', '内网IP', '', '{\"code\":200,\"msg\":\"操作成功\",\"data\":{\"url\":\"http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/09/03/eb930bf5100f41c1be49f547becea7d0.png?X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Date=20250903T035257Z&X-Amz-SignedHeaders=host&X-Amz-Expires=119&X-Amz-Credential=LTAI5tLkDnZ9Mk5R1rFzfdkD%2F20250903%2Fbaei%2Fs3%2Faws4_request&X-Amz-Signature=b76ba9d48daead74e018ba23589510118ce3ee8683b3dc0606a57d61f716af11\",\"fileName\":\"image.png\",\"ossId\":\"1963087796931514369\"}}', 0, '', '2025-09-03 11:52:58', 3554);
INSERT INTO `sys_oper_log` VALUES (1963087800681222145, '000000', 'OSS对象存储', 1, 'org.ruoyi.system.controller.system.SysOssController.upload()', 'POST', 1, 'user1', '', '/resource/oss/upload', '127.0.0.1', '内网IP', '', '{\"code\":200,\"msg\":\"操作成功\",\"data\":{\"url\":\"http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/09/03/ba63d8a7a0db43258b9f0141197cb814.png?X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Date=20250903T035258Z&X-Amz-SignedHeaders=host&X-Amz-Expires=120&X-Amz-Credential=LTAI5tLkDnZ9Mk5R1rFzfdkD%2F20250903%2Fbaei%2Fs3%2Faws4_request&X-Amz-Signature=e807278faa7e97edf762ea7e79f401b8af7732bafc8a992ada6d9399d73d79d6\",\"fileName\":\"image.png\",\"ossId\":\"1963087800647667713\"}}', 0, '', '2025-09-03 11:52:59', 3092);
INSERT INTO `sys_oper_log` VALUES (1963088429575163906, '000000', 'OSS对象存储', 1, 'org.ruoyi.system.controller.system.SysOssController.upload()', 'POST', 1, 'user1', '', '/resource/oss/upload', '127.0.0.1', '内网IP', '', '{\"code\":200,\"msg\":\"操作成功\",\"data\":{\"url\":\"http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/09/03/26e279946bac4e8aad3916452e8f2cac.png?X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Date=20250903T035528Z&X-Amz-SignedHeaders=host&X-Amz-Expires=120&X-Amz-Credential=LTAI5tLkDnZ9Mk5R1rFzfdkD%2F20250903%2Fbaei%2Fs3%2Faws4_request&X-Amz-Signature=b6b4cfe5c220401b5c175cd10f46cce9aa302d2f1e75cf3e2f852ae6f761ea4b\",\"fileName\":\"image.png\",\"ossId\":\"1963088429541609473\"}}', 0, '', '2025-09-03 11:55:29', 3080);
INSERT INTO `sys_oper_log` VALUES (1963137198677053441, '00000', '审核管理', 2, 'org.ruoyi.chat.controller.review.ReviewController.auditContent()', 'POST', 1, 'admin', '', '/review/audit/1963137130930655234', '127.0.0.1', '内网IP', '\"1963137130930655234\" {\"approved\":false,\"remark\":\"\"}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-09-03 15:09:16', 125);
INSERT INTO `sys_oper_log` VALUES (1963139162919944193, '00000', '审核管理', 2, 'org.ruoyi.chat.controller.review.ReviewController.auditContent()', 'POST', 1, 'admin', '', '/review/audit/1963139080472510466', '127.0.0.1', '内网IP', '\"1963139080472510466\" {\"approved\":false,\"remark\":\"\"}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-09-03 15:17:04', 119);
INSERT INTO `sys_oper_log` VALUES (1963140818277515266, '00000', '审核管理', 2, 'org.ruoyi.chat.controller.review.ReviewController.auditContent()', 'POST', 1, 'admin', '', '/review/audit/1963140677403426818', '127.0.0.1', '内网IP', '\"1963140677403426818\" {\"approved\":false,\"remark\":\"\"}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-09-03 15:23:39', 13);
INSERT INTO `sys_oper_log` VALUES (1963141172901724162, '00000', '参数管理', 2, 'org.ruoyi.system.controller.system.SysConfigController.edit()', 'PUT', 1, 'admin', '', '/system/config', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"configId\":100,\"configName\":\"审核模式\",\"configKey\":\"review.mode\",\"configValue\":\"ai\",\"configType\":\"Y\",\"remark\":\"审核模式: volcano=火山云直接拦截, manual=人工审核, ai=AI审核\"}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-09-03 15:25:04', 12);
INSERT INTO `sys_oper_log` VALUES (1963412105637953537, '00000', '参数管理', 2, 'org.ruoyi.system.controller.system.SysConfigController.edit()', 'PUT', 1, 'admin', '', '/system/config', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"configId\":100,\"configName\":\"审核模式\",\"configKey\":\"review.mode\",\"configValue\":\"manual\",\"configType\":\"Y\",\"remark\":\"审核模式: volcano=火山云直接拦截, manual=人工审核, ai=AI审核\"}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-09-04 09:21:39', 26);
INSERT INTO `sys_oper_log` VALUES (1963412758619783170, '00000', '审核管理', 2, 'org.ruoyi.chat.controller.review.ReviewController.auditContent()', 'POST', 1, 'admin', '', '/review/audit/1963412605594796034', '127.0.0.1', '内网IP', '\"1963412605594796034\" {\"approved\":false,\"remark\":\"\"}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-09-04 09:24:15', 19);
INSERT INTO `sys_oper_log` VALUES (1963444445618135042, '00000', '敏感记录管理', 3, 'org.ruoyi.chat.controller.system.UserSensitiveRecordController.remove()', 'DELETE', 1, 'admin', '', '/system/sensitiveRecord/1963140677403426818', '127.0.0.1', '内网IP', '{}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-09-04 11:30:10', 114);
INSERT INTO `sys_oper_log` VALUES (1963444452945584129, '00000', '敏感记录管理', 3, 'org.ruoyi.chat.controller.system.UserSensitiveRecordController.remove()', 'DELETE', 1, 'admin', '', '/system/sensitiveRecord/1963139661706575874', '127.0.0.1', '内网IP', '{}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-09-04 11:30:11', 15);
INSERT INTO `sys_oper_log` VALUES (1963444459031519233, '00000', '敏感记录管理', 3, 'org.ruoyi.chat.controller.system.UserSensitiveRecordController.remove()', 'DELETE', 1, 'admin', '', '/system/sensitiveRecord/1963139080472510466', '127.0.0.1', '内网IP', '{}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-09-04 11:30:13', 16);
INSERT INTO `sys_oper_log` VALUES (1963444464211484674, '00000', '敏感记录管理', 3, 'org.ruoyi.chat.controller.system.UserSensitiveRecordController.remove()', 'DELETE', 1, 'admin', '', '/system/sensitiveRecord/1963137130930655234', '127.0.0.1', '内网IP', '{}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-09-04 11:30:14', 5);
INSERT INTO `sys_oper_log` VALUES (1963447619628326913, '00000', '敏感词记录', 3, 'org.ruoyi.system.controller.monitor.ChatSensitiveController.remove()', 'DELETE', 1, 'admin', '', '/monitor/chatSensitive/1960631962628243457', '127.0.0.1', '内网IP', '{}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-09-04 11:42:46', 59);
INSERT INTO `sys_oper_log` VALUES (1963447628251815937, '00000', '敏感词记录', 3, 'org.ruoyi.system.controller.monitor.ChatSensitiveController.remove()', 'DELETE', 1, 'admin', '', '/monitor/chatSensitive/1960632079427026945', '127.0.0.1', '内网IP', '{}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-09-04 11:42:48', 15);
INSERT INTO `sys_oper_log` VALUES (1963449677131571202, '00000', '敏感词记录', 3, 'org.ruoyi.system.controller.monitor.ChatSensitiveController.remove()', 'DELETE', 1, 'admin', '', '/monitor/chatSensitive/1960634189451345921', '127.0.0.1', '内网IP', '{}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-09-04 11:50:57', 69);
INSERT INTO `sys_oper_log` VALUES (1963493821216489473, '00000', '聊天模型', 2, 'org.ruoyi.chat.controller.chat.ChatModelController.edit()', 'PUT', 1, 'admin', '', '/system/model', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"id\":\"1940354198175203330\",\"category\":\"chat\",\"modelName\":\"qwenmodel\",\"modelDescribe\":\"qwenmodel\",\"modelPrice\":0.0,\"modelType\":\"2\",\"modelShow\":\"0\",\"systemPrompt\":null,\"apiHost\":\"http://192.168.0.125:8000/v1/chat/completions\",\"apiKey\":\"EMPTY\",\"remark\":\"1231\"}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-09-04 14:46:22', 104);
INSERT INTO `sys_oper_log` VALUES (1963494022484361218, '00000', '参数管理', 2, 'org.ruoyi.system.controller.system.SysConfigController.edit()', 'PUT', 1, 'admin', '', '/system/config', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"configId\":101,\"configName\":\"Kimi API密钥\",\"configKey\":\"review.kimi.api_key\",\"configValue\":\"sk-333333333333333w01hpMvhX8MjKMyj666666666666\",\"configType\":\"Y\",\"remark\":\"Kimi AI审核API密钥\"}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-09-04 14:47:10', 122);
INSERT INTO `sys_oper_log` VALUES (1963494221273399297, '00000', '对象存储配置', 2, 'org.ruoyi.system.controller.system.SysOssConfigController.edit()', 'PUT', 1, 'admin', '', '/resource/oss/config', '127.0.0.1', '内网IP', '{\"createDept\":null,\"createBy\":null,\"createTime\":null,\"updateBy\":null,\"updateTime\":null,\"ossConfigId\":3,\"configKey\":\"aliyun\",\"accessKey\":\"LTAI5tLkD66666666\",\"secretKey\":\"jzPQic666666666\",\"bucketName\":\"digital-human-288\",\"prefix\":\"ai\",\"endpoint\":\"oss-cn-beijing.aliyuncs.com\",\"domain\":\"\",\"isHttps\":\"N\",\"status\":null,\"region\":\"baei\",\"ext1\":null,\"remark\":\"\",\"accessPolicy\":\"0\"}', '{\"code\":200,\"msg\":\"操作成功\",\"data\":null}', 0, '', '2025-09-04 14:47:57', 109);

-- ----------------------------
-- Table structure for sys_oss
-- ----------------------------
DROP TABLE IF EXISTS `sys_oss`;
CREATE TABLE `sys_oss`  (
  `oss_id` bigint(20) NOT NULL COMMENT '对象存储主键',
  `tenant_id` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '000000' COMMENT '租户编号',
  `file_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '' COMMENT '文件名',
  `original_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '' COMMENT '原名',
  `file_suffix` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '' COMMENT '文件后缀名',
  `url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'URL地址',
  `create_dept` bigint(20) NULL DEFAULT NULL COMMENT '创建部门',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `create_by` bigint(20) NULL DEFAULT NULL COMMENT '上传人',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `update_by` bigint(20) NULL DEFAULT NULL COMMENT '更新人',
  `service` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'minio' COMMENT '服务商',
  PRIMARY KEY (`oss_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = 'OSS对象存储表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_oss
-- ----------------------------
INSERT INTO `sys_oss` VALUES (1942868898733576193, '000000', 'ai/2025/07/09/618b8421fb244dc7a873193af6b9636a.jpg', 'login_img.jpg', '.jpg', 'http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/07/09/618b8421fb244dc7a873193af6b9636a.jpg', 103, '2025-07-09 16:50:17', 1, '2025-07-09 16:50:17', 1, 'aliyun');
INSERT INTO `sys_oss` VALUES (1942869184726388737, '000000', 'ai/2025/07/09/b08391cfbba94b8c97dab1936f29ac0f.png', '106f918ecf60f7f3c02951c7a910186.png', '.png', 'http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/07/09/b08391cfbba94b8c97dab1936f29ac0f.png', 103, '2025-07-09 16:51:25', 1, '2025-07-09 16:51:25', 1, 'aliyun');
INSERT INTO `sys_oss` VALUES (1942869591074754561, '000000', 'ai/2025/07/09/633ec10498f64dcc928afab014ff5625.png', '1.png', '.png', 'http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/07/09/633ec10498f64dcc928afab014ff5625.png', 103, '2025-07-09 16:53:02', 1, '2025-07-09 16:53:02', 1, 'aliyun');
INSERT INTO `sys_oss` VALUES (1943546361117609985, '000000', 'ai/2025/07/11/44018c14bc7141e78e0e33a4cfb7edeb.png', '1.png', '.png', 'http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/07/11/44018c14bc7141e78e0e33a4cfb7edeb.png', 103, '2025-07-11 13:42:17', 1, '2025-07-11 13:42:17', 1, 'aliyun');
INSERT INTO `sys_oss` VALUES (1943560368675758081, '000000', 'ai/2025/07/11/951c9f764c0d40889bedc345b3e77b38.png', '1.png', '.png', 'http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/07/11/951c9f764c0d40889bedc345b3e77b38.png', 103, '2025-07-11 14:37:56', 1, '2025-07-11 14:37:56', 1, 'aliyun');
INSERT INTO `sys_oss` VALUES (1943579068757843970, '000000', 'ai/2025/07/11/5bfea7d2c1314c2fad469683ea76eeeb.png', '1.png', '.png', 'http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/07/11/5bfea7d2c1314c2fad469683ea76eeeb.png', 103, '2025-07-11 15:52:15', 1, '2025-07-11 15:52:15', 1, 'aliyun');
INSERT INTO `sys_oss` VALUES (1943586042543218689, '000000', 'ai/2025/07/11/490545b7ad704a098c77045be46da614.png', '1.png', '.png', 'http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/07/11/490545b7ad704a098c77045be46da614.png', 103, '2025-07-11 16:19:57', 1, '2025-07-11 16:19:57', 1, 'aliyun');
INSERT INTO `sys_oss` VALUES (1943595972330950657, '000000', 'ai/2025/07/11/80ab8a9e0a0949419bf7159c4be11d39.png', '1.png', '.png', 'http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/07/11/80ab8a9e0a0949419bf7159c4be11d39.png', 103, '2025-07-11 16:59:25', 1, '2025-07-11 16:59:25', 1, 'aliyun');
INSERT INTO `sys_oss` VALUES (1952538327431991298, '000000', 'ai/2025/08/05/9f88cb71e2574eafb919da1e6d40a437.png', 'image.png', '.png', 'http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/08/05/9f88cb71e2574eafb919da1e6d40a437.png', 103, '2025-08-05 09:13:08', 1, '2025-08-05 09:13:08', 1, 'aliyun');
INSERT INTO `sys_oss` VALUES (1952538384633909250, '000000', 'ai/2025/08/05/f8b5b3d3f7904f43a0985f9787fc2faa.png', 'image.png', '.png', 'http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/08/05/f8b5b3d3f7904f43a0985f9787fc2faa.png', 103, '2025-08-05 09:13:22', 1, '2025-08-05 09:13:22', 1, 'aliyun');
INSERT INTO `sys_oss` VALUES (1952540954177785857, '000000', 'ai/2025/08/05/d9bd44125b2b46b981b12c960f1629bb.png', 'image.png', '.png', 'http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/08/05/d9bd44125b2b46b981b12c960f1629bb.png', 103, '2025-08-05 09:23:35', 1, '2025-08-05 09:23:35', 1, 'aliyun');
INSERT INTO `sys_oss` VALUES (1952541051129122818, '000000', 'ai/2025/08/05/148945ecc01a44fc8e16f454b02eb095.png', 'image.png', '.png', 'http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/08/05/148945ecc01a44fc8e16f454b02eb095.png', 103, '2025-08-05 09:23:58', 1, '2025-08-05 09:23:58', 1, 'aliyun');
INSERT INTO `sys_oss` VALUES (1952541180603092994, '000000', 'ai/2025/08/05/e866b9d8bb1048589f73731003a819df.png', 'image.png', '.png', 'http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/08/05/e866b9d8bb1048589f73731003a819df.png', 103, '2025-08-05 09:24:29', 1, '2025-08-05 09:24:29', 1, 'aliyun');
INSERT INTO `sys_oss` VALUES (1952541195325100033, '000000', 'ai/2025/08/05/edbe04ca11354cbbb2b86890af5532f1.png', 'image.png', '.png', 'http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/08/05/edbe04ca11354cbbb2b86890af5532f1.png', 103, '2025-08-05 09:24:32', 1, '2025-08-05 09:24:32', 1, 'aliyun');
INSERT INTO `sys_oss` VALUES (1952541633348849665, '000000', 'ai/2025/08/05/122cbb821a5e4cf08f663ba5346376e9.png', 'image.png', '.png', 'http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/08/05/122cbb821a5e4cf08f663ba5346376e9.png', 103, '2025-08-05 09:26:17', 1, '2025-08-05 09:26:17', 1, 'aliyun');
INSERT INTO `sys_oss` VALUES (1952541641594851329, '000000', 'ai/2025/08/05/b76c623a87f54dc4bf8438b3a36b852a.png', 'image.png', '.png', 'http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/08/05/b76c623a87f54dc4bf8438b3a36b852a.png', 103, '2025-08-05 09:26:18', 1, '2025-08-05 09:26:18', 1, 'aliyun');
INSERT INTO `sys_oss` VALUES (1952541709337055233, '000000', 'ai/2025/08/05/3bdc610798864c5392cedff8fa0f78d1.png', 'image.png', '.png', 'http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/08/05/3bdc610798864c5392cedff8fa0f78d1.png', 103, '2025-08-05 09:26:35', 1, '2025-08-05 09:26:35', 1, 'aliyun');
INSERT INTO `sys_oss` VALUES (1952541817717870593, '000000', 'ai/2025/08/05/31aa990fbedb48db9989ee5fb7bffa5f.png', 'image.png', '.png', 'http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/08/05/31aa990fbedb48db9989ee5fb7bffa5f.png', 103, '2025-08-05 09:27:00', 1, '2025-08-05 09:27:00', 1, 'aliyun');
INSERT INTO `sys_oss` VALUES (1952541826089701377, '000000', 'ai/2025/08/05/b229ff6b6af64a6ea0419e95e7824293.png', 'image.png', '.png', 'http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/08/05/b229ff6b6af64a6ea0419e95e7824293.png', 103, '2025-08-05 09:27:02', 1, '2025-08-05 09:27:02', 1, 'aliyun');
INSERT INTO `sys_oss` VALUES (1952541892854632449, '000000', 'ai/2025/08/05/f5253d7e2e1b4c2ebcea3310f3372da9.png', 'image.png', '.png', 'http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/08/05/f5253d7e2e1b4c2ebcea3310f3372da9.png', 103, '2025-08-05 09:27:18', 1, '2025-08-05 09:27:18', 1, 'aliyun');
INSERT INTO `sys_oss` VALUES (1952541988228911106, '000000', 'ai/2025/08/05/3bb0b7b44220415990a486168d70536b.png', 'image.png', '.png', 'http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/08/05/3bb0b7b44220415990a486168d70536b.png', 103, '2025-08-05 09:27:41', 1, '2025-08-05 09:27:41', 1, 'aliyun');
INSERT INTO `sys_oss` VALUES (1952542099990335490, '000000', 'ai/2025/08/05/72bcb00a817d4a8ab7ef6148f6b69e1d.png', 'image.png', '.png', 'http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/08/05/72bcb00a817d4a8ab7ef6148f6b69e1d.png', 103, '2025-08-05 09:28:08', 1, '2025-08-05 09:28:08', 1, 'aliyun');
INSERT INTO `sys_oss` VALUES (1952542107019988993, '000000', 'ai/2025/08/05/789ab8763fc145c7b26891f722133f7f.png', 'image.png', '.png', 'http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/08/05/789ab8763fc145c7b26891f722133f7f.png', 103, '2025-08-05 09:28:09', 1, '2025-08-05 09:28:09', 1, 'aliyun');
INSERT INTO `sys_oss` VALUES (1952542420229640194, '000000', 'ai/2025/08/05/5f6d49f633b5474ca5392083541f6d98.png', 'image.png', '.png', 'http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/08/05/5f6d49f633b5474ca5392083541f6d98.png', 103, '2025-08-05 09:29:24', 1, '2025-08-05 09:29:24', 1, 'aliyun');
INSERT INTO `sys_oss` VALUES (1952542444279779329, '000000', 'ai/2025/08/05/7861a6cd0312475fa0576315451ddbb3.png', 'image.png', '.png', 'http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/08/05/7861a6cd0312475fa0576315451ddbb3.png', 103, '2025-08-05 09:29:30', 1, '2025-08-05 09:29:30', 1, 'aliyun');
INSERT INTO `sys_oss` VALUES (1952543131919142913, '000000', 'ai/2025/08/05/fda26036854a4e75b2ca4a95d6c57676.png', 'image.png', '.png', 'http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/08/05/fda26036854a4e75b2ca4a95d6c57676.png', 103, '2025-08-05 09:32:14', 1, '2025-08-05 09:32:14', 1, 'aliyun');
INSERT INTO `sys_oss` VALUES (1953012015797329922, '000000', 'ai/2025/08/06/cbca1daa8af049249a8911d9a8ade467.png', 'image.png', '.png', 'http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/08/06/cbca1daa8af049249a8911d9a8ade467.png', 103, '2025-08-06 16:35:24', 1, '2025-08-06 16:35:24', 1, 'aliyun');
INSERT INTO `sys_oss` VALUES (1958450320588369921, '000000', 'ai/2025/08/21/03d5f37ea8834178a90ae8d6507cb29b.png', 'image.png', '.png', 'http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/08/21/03d5f37ea8834178a90ae8d6507cb29b.png', NULL, '2025-08-21 16:45:17', NULL, '2025-08-21 16:45:17', NULL, 'aliyun');
INSERT INTO `sys_oss` VALUES (1958450387575599105, '000000', 'ai/2025/08/21/493f2e184d5e4ffa94bedcadfe4725f9.png', 'image.png', '.png', 'http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/08/21/493f2e184d5e4ffa94bedcadfe4725f9.png', 103, '2025-08-21 16:45:33', 1, '2025-08-21 16:45:33', 1, 'aliyun');
INSERT INTO `sys_oss` VALUES (1958450479162421249, '000000', 'ai/2025/08/21/8d0db07ec5804b3790d7c5be2ae3e3f5.png', 'image.png', '.png', 'http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/08/21/8d0db07ec5804b3790d7c5be2ae3e3f5.png', 103, '2025-08-21 16:45:55', 1, '2025-08-21 16:45:55', 1, 'aliyun');
INSERT INTO `sys_oss` VALUES (1960241407133990915, '000000', 'ai/2025/08/26/d764ef29f6084a4aacd01090482164b6.png', 'image.png', '.png', 'http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/08/26/d764ef29f6084a4aacd01090482164b6.png', 103, '2025-08-26 15:22:26', 1, '2025-08-26 15:22:26', 1, 'aliyun');
INSERT INTO `sys_oss` VALUES (1960241599514132481, '000000', 'ai/2025/08/26/a51e1e2766be4be1b1954399ca82bc58.png', 'image.png', '.png', 'http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/08/26/a51e1e2766be4be1b1954399ca82bc58.png', 103, '2025-08-26 15:23:12', 1, '2025-08-26 15:23:12', 1, 'aliyun');
INSERT INTO `sys_oss` VALUES (1960241799586627586, '000000', 'ai/2025/08/26/9bebd63e54664ef083a4d4adf22b3d58.png', 'image.png', '.png', 'http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/08/26/9bebd63e54664ef083a4d4adf22b3d58.png', 103, '2025-08-26 15:23:59', 1, '2025-08-26 15:23:59', 1, 'aliyun');
INSERT INTO `sys_oss` VALUES (1960242454044852226, '000000', 'ai/2025/08/26/ddebe35b16a0415a9f45095dcef04613.png', 'image.png', '.png', 'http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/08/26/ddebe35b16a0415a9f45095dcef04613.png', 103, '2025-08-26 15:26:35', 1, '2025-08-26 15:26:35', 1, 'aliyun');
INSERT INTO `sys_oss` VALUES (1960243013149769730, '000000', 'ai/2025/08/26/2808de28bc72450cbf577b2f4ac54120.png', 'image.png', '.png', 'http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/08/26/2808de28bc72450cbf577b2f4ac54120.png', 103, '2025-08-26 15:28:49', 1, '2025-08-26 15:28:49', 1, 'aliyun');
INSERT INTO `sys_oss` VALUES (1960243364917657602, '000000', 'ai/2025/08/26/cb08908e3c9c43f7afb47e1f0689404d.png', 'image.png', '.png', 'http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/08/26/cb08908e3c9c43f7afb47e1f0689404d.png', 103, '2025-08-26 15:30:12', 1, '2025-08-26 15:30:12', 1, 'aliyun');
INSERT INTO `sys_oss` VALUES (1961740100786319362, '000000', 'ai/2025/08/30/26ec81a875b440bca9c21f82c1bbc792.png', 'image.png', '.png', 'http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/08/30/26ec81a875b440bca9c21f82c1bbc792.png', 103, '2025-08-30 18:37:42', 1960980405364572162, '2025-08-30 18:37:42', 1960980405364572162, 'aliyun');
INSERT INTO `sys_oss` VALUES (1961740103248375809, '000000', 'ai/2025/08/30/eb86b72809fd4d57a6d6c2c5271a6b21.png', 'image.png', '.png', 'http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/08/30/eb86b72809fd4d57a6d6c2c5271a6b21.png', 103, '2025-08-30 18:37:43', 1960980405364572162, '2025-08-30 18:37:43', 1960980405364572162, 'aliyun');
INSERT INTO `sys_oss` VALUES (1962340863849824257, '000000', 'ai/2025/09/01/75f796194617458fba0746140afa391f.png', 'image.png', '.png', 'http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/09/01/75f796194617458fba0746140afa391f.png', 103, '2025-09-01 10:24:55', 1960980405364572162, '2025-09-01 10:24:55', 1960980405364572162, 'aliyun');
INSERT INTO `sys_oss` VALUES (1962340866139914242, '000000', 'ai/2025/09/01/c1aa054891cf4124bd49c8bfbf59cde2.png', 'image.png', '.png', 'http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/09/01/c1aa054891cf4124bd49c8bfbf59cde2.png', 103, '2025-09-01 10:24:56', 1960980405364572162, '2025-09-01 10:24:56', 1960980405364572162, 'aliyun');
INSERT INTO `sys_oss` VALUES (1962340871881916418, '000000', 'ai/2025/09/01/66302b0e329746d1aca3f5f7c1f1fbf5.png', 'image.png', '.png', 'http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/09/01/66302b0e329746d1aca3f5f7c1f1fbf5.png', 103, '2025-09-01 10:24:57', 1960980405364572162, '2025-09-01 10:24:57', 1960980405364572162, 'aliyun');
INSERT INTO `sys_oss` VALUES (1963087796931514369, '000000', 'ai/2025/09/03/eb930bf5100f41c1be49f547becea7d0.png', 'image.png', '.png', 'http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/09/03/eb930bf5100f41c1be49f547becea7d0.png', 103, '2025-09-03 11:52:58', 1960980405364572162, '2025-09-03 11:52:58', 1960980405364572162, 'aliyun');
INSERT INTO `sys_oss` VALUES (1963087800647667713, '000000', 'ai/2025/09/03/ba63d8a7a0db43258b9f0141197cb814.png', 'image.png', '.png', 'http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/09/03/ba63d8a7a0db43258b9f0141197cb814.png', 103, '2025-09-03 11:52:59', 1960980405364572162, '2025-09-03 11:52:59', 1960980405364572162, 'aliyun');
INSERT INTO `sys_oss` VALUES (1963088429541609473, '000000', 'ai/2025/09/03/26e279946bac4e8aad3916452e8f2cac.png', 'image.png', '.png', 'http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/09/03/26e279946bac4e8aad3916452e8f2cac.png', 103, '2025-09-03 11:55:29', 1960980405364572162, '2025-09-03 11:55:29', 1960980405364572162, 'aliyun');

-- ----------------------------
-- Table structure for sys_oss_config
-- ----------------------------
DROP TABLE IF EXISTS `sys_oss_config`;
CREATE TABLE `sys_oss_config`  (
  `oss_config_id` bigint(20) NOT NULL COMMENT '主建',
  `tenant_id` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '000000' COMMENT '租户编号',
  `config_key` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '' COMMENT '配置key',
  `access_key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT 'accessKey',
  `secret_key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '秘钥',
  `bucket_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '桶名称',
  `prefix` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '前缀',
  `endpoint` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '访问站点',
  `domain` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '自定义域名',
  `is_https` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'N' COMMENT '是否https（Y=是,N=否）',
  `region` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '域',
  `access_policy` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '1' COMMENT '桶权限类型(0=private 1=public 2=custom)',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '1' COMMENT '是否默认（0=是,1=否）',
  `ext1` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '扩展字段',
  `create_dept` bigint(20) NULL DEFAULT NULL COMMENT '创建部门',
  `create_by` bigint(20) NULL DEFAULT NULL COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` bigint(20) NULL DEFAULT NULL COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`oss_config_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '对象存储配置表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_oss_config
-- ----------------------------
INSERT INTO `sys_oss_config` VALUES (1, '000000', 'minio', 'ruoyi', 'ruoyi123', 'ruoyi', '', '127.0.0.1:9000', '', 'N', '', '1', '1', '', 103, 1, '2023-05-14 15:19:42', 1, '2025-03-26 16:25:55', NULL);
INSERT INTO `sys_oss_config` VALUES (2, '000000', 'qiniu', 'ruoyi', 'ruoyi123', 'ruoyi', '', 's3-cn-north-1.qiniucs.com', '', 'N', '', '1', '1', '', 103, 1, '2023-05-14 15:19:42', 1, '2025-05-23 14:31:40', NULL);
INSERT INTO `sys_oss_config` VALUES (3, '000000', 'aliyun', 'LTAI5tLkD66666666', 'jzPQic666666666', 'digital-human-288', 'ai', 'oss-cn-beijing.aliyuncs.com', '', 'N', 'baei', '0', '0', '', 103, 1, '2023-05-14 15:19:42', 1, '2025-09-04 14:47:57', '');
INSERT INTO `sys_oss_config` VALUES (4, '000000', 'qcloud', 'xx', 'xx', 'xxx', '', 'cos.ap-guangzhou.myqcloud.com', '', 'Y', 'ap-guangzhou', '1', '1', '', 103, 1, '2023-05-14 15:19:42', 1, '2025-07-09 16:31:18', '');

-- ----------------------------
-- Table structure for sys_post
-- ----------------------------
DROP TABLE IF EXISTS `sys_post`;
CREATE TABLE `sys_post`  (
  `post_id` bigint(20) NOT NULL COMMENT '岗位ID',
  `tenant_id` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '000000' COMMENT '租户编号',
  `post_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '岗位编码',
  `post_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '岗位名称',
  `post_sort` int(11) NOT NULL COMMENT '显示顺序',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '状态（0正常 1停用）',
  `create_dept` bigint(20) NULL DEFAULT NULL COMMENT '创建部门',
  `create_by` bigint(20) NULL DEFAULT NULL COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` bigint(20) NULL DEFAULT NULL COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`post_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '岗位信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_post
-- ----------------------------
INSERT INTO `sys_post` VALUES (1, '000000', 'ceo', '董事长', 1, '0', 103, 1, '2023-05-14 15:19:39', NULL, NULL, '');
INSERT INTO `sys_post` VALUES (2, '000000', 'se', '项目经理', 2, '0', 103, 1, '2023-05-14 15:19:39', NULL, NULL, '');
INSERT INTO `sys_post` VALUES (3, '000000', 'hr', '人力资源', 3, '0', 103, 1, '2023-05-14 15:19:39', NULL, NULL, '');
INSERT INTO `sys_post` VALUES (4, '000000', 'user', '普通员工', 4, '0', 103, 1, '2023-05-14 15:19:39', NULL, NULL, '');

-- ----------------------------
-- Table structure for sys_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_role`;
CREATE TABLE `sys_role`  (
  `role_id` bigint(20) NOT NULL COMMENT '角色ID',
  `tenant_id` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '000000' COMMENT '租户编号',
  `role_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '角色名称',
  `role_key` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '角色权限字符串',
  `role_sort` int(11) NOT NULL COMMENT '显示顺序',
  `data_scope` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '1' COMMENT '数据范围（1：全部数据权限 2：自定数据权限 3：本部门数据权限 4：本部门及以下数据权限）',
  `menu_check_strictly` tinyint(1) NULL DEFAULT 1 COMMENT '菜单树选择项是否关联显示',
  `dept_check_strictly` tinyint(1) NULL DEFAULT 1 COMMENT '部门树选择项是否关联显示',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '角色状态（0正常 1停用）',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `create_dept` bigint(20) NULL DEFAULT NULL COMMENT '创建部门',
  `create_by` bigint(20) NULL DEFAULT NULL COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` bigint(20) NULL DEFAULT NULL COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`role_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '角色信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_role
-- ----------------------------
INSERT INTO `sys_role` VALUES (1, '000000', '超级管理员', 'superadmin', 1, '1', 1, 1, '0', '0', 103, 1, '2023-05-14 15:19:39', NULL, NULL, '超级管理员');
INSERT INTO `sys_role` VALUES (2, '000000', '普通角色', 'common', 2, '2', 0, 1, '0', '0', 103, 1, '2023-05-14 15:19:39', 1, '2025-03-31 19:41:35', '普通角色');
INSERT INTO `sys_role` VALUES (3, '000000', '本部门及以下', 'test1', 3, '4', 1, 1, '0', '0', 103, 1, '2023-05-14 15:20:00', 1, '2025-03-17 09:29:25', NULL);
INSERT INTO `sys_role` VALUES (4, '000000', '仅本人', 'test2', 4, '5', 1, 1, '0', '0', 103, 1, '2023-05-14 15:20:00', 1, '2025-03-24 10:56:45', NULL);
INSERT INTO `sys_role` VALUES (1661661183933177857, '000000', '小程序管理员', 'xcxadmin', 1, '1', 1, 1, '0', '0', 103, 1, '2023-05-25 17:11:13', 1, '2025-03-31 19:45:38', '');
INSERT INTO `sys_role` VALUES (1729685491108446210, '911866', '管理员', 'admin', 4, '1', 1, 1, '0', '0', 103, 1, '2023-11-29 10:15:32', 1, '2025-09-02 17:47:37', '');

-- ----------------------------
-- Table structure for sys_role_dept
-- ----------------------------
DROP TABLE IF EXISTS `sys_role_dept`;
CREATE TABLE `sys_role_dept`  (
  `role_id` bigint(20) NOT NULL COMMENT '角色ID',
  `dept_id` bigint(20) NOT NULL COMMENT '部门ID',
  PRIMARY KEY (`role_id`, `dept_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '角色和部门关联表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_role_dept
-- ----------------------------
INSERT INTO `sys_role_dept` VALUES (2, 100);
INSERT INTO `sys_role_dept` VALUES (2, 101);
INSERT INTO `sys_role_dept` VALUES (2, 105);

-- ----------------------------
-- Table structure for sys_role_menu
-- ----------------------------
DROP TABLE IF EXISTS `sys_role_menu`;
CREATE TABLE `sys_role_menu`  (
  `role_id` bigint(20) NOT NULL COMMENT '角色ID',
  `menu_id` bigint(20) NOT NULL COMMENT '菜单ID',
  PRIMARY KEY (`role_id`, `menu_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '角色和菜单关联表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_role_menu
-- ----------------------------
INSERT INTO `sys_role_menu` VALUES (1, 1961799999000000001);
INSERT INTO `sys_role_menu` VALUES (1, 1961799999000000002);
INSERT INTO `sys_role_menu` VALUES (1, 1961799999000000003);
INSERT INTO `sys_role_menu` VALUES (1, 1961799999000000004);
INSERT INTO `sys_role_menu` VALUES (1, 1961799999000000005);
INSERT INTO `sys_role_menu` VALUES (1, 1961799999000000006);
INSERT INTO `sys_role_menu` VALUES (1, 1962810279683182594);
INSERT INTO `sys_role_menu` VALUES (1, 1962810775122759681);
INSERT INTO `sys_role_menu` VALUES (1, 1962811257727766529);
INSERT INTO `sys_role_menu` VALUES (1, 1962811352649060354);
INSERT INTO `sys_role_menu` VALUES (1, 1962811488972328961);
INSERT INTO `sys_role_menu` VALUES (1, 1970000000000000001);
INSERT INTO `sys_role_menu` VALUES (1, 1970000000000000002);
INSERT INTO `sys_role_menu` VALUES (2, 1);
INSERT INTO `sys_role_menu` VALUES (2, 100);
INSERT INTO `sys_role_menu` VALUES (2, 101);
INSERT INTO `sys_role_menu` VALUES (2, 102);
INSERT INTO `sys_role_menu` VALUES (2, 103);
INSERT INTO `sys_role_menu` VALUES (2, 104);
INSERT INTO `sys_role_menu` VALUES (2, 105);
INSERT INTO `sys_role_menu` VALUES (2, 106);
INSERT INTO `sys_role_menu` VALUES (2, 107);
INSERT INTO `sys_role_menu` VALUES (2, 108);
INSERT INTO `sys_role_menu` VALUES (2, 113);
INSERT INTO `sys_role_menu` VALUES (2, 500);
INSERT INTO `sys_role_menu` VALUES (2, 501);
INSERT INTO `sys_role_menu` VALUES (2, 1001);
INSERT INTO `sys_role_menu` VALUES (2, 1002);
INSERT INTO `sys_role_menu` VALUES (2, 1003);
INSERT INTO `sys_role_menu` VALUES (2, 1004);
INSERT INTO `sys_role_menu` VALUES (2, 1005);
INSERT INTO `sys_role_menu` VALUES (2, 1006);
INSERT INTO `sys_role_menu` VALUES (2, 1007);
INSERT INTO `sys_role_menu` VALUES (2, 1008);
INSERT INTO `sys_role_menu` VALUES (2, 1009);
INSERT INTO `sys_role_menu` VALUES (2, 1010);
INSERT INTO `sys_role_menu` VALUES (2, 1011);
INSERT INTO `sys_role_menu` VALUES (2, 1012);
INSERT INTO `sys_role_menu` VALUES (2, 1013);
INSERT INTO `sys_role_menu` VALUES (2, 1014);
INSERT INTO `sys_role_menu` VALUES (2, 1015);
INSERT INTO `sys_role_menu` VALUES (2, 1016);
INSERT INTO `sys_role_menu` VALUES (2, 1017);
INSERT INTO `sys_role_menu` VALUES (2, 1018);
INSERT INTO `sys_role_menu` VALUES (2, 1019);
INSERT INTO `sys_role_menu` VALUES (2, 1020);
INSERT INTO `sys_role_menu` VALUES (2, 1021);
INSERT INTO `sys_role_menu` VALUES (2, 1022);
INSERT INTO `sys_role_menu` VALUES (2, 1023);
INSERT INTO `sys_role_menu` VALUES (2, 1024);
INSERT INTO `sys_role_menu` VALUES (2, 1025);
INSERT INTO `sys_role_menu` VALUES (2, 1026);
INSERT INTO `sys_role_menu` VALUES (2, 1027);
INSERT INTO `sys_role_menu` VALUES (2, 1028);
INSERT INTO `sys_role_menu` VALUES (2, 1029);
INSERT INTO `sys_role_menu` VALUES (2, 1030);
INSERT INTO `sys_role_menu` VALUES (2, 1031);
INSERT INTO `sys_role_menu` VALUES (2, 1032);
INSERT INTO `sys_role_menu` VALUES (2, 1033);
INSERT INTO `sys_role_menu` VALUES (2, 1034);
INSERT INTO `sys_role_menu` VALUES (2, 1035);
INSERT INTO `sys_role_menu` VALUES (2, 1036);
INSERT INTO `sys_role_menu` VALUES (2, 1037);
INSERT INTO `sys_role_menu` VALUES (2, 1038);
INSERT INTO `sys_role_menu` VALUES (2, 1039);
INSERT INTO `sys_role_menu` VALUES (2, 1040);
INSERT INTO `sys_role_menu` VALUES (2, 1041);
INSERT INTO `sys_role_menu` VALUES (2, 1042);
INSERT INTO `sys_role_menu` VALUES (2, 1043);
INSERT INTO `sys_role_menu` VALUES (2, 1044);
INSERT INTO `sys_role_menu` VALUES (2, 1045);
INSERT INTO `sys_role_menu` VALUES (2, 1050);
INSERT INTO `sys_role_menu` VALUES (2, 1775500307898949634);
INSERT INTO `sys_role_menu` VALUES (2, 1775895273104068610);
INSERT INTO `sys_role_menu` VALUES (2, 1775895273104068611);
INSERT INTO `sys_role_menu` VALUES (2, 1775895273104068612);
INSERT INTO `sys_role_menu` VALUES (2, 1775895273104068613);
INSERT INTO `sys_role_menu` VALUES (2, 1775895273104068614);
INSERT INTO `sys_role_menu` VALUES (2, 1775895273104068615);
INSERT INTO `sys_role_menu` VALUES (2, 1780240077690507266);
INSERT INTO `sys_role_menu` VALUES (2, 1780240077690507267);
INSERT INTO `sys_role_menu` VALUES (2, 1780240077690507268);
INSERT INTO `sys_role_menu` VALUES (2, 1780240077690507269);
INSERT INTO `sys_role_menu` VALUES (2, 1780240077690507270);
INSERT INTO `sys_role_menu` VALUES (2, 1780240077690507271);
INSERT INTO `sys_role_menu` VALUES (2, 1780255628576018433);
INSERT INTO `sys_role_menu` VALUES (2, 1780255628576018434);
INSERT INTO `sys_role_menu` VALUES (2, 1780255628576018435);
INSERT INTO `sys_role_menu` VALUES (2, 1780255628576018436);
INSERT INTO `sys_role_menu` VALUES (2, 1780255628576018437);
INSERT INTO `sys_role_menu` VALUES (2, 1780255628576018438);
INSERT INTO `sys_role_menu` VALUES (2, 1786379590171156481);
INSERT INTO `sys_role_menu` VALUES (2, 1786379590171156482);
INSERT INTO `sys_role_menu` VALUES (2, 1786379590171156483);
INSERT INTO `sys_role_menu` VALUES (2, 1786379590171156484);
INSERT INTO `sys_role_menu` VALUES (2, 1786379590171156485);
INSERT INTO `sys_role_menu` VALUES (2, 1786379590171156486);
INSERT INTO `sys_role_menu` VALUES (2, 1787078000285122561);
INSERT INTO `sys_role_menu` VALUES (2, 1810594719028834305);
INSERT INTO `sys_role_menu` VALUES (2, 1810594719028834306);
INSERT INTO `sys_role_menu` VALUES (2, 1810594719028834307);
INSERT INTO `sys_role_menu` VALUES (2, 1810594719028834308);
INSERT INTO `sys_role_menu` VALUES (2, 1810594719028834309);
INSERT INTO `sys_role_menu` VALUES (2, 1810594719028834310);
INSERT INTO `sys_role_menu` VALUES (2, 1843281231381852162);
INSERT INTO `sys_role_menu` VALUES (2, 1860690448695549953);
INSERT INTO `sys_role_menu` VALUES (2, 1898286496441393153);
INSERT INTO `sys_role_menu` VALUES (2, 1900172314827739137);
INSERT INTO `sys_role_menu` VALUES (2, 1902184523796742145);
INSERT INTO `sys_role_menu` VALUES (2, 1906199640746344450);
INSERT INTO `sys_role_menu` VALUES (2, 1906200030325882882);
INSERT INTO `sys_role_menu` VALUES (2, 1906336170039103490);
INSERT INTO `sys_role_menu` VALUES (2, 1906336170039103491);
INSERT INTO `sys_role_menu` VALUES (2, 1906336170039103492);
INSERT INTO `sys_role_menu` VALUES (2, 1906336170039103493);
INSERT INTO `sys_role_menu` VALUES (2, 1906336170039103494);
INSERT INTO `sys_role_menu` VALUES (2, 1906336170039103495);
INSERT INTO `sys_role_menu` VALUES (2, 1906358690184294402);
INSERT INTO `sys_role_menu` VALUES (2, 1906358690184294403);
INSERT INTO `sys_role_menu` VALUES (2, 1906358690184294404);
INSERT INTO `sys_role_menu` VALUES (2, 1906358690184294405);
INSERT INTO `sys_role_menu` VALUES (2, 1906358690184294406);
INSERT INTO `sys_role_menu` VALUES (2, 1906358690184294407);
INSERT INTO `sys_role_menu` VALUES (3, 1);
INSERT INTO `sys_role_menu` VALUES (3, 100);
INSERT INTO `sys_role_menu` VALUES (3, 101);
INSERT INTO `sys_role_menu` VALUES (3, 102);
INSERT INTO `sys_role_menu` VALUES (3, 103);
INSERT INTO `sys_role_menu` VALUES (3, 104);
INSERT INTO `sys_role_menu` VALUES (3, 105);
INSERT INTO `sys_role_menu` VALUES (3, 106);
INSERT INTO `sys_role_menu` VALUES (3, 107);
INSERT INTO `sys_role_menu` VALUES (3, 108);
INSERT INTO `sys_role_menu` VALUES (3, 500);
INSERT INTO `sys_role_menu` VALUES (3, 501);
INSERT INTO `sys_role_menu` VALUES (3, 1001);
INSERT INTO `sys_role_menu` VALUES (3, 1002);
INSERT INTO `sys_role_menu` VALUES (3, 1003);
INSERT INTO `sys_role_menu` VALUES (3, 1004);
INSERT INTO `sys_role_menu` VALUES (3, 1005);
INSERT INTO `sys_role_menu` VALUES (3, 1006);
INSERT INTO `sys_role_menu` VALUES (3, 1007);
INSERT INTO `sys_role_menu` VALUES (3, 1008);
INSERT INTO `sys_role_menu` VALUES (3, 1009);
INSERT INTO `sys_role_menu` VALUES (3, 1010);
INSERT INTO `sys_role_menu` VALUES (3, 1011);
INSERT INTO `sys_role_menu` VALUES (3, 1012);
INSERT INTO `sys_role_menu` VALUES (3, 1013);
INSERT INTO `sys_role_menu` VALUES (3, 1014);
INSERT INTO `sys_role_menu` VALUES (3, 1015);
INSERT INTO `sys_role_menu` VALUES (3, 1016);
INSERT INTO `sys_role_menu` VALUES (3, 1017);
INSERT INTO `sys_role_menu` VALUES (3, 1018);
INSERT INTO `sys_role_menu` VALUES (3, 1019);
INSERT INTO `sys_role_menu` VALUES (3, 1020);
INSERT INTO `sys_role_menu` VALUES (3, 1021);
INSERT INTO `sys_role_menu` VALUES (3, 1022);
INSERT INTO `sys_role_menu` VALUES (3, 1023);
INSERT INTO `sys_role_menu` VALUES (3, 1024);
INSERT INTO `sys_role_menu` VALUES (3, 1025);
INSERT INTO `sys_role_menu` VALUES (3, 1026);
INSERT INTO `sys_role_menu` VALUES (3, 1027);
INSERT INTO `sys_role_menu` VALUES (3, 1028);
INSERT INTO `sys_role_menu` VALUES (3, 1029);
INSERT INTO `sys_role_menu` VALUES (3, 1030);
INSERT INTO `sys_role_menu` VALUES (3, 1031);
INSERT INTO `sys_role_menu` VALUES (3, 1032);
INSERT INTO `sys_role_menu` VALUES (3, 1033);
INSERT INTO `sys_role_menu` VALUES (3, 1034);
INSERT INTO `sys_role_menu` VALUES (3, 1035);
INSERT INTO `sys_role_menu` VALUES (3, 1036);
INSERT INTO `sys_role_menu` VALUES (3, 1037);
INSERT INTO `sys_role_menu` VALUES (3, 1038);
INSERT INTO `sys_role_menu` VALUES (3, 1039);
INSERT INTO `sys_role_menu` VALUES (3, 1040);
INSERT INTO `sys_role_menu` VALUES (3, 1041);
INSERT INTO `sys_role_menu` VALUES (3, 1042);
INSERT INTO `sys_role_menu` VALUES (3, 1043);
INSERT INTO `sys_role_menu` VALUES (3, 1044);
INSERT INTO `sys_role_menu` VALUES (3, 1045);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 100);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 101);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 102);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 103);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 104);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 105);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 106);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 107);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 108);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 113);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 500);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 501);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1001);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1002);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1003);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1004);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1005);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1006);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1007);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1008);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1009);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1010);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1011);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1012);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1013);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1014);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1015);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1016);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1017);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1018);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1019);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1020);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1021);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1022);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1023);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1024);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1025);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1026);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1027);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1028);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1029);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1030);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1031);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1032);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1033);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1034);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1035);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1036);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1037);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1038);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1039);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1040);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1041);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1042);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1043);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1044);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1045);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1050);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1775500307898949634);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1775895273104068610);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1775895273104068611);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1775895273104068612);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1775895273104068613);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1775895273104068614);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1775895273104068615);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1780240077690507266);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1780240077690507267);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1780240077690507268);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1780240077690507269);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1780240077690507270);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1780240077690507271);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1780255628576018433);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1780255628576018434);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1780255628576018435);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1780255628576018436);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1780255628576018437);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1780255628576018438);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1786379590171156481);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1786379590171156482);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1786379590171156483);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1786379590171156484);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1786379590171156485);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1786379590171156486);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1787078000285122561);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1810594719028834305);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1810594719028834306);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1810594719028834307);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1810594719028834308);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1810594719028834309);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1810594719028834310);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1843281231381852162);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1898286496441393153);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1900172314827739137);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1902184523796742145);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1906199640746344450);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1906200030325882882);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1906336170039103490);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1906336170039103491);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1906336170039103492);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1906336170039103493);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1906336170039103494);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1906336170039103495);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1906358690184294402);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1906358690184294403);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1906358690184294404);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1906358690184294405);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1906358690184294406);
INSERT INTO `sys_role_menu` VALUES (1661661183933177857, 1906358690184294407);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 100);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 101);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 102);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 103);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 104);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 105);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 106);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 107);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 108);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 113);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 500);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 501);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1001);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1002);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1003);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1004);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1005);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1006);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1007);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1008);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1009);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1010);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1011);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1012);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1013);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1014);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1015);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1016);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1017);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1018);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1019);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1020);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1021);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1022);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1023);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1024);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1025);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1026);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1027);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1028);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1029);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1030);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1031);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1032);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1033);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1034);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1035);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1036);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1037);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1038);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1039);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1040);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1041);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1042);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1043);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1044);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1045);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1050);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1756461863882);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1756461863883);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1756461863884);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1756461863885);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1756461863886);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1775500307898949634);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1775895273104068610);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1775895273104068611);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1775895273104068612);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1775895273104068613);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1775895273104068614);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1775895273104068615);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1780240077690507266);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1780240077690507267);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1780240077690507268);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1780240077690507269);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1780240077690507270);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1780240077690507271);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1780255628576018433);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1780255628576018434);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1780255628576018435);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1780255628576018436);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1780255628576018437);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1780255628576018438);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1843281231381852162);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1898286496441393153);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1906199640746344450);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1906200030325882882);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1906674838461321217);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1906674838461321218);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1906674838461321219);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1906674838461321220);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1906674838461321221);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1906674838461321222);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1929170702299045890);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1929170702299045891);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1929170702299045892);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1929170702299045893);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1929170702299045894);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1929170702299045895);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1941339606765744130);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1941340844219641857);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1941342126623895553);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1941342471798337537);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1941342594204905473);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1941342709548265473);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1941381198788636673);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1941409495647989762);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1942118855231643649);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1942119180449587202);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1942119311563530242);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1942119393872551937);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1942119519617785858);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1942145283536908289);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1942389611823820802);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1942389839712940034);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1942389968427741186);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1942390104230916098);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1942390212443959298);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1942390331176316929);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1942863904814829570);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1961799999000000001);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1961799999000000002);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1961799999000000003);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1961799999000000004);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1961799999000000005);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1961799999000000006);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1962810279683182594);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1962810775122759681);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1962811257727766529);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1962811352649060354);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1962811488972328961);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1970000000000000001);
INSERT INTO `sys_role_menu` VALUES (1729685491108446210, 1970000000000000002);
INSERT INTO `sys_role_menu` VALUES (1905899651235143681, 100);
INSERT INTO `sys_role_menu` VALUES (1905899651235143681, 1001);
INSERT INTO `sys_role_menu` VALUES (1905899651235143681, 1002);
INSERT INTO `sys_role_menu` VALUES (1905899651235143681, 1003);
INSERT INTO `sys_role_menu` VALUES (1905899651235143681, 1004);
INSERT INTO `sys_role_menu` VALUES (1905899651235143681, 1005);
INSERT INTO `sys_role_menu` VALUES (1905899651235143681, 1006);
INSERT INTO `sys_role_menu` VALUES (1905899651235143681, 1007);
INSERT INTO `sys_role_menu` VALUES (1905899651235143681, 1775500307898949634);
INSERT INTO `sys_role_menu` VALUES (1905899651235143681, 1775895273104068610);
INSERT INTO `sys_role_menu` VALUES (1905899651235143681, 1775895273104068611);
INSERT INTO `sys_role_menu` VALUES (1905899651235143681, 1775895273104068612);
INSERT INTO `sys_role_menu` VALUES (1905899651235143681, 1775895273104068613);
INSERT INTO `sys_role_menu` VALUES (1905899651235143681, 1775895273104068614);
INSERT INTO `sys_role_menu` VALUES (1905899651235143681, 1775895273104068615);
INSERT INTO `sys_role_menu` VALUES (1905899651235143681, 1780240077690507266);
INSERT INTO `sys_role_menu` VALUES (1905899651235143681, 1780240077690507267);
INSERT INTO `sys_role_menu` VALUES (1905899651235143681, 1780240077690507268);
INSERT INTO `sys_role_menu` VALUES (1905899651235143681, 1780240077690507269);
INSERT INTO `sys_role_menu` VALUES (1905899651235143681, 1780240077690507270);
INSERT INTO `sys_role_menu` VALUES (1905899651235143681, 1780240077690507271);
INSERT INTO `sys_role_menu` VALUES (1905899651235143681, 1780255628576018433);
INSERT INTO `sys_role_menu` VALUES (1905899651235143681, 1780255628576018434);
INSERT INTO `sys_role_menu` VALUES (1905899651235143681, 1780255628576018435);
INSERT INTO `sys_role_menu` VALUES (1905899651235143681, 1780255628576018436);
INSERT INTO `sys_role_menu` VALUES (1905899651235143681, 1780255628576018437);
INSERT INTO `sys_role_menu` VALUES (1905899651235143681, 1780255628576018438);
INSERT INTO `sys_role_menu` VALUES (1905899651235143681, 1786379590171156481);
INSERT INTO `sys_role_menu` VALUES (1905899651235143681, 1786379590171156482);
INSERT INTO `sys_role_menu` VALUES (1905899651235143681, 1786379590171156483);
INSERT INTO `sys_role_menu` VALUES (1905899651235143681, 1786379590171156484);
INSERT INTO `sys_role_menu` VALUES (1905899651235143681, 1786379590171156485);
INSERT INTO `sys_role_menu` VALUES (1905899651235143681, 1786379590171156486);
INSERT INTO `sys_role_menu` VALUES (1905899651235143681, 1787078000285122561);
INSERT INTO `sys_role_menu` VALUES (1905899651235143681, 1810594719028834305);
INSERT INTO `sys_role_menu` VALUES (1905899651235143681, 1810594719028834306);
INSERT INTO `sys_role_menu` VALUES (1905899651235143681, 1810594719028834307);
INSERT INTO `sys_role_menu` VALUES (1905899651235143681, 1810594719028834308);
INSERT INTO `sys_role_menu` VALUES (1905899651235143681, 1810594719028834309);
INSERT INTO `sys_role_menu` VALUES (1905899651235143681, 1810594719028834310);
INSERT INTO `sys_role_menu` VALUES (1905899651235143681, 1843281231381852162);
INSERT INTO `sys_role_menu` VALUES (1905899651235143681, 1860690448695549953);
INSERT INTO `sys_role_menu` VALUES (1905899651235143681, 1898286496441393153);
INSERT INTO `sys_role_menu` VALUES (1905899651235143681, 1900172314827739137);
INSERT INTO `sys_role_menu` VALUES (1905899651235143681, 1902184523796742145);

-- ----------------------------
-- Table structure for sys_tenant
-- ----------------------------
DROP TABLE IF EXISTS `sys_tenant`;
CREATE TABLE `sys_tenant`  (
  `id` bigint(20) NOT NULL COMMENT 'id',
  `tenant_id` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '租户编号',
  `contact_user_name` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '联系人',
  `contact_phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '联系电话',
  `company_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '企业名称',
  `license_number` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '统一社会信用代码',
  `address` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '地址',
  `intro` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '企业简介',
  `domain` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '域名',
  `remark` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  `package_id` bigint(20) NULL DEFAULT NULL COMMENT '租户套餐编号',
  `expire_time` datetime NULL DEFAULT NULL COMMENT '过期时间',
  `account_count` int(11) NULL DEFAULT -1 COMMENT '用户数量（-1不限制）',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '租户状态（0正常 1停用）',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `create_dept` bigint(20) NULL DEFAULT NULL COMMENT '创建部门',
  `create_by` bigint(20) NULL DEFAULT NULL COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` bigint(20) NULL DEFAULT NULL COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '租户表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_tenant
-- ----------------------------
INSERT INTO `sys_tenant` VALUES (1, '000000', '管理组', '15888888888', 'XXX有限公司', NULL, NULL, '多租户通用后台管理管理系统', NULL, NULL, NULL, NULL, -1, '0', '0', 103, 1, '2023-05-14 15:19:39', NULL, NULL);
INSERT INTO `sys_tenant` VALUES (1729685490647072769, '911866', '测试', '11111111111', '5126', '', '', '', '', '', 1729685389795033090, NULL, 1, '0', '2', 103, 1, '2023-11-29 10:15:32', 1, '2023-11-29 10:15:32');

-- ----------------------------
-- Table structure for sys_tenant_package
-- ----------------------------
DROP TABLE IF EXISTS `sys_tenant_package`;
CREATE TABLE `sys_tenant_package`  (
  `package_id` bigint(20) NOT NULL COMMENT '租户套餐id',
  `package_name` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '套餐名称',
  `menu_ids` varchar(3000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '关联菜单id',
  `remark` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  `menu_check_strictly` tinyint(1) NULL DEFAULT 1 COMMENT '菜单树选择项是否关联显示',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '状态（0正常 1停用）',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `create_dept` bigint(20) NULL DEFAULT NULL COMMENT '创建部门',
  `create_by` bigint(20) NULL DEFAULT NULL COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` bigint(20) NULL DEFAULT NULL COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`package_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '租户套餐表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_tenant_package
-- ----------------------------
INSERT INTO `sys_tenant_package` VALUES (1729685389795033090, '测试', '1689205943360188417, 1689243466220355585, 1689201668374556674, 1689243465037561858', '', 1, '0', '2', 103, 1, '2023-11-29 10:15:08', 1, '2023-11-29 10:15:08');

-- ----------------------------
-- Table structure for sys_user
-- ----------------------------
DROP TABLE IF EXISTS `sys_user`;
CREATE TABLE `sys_user`  (
  `user_id` bigint(20) NOT NULL COMMENT '用户ID',
  `open_id` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '微信用户标识',
  `user_grade` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '用户等级',
  `user_balance` double(20, 2) NULL DEFAULT 10.00 COMMENT '账户余额',
  `tenant_id` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '000000' COMMENT '租户编号',
  `dept_id` bigint(20) NULL DEFAULT NULL COMMENT '部门ID',
  `user_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '用户账号',
  `nick_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '用户昵称',
  `user_type` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'sys_user' COMMENT '用户类型（sys_user系统用户）',
  `user_plan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'Free' COMMENT '用户套餐',
  `email` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '' COMMENT '用户邮箱',
  `phonenumber` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '手机号码',
  `sex` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '用户性别（0男 1女 2未知）',
  `avatar` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '头像地址',
  `wx_avatar` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '微信头像地址',
  `password` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '密码',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '帐号状态（0正常 1停用）',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `login_ip` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '最后登录IP',
  `login_date` datetime NULL DEFAULT NULL COMMENT '最后登录时间',
  `domain_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '注册域名',
  `create_dept` bigint(20) NULL DEFAULT NULL COMMENT '创建部门',
  `create_by` bigint(20) NULL DEFAULT NULL COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` bigint(20) NULL DEFAULT NULL COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`user_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '用户信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_user
-- ----------------------------
INSERT INTO `sys_user` VALUES (1, NULL, '1', 855.40, '00000', 103, 'admin', 'admin', 'sys_user', 'Free', 'ageerle@163.com', '15888888888', '0', 'http://digital-human-288.oss-cn-beijing.aliyuncs.com/ai/2025/07/11/80ab8a9e0a0949419bf7159c4be11d39.png?X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Date=20250711T085924Z&X-Amz-SignedHeaders=host&X-Amz-Expires=120&X-Amz-Credential=LTAI5tLkDnZ9Mk5R1rFzfdkD%2F20250711%2Fbaei%2Fs3%2Faws4_request&X-Amz-Signature=3c2d54ad47b8cde20597d7535bab7e37021a2e299b418aae5a45b266b457bfc3', NULL, '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '127.0.0.1', '2025-09-04 11:09:49', NULL, 103, 1, '2023-05-14 15:19:39', 1, '2025-09-04 11:09:49', '管理员');
INSERT INTO `sys_user` VALUES (1905928435494330370, NULL, '1', 100.00, '000000', 103, 'ageerle@163.com', '熊猫助手', 'sys_user', 'Free', 'ageerle@163.com', '', '0', NULL, NULL, '$2a$10$8WO.FFcmu4L/DhzpfM4rbee0HRK6gIYIs2KsRXkc4ckjudbzchvPi', '0', '2', '', NULL, NULL, 103, 1, '2025-03-29 18:22:04', 1, '2025-03-31 10:15:11', '备用账号');
INSERT INTO `sys_user` VALUES (1941410818728603649, NULL, '0', 100.00, '000000', 103, 'user01', '小刚', 'sys_user', 'Free', '1255462931@qq.com', '', '0', NULL, NULL, '$2a$10$7cDQ0Y3cOyNxTIQcYZc5FuETjArfeRXhT8/I5n34EHAK0uZ4V0sXu', '0', '0', '49.232.166.203', '2025-08-27 16:30:52', NULL, 103, 1, '2025-07-05 16:16:24', 1941410818728603649, '2025-08-27 16:30:52', NULL);
INSERT INTO `sys_user` VALUES (1943609636450684929, NULL, '0', 1.00, '00000', NULL, 'forook@outlook.com', 'forook@outlook.com', 'sys_user', 'Free', '', '', '0', NULL, NULL, '$2a$10$QrsX8ebohM/lwEU3RYUbq.hswLZCfmzj1E1lm3/PPjOQRfW034J.K', '0', '2', '127.0.0.1', '2025-07-11 17:55:01', '127.0.0.1', NULL, NULL, '2025-07-11 17:53:43', 1, '2025-08-21 16:55:41', NULL);
INSERT INTO `sys_user` VALUES (1959785397843902465, NULL, '0', 10.00, '000000', 103, 'admin02', 'admin02', 'sys_user', 'Free', '', '', '0', NULL, NULL, '$2a$10$xgf8VIvW2RSOy0l8zCc4lOIl2ZFyPqPs0ClI2Hscc2TMRV1fI1gfO', '0', '0', '49.232.166.203', '2025-08-27 10:12:01', NULL, 103, 1, '2025-08-25 09:10:25', 1959785397843902465, '2025-08-27 10:12:01', NULL);
INSERT INTO `sys_user` VALUES (1959785476944281601, NULL, '0', 10.00, '000000', 103, 'admin03', 'admin03', 'sys_user', 'Free', '', '', '0', NULL, NULL, '$2a$10$QeJpAqXYEbU2.NTczFMMg.KIMgcB2zLP9emFoFpHns7uouw5CkPCK', '0', '0', '49.232.166.203', '2025-08-25 09:26:25', NULL, 103, 1, '2025-08-25 09:10:43', 1959785476944281601, '2025-08-25 09:26:25', NULL);
INSERT INTO `sys_user` VALUES (1959785518082015234, NULL, '0', 10.00, '000000', 103, 'admin04', 'admin04', 'sys_user', 'Free', '', '', '0', NULL, NULL, '$2a$10$AQJEI7Q9GWOEAnA5.YtqIeFxoX6SVolOZyzPb.iHCQZg5xG.XW.rC', '0', '0', '49.232.166.203', '2025-08-25 09:26:19', NULL, 103, 1, '2025-08-25 09:10:53', 1959785518082015234, '2025-08-25 09:26:19', NULL);
INSERT INTO `sys_user` VALUES (1959785573643960321, NULL, '0', 10.00, '000000', 103, 'admin05', 'admin05', 'sys_user', 'Free', '', '', '0', NULL, NULL, '$2a$10$urCPKIiR2PjySZEcaS5buOUeG0Lg5ybcNuRU7Rpc0Vhr4IHWEySfe', '0', '0', '49.232.166.203', '2025-08-25 09:26:12', NULL, 103, 1, '2025-08-25 09:11:06', 1959785573643960321, '2025-08-25 09:26:12', NULL);
INSERT INTO `sys_user` VALUES (1959785615272427522, NULL, '0', 10.00, '000000', 103, 'admin06', 'admin06', 'sys_user', 'Free', '', '', '0', NULL, NULL, '$2a$10$saOU3fPo3kMp35ia7uNjFe7T6jEzqFw0.Zq2ysxqXA8qu1627GruK', '0', '0', '49.232.166.203', '2025-08-25 09:26:07', NULL, 103, 1, '2025-08-25 09:11:16', 1959785615272427522, '2025-08-25 09:26:07', NULL);
INSERT INTO `sys_user` VALUES (1959785657035112450, NULL, '0', 10.00, '000000', 103, 'admin07', 'admin07', 'sys_user', 'Free', '', '', '0', NULL, NULL, '$2a$10$FNsiVLw0jj9ZO7qs7OVFXeAxFUliPVPquH5zVtlKCo2oNe0JYPhSO', '0', '0', '49.232.166.203', '2025-08-25 09:26:00', NULL, 103, 1, '2025-08-25 09:11:26', 1959785657035112450, '2025-08-25 09:26:00', NULL);
INSERT INTO `sys_user` VALUES (1959785698516779010, NULL, '0', 10.00, '000000', 103, 'admin08', 'admin08', 'sys_user', 'Free', '', '', '0', NULL, NULL, '$2a$10$ME/R1vGatlR6bv1o87TB3OBkdYmLLJV7jJli.bOEeDeK038CUhOUO', '0', '0', '49.232.166.203', '2025-08-25 09:25:54', NULL, 103, 1, '2025-08-25 09:11:36', 1959785698516779010, '2025-08-25 09:25:54', NULL);
INSERT INTO `sys_user` VALUES (1959785742968012802, NULL, '0', 10.00, '000000', 103, 'admin09', 'admin09', 'sys_user', 'Free', '', '', '0', NULL, NULL, '$2a$10$4uJeQiV1zSbusrQ/HF5oHeNUoHSIJ0sN03.aqi8s5bWUx3quLEpF2', '0', '0', '49.232.166.203', '2025-08-25 09:25:48', NULL, 103, 1, '2025-08-25 09:11:47', 1959785742968012802, '2025-08-25 09:25:48', NULL);
INSERT INTO `sys_user` VALUES (1959785783598235650, NULL, '0', 10.00, '000000', 103, 'admin10', 'admin10', 'sys_user', 'Free', '', '', '0', NULL, NULL, '$2a$10$ulSPtVE.kNFvTixWAJnI8eIOr8MU//dmISuK8RMcSohJVdoTUhylK', '0', '0', '49.232.166.203', '2025-08-27 16:09:30', NULL, 103, 1, '2025-08-25 09:11:57', 1959785783598235650, '2025-08-27 16:09:30', NULL);
INSERT INTO `sys_user` VALUES (1959785822169055234, NULL, '0', 10.00, '000000', 103, 'admin11', 'admin11', 'sys_user', 'Free', '', '', '0', NULL, NULL, '$2a$10$IRQ6iRzYUSVjQQjHwTsddOC.j.xYlcadYy5h3UeceOhbuCMiSgJC2', '0', '0', '49.232.166.203', '2025-08-25 09:25:36', NULL, 103, 1, '2025-08-25 09:12:06', 1959785822169055234, '2025-08-25 09:25:36', NULL);
INSERT INTO `sys_user` VALUES (1959785860916035585, NULL, '0', 10.00, '000000', 103, 'admin12', 'admin12', 'sys_user', 'Free', '', '', '0', NULL, NULL, '$2a$10$htkconVEcAf5wQhEhcyt3.vxHf/fkZsWUvyuCpqtOTCdl6oLTfSCO', '0', '0', '49.232.166.203', '2025-08-25 09:25:29', NULL, 103, 1, '2025-08-25 09:12:15', 1959785860916035585, '2025-08-25 09:25:29', NULL);
INSERT INTO `sys_user` VALUES (1959785895170916353, NULL, '0', 10.00, '000000', 103, 'admin13', 'admin13', 'sys_user', 'Free', '', '', '0', NULL, NULL, '$2a$10$HtVO6qlQMkqu5CieIAPUduzhQ.sBEr6ZF0yg/7oOodQTdNB21zdz6', '0', '0', '49.232.166.203', '2025-08-25 09:25:22', NULL, 103, 1, '2025-08-25 09:12:23', 1959785895170916353, '2025-08-25 09:25:22', NULL);
INSERT INTO `sys_user` VALUES (1959785929178333186, NULL, '0', 10.00, '000000', 103, 'admin14', 'admin14', 'sys_user', 'Free', '', '', '0', NULL, NULL, '$2a$10$gr6ajeSw2U3jKRCH9tB2ouzism2FyB.RrppsNPqeStAS0bIsqy3iy', '0', '0', '49.232.166.203', '2025-08-25 09:25:16', NULL, 103, 1, '2025-08-25 09:12:31', 1959785929178333186, '2025-08-25 09:25:16', NULL);
INSERT INTO `sys_user` VALUES (1959785963609374721, NULL, '0', 10.00, '000000', 103, 'admin15', 'admin15', 'sys_user', 'Free', '', '', '0', NULL, NULL, '$2a$10$ENtj0L93UpXQo0NCEnlcpOB12UXEPJjgv/BRAgZX2oak6UAEa.bbe', '0', '0', '49.232.166.203', '2025-08-25 09:25:08', NULL, 103, 1, '2025-08-25 09:12:39', 1959785963609374721, '2025-08-25 09:25:08', NULL);
INSERT INTO `sys_user` VALUES (1960980405364572162, NULL, '0', 10.00, '000000', 103, 'user1', 'user1', 'sys_user', 'Free', '', '', '0', NULL, NULL, '$2a$10$HSBZNM4r5oF.s0.c8DP/w.0OQbAC9sRHFBeVEVN0myiEhA3BUxAIC', '0', '0', '127.0.0.1', '2025-09-03 10:44:32', NULL, 103, 1, '2025-08-28 16:18:57', 1960980405364572162, '2025-09-03 10:44:32', NULL);

-- ----------------------------
-- Table structure for sys_user_post
-- ----------------------------
DROP TABLE IF EXISTS `sys_user_post`;
CREATE TABLE `sys_user_post`  (
  `user_id` bigint(20) NOT NULL COMMENT '用户ID',
  `post_id` bigint(20) NOT NULL COMMENT '岗位ID',
  PRIMARY KEY (`user_id`, `post_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '用户与岗位关联表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_user_post
-- ----------------------------
INSERT INTO `sys_user_post` VALUES (1, 1);
INSERT INTO `sys_user_post` VALUES (2, 2);
INSERT INTO `sys_user_post` VALUES (1661660085084250114, 2);
INSERT INTO `sys_user_post` VALUES (1661660804847788034, 1);
INSERT INTO `sys_user_post` VALUES (1925795787894333441, 2);
INSERT INTO `sys_user_post` VALUES (1941410818728603649, 4);

-- ----------------------------
-- Table structure for sys_user_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_user_role`;
CREATE TABLE `sys_user_role`  (
  `user_id` bigint(20) NOT NULL COMMENT '用户ID',
  `role_id` bigint(20) NOT NULL COMMENT '角色ID',
  PRIMARY KEY (`user_id`, `role_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '用户和角色关联表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_user_role
-- ----------------------------
INSERT INTO `sys_user_role` VALUES (1, 1);
INSERT INTO `sys_user_role` VALUES (2, 2);
INSERT INTO `sys_user_role` VALUES (3, 3);
INSERT INTO `sys_user_role` VALUES (4, 4);
INSERT INTO `sys_user_role` VALUES (1661646824293031937, 1661661183933177857);
INSERT INTO `sys_user_role` VALUES (1661660085084250114, 1661661183933177857);
INSERT INTO `sys_user_role` VALUES (1661660804847788034, 2);
INSERT INTO `sys_user_role` VALUES (1713427806956404738, 1);
INSERT INTO `sys_user_role` VALUES (1713439839684689921, 1);
INSERT INTO `sys_user_role` VALUES (1713440206715650049, 1);
INSERT INTO `sys_user_role` VALUES (1714267685998907393, 1);
INSERT INTO `sys_user_role` VALUES (1714269581270667265, 1);
INSERT INTO `sys_user_role` VALUES (1714270420659949569, 1);
INSERT INTO `sys_user_role` VALUES (1714455864827723777, 1);
INSERT INTO `sys_user_role` VALUES (1714536425072115714, 1);
INSERT INTO `sys_user_role` VALUES (1714819715117105153, 1);
INSERT INTO `sys_user_role` VALUES (1714820415783976961, 1);
INSERT INTO `sys_user_role` VALUES (1714820611611836417, 1);
INSERT INTO `sys_user_role` VALUES (1714820755698761729, 1);
INSERT INTO `sys_user_role` VALUES (1714823588305190914, 1);
INSERT INTO `sys_user_role` VALUES (1714829502936530945, 1);
INSERT INTO `sys_user_role` VALUES (1714898663033290754, 1);
INSERT INTO `sys_user_role` VALUES (1714942733206175746, 1);
INSERT INTO `sys_user_role` VALUES (1714943378361434113, 1);
INSERT INTO `sys_user_role` VALUES (1714943388671033346, 1);
INSERT INTO `sys_user_role` VALUES (1714945928464711682, 1);
INSERT INTO `sys_user_role` VALUES (1714946100850606082, 1);
INSERT INTO `sys_user_role` VALUES (1714952355237347329, 1);
INSERT INTO `sys_user_role` VALUES (1714954192279584770, 1);
INSERT INTO `sys_user_role` VALUES (1714960721598758913, 1);
INSERT INTO `sys_user_role` VALUES (1714961357132283906, 1);
INSERT INTO `sys_user_role` VALUES (1714963426656403458, 1);
INSERT INTO `sys_user_role` VALUES (1714980339130318850, 1);
INSERT INTO `sys_user_role` VALUES (1714985002550444034, 1);
INSERT INTO `sys_user_role` VALUES (1714996959085084674, 1);
INSERT INTO `sys_user_role` VALUES (1715000784541990913, 1);
INSERT INTO `sys_user_role` VALUES (1715160830886297602, 1);
INSERT INTO `sys_user_role` VALUES (1715174792021426177, 1);
INSERT INTO `sys_user_role` VALUES (1715176760861278209, 1);
INSERT INTO `sys_user_role` VALUES (1715187418688405506, 1);
INSERT INTO `sys_user_role` VALUES (1715263570077564930, 1);
INSERT INTO `sys_user_role` VALUES (1715273299113820162, 1);
INSERT INTO `sys_user_role` VALUES (1715289765028577281, 1);
INSERT INTO `sys_user_role` VALUES (1715642509052624897, 1);
INSERT INTO `sys_user_role` VALUES (1715645217792868353, 1);
INSERT INTO `sys_user_role` VALUES (1715655140035543041, 1);
INSERT INTO `sys_user_role` VALUES (1715688813166346242, 1);
INSERT INTO `sys_user_role` VALUES (1715695623109623810, 1);
INSERT INTO `sys_user_role` VALUES (1716076523383177217, 1);
INSERT INTO `sys_user_role` VALUES (1716077329079615490, 1);
INSERT INTO `sys_user_role` VALUES (1716316658037178370, 1);
INSERT INTO `sys_user_role` VALUES (1716375479287824386, 1);
INSERT INTO `sys_user_role` VALUES (1716376929359380482, 1);
INSERT INTO `sys_user_role` VALUES (1716449431389487106, 1);
INSERT INTO `sys_user_role` VALUES (1716626232627707906, 1);
INSERT INTO `sys_user_role` VALUES (1716668774639484929, 1);
INSERT INTO `sys_user_role` VALUES (1716723582348050434, 1);
INSERT INTO `sys_user_role` VALUES (1717010625036828674, 1);
INSERT INTO `sys_user_role` VALUES (1717112818712723458, 1);
INSERT INTO `sys_user_role` VALUES (1717171039955599361, 1);
INSERT INTO `sys_user_role` VALUES (1717382776042569730, 1);
INSERT INTO `sys_user_role` VALUES (1717383874597896194, 1);
INSERT INTO `sys_user_role` VALUES (1717463477270102018, 1);
INSERT INTO `sys_user_role` VALUES (1717550755342467074, 1);
INSERT INTO `sys_user_role` VALUES (1718643906618605569, 1);
INSERT INTO `sys_user_role` VALUES (1719357065528623105, 1);
INSERT INTO `sys_user_role` VALUES (1719629669720145921, 1);
INSERT INTO `sys_user_role` VALUES (1719631746265530370, 1);
INSERT INTO `sys_user_role` VALUES (1719969371128086529, 1);
INSERT INTO `sys_user_role` VALUES (1719994192431955970, 1);
INSERT INTO `sys_user_role` VALUES (1720001597920264194, 1);
INSERT INTO `sys_user_role` VALUES (1720054174099718145, 1);
INSERT INTO `sys_user_role` VALUES (1720373256426635265, 1);
INSERT INTO `sys_user_role` VALUES (1720615324298264578, 1);
INSERT INTO `sys_user_role` VALUES (1720966085100191746, 1);
INSERT INTO `sys_user_role` VALUES (1721433118342397954, 1);
INSERT INTO `sys_user_role` VALUES (1721798759096270850, 1);
INSERT INTO `sys_user_role` VALUES (1721869407395332097, 1);
INSERT INTO `sys_user_role` VALUES (1721869952080232450, 1);
INSERT INTO `sys_user_role` VALUES (1722083875718737921, 1);
INSERT INTO `sys_user_role` VALUES (1722126825769185282, 1);
INSERT INTO `sys_user_role` VALUES (1722453238653169665, 1);
INSERT INTO `sys_user_role` VALUES (1722501722198552577, 1);
INSERT INTO `sys_user_role` VALUES (1722546398997819394, 1);
INSERT INTO `sys_user_role` VALUES (1722635856464097281, 1);
INSERT INTO `sys_user_role` VALUES (1722652602847768578, 1);
INSERT INTO `sys_user_role` VALUES (1722787874222682114, 1);
INSERT INTO `sys_user_role` VALUES (1722799180870889473, 1);
INSERT INTO `sys_user_role` VALUES (1722872660475817986, 1);
INSERT INTO `sys_user_role` VALUES (1722874592401600514, 1);
INSERT INTO `sys_user_role` VALUES (1722883137289367554, 1);
INSERT INTO `sys_user_role` VALUES (1722918534182645762, 1);
INSERT INTO `sys_user_role` VALUES (1723173295586848769, 1);
INSERT INTO `sys_user_role` VALUES (1723222687891107841, 1);
INSERT INTO `sys_user_role` VALUES (1723224404040921089, 1);
INSERT INTO `sys_user_role` VALUES (1723225015520112641, 1);
INSERT INTO `sys_user_role` VALUES (1723278284531478529, 1);
INSERT INTO `sys_user_role` VALUES (1723330835209564161, 1);
INSERT INTO `sys_user_role` VALUES (1723708198137147393, 1);
INSERT INTO `sys_user_role` VALUES (1723754683843260417, 1);
INSERT INTO `sys_user_role` VALUES (1723878185250369537, 1);
INSERT INTO `sys_user_role` VALUES (1723940614634254337, 1);
INSERT INTO `sys_user_role` VALUES (1723975861757325314, 1);
INSERT INTO `sys_user_role` VALUES (1724306907803725826, 1);
INSERT INTO `sys_user_role` VALUES (1724308252862492673, 1);
INSERT INTO `sys_user_role` VALUES (1724382895124295681, 1);
INSERT INTO `sys_user_role` VALUES (1724727778758406145, 1);
INSERT INTO `sys_user_role` VALUES (1724815478295425026, 1);
INSERT INTO `sys_user_role` VALUES (1725026071145107458, 1);
INSERT INTO `sys_user_role` VALUES (1725026978817658881, 1);
INSERT INTO `sys_user_role` VALUES (1725043562961457154, 1);
INSERT INTO `sys_user_role` VALUES (1725058936893362178, 1);
INSERT INTO `sys_user_role` VALUES (1725363117009162242, 1);
INSERT INTO `sys_user_role` VALUES (1725538633251049474, 1);
INSERT INTO `sys_user_role` VALUES (1725564937467875329, 1);
INSERT INTO `sys_user_role` VALUES (1725891713243021314, 1);
INSERT INTO `sys_user_role` VALUES (1725905000621932546, 1);
INSERT INTO `sys_user_role` VALUES (1726440708294049793, 1);
INSERT INTO `sys_user_role` VALUES (1726443526979584002, 1);
INSERT INTO `sys_user_role` VALUES (1726445663797116929, 1);
INSERT INTO `sys_user_role` VALUES (1726452867329687553, 1);
INSERT INTO `sys_user_role` VALUES (1726472827451998209, 1);
INSERT INTO `sys_user_role` VALUES (1726479651370696705, 1);
INSERT INTO `sys_user_role` VALUES (1726487492674195458, 1);
INSERT INTO `sys_user_role` VALUES (1726496513055784961, 1);
INSERT INTO `sys_user_role` VALUES (1726498781398302722, 1);
INSERT INTO `sys_user_role` VALUES (1726506873632587778, 1);
INSERT INTO `sys_user_role` VALUES (1726529248394739714, 1);
INSERT INTO `sys_user_role` VALUES (1726578079102664705, 1);
INSERT INTO `sys_user_role` VALUES (1726582181383634946, 1);
INSERT INTO `sys_user_role` VALUES (1726583555672506369, 1);
INSERT INTO `sys_user_role` VALUES (1726596448690372609, 1);
INSERT INTO `sys_user_role` VALUES (1726599361261207553, 1);
INSERT INTO `sys_user_role` VALUES (1726604511749079041, 1);
INSERT INTO `sys_user_role` VALUES (1726606973822304258, 1);
INSERT INTO `sys_user_role` VALUES (1726609379524083713, 1);
INSERT INTO `sys_user_role` VALUES (1726616151265640450, 1);
INSERT INTO `sys_user_role` VALUES (1726775811478126594, 1);
INSERT INTO `sys_user_role` VALUES (1726795490141667329, 1);
INSERT INTO `sys_user_role` VALUES (1726798403169681410, 1);
INSERT INTO `sys_user_role` VALUES (1726830794655399937, 1);
INSERT INTO `sys_user_role` VALUES (1726862038013313026, 1);
INSERT INTO `sys_user_role` VALUES (1726919220696186882, 1);
INSERT INTO `sys_user_role` VALUES (1727140184050630658, 1);
INSERT INTO `sys_user_role` VALUES (1727506163368722433, 1);
INSERT INTO `sys_user_role` VALUES (1727518983086931969, 1);
INSERT INTO `sys_user_role` VALUES (1727580969606840321, 1);
INSERT INTO `sys_user_role` VALUES (1727590505323429890, 1);
INSERT INTO `sys_user_role` VALUES (1727918393172164609, 1);
INSERT INTO `sys_user_role` VALUES (1728249002000121857, 1);
INSERT INTO `sys_user_role` VALUES (1728680561446486017, 1);
INSERT INTO `sys_user_role` VALUES (1728964404182577153, 1);
INSERT INTO `sys_user_role` VALUES (1729020459675611137, 1);
INSERT INTO `sys_user_role` VALUES (1729051002043691009, 1);
INSERT INTO `sys_user_role` VALUES (1729423744832172033, 1);
INSERT INTO `sys_user_role` VALUES (1729429590291050497, 1);
INSERT INTO `sys_user_role` VALUES (1729685493222375426, 1729685491108446210);
INSERT INTO `sys_user_role` VALUES (1730050324466036738, 1);
INSERT INTO `sys_user_role` VALUES (1730102403335254018, 1);
INSERT INTO `sys_user_role` VALUES (1730129923250122754, 1);
INSERT INTO `sys_user_role` VALUES (1730155108925763586, 1);
INSERT INTO `sys_user_role` VALUES (1730273428207366145, 1);
INSERT INTO `sys_user_role` VALUES (1730498722784669697, 1);
INSERT INTO `sys_user_role` VALUES (1730815105229713410, 1);
INSERT INTO `sys_user_role` VALUES (1730858886951923714, 1);
INSERT INTO `sys_user_role` VALUES (1731357405659824130, 1);
INSERT INTO `sys_user_role` VALUES (1731475532557090818, 1);
INSERT INTO `sys_user_role` VALUES (1731480953627901953, 1);
INSERT INTO `sys_user_role` VALUES (1731502381106495490, 1);
INSERT INTO `sys_user_role` VALUES (1731524458442162177, 1);
INSERT INTO `sys_user_role` VALUES (1731524630094053377, 1);
INSERT INTO `sys_user_role` VALUES (1731524650293821441, 1);
INSERT INTO `sys_user_role` VALUES (1731529253710233601, 1);
INSERT INTO `sys_user_role` VALUES (1731559936046432258, 1);
INSERT INTO `sys_user_role` VALUES (1731564032228884482, 1);
INSERT INTO `sys_user_role` VALUES (1731565926737281026, 1);
INSERT INTO `sys_user_role` VALUES (1731566918589513729, 1);
INSERT INTO `sys_user_role` VALUES (1731567740094283778, 1);
INSERT INTO `sys_user_role` VALUES (1731575439263563777, 1);
INSERT INTO `sys_user_role` VALUES (1731583864055824385, 1);
INSERT INTO `sys_user_role` VALUES (1731588155382464513, 1);
INSERT INTO `sys_user_role` VALUES (1731589827840212993, 1);
INSERT INTO `sys_user_role` VALUES (1731635461435719682, 1);
INSERT INTO `sys_user_role` VALUES (1731668049902731266, 1);
INSERT INTO `sys_user_role` VALUES (1731922694168412162, 1);
INSERT INTO `sys_user_role` VALUES (1731944975456305153, 1);
INSERT INTO `sys_user_role` VALUES (1731949019394506753, 1);
INSERT INTO `sys_user_role` VALUES (1731951425054343170, 1);
INSERT INTO `sys_user_role` VALUES (1732000242621513729, 1);
INSERT INTO `sys_user_role` VALUES (1732027163380056066, 1);
INSERT INTO `sys_user_role` VALUES (1732289382269353985, 1);
INSERT INTO `sys_user_role` VALUES (1732289439282528258, 1);
INSERT INTO `sys_user_role` VALUES (1732289699585228801, 1);
INSERT INTO `sys_user_role` VALUES (1732290827173527553, 1);
INSERT INTO `sys_user_role` VALUES (1732291549344595969, 1);
INSERT INTO `sys_user_role` VALUES (1732293265184030721, 1);
INSERT INTO `sys_user_role` VALUES (1732329664117506049, 1);
INSERT INTO `sys_user_role` VALUES (1732334104450990081, 1);
INSERT INTO `sys_user_role` VALUES (1732578671045672962, 1);
INSERT INTO `sys_user_role` VALUES (1732584047426174978, 1);
INSERT INTO `sys_user_role` VALUES (1732608690321129474, 1);
INSERT INTO `sys_user_role` VALUES (1732678147815014401, 1);
INSERT INTO `sys_user_role` VALUES (1732731410102910977, 1);
INSERT INTO `sys_user_role` VALUES (1733005266763939841, 1);
INSERT INTO `sys_user_role` VALUES (1733016149837774850, 1);
INSERT INTO `sys_user_role` VALUES (1733053523871432705, 1);
INSERT INTO `sys_user_role` VALUES (1733061400367497218, 1);
INSERT INTO `sys_user_role` VALUES (1733167090469732353, 1);
INSERT INTO `sys_user_role` VALUES (1733298702729641986, 1);
INSERT INTO `sys_user_role` VALUES (1733488544511983617, 1);
INSERT INTO `sys_user_role` VALUES (1733720554119659521, 1);
INSERT INTO `sys_user_role` VALUES (1733846657777827842, 1);
INSERT INTO `sys_user_role` VALUES (1733859832720031745, 1);
INSERT INTO `sys_user_role` VALUES (1734137817339559938, 1);
INSERT INTO `sys_user_role` VALUES (1734227535762849793, 1);
INSERT INTO `sys_user_role` VALUES (1734492373726560257, 1);
INSERT INTO `sys_user_role` VALUES (1734508040978726914, 1);
INSERT INTO `sys_user_role` VALUES (1734513545461661697, 1);
INSERT INTO `sys_user_role` VALUES (1734581580998451202, 1);
INSERT INTO `sys_user_role` VALUES (1734751884580298754, 1);
INSERT INTO `sys_user_role` VALUES (1734781716483612674, 1);
INSERT INTO `sys_user_role` VALUES (1734833221987278849, 1);
INSERT INTO `sys_user_role` VALUES (1734834063154946050, 1);
INSERT INTO `sys_user_role` VALUES (1734880697666576386, 1);
INSERT INTO `sys_user_role` VALUES (1734891995888427009, 1);
INSERT INTO `sys_user_role` VALUES (1735132534701367297, 1);
INSERT INTO `sys_user_role` VALUES (1735242647239991298, 1);
INSERT INTO `sys_user_role` VALUES (1735486862444273666, 1);
INSERT INTO `sys_user_role` VALUES (1735487912727355394, 1);
INSERT INTO `sys_user_role` VALUES (1735542352767426561, 1);
INSERT INTO `sys_user_role` VALUES (1735551915889598466, 1);
INSERT INTO `sys_user_role` VALUES (1735616653411557377, 1);
INSERT INTO `sys_user_role` VALUES (1735835864146714626, 1);
INSERT INTO `sys_user_role` VALUES (1735953007769100289, 1);
INSERT INTO `sys_user_role` VALUES (1735960189784891393, 1);
INSERT INTO `sys_user_role` VALUES (1736265950381547522, 1);
INSERT INTO `sys_user_role` VALUES (1736577606684844034, 1);
INSERT INTO `sys_user_role` VALUES (1736638822375563266, 1);
INSERT INTO `sys_user_role` VALUES (1736779069306511361, 1);
INSERT INTO `sys_user_role` VALUES (1737028378602053634, 1);
INSERT INTO `sys_user_role` VALUES (1737271234797314050, 1);
INSERT INTO `sys_user_role` VALUES (1737315322405920770, 1);
INSERT INTO `sys_user_role` VALUES (1737445221154234370, 1);
INSERT INTO `sys_user_role` VALUES (1737452907568635906, 1);
INSERT INTO `sys_user_role` VALUES (1737453186955419649, 1);
INSERT INTO `sys_user_role` VALUES (1737717777685880833, 1);
INSERT INTO `sys_user_role` VALUES (1737768515594166274, 1);
INSERT INTO `sys_user_role` VALUES (1738108912170246145, 1);
INSERT INTO `sys_user_role` VALUES (1738118086488825858, 1);
INSERT INTO `sys_user_role` VALUES (1738520430804279297, 1);
INSERT INTO `sys_user_role` VALUES (1738802060248817666, 1);
INSERT INTO `sys_user_role` VALUES (1738812447119712257, 1);
INSERT INTO `sys_user_role` VALUES (1738941480197234689, 1);
INSERT INTO `sys_user_role` VALUES (1738963430776840194, 1);
INSERT INTO `sys_user_role` VALUES (1739121784341995522, 1);
INSERT INTO `sys_user_role` VALUES (1739166931951886338, 1);
INSERT INTO `sys_user_role` VALUES (1739272055240073217, 1);
INSERT INTO `sys_user_role` VALUES (1739451838930427905, 1);
INSERT INTO `sys_user_role` VALUES (1739452037375533057, 1);
INSERT INTO `sys_user_role` VALUES (1739452376946384898, 1);
INSERT INTO `sys_user_role` VALUES (1739484503888961537, 1);
INSERT INTO `sys_user_role` VALUES (1739485282335006722, 1);
INSERT INTO `sys_user_role` VALUES (1739577551431999490, 1);
INSERT INTO `sys_user_role` VALUES (1739825609910591489, 1);
INSERT INTO `sys_user_role` VALUES (1739916453439152130, 1);
INSERT INTO `sys_user_role` VALUES (1740188388454629378, 1);
INSERT INTO `sys_user_role` VALUES (1741339991320580097, 1);
INSERT INTO `sys_user_role` VALUES (1741803737633542145, 1);
INSERT INTO `sys_user_role` VALUES (1741823858229923841, 1);
INSERT INTO `sys_user_role` VALUES (1741845883943227393, 1);
INSERT INTO `sys_user_role` VALUES (1742179775941201921, 1);
INSERT INTO `sys_user_role` VALUES (1742437553771458562, 1);
INSERT INTO `sys_user_role` VALUES (1742451201315254273, 1);
INSERT INTO `sys_user_role` VALUES (1742469913120419841, 1);
INSERT INTO `sys_user_role` VALUES (1742798283280568321, 1);
INSERT INTO `sys_user_role` VALUES (1742798987701342210, 1);
INSERT INTO `sys_user_role` VALUES (1742799476950126594, 1);
INSERT INTO `sys_user_role` VALUES (1742799839619010562, 1);
INSERT INTO `sys_user_role` VALUES (1742801019527057410, 1);
INSERT INTO `sys_user_role` VALUES (1742804073915699202, 1);
INSERT INTO `sys_user_role` VALUES (1742821280687149058, 1);
INSERT INTO `sys_user_role` VALUES (1742821467476283394, 1);
INSERT INTO `sys_user_role` VALUES (1742822775600009217, 1);
INSERT INTO `sys_user_role` VALUES (1742823890928357377, 1);
INSERT INTO `sys_user_role` VALUES (1742838225297821697, 1);
INSERT INTO `sys_user_role` VALUES (1742902317295423490, 1);
INSERT INTO `sys_user_role` VALUES (1742910854243373058, 1);
INSERT INTO `sys_user_role` VALUES (1742961994725150721, 1);
INSERT INTO `sys_user_role` VALUES (1742969861079388161, 1);
INSERT INTO `sys_user_role` VALUES (1743068363130228737, 1);
INSERT INTO `sys_user_role` VALUES (1743075924621479938, 1);
INSERT INTO `sys_user_role` VALUES (1743079200725225474, 1);
INSERT INTO `sys_user_role` VALUES (1743085878682144769, 1);
INSERT INTO `sys_user_role` VALUES (1743110774967586818, 1);
INSERT INTO `sys_user_role` VALUES (1743162481042870274, 1);
INSERT INTO `sys_user_role` VALUES (1743166491284033537, 1);
INSERT INTO `sys_user_role` VALUES (1743251016219447297, 1);
INSERT INTO `sys_user_role` VALUES (1743469820367142914, 1);
INSERT INTO `sys_user_role` VALUES (1743514389280522242, 1);
INSERT INTO `sys_user_role` VALUES (1743519646916083714, 1);
INSERT INTO `sys_user_role` VALUES (1743670356026654722, 1);
INSERT INTO `sys_user_role` VALUES (1743892570516815874, 1);
INSERT INTO `sys_user_role` VALUES (1743952049409146882, 1);
INSERT INTO `sys_user_role` VALUES (1744268693259993089, 1);
INSERT INTO `sys_user_role` VALUES (1744351384550567938, 1);
INSERT INTO `sys_user_role` VALUES (1744561041202278402, 1);
INSERT INTO `sys_user_role` VALUES (1744574752277196801, 1);
INSERT INTO `sys_user_role` VALUES (1744619123995373569, 1);
INSERT INTO `sys_user_role` VALUES (1744627110742913025, 1);
INSERT INTO `sys_user_role` VALUES (1744634408357916673, 1);
INSERT INTO `sys_user_role` VALUES (1744645281965207554, 1);
INSERT INTO `sys_user_role` VALUES (1744724410316156930, 1);
INSERT INTO `sys_user_role` VALUES (1744892307919400962, 1);
INSERT INTO `sys_user_role` VALUES (1744903174606090241, 1);
INSERT INTO `sys_user_role` VALUES (1744904968014983169, 1);
INSERT INTO `sys_user_role` VALUES (1744905787204497410, 1);
INSERT INTO `sys_user_role` VALUES (1744911513595473921, 1);
INSERT INTO `sys_user_role` VALUES (1744912178359103490, 1);
INSERT INTO `sys_user_role` VALUES (1744912486720139266, 1);
INSERT INTO `sys_user_role` VALUES (1744915552240463874, 1);
INSERT INTO `sys_user_role` VALUES (1744923917133869058, 1);
INSERT INTO `sys_user_role` VALUES (1744971513579761666, 1);
INSERT INTO `sys_user_role` VALUES (1744984070818426882, 1);
INSERT INTO `sys_user_role` VALUES (1744984147393835010, 1);
INSERT INTO `sys_user_role` VALUES (1744992401243041793, 1);
INSERT INTO `sys_user_role` VALUES (1745011131444424706, 1);
INSERT INTO `sys_user_role` VALUES (1745061549180514306, 1);
INSERT INTO `sys_user_role` VALUES (1745346479991091201, 1);
INSERT INTO `sys_user_role` VALUES (1745346822607007745, 1);
INSERT INTO `sys_user_role` VALUES (1745368346374217730, 1);
INSERT INTO `sys_user_role` VALUES (1745424741765259266, 1);
INSERT INTO `sys_user_role` VALUES (1745426757090582530, 1);
INSERT INTO `sys_user_role` VALUES (1745620173124575234, 1);
INSERT INTO `sys_user_role` VALUES (1745623876426571777, 1);
INSERT INTO `sys_user_role` VALUES (1745654577691664386, 1);
INSERT INTO `sys_user_role` VALUES (1745663259879972865, 1);
INSERT INTO `sys_user_role` VALUES (1745686038692012034, 1);
INSERT INTO `sys_user_role` VALUES (1745738268480675842, 1);
INSERT INTO `sys_user_role` VALUES (1745790952546017281, 1);
INSERT INTO `sys_user_role` VALUES (1746397384551211009, 1);
INSERT INTO `sys_user_role` VALUES (1746400980533551105, 1);
INSERT INTO `sys_user_role` VALUES (1746522414111039489, 1);
INSERT INTO `sys_user_role` VALUES (1746873386528223234, 1);
INSERT INTO `sys_user_role` VALUES (1747067318369333249, 1);
INSERT INTO `sys_user_role` VALUES (1747071365822361602, 1);
INSERT INTO `sys_user_role` VALUES (1747153912031948801, 1);
INSERT INTO `sys_user_role` VALUES (1747197655195922434, 1);
INSERT INTO `sys_user_role` VALUES (1747519480203390977, 1);
INSERT INTO `sys_user_role` VALUES (1747521265550831618, 1);
INSERT INTO `sys_user_role` VALUES (1747523421662162945, 1);
INSERT INTO `sys_user_role` VALUES (1747797864993075201, 1);
INSERT INTO `sys_user_role` VALUES (1747800427213697025, 1);
INSERT INTO `sys_user_role` VALUES (1747910191046275073, 1);
INSERT INTO `sys_user_role` VALUES (1747923453217419265, 1);
INSERT INTO `sys_user_role` VALUES (1748187110132232193, 1);
INSERT INTO `sys_user_role` VALUES (1748260926648823809, 1);
INSERT INTO `sys_user_role` VALUES (1748276826697445377, 1);
INSERT INTO `sys_user_role` VALUES (1748312313952808962, 1);
INSERT INTO `sys_user_role` VALUES (1748635584837529601, 1);
INSERT INTO `sys_user_role` VALUES (1748642479459610625, 1);
INSERT INTO `sys_user_role` VALUES (1748663294624346114, 1);
INSERT INTO `sys_user_role` VALUES (1748703876608503810, 1);
INSERT INTO `sys_user_role` VALUES (1748704145589219329, 1);
INSERT INTO `sys_user_role` VALUES (1748708285178523649, 1);
INSERT INTO `sys_user_role` VALUES (1748728575929430017, 1);
INSERT INTO `sys_user_role` VALUES (1748761666442047490, 1);
INSERT INTO `sys_user_role` VALUES (1748925826178035713, 1);
INSERT INTO `sys_user_role` VALUES (1749259130492235778, 1);
INSERT INTO `sys_user_role` VALUES (1749280237328871426, 1);
INSERT INTO `sys_user_role` VALUES (1749289400549322754, 1);
INSERT INTO `sys_user_role` VALUES (1749327661225291778, 1);
INSERT INTO `sys_user_role` VALUES (1749365593797636097, 1);
INSERT INTO `sys_user_role` VALUES (1749407786692325378, 1);
INSERT INTO `sys_user_role` VALUES (1749519043344805890, 1);
INSERT INTO `sys_user_role` VALUES (1749683041063219202, 1);
INSERT INTO `sys_user_role` VALUES (1749683546774646786, 1);
INSERT INTO `sys_user_role` VALUES (1749691765567860737, 1);
INSERT INTO `sys_user_role` VALUES (1749705571236917249, 1);
INSERT INTO `sys_user_role` VALUES (1749740828837359618, 1);
INSERT INTO `sys_user_role` VALUES (1749741179162406914, 1);
INSERT INTO `sys_user_role` VALUES (1749741340039131137, 1);
INSERT INTO `sys_user_role` VALUES (1749747618241130497, 1);
INSERT INTO `sys_user_role` VALUES (1749747701439344641, 1);
INSERT INTO `sys_user_role` VALUES (1749786825391157250, 1);
INSERT INTO `sys_user_role` VALUES (1749789665819963394, 1);
INSERT INTO `sys_user_role` VALUES (1749797707705823234, 1);
INSERT INTO `sys_user_role` VALUES (1749974903762210818, 1);
INSERT INTO `sys_user_role` VALUES (1749982777750081537, 1);
INSERT INTO `sys_user_role` VALUES (1749990634667134978, 1);
INSERT INTO `sys_user_role` VALUES (1749991325137653761, 1);
INSERT INTO `sys_user_role` VALUES (1749992779328016386, 1);
INSERT INTO `sys_user_role` VALUES (1749993573204905985, 1);
INSERT INTO `sys_user_role` VALUES (1749994406877351937, 1);
INSERT INTO `sys_user_role` VALUES (1749995279187726337, 1);
INSERT INTO `sys_user_role` VALUES (1749995486029828097, 1);
INSERT INTO `sys_user_role` VALUES (1749995707686211586, 1);
INSERT INTO `sys_user_role` VALUES (1750000406883749890, 1);
INSERT INTO `sys_user_role` VALUES (1750000942706085889, 1);
INSERT INTO `sys_user_role` VALUES (1750005079111913473, 1);
INSERT INTO `sys_user_role` VALUES (1750428606466117633, 1);
INSERT INTO `sys_user_role` VALUES (1750553534423126017, 1);
INSERT INTO `sys_user_role` VALUES (1750690119441469441, 1);
INSERT INTO `sys_user_role` VALUES (1750723725312413698, 1);
INSERT INTO `sys_user_role` VALUES (1750724537434525697, 1);
INSERT INTO `sys_user_role` VALUES (1750743381616119810, 1);
INSERT INTO `sys_user_role` VALUES (1750822931356192769, 1);
INSERT INTO `sys_user_role` VALUES (1750823004563574785, 1);
INSERT INTO `sys_user_role` VALUES (1751548639330177026, 1);
INSERT INTO `sys_user_role` VALUES (1751796140318658561, 1);
INSERT INTO `sys_user_role` VALUES (1751889049818763265, 1);
INSERT INTO `sys_user_role` VALUES (1751896081141600258, 1);
INSERT INTO `sys_user_role` VALUES (1751949653564723201, 1);
INSERT INTO `sys_user_role` VALUES (1751955373517443073, 1);
INSERT INTO `sys_user_role` VALUES (1751980511470292993, 1);
INSERT INTO `sys_user_role` VALUES (1752128867307884546, 1);
INSERT INTO `sys_user_role` VALUES (1752128948195037185, 1);
INSERT INTO `sys_user_role` VALUES (1752138835683708930, 1);
INSERT INTO `sys_user_role` VALUES (1752148500127682561, 1);
INSERT INTO `sys_user_role` VALUES (1752276638077816834, 1);
INSERT INTO `sys_user_role` VALUES (1752299834210521089, 1);
INSERT INTO `sys_user_role` VALUES (1752306117726703618, 1);
INSERT INTO `sys_user_role` VALUES (1752504006021222402, 1);
INSERT INTO `sys_user_role` VALUES (1752602885546840066, 1);
INSERT INTO `sys_user_role` VALUES (1752724639351050242, 1);
INSERT INTO `sys_user_role` VALUES (1753215436756357122, 1);
INSERT INTO `sys_user_role` VALUES (1753402656570216449, 1);
INSERT INTO `sys_user_role` VALUES (1753486557368029185, 1);
INSERT INTO `sys_user_role` VALUES (1753797902466551809, 1);
INSERT INTO `sys_user_role` VALUES (1753967757819908098, 1);
INSERT INTO `sys_user_role` VALUES (1754016754462887938, 1);
INSERT INTO `sys_user_role` VALUES (1754029247868440577, 1);
INSERT INTO `sys_user_role` VALUES (1754413960445562882, 1);
INSERT INTO `sys_user_role` VALUES (1754424078633537538, 1);
INSERT INTO `sys_user_role` VALUES (1754764137119354881, 1);
INSERT INTO `sys_user_role` VALUES (1755042084761899009, 1);
INSERT INTO `sys_user_role` VALUES (1755047141691625473, 1);
INSERT INTO `sys_user_role` VALUES (1756274975479173121, 1);
INSERT INTO `sys_user_role` VALUES (1756308183021260801, 1);
INSERT INTO `sys_user_role` VALUES (1757325877958938626, 1);
INSERT INTO `sys_user_role` VALUES (1758445439802675202, 1);
INSERT INTO `sys_user_role` VALUES (1759032628991234049, 1);
INSERT INTO `sys_user_role` VALUES (1759050804781125634, 1);
INSERT INTO `sys_user_role` VALUES (1759089524834045954, 1);
INSERT INTO `sys_user_role` VALUES (1759092949802029057, 1);
INSERT INTO `sys_user_role` VALUES (1759100324189573121, 1);
INSERT INTO `sys_user_role` VALUES (1759103449889771521, 1);
INSERT INTO `sys_user_role` VALUES (1759147026191749121, 1);
INSERT INTO `sys_user_role` VALUES (1759413482020147202, 1);
INSERT INTO `sys_user_role` VALUES (1759427862430486529, 1);
INSERT INTO `sys_user_role` VALUES (1759428010174844929, 1);
INSERT INTO `sys_user_role` VALUES (1759496088514465794, 1);
INSERT INTO `sys_user_role` VALUES (1759764705965510657, 1);
INSERT INTO `sys_user_role` VALUES (1759777481207320578, 1);
INSERT INTO `sys_user_role` VALUES (1759806155667279873, 1);
INSERT INTO `sys_user_role` VALUES (1759812015655227394, 1);
INSERT INTO `sys_user_role` VALUES (1759815447778693121, 1);
INSERT INTO `sys_user_role` VALUES (1759832486966726658, 1);
INSERT INTO `sys_user_role` VALUES (1759858071113830402, 1);
INSERT INTO `sys_user_role` VALUES (1759863475847827458, 1);
INSERT INTO `sys_user_role` VALUES (1759868018195173378, 1);
INSERT INTO `sys_user_role` VALUES (1759869729374736385, 1);
INSERT INTO `sys_user_role` VALUES (1760186079276175362, 1);
INSERT INTO `sys_user_role` VALUES (1760319626808922114, 1);
INSERT INTO `sys_user_role` VALUES (1760347236137963522, 1);
INSERT INTO `sys_user_role` VALUES (1760358546837868546, 1);
INSERT INTO `sys_user_role` VALUES (1760377107434180609, 1);
INSERT INTO `sys_user_role` VALUES (1760472305161998338, 1);
INSERT INTO `sys_user_role` VALUES (1760472829932343298, 1);
INSERT INTO `sys_user_role` VALUES (1760477732188721153, 1);
INSERT INTO `sys_user_role` VALUES (1760502088176504833, 1);
INSERT INTO `sys_user_role` VALUES (1760508166310203394, 1);
INSERT INTO `sys_user_role` VALUES (1760511294409543681, 1);
INSERT INTO `sys_user_role` VALUES (1760562604135682049, 1);
INSERT INTO `sys_user_role` VALUES (1760841877480280066, 1);
INSERT INTO `sys_user_role` VALUES (1760896840365510658, 1);
INSERT INTO `sys_user_role` VALUES (1760903600501428226, 1);
INSERT INTO `sys_user_role` VALUES (1761404022634844162, 1);
INSERT INTO `sys_user_role` VALUES (1761954868732891138, 1);
INSERT INTO `sys_user_role` VALUES (1761955584197267458, 1);
INSERT INTO `sys_user_role` VALUES (1762003524345401345, 1);
INSERT INTO `sys_user_role` VALUES (1762004833618366465, 1);
INSERT INTO `sys_user_role` VALUES (1762010183880937474, 1);
INSERT INTO `sys_user_role` VALUES (1762298283890839554, 1);
INSERT INTO `sys_user_role` VALUES (1762363188014747649, 1);
INSERT INTO `sys_user_role` VALUES (1762389902388367361, 1);
INSERT INTO `sys_user_role` VALUES (1762401081961746434, 1);
INSERT INTO `sys_user_role` VALUES (1762481911417540610, 1);
INSERT INTO `sys_user_role` VALUES (1762482221645041665, 1);
INSERT INTO `sys_user_role` VALUES (1762482243174404097, 1);
INSERT INTO `sys_user_role` VALUES (1762483838461153282, 1);
INSERT INTO `sys_user_role` VALUES (1762487212380262401, 1);
INSERT INTO `sys_user_role` VALUES (1762498553535008770, 1);
INSERT INTO `sys_user_role` VALUES (1762636163465138177, 1);
INSERT INTO `sys_user_role` VALUES (1762655625413185537, 1);
INSERT INTO `sys_user_role` VALUES (1762656108559257601, 1);
INSERT INTO `sys_user_role` VALUES (1762673833499217922, 1);
INSERT INTO `sys_user_role` VALUES (1762677825344163842, 1);
INSERT INTO `sys_user_role` VALUES (1762677876015550465, 1);
INSERT INTO `sys_user_role` VALUES (1762678082262061057, 1);
INSERT INTO `sys_user_role` VALUES (1762678138012749825, 1);
INSERT INTO `sys_user_role` VALUES (1762678144652333057, 1);
INSERT INTO `sys_user_role` VALUES (1762678174192816129, 1);
INSERT INTO `sys_user_role` VALUES (1762678472563019777, 1);
INSERT INTO `sys_user_role` VALUES (1762678534596775938, 1);
INSERT INTO `sys_user_role` VALUES (1762678534894571521, 1);
INSERT INTO `sys_user_role` VALUES (1762678581635895298, 1);
INSERT INTO `sys_user_role` VALUES (1762678844920745985, 1);
INSERT INTO `sys_user_role` VALUES (1762679194973163522, 1);
INSERT INTO `sys_user_role` VALUES (1762679425299173378, 1);
INSERT INTO `sys_user_role` VALUES (1762679810776682498, 1);
INSERT INTO `sys_user_role` VALUES (1762679862656028674, 1);
INSERT INTO `sys_user_role` VALUES (1762679937360777217, 1);
INSERT INTO `sys_user_role` VALUES (1762680184698884098, 1);
INSERT INTO `sys_user_role` VALUES (1762680290076577794, 1);
INSERT INTO `sys_user_role` VALUES (1762680350055124993, 1);
INSERT INTO `sys_user_role` VALUES (1762681014038614017, 1);
INSERT INTO `sys_user_role` VALUES (1762681042207559681, 1);
INSERT INTO `sys_user_role` VALUES (1762681082732924929, 1);
INSERT INTO `sys_user_role` VALUES (1762681088869191682, 1);
INSERT INTO `sys_user_role` VALUES (1762681283195490306, 1);
INSERT INTO `sys_user_role` VALUES (1762681876752420865, 1);
INSERT INTO `sys_user_role` VALUES (1762681980129431553, 1);
INSERT INTO `sys_user_role` VALUES (1762682038488977410, 1);
INSERT INTO `sys_user_role` VALUES (1762682208211488769, 1);
INSERT INTO `sys_user_role` VALUES (1762683406603833346, 1);
INSERT INTO `sys_user_role` VALUES (1762683500048732162, 1);
INSERT INTO `sys_user_role` VALUES (1762683740843724801, 1);
INSERT INTO `sys_user_role` VALUES (1762683806404890625, 1);
INSERT INTO `sys_user_role` VALUES (1762684131715108865, 1);
INSERT INTO `sys_user_role` VALUES (1762684408442703874, 1);
INSERT INTO `sys_user_role` VALUES (1762684686994821121, 1);
INSERT INTO `sys_user_role` VALUES (1762686405808017409, 1);
INSERT INTO `sys_user_role` VALUES (1762687370061729794, 1);
INSERT INTO `sys_user_role` VALUES (1762687537527705602, 1);
INSERT INTO `sys_user_role` VALUES (1762687814947360769, 1);
INSERT INTO `sys_user_role` VALUES (1762688734347186177, 1);
INSERT INTO `sys_user_role` VALUES (1762690035701305346, 1);
INSERT INTO `sys_user_role` VALUES (1762690104575971330, 1);
INSERT INTO `sys_user_role` VALUES (1762691273243283457, 1);
INSERT INTO `sys_user_role` VALUES (1762691277462753282, 1);
INSERT INTO `sys_user_role` VALUES (1762692468406013954, 1);
INSERT INTO `sys_user_role` VALUES (1762693304498573314, 1);
INSERT INTO `sys_user_role` VALUES (1762693710704332801, 1);
INSERT INTO `sys_user_role` VALUES (1762694382220791809, 1);
INSERT INTO `sys_user_role` VALUES (1762696242545610754, 1);
INSERT INTO `sys_user_role` VALUES (1762696275626086402, 1);
INSERT INTO `sys_user_role` VALUES (1762696945854894082, 1);
INSERT INTO `sys_user_role` VALUES (1762698940057702402, 1);
INSERT INTO `sys_user_role` VALUES (1762699511732948994, 1);
INSERT INTO `sys_user_role` VALUES (1762701338956320769, 1);
INSERT INTO `sys_user_role` VALUES (1762701352860438530, 1);
INSERT INTO `sys_user_role` VALUES (1762703221934575617, 1);
INSERT INTO `sys_user_role` VALUES (1762705239214444546, 1);
INSERT INTO `sys_user_role` VALUES (1762705858788642817, 1);
INSERT INTO `sys_user_role` VALUES (1762706220585111553, 1);
INSERT INTO `sys_user_role` VALUES (1762707979655237633, 1);
INSERT INTO `sys_user_role` VALUES (1762709372369686529, 1);
INSERT INTO `sys_user_role` VALUES (1762717698755186689, 1);
INSERT INTO `sys_user_role` VALUES (1762719280540471297, 1);
INSERT INTO `sys_user_role` VALUES (1762719395619590146, 1);
INSERT INTO `sys_user_role` VALUES (1762721161459322881, 1);
INSERT INTO `sys_user_role` VALUES (1762721300685049857, 1);
INSERT INTO `sys_user_role` VALUES (1762724284441612290, 1);
INSERT INTO `sys_user_role` VALUES (1762728759105474561, 1);
INSERT INTO `sys_user_role` VALUES (1762732886506131458, 1);
INSERT INTO `sys_user_role` VALUES (1762744418904354818, 1);
INSERT INTO `sys_user_role` VALUES (1762749711537188865, 1);
INSERT INTO `sys_user_role` VALUES (1762749741056700418, 1);
INSERT INTO `sys_user_role` VALUES (1762750396991320065, 1);
INSERT INTO `sys_user_role` VALUES (1762752966828797954, 1);
INSERT INTO `sys_user_role` VALUES (1762753464445218817, 1);
INSERT INTO `sys_user_role` VALUES (1762753558548623362, 1);
INSERT INTO `sys_user_role` VALUES (1762755306625478657, 1);
INSERT INTO `sys_user_role` VALUES (1762756726481268737, 1);
INSERT INTO `sys_user_role` VALUES (1762756744172843010, 1);
INSERT INTO `sys_user_role` VALUES (1762760948073410562, 1);
INSERT INTO `sys_user_role` VALUES (1762768424588062721, 1);
INSERT INTO `sys_user_role` VALUES (1762770353779159041, 1);
INSERT INTO `sys_user_role` VALUES (1762770690174922754, 1);
INSERT INTO `sys_user_role` VALUES (1762773352299671554, 1);
INSERT INTO `sys_user_role` VALUES (1762809323107954689, 1);
INSERT INTO `sys_user_role` VALUES (1762839585439133698, 1);
INSERT INTO `sys_user_role` VALUES (1762854389474177026, 1);
INSERT INTO `sys_user_role` VALUES (1762962461110611969, 1);
INSERT INTO `sys_user_role` VALUES (1763011242199920642, 1);
INSERT INTO `sys_user_role` VALUES (1763014994155843586, 1);
INSERT INTO `sys_user_role` VALUES (1763017291741048833, 1);
INSERT INTO `sys_user_role` VALUES (1763021759299760129, 1);
INSERT INTO `sys_user_role` VALUES (1763033286434140162, 1);
INSERT INTO `sys_user_role` VALUES (1763034914528735233, 1);
INSERT INTO `sys_user_role` VALUES (1763039329885138945, 1);
INSERT INTO `sys_user_role` VALUES (1763046791925248001, 1);
INSERT INTO `sys_user_role` VALUES (1763059898533851137, 1);
INSERT INTO `sys_user_role` VALUES (1763074956366229505, 1);
INSERT INTO `sys_user_role` VALUES (1763083906738335746, 1);
INSERT INTO `sys_user_role` VALUES (1763087371808059394, 1);
INSERT INTO `sys_user_role` VALUES (1763110723763351554, 1);
INSERT INTO `sys_user_role` VALUES (1763119583433633794, 1);
INSERT INTO `sys_user_role` VALUES (1763121912195100674, 1);
INSERT INTO `sys_user_role` VALUES (1763150617374142466, 1);
INSERT INTO `sys_user_role` VALUES (1763219512067928065, 1);
INSERT INTO `sys_user_role` VALUES (1763232955600777217, 1);
INSERT INTO `sys_user_role` VALUES (1763234635201425410, 1);
INSERT INTO `sys_user_role` VALUES (1763246126281568257, 1);
INSERT INTO `sys_user_role` VALUES (1763323873230106626, 1);
INSERT INTO `sys_user_role` VALUES (1763384782623387650, 1);
INSERT INTO `sys_user_role` VALUES (1763386804647014401, 1);
INSERT INTO `sys_user_role` VALUES (1763396269777661953, 1);
INSERT INTO `sys_user_role` VALUES (1763405607485353985, 1);
INSERT INTO `sys_user_role` VALUES (1763432831823425537, 1);
INSERT INTO `sys_user_role` VALUES (1763453676952268802, 1);
INSERT INTO `sys_user_role` VALUES (1763456811204653057, 1);
INSERT INTO `sys_user_role` VALUES (1763461579713064962, 1);
INSERT INTO `sys_user_role` VALUES (1763491204732379137, 1);
INSERT INTO `sys_user_role` VALUES (1763497378051612674, 1);
INSERT INTO `sys_user_role` VALUES (1763559058706096130, 1);
INSERT INTO `sys_user_role` VALUES (1763577018824876033, 1);
INSERT INTO `sys_user_role` VALUES (1763633124087521281, 1);
INSERT INTO `sys_user_role` VALUES (1763886812869775362, 1);
INSERT INTO `sys_user_role` VALUES (1763913997563285506, 1);
INSERT INTO `sys_user_role` VALUES (1764173595432013826, 1);
INSERT INTO `sys_user_role` VALUES (1764261292183998465, 1);
INSERT INTO `sys_user_role` VALUES (1764287995094585346, 1);
INSERT INTO `sys_user_role` VALUES (1764461290695774209, 1);
INSERT INTO `sys_user_role` VALUES (1764474718197993473, 1);
INSERT INTO `sys_user_role` VALUES (1764482496870305794, 1);
INSERT INTO `sys_user_role` VALUES (1764495637402439682, 1);
INSERT INTO `sys_user_role` VALUES (1764498159743619073, 1);
INSERT INTO `sys_user_role` VALUES (1764498751559913473, 1);
INSERT INTO `sys_user_role` VALUES (1764514945641828354, 1);
INSERT INTO `sys_user_role` VALUES (1764519088087453698, 1);
INSERT INTO `sys_user_role` VALUES (1764520899728986114, 1);
INSERT INTO `sys_user_role` VALUES (1764525084016988161, 1);
INSERT INTO `sys_user_role` VALUES (1764539443405475842, 1);
INSERT INTO `sys_user_role` VALUES (1764564174649249794, 1);
INSERT INTO `sys_user_role` VALUES (1764583176607977474, 1);
INSERT INTO `sys_user_role` VALUES (1764607755468505089, 1);
INSERT INTO `sys_user_role` VALUES (1764634462757920770, 1);
INSERT INTO `sys_user_role` VALUES (1764827973771915265, 1);
INSERT INTO `sys_user_role` VALUES (1764831906313596929, 1);
INSERT INTO `sys_user_role` VALUES (1764857801929715713, 1);
INSERT INTO `sys_user_role` VALUES (1764882243925913602, 1);
INSERT INTO `sys_user_role` VALUES (1764897874259816449, 1);
INSERT INTO `sys_user_role` VALUES (1764945289142677505, 1);
INSERT INTO `sys_user_role` VALUES (1764973230396354562, 1);
INSERT INTO `sys_user_role` VALUES (1765026702110044161, 1);
INSERT INTO `sys_user_role` VALUES (1765029529888829441, 1);
INSERT INTO `sys_user_role` VALUES (1765032464647532546, 1);
INSERT INTO `sys_user_role` VALUES (1765189908342321154, 1);
INSERT INTO `sys_user_role` VALUES (1765214567611838465, 1);
INSERT INTO `sys_user_role` VALUES (1765219002413035521, 1);
INSERT INTO `sys_user_role` VALUES (1765220951434801153, 1);
INSERT INTO `sys_user_role` VALUES (1765248990147325954, 1);
INSERT INTO `sys_user_role` VALUES (1765249652247572481, 1);
INSERT INTO `sys_user_role` VALUES (1765256689840893953, 1);
INSERT INTO `sys_user_role` VALUES (1765258070287003649, 1);
INSERT INTO `sys_user_role` VALUES (1765276219292069890, 1);
INSERT INTO `sys_user_role` VALUES (1765276256986279938, 1);
INSERT INTO `sys_user_role` VALUES (1765288006737539074, 1);
INSERT INTO `sys_user_role` VALUES (1765312970979094529, 1);
INSERT INTO `sys_user_role` VALUES (1765626857976840193, 1);
INSERT INTO `sys_user_role` VALUES (1765662415604236289, 1);
INSERT INTO `sys_user_role` VALUES (1765673187432546306, 1);
INSERT INTO `sys_user_role` VALUES (1765733893087510530, 1);
INSERT INTO `sys_user_role` VALUES (1765927148689326081, 1);
INSERT INTO `sys_user_role` VALUES (1765946481549279233, 1);
INSERT INTO `sys_user_role` VALUES (1765987575418880002, 1);
INSERT INTO `sys_user_role` VALUES (1765991619675848705, 1);
INSERT INTO `sys_user_role` VALUES (1765997037533822977, 1);
INSERT INTO `sys_user_role` VALUES (1766008273063411714, 1);
INSERT INTO `sys_user_role` VALUES (1766011496348286978, 1);
INSERT INTO `sys_user_role` VALUES (1766017335771561986, 1);
INSERT INTO `sys_user_role` VALUES (1766020112446947329, 1);
INSERT INTO `sys_user_role` VALUES (1766085955713269762, 1);
INSERT INTO `sys_user_role` VALUES (1766102635604639746, 1);
INSERT INTO `sys_user_role` VALUES (1766323008493355009, 1);
INSERT INTO `sys_user_role` VALUES (1766387294112612353, 1);
INSERT INTO `sys_user_role` VALUES (1766842982618136577, 1);
INSERT INTO `sys_user_role` VALUES (1767018925722730497, 1);
INSERT INTO `sys_user_role` VALUES (1767098572703563778, 1);
INSERT INTO `sys_user_role` VALUES (1767193870939488258, 1);
INSERT INTO `sys_user_role` VALUES (1767371461667356673, 1);
INSERT INTO `sys_user_role` VALUES (1767472876167397377, 1);
INSERT INTO `sys_user_role` VALUES (1767484503956684801, 1);
INSERT INTO `sys_user_role` VALUES (1767494435045146626, 1);
INSERT INTO `sys_user_role` VALUES (1767502928200368129, 1);
INSERT INTO `sys_user_role` VALUES (1767790695329333250, 1);
INSERT INTO `sys_user_role` VALUES (1767797421759823874, 1);
INSERT INTO `sys_user_role` VALUES (1767867514107756545, 1);
INSERT INTO `sys_user_role` VALUES (1768123513418842114, 1);
INSERT INTO `sys_user_role` VALUES (1768125846164897794, 1);
INSERT INTO `sys_user_role` VALUES (1768137512021688322, 1);
INSERT INTO `sys_user_role` VALUES (1768172797870768129, 1);
INSERT INTO `sys_user_role` VALUES (1768257272084463617, 1);
INSERT INTO `sys_user_role` VALUES (1768452168263172097, 1);
INSERT INTO `sys_user_role` VALUES (1768487959811096578, 1);
INSERT INTO `sys_user_role` VALUES (1768522172358754306, 1);
INSERT INTO `sys_user_role` VALUES (1768523379651411969, 1);
INSERT INTO `sys_user_role` VALUES (1768528826072596482, 1);
INSERT INTO `sys_user_role` VALUES (1768554562896560130, 1);
INSERT INTO `sys_user_role` VALUES (1768560191165988866, 1);
INSERT INTO `sys_user_role` VALUES (1768560307197214722, 1);
INSERT INTO `sys_user_role` VALUES (1768561334289989633, 1);
INSERT INTO `sys_user_role` VALUES (1768565063735083009, 1);
INSERT INTO `sys_user_role` VALUES (1768570261782167553, 1);
INSERT INTO `sys_user_role` VALUES (1768598711431626753, 1);
INSERT INTO `sys_user_role` VALUES (1768635967806668802, 1);
INSERT INTO `sys_user_role` VALUES (1768887604487946241, 1);
INSERT INTO `sys_user_role` VALUES (1768911351987077122, 1);
INSERT INTO `sys_user_role` VALUES (1769186172289449986, 1);
INSERT INTO `sys_user_role` VALUES (1769408371134857218, 1);
INSERT INTO `sys_user_role` VALUES (1769520576635371521, 1);
INSERT INTO `sys_user_role` VALUES (1769561862704758786, 1);
INSERT INTO `sys_user_role` VALUES (1769569234722521089, 1);
INSERT INTO `sys_user_role` VALUES (1769607528399273986, 1);
INSERT INTO `sys_user_role` VALUES (1769617177890553857, 1);
INSERT INTO `sys_user_role` VALUES (1769663440459694082, 1);
INSERT INTO `sys_user_role` VALUES (1769908456541233154, 1);
INSERT INTO `sys_user_role` VALUES (1769957357877043201, 1);
INSERT INTO `sys_user_role` VALUES (1770021611783168002, 1);
INSERT INTO `sys_user_role` VALUES (1770063295095087106, 1);
INSERT INTO `sys_user_role` VALUES (1770063700436819970, 1);
INSERT INTO `sys_user_role` VALUES (1770281104395837442, 1);
INSERT INTO `sys_user_role` VALUES (1770288338521661441, 1);
INSERT INTO `sys_user_role` VALUES (1770322814056333313, 1);
INSERT INTO `sys_user_role` VALUES (1770338641849679874, 1);
INSERT INTO `sys_user_role` VALUES (1770351581952802817, 1);
INSERT INTO `sys_user_role` VALUES (1770357305466486786, 1);
INSERT INTO `sys_user_role` VALUES (1770364755406028802, 1);
INSERT INTO `sys_user_role` VALUES (1770381062524436482, 1);
INSERT INTO `sys_user_role` VALUES (1770470677998534657, 1);
INSERT INTO `sys_user_role` VALUES (1770642413331218434, 1);
INSERT INTO `sys_user_role` VALUES (1770648858382630914, 1);
INSERT INTO `sys_user_role` VALUES (1770715116272680962, 1);
INSERT INTO `sys_user_role` VALUES (1770720646688997377, 1);
INSERT INTO `sys_user_role` VALUES (1770726609303175170, 1);
INSERT INTO `sys_user_role` VALUES (1770757521378181121, 1);
INSERT INTO `sys_user_role` VALUES (1770759021907214338, 1);
INSERT INTO `sys_user_role` VALUES (1771002145573240833, 1);
INSERT INTO `sys_user_role` VALUES (1771019340902629377, 1);
INSERT INTO `sys_user_role` VALUES (1771085212270788610, 1);
INSERT INTO `sys_user_role` VALUES (1771091102206066689, 1);
INSERT INTO `sys_user_role` VALUES (1771105696307806210, 1);
INSERT INTO `sys_user_role` VALUES (1771529088861274114, 1);
INSERT INTO `sys_user_role` VALUES (1772148936234565634, 1);
INSERT INTO `sys_user_role` VALUES (1772170742823714818, 1);
INSERT INTO `sys_user_role` VALUES (1772173596070313986, 1);
INSERT INTO `sys_user_role` VALUES (1772181791232819201, 1);
INSERT INTO `sys_user_role` VALUES (1772807697592832001, 1);
INSERT INTO `sys_user_role` VALUES (1772821509767254018, 1);
INSERT INTO `sys_user_role` VALUES (1772947270113251330, 1);
INSERT INTO `sys_user_role` VALUES (1773149840576434178, 1);
INSERT INTO `sys_user_role` VALUES (1773180693536919554, 1);
INSERT INTO `sys_user_role` VALUES (1773192472325345282, 1);
INSERT INTO `sys_user_role` VALUES (1773200350612377601, 1);
INSERT INTO `sys_user_role` VALUES (1773307685607395329, 1);
INSERT INTO `sys_user_role` VALUES (1773529379840282625, 1);
INSERT INTO `sys_user_role` VALUES (1773543535003914241, 1);
INSERT INTO `sys_user_role` VALUES (1773615949826052097, 1);
INSERT INTO `sys_user_role` VALUES (1773714968015278082, 1);
INSERT INTO `sys_user_role` VALUES (1773741523022123010, 1);
INSERT INTO `sys_user_role` VALUES (1773774290929848321, 1);
INSERT INTO `sys_user_role` VALUES (1773969452180258818, 1);
INSERT INTO `sys_user_role` VALUES (1774094144111198210, 1);
INSERT INTO `sys_user_role` VALUES (1774326191970926594, 1);
INSERT INTO `sys_user_role` VALUES (1774595110106685441, 1);
INSERT INTO `sys_user_role` VALUES (1774603290157113346, 1);
INSERT INTO `sys_user_role` VALUES (1774671916088287233, 1);
INSERT INTO `sys_user_role` VALUES (1774712059876728833, 1);
INSERT INTO `sys_user_role` VALUES (1775005868787359746, 1);
INSERT INTO `sys_user_role` VALUES (1775039514470637569, 1);
INSERT INTO `sys_user_role` VALUES (1775046202846208002, 1);
INSERT INTO `sys_user_role` VALUES (1775055115012399106, 1);
INSERT INTO `sys_user_role` VALUES (1775058985780371458, 1);
INSERT INTO `sys_user_role` VALUES (1775066829695082497, 1);
INSERT INTO `sys_user_role` VALUES (1775078808497283074, 1);
INSERT INTO `sys_user_role` VALUES (1775109977754427393, 1);
INSERT INTO `sys_user_role` VALUES (1775109977771204609, 1);
INSERT INTO `sys_user_role` VALUES (1775192704981786626, 1);
INSERT INTO `sys_user_role` VALUES (1775421589681987586, 1);
INSERT INTO `sys_user_role` VALUES (1776124571507613697, 1);
INSERT INTO `sys_user_role` VALUES (1776550027549597698, 1);
INSERT INTO `sys_user_role` VALUES (1776815081159254018, 1);
INSERT INTO `sys_user_role` VALUES (1776827459129171969, 1);
INSERT INTO `sys_user_role` VALUES (1776861348769947650, 1);
INSERT INTO `sys_user_role` VALUES (1776864185373548546, 1);
INSERT INTO `sys_user_role` VALUES (1776871215274516482, 1);
INSERT INTO `sys_user_role` VALUES (1776872376396275714, 1);
INSERT INTO `sys_user_role` VALUES (1776889562355589122, 1);
INSERT INTO `sys_user_role` VALUES (1777118704363757570, 1);
INSERT INTO `sys_user_role` VALUES (1777126438664527874, 1);
INSERT INTO `sys_user_role` VALUES (1777157190659727362, 1);
INSERT INTO `sys_user_role` VALUES (1777217669537062914, 1);
INSERT INTO `sys_user_role` VALUES (1777220647320936449, 1);
INSERT INTO `sys_user_role` VALUES (1777252116550508545, 1);
INSERT INTO `sys_user_role` VALUES (1777260896986193921, 1);
INSERT INTO `sys_user_role` VALUES (1777296499484254210, 1);
INSERT INTO `sys_user_role` VALUES (1777301747972038657, 1);
INSERT INTO `sys_user_role` VALUES (1777363539016409089, 1);
INSERT INTO `sys_user_role` VALUES (1777483372982820866, 1);
INSERT INTO `sys_user_role` VALUES (1777537906459402242, 1);
INSERT INTO `sys_user_role` VALUES (1777610641428570114, 1);
INSERT INTO `sys_user_role` VALUES (1777613556604067842, 1);
INSERT INTO `sys_user_role` VALUES (1777718773123244034, 1);
INSERT INTO `sys_user_role` VALUES (1777743939492503554, 1);
INSERT INTO `sys_user_role` VALUES (1777887539056467969, 1);
INSERT INTO `sys_user_role` VALUES (1777887799262699521, 1);
INSERT INTO `sys_user_role` VALUES (1777890253115088897, 1);
INSERT INTO `sys_user_role` VALUES (1777909423068274689, 1);
INSERT INTO `sys_user_role` VALUES (1777930481544585218, 1);
INSERT INTO `sys_user_role` VALUES (1777954050559303681, 1);
INSERT INTO `sys_user_role` VALUES (1778078614597525506, 1);
INSERT INTO `sys_user_role` VALUES (1778307871026307073, 1);
INSERT INTO `sys_user_role` VALUES (1778341191034462209, 1);
INSERT INTO `sys_user_role` VALUES (1778352526686281729, 1);
INSERT INTO `sys_user_role` VALUES (1778591039688138754, 1);
INSERT INTO `sys_user_role` VALUES (1778625241280274433, 1);
INSERT INTO `sys_user_role` VALUES (1778645603636338689, 1);
INSERT INTO `sys_user_role` VALUES (1779329016437530626, 1);
INSERT INTO `sys_user_role` VALUES (1779509451201306625, 1);
INSERT INTO `sys_user_role` VALUES (1781359789389049858, 1);
INSERT INTO `sys_user_role` VALUES (1781463900025450497, 1);
INSERT INTO `sys_user_role` VALUES (1781519961809940482, 1);
INSERT INTO `sys_user_role` VALUES (1781570458679963650, 1);
INSERT INTO `sys_user_role` VALUES (1781679536911609858, 1);
INSERT INTO `sys_user_role` VALUES (1781680345497923586, 1);
INSERT INTO `sys_user_role` VALUES (1781938051479711745, 1);
INSERT INTO `sys_user_role` VALUES (1781979644345659393, 1);
INSERT INTO `sys_user_role` VALUES (1781982608724537345, 1);
INSERT INTO `sys_user_role` VALUES (1782339521316294658, 1);
INSERT INTO `sys_user_role` VALUES (1782584811885596674, 1);
INSERT INTO `sys_user_role` VALUES (1782597966938411009, 1);
INSERT INTO `sys_user_role` VALUES (1782598345608564738, 1);
INSERT INTO `sys_user_role` VALUES (1782599696132509698, 1);
INSERT INTO `sys_user_role` VALUES (1782655923667505153, 1);
INSERT INTO `sys_user_role` VALUES (1782658558470557698, 1);
INSERT INTO `sys_user_role` VALUES (1782697212870037505, 1);
INSERT INTO `sys_user_role` VALUES (1782711689380270082, 1);
INSERT INTO `sys_user_role` VALUES (1782733890905083906, 1);
INSERT INTO `sys_user_role` VALUES (1782734018948796418, 1);
INSERT INTO `sys_user_role` VALUES (1782741134992379906, 1);
INSERT INTO `sys_user_role` VALUES (1782926062560382978, 1);
INSERT INTO `sys_user_role` VALUES (1782941277477834753, 1);
INSERT INTO `sys_user_role` VALUES (1782982532157050881, 1);
INSERT INTO `sys_user_role` VALUES (1783068876598317057, 1);
INSERT INTO `sys_user_role` VALUES (1783086777506107393, 1);
INSERT INTO `sys_user_role` VALUES (1783144268357079041, 1);
INSERT INTO `sys_user_role` VALUES (1783297415947915265, 1);
INSERT INTO `sys_user_role` VALUES (1783310569679523841, 1);
INSERT INTO `sys_user_role` VALUES (1783326930816372738, 1);
INSERT INTO `sys_user_role` VALUES (1783358421143293953, 1);
INSERT INTO `sys_user_role` VALUES (1783421941125910530, 1);
INSERT INTO `sys_user_role` VALUES (1783439451980206081, 1);
INSERT INTO `sys_user_role` VALUES (1783471940098494466, 1);
INSERT INTO `sys_user_role` VALUES (1783777388311777281, 1);
INSERT INTO `sys_user_role` VALUES (1783796572785643521, 1);
INSERT INTO `sys_user_role` VALUES (1783877442208960514, 1);
INSERT INTO `sys_user_role` VALUES (1784199358216048642, 1);
INSERT INTO `sys_user_role` VALUES (1784389326918029313, 1);
INSERT INTO `sys_user_role` VALUES (1784400528377286657, 1);
INSERT INTO `sys_user_role` VALUES (1784435756558880770, 1);
INSERT INTO `sys_user_role` VALUES (1784457537797656577, 1);
INSERT INTO `sys_user_role` VALUES (1784521057603538945, 1);
INSERT INTO `sys_user_role` VALUES (1784522252246724609, 1);
INSERT INTO `sys_user_role` VALUES (1784548227567202306, 1);
INSERT INTO `sys_user_role` VALUES (1784569508068995073, 1);
INSERT INTO `sys_user_role` VALUES (1784777389905162242, 1);
INSERT INTO `sys_user_role` VALUES (1784783910114308097, 1);
INSERT INTO `sys_user_role` VALUES (1784821184902344705, 1);
INSERT INTO `sys_user_role` VALUES (1784838825360633858, 1);
INSERT INTO `sys_user_role` VALUES (1784870260805087233, 1);
INSERT INTO `sys_user_role` VALUES (1784910451020279810, 1);
INSERT INTO `sys_user_role` VALUES (1785130539233193985, 1);
INSERT INTO `sys_user_role` VALUES (1785240710601125890, 1);
INSERT INTO `sys_user_role` VALUES (1785360485289439233, 1);
INSERT INTO `sys_user_role` VALUES (1785588726424023041, 1);
INSERT INTO `sys_user_role` VALUES (1785975035152019458, 1);
INSERT INTO `sys_user_role` VALUES (1786448824117735425, 1);
INSERT INTO `sys_user_role` VALUES (1787036511853850625, 1);
INSERT INTO `sys_user_role` VALUES (1787040098730356738, 1);
INSERT INTO `sys_user_role` VALUES (1787442869522636802, 1);
INSERT INTO `sys_user_role` VALUES (1787802087576530946, 1);
INSERT INTO `sys_user_role` VALUES (1787878100067119105, 1);
INSERT INTO `sys_user_role` VALUES (1788016335816716290, 1);
INSERT INTO `sys_user_role` VALUES (1788135951385718786, 1);
INSERT INTO `sys_user_role` VALUES (1788136924611047425, 1);
INSERT INTO `sys_user_role` VALUES (1788564791958401026, 1);
INSERT INTO `sys_user_role` VALUES (1788861563763126273, 1);
INSERT INTO `sys_user_role` VALUES (1789104577664217090, 1);
INSERT INTO `sys_user_role` VALUES (1789215891946434561, 1);
INSERT INTO `sys_user_role` VALUES (1789891068120231937, 1);
INSERT INTO `sys_user_role` VALUES (1789916787885961218, 1);
INSERT INTO `sys_user_role` VALUES (1790285085844664322, 1);
INSERT INTO `sys_user_role` VALUES (1790395963663413250, 1);
INSERT INTO `sys_user_role` VALUES (1790626495441698817, 1);
INSERT INTO `sys_user_role` VALUES (1790733204311015425, 1);
INSERT INTO `sys_user_role` VALUES (1790747738857832449, 1);
INSERT INTO `sys_user_role` VALUES (1790893072141549570, 1);
INSERT INTO `sys_user_role` VALUES (1790953693902045186, 1);
INSERT INTO `sys_user_role` VALUES (1790986267617689601, 1);
INSERT INTO `sys_user_role` VALUES (1791058271444172801, 1);
INSERT INTO `sys_user_role` VALUES (1791123542645178370, 1);
INSERT INTO `sys_user_role` VALUES (1791170948304764929, 1);
INSERT INTO `sys_user_role` VALUES (1791173160204533762, 1);
INSERT INTO `sys_user_role` VALUES (1791181681805524994, 1);
INSERT INTO `sys_user_role` VALUES (1791184448041287681, 1);
INSERT INTO `sys_user_role` VALUES (1791281872491544578, 1);
INSERT INTO `sys_user_role` VALUES (1791281970680201217, 1);
INSERT INTO `sys_user_role` VALUES (1791283037744693249, 1);
INSERT INTO `sys_user_role` VALUES (1791285337913589762, 1);
INSERT INTO `sys_user_role` VALUES (1791289816255856641, 1);
INSERT INTO `sys_user_role` VALUES (1791296357612683266, 1);
INSERT INTO `sys_user_role` VALUES (1791299213191315457, 1);
INSERT INTO `sys_user_role` VALUES (1791308308178829314, 1);
INSERT INTO `sys_user_role` VALUES (1791318977032781826, 1);
INSERT INTO `sys_user_role` VALUES (1791371260403687425, 1);
INSERT INTO `sys_user_role` VALUES (1791387421707116546, 1);
INSERT INTO `sys_user_role` VALUES (1791447204858470402, 1);
INSERT INTO `sys_user_role` VALUES (1791729117863124993, 1);
INSERT INTO `sys_user_role` VALUES (1793165965818912770, 1);
INSERT INTO `sys_user_role` VALUES (1793568337082740737, 1);
INSERT INTO `sys_user_role` VALUES (1794560044937154561, 1);
INSERT INTO `sys_user_role` VALUES (1794749939555143681, 1);
INSERT INTO `sys_user_role` VALUES (1795107096276410369, 1);
INSERT INTO `sys_user_role` VALUES (1795403915137032194, 1);
INSERT INTO `sys_user_role` VALUES (1795789913440296962, 1);
INSERT INTO `sys_user_role` VALUES (1796141206390349825, 1);
INSERT INTO `sys_user_role` VALUES (1796355287995031553, 1);
INSERT INTO `sys_user_role` VALUES (1796407753490997250, 1);
INSERT INTO `sys_user_role` VALUES (1796463188688412674, 1);
INSERT INTO `sys_user_role` VALUES (1796906411999272961, 1);
INSERT INTO `sys_user_role` VALUES (1797537246867791874, 1);
INSERT INTO `sys_user_role` VALUES (1797817711835127809, 1);
INSERT INTO `sys_user_role` VALUES (1797909973524979713, 1);
INSERT INTO `sys_user_role` VALUES (1798175479586791425, 1);
INSERT INTO `sys_user_role` VALUES (1798235243616313345, 1);
INSERT INTO `sys_user_role` VALUES (1798520237534388226, 1);
INSERT INTO `sys_user_role` VALUES (1798712494199840770, 1);
INSERT INTO `sys_user_role` VALUES (1799280384053518338, 1);
INSERT INTO `sys_user_role` VALUES (1799744018567307266, 1);
INSERT INTO `sys_user_role` VALUES (1800533174780338178, 1);
INSERT INTO `sys_user_role` VALUES (1800536812638609409, 1);
INSERT INTO `sys_user_role` VALUES (1800674959565430786, 1);
INSERT INTO `sys_user_role` VALUES (1801079442480996354, 1);
INSERT INTO `sys_user_role` VALUES (1801092008536088577, 1);
INSERT INTO `sys_user_role` VALUES (1801164484339212289, 1);
INSERT INTO `sys_user_role` VALUES (1801390702451924994, 1);
INSERT INTO `sys_user_role` VALUES (1801448239394103297, 1);
INSERT INTO `sys_user_role` VALUES (1801450423980564482, 1);
INSERT INTO `sys_user_role` VALUES (1801600035647299585, 1);
INSERT INTO `sys_user_role` VALUES (1801917626890756098, 1);
INSERT INTO `sys_user_role` VALUES (1802151483346952194, 1);
INSERT INTO `sys_user_role` VALUES (1802185387541962754, 1);
INSERT INTO `sys_user_role` VALUES (1802352201437716481, 1);
INSERT INTO `sys_user_role` VALUES (1802595299652706305, 1);
INSERT INTO `sys_user_role` VALUES (1802615605641519105, 1);
INSERT INTO `sys_user_role` VALUES (1802884960002416641, 1);
INSERT INTO `sys_user_role` VALUES (1803244799710896130, 1);
INSERT INTO `sys_user_role` VALUES (1803310345022251010, 1);
INSERT INTO `sys_user_role` VALUES (1803350775793360898, 1);
INSERT INTO `sys_user_role` VALUES (1803952381528145922, 1);
INSERT INTO `sys_user_role` VALUES (1804409446046400513, 1);
INSERT INTO `sys_user_role` VALUES (1804412156426616834, 1);
INSERT INTO `sys_user_role` VALUES (1805074712967282689, 1);
INSERT INTO `sys_user_role` VALUES (1806151742303535105, 1);
INSERT INTO `sys_user_role` VALUES (1806589360086482945, 1);
INSERT INTO `sys_user_role` VALUES (1806743654970458113, 1);
INSERT INTO `sys_user_role` VALUES (1807019618258419713, 1);
INSERT INTO `sys_user_role` VALUES (1807670449198628866, 1);
INSERT INTO `sys_user_role` VALUES (1808432476074573826, 1);
INSERT INTO `sys_user_role` VALUES (1809093167261450242, 1);
INSERT INTO `sys_user_role` VALUES (1809123002226606082, 1);
INSERT INTO `sys_user_role` VALUES (1811926844047654913, 1);
INSERT INTO `sys_user_role` VALUES (1813103212164841473, 1);
INSERT INTO `sys_user_role` VALUES (1815634871045087233, 1);
INSERT INTO `sys_user_role` VALUES (1816485229208297473, 1);
INSERT INTO `sys_user_role` VALUES (1821084376519434241, 1);
INSERT INTO `sys_user_role` VALUES (1821169552259833858, 1);
INSERT INTO `sys_user_role` VALUES (1821804728467873793, 1);
INSERT INTO `sys_user_role` VALUES (1822834793930637314, 1);
INSERT INTO `sys_user_role` VALUES (1822959243497914370, 1);
INSERT INTO `sys_user_role` VALUES (1826249520908156930, 1);
INSERT INTO `sys_user_role` VALUES (1829035060720123905, 1);
INSERT INTO `sys_user_role` VALUES (1831211798115991553, 1);
INSERT INTO `sys_user_role` VALUES (1831273555001950210, 1);
INSERT INTO `sys_user_role` VALUES (1834083211252416513, 1);
INSERT INTO `sys_user_role` VALUES (1838475187125043201, 1);
INSERT INTO `sys_user_role` VALUES (1846455089220632577, 1);
INSERT INTO `sys_user_role` VALUES (1847910185208987649, 1);
INSERT INTO `sys_user_role` VALUES (1871910972567822337, 1);
INSERT INTO `sys_user_role` VALUES (1897620177094057985, 1);
INSERT INTO `sys_user_role` VALUES (1925795787894333441, 1729685491108446210);
INSERT INTO `sys_user_role` VALUES (1941410818728603649, 2);

-- ----------------------------
-- Table structure for user_conversations
-- ----------------------------
DROP TABLE IF EXISTS `user_conversations`;
CREATE TABLE `user_conversations`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `user_id` bigint(20) NOT NULL COMMENT '用户ID',
  `conversation_title` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '会话标题',
  `conversation_id` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '会话组ID',
  `session_id` bigint(20) NULL DEFAULT NULL COMMENT '关联的chat_session ID',
  `is_current` tinyint(1) NULL DEFAULT 0 COMMENT '是否为当前活跃会话(0:否 1:是)',
  `sort_order` int(11) NULL DEFAULT 0 COMMENT '排序权重',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_session_id`(`session_id` ASC) USING BTREE,
  INDEX `idx_user_current`(`user_id` ASC, `is_current` ASC) USING BTREE,
  INDEX `idx_conversation_id`(`conversation_id` ASC) USING BTREE,
  INDEX `idx_user_conversation`(`user_id` ASC, `conversation_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1963439382304677891 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '用户多会话管理表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of user_conversations
-- ----------------------------
INSERT INTO `user_conversations` VALUES (1, 1, '工作讨论', NULL, 1958454136499048449, 1, 1, '2025-08-29 10:27:32', '2025-08-29 10:27:32');
INSERT INTO `user_conversations` VALUES (2, 1, '学习笔记', NULL, 1958454230078164993, 0, 2, '2025-08-29 10:27:32', '2025-08-29 10:27:32');
INSERT INTO `user_conversations` VALUES (3, 1, '项目规划', NULL, 1958454308566175746, 0, 3, '2025-08-29 10:27:32', '2025-08-29 10:27:32');
INSERT INTO `user_conversations` VALUES (4, 1, '技术研究', NULL, NULL, 0, 4, '2025-08-29 10:27:32', '2025-08-29 10:27:32');
INSERT INTO `user_conversations` VALUES (5, 1960980405364572162, '555', '1756540484775', NULL, 0, 0, '2025-08-30 15:54:48', '2025-08-30 16:00:26');
INSERT INTO `user_conversations` VALUES (6, 1960980405364572162, '你哦', '1756540556285', NULL, 0, 0, '2025-08-30 15:56:00', '2025-08-30 16:00:29');
INSERT INTO `user_conversations` VALUES (1961699410668736514, 1960980405364572162, '策划试一下', '1756540846841', NULL, 0, 0, '2025-08-30 16:00:55', '2025-08-30 16:00:55');
INSERT INTO `user_conversations` VALUES (1961701646740250625, 1960980405364572162, '但是 的方式是的啊 ', '1756541088551', NULL, 0, 0, '2025-08-30 16:04:53', '2025-08-30 16:06:31');
INSERT INTO `user_conversations` VALUES (1961707422821146626, 1960980405364572162, '放大嗯嗯发', '1756542467938', NULL, 0, 0, '2025-08-30 16:27:51', '2025-08-30 18:12:49');
INSERT INTO `user_conversations` VALUES (1961739955961196546, 1960980405364572162, '会话', '1756550221307', NULL, 0, 0, '2025-08-30 18:37:07', '2025-09-01 10:29:33');
INSERT INTO `user_conversations` VALUES (1962360563094818818, 1960980405364572162, '中国的国家象征：中国国徽的设计蕴含了哪些重要的历史与文化内涵？', '1756698186976', NULL, 0, 0, '2025-09-01 11:43:11', '2025-09-01 11:43:11');
INSERT INTO `user_conversations` VALUES (1962362424484962306, 1960980405364572162, '中国的国家象征：中国国徽的设计蕴含了哪些重要的历史与文化内涵？', '1756698621572', NULL, 0, 0, '2025-09-01 11:50:35', '2025-09-01 11:50:35');
INSERT INTO `user_conversations` VALUES (1962814994294788098, 1960980405364572162, '中国的国家象征：中国国徽的设计蕴含了哪些重要的历史与文化内涵？', '1756806503265', NULL, 0, 0, '2025-09-02 17:48:56', '2025-09-03 09:46:14');
INSERT INTO `user_conversations` VALUES (1963060866588938241, 1960980405364572162, '中国的国家象征：中国国徽的设计蕴含了哪些重要的历史与文化内涵？\n\n\n', '1756865148209', NULL, 0, 0, '2025-09-03 10:05:57', '2025-09-03 10:08:43');
INSERT INTO `user_conversations` VALUES (1963070601073573889, 1960980405364572162, '12332133 广东', '1756867477506', NULL, 0, 0, '2025-09-03 10:44:38', '2025-09-03 15:25:16');
INSERT INTO `user_conversations` VALUES (1963409514015227905, 1960980405364572162, '你好', '1756948274247', NULL, 0, 0, '2025-09-04 09:11:21', '2025-09-04 09:23:04');
INSERT INTO `user_conversations` VALUES (1963439382304677890, 1, '你好', '1756802668655', NULL, 0, 0, '2025-09-04 04:10:02', '2025-09-04 04:10:02');

-- ----------------------------
-- Table structure for user_sensitive_records
-- ----------------------------
DROP TABLE IF EXISTS `user_sensitive_records`;
CREATE TABLE `user_sensitive_records`  (
  `id` bigint(20) NOT NULL COMMENT '主键',
  `user_id` bigint(20) NOT NULL COMMENT '用户ID',
  `session_id` bigint(20) NULL DEFAULT NULL COMMENT '会话ID',
  `conversation_id` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '会话组ID',
  `content_type` tinyint(1) NOT NULL DEFAULT 1 COMMENT '内容类型：1=用户问题，2=AI回复',
  `sensitive_content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '敏感内容',
  `filter_type` tinyint(4) NOT NULL COMMENT '过滤类型(1:本地词库 2:火山云)',
  `filter_reason` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '拦截原因',
  `matched_words` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '匹配到的敏感词',
  `user_ip` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '用户IP',
  `user_agent` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '用户代理',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `processed` tinyint(1) NULL DEFAULT 0 COMMENT '是否已处理(0:未处理 1:已处理)',
  `review_status` tinyint(1) NULL DEFAULT 0 COMMENT '审核状态(0=无需审核,1=待审核,2=审核通过,3=审核拒绝)',
  `review_type` tinyint(1) NULL DEFAULT 0 COMMENT '审核类型(0=无,1=人工审核,2=AI审核)',
  `reviewer_id` bigint(20) NULL DEFAULT NULL COMMENT '审核员ID',
  `review_time` datetime NULL DEFAULT NULL COMMENT '审核时间',
  `review_remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '审核备注',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_create_time`(`create_time` ASC) USING BTREE,
  INDEX `idx_filter_type`(`filter_type` ASC) USING BTREE,
  INDEX `idx_conversation_id`(`conversation_id` ASC) USING BTREE,
  INDEX `idx_processed`(`processed` ASC) USING BTREE,
  INDEX `idx_content_type`(`content_type` ASC) USING BTREE,
  INDEX `idx_user_content_type`(`user_id` ASC, `content_type` ASC) USING BTREE,
  INDEX `idx_review_status`(`review_status` ASC) USING BTREE,
  INDEX `idx_review_type_status`(`review_type` ASC, `review_status` ASC) USING BTREE,
  INDEX `idx_reviewer_id`(`reviewer_id` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '用户敏感词拦截记录' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of user_sensitive_records
-- ----------------------------
INSERT INTO `user_sensitive_records` VALUES (1963118976917688321, 1960980405364572162, 1963118747220824065, '1756867477506', 2, '中国的国徽设计蕴含了丰富的历史与文化内涵，它不仅是国家的象征，也是中国人民团结和国家意志的体现。国徽的设计包含了几种核心元素，每一种都有其独特的象征意义：\n\n1. **天安门**：位于国徽中央的天安门城楼，是北京的标志性建筑，也是新中国的象征。它见证了中国近现代史上的许多重要历史时刻，特别是1949年10月1日中华人民共和国的成立。天安门象征着民族精神和国家的尊严，代表着中国人民追求自由、民主和独立的决心。\n\n2. **齿轮和麦稻穗**：国徽底部的齿轮代表工人阶级，而麦稻穗代表农民阶级。这两个元素象征着工人阶级领导下的工农联盟，体现了中国作为工人阶级领导的、以工农联盟为基础的人民民主专政的社会主义国家的本质。它们强调了劳动人民在国家建设和发展中的核心地位。\n\n3. **五星**：位于国徽顶部的五星，象征着中国共产党领导下的全国各族人民的大团结。五星的颜色为黄色，背景为红色，这一设计沿用了国旗的设计理念，体现了革命胜利的象征意义。五星还象征着国家的统一和人民的团结，表达了全国人民在中国共产党领导下共同奋斗的目标。\n\n通过这些元素，中国国徽不仅展示了国家的政治体制和历史背景，也承载了深厚的文化意义，体现了社会主义国家的核心价值观和历史使命。它强调了工人阶级和农民阶级的联合，以及在中国共产党领导下实现国家统一和人民团结的主题。', 2, '火山云检测', '违规内容', NULL, NULL, '2025-09-03 13:56:52', 0, 1, 1, NULL, NULL, NULL);
INSERT INTO `user_sensitive_records` VALUES (1963141439349080066, 1960980405364572162, 1963141226945331202, '1756867477506', 2, '中国国徽的设计蕴含了丰富的历史与文化内涵，它不仅是国家的象征，也承载着深厚的文化意义和历史价值。以下是几个主要的设计元素及其象征意义：\n\n1. **天安门**：国徽中央的图案是天安门，这座古老的城门见证了中国近代史上的许多重大事件，特别是1949年10月1日中华人民共和国的成立。天安门象征着中国人民的革命斗争和胜利，代表着国家的尊严和荣誉。\n\n2. **齿轮和麦穗**：国徽下方的齿轮代表工人阶级，麦穗代表农民阶级。齿轮和麦穗围绕着天安门，象征着工人阶级领导下的工农联盟，这是新中国政权的基础。这一设计强调了社会主义国家的基本特征，即工人阶级领导下的人民民主专政。\n\n3. **绶带**：环绕在国徽底部的红色绶带上写着“中华人民共和国”字样，这直接表明了国徽所代表的国家名称，同时也强调了国家的主权和独立。\n\n4. **五星**：虽然五星并不是国徽设计的一部分，但它出现在国旗上，象征着中国共产党领导下的全国各族人民的大团结。五星红旗作为国家的象征，与国徽一起构成了国家形象的重要组成部分。\n\n综上所述，中国国徽的设计融合了中国的历史文化传统与现代国家的理念，表达了中国人民对国家富强、民族振兴和人民幸福的美好愿望。它不仅体现了国家的政治理念和社会结构，也反映了中华民族的精神面貌和文化自信。', 2, '火山云检测', '违规内容', NULL, NULL, '2025-09-03 15:26:07', 0, 2, 2, NULL, '2025-09-03 15:26:08', 'Kimi AI审核: 通过');

SET FOREIGN_KEY_CHECKS = 1;
