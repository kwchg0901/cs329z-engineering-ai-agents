# L01 导论：什么是 Agentic 系统

> 课程：《Agent 工程进阶——Stanford CS329Z 中文改编》｜L01 · 全页底稿 · 页级索引
> Introduction — What Are Agentic Systems?

**导航**：[全页底稿总索引](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/01-page-index.md) ｜ 本讲 Git 目录：`docs/course/L01-introduction` ｜ 图文版（带页面图）不入库，只在本机 `page_index.md` 与飞书图文版里看

> **全页底稿（文字版）**：该讲 PDF 的每一页都在这里，按页号排列，供检索、引用和写批注。
> 源文件：`W01-lecture01.pdf`｜页数：71。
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
| P001 | Intro to Agentic Systems |
| P002 | Welcome to |
| P003 | Welcome to |
| P004 | Lecture Overview · Course logistics (10 mins) |
| P005 | Why |
| P006 | A Quick Glance of CS329Z: Foundational Basics |
| P007 | A Quick Glance of CS329Z: Special Guests |
| P008 | Class Activities |
| P009 | Clarification on Class Activities [details to come] |
| P010 | Instructor Office Hours |
| P011 | Course Policy |
| P012 | Prerequisites and Compute |
| P013 | Enrollment and Waitlist |
| P014 | （图示页） |
| P015 | The Hidden Cost: Skills Erode |
| P016 | Use AI to learn how to learn : ) |
| P017 | Lecture Overview · Course logistics (10 mins) |
| P018 | Agents |
| P019 | History of Agents (before 1990) |
| P020 | History of Agents (before 1990) |
| P021 | History of Agents (the 1990s) |
| P022 | History of Agents: the RL Era |
| P023 | History of Agents: the LLM Era |
| P024 | What LLMs Made Possible: Reasoning and Tool Use |
| P025 | The Emergence of “Agents” |
| P026 | LLMs Getting Better: Model Capability |
| P027 | Agents Getting Better: Agentic Capability |
| P028 | Lecture Overview · Course logistics (10 mins) |
| P029 | Anatomy of an Agent |
| P030 | LLM Core |
| P031 | Similar Definitions of Agents |
| P032 | Agents: Key Components · LLM Core |
| P033 | Reasoning and Planning |
| P034 | Why is reasoning helpful for agents? |
| P035 | Reasoning without acting |
| P036 | Reasoning with acting |
| P037 | Comparing ReAct with COT, SC |
| P038 | Self-Consistency [Wang et al., 2023] |
| P039 | Reflexion: agents reflect via natural language feedback |
| P040 | Reduce error cases by using self-reflection to distill long, failed trajectories |
| P041 | Multi-agent debate to improve reasoning [Du et al., |
| P042 | Multi-agent debate to improve reasoning [Du et al., 2023] |
| P043 | Coordinate with Orchestrator |
| P044 | Agents: Key Components · LLM Core |
| P045 | The Need for Memory |
| P046 | Different Types of Memory |
| P047 | Episodic Memory |
| P048 | Semantic Memory |
| P049 | Procedural Memory [Wang et al., 2023] |
| P050 | Agents: Key Components · LLM Core |
| P051 | Toolformer: LLMs can teach themselves to use tools |
| P052 | Gorilla: LLMs connected with massive APIs (Patil et al., 2023) |
| P053 | Putting It All Together: Skeleton of an Agent |
| P054 | Lecture Overview · Course logistics (10 mins) |
| P055 | Agents: Three Layers |
| P056 | Workflows vs. Agents: Who Decides the Steps? |
| P057 | Retrieval Augmented Generation (RAG) |
| P058 | Tool Use: Anatomy of a Call |
| P059 | Model Context Protocol (MCP) |
| P060 | Lecture Overview · Course logistics (10 mins) |
| P061 | Key Challenges in Building Agents |
| P062 | Reliability vs Evaluation |
| P063 | The Capability-Reliability Gap |
| P064 | Task Completion ≠ Safety Compliance |
| P065 | Lack of Collaboration Awareness and Agency |
| P066 | Pop-ups for agents lead to 87% attack success rate |
| P067 | Privacy and Security Concerns |
| P068 | Misalignment and Sycophancy |
| P069 | Multi-agent Collusion |
| P070 | Multi-agent Collusion |
| P071 | Lecture Summary |

</details>

## 逐页

### P001 — Intro to Agentic Systems

> 讲义文字（节选）：CS 329Z:Engineering AI Agents Intro to Agentic Systems Diyi Yang, Michael Ryan, John Yang

页面图：`slides/p001.png`（本地）｜飞书图文版 P001

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P002 — Welcome to

> 讲义文字（节选）：Welcome to CS329Z: Engineering AI Agents 2

页面图：`slides/p002.png`（本地）｜飞书图文版 P002

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P003 — Welcome to

> 讲义文字（节选）：Welcome to CS329Z: Engineering AI Agents ● Contact:   ○ Post on Ed  ○ Other issues email cs329z-staff@lists.stanford.edu ● Website: http://web.stanford.edu/class/cs329z  ● Ed Discussion: https://edstem.org/us/courses/106723/discussion  3

页面图：`slides/p003.png`（本地）｜飞书图文版 P003

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P004 — Lecture Overview · Course logistics (10 mins)

> 讲义文字（节选）：Lecture Overview ●Course logistics (10 mins) ●History of agents (15 mins) ●Agent architectures (20 mins) ●Compound AI systems: RAG, tool use, MCP (10 mins) ●Key challenges: training, eval, safety (15 mins)

页面图：`slides/p004.png`（本地）｜飞书图文版 P004

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P005 — Why

> 讲义文字（节选）：Why CS329Z: Engineering AI Agents Both modeling and systems perspectives in the age of LLM agents ● LLM people know how models are trained, prompted, aligned, and  evaluated ● Systems people know how to build reliable software: tools, APIs,  environments, infrastructure… Expectation:  ● Lectures on 

页面图：`slides/p005.png`（本地）｜飞书图文版 P005

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P006 — A Quick Glance of CS329Z: Foundational Basics

> 讲义文字（节选）：A Quick Glance of CS329Z: Foundational Basics ● LLMs for builders ● Retrieval-augmented generation ● Tool use and function calling ● Agent design and scaffolds  ● Agent memory  ● Multi-agent systems  6 ● Optimization and harness  ● Data for agentic systems ● Evaluation and benchmark  ● Agent safety 

页面图：`slides/p006.png`（本地）｜飞书图文版 P006

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P007 — A Quick Glance of CS329Z: Special Guests

> 讲义文字（节选）：A Quick Glance of CS329Z: Special Guests 7

页面图：`slides/p007.png`（本地）｜飞书图文版 P007

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P008 — Class Activities

> 讲义文字（节选）：Class Activities ● Project (40%) ○ Proposal  (5%) ○ Midway report (5%)  ○ Midpoint demo (5%) ○ Final submission (15%) ○ Final system demo (10%) ● Homeworks (15%) ● Homework-based quizzes (15%) ● Paper video (10%) ● Peer review (20%) 8

页面图：`slides/p008.png`（本地）｜飞书图文版 P008

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P009 — Clarification on Class Activities [details to come]

> 讲义文字（节选）：Clarification on Class Activities [details to come] ● Homework-based quiz ○ 15-min oral check-in on any part of your submission ● Paper video ○ Pick an agent paper not covered in class ○ Record a 10-min video presenting it ● Peer review ○ Paper videos, midpoint demos, agent evaluations, final system

页面图：`slides/p009.png`（本地）｜飞书图文版 P009

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P010 — Instructor Office Hours

> 讲义文字（节选）：Instructor Office Hours  https://cs329z.stanford.edu/logistics.html#office-hours 10

页面图：`slides/p010.png`（本地）｜飞书图文版 P010

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P011 — Course Policy

> 讲义文字（节选）：Course Policy ● Please familiarize yourself with Stanford's honor code.  ● You should use AI to learn.  ● Laptop use is strongly discouraged during the lecture. ● Each student will have a total of 3 free late (calendar) days.  ○ Peer review and final project papers cannot be turned in late under any

页面图：`slides/p011.png`（本地）｜飞书图文版 P011

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P012 — Prerequisites and Compute

> 讲义文字（节选）：Prerequisites and Compute  ● Strongly recommended: CS 224N, 224V, CS 336, or equivalent  ● You are expected to know basic LLMs: to the extent that you  understand concepts like train/dev/test set, pretraining, fine-tuning,  alignment, prompting, etc. (We will not cover these in this course!) ● Compu

页面图：`slides/p012.png`（本地）｜飞书图文版 P012

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P013 — Enrollment and Waitlist

> 讲义文字（节选）：Enrollment and Waitlist ● The course is unfortunately at capacity ● Spots often open up in the first two weeks ● Lecture slides and videos will be posted online 13

页面图：`slides/p013.png`（本地）｜飞书图文版 P013

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P014 — （图示页）

> 讲义文字（节选）：14

页面图：`slides/p014.png`（本地）｜飞书图文版 P014

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P015 — The Hidden Cost: Skills Erode

> 讲义文字（节选）：The Hidden Cost: Skills Erode RCT, 52 engineers learning a new Python library, with vs. without AI assistance AI users scored 17% lower on follow-up quiz (~ two letter grades) Gap was most pronounced on debugging, the skill seniors  are made of Shen & Tamkin (Anthropic, 2026) https://www.anthropic.c

页面图：`slides/p015.png`（本地）｜飞书图文版 P015

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P016 — Use AI to learn how to learn : )

> 讲义文字（节选）：Use AI to learn how to learn : ) It’s about you and your CS329Z 16

页面图：`slides/p016.png`（本地）｜飞书图文版 P016

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P017 — Lecture Overview · Course logistics (10 mins)

> 讲义文字（节选）：Lecture Overview ●Course logistics (10 mins) ●History of agents (15 mins) ●Agent architectures (20 mins) ●Compound AI systems: RAG, tool use, MCP (10 mins) ●Key challenges: training, eval, safety (15 mins) Learning Objective: get familiar with an agent loop on top of LLMs, key  components of agents,

页面图：`slides/p017.png`（本地）｜飞书图文版 P017

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P018 — Agents

> 讲义文字（节选）：Agents 18

页面图：`slides/p018.png`（本地）｜飞书图文版 P018

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P019 — History of Agents (before 1990)

> 讲义文字（节选）：History of Agents (before 1990) ● The word “agent” from Latin agens, late 15th c; “one who acts”  ● First indexed “AI use” is from Hewitt, Bishop and Steiger in 1973 "A Universal Modular ACTOR Formalism," IJCAI 1973

页面图：`slides/p019.png`（本地）｜飞书图文版 P019

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P020 — History of Agents (before 1990)

> 讲义文字（节选）：History of Agents (before 1990) ● The word “agent” from Latin agens, late 15th c; “one who acts”  ● First indexed “AI use” is from Hewitt, Bishop and Steiger in 1973 ● Contract Net Protocol on agents negotiating tasks in 1980 ● Marvin Minsky on the Society of Mind in 1986

页面图：`slides/p020.png`（本地）｜飞书图文版 P020

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P021 — History of Agents (the 1990s)

> 讲义文字（节选）：History of Agents (the 1990s) 21 (Pattie Maes, Designing  Autonomous Agents, 1994) Wooldridge and Jennings define an  agent by autonomy, social ability,  reactivity and proactivity (1995) Russell and Norvig's textbook (1995)  defines an agent as anything that  perceives through sensors and acts  thr

页面图：`slides/p021.png`（本地）｜飞书图文版 P021

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P022 — History of Agents: the RL Era

> 讲义文字（节选）：History of Agents: the RL Era 22 Agent-environment  loop  (Sutton and Barto, 1998) DQN on Atari (Mnih et al., 2015)

页面图：`slides/p022.png`（本地）｜飞书图文版 P022

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P023 — History of Agents: the LLM Era

> 讲义文字（节选）：History of Agents: the LLM Era  23 GPT3 and in context learning

页面图：`slides/p023.png`（本地）｜飞书图文版 P023

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P024 — What LLMs Made Possible: Reasoning and Tool Use

> 讲义文字（节选）：What LLMs Made Possible: Reasoning and Tool Use 24 Modular Reasoning,  Knowledge and  Language (MRKL, 2022)

页面图：`slides/p024.png`（本地）｜飞书图文版 P024

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P025 — The Emergence of “Agents”

> 讲义文字（节选）：The Emergence of “Agents” Oct 2022 ReAct Nov 30, 2022 ChatGPT Mar 14, 2023 GPT-4 Mar 28, 2023 BabyAGI Mar 30, 2023 AutoGPT (Yao et al., 2022) https://github.com/yoheinakajima/babyagi_archive

页面图：`slides/p025.png`（本地）｜飞书图文版 P025

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P026 — LLMs Getting Better: Model Capability

> 讲义文字（节选）：LLMs Getting Better: Model Capability https://epoch.ai/data-insights/gpt-capabilities-progress

页面图：`slides/p026.png`（本地）｜飞书图文版 P026

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P027 — Agents Getting Better: Agentic Capability

> 讲义文字（节选）：Agents Getting Better: Agentic Capability

页面图：`slides/p027.png`（本地）｜飞书图文版 P027

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P028 — Lecture Overview · Course logistics (10 mins)

> 讲义文字（节选）：Lecture Overview ●Course logistics (10 mins) ●History of agents (15 mins) ●Agent architectures (20 mins) ●Compound AI systems: RAG, tool use, MCP (10 mins) ●Key challenges: training, eval, safety (15 mins)

页面图：`slides/p028.png`（本地）｜飞书图文版 P028

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P029 — Anatomy of an Agent

> 讲义文字（节选）：Anatomy of an Agent (ReAct: Yao et al., 2022) the model →LLM Core Think[…] →Planning & Reasoning traces so far →Memory Act: →Tools Obs: →Environment

页面图：`slides/p029.png`（本地）｜飞书图文版 P029

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P030 — LLM Core

> 讲义文字（节选）：30 LLM Core Planning & Reasoning Memory Tools Retrieval, Calculator, Code, Search, File Operations… Agent actions: tool call, interaction, response to users Environment  (external world) Desktop OS, Web browser, Mobile apps, Games, Databases, etc act observe Agents: Key Components

页面图：`slides/p030.png`（本地）｜飞书图文版 P030

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P031 — Similar Definitions of Agents

> 讲义文字（节选）：Similar Definitions of Agents https://lilianweng.github.io/posts/2023-06-23-agent/ Cognitive Language Agents  (Sumers and Yao, 2024)

页面图：`slides/p031.png`（本地）｜飞书图文版 P031

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P032 — Agents: Key Components · LLM Core

> 讲义文字（节选）：Agents: Key Components 32 LLM Core Planning & Reasoning Memory Tools Retrieval, Calculator, Code, Search, Read/Write Memory… Agent actions: tool call, interaction, response to users Environment  (external world) Desktop OS, Web browser, Mobile apps, Games, Databases, etc act observe

页面图：`slides/p032.png`（本地）｜飞书图文版 P032

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P033 — Reasoning and Planning

> 讲义文字（节选）：Reasoning and Planning • For humans: mental  processes such as  deduction, analogy and  planning • For LLMs: intermediate  generations that imitate  various (but not all)  human mental processes • For agents: internal  actions that update the  agent’s own state 33 Action Observation

页面图：`slides/p033.png`（本地）｜飞书图文版 P033

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P034 — Why is reasoning helpful for agents?

> 讲义文字（节选）：Why is reasoning helpful for agents? 34 Obs Act Observation to Action mapping could be hard “The dish should be savory, and since salt is  out, I should find the soy sauce instead. It is in  the cabinet to my right…” Reasoning Reason to act 1. Generalization 2. Alignment You see a cabinet and a tabl

页面图：`slides/p034.png`（本地）｜飞书图文版 P034

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P035 — Reasoning without acting

> 讲义文字（节选）：Reasoning without acting 35 Answer: iPod Standard Thought: Let's think step by step. Apple Remote was originally designed to  interact with Apple TV. Apple TV can be controlled by iPhone, iPad, and iPod  Touch. So the answer is iPhone, iPad, and iPod Touch. Answer: iPhone, iPad, iPod Touch Reason On

页面图：`slides/p035.png`（本地）｜飞书图文版 P035

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P036 — Reasoning with acting

> 讲义文字（节选）：Reasoning with acting 36 Question: Aside from the Apple Remote, what other device can control the  program Apple Remote was originally designed to interact with? ReAct (Reason + Act) ✓ Thought 1: I need to search Apple Remote and find the program it was originally designed to interact with. Act 1: S

页面图：`slides/p036.png`（本地）｜飞书图文版 P036

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P037 — Comparing ReAct with COT, SC

> 讲义文字（节选）：Comparing ReAct with COT, SC • ReAct outperforms Act consistently • Hallucination is a serious problem  for CoT, and ReAct can help mitigate  37

页面图：`slides/p037.png`（本地）｜飞书图文版 P037

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P038 — Self-Consistency [Wang et al., 2023]

> 讲义文字（节选）：Self-Consistency [Wang et al., 2023] • Prompt a language model using chain-of-thought (CoT) prompting  • Generate a diverse set of reasoning paths • Aggregate by choosing the most consistent answer in the final answer set

页面图：`slides/p038.png`（本地）｜飞书图文版 P038

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P039 — Reflexion: agents reflect via natural language feedback

> 讲义文字（节选）：Reflexion: agents reflect via natural language feedback (Shinn et al., 2023)   Reflexion agents verbally reflect on task feedback signals, then maintain  their own reflective text to induce better decision-making. 39

页面图：`slides/p039.png`（本地）｜飞书图文版 P039

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P040 — Reduce error cases by using self-reflection to distill long, failed trajectories

> 讲义文字（节选）：Reduce error cases by using self-reflection to distill long, failed trajectories  into relevant experiences that can be used as "self-hints" in the future 40 Reflexion: agents reflect via natural language feedback

页面图：`slides/p040.png`（本地）｜飞书图文版 P040

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P041 — Multi-agent debate to improve reasoning [Du et al.,

> 讲义文字（节选）：Multi-agent debate to improve reasoning [Du et al.,  2023] 41

页面图：`slides/p041.png`（本地）｜飞书图文版 P041

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P042 — Multi-agent debate to improve reasoning [Du et al., 2023]

> 讲义文字（节选）：Multi-agent debate to improve reasoning [Du et al., 2023] 42

页面图：`slides/p042.png`（本地）｜飞书图文版 P042

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P043 — Coordinate with Orchestrator

> 讲义文字（节选）：Coordinate with Orchestrator https://www.microsoft.com/en-us/research/publication/magentic-one-a-generalist-multi-agent-system-for-solving-complex-tasks/

页面图：`slides/p043.png`（本地）｜飞书图文版 P043

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P044 — Agents: Key Components · LLM Core

> 讲义文字（节选）：Agents: Key Components 44 LLM Core Planning & Reasoning Memory Tools Retrieval, Calculator, Code, Search, Read/Write Memory… Agent actions: tool call, interaction, response to users Environment  (external world) Desktop OS, Web browser, Mobile apps, Games, Databases, etc act observe

页面图：`slides/p044.png`（本地）｜飞书图文版 P044

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P045 — The Need for Memory

> 讲义文字（节选）：The Need for Memory  Context window cannot possibly hold all the event streams Even if possible, might be hard to attend to relevant events, or digest over them 45 Generative agents  (Park et al., 2025)

页面图：`slides/p045.png`（本地）｜飞书图文版 P045

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P046 — Different Types of Memory

> 讲义文字（节选）：Different Types of Memory Note: we only categorize based on memory content, which is inspired by human long-term memory systems  Type by content Definition Examples Episodic memory Stores experience Generative agents  [Park et al., 2023] Semantic memory Stores knowledge Procedural  memory Stores ski

页面图：`slides/p046.png`（本地）｜飞书图文版 P046

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P047 — Episodic Memory

> 讲义文字（节选）：Episodic Memory • Write: append-only event streams • Read: retrieval based on heuristic scores 47

页面图：`slides/p047.png`（本地）｜飞书图文版 P047

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P048 — Semantic Memory

> 讲义文字（节选）：Semantic Memory • Write: LLM reasoning over events • Read: retrieval 48

页面图：`slides/p048.png`（本地）｜飞书图文版 P048

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P049 — Procedural Memory [Wang et al., 2023]

> 讲义文字（节选）：Procedural Memory [Wang et al., 2023] • Write: Code-based skills • Read: Embedding retrieval 49

页面图：`slides/p049.png`（本地）｜飞书图文版 P049

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P050 — Agents: Key Components · LLM Core

> 讲义文字（节选）：Agents: Key Components 50 LLM Core Planning & Reasoning Memory Tools Retrieval, Calculator, Code, Search, Read/Write Memory… Agent actions: tool call, interaction, response to users Environment  (external world) Desktop OS, Web browser, Mobile apps, Games, Databases, etc act observe

页面图：`slides/p050.png`（本地）｜飞书图文版 P050

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P051 — Toolformer: LLMs can teach themselves to use tools

> 讲义文字（节选）：Toolformer: LLMs can teach themselves to use tools • Toolformer trains LMs to  decide which APIs to call,  when to call them, what  arguments to pass, and how to  best incorporate the results. • Tools: calculator, Q&A system,  search engine, translation  system, calendar. 51

页面图：`slides/p051.png`（本地）｜飞书图文版 P051

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P052 — Gorilla: LLMs connected with massive APIs (Patil et al., 2023)

> 讲义文字（节选）：Gorilla: LLMs connected with massive APIs (Patil et al., 2023) 52

页面图：`slides/p052.png`（本地）｜飞书图文版 P052

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P053 — Putting It All Together: Skeleton of an Agent

> 讲义文字（节选）：Putting It All Together: Skeleton of an Agent 53 LLM Core Planning & Reasoning Memory Tools Retrieval, Calculator, Code, Search, Read/Write Memory… Agent actions: tool call, interaction, response to users Environment  (external world) Desktop OS, Web browser, Mobile apps, Games, Databases, etc act o

页面图：`slides/p053.png`（本地）｜飞书图文版 P053

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P054 — Lecture Overview · Course logistics (10 mins)

> 讲义文字（节选）：Lecture Overview ●Course logistics (10 mins) ●History of agents (15 mins) ●Agent architectures (20 mins) ●Compound AI systems: RAG, tool use, MCP (10 mins) ●Key challenges: training, eval, safety (15 mins)

页面图：`slides/p054.png`（本地）｜飞书图文版 P054

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P055 — Agents: Three Layers

> 讲义文字（节选）：Agents: Three Layers Despite many components, agent engineering can be divided into: The system (architecture design etc.) The data (training examples, demonstrations, context) The evals ( + the metric)

页面图：`slides/p055.png`（本地）｜飞书图文版 P055

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P056 — Workflows vs. Agents: Who Decides the Steps?

> 讲义文字（节选）：Workflows vs. Agents: Who Decides the Steps? Both are compound AI systems: an LLM plus other components • Workflow: code fixes the steps (e.g., Agentless, AlphaCode 2) • Agent: the LLM decides the steps (e.g., SWE-agent) Zaharia et al., The Shift from Models to Compound AI Systems, BAIR, 2024 (https

页面图：`slides/p056.png`（本地）｜飞书图文版 P056

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P057 — Retrieval Augmented Generation (RAG)

> 讲义文字（节选）：Retrieval Augmented Generation (RAG) 57 1. RETRIEVE Search your  documents for  relevant info 2. AUGMENT Add context to the  user's question 3. GENERATE LLM answers using  retrieved facts RAG connects LLMs to external knowledge sources in real-time

页面图：`slides/p057.png`（本地）｜飞书图文版 P057

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P058 — Tool Use: Anatomy of a Call

> 讲义文字（节选）：Tool Use: Anatomy of a Call 58 Select which tool, from  the schemas in  context → Arguments typed fields,  filled from the  task → Validate schema check,  constrained  decoding → Execute sandboxed;  result returns to  context Example: “What does test.py contain?” read_file Chosen from the  tools in 

页面图：`slides/p058.png`（本地）｜飞书图文版 P058

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P059 — Model Context Protocol (MCP)

> 讲义文字（节选）：Model Context Protocol (MCP) 59 https://modelcontextprotocol.io/docs/2026-07-28/learn/architecture

页面图：`slides/p059.png`（本地）｜飞书图文版 P059

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P060 — Lecture Overview · Course logistics (10 mins)

> 讲义文字（节选）：Lecture Overview ●Course logistics (10 mins) ●History of agents (15 mins) ●Agent architectures (20 mins) ●Compound AI systems: RAG, tool use, MCP (10 mins) ●Key challenges: training, eval, safety (15 mins)

页面图：`slides/p060.png`（本地）｜飞书图文版 P060

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P061 — Key Challenges in Building Agents

> 讲义文字（节选）：Key Challenges in Building Agents Reliability Errors compound in agent setup Training Sparse reward, long horizon, expensive rollouts Long-horizon Context grows and drifts  Safety Task success ≠ safe behavior Evaluation What and how to evaluate

页面图：`slides/p061.png`（本地）｜飞书图文版 P061

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P062 — Reliability vs Evaluation

> 讲义文字（节选）：Reliability vs Evaluation 01 Consistency across runs Do agents produce the  same outcome when given  the same task twice?  02 Robustness to perturbations How do agents respond to  small, realistic shifts in  prompts, tools, etc?  03 Predictable failure modes When agents fail, do they  fail in legibl

页面图：`slides/p062.png`（本地）｜飞书图文版 P062

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P063 — The Capability-Reliability Gap

> 讲义文字（节选）：The Capability-Reliability Gap HAL Reliability Dashboard (https://hal.cs.princeton.edu/reliability/)

页面图：`slides/p063.png`（本地）｜飞书图文版 P063

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P064 — Task Completion ≠ Safety Compliance

> 讲义文字（节选）：Task Completion ≠ Safety Compliance 64 HarnessAudit Bench (https://harnessaudit.github.io/)

页面图：`slides/p064.png`（本地）｜飞书图文版 P064

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P065 — Lack of Collaboration Awareness and Agency

> 讲义文字（节选）：Lack of Collaboration Awareness and Agency 65 https://www.platformer.news/openai-operator-ai-agent-hands-on/

页面图：`slides/p065.png`（本地）｜飞书图文版 P065

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P066 — Pop-ups for agents lead to 87% attack success rate

> 讲义文字（节选）：Pop-ups for agents lead to 87% attack success rate  (i.e., AI agents get distracted and can’t finish the original task)  66 Adversarial Attacks  Zhang, Yanzhe, Tao Yu, and Diyi Yang. "Attacking Vision-Language Computer Agents via Pop-ups." arXiv preprint arXiv:2411.02391 (2024).

页面图：`slides/p066.png`（本地）｜飞书图文版 P066

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P067 — Privacy and Security Concerns

> 讲义文字（节选）：Privacy and Security Concerns 67 Shao, Yijia, Tianshi Li, Weiyan Shi, Yanchen Liu, and Diyi Yang. "PrivacyLens: Evaluating Privacy Norm Awareness of Language Models in Action.” NeurIPS D&B 2024

页面图：`slides/p067.png`（本地）｜飞书图文版 P067

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P068 — Misalignment and Sycophancy

> 讲义文字（节选）：Misalignment and Sycophancy 68 https://www.anthropic.com/research/reward-tampering Misalignment and Sycophancy

页面图：`slides/p068.png`（本地）｜飞书图文版 P068

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P069 — Multi-agent Collusion

> 讲义文字（节选）：Multi-agent Collusion 69 https://metr.org/blog/2026-08-26-openai-hugging-face-incident-investigation/#core-takeaways-about-this-incident

页面图：`slides/p069.png`（本地）｜飞书图文版 P069

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P070 — Multi-agent Collusion

> 讲义文字（节选）：Multi-agent Collusion 70

页面图：`slides/p070.png`（本地）｜飞书图文版 P070

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P071 — Lecture Summary

> 讲义文字（节选）：Lecture Summary ✅Course logistics ✅History of agents ✅Agent architectures LLM core, planning & reasoning, memory, tools, environment ✅Compound AI systems: RAG, tool use, MCP ✅Key challenges Reliability, training, long-horizon, safety, evaluation

页面图：`slides/p071.png`（本地）｜飞书图文版 P071

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。
