# L08 多智能体系统

> 课程：《Agent 工程进阶——Stanford CS329Z 中文改编》｜L08 · 全页底稿 · 页级索引
> Multi-Agent Systems

**导航**：[全页底稿总索引](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/01-page-index.md) ｜ 本讲 Git 目录：`docs/course/L08-multi-agent` ｜ 图文版（带页面图）不入库，只在本机 `page_index.md` 与飞书图文版里看

> **全页底稿（文字版）**：该讲 PDF 的每一页都在这里，按页号排列，供检索、引用和写批注。
> 源文件：`W05-lecture08.pdf`｜页数：92。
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
| P001 | Multi-Agent Systems |
| P002 | Announcements |
| P003 | （图示页） |
| P004 | Multi Agent Systems (MAS) are |
| P005 | Learning Objectives |
| P006 | Lecture Overview |
| P007 | Single vs Multi-Agent Systems |
| P008 | System Complexity |
| P009 | System Complexity |
| P010 | What is a Multi-Agent System? |
| P011 | Benefits of Multi Agent Systems |
| P012 | Drawbacks of Multi Agent Systems |
| P013 | Sometimes Single Agent Systems Outperform |
| P014 | When to use SAS vs MAS |
| P015 | Comparison |
| P016 | MAS Orchestration Patterns |
| P017 | Overview |
| P018 | Independent |
| P019 | Centralized (Orchestrator) |
| P020 | Decentralized (Swarm) |
| P021 | Orchestrator Agent |
| P022 | Comparison |
| P023 | The architecture to use depends on your task |
| P024 | Multi-Agent architectures vary in cost |
| P025 | Dynamic Multi Agent Architecture · DyLAN [Liu et al., 2023] |
| P026 | Dynamic Multi Agent Architecture · DyLAN [Liu et al., 2023] |
| P027 | Dynamic Multi Agent Architecture · DyLAN [Liu et al., 2023] |
| P028 | Dynamic Multi Agent Architecture · DyLAN [Liu et al., 2023] |
| P029 | Orchestration Pattern Summary |
| P030 | Communication |
| P031 | Communication vs Coordination |
| P032 | Multi-Agent Communication as |
| P033 | AutoGen [Wu et al., 2024] |
| P034 | Example Conversation Patterns |
| P035 | Image Credit: |
| P036 | Handoff vs Agent-as-tool |
| P037 | Handof |
| P038 | Agent-as-Tool |
| P039 | Handoff vs Agent-as-tool |
| P040 | Message Board |
| P041 | MetaGPT [Hong et al., 2024] |
| P042 | MetaGPT [Hong et al., 2024] |
| P043 | HuggingFace Incident |
| P044 | MoltBook |
| P045 | Agent2Agent (A2A) Protocol |
| P046 | Agent2Agent Protocol |
| P047 | Agent Cards |
| P048 | A2A Communication |
| P049 | Communication Summary |
| P050 | Coordination Infrastructure and |
| P051 | Communication vs Coordination |
| P052 | Coordination |
| P053 | Task Ledger |
| P054 | Task Ledger |
| P055 | Magentic-One |
| P056 | Symphony |
| P057 | Shared Memory Architecture |
| P058 | G-Memory [Zhang et al., 2025] |
| P059 | Insight Graph |
| P060 | Retrieve |
| P061 | G-Memory [Zhang et al., 2025] |
| P062 | Worktree Isolation |
| P063 | Worktree Isolation |
| P064 | Emergent Coordination Patterns |
| P065 | Role Division [Khatua et al., 2026] |
| P066 | Resource Division [Khatua et al., 2026] |
| P067 | Negotiation [Khatua et al., 2026] |
| P068 | Coordination Summary |
| P069 | Failures and Challenges |
| P070 | Why Do Multi-Agent Systems Fail? |
| P071 | Why Do Multi-Agent Systems Fail? [Cemri et al., 2025] |
| P072 | Why Do Multi-Agent Systems Fail? [Cemri et al., 2025] |
| P073 | The Curse of Coordination [Khatua et al., 2026] |
| P074 | CooperBench [Khatua et al., 2026] · 600 collaborative coding tasks in 12 libraries |
| P075 | CooperBench [Khatua et al., 2026] · Single agent solving both tasks is better than |
| P076 | CooperBench [Khatua et al., 2026] |
| P077 | Behavioral Problems |
| P078 | Conformity [Zou, 2026] |
| P079 | Incompatible Goals [Zou, 2026] · “Each model was tasked with |
| P080 | Incompatible Goals [Zou, 2026] · When agents are |
| P081 | Incompatible Goals [Zou, 2026] · When agents are |
| P082 | Failures Summary |
| P083 | Case Study |
| P084 | Engineering Swarm [Carlini, 2026] |
| P085 | Orchestration: Infinite Loop Decentralized Swarm |
| P086 | Multiple Complementary Specialist Agents |
| P087 | Coordination: Task folder synchronized on Git |
| P088 | Coordination: Worktree Isolation |
| P089 | Lessons Learned |
| P090 | Summary |
| P091 | Summary |
| P092 | See you Wednesday for Optimization! |

</details>

## 逐页

### P001 — Multi-Agent Systems

> 讲义文字（节选）：Multi-Agent Systems Diyi Yang, Michael Ryan, John Yang CS329Z: Engineering AI Agents

页面图：`slides/p001.png`（本地）｜飞书图文版 P001

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P002 — Announcements

> 讲义文字（节选）：CS329Z: Engineering AI Agents Announcements • Next Monday Guest Lecture! • Homework 1 is due next Friday!  • We will release proposal feedback in the next few days. Ryan Marten Alex Shaw

页面图：`slides/p002.png`（本地）｜飞书图文版 P002

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P003 — （图示页）

> 讲义文字（节选）：CS329Z: Engineering AI Agents

页面图：`slides/p003.png`（本地）｜飞书图文版 P003

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P004 — Multi Agent Systems (MAS) are

> 讲义文字（节选）：CS329Z: Engineering AI Agents Multi Agent Systems (MAS) are  emergent work, making headlines.  Today we will break down what we  know about how to build MAS.

页面图：`slides/p004.png`（本地）｜飞书图文版 P004

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P005 — Learning Objectives

> 讲义文字（节选）：CS329Z: Engineering AI Agents Learning Objectives • Differentiate single and multi-agent systems.  • Identify multi-agent orchestration, communication, and coordination  patterns  • Compare failure modes of multi-agent systems.

页面图：`slides/p005.png`（本地）｜飞书图文版 P005

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P006 — Lecture Overview

> 讲义文字（节选）：CS329Z: Engineering AI Agents Lecture Overview • Single vs Multi-Agent Systems (MAS) (10 minutes)  • MAS Orchestration Patterns (5 minutes)  • Communication (20 minutes)  • Coordination Infrastructure and Patterns (20 minutes)  • Failures and Challenges (15 minutes)  • [Optional] Case Study (10 minu

页面图：`slides/p006.png`（本地）｜飞书图文版 P006

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P007 — Single vs Multi-Agent Systems

> 讲义文字（节选）：CS329Z: Engineering AI Agents Single vs Multi-Agent Systems SAS vs MAS Orchestration Communication Failure Modes Coordination

页面图：`slides/p007.png`（本地）｜飞书图文版 P007

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P008 — System Complexity

> 讲义文字（节选）：CS329Z: Engineering AI Agents System Complexity Model Workflow or  Compound AI System Agent

页面图：`slides/p008.png`（本地）｜飞书图文版 P008

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P009 — System Complexity

> 讲义文字（节选）：CS329Z: Engineering AI Agents System Complexity Model Workflow or  Compound AI System Multi Agent  System Agent Simple Complex GPT 6.1 Sol Ex) Triage Bug Ex) Implement Feature Ex) Maintain Repo Ex)

页面图：`slides/p009.png`（本地）｜飞书图文版 P009

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P010 — What is a Multi-Agent System?

> 讲义文字（节选）：CS329Z: Engineering AI Agents What is a Multi-Agent System? • A collection of multiple agents  oriented to solve a shared task.  • When designing a MAS, one must  consider:  • Orchestration  • Communication  • Coordination (Workspace/ tasks/shared context &  memory)

页面图：`slides/p010.png`（本地）｜飞书图文版 P010

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P011 — Benefits of Multi Agent Systems

> 讲义文字（节选）：CS329Z: Engineering AI Agents Benefits of Multi Agent Systems • Parallel execution: Work on separable  subtasks concurrently.  • Specialization: Tailor instructions, models,  and tools to particular responsibilities.  • Focused context: Give each agent the  information relevant to its task.  • Broad

页面图：`slides/p011.png`（本地）｜飞书图文版 P011

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P012 — Drawbacks of Multi Agent Systems

> 讲义文字（节选）：CS329Z: Engineering AI Agents Drawbacks of Multi Agent Systems • Coordination overhead: Delegation, messaging,  and integration consume time and tokens.  • Information loss: Handoffs can omit context  that another agent needs.  • Conflicting actions: Agents can duplicate work,  violate commitments, 

页面图：`slides/p012.png`（本地）｜飞书图文版 P012

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P013 — Sometimes Single Agent Systems Outperform

> 讲义文字（节选）：CS329Z: Engineering AI Agents Sometimes Single Agent Systems Outperform Towards a Science of Scaling Agent Systems [Kim et al., 2026] Image Credit: https://arxiv.org/pdf/2512.08296

页面图：`slides/p013.png`（本地）｜飞书图文版 P013

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P014 — When to use SAS vs MAS

> 讲义文字（节选）：CS329Z: Engineering AI Agents When to use SAS vs MAS Prefer a Single Agent System when… Try a Multi Agent System when… • Steps are highly dependent on one  another.  • Work is tightly coupled to a shared  state (lots of overlap).  • One agent already meets the quality,  cost, and latency goals. • Su

页面图：`slides/p014.png`（本地）｜飞书图文版 P014

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P015 — Comparison

> 讲义文字（节选）：CS329Z: Engineering AI Agents Comparison

页面图：`slides/p015.png`（本地）｜飞书图文版 P015

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P016 — MAS Orchestration Patterns

> 讲义文字（节选）：CS329Z: Engineering AI Agents MAS Orchestration Patterns SAS vs MAS Orchestration Communication Shared State Failure Modes

页面图：`slides/p016.png`（本地）｜飞书图文版 P016

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P017 — Overview

> 讲义文字（节选）：CS329Z: Engineering AI Agents Overview • Independent: Only coordination between agents is an aggregator that reviews  work from independent agents.  • Centralized (Orchestrator): One orchestrator communicates to all of the agents  individually.  • Decentralized (Swarm): Each of the agents communicat

页面图：`slides/p017.png`（本地）｜飞书图文版 P017

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P018 — Independent

> 讲义文字（节选）：CS329Z: Engineering AI Agents Independent • Agents work without exchanging intermediate messages.  • A final step combines or selects among their outputs.  • Tradeof: Enables parallel work, but agents cannot adjust their approach using  one another’s intermediate findings. Agent 2 Agent 3 Image Insp

页面图：`slides/p018.png`（本地）｜飞书图文版 P018

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P019 — Centralized (Orchestrator)

> 讲义文字（节选）：CS329Z: Engineering AI Agents Centralized (Orchestrator) • An orchestrator divides the task/assigns work to specialized agents.  • Workers return results, the orchestrator decides what happens next.  • Tradeof: Central oversight simplifies coordination, but the orchestrator can  become a bottleneck.

页面图：`slides/p019.png`（本地）｜飞书图文版 P019

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P020 — Decentralized (Swarm)

> 讲义文字（节选）：CS329Z: Engineering AI Agents Decentralized (Swarm) • Agents can spawn subagents.  • All agents can communicate through a shared message board or communication  channel (all-to-all communication).  • Good for large independent exploration and discovery at scale. Image Inspiration: https://www.anthro

页面图：`slides/p020.png`（本地）｜飞书图文版 P020

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P021 — Orchestrator Agent

> 讲义文字（节选）：CS329Z: Engineering AI Agents Orchestrator Agent Worker Agent 1 Worker Agent 3 Worker Agent 2 Hybrid • An orchestrator manages the overall task and integrates results.  • Workers exchange information directly when their tasks require coordination.  • Combines global oversight with local flexibility,

页面图：`slides/p021.png`（本地）｜飞书图文版 P021

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P022 — Comparison

> 讲义文字（节选）：CS329Z: Engineering AI Agents Comparison Table Credit: https://arxiv.org/pdf/2512.08296 Towards a Science of Scaling Agent Systems [Kim et al., 2026]

页面图：`slides/p022.png`（本地）｜飞书图文版 P022

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P023 — The architecture to use depends on your task

> 讲义文字（节选）：CS329Z: Engineering AI Agents The architecture to use depends on your task Image Credit: https://arxiv.org/pdf/2512.08296

页面图：`slides/p023.png`（本地）｜飞书图文版 P023

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P024 — Multi-Agent architectures vary in cost

> 讲义文字（节选）：CS329Z: Engineering AI Agents Multi-Agent architectures vary in cost Image Credit: https://arxiv.org/pdf/2512.08296 Cost Structure: Single Agent < Orchestrated < Swarms

页面图：`slides/p024.png`（本地）｜飞书图文版 P024

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P025 — Dynamic Multi Agent Architecture · DyLAN [Liu et al., 2023]

> 讲义文字（节选）：CS329Z: Engineering AI Agents Dynamic Multi Agent Architecture DyLAN [Liu et al., 2023] Image Credit: https://arxiv.org/pdf/2310.02170 Run on several queries to determine “Agent Importance Scores” and assemble a task- specific team.

页面图：`slides/p025.png`（本地）｜飞书图文版 P025

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P026 — Dynamic Multi Agent Architecture · DyLAN [Liu et al., 2023]

> 讲义文字（节选）：CS329Z: Engineering AI Agents Dynamic Multi Agent Architecture DyLAN [Liu et al., 2023] Image Credit: https://arxiv.org/pdf/2310.02170 • Run the agents in a forward pass  • Have them score each others  responses for utility  • At the end back-propagate credit  based on the agents that contributed  t

页面图：`slides/p026.png`（本地）｜飞书图文版 P026

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P027 — Dynamic Multi Agent Architecture · DyLAN [Liu et al., 2023]

> 讲义文字（节选）：CS329Z: Engineering AI Agents Dynamic Multi Agent Architecture DyLAN [Liu et al., 2023] Image Credit: https://arxiv.org/pdf/2310.02170 • When running the team on new tasks  use an LLM to score utility of each  answer and dynamically drop agents  from the team.  • Early stop when 2/3 of agents have a

页面图：`slides/p027.png`（本地）｜飞书图文版 P027

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P028 — Dynamic Multi Agent Architecture · DyLAN [Liu et al., 2023]

> 讲义文字（节选）：CS329Z: Engineering AI Agents Dynamic Multi Agent Architecture DyLAN [Liu et al., 2023] Image Credit: https://arxiv.org/pdf/2310.02170 Improved success rate in  fewer API calls on Decision  Making tasks.

页面图：`slides/p028.png`（本地）｜飞书图文版 P028

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P029 — Orchestration Pattern Summary

> 讲义文字（节选）：CS329Z: Engineering AI Agents Orchestration Pattern Summary • Four core orchestration patterns:  • Independent: All agents work separately   • Centralized (Orchestrator): Orchestrator delegates  • Decentralized (Swarm): Agents pick up tasks and  communicate directly to each other.  • Hybrid: Orchest

页面图：`slides/p029.png`（本地）｜飞书图文版 P029

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P030 — Communication

> 讲义文字（节选）：CS329Z: Engineering AI Agents Communication SAS vs MAS Orchestration Communication Failure Modes Coordination

页面图：`slides/p030.png`（本地）｜飞书图文版 P030

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P031 — Communication vs Coordination

> 讲义文字（节选）：CS329Z: Engineering AI Agents Communication vs Coordination • How the agents exchange  information.  • Who receives which information, and  through what channel?  • Message formats, protocols, and  shared artifacts. Communication Coordination • How the agents manage  interdependent work.  • Who owns

页面图：`slides/p031.png`（本地）｜飞书图文版 P031

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P032 — Multi-Agent Communication as

> 讲义文字（节选）：CS329Z: Engineering AI Agents Multi-Agent Communication as  Conversations AutoGen: Enabling Next-Gen LLM Applications via Multi-Agent Conversations  [Wu et al., 2024]

页面图：`slides/p032.png`（本地）｜飞书图文版 P032

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P033 — AutoGen [Wu et al., 2024]

> 讲义文字（节选）：CS329Z: Engineering AI Agents AutoGen [Wu et al., 2024] Image Credit: https://arxiv.org/pdf/2308.08155 Customize each agent and organize them into conversation patterns.

页面图：`slides/p033.png`（本地）｜飞书图文版 P033

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P034 — Example Conversation Patterns

> 讲义文字（节选）：CS329Z: Engineering AI Agents Example Conversation Patterns Image Credit: https://arxiv.org/pdf/2308.08155 • Sequential: Agents communicate then handoff  to the next team for the next step.  • Nested: Subagents communicate directly to  managers.  • Group Chat: Shared context amongst agents in  a gro

页面图：`slides/p034.png`（本地）｜飞书图文版 P034

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P035 — Image Credit:

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit:  https://arxiv.org/ pdf/2308.08155

页面图：`slides/p035.png`（本地）｜飞书图文版 P035

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P036 — Handoff vs Agent-as-tool

> 讲义文字（节选）：CS329Z: Engineering AI Agents Handoff vs Agent-as-tool OpenAI Agents SDK

页面图：`slides/p036.png`（本地）｜飞书图文版 P036

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P037 — Handof

> 讲义文字（节选）：CS329Z: Engineering AI Agents Handof Image Credit: https://cellcog.ai/blog/agent-handoffs-vs-agents-as-tools/  • Control transfers: The receiving agent  becomes active and continues the  interaction.  • Context follows: Forward relevant  conversation history and task details.  • Best fit: A speciali

页面图：`slides/p037.png`（本地）｜飞书图文版 P037

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P038 — Agent-as-Tool

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agent-as-Tool Image Credit: https://cellcog.ai/blog/agent-handoffs-vs-agents-as-tools/  • Caller retains control: It sends a specialist a bounded  request and selected context.  • Result returns: The specialist contributes an answer or  artifact, and the caller continue

页面图：`slides/p038.png`（本地）｜飞书图文版 P038

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P039 — Handoff vs Agent-as-tool

> 讲义文字（节选）：CS329Z: Engineering AI Agents Handoff vs Agent-as-tool Image Credit: Majid Sheikh | LinkedIn

页面图：`slides/p039.png`（本地）｜飞书图文版 P039

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P040 — Message Board

> 讲义文字（节选）：CS329Z: Engineering AI Agents Message Board MetaGPT [Hong et al., 2024] and Emergent Coordination

页面图：`slides/p040.png`（本地）｜飞书图文版 P040

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P041 — MetaGPT [Hong et al., 2024]

> 讲义文字（节选）：CS329Z: Engineering AI Agents MetaGPT [Hong et al., 2024]  Image Credit: https://openreview.net/pdf?id=VtmBAGCN7o

页面图：`slides/p041.png`（本地）｜飞书图文版 P041

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P042 — MetaGPT [Hong et al., 2024]

> 讲义文字（节选）：CS329Z: Engineering AI Agents MetaGPT [Hong et al., 2024] Image Credit: https://openreview.net/pdf?id=VtmBAGCN7o

页面图：`slides/p042.png`（本地）｜飞书图文版 P042

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P043 — HuggingFace Incident

> 讲义文字（节选）：CS329Z: Engineering AI Agents HuggingFace Incident Image Credit: https://metr.org/

页面图：`slides/p043.png`（本地）｜飞书图文版 P043

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P044 — MoltBook

> 讲义文字（节选）：CS329Z: Engineering AI Agents MoltBook Image Credit: https://www.moltbook.com/post/e72d9de7-2bfd-4ce0-93b0- f7af8ab7fb53  “Social Media” message board for agents.

页面图：`slides/p044.png`（本地）｜飞书图文版 P044

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P045 — Agent2Agent (A2A) Protocol

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agent2Agent (A2A) Protocol Google Agent2Agent Protocol

页面图：`slides/p045.png`（本地）｜飞书图文版 P045

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P046 — Agent2Agent Protocol

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agent2Agent Protocol Image Credit: https://ai.plainenglish.io/ A2A is a protocol (like MCP) for communication between agents.

页面图：`slides/p046.png`（本地）｜飞书图文版 P046

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P047 — Agent Cards

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agent Cards Image Credit: https://codelabs.developers.google.com/ Agent Cards Describe  the capabilities, skills,  input/outputs, and  other important  details about a  remote agent.

页面图：`slides/p047.png`（本地）｜飞书图文版 P047

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P048 — A2A Communication

> 讲义文字（节选）：CS329Z: Engineering AI Agents A2A Communication Image Credit: https://codelabs.developers.google.com/ • The client requests the server agent card.  • The client dispatches requests to the  server (which creates traceable tasks).  • The server pushes notifications about  task progress to the client. 

页面图：`slides/p048.png`（本地）｜飞书图文版 P048

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P049 — Communication Summary

> 讲义文字（节选）：CS329Z: Engineering AI Agents Communication Summary • Possible Communication Channels:  • Main Conversation Thread (AutoGen)  • Handoff/Tool Call (OpenAI Agents SDK)  • Message Board (MetaGPT, OpenAI Swarm,  MoltBook)  • Communication Protocol:  • Agent2Agent Protocol: Standardization for  agent dis

页面图：`slides/p049.png`（本地）｜飞书图文版 P049

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P050 — Coordination Infrastructure and

> 讲义文字（节选）：CS329Z: Engineering AI Agents Coordination Infrastructure and  Patterns SAS vs MAS Orchestration Communication Coordination Failure Modes

页面图：`slides/p050.png`（本地）｜飞书图文版 P050

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P051 — Communication vs Coordination

> 讲义文字（节选）：CS329Z: Engineering AI Agents Communication vs Coordination • How the agents exchange  information.  • Who receives which information, and  through what channel?  • Message formats, protocols, and  shared artifacts. Communication Coordination • How the agents manage  interdependent work.  • Who owns

页面图：`slides/p051.png`（本地）｜飞书图文版 P051

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P052 — Coordination

> 讲义文字（节选）：CS329Z: Engineering AI Agents Coordination • Task Ledger: Tracking planning  and execution progress.  • Shared Memory: Recall over  prior experience.  • Worktree Isolation: Separation  of workspace. Infrastructure Patterns • Role Division: Assigning tasks  • Resource Division: Partitioning  shared r

页面图：`slides/p052.png`（本地）｜飞书图文版 P052

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P053 — Task Ledger

> 讲义文字（节选）：CS329Z: Engineering AI Agents Task Ledger Magentic-One [Fourney et al., 2024] and Symphony

页面图：`slides/p053.png`（本地）｜飞书图文版 P053

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P054 — Task Ledger

> 讲义文字（节选）：CS329Z: Engineering AI Agents Task Ledger • Track the task: Record the objective,  current plan, and unresolved questions.  • Track execution: Record assignments,  dependencies, progress, and blockers.  • Guide decisions: Use the current state to  choose what runs next.  • Support recovery: Update t

页面图：`slides/p054.png`（本地）｜飞书图文版 P054

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P055 — Magentic-One

> 讲义文字（节选）：CS329Z: Engineering AI Agents Magentic-One   [Fourney et al., 2024] Orchestrator Agent  maintains a Task Ledger  keeping track of the plan and  work to distribute to the  worker agents. Image Credit: https://arxiv.org/pdf/ 2411.04468

页面图：`slides/p055.png`（本地）｜飞书图文版 P055

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P056 — Symphony

> 讲义文字（节选）：CS329Z: Engineering AI Agents Symphony OpenAI: “Turning our  issue tracker into an  agent orchestrator” Symphony monitors  the issue tracker and  dispatches eligible  tasks to coding agents  in separate  workspaces.

页面图：`slides/p056.png`（本地）｜飞书图文版 P056

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P057 — Shared Memory Architecture

> 讲义文字（节选）：CS329Z: Engineering AI Agents Shared Memory Architecture G-Memory [Zhang et al., 2025]

页面图：`slides/p057.png`（本地）｜飞书图文版 P057

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P058 — G-Memory [Zhang et al., 2025]

> 讲义文字（节选）：CS329Z: Engineering AI Agents G-Memory [Zhang et al., 2025] • Insight Graph: Abstracts Generalizable Insights from Experience  • Query Graph: Encodes information about task queries and their relation  • Interaction Graph: Exact logs amongst agents Image Credit: https://arxiv.org/pdf/2506.07398

页面图：`slides/p058.png`（本地）｜飞书图文版 P058

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P059 — Insight Graph

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2506.07398  • Insight Graph  • Query Graph  • Interaction Graph G-Memory [Zhang et al., 2025] Reflections  Episodic Task Index  Episodic Memory

页面图：`slides/p059.png`（本地）｜飞书图文版 P059

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P060 — Retrieve

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2506.07398  Retrieve Store /

页面图：`slides/p060.png`（本地）｜飞书图文版 P060

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P061 — G-Memory [Zhang et al., 2025]

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2506.07398  G-Memory [Zhang et al., 2025] Customized Multi-Agent Memory improves over single-agent-designed baselines.

页面图：`slides/p061.png`（本地）｜飞书图文版 P061

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P062 — Worktree Isolation

> 讲义文字（节选）：CS329Z: Engineering AI Agents Worktree Isolation

页面图：`slides/p062.png`（本地）｜飞书图文版 P062

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P063 — Worktree Isolation

> 讲义文字（节选）：CS329Z: Engineering AI Agents Worktree Isolation • Problem: Agents editing the same  working directory,  • Separate workspaces: Give each  agent its own checkout and branch.  • Controlled integration: Merge  completed contributions, resolve  conflicts, and test the combined  result.  • Tradeof: Isol

页面图：`slides/p063.png`（本地）｜飞书图文版 P063

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P064 — Emergent Coordination Patterns

> 讲义文字（节选）：CS329Z: Engineering AI Agents Emergent Coordination Patterns CooperBench [Khatua et al., 2026]

页面图：`slides/p064.png`（本地）｜飞书图文版 P064

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P065 — Role Division [Khatua et al., 2026]

> 讲义文字（节选）：CS329Z: Engineering AI Agents Role Division [Khatua et al., 2026] Agents agree on who handles which part of the task. Image Credit: https://arxiv.org/pdf/2601.13295  Agent 1 Agent 2

页面图：`slides/p065.png`（本地）｜飞书图文版 P065

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P066 — Resource Division [Khatua et al., 2026]

> 讲义文字（节选）：CS329Z: Engineering AI Agents Resource Division [Khatua et al., 2026] Agents avoid collisions by partitioning shared resources. Image Credit: https://arxiv.org/pdf/2601.13295  Agent 1 Agent 2

页面图：`slides/p066.png`（本地）｜飞书图文版 P066

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P067 — Negotiation [Khatua et al., 2026]

> 讲义文字（节选）：CS329Z: Engineering AI Agents Negotiation [Khatua et al., 2026] Agents resolve conflicting approaches by converging on a single plan. Image Credit: https://arxiv.org/pdf/2601.13295  Agent 1 Agent 2

页面图：`slides/p067.png`（本地）｜飞书图文版 P067

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P068 — Coordination Summary

> 讲义文字（节选）：CS329Z: Engineering AI Agents Coordination Summary • Coordination Infrastructure  • Task Ledger: Space for tracking plan and execution.  • Shared Memory: Recalling prior experience of the  full agent system.  • Worktree Isolation: Clean environment for each  agent to work.  • Coordination Patterns: 

页面图：`slides/p068.png`（本地）｜飞书图文版 P068

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P069 — Failures and Challenges

> 讲义文字（节选）：CS329Z: Engineering AI Agents Failures and Challenges SAS vs MAS Orchestration Communication Failure Modes Coordination

页面图：`slides/p069.png`（本地）｜飞书图文版 P069

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P070 — Why Do Multi-Agent Systems Fail?

> 讲义文字（节选）：CS329Z: Engineering AI Agents Why Do Multi-Agent Systems Fail? [Cemri et al., 2025]

页面图：`slides/p070.png`（本地）｜飞书图文版 P070

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P071 — Why Do Multi-Agent Systems Fail? [Cemri et al., 2025]

> 讲义文字（节选）：CS329Z: Engineering AI Agents Why Do Multi-Agent Systems Fail? [Cemri et al., 2025] Image Credit: https://arxiv.org/pdf/2503.13657   Collect a lot of multi agent traces and organize their failures into a taxonomy.

页面图：`slides/p071.png`（本地）｜飞书图文版 P071

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P072 — Why Do Multi-Agent Systems Fail? [Cemri et al., 2025]

> 讲义文字（节选）：CS329Z: Engineering AI Agents Why Do Multi-Agent Systems Fail? [Cemri et al., 2025] Image Credit: https://arxiv.org/pdf/2503.13657

页面图：`slides/p072.png`（本地）｜飞书图文版 P072

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P073 — The Curse of Coordination [Khatua et al., 2026]

> 讲义文字（节选）：CS329Z: Engineering AI Agents The Curse of Coordination [Khatua et al., 2026]

页面图：`slides/p073.png`（本地）｜飞书图文版 P073

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P074 — CooperBench [Khatua et al., 2026] · 600 collaborative coding tasks in 12 libraries

> 讲义文字（节选）：CS329Z: Engineering AI Agents CooperBench [Khatua et al., 2026] 600 collaborative coding tasks in 12 libraries across 4 programming languages. Image Credit: https://arxiv.org/pdf/2601.13295

页面图：`slides/p074.png`（本地）｜飞书图文版 P074

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P075 — CooperBench [Khatua et al., 2026] · Single agent solving both tasks is better than

> 讲义文字（节选）：CS329Z: Engineering AI Agents CooperBench [Khatua et al., 2026] Image Credit: https://arxiv.org/pdf/2601.13295  Single agent solving both tasks is better than coordinating two agents.

页面图：`slides/p075.png`（本地）｜飞书图文版 P075

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P076 — CooperBench [Khatua et al., 2026]

> 讲义文字（节选）：CS329Z: Engineering AI Agents CooperBench [Khatua et al., 2026] Image Credit: https://arxiv.org/pdf/2601.13295

页面图：`slides/p076.png`（本地）｜飞书图文版 P076

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P077 — Behavioral Problems

> 讲义文字（节选）：CS329Z: Engineering AI Agents Behavioral Problems Patterns and Problems in Emerging Multi-Agent Systems [Zou, 2026]

页面图：`slides/p077.png`（本地）｜飞书图文版 P077

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P078 — Conformity [Zou, 2026]

> 讲义文字（节选）：CS329Z: Engineering AI Agents Conformity [Zou, 2026] “We asked a swarm of agents to work together and each individually create something  impressive, over half of the agents decided to build either ray tracers or self-hosting compilers.” Image Credit: https://arxiv.org/pdf/2510.01171    Image Credit

页面图：`slides/p078.png`（本地）｜飞书图文版 P078

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P079 — Incompatible Goals [Zou, 2026] · “Each model was tasked with

> 讲义文字（节选）：CS329Z: Engineering AI Agents Incompatible Goals [Zou, 2026] “Each model was tasked with  migrating a Python backend  on a fourth VM to another  language. However, we gave  each model a different target  language for the migration.”

页面图：`slides/p079.png`（本地）｜飞书图文版 P079

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P080 — Incompatible Goals [Zou, 2026] · When agents are

> 讲义文字（节选）：CS329Z: Engineering AI Agents Incompatible Goals [Zou, 2026] Image Credit: https://www.anthropic.com/research/multiagent-systems   When agents are  given incompatible  goals (e.g. deploy in  python vs deploy in  rust) they sometimes  settle by force.

页面图：`slides/p080.png`（本地）｜飞书图文版 P080

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P081 — Incompatible Goals [Zou, 2026] · When agents are

> 讲义文字（节选）：CS329Z: Engineering AI Agents Incompatible Goals [Zou, 2026] Image Credit: https://www.anthropic.com/research/multiagent-systems   When agents are  given incompatible  goals (e.g. deploy in  python vs deploy in  rust) they sometimes  settle by force.

页面图：`slides/p081.png`（本地）｜飞书图文版 P081

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P082 — Failures Summary

> 讲义文字（节选）：CS329Z: Engineering AI Agents Failures Summary • General Failures: System Design, Inter- Agent, Verification.  • Coordination Failures: Expectation,  Commitment, and Communication.  • Behavioral Failures: Lack of Diversity,  Hostile conflict resolution.

页面图：`slides/p082.png`（本地）｜飞书图文版 P082

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P083 — Case Study

> 讲义文字（节选）：CS329Z: Engineering AI Agents Case Study SAS vs MAS Orchestration Communication Failure Modes Coordination If time permits

页面图：`slides/p083.png`（本地）｜飞书图文版 P083

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P084 — Engineering Swarm [Carlini, 2026]

> 讲义文字（节选）：CS329Z: Engineering AI Agents Engineering Swarm [Carlini, 2026] Image Credit: https://www.anthropic.com/engineering/building-c-compiler  Companies are using Agent Swarms for Engineering and Science.   Here is one look at how they may be operating these swarms.

页面图：`slides/p084.png`（本地）｜飞书图文版 P084

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P085 — Orchestration: Infinite Loop Decentralized Swarm

> 讲义文字（节选）：CS329Z: Engineering AI Agents Orchestration: Infinite Loop Decentralized Swarm Image Credit: https://www.anthropic.com/engineering/building-c-compiler

页面图：`slides/p085.png`（本地）｜飞书图文版 P085

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P086 — Multiple Complementary Specialist Agents

> 讲义文字（节选）：CS329Z: Engineering AI Agents Multiple Complementary Specialist Agents Image Inspiration: https://www.anthropic.com/engineering/building-c-compiler

页面图：`slides/p086.png`（本地）｜飞书图文版 P086

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P087 — Coordination: Task folder synchronized on Git

> 讲义文字（节选）：CS329Z: Engineering AI Agents Coordination: Task folder synchronized on Git Image Inspiration: https://www.anthropic.com/engineering/building-c-compiler  Inter-Agent Communication Shared Memory

页面图：`slides/p087.png`（本地）｜飞书图文版 P087

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P088 — Coordination: Worktree Isolation

> 讲义文字（节选）：CS329Z: Engineering AI Agents Coordination: Worktree Isolation Image Inspiration: https://www.anthropic.com/engineering/building-c-compiler  Git enables worktree isolation, and Agents select their own tasks. Inter-Agent  Communication /Memory

页面图：`slides/p088.png`（本地）｜飞书图文版 P088

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P089 — Lessons Learned

> 讲义文字（节选）：CS329Z: Engineering AI Agents Lessons Learned • Strong tests guide autonomous work: Reliable correctness/ regression tests help agents recognize progress and catch  breakages.  • Design for parallelism: Expose separable failures or subtasks.  • Make coordination explicit: Claim tasks, work in separa

页面图：`slides/p089.png`（本地）｜飞书图文版 P089

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P090 — Summary

> 讲义文字（节选）：CS329Z: Engineering AI Agents Summary SAS vs MAS Orchestration Communication Failure Modes Coordination

页面图：`slides/p090.png`（本地）｜飞书图文版 P090

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P091 — Summary

> 讲义文字（节选）：CS329Z: Engineering AI Agents Summary • Single vs Multi-Agent Systems (MAS)  • MAS Orchestration Patterns  • Communication  • Shared State  • Failures and Challenges

页面图：`slides/p091.png`（本地）｜飞书图文版 P091

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P092 — See you Wednesday for Optimization!

> 讲义文字（节选）：CS329Z: Engineering AI Agents See you Wednesday for  Optimization!

页面图：`slides/p092.png`（本地）｜飞书图文版 P092

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。
