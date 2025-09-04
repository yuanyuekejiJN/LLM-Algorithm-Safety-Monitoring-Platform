# 元岳大模型算法备案安全监控系统
<p align="center">
  <img src="yuanyueLLM-ai/image/元岳logo.jpg" alt="元岳logo" width="150" height="150">
</p>

<p align="center">
  <strong>元岳大模型算法备案安全监控系统</strong><br>
  基于多层级敏感词检测技术，为AI对话系统提供全方位内容安全保障
</p>

<!-- <p align="center">
  <a href="https://github.com/ageerle/ruoyi-ai/stargazers"><img src="https://img.shields.io/github/stars/ageerle/ruoyi-ai.svg?style=flat-square" alt="Stars"></a>
  <a href="https://github.com/ageerle/ruoyi-ai/network/members"><img src="https://img.shields.io/github/forks/ageerle/ruoyi-ai.svg?style=flat-square" alt="Forks"></a>
  <a href="https://github.com/ageerle/ruoyi-ai/issues"><img src="https://img.shields.io/github/issues/ageerle/ruoyi-ai.svg?style=flat-square" alt="Issues"></a>
  <a href="https://github.com/ageerle/ruoyi-ai/blob/main/LICENSE"><img src="https://img.shields.io/github/license/ruoyi-ai.svg?style=flat-square" alt="License"></a>
</p>

<p align="center">
  <a href="https://doc.pandarobot.chat"><strong>📖 项目文档</strong></a> •
  <a href="https://web.pandarobot.chat"><strong>🚀 在线体验</strong></a> •
  <a href="#快速开始"><strong>⚡ 快速开始</strong></a> •
  <a href="#核心功能"><strong>✨ 核心功能</strong></a>
</p> -->

---

## 📋 目录

- [🎯 项目概述](#-项目概述)
- [✨ 核心功能](#-核心功能)
- [🖥️ 系统界面展示](#️-系统界面展示)
- [🏗️ 技术架构](#️-技术架构)
- [🔍 敏感词检测机制](#-敏感词检测机制)
- [🚀 快速开始](#-快速开始)
- [⚙️ 配置说明](#️-配置说明)
- [🌐 在线体验](#-在线体验)
- [🤝 贡献指南](#-贡献指南)
- [📄 许可证](#-许可证)
- [🙏 致谢](#-致谢)
- [💬 技术交流群](#-技术交流群)
- [💼 商务合作](#-商务合作)

## 🎯 项目概述

**元岳大模型算法备案安全监控系统**是一个专业的AI内容安全解决方案，为AI对话系统提供多层级敏感词检测和实时监控能力。系统集成了本地敏感词库、阿里云内容审核、火山引擎内容安全等多种检测引擎，确保AI生成内容的合规性和安全性。

### 🎯 适用场景

本系统作为专业的大模型敏感信息监控解决方案，通过创新的双向检测机制为各类AI应用场景提供全方位内容安全保障。系统采用本地敏感词库（基于Trie树算法实现毫秒级精确匹配）与第三方智能API（阿里云内容审核、火山引擎语义分析）相结合的多层级检测架构，不仅能够识别用户输入中的直接敏感内容，更能通过深度语义理解检测出可能诱导大模型输出有害内容的隐性提示词和攻击性prompt。系统对AI模型的流式回复进行实时监控，采用双触发机制（标点符号分割+字符阈值）确保敏感内容的及时拦截，有效防范AI在对话过程中输出违规信息。特别适用于对内容安全要求严格的**企业级AI客服系统**、**公共服务智能问答平台**、**在线教育AI助手**、**金融科技对话机器人**、**政务服务AI咨询**、**医疗健康AI顾问**、**社交媒体内容审核**、**企业内部知识库AI**等场景，为这些应用提供符合监管要求的内容安全防护能力。

## ✨ 核心功能

### 🛡️ 多层级敏感词检测
- **本地敏感词库**：基于Trie树算法的高效本地检测，支持10万+敏感词实时匹配
- **阿里云内容审核**：集成阿里云智能内容审核API，支持政治、暴恐、涉黄等内容检测
- **火山引擎内容安全**：接入字节跳动火山引擎，专门针对LLM场景的敏感词检测
- **人工审核**：可配置人工审核流程
- **AI审核**：可使用AI模型进行自动审核，提高敏感内容识别准确度

### 🔍 实时流式检测
- **流式内容监控**：对AI生成的流式文本进行实时检测和拦截
- **分片检测优化**：防止敏感词跨分片漏检，确保检测的完整性
- **低延迟响应**：检测延迟控制在100ms以内，不影响用户体验
- **智能缓冲机制**：合理的缓冲策略平衡检测准确性和响应速度

### 📊 全面监控统计
- **违规内容记录**：详细记录所有被拦截的敏感内容和拦截原因
- **用户行为分析**：统计用户触发敏感词的频次和类型分布
- **拦截效果评估**：提供拦截成功率、误报率等关键指标
- **实时监控面板**：可视化展示系统运行状态和安全态势

### ⚙️ 灵活配置管理
- **多引擎切换**：支持不同检测引擎的启用/禁用和优先级配置
- **敏感级别设置**：根据业务需求调整不同类型敏感词的处理策略
- **审核工作流**：可配置的人工审核流程和自动处理规则
### 📑 功能列表

| 功能模块         | 主要功能描述                                                                 | 支持情况 |
|------------------|----------------------------------------------------------------------------|----------|
| 本地敏感词检测   | 基于Trie树算法，支持10万+敏感词毫秒级匹配                                    | ✅        |
| 阿里云内容审核   | 集成阿里云API，检测政治、暴恐、涉黄等内容                                    | ✅        |
| 火山引擎内容安全 | 接入火山引擎API，专为大模型场景优化                                         | ✅        |
| 流式内容监控     | 对AI生成流式文本实时检测与拦截                                              | ✅        |
| 分片检测优化     | 防止敏感词跨分片漏检，提升检测完整性                                        | ✅        |
| 低延迟检测       | 检测延迟低于100ms，保障用户体验                                             | ✅        |
| 智能缓冲机制     | 动态缓冲策略，平衡检测准确性与响应速度                                      | ✅        |
| 违规内容记录     | 详细记录所有被拦截的敏感内容及原因                                          | ✅        |
| 用户行为分析     | 统计用户触发敏感词的频次与类型分布                                          | ✅        |
| 拦截效果评估     | 提供拦截成功率、误报率等关键指标                                            | ✅        |
| 实时监控面板     | 可视化展示系统运行状态和安全态势                                            | ✅        |
| 多引擎切换       | 支持检测引擎启用/禁用及优先级配置                                           | ✅        |
| 敏感级别设置     | 可按业务需求调整不同类型敏感词处理策略                                      | ✅        |
| 审核工作流       | 可配置人工审核流程与自动处理规则                                            | ✅        |
| 数据导出         | 支持敏感内容与监控数据批量导出                                              | ✅        |
| 对话溯源         | 支持敏感内容对话上下文溯源，便于追踪与审计                                  | ✅        |


## 🖥️ 系统界面展示

本系统提供完整的用户交互界面和管理后台，以下为主要功能模块的界面展示：

### 💬 用户聊天界面

系统提供直观友好的聊天界面，用户可以与AI模型进行自然对话，系统在后台实时进行敏感词检测和内容安全监控：

<p align="left">
  <img src="yuanyueLLM-ai/image/前端聊天界面.png" alt="用户聊天界面" width="2000" style="width:100%">
</p>


**界面特点：**
- 🎨 **现代化UI设计**：简洁美观的对话界面，支持流式对话展示
- 🔒 **实时安全防护**：用户输入和AI回复均经过实时敏感词检测
- ⚡ **流畅交互体验**：毫秒级检测响应，不影响对话流畅性
- 🛡️ **智能拦截提示**：当检测到敏感内容时，提供友好的拦截提示

### 🕵️ 敏感语句监控

专业的敏感词监控面板，实时展示和记录所有被检测到的敏感内容，为系统安全运营提供全面的数据支撑：

![img_6.png](yuanyueLLM-ai/image/img12.png)

**监控功能：**
- 📋 **详细拦截记录**：完整记录触发的敏感词内容、触发时间、用户信息
- 🔍 **多维度筛选**：支持按时间范围、用户ID、敏感词类型等条件查询
- 🏷️ **智能分类标记**：自动识别政治、暴力、色情等不同类型的敏感内容
- 📊 **统计分析**：提供敏感词触发频次分析
- 📤 **数据导出**：支持监控数据的批量导出，便于进一步分析和审计

### 📊 用户消息统计

全面的数据统计面板，提供用户活跃度、消息量以及敏感词触发情况的可视化统计分析：

<p align="left">
  <img src="yuanyueLLM-ai/image/监控管理-用户消息监控.png" alt="用户消息监控" width="2000" style="width:100%">
</p>

**统计指标：**
- 💬 **消息量统计**：用户输入消息数和AI模型回复消息数的实时统计
- ⚠️ **敏感词触发统计**：用户输入和模型输出中触发敏感词的次数统计
- 📈 **趋势分析**：按时间维度展示消息量和敏感词触发的数量
- 📉 **实时监控面板**：动态展示系统运行状态和安全态势

### 🔍 对话溯源功能

#### 用户消息溯源
完整记录用户的所有输入消息，支持对话内容的完整追溯和审计：

![img.png](yuanyueLLM-ai/image/img6.png)

#### 模型回复溯源
详细记录AI模型的所有回复内容，确保对话内容的完整可追溯性：

![img_1.png](yuanyueLLM-ai/image/img7.png)

####  待审核管理

![img_2.png](yuanyueLLM-ai/image/img8.png)

#### 会话溯源
按时间顺序展示完整的对话流程，支持按用户维度进行对话历史查询：

![img_3.png](yuanyueLLM-ai/image/img9.png)

#### 敏感记录管理
高亮显示被检测和拦截的敏感内容，便于追踪和审计：
![img_4.png](yuanyueLLM-ai/image/img10.png)

#### 审核历史
记录所有审核操作的历史记录，支持按审核状态和审核时间进行查询：
![img_5.png](yuanyueLLM-ai/image/img11.png)


**溯源特性：**
- 📝 **完整对话记录**：保存用户输入和模型回复的完整历史
- 🔗 **关联性分析**：建立用户输入与模型回复之间的对应关系
- 🏷️ **敏感内容标记**：高亮显示被检测和拦截的敏感内容
- 🔍 **多层敏感信息拦截**：本地+云端接口检测+人工/AI审核
- 📅 **时间轴展示**：按时间顺序清晰展示对话流程
- 👤 **用户行为追踪**：支持按用户维度进行对话历史查询

### 💡 界面设计亮点

- **统一的设计风格**：采用现代化的扁平设计风格，界面简洁美观
- **数据可视化**：丰富的图表展示，让复杂的监控数据一目了然
- **操作便捷性**：人性化的交互设计，降低管理员的操作难度
- **实时更新**：支持数据的实时刷新，确保信息的时效性


## 🔍拦截架构说明

元岳大模型算法备案安全监控系统采用多层级拦截策略，通过对用户输入和AI模型回复的双向检测，实现全方位的内容安全防护。

### 1. 用户输入检测流程

- **第一层：本地敏感词检测**
  - 基于高效的Trie树算法实现毫秒级敏感词匹配
  - 支持10万+敏感词实时匹配
  - 遇到敏感词立即拦截，返回友好提示

- **第二层：火山云检测**
  - 接入火山引擎内容安全服务的LLM专用API
  - 专门针对大模型提示词的语义理解和上下文分析
  - 可有效防范各类prompt注入攻击和诱导行为

### 2. AI回复检测流程

- **流式处理机制**
  - 通过SSE（Server-Sent Events）事件监听器实现流式响应处理
  - 实时捕获AI模型生成的内容片段

- **双触发检测机制**
  - 标点符号触发：每当接收到句号、问号等标点符号时启动检测
  - 字符阈值触发：当缓冲区达到500字符时启动检测
  - 双触发机制确保敏感内容的及时捕获，同时优化性能

- **三层检测策略**
  - 第一层：本地敏感词检测（句子级别和全文检测）
  - 第二层：火山云流式检测（专业API）
  - 第三层：人工审核或AI审核模式（人工手动通过或使用AI自动审核）

- **灵活的审核模式**
  - 火山云模式：发现敏感内容直接拦截
  - 人工审核模式：记录敏感内容但允许输出，等待人工审核
  - AI审核模式：启动AI辅助审核，提高审核效率

### 3. 敏感记录管理

- **全面记录**
  - 记录所有拦截内容的详细信息，包括用户ID、会话ID、触发时间等

- **统计分析**
  - 提供敏感词触发频次、用户分布等多维度统计

- **对话溯源**
  - 支持敏感内容的对话上下文追溯，便于分析和审计

## 技术特点

1. **高效算法**：基于Trie树实现的敏感词匹配算法，支持百万级别敏感词库的毫秒级检索
2. **实时流处理**：流式响应处理技术，确保检测与用户体验平衡
3. **多层级防护**：本地+云端+人工/AI审核的多层级防护体系
4. **低延迟设计**：检测延迟控制在100ms以内，不影响对话流畅性
5. **跨分片检测**：特殊的缓冲区设计防止敏感词跨分片漏检
6. **降级机制**：API调用失败时的智能降级策略，确保系统可用性




## 🏗️ 技术架构

### 核心技术栈

| 技术组件 | 版本 | 作用说明 |
|---------|------|----------|
| **Spring Boot** | 3.4.4 | 核心应用框架 |
| **MyBatis-Plus** | 3.5.11 | 数据持久层框架 |
| **Sa-Token** | 1.34.0 | 权限认证管理 |
| **Trie Tree** | 自实现 | 敏感词匹配算法 |
| **阿里云内容审核** | 最新版 | 云端内容安全检测 |
| **火山引擎WAF** | 最新版 | LLM专用安全检测 |
| **MySQL** | 8.0+ | 监控数据存储 |
| **Redis** | 6.2+ | 缓存和会话管理 |





## 🚀 快速开始

### 📋 项目组件说明

本项目采用前后端分离架构，由三个独立组件构成：

| 组件 | 作用 | 技术栈 | 部署端口 |
|------|------|--------|----------|
| **yuanyueLLM-ai** | 后端API服务 | Spring Boot 3.x + MyBatis-Plus | 6039 |
| **yuanyueLLM-admin** | 管理后台前端 | Vue 3 + Vite + Ant Design Vue | 8082 |
| **yuanyueLLM-web** | 用户聊天前端 | Vue 3 + Vite + Tailwind CSS | 8081 |



### 📋 环境要求

在开始部署之前，请确保您的系统满足以下要求：

| 组件 | 最低要求 | 推荐配置 | 说明 |
|------|----------|----------|------|
| **操作系统** | Linux/Windows/macOS | Linux CentOS 7+ | 支持主流操作系统 |
| **内存** | 8GB | 16GB+ | 敏感词检测需要足够内存 |
| **硬盘** | 50GB | 100GB+ | 存储数据库、日志等文件 |
| **CPU** | 2核 | 4核+ | 保证系统流畅运行 |
| **JDK** | 17+ | 17+ | Java运行环境（仅后端需要） |
| **Node.js** | 20+ | 20+ | 前端构建环境 |
| **Docker** | 20.10+ | 最新版 | 容器化部署（推荐） |
| **MySQL** | 8.0+ | 8.0+ | 主数据库 |
| **Redis** | 6.0+ | 6.2+ | 缓存数据库 |


### 一.部署yuanyueLLM-ai

#### 开发环境要求
- JDK 17
- MySQL 8.0
- Redis >= 5.x
- Maven 3.8+
- Node.js 20+ & pnpm (前端开发需要)
#### 部署步骤
1. 使用idea 导入项目,设置jdk为jdk17
![img.png](yuanyueLLM-ai/image/img.png)

2. 配置maven 文件 - 设置 - 左上角搜索框输入maven - 选择maven安装目录

![img.png](yuanyueLLM-ai/image/img2.png)
刷新maven依赖
![img.png](yuanyueLLM-ai/image/img3.png)
3. 初始化数据库
![img.png](yuanyueLLM-ai/image/img5.png)
在ruoyi-admin/src/main/resources/application-dev.yml目录下配置
![img_1.png](yuanyueLLM-ai/image/img4.png)
这三项分别为数据库名称、用户名、密码


### 二.部署yuanyueLLM-web

#### 部署步骤
1. 进入到yuanyueLLM-web目录下
  ```
  cd yuanyueLLM-web
  ```
2. 安装依赖
  ```
  npm install
  ```
3. 运行项目,运行成功后访问 http://localhost:82
  ```
  npm run dev
  ```

4. 打包构建
  ```
  npm run build
  ```
5. 可用脚本
  ```
  # 开发环境启动
  npm run dev
  # 生产环境构建
  npm run build
  # 预览构建结果
  npm run preview
  # 类型检查
  npm run type-check
  # 代码检查
  npm run lint
  # 自动修复代码格式
  npm run lint:fix
  # 文档开发
  npm run docs:dev
  ```
### 三.部署yuanyueLLM-admin

#### 部署步骤
1. 进入到yuanyueLLM-admin目录下
  ```
  cd yuanyueLLM-admin
  ```
2. 安装依赖
  ```
  pnpm install
  ```
3. 运行项目,运行成功后，访问 http://localhost:81
  ```
pnpm run dev:antd
  ```
4. 打包
  ```
   pnpm run build:antd
  ```



#### 功能验证

**访问管理后台：**
- 地址：http://localhost:81
- 账号：admin / admin123
- 进入 `监控管理` > `敏感词监控` 查看监控面板

**访问用户界面：**
- 地址：http://localhost:82
- 账号：admin / admin123
- 进入聊天界面测试敏感词检测功能



## ⚙️ 配置说明

### 敏感词库配置

#### 本地敏感词库
将敏感词列表放置在 `ruoyi-admin/src/main/resources/json/words.json` 文件中，每行一个敏感词：

```json
政治敏感词1
暴力词汇1
涉黄内容1
广告违禁词1
...
```

#### 云端检测配置

##### 阿里云内容审核配置 （阿里云内容安全服务地址：https://www.aliyun.com/product/lvwang?spm=5176.7967425.nav-v2-dropdown-menu-1.d_main_5_3_2.559577480DJQnH&scm=20140722.X_data-da871adc2d18323bf98a._.V_1）
```
//目录为：ruoyi-common/ruoyi-common-chat/src/main/java/org/ruoyi/common/chat/utils/AliModerationPlusUtil.java
```
```yaml 
ali:
  moderation:
    enabled: true
    access-key-id: your_access_key_id
    access-key-secret: your_access_key_secret
    endpoint: green.cn-shanghai.aliyuncs.com
    scenes:
      - antispam  # 垃圾信息检测
      - terrorism # 暴恐涉政检测
      - porn      # 色情检测
```

##### 火山引擎配置 （火山大模型应用防火墙服务地址：https://www.volcengine.com/product/LLM-FW）
```
//目录为：ruoyi-common/ruoyi-common-chat/src/main/java/org/ruoyi/common/chat/utils/HSYCheckUtils.java
```
```yaml
volcano:
  engine:
    enabled: true
    ak: your_access_key
    sk: your_secret_key
    region: cn-beijing
    host: your_domain.access.omni-shield.volces.com
    stream-check: true  # 启用流式检测
```

#### 人工审核配置和AI审核配置
在本地拦截后,可以自定义拦截方式可以选择直接使用火山引擎内容安全进行拦截，也可以在本地拦截和火山拦截的基础上再加上一层AI拦截，或者使用人工审核的方式，使问答更加安全。参数值设为：volcano=火山云直接进行了拦截, 在本地拦截和火山拦截后使用manual=人工审核或者ai=AI审核

![img_7.png](yuanyueLLM-ai/image/img13.png)

#### 系统模型设置
在系统配置中设置模型参数，包括模型名称、请求地址、模型类型、模型参数等。

![img_8.png](yuanyueLLM-ai/image/img14.png)

## 🌐 在线体验

| 环境 | 地址                        | 账号 | 密码 | 说明 |
|------|---------------------------|------|------|------|
| 用户端 | 本地部署后：http://localhost:82 | admin | admin123 | 体验AI对话和敏感词拦截 |
| 管理端 | 本地部署后：http://localhost:81 | admin | admin123 | 查看敏感词监控后台 |


## 🤝 贡献指南

我们欢迎所有形式的贡献，特别是在敏感词检测算法优化和新检测引擎集成方面！

### 开发规范

- 遵循阿里巴巴Java开发规范
- 敏感词检测相关代码需要添加详细注释
- 新增检测引擎需要提供完整的单元测试
- 更新API时需要同步更新文档

### 贡献重点

- 🔍 **检测算法优化**：提升检测准确率和性能
- 🌐 **新引擎集成**：支持更多第三方内容安全服务
- 📊 **监控功能增强**：更丰富的统计分析维度
- 🛡️ **安全性改进**：加强系统安全防护能力

## 📄 许可证

本项目采用 [Apache License 2.0](LICENSE) 开源协议。

### 许可证与使用须知

- **开源使用**：遵循Apache License 2.0条款
- **定制与商务咨询**：如需更换页面logo或进行二次开发，请联系商务咨询
- **免责声明**：本软件按"原样"提供，不提供任何明示或暗示的保证
- **合规要求**：使用本软件时必须遵守相关法律法规，特别是AI内容安全和数据隐私法规

## 🙏 致谢

感谢以下优秀的开源项目和服务商：

- [RuoYi-Vue-Plus](https://gitee.com/dromara/RuoYi-Vue-Plus) - 企业级快速开发框架
- [Spring Boot](https://spring.io/projects/spring-boot) - 应用开发框架
- [MyBatis-Plus](https://baomidou.com/) - 持久层框架
- [阿里云内容安全](https://www.aliyun.com/product/lvwang) - 云端内容审核服务
- [火山引擎](https://www.volcengine.com/) - 字节跳动技术服务平台
- [Trie树算法](https://en.wikipedia.org/wiki/Trie) - 高效字符串匹配算法


---

## 💬 技术交流群

<div align="center">

<img src="yuanyueLLM-ai/image/企微交流群.png" alt="微信二维码" width="200" height="200"><br>
<strong>扫码进入该项目微信交流群</strong><br>
<em>邀请进群交流</em>

</div>

---

## 💼 商务合作

<div align="center">

<img src="yuanyueLLM-ai/image/LY-企微.png" alt="LY二维码" width="200" height="200"><br>
<strong>需要大模型/算法备案 商务咨询</strong><br>


<strong>商务合作咨询</strong><br>
![大模型/算法备案咨询](https://img.shields.io/badge/大模型%2F算法备案咨询-red?style=flat-square) <br>

</div>

---

<div align="center">

<p align="center">
  <strong>⭐ 如果本项目对你有帮助，请给个Star支持一下！</strong><br>
  <sub>🛡️ 专注AI内容安全，守护网络环境 | 由 yuanyueLLM AI 开源社区维护</sub>
</p>

<p align="center">
  <a href="#top">回到顶部</a>
</p>
