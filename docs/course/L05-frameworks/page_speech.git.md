# L05 框架与编排 · 全页底稿（132 页逐页讲稿）

> Frameworks & Orchestration
> 课程：《Agent 工程进阶——Stanford CS329Z 中文改编》｜L05 · 全页底稿 · 逐页讲稿
> 这是**全页底稿**，不是精讲章：每页一张讲义图、讲义原文，以及该页每次出现时的讲稿。
> 页前/页后只取相邻页面之间的空档，分别截断到 20s / 20s；ASR 原样保留，术语与数字需人工复核。
> 后续批注直接写在每页的“本页讲解”之后，不删原始对齐记录。

## 统计

<details>
<summary>展开统计指标</summary>

| 指标 | 值 |
| --- | --- |
| 讲义页数 | 132 |
| 命中页 / 未命中页 | 63 / 69 |
| 页面出现次数 | 73 |
| 剔除的低质量命中 | 14 |
| 无投影时段 | 21 段 / 40.7 分钟 |

</details>

## 页面索引

<details>
<summary>展开页标题索引表</summary>

| 页 | 标题 | 命中 | 首次出现 |
| --- | --- | --- | --- |
| P01 | Frameworks & Orchestration | 0 | — |
| P02 | Announcements | 0 | — |
| P03 | Quick Poll | 1 | 00:16 |
| P04 | Abstractions in Frameworks | 1 | 00:32 |
| P05 | Frameworks abstract away some of the | 1 | 01:14 |
| P06 | Learning Objectives | 1 | 01:32 |
| P07 | Lecture Overview | 1 | 01:54 |
| P08 | Want to follow along with code today? | 1 | 02:20 |
| P09 | What does it mean to “Engineer” | 0 | — |
| P10 | Three Pillars of AI Systems · Data | 1 | 02:54 |
| P11 | Three Pillars of AI Systems · Data | 1 | 03:36 |
| P12 | Three Pillars of AI Systems · Data | 0 | — |
| P13 | This Course | 1 | 03:52 |
| P14 | Framework Landscape · Model | 0 | — |
| P15 | Framework Landscape · Model | 4 | 04:26 |
| P16 | Framework Landscape · Model | 1 | 06:36 |
| P17 | Are these frameworks actually used? | 1 | 07:02 |
| P18 | Recap · Engineering AI Systems requires three core com | 1 | 07:32 |
| P19 | Frameworks for Workflows and | 1 | 08:02 |
| P20 | Framework Landscape · Model | 2 | 08:58 |
| P21 | （图示页） | 0 | — |
| P22 | Signatures | 1 | 09:28 |
| P23 | Live Programming Demo | 1 | 10:08 |
| P24 | This is a backup slide in case we cannot do the live demo. · Signatures | 0 | — |
| P25 | This is a backup slide in case we cannot do the live demo. · Signatures | 0 | — |
| P26 | This is a backup slide in case we cannot do the live demo. · Signatures | 3 | 11:57 |
| P27 | This is a backup slide in case we cannot do the live demo. · Signatures | 0 | — |
| P28 | This is a backup slide in case we cannot do the live demo. · Signatures | 1 | 19:28 |
| P29 | This is a backup slide in case we cannot do the live demo. · Modules | 0 | — |
| P30 | This is a backup slide in case we cannot do the live demo. · Modules | 0 | — |
| P31 | This is a backup slide in case we cannot do the live demo. · Modules | 0 | — |
| P32 | This is a backup slide in case we cannot do the live demo. · Modules | 0 | — |
| P33 | This is a backup slide in case we cannot do the live demo. · Modules | 0 | — |
| P34 | This is a backup slide in case we cannot do the live demo. · Modules | 1 | 23:53 |
| P35 | This is a backup slide in case we cannot do the live demo. · Optimizers | 0 | — |
| P36 | This is a backup slide in case we cannot do the live demo. · Optimizers | 0 | — |
| P37 | This is a backup slide in case we cannot do the live demo. · Optimizers: The Data | 0 | — |
| P38 | This is a backup slide in case we cannot do the live demo. · Optimizers: The Data | 0 | — |
| P39 | This is a backup slide in case we cannot do the live demo. · Optimizers: The Metric | 0 | — |
| P40 | This is a backup slide in case we cannot do the live demo. · Optimizers | 0 | — |
| P41 | This is a backup slide in case we cannot do the live demo. · Optimizers | 0 | — |
| P42 | This is a backup slide in case we cannot do the live demo. · Optimizers | 0 | — |
| P43 | This is a backup slide in case we cannot do the live demo. · Optimizers | 0 | — |
| P44 | This is a backup slide in case we cannot do the live demo. · Optimizers | 0 | — |
| P45 | This is a backup slide in case we cannot do the live demo. · Agents | 0 | — |
| P46 | This is a backup slide in case we cannot do the live demo. · Agents | 0 | — |
| P47 | This is a backup slide in case we cannot do the live demo. · Agents | 0 | — |
| P48 | This is a backup slide in case we cannot do the live demo. · Agents | 0 | — |
| P49 | React | 1 | 41:08 |
| P50 | RLM | 1 | 41:16 |
| P51 | DSPy Summary | 1 | 41:30 |
| P52 | （图示页） | 0 | — |
| P53 | Outline of a LangGraph Workflow · The State is a shared workspace for the graph. | 1 | 42:24 |
| P54 | Outline of a LangGraph Workflow · The State is a shared workspace for the graph. | 0 | — |
| P55 | Outline of a LangGraph Workflow · The State is a shared workspace for the graph. | 1 | 42:54 |
| P56 | Outline of a LangGraph Workflow · The State is a shared workspace for the graph. | 1 | 43:12 |
| P57 | Outline of a LangGraph Workflow · The State is a shared workspace for the graph. | 0 | — |
| P58 | Outline of a LangGraph Agent | 1 | 43:36 |
| P59 | Live Programming Demo | 0 | — |
| P60 | This is a backup slide in case we cannot do the live demo. · Building the Graph | 0 | — |
| P61 | This is a backup slide in case we cannot do the live demo. · Structured I/O | 1 | 43:49 |
| P62 | State | 0 | — |
| P63 | Node | 2 | 45:06 |
| P64 | Graph · This is a backup slide in case we cannot do th | 1 | 47:23 |
| P65 | Graph · This is a backup slide in case we cannot do th | 0 | — |
| P66 | Conditional Edges and Workflows | 1 | 49:14 |
| P67 | State | 0 | — |
| P68 | Nodes | 0 | — |
| P69 | Conditional Edge | 0 | — |
| P70 | Graph · This is a backup slide in case we cannot do th | 0 | — |
| P71 | Graph · This is a backup slide in case we cannot do th | 0 | — |
| P72 | Graph · This is a backup slide in case we cannot do th | 0 | — |
| P73 | This is a backup slide in case we cannot do the live demo. · Agents | 0 | — |
| P74 | Agents | 0 | — |
| P75 | Agents | 0 | — |
| P76 | LangGraph Summary | 1 | 54:44 |
| P77 | Recap · … | 1 | 54:58 |
| P78 | Open Source Agent Harnesses | 0 | — |
| P79 | Framework Landscape · Model | 1 | 55:44 |
| P80 | What is an Agent Harness? | 1 | 55:52 |
| P81 | What differentiates Agent Harnesses? | 1 | 56:18 |
| P82 | Mini SWE-Agent | 2 | 57:02 |
| P83 | Open Hands | 1 | 58:00 |
| P84 | Pi Agent | 1 | 58:30 |
| P85 | Open Claw | 1 | 58:44 |
| P86 | The Harness can make a big difference | 1 | 59:32 |
| P87 | Meta-Harness | 1 | 59:58 |
| P88 | Meta-Harness | 1 | 60:30 |
| P89 | Bringing it together | 1 | 60:56 |
| P90 | Orchestration and Telemetry | 1 | 77:08 |
| P91 | Framework Landscape · Model | 0 | — |
| P92 | Why is orchestration/telemetry needed? | 1 | 62:28 |
| P93 | Why is orchestration/telemetry needed? | 1 | 62:54 |
| P94 | （图示页） | 0 | — |
| P95 | Temporal Execution Model · Your Code (Client) | 1 | 63:22 |
| P96 | Temporal Execution Model · Your Code (Client) | 0 | — |
| P97 | Temporal Execution Model · Your Code (Client) | 1 | 63:40 |
| P98 | Temporal Execution Model · Your Code (Client) | 1 | 63:50 |
| P99 | Live Programming Demo | 0 | — |
| P100 | This is a backup slide in case we cannot do the live demo. · Durable Workflows | 0 | — |
| P101 | Making a Durable Workflow: Activities | 0 | — |
| P102 | Making a Durable Workflow: Workflow | 0 | — |
| P103 | Making a Durable Workflow: Worker | 0 | — |
| P104 | Making a Durable Workflow: Run it | 1 | 64:00 |
| P105 | Making a Durable Workflow | 0 | — |
| P106 | Making a Durable Workflow | 0 | — |
| P107 | This is a backup slide in case we cannot do the live demo. · Retries | 0 | — |
| P108 | Retrying Flaky Activities · This is a backup slide in case we cannot do th | 1 | 64:55 |
| P109 | Retrying Flaky Activities · This is a backup slide in case we cannot do th | 0 | — |
| P110 | Retrying Flaky Activities · This is a backup slide in case we cannot do th | 0 | — |
| P111 | Retrying Flaky Activities · This is a backup slide in case we cannot do th | 0 | — |
| P112 | This is a backup slide in case we cannot do the live demo. · Server Based Orchestration | 0 | — |
| P113 | Server Based Timing · This is a backup slide in case we cannot do th | 0 | — |
| P114 | Server Based Timing · This is a backup slide in case we cannot do th | 0 | — |
| P115 | Server Based Timing · This is a backup slide in case we cannot do th | 0 | — |
| P116 | Server Based Timing · This is a backup slide in case we cannot do th | 0 | — |
| P117 | Server Based Timing · This is a backup slide in case we cannot do th | 0 | — |
| P118 | Additional Observability Frameworks | 0 | — |
| P119 | MLFlow | 2 | 66:17 |
| P120 | LangSmith | 0 | — |
| P121 | LangFuse | 1 | 67:00 |
| P122 | Recap · Orchestration keeps agents reliable | 1 | 67:22 |
| P123 | Best Practices and Challenges | 0 | — |
| P124 | Keep it Simple | 2 | 68:06 |
| P125 | Make Failures Observable and Recoverable | 1 | 69:30 |
| P126 | Example: Shepherd | 1 | 70:22 |
| P127 | Run Evaluations | 1 | 71:22 |
| P128 | Run Evaluations | 1 | 73:32 |
| P129 | Challenges / Limitations | 1 | 74:16 |
| P130 | Recap · Engineer Agents by Building -> Running -> Eval | 1 | 75:40 |
| P131 | Summary | 0 | — |
| P132 | Summary | 1 | 76:38 |

</details>

## 逐页对照

### P01 — Frameworks & Orchestration

页面图：`slides/p001.png`（本地）｜飞书图文版 P001

> 讲义文字（节选）：Frameworks & Orchestration Diyi Yang, Michael Ryan, John Yang CS329Z: Engineering AI Agents

- 视频中**未稳定命中**该页，讲义文字（节选）：Frameworks & Orchestration Diyi Yang, Michael Ryan, John Yang CS329Z: Engineering AI Agents

### P02 — Announcements

页面图：`slides/p002.png`（本地）｜飞书图文版 P002

> 讲义文字（节选）：CS329Z: Engineering AI Agents Announcements • Project Proposal is due Friday 10/9 at 11:59pm on Gradescope!  • Submit as a group, please do not submit the same proposal individually!  • Apply for Google Credits by this Friday!  Enrolled students should have received  an email from John.  • You shoul

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Announcements • Project Proposal is due Friday 10/9 at 11:59pm on Gradescope!  • Submit as a group, please do not submit the same proposal individuall

### P03 — Quick Poll

页面图：`slides/p003.png`（本地）｜飞书图文版 P003

> 讲义文字（节选）：CS329Z: Engineering AI Agents Quick Poll Who in this room has used  ?

**出现 1 · 00:16–00:24**（置信距离 4）

- **本页讲解**：[00:16] So I'm gonna start with a quick poll by a show of hands. [00:20] Who in the room has used PyTorch before? [00:23] You wanna raise your hand? [00:24] Awesome, so almost everybody, it's fine if you haven't.
- **页前语境**：[00:05] Today's lecture is on frameworks and orchestration. [00:09] It's a very, very practical lecture, [00:11] so I'm excited for you all to, [00:13] we're gonna get our hands dirty with some programming today.
- **页后语境**：[00:26] We're not using PyTorch today, [00:28] but then you'll be familiar [00:30] with what an abstraction means in a framework.

### P04 — Abstractions in Frameworks

页面图：`slides/p004.png`（本地）｜飞书图文版 P004

> 讲义文字（节选）：CS329Z: Engineering AI Agents Abstractions in Frameworks Writing Backprop by hand Writing Backprop with PyTorch

**出现 1 · 00:32–01:02**（置信距离 7）

- **本页讲解**：[00:30] with what an abstraction means in a framework. [00:32] So what I'm showing here on this slide [00:35] is what it would take to write backpropagation by hand [00:37] if you were to write it in just Python and NumPy. [00:40] You have to do all of this math to calculate the derivative [00:46] and then figure out how we're going to get the derivative with respect [00:49] to each of the weights in the model and apply them in PyTorch. [00:54] All you have to do to write backpropagation [00:56] is you write your forward pass where you say what needs to be multiplied [00:59] together and produce the outputs, and then you just call loss.backward.
- **页前语境**：[00:24] Awesome, so almost everybody, it's fine if you haven't. [00:26] We're not using PyTorch today, [00:28] but then you'll be familiar
- **页后语境**：[01:03] And this is nice because there was a lot of underlying math that's still [01:06] going on when we write things in PyTorch, [01:08] and that it's still good to understand. [01:10] But we don't want to have to do this all by hand every single time. [01:13] And so frameworks abstract away some of the underlying system details.

### P05 — Frameworks abstract away some of the

页面图：`slides/p005.png`（本地）｜飞书图文版 P005

> 讲义文字（节选）：CS329Z: Engineering AI Agents Frameworks abstract away some of the  underlying system details.  In the rest of the course you must  implement/understand the system details.  The goal for today is to learn the  abstractions.

**出现 1 · 01:14–01:32**（置信距离 6）

- **本页讲解**：[01:13] And so frameworks abstract away some of the underlying system details. [01:18] And in the rest of the course, our goal [01:20] is to implement and understand these system details. [01:22] That's what we're doing in most of the lectures in this course. [01:25] But our goal for today is to understand these abstractions [01:27] and the frameworks that make writing code for agents a lot easier. [01:32] So the learning objectives today are going to be to identify common frameworks used in
- **页前语境**：[00:59] together and produce the outputs, and then you just call loss.backward. [01:03] And this is nice because there was a lot of underlying math that's still [01:06] going on when we write things in PyTorch, [01:08] and that it's still good to understand. [01:10] But we don't want to have to do this all by hand every single time.
- **页后语境**：（无）

### P06 — Learning Objectives

页面图：`slides/p006.png`（本地）｜飞书图文版 P006

> 讲义文字（节选）：CS329Z: Engineering AI Agents Learning Objectives • Identify common frameworks used in agentic system engineering.  • Relate the abstractions introduced by these frameworks back to the  underlying system designs we have discussed in the course.  • Assess the usefulness of different tools for agent o

**出现 1 · 01:32–01:50**（置信距离 2）

- **本页讲解**：[01:32] So the learning objectives today are going to be to identify common frameworks used in [01:36] agent system engineering, relate these abstractions introduced by the frameworks back to the underlying [01:41] system designs that we've been discussing throughout the course and we'll continue [01:44] to discuss, and assessing the usefulness of different tools for agent orchestration and
- **页前语境**：（无）
- **页后语境**：[01:50] reliability. [01:51] So hopefully you'll get a taste of what these different tools can do.

### P07 — Lecture Overview

页面图：`slides/p007.png`（本地）｜飞书图文版 P007

> 讲义文字（节选）：CS329Z: Engineering AI Agents Lecture Overview • What does it mean to “Engineer” Agents? (10 mins)  • Frameworks for Workflows and Programs (25 mins)  • Open Source Agent Harnesses (15 mins)  • Orchestration and Telemetry (15 mins)  • Best Practices and Challenges (15 mins)

**出现 1 · 01:54–02:20**（置信距离 1）

- **本页讲解**：[01:51] So hopefully you'll get a taste of what these different tools can do. [01:54] We're going to start by talking about what does it mean to engineer agents. [01:59] We're going to talk about frameworks for writing workflows and agent programs. [02:03] Open source agent harnesses, that'll be a brief summary [02:06] of what exists in the space. [02:08] Then we'll talk about different libraries [02:09] for orchestration, telemetry, and observation of agent workflows. [02:15] And then finally, we'll conclude with some best practices and ongoing [02:18] challenges in the space. [02:20] So one thing, I'll leave this up for a second.
- **页前语境**：[01:44] to discuss, and assessing the usefulness of different tools for agent orchestration and [01:50] reliability.
- **页后语境**：[02:22] So if you want to take a picture or type this into your terminal, [02:27] we're going to have code today. [02:28] And if you want to scroll through the code locally, [02:30] I posted the slides on the website. [02:32] They should be up. [02:33] And then also, you can use this GitHub repository. [02:36] We have a Jupyter Notebook. [02:39] If you put your open router key in that we've sent to you all,

### P08 — Want to follow along with code today?

页面图：`slides/p008.png`（本地）｜飞书图文版 P008

> 讲义文字（节选）：CS329Z: Engineering AI Agents Want to follow along with code today? This lecture notebook will use about $1 or less of OpenRouter credits.

**出现 1 · 02:20–02:46**（文本对齐）

- **本页讲解**：[02:18] challenges in the space. [02:20] So one thing, I'll leave this up for a second. [02:22] So if you want to take a picture or type this into your terminal, [02:27] we're going to have code today. [02:28] And if you want to scroll through the code locally, [02:30] I posted the slides on the website. [02:32] They should be up. [02:33] And then also, you can use this GitHub repository. [02:36] We have a Jupyter Notebook. [02:39] If you put your open router key in that we've sent to you all, [02:41] it should cost less than $1 to run this. [02:44] So you can follow along with the code. …（另有 1 句）
- **页前语境**：[01:59] We're going to talk about frameworks for writing workflows and agent programs. [02:03] Open source agent harnesses, that'll be a brief summary [02:06] of what exists in the space. [02:08] Then we'll talk about different libraries [02:09] for orchestration, telemetry, and observation of agent workflows. [02:15] And then finally, we'll conclude with some best practices and ongoing
- **页后语境**：[02:50] All right. [02:50] So let's get started with, what does it mean to engineer agents?

### P09 — What does it mean to “Engineer”

页面图：`slides/p009.png`（本地）｜飞书图文版 P009

> 讲义文字（节选）：CS329Z: Engineering AI Agents What does it mean to “Engineer”  Agents? “Engineer” Agents? Workflows Agent Harnesses Orchestration Best Practices

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents What does it mean to “Engineer”  Agents? “Engineer” Agents? Workflows Agent Harnesses Orchestration Best Practices

### P10 — Three Pillars of AI Systems · Data

页面图：`slides/p010.png`（本地）｜飞书图文版 P010

> 讲义文字（节选）：CS329Z: Engineering AI Agents Three Pillars of AI Systems Data • Training Data  • Rollouts  • Demonstrations  • Human Feedback  • … System or  Model • Language Model  • Compound AI  System /  Workflow  • Agentic System  • … Evaluation +  Metric • Pass Rate  • Exact Match  • LLM Judge  • Cost/Latency

**出现 1 · 02:54–03:36**（置信距离 3）

- **本页讲解**：[02:50] So let's get started with, what does it mean to engineer agents? [02:55] I would say there are these three pillars of AI systems. [02:59] We talked about this a little bit in the f- [03:00] first lecture, but there are three things. [03:02] There's the system itself, so the language model, [03:05] or the compound AI system, or the agent, [03:08] is something that you have to build. [03:09] You also have your data. [03:11] This could be training data, rollouts, [03:13] demonstrations, human feedback, all of these things [03:15] that are passed into your system to make it better [03:18] or actually produced by your system in the case of rollouts. …（另有 6 句）
- **页前语境**：[02:46] But that's up to you if you want to do that. [02:50] All right.
- **页后语境**：（无）

### P11 — Three Pillars of AI Systems · Data

页面图：`slides/p011.png`（本地）｜飞书图文版 P011

> 讲义文字（节选）：CS329Z: Engineering AI Agents Three Pillars of AI Systems Data • Training Data  • Rollouts  • Demonstrations  • Human Feedback  • … System or  Model • Language Model  • Compound AI  System /  Workflow  • Agentic System  • … Evaluation +  Metric • Pass Rate  • Exact Match  • LLM Judge  • Cost/Latency

**出现 1 · 03:36–03:48**（置信距离 0）

- **本页讲解**：[03:34] And so building an AI system, all that you need is you can throw a system together. [03:39] You can build your agent, and I'll show you today how you can build an agent [03:43] without any data or any evals. [03:45] But if you want to engineer an AI system, then you need all three.
- **页前语境**：（无）
- **页后语境**：[03:49] And I'm going to talk about how all of these three [03:51] are built into the frameworks.

### P12 — Three Pillars of AI Systems · Data

页面图：`slides/p012.png`（本地）｜飞书图文版 P012

> 讲义文字（节选）：CS329Z: Engineering AI Agents Three Pillars of AI Systems Data • Training Data  • Rollouts  • Demonstrations  • Human Feedback  • … System or  Model • Language Model  • Compound AI  System /  Workflow  • Agentic System  • … Evaluation +  Metric • Pass Rate  • Exact Match  • LLM Judge  • Cost/Latency

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Three Pillars of AI Systems Data • Training Data  • Rollouts  • Demonstrations  • Human Feedback  • … System or  Model • Language Model  • Compound AI

### P13 — This Course

页面图：`slides/p013.png`（本地）｜飞书图文版 P013

> 讲义文字（节选）：CS329Z: Engineering AI Agents This Course Introduction — What Are Agentic Systems? LLMs for Builders Retrieval-Augmented Generation (RAG) Tool Use & Function Calling Frameworks & Orchestration Agent Design Patterns & Scaffolds Agent Memory Architectures Multi-Agent Systems Optimization What Data Do 

**出现 1 · 03:52–04:08**（置信距离 2）

- **本页讲解**：[03:51] are built into the frameworks. [03:52] So we talk about these throughout the course, [03:54] just to give you a sense of where we are coming from, [03:57] where we're headed. [03:58] These are all the lectures that we [04:00] will be covering in this course. [04:01] And we're still in the system part of the course. [04:04] But soon enough, we'll be talking about data, metrics, [04:07] and later emerging topics.
- **页前语境**：[03:45] But if you want to engineer an AI system, then you need all three. [03:49] And I'm going to talk about how all of these three
- **页后语境**：[04:08] So I want this to be clear that when you're engineering AI [04:11] systems, it's not just about building the system, which [04:14] is still what we're talking about right now. [04:15] But you really do have to think about your data [04:17] and your evaluations. [04:19] So I'm going to talk about the framework landscape. [04:23] So here, let me get my animations up.

### P14 — Framework Landscape · Model

页面图：`slides/p014.png`（本地）｜飞书图文版 P014

> 讲义文字（节选）：CS329Z: Engineering AI Agents Framework Landscape Model Workflow or  Compound AI System Agent Small part of  a larger  system Logic and  Orchestration  Lies in the  Program Control flow  is role of the  AI Model … Spectrum of Control Flow (Agency) OpenAI API Anthropic API … …

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Framework Landscape Model Workflow or  Compound AI System Agent Small part of  a larger  system Logic and  Orchestration  Lies in the  Program Control

### P15 — Framework Landscape · Model

页面图：`slides/p015.png`（本地）｜飞书图文版 P015

> 讲义文字（节选）：CS329Z: Engineering AI Agents Framework Landscape Model Workflow or  Compound AI System Agent Small part of  a larger  system Logic and  Orchestration  Lies in the  Program Control flow  is role of the  AI Model OpenAI API Anthropic API … … … Reliability:  … Observability:  … , , ,

**出现 1 · 04:26–04:48**（置信距离 1）

- **本页讲解**：[04:23] So here, let me get my animations up. [04:27] So basically, what we're going to look at here [04:30] is a spectrum of agency. [04:33] So on the left, we have models. [04:36] These are small parts of a larger system. [04:39] Then we have workflows or compound AI systems. [04:43] And so this is like you have multiple model calls strung [04:46] together to complete a task.
- **页前语境**：[04:07] and later emerging topics. [04:08] So I want this to be clear that when you're engineering AI [04:11] systems, it's not just about building the system, which [04:14] is still what we're talking about right now. [04:15] But you really do have to think about your data [04:17] and your evaluations. [04:19] So I'm going to talk about the framework landscape.
- **页后语境**：[04:48] There could be some sort of looping and control flow. [04:51] The main thing is that the control flow [04:52] lies in the program. [04:53] So you are writing what goes into the logic. [04:57] So we need to call the model three times. [05:00] We need to route to this model for this case, this model for the other case. [05:03] So you're writing a program that gets stepped through, [05:06] and the model is just a piece of that program. [05:08] And then finally, all the way to the right, we have agents.

**出现 2 · 05:08–05:16**（置信距离 2）

- **本页讲解**：[05:08] And then finally, all the way to the right, we have agents. [05:11] And here, the control flow is in the AI model itself. [05:15] And so here, you might specify the task,
- **页前语境**：[04:46] together to complete a task. [04:48] There could be some sort of looping and control flow. [04:51] The main thing is that the control flow [04:52] lies in the program. [04:53] So you are writing what goes into the logic. [04:57] So we need to call the model three times. [05:00] We need to route to this model for this case, this model for the other case. [05:03] So you're writing a program that gets stepped through, [05:06] and the model is just a piece of that program.
- **页后语境**：[05:18] but it's actually the model that's deciding, [05:20] I need to use this tool to complete this task, [05:23] Or I need to make this function call. [05:26] And I need to call another model. [05:28] So where the control flow lies is

**出现 3 · 05:28–06:26**（置信距离 2）

- **本页讲解**：[05:28] So where the control flow lies is [05:30] kind of what changes on this spectrum. [05:32] And we have different frameworks for all of these things. [05:34] So we have open AI, API, anthropic API, light LLM. [05:39] That's ways you can call a model. [05:40] If you want to build these workflows where [05:42] you chain together multiple calls of models [05:44] to achieve some goal, then you can use something [05:47] like DSPy or Lang graph. [05:49] And if you want to build an agent, [05:51] Now, these things do blend together, [05:53] because I'll show you how you can build agents with dspy …（另有 14 句）
- **页前语境**：[05:15] And so here, you might specify the task, [05:18] but it's actually the model that's deciding, [05:20] I need to use this tool to complete this task, [05:23] Or I need to make this function call. [05:26] And I need to call another model.
- **页后语境**：[06:28] I guess I'm making a somewhat of an assumption [06:30] You can figure out how to use the OpenAI API for yourself. [06:33] But we will talk about these workflows and compound systems.

**出现 4 · 62:22–62:28**（置信距离 4）

- **本页讲解**：[62:21] orchestration and telemetry. [62:23] So this is here on the framework landscape. [62:27] And so why is orchestration and telemetry needed?
- **页前语境**：[62:01] so you have to be careful to read into that. [62:04] But I mean, a very simple answer to your question [62:06] is quad code, I mean, it works with your subscription [62:10] instead, but open harnesses, maybe not in a way [62:14] that abides by the terms of service, I guess. [62:18] Cool, I'm gonna talk quickly about
- **页后语境**：（无）

### P16 — Framework Landscape · Model

页面图：`slides/p016.png`（本地）｜飞书图文版 P016

> 讲义文字（节选）：CS329Z: Engineering AI Agents Framework Landscape Model Workflow or  Compound AI System Agent Small part of  a larger  system Logic and  Orchestration  Lies in the  Program Control flow  is role of the  AI Model OpenAI API Anthropic API … … … Reliability:  … Observability:  … , , , Part 1 Part 2 Par

**出现 1 · 06:36–06:46**（置信距离 1）

- **本页讲解**：[06:33] But we will talk about these workflows and compound systems. [06:36] Then we're going to talk about these open source agent [06:39] harnesses. [06:40] And finally, we're going to conclude [06:41] by talking about these reliability and observation [06:44] observability tools.
- **页前语境**：[06:26] by talking about the workflows or compound AI systems. [06:28] I guess I'm making a somewhat of an assumption [06:30] You can figure out how to use the OpenAI API for yourself.
- **页后语境**：[06:46] So any questions about the roadmap for this lecture? [06:49] This slide will come back as I remind you [06:52] of where we are on this spectrum. [06:54] Any questions here? [06:57] Cool. [06:58] Then I think one question I've gotten before [07:01] is like, well, OK, are you just grabbing a bunch of libraries?

### P17 — Are these frameworks actually used?

页面图：`slides/p017.png`（本地）｜飞书图文版 P017

> 讲义文字（节选）：CS329Z: Engineering AI Agents Are these frameworks actually used?

**出现 1 · 07:02–07:32**（置信距离 6）

- **本页讲解**：[07:01] is like, well, OK, are you just grabbing a bunch of libraries? [07:05] And these are random projects on GitHub [07:08] and just showing these to us. [07:10] I would say no. [07:11] And a quick slide to justify this [07:13] is you can see these are very popular repositories. [07:15] So they have a lot of stars on GitHub. [07:16] But actually, if you look for jobs in agent engineering [07:19] and just Google it, you'll see DSPY and LANGGRAPH [07:22] are on some job listings. [07:24] They are required skills or recommended skills. [07:26] So these are things that are actually practically …（另有 2 句）
- **页前语境**：[06:44] observability tools. [06:46] So any questions about the roadmap for this lecture? [06:49] This slide will come back as I remind you [06:52] of where we are on this spectrum. [06:54] Any questions here? [06:57] Cool. [06:58] Then I think one question I've gotten before
- **页后语境**：（无）

### P18 — Recap · Engineering AI Systems requires three core com

页面图：`slides/p018.png`（本地）｜飞书图文版 P018

> 讲义文字（节选）：CS329Z: Engineering AI Agents Recap • Engineering AI Systems requires three core components: Data, System, Evals.  • Agency spectrum for ai systems ranges from models ➡ workflows ➡ agents.  • There are frameworks for each level of the spectrum.  • Some frameworks are dedicated to improving the relia

**出现 1 · 07:32–08:02**（置信距离 4）

- **本页讲解**：[07:30] to be an agent engineer. [07:32] So to recap on what we've talked about so far, [07:35] engineering AI systems requires the three core components, [07:38] the data, the system, and the evals. [07:41] The spectrum of agency ranges from the models [07:44] to the workflows to the agents. [07:45] And that's where does the agency lie? [07:47] Does it lie in your code? [07:48] Or does it lie in the system deciding what code to run? [07:52] And then there's frameworks for each level of this spectrum. [07:55] And then there's also frameworks dedicated [07:57] to the observability and reliability of these systems. …（另有 1 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P19 — Frameworks for Workflows and

页面图：`slides/p019.png`（本地）｜飞书图文版 P019

> 讲义文字（节选）：CS329Z: Engineering AI Agents Frameworks for Workflows and  Programs “Engineer” Agents? Workflows Agent Harnesses Orchestration Best Practices

**出现 1 · 08:02–08:08**（置信距离 7）

- **本页讲解**：[08:00] So now we're gonna actually talk about [08:02] some of the frameworks for workflows and programs. [08:05] But before I jump into it, any questions so far?
- **页前语境**：（无）
- **页后语境**：[08:13] Yes. [08:14] It's interesting between the observability [08:17] and the reliability. [08:19] Yeah, yeah, that's a good question. [08:20] So the question is, what is the difference [08:22] between observability and reliability? [08:24] In practice, a lot of these things blend together. [08:27] So I'm creating a bit of a taxonomy

### P20 — Framework Landscape · Model

页面图：`slides/p020.png`（本地）｜飞书图文版 P020

> 讲义文字（节选）：CS329Z: Engineering AI Agents Framework Landscape Model Workflow or  Compound AI System Agent Small part of  a larger  system Logic and  Orchestration  Lies in the  Program Control flow  is role of the  AI Model OpenAI API Anthropic API … … … Reliability:  … Observability:  … , , ,

**出现 1 · 08:58–09:12**（文本对齐）

- **本页讲解**：[08:58] or is it automatically handling it? [08:59] And then you look at it later. [09:00] basically yeah good question any other questions cool then we are going to [09:07] start here on our framework landscape so we're gonna talk about these workflows
- **页前语境**：[08:35] to be about looking at what is happening and traces [08:39] and if there is errors and stuff like that. [08:41] It's surfacing it to you to go and fix it, [08:44] whereas the reliability tools, they do all of those things. [08:47] But on top of that, it's like, I [08:49] need to make sure that if this crashes, [08:50] it comes back online. [08:51] And it's automatically healing the system and stuff [08:54] like that to make sure it continues running. [08:56] So the difference is, is it surfacing it to you
- **页后语境**：[09:12] and compound AI systems and first I'm gonna talk about DSPI now full [09:16] disclosure I'm biased because I worked on DSPI for a time a few years ago but I [09:21] think this is like a really really good library so you know I'm coming with a [09:25] bit of bias but I think it's really great so we're gonna start by talking

**出现 2 · 09:08–09:14**（置信距离 1）

- **本页讲解**：[09:07] start here on our framework landscape so we're gonna talk about these workflows [09:12] and compound AI systems and first I'm gonna talk about DSPI now full
- **页前语境**：[08:47] But on top of that, it's like, I [08:49] need to make sure that if this crashes, [08:50] it comes back online. [08:51] And it's automatically healing the system and stuff [08:54] like that to make sure it continues running. [08:56] So the difference is, is it surfacing it to you [08:58] or is it automatically handling it? [08:59] And then you look at it later. [09:00] basically yeah good question any other questions cool then we are going to
- **页后语境**：[09:16] disclosure I'm biased because I worked on DSPI for a time a few years ago but I [09:21] think this is like a really really good library so you know I'm coming with a [09:25] bit of bias but I think it's really great so we're gonna start by talking

### P21 — （图示页）

页面图：`slides/p021.png`（本地）｜飞书图文版 P021

> 讲义文字（节选）：CS329Z: Engineering AI Agents

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents

### P22 — Signatures

页面图：`slides/p022.png`（本地）｜飞书图文版 P022

> 讲义文字（节选）：CS329Z: Engineering AI Agents Signatures Modules Optimizers Strictly define Inputs/Outputs to the Language Model. (What) (How) Compose signatures and program logic into callable functions. Improve the prompts or weights of the program to maximize metrics.

**出现 1 · 09:28–10:08**（置信距离 7）

- **本页讲解**：[09:25] bit of bias but I think it's really great so we're gonna start by talking [09:28] about what are the three core ideas [09:31] that you need to know about in DSPY. [09:32] So the first thing is signatures. [09:35] And don't worry, I'm going to show you code [09:36] for all of this in a second. [09:37] So it's not like you have to internalize this [09:39] and fully understand it right on this slide. [09:41] But the signatures are kind of like [09:43] what the language model sees. [09:44] So it's strictly defining the inputs and outputs [09:47] to the language model. …（另有 8 句）
- **页前语境**：[09:12] and compound AI systems and first I'm gonna talk about DSPI now full [09:16] disclosure I'm biased because I worked on DSPI for a time a few years ago but I [09:21] think this is like a really really good library so you know I'm coming with a
- **页后语境**：[10:10] So if you have cloned the repo, you can follow along. [10:13] If not, no worries, we're gonna be doing it up here. [10:16] Okay, I have a notebook here. [10:19] So we are going to start, [10:21] I'm just gonna run some setup code [10:22] that just like loads all of the libraries. [10:25] And it's also going to open up something here [10:28] that I wanna show you all.

### P23 — Live Programming Demo

页面图：`slides/p023.png`（本地）｜飞书图文版 P023

> 讲义文字（节选）：CS329Z: Engineering AI Agents Live Programming Demo

**出现 1 · 10:08–10:35**（文本对齐）

- **本页讲解**：[10:08] So we're gonna do now the live programming demo. [10:10] So if you have cloned the repo, you can follow along. [10:13] If not, no worries, we're gonna be doing it up here. [10:16] Okay, I have a notebook here. [10:19] So we are going to start, [10:21] I'm just gonna run some setup code [10:22] that just like loads all of the libraries. [10:25] And it's also going to open up something here [10:28] that I wanna show you all. [10:30] I had Claude build a little calendar application [10:32] that we're going to refer back to today.
- **页前语境**：[09:47] to the language model. [09:50] Then we have modules, and these define how the model [09:53] is going to actually do the inference on these signatures. [09:55] So you can compose signatures and program logic [09:59] into these callable functions and that's a module. [10:02] And then we have optimizers, [10:04] which will automatically improve the prompts [10:05] and the weights in your system.
- **页后语境**：[10:35] So this is going to be our external tool calling environment. [10:41] So the tools will be things like adding to the calendar, [10:43] deleting from the calendar, [10:44] or moving events around and stuff. [10:46] So this is just to make things [10:47] a little bit more visually interpretable [10:50] instead of just all text today. [10:52] But we'll come back to this library. [10:54] sorry, the calendar here.

### P24 — This is a backup slide in case we cannot do the live demo. · Signatures

页面图：`slides/p024.png`（本地）｜飞书图文版 P024

> 讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Signatures

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Signatures

### P25 — This is a backup slide in case we cannot do the live demo. · Signatures

页面图：`slides/p025.png`（本地）｜飞书图文版 P025

> 讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Signatures

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Signatures

### P26 — This is a backup slide in case we cannot do the live demo. · Signatures

页面图：`slides/p026.png`（本地）｜飞书图文版 P026

> 讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Signatures Not good that these are not following same format…

**出现 1 · 11:57–12:24**（文本对齐）

- **本页讲解**：[11:57] with a GPT 5.4 nano or something. [12:00] like that. [12:01] And so now, the thing that's great about signatures is it's [12:05] useful for structured input and output. [12:07] So you can imagine before I would have to write a prompt. [12:09] If I want to do sentiment classification, I'd have to [12:12] write a prompt that describes answer in this format and make [12:16] sure you respond in a specific way. [12:18] But if I just say I want message and I want to get [12:20] sentiment, I can run this on I'm happy, I'm angry, I'm
- **页前语境**：[11:36] And so I'm going to send. [11:37] I have built my chat module. [11:39] So I pass a message to it, and I say, hello, how are you? [11:42] And I ask for the response. [11:43] So notice that the response here matches this. [11:47] The message here matches this. [11:49] And if I run this, we should see, well, there we go. [11:53] Hello, I'm doing well, thanks for asking. [11:55] So I'm talking to, I believe I set this up
- **页后语境**：[12:24] confused, and we get positive, negative, negative. [12:28] But something's actually bad here. [12:30] I'll answer your question in a second. [12:31] I just want to point out what's bad. [12:32] Look, we've got positive, lowercase, negative, [12:35] uppercase, negative. [12:36] We didn't actually do a very strict way [12:38] of defining what we wanted the output to look like. [12:40] And I'm going to show you in a second how [12:42] we can make this more strict. [12:42] But there was a question. [12:44] I'm enforcing the signature because it's very good.

**出现 2 · 12:56–14:15**（文本对齐）

- **本页讲解**：[12:56] That's a good question. [12:57] So the question for anyone who didn't hear is, [13:00] how do you actually enforce that it follows the signature? [13:02] So there's something in DFI that I'm not [13:03] going to talk about today in depth, [13:05] but it's called adapters. [13:06] Adapters are what turn your signature into a prompt [13:09] that allows it to be processed and strictly adhered to, [13:12] but it follows, basically, the adapter is, [13:15] and I'll show you what a prompt actually looks like, [13:18] but it enforces either JSON following [13:21] or like following a certain format, …（另有 21 句）
- **页前语境**：[12:36] We didn't actually do a very strict way [12:38] of defining what we wanted the output to look like. [12:40] And I'm going to show you in a second how [12:42] we can make this more strict. [12:42] But there was a question. [12:44] I'm enforcing the signature because it's very good.
- **页后语境**：[14:15] And here I'm actually also adding comma here which says like we want another output and [14:20] we want a confidence which is a float. [14:23] And you could also do things to specify that I want a float between like X and Y and stuff [14:27] like that. [14:29] But now if I run this, we get these predictions which says sentiment positive with confidence

**出现 3 · 14:42–15:11**（文本对齐）

- **本页讲解**：[14:38] So you get this structured output here. [14:42] And now, to the question of how does this actually get enforced, [14:45] we can look at how the prompt is actually written. [14:49] So you can see the adapter converted your prompt [14:51] into something like this, which is your input fields are this, this, and this. [14:54] All interactions will be structured like this. [14:56] You have message, then the sentiment. [14:58] This is where you put your sentiment. [15:00] And then you can see, respond with the following output fields. [15:04] And then the response is in this format. [15:06] And then dspy parses this back into the prediction
- **页前语境**：[14:20] we want a confidence which is a float. [14:23] And you could also do things to specify that I want a float between like X and Y and stuff [14:27] like that. [14:29] But now if I run this, we get these predictions which says sentiment positive with confidence [14:35] 0.98, sentiment negative 0.9.
- **页后语境**：[15:11] that you can actually use. [15:13] Any questions about how this works or what's going on here? [15:17] Yes? [15:22] Will it catch that and then force it, like, [15:25] repeat until it gets something valid? [15:27] Yeah, the question is, if ELM does not follow the prompt, [15:30] will it catch it and repeat?

### P27 — This is a backup slide in case we cannot do the live demo. · Signatures

页面图：`slides/p027.png`（本地）｜飞书图文版 P027

> 讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Signatures

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Signatures

### P28 — This is a backup slide in case we cannot do the live demo. · Signatures

页面图：`slides/p028.png`（本地）｜飞书图文版 P028

> 讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Signatures

**出现 1 · 19:28–19:56**（文本对齐）

- **本页讲解**：[19:27] So that's how that worked. [19:30] And then you can see it did the same thing [19:32] where it formatted this into a prompt, [19:35] where this is what the prompt looked like, [19:36] and then we got the output from the model for that. [19:40] Cool. [19:40] I guess maybe if there is one question about signatures, [19:44] just anything that's confusing, anyone [19:46] have a final question about signatures before I move on? [19:50] Cool. [19:51] OK. [19:51] Oh, yes. …（另有 1 句）
- **页前语境**：[19:07] I think I'm going to move on just in the interest of time, [19:08] but save your questions and I'll leave a spot to ask questions [19:12] again in a moment. [19:14] Oh yeah, so I want to actually run this. [19:15] So you can see here I had, we have a meeting scheduled [19:18] for this Friday, October 9 at 10 a.m. [19:20] And it extracted it, it said the event name is meeting, [19:23] here's the date, here's the time, [19:25] and we don't know the duration.
- **页后语境**：[19:56] You're like in a, like, the term is, um, OK. [20:00] The question is, like, is the, maybe, if I'm understanding correctly, [20:03] the question is, like, is the conversion from the signature [20:07] code to the prompt done by an LLM? [20:10] Or is it done deterministically? [20:11] The answer is that it's done deterministically. [20:15] Cool. [20:16] So modules, so sometimes you might want a different inference strategy

### P29 — This is a backup slide in case we cannot do the live demo. · Modules

页面图：`slides/p029.png`（本地）｜飞书图文版 P029

> 讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Modules

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Modules

### P30 — This is a backup slide in case we cannot do the live demo. · Modules

页面图：`slides/p030.png`（本地）｜飞书图文版 P030

> 讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Modules

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Modules

### P31 — This is a backup slide in case we cannot do the live demo. · Modules

页面图：`slides/p031.png`（本地）｜飞书图文版 P031

> 讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Modules

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Modules

### P32 — This is a backup slide in case we cannot do the live demo. · Modules

页面图：`slides/p032.png`（本地）｜飞书图文版 P032

> 讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Modules

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Modules

### P33 — This is a backup slide in case we cannot do the live demo. · Modules

页面图：`slides/p033.png`（本地）｜飞书图文版 P033

> 讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Modules

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Modules

### P34 — This is a backup slide in case we cannot do the live demo. · Modules

页面图：`slides/p034.png`（本地）｜飞书图文版 P034

> 讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Modules

**出现 1 · 23:53–24:19**（文本对齐）

- **本页讲解**：[23:51] is we're gonna call some Python code [23:53] to update our calendar based on the email. [23:55] So I'm gonna initialize it with two modules here, [23:58] self.extract and self. [24:00] pick emoji, which is going to be a chain of thought [24:02] for extracting the event and a chain of thought [24:04] for picking the emoji. [24:05] So hopefully, everyone understands everything [24:08] that built up to here so that we can get to this point. [24:11] We have the signatures. [24:12] We have the modules. [24:13] And now we're storing them within this module. …（另有 1 句）
- **页前语境**：[23:33] I think that's a totally fair point [23:34] and it is kind of an interesting decision. [23:36] Cool. [23:38] All right, so the next thing is [23:40] that we can compose modules and include Python logic. [23:44] So here we have a dspy.module [23:46] and so I'm calling it update calendar from email. [23:49] So you can imagine what I'm gonna try to accomplish here
- **页后语境**：[24:19] it's important that you call it a forward pass. [24:22] This is kind of similar, inspired by PyTorch. [24:25] And so we're going to say the input is going to be an email. [24:29] And the output will be a dspy.prediction. [24:32] And so first thing we're going to do [24:34] is extract from the email to get these details. [24:36] And so we call this module here, self.extract, with an email.

### P35 — This is a backup slide in case we cannot do the live demo. · Optimizers

页面图：`slides/p035.png`（本地）｜飞书图文版 P035

> 讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Optimizers

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Optimizers

### P36 — This is a backup slide in case we cannot do the live demo. · Optimizers

页面图：`slides/p036.png`（本地）｜飞书图文版 P036

> 讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Optimizers Data • Training Data  • Rollouts  • Demonstrations  • Human Feedback  • … System or  Model • Language Model  • Compound AI  System /  Workflow  • Agentic System  • … Evaluation +  Metric • Pass Rate  

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Optimizers Data • Training Data  • Rollouts  • Demonstrations  • Human Feedback  • … System

### P37 — This is a backup slide in case we cannot do the live demo. · Optimizers: The Data

页面图：`slides/p037.png`（本地）｜飞书图文版 P037

> 讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Optimizers: The Data

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Optimizers: The Data

### P38 — This is a backup slide in case we cannot do the live demo. · Optimizers: The Data

页面图：`slides/p038.png`（本地）｜飞书图文版 P038

> 讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Optimizers: The Data

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Optimizers: The Data

### P39 — This is a backup slide in case we cannot do the live demo. · Optimizers: The Metric

页面图：`slides/p039.png`（本地）｜飞书图文版 P039

> 讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Optimizers: The Metric

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Optimizers: The Metric

### P40 — This is a backup slide in case we cannot do the live demo. · Optimizers

页面图：`slides/p040.png`（本地）｜飞书图文版 P040

> 讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Optimizers

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Optimizers

### P41 — This is a backup slide in case we cannot do the live demo. · Optimizers

页面图：`slides/p041.png`（本地）｜飞书图文版 P041

> 讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Optimizers

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Optimizers

### P42 — This is a backup slide in case we cannot do the live demo. · Optimizers

页面图：`slides/p042.png`（本地）｜飞书图文版 P042

> 讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Optimizers

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Optimizers

### P43 — This is a backup slide in case we cannot do the live demo. · Optimizers

页面图：`slides/p043.png`（本地）｜飞书图文版 P043

> 讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Optimizers

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Optimizers

### P44 — This is a backup slide in case we cannot do the live demo. · Optimizers

页面图：`slides/p044.png`（本地）｜飞书图文版 P044

> 讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Optimizers

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Optimizers

### P45 — This is a backup slide in case we cannot do the live demo. · Agents

页面图：`slides/p045.png`（本地）｜飞书图文版 P045

> 讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Agents

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Agents

### P46 — This is a backup slide in case we cannot do the live demo. · Agents

页面图：`slides/p046.png`（本地）｜飞书图文版 P046

> 讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Agents

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Agents

### P47 — This is a backup slide in case we cannot do the live demo. · Agents

页面图：`slides/p047.png`（本地）｜飞书图文版 P047

> 讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Agents

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Agents

### P48 — This is a backup slide in case we cannot do the live demo. · Agents

页面图：`slides/p048.png`（本地）｜飞书图文版 P048

> 讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Agents

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Agents

### P49 — React

页面图：`slides/p049.png`（本地）｜飞书图文版 P049

> 讲义文字（节选）：CS329Z: Engineering AI Agents React Image Credit: https://arxiv.org/pdf/2210.03629

**出现 1 · 41:08–41:16**（置信距离 6）

- **本页讲解**：[41:07] So React, just to remind you what it was, [41:10] it was doing a thought action observations format. [41:14] So this is what happened when we used dspy.react.
- **页前语境**：[40:47] Cool, all right, let's move on in the interest of time. [40:52] I think the other libraries will be quicker though [40:54] because I'm less knowledgeable and less passionate about it. [40:56] So we'll, but let's, let's me skip to, [41:01] I just wanted to, I have some slides. [41:03] So this is the code we just went through. [41:05] Blah, blah, blah, blah. [41:06] OK.
- **页后语境**：（无）

### P50 — RLM

页面图：`slides/p050.png`（本地）｜飞书图文版 P050

> 讲义文字（节选）：CS329Z: Engineering AI Agents RLM Image Credit: https://arxiv.org/pdf/2210.03629

**出现 1 · 41:16–41:28**（置信距离 3）

- **本页讲解**：[41:14] So this is what happened when we used dspy.react. [41:16] The RLM was something like this, where it was like, [41:19] we put the prompt into a variable [41:21] and then let the model execute code on it. [41:23] So just so you know what was happening under the hood, [41:26] you can find this in lecture two. [41:27] You can find this again in lecture one.
- **页前语境**：（无）
- **页后语境**：[41:29] And I'll talk about it again on Monday.

### P51 — DSPy Summary

页面图：`slides/p051.png`（本地）｜飞书图文版 P051

> 讲义文字（节选）：CS329Z: Engineering AI Agents DSPy Summary • Signatures define input/output contracts  • Modules compose and specify how the signature contract should be fulfilled  • dspy.Predict, dspy.ChainOfThought, dspy.BestOfN, …  • Optimizers can improve the prompts/weights of a program given data and a  metri

**出现 1 · 41:30–42:04**（置信距离 2）

- **本页讲解**：[41:29] And I'll talk about it again on Monday. [41:31] And so the dspy summary is that signatures [41:33] define the inputs and output contracts. [41:35] The modules compose and specify how the signature [41:38] contract should be fulfilled. [41:40] Three examples are DSPI predict, chain of thought, [41:42] best of n. [41:43] I didn't show you best of n, but there's documentation [41:45] online if you want to learn about it. [41:47] Optimizers can improve the prompts and weights of the [41:49] program, given data and metric. [41:51] I showed you a prompt optimizer. …（另有 5 句）
- **页前语境**：[41:27] You can find this again in lecture one.
- **页后语境**：[42:04] Any final questions about dspy? [42:09] Yes. [42:11] For the optimizer, what is the model J can use? [42:14] You specify it. [42:15] You specify a teacher model for the optimizer. [42:17] In this case, I use GPT 5.4. [42:20] Cool. [42:21] So we're going to talk about land graph now. [42:23] So this is an outline of what a land graph workflow looks like.

### P52 — （图示页）

页面图：`slides/p052.png`（本地）｜飞书图文版 P052

> 讲义文字（节选）：CS329Z: Engineering AI Agents

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents

### P53 — Outline of a LangGraph Workflow · The State is a shared workspace for the graph.

页面图：`slides/p053.png`（本地）｜飞书图文版 P053

> 讲义文字（节选）：CS329Z: Engineering AI Agents Outline of a LangGraph Workflow The State is a shared workspace for the graph.  You  can think of it as an object that the graph will modify.

**出现 1 · 42:24–42:40**（置信距离 8）

- **本页讲解**：[42:23] So this is an outline of what a land graph workflow looks like. [42:27] So land graph also does something. [42:29] Land graph, I would say, is somewhere between dspy [42:31] and some of the orchestration libraries we'll talk about. [42:34] But with Landgraph, the state is a shared workspace for the graph. [42:38] And you can think of it as an object that the graph will modify.
- **页前语境**：[42:04] Cool. [42:04] Any final questions about dspy? [42:09] Yes. [42:11] For the optimizer, what is the model J can use? [42:14] You specify it. [42:15] You specify a teacher model for the optimizer. [42:17] In this case, I use GPT 5.4. [42:20] Cool. [42:21] So we're going to talk about land graph now.
- **页后语境**：[42:42] So we define state, and maybe it's like a set of variables [42:45] that are fixed throughout this whole workflow. [42:49] And then you need a start and end node for your graph. [42:53] And then you'll define nodes, which are functions that read from

### P54 — Outline of a LangGraph Workflow · The State is a shared workspace for the graph.

页面图：`slides/p054.png`（本地）｜飞书图文版 P054

> 讲义文字（节选）：CS329Z: Engineering AI Agents Outline of a LangGraph Workflow The State is a shared workspace for the graph.  You  can think of it as an object that the graph will modify. Start End Every Graph needs a Start and End Node

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Outline of a LangGraph Workflow The State is a shared workspace for the graph.  You  can think of it as an object that the graph will modify. Start En

### P55 — Outline of a LangGraph Workflow · The State is a shared workspace for the graph.

页面图：`slides/p055.png`（本地）｜飞书图文版 P055

> 讲义文字（节选）：CS329Z: Engineering AI Agents Outline of a LangGraph Workflow The State is a shared workspace for the graph.  You  can think of it as an object that the graph will modify. Start End Nodes are functions that read and write to/from the shared state

**出现 1 · 42:54–43:12**（置信距离 5）

- **本页讲解**：[42:53] And then you'll define nodes, which are functions that read from [42:59] and write to the shared state. [43:01] So let's imagine the state is a list of variables [43:04] that matter to us. [43:05] Then a node will update one of the variables in the state, [43:09] or a read from that state to decide how it takes actions.
- **页前语境**：[42:38] And you can think of it as an object that the graph will modify. [42:42] So we define state, and maybe it's like a set of variables [42:45] that are fixed throughout this whole workflow. [42:49] And then you need a start and end node for your graph.
- **页后语境**：（无）

### P56 — Outline of a LangGraph Workflow · The State is a shared workspace for the graph.

页面图：`slides/p056.png`（本地）｜飞书图文版 P056

> 讲义文字（节选）：CS329Z: Engineering AI Agents Outline of a LangGraph Workflow The State is a shared workspace for the graph.  You  can think of it as an object that the graph will modify. Start End Edges Define Control Flow Some Edges are Conditional

**出现 1 · 43:12–43:34**（置信距离 4）

- **本页讲解**：[43:09] or a read from that state to decide how it takes actions. [43:12] And then you have edges that define control flow. [43:15] And in this figure, I've put dashed edges as conditional. [43:19] So maybe we end up in, let me do this with my cursor [43:23] so online people can see. [43:25] We may start here, go to this node, [43:28] and then make a decision that sends us [43:30] either this node or the end, for instance. [43:33] And then here is what a lane graph agent looks like.
- **页前语境**：（无）
- **页后语境**：（无）

### P57 — Outline of a LangGraph Workflow · The State is a shared workspace for the graph.

页面图：`slides/p057.png`（本地）｜飞书图文版 P057

> 讲义文字（节选）：CS329Z: Engineering AI Agents Outline of a LangGraph Workflow The State is a shared workspace for the graph.  You  can think of it as an object that the graph will modify. Start End

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Outline of a LangGraph Workflow The State is a shared workspace for the graph.  You  can think of it as an object that the graph will modify. Start En

### P58 — Outline of a LangGraph Agent

页面图：`slides/p058.png`（本地）｜飞书图文版 P058

> 讲义文字（节选）：CS329Z: Engineering AI Agents Outline of a LangGraph Agent The State (can be message history) Start Tools LLM End

**出现 1 · 43:36–43:50**（置信距离 4）

- **本页讲解**：[43:33] And then here is what a lane graph agent looks like. [43:39] It's a very simple graph here. [43:40] We have the LLM and tools, and you can loop as many times [43:43] as you need to, and then you finally decide to end. [43:47] And the state could be something like message history. [43:49] So I have a live programming demo for lane graph as well.
- **页前语境**：（无）
- **页后语境**：[43:53] Let's make sure to be efficient with it, but let's [43:59] go back. Okay, so defining a graph. So here we go. So structured output is [44:08] possible in line graph too. So here I'm doing, so that you don't have to

### P59 — Live Programming Demo

页面图：`slides/p059.png`（本地）｜飞书图文版 P059

> 讲义文字（节选）：CS329Z: Engineering AI Agents Live Programming Demo

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Live Programming Demo

### P60 — This is a backup slide in case we cannot do the live demo. · Building the Graph

页面图：`slides/p060.png`（本地）｜飞书图文版 P060

> 讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Building the Graph

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Building the Graph

### P61 — This is a backup slide in case we cannot do the live demo. · Structured I/O

页面图：`slides/p061.png`（本地）｜飞书图文版 P061

> 讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Structured I/O

**出现 1 · 43:49–45:06**（文本对齐）

- **本页讲解**：[43:47] And the state could be something like message history. [43:49] So I have a live programming demo for lane graph as well. [43:53] Let's make sure to be efficient with it, but let's [43:59] go back. Okay, so defining a graph. So here we go. So structured output is [44:08] possible in line graph too. So here I'm doing, so that you don't have to [44:11] re-internalize the program. I'm going to be writing the same program again in [44:15] line graph and temporal when we get to temporal. But so we have event details [44:19] where we are going to extract the event details from an email. And then so this [44:26] is the same thing. We have the event name, date, start time, duration, and then [44:29] then you can lock in your LLM to have a structured output. [44:33] So we say Lang chain LLM, which I defined at the top, [44:35] so you can look at how you initialize everything later. …（另有 12 句）
- **页前语境**：[43:33] And then here is what a lane graph agent looks like. [43:39] It's a very simple graph here. [43:40] We have the LLM and tools, and you can loop as many times [43:43] as you need to, and then you finally decide to end.
- **页后语境**：（无）

### P62 — State

页面图：`slides/p062.png`（本地）｜飞书图文版 P062

> 讲义文字（节选）：CS329Z: Engineering AI Agents State This is a backup slide in case we cannot do the live demo.

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents State This is a backup slide in case we cannot do the live demo.

### P63 — Node

页面图：`slides/p063.png`（本地）｜飞书图文版 P063

> 讲义文字（节选）：CS329Z: Engineering AI Agents Node This is a backup slide in case we cannot do the live demo.

**出现 1 · 45:06–46:02**（文本对齐）

- **本页讲解**：[45:06] So I'm going to say I need an extract node, which [45:09] will take the state, and it will add this details thing. [45:13] So I have email, which will already be in the state, [45:15] so I'll use that. [45:17] And then I will write details. [45:18] And the Lang chain engine will look at this and say, [45:22] OK, the only field that you touched was details, [45:24] so I will update the details field. [45:27] So this is what a node will look like. [45:29] And then I'm going to build the graph. [45:31] So I'll make a state graph builder. [45:33] I'll add an extract node, which just is this function. …（另有 12 句）
- **页前语境**：（无）
- **页后语境**：[46:02] and say we have a meeting scheduled for this Friday [46:04] and I'll run it. [46:06] And now you can see that the output is the state. [46:11] So the state is the email and now the details, [46:14] which all the extracted details go here. [46:18] Okay, so I know I went a little quicker here. [46:20] Any questions about Lang graph?

**出现 2 · 46:29–46:56**（文本对齐）

- **本页讲解**：[46:27] would you make like an edge conditional? [46:29] Good question, which is exactly what we'll talk about [46:31] in just a second. [46:32] No, no, no, a good perfect question. [46:33] I like the transition. [46:34] Any other questions before I do that? [46:36] Yes. [46:36] What's the unique utility of land graph? [46:40] Yeah, what's the unique utility of land graph? [46:42] Why would we put it in this format? [46:43] It's about like the orchestration of the graph. [46:46] So like you can do things like, …（另有 4 句）
- **页前语境**：[46:06] And now you can see that the output is the state. [46:11] So the state is the email and now the details, [46:14] which all the extracted details go here. [46:18] Okay, so I know I went a little quicker here. [46:20] Any questions about Lang graph? [46:22] And I will do my best to answer them, [46:24] but I know DSpile a lot better than a Lang graph. [46:26] Yes.
- **页后语境**：[46:56] going to be a nice way to think of a problem. [46:58] It's also good for distributed computing, too. [47:00] You could have each node operate on a different machine [47:02] and stuff like that. [47:04] So there's some perks like that, essentially. [47:08] So does Langgraph produce this graph for you, [47:10] or does the user need to put it in? [47:13] So the question is, does Langgraph produce this graph [47:15] for you, or does the user need to put it in?

### P64 — Graph · This is a backup slide in case we cannot do th

页面图：`slides/p064.png`（本地）｜飞书图文版 P064

> 讲义文字（节选）：CS329Z: Engineering AI Agents Graph This is a backup slide in case we cannot do the live demo.

**出现 1 · 47:23–47:52**（文本对齐）

- **本页讲解**：[47:23] So you have to do everything I did here. [47:25] you have to do when you're using lane graph. [47:27] And then it depends on, I guess, to ask you a question, [47:31] do you consider the user to be the person writing code [47:34] with lane graph, or the person using your agent system? [47:38] The latter person using your system, then, no, [47:41] they don't have to touch this graph or anything like that. [47:43] You know, just hand off your output, [47:44] and it'll run through the graph and stuff like that. [47:48] OK, so conditional edges. [47:51] So now I'm going to define this calendar state, which
- **页前语境**：[47:02] and stuff like that. [47:04] So there's some perks like that, essentially. [47:08] So does Langgraph produce this graph for you, [47:10] or does the user need to put it in? [47:13] So the question is, does Langgraph produce this graph [47:15] for you, or does the user need to put it in? [47:17] I guess the way I would think about it [47:19] is that you define the graph in Langgraph.
- **页后语境**：[47:56] is going to be the emoji and the status. [47:59] So we're building a new graph. [48:00] here, this has a new state to it. [48:03] And I'm going to create nodes. [48:05] So pick emoji is going to be a node on this graph. [48:08] And add to calendar is going to be a node on this graph.

### P65 — Graph · This is a backup slide in case we cannot do th

页面图：`slides/p065.png`（本地）｜飞书图文版 P065

> 讲义文字（节选）：CS329Z: Engineering AI Agents Graph This is a backup slide in case we cannot do the live demo.

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Graph This is a backup slide in case we cannot do the live demo.

### P66 — Conditional Edges and Workflows

页面图：`slides/p066.png`（本地）｜飞书图文版 P066

> 讲义文字（节选）：CS329Z: Engineering AI Agents Conditional Edges and Workflows This is a backup slide in case we cannot do the live demo.

**出现 1 · 49:14–49:42**（文本对齐）

- **本页讲解**：[49:14] and add to calendar node. [49:16] And our edges are going to be, we're going to start, [49:18] go straight to extract. [49:19] We'll add a conditional edge that goes from extract [49:22] to the route, which is this function that we defined. [49:26] And now we will go from pick emoji to add to calendar [49:29] and from add to calendar to end. [49:31] And I think the easiest thing to do is just [49:33] look at what this looks like. [49:35] This is the state machine that we've built. [49:37] So we always extract. [49:39] If we have an event, we pick emoji added to calendar. …（另有 1 句）
- **页前语境**：[48:52] Because remember that logic that we wrote in Python earlier, [48:55] where we tried to extract the event. [48:56] If we didn't get an event, we say no event. [48:59] If we do, we pick an emoji and we add it to the calendar. [49:01] So we're writing that same program here. [49:03] And so we say pick emoji. [49:05] If we have one, otherwise, route straight to the end. [49:07] And so this is now a conditional edge. [49:09] And we can build the graph where we say we're [49:12] going to add an extract node, a pick emoji node,
- **页后语境**：[49:44] Does this make sense? [49:49] So now I'm going to invoke this. [49:50] And I'm going to say the dentist appointment confirmed [49:55] for this time. [49:56] And then this was added to the calendar. [49:58] And if you remember our calendar, it should be over here.

### P67 — State

页面图：`slides/p067.png`（本地）｜飞书图文版 P067

> 讲义文字（节选）：CS329Z: Engineering AI Agents State This is a backup slide in case we cannot do the live demo.

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents State This is a backup slide in case we cannot do the live demo.

### P68 — Nodes

页面图：`slides/p068.png`（本地）｜飞书图文版 P068

> 讲义文字（节选）：CS329Z: Engineering AI Agents Nodes This is a backup slide in case we cannot do the live demo.

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Nodes This is a backup slide in case we cannot do the live demo.

### P69 — Conditional Edge

页面图：`slides/p069.png`（本地）｜飞书图文版 P069

> 讲义文字（节选）：CS329Z: Engineering AI Agents Conditional Edge This is a backup slide in case we cannot do the live demo.

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Conditional Edge This is a backup slide in case we cannot do the live demo.

### P70 — Graph · This is a backup slide in case we cannot do th

页面图：`slides/p070.png`（本地）｜飞书图文版 P070

> 讲义文字（节选）：CS329Z: Engineering AI Agents Graph This is a backup slide in case we cannot do the live demo.

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Graph This is a backup slide in case we cannot do the live demo.

### P71 — Graph · This is a backup slide in case we cannot do th

页面图：`slides/p071.png`（本地）｜飞书图文版 P071

> 讲义文字（节选）：CS329Z: Engineering AI Agents Graph This is a backup slide in case we cannot do the live demo.

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Graph This is a backup slide in case we cannot do the live demo.

### P72 — Graph · This is a backup slide in case we cannot do th

页面图：`slides/p072.png`（本地）｜飞书图文版 P072

> 讲义文字（节选）：CS329Z: Engineering AI Agents Graph This is a backup slide in case we cannot do the live demo.

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Graph This is a backup slide in case we cannot do the live demo.

### P73 — This is a backup slide in case we cannot do the live demo. · Agents

页面图：`slides/p073.png`（本地）｜飞书图文版 P073

> 讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Agents

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Agents

### P74 — Agents

页面图：`slides/p074.png`（本地）｜飞书图文版 P074

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agents This is a backup slide in case we cannot do the live demo.

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Agents This is a backup slide in case we cannot do the live demo.

### P75 — Agents

页面图：`slides/p075.png`（本地）｜飞书图文版 P075

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agents This is a backup slide in case we cannot do the live demo.

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Agents This is a backup slide in case we cannot do the live demo.

### P76 — LangGraph Summary

页面图：`slides/p076.png`（本地）｜飞书图文版 P076

> 讲义文字（节选）：CS329Z: Engineering AI Agents LangGraph Summary • LangGraph operates on shared state over a Graph  • Nodes read and write to the state  • Edges define the control flow between the nodes  • Some edges can be conditional (to enable branching workflows)  • LangGraph has built-in tooling to create agent

**出现 1 · 54:44–54:58**（置信距离 1）

- **本页讲解**：[54:43] Okay, so, land graph summary. [54:46] Land graph operates on the shared state over a graph. [54:50] Nodes will read and write to the state. [54:51] Edges define the control flow, [54:53] and some edges can be conditional, [54:54] and then we have built-in tooling to create agents. [54:58] So the recap is that workflows will compose model calls,
- **页前语境**：[54:23] And I think that's what fits the use case you're describing. [54:27] I don't know the details on that, [54:30] but I believe it is possible, yeah. [54:32] Cool, let's get back to the slides, [54:35] because I spent, I think it was valuable, [54:36] because I feel hopefully we all learned [54:38] a lot about how to write these things, [54:39] but I do have a lot more slides, [54:41] so let's go to the slides.
- **页后语境**：（无）

### P77 — Recap · …

页面图：`slides/p077.png`（本地）｜飞书图文版 P077

> 讲义文字（节选）：CS329Z: Engineering AI Agents Recap … • Workflows compose model calls, tools, and  program logic into a larger AI system.  • Frameworks expose different abstractions:  DSPy uses signatures and modules;  LangGraph uses state, nodes, and edges.  • We design the control flow and choose  where the model

**出现 1 · 54:58–55:28**（置信距离 5）

- **本页讲解**：[54:58] So the recap is that workflows will compose model calls, [55:01] tools, program logic into larger AI systems. [55:04] The frameworks expose different abstractions. [55:06] So DSPy has signatures and modules. [55:08] Landgraph has the states, nodes, edges. [55:11] But you can use them to solve the same problems. [55:14] Or you could compose them and use [55:16] the strengths of both of them. [55:18] So we design the control flow and choose [55:20] where the model makes decisions within this. [55:22] And improvement is going to require data and evaluation. [55:26] So DSPI makes this explicit through the optimizers.
- **页前语境**：（无）
- **页后语境**：[55:28] But even if you were optimizing the system yourself by hand [55:31] and redesigning the system, you still want that data and evaluations to do that. [55:36] Now we're going to talk about open source agent harnesses. [55:38] This is actually a relatively quick section. [55:41] And if it's taking too long, I may skip some of these. [55:44] But basically, now you are here in the framework landscape.

### P78 — Open Source Agent Harnesses

页面图：`slides/p078.png`（本地）｜飞书图文版 P078

> 讲义文字（节选）：CS329Z: Engineering AI Agents Open Source Agent Harnesses “Engineer” Agents? Workflows Agent Harnesses Orchestration Best Practices

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Open Source Agent Harnesses “Engineer” Agents? Workflows Agent Harnesses Orchestration Best Practices

### P79 — Framework Landscape · Model

页面图：`slides/p079.png`（本地）｜飞书图文版 P079

> 讲义文字（节选）：CS329Z: Engineering AI Agents Framework Landscape Model Workflow or  Compound AI System Agent Small part of  a larger  system Logic and  Orchestration  Lies in the  Program Control flow  is role of the  AI Model OpenAI API Anthropic API … … … Reliability:  … Observability:  … , , ,

**出现 1 · 55:44–55:52**（置信距离 2）

- **本页讲解**：[55:44] But basically, now you are here in the framework landscape. [55:48] So these are pre-built agents, essentially. [55:52] And so what is an agent harness?
- **页前语境**：[55:26] So DSPI makes this explicit through the optimizers. [55:28] But even if you were optimizing the system yourself by hand [55:31] and redesigning the system, you still want that data and evaluations to do that. [55:36] Now we're going to talk about open source agent harnesses. [55:38] This is actually a relatively quick section. [55:41] And if it's taking too long, I may skip some of these.
- **页后语境**：（无）

### P80 — What is an Agent Harness?

页面图：`slides/p080.png`（本地）｜飞书图文版 P080

> 讲义文字（节选）：CS329Z: Engineering AI Agents What is an Agent Harness? Image Credit: CS329Z Lecture 1  Introduction — What Are Agentic Systems?

**出现 1 · 55:52–56:18**（置信距离 3）

- **本页讲解**：[55:52] And so what is an agent harness? [55:55] This comes from lecture one. [55:56] So I think I'm thinking of DS5D introduced [56:02] what an agent looks like, whereas planning and reasoning, [56:06] memory, tools, all these things. [56:08] Everything except for your external environment [56:11] is what you would consider the agent harness. [56:13] So it's like things that are built around the LLM [56:15] to make the agent work. [56:17] And what differentiates these different agent harnesses?
- **页前语境**：（无）
- **页后语境**：（无）

### P81 — What differentiates Agent Harnesses?

页面图：`slides/p081.png`（本地）｜飞书图文版 P081

> 讲义文字（节选）：CS329Z: Engineering AI Agents What differentiates Agent Harnesses? • Building an agent involves design choices: tools, memory, context  management, and execution.  • Different harnesses make different tradeoffs to suit their tasks and operating  environments.  • A good harness balances task success,

**出现 1 · 56:18–56:48**（置信距离 5）

- **本页讲解**：[56:17] And what differentiates these different agent harnesses? [56:21] Well, there's a lot of design choices. [56:23] the tools that you provide to the model, the memory [56:27] management, context management, how the tools are executed, [56:31] how the tool executions go back into the context [56:34] after the tool returns. [56:36] Different harnesses make different trade-offs, [56:39] and a good harness must balance the success on the task [56:42] at hand, the cost, the latency, what level of user control [56:46] there is, and this all depends on the use case. [56:48] Like Cloud Code, for instance, it matters of quite a bit
- **页前语境**：（无）
- **页后语境**：[56:51] how the user interacts with it. [56:53] But some agent harnesses that we'll discuss are really [56:56] meant to be just solving tasks and stuff like that. [56:58] So it actually doesn't matter how much the user is involved. [57:00] So the first one I'm going to talk about is Minisweagent.

### P82 — Mini SWE-Agent

页面图：`slides/p082.png`（本地）｜飞书图文版 P082

> 讲义文字（节选）：CS329Z: Engineering AI Agents Mini SWE-Agent • Does not have any tools other than bash  • Has a completely linear history — every step of the agent just appends to the  messages and that's it.  • Executes actions with subprocess.run — every action is completely  independent (as opposed to keeping a 

**出现 1 · 57:02–57:16**（置信距离 2）

- **本页讲解**：[57:00] So the first one I'm going to talk about is Minisweagent. [57:04] This one is very simple. [57:06] It doesn't have any tools other than Bash. [57:09] The history to the agent, so the context, [57:12] is built literally by just stacking everything [57:14] that is seen so you have a tool call,
- **页前语境**：[56:48] Like Cloud Code, for instance, it matters of quite a bit [56:51] how the user interacts with it. [56:53] But some agent harnesses that we'll discuss are really [56:56] meant to be just solving tasks and stuff like that. [56:58] So it actually doesn't matter how much the user is involved.
- **页后语境**：[57:16] you add it to the context. [57:18] You read a file, you add it to the context. [57:20] So there isn't like any super complicated context management. [57:23] It's just basically what you are familiar with, [57:25] like if you chat with chat2bt, [57:27] how it always adds to the conversation, [57:29] That's how it handles context in mini-sui-agent. [57:32] It executes actions with a sub-process.run, which

**出现 2 · 57:32–57:50**（置信距离 3）

- **本页讲解**：[57:32] It executes actions with a sub-process.run, which [57:35] means that instead of having a stateful shell, which is like [57:40] the agent writes something to the terminal, all of the [57:42] state is preserved the next time it writes to the [57:44] terminal, in mini-sui-agent is actually every single time [57:49] it's starting up a new terminal.
- **页前语境**：[57:14] that is seen so you have a tool call, [57:16] you add it to the context. [57:18] You read a file, you add it to the context. [57:20] So there isn't like any super complicated context management. [57:23] It's just basically what you are familiar with, [57:25] like if you chat with chat2bt, [57:27] how it always adds to the conversation, [57:29] That's how it handles context in mini-sui-agent.
- **页后语境**：[57:50] Which means you don't have to worry about all these [57:53] complicated things for evaluating agents with [57:55] Docker environments and stuff like that. [57:58] This is meant to be like a minimalist agent.

### P83 — Open Hands

页面图：`slides/p083.png`（本地）｜飞书图文版 P083

> 讲义文字（节选）：CS329Z: Engineering AI Agents Open Hands • Stores every step as an event — one JSON file per event on disk, and the  messages sent to the model are rebuilt from them each step.  • Keeps a persistent terminal — a tmux session, so cd, environment variables and  virtualenvs carry over between commands 

**出现 1 · 58:00–58:30**（置信距离 2）

- **本页讲解**：[57:58] This is meant to be like a minimalist agent. [58:00] We have open hands. [58:02] This is one where it stores every step as like this event [58:06] and then rebuilds the context from these events. [58:09] So it has like this whole look up of events [58:12] to put these together. [58:13] And so instead of that linear history, [58:15] this is like a more complicated way of managing the context. [58:18] In this case, it keeps the persistent terminal, [58:20] which is the contrast of mini-suite agent. [58:23] And it has like different ways of stopping itself [58:26] if it's failing. …（另有 2 句）
- **页前语境**：[57:49] it's starting up a new terminal. [57:50] Which means you don't have to worry about all these [57:53] complicated things for evaluating agents with [57:55] Docker environments and stuff like that.
- **页后语境**：（无）

### P84 — Pi Agent

页面图：`slides/p084.png`（本地）｜飞书图文版 P084

> 讲义文字（节选）：CS329Z: Engineering AI Agents Pi Agent • Has only four tools — read, write, edit, and bash, with a system prompt under  1,000 tokens.  • No permission system — it runs with whatever permissions you launched with.  • Stores history as a tree, not a list — you can go back to an earlier message and  br

**出现 1 · 58:30–58:44**（置信距离 6）

- **本页讲解**：[58:29] I mean, I think you get the idea, [58:31] like Pi agent is another simple one, [58:33] only has four tool calls, no permissions system. [58:37] This one stores the context history as a tree [58:40] instead of a list, very simple. [58:43] And then you probably heard of OpenClaw,
- **页前语境**：（无）
- **页后语境**：（无）

### P85 — Open Claw

页面图：`slides/p085.png`（本地）｜飞书图文版 P085

> 讲义文字（节选）：CS329Z: Engineering AI Agents Open Claw • Wakes itself up every 30 minutes — a heartbeat turn runs on a schedule, and  the agent replies NO_REPLY to stay silent.  • Runs as one long-lived Gateway — a single process owns all the chat channels.  • Builds its identity from Markdown files — AGENTS.md, S

**出现 1 · 58:44–59:20**（置信距离 4）

- **本页讲解**：[58:43] And then you probably heard of OpenClaw, [58:45] which is very mainstream. [58:51] People beyond the community of AI engineers [58:53] is something that people have set up [58:56] where like this is an agent that operates on your machine, [58:58] it wakes itself up every 30 minutes, [59:00] that's an interesting design decision. [59:02] It runs as like one long process where it's like consistently [59:07] coming back to the main agent that's running, [59:10] builds its own identity from these like markdown files, [59:13] stores memories every night. [59:15] So they tried to make like something kind of unique here. …（另有 2 句）
- **页前语境**：（无）
- **页后语境**：[59:22] was just to say like, these are design decisions [59:24] that go into an agent harness. [59:25] Like, there is no one way to build an agent harness. [59:28] And it's very interesting. [59:29] You can put a lot of trade-offs into what goes into it. [59:31] And it also does make a big difference.

### P86 — The Harness can make a big difference

页面图：`slides/p086.png`（本地）｜飞书图文版 P086

> 讲义文字（节选）：CS329Z: Engineering AI Agents The Harness can make a big difference Image Credit: https://arena.ai/blog/coding-agents-harness-tax

**出现 1 · 59:32–59:58**（置信距离 3）

- **本页讲解**：[59:31] And it also does make a big difference. [59:34] So I think I showed this figure before on lecture two. [59:39] But basically, this was showing that PyCodec's Cloud Code, [59:43] you run the models on it. [59:45] And the success rate on terminal bench, [59:46] which is this agent terminal benchmark evaluation, [59:50] changes based on which harness you use and which model. [59:54] So these are things to check and optimize for. [59:58] And then another interesting.
- **页前语境**：[59:20] So my point in showing you all of these [59:22] was just to say like, these are design decisions [59:24] that go into an agent harness. [59:25] Like, there is no one way to build an agent harness. [59:28] And it's very interesting. [59:29] You can put a lot of trade-offs into what goes into it.
- **页后语境**：（无）

### P87 — Meta-Harness

页面图：`slides/p087.png`（本地）｜飞书图文版 P087

> 讲义文字（节选）：CS329Z: Engineering AI Agents Meta-Harness Image Credit: https://arxiv.org/pdf/2603.28052

**出现 1 · 59:58–60:30**（置信距离 2）

- **本页讲解**：[59:58] And then another interesting. [60:00] type of harness, this one's from a research paper, is a meta harness. [60:05] And the idea here is like the LLM can write its own code to write its own harness. [60:12] And you can then basically optimize for downstream tasks. [60:15] So you have like, I want an agent that's really good at writing code for science. [60:20] And so you set up some evals, some science evals, and you say write your own harness [60:23] and it builds its own tools that's like, oh, I need tools that have to do with chemistry, [60:27] I need to build these things and stuff. [60:29] And they show that on terminal bench 2, which is the same benchmark I was showing on the
- **页前语境**：（无）
- **页后语境**：（无）

### P88 — Meta-Harness

页面图：`slides/p088.png`（本地）｜飞书图文版 P088

> 讲义文字（节选）：CS329Z: Engineering AI Agents Meta-Harness Image Credit: https://arxiv.org/pdf/2603.28052

**出现 1 · 60:30–60:56**（置信距离 0）

- **本页讲解**：[60:29] And they show that on terminal bench 2, which is the same benchmark I was showing on the [60:33] other side, it can evolve to make itself better at this task. [60:37] Although I would say comparisons between a meta harness and Claude code and stuff is [60:42] a little unfair because the way they do this is they look at tasks from terminal bench [60:45] and optimize it to be good at terminal bench, whereas Claude code is supposed to be good [60:49] at everything. [60:50] So take some of that with a grain of salt, but it's just an interesting research idea [60:54] I wanted to expose you all to. [60:56] So to bring it together, there's no one way to build an agent.
- **页前语境**：（无）
- **页后语境**：（无）

### P89 — Bringing it together

页面图：`slides/p089.png`（本地）｜飞书图文版 P089

> 讲义文字（节选）：CS329Z: Engineering AI Agents Bringing it together • There is no one way to build an agent.  • In this course you will be experimenting with all of these design decisions.  • Perhaps you can build the next popular agent harness :D

**出现 1 · 60:56–61:22**（置信距离 1）

- **本页讲解**：[60:56] So to bring it together, there's no one way to build an agent. [60:59] In this course, you'll be experimenting with the design [61:02] decisions, and that's what homework one is all about. [61:04] So you are building an agent harness for homework one, [61:07] and you will have to think about these things about how do you [61:08] manage context, what tools to expose, [61:11] although we tell you some required tools. [61:13] How do I handle memory? [61:14] All of these things will go into the agent harness. [61:16] And so hopefully you can build the next popular agent [61:19] harness if it's something you desire to do. [61:22] Any questions about that?
- **页前语境**：（无）
- **页后语境**：[61:25] Cool. [61:26] Oh, okay, yeah, one question. [61:30] Are there existing processes that actually uses, [61:34] like let's say, the part-on-cloud subscription credits [61:38] instead of doing individual body calls?

### P90 — Orchestration and Telemetry

页面图：`slides/p090.png`（本地）｜飞书图文版 P090

> 讲义文字（节选）：CS329Z: Engineering AI Agents Orchestration and Telemetry “Engineer” Agents? Workflows Agent Harnesses Orchestration Best Practices

**出现 1 · 77:08–77:14**（置信距离 8）

- **本页讲解**：[77:06] and I'll remain after for questions.
- **页前语境**：[77:02] that go along with using frameworks. [77:04] So that's the end of my presentation today,
- **页后语境**：（无）

### P91 — Framework Landscape · Model

页面图：`slides/p091.png`（本地）｜飞书图文版 P091

> 讲义文字（节选）：CS329Z: Engineering AI Agents Framework Landscape Model Workflow or  Compound AI System Agent Small part of  a larger  system Logic and  Orchestration  Lies in the  Program Control flow  is role of the  AI Model OpenAI API Anthropic API … … … Reliability:  … Observability:  … , , ,

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Framework Landscape Model Workflow or  Compound AI System Agent Small part of  a larger  system Logic and  Orchestration  Lies in the  Program Control

### P92 — Why is orchestration/telemetry needed?

页面图：`slides/p092.png`（本地）｜飞书图文版 P092

> 讲义文字（节选）：CS329Z: Engineering AI Agents Why is orchestration/telemetry needed? Image Credit: https://metr.org/time-horizons/

**出现 1 · 62:28–62:54**（置信距离 4）

- **本页讲解**：[62:27] And so why is orchestration and telemetry needed? [62:30] This is a plot that shows you LLM release state on the x-axis [62:35] and task duration on the y-axis. [62:37] And you can see that LLMs are solving longer and longer tasks. [62:40] Now, one thing that is important, if you look closely at this, [62:43] you'll notice this is human time on the y-axis, not model [62:47] time. [62:48] But you can imagine, these are things [62:50] that take a longer time to solve, too. [62:52] So we have models trying to solve longer and longer tasks.
- **页前语境**：（无）
- **页后语境**：（无）

### P93 — Why is orchestration/telemetry needed?

页面图：`slides/p093.png`（本地）｜飞书图文版 P093

> 讲义文字（节选）：CS329Z: Engineering AI Agents Why is orchestration/telemetry needed? • Agents run for long periods of time (although previous slides was “human- time”), and the infra supporting them must be reliable.  • It is useful to have logs and observability tools for debugging.  • These are hard taught lesson

**出现 1 · 62:54–63:18**（置信距离 4）

- **本页讲解**：[62:52] So we have models trying to solve longer and longer tasks. [62:55] So agents are running for long periods of time. [62:58] and so the infra supporting them must be reli- [63:00] viable, or else you're certainly going to fail the task [63:03] if the machine running the agent has some issue. [63:07] So it's useful to have logs and observability [63:10] for debugging these long running processes. [63:12] And this is also lessons that are taught from software [63:15] engineering that transfers over to agent engineering.
- **页前语境**：（无）
- **页后语境**：[63:18] So I'm going to talk about temporal. [63:22] And so temporal has your code on one side of this,

### P94 — （图示页）

页面图：`slides/p094.png`（本地）｜飞书图文版 P094

> 讲义文字（节选）：CS329Z: Engineering AI Agents

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents

### P95 — Temporal Execution Model · Your Code (Client)

页面图：`slides/p095.png`（本地）｜飞书图文版 P095

> 讲义文字（节选）：CS329Z: Engineering AI Agents Temporal Execution Model Your Code (Client) Activities are functional units that can fail.

**出现 1 · 63:22–63:36**（置信距离 5）

- **本页讲解**：[63:22] And so temporal has your code on one side of this, [63:27] and the server will be on the other. [63:29] And we have these activities, which are functional units that can fail. [63:34] And so we build workflows by linking these activities together.
- **页前语境**：[63:15] engineering that transfers over to agent engineering. [63:18] So I'm going to talk about temporal.
- **页后语境**：[63:39] And then you have workers.

### P96 — Temporal Execution Model · Your Code (Client)

页面图：`slides/p096.png`（本地）｜飞书图文版 P096

> 讲义文字（节选）：CS329Z: Engineering AI Agents Temporal Execution Model Your Code (Client) Activities are functional units that can fail. Workflows link activities together.

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Temporal Execution Model Your Code (Client) Activities are functional units that can fail. Workflows link activities together.

### P97 — Temporal Execution Model · Your Code (Client)

页面图：`slides/p097.png`（本地）｜飞书图文版 P097

> 讲义文字（节选）：CS329Z: Engineering AI Agents Temporal Execution Model Your Code (Client) Server Activities are functional units that can fail. Workflows link activities together. Activity  Workers Workflow  Workers Workers

**出现 1 · 63:40–63:50**（置信距离 2）

- **本页讲解**：[63:39] And then you have workers. [63:41] So every activity can have its own worker. [63:44] Every workflow can have its own worker. [63:47] And these are actually executing the code.
- **页前语境**：[63:34] And so we build workflows by linking these activities together.
- **页后语境**：（无）

### P98 — Temporal Execution Model · Your Code (Client)

页面图：`slides/p098.png`（本地）｜飞书图文版 P098

> 讲义文字（节选）：CS329Z: Engineering AI Agents Temporal Execution Model Your Code (Client) Server Activities are functional units that can fail. Workflows link activities together. Execution  History &  State Storage Activity Queue Workflow Queue Task Queue Activity  Workers Workflow  Workers Workers

**出现 1 · 63:50–64:02**（置信距离 1）

- **本页讲解**：[63:47] And these are actually executing the code. [63:50] And then on the server, you have a queue that says, OK, next I'm [63:53] going to dispatch to this worker and this worker based on everything [63:56] that you've linked together. [63:57] And it stores all the execution history and state. [64:00] So I think based on how much time we have,
- **页前语境**：（无）
- **页后语境**：[64:04] I think we have time to run the temporal code. [64:07] But maybe what I'll just quickly do is a quick demo. [64:10] I think if you want to learn how to use temporal, [64:13] it's a very, very popular tool. [64:14] I've spoken to many agent engineers that use this. [64:17] So I do recommend you take a look at this. [64:19] But I'm just going to run it and show you what the output is.

### P99 — Live Programming Demo

页面图：`slides/p099.png`（本地）｜飞书图文版 P099

> 讲义文字（节选）：CS329Z: Engineering AI Agents Live Programming Demo

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Live Programming Demo

### P100 — This is a backup slide in case we cannot do the live demo. · Durable Workflows

页面图：`slides/p100.png`（本地）｜飞书图文版 P100

> 讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Durable Workflows

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Durable Workflows

### P101 — Making a Durable Workflow: Activities

页面图：`slides/p101.png`（本地）｜飞书图文版 P101

> 讲义文字（节选）：CS329Z: Engineering AI Agents Making a Durable Workflow: Activities This is a backup slide in case we cannot do the live demo.

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Making a Durable Workflow: Activities This is a backup slide in case we cannot do the live demo.

### P102 — Making a Durable Workflow: Workflow

页面图：`slides/p102.png`（本地）｜飞书图文版 P102

> 讲义文字（节选）：CS329Z: Engineering AI Agents Making a Durable Workflow: Workflow This is a backup slide in case we cannot do the live demo.

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Making a Durable Workflow: Workflow This is a backup slide in case we cannot do the live demo.

### P103 — Making a Durable Workflow: Worker

页面图：`slides/p103.png`（本地）｜飞书图文版 P103

> 讲义文字（节选）：CS329Z: Engineering AI Agents Making a Durable Workflow: Worker This is a backup slide in case we cannot do the live demo.

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Making a Durable Workflow: Worker This is a backup slide in case we cannot do the live demo.

### P104 — Making a Durable Workflow: Run it

页面图：`slides/p104.png`（本地）｜飞书图文版 P104

> 讲义文字（节选）：CS329Z: Engineering AI Agents Making a Durable Workflow: Run it This is a backup slide in case we cannot do the live demo.

**出现 1 · 64:00–64:28**（文本对齐）

- **本页讲解**：[64:00] So I think based on how much time we have, [64:04] I think we have time to run the temporal code. [64:07] But maybe what I'll just quickly do is a quick demo. [64:10] I think if you want to learn how to use temporal, [64:13] it's a very, very popular tool. [64:14] I've spoken to many agent engineers that use this. [64:17] So I do recommend you take a look at this. [64:19] But I'm just going to run it and show you what the output is. [64:22] So essentially, I'll run these three things.
- **页前语境**：[63:47] And these are actually executing the code. [63:50] And then on the server, you have a queue that says, OK, next I'm [63:53] going to dispatch to this worker and this worker based on everything [63:56] that you've linked together. [63:57] And it stores all the execution history and state.
- **页后语境**：[64:28] I want to pull up the temporal server [64:30] so I can show you the observability aspect. [64:33] So suffice it to say, I rewrote the same program in temporal. [64:37] So if you're looking at it on your own time, [64:38] we did the same thing where we add events to the calendar. [64:42] And I'm going to go, I think, up at the top here, [64:45] I have a local host server that was set up for temporal.

### P105 — Making a Durable Workflow

页面图：`slides/p105.png`（本地）｜飞书图文版 P105

> 讲义文字（节选）：CS329Z: Engineering AI Agents Making a Durable Workflow This is a backup slide in case we cannot do the live demo.

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Making a Durable Workflow This is a backup slide in case we cannot do the live demo.

### P106 — Making a Durable Workflow

页面图：`slides/p106.png`（本地）｜飞书图文版 P106

> 讲义文字（节选）：CS329Z: Engineering AI Agents Making a Durable Workflow This is a backup slide in case we cannot do the live demo.

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Making a Durable Workflow This is a backup slide in case we cannot do the live demo.

### P107 — This is a backup slide in case we cannot do the live demo. · Retries

页面图：`slides/p107.png`（本地）｜飞书图文版 P107

> 讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Retries

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Retries

### P108 — Retrying Flaky Activities · This is a backup slide in case we cannot do th

页面图：`slides/p108.png`（本地）｜飞书图文版 P108

> 讲义文字（节选）：CS329Z: Engineering AI Agents Retrying Flaky Activities This is a backup slide in case we cannot do the live demo.

**出现 1 · 64:55–65:22**（文本对齐）

- **本页讲解**：[64:55] OK. [64:56] Should be local host 82.33. [64:59] So now I will go back here and open this up. [65:03] And so when I go here, you'll see the interface for temporal. [65:08] And you can see all the things that we ran. [65:11] And some of the things were like adding things [65:15] to the calendar under a flaky worker. [65:18] So you can imagine, let's say my pick emoji function fails every once [65:22] in a while.
- **页前语境**：[64:33] So suffice it to say, I rewrote the same program in temporal. [64:37] So if you're looking at it on your own time, [64:38] we did the same thing where we add events to the calendar. [64:42] And I'm going to go, I think, up at the top here, [64:45] I have a local host server that was set up for temporal. [64:50] So let me open this up and make [64:52] Should I have the correct port?
- **页后语境**：[65:24] I can look at this retry workflow, and you can see I [65:27] started by extracting the event. [65:28] And then I had to retry selecting the emoji three times [65:31] before I added it to the calendar, which took two [65:33] seconds, and then it finally did it. [65:36] And so you can do things like this to look at it and try to [65:38] debug, look through the event history, and see how the [65:42] time stamps of everything and how things executed.

### P109 — Retrying Flaky Activities · This is a backup slide in case we cannot do th

页面图：`slides/p109.png`（本地）｜飞书图文版 P109

> 讲义文字（节选）：CS329Z: Engineering AI Agents Retrying Flaky Activities This is a backup slide in case we cannot do the live demo.

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Retrying Flaky Activities This is a backup slide in case we cannot do the live demo.

### P110 — Retrying Flaky Activities · This is a backup slide in case we cannot do th

页面图：`slides/p110.png`（本地）｜飞书图文版 P110

> 讲义文字（节选）：CS329Z: Engineering AI Agents Retrying Flaky Activities This is a backup slide in case we cannot do the live demo.

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Retrying Flaky Activities This is a backup slide in case we cannot do the live demo.

### P111 — Retrying Flaky Activities · This is a backup slide in case we cannot do th

页面图：`slides/p111.png`（本地）｜飞书图文版 P111

> 讲义文字（节选）：CS329Z: Engineering AI Agents Retrying Flaky Activities This is a backup slide in case we cannot do the live demo.

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Retrying Flaky Activities This is a backup slide in case we cannot do the live demo.

### P112 — This is a backup slide in case we cannot do the live demo. · Server Based Orchestration

页面图：`slides/p112.png`（本地）｜飞书图文版 P112

> 讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Server Based Orchestration

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Server Based Orchestration

### P113 — Server Based Timing · This is a backup slide in case we cannot do th

页面图：`slides/p113.png`（本地）｜飞书图文版 P113

> 讲义文字（节选）：CS329Z: Engineering AI Agents Server Based Timing This is a backup slide in case we cannot do the live demo.

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Server Based Timing This is a backup slide in case we cannot do the live demo.

### P114 — Server Based Timing · This is a backup slide in case we cannot do th

页面图：`slides/p114.png`（本地）｜飞书图文版 P114

> 讲义文字（节选）：CS329Z: Engineering AI Agents Server Based Timing This is a backup slide in case we cannot do the live demo.

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Server Based Timing This is a backup slide in case we cannot do the live demo.

### P115 — Server Based Timing · This is a backup slide in case we cannot do th

页面图：`slides/p115.png`（本地）｜飞书图文版 P115

> 讲义文字（节选）：CS329Z: Engineering AI Agents Server Based Timing This is a backup slide in case we cannot do the live demo.

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Server Based Timing This is a backup slide in case we cannot do the live demo.

### P116 — Server Based Timing · This is a backup slide in case we cannot do th

页面图：`slides/p116.png`（本地）｜飞书图文版 P116

> 讲义文字（节选）：CS329Z: Engineering AI Agents Server Based Timing This is a backup slide in case we cannot do the live demo.

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Server Based Timing This is a backup slide in case we cannot do the live demo.

### P117 — Server Based Timing · This is a backup slide in case we cannot do th

页面图：`slides/p117.png`（本地）｜飞书图文版 P117

> 讲义文字（节选）：CS329Z: Engineering AI Agents Server Based Timing This is a backup slide in case we cannot do the live demo.

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Server Based Timing This is a backup slide in case we cannot do the live demo.

### P118 — Additional Observability Frameworks

页面图：`slides/p118.png`（本地）｜飞书图文版 P118

> 讲义文字（节选）：CS329Z: Engineering AI Agents Additional Observability Frameworks

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Additional Observability Frameworks

### P119 — MLFlow

页面图：`slides/p119.png`（本地）｜飞书图文版 P119

> 讲义文字（节选）：CS329Z: Engineering AI Agents MLFlow Image Credit: https://notebooks.databricks.com/devrel/mlflow/2024-11-27-dspy.html

**出现 1 · 66:17–66:34**（文本对齐）

- **本页讲解**：[66:13] But I think I want to make sure we finish talking about all the things I have prepared [66:17] for today, so I won't go through the code for temporal at the moment. [66:22] So the last topic here is, OK, I wanted [66:28] to talk about the different observability frameworks. [66:31] So essentially, we have other things like MLflow. [66:34] You can see these are all doing similar things.
- **页前语境**：[65:57] to clone the repo and try this out, or at least just [66:00] look at the code. [66:00] But you could see this is another example, I guess, of what a timeline will look like, [66:07] so how it extracted the event and different things to look at here.
- **页后语境**：[66:36] Like it's showing you the inputs and outputs. [66:38] You can look in and look at what actually executed. [66:42] We have Lang-Smith. [66:43] This one is related to the Lang-Graph ecosystem. [66:47] So it's for observing Lang-Graph programs especially. [66:51] but you can see it ran, you can see how many tokens it used,

**出现 2 · 66:32–66:42**（置信距离 5）

- **本页讲解**：[66:31] So essentially, we have other things like MLflow. [66:34] You can see these are all doing similar things. [66:36] Like it's showing you the inputs and outputs. [66:38] You can look in and look at what actually executed. [66:42] We have Lang-Smith.
- **页前语境**：[66:07] so how it extracted the event and different things to look at here. [66:13] But I think I want to make sure we finish talking about all the things I have prepared [66:17] for today, so I won't go through the code for temporal at the moment. [66:22] So the last topic here is, OK, I wanted [66:28] to talk about the different observability frameworks.
- **页后语境**：[66:43] This one is related to the Lang-Graph ecosystem. [66:47] So it's for observing Lang-Graph programs especially. [66:51] but you can see it ran, you can see how many tokens it used, [66:55] the latency, you can look at evaluation scores. [66:58] So these are all about debugging your system, [67:00] understanding your system better.

### P120 — LangSmith

页面图：`slides/p120.png`（本地）｜飞书图文版 P120

> 讲义文字（节选）：CS329Z: Engineering AI Agents LangSmith Image Credit: https://www.langchain.com/blog/announcing-langsmith

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents LangSmith Image Credit: https://www.langchain.com/blog/announcing-langsmith

### P121 — LangFuse

页面图：`slides/p121.png`（本地）｜飞书图文版 P121

> 讲义文字（节选）：CS329Z: Engineering AI Agents LangFuse Image Credit: https://langfuse.com/

**出现 1 · 67:00–67:12**（置信距离 6）

- **本页讲解**：[67:00] understanding your system better. [67:02] LengFuse is another one that you can use to measure [67:05] like look over time, like how reliable was your system, [67:09] how expensive were things. [67:11] So these are just, this is the point
- **页前语境**：[66:42] We have Lang-Smith. [66:43] This one is related to the Lang-Graph ecosystem. [66:47] So it's for observing Lang-Graph programs especially. [66:51] but you can see it ran, you can see how many tokens it used, [66:55] the latency, you can look at evaluation scores. [66:58] So these are all about debugging your system,
- **页后语境**：[67:13] of the observability frameworks is to be able to look [67:16] and peer behind what is happening under the hood [67:20] and under your system.

### P122 — Recap · Orchestration keeps agents reliable

页面图：`slides/p122.png`（本地）｜飞书图文版 P122

> 讲义文字（节选）：CS329Z: Engineering AI Agents Recap • Orchestration keeps agents reliable  • Observability enables debugging and monitoring  • Pulling best practices and tools from software engineering will carry over into  agent engineering as well.  • Setting up evals, monitoring, durable execution, etc. is what 

**出现 1 · 67:22–67:44**（置信距离 1）

- **本页讲解**：[67:20] and under your system. [67:23] So the recap is, orchestration keeps agents reliable. [67:27] And observability enables debugging and monitoring. [67:30] We pull best practices and tools from software engineering, [67:33] and these carry over into agent engineering. [67:35] And then setting up the evals, monitoring, [67:38] durable execution, that's the things that [67:40] separate building agents from engineering agents.
- **页前语境**：[67:11] So these are just, this is the point [67:13] of the observability frameworks is to be able to look [67:16] and peer behind what is happening under the hood
- **页后语境**：[67:45] So last topic I want to talk about is just best practices. [67:48] And I felt this was important, so I [67:50] I did want to leave some time to talk about it. [67:52] But are there any questions? [67:54] I know, sorry, that we had to skip the code demo [67:56] for temporal. [67:56] Hopefully, it's interpretable at home if you want to. [68:03] Cool. [68:03] All right.

### P123 — Best Practices and Challenges

页面图：`slides/p123.png`（本地）｜飞书图文版 P123

> 讲义文字（节选）：CS329Z: Engineering AI Agents Best Practices and Challenges “Engineer” Agents? Workflows Agent Harnesses Orchestration Best Practices

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Best Practices and Challenges “Engineer” Agents? Workflows Agent Harnesses Orchestration Best Practices

### P124 — Keep it Simple

页面图：`slides/p124.png`（本地）｜飞书图文版 P124

> 讲义文字（节选）：CS329Z: Engineering AI Agents Keep it Simple Model Workflow or  Compound AI System Agent Small part of  a larger  system Logic and  Orchestration  Lies in the  Program Control flow  is role of the  AI Model • You might not always need to build an agent.  Sometimes a workflow is right for  the task. 

**出现 1 · 68:06–68:18**（置信距离 3）

- **本页讲解**：[68:04] So best practices, first of all, I would say keep it simple. [68:09] So you might not always need to build an agent [68:12] to solve your task. [68:14] You may want to actually build a workflow instead [68:17] or a compound system.
- **页前语境**：[67:45] So last topic I want to talk about is just best practices. [67:48] And I felt this was important, so I [67:50] I did want to leave some time to talk about it. [67:52] But are there any questions? [67:54] I know, sorry, that we had to skip the code demo [67:56] for temporal. [67:56] Hopefully, it's interpretable at home if you want to. [68:03] Cool. [68:03] All right.
- **页后语境**：[68:18] There's a lot more reliability and ability [68:22] to debug a system when you have a workflow. [68:25] And so if you have a very niche thing, like for all my emails, [68:29] I want them added to my calendar. [68:30] That is a case where I feel a workflow is a good fit. [68:34] Whereas if you have some more open-ended things like, [68:37] oh, I want an assistant to manage my calendar for me.

**出现 2 · 68:44–69:10**（置信距离 3）

- **本页讲解**：[68:43] Maybe then you do need to build an agentic system. [68:46] When you do build an agent, you [68:47] to think carefully about what tools you should [68:49] include in the agent. [68:52] And if you have a lot of data, you actually [68:55] might find yourself back all the way on the left. [68:58] It does depend on the task, like how many steps there are. [69:00] but sometimes you might find yourself wanting to have something where I just [69:04] have one input one output and it's a model that's been specifically trained [69:08] for this task. I think like an example could be some things around like
- **页前语境**：[68:22] to debug a system when you have a workflow. [68:25] And so if you have a very niche thing, like for all my emails, [68:29] I want them added to my calendar. [68:30] That is a case where I feel a workflow is a good fit. [68:34] Whereas if you have some more open-ended things like, [68:37] oh, I want an assistant to manage my calendar for me. [68:41] That's a little harder to find.
- **页后语境**：[69:14] information extraction or something like that instead of building a workflow that [69:16] like has multiple chain steps to extract a document, if you wanted to [69:20] fine-tune a model to be really good at extracting information from a document [69:24] like that might be a case where you find yourself all the way on the left [69:26] where you actually want to train a model if you have the data for it. [69:28] Another tip is to make failures observable and recoverable,

### P125 — Make Failures Observable and Recoverable

页面图：`slides/p125.png`（本地）｜飞书图文版 P125

> 讲义文字（节选）：CS329Z: Engineering AI Agents Make Failures Observable and Recoverable … • Trace model calls, tool calls, state changes,  and errors.  • Set timeouts, retry limits, and execution  budgets.  • Log outputs and diagnose failures.  • Monitor the state of your system. You can raise the error to the agent

**出现 1 · 69:30–70:22**（置信距离 1）

- **本页讲解**：[69:28] Another tip is to make failures observable and recoverable, [69:34] and this is where the observability frameworks come in. [69:36] So you should always be tracing the model calls, [69:38] tool calls, state changes, [69:40] errors, logging these somewhere. [69:42] You should be setting timeouts, [69:44] having retry limits, execution budgets, [69:47] log the outputs, diagnose failures, [69:49] and then just overall monitor the state of your system. [69:52] An example here is in Cloud Code, for instance. [69:56] This is what I mean by you, [69:58] One thing is you can raise the error to the agent to try again. …（另有 10 句）
- **页前语境**：[69:08] for this task. I think like an example could be some things around like [69:14] information extraction or something like that instead of building a workflow that [69:16] like has multiple chain steps to extract a document, if you wanted to [69:20] fine-tune a model to be really good at extracting information from a document [69:24] like that might be a case where you find yourself all the way on the left [69:26] where you actually want to train a model if you have the data for it.
- **页后语境**：（无）

### P126 — Example: Shepherd

页面图：`slides/p126.png`（本地）｜飞书图文版 P126

> 讲义文字（节选）：CS329Z: Engineering AI Agents Example: Shepherd Image Credit: https://arxiv.org/pdf/2605.10913

**出现 1 · 70:22–71:22**（置信距离 3）

- **本页讲解**：[70:20] So this is just a good practice. [70:22] An example of this is Shepard. [70:24] So this is, again, meta-harness. [70:26] I'm showing a research example, although this lecture [70:28] is very practical industry kind of focus. [70:30] But here's another research example. [70:33] So Shepard defines these meta agents, [70:36] which will do the observability layer for you. [70:40] So it's actually an agent that does the observability. [70:42] And you can have your agent that does a tool call. [70:44] It may have a bug. [70:46] The meta agent can intercept this and say, OK, try again. …（另有 10 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P127 — Run Evaluations

页面图：`slides/p127.png`（本地）｜飞书图文版 P127

> 讲义文字（节选）：CS329Z: Engineering AI Agents Run Evaluations • The best way to make design decisions is to ground  them in evals.  • Evaluations enable optimization  • Building a proper eval is one of the most important  steps when making an AI system.   • Choose your metrics wisely (accuracy, cost, latency,  etc.

**出现 1 · 71:22–72:58**（置信距离 1）

- **本页讲解**：[71:20] And that's the idea with this. [71:23] The next tip is to run evaluations. [71:26] So I think the best way to make design decisions [71:29] about your agent is to ground them in evals. [71:33] And evaluations enable optimization. [71:34] So earlier I showed you we can define data for a task [71:38] and we run an optimizer to make our system better [71:42] at that task. [71:43] This is all possible because we built an evaluation. [71:45] We had defined that exact match score for our email data [71:49] and now we can actually optimize on top of it. [71:52] So building a proper evaluation is one …（另有 23 句）
- **页前语境**：（无）
- **页后语境**：[72:59] One thing I'll mention is it can be tempting [73:01] to look at these headline benchmarks [73:04] that all the companies run their agents on [73:06] and say that's what I need to optimize for. [73:08] I would actually argue you should [73:10] focus on your custom domain. [73:12] So whatever you're trying to build, [73:13] in particular for your project or something, [73:15] if you're trying to build an agent that's really good [73:18] at helping you schedule your calendar.

### P128 — Run Evaluations

页面图：`slides/p128.png`（本地）｜飞书图文版 P128

> 讲义文字（节选）：CS329Z: Engineering AI Agents Run Evaluations Your Custom  Domain Eval! … Unless you are building a general coding agent harness or  testing a general agent system improvement, the standard  coding benchmarks are NOT what you should climb on.

**出现 1 · 73:32–73:48**（置信距离 3）

- **本页讲解**：[73:31] That's not what you're using your agent for. [73:33] Now, I have this caveat. [73:34] If you're building a general coding agent harness, [73:37] yes, these are the right benchmarks [73:38] because that's what the purpose of these benchmarks is. [73:41] But if you have a specific domain that you're optimizing for, [73:44] that's the type of eval that you should be running. [73:48] Last sort of point here is on challenges and limitations.
- **页前语境**：[73:12] So whatever you're trying to build, [73:13] in particular for your project or something, [73:15] if you're trying to build an agent that's really good [73:18] at helping you schedule your calendar. [73:22] I'm on this because that's what we just talked about. [73:25] then you should build a calendar eval. [73:27] Don't try to show that your agent is really good at sweetbench [73:30] because that's not what matters.
- **页后语境**：[73:53] So abstractions are lifting you further from the underlying system details. [73:58] I showed you this with PyTorch earlier. [74:00] Somebody who just learned PyTorch can write a neural network [74:04] without having to ever learn backpropagation. [74:06] But it's important sometimes to know backpropagation.

### P129 — Challenges / Limitations

页面图：`slides/p129.png`（本地）｜飞书图文版 P129

> 讲义文字（节选）：CS329Z: Engineering AI Agents Challenges / Limitations Image Credit: https://hamel.dev/blog/posts/prompt/ • Abstractions lift you further from the  underlying system details, so ensure you  know what is going on under the hood.  • When building a complex AI system it can be  challenging to identify 

**出现 1 · 74:16–75:33**（文本对齐）

- **本页讲解**：[74:13] and write code for an agent without having taken this class. [74:16] But hopefully, you should want to peer under the underlying system [74:21] and understand how it works. [74:23] And I think it's important because you [74:24] can build better systems when you really understand [74:26] what's going on. [74:27] And that is the point of this class. [74:29] So I guess you already understand this. [74:30] But it is an important limitation to bring up about frameworks. [74:33] Also, when building a complex AI system, [74:37] it can be challenging to identify where the failures come from. [74:40] So I showed you very simple systems today. …（另有 24 句）
- **页前语境**：[73:53] So abstractions are lifting you further from the underlying system details. [73:58] I showed you this with PyTorch earlier. [74:00] Somebody who just learned PyTorch can write a neural network [74:04] without having to ever learn backpropagation. [74:06] But it's important sometimes to know backpropagation. [74:09] And so similarly, you could use the frameworks I just showed you today
- **页后语境**：[75:33] And it's like, well, you should understand it. [75:35] Make sure you know what's actually happening. [75:37] Show me the prompt is the headline that the blog post had.

### P130 — Recap · Engineer Agents by Building -> Running -> Eval

页面图：`slides/p130.png`（本地）｜飞书图文版 P130

> 讲义文字（节选）：CS329Z: Engineering AI Agents Recap • Engineer Agents by Building -> Running -> Evaluating -> Improving.  The  engineering process is a cycle!  • Start simple and justify added complexity.  • Design for failure and recovery.  • Use evidence and evaluation to assess quality, cost, and latency.  • Ful

**出现 1 · 75:40–76:30**（置信距离 3）

- **本页讲解**：[75:37] Show me the prompt is the headline that the blog post had. [75:41] So to recap, you engineer AI agents [75:43] by building, running, evaluating, improving. [75:46] This is like a cycle here. [75:47] You build the agent. [75:48] You run the agent. [75:49] Run your evals. [75:50] Improve the agent. [75:51] And then just iterate on that. [75:53] Don't just think that the first system you build [75:55] is going to be the one that you should ship. [75:58] Start simple and justify any added complexity. …（另有 11 句）
- **页前语境**：[75:30] we have a framework that does this magic stuff with LMs. [75:33] And it's like, well, you should understand it. [75:35] Make sure you know what's actually happening.
- **页后语境**：[76:30] The same motivation I had for giving the lecture on LLMs, [76:33] we should understand how the system works. [76:35] Same applies here. [76:37] So in summary, today we talked about

### P131 — Summary

页面图：`slides/p131.png`（本地）｜飞书图文版 P131

> 讲义文字（节选）：CS329Z: Engineering AI Agents Summary “Engineer” Agents? Workflows Agent Harnesses Orchestration Best Practices

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Summary “Engineer” Agents? Workflows Agent Harnesses Orchestration Best Practices

### P132 — Summary

页面图：`slides/p132.png`（本地）｜飞书图文版 P132

> 讲义文字（节选）：CS329Z: Engineering AI Agents Summary • What does it mean to “Engineer” Agents?  • Frameworks for Workflows and Programs (DSPy, LangGraph)  • Open Source Agent Harnesses  • Orchestration and Telemetry (Temporal)  • Best Practices and Challenges

**出现 1 · 76:38–77:04**（置信距离 1）

- **本页讲解**：[76:37] So in summary, today we talked about [76:39] what does it mean to engineer agents. [76:41] We talked about frameworks for workflows and programs. [76:43] We spent a lot of time on DSPI, [76:45] so hopefully I've converted you all to be interested. [76:48] We talked about open source agent harnesses. [76:51] We briefly talked about orchestration and telemetry. [76:54] So if you're interested in more there, [76:55] I do recommend you check out the repo [76:57] and read the code yourself. [76:59] And then lastly, we went over the best practices and challenges [77:02] that go along with using frameworks.
- **页前语境**：[76:28] it might have been an underlying thing. [76:30] The same motivation I had for giving the lecture on LLMs, [76:33] we should understand how the system works. [76:35] Same applies here.
- **页后语境**：[77:04] So that's the end of my presentation today, [77:06] and I'll remain after for questions.

## 无投影时段（讲者镜头 / 白板）

### 04:48–05:08（0.3 分钟）

[04:46] together to complete a task. [04:48] There could be some sort of looping and control flow. [04:51] The main thing is that the control flow [04:52] lies in the program. [04:53] So you are writing what goes into the logic. [04:57] So we need to call the model three times. [05:00] We need to route to this model for this case, this model for the other case. [05:03] So you're writing a program that gets stepped through, [05:06] and the model is just a piece of that program. [05:08] And then finally, all the way to the right, we have agents.

### 08:08–08:58（0.8 分钟）

[08:05] But before I jump into it, any questions so far? [08:13] Yes. [08:14] It's interesting between the observability [08:17] and the reliability. [08:19] Yeah, yeah, that's a good question. [08:20] So the question is, what is the difference [08:22] between observability and reliability? [08:24] In practice, a lot of these things blend together. [08:27] So I'm creating a bit of a taxonomy [08:29] where there isn't necessarily one. [08:31] But the way I would draw the distinction [08:33] is that the observability is meant [08:35] to be about looking at what is happening and traces [08:39] and if there is errors and stuff like that. [08:41] It's surfacing it to you to go and fix it, [08:44] whereas the reliability tools, they do all of those things. [08:47] But on top of that, it's like, I [08:49] need to make sure that if this crashes, [08:50] it comes back online. [08:51] And it's automatically healing the system and stuff …（另有 3 句）

### 10:35–11:57（1.4 分钟）

[10:32] that we're going to refer back to today. [10:35] So this is going to be our external tool calling environment. [10:41] So the tools will be things like adding to the calendar, [10:43] deleting from the calendar, [10:44] or moving events around and stuff. [10:46] So this is just to make things [10:47] a little bit more visually interpretable [10:50] instead of just all text today. [10:52] But we'll come back to this library. [10:54] sorry, the calendar here. [10:57] So we're going to start with DSPY. [11:00] And within DSPY, we're going to start with signatures. [11:03] So right here, this is a signature. [11:06] And it's very simple. [11:07] I'll show you a class-based signature in a bit. [11:10] But this is extremely simple. [11:11] We're just defining the inputs and outputs. [11:13] We're saying the input to the model is going to be a message. [11:15] And the output will be a response. [11:18] And so this is like you can imagine a little chat …（另有 16 句）

### 12:24–12:56（0.5 分钟）

[12:20] sentiment, I can run this on I'm happy, I'm angry, I'm [12:24] confused, and we get positive, negative, negative. [12:28] But something's actually bad here. [12:30] I'll answer your question in a second. [12:31] I just want to point out what's bad. [12:32] Look, we've got positive, lowercase, negative, [12:35] uppercase, negative. [12:36] We didn't actually do a very strict way [12:38] of defining what we wanted the output to look like. [12:40] And I'm going to show you in a second how [12:42] we can make this more strict. [12:42] But there was a question. [12:44] I'm enforcing the signature because it's very good.

### 14:15–14:42（0.5 分钟）

[14:12] is positive, negative, neutral. [14:15] And here I'm actually also adding comma here which says like we want another output and [14:20] we want a confidence which is a float. [14:23] And you could also do things to specify that I want a float between like X and Y and stuff [14:27] like that. [14:29] But now if I run this, we get these predictions which says sentiment positive with confidence [14:35] 0.98, sentiment negative 0.9. [14:38] So you get this structured output here.

### 15:11–19:28（4.3 分钟）

[15:06] And then dspy parses this back into the prediction [15:11] that you can actually use. [15:13] Any questions about how this works or what's going on here? [15:17] Yes? [15:22] Will it catch that and then force it, like, [15:25] repeat until it gets something valid? [15:27] Yeah, the question is, if ELM does not follow the prompt, [15:30] will it catch it and repeat? [15:31] And how does it handle that? [15:32] Yes. [15:33] So the adapters built into DSPy have fallbacks. [15:37] So the chat is the first thing it tries. [15:38] This is considered the chat adapter. [15:41] If that fails, it has a JSON adapter. [15:43] You can also add custom adapters. [15:45] Eventually, if it just can't do it, it will error. [15:48] But yeah, it tries several things to get the output. [15:53] Any other questions? [15:56] Cool. [15:57] Then, all right. …（另有 84 句）

### 19:56–23:53（3.9 分钟）

[19:52] Last question. [19:56] You're like in a, like, the term is, um, OK. [20:00] The question is, like, is the, maybe, if I'm understanding correctly, [20:03] the question is, like, is the conversion from the signature [20:07] code to the prompt done by an LLM? [20:10] Or is it done deterministically? [20:11] The answer is that it's done deterministically. [20:15] Cool. [20:16] So modules, so sometimes you might want a different inference strategy [20:19] than the default predict that I showed you. [20:22] So here, I have a chain of thought. [20:25] And so all this does, I think it's easiest if I just show you. [20:29] This is the same signature, the extract event one [20:31] that we just defined. [20:32] And we're going to run this with a chain of thought instead of predict. [20:36] And you'll see that it added this reasoning. [20:39] The order here kind of matters, actually. [20:41] So the prediction, the first thing it produced [20:43] was reasoning to say, OK, the email stated this, this, this, this, [20:47] all of these details. …（另有 72 句）

### 24:19–41:08（16.8 分钟）

[24:19] it's important that you call it a forward pass. [24:22] This is kind of similar, inspired by PyTorch. [24:25] And so we're going to say the input is going to be an email. [24:29] And the output will be a dspy.prediction. [24:32] And so first thing we're going to do [24:34] is extract from the email to get these details. [24:36] And so we call this module here, self.extract, with an email. [24:40] And remember, this will return the date, the time, the name. [24:43] And so what we're going to say is, if the event name is none, [24:48] or the date is none, or we don't have a start time, [24:52] we'll just say, well, this is like, you could probably [24:54] poke holes in my code here, but this is not something [24:57] about the library. [24:57] This is like, I've made the decision. [24:58] If I don't have the date, time, and name, [25:00] I can't put it on my calendar. [25:01] And so we're going to say, we're going to return event is none, [25:05] and the status was no event was found in the email. [25:09] If there was, so this is just Python, right? [25:11] So if there was an event found in the email, …（另有 381 句）

### 42:04–42:24（0.3 分钟）

[42:04] Cool. [42:04] Any final questions about dspy? [42:09] Yes. [42:11] For the optimizer, what is the model J can use? [42:14] You specify it. [42:15] You specify a teacher model for the optimizer. [42:17] In this case, I use GPT 5.4. [42:20] Cool. [42:21] So we're going to talk about land graph now. [42:23] So this is an outline of what a land graph workflow looks like.

### 46:02–46:29（0.5 分钟）

[45:59] So I can invoke the graph on an email [46:02] and say we have a meeting scheduled for this Friday [46:04] and I'll run it. [46:06] And now you can see that the output is the state. [46:11] So the state is the email and now the details, [46:14] which all the extracted details go here. [46:18] Okay, so I know I went a little quicker here. [46:20] Any questions about Lang graph? [46:22] And I will do my best to answer them, [46:24] but I know DSpile a lot better than a Lang graph. [46:26] Yes. [46:27] would you make like an edge conditional?

### 46:56–47:23（0.4 分钟）

[46:54] And so I know like, I think it's like state machines [46:56] going to be a nice way to think of a problem. [46:58] It's also good for distributed computing, too. [47:00] You could have each node operate on a different machine [47:02] and stuff like that. [47:04] So there's some perks like that, essentially. [47:08] So does Langgraph produce this graph for you, [47:10] or does the user need to put it in? [47:13] So the question is, does Langgraph produce this graph [47:15] for you, or does the user need to put it in? [47:17] I guess the way I would think about it [47:19] is that you define the graph in Langgraph. [47:23] So you have to do everything I did here.

### 47:52–49:14（1.4 分钟）

[47:51] So now I'm going to define this calendar state, which [47:56] is going to be the emoji and the status. [47:59] So we're building a new graph. [48:00] here, this has a new state to it. [48:03] And I'm going to create nodes. [48:05] So pick emoji is going to be a node on this graph. [48:08] And add to calendar is going to be a node on this graph. [48:12] And this will just be an LLM call to reply with the emoji. [48:16] And then this is going to be a call to have our tiny [48:19] calendar at an event. [48:21] So hopefully you remember what all the nodes do and how [48:23] that works. [48:24] And then to create a conditional edge, you [48:26] actually define a function. [48:27] And the function is going to, or a method. [48:30] I guess we're working in Python, so it's a method. [48:32] And we're going to say a route that takes a state as input. [48:36] And the output is going to be the name of the next node [48:41] that you should go to. [48:42] So if the state contains details, if it has an event name, date, and start …（另有 12 句）

### 49:42–54:44（5.0 分钟）

[49:42] Otherwise, we go straight to the end. [49:44] Does this make sense? [49:49] So now I'm going to invoke this. [49:50] And I'm going to say the dentist appointment confirmed [49:55] for this time. [49:56] And then this was added to the calendar. [49:58] And if you remember our calendar, it should be over here. [50:03] We've added a dentist appointment onto here. [50:05] Yeah. [50:06] What is the primary difference between line graph and DSPy? [50:10] Is it better for context management [50:12] because it uses graphs? [50:13] Yeah. [50:13] The question is, what is the primary difference [50:15] between line graph and DSPy? [50:17] I think DSPy is more built around this, [50:20] like write your control flow in Python, [50:23] sort of optimize your prompts. [50:27] So these are like the use cases that people come to DSPY for. [50:30] Lang graph is more about orchestrating, …（另有 97 句）

### 61:22–62:22（1.0 分钟）

[61:22] Any questions about that? [61:25] Cool. [61:26] Oh, okay, yeah, one question. [61:30] Are there existing processes that actually uses, [61:34] like let's say, the part-on-cloud subscription credits [61:38] instead of doing individual body calls? [61:42] Oh, good question. [61:43] Is there some that use your subscription [61:45] instead of using API calls? [61:50] Yeah, yeah. [61:52] I think this sort of works. [61:54] I think there are people that have set up stuff to do this. [61:58] It's maybe against the terms of service [62:00] of some of these providers, [62:01] so you have to be careful to read into that. [62:04] But I mean, a very simple answer to your question [62:06] is quad code, I mean, it works with your subscription [62:10] instead, but open harnesses, maybe not in a way [62:14] that abides by the terms of service, I guess. [62:18] Cool, I'm gonna talk quickly about …（另有 1 句）

### 64:28–64:55（0.5 分钟）

[64:28] I want to pull up the temporal server [64:30] so I can show you the observability aspect. [64:33] So suffice it to say, I rewrote the same program in temporal. [64:37] So if you're looking at it on your own time, [64:38] we did the same thing where we add events to the calendar. [64:42] And I'm going to go, I think, up at the top here, [64:45] I have a local host server that was set up for temporal. [64:50] So let me open this up and make [64:52] Should I have the correct port? [64:55] OK.

### 65:22–66:17（0.9 分钟）

[65:22] in a while. [65:24] I can look at this retry workflow, and you can see I [65:27] started by extracting the event. [65:28] And then I had to retry selecting the emoji three times [65:31] before I added it to the calendar, which took two [65:33] seconds, and then it finally did it. [65:36] And so you can do things like this to look at it and try to [65:38] debug, look through the event history, and see how the [65:42] time stamps of everything and how things executed. [65:45] So this helps you observe what happened. [65:48] And also, it has these robust mechanisms built in to retry [65:52] when parts of the system fail. [65:54] So I encourage you, if you have some of your own time, [65:57] to clone the repo and try this out, or at least just [66:00] look at the code. [66:00] But you could see this is another example, I guess, of what a timeline will look like, [66:07] so how it extracted the event and different things to look at here. [66:13] But I think I want to make sure we finish talking about all the things I have prepared

### 67:44–68:06（0.4 分钟）

[67:40] separate building agents from engineering agents. [67:45] So last topic I want to talk about is just best practices. [67:48] And I felt this was important, so I [67:50] I did want to leave some time to talk about it. [67:52] But are there any questions? [67:54] I know, sorry, that we had to skip the code demo [67:56] for temporal. [67:56] Hopefully, it's interpretable at home if you want to. [68:03] Cool. [68:03] All right. [68:04] So best practices, first of all, I would say keep it simple.

### 68:18–68:44（0.4 分钟）

[68:17] or a compound system. [68:18] There's a lot more reliability and ability [68:22] to debug a system when you have a workflow. [68:25] And so if you have a very niche thing, like for all my emails, [68:29] I want them added to my calendar. [68:30] That is a case where I feel a workflow is a good fit. [68:34] Whereas if you have some more open-ended things like, [68:37] oh, I want an assistant to manage my calendar for me. [68:41] That's a little harder to find. [68:43] Maybe then you do need to build an agentic system.

### 69:10–69:30（0.3 分钟）

[69:08] for this task. I think like an example could be some things around like [69:14] information extraction or something like that instead of building a workflow that [69:16] like has multiple chain steps to extract a document, if you wanted to [69:20] fine-tune a model to be really good at extracting information from a document [69:24] like that might be a case where you find yourself all the way on the left [69:26] where you actually want to train a model if you have the data for it. [69:28] Another tip is to make failures observable and recoverable,

### 72:58–73:32（0.6 分钟）

[72:55] if you think it's always going to work a certain way. [72:59] One thing I'll mention is it can be tempting [73:01] to look at these headline benchmarks [73:04] that all the companies run their agents on [73:06] and say that's what I need to optimize for. [73:08] I would actually argue you should [73:10] focus on your custom domain. [73:12] So whatever you're trying to build, [73:13] in particular for your project or something, [73:15] if you're trying to build an agent that's really good [73:18] at helping you schedule your calendar. [73:22] I'm on this because that's what we just talked about. [73:25] then you should build a calendar eval. [73:27] Don't try to show that your agent is really good at sweetbench [73:30] because that's not what matters. [73:31] That's not what you're using your agent for.

### 73:48–74:16（0.5 分钟）

[73:48] Last sort of point here is on challenges and limitations. [73:53] So abstractions are lifting you further from the underlying system details. [73:58] I showed you this with PyTorch earlier. [74:00] Somebody who just learned PyTorch can write a neural network [74:04] without having to ever learn backpropagation. [74:06] But it's important sometimes to know backpropagation. [74:09] And so similarly, you could use the frameworks I just showed you today [74:13] and write code for an agent without having taken this class.
