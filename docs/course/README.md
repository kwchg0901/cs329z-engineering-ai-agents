# 《Agent 工程进阶 ——Stanford CS329Z 中文改编》 / Engineering AI Agents: Chinese Rewrite

> 课程全称：**Agent 工程进阶——Stanford CS329Z 中文改编**（简称「Agent 工程进阶」）
>
> 源课：Stanford CS329Z *Engineering AI Agents*（Fall 2026）
>
> 不是逐讲翻译，而是按“决策点 → 讲义证据 → 视频原话 → 最小实现 → 练习”重写的中文进阶课。
>
> 读法：先看下面「一眼看全课」和「学习路径」，再按讲次进入精讲章；每章末尾有机考题，答案折叠。

## 一眼看全课



| [17 讲全页底稿](01-page-index.md) | [4 篇精讲章](#四篇精讲章现在就能读) | 4 讲逐页讲稿 | 更新至 2026-12-10 |
| --- | --- | --- | --- |
| L01–L19（L14/L16 无讲义 PDF）全部建了页级索引，13 讲底稿索引已上飞书 | L06 / L11 / L13 / L18 | L06 / L11 / L13 / L18 | 精讲 + 习题 + 飞书镜像 |

## 四篇精讲章（现在就能读）



| 讲 | 什么时候读它 | 选中页 | 练习 | 精讲章 / 习题册（仓库） | 全页底稿（仓库） | 飞书 |
| --- | --- | --- | --- | --- | --- | --- |
| **L06** Agent 设计模式 | 你正犹豫：这个需求该写成固定 workflow，还是放手让 agent 自己决策？ | 20 / 86 | 9 题 | [读](L06-design-patterns/README.md) · [习题](L06-design-patterns/EXERCISES.md) | [底稿](L06-design-patterns/page_index.git.md) | [精讲章](https://my.feishu.cn/docx/Z2y8duZjsoUjiOxgVqHcuouvn0d) · [底稿](https://my.feishu.cn/docx/MxMedwAZuogjyRxLCiGcBAren5e) |
| **L11** Agent 需要什么数据 | 团队要训练 / 微调一个 agent，却不知道该收哪些轨迹和环境数据？ | 18 / 75 | 9 题 | [读](L11-agent-data/README.md) · [习题](L11-agent-data/EXERCISES.md) | [底稿](L11-agent-data/page_index.git.md) | [精讲章](https://my.feishu.cn/docx/LYyPdl4Yno6QrWxMumKcc58LnHh) · [底稿](https://my.feishu.cn/docx/Cb3JdrdCZomeyBxJWRgcTcI3nVh) |
| **L13** 评测与基准设计 | 你要给团队立一套评测规矩，又怕分数好看其实是自欺？ | 44 / 71 | 4 题 | [读](L13-evaluation/README.md) · [习题](L13-evaluation/EXERCISES.md) | [底稿](L13-evaluation/page_index.git.md) | [精讲章](https://my.feishu.cn/docx/FAQfdcovZo8hcRxtaACcP2VWnlh) · [底稿](https://my.feishu.cn/docx/I24rd2zOCoreLJxZCmwcmHMIneh) |
| **L18** 编码 Agent | 老板问 “SWE-bench 比上月高 5 个点，是不是真的变好了”，你接得住吗？ | 33 / 84 | 10 题 | [读](L18-coding-agents/README.md) · [习题](L18-coding-agents/EXERCISES.md) | [底稿](L18-coding-agents/page_index.git.md) | [精讲章](https://my.feishu.cn/docx/ScI9dM0Q0obZZXxzGPpcz3ytn00) · [底稿](https://my.feishu.cn/docx/S8zOd2MJNoR6ORxCzsAczblJnAe) |

练习三处形态一致：仓库 md 里答案折叠（`<details>`）、每讲一份纯题面的 `EXERCISES.md`、飞书版平铺（飞书不渲染折叠标签）。

## 学习路径

从 “会调 API” 到 “能交付可评测系统”，按四段走，每段都有可交付物：



| 段    | 讲次                  | 这一段解决什么                    | 读完手上有            |
| ---- | ------------------- | -------------------------- | ---------------- |
| 0 先修 | L01–L05（压成 3 篇速通）   | 术语、模型内部、RAG、工具调用、框架        | 能读懂后面所有页，不被名词卡住  |
| 1 骨架 | **L06** → L07 → L08 | 控制权怎么放、记忆放哪、多 agent 什么时候值得 | 一张 “任务 → 形态” 选择表 |
| 2 数据 | **L11** → L12       | 轨迹与环境怎么造、怎么选、怎么防教坏         | 一份数据采集与验收方案      |
| 3 评测 | **L13** → L15       | 基准七条性质、可信分数、LLM-as-judge   | 一个能自证 “变好了” 的评测集 |
| 4 落地 | **L18** → L19       | 编码 agent、脚手架、真实仓库里的失败链     | 一套 harness 与消融实验 |



```mermaid
%%{init: {"securityLevel": "loose", "flowchart": {"nodeSpacing": 36, "rankSpacing": 44, "curve": "basis"}}}%%
flowchart TB
    subgraph S0["0 先修"]
        A["L01–L05 速通<br/>术语 · RAG · 工具调用 · 框架"]
    end
    subgraph S1["1 骨架"]
        B["L06 设计模式"] --> C["L07 记忆"] --> D["L08 多智能体"]
    end
    subgraph S2["2 数据"]
        E["L11 Agent 数据"] --> F["L12 数据选择"]
    end
    subgraph S3["3 评测"]
        G["L13 评测基础"] --> H["L15 LLM-as-Judge"]
    end
    subgraph S4["4 落地"]
        I["L18 编码 Agent"] --> J["L19 主动式"]
    end
    K["L17 安全护栏 · 选读"]
    A --> B
    D --> E
    F --> G
    H --> I
    K -. 选读 .-> G

    classDef stage fill:#eef3ff,stroke:#2f6feb,color:#1a3a6b;
    classDef optional fill:#f6f6f8,stroke:#9aa4b2,color:#444;
    class A,B,C,D,E,F,G,H,I,J stage;
    class K optional;
```

> 图源码：[`diagrams/learning-path.mmd`](diagrams/learning-path.mmd)（本地 `file:///D:/Proj/HandsOnCS329/docs/course/diagrams/learning-path.mmd`）。横屏回环多列排版以飞书画板为准；本 Mermaid 源码是结构/文字源——dagre 对这条严格主链排不出手工对齐的回环网格，需要对齐与回环走线时走画板 DSL / SVG。

判断某讲该读到哪一层，只有三条标准：



1. **能不能写出一句 “本讲解决什么决策”**—— 写不出来，先只做全页底稿，别急着写精讲章。

2. **有没有可跑的东西**（代码、验证器、可复现实验）—— 有，才撑得起 “最小实现 + 练习”；纯综述型做到 “关键页解读 + 练习” 即可。

3. **20 页装不下就说明没做取舍**—— 精讲章的页数是硬约束；确有必要超（L13 为 44 页、L18 为 33 页），必须在章内声明超了几页、超在哪一节。

## 三层交付物：全页底稿 / 精讲章 / 习题册

同一讲产出三样东西，读的人不同、维护成本也不同。**不要指望一篇文档同时干三件事。**



| 交付物      | 覆盖范围             | 结构                               | 谁读          | 什么时候更新        |
| -------- | ---------------- | -------------------------------- | ----------- | ------------- |
| **全页底稿** | 该讲 PDF 的每一页，一页不落 | 按页平铺：页面图 + 讲义文字 + 视频原话 + 批注位，无主线 | 写作者、要核对原页的人 | 只在换源 / 重转写时重建 |
| **精讲章**  | 只选 18–44 页       | 有主线：场景 → 概念卡 → 关键页解读 → 最小实现 → 练习 | 学员、第一次读这讲的人 | 随理解迭代         |
| **习题册**  | 与精讲章同源的题         | 只有题面，答案回到精讲章折叠处                  | 想先做后对的人     | 跟精讲章同步        |

### AI 辅助与人工审校（课程仍在制作中）

- **AI 是起草与整理工具，不是最终结论**：底稿抽取、逐页对齐、初稿撰写可由 AI 辅助完成；任何讲次在发布前都必须经人工对照讲义与视频核事实，补入我们自己的理解、取舍判断和学习体验，不能直接采用 AI 成稿。
- **人工章节与 AI 章节并存**：部分精讲章由人工从头撰写，部分以 AI 初稿为基础再改写；成稿的判断标准一致——能否讲清一个工程决策、最小实现能否跑通、练习解析是否点出错误推理。
- **容量与解释持续加厚**：随着讲次推进，会在关键页补背景、踩坑和最小实现，解释密度高于直译；样板章节会作为后续讲次的参照，逐步沉淀到[改造蓝图](00-blueprint.md)与[协作指南](CONTRIBUTING.md)。
- **制作进度**：当前仅 L06 / L11 / L13 / L18 四讲完成精讲，其余讲次只有全页底稿；状态以[底稿总索引](01-page-index.md)为准，未完成章节不代表最终质量。

每讲两份索引：



| 文件                  | 是否入库            | 用途                                       |
| ------------------- | --------------- | ---------------------------------------- |
| `page_index.git.md` | 是               | 文字版：每页标题 + 讲义文字，无图片语法，GitHub/Gitee 上永不裂图 |
| `page_index.md`     | 否（`.gitignore`） | 图文版：页面图 `slides/pNNN.png` + 批注位，只在本机与飞书用 |

逐页底稿同理：`page_speech.git.md` 入库（文字版），`page_speech.md` 只在本机与飞书用（带页面图）。

> 现状：L14（吴恩达炉边谈话）、L16（SWE-bench 客座）没有讲义 PDF；仅 L19（主动式 Agent）没有视频；L06 / L11 / L13 / L18 四讲完成 ASR 与逐页讲稿对齐。

## 文档



| 文档 | 内容 | 仓库在线 | 本地 | 飞书正本 |
| --- | --- | --- | --- | --- |
| `00-blueprint.md` | 课程定位、受众、模块地图、单章模板、练习体系、验收标准 | [GitHub](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/00-blueprint.md) · [Gitee](https://gitee.com/chg0901/cs329z-engineering-ai-agents/blob/main/docs/course/00-blueprint.md) | [file:///](file:///D:/Proj/HandsOnCS329/docs/course/00-blueprint.md) | [飞书](https://my.feishu.cn/docx/QGEWdoDEjon6erxKkL0c689nnXc) |
| `01-page-index.md` | **全页底稿总索引**（仓库版）：每讲页数、底稿链接、视频 / 讲稿状态 | [GitHub](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/01-page-index.md) · [Gitee](https://gitee.com/chg0901/cs329z-engineering-ai-agents/blob/main/docs/course/01-page-index.md) | [file:///](file:///D:/Proj/HandsOnCS329/docs/course/01-page-index.md) | [飞书](https://my.feishu.cn/docx/BSbEdOp4KoueWpx7ig3c4L6cnpe) |
| `CONTRIBUTING.md` | 协作者合作指南：仓库边界、写稿结构、双轨发布、质量门与领任务流程 | [GitHub](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/CONTRIBUTING.md) · [Gitee](https://gitee.com/chg0901/cs329z-engineering-ai-agents/blob/main/docs/course/CONTRIBUTING.md) | [file:///](file:///D:/Proj/HandsOnCS329/docs/course/CONTRIBUTING.md) | — |
| `PIPELINE.md` | 从官网素材到页图、转写、对齐、写作、双轨发布的完整链路与判据 | [GitHub](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/PIPELINE.md) · [Gitee](https://gitee.com/chg0901/cs329z-engineering-ai-agents/blob/main/docs/course/PIPELINE.md) | [file:///](file:///D:/Proj/HandsOnCS329/docs/course/PIPELINE.md) | — |
| `ASSETS.md` | 图片不入库的实现细节与文件矩阵 | [GitHub](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/ASSETS.md) · [Gitee](https://gitee.com/chg0901/cs329z-engineering-ai-agents/blob/main/docs/course/ASSETS.md) | [file:///](file:///D:/Proj/HandsOnCS329/docs/course/ASSETS.md) | — |
| `L06 / L11 / L13 / L18` | 四篇精讲章（`README.md`）+ 四份习题册（`EXERCISES.md`） | 见上表 | 见上表 | 见上表 |
| `L*/page_speech.git.md` | 四讲逐页讲稿（文字版），每页：图位 + 原文 + 原话 + 出现时段 | 见[总索引](01-page-index.md) | 见[总索引](01-page-index.md) | 见下 |

逐页讲稿飞书正本：[L06](https://my.feishu.cn/docx/MxMedwAZuogjyRxLCiGcBAren5e) · [L11](https://my.feishu.cn/docx/Cb3JdrdCZomeyBxJWRgcTcI3nVh) · [L13](https://my.feishu.cn/docx/I24rd2zOCoreLJxZCmwcmHMIneh) · [L18](https://my.feishu.cn/docx/S8zOd2MJNoR6ORxCzsAczblJnAe)。13 讲全页底稿索引的逐讲飞书链接齐全，见 [飞书总索引](https://my.feishu.cn/docx/BSbEdOp4KoueWpx7ig3c4L6cnpe)。

## 素材

页面图、PDF 与视频不随仓库分发，统一放飞书云空间，按需下载：



| 资源                                | 位置                                                                              |
| --------------------------------- | ------------------------------------------------------------------------------- |
| L06 离线包（86 张页面图 + 图文版 md，12.3 MB） | [下载 zip](https://my.feishu.cn/file/N3mYbOUAtonJSGx8YhjceTovn8f)                 |
| L06 页面图（86 张 PNG，可单张取）            | [飞书文件夹](https://my.feishu.cn/drive/folder/XXr0fZEcblw14wdi8YBcvsDHnwg)          |
| L11 离线包（75 张页面图 + 图文版 md，17.6 MB） | [下载 zip](https://my.feishu.cn/file/WkjlbD8bToySvHxu1wzceY7Fnmh)                 |
| L11 页面图（75 张 PNG，可单张取）            | [飞书文件夹](https://my.feishu.cn/drive/folder/J85cfiUnolko9mdqOguczZhwn31)          |
| 17 份讲义 PDF                        | [01 Slides 讲义](https://my.feishu.cn/drive/folder/MJ56fiLAHlaIbsdt1NqcW96Gnyc)   |
| 课程视频（18 条 MP4，权威正本）               | [03 Videos 课程视频](https://my.feishu.cn/drive/folder/Fxy8fUzFIlxAzUddOPecHakqnOc) |

离线包解压到仓库根目录即可，让 `page_index.md` / `page_speech.md` 里的 `slides/pNNN.png` 显示出来；仓库本身不含图片。

## 两条交付通道（别混）



| 通道             | 放什么                                                      | 不放什么                                                                                  |
| -------------- | -------------------------------------------------------- | ------------------------------------------------------------------------------------- |
| GitHub / Gitee | Markdown 正文（含 `page_index.git.md` 文字版）、`feishu-map.json` | 页面图、PDF、视频、`*.json` 中间产物、图文版（`page_index.md` / `page_speech.md` / `README.images.md`） |
| 飞书云空间          | 在线文档（含页面图）、讲义 PDF、课程视频、离线包 zip                           | —                                                                                     |

飞书是镜像正本：正文里的页面图在推送时上传替换，同一篇重复推送是原地覆盖、不会新建副本；文档映射记在 `docs/course/feishu-map.json`。

## 链接口径（踩过的坑）



* 仓库里的文档（`01-page-index.md`、`*/page_index.git.md`）只写**绝对地址**：仓库链接用 GitHub blob、本地用 `file:///D:/...`。相对路径在飞书、微信里必然是死链。

* 「图文版」的页面图走 `slides/pNNN.png`，只有本机存在；公开仓库里请不要链它，否则别人点开就是一排裂图。

* 「文字版」刻意不写任何图片语法，页面图只写成一行文本（本地路径 + 飞书页号），所以在 GitHub/Gitee 上永远不裂。

## 已落地



* **四篇精讲章**：L06 20 页 / 9 题、L11 18 页 / 9 题、L13 44 页 / 4 题（7.1–7.7 七节 + 取舍统计）、L18 33 页 / 10 题；四篇均带 A/B/C 或分层说明，课堂未讲的页单独标注。

* **四份习题册**：`EXERCISES.md` 只放题面，答案在精讲章内折叠；总索引逐讲挂了入口。

* **全页底稿**：17 讲全部建索引（L09 换源后 125 页），每讲同时产出图文版与文字版；L06 / L11 / L13 / L18 四讲完成逐页讲稿对齐（L06 76.8 分钟、L11 75 页 78 次出现、L13 53/71 命中、L18 74/84 命中 81.5 分钟）。

* **飞书镜像**：24 篇文档（3 总览 + 4 精讲章 + 4 讲稿 + 13 底稿索引）与仓库同源，图随文走，重复推送原地覆盖。

## 版权与致谢



* 这是 **Stanford CS329Z&#x20;***Engineering AI Agents***&#x20;的非官方中文改编**，未获 Stanford 授权；课程名、讲次编号沿用原课，便于对照原讲义。

* 讲义 PDF、课程视频、页面图的版权归 **Stanford University 及课程作者** 所有；本仓库只保留中文批注、索引、逐页对齐文本与原创插图之外的文字内容。

* 页面图、音频、视频、转写与抽取结果属于本地工作产物，已在 `.gitignore` 中排除，**不随公开仓库分发**；离线包与飞书文档仅供个人学习，不要二次公开传播。

* 中文解读、练习与代码骨架是本项目原创，引用请注明《Agent 工程进阶 ——Stanford CS329Z 中文改编》并链回本仓库。