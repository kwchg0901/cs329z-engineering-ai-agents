# L07 Agent 记忆架构

> 课程：《Agent 工程进阶——Stanford CS329Z 中文改编》｜L07 · 全页底稿 · 页级索引
> Agent Memory Architectures

**导航**：[全页底稿总索引](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/01-page-index.md) ｜ 本讲 Git 目录：`docs/course/L07-memory` ｜ 图文版（带页面图）不入库，只在本机 `page_index.md` 与飞书图文版里看

> **全页底稿（文字版）**：该讲 PDF 的每一页都在这里，按页号排列，供检索、引用和写批注。
> 源文件：`W04-lecture07.pdf`｜页数：103。
> 页面图未随仓库分发（版权归 Stanford 及作者）。图在本地 `slides/pNNN.png`，
> 也在飞书图文版里；本篇刻意不写图片语法，避免在 GitHub/Gitee 上出现裂图。

## 飞书在线文档

<details>
<summary>展开飞书在线文档索引</summary>

- [00 课程改造方案 ·《Agent 工程进阶——Stanford CS329Z 中文改编》](https://my.feishu.cn/docx/QGEWdoDEjon6erxKkL0c689nnXc)
- [01 全页底稿总索引（17 份讲义 / 1491 页）](https://my.feishu.cn/docx/BSbEdOp4KoueWpx7ig3c4L6cnpe)
- [《Agent 工程进阶——Stanford CS329Z 中文改编》· 总目录](https://my.feishu.cn/docx/KLGZdrQRboNixxxoSZ8c3p5fn2m)
- [L01 全页底稿：71 页逐页索引（图文版）](https://my.feishu.cn/docx/CAHFdA34DoVGhdxUZBycWBIQnGL)
- [L02 全页底稿：176 页逐页索引（图文版）](https://my.feishu.cn/docx/S3K5deQH8oTZnCxZzIlc6r8inYg)
- [L03 全页底稿：63 页逐页索引（图文版）](https://my.feishu.cn/docx/F1mNdNbEkopFLLxF0t0cpmpfnVd)
- [L04 全页底稿：68 页逐页索引（图文版）](https://my.feishu.cn/docx/WIh3dWAJOohlyfx72xzcfkoYnXd)
- [L05 全页底稿：132 页逐页索引（图文版）](https://my.feishu.cn/docx/DfS4dBUWtojNiBxoHdGcsrbcnIb)
- [L06 全页底稿：86 页逐页讲稿对齐](https://my.feishu.cn/docx/MxMedwAZuogjyRxLCiGcBAren5e)
- [L06 精讲章：Agent 设计模式（控制权、行动与上下文）](https://my.feishu.cn/docx/Z2y8duZjsoUjiOxgVqHcuouvn0d)
- [L07 全页底稿：103 页逐页索引（图文版）](https://my.feishu.cn/docx/AWyKd3sjfoUMwgxWSqdcYMGwnfd)
- [L08 全页底稿：92 页逐页索引（图文版）](https://my.feishu.cn/docx/FrPrdqf64oOe9Sx4fARc6gAGnhh)
- [L09 全页底稿：125 页逐页索引（图文版）](https://my.feishu.cn/docx/U8nxdGOz9o2GOixyJByc5aXRno9)
- [L10 全页底稿：64 页逐页索引（图文版）](https://my.feishu.cn/docx/I76EdA0Bzo87cWxhcPmcM5L8ny7)
- [L11 全页底稿：75 页逐页讲稿对齐](https://my.feishu.cn/docx/Cb3JdrdCZomeyBxJWRgcTcI3nVh)
- [L11 精讲章：Agent 需要什么样的数据（轨迹、环境与五种采集策略）](https://my.feishu.cn/docx/LYyPdl4Yno6QrWxMumKcc58LnHh)
- [L12 全页底稿：70 页逐页索引（图文版）](https://my.feishu.cn/docx/JJ77dEA1voMO9txmyEPcamR8nkc)
- [L13 全页底稿：71 页逐页讲稿对齐](https://my.feishu.cn/docx/I24rd2zOCoreLJxZCmwcmHMIneh)
- [L13 精讲章：评测基础与基准设计（基准的坑与可信分数）](https://my.feishu.cn/docx/FAQfdcovZo8hcRxtaACcP2VWnlh)
- [L15 全页底稿：88 页逐页索引（图文版）](https://my.feishu.cn/docx/AVO7d88ncopavPx8IQqcWETJn9f)
- [L17 全页底稿：64 页逐页索引（图文版）](https://my.feishu.cn/docx/SG1QdoUshodhfExvYDpc1LxBnqh)
- [L18 全页底稿：84 页逐页讲稿对齐](https://my.feishu.cn/docx/S8zOd2MJNoR6ORxCzsAczblJnAe)
- [L18 精讲章：编码 Agent（评测与脚手架如何互相逼出来）](https://my.feishu.cn/docx/ScI9dM0Q0obZZXxzGPpcz3ytn00)
- [L19 全页底稿：59 页逐页索引（图文版）](https://my.feishu.cn/docx/J1BZdsbdBo5NnFxyXRJcQGcKnof)

</details>

## 页面总览

<details>
<summary>展开页标题总览表</summary>

| 页 | 标题 |
| --- | --- |
| P001 | Agent Memory Architectures |
| P002 | Announcements |
| P003 | … |
| P004 | “Check this inbox too and suggest what you would |
| P005 | Memory is essential for long- |
| P006 | Learning Objectives |
| P007 | Lecture Overview |
| P008 | Motivating Agent Memory |
| P009 | Problems without memory |
| P010 | Benefits of Agent Memory |
| P011 | Personalization: Example [Jiang et al., 2025] |
| P012 | Learning from experience: Example [Wang et al., 2024] |
| P013 | Statefulness: Example [Du et al., 2025] |
| P014 | Types of Agent Memory |
| P015 | Cognitive Architectures for Language Agents (CoALA) |
| P016 | CoALA [Sumers et al., 2024] |
| P017 | Working Memory |
| P018 | Episodic Memory |
| P019 | Semantic Memory |
| P020 | notebooks-01-skills-introduction |
| P021 | Parametric vs Context Memory |
| P022 | Recap · Lecture 1 |
| P023 | Agent Memory Architectures |
| P024 | Key Questions: What, When, and How? |
| P025 | How: Three Systems for Memory |
| P026 | Memory Systems: Filesystem |
| P027 | Memory System: Database |
| P028 | Memory System: Knowledge Graph [Rasmussen et al., 2025] |
| P029 | Pattern Overview |
| P030 | Pattern 1: Learning Procedures |
| P031 | Voyager [Wang et al., 2023] |
| P032 | Voyager Skill Library |
| P033 | Voyager Skill Library · The Skill Library enables Voyager to craft dia |
| P034 | Voyager Skill Library |
| P035 | Agent Workflow Memory (AWM) [Wang et al., 2024] |
| P036 | AWM Inducing the “Workflows” |
| P037 | AWM “Workflows” |
| P038 | AWM Results |
| P039 | Skill Files |
| P040 | Skill Files |
| P041 | Limitation |
| P042 | Pattern 2: Tiered Memory |
| P043 | MemGPT [Packer et al., 2024] |
| P044 | MemGPT [Packer et al., 2024] |
| P045 | Memory Functions: Write/Replace |
| P046 | Memory Functions: Search |
| P047 | MemGPT Results |
| P048 | MemoryOS [Kang et al., 2025] |
| P049 | MemoryOS [Kang et al., 2025] |
| P050 | Pattern 3: Reflective Memory |
| P051 | Refresher: Reflexion [Shinn et al., 2023] |
| P052 | Refresher: Importance of Reflecting |
| P053 | Generative Agents [Park et al., 2023] |
| P054 | Generative Agents [Park et al., 2023] |
| P055 | Generative Agents [Park et al., 2023] |
| P056 | Generative Agents [Park et al., 2023] |
| P057 | Pattern 4: Memory Maintenance |
| P058 | Sleep Time Compute [Lin et al., 2025] |
| P059 | Sleep Time Compute [Lin et al., 2025] |
| P060 | Sleep Time Compute [Lin et al., 2025] |
| P061 | A-Mem: Agentic Memory for LLM Agents [Xu et al., 2025] |
| P062 | A-Mem: Agentic Memory for LLM Agents [Xu et al., 2025] |
| P063 | Mem0 [Chhikara et al., 2025] |
| P064 | Mem0 [Chhikara et al., 2025] |
| P065 | Recap |
| P066 | Recap |
| P067 | Evaluating Agent Memory |
| P068 | Desiderata |
| P069 | Overview |
| P070 | LoCoMo [Maharana et al., 2024] |
| P071 | LoCoMo [Maharana et al., 2024] |
| P072 | Constructing LoCoMo |
| P073 | LoCoMo RAG Results |
| P074 | LoCoMo Properties |
| P075 | PersonaMem [Jiang et al., 2025] |
| P076 | PersonaMem [Jiang et al., 2025] |
| P077 | PersonaMem [Jiang et al., 2025] |
| P078 | PersonaMem [Jiang et al., 2025] |
| P079 | PersonaMem [Jiang et al., 2025] · Memory/RAG are essential, and Mem0 helps with  |
| P080 | PersonaMem Properties |
| P081 | LongMemEval-v2 [Wu et al., 2026] |
| P082 | LongMemEval-v2 [Wu et al., 2026] |
| P083 | LongMemEval-v2 [Wu et al., 2026] |
| P084 | LongMemEval-v2 Construction |
| P085 | LongMemEval-v2 Results |
| P086 | LongMemEval-v2 Properties |
| P087 | MemoryArena [He et al., 2026] |
| P088 | MemoryArena [He et al., 2026] |
| P089 | MemoryArena [He et al., 2026] |
| P090 | MemoryArena [He et al., 2026] |
| P091 | MemoryArena [He et al., 2026] · Memory controllers |
| P092 | MemoryArena Properties |
| P093 | Recap |
| P094 | Recap · Good agent memory evals should be realistic, l |
| P095 | Challenges and Open Problems |
| P096 | Challenges and Open Problems |
| P097 | Choosing what to remember and what to forget |
| P098 | Trust, Privacy, and User Control [Chen et al., 2024] |
| P099 | Trust, Privacy, and User Control [Shao et al., 2025] |
| P100 | Using Memory Correctly [Hu et al., 2026] |
| P101 | Summary |
| P102 | Summary |
| P103 | See you Monday for Multi-Agent |

</details>

## 逐页

### P001 — Agent Memory Architectures

> 讲义文字（节选）：Agent Memory Architectures Diyi Yang, Michael Ryan, John Yang CS329Z: Engineering AI Agents

页面图：`slides/p001.png`（本地）｜飞书图文版 P001

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P002 — Announcements

> 讲义文字（节选）：CS329Z: Engineering AI Agents Announcements • Laude Institute provided everyone with $200 more Amazon credits  through partnership with AWS!  • Details on obtaining this will be sent out soon.  • HW1 due on October 30th (2 weeks and 2 days!)

页面图：`slides/p002.png`（本地）｜飞书图文版 P002

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P003 — …

> 讲义文字（节选）：CS329Z: Engineering AI Agents … Image Credit: https://andonlabs.com/blog/ai-bosses-2

页面图：`slides/p003.png`（本地）｜飞书图文版 P003

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P004 — “Check this inbox too and suggest what you would

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://x.com/summeryue0/status/2025774069124399363 “Check this inbox too and suggest what you would  archive or delete, don’t action until I tell you to.”

页面图：`slides/p004.png`（本地）｜飞书图文版 P004

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P005 — Memory is essential for long-

> 讲义文字（节选）：CS329Z: Engineering AI Agents Memory is essential for long- running, multi-session agents.  Today we will introduce types of  agent memory and a few concrete  agent memory architectures.

页面图：`slides/p005.png`（本地）｜飞书图文版 P005

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P006 — Learning Objectives

> 讲义文字（节选）：CS329Z: Engineering AI Agents Learning Objectives • Recognize the importance of memory in multi-session/user-facing  agent systems.  • Differentiate architectures for agent memory based on their design  patterns.  • Identify ongoing challenges with agent memory.

页面图：`slides/p006.png`（本地）｜飞书图文版 P006

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P007 — Lecture Overview

> 讲义文字（节选）：CS329Z: Engineering AI Agents Lecture Overview • Motivating Agent Memory (5 minutes)  • Review: Types of Agent Memory (10 minutes)  • Agent Memory Architectures (35 minutes)  • Evaluating Agent Memory (15 minutes)  • Challenges and Open Problems (10 minutes)

页面图：`slides/p007.png`（本地）｜飞书图文版 P007

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P008 — Motivating Agent Memory

> 讲义文字（节选）：CS329Z: Engineering AI Agents Motivating Agent Memory Motivation Memory Types Architectures Evaluation Challenges

页面图：`slides/p008.png`（本地）｜飞书图文版 P008

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P009 — Problems without memory

> 讲义文字（节选）：CS329Z: Engineering AI Agents Problems without memory • Loss of procedure: Every time you  need to teach the agent the task again.  • Loss of knowledge: Important facts,  rules, and preferences can be lost  between sessions.  • Loss of progress: As sessions grow  longer the agent can forget what it 

页面图：`slides/p009.png`（本地）｜飞书图文版 P009

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P010 — Benefits of Agent Memory

> 讲义文字（节选）：CS329Z: Engineering AI Agents Benefits of Agent Memory • Personalization: Agents can learn your  personal preferences.  • Learning from Experience: Agents can  learn skills in one session and apply  them later.  • Statefulness: You can continue where  you left off in new conversations (e.g.  “Open u

页面图：`slides/p010.png`（本地）｜飞书图文版 P010

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P011 — Personalization: Example [Jiang et al., 2025]

> 讲义文字（节选）：CS329Z: Engineering AI Agents Personalization: Example [Jiang et al., 2025] Image Credit: https://arxiv.org/pdf/2504.14225v2#page=2

页面图：`slides/p011.png`（本地）｜飞书图文版 P011

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P012 — Learning from experience: Example [Wang et al., 2024]

> 讲义文字（节选）：CS329Z: Engineering AI Agents Learning from experience: Example [Wang et al., 2024] Image Credit: https://arxiv.org/pdf/2409.07429

页面图：`slides/p012.png`（本地）｜飞书图文版 P012

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P013 — Statefulness: Example [Du et al., 2025]

> 讲义文字（节选）：CS329Z: Engineering AI Agents Statefulness: Example [Du et al., 2025] Image Credit: https://arxiv.org/pdf/2505.20231v2#page=1

页面图：`slides/p013.png`（本地）｜飞书图文版 P013

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P014 — Types of Agent Memory

> 讲义文字（节选）：CS329Z: Engineering AI Agents Types of Agent Memory Motivation Memory Types Architectures Evaluation Challenges

页面图：`slides/p014.png`（本地）｜飞书图文版 P014

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P015 — Cognitive Architectures for Language Agents (CoALA)

> 讲义文字（节选）：CS329Z: Engineering AI Agents Cognitive Architectures for  Language Agents (CoALA)   [Sumers et al., 2024]

页面图：`slides/p015.png`（本地）｜飞书图文版 P015

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P016 — CoALA [Sumers et al., 2024]

> 讲义文字（节选）：CS329Z: Engineering AI Agents CoALA [Sumers et al., 2024] Image Credit: https://arxiv.org/pdf/2309.02427

页面图：`slides/p016.png`（本地）｜飞书图文版 P016

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P017 — Working Memory

> 讲义文字（节选）：CS329Z: Engineering AI Agents Working Memory Image Credit: https://www.anthropic.com/engineering/building-effective-agents • Typically the Context Window.  • What the agent currently sees  and is reasoning over  • Includes observations, goals, user  input, and internal reasoning.

页面图：`slides/p017.png`（本地）｜飞书图文版 P017

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P018 — Episodic Memory

> 讲义文字（节选）：CS329Z: Engineering AI Agents Episodic Memory Image Credit: https://arxiv.org/pdf/2304.03442 • Sequences of the agents past  behaviors (trajectories)  • In chatbots this is a store of all the  prior conversations.  • Typically the raw logs of what  occurred.

页面图：`slides/p018.png`（本地）｜飞书图文版 P018

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P019 — Semantic Memory

> 讲义文字（节选）：CS329Z: Engineering AI Agents Semantic Memory Image Credit: https://openai.com/index/memory-and- new-controls-for-chatgpt/ • Stores facts about the world.  • Details about the user,  preferences, general knowledge,  etc. all fall under semantic  memory.  • This is what people typically think  of for

页面图：`slides/p019.png`（本地）｜飞书图文版 P019

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P020 — notebooks-01-skills-introduction

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://platform.claude.com/cookbook/skills- notebooks-01-skills-introduction Procedural Memory • The set of rules that can be  applied to the working memory to  determine the agents behavior.  • Essentially the skills of the agent.  • The knowledge of HOW

页面图：`slides/p020.png`（本地）｜飞书图文版 P020

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P021 — Parametric vs Context Memory

> 讲义文字（节选）：CS329Z: Engineering AI Agents Parametric vs Context Memory Parametric Context • Built into the model weights  • Semantic: Pre-trained knowledge  • Procedural: Instruction following  • Episodic: Not Applicable  • Can be fine-tuned to add more  knowledge or skills. • Added to the model context  • Sema

页面图：`slides/p021.png`（本地）｜飞书图文版 P021

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P022 — Recap · Lecture 1

> 讲义文字（节选）：CS329Z: Engineering AI Agents Recap Table Credit: CS329Z Lecture 1

页面图：`slides/p022.png`（本地）｜飞书图文版 P022

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P023 — Agent Memory Architectures

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agent Memory Architectures Motivation Memory Types Architectures Evaluation Challenges

页面图：`slides/p023.png`（本地）｜飞书图文版 P023

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P024 — Key Questions: What, When, and How?

> 讲义文字（节选）：CS329Z: Engineering AI Agents Key Questions: What, When, and How? • What will get stored to/retrieved from memory?  • When will we trigger the memory storage/retrieval?  • How will we store memories/retrieve from memory? • Facts (specific and general), Procedures, Conversation Progression, … • Agent

页面图：`slides/p024.png`（本地）｜飞书图文版 P024

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P025 — How: Three Systems for Memory

> 讲义文字（节选）：CS329Z: Engineering AI Agents How: Three Systems for Memory • Underlying memory we need some way to get/store information to  your disk.  • Three most common approaches are: Filesystem, Database, and  Knowledge Graphs.

页面图：`slides/p025.png`（本地）｜飞书图文版 P025

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P026 — Memory Systems: Filesystem

> 讲义文字（节选）：CS329Z: Engineering AI Agents Memory Systems: Filesystem Image Credit: https://www.langchain.com/blog/ how-we-built-agent-builders-memory-system • Every memory is a file.  • Can let the agent  manage it’s memories.  • Adds hierarchy by  default.  • Grep, ls, and other  bash commands are  the memory 

页面图：`slides/p026.png`（本地）｜飞书图文版 P026

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P027 — Memory System: Database

> 讲义文字（节选）：CS329Z: Engineering AI Agents Memory System: Database • Can build a vector database and  retrieve memories from it.  • Also common to use an SQLite  database if you want to search over  metadata.  • For exact term lookup you can use  BM25.  • Recall our RAG lecture!

页面图：`slides/p027.png`（本地）｜飞书图文版 P027

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P028 — Memory System: Knowledge Graph [Rasmussen et al., 2025]

> 讲义文字（节选）：CS329Z: Engineering AI Agents Memory System: Knowledge Graph [Rasmussen et al.,  2025] Image Credit: https://blog.dailydoseofds.com/p/ hands-on-build-an-ai-agent-with-human Image Credit: https://www.getzep.com/ Zep

页面图：`slides/p028.png`（本地）｜飞书图文版 P028

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P029 — Pattern Overview

> 讲义文字（节选）：CS329Z: Engineering AI Agents Pattern Overview • Learning Procedures from Experience: Recall past successful  trajectories.  • Tiered Memory Hierarchy: Organize long-term and short-term  memory.  • Reflective Memory Consolidation: Reflect on the memories before  storing them.  • Memory Maintenance: 

页面图：`slides/p029.png`（本地）｜飞书图文版 P029

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P030 — Pattern 1: Learning Procedures

> 讲义文字（节选）：CS329Z: Engineering AI Agents Pattern 1: Learning Procedures  from Experience

页面图：`slides/p030.png`（本地）｜飞书图文版 P030

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P031 — Voyager [Wang et al., 2023]

> 讲义文字（节选）：CS329Z: Engineering AI Agents Voyager [Wang et al., 2023] Image Credit: https://arxiv.org/pdf/2305.16291

页面图：`slides/p031.png`（本地）｜飞书图文版 P031

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P032 — Voyager Skill Library

> 讲义文字（节选）：CS329Z: Engineering AI Agents Voyager Skill Library Image Credit: https://arxiv.org/pdf/2305.16291

页面图：`slides/p032.png`（本地）｜飞书图文版 P032

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P033 — Voyager Skill Library · The Skill Library enables Voyager to craft dia

> 讲义文字（节选）：CS329Z: Engineering AI Agents Voyager Skill Library Image Credit: https://arxiv.org/pdf/2305.16291 The Skill Library enables Voyager to craft diamond tools in 102 prompt iterations Without the skill library this was never achieved.

页面图：`slides/p033.png`（本地）｜飞书图文版 P033

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P034 — Voyager Skill Library

> 讲义文字（节选）：CS329Z: Engineering AI Agents Voyager Skill Library Image Credit: https://arxiv.org/pdf/2305.16291

页面图：`slides/p034.png`（本地）｜飞书图文版 P034

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P035 — Agent Workflow Memory (AWM) [Wang et al., 2024]

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agent Workflow Memory (AWM) [Wang et al., 2024] Image Credit: https://arxiv.org/pdf/2409.07429

页面图：`slides/p035.png`（本地）｜飞书图文版 P035

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P036 — AWM Inducing the “Workflows”

> 讲义文字（节选）：CS329Z: Engineering AI Agents AWM Inducing the “Workflows” Image Credit: https://arxiv.org/pdf/2409.07429

页面图：`slides/p036.png`（本地）｜飞书图文版 P036

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P037 — AWM “Workflows”

> 讲义文字（节选）：CS329Z: Engineering AI Agents AWM “Workflows” Image Credit: https://arxiv.org/pdf/2409.07429 These are included in the system prompt as context when solving the task.

页面图：`slides/p037.png`（本地）｜飞书图文版 P037

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P038 — AWM Results

> 讲义文字（节选）：CS329Z: Engineering AI Agents AWM Results Image Credit: https://arxiv.org/pdf/2409.07429

页面图：`slides/p038.png`（本地）｜飞书图文版 P038

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P039 — Skill Files

> 讲义文字（节选）：CS329Z: Engineering AI Agents Skill Files Image Credit: https://platform.claude.com/cookbook/skills- notebooks-01-skills-introduction

页面图：`slides/p039.png`（本地）｜飞书图文版 P039

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P040 — Skill Files

> 讲义文字（节选）：CS329Z: Engineering AI Agents Skill Files Image Credit: https://platform.claude.com/docs/en/agents- and-tools/agent-skills/overview

页面图：`slides/p040.png`（本地）｜飞书图文版 P040

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P041 — Limitation

> 讲义文字（节选）：CS329Z: Engineering AI Agents Limitation • These procedural memory stores are  not robust to dynamic environments.  [Cao et al., 2026]  • Skill files are the common solution for  generalist user-facing agents (can  also be updated). ???

页面图：`slides/p041.png`（本地）｜飞书图文版 P041

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P042 — Pattern 2: Tiered Memory

> 讲义文字（节选）：CS329Z: Engineering AI Agents Pattern 2: Tiered Memory  Hierarchy

页面图：`slides/p042.png`（本地）｜飞书图文版 P042

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P043 — MemGPT [Packer et al., 2024]

> 讲义文字（节选）：CS329Z: Engineering AI Agents MemGPT [Packer et al., 2024] Image Credit: https://arxiv.org/pdf/2310.08560 Key Insight: Give the LLM tools to manage its own memory

页面图：`slides/p043.png`（本地）｜飞书图文版 P043

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P044 — MemGPT [Packer et al., 2024]

> 讲义文字（节选）：CS329Z: Engineering AI Agents MemGPT [Packer et al., 2024] Image Credit: https://arxiv.org/pdf/2310.08560 Key Insight: Give the LLM tools to manage its own memory Vector Database String/Date Lookup Messages are FIFO

页面图：`slides/p044.png`（本地）｜飞书图文版 P044

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P045 — Memory Functions: Write/Replace

> 讲义文字（节选）：CS329Z: Engineering AI Agents Memory Functions: Write/Replace Image Credit: https://arxiv.org/pdf/2310.08560 Working Context Write Working Context Replace Similar tools for archival memory, but not for recall memory.

页面图：`slides/p045.png`（本地）｜飞书图文版 P045

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P046 — Memory Functions: Search

> 讲义文字（节选）：CS329Z: Engineering AI Agents Memory Functions: Search Image Credit: https://arxiv.org/pdf/2310.08560 Recall Storage Archival Storage No need to search working memory since it is in context.

页面图：`slides/p046.png`（本地）｜飞书图文版 P046

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P047 — MemGPT Results

> 讲义文字（节选）：CS329Z: Engineering AI Agents MemGPT Results Slide Credit: CS224N

页面图：`slides/p047.png`（本地）｜飞书图文版 P047

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P048 — MemoryOS [Kang et al., 2025]

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2506.06326 MemoryOS [Kang et al., 2025]

页面图：`slides/p048.png`（本地）｜飞书图文版 P048

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P049 — MemoryOS [Kang et al., 2025]

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2506.06326 MemoryOS [Kang et al., 2025] Short Term  Memory Medium Term  Memory Long Term  Persona Memory

页面图：`slides/p049.png`（本地）｜飞书图文版 P049

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P050 — Pattern 3: Reflective Memory

> 讲义文字（节选）：CS329Z: Engineering AI Agents Pattern 3: Reflective Memory  Consolidation

页面图：`slides/p050.png`（本地）｜飞书图文版 P050

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P051 — Refresher: Reflexion [Shinn et al., 2023]

> 讲义文字（节选）：CS329Z: Engineering AI Agents Refresher: Reflexion [Shinn et al., 2023] Image Credit: https://arxiv.org/pdf/2303.11366

页面图：`slides/p051.png`（本地）｜飞书图文版 P051

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P052 — Refresher: Importance of Reflecting

> 讲义文字（节选）：CS329Z: Engineering AI Agents Refresher: Importance of Reflecting Image Credit: https://arxiv.org/pdf/2303.11366

页面图：`slides/p052.png`（本地）｜飞书图文版 P052

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P053 — Generative Agents [Park et al., 2023]

> 讲义文字（节选）：CS329Z: Engineering AI Agents Generative Agents [Park et al., 2023] Image Credit: https://arxiv.org/pdf/2304.03442

页面图：`slides/p053.png`（本地）｜飞书图文版 P053

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P054 — Generative Agents [Park et al., 2023]

> 讲义文字（节选）：CS329Z: Engineering AI Agents Generative Agents [Park et al., 2023] Image Credit: https://arxiv.org/pdf/2304.03442

页面图：`slides/p054.png`（本地）｜飞书图文版 P054

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P055 — Generative Agents [Park et al., 2023]

> 讲义文字（节选）：CS329Z: Engineering AI Agents Generative Agents [Park et al., 2023] Image Credit: https://arxiv.org/pdf/2304.03442

页面图：`slides/p055.png`（本地）｜飞书图文版 P055

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P056 — Generative Agents [Park et al., 2023]

> 讲义文字（节选）：CS329Z: Engineering AI Agents Generative Agents [Park et al., 2023] Image Credit: https://arxiv.org/pdf/2304.03442

页面图：`slides/p056.png`（本地）｜飞书图文版 P056

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P057 — Pattern 4: Memory Maintenance

> 讲义文字（节选）：CS329Z: Engineering AI Agents Pattern 4: Memory Maintenance

页面图：`slides/p057.png`（本地）｜飞书图文版 P057

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P058 — Sleep Time Compute [Lin et al., 2025]

> 讲义文字（节选）：CS329Z: Engineering AI Agents Sleep Time Compute [Lin et al., 2025] Image Credit: https://arxiv.org/pdf/2504.13171

页面图：`slides/p058.png`（本地）｜飞书图文版 P058

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P059 — Sleep Time Compute [Lin et al., 2025]

> 讲义文字（节选）：CS329Z: Engineering AI Agents Sleep Time Compute [Lin et al., 2025] Image Credit: https://www.letta.com/blog/sleep-time-compute/

页面图：`slides/p059.png`（本地）｜飞书图文版 P059

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P060 — Sleep Time Compute [Lin et al., 2025]

> 讲义文字（节选）：CS329Z: Engineering AI Agents Sleep Time Compute [Lin et al., 2025] Image Credit: https://arxiv.org/pdf/2504.13171

页面图：`slides/p060.png`（本地）｜飞书图文版 P060

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P061 — A-Mem: Agentic Memory for LLM Agents [Xu et al., 2025]

> 讲义文字（节选）：CS329Z: Engineering AI Agents A-Mem: Agentic Memory for LLM Agents [Xu et al., 2025] Image Credit: https://arxiv.org/pdf/2502.12110 Key Idea: Build an Agent just for Memory Management

页面图：`slides/p061.png`（本地）｜飞书图文版 P061

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P062 — A-Mem: Agentic Memory for LLM Agents [Xu et al., 2025]

> 讲义文字（节选）：CS329Z: Engineering AI Agents A-Mem: Agentic Memory for LLM Agents [Xu et al., 2025] Image Credit: https://arxiv.org/pdf/2502.12110

页面图：`slides/p062.png`（本地）｜飞书图文版 P062

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P063 — Mem0 [Chhikara et al., 2025]

> 讲义文字（节选）：CS329Z: Engineering AI Agents Mem0 [Chhikara et al., 2025] Image Credit: https://arxiv.org/pdf/2504.19413

页面图：`slides/p063.png`（本地）｜飞书图文版 P063

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P064 — Mem0 [Chhikara et al., 2025]

> 讲义文字（节选）：CS329Z: Engineering AI Agents Mem0 [Chhikara et al., 2025] Image Credit: https://arxiv.org/pdf/2504.19413 A background memory workflow detects conflicts and automatically updates memories. Four memory actions to resolve: ADD, UPDATE, DELETE, and NOOP

页面图：`slides/p064.png`（本地）｜飞书图文版 P064

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P065 — Recap

> 讲义文字（节选）：CS329Z: Engineering AI Agents Recap

页面图：`slides/p065.png`（本地）｜飞书图文版 P065

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P066 — Recap

> 讲义文字（节选）：CS329Z: Engineering AI Agents Recap

页面图：`slides/p066.png`（本地）｜飞书图文版 P066

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P067 — Evaluating Agent Memory

> 讲义文字（节选）：CS329Z: Engineering AI Agents Evaluating Agent Memory Motivation Memory Types Architectures Evaluation Challenges

页面图：`slides/p067.png`（本地）｜飞书图文版 P067

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P068 — Desiderata

> 讲义文字（节选）：CS329Z: Engineering AI Agents Desiderata • Realistic: Both the memory source (haystack) and the  queries should reflect real scenarios.  • Long-Context: No need to benchmark memory on  short conversations.  • Challenging: If the benchmark is too easy it won’t  distinguish failures of systems.  • Ver

页面图：`slides/p068.png`（本地）｜飞书图文版 P068

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P069 — Overview

> 讲义文字（节选）：CS329Z: Engineering AI Agents Overview • LoCoMo: Multi-task benchmark over many long simulated  conversations with agents role-playing as users.  • PersonaMem: Personal preference based multiple choice over many  simulated user conversations with evolving preferences.  • LongMemEval-v2: Web agent tr

页面图：`slides/p069.png`（本地）｜飞书图文版 P069

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P070 — LoCoMo [Maharana et al., 2024]

> 讲义文字（节选）：CS329Z: Engineering AI Agents LoCoMo [Maharana et al., 2024] Evaluating Very Long-Term Conversational Memory of LLM Agents

页面图：`slides/p070.png`（本地）｜飞书图文版 P070

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P071 — LoCoMo [Maharana et al., 2024]

> 讲义文字（节选）：CS329Z: Engineering AI Agents LoCoMo [Maharana et al., 2024] Image Credit: https://aclanthology.org/2024.acl-long.747.pdf

页面图：`slides/p071.png`（本地）｜飞书图文版 P071

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P072 — Constructing LoCoMo

> 讲义文字（节选）：CS329Z: Engineering AI Agents Constructing LoCoMo Image Credit: https://aclanthology.org/2024.acl-long.747.pdf Uses the “Generative  Agents” Architecture.

页面图：`slides/p072.png`（本地）｜飞书图文版 P072

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P073 — LoCoMo RAG Results

> 讲义文字（节选）：CS329Z: Engineering AI Agents LoCoMo RAG Results Image Credit: https://aclanthology.org/2024.acl-long.747.pdf Even when models get the right memories they can’t always use them.

页面图：`slides/p073.png`（本地）｜飞书图文版 P073

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P074 — LoCoMo Properties

> 讲义文字（节选）：CS329Z: Engineering AI Agents LoCoMo Properties • Realistic: Simulated Conversations between users is not exactly what  we care about agents retrieving from.  • Long-Context: 16.6k tokens per conversation  • Challenging: Multi-task, adversarial  • Verifiable: Question Answering has ground truth 🟨 🟨 

页面图：`slides/p074.png`（本地）｜飞书图文版 P074

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P075 — PersonaMem [Jiang et al., 2025]

> 讲义文字（节选）：CS329Z: Engineering AI Agents PersonaMem [Jiang et al., 2025]

页面图：`slides/p075.png`（本地）｜飞书图文版 P075

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P076 — PersonaMem [Jiang et al., 2025]

> 讲义文字（节选）：CS329Z: Engineering AI Agents PersonaMem [Jiang et al., 2025] Image Credit: https://arxiv.org/pdf/2504.14225

页面图：`slides/p076.png`（本地）｜飞书图文版 P076

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P077 — PersonaMem [Jiang et al., 2025]

> 讲义文字（节选）：CS329Z: Engineering AI Agents PersonaMem [Jiang et al., 2025] Image Credit: https://arxiv.org/pdf/2504.14225

页面图：`slides/p077.png`（本地）｜飞书图文版 P077

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P078 — PersonaMem [Jiang et al., 2025]

> 讲义文字（节选）：CS329Z: Engineering AI Agents PersonaMem [Jiang et al., 2025]

页面图：`slides/p078.png`（本地）｜飞书图文版 P078

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P079 — PersonaMem [Jiang et al., 2025] · Memory/RAG are essential, and Mem0 helps with 

> 讲义文字（节选）：CS329Z: Engineering AI Agents PersonaMem [Jiang et al., 2025] Image Credit: https://arxiv.org/pdf/2504.14225 Memory/RAG are essential, and Mem0 helps with preference evolution/recent preferences

页面图：`slides/p079.png`（本地）｜飞书图文版 P079

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P080 — PersonaMem Properties

> 讲义文字（节选）：CS329Z: Engineering AI Agents PersonaMem Properties • Realistic: Simulated Conversations between user and agents is better  but multiple choice questions are not a realistic representation of  how agents will need to use the information.  • Long-Context: Up to almost 1M tokens in a conversation  • C

页面图：`slides/p080.png`（本地）｜飞书图文版 P080

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P081 — LongMemEval-v2 [Wu et al., 2026]

> 讲义文字（节选）：CS329Z: Engineering AI Agents LongMemEval-v2 [Wu et al., 2026]

页面图：`slides/p081.png`（本地）｜飞书图文版 P081

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P082 — LongMemEval-v2 [Wu et al., 2026]

> 讲义文字（节选）：CS329Z: Engineering AI Agents LongMemEval-v2 [Wu et al., 2026] Image Credit: https://arxiv.org/pdf/2605.12493

页面图：`slides/p082.png`（本地）｜飞书图文版 P082

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P083 — LongMemEval-v2 [Wu et al., 2026]

> 讲义文字（节选）：CS329Z: Engineering AI Agents LongMemEval-v2 [Wu et al., 2026] Image Credit: https://arxiv.org/pdf/2605.12493

页面图：`slides/p083.png`（本地）｜飞书图文版 P083

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P084 — LongMemEval-v2 Construction

> 讲义文字（节选）：CS329Z: Engineering AI Agents LongMemEval-v2 Construction Image Credit: https://arxiv.org/pdf/2605.12493 • Obtain rollouts on four WebArena  environments with Codex (GPT-5.2 and  GPT-5-mini).  • Manually curate questions spanning 5  categories.  • Ensure only a few trajectories could  answer the que

页面图：`slides/p084.png`（本地）｜飞书图文版 P084

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P085 — LongMemEval-v2 Results

> 讲义文字（节选）：CS329Z: Engineering AI Agents LongMemEval-v2 Results Image Credit: https://arxiv.org/pdf/2605.12493 Filesystem based memory with GPT-5.4-mini Retrieval based memory with Qwen3.5 9B Filesystem memory outperforms retrieval here, although better model advantage

页面图：`slides/p085.png`（本地）｜飞书图文版 P085

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P086 — LongMemEval-v2 Properties

> 讲义文字（节选）：CS329Z: Engineering AI Agents LongMemEval-v2 Properties • Realistic: Agent trajectories is even more realistic for agents, but still  asking multiple choice questions about old observations  • Long-Context: Hundreds of millions of tokens in trajectories  • Challenging: Only few trajectories in a hug

页面图：`slides/p086.png`（本地）｜飞书图文版 P086

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P087 — MemoryArena [He et al., 2026]

> 讲义文字（节选）：CS329Z: Engineering AI Agents MemoryArena [He et al., 2026]

页面图：`slides/p087.png`（本地）｜飞书图文版 P087

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P088 — MemoryArena [He et al., 2026]

> 讲义文字（节选）：CS329Z: Engineering AI Agents MemoryArena [He et al., 2026] Image Credit: https://arxiv.org/pdf/2602.16313

页面图：`slides/p088.png`（本地）｜飞书图文版 P088

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P089 — MemoryArena [He et al., 2026]

> 讲义文字（节选）：CS329Z: Engineering AI Agents MemoryArena [He et al., 2026] Image Credit: https://arxiv.org/pdf/2602.16313

页面图：`slides/p089.png`（本地）｜飞书图文版 P089

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P090 — MemoryArena [He et al., 2026]

> 讲义文字（节选）：CS329Z: Engineering AI Agents MemoryArena [He et al., 2026] Image Credit: https://arxiv.org/pdf/2602.16313

页面图：`slides/p090.png`（本地）｜飞书图文版 P090

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P091 — MemoryArena [He et al., 2026] · Memory controllers

> 讲义文字（节选）：CS329Z: Engineering AI Agents MemoryArena [He et al., 2026] Image Credit: https://arxiv.org/pdf/2602.16313 Memory controllers  were *weakest*  method here.    Lots of headroom!  Since this is a real and  complex task, failure  cannot entirely be  attributed to memory.

页面图：`slides/p091.png`（本地）｜飞书图文版 P091

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P092 — MemoryArena Properties

> 讲义文字（节选）：CS329Z: Engineering AI Agents MemoryArena Properties • Realistic: Four distinct, realistic evaluation environments.  • Long-Context: Hundreds of thousands of tokens in trajectories.  • Challenging: Solving real tasks with many building constraints.  • Verifiable: The constraints on the solutions are

页面图：`slides/p092.png`（本地）｜飞书图文版 P092

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P093 — Recap

> 讲义文字（节选）：CS329Z: Engineering AI Agents Recap

页面图：`slides/p093.png`（本地）｜飞书图文版 P093

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P094 — Recap · Good agent memory evals should be realistic, l

> 讲义文字（节选）：CS329Z: Engineering AI Agents Recap Good agent memory evals should be realistic, long-context, challenging and verifiable. Image Credit: https://arxiv.org/pdf/2605.12493 These are all popular and pretty good examples!

页面图：`slides/p094.png`（本地）｜飞书图文版 P094

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P095 — Challenges and Open Problems

> 讲义文字（节选）：CS329Z: Engineering AI Agents Challenges and Open Problems Motivation Memory Types Architectures Evaluation Challenges

页面图：`slides/p095.png`（本地）｜飞书图文版 P095

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P096 — Challenges and Open Problems

> 讲义文字（节选）：CS329Z: Engineering AI Agents Challenges and Open Problems • Choosing what to remember and to forget: Future relevance is  unknown when the memory is created.  • Trust, Privacy, and User Control: Memory is an attack vector for  agents.  Also user memories have important privacy implications.  • Usin

页面图：`slides/p096.png`（本地）｜飞书图文版 P096

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P097 — Choosing what to remember and what to forget

> 讲义文字（节选）：CS329Z: Engineering AI Agents Choosing what to remember and what to forget • Future relevance is unknown  when a memory is created.  • Keeping everything increases  retrieval, context, and  maintenance costs.  • Forgetting can remove useful  evidence or unresolved  commitments. [Ma et al., 2026] Mem

页面图：`slides/p097.png`（本地）｜飞书图文版 P097

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P098 — Trust, Privacy, and User Control [Chen et al., 2024]

> 讲义文字（节选）：CS329Z: Engineering AI Agents Trust, Privacy, and User Control [Chen et al., 2024] Possible to trigger  model to act on  poisoned procedural  memories to take  dangerous behaviors. Image Credit: https://arxiv.org/pdf/2407.12784

页面图：`slides/p098.png`（本地）｜飞书图文版 P098

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P099 — Trust, Privacy, and User Control [Shao et al., 2025]

> 讲义文字（节选）：CS329Z: Engineering AI Agents Trust, Privacy, and User Control [Shao et al., 2025] Agents interact with the  world without fully  understanding what you  wish to keep private.  Doing so with memory  can expose personal  details. Image Credit: https://arxiv.org/pdf/2409.00138

页面图：`slides/p099.png`（本地）｜飞书图文版 P099

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P100 — Using Memory Correctly [Hu et al., 2026]

> 讲义文字（节选）：CS329Z: Engineering AI Agents Using Memory Correctly [Hu et al., 2026] • LLMs are sometimes over-eager  to use what is in their context.  • This can be resolved with either  better retrieval or better  training LLMs to ignore  unimportant context, but  neither is fully solved.  • Some users like per

页面图：`slides/p100.png`（本地）｜飞书图文版 P100

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P101 — Summary

> 讲义文字（节选）：CS329Z: Engineering AI Agents Summary Motivation Memory Types Architectures Evaluation Challenges

页面图：`slides/p101.png`（本地）｜飞书图文版 P101

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P102 — Summary

> 讲义文字（节选）：CS329Z: Engineering AI Agents Summary • Motivating Agent Memory  • Types of Agent Memory  • Agent Memory Architectures  • Evaluating Agent Memory  • Challenges and Open Problems

页面图：`slides/p102.png`（本地）｜飞书图文版 P102

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P103 — See you Monday for Multi-Agent

> 讲义文字（节选）：CS329Z: Engineering AI Agents See you Monday for Multi-Agent  Systems!

页面图：`slides/p103.png`（本地）｜飞书图文版 P103

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。
