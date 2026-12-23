# CS329 白皮书 / CS329 Whitepaper

> 课程 / Course：**CS 329Z: Engineering AI Agents**｜Stanford University, Fall 2026

> 官网：https://cs329z.stanford.edu/ ｜ 授课时间：每周一、周三 13:30–14:50（太平洋时间），Skilling Auditorium

> 代码仓库：[GitHub](https://github.com/kwchg0901/cs329z-engineering-ai-agents) ｜ [Gitee](https://gitee.com/chg0901/cs329z-engineering-ai-agents)

> 框架文档：[仓库总目录](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/README.md) ｜ [改造蓝图](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/00-blueprint.md) ｜ [底稿总索引](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/01-page-index.md) ｜ [中文进阶课总目录（飞书）](https://my.feishu.cn/docx/KLGZdrQRboNixxxoSZ8c3p5fn2m)

## 一、课程定位

CS329Z 讨论的是 AI 应用构建方式的一次结构性变化：从单体大模型，转向由 LLM、检索器、工具与优化器共同组成的**复合 AI 系统**。课程覆盖从简单 LLM 流水线，到复合系统，再到自主 agent 的完整谱系。

学生要掌握的不只是“调模型”，而是选问题、拆问题、选组件、收集与整理数据、搭评测，并在真实工程约束下权衡设计取舍。课程路径是先用 **from scratch** 的方式亲手实现核心组件（RAG、工具调用、agent loop），再学习 DSPy 这类框架如何把这些模式抽象掉；全过程由两次应用型作业和一个贯穿全季的项目支撑。

官方原文（Welcome）：

> The shift from monolithic language models to **compound AI systems** — systems with multiple interacting components including LLMs, retrievers, tools, and optimizers — represents a fundamental change in how AI applications are built for people. This course teaches students how to engineer agentic systems: the full spectrum from simple LLM pipelines to compound AI systems to autonomous agents. Students will learn to pick what types of problems to focus on, decompose problems, select appropriate components, collect and curate data, build evaluations, and reason about the design tradeoffs that arise when building these systems in practice.

> Students first build core components (RAG, tool use, agent loops) from scratch, then learn how frameworks like DSPy abstract these patterns. Through two fully applied homework assignments and a quarter-long project, students gain hands-on experience building, optimizing, and evaluating agentic systems.

## 二、授课团队

| 角色 | 姓名 |
| --- | --- |
| Instructor | [Diyi Yang](https://cs.stanford.edu/~diyiy/)、[Michael Ryan](https://michryan.com/)、[John Yang](https://john-b-yang.github.io/) |
| TA | Owen Queen、Anusheh Chaudry、Shreyas Sharma、Houjun Liu |

课程作业、答疑与后勤信息见官网 [Logistics 页](https://cs329z.stanford.edu/logistics.html)，课程日期可在 Google Calendar 订阅。

**先修要求**：CS224N / CS224U / CS224V / CS336 或同等水平的 NLP 背景；实操以 Python 编程、调用过 LLM API、能读懂英文技术文档为前提。课程重心在 agent 系统的工程取舍，模型内部机制按构建者视角讲，不要求读者具备预训练或推理引擎开发经验。

## 三、课程地图

整季内容可以按四条线来读，每周文档里都能对回具体讲义与论文：

| 线索 | 覆盖周次 | 覆盖课时 | 要解决的问题 |
| --- | --- | --- | --- |
| 组件与基座 | W1–W3 | L01–L05 | Agent 由什么组成；LLM 内部机制、RAG、工具调用如何从零实现 |
| 系统与设计 | W4–W5 | L06–L09 | 设计模式、记忆架构、多智能体协作，以及什么该优化 |
| 数据与评测 | W6–W9 | L10–L17（L14/L16 为对话讲座，无讲义页） | 数据从哪来、怎么选、怎么评；judge 与 harness；安全与护栏 |
| 应用与前沿 | W11–W12 | L18–L19 | 编码 agent、主动式个人 agent，以及期末系统交付 |

## 四、全学期课表

| 周 | 日期 | 讲次 | 材料 | 本周文档 |
| --- | --- | --- | --- | --- |
| 1 | Wed Sep 23 | 导论：什么是 Agentic（智能体）系统（Foundations & Landscape） | [Slides](https://web.stanford.edu/class/cs329z/slides/lecture01.pdf) / [Video](https://youtu.be/DGI4vucR71w) | [W01](https://my.feishu.cn/docx/BxqGdgY9Uosl6wxxrQBck7lMnsd) |
| 2 | Mon Sep 28 | 面向构建者的 LLM 内部机制 | [Slides](https://web.stanford.edu/class/cs329z/slides/lecture02.pdf) / [Video](https://youtu.be/Vr1NzH8bT44) | [W02](https://my.feishu.cn/docx/SI33dFfecoZAeBxgtH1cZkMLnhe) |
| 2 | Wed Sep 30 | 检索增强生成（RAG）（Building Blocks） | [Slides](https://web.stanford.edu/class/cs329z/slides/lecture03.pdf) / [Video](https://youtu.be/psLc-46GqY0) |  |
| 3 | Mon Oct 5 | 工具使用与函数调用 | [Slides](https://web.stanford.edu/class/cs329z/slides/lecture04.pdf) / [Video](https://youtu.be/s0S38lz6O7M) | [W03](https://my.feishu.cn/docx/CJXJdlrTEoXUGcxP7UwcSOEJn2f) |
| 3 | Wed Oct 7 | 框架与编排（Frameworks & Agent Design） | [Slides](https://web.stanford.edu/class/cs329z/slides/lecture05.pdf) / [Video](https://youtu.be/q0Q-Hy8TTps) |  |
| 4 | Mon Oct 12 | Agent 设计模式与脚手架 | [Slides](https://web.stanford.edu/class/cs329z/slides/lecture06.pdf) / [Video](https://youtu.be/JC_pLC5EX_w) | [W04](https://my.feishu.cn/docx/Rvfedqw5YoeODYxTXQGcTBWnnxb) |
| 4 | Wed Oct 14 | Agent 记忆架构（Memory & Multi-Agent Systems） | [Slides](https://web.stanford.edu/class/cs329z/slides/lecture07.pdf) / [Video](https://youtu.be/qh5tP6PBZ6U) |  |
| 5 | Mon Oct 19 | 多智能体系统 | [Slides](https://web.stanford.edu/class/cs329z/slides/lecture08.pdf) / [Video](https://youtu.be/TlX_ft_PQIM) | [W05](https://my.feishu.cn/docx/TT12dWeAvoXaMMxmKLTcCLLfnGd) |
| 5 | Wed Oct 21 | 优化（Optimization） | [Slides](https://web.stanford.edu/class/cs329z/slides/lecture09.pdf) / [Video](https://youtu.be/e_m99aR7_3Q) |  |
| 6 | Mon Oct 26 | 客座讲座：Terminal-Bench | [Slides](https://web.stanford.edu/class/cs329z/slides/lecture10.pdf) / [Video](https://youtu.be/7GW-9ug2nvw) | [W06](https://my.feishu.cn/docx/MRywdXqBHo5dV4x5mIWcduXInJd) |
| 6 | Wed Oct 28 | Agent 需要什么样的数据（Data for Agentic Systems） | [Slides](https://web.stanford.edu/class/cs329z/slides/lecture11.pdf) / [Video](https://youtu.be/HbgZFwWj4vY) |  |
| 7 | Mon Nov 2 | 数据选择与质量 | [Slides](https://web.stanford.edu/class/cs329z/slides/lecture12.pdf) / [Video](https://youtu.be/y2cwbmOy12U) | [W07](https://my.feishu.cn/docx/H5MxdsAkooPeB7x9p4scWlCAn7g) |
| 7 | Wed Nov 4 | 评测基础与基准设计（Evaluation for Agentic Systems） | [Slides](https://web.stanford.edu/class/cs329z/slides/lecture13.pdf) / [Video](https://youtu.be/_iVIugwpiUI) |  |
| 8 | Mon Nov 9 | 炉边对话：吴恩达 | [Video](https://youtu.be/aDHf1r6ZZRA) | [W08](https://my.feishu.cn/docx/N0vWdRGUJo6GANxY4kucR9S8nuh) |
| 8 | Wed Nov 11 | LLM-as-Judge 与评测基础设施 | [Slides](https://web.stanford.edu/class/cs329z/slides/lecture15.pdf) / [Video](https://youtu.be/J61-q-mk9y0) |  |
| 9 | Mon Nov 16 | 客座讲座：SWE-bench | [Video](https://youtu.be/heiGKFgvJvk) | [W09](https://my.feishu.cn/docx/XDhldSm4XoAWQHx1Eurcd5c6ndg) |
| 9 | Wed Nov 18 | Agent 安全与护栏（Safety） | [Slides](https://web.stanford.edu/class/cs329z/slides/lecture17.pdf) / [Video](https://youtu.be/svGRZtwuUs4) |  |
| 10 | Mon Nov 23 | 停课（感恩节） | — | [W10](https://my.feishu.cn/docx/VceYdkuJUo6DD9xU73kc8pHfnXb) |
| 10 | Wed Nov 25 | 停课（感恩节） | — |  |
| 11 | Mon Nov 30 | 编码与软件 Agent（Coding Agents & Proactive Agents） | [Slides](https://web.stanford.edu/class/cs329z/slides/lecture18.pdf) / [Video](https://youtu.be/kx6314HoVPI) | [W11](https://my.feishu.cn/docx/TI8AdyWwfozsOCxguL9c951LnMh) |
| 11 | Wed Dec 2 | 主动式 Agent（个人助理方向） | [Slides](https://web.stanford.edu/class/cs329z/slides/lecture19.pdf) / [Video](https://youtu.be/qGPH0rxoBwE) |  |
| — | Wed Dec 9 | 期末项目 Demo Day（Open Problems & Final Demos） | — | [W12](https://my.feishu.cn/docx/I2Sodg6uzoUe60xU5NJcNmD1nDf) |

课表为官网标注的 tentative 版本，会随课程推进增补讲义与视频。

## 五、关键节点

| 周 | 事项 | 日期 | 时间（太平洋时间） |
| --- | --- | --- | --- |
| 3 | [HW1 Released](https://github.com/cs329z/assignment1-harness) | Mon Oct 5 | — |
| 3 | Project Proposal Due | Fri Oct 9 | 11:59 p.m. |
| 6 | HW1 Due | Fri Oct 30 | 11:59 p.m. |
| 6 | [HW2 Released](https://github.com/cs329z/assignment2-harness) | Sun Nov 1 | — |
| 7 | Midpoint Demo Video Due | Fri Nov 6 | 11:59 p.m. |
| 7 | Midway Report Due | Fri Nov 6 | 11:59 p.m. |
| 8 | [Paper Video Due (10–15 min)](https://web.stanford.edu/class/cs329z/assignments/paper_video.pdf) | Fri Nov 13 | 11:59 p.m. |
| 10 | HW2 Task Submission Due (during Thanksgiving Break) | Mon Nov 23 | 11:59 p.m. |
| 11 | Paper Video Peer Reviews Due (2 videos) | Mon Nov 30 | 11:59 p.m. |
| 11 | HW2 Peer Reviews Due (3 tasks) | Sat Dec 5 | 11:59 p.m. |
| Finals | Final System Demo (Demo Day) | Wed Dec 9 | 3:30–6:30 p.m. |
| Finals | Final Report Due | Fri Dec 11 | 11:59 p.m. |

### 作业与考核

**HW1: Build an Agentic Harness**（W3–6，[assignment1-harness](https://github.com/cs329z/assignment1-harness)，Michael Ryan 设计）：不用任何 agent 框架，只给 chat-completion 调用接口和自己写的代码；从真实企业邮件档案的检索、推理流水线起步，逐步长成带工具、终端、跨会话记忆与人机审批的完整 agent harness。

**HW2: Evaluate an Agent**（W6–9，[assignment2-evals](https://github.com/cs329z/assignment2-evals)，John Yang 设计）：给定一个预构建的 agent，设计一套评测套件——代码评分器、至少一个 LLM-as-judge 评测、按四元组（请求 / 环境 / 停止条件 / 评分器）构造的基准任务，以及错误分析。

**考核占比**（官网 Logistics Grading）：

| 板块 | 占比 | 明细 |
| --- | --- | --- |
| 期末项目 | 40% | Proposal 5% ｜ 中期报告 5% ｜ 中期 Demo 5% ｜ 最终提交 15% ｜ 最终系统 Demo 10% |
| 作业 | 15% | HW1 7.5% ｜ HW2 7.5% |
| 作业测验 | 15% | Quiz 1（HW1 后）7.5% ｜ Quiz 2（HW2 后）7.5%，各 10 分钟闭卷问答，当面追问架构取舍与代码细节 |
| 论文视频 | 10% | 10–15 分钟自选 agent 论文精讲 |
| 同行评审 | 20% | 论文视频互评、中期 Demo 互评、HW2 评测互评、期末系统 Demo 互评，各 5% |

**AI 使用政策**：可以用生成式 AI 辅助解释概念、调试代码、批判设计；作业与项目允许 AI 生成代码，但必须能验证并解释全部代码，这一点由口试核验；项目报告不允许 AI 代写；作业测验为个人闭卷；禁止抄袭他人或网上现成解答。

**实操前置**：两份作业都需自备 API Key（写入本地 `.env`，不入库）；HW2 依赖 Docker 与 uv；Apple Silicon 芯片跑 SWE-bench 镜像前需先设置 `export DOCKER_DEFAULT_PLATFORM=linux/amd64`。

HW2 学生提交并脱敏的评测任务已开源在 [hw2-submissions](https://github.com/cs329z/hw2-submissions)（104 道，含环境、评分脚本、参考解与运行轨迹），可作为排查线上 agent 失败轨迹的参考。

## 六、每周文档索引

每个文档汇总该周两讲的讲义、视频、代码、必读与补充阅读，以及落在该周的提交节点。

- [W01 第1周 · 基础与全景：什么是 Agentic 系统](https://my.feishu.cn/docx/BxqGdgY9Uosl6wxxrQBck7lMnsd)
- [W02 第2周 · LLM 构建基础与 RAG](https://my.feishu.cn/docx/SI33dFfecoZAeBxgtH1cZkMLnhe)
- [W03 第3周 · 工具调用与框架编排](https://my.feishu.cn/docx/CJXJdlrTEoXUGcxP7UwcSOEJn2f)
- [W04 第4周 · 设计模式与记忆架构](https://my.feishu.cn/docx/Rvfedqw5YoeODYxTXQGcTBWnnxb)
- [W05 第5周 · 多智能体与优化](https://my.feishu.cn/docx/TT12dWeAvoXaMMxmKLTcCLLfnGd)
- [W06 第6周 · Terminal-Bench 客座与 Agent 数据](https://my.feishu.cn/docx/MRywdXqBHo5dV4x5mIWcduXInJd)
- [W07 第7周 · 数据选择与评测基础](https://my.feishu.cn/docx/H5MxdsAkooPeB7x9p4scWlCAn7g)
- [W08 第8周 · 吴恩达对话与 LLM-as-Judge](https://my.feishu.cn/docx/N0vWdRGUJo6GANxY4kucR9S8nuh)
- [W09 第9周 · SWE-bench 客座与 Agent 安全](https://my.feishu.cn/docx/XDhldSm4XoAWQHx1Eurcd5c6ndg)
- [W10 第10周 · 感恩节停课](https://my.feishu.cn/docx/VceYdkuJUo6DD9xU73kc8pHfnXb)
- [W11 第11周 · 编码 Agent 与主动式 Agent](https://my.feishu.cn/docx/TI8AdyWwfozsOCxguL9c951LnMh)
- [W12 期末 · Demo Day 与最终交付](https://my.feishu.cn/docx/I2Sodg6uzoUe60xU5NJcNmD1nDf)

## 七、仓库与同步约定

- GitHub：[https://github.com/kwchg0901/cs329z-engineering-ai-agents](https://github.com/kwchg0901/cs329z-engineering-ai-agents)（公开 public）

- Gitee：[https://gitee.com/chg0901/cs329z-engineering-ai-agents](https://gitee.com/chg0901/cs329z-engineering-ai-agents)（公开 public）

- 目录结构：`docs/00-whitepaper.md` 对应本文档，`docs/weeks/W01…W12` 与飞书每周文档一一对应。

- 同步方向：以 Markdown 为唯一源，先在仓库改，再回写飞书同名文档；讲义 PDF、论文与视频归档在飞书 Drive，仓库只保留链接索引，不托管文件本体。

- 一键回写：`python scripts/sync.py --feishu`（抓官网重建 Markdown，并按上传清单重建资料索引）。

## 八、资料存档（飞书 Drive）

下载后的讲义、论文、博客与课程视频统一放在飞书云空间，按类别分子目录；仓库保持轻量，只放 Markdown 与索引。

| 目录 | 内容 | 数量 | 链接 |
| --- | --- | --- | --- |
| 01 Slides 讲义 | 讲义 PDF（官网未提供 pptx） | 17 | [01 Slides 讲义](https://my.feishu.cn/drive/folder/MJ56fiLAHlaIbsdt1NqcW96Gnyc) |
| 02 Readings 论文与博客 | 论文与博客（PDF） | 57 | [02 Readings 论文与博客](https://my.feishu.cn/drive/folder/Kd8kfotVjlgzYJduUe6ciZObnyc) |
| 03 Videos 课程视频 | 课程视频（高清 MP4，18 条 720p + L19 1080p） | 19 | [03 Videos 课程视频](https://my.feishu.cn/drive/folder/Fxy8fUzFIlxAzUddOPecHakqnOc) |
| 05 讲义页图（slides PNG） | 17 讲逐讲页图离线包（页图 + 图文版 md；无讲义页的 L14/L16 不含） | 17 | [05 讲义页图（slides PNG）](https://my.feishu.cn/drive/folder/DYhIfnaIBlaoGDdX2UbcvR1YnpD) |

| 周次 | 讲义 | 阅读 | 视频 | 本周文档 |
| --- | --- | --- | --- | --- |
| W01 | 1 | 3 | 1 | [W01](https://my.feishu.cn/docx/BxqGdgY9Uosl6wxxrQBck7lMnsd) |
| W02 | 2 | 6 | 2 | [W02](https://my.feishu.cn/docx/SI33dFfecoZAeBxgtH1cZkMLnhe) |
| W03 | 2 | 6 | 2 | [W03](https://my.feishu.cn/docx/CJXJdlrTEoXUGcxP7UwcSOEJn2f) |
| W04 | 2 | 8 | 2 | [W04](https://my.feishu.cn/docx/Rvfedqw5YoeODYxTXQGcTBWnnxb) |
| W05 | 2 | 6 | 2 | [W05](https://my.feishu.cn/docx/TT12dWeAvoXaMMxmKLTcCLLfnGd) |
| W06 | 2 | 4 | 2 | [W06](https://my.feishu.cn/docx/MRywdXqBHo5dV4x5mIWcduXInJd) |
| W07 | 2 | 6 | 2 | [W07](https://my.feishu.cn/docx/H5MxdsAkooPeB7x9p4scWlCAn7g) |
| W08 | 1 | 4 | 2 | [W08](https://my.feishu.cn/docx/N0vWdRGUJo6GANxY4kucR9S8nuh) |
| W09 | 1 | 7 | 2 | [W09](https://my.feishu.cn/docx/XDhldSm4XoAWQHx1Eurcd5c6ndg) |
| W10 | 0 | 0 | 0 | [W10](https://my.feishu.cn/docx/VceYdkuJUo6DD9xU73kc8pHfnXb) |
| W11 | 2 | 7 | 1 | [W11](https://my.feishu.cn/docx/TI8AdyWwfozsOCxguL9c951LnMh) |
| W12 | 0 | 0 | 0 | [W12](https://my.feishu.cn/docx/I2Sodg6uzoUe60xU5NJcNmD1nDf) |

## 九、课程材料产物（离线包与全流程）

素材本体不进仓库：页面图、PDF、视频统一走飞书 Drive 与离线包，仓库只保留 Markdown 与索引；带图版 Markdown 由离线包提供，入库版只有文字与图片位置指引，因此在 GitHub 上不会出现裂图。

| 产物 | 说明 | 位置 |
| --- | --- | --- |
| 全流程总览 | 从官网素材到可读课程的九个阶段、判据与入口命令 | [docs/course/PIPELINE.md](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/PIPELINE.md) |
| 离线包机制 | 图片不入库的实现、文件矩阵、一键落位 | [docs/course/ASSETS.md](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/ASSETS.md) |
| 读者一键落位 | `scripts/tools/setup-assets.ps1`（Windows）/ `setup-assets.sh`（macOS/Linux） | [GitHub](https://github.com/kwchg0901/cs329z-engineering-ai-agents/tree/main/scripts/tools) |
| 中文进阶课 | 17 讲页级索引、17 篇精讲章（17 篇讲稿已对齐）、17 篇逐页讲稿、配套习题册，56 篇飞书镜像 | [课程总目录](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/README.md) ｜ [底稿总索引](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/01-page-index.md) ｜ [总目录（飞书）](https://my.feishu.cn/docx/KLGZdrQRboNixxxoSZ8c3p5fn2m) |

维护者侧沉淀为三个 Skill：`course-material-archive`（素材下载 / 压缩 / 上传 / 打包 / 双仓）、`course-notes-rebuild`（页图 / 转写 / 对齐 / 双语写作 / 双轨发布）、`course-repo-ops`（仓库边界 / 编号重构 / 生成器防漂移 / 双远端 / 质量门）；换一门课只需改清单、词表与目录三处。

## 十、当前落地进度（目标 vs 现状）

蓝图目标与当前落地对照如下；逐讲页数、底稿 / 精讲 / 讲稿 / 视频状态以[底稿总索引](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/01-page-index.md)为准。

| 交付物 | 目标 | 当前落地 |
| --- | --- | --- |
| 全页底稿 | 17 讲逐页不落 | 17 讲索引全部建成（1491 页） |
| 精讲章 | 主干讲次选页讲透 + 练习 | 十七篇讲稿已对齐（L01–L13、L15、L17、L18、L19），配套习题册 |
| 逐页讲稿 | 有视频的讲次完成 ASR 与逐页对齐 | L01–L13、L15、L17、L18、L19 共十七篇 |
| 飞书镜像 | 正文随图走、重复推送原地覆盖 | 56 篇（3 总览 + 17 精讲 + 17 讲稿 + 17 底稿索引 + 2 讲座要点笔记） |

## 十一、赞助方

Google ｜ Thinking Machines。

