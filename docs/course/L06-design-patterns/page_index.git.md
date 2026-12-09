# L06 Agent 设计模式与脚手架

> 课程：《Agent 工程进阶——Stanford CS329Z 中文改编》｜L06 · 全页底稿 · 页级索引
> Agent Design Patterns & Scaffolds

**导航**：[全页底稿总索引](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/01-page-index.md) ｜ 图文版（带页面图）不入库，见本机 `page_index.md` 与飞书图文版

> **全页底稿（文字版）**：该讲 PDF 的每一页都在这里，按页号排列，供检索、引用和写批注。
> 源文件：`W04-lecture06.pdf`｜页数：86。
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
| P001 | Agent Design Patterns and Scaffolds |
| P002 | Announcements |
| P003 | （图示页） |
| P004 | Martin Fowler — author of “Patterns of Enterprise Application Architecture” |
| P005 | When building an agent system you |
| P006 | Learning Objectives |
| P007 | Lecture Overview |
| P008 | Review: Workflows and Agents |
| P009 | Where does the control flow lie? |
| P010 | Where does the control flow lie? |
| P011 | Workflows vs Agents (Example) |
| P012 | Workflows vs Agents |
| P013 | Workflow Design Patterns |
| P014 | Anthropic Workflow Taxonomy |
| P015 | Workflow Design Patterns |
| P016 | Prompt Chaining |
| P017 | model or prompt to handle different cases) |
| P018 | as safe/unsafe while simultaneously processing that query) |
| P019 | subtasks needed |
| P020 | feedback in a loop. |
| P021 | Composition of Workflow Patterns |
| P022 | Example: STORM |
| P023 | Example: STORM |
| P024 | Example: STORM · Approximately “Evaluator-Optimizer” |
| P025 | Example: STORM |
| P026 | Archon: An Architecture Search Framework for |
| P027 | Archon · output |
| P028 | Archon |
| P029 | Archon |
| P030 | Recap · Workflows are simpler to reproduce and |
| P031 | Agent Design Patterns: |
| P032 | Agents |
| P033 | ReAct (2023) |
| P034 | ReAct: Reason + Act |
| P035 | ReAct: Finetuning for Agents |
| P036 | ReAct: Importance of Reasoning |
| P037 | Reflexion (2023) |
| P038 | Reflexion: Algorithm |
| P039 | Reflexion: Example Trajectories |
| P040 | Reflexion |
| P041 | Limitations of Self-Reflection |
| P042 | CRITIC (2024) |
| P043 | CodeAct (2024) |
| P044 | JSON Actions |
| P045 | Code Actions |
| P046 | CodeAct: More Accurate and More Efficient |
| P047 | Planning then executing |
| P048 | ReWOO: Reasoning WithOut Observation (2023) |
| P049 | ReWOO |
| P050 | LLMCompiler (2024) |
| P051 | LLMCompiler |
| P052 | LLMCompiler |
| P053 | Recap |
| P054 | Recap · ReAct: Reasoning before acting is useful. |
| P055 | Agent Design Patterns: |
| P056 | Agents: Context |
| P057 | Context Engineering |
| P058 | （图示页） |
| P059 | Context Engineering: Principles |
| P060 | Context Management Patterns |
| P061 | Context Patterns Overview |
| P062 | Persistent Event Log: OpenHands |
| P063 | be changed.  The event log history can be immutable (append only). |
| P064 | Memory Offloading: MemGPT |
| P065 | Compaction |
| P066 | Observation Masking |
| P067 | Observation Masking · Instead of having an LLM |
| P068 | Observation Masking |
| P069 | Context Isolation |
| P070 | Context Isolation: Progressive Disclosure |
| P071 | Context Management |
| P072 | Recap |
| P073 | Context Management Taxonomy |
| P074 | Context Management Taxonomy |
| P075 | Recap · Event Logs, Memory, Compaction, |
| P076 | Case Study: Pi |
| P077 | Pi Minimalist Agent Harness |
| P078 | Pi Design Philosophy |
| P079 | Pi Tools |
| P080 | Pi Agent Loop |
| P081 | Pi Context Management |
| P082 | Pi Safety |
| P083 | Recap · Pi is designed to be a minimalist harness. |
| P084 | Summary |
| P085 | Summary |
| P086 | Remember to come to class Wednesday |

</details>

## 逐页

### P001 — Agent Design Patterns and Scaffolds

> 讲义文字（节选）：Agent Design Patterns and Scaffolds Diyi Yang, Michael Ryan, John Yang CS329Z: Engineering AI Agents

页面图：`slides/p001.png`（本地）｜飞书图文版 P001

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P002 — Announcements

> 讲义文字（节选）：CS329Z: Engineering AI Agents Announcements • Google credit submissions are due ASAP.  Do this today if you haven’t  yet!  Details on Ed.  • Please be careful about ICLR submission format.  We will be mostly  lenient about this proposal, but will enforce for midpoint/final reports.  • Homework 1 is 

页面图：`slides/p002.png`（本地）｜飞书图文版 P002

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P003 — （图示页）

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://refactoring.guru/design-patterns/singleton

页面图：`slides/p003.png`（本地）｜飞书图文版 P003

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P004 — Martin Fowler — author of “Patterns of Enterprise Application Architecture”

> 讲义文字（节选）：CS329Z: Engineering AI Agents Martin Fowler — author of “Patterns of Enterprise Application Architecture” “Patterns are half-baked—meaning you  always have to finish them yourself and  adapt them to your own environment.”

页面图：`slides/p004.png`（本地）｜飞书图文版 P004

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P005 — When building an agent system you

> 讲义文字（节选）：CS329Z: Engineering AI Agents When building an agent system you  must make many design decisions.  Today we’ll introduce design patterns.  In practice you will customize your  solutions.

页面图：`slides/p005.png`（本地）｜飞书图文版 P005

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P006 — Learning Objectives

> 讲义文字（节选）：CS329Z: Engineering AI Agents Learning Objectives • Define common design patterns for workflows and agents.  • Compare and Contrast different design patterns for context  management for agents.  • Analyze the design decisions present in a production agent harness  (e.g. Pi)

页面图：`slides/p006.png`（本地）｜飞书图文版 P006

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P007 — Lecture Overview

> 讲义文字（节选）：CS329Z: Engineering AI Agents Lecture Overview • Review: Workflows vs Agents (5 minutes)  • Workflow Design Patterns (15 minutes)  • Agent Design Patterns: Reasoning/Acting (20 minutes)  • Agent Design Patterns: Context (20 minutes)  • Case Study: Pi (10 minutes)

页面图：`slides/p007.png`（本地）｜飞书图文版 P007

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P008 — Review: Workflows and Agents

> 讲义文字（节选）：CS329Z: Engineering AI Agents Review: Workflows and Agents Workflows vs Agents Workflow Designs Reasoning Designs Context Designs Case Study

页面图：`slides/p008.png`（本地）｜飞书图文版 P008

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P009 — Where does the control flow lie?

> 讲义文字（节选）：CS329Z: Engineering AI Agents Where does the control flow lie? Model Workflow or  Compound AI System Agent Small part of  a larger  system Logic and  Orchestration  Lies in the  Program Control flow  is role of the  AI Model GPT-6 Sol  Claude Fable 5.1 Ex)  Email Categorizer  News feed summarizer Ex

页面图：`slides/p009.png`（本地）｜飞书图文版 P009

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P010 — Where does the control flow lie?

> 讲义文字（节选）：CS329Z: Engineering AI Agents Where does the control flow lie? Image Credit: https://www.langchain.com/blog/how-to- think-about-agent-frameworks • Workflows are more predictable than  agents because the control flow lies  in the program logic.  • Agents are more adaptable/flexible  than workflows be

页面图：`slides/p010.png`（本地）｜飞书图文版 P010

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P011 — Workflows vs Agents (Example)

> 讲义文字（节选）：CS329Z: Engineering AI Agents Workflows vs Agents (Example)

页面图：`slides/p011.png`（本地）｜飞书图文版 P011

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P012 — Workflows vs Agents

> 讲义文字（节选）：CS329Z: Engineering AI Agents Workflows vs Agents Workflows Agents Control Flow Code LLM Adaptation Fixed (programmed) branches,  routes, and loops Chooses next step based on  observations Best Fit Tasks with a clear, repeatable  structure Tasks requiring exploration and  flexible decisions Example 

页面图：`slides/p012.png`（本地）｜飞书图文版 P012

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P013 — Workflow Design Patterns

> 讲义文字（节选）：CS329Z: Engineering AI Agents Workflow Design Patterns Workflows vs Agents Workflow Designs Reasoning Designs Context Designs Case Study

页面图：`slides/p013.png`（本地）｜飞书图文版 P013

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P014 — Anthropic Workflow Taxonomy

> 讲义文字（节选）：CS329Z: Engineering AI Agents Anthropic Workflow Taxonomy https://www.anthropic.com/engineering/building-effective-agents

页面图：`slides/p014.png`（本地）｜飞书图文版 P014

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P015 — Workflow Design Patterns

> 讲义文字（节选）：CS329Z: Engineering AI Agents Workflow Design Patterns • Prompt Chaining: Decomposing the problem into smaller steps.  • Routing: Route the task to appropriate LLM.  • Parallelization: Divide the work amongst multiple threads.  • Orchestrator-Workers: Identify subtasks and dispatch workers to comple

页面图：`slides/p015.png`（本地）｜飞书图文版 P015

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P016 — Prompt Chaining

> 讲义文字（节选）：CS329Z: Engineering AI Agents Prompt Chaining Image Credit: https://www.anthropic.com/engineering/building-effective-agents • Decompose a larger task into a series of smaller steps  • Trades off latency for accuracy  • Useful when a task is complicated and can benefit from decomposition

页面图：`slides/p016.png`（本地）｜飞书图文版 P016

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P017 — model or prompt to handle different cases)

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://www.anthropic.com/engineering/building-effective-agents • Classify an input and route it to the appropriate LLM (could vary on  model or prompt to handle different cases)  • Helps when a complex task has several categories that could help to  proce

页面图：`slides/p017.png`（本地）｜飞书图文版 P017

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P018 — as safe/unsafe while simultaneously processing that query)

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://www.anthropic.com/engineering/building-effective-agents • Sectioning: Splitting up parallel independent work (e.g. flagging a query  as safe/unsafe while simultaneously processing that query)  • Voting: Inference-time scaling where you process the 

页面图：`slides/p018.png`（本地）｜飞书图文版 P018

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P019 — subtasks needed

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://www.anthropic.com/engineering/building-effective-agents • One LLM dynamically breaks down tasks and delegates to worker LLMs  • Useful when it is difficult to anticipate the nature and number of  subtasks needed  • Similar to parallelization but in

页面图：`slides/p019.png`（本地）｜飞书图文版 P019

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P020 — feedback in a loop.

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://www.anthropic.com/engineering/building-effective-agents • One LLM generates the response and another provides evaluation and  feedback in a loop.  • Two necessary conditions: (1) Clear articulable feedback and (2) an LLM  is capable of providing th

页面图：`slides/p020.png`（本地）｜飞书图文版 P020

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P021 — Composition of Workflow Patterns

> 讲义文字（节选）：CS329Z: Engineering AI Agents Composition of Workflow Patterns Real systems are compositions of these basic patterns.

页面图：`slides/p021.png`（本地）｜飞书图文版 P021

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P022 — Example: STORM

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://github.com/stanford-oval/storm/tree/NAACL-2024-code-backup Example: STORM

页面图：`slides/p022.png`（本地）｜飞书图文版 P022

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P023 — Example: STORM

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2402.14207 Example: STORM

页面图：`slides/p023.png`（本地）｜飞书图文版 P023

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P024 — Example: STORM · Approximately “Evaluator-Optimizer”

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2402.14207 Example: STORM Approximately “Evaluator-Optimizer” Prompt Chaining Parallelization Orchestrator-Workers* *This is close to parallelization in this instance

页面图：`slides/p024.png`（本地）｜飞书图文版 P024

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P025 — Example: STORM

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2402.14207 Example: STORM

页面图：`slides/p025.png`（本地）｜飞书图文版 P025

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P026 — Archon: An Architecture Search Framework for

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2409.15254 Archon: An Architecture Search Framework for  Inference-Time Techniques

页面图：`slides/p026.png`（本地）｜飞书图文版 P026

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P027 — Archon · output

> 讲义文字（节选）：CS329Z: Engineering AI Agents Table Credit: https://arxiv.org/pdf/2409.15254 Archon output

页面图：`slides/p027.png`（本地）｜飞书图文版 P027

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P028 — Archon

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2409.15254 Archon

页面图：`slides/p028.png`（本地）｜飞书图文版 P028

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P029 — Archon

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2409.15254 Archon

页面图：`slides/p029.png`（本地）｜飞书图文版 P029

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P030 — Recap · Workflows are simpler to reproduce and

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2409.15254 Recap • Workflows are simpler to reproduce and  debug than agents  • We covered five common workflow patterns:  prompt chaining, routing, parallelization,  orchestrator-workers, and evaluator- optimizer  • In practice real 

页面图：`slides/p030.png`（本地）｜飞书图文版 P030

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P031 — Agent Design Patterns:

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agent Design Patterns:  Reasoning/Acting Workflows vs Agents Workflow Designs Reasoning Designs Context Designs Case Study

页面图：`slides/p031.png`（本地）｜飞书图文版 P031

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P032 — Agents

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agents Image Credit: https://www.anthropic.com/engineering/building-effective-agents In addition to the tools themselves we  need to design *how* the LLM reasons  and interacts with the environment.

页面图：`slides/p032.png`（本地）｜飞书图文版 P032

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P033 — ReAct (2023)

> 讲义文字（节选）：CS329Z: Engineering AI Agents ReAct (2023) Key Insight: reason before taking actions

页面图：`slides/p033.png`（本地）｜飞书图文版 P033

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P034 — ReAct: Reason + Act

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2210.03629 ReAct: Reason + Act

页面图：`slides/p034.png`（本地）｜飞书图文版 P034

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P035 — ReAct: Finetuning for Agents

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2210.03629 ReAct: Finetuning for Agents Interestingly, the original paper found that you need to fine-tune for best performance.   Now fine-tuning models to act as agents is common practice during post-training.

页面图：`slides/p035.png`（本地）｜飞书图文版 P035

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P036 — ReAct: Importance of Reasoning

> 讲义文字（节选）：CS329Z: Engineering AI Agents Table Credit: https://arxiv.org/pdf/2210.03629 ReAct: Importance of Reasoning • Useful to reason before taking  actions.  • Including thoughts before actions is  still very common today.

页面图：`slides/p036.png`（本地）｜飞书图文版 P036

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P037 — Reflexion (2023)

> 讲义文字（节选）：CS329Z: Engineering AI Agents Reflexion (2023) Key Insight: self-reflection is useful

页面图：`slides/p037.png`（本地）｜飞书图文版 P037

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P038 — Reflexion: Algorithm

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2303.11366 Reflexion: Algorithm Key Insight: Turn Evaluations/Reflections into “Memory” (context) for the actor LLM.

页面图：`slides/p038.png`（本地）｜飞书图文版 P038

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P039 — Reflexion: Example Trajectories

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2303.11366 Reflexion: Example Trajectories

页面图：`slides/p039.png`（本地）｜飞书图文版 P039

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P040 — Reflexion

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2303.11366 Reflexion Reflexion improves accuracy over trials It’s the LLM reflection that helps, not  just the past trajectories

页面图：`slides/p040.png`（本地）｜飞书图文版 P040

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P041 — Limitations of Self-Reflection

> 讲义文字（节选）：CS329Z: Engineering AI Agents Table Credit: https://arxiv.org/pdf/2310.01798 Limitations of Self-Reflection • When asking an LLM to evaluate it’s  own responses it leads to decreased  performance.  • Reflexion gets around this by using  external environment feedback.  • This finding pre-dates reason

页面图：`slides/p041.png`（本地）｜飞书图文版 P041

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P042 — CRITIC (2024)

> 讲义文字（节选）：CS329Z: Engineering AI Agents Table Credit: https://arxiv.org/pdf/2310.01798 CRITIC (2024) Adding External Tools to the Verifier is useful! (Make an agentic verifier)

页面图：`slides/p042.png`（本地）｜飞书图文版 P042

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P043 — CodeAct (2024)

> 讲义文字（节选）：CS329Z: Engineering AI Agents CodeAct (2024) Key Insight: code is the right form factor for actions

页面图：`slides/p043.png`（本地）｜飞书图文版 P043

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P044 — JSON Actions

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2402.01030 JSON Actions Instruction:   Determine the most  cost-effective country  to purchase the  smartphone model  “CodeAct1”.  The  countries to consider  are the USA, Japan,  Germany, and India.

页面图：`slides/p044.png`（本地）｜飞书图文版 P044

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P045 — Code Actions

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2402.01030 Code Actions Instruction:   Determine the most  cost-effective country  to purchase the  smartphone model  “CodeAct 1”.  The  countries to consider  are the USA, Japan,  Germany, and India. Japan 904.0 “CodeAct 1”, country)

页面图：`slides/p045.png`（本地）｜飞书图文版 P045

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P046 — CodeAct: More Accurate and More Efficient

> 讲义文字（节选）：CS329Z: Engineering AI Agents CodeAct: More Accurate and More Efficient Image Credit: https://arxiv.org/pdf/2402.01030 Code as Action has a higher success rate and accomplishes tasks in fewer turns.

页面图：`slides/p046.png`（本地）｜飞书图文版 P046

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P047 — Planning then executing

> 讲义文字（节选）：CS329Z: Engineering AI Agents Planning then executing Key Insight: planning enables turning agent action execution back into workflows

页面图：`slides/p047.png`（本地）｜飞书图文版 P047

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P048 — ReWOO: Reasoning WithOut Observation (2023)

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2305.18323 ReWOO: Reasoning WithOut Observation (2023)

页面图：`slides/p048.png`（本地）｜飞书图文版 P048

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P049 — ReWOO

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2305.18323 ReWOO Planning, then executing enables higher accuracy with fewer tokens

页面图：`slides/p049.png`（本地）｜飞书图文版 P049

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P050 — LLMCompiler (2024)

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2312.04511 LLMCompiler (2024) Differences from ReWOO:  Parallel Execution and Dynamic Replanning

页面图：`slides/p050.png`（本地）｜飞书图文版 P050

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P051 — LLMCompiler

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2312.04511 LLMCompiler

页面图：`slides/p051.png`（本地）｜飞书图文版 P051

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P052 — LLMCompiler

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2312.04511 LLMCompiler

页面图：`slides/p052.png`（本地）｜飞书图文版 P052

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P053 — Recap

> 讲义文字（节选）：CS329Z: Engineering AI Agents Recap

页面图：`slides/p053.png`（本地）｜飞书图文版 P053

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P054 — Recap · ReAct: Reasoning before acting is useful.

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2409.15254 Recap • ReAct: Reasoning before acting is useful.  • Reflexion: Self-reflection is incorporated into  the reasoning today.  • CodeAct: Code is a good form factor for  actions.  • ReWOO/LLMCompiler: Compiling  workflows is p

页面图：`slides/p054.png`（本地）｜飞书图文版 P054

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P055 — Agent Design Patterns:

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agent Design Patterns:  Context Management Workflows vs Agents Workflow Designs Reasoning Designs Context Designs Case Study

页面图：`slides/p055.png`（本地）｜飞书图文版 P055

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P056 — Agents: Context

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agents: Context Image Credit: https://www.anthropic.com/engineering/building-effective-agents Context  Manager

页面图：`slides/p056.png`（本地）｜飞书图文版 P056

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P057 — Context Engineering

> 讲义文字（节选）：CS329Z: Engineering AI Agents Context Engineering Image Credit: https://www.anthropic.com/engineering/ effective-context-engineering-for-ai-agents

页面图：`slides/p057.png`（本地）｜飞书图文版 P057

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P058 — （图示页）

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://github.com/gkamradt/needle-in-a-haystack

页面图：`slides/p058.png`（本地）｜飞书图文版 P058

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P059 — Context Engineering: Principles

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://github.com/gkamradt/needle-in-a-haystack Context Engineering: Principles Focus the Context Preserve Continuity • Keep only what you need for the  task at hand in the context  window.  • The entire history does not need  to be in the context.  • Exc

页面图：`slides/p059.png`（本地）｜飞书图文版 P059

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P060 — Context Management Patterns

> 讲义文字（节选）：CS329Z: Engineering AI Agents Context Management Patterns

页面图：`slides/p060.png`（本地）｜飞书图文版 P060

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P061 — Context Patterns Overview

> 讲义文字（节选）：CS329Z: Engineering AI Agents Context Patterns Overview • Persistent Event Log: Rebuild the context from the system events  • Memory Offloading: Store knowledge to memory to enable pruning  • Compaction: Summarizing prior context into a compressed description  • Observation Masking: Hiding/truncatin

页面图：`slides/p061.png`（本地）｜飞书图文版 P061

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P062 — Persistent Event Log: OpenHands

> 讲义文字（节选）：CS329Z: Engineering AI Agents Persistent Event Log: OpenHands Image Credit: https://arxiv.org/pdf/2407.16741v3

页面图：`slides/p062.png`（本地）｜飞书图文版 P062

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P063 — be changed.  The event log history can be immutable (append only).

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://docs.openhands.dev/sdk/arch/events • Everything gets preserved exactly as it happened even if the LLM input must  be changed.  The event log history can be immutable (append only).  • For every call to the LLM the input is reconstructed from the ev

页面图：`slides/p063.png`（本地）｜飞书图文版 P063

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P064 — Memory Offloading: MemGPT

> 讲义文字（节选）：CS329Z: Engineering AI Agents Memory Offloading: MemGPT Storing things to memory or files frees up parts of the context to prune Image Credit: https://arxiv.org/pdf/2310.08560

页面图：`slides/p064.png`（本地）｜飞书图文版 P064

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P065 — Compaction

> 讲义文字（节选）：CS329Z: Engineering AI Agents Compaction • Have the LLM summarize prior  reasoning, action, observation  instances.  • Compress the history into fewer  tokens.  • Can be helpful for the  compaction itself to be agentic.

页面图：`slides/p065.png`（本地）｜飞书图文版 P065

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P066 — Observation Masking

> 讲义文字（节选）：CS329Z: Engineering AI Agents Observation Masking Image Credit: https://arxiv.org/pdf/2508.21433v3

页面图：`slides/p066.png`（本地）｜飞书图文版 P066

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P067 — Observation Masking · Instead of having an LLM

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2508.21433v3 Observation Masking • Instead of having an LLM  compact the context into a  summary you can take old  observations and truncate them.  • Especially useful for coding  agents where the observations  can be quite long.

页面图：`slides/p067.png`（本地）｜飞书图文版 P067

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P068 — Observation Masking

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2508.21433v3 Observation Masking

页面图：`slides/p068.png`（本地）｜飞书图文版 P068

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P069 — Context Isolation

> 讲义文字（节选）：CS329Z: Engineering AI Agents Context Isolation Image Credit: https://www.langchain.com/blog/context-engineering-for-agents

页面图：`slides/p069.png`（本地）｜飞书图文版 P069

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P070 — Context Isolation: Progressive Disclosure

> 讲义文字（节选）：CS329Z: Engineering AI Agents Context Isolation: Progressive Disclosure Image Credit: https://www.anthropic.com/engineering/ equipping-agents-for-the-real-world-with-agent-skills You don’t need all tools  and context in the initial  prompt, you can disclose  things later as needed  (e.g. skill files

页面图：`slides/p070.png`（本地）｜飞书图文版 P070

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P071 — Context Management

> 讲义文字（节选）：CS329Z: Engineering AI Agents Context Management NOTE: These strategies are all compatible.  You can  first offload knowledge to memory then compact the  context.  You can both use an event log to build the  context and truncate the observations.  Real systems  are combinations of many or all of the

页面图：`slides/p071.png`（本地）｜飞书图文版 P071

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P072 — Recap

> 讲义文字（节选）：CS329Z: Engineering AI Agents Recap

页面图：`slides/p072.png`（本地）｜飞书图文版 P072

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P073 — Context Management Taxonomy

> 讲义文字（节选）：CS329Z: Engineering AI Agents Context Management Taxonomy Image Credit: https://www.langchain.com/blog/context-engineering-for-agents

页面图：`slides/p073.png`（本地）｜飞书图文版 P073

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P074 — Context Management Taxonomy

> 讲义文字（节选）：CS329Z: Engineering AI Agents Context Management Taxonomy Image Credit: https://www.langchain.com/blog/context-engineering-for-agents This Wednesday Next Monday

页面图：`slides/p074.png`（本地）｜飞书图文版 P074

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P075 — Recap · Event Logs, Memory, Compaction,

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://www.anthropic.com/engineering/building-effective-agents Recap • Event Logs, Memory, Compaction,  Observation Masking, and Context Isolation  make up a few key design patterns for  context management.  • Real systems combine these patterns  together

页面图：`slides/p075.png`（本地）｜飞书图文版 P075

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P076 — Case Study: Pi

> 讲义文字（节选）：CS329Z: Engineering AI Agents Case Study: Pi Workflows vs Agents Workflow Designs Reasoning Designs Context Designs Case Study

页面图：`slides/p076.png`（本地）｜飞书图文版 P076

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P077 — Pi Minimalist Agent Harness

> 讲义文字（节选）：CS329Z: Engineering AI Agents Pi Minimalist Agent Harness

页面图：`slides/p077.png`（本地）｜飞书图文版 P077

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P078 — Pi Design Philosophy

> 讲义文字（节选）：CS329Z: Engineering AI Agents Pi Design Philosophy “Pi is a minimal agent harness. Adapt Pi to your workflows, not the other way around.” Pi is an extremely basic harness and people build tons of extensions on top to add all  the features of other mainstream harnesses. Things Pi is lacking:  • No Su

页面图：`slides/p078.png`（本地）｜飞书图文版 P078

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P079 — Pi Tools

> 讲义文字（节选）：CS329Z: Engineering AI Agents Pi Tools • Only read, bash, edit,  and write are enabled  by default.  • Minimal tool bloat.  • All other tools are  subsets of bash. Image Credit: https://pi.dev/docs/latest/cli#tools

页面图：`slides/p079.png`（本地）｜飞书图文版 P079

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P080 — Pi Agent Loop

> 讲义文字（节选）：CS329Z: Engineering AI Agents Pi Agent Loop Pi has a ReAct style loop of reasoning before acting on JSON tool calls. Context is built as a tree, and you can return to a prior branch to continue a  different thread of the conversation.

页面图：`slides/p080.png`（本地）｜飞书图文版 P080

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P081 — Pi Context Management

> 讲义文字（节选）：CS329Z: Engineering AI Agents Pi Context Management Image Credit: https://pi.dev/docs/latest/compaction 1. Event Log to LLM Input Conversion 2. Progressive Disclosure through Skill Files 3. Compaction

页面图：`slides/p081.png`（本地）｜飞书图文版 P081

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P082 — Pi Safety

> 讲义文字（节选）：CS329Z: Engineering AI Agents Pi Safety Pi runs at the same permissions as the process, and  has no popups to ask for permission, so consider it  always on auto-mode with no protections.

页面图：`slides/p082.png`（本地）｜飞书图文版 P082

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P083 — Recap · Pi is designed to be a minimalist harness.

> 讲义文字（节选）：CS329Z: Engineering AI Agents Recap • Pi is designed to be a minimalist harness.  • The community has built several extensions.  • The default tools are bash, read, write, and  edit.  • Pi is a ReAct style agent.  • Context is managed through event logs,  progressive disclosure, and compaction.  • P

页面图：`slides/p083.png`（本地）｜飞书图文版 P083

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P084 — Summary

> 讲义文字（节选）：CS329Z: Engineering AI Agents Summary Workflows vs Agents Workflow Designs Reasoning Designs Context Designs Case Study

页面图：`slides/p084.png`（本地）｜飞书图文版 P084

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P085 — Summary

> 讲义文字（节选）：CS329Z: Engineering AI Agents Summary • Review: Workflows vs Agents   • Workflow Design Patterns   • Agent Design Patterns: Reasoning/Acting  • Agent Design Patterns: Context  • Case Study: Pi

页面图：`slides/p085.png`（本地）｜飞书图文版 P085

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P086 — Remember to come to class Wednesday

> 讲义文字（节选）：CS329Z: Engineering AI Agents Remember to come to class Wednesday  where we will talk about Memory!

页面图：`slides/p086.png`（本地）｜飞书图文版 P086

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。
