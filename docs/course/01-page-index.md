# 全页底稿总索引 / Page Index ·《Agent 工程进阶——Stanford CS329Z 中文改编》

> Page-by-page Index · CS329: Engineering AI Agents (Chinese Remake)
>
> 课程全称：**Agent 工程进阶——Stanford CS329Z 中文改编**（简称「Agent 工程进阶」）

**入口**：[GitHub](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/01-page-index.md) ｜ [Gitee](https://gitee.com/chg0901/cs329z-engineering-ai-agents/blob/main/docs/course/01-page-index.md)

> 框架定位：本文件是**逐讲台账**（每讲页数 / 底稿 / 精讲 / 讲稿 / 视频状态）；写作规范与验收口径见[改造蓝图](00-blueprint.md)，学习者入口见[仓库总目录](../README.md)，对外课程全貌见[白皮书](../00-whitepaper.md)。

> 每一讲对应一份**全页底稿**：PDF 的每一页都有标题、文字节选和批注位。
>
> 「全页底稿」= 提交到仓库的 `page_index.git.md`：无图片语法、不会裂图，链接是仓库绝对地址，在 GitHub/Gitee/飞书里都能直接点。
>
> 页面图（`slides/pNNN.png`）版权归 Stanford 及课程作者，不随公开仓库分发。

- 讲义：17 份｜合计 1491 页（L14 吴恩达炉边谈话、L16 SWE-bench 客座为纯对话、无讲义 PDF，未建底稿/讲稿，另出「讲座要点笔记」见文末）
- 视频：19 条｜18 条 720p（单条 90–109MB）+ L19 1080p（240MB）；表里「视频」列的「有」指该讲有官方录像；L19 录像 2026-12-02 已发布，2026-12-14 归档 1080p
- 视频取用：飞书 [03 Videos](https://my.feishu.cn/drive/folder/Fxy8fUzFIlxAzUddOPecHakqnOc)（逐条归档，可在线预览／下载）；官方原片地址见各周文档表格。仓库与 Release 均不分发视频。
- 逐页讲稿：17 篇已对齐（L01–L13、L15、L17、L18、L19）。2026-12-14 把 L05、L10 的视觉通道从「dHash 整帧」换成「去黑边 + 64×36 灰度余弦」后：L05 70/132 页命中（未命中的 62 页里 43 页是"会场没开 live demo 才用的备用页"，按实际使用的 89 页算覆盖率 79%）；L10 47/64 页命中（此前 30/64 全靠文本对齐，未命中的多为汇编片段与网页截图页）。L19 视觉时间轴 54/59 页命中，未命中的是封面、公告等未入镜页——未命中页的讲稿按时间顺序落在文末「无投影时段」。
- 精讲章：17 篇成文，17 篇均带逐页讲稿；后续讲次按「主干讲次优先、超大综述讲次只留底稿」推进。

| 讲 | 标题（中文 / English） | 页数 | 全页底稿 | 飞书 | 视频 | 精讲章 |
| --- | --- | --- | --- | --- | --- | --- |
| L01 | 导论：什么是 Agentic 系统<br>Introduction — What Are Agentic Systems? | 71 | [逐页讲稿](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L01-introduction/page_speech.git.md) · [全页底稿](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L01-introduction/page_index.git.md) · [习题](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L01-introduction/EXERCISES.md) · [精讲章](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L01-introduction/README.md) | [精讲章](https://my.feishu.cn/docx/VmBXdkapHoeOBExgOeUcAv4Vnzh) · [底稿索引](https://my.feishu.cn/docx/CAHFdA34DoVGhdxUZBycWBIQnGL) · [逐页讲稿](https://my.feishu.cn/docx/IPkzdqLs6oFo0bxg3TncHxULnJg) | 有 | 有 |
| L02 | 面向构建者的 LLM 内部机制<br>LLMs for Builders | 176 | [逐页讲稿](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L02-llms-for-builders/page_speech.git.md) · [全页底稿](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L02-llms-for-builders/page_index.git.md) · [习题](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L02-llms-for-builders/EXERCISES.md) · [精讲章](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L02-llms-for-builders/README.md) | [精讲章](https://my.feishu.cn/docx/TRTQdGEtCo34HuxzStMcZD6en3e) · [底稿索引](https://my.feishu.cn/docx/S3K5deQH8oTZnCxZzIlc6r8inYg) · [逐页讲稿](https://my.feishu.cn/docx/N8oOdFkw2oqRbXxZr3CcZ9amnY8) | 有 | 有 |
| L03 | 检索增强生成（RAG）<br>Retrieval-Augmented Generation (RAG) | 63 | [逐页讲稿](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L03-rag/page_speech.git.md) · [全页底稿](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L03-rag/page_index.git.md) · [习题](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L03-rag/EXERCISES.md) · [精讲章](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L03-rag/README.md) | [精讲章](https://my.feishu.cn/docx/DS41d66vMoZSmZxUMVHc43nqnbf) · [底稿索引](https://my.feishu.cn/docx/F1mNdNbEkopFLLxF0t0cpmpfnVd) · [逐页讲稿](https://my.feishu.cn/docx/BdVfdMMBSoQJ4UxFLxSczVC6nJh) | 有 | 有 |
| L04 | 工具使用与函数调用<br>Tool Use & Function Calling | 68 | [逐页讲稿](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L04-tool-use/page_speech.git.md) · [全页底稿](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L04-tool-use/page_index.git.md) · [习题](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L04-tool-use/EXERCISES.md) · [精讲章](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L04-tool-use/README.md) | [精讲章](https://my.feishu.cn/docx/XEDXdUU1HomMpNxsa3BcLmIon9b) · [底稿索引](https://my.feishu.cn/docx/WIh3dWAJOohlyfx72xzcfkoYnXd) · [逐页讲稿](https://my.feishu.cn/docx/Ar57dvt4joRcDgxzOM7cOcAvn8b) | 有 | 有 |
| L05 | 框架与编排<br>Frameworks & Orchestration | 132 | [逐页讲稿](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L05-frameworks/page_speech.git.md) · [全页底稿](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L05-frameworks/page_index.git.md) · [习题](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L05-frameworks/EXERCISES.md) · [精讲章](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L05-frameworks/README.md) | [精讲章](https://my.feishu.cn/docx/Myh8dZAg4ovNpYxC2rschIuLnAg) · [底稿索引](https://my.feishu.cn/docx/DfS4dBUWtojNiBxoHdGcsrbcnIb) · [逐页讲稿](https://my.feishu.cn/docx/KqJkdG8cpoXnUbxbtgMcifN1nRc) | 有 | 有 |
| L06 | Agent 设计模式与脚手架<br>Agent Design Patterns & Scaffolds | 86 | [逐页讲稿](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L06-design-patterns/page_speech.git.md) · [全页底稿](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L06-design-patterns/page_index.git.md) · [习题](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L06-design-patterns/EXERCISES.md) | [精讲章](https://my.feishu.cn/docx/Z2y8duZjsoUjiOxgVqHcuouvn0d) · [底稿索引](https://my.feishu.cn/docx/AQGRdPgHbouNtWx14nHcFJ1Wnxf) · [逐页讲稿](https://my.feishu.cn/docx/MxMedwAZuogjyRxLCiGcBAren5e) | 有 | 有 |
| L07 | Agent 记忆架构<br>Agent Memory Architectures | 103 | [逐页讲稿](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L07-memory/page_speech.git.md) · [全页底稿](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L07-memory/page_index.git.md) · [习题](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L07-memory/EXERCISES.md) | [精讲章](https://my.feishu.cn/docx/SHjEde6KzoxuQtxt6PQcm3Yanie) · [底稿索引](https://my.feishu.cn/docx/AWyKd3sjfoUMwgxWSqdcYMGwnfd) · [逐页讲稿](https://my.feishu.cn/docx/YhF4dYGfBoWbkOxA1TOc4BLynNe) | 有 | 有 |
| L08 | 多智能体系统<br>Multi-Agent Systems | 92 | [逐页讲稿](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L08-multi-agent/page_speech.git.md) · [全页底稿](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L08-multi-agent/page_index.git.md) · [习题](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L08-multi-agent/EXERCISES.md) · [精讲章](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L08-multi-agent/README.md) | [精讲章](https://my.feishu.cn/docx/DKyJdmgBLoooQmxhZKBcnm9Fnvd) · [底稿索引](https://my.feishu.cn/docx/FrPrdqf64oOe9Sx4fARc6gAGnhh) · [逐页讲稿](https://my.feishu.cn/docx/Y1EndueghoCT5GxG8Zhc0CGynnh) | 有 | 有 |
| L09 | 优化<br>Optimization | 125 | [逐页讲稿](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L09-optimization/page_speech.git.md) · [全页底稿](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L09-optimization/page_index.git.md) · [习题](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L09-optimization/EXERCISES.md) · [精讲章](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L09-optimization/README.md) | [精讲章](https://my.feishu.cn/docx/WU8ld1jgposPvlx7dutcm0z0nHc) · [底稿索引](https://my.feishu.cn/docx/U8nxdGOz9o2GOixyJByc5aXRno9) · [逐页讲稿](https://my.feishu.cn/docx/O9a4df2FdoBn9jxjqa2cJhK9nNe) | 有 | 有 |
| L10 | 客座讲座：Terminal-Bench<br>Guest Lecture: Terminal-Bench | 64 | [逐页讲稿](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L10-terminal-bench/page_speech.git.md) · [全页底稿](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L10-terminal-bench/page_index.git.md) · [习题](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L10-terminal-bench/EXERCISES.md) · [精讲章](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L10-terminal-bench/README.md) | [精讲章](https://my.feishu.cn/docx/FyuBdLXTio4dxnxuUr4cndBonCd) · [底稿索引](https://my.feishu.cn/docx/I76EdA0Bzo87cWxhcPmcM5L8ny7) · [逐页讲稿](https://my.feishu.cn/docx/EUFDdc1xVox6Pzxpdk5ckh7gnxh) | 有 | 有 |
| L11 | Agent 需要什么样的数据<br>What Data Do Agents Need? | 75 | [逐页讲稿](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L11-agent-data/page_speech.git.md) · [全页底稿](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L11-agent-data/page_index.git.md) · [习题](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L11-agent-data/EXERCISES.md) | [精讲章](https://my.feishu.cn/docx/LYyPdl4Yno6QrWxMumKcc58LnHh) · [底稿索引](https://my.feishu.cn/docx/HV4pdLPEKoZhUhxrzVhc30Pcn4b) · [逐页讲稿](https://my.feishu.cn/docx/Cb3JdrdCZomeyBxJWRgcTcI3nVh) | 有 | 有 |
| L12 | 数据选择与质量<br>Data Selection & Quality | 70 | [逐页讲稿](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L12-data-selection/page_speech.git.md) · [全页底稿](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L12-data-selection/page_index.git.md) · [习题](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L12-data-selection/EXERCISES.md) · [精讲章](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L12-data-selection/README.md) | [精讲章](https://my.feishu.cn/docx/AXDIdMLwZovHiYxHiPkcWi1Fnpd) · [底稿索引](https://my.feishu.cn/docx/JJ77dEA1voMO9txmyEPcamR8nkc) · [逐页讲稿](https://my.feishu.cn/docx/KyVQdWaACojNyMx1noLcZPjVnSe) | 有 | 有 |
| L13 | 评测基础与基准设计<br>Evaluation Fundamentals & Benchmark Design | 71 | [逐页讲稿](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L13-evaluation/page_speech.git.md) · [全页底稿](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L13-evaluation/page_index.git.md) · [习题](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L13-evaluation/EXERCISES.md) | [精讲章](https://my.feishu.cn/docx/FAQfdcovZo8hcRxtaACcP2VWnlh) · [底稿索引](https://my.feishu.cn/docx/VjD1dIZpEo2V9rx7uNVcDUoYnYc) · [逐页讲稿](https://my.feishu.cn/docx/I24rd2zOCoreLJxZCmwcmHMIneh) | 有 | 有 |
| L15 | LLM-as-Judge 与评测基础设施<br>LLM-as-Judge & Evaluation Infrastructure | 88 | [逐页讲稿](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L15-llm-as-judge/page_speech.git.md) · [全页底稿](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L15-llm-as-judge/page_index.git.md) · [习题](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L15-llm-as-judge/EXERCISES.md) · [精讲章](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L15-llm-as-judge/README.md) | [精讲章](https://my.feishu.cn/docx/ESwbdujU0oOWZ4xrGN3cPakZnMc) · [底稿索引](https://my.feishu.cn/docx/AVO7d88ncopavPx8IQqcWETJn9f) · [逐页讲稿](https://my.feishu.cn/docx/EKIqdx7uMovBVLxoudVc47Icnoh) | 有 | 有 |
| L17 | Agent 安全与护栏<br>Agent Safety & Guardrails | 64 | [逐页讲稿](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L17-safety/page_speech.git.md) · [全页底稿](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L17-safety/page_index.git.md) · [习题](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L17-safety/EXERCISES.md) · [精讲章](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L17-safety/README.md) | [精讲章](https://my.feishu.cn/docx/XZeDdYrIdoJfZyxB9HlcHVacngc) · [底稿索引](https://my.feishu.cn/docx/SG1QdoUshodhfExvYDpc1LxBnqh) · [逐页讲稿](https://my.feishu.cn/docx/J8a5dWOv5oJp99xoM6QcPsBinTc) | 有 | 有 |
| L18 | 编码与软件 Agent<br>Coding & Software Agents | 84 | [逐页讲稿](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L18-coding-agents/page_speech.git.md) · [全页底稿](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L18-coding-agents/page_index.git.md) · [习题](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L18-coding-agents/EXERCISES.md) | [精讲章](https://my.feishu.cn/docx/ScI9dM0Q0obZZXxzGPpcz3ytn00) · [底稿索引](https://my.feishu.cn/docx/O1u0dPKqAoxF2RxNYZEcTe5Nnrg) · [逐页讲稿](https://my.feishu.cn/docx/S8zOd2MJNoR6ORxCzsAczblJnAe) | 有 | 有 |
| L19 | 主动式 Agent<br>Proactive Agents | 59 | [逐页讲稿](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L19-proactive-agents/page_speech.git.md) · [全页底稿](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L19-proactive-agents/page_index.git.md) · [习题](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L19-proactive-agents/EXERCISES.md) · [精讲章](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L19-proactive-agents/README.md) | [精讲章](https://my.feishu.cn/docx/VQradOtzMos47dxU05Xc5LHznfb) · [底稿索引](https://my.feishu.cn/docx/J1BZdsbdBo5NnFxyXRJcQGcKnof) · [逐页讲稿](https://my.feishu.cn/docx/Zg82dDPxYo2nLDxTsF6cMXfbncN) | [1080p](https://my.feishu.cn/file/SvJXbFa3coC0fAxhIvvcLJ93n2f) | 有 |

## 飞书文档

| 文档 | 链接 |
| --- | --- |
| 00 课程改造方案：Agent 工程进阶 | [QGEWdoDEjon6erxKkL0c689nnXc](https://my.feishu.cn/docx/QGEWdoDEjon6erxKkL0c689nnXc) |
| Agent 工程进阶 · 总目录 | [KLGZdrQRboNixxxoSZ8c3p5fn2m](https://my.feishu.cn/docx/KLGZdrQRboNixxxoSZ8c3p5fn2m) |
| 01 全页底稿总索引（17 份讲义 / 1491 页） | [BSbEdOp4KoueWpx7ig3c4L6cnpe](https://my.feishu.cn/docx/BSbEdOp4KoueWpx7ig3c4L6cnpe) |
| L01 全页底稿：71 页逐页索引（图文版） | [CAHFdA34DoVGhdxUZBycWBIQnGL](https://my.feishu.cn/docx/CAHFdA34DoVGhdxUZBycWBIQnGL) |
| L01 精讲章：智能体系统导论（什么是 Agentic Systems） | [VmBXdkapHoeOBExgOeUcAv4Vnzh](https://my.feishu.cn/docx/VmBXdkapHoeOBExgOeUcAv4Vnzh) |
| L02 全页底稿：176 页逐页索引（图文版） | [S3K5deQH8oTZnCxZzIlc6r8inYg](https://my.feishu.cn/docx/S3K5deQH8oTZnCxZzIlc6r8inYg) |
| L02 精讲章：给工程师的 LLM 基础（LLMs for Builders） | [TRTQdGEtCo34HuxzStMcZD6en3e](https://my.feishu.cn/docx/TRTQdGEtCo34HuxzStMcZD6en3e) |
| L03 全页底稿：63 页逐页索引（图文版） | [F1mNdNbEkopFLLxF0t0cpmpfnVd](https://my.feishu.cn/docx/F1mNdNbEkopFLLxF0t0cpmpfnVd) |
| L03 精讲章：检索增强生成（RAG） | [DS41d66vMoZSmZxUMVHc43nqnbf](https://my.feishu.cn/docx/DS41d66vMoZSmZxUMVHc43nqnbf) |
| L04 全页底稿：68 页逐页索引（图文版） | [WIh3dWAJOohlyfx72xzcfkoYnXd](https://my.feishu.cn/docx/WIh3dWAJOohlyfx72xzcfkoYnXd) |
| L04 精讲章：工具调用（Tool Use & Function Calling） | [XEDXdUU1HomMpNxsa3BcLmIon9b](https://my.feishu.cn/docx/XEDXdUU1HomMpNxsa3BcLmIon9b) |
| L05 全页底稿：132 页逐页索引（图文版） | [DfS4dBUWtojNiBxoHdGcsrbcnIb](https://my.feishu.cn/docx/DfS4dBUWtojNiBxoHdGcsrbcnIb) |
| L05 精讲章：框架与编排（Frameworks & Orchestration） | [Myh8dZAg4ovNpYxC2rschIuLnAg](https://my.feishu.cn/docx/Myh8dZAg4ovNpYxC2rschIuLnAg) |
| L06 精讲章：Agent 设计模式（控制权、行动与上下文） | [Z2y8duZjsoUjiOxgVqHcuouvn0d](https://my.feishu.cn/docx/Z2y8duZjsoUjiOxgVqHcuouvn0d) |
| L06 全页底稿：86 页逐页讲稿对齐 | [MxMedwAZuogjyRxLCiGcBAren5e](https://my.feishu.cn/docx/MxMedwAZuogjyRxLCiGcBAren5e) |
| L07 精讲章：Agent 记忆架构（存什么、何时取、怎么存） | [SHjEde6KzoxuQtxt6PQcm3Yanie](https://my.feishu.cn/docx/SHjEde6KzoxuQtxt6PQcm3Yanie) |
| L07 全页底稿：103 页逐页讲稿对齐 | [YhF4dYGfBoWbkOxA1TOc4BLynNe](https://my.feishu.cn/docx/YhF4dYGfBoWbkOxA1TOc4BLynNe) |
| L07 全页底稿：103 页逐页索引（图文版） | [AWyKd3sjfoUMwgxWSqdcYMGwnfd](https://my.feishu.cn/docx/AWyKd3sjfoUMwgxWSqdcYMGwnfd) |
| L08 精讲章：多智能体系统（编排、通信与协调） | [DKyJdmgBLoooQmxhZKBcnm9Fnvd](https://my.feishu.cn/docx/DKyJdmgBLoooQmxhZKBcnm9Fnvd) |
| L08 全页底稿：92 页逐页讲稿对齐 | [Y1EndueghoCT5GxG8Zhc0CGynnh](https://my.feishu.cn/docx/Y1EndueghoCT5GxG8Zhc0CGynnh) |
| L08 全页底稿：92 页逐页索引（图文版） | [FrPrdqf64oOe9Sx4fARc6gAGnhh](https://my.feishu.cn/docx/FrPrdqf64oOe9Sx4fARc6gAGnhh) |
| L09 全页底稿：125 页逐页索引（图文版） | [U8nxdGOz9o2GOixyJByc5aXRno9](https://my.feishu.cn/docx/U8nxdGOz9o2GOixyJByc5aXRno9) |
| L10 全页底稿：64 页逐页索引（图文版） | [I76EdA0Bzo87cWxhcPmcM5L8ny7](https://my.feishu.cn/docx/I76EdA0Bzo87cWxhcPmcM5L8ny7) |
| L10 精讲章：Terminal-Bench 与 Harbor（Agent 评测怎么搭） | [FyuBdLXTio4dxnxuUr4cndBonCd](https://my.feishu.cn/docx/FyuBdLXTio4dxnxuUr4cndBonCd) |
| L11 精讲章：Agent 需要什么样的数据（轨迹、环境与五种采集策略） | [LYyPdl4Yno6QrWxMumKcc58LnHh](https://my.feishu.cn/docx/LYyPdl4Yno6QrWxMumKcc58LnHh) |
| L11 全页底稿：75 页逐页讲稿对齐 | [Cb3JdrdCZomeyBxJWRgcTcI3nVh](https://my.feishu.cn/docx/Cb3JdrdCZomeyBxJWRgcTcI3nVh) |
| L12 全页底稿：70 页逐页索引（图文版） | [JJ77dEA1voMO9txmyEPcamR8nkc](https://my.feishu.cn/docx/JJ77dEA1voMO9txmyEPcamR8nkc) |
| L12 精讲章：数据选择与质量（任务、轨迹与留什么的取舍） | [AXDIdMLwZovHiYxHiPkcWi1Fnpd](https://my.feishu.cn/docx/AXDIdMLwZovHiYxHiPkcWi1Fnpd) |
| L13 精讲章：评测基础与基准设计（基准的坑与可信分数） | [FAQfdcovZo8hcRxtaACcP2VWnlh](https://my.feishu.cn/docx/FAQfdcovZo8hcRxtaACcP2VWnlh) |
| L13 全页底稿：71 页逐页讲稿对齐 | [I24rd2zOCoreLJxZCmwcmHMIneh](https://my.feishu.cn/docx/I24rd2zOCoreLJxZCmwcmHMIneh) |
| L15 全页底稿：88 页逐页索引（图文版） | [AVO7d88ncopavPx8IQqcWETJn9f](https://my.feishu.cn/docx/AVO7d88ncopavPx8IQqcWETJn9f) |
| L15 精讲章：判分（判官选择、偏见与 pass^k） | [ESwbdujU0oOWZ4xrGN3cPakZnMc](https://my.feishu.cn/docx/ESwbdujU0oOWZ4xrGN3cPakZnMc) |
| L17 全页底稿：64 页逐页索引（图文版） | [SG1QdoUshodhfExvYDpc1LxBnqh](https://my.feishu.cn/docx/SG1QdoUshodhfExvYDpc1LxBnqh) |
| L17 精讲章：安全（事故、注入与防线） | [XZeDdYrIdoJfZyxB9HlcHVacngc](https://my.feishu.cn/docx/XZeDdYrIdoJfZyxB9HlcHVacngc) |
| L18 精讲章：编码 Agent（评测与脚手架如何互相逼出来） | [ScI9dM0Q0obZZXxzGPpcz3ytn00](https://my.feishu.cn/docx/ScI9dM0Q0obZZXxzGPpcz3ytn00) |
| L18 全页底稿：84 页逐页讲稿对齐 | [S8zOd2MJNoR6ORxCzsAczblJnAe](https://my.feishu.cn/docx/S8zOd2MJNoR6ORxCzsAczblJnAe) |
| L19 全页底稿：59 页逐页索引（图文版） | [J1BZdsbdBo5NnFxyXRJcQGcKnof](https://my.feishu.cn/docx/J1BZdsbdBo5NnFxyXRJcQGcKnof) |
| L19 精讲章：主动式 Agent（何时该开口） | [VQradOtzMos47dxU05Xc5LHznfb](https://my.feishu.cn/docx/VQradOtzMos47dxU05Xc5LHznfb) |
| L14 讲座要点笔记：与吴恩达的炉边谈话（无讲义页） | [Hw9Wdt9WGog1g9xvG9FcLg6lnQg](https://my.feishu.cn/docx/Hw9Wdt9WGog1g9xvG9FcLg6lnQg) |
| L16 讲座要点笔记：SWE-bench 客座讲座（无讲义页） | [SY5advgc8oPOFNxQNXTcvoT6ngg](https://my.feishu.cn/docx/SY5advgc8oPOFNxQNXTcvoT6ngg) |

## 无讲义页的两讲（L14 / L16）

这两讲是客座对话、全场无投影、无讲义 PDF，结构上无法建全页底稿与逐页讲稿；替代交付为**按主题 + 时间码整理的讲座要点笔记**（非讲稿，不做页级对齐）。

| 讲 | 标题 | 仓库笔记 | 飞书镜像 | 视频 |
| --- | --- | --- | --- | --- |
| L14 | 与吴恩达的炉边谈话<br>Fireside Chat with Andrew Ng | [NOTES.md](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L14-fireside-ng/NOTES.md) | [要点笔记](https://my.feishu.cn/docx/Hw9Wdt9WGog1g9xvG9FcLg6lnQg) | 有 |
| L16 | SWE-bench 客座讲座<br>Guest Lecture: SWE-bench | [NOTES.md](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L16-swebench-guest/NOTES.md) | [要点笔记](https://my.feishu.cn/docx/SY5advgc8oPOFNxQNXTcvoT6ngg) | 有 |

## 说明

- 「全页底稿」列只给仓库里的 `page_index.git.md`：无图片语法，手机上点开也不会裂图；链接写的是仓库绝对地址，在飞书、微信、Issue 里都能直接点。
- 页面图（`slides/pNNN.png`）不随仓库分发（版权归 Stanford 及作者）；老版本里指向 `page_index.md` 和相对路径的链接，在别人的机器上必然是裂图/死链，已全部替换。
- 「飞书」列是该讲的飞书在线文档；没有发布过的写「待建」。
- 讲次状态分四种：底稿已建 / 精讲已成 / 讲稿已对齐 / 视频已归档，口径与[改造蓝图 §8.1](00-blueprint.md)一致；十七篇精讲章均含习题册，且十七篇均含逐页讲稿（L19 54/59 页命中，未命中页为封面、公告与无文字页）。
