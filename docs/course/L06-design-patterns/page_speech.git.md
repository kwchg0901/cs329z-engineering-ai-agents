# Agent Design Patterns and Scaffolds · 逐页讲稿对齐（初稿）

> 这是**全页底稿**，不是精讲章：每页一张讲义图、讲义原文，以及该页每次出现时的讲稿。
> 页前/页后只取相邻页面之间的空档，分别截断到 20s / 20s；ASR 原样保留，术语与数字需人工复核。
> 后续批注直接写在每页的“本页讲解”之后，不删原始对齐记录。

## 统计

| 指标 | 值 |
| --- | --- |
| 讲义页数 | 86 |
| 命中页 / 未命中页 | 71 / 15 |
| 页面出现次数 | 88 |
| 剔除的低质量命中 | 9 |
| 无投影时段 | 29 段 / 24.6 分钟 |

## 页面索引

| 页 | 标题 | 命中 | 首次出现 |
| --- | --- | --- | --- |
| P01 | Agent Design Patterns and Scaffolds | 0 | — |
| P02 | Announcements | 0 | — |
| P03 | （图示页） | 2 | [00:16](https://youtu.be/JC_pLC5EX_w?t=16) |
| P04 | Martin Fowler — author of “Patterns of Enterprise Application Architecture” | 1 | [00:52](https://youtu.be/JC_pLC5EX_w?t=52) |
| P05 | When building an agent system you | 1 | [01:12](https://youtu.be/JC_pLC5EX_w?t=72) |
| P06 | Learning Objectives | 1 | [01:26](https://youtu.be/JC_pLC5EX_w?t=86) |
| P07 | Lecture Overview | 1 | [01:56](https://youtu.be/JC_pLC5EX_w?t=116) |
| P08 | Review: Workflows and Agents | 0 | — |
| P09 | Where does the control flow lie? | 1 | [03:34](https://youtu.be/JC_pLC5EX_w?t=214) |
| P10 | Where does the control flow lie? | 1 | [04:24](https://youtu.be/JC_pLC5EX_w?t=264) |
| P11 | Workflows vs Agents (Example) | 1 | [05:02](https://youtu.be/JC_pLC5EX_w?t=302) |
| P12 | Workflows vs Agents | 1 | [05:22](https://youtu.be/JC_pLC5EX_w?t=322) |
| P13 | Workflow Design Patterns | 0 | — |
| P14 | Anthropic Workflow Taxonomy | 1 | [06:50](https://youtu.be/JC_pLC5EX_w?t=410) |
| P15 | Workflow Design Patterns | 1 | [06:58](https://youtu.be/JC_pLC5EX_w?t=418) |
| P16 | Prompt Chaining | 3 | [07:52](https://youtu.be/JC_pLC5EX_w?t=472) |
| P17 | Routing | 2 | [09:18](https://youtu.be/JC_pLC5EX_w?t=558) |
| P18 | Parallelization | 2 | [10:38](https://youtu.be/JC_pLC5EX_w?t=638) |
| P19 | Orchestrator-Workers | 2 | [12:12](https://youtu.be/JC_pLC5EX_w?t=732) |
| P20 | Evaluator-Optimizer | 1 | [13:24](https://youtu.be/JC_pLC5EX_w?t=804) |
| P21 | Composition of Workflow Patterns | 1 | [14:56](https://youtu.be/JC_pLC5EX_w?t=896) |
| P22 | Example: STORM | 1 | [15:18](https://youtu.be/JC_pLC5EX_w?t=918) |
| P23 | Example: STORM | 2 | [16:06](https://youtu.be/JC_pLC5EX_w?t=966) |
| P24 | Example: STORM | 6 | [17:46](https://youtu.be/JC_pLC5EX_w?t=1066) |
| P25 | Example: STORM | 1 | [24:16](https://youtu.be/JC_pLC5EX_w?t=1456) |
| P26 | Archon: An Architecture Search Framework for | 1 | [25:12](https://youtu.be/JC_pLC5EX_w?t=1512) |
| P27 | Archon | 2 | [27:36](https://youtu.be/JC_pLC5EX_w?t=1656) |
| P28 | Archon | 2 | [29:20](https://youtu.be/JC_pLC5EX_w?t=1760) |
| P29 | Archon | 1 | [32:50](https://youtu.be/JC_pLC5EX_w?t=1970) |
| P30 | Recap | 1 | [33:16](https://youtu.be/JC_pLC5EX_w?t=1996) |
| P31 | Agent Design Patterns: | 0 | — |
| P32 | Agents | 1 | [33:58](https://youtu.be/JC_pLC5EX_w?t=2038) |
| P33 | ReAct (2023) | 0 | — |
| P34 | ReAct: Reason + Act | 1 | [34:26](https://youtu.be/JC_pLC5EX_w?t=2066) |
| P35 | ReAct: Finetuning for Agents | 1 | [36:02](https://youtu.be/JC_pLC5EX_w?t=2162) |
| P36 | ReAct: Importance of Reasoning | 1 | [37:10](https://youtu.be/JC_pLC5EX_w?t=2230) |
| P37 | Reflexion (2023) | 1 | [37:40](https://youtu.be/JC_pLC5EX_w?t=2260) |
| P38 | Reflexion: Algorithm | 1 | [37:46](https://youtu.be/JC_pLC5EX_w?t=2266) |
| P39 | Reflexion: Example Trajectories | 1 | [39:04](https://youtu.be/JC_pLC5EX_w?t=2344) |
| P40 | Reflexion | 2 | [40:02](https://youtu.be/JC_pLC5EX_w?t=2402) |
| P41 | Limitations of Self-Reflection | 1 | [40:52](https://youtu.be/JC_pLC5EX_w?t=2452) |
| P42 | CRITIC (2024) | 1 | [44:38](https://youtu.be/JC_pLC5EX_w?t=2678) |
| P43 | CodeAct (2024) | 1 | [45:28](https://youtu.be/JC_pLC5EX_w?t=2728) |
| P44 | JSON Actions | 1 | [45:38](https://youtu.be/JC_pLC5EX_w?t=2738) |
| P45 | Code Actions | 1 | [46:48](https://youtu.be/JC_pLC5EX_w?t=2808) |
| P46 | CodeAct: More Accurate and More Efficient | 1 | [47:54](https://youtu.be/JC_pLC5EX_w?t=2874) |
| P47 | Planning then executing | 1 | [49:12](https://youtu.be/JC_pLC5EX_w?t=2952) |
| P48 | ReWOO: Reasoning WithOut Observation (2023) | 1 | [51:18](https://youtu.be/JC_pLC5EX_w?t=3078) |
| P49 | ReWOO | 1 | [51:58](https://youtu.be/JC_pLC5EX_w?t=3118) |
| P50 | LLMCompiler (2024) | 2 | [52:14](https://youtu.be/JC_pLC5EX_w?t=3134) |
| P51 | LLMCompiler | 1 | [52:44](https://youtu.be/JC_pLC5EX_w?t=3164) |
| P52 | LLMCompiler | 1 | [53:08](https://youtu.be/JC_pLC5EX_w?t=3188) |
| P53 | Recap | 0 | — |
| P54 | Recap | 1 | [54:36](https://youtu.be/JC_pLC5EX_w?t=3276) |
| P55 | Agent Design Patterns: | 0 | — |
| P56 | Agents: Context | 1 | [55:50](https://youtu.be/JC_pLC5EX_w?t=3350) |
| P57 | Context Engineering | 0 | — |
| P58 | （图示页） | 1 | [56:56](https://youtu.be/JC_pLC5EX_w?t=3416) |
| P59 | Context Engineering: Principles | 2 | [57:34](https://youtu.be/JC_pLC5EX_w?t=3454) |
| P60 | Context Management Patterns | 0 | — |
| P61 | Context Patterns Overview | 1 | [58:54](https://youtu.be/JC_pLC5EX_w?t=3534) |
| P62 | Persistent Event Log: OpenHands | 1 | [59:08](https://youtu.be/JC_pLC5EX_w?t=3548) |
| P63 | be changed.  The event log history can be immutable (append only). | 1 | [60:34](https://youtu.be/JC_pLC5EX_w?t=3634) |
| P64 | Memory Offloading: MemGPT | 1 | [62:00](https://youtu.be/JC_pLC5EX_w?t=3720) |
| P65 | Compaction | 1 | [63:24](https://youtu.be/JC_pLC5EX_w?t=3804) |
| P66 | Observation Masking | 1 | [64:44](https://youtu.be/JC_pLC5EX_w?t=3884) |
| P67 | Observation Masking | 1 | [65:38](https://youtu.be/JC_pLC5EX_w?t=3938) |
| P68 | Observation Masking | 1 | [66:44](https://youtu.be/JC_pLC5EX_w?t=4004) |
| P69 | Context Isolation | 1 | [67:34](https://youtu.be/JC_pLC5EX_w?t=4054) |
| P70 | Context Isolation: Progressive Disclosure | 1 | [68:22](https://youtu.be/JC_pLC5EX_w?t=4102) |
| P71 | Context Management | 1 | [69:22](https://youtu.be/JC_pLC5EX_w?t=4162) |
| P72 | Recap | 0 | — |
| P73 | Context Management Taxonomy | 1 | [71:16](https://youtu.be/JC_pLC5EX_w?t=4276) |
| P74 | Context Management Taxonomy | 1 | [71:44](https://youtu.be/JC_pLC5EX_w?t=4304) |
| P75 | Recap | 1 | [71:50](https://youtu.be/JC_pLC5EX_w?t=4310) |
| P76 | Case Study: Pi | 0 | — |
| P77 | Pi Minimalist Agent Harness | 0 | — |
| P78 | Pi Design Philosophy | 1 | [72:12](https://youtu.be/JC_pLC5EX_w?t=4332) |
| P79 | Pi Tools | 1 | [72:40](https://youtu.be/JC_pLC5EX_w?t=4360) |
| P80 | Pi Agent Loop | 1 | [73:12](https://youtu.be/JC_pLC5EX_w?t=4392) |
| P81 | Pi Context Management | 1 | [73:54](https://youtu.be/JC_pLC5EX_w?t=4434) |
| P82 | Pi Safety | 1 | [74:36](https://youtu.be/JC_pLC5EX_w?t=4476) |
| P83 | Recap | 1 | [74:56](https://youtu.be/JC_pLC5EX_w?t=4496) |
| P84 | Summary | 0 | — |
| P85 | Summary | 1 | [76:32](https://youtu.be/JC_pLC5EX_w?t=4592) |
| P86 | Remember to come to class Wednesday | 0 | — |

## 逐页对照

### P01 — Agent Design Patterns and Scaffolds

页面图：`slides/p001.png`（本地，不入库）｜飞书见全页底稿 P01

> 讲义文字（节选）：Agent Design Patterns and Scaffolds Diyi Yang, Michael Ryan, John Yang CS329Z: Engineering AI Agents

- 视频中**未稳定命中**该页，讲义文字（节选）：Agent Design Patterns and Scaffolds Diyi Yang, Michael Ryan, John Yang CS329Z: Engineering AI Agents

### P02 — Announcements

页面图：`slides/p002.png`（本地，不入库）｜飞书见全页底稿 P02

> 讲义文字（节选）：CS329Z: Engineering AI Agents Announcements • Google credit submissions are due ASAP.  Do this today if you haven’t  yet!  Details on Ed.  • Please be careful about ICLR submission format.  We will be mostly  lenient about this proposal, but will enforce for midpoint/final reports.  • Homework 1 is 

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Announcements • Google credit submissions are due ASAP.  Do this today if you haven’t  yet!  Details on Ed.  • Please be careful about ICLR submission

### P03 — （图示页）

页面图：`slides/p003.png`（本地，不入库）｜飞书见全页底稿 P03

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://refactoring.guru/design-patterns/singleton

**出现 1 · [00:16](https://youtu.be/JC_pLC5EX_w?t=16)–00:30**（置信距离 6）

- **本页讲解**：[00:13] Design patterns are pervasive in software engineering. [00:17] I have this textbook on the left. [00:19] I'm not sure how many of you had to read this textbook [00:21] in undergrad, but I had to take a course from this textbook. [00:24] And there's 23 design patterns that they list in software, 22, [00:29] something like that.
- **页前语境**：[00:05] Today's lecture is on agent design patterns and scaffolds. [00:08] So today, we're talking about design patterns. [00:11] And this is not something new to agents.
- **页后语境**：[00:30] And in software engineering, it's [00:31] very common to have these design patterns that [00:34] describe ways of writing good software for making [00:39] extensible code that people can understand and read and use [00:42] and build upon. [00:43] I put an example of a singleton, which is a software design

**出现 2 · [00:44](https://youtu.be/JC_pLC5EX_w?t=44)–00:52**（置信距离 7）

- **本页讲解**：[00:43] I put an example of a singleton, which is a software design [00:46] pattern on the right. [00:47] And we can have design patterns for building agent systems [00:50] as well. [00:51] But I have this quote to motivate us today.
- **页前语境**：[00:29] something like that. [00:30] And in software engineering, it's [00:31] very common to have these design patterns that [00:34] describe ways of writing good software for making [00:39] extensible code that people can understand and read and use [00:42] and build upon.
- **页后语境**：（无）

### P04 — Martin Fowler — author of “Patterns of Enterprise Application Architecture”

页面图：`slides/p004.png`（本地，不入库）｜飞书见全页底稿 P04

> 讲义文字（节选）：CS329Z: Engineering AI Agents Martin Fowler — author of “Patterns of Enterprise Application Architecture” “Patterns are half-baked—meaning you  always have to finish them yourself and  adapt them to your own environment.”

**出现 1 · [00:52](https://youtu.be/JC_pLC5EX_w?t=52)–01:04**（置信距离 3）

- **本页讲解**：[00:51] But I have this quote to motivate us today. [00:54] Patterns are half-baked, meaning you always [00:56] have to finish them yourself and adapt them [00:58] to your own environment. [00:59] So while patterns are going to be useful ways of thinking [01:01] about how we build agents and can guide your thought.
- **页前语境**：（无）
- **页后语境**：[01:05] Make sure that you're not reliant on these patterns. [01:08] So be creative, build on top of it. [01:10] But yeah, so today we're going to talk

### P05 — When building an agent system you

页面图：`slides/p005.png`（本地，不入库）｜飞书见全页底稿 P05

> 讲义文字（节选）：CS329Z: Engineering AI Agents When building an agent system you  must make many design decisions.  Today we’ll introduce design patterns.  In practice you will customize your  solutions.

**出现 1 · [01:12](https://youtu.be/JC_pLC5EX_w?t=72)–01:26**（置信距离 4）

- **本页讲解**：[01:10] But yeah, so today we're going to talk [01:12] about how when building an agent system, [01:15] you have to make a lot of design decisions. [01:17] Today we'll introduce design patterns [01:19] that will help you make these design decisions. [01:22] And in practice, you're going to have [01:23] to customize your own solutions. [01:25] So the learning objectives for today
- **页前语境**：[01:01] about how we build agents and can guide your thought. [01:05] Make sure that you're not reliant on these patterns. [01:08] So be creative, build on top of it.
- **页后语境**：（无）

### P06 — Learning Objectives

页面图：`slides/p006.png`（本地，不入库）｜飞书见全页底稿 P06

> 讲义文字（节选）：CS329Z: Engineering AI Agents Learning Objectives • Define common design patterns for workflows and agents.  • Compare and Contrast different design patterns for context  management for agents.  • Analyze the design decisions present in a production agent harness  (e.g. Pi)

**出现 1 · [01:26](https://youtu.be/JC_pLC5EX_w?t=86)–01:50**（置信距离 0）

- **本页讲解**：[01:25] So the learning objectives for today [01:27] are to define common design patterns for both workflows [01:32] and agents. [01:32] So we'll do a quick review from last lecture where [01:35] we talked about the distinctions there. [01:37] We're going to compare and contrast different design patterns [01:40] for context management for agents. [01:42] And then we're going to finish by analyzing the design decisions [01:45] present in a production agent harness, which is PI. [01:50] And PI is nice because it's very extensible.
- **页前语境**：（无）
- **页后语境**：[01:51] So a lot of open source agents build on top of it. [01:55] So the topics we're going to cover today,

### P07 — Lecture Overview

页面图：`slides/p007.png`（本地，不入库）｜飞书见全页底稿 P07

> 讲义文字（节选）：CS329Z: Engineering AI Agents Lecture Overview • Review: Workflows vs Agents (5 minutes)  • Workflow Design Patterns (15 minutes)  • Agent Design Patterns: Reasoning/Acting (20 minutes)  • Agent Design Patterns: Context (20 minutes)  • Case Study: Pi (10 minutes)

**出现 1 · [01:56](https://youtu.be/JC_pLC5EX_w?t=116)–02:30**（置信距离 5）

- **本页讲解**：[01:55] So the topics we're going to cover today, [01:57] we're going to start with a review on what the difference between workflows [02:01] and agents are, which we covered last time. [02:03] So we're only going to do a quick five-minute review there. [02:06] We're going to spend 15 minutes on workflow design patterns, [02:09] talking about the ways that you can engineer workflows and some practices [02:13] that people have developed for that. [02:15] Then we're going to go into two sections on agent design patterns, [02:18] so reasoning and acting and how you can build designs around that. [02:22] And then also context management, which is a critical part of building [02:26] modern AI systems, agent systems. [02:29] And then, like I said, we're going to do a case study.
- **页前语境**：[01:50] And PI is nice because it's very extensible. [01:51] So a lot of open source agents build on top of it.
- **页后语境**：[02:31] Any questions about the lecture overview today? [02:36] Yes? [02:37] Or are there generally specific customers every time? [02:40] Are there areas that you kind of don't? [02:43] Just because it's not, it will irritate everyone [02:45] and make it less understandable? [02:47] Yeah, this is a good question. [02:49] The question is, like I mentioned,

### P08 — Review: Workflows and Agents

页面图：`slides/p008.png`（本地，不入库）｜飞书见全页底稿 P08

> 讲义文字（节选）：CS329Z: Engineering AI Agents Review: Workflows and Agents Workflows vs Agents Workflow Designs Reasoning Designs Context Designs Case Study

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Review: Workflows and Agents Workflows vs Agents Workflow Designs Reasoning Designs Context Designs Case Study

### P09 — Where does the control flow lie?

页面图：`slides/p009.png`（本地，不入库）｜飞书见全页底稿 P09

> 讲义文字（节选）：CS329Z: Engineering AI Agents Where does the control flow lie? Model Workflow or  Compound AI System Agent Small part of  a larger  system Logic and  Orchestration  Lies in the  Program Control flow  is role of the  AI Model GPT-6 Sol  Claude Fable 5.1 Ex)  Email Categorizer  News feed summarizer Ex

**出现 1 · [03:34](https://youtu.be/JC_pLC5EX_w?t=214)–04:24**（置信距离 2）

- **本页讲解**：[03:33] So you'll recognize this from last lecture, this sort of spectrum, [03:38] where does the control flow lie? [03:40] And on the left, we have models. [03:42] In the middle, we have workflows. [03:44] And on the right, we have agents. [03:45] And the distinction is the model is a piece [03:48] that you call in the system, a workflow. [03:51] All of the logic and orchestration lies in the program code itself. [03:54] So we wrote some examples of that with our email last time, [03:58] parsing the email and adding it to the calendar. [04:00] And then all the way on the right here, agents, [04:03] the control flow is a responsibility of the AI model. …（另有 9 句）
- **页前语境**：[03:11] And then MCPs are sort of growing as like a very common way [03:15] to do tool structure your tools. [03:19] So there is like some consistency there, [03:21] but I think because it's such a nascent area, [03:24] Things are evolving quite a bit. [03:25] Good question. [03:26] Any other questions before we get in? [03:29] Cool. [03:30] All right, we're going to start with our review on workflows and agents.
- **页后语境**：（无）

### P10 — Where does the control flow lie?

页面图：`slides/p010.png`（本地，不入库）｜飞书见全页底稿 P10

> 讲义文字（节选）：CS329Z: Engineering AI Agents Where does the control flow lie? Image Credit: https://www.langchain.com/blog/how-to- think-about-agent-frameworks • Workflows are more predictable than  agents because the control flow lies  in the program logic.  • Agents are more adaptable/flexible  than workflows be

**出现 1 · [04:24](https://youtu.be/JC_pLC5EX_w?t=264)–05:02**（置信距离 3）

- **本页讲解**：[04:23] And so where does the control flow lie? [04:25] I like this little sketched plot from a blog I was reading. [04:29] You can see on the y-axis, we have predictability. [04:31] On the x-axis, we have agency, which [04:34] I think you can define as this idea of where the control flow [04:38] lies or the flexibility of the system to take actions. [04:42] And you can see workflows are these more predictable systems [04:45] than agents because the control flow is in the program logic. [04:48] So you specifically define what's going to happen. [04:51] But agents are more adaptable, flexible, [04:54] because the control flow lies in the LOM. [04:56] But then that also makes it less predictable and harder …（另有 2 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P11 — Workflows vs Agents (Example)

页面图：`slides/p011.png`（本地，不入库）｜飞书见全页底稿 P11

> 讲义文字（节选）：CS329Z: Engineering AI Agents Workflows vs Agents (Example)

**出现 1 · [05:02](https://youtu.be/JC_pLC5EX_w?t=302)–05:22**（置信距离 3）

- **本页讲解**：[05:01] So I have this example from last lecture. [05:05] If you remember, we started by we had an email. [05:07] We extracted out the events. [05:09] We picked an emoji, and we added it to our calendar. [05:11] And that's an example of a workflow. [05:13] And then an agent, we have the model constantly calling tools [05:17] and getting the observations back from those tools [05:20] and calling more tools until it decides that it's done.
- **页前语境**：（无）
- **页后语境**：（无）

### P12 — Workflows vs Agents

页面图：`slides/p012.png`（本地，不入库）｜飞书见全页底稿 P12

> 讲义文字（节选）：CS329Z: Engineering AI Agents Workflows vs Agents Workflows Agents Control Flow Code LLM Adaptation Fixed (programmed) branches,  routes, and loops Chooses next step based on  observations Best Fit Tasks with a clear, repeatable  structure Tasks requiring exploration and  flexible decisions Example 

**出现 1 · [05:22](https://youtu.be/JC_pLC5EX_w?t=322)–06:28**（置信距离 4）

- **本页讲解**：[05:20] and calling more tools until it decides that it's done. [05:23] So here is this last little table [05:25] to summarize what the difference between workflows and agents are. [05:29] The control flow for a workflow lies in the code, [05:32] whereas for the agent, it lies within the LLM [05:35] to decide what tools to call, what to do next. [05:39] Adaptation workflows are these fixed programs [05:43] that may have branching and routing and looping like any other software [05:47] that you would write. [05:48] But instead, an agent can adapt and choose the next actions [05:52] based on its observations. [05:53] So you can imagine the control flow graph …（另有 15 句）
- **页前语境**：（无）
- **页后语境**：[06:29] Both of these are like this sort of like IT customer support [06:32] setting, but in one case, it's just looking up [06:34] the policy and replying. [06:36] In the other, it's actually going and solving the issue. [06:39] So any questions about workflows versus agents? [06:41] Otherwise, we'll dive into the design patterns behind them. [06:46] Great, OK. [06:47] So workflow design patterns, we're

### P13 — Workflow Design Patterns

页面图：`slides/p013.png`（本地，不入库）｜飞书见全页底稿 P13

> 讲义文字（节选）：CS329Z: Engineering AI Agents Workflow Design Patterns Workflows vs Agents Workflow Designs Reasoning Designs Context Designs Case Study

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Workflow Design Patterns Workflows vs Agents Workflow Designs Reasoning Designs Context Designs Case Study

### P14 — Anthropic Workflow Taxonomy

页面图：`slides/p014.png`（本地，不入库）｜飞书见全页底稿 P14

> 讲义文字（节选）：CS329Z: Engineering AI Agents Anthropic Workflow Taxonomy https://www.anthropic.com/engineering/building-effective-agents

**出现 1 · [06:50](https://youtu.be/JC_pLC5EX_w?t=410)–06:58**（置信距离 7）

- **本页讲解**：[06:50] going to start with the anthropic workflow taxonomy, which [06:53] comes from this post from anthropic on how [06:56] to build effective agents. [06:57] And so these are the five design patterns
- **页前语境**：[06:29] Both of these are like this sort of like IT customer support [06:32] setting, but in one case, it's just looking up [06:34] the policy and replying. [06:36] In the other, it's actually going and solving the issue. [06:39] So any questions about workflows versus agents? [06:41] Otherwise, we'll dive into the design patterns behind them. [06:46] Great, OK. [06:47] So workflow design patterns, we're
- **页后语境**：（无）

### P15 — Workflow Design Patterns

页面图：`slides/p015.png`（本地，不入库）｜飞书见全页底稿 P15

> 讲义文字（节选）：CS329Z: Engineering AI Agents Workflow Design Patterns • Prompt Chaining: Decomposing the problem into smaller steps.  • Routing: Route the task to appropriate LLM.  • Parallelization: Divide the work amongst multiple threads.  • Orchestrator-Workers: Identify subtasks and dispatch workers to comple

**出现 1 · [06:58](https://youtu.be/JC_pLC5EX_w?t=418)–07:52**（置信距离 3）

- **本页讲解**：[06:57] And so these are the five design patterns [07:00] we're going to cover today. [07:02] The first one is prompt chaining. [07:03] And don't worry, I'm going to go into detail on all of these. [07:06] This is just an overview. [07:07] But prompt chaining has you decompose the problem [07:10] into a series of calls. [07:12] Routing will route the tasks. [07:14] So you'll have some step that decides where the task will go, [07:19] which LLM it goes to, or which workflow. [07:21] Or you can swap out the prompt for the LLMs. [07:25] Parallelization divides the work amongst multiple threads. …（另有 7 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P16 — Prompt Chaining

页面图：`slides/p016.png`（本地，不入库）｜飞书见全页底稿 P16

> 讲义文字（节选）：CS329Z: Engineering AI Agents Prompt Chaining Image Credit: https://www.anthropic.com/engineering/building-effective-agents • Decompose a larger task into a series of smaller steps  • Trades off latency for accuracy  • Useful when a task is complicated and can benefit from decomposition

**出现 1 · [07:52](https://youtu.be/JC_pLC5EX_w?t=472)–08:16**（置信距离 4）

- **本页讲解**：[07:50] and you have this sort of loop to optimize. [07:53] So let's dive into the details of these. [07:55] The first one is going to be prompt chaining. [07:58] And so with prompt chaining, what we'll do [08:00] is we'll have an LLM output something, [08:04] and then we can have some gate. [08:05] In this case, this is like a if else sort of thing, branching. [08:08] It decides if it passes some condition. [08:11] It goes to another LLM, and then the output of that goes to another LLM. [08:14] And the idea here is you could have something where you write a prompt.
- **页前语境**：（无）
- **页后语境**：[08:19] In our case of the email, for instance, we could have said, given this email, [08:25] extract all of the events, pick an emoji, and call the command [08:29] to add it to the calendar. [08:30] But we chose to split those into separate calls. [08:33] First, extract the events, then pick the emoji. [08:36] The idea for this is you want to decompose,

**出现 2 · [08:36](https://youtu.be/JC_pLC5EX_w?t=516)–08:42**（置信距离 4）

- **本页讲解**：[08:36] The idea for this is you want to decompose, [08:38] and you're trading off latency for accuracy. [08:40] Because two language model calls is going to likely be
- **页前语境**：[08:14] And the idea here is you could have something where you write a prompt. [08:19] In our case of the email, for instance, we could have said, given this email, [08:25] extract all of the events, pick an emoji, and call the command [08:29] to add it to the calendar. [08:30] But we chose to split those into separate calls. [08:33] First, extract the events, then pick the emoji.
- **页后语境**：[08:44] slower than one. [08:45] Exception to that is maybe you did two calls with reasoning [08:48] or something like that instead of one call, no reasoning. [08:50] But for the most part, two calls to the LLM [08:52] is going to take longer than one call. [08:54] But you're choosing that because it's easier if you decompose [08:57] these into individual calls.

**出现 3 · [08:58](https://youtu.be/JC_pLC5EX_w?t=538)–09:06**（置信距离 3）

- **本页讲解**：[08:57] these into individual calls. [08:59] And it's especially useful when the task is complicated [09:01] and can benefit from this decomposition. [09:03] So maybe the calendar example isn't the best example [09:05] of a complicated task.
- **页前语境**：[08:40] Because two language model calls is going to likely be [08:44] slower than one. [08:45] Exception to that is maybe you did two calls with reasoning [08:48] or something like that instead of one call, no reasoning. [08:50] But for the most part, two calls to the LLM [08:52] is going to take longer than one call. [08:54] But you're choosing that because it's easier if you decompose
- **页后语境**：[09:07] But you can imagine as tasks get more complicated, [09:09] I need to decompose. [09:11] Any questions about that? [09:16] Then the next design pattern is routing.

### P17 — Routing

页面图：`slides/p017.png`（本地，不入库）｜飞书见全页底稿 P17

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://www.anthropic.com/engineering/building-effective-agents • Classify an input and route it to the appropriate LLM (could vary on  model or prompt to handle different cases)  • Helps when a complex task has several categories that could help to  proce

**出现 1 · [09:18](https://youtu.be/JC_pLC5EX_w?t=558)–09:54**（置信距离 2）

- **本页讲解**：[09:16] Then the next design pattern is routing. [09:19] So in this case, you have an input, [09:22] and you'll have an LLM process that input, [09:24] and then dispatch it to some downstream thing. [09:27] So you can think of the LLM here as a switch statement almost. [09:31] And what you're doing is you can have different sizes [09:35] of models of different capabilities. [09:37] You could have different specialized models, [09:38] or you could even just have different prompts [09:40] to these models. [09:41] And you can say, we're going to classify this input [09:44] and route it appropriately to the next LLM. …（另有 3 句）
- **页前语境**：[09:05] of a complicated task. [09:07] But you can imagine as tasks get more complicated, [09:09] I need to decompose. [09:11] Any questions about that?
- **页后语境**：[09:56] Is this an email about events? [09:57] Is this an email about an action item [10:01] that I need to process or something like that? [10:03] And then you can route it to the appropriate downstream workflow [10:06] from there. [10:07] And then this is also useful if you want to save money and time.

**出现 2 · [10:08](https://youtu.be/JC_pLC5EX_w?t=608)–10:14**（置信距离 2）

- **本页讲解**：[10:07] And then this is also useful if you want to save money and time. [10:11] Because imagine you could actually design a workflow where [10:14] it's like a math problem solving thing.
- **页前语境**：[09:54] So maybe the first step would be routing. [09:56] Is this an email about events? [09:57] Is this an email about an action item [10:01] that I need to process or something like that? [10:03] And then you can route it to the appropriate downstream workflow [10:06] from there.
- **页后语境**：[10:16] And the first model call is to determine [10:19] the difficulty of the math problem. [10:20] And if it's a simple problem, we're [10:21] going to give it to a really small 3B model. [10:24] But if it's a frontier math problem, [10:27] maybe this needs to go to GPT 5.4 or something like that. [10:31] So this is the idea of the routing design pattern.

### P18 — Parallelization

页面图：`slides/p018.png`（本地，不入库）｜飞书见全页底稿 P18

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://www.anthropic.com/engineering/building-effective-agents • Sectioning: Splitting up parallel independent work (e.g. flagging a query  as safe/unsafe while simultaneously processing that query)  • Voting: Inference-time scaling where you process the 

**出现 1 · [10:38](https://youtu.be/JC_pLC5EX_w?t=638)–10:46**（置信距离 5）

- **本页讲解**：[10:38] So there's two types of parallelization. [10:41] One is sectioning, which is basically, you [10:45] can notice the difference between parallelization
- **页前语境**：[10:16] And the first model call is to determine [10:19] the difficulty of the math problem. [10:20] And if it's a simple problem, we're [10:21] going to give it to a really small 3B model. [10:24] But if it's a frontier math problem, [10:27] maybe this needs to go to GPT 5.4 or something like that. [10:31] So this is the idea of the routing design pattern. [10:35] The next one is parallelization.
- **页后语境**：[10:47] and routing is what is deciding to do the routing here. [10:51] In this case, the LLM is routing two different workers.

**出现 2 · [10:54](https://youtu.be/JC_pLC5EX_w?t=654)–11:40**（置信距离 5）

- **本页讲解**：[10:51] In this case, the LLM is routing two different workers. [10:54] But in this case, we have decided that our workflow is always [10:58] going to branch out. [10:59] And so this is probably based on the control flow. [11:02] So we can section by splitting up parallel independent work. [11:05] An example of this is like a very simple example is in the chatbot setting. [11:10] People might ask harmful things to a chatbot. [11:13] And so you might want to parallelize across a classifier that decides, [11:17] is this safe to respond to while also starting to generate the response? [11:21] And then if the classifier determines it's unsafe, [11:23] you just wouldn't show that response. [11:25] So this is an example of why you'd parallelize. …（另有 4 句）
- **页前语境**：[10:45] can notice the difference between parallelization [10:47] and routing is what is deciding to do the routing here.
- **页后语境**：[11:42] got the same solution three of the five times. [11:44] That's the solution that we're going to move on with. [11:47] And so the sectioning enables focusing each call [11:52] on an individual aspect. [11:53] So if there's multiple things you wanted to process, [11:55] another example would be, let's say [11:57] you're building an LLM as a judge evaluation system, [11:59] and you have a rubric with 10 items,

### P19 — Orchestrator-Workers

页面图：`slides/p019.png`（本地，不入库）｜飞书见全页底稿 P19

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://www.anthropic.com/engineering/building-effective-agents • One LLM dynamically breaks down tasks and delegates to worker LLMs  • Useful when it is difficult to anticipate the nature and number of  subtasks needed  • Similar to parallelization but in

**出现 1 · [12:12](https://youtu.be/JC_pLC5EX_w?t=732)–12:40**（置信距离 3）

- **本页讲解**：[12:08] So that's an example of why you'd want to use parallelization. [12:12] We also have the orchestrator workers pattern. [12:15] And so this one is somewhat related to you see the router. [12:20] I mean, they're all kind of this sort of branching. [12:21] But in this case, the main difference between parallelization, [12:26] for instance, is that the orchestrator is dynamically [12:29] deciding how many workers to dispatch to. [12:32] So essentially, you could actually think of this as like, [12:36] let's say I gave a really, really hard coding task, [12:40] like build Photoshop from scratch or something like that.
- **页前语境**：[11:52] on an individual aspect. [11:53] So if there's multiple things you wanted to process, [11:55] another example would be, let's say [11:57] you're building an LLM as a judge evaluation system, [11:59] and you have a rubric with 10 items, [12:01] you might process all 10 of those items in parallel. [12:04] And then it's also more focused, but it's not adding to your latency.
- **页后语境**：[12:43] That's something that's going to require a lot of independent pieces. [12:46] It's like, OK, I need to build the UI. [12:48] I need to build the color picker. [12:50] So you can dispatch all these tasks and say, [12:53] OK, each of these sub-agents needs to work on this. [12:56] The same thing applies to workflows too. [12:58] And I'll show an example of an orchestrator worker

**出现 2 · [13:04](https://youtu.be/JC_pLC5EX_w?t=784)–13:24**（置信距离 3）

- **本页讲解**：[13:02] But basically, the LLM dynamically breaks down the tasks [13:05] and then delegates to worker LLMs. [13:08] And so this is useful when it's more challenging [13:10] to anticipate the nature and the number of subtasks [13:14] that are needed to solve a problem. [13:16] And it's similar to parallelization, [13:18] but the main difference is the dynamic nature [13:20] that the LLM is deciding how many to dispatch to. [13:23] And our last pattern is the evaluator optimizer loop here.
- **页前语境**：[12:43] That's something that's going to require a lot of independent pieces. [12:46] It's like, OK, I need to build the UI. [12:48] I need to build the color picker. [12:50] So you can dispatch all these tasks and say, [12:53] OK, each of these sub-agents needs to work on this. [12:56] The same thing applies to workflows too. [12:58] And I'll show an example of an orchestrator worker [13:00] in a slide in the moment.
- **页后语境**：（无）

### P20 — Evaluator-Optimizer

页面图：`slides/p020.png`（本地，不入库）｜飞书见全页底稿 P20

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://www.anthropic.com/engineering/building-effective-agents • One LLM generates the response and another provides evaluation and  feedback in a loop.  • Two necessary conditions: (1) Clear articulable feedback and (2) an LLM  is capable of providing th

**出现 1 · [13:24](https://youtu.be/JC_pLC5EX_w?t=804)–14:08**（置信距离 8）

- **本页讲解**：[13:23] And our last pattern is the evaluator optimizer loop here. [13:28] And so what happens here is the LLM first [13:31] generates a solution or an output. [13:33] And then another LLM evaluates it and provides feedback. [13:36] And this goes back. [13:37] If it can decide to accept that or reject it, [13:40] it can go back to the generator. [13:42] And you loop until you optimize it. [13:44] So there's some conditions for why you'd actually [13:46] want to use this. [13:47] First of all, you would actually [13:50] care that there's clear, articulable feedback …（另有 6 句）
- **页前语境**：（无）
- **页后语境**：[14:09] maybe the type of feedback you want to optimize for [14:11] is human preferences or something like that that the LLM doesn't have [14:14] a good sense of. [14:15] Then you might need to think of more user-in-the-loop ways of optimizing [14:18] your system or something like that, rather than using an LLM for this. [14:22] But if you have these two conditions that there's [14:24] way to articulate the feedback and that LLMs are [14:27] capable of providing that feedback, or you could even

### P21 — Composition of Workflow Patterns

页面图：`slides/p021.png`（本地，不入库）｜飞书见全页底稿 P21

> 讲义文字（节选）：CS329Z: Engineering AI Agents Composition of Workflow Patterns Real systems are compositions of these basic patterns.

**出现 1 · [14:56](https://youtu.be/JC_pLC5EX_w?t=896)–15:06**（置信距离 7）

- **本页讲解**：[14:56] Then I'm going to talk about how we can compose them. [14:58] So real systems are actually compositions of these basic patterns. [15:03] So I mean, I have these toy examples, like the email thing that I showed you, where you
- **页前语境**：[14:36] the output there. [14:38] So that is, overall, the taxonomy. [14:41] I'm going to do an example of how we can compose these [14:44] and put them together. [14:46] Any questions about this taxonomy or design pattern [14:51] space?
- **页后语境**：[15:08] just route to the emoji picker and stuff like that. [15:11] But a real system is going to largely be more complicated than that. [15:15] So I'm going to provide an example of a real system now.

### P22 — Example: STORM

页面图：`slides/p022.png`（本地，不入库）｜飞书见全页底稿 P22

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://github.com/stanford-oval/storm/tree/NAACL-2024-code-backup Example: STORM

**出现 1 · [15:18](https://youtu.be/JC_pLC5EX_w?t=918)–15:54**（置信距离 7）

- **本页讲解**：[15:15] So I'm going to provide an example of a real system now. [15:18] The system I'm going to show is called Storm. [15:21] And this was a paper in 2023, 2024. [15:25] And the idea was, let's take a query from a user [15:29] wanting to learn more about something [15:31] and generate a full Wikipedia article for them [15:33] with citations and references and everything. [15:37] So the idea here, let's see. [15:39] I'd say I'd like to know more about the 2024 Hualan City [15:43] earthquake. [15:44] And then Storm can go generate a table of contents, [15:48] do all of the research to build the article, …（另有 1 句）
- **页前语境**：[15:03] So I mean, I have these toy examples, like the email thing that I showed you, where you [15:08] just route to the emoji picker and stuff like that. [15:11] But a real system is going to largely be more complicated than that.
- **页后语境**：[15:54] You can imagine this is something that a workflow can be good for, [15:57] because it actually is definable, all the steps [16:00] that you'd want to go into this. [16:02] But it's going to be more complicated than just an LLM call.

### P23 — Example: STORM

页面图：`slides/p023.png`（本地，不入库）｜飞书见全页底稿 P23

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2402.14207 Example: STORM

**出现 1 · [16:06](https://youtu.be/JC_pLC5EX_w?t=966)–16:30**（置信距离 2）

- **本页讲解**：[16:02] But it's going to be more complicated than just an LLM call. [16:07] Here is how Storm works. [16:08] This is the outline generation process. [16:11] And I'm going to walk us through it. [16:13] So first of all, we start with a topic T. [16:16] That was the discussion of the earthquake [16:18] that we wanted to learn more about. [16:21] And so first of all, it runs a survey [16:24] where it searches for related articles, [16:26] and then it identifies perspectives in these articles. [16:30] So it's generating a bunch of things like this could be,
- **页前语境**：[15:50] write a full Wikipedia-style length article about this topic. [15:54] You can imagine this is something that a workflow can be good for, [15:57] because it actually is definable, all the steps [16:00] that you'd want to go into this.
- **页后语境**：[16:33] we want the perspective of seismologists, and geologists, [16:37] and politicians, and residents of the city, [16:39] and what are all the perspectives [16:41] that we could care about? [16:42] So it generates a whole bunch of these perspectives.

**出现 2 · [16:42](https://youtu.be/JC_pLC5EX_w?t=1002)–17:46**（置信距离 2）

- **本页讲解**：[16:42] So it generates a whole bunch of these perspectives. [16:44] And then it goes into this sort of loop over here, [16:46] where it first asks questions from each of these perspectives, [16:51] searches for the answers and has this expert that [16:55] does the search and responds to these questions [17:00] so the perspective gets its questions answered. [17:02] And this loops for a while until you get a full conversation. [17:07] And then the conversation has, for each of these perspectives, [17:11] it will say, OK, the seismologist [17:13] wanted to know what was the magnitude and what was this. [17:15] And all of this conversation context is there. [17:18] And they use that to generate an outline. …（另有 11 句）
- **页前语境**：[16:30] So it's generating a bunch of things like this could be, [16:33] we want the perspective of seismologists, and geologists, [16:37] and politicians, and residents of the city, [16:39] and what are all the perspectives [16:41] that we could care about?
- **页后语境**：（无）

### P24 — Example: STORM

页面图：`slides/p024.png`（本地，不入库）｜飞书见全页底稿 P24

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2402.14207 Example: STORM Approximately “Evaluator-Optimizer” Prompt Chaining Parallelization Orchestrator-Workers* *This is close to parallelization in this instance

**出现 1 · [17:46](https://youtu.be/JC_pLC5EX_w?t=1066)–17:56**（置信距离 6）

- **本页讲解**：[17:44] So first of all, this is an example of orchestrator workers. [17:50] So it's a little bit similar to parallelization in this instance, [17:53] but I think it's still an example of orchestrator workers,
- **页前语境**：（无）
- **页后语境**：[17:56] where we generate a bunch of perspectives at the initial creation [18:01] of this program. [18:02] We didn't define that you need to create three perspectives, [18:05] and these are the perspectives. [18:07] Instead, we went from the topic and generated [18:09] however many perspectives we thought were relevant to this topic. [18:13] I think in the code itself, there's a hyperparameter [18:15] where you can set a maximum, but the LLM is actually

**出现 2 · [18:22](https://youtu.be/JC_pLC5EX_w?t=1102)–18:34**（置信距离 5）

- **本页讲解**：[18:18] deciding how many perspectives should we generate for this article. [18:22] So that's an example of orchestrator workers, [18:24] because each perspective then goes through the next part of its workflow [18:27] independently. [18:30] This is similar to evaluator optimizer here. [18:33] I think the reason you might think of it slightly differently
- **页前语境**：[18:02] We didn't define that you need to create three perspectives, [18:05] and these are the perspectives. [18:07] Instead, we went from the topic and generated [18:09] however many perspectives we thought were relevant to this topic. [18:13] I think in the code itself, there's a hyperparameter [18:15] where you can set a maximum, but the LLM is actually
- **页后语境**：[18:36] is because here we're generating questions and getting answers, [18:38] but I think it's still related in that you are generating an output [18:42] and getting feedback and then generating the next output. [18:45] So you're creating this conversation loop here, [18:48] where an agent is giving feedback on another agent's work.

**出现 3 · [18:50](https://youtu.be/JC_pLC5EX_w?t=1130)–19:18**（置信距离 5）

- **本页讲解**：[18:48] where an agent is giving feedback on another agent's work. [18:51] So you loop on that to create this conversation. [18:54] Over here, we have prompt chaining, [18:56] where we first do a topic, generate the survey, [18:59] and then generate an outline based on the research. [19:02] So we have a series of calls here. [19:04] And then this whole kind of system is parallelization, [19:08] because we pre-programmed that we were going [19:10] to have this branch where we directly generate [19:12] and this branch where we generate all these conversations. [19:14] And so this runs in parallel and comes together [19:17] to form the outline.
- **页前语境**：[18:33] I think the reason you might think of it slightly differently [18:36] is because here we're generating questions and getting answers, [18:38] but I think it's still related in that you are generating an output [18:42] and getting feedback and then generating the next output. [18:45] So you're creating this conversation loop here,
- **页后语境**：[19:18] So any questions about the storm system? [19:20] I'll show some results from it. [19:22] But this is how it applies. [19:23] Yes? [19:24] Do you have internet access, or do you [19:26] use a computer flight system? [19:28] Good question. [19:29] The question is, did it have internet access? [19:31] Yes. [19:31] It can search online to find sources. [19:35] Any other questions? [19:37] Yes.

**出现 4 · [19:56](https://youtu.be/JC_pLC5EX_w?t=1196)–20:14**（置信距离 5）

- **本页讲解**：[19:55] So the question is, why do you need [19:58] to do all the steps on the right when the steps on the left [20:00] would have gotten you to an outline? [20:02] I'll show some results in a second. [20:03] But this was like a research paper, [20:05] and they show that you get a lot more diversity and a lot [20:08] better articles by doing this workflow on the right, where [20:11] you get diverse perspectives and survey them and stuff [20:14] like that.
- **页前语境**：[19:35] Any other questions? [19:37] Yes. [19:38] I'm kind of sure why does it directly generate a graph [19:43] outline? [19:45] doesn't make a lot of sense to go through steps on the right [19:50] compared to what you just did on the left, which [19:53] is just direct generation. [19:54] Sure, yeah.
- **页后语境**：[20:14] So that was the reason is inducing this diversity [20:17] and getting a broader perspectives, yeah. [20:22] Yes? [20:23] Yeah, a question. [20:23] So I think many of these are multi-agents. [20:25] So it's very hard to compare like a five or 10 or 20. [20:30] So they all can do the work, right? [20:33] Yeah, so the question or the,

**出现 5 · [23:10](https://youtu.be/JC_pLC5EX_w?t=1390)–23:24**（置信距离 5）

- **本页讲解**：[23:08] So in this case, I don't think that the system does [23:11] have a supervisor LLM decide that the work of a smaller LLM [23:16] was good or bad, I don't recall, but I think they might even [23:20] use the same size LLM throughout the whole process.
- **页前语境**：[22:50] Right. [22:50] And so you could have the smaller models just [22:52] keep going to the wall with the amount of footage [22:55] that you can barely get out of the L&M team, George. [22:59] But they do good enough pretty much for us. [23:01] Yeah. [23:02] Yeah. [23:02] So this is a good question. [23:04] So you could have the big LLM overseeing [23:06] the work of the smaller LLM and having.
- **页后语境**：[23:24] But what I will say is that's another thing you can do, [23:27] is you can design the system to do this sort of. [23:30] That's somewhere where the ties into the evaluator optimizer [23:34] pattern, where your evaluator could be a bigger model [23:38] and decide that the work was sufficient or insufficient [23:40] from the smaller model and give it feedback to go work again [23:43] and stuff like that. [23:44] So I think you could imagine, I don't

**出现 6 · [23:46](https://youtu.be/JC_pLC5EX_w?t=1426)–23:58**（置信距离 5）

- **本页讲解**：[23:44] So I think you could imagine, I don't [23:47] think they decided to do that here because it's already [23:49] becoming a kind of expensive system. [23:51] You can imagine another loop here [23:52] where it's like a supervisor model decides like, [23:54] this conversation was high enough quality [23:56] and covered enough diversity. [23:58] Or like, no, go ask more questions or something
- **页前语境**：[23:24] But what I will say is that's another thing you can do, [23:27] is you can design the system to do this sort of. [23:30] That's somewhere where the ties into the evaluator optimizer [23:34] pattern, where your evaluator could be a bigger model [23:38] and decide that the work was sufficient or insufficient [23:40] from the smaller model and give it feedback to go work again [23:43] and stuff like that.
- **页后语境**：[24:00] like that. [24:01] But that's not what they did here. [24:06] Yeah, yeah, that's a very good point [24:08] is some of the conversations might [24:10] go more in depth than others. [24:11] I don't think they necessarily controlled for that, but yeah. [24:14] All right, I'm going to move on to some results.

### P25 — Example: STORM

页面图：`slides/p025.png`（本地，不入库）｜飞书见全页底稿 P25

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2402.14207 Example: STORM

**出现 1 · [24:16](https://youtu.be/JC_pLC5EX_w?t=1456)–25:12**（置信距离 5）

- **本页讲解**：[24:14] All right, I'm going to move on to some results. [24:17] So these are some results of the Storm system. [24:21] So you can see they had some baselines here. [24:24] And the baselines here are directly generating an article [24:29] without doing this whole outline process, which I think [24:32] was maybe one of the questions earlier is, could you just do that? [24:35] Or I think you could actually have played away the outline writing [24:38] stage from Storm and try to just generate the article and stuff [24:41] like that. [24:42] And then they have retrieval augmented generation and ORAG, [24:46] which is like Oracle RAG, I believe, which is just [24:50] like you have the references that a human actually …（另有 7 句）
- **页前语境**：[23:58] Or like, no, go ask more questions or something [24:00] like that. [24:01] But that's not what they did here. [24:06] Yeah, yeah, that's a very good point [24:08] is some of the conversations might [24:10] go more in depth than others. [24:11] I don't think they necessarily controlled for that, but yeah.
- **页后语境**：（无）

### P26 — Archon: An Architecture Search Framework for

页面图：`slides/p026.png`（本地，不入库）｜飞书见全页底稿 P26

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2409.15254 Archon: An Architecture Search Framework for  Inference-Time Techniques

**出现 1 · [25:12](https://youtu.be/JC_pLC5EX_w?t=1512)–26:24**（置信距离 4）

- **本页讲解**：[25:11] So that's all for Storm. [25:14] Now we're also going to talk about Archon, which [25:16] is an architecture search framework for inference time [25:19] techniques. [25:20] And I think this paper is kind of interesting [25:21] because it does a nice job of tying together those concepts [25:25] that I just showed you into how you can automatically [25:28] build workflows out of them. [25:30] So the idea here is we have a set [25:32] of inputs, which would be target benchmarks [25:35] that we want to optimize for, our budget for how much we're [25:38] willing to spend on inference, and a whole bunch …（另有 18 句）
- **页前语境**：（无）
- **页后语境**：[26:24] So let's talk about what these inference time techniques are. [26:28] First of all, we have a generator. [26:31] And the generator just is the simplest thing. [26:34] It takes a query and it generates a response. [26:36] So that's just like a sort of building block [26:38] that you need to solve problems in this setting. [26:42] Fuser will take multiple candidate responses

### P27 — Archon

页面图：`slides/p027.png`（本地，不入库）｜飞书见全页底稿 P27

> 讲义文字（节选）：CS329Z: Engineering AI Agents Table Credit: https://arxiv.org/pdf/2409.15254 Archon output

**出现 1 · [27:36](https://youtu.be/JC_pLC5EX_w?t=1656)–27:46**（置信距离 8）

- **本页讲解**：[27:33] and then they decide to regenerate an answer. [27:36] Unit test generator is especially useful for math and stuff like that. [27:41] Although, I guess, in this paper, the unit tests [27:43] are almost evaluation conditions, if I remember correctly. [27:46] So they're actually saying things like, it needs to pass this criteria.
- **页前语境**：[27:14] and it ranks them in order of how likely it believes [27:17] this to be the correct answer. [27:20] We have a verifier, which reasons over the answer and corrects it [27:26] if it believes that it's incorrect. [27:28] So this one's two polls, where it first looks at the answer, [27:31] gives reasoning for why it thinks it's correct or incorrect,
- **页后语境**：[27:50] And the criteria is, it should be concise, [27:52] or it should be well-explained, or something like that. [27:55] And so that later, you can have the unit test evaluator run [27:59] and decide if it passed the unit tests or not.

**出现 2 · [28:00](https://youtu.be/JC_pLC5EX_w?t=1680)–28:10**（置信距离 5）

- **本页讲解**：[27:59] and decide if it passed the unit tests or not. [28:02] So this is like the building blocks we're going to pull from. [28:05] And you can see that it's somewhat related to the taxonomy [28:08] we presented earlier. [28:09] Question, yeah.
- **页前语境**：[27:46] So they're actually saying things like, it needs to pass this criteria. [27:50] And the criteria is, it should be concise, [27:52] or it should be well-explained, or something like that. [27:55] And so that later, you can have the unit test evaluator run
- **页后语境**：[28:11] How are each of the models trained? [28:15] OK, the question is, how are each of the models trained? [28:17] They use off-the-shelf large language models, [28:19] and they just prompt them for these techniques. [28:21] Good question. [28:23] Any other questions? [28:24] Yes. [28:25] be, uh, the ranking, how do you, and why it's ranked, [28:28] so the model's got to be bigger, so it's still something

### P28 — Archon

页面图：`slides/p028.png`（本地，不入库）｜飞书见全页底稿 P28

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2409.15254 Archon

**出现 1 · [29:20](https://youtu.be/JC_pLC5EX_w?t=1760)–30:28**（置信距离 1）

- **本页讲解**：[29:19] but a lot of their evaluations are math and code. [29:21] So what I would say is they [29:23] essentially have this pipeline where they start [29:27] by generating a bunch of candidate solutions [29:29] from these different LLMs. [29:32] So GPT-40, llama 3.1, quen 2.5, wizard. [29:37] And then they generate five samples from each of these. [29:41] So you can imagine there's 20 different possible responses. [29:45] And then they have Claude critique them and decide for all 20 of these, [29:51] what does it believe are good properties? [29:53] what are bad properties about each of these solutions to a math problem. [29:56] Then they re-rank them with clog 3.5 sonnet, …（另有 10 句）
- **页前语境**：[29:00] Question. Cool. [29:02] Then this is an example of [29:04] an architecture that the architecture search found. [29:07] So this is for solving math problems. [29:09] One thing I guess I think is a little bit odd is like, [29:12] I actually think that the setting that [29:14] this paper would be really, really good for is like [29:16] more defined workflows than math and stuff,
- **页后语境**：[30:31] the answer or even like some human proposed systems of like self-critique and stuff like [30:36] that. [30:37] Yes, I'm seeing some questions. [30:39] Yeah. [30:40] So variance in kind of the different models in the generator. [30:44] So where did it response basically very different? [30:48] The question is do you get very different responses from the generator?

**出现 2 · [32:06](https://youtu.be/JC_pLC5EX_w?t=1926)–32:34**（置信距离 1）

- **本页讲解**：[32:03] Is the fuser per model or the fuser? [32:07] Yeah, the fuser. [32:08] I think that the last fuser, it's a little, it's a little unclear how. [32:13] But basically, it's taking chunks of several inputs. [32:16] And then, so let's say it takes like four inputs, for instance. [32:20] Then the reason it says GPT-4.0 here is it's [32:25] that's the model that's doing the fusing. [32:26] So it's not actually necessarily fusing together the GPT-4.0 outputs. [32:30] It's just it's been re-ranked. [32:31] So GPT-4.0 is one of the ones that gets a group of those to fuse together.
- **页前语境**：[31:45] the model itself. [31:46] And you can increase the reasoning length and context [31:50] length for the model and stuff to make sure that it hopefully finishes. [31:52] But you are reliant on the models actually answering to some extent, yeah. [31:57] Cool. [31:58] Any other questions about this? [32:00] Yes. [32:01] What's the detail of the fuser here?
- **页后语境**：[32:35] But yeah, good question. [32:37] Cool, I'm not actually making the case, by the way, that this is like a very [32:40] like this is what you should do for math, for instance. [32:42] I'm just showing that like you can sort of generate these workflows [32:45] and optimize these workflows for your particular setting. [32:49] So then this is just their results,

### P29 — Archon

页面图：`slides/p029.png`（本地，不入库）｜飞书见全页底稿 P29

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2409.15254 Archon

**出现 1 · [32:50](https://youtu.be/JC_pLC5EX_w?t=1970)–33:16**（置信距离 0）

- **本页讲解**：[32:49] So then this is just their results, [32:51] showing that when you scale the token budget [32:54] and allow it to search for more complicated architectures, [32:57] it eventually discovers things that in their experiments [33:00] outperformed 01, which was maybe the frontier model at the time [33:04] the paper came out for doing math. [33:06] So they showed, once you are willing to exceed [33:09] a certain token budget, then you [33:11] can have architectures that you discover [33:14] that are better at inference time math.
- **页前语境**：[32:31] So GPT-4.0 is one of the ones that gets a group of those to fuse together. [32:35] But yeah, good question. [32:37] Cool, I'm not actually making the case, by the way, that this is like a very [32:40] like this is what you should do for math, for instance. [32:42] I'm just showing that like you can sort of generate these workflows [32:45] and optimize these workflows for your particular setting.
- **页后语境**：（无）

### P30 — Recap

页面图：`slides/p030.png`（本地，不入库）｜飞书见全页底稿 P30

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2409.15254 Recap • Workflows are simpler to reproduce and  debug than agents  • We covered five common workflow patterns:  prompt chaining, routing, parallelization,  orchestrator-workers, and evaluator- optimizer  • In practice real 

**出现 1 · [33:16](https://youtu.be/JC_pLC5EX_w?t=1996)–33:38**（置信距离 3）

- **本页讲解**：[33:14] that are better at inference time math. [33:17] So to recap on the workflows, workflows [33:21] are simpler to reproduce and debug than agents. [33:24] And we covered five common workflow patterns. [33:26] So the prompt chaining, routing, parallelization, [33:29] orchestrator workers, evaluator optimizer. [33:31] And in practice, real workflows are often [33:33] larger compositions of these individual components. [33:37] So I think with that, let's move on
- **页前语境**：（无）
- **页后语境**：[33:39] to agents, which is, I guess, what you all signed up [33:41] for the class to do. [33:42] Vining workflows are still interesting, [33:44] but let's talk about agents now. [33:46] So agents, how it compares to a workflow, [33:49] as just a review, we'll have an LLM call, [33:52] interact with the environment, [33:54] get feedback from the environment, [33:55] and the LLM decides when to stop. [33:58] But in this, what we really need to design

### P31 — Agent Design Patterns:

页面图：`slides/p031.png`（本地，不入库）｜飞书见全页底稿 P31

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agent Design Patterns:  Reasoning/Acting Workflows vs Agents Workflow Designs Reasoning Designs Context Designs Case Study

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Agent Design Patterns:  Reasoning/Acting Workflows vs Agents Workflow Designs Reasoning Designs Context Designs Case Study

### P32 — Agents

页面图：`slides/p032.png`（本地，不入库）｜飞书见全页底稿 P32

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agents Image Credit: https://www.anthropic.com/engineering/building-effective-agents In addition to the tools themselves we  need to design *how* the LLM reasons  and interacts with the environment.

**出现 1 · [33:58](https://youtu.be/JC_pLC5EX_w?t=2038)–34:08**（置信距离 5）

- **本页讲解**：[33:58] But in this, what we really need to design [34:00] is how the LLM reasons and interacts with the environment. [34:04] So this is where the design patterns are going to come in. [34:07] The first one we're going to talk about is React,
- **页前语境**：[33:37] So I think with that, let's move on [33:39] to agents, which is, I guess, what you all signed up [33:41] for the class to do. [33:42] Vining workflows are still interesting, [33:44] but let's talk about agents now. [33:46] So agents, how it compares to a workflow, [33:49] as just a review, we'll have an LLM call, [33:52] interact with the environment, [33:54] get feedback from the environment, [33:55] and the LLM decides when to stop.
- **页后语境**：[34:10] which Dee mentioned in the first lecture, [34:11] so we'll briefly cover it. [34:13] But the reason I wanted to cover it again [34:15] is because this is actually sort of an underpinning of a lot of agents [34:21] these days. [34:22] So it's actually a pattern that is stuck around for a while.

### P33 — ReAct (2023)

页面图：`slides/p033.png`（本地，不入库）｜飞书见全页底稿 P33

> 讲义文字（节选）：CS329Z: Engineering AI Agents ReAct (2023) Key Insight: reason before taking actions

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents ReAct (2023) Key Insight: reason before taking actions

### P34 — ReAct: Reason + Act

页面图：`slides/p034.png`（本地，不入库）｜飞书见全页底稿 P34

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2210.03629 ReAct: Reason + Act

**出现 1 · [34:26](https://youtu.be/JC_pLC5EX_w?t=2066)–35:52**（置信距离 4）

- **本页讲解**：[34:22] So it's actually a pattern that is stuck around for a while. [34:27] The idea is very simple. [34:28] You can almost think of this as chain of thought for agents. [34:31] So let's go through an example. [34:33] Given a question, aside from the Apple Remote, [34:36] what other device can control the program Apple Remote was originally [34:39] intended to interact with, you could simply [34:42] prompt to get a response, and the model [34:45] may answer iPod, which is incorrect. [34:49] And then you could do a chain of thought [34:50] where you have it reason before it answers, [34:52] and it thinks about this, and then it …（另有 22 句）
- **页前语境**：[34:07] The first one we're going to talk about is React, [34:10] which Dee mentioned in the first lecture, [34:11] so we'll briefly cover it. [34:13] But the reason I wanted to cover it again [34:15] is because this is actually sort of an underpinning of a lot of agents [34:21] these days.
- **页后语境**：[35:52] And so essentially, the key insight of React [35:55] is like adding reasoning before taking actions, which [35:58] I think in hindsight is like somewhat an obvious thing, [36:01] but some of the best ideas are.

### P35 — ReAct: Finetuning for Agents

页面图：`slides/p035.png`（本地，不入库）｜飞书见全页底稿 P35

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2210.03629 ReAct: Finetuning for Agents Interestingly, the original paper found that you need to fine-tune for best performance.   Now fine-tuning models to act as agents is common practice during post-training.

**出现 1 · [36:02](https://youtu.be/JC_pLC5EX_w?t=2162)–36:52**（置信距离 3）

- **本页讲解**：[36:01] but some of the best ideas are. [36:03] And so fine tuning for agents. [36:05] So something that's interesting is the original paper [36:08] found that doing this React-style prompting was worse as you scaled up [36:15] models than other baselines. [36:17] So they found once you got to a 540 billion parameter model [36:20] and you asked these questions, I think this is also [36:22] an artifact of the data set, too. [36:24] But they found that actually just scaling up the models [36:27] and relying on their parametric knowledge [36:29] was better than doing this reasoning and acting and searching. [36:32] However, if you fine-tune the model on this, …（另有 5 句）
- **页前语境**：[35:50] And so that's the answer to this question. [35:52] And so essentially, the key insight of React [35:55] is like adding reasoning before taking actions, which [35:58] I think in hindsight is like somewhat an obvious thing,
- **页后语境**：[36:52] And I think that the actual one insight is actually post-training models [36:57] to be agentic is very, very common practice today. [37:00] So we should expect models to be good at this [37:02] because we're kind of in this regime where we are fine-tuning them for this. [37:06] But it's kind of an interesting finding from the original paper. [37:10] And the importance of reasoning, I wanted to point out here.

### P36 — ReAct: Importance of Reasoning

页面图：`slides/p036.png`（本地，不入库）｜飞书见全页底稿 P36

> 讲义文字（节选）：CS329Z: Engineering AI Agents Table Credit: https://arxiv.org/pdf/2210.03629 ReAct: Importance of Reasoning • Useful to reason before taking  actions.  • Including thoughts before actions is  still very common today.

**出现 1 · [37:10](https://youtu.be/JC_pLC5EX_w?t=2230)–37:28**（置信距离 8）

- **本页讲解**：[37:10] And the importance of reasoning, I wanted to point out here. [37:13] So this is acting without reasoning. [37:16] And this is the reasoning then acting. [37:18] And you can see that the accuracy was improving on both of these. [37:21] So it was useful to reason before taking the actions. [37:24] And including thoughts before taking actions [37:25] is still very common today. [37:28] Any questions about React?
- **页前语境**：[36:52] And I think that the actual one insight is actually post-training models [36:57] to be agentic is very, very common practice today. [37:00] So we should expect models to be good at this [37:02] because we're kind of in this regime where we are fine-tuning them for this. [37:06] But it's kind of an interesting finding from the original paper.
- **页后语境**：[37:29] I think a lot of agents that you build [37:31] will be building on top of this reason act loop. [37:35] So it's important to just understand React. [37:38] Cool. [37:39] Then the other one, and this one I'll cover even quicker,

### P37 — Reflexion (2023)

页面图：`slides/p037.png`（本地，不入库）｜飞书见全页底稿 P37

> 讲义文字（节选）：CS329Z: Engineering AI Agents Reflexion (2023) Key Insight: self-reflection is useful

**出现 1 · [37:40](https://youtu.be/JC_pLC5EX_w?t=2260)–37:46**（置信距离 3）

- **本页讲解**：[37:39] Then the other one, and this one I'll cover even quicker, [37:42] because Z also covered it, is reflection. [37:44] There's another common agent pattern to talk about.
- **页前语境**：[37:28] Any questions about React? [37:29] I think a lot of agents that you build [37:31] will be building on top of this reason act loop. [37:35] So it's important to just understand React. [37:38] Cool.
- **页后语境**：（无）

### P38 — Reflexion: Algorithm

页面图：`slides/p038.png`（本地，不入库）｜飞书见全页底稿 P38

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2303.11366 Reflexion: Algorithm Key Insight: Turn Evaluations/Reflections into “Memory” (context) for the actor LLM.

**出现 1 · [37:46](https://youtu.be/JC_pLC5EX_w?t=2266)–39:04**（置信距离 1）

- **本页讲解**：[37:44] There's another common agent pattern to talk about. [37:47] And so the idea with reflection is learning from long-term experience. [37:51] So I actually think the easiest place to start in the reflection algorithm [37:55] is with this actor large language model. [37:58] And so you have a task. [38:00] Let's say you're trying to answer these questions again. [38:03] That was a simple task from the last one. [38:06] The LLM will take an action, interact with the environment, [38:10] and create a trajectory. [38:13] And so this was like all of the searches [38:15] that it performed to try to solve this question-answering task. [38:18] And then you'll have an evaluator LLM that …（另有 15 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P39 — Reflexion: Example Trajectories

页面图：`slides/p039.png`（本地，不入库）｜飞书见全页底稿 P39

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2303.11366 Reflexion: Example Trajectories

**出现 1 · [39:04](https://youtu.be/JC_pLC5EX_w?t=2344)–40:02**（置信距离 1）

- **本页讲解**：[39:03] based on prior experience. [39:05] So an example of this is, let's look at the, perhaps the programming task [39:11] is interesting. [39:12] So the task is you are given a list of two strings [39:15] with open and close parentheses, and you're [39:18] trying to determine if it's a valid sequence of parentheses. [39:24] So this is a coding problem that I'm sure you've all encountered before. [39:27] So it generates code to try to solve this task [39:30] and returns an answer yes or no. [39:32] And then it also, in the evaluation step, [39:35] will generate these unit tests and find that the unit tests fail. [39:39] So it says, in the reflection phase, it says the initial trajectory was wrong …（另有 7 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P40 — Reflexion

页面图：`slides/p040.png`（本地，不入库）｜飞书见全页底稿 P40

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2303.11366 Reflexion Reflexion improves accuracy over trials It’s the LLM reflection that helps, not  just the past trajectories

**出现 1 · [40:02](https://youtu.be/JC_pLC5EX_w?t=2402)–40:52**（置信距离 1）

- **本页讲解**：[40:00] through prior experience. [40:03] And so they show that by adding reflection, [40:05] they get better agents that improve in accuracy [40:09] over the number of trials and chances [40:11] that they have to attempt the task. [40:12] And I think one interesting figure [40:14] that may be worth reflecting on is [40:17] that the reflection is what helps [40:20] not just the past trajectory. [40:21] So this EPM stands for episodic memory. [40:25] And what they show is that this is the ground truth agent that [40:28] can't access any of the prior trajectories at all. …（另有 5 句）
- **页前语境**：（无）
- **页后语境**：（无）

**出现 2 · [42:26](https://youtu.be/JC_pLC5EX_w?t=2546)–42:34**（置信距离 2）

- **本页讲解**：[42:26] that is very well represented in their figures [42:28] because you can see six trials, [42:30] you can fit all of that in context and not have an issue. [42:33] I think part of this is avoiding trying
- **页前语境**：[42:10] step. [42:11] Any questions about this? [42:12] Yes. [42:13] Is there a person trained like how big the memory was? [42:19] Good question. [42:20] The question is, is there a comparison [42:21] of how big the memory was and how well they all ended? [42:24] I think that's not something
- **页后语境**：[42:35] to build a more complicated retrieval over the memories, [42:38] but I will show you in the memory lecture on Wednesday, [42:42] several patterns for how to design memory [42:44] that allow you to have lots of prior experience [42:47] and actually retrieve from those. [42:48] So it's a good question. [42:50] Yes. [42:51] The hardness of the system, how does it actually

### P41 — Limitations of Self-Reflection

页面图：`slides/p041.png`（本地，不入库）｜飞书见全页底稿 P41

> 讲义文字（节选）：CS329Z: Engineering AI Agents Table Credit: https://arxiv.org/pdf/2310.01798 Limitations of Self-Reflection • When asking an LLM to evaluate it’s  own responses it leads to decreased  performance.  • Reflexion gets around this by using  external environment feedback.  • This finding pre-dates reason

**出现 1 · [40:52](https://youtu.be/JC_pLC5EX_w?t=2452)–42:10**（置信距离 1）

- **本页讲解**：[40:48] So the reflecting process actually helped to include in the memory. [40:54] But there are some sort of limitations with this self-reflection. [40:57] So this is an important paper. [40:59] This large language models cannot self-correct reasoning yet. [41:03] And so what they find here is that when you do this sort of like self-correction [41:07] prompting, so like assume this answer could be either correct or incorrect, [41:10] review the answer carefully, and report any serious problems you find. [41:13] And they do a loop where the LOM is allowed [41:16] to reflect until it decides that the answer is correct. [41:19] On both the GSM 8K, which is a math test, [41:22] and common sense QA, which is a sort of common sense reasoning [41:26] question answering benchmark, they find that with capable models …（另有 17 句）
- **页前语境**：（无）
- **页后语境**：[42:11] Any questions about this? [42:12] Yes. [42:13] Is there a person trained like how big the memory was? [42:19] Good question. [42:20] The question is, is there a comparison [42:21] of how big the memory was and how well they all ended? [42:24] I think that's not something [42:26] that is very well represented in their figures

### P42 — CRITIC (2024)

页面图：`slides/p042.png`（本地，不入库）｜飞书见全页底稿 P42

> 讲义文字（节选）：CS329Z: Engineering AI Agents Table Credit: https://arxiv.org/pdf/2310.01798 CRITIC (2024) Adding External Tools to the Verifier is useful! (Make an agentic verifier)

**出现 1 · [44:38](https://youtu.be/JC_pLC5EX_w?t=2678)–45:18**（置信距离 5）

- **本页讲解**：[44:37] The last thing to note is this critic paper, which [44:40] came out after reflection, and said, OK. [44:42] And then I think this actually points to the question [44:44] earlier that we had about like, what is the harness here? [44:47] So in the reflection paper, it was just prompting. [44:50] But in the critic paper, they add all of these tools [44:53] to the verifier and basically make the verifier more [44:55] agentic by having the ability to do these tool calls [44:58] and interact and search. [45:00] And this plot on the right shows critic [45:03] without tools, which is sort of like reflection, [45:06] is a lot worse than once you add in tools, …（另有 5 句）
- **页前语境**：[44:16] And then the system is something [44:18] that grows and evolves because of that. [44:20] So you can essentially try out a model that [44:22] doesn't have the reasoning and has self-reflection. [44:24] You can just like ablate away these components. [44:26] And since, fortunately, coding agents are so, so effective, [44:29] you can try like 100 things, and then [44:31] find what actually works best. [44:32] But yeah, good question. [44:35] Cool. [44:36] I will move on.
- **页后语境**：[45:23] is more useful sometimes than just doing the self-reflection [45:26] where the LM is prompted to reflect on its own.

### P43 — CodeAct (2024)

页面图：`slides/p043.png`（本地，不入库）｜飞书见全页底稿 P43

> 讲义文字（节选）：CS329Z: Engineering AI Agents CodeAct (2024) Key Insight: code is the right form factor for actions

**出现 1 · [45:28](https://youtu.be/JC_pLC5EX_w?t=2728)–45:38**（置信距离 5）

- **本页讲解**：[45:26] where the LM is prompted to reflect on its own. [45:30] The next one I wanted to talk about is code act. [45:33] And the key insight in this paper is that code [45:36] is a good form factor for taking actions.
- **页前语境**：[45:17] So having this external verifier of the model's reasoning and stuff [45:23] is more useful sometimes than just doing the self-reflection
- **页后语境**：（无）

### P44 — JSON Actions

页面图：`slides/p044.png`（本地，不入库）｜飞书见全页底稿 P44

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2402.01030 JSON Actions Instruction:   Determine the most  cost-effective country  to purchase the  smartphone model  “CodeAct1”.  The  countries to consider  are the USA, Japan,  Germany, and India.

**出现 1 · [45:38](https://youtu.be/JC_pLC5EX_w?t=2738)–46:48**（置信距离 1）

- **本页讲解**：[45:36] is a good form factor for taking actions. [45:38] So let me show you an example of one way [45:40] we could do the action tool calling. [45:44] So this is done with JSON or text. [45:47] And so the instruction here is determine the most cost-effective country [45:51] to purchase the smartphone model Kodak 1. [45:54] The countries to consider are the USA, Japan, Germany, and India. [45:59] And so we have these tools available to us in the API. [46:04] So we have the lookup rates, convert, and tax. [46:13] We have estimate final price, look up phone price, and estimate shipping costs. [46:17] And these are all functions that can be called. [46:19] And so this is a React agent. …（另有 11 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P45 — Code Actions

页面图：`slides/p045.png`（本地，不入库）｜飞书见全页底稿 P45

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2402.01030 Code Actions Instruction:   Determine the most  cost-effective country  to purchase the  smartphone model  “CodeAct 1”.  The  countries to consider  are the USA, Japan,  Germany, and India. Japan 904.0 “CodeAct 1”, country)

**出现 1 · [46:48](https://youtu.be/JC_pLC5EX_w?t=2808)–47:54**（置信距离 4）

- **本页讲解**：[46:46] And the argument in this Kodakt paper is a better way [46:49] is to just generate code as your actions [46:52] and set your tools as functions that you [46:53] can call in the environment. [46:55] And so here, it's the same sort of thought process. [46:59] I should calculate the phone price in USD for each country, [47:01] then find the most cost effective country. [47:03] But instead of then calling the tool, [47:05] it actually just writes a program that can call these tools [47:08] within the program. [47:10] And so all of these things, like looping over the countries, [47:13] which you would have had to run every single country …（另有 14 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P46 — CodeAct: More Accurate and More Efficient

页面图：`slides/p046.png`（本地，不入库）｜飞书见全页底稿 P46

> 讲义文字（节选）：CS329Z: Engineering AI Agents CodeAct: More Accurate and More Efficient Image Credit: https://arxiv.org/pdf/2402.01030 Code as Action has a higher success rate and accomplishes tasks in fewer turns.

**出现 1 · [47:54](https://youtu.be/JC_pLC5EX_w?t=2874)–48:30**（置信距离 3）

- **本页讲解**：[47:51] So the argument is just that this is a better way. [47:54] It's more accurate and more efficient. [47:57] So this is something of a design pattern when [47:59] you're deciding how to structure your tool calls. [48:02] But CODES action has a higher success rate [48:04] and accomplishes in fewer turns. [48:05] You can see here, this is CODES action versus JSON versus text. [48:09] And they show that the code as action is always better [48:13] across all the models they tested. [48:15] And it's always fewer turns, except for maybe, no, [48:20] I think it's always fewer turns as well. [48:22] So maybe here, I guess, text DaVinci 3 …（另有 2 句）
- **页前语境**：（无）
- **页后语境**：[48:33] than having to take these JSON actions or text actions. [48:36] And so that is also more efficient. [48:39] Yes, question. [48:40] When you do this, how do you make sure [48:42] that you don't accidentally expose more tools than [48:45] necessarily? [48:46] Yeah, this is a good question. [48:47] The question is, how do you make sure you don't accidentally [48:49] expose more tools than necessary?

### P47 — Planning then executing

页面图：`slides/p047.png`（本地，不入库）｜飞书见全页底稿 P47

> 讲义文字（节选）：CS329Z: Engineering AI Agents Planning then executing Key Insight: planning enables turning agent action execution back into workflows

**出现 1 · [49:12](https://youtu.be/JC_pLC5EX_w?t=2952)–49:28**（置信距离 4）

- **本页讲解**：[49:06] And so this is a way of accomplishing that, a good question. [49:12] The last agent design pattern that I want to talk about [49:16] is planning then executing. [49:18] And so the key insight here is planning [49:21] enables agent action execution to be turned back [49:24] into workflows. [49:25] So the first paper I'll talk about that does this
- **页前语境**：[48:50] Because obviously, tools can then confuse the model. [48:54] So I'll show you in the context management section [48:57] a bit about this. [48:58] But there's an idea called procedural disclosure. [49:01] And so you disclose which tools are available only [49:05] when they are needed.
- **页后语境**：[49:28] is called Riwoo, which is reasoning without observation. [49:33] And so what we have here is we are [49:36] going to create a plan based on this same QA-type task. [49:40] In the early days of agents, QA was maybe [49:44] the most common way to evaluate agents. [49:46] So you see a lot of papers doing this hotpot QA-style task.

### P48 — ReWOO: Reasoning WithOut Observation (2023)

页面图：`slides/p048.png`（本地，不入库）｜飞书见全页底稿 P48

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2305.18323 ReWOO: Reasoning WithOut Observation (2023)

**出现 1 · [51:18](https://youtu.be/JC_pLC5EX_w?t=3078)–51:46**（置信距离 0）

- **本页讲解**：[51:18] And then the last step is we give this whole trajectory, [51:21] and we have it generate an answer. [51:23] So this is in opposition to the React pattern, [51:26] where we generate a tool call, we execute the tool call, [51:29] We reason, we generate the next tool call, we execute it. [51:32] In the reasoning without observation paper, what they do is pre-generate. [51:37] This is exactly all the tools that we're going to call, [51:40] in the order we're going to call them. [51:41] And we're going to specify the outputs of this tool [51:44] goes into the inputs of the other. [51:45] So you're essentially, this is kind of another way of thinking of like,
- **页前语境**：[50:58] And so then you have a worker that runs these things. [51:01] And now we grab the Wikipedia page. [51:03] And then we plug in the Wikipedia page into this step. [51:06] And we then grab the solution of this step [51:09] and plug it into this step. [51:10] And so you can see this is a whole workflow now [51:13] that doesn't even need an LLM in the loop anymore. [51:16] We just chain these steps together.
- **页后语境**：[51:49] this is kind of similar to Kodak in a way, because when you write code, [51:52] you can say the outputs get stored to a variable, which goes here. [51:56] But the idea is then you have this whole workflow graph.

### P49 — ReWOO

页面图：`slides/p049.png`（本地，不入库）｜飞书见全页底稿 P49

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2305.18323 ReWOO Planning, then executing enables higher accuracy with fewer tokens

**出现 1 · [51:58](https://youtu.be/JC_pLC5EX_w?t=3118)–52:14**（置信距离 3）

- **本页讲解**：[51:56] But the idea is then you have this whole workflow graph. [51:59] And then they show that this requires fewer tokens to run. [52:04] So the green is React. [52:05] The purple is Revu. [52:06] And they show it's fewer tokens. [52:08] And it also gets higher accuracy. [52:10] So this is kind of a design pattern of plan before executing.
- **页前语境**：[51:45] So you're essentially, this is kind of another way of thinking of like, [51:49] this is kind of similar to Kodak in a way, because when you write code, [51:52] you can say the outputs get stored to a variable, which goes here.
- **页后语境**：（无）

### P50 — LLMCompiler (2024)

页面图：`slides/p050.png`（本地，不入库）｜飞书见全页底稿 P50

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2312.04511 LLMCompiler (2024) Differences from ReWOO:  Parallel Execution and Dynamic Replanning

**出现 1 · [52:14](https://youtu.be/JC_pLC5EX_w?t=3134)–52:44**（置信距离 5）

- **本页讲解**：[52:10] So this is kind of a design pattern of plan before executing. [52:14] And then another paper that does this is LLM Compiler, [52:18] where they say, given a user input, so how much does [52:21] Microsoft's market cap need to increase to exceed Apple's market cap? [52:25] Then they say, the program we're going to do [52:27] is we're going to search for both of these things. [52:29] We're going to do math on the outputs. [52:30] And we're going to have an LLM call on top of that. [52:33] So you get a directed acyclic graph here. [52:36] And then you can execute it all in parallel. [52:38] And then if it fails, you dynamically replan. [52:40] So this is kind of a similar concept to rewoop. …（另有 1 句）
- **页前语境**：（无）
- **页后语境**：（无）

**出现 2 · [54:06](https://youtu.be/JC_pLC5EX_w?t=3246)–54:28**（置信距离 5）

- **本页讲解**：[53:56] The question is, like, how does the dynamic aspect work? [54:09] Yeah, so in the paper, the way that they do this, [54:11] they don't really show it in this figure. [54:13] But what they do is they have an external verifier for the task. [54:18] And if the external verifier fails, it's just kind of a loop. [54:21] It's sort of a simple dynamic replanning, [54:23] where if it didn't accomplish its task, [54:25] then it says generate a new plan and we're going to try again. [54:27] So that's the idea.
- **页前语境**：[53:46] because planning within agents is also still an important concept [53:50] and still used for orchestration and stuff like that. [53:52] So any questions about this before I move on to the next section? [53:56] Yeah.
- **页后语境**：[54:29] Yeah. [54:30] Any other questions? [54:34] Cool. [54:34] Then the recap for this section is, first of all, React told us

### P51 — LLMCompiler

页面图：`slides/p051.png`（本地，不入库）｜飞书见全页底稿 P51

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2312.04511 LLMCompiler

**出现 1 · [52:44](https://youtu.be/JC_pLC5EX_w?t=3164)–52:58**（置信距离 4）

- **本页讲解**：[52:43] And then this is just an example of comparing React, [52:46] where it's like you have to do the tool call, append [52:49] to the prompt, tool call append to the prompt. [52:50] In their case, you sort of generate a program, [52:53] and you execute the program. [52:54] So I think this plan and execute kind of ties nicely [52:57] to this code act vision of you actually should
- **页前语境**：（无）
- **页后语境**：[53:00] be able to call the LLM as a part of your program. [53:03] You should be able to write the program and execute it [53:05] as this sort of workflow. [53:07] And they essentially just show that there's a speed up to this

### P52 — LLMCompiler

页面图：`slides/p052.png`（本地，不入库）｜飞书见全页底稿 P52

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2312.04511 LLMCompiler

**出现 1 · [53:08](https://youtu.be/JC_pLC5EX_w?t=3188)–53:24**（置信距离 3）

- **本页讲解**：[53:07] And they essentially just show that there's a speed up to this [53:11] and reduces the latency while preserving accuracy. [53:14] So you don't need to always have the model reason, [53:17] then call tools, reason, then call tools. [53:19] You can have it upfront decide what it's going to do, [53:21] similar, like I said, to the code. [53:23] So that's the idea of the planning that executing.
- **页前语境**：[52:57] to this code act vision of you actually should [53:00] be able to call the LLM as a part of your program. [53:03] You should be able to write the program and execute it [53:05] as this sort of workflow.
- **页后语境**：[53:27] One thing I'll mention about this is, in a lot of ways, [53:30] this has kind of been superseded by code generation. [53:33] Because, like I said, instead of having to generate a dynamic workflow [53:37] graph, you can have the model just generate all the code you want to execute. [53:40] And that gives you even more flexibility. [53:42] But I think it's important to talk about this pattern,

### P53 — Recap

页面图：`slides/p053.png`（本地，不入库）｜飞书见全页底稿 P53

> 讲义文字（节选）：CS329Z: Engineering AI Agents Recap

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Recap

### P54 — Recap

页面图：`slides/p054.png`（本地，不入库）｜飞书见全页底稿 P54

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2409.15254 Recap • ReAct: Reasoning before acting is useful.  • Reflexion: Self-reflection is incorporated into  the reasoning today.  • CodeAct: Code is a good form factor for  actions.  • ReWOO/LLMCompiler: Compiling  workflows is p

**出现 1 · [54:36](https://youtu.be/JC_pLC5EX_w?t=3276)–55:34**（置信距离 4）

- **本页讲解**：[54:34] Then the recap for this section is, first of all, React told us [54:41] that we should reason before acting. [54:43] Basically, chain of thought for agents is important. [54:46] Reflection said that self-reflection is useful and the way that that's [54:51] incorporated into agents today is largely through the reasoning process [54:53] of the large language models themselves, [54:56] because they can self-correct their reasoning. [54:58] The code act tells us that code is a good form factor for actions. [55:03] And riwu slash lmcompiler said that we can compile our actions [55:10] into a directed acyclic graph and just execute it. [55:14] This is done today through code generation and parallel tool [55:17] calling, which is features in modern agents. …（另有 4 句）
- **页前语境**：[54:27] So that's the idea. [54:29] Yeah. [54:30] Any other questions? [54:34] Cool.
- **页后语境**：[55:35] We're now going to talk about context management. [55:38] So any questions before I move on about some design patterns [55:41] for how to get the LLM to reason? [55:47] Then let's talk about context management. [55:49] So let's return to this plot here, where we have the loop.

### P55 — Agent Design Patterns:

页面图：`slides/p055.png`（本地，不入库）｜飞书见全页底稿 P55

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agent Design Patterns:  Context Management Workflows vs Agents Workflow Designs Reasoning Designs Context Designs Case Study

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Agent Design Patterns:  Context Management Workflows vs Agents Workflow Designs Reasoning Designs Context Designs Case Study

### P56 — Agents: Context

页面图：`slides/p056.png`（本地，不入库）｜飞书见全页底稿 P56

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agents: Context Image Credit: https://www.anthropic.com/engineering/building-effective-agents Context  Manager

**出现 1 · [55:50](https://youtu.be/JC_pLC5EX_w?t=3350)–56:10**（置信距离 7）

- **本页讲解**：[55:49] So let's return to this plot here, where we have the loop. [55:53] And this is the agent. [55:56] One thing that's not really pictured here is the LLM call [55:59] is needs to be built somehow. [56:01] So we need some sort of context management [56:03] that's going to structure the inputs to the LLM. [56:05] And so what we're going to talk about in this section [56:07] is design patterns for how we can structure [56:09] the context of the LLM.
- **页前语境**：[55:32] But that's the reasoning and acting section. [55:35] We're now going to talk about context management. [55:38] So any questions before I move on about some design patterns [55:41] for how to get the LLM to reason? [55:47] Then let's talk about context management.
- **页后语境**：[56:11] And I showed this figure in lecture two, [56:13] but I wanted to bring it back because it's now [56:15] relevant to what we're talking about here. [56:18] So this is the idea of prompt engineering versus context [56:20] engineering. [56:21] And so I'm sure everyone's familiar with prompt engineering [56:24] where you have to write a very specific prompt to get [56:26] the model to behave in the way that you'd like it to and then [56:29] respond.

### P57 — Context Engineering

页面图：`slides/p057.png`（本地，不入库）｜飞书见全页底稿 P57

> 讲义文字（节选）：CS329Z: Engineering AI Agents Context Engineering Image Credit: https://www.anthropic.com/engineering/ effective-context-engineering-for-ai-agents

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Context Engineering Image Credit: https://www.anthropic.com/engineering/ effective-context-engineering-for-ai-agents

### P58 — （图示页）

页面图：`slides/p058.png`（本地，不入库）｜飞书见全页底稿 P58

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://github.com/gkamradt/needle-in-a-haystack

**出现 1 · [56:56](https://youtu.be/JC_pLC5EX_w?t=3416)–57:14**（置信距离 4）

- **本页讲解**：[56:54] And the reason that this is important, a slide that D had [56:57] showed before, is that when we start [56:59] to get to these really long contexts, [57:02] if you place a fact in a document somewhere, [57:04] once you get somewhere past this threshold [57:07] and it's somewhere in the middle part of your context, [57:11] you just can't reason on top of it anymore. [57:13] The models, they're getting better and better and better.
- **页前语境**：[56:31] And so this was all the rage in, I guess, what, 2022, 2023. [56:36] And now we have to worry about context engineering, where [56:38] we have so much possible context to give to the model, [56:41] so many different docs that we could provide, tools, [56:45] instructions, domain knowledge, all of these things. [56:48] And we need to snip it down and fit it in the context [56:50] window so that we can have the agent operate on that context.
- **页后语境**：[57:16] But still, we should do this context engineering [57:19] to make the agents work with the models of today. [57:21] And even the best models will still do better [57:25] if you do good context engineering. [57:28] So we care about making sure the right contents are in the context. [57:34] So some principles of context engineering

### P59 — Context Engineering: Principles

页面图：`slides/p059.png`（本地，不入库）｜飞书见全页底稿 P59

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://github.com/gkamradt/needle-in-a-haystack Context Engineering: Principles Focus the Context Preserve Continuity • Keep only what you need for the  task at hand in the context  window.  • The entire history does not need  to be in the context.  • Exc

**出现 1 · [57:34](https://youtu.be/JC_pLC5EX_w?t=3454)–58:10**（置信距离 1）

- **本页讲解**：[57:34] So some principles of context engineering [57:36] that we're going to talk about. [57:37] First of all, is keep it focused. [57:39] I think this is somewhat obvious about that condensed nature [57:42] and shorter context is better. [57:44] But you really should keep only what [57:45] you need for the task at hand in the context window. [57:49] You don't need to keep the entire history [57:51] of the conversation and all of the observations [57:53] in the context. [57:55] All of this excessive information is just bloat [57:57] and will probably lead to degraded performance. …（另有 4 句）
- **页前语境**：[57:13] The models, they're getting better and better and better. [57:16] But still, we should do this context engineering [57:19] to make the agents work with the models of today. [57:21] And even the best models will still do better [57:25] if you do good context engineering. [57:28] So we care about making sure the right contents are in the context.
- **页后语境**：[58:11] When you're making changes to the context, [58:13] I think a simple context is just keeping all the history, [58:16] like I said. [58:17] And that will maintain all of the past things [58:20] that you've tried and all this. [58:21] But when we need to start snipping away at the context [58:24] and managing the context, what we don't want to lose [58:26] is design requirements and constraints that if we lose them,

**出现 2 · [58:34](https://youtu.be/JC_pLC5EX_w?t=3514)–58:40**（置信距离 1）

- **本页讲解**：[58:30] then the agent will behave in ways that we didn't anticipate. [58:34] Practically, this also means preserving the KV cache. [58:37] I'm not going to talk about the systems behind that again. [58:39] But if you remember lecture two, we talked about how when you shuffle
- **页前语境**：[58:13] I think a simple context is just keeping all the history, [58:16] like I said. [58:17] And that will maintain all of the past things [58:20] that you've tried and all this. [58:21] But when we need to start snipping away at the context [58:24] and managing the context, what we don't want to lose [58:26] is design requirements and constraints that if we lose them,
- **页后语境**：[58:43] things prior in the context, that's going to invalidate the KV cache. [58:46] And that makes inference take longer. [58:50] So now let's talk about what the context management patterns are.

### P60 — Context Management Patterns

页面图：`slides/p060.png`（本地，不入库）｜飞书见全页底稿 P60

> 讲义文字（节选）：CS329Z: Engineering AI Agents Context Management Patterns

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Context Management Patterns

### P61 — Context Patterns Overview

页面图：`slides/p061.png`（本地，不入库）｜飞书见全页底稿 P61

> 讲义文字（节选）：CS329Z: Engineering AI Agents Context Patterns Overview • Persistent Event Log: Rebuild the context from the system events  • Memory Offloading: Store knowledge to memory to enable pruning  • Compaction: Summarizing prior context into a compressed description  • Observation Masking: Hiding/truncatin

**出现 1 · [58:54](https://youtu.be/JC_pLC5EX_w?t=3534)–59:08**（置信距离 5）

- **本页讲解**：[58:50] So now let's talk about what the context management patterns are. [58:54] These are the overview of the patterns [58:56] we're going to talk about. [58:57] So we have persistent event log, memory offloading, compaction, [59:01] observation masking, and context isolation. [59:05] So I'm going to have slides on each of these. [59:08] The first one is persistent event log.
- **页前语境**：[58:39] But if you remember lecture two, we talked about how when you shuffle [58:43] things prior in the context, that's going to invalidate the KV cache. [58:46] And that makes inference take longer.
- **页后语境**：（无）

### P62 — Persistent Event Log: OpenHands

页面图：`slides/p062.png`（本地，不入库）｜飞书见全页底稿 P62

> 讲义文字（节选）：CS329Z: Engineering AI Agents Persistent Event Log: OpenHands Image Credit: https://arxiv.org/pdf/2407.16741v3

**出现 1 · [59:08](https://youtu.be/JC_pLC5EX_w?t=3548)–60:26**（置信距离 2）

- **本页讲解**：[59:08] The first one is persistent event log. [59:10] And this comes, well, I mean, several different agents [59:13] will do this. [59:14] But the example I'm going to teach is from OpenHands. [59:16] So OpenHands is this CMU project from Graham Newbig. [59:21] And it's, I think, also a startup. [59:23] And they have the event stream is the way [59:26] they manage their context. [59:27] So we can start here with the user interaction with the agent. [59:32] And so when you're interacting with the agent, [59:34] you'll send a message such as, can you [59:37] create a list of numbers from 1 to 10 …（另有 15 句）
- **页前语境**：（无）
- **页后语境**：[60:27] So this gives you essentially a layer [60:29] where you can manipulate the way that you're taking events [60:32] and turning them into context.

### P63 — be changed.  The event log history can be immutable (append only).

页面图：`slides/p063.png`（本地，不入库）｜飞书见全页底稿 P63

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://docs.openhands.dev/sdk/arch/events • Everything gets preserved exactly as it happened even if the LLM input must  be changed.  The event log history can be immutable (append only).  • For every call to the LLM the input is reconstructed from the ev

**出现 1 · [60:34](https://youtu.be/JC_pLC5EX_w?t=3634)–61:40**（置信距离 4）

- **本页讲解**：[60:32] and turning them into context. [60:34] And so this is their pipeline for doing so. [60:37] But basically, they take the event list, [60:40] which is the full event stream. [60:41] They filter it to things that are LLM convertible. [60:44] They group the actions, convert them to messages, [60:47] and then take that as input to the LLM. [60:50] And so the nice thing here is everything gets preserved exactly [60:54] as it happened, even if the input must be changed. [60:56] So we're going to talk about compaction in a bit. [60:58] But let's say we decide we're going to cut out [61:00] a certain part of the trajectory …（另有 16 句）
- **页前语境**：[60:24] you rebuild it from the event stream every time. [60:27] So this gives you essentially a layer [60:29] where you can manipulate the way that you're taking events
- **页后语境**：[61:42] or why we would care to have an event log for context management. [61:47] Cool. [61:48] Then the next idea is memory uploading. [61:51] I'm going to discuss this one very briefly, [61:53] because our lecture on Wednesday will be all about memory. [61:56] So I'm just going to have the one slide on memory for today. [62:00] But the idea here is we can store things to memory or write files.

### P64 — Memory Offloading: MemGPT

页面图：`slides/p064.png`（本地，不入库）｜飞书见全页底稿 P64

> 讲义文字（节选）：CS329Z: Engineering AI Agents Memory Offloading: MemGPT Storing things to memory or files frees up parts of the context to prune Image Credit: https://arxiv.org/pdf/2310.08560

**出现 1 · [62:00](https://youtu.be/JC_pLC5EX_w?t=3720)–62:48**（置信距离 3）

- **本页讲解**：[62:00] But the idea here is we can store things to memory or write files. [62:05] And this way, when we want to remove them from the context, [62:07] they're saved somewhere. [62:09] So this is an example from the memgbt paper, which is one [62:12] that I'm gonna cover in depth on Wednesday, [62:15] but the idea here is they're having a conversation [62:18] and they mentioned their boyfriend James [62:20] baked them a birthday cake. [62:21] And so the agent can then remember [62:24] their birthday is February 7th, [62:26] the day that the conversation was happening, [62:27] and they have a boyfriend named James. …（另有 6 句）
- **页前语境**：[61:39] So any questions about what the event log is [61:42] or why we would care to have an event log for context management. [61:47] Cool. [61:48] Then the next idea is memory uploading. [61:51] I'm going to discuss this one very briefly, [61:53] because our lecture on Wednesday will be all about memory. [61:56] So I'm just going to have the one slide on memory for today.
- **页后语境**：[62:49] So one way to do this context management [62:51] is to have these tool calls that enable [62:53] you to search over your memory, retrieve the memory, [62:56] so that the whole everything the model knows about you [62:59] doesn't have to be in the context window at any given time. [63:02] So like I said, we'll talk about this on Wednesday. [63:04] You can use RAG to do this, use tool calls. [63:07] There's several ways to actually implement the memory,

### P65 — Compaction

页面图：`slides/p065.png`（本地，不入库）｜飞书见全页底稿 P65

> 讲义文字（节选）：CS329Z: Engineering AI Agents Compaction • Have the LLM summarize prior  reasoning, action, observation  instances.  • Compress the history into fewer  tokens.  • Can be helpful for the  compaction itself to be agentic.

**出现 1 · [63:24](https://youtu.be/JC_pLC5EX_w?t=3804)–64:14**（置信距离 4）

- **本页讲解**：[63:24] Then compaction. [63:25] So compaction here, the way that it's represented [63:28] is we have these system prompt, user prompt, [63:31] and then we have all of these model reasoning action [63:34] observation loops. [63:36] So you can think to React. [63:37] This is the react pattern. [63:39] And so we have the model reason, take an action, observe, [63:42] and it gets too long, and so we need to compress it. [63:45] The simplest way to implement compaction [63:47] is just set your context length below what the model is truly [63:52] capable of handling, and you provide that to the model, …（另有 8 句）
- **页前语境**：[63:02] So like I said, we'll talk about this on Wednesday. [63:04] You can use RAG to do this, use tool calls. [63:07] There's several ways to actually implement the memory, [63:10] but this is one of the design patterns [63:11] is that you're going to want facts about the user [63:13] and things of that nature to be stored in the memory. [63:17] Any questions at a high level? [63:19] Like I said, we'll talk about this one in depth on Wednesday. [63:23] Cool.
- **页后语境**：[64:16] is to just, like I said, cut the context early [64:18] and then have the model compress it in the summary. [64:21] And that will be somewhat efficient. [64:22] But a better thing to do might be to have it use tools and stuff. [64:26] But as you probably know from interacting with agents, [64:28] you kind of have to sit there while it's compacting. [64:30] So there's some design decision trade-offs there. [64:33] But either way, this is one way of doing context management,

### P66 — Observation Masking

页面图：`slides/p066.png`（本地，不入库）｜飞书见全页底稿 P66

> 讲义文字（节选）：CS329Z: Engineering AI Agents Observation Masking Image Credit: https://arxiv.org/pdf/2508.21433v3

**出现 1 · [64:44](https://youtu.be/JC_pLC5EX_w?t=3884)–65:22**（置信距离 6）

- **本页讲解**：[64:40] But an alternative to compaction is observation masking. [64:44] And so you could see here, this is [64:46] from this paper that is making an argument like, [64:48] I believe the paper is titled The Complexity Trap. [64:51] And it's arguing that compaction is actually [64:54] a more complex way of doing context management [64:56] than what is needed. [64:58] And instead, you can do this thing called observation [65:00] masking. [65:01] And so they find that on a agent doing several different tasks, [65:07] like coding and math and all these things [65:08] that people use agents for, that a lot of the budget, …（另有 4 句）
- **页前语境**：[64:22] But a better thing to do might be to have it use tools and stuff. [64:26] But as you probably know from interacting with agents, [64:28] you kind of have to sit there while it's compacting. [64:30] So there's some design decision trade-offs there. [64:33] But either way, this is one way of doing context management, [64:38] is to compress it when it gets too long.
- **页后语境**：[65:22] But then because you're writing code that will like search [65:25] and get a web document and put the whole document in context [65:28] or write code and put all of the results [65:31] into a result file that the agent has to read, [65:33] it's actually the observations that blow up. [65:36] And so what you can do is instead of summarizing,

### P67 — Observation Masking

页面图：`slides/p067.png`（本地，不入库）｜飞书见全页底稿 P67

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2508.21433v3 Observation Masking • Instead of having an LLM  compact the context into a  summary you can take old  observations and truncate them.  • Especially useful for coding  agents where the observations  can be quite long.

**出现 1 · [65:38](https://youtu.be/JC_pLC5EX_w?t=3938)–66:06**（置信距离 3）

- **本页讲解**：[65:36] And so what you can do is instead of summarizing, [65:39] you can condense the observations. [65:41] And so you can truncate them and say, OK, in the past, [65:46] I've already acted on the information [65:48] that I needed from this observation. [65:50] So I can condense this to just a few lines, [65:52] or I could altogether delete the outputs of this observation. [65:56] And the nice thing is this plays well with the event log [65:59] system because the observations are logged in the event log. [66:02] So you can write a converter from the event log that says, [66:06] OK, after 10 more turns, I'm going
- **页前语境**：[65:20] take a small sliver of the context. [65:22] But then because you're writing code that will like search [65:25] and get a web document and put the whole document in context [65:28] or write code and put all of the results [65:31] into a result file that the agent has to read, [65:33] it's actually the observations that blow up.
- **页后语境**：[66:08] to start dropping observations from earlier in the conversation. [66:11] Of course, this is like a challenge with the KV cache [66:14] because now every time you're changing the input [66:16] to the model, you're invalidating the KV cache. [66:19] So there are system trade-offs to be made. [66:21] And maybe you decide I'm only going to cut the observations [66:23] every 10 conversation turns or every five conversation turns

### P68 — Observation Masking

页面图：`slides/p068.png`（本地，不入库）｜飞书见全页底稿 P68

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2508.21433v3 Observation Masking

**出现 1 · [66:44](https://youtu.be/JC_pLC5EX_w?t=4004)–67:28**（置信距离 3）

- **本页讲解**：[66:42] But this is another idea that people do. [66:44] And so this is some results on this observation masking idea. [66:47] Essentially, what they show is that on the x-axis here [66:51] is the cost of running this agent. [66:54] On the y-axis is the solve rate. [66:56] And then they compare LLM summary, which you can think of as compaction, [67:00] with this observation masking. [67:02] And you can see that typically, the two are very similar in terms of performance. [67:07] Sometimes observation masking can be a bit better. [67:09] But I wouldn't argue that it's very different. [67:12] But the thing is that it's actually going to be simpler and easier to do. [67:16] And then also, you have that additional latency …（另有 4 句）
- **页前语境**：[66:23] every 10 conversation turns or every five conversation turns [66:26] and then update my context and then re-prefill. [66:30] But this is a simpler solution. [66:32] Instead of having it do compaction, [66:34] you can do this sort of observation masking. [66:36] You might have to stack them together, because eventually, even [66:38] when you're doing this compression, you still [66:40] might hit your context limit.
- **页后语境**：[67:31] Then I think the last pattern we're [67:33] going to talk about for context management today

### P69 — Context Isolation

页面图：`slides/p069.png`（本地，不入库）｜飞书见全页底稿 P69

> 讲义文字（节选）：CS329Z: Engineering AI Agents Context Isolation Image Credit: https://www.langchain.com/blog/context-engineering-for-agents

**出现 1 · [67:34](https://youtu.be/JC_pLC5EX_w?t=4054)–68:10**（置信距离 6）

- **本页讲解**：[67:33] going to talk about for context management today [67:35] is context isolation. [67:36] And so there are a couple ways to do context isolation. [67:40] One is subagents. [67:42] So when you have a specific task that's [67:44] going to involve a lot of searching and reasoning [67:48] over documents, and you can imagine [67:50] this will blow up your context, [67:51] it can be useful to dispatch a subagent to do this. [67:54] And so you can have your main agent have abilities [67:57] to spawn subagents that will then flood their context [68:01] with all of this information that is needed to solve the task …（另有 2 句）
- **页前语境**：[67:27] But any questions about observation masking? [67:31] Then I think the last pattern we're
- **页后语境**：[68:11] So this is one way to have better context management. [68:15] You have just isolated context windows for each of the subagents. [68:19] And then, like I said, the report back. [68:21] And another way of doing this context isolation

### P70 — Context Isolation: Progressive Disclosure

页面图：`slides/p070.png`（本地，不入库）｜飞书见全页底稿 P70

> 讲义文字（节选）：CS329Z: Engineering AI Agents Context Isolation: Progressive Disclosure Image Credit: https://www.anthropic.com/engineering/ equipping-agents-for-the-real-world-with-agent-skills You don’t need all tools  and context in the initial  prompt, you can disclose  things later as needed  (e.g. skill files

**出现 1 · [68:22](https://youtu.be/JC_pLC5EX_w?t=4102)–69:02**（置信距离 5）

- **本页讲解**：[68:21] And another way of doing this context isolation [68:23] is progressive disclosure. [68:26] So this is done, in part, through things like skill files. [68:30] So if you're familiar with skill files for agents, [68:33] you can write out, this is how you would do a conversion [68:37] from PDF, or this is how you should process PDFs. [68:41] So this is a skill file that says, here are all the things [68:44] you need to know about how to process a PDF, [68:47] and some code to do this. [68:50] And then when a model actually has [68:52] to interact with a PDF, it can call upon the PDF skill file [68:57] and then add all of this details to its context …（另有 2 句）
- **页前语境**：[68:09] running the orchestration. [68:11] So this is one way to have better context management. [68:15] You have just isolated context windows for each of the subagents. [68:19] And then, like I said, the report back.
- **页后语境**：[69:04] is we can have all of these skills and capabilities [69:06] that we want the model to be able to do, [69:08] but we don't need to have them all in the context. [69:10] We can have the model actually request the information [69:12] when it needs it to be able to do this. [69:16] And this is, like I said, in practice, [69:18] we do this through things like skill files.

### P71 — Context Management

页面图：`slides/p071.png`（本地，不入库）｜飞书见全页底稿 P71

> 讲义文字（节选）：CS329Z: Engineering AI Agents Context Management NOTE: These strategies are all compatible.  You can  first offload knowledge to memory then compact the  context.  You can both use an event log to build the  context and truncate the observations.  Real systems  are combinations of many or all of the

**出现 1 · [69:22](https://youtu.be/JC_pLC5EX_w?t=4162)–69:42**（置信距离 2）

- **本页讲解**：[69:18] we do this through things like skill files. [69:22] One final note about context management [69:24] is that these strategies are all compatible. [69:27] So you can first offload the knowledge to memory, [69:30] then compact the context. [69:31] You can use an event log and then truncate the observations. [69:35] So the real agentic systems tend to be combinations [69:39] of these sort of design patterns. [69:41] Any questions about context management?
- **页前语境**：[69:02] So the progressive disclosure idea [69:04] is we can have all of these skills and capabilities [69:06] that we want the model to be able to do, [69:08] but we don't need to have them all in the context. [69:10] We can have the model actually request the information [69:12] when it needs it to be able to do this. [69:16] And this is, like I said, in practice,
- **页后语境**：[69:46] Yes. [69:48] Skills different from tools? [69:52] Yeah, so how are skills different than tools? [69:54] So tools are things that specifically take [69:57] action on the environment. [69:58] And so you can call a tool. [69:59] But when you call a skill, what happens [70:01] is it adds all that context to the agent's working memory,

### P72 — Recap

页面图：`slides/p072.png`（本地，不入库）｜飞书见全页底稿 P72

> 讲义文字（节选）：CS329Z: Engineering AI Agents Recap

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Recap

### P73 — Context Management Taxonomy

页面图：`slides/p073.png`（本地，不入库）｜飞书见全页底稿 P73

> 讲义文字（节选）：CS329Z: Engineering AI Agents Context Management Taxonomy Image Credit: https://www.langchain.com/blog/context-engineering-for-agents

**出现 1 · [71:16](https://youtu.be/JC_pLC5EX_w?t=4276)–71:44**（置信距离 2）

- **本页讲解**：[71:15] And I want to talk about pi for a bit. [71:17] But I did want to mention this is a context management taxonomy that [71:20] comes from this Lang chain blog post. [71:23] But basically, these are the things we just talked about. [71:25] So you have four different categories, right context, select context, [71:29] compressed context, and isolate context. [71:31] And so the compressed context is like the observation masking [71:33] and compaction we talked about. [71:35] Isolate context is things like the progressive disclosure [71:38] and dispatching to sub-agents. [71:40] And then writing context and selecting context [71:42] has to do with retrieval and memory. …（另有 1 句）
- **页前语境**：[70:52] you call upon the skill to add that to the context. [70:56] So basically, yes, it does add all of the skill file names, [71:00] essentially, to the context. [71:01] But it doesn't add all the contents of the skill file yet. [71:06] Yes, exactly. [71:07] That just becomes a part of the system prompt, which [71:09] survives compaction. [71:10] Yeah, good question. [71:11] Cool. [71:12] Let me move on, because we only have five minutes left.
- **页后语境**：（无）

### P74 — Context Management Taxonomy

页面图：`slides/p074.png`（本地，不入库）｜飞书见全页底稿 P74

> 讲义文字（节选）：CS329Z: Engineering AI Agents Context Management Taxonomy Image Credit: https://www.langchain.com/blog/context-engineering-for-agents This Wednesday Next Monday

**出现 1 · [71:44](https://youtu.be/JC_pLC5EX_w?t=4304)–71:50**（置信距离 2）

- **本页讲解**：[71:44] And we will talk about the memory stuff on Wednesday [71:47] and multi-agents on next Monday. [71:49] But to recap, these are all different design patterns
- **页前语境**：（无）
- **页后语境**：（无）

### P75 — Recap

页面图：`slides/p075.png`（本地，不入库）｜飞书见全页底稿 P75

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://www.anthropic.com/engineering/building-effective-agents Recap • Event Logs, Memory, Compaction,  Observation Masking, and Context Isolation  make up a few key design patterns for  context management.  • Real systems combine these patterns  together

**出现 1 · [71:50](https://youtu.be/JC_pLC5EX_w?t=4310)–72:08**（置信距离 2）

- **本页讲解**：[71:49] But to recap, these are all different design patterns [71:53] that will help with context management. [71:55] And real systems combine these patterns together [71:57] to manage the context. [71:59] But when you're designing how you manage your context, [72:01] you should think of keeping the context focused. [72:04] And you should think of preserving continuity. [72:07] So in the last five minutes, let's just talk through PI.
- **页前语境**：（无）
- **页后语境**：[72:10] So PI is a minimalist agent harness.

### P76 — Case Study: Pi

页面图：`slides/p076.png`（本地，不入库）｜飞书见全页底稿 P76

> 讲义文字（节选）：CS329Z: Engineering AI Agents Case Study: Pi Workflows vs Agents Workflow Designs Reasoning Designs Context Designs Case Study

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Case Study: Pi Workflows vs Agents Workflow Designs Reasoning Designs Context Designs Case Study

### P77 — Pi Minimalist Agent Harness

页面图：`slides/p077.png`（本地，不入库）｜飞书见全页底稿 P77

> 讲义文字（节选）：CS329Z: Engineering AI Agents Pi Minimalist Agent Harness

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Pi Minimalist Agent Harness

### P78 — Pi Design Philosophy

页面图：`slides/p078.png`（本地，不入库）｜飞书见全页底稿 P78

> 讲义文字（节选）：CS329Z: Engineering AI Agents Pi Design Philosophy “Pi is a minimal agent harness. Adapt Pi to your workflows, not the other way around.” Pi is an extremely basic harness and people build tons of extensions on top to add all  the features of other mainstream harnesses. Things Pi is lacking:  • No Su

**出现 1 · [72:12](https://youtu.be/JC_pLC5EX_w?t=4332)–72:40**（置信距离 2）

- **本页讲解**：[72:10] So PI is a minimalist agent harness. [72:13] And the design philosophy behind PI [72:16] is that you should be adapting PI to your workflows, [72:19] not adapting your workflows to Py. [72:22] So it's really meant to be a minimal thing [72:24] that you can build on top of. [72:25] It's extremely basic [72:27] and people build tons of extensions on top. [72:29] So things that Py is lacking, [72:31] no sub-agents, no permission checks, [72:33] no plan mode, no to-do lists, [72:35] no running batch in the background, …（另有 2 句）
- **页前语境**：[72:07] So in the last five minutes, let's just talk through PI.
- **页后语境**：（无）

### P79 — Pi Tools

页面图：`slides/p079.png`（本地，不入库）｜飞书见全页底稿 P79

> 讲义文字（节选）：CS329Z: Engineering AI Agents Pi Tools • Only read, bash, edit,  and write are enabled  by default.  • Minimal tool bloat.  • All other tools are  subsets of bash. Image Credit: https://pi.dev/docs/latest/cli#tools

**出现 1 · [72:40](https://youtu.be/JC_pLC5EX_w?t=4360)–73:12**（置信距离 3）

- **本页讲解**：[72:40] So we'll start by talking about what tools Py has. [72:42] And this is the list of all the tools [72:44] that Py has built in at least. [72:46] So it's things like read, write, bash, PowerShell, edit, grep, [72:51] find, ls. [72:52] And by default, only four of these are actually enabled. [72:56] Read, bash, edit, and write are the tools [72:59] that are enabled by default. So you really [73:01] have a very minimal tool bloat. [73:03] And everything else is actually kind of a subset of bash [73:08] because you can write code to execute in the terminal. [73:12] The agent loop for py is react.
- **页前语境**：（无）
- **页后语境**：（无）

### P80 — Pi Agent Loop

页面图：`slides/p080.png`（本地，不入库）｜飞书见全页底稿 P80

> 讲义文字（节选）：CS329Z: Engineering AI Agents Pi Agent Loop Pi has a ReAct style loop of reasoning before acting on JSON tool calls. Context is built as a tree, and you can return to a prior branch to continue a  different thread of the conversation.

**出现 1 · [73:12](https://youtu.be/JC_pLC5EX_w?t=4392)–73:42**（置信距离 7）

- **本页讲解**：[73:12] The agent loop for py is react. [73:14] So it does reasoning before acting on JSON tool calls. [73:19] However, because the tools are so minimal, [73:21] I do want to point out that a Bash tool call could be something [73:25] kind of like code acting. [73:27] So you say, I'm going to call Bash, but then I'm [73:29] going to write this whole script in Bash. [73:32] So that's the way you can kind of put those parts together. [73:36] Context is built as a tree, and you can return to a prior branch. [73:40] So this is kind of like the event log sort of system,
- **页前语境**：（无）
- **页后语境**：[73:42] where we have all of the things being added to this tree data [73:45] structure. [73:46] And then you can actually roll back the conversation [73:49] to a prior point and branch off of that. [73:53] So for context management, Py has an event log,

### P81 — Pi Context Management

页面图：`slides/p081.png`（本地，不入库）｜飞书见全页底稿 P81

> 讲义文字（节选）：CS329Z: Engineering AI Agents Pi Context Management Image Credit: https://pi.dev/docs/latest/compaction 1. Event Log to LLM Input Conversion 2. Progressive Disclosure through Skill Files 3. Compaction

**出现 1 · [73:54](https://youtu.be/JC_pLC5EX_w?t=4434)–74:18**（置信距离 1）

- **本页讲解**：[73:53] So for context management, Py has an event log, [73:56] and it converts it to LOM inputs. [73:59] It also has this progressive disclosure through skill files. [74:02] So that's built into Py. [74:04] And it does do compaction in the standard way, [74:08] where it defines a cutoff point. [74:10] So it says, first kept entry ID is going to be, everything after that [74:15] is going to be kept verbatim. [74:16] But everything before that needs to be compressed.
- **页前语境**：[73:40] So this is kind of like the event log sort of system, [73:42] where we have all of the things being added to this tree data [73:45] structure. [73:46] And then you can actually roll back the conversation [73:49] to a prior point and branch off of that.
- **页后语境**：[74:19] And so it'll provide everything before that to an LLM, ask it to summarize it. [74:22] And then later, when it's calling it, now it [74:24] has the system prompt, the summary, and then [74:26] all the verbatim turns of the conversation that it did not compress. [74:32] And then the last thing to note about pi is the safety. [74:36] So some agent harnesses will have things

### P82 — Pi Safety

页面图：`slides/p082.png`（本地，不入库）｜飞书见全页底稿 P82

> 讲义文字（节选）：CS329Z: Engineering AI Agents Pi Safety Pi runs at the same permissions as the process, and  has no popups to ask for permission, so consider it  always on auto-mode with no protections.

**出现 1 · [74:36](https://youtu.be/JC_pLC5EX_w?t=4476)–74:56**（置信距离 3）

- **本页讲解**：[74:36] So some agent harnesses will have things [74:38] like asking for permission to run a dangerous command, [74:41] or auto mode versus manual, and stuff like that. [74:44] Py does not do any of this. [74:46] It runs at the same permissions as the process [74:48] that you execute it in. [74:50] It has no pop-ups to ask for permission, [74:52] so you can basically consider it always on auto mode [74:55] when it's running.
- **页前语境**：[74:16] But everything before that needs to be compressed. [74:19] And so it'll provide everything before that to an LLM, ask it to summarize it. [74:22] And then later, when it's calling it, now it [74:24] has the system prompt, the summary, and then [74:26] all the verbatim turns of the conversation that it did not compress. [74:32] And then the last thing to note about pi is the safety.
- **页后语境**：（无）

### P83 — Recap

页面图：`slides/p083.png`（本地，不入库）｜飞书见全页底稿 P83

> 讲义文字（节选）：CS329Z: Engineering AI Agents Recap • Pi is designed to be a minimalist harness.  • The community has built several extensions.  • The default tools are bash, read, write, and  edit.  • Pi is a ReAct style agent.  • Context is managed through event logs,  progressive disclosure, and compaction.  • P

**出现 1 · [74:56](https://youtu.be/JC_pLC5EX_w?t=4496)–75:16**（置信距离 4）

- **本页讲解**：[74:55] when it's running. [74:57] To recap, Py is designed as a minimalist harness. [75:01] The community has built several extensions on top of it. [75:04] The default tools are Bash, Read, Write, and Edit. [75:07] It's a React-style agent. [75:09] Context is managed through event logs, [75:11] progressive disclosure, and compaction, [75:12] and has no safeguards built in. [75:15] So, any questions about Pi?
- **页前语境**：（无）
- **页后语境**：[75:18] I think this is close to the end, [75:19] so we have time for a question. Yes. [75:21] Why is it so good there? [75:22] But I can still build this thing. [75:25] There's no safeguards built on this. [75:27] Yeah, yeah. Question is, [75:28] why is it so good? It sounds dangerous. [75:31] So, the reason that Pi is surprisingly as good as it is, [75:35] I think, is like the underlying models have

### P84 — Summary

页面图：`slides/p084.png`（本地，不入库）｜飞书见全页底稿 P84

> 讲义文字（节选）：CS329Z: Engineering AI Agents Summary Workflows vs Agents Workflow Designs Reasoning Designs Context Designs Case Study

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Summary Workflows vs Agents Workflow Designs Reasoning Designs Context Designs Case Study

### P85 — Summary

页面图：`slides/p085.png`（本地，不入库）｜飞书见全页底稿 P85

> 讲义文字（节选）：CS329Z: Engineering AI Agents Summary • Review: Workflows vs Agents   • Workflow Design Patterns   • Agent Design Patterns: Reasoning/Acting  • Agent Design Patterns: Context  • Case Study: Pi

**出现 1 · [76:32](https://youtu.be/JC_pLC5EX_w?t=4592)–76:42**（置信距离 1）

- **本页讲解**：[76:32] We talked about workflows versus agents, workflow design patterns, [76:36] and then two types of agent design patterns, [76:39] and we finished with a case study on pi. [76:41] So that's everything for today.
- **页前语境**：[76:12] Good question. [76:12] Can you get a crappier model and use a better harness? [76:14] Yeah, that's true. [76:15] I think the harness, the best models [76:17] need a very simple harness, but bad models [76:19] need better harnesses. [76:20] So this is a trade-off you could test for. [76:23] That's a good question. [76:25] Cool. [76:26] In summary, I guess, I'll finish off. [76:28] And then you're free to ask me questions after class.
- **页后语境**：[76:43] Please remember to come to class on Wednesday [76:45] to talk about memory.

### P86 — Remember to come to class Wednesday

页面图：`slides/p086.png`（本地，不入库）｜飞书见全页底稿 P86

> 讲义文字（节选）：CS329Z: Engineering AI Agents Remember to come to class Wednesday  where we will talk about Memory!

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Remember to come to class Wednesday  where we will talk about Memory!

## 无投影时段（讲者镜头 / 白板）

### [02:30](https://youtu.be/JC_pLC5EX_w?t=150)–03:34（1.1 分钟）

[02:29] And then, like I said, we're going to do a case study. [02:31] Any questions about the lecture overview today? [02:36] Yes? [02:37] Or are there generally specific customers every time? [02:40] Are there areas that you kind of don't? [02:43] Just because it's not, it will irritate everyone [02:45] and make it less understandable? [02:47] Yeah, this is a good question. [02:49] The question is, like I mentioned, [02:50] we need to customize every time, [02:52] but is there anywhere that you don't customize? [02:54] I think there are, I think that agents are pretty novel. [02:58] And so things are still ironing out, [03:00] but a few things that I think will hold for a while [03:03] are going to be the reasoning design pattern [03:06] that I'll talk about for like React [03:08] has been pretty persistent. [03:10] So I'll point that out. [03:11] And then MCPs are sort of growing as like a very common way [03:15] to do tool structure your tools. …（另有 8 句）

### [06:28](https://youtu.be/JC_pLC5EX_w?t=388)–06:50（0.4 分钟）

[06:28] So this is like an example. [06:29] Both of these are like this sort of like IT customer support [06:32] setting, but in one case, it's just looking up [06:34] the policy and replying. [06:36] In the other, it's actually going and solving the issue. [06:39] So any questions about workflows versus agents? [06:41] Otherwise, we'll dive into the design patterns behind them. [06:46] Great, OK. [06:47] So workflow design patterns, we're [06:50] going to start with the anthropic workflow taxonomy, which

### [08:16](https://youtu.be/JC_pLC5EX_w?t=496)–08:36（0.3 分钟）

[08:14] And the idea here is you could have something where you write a prompt. [08:19] In our case of the email, for instance, we could have said, given this email, [08:25] extract all of the events, pick an emoji, and call the command [08:29] to add it to the calendar. [08:30] But we chose to split those into separate calls. [08:33] First, extract the events, then pick the emoji. [08:36] The idea for this is you want to decompose,

### [10:14](https://youtu.be/JC_pLC5EX_w?t=614)–10:38（0.4 分钟）

[10:14] it's like a math problem solving thing. [10:16] And the first model call is to determine [10:19] the difficulty of the math problem. [10:20] And if it's a simple problem, we're [10:21] going to give it to a really small 3B model. [10:24] But if it's a frontier math problem, [10:27] maybe this needs to go to GPT 5.4 or something like that. [10:31] So this is the idea of the routing design pattern. [10:35] The next one is parallelization. [10:38] So there's two types of parallelization.

### [11:40](https://youtu.be/JC_pLC5EX_w?t=700)–12:12（0.5 分钟）

[11:40] you solved this math problem five times, you [11:42] got the same solution three of the five times. [11:44] That's the solution that we're going to move on with. [11:47] And so the sectioning enables focusing each call [11:52] on an individual aspect. [11:53] So if there's multiple things you wanted to process, [11:55] another example would be, let's say [11:57] you're building an LLM as a judge evaluation system, [11:59] and you have a rubric with 10 items, [12:01] you might process all 10 of those items in parallel. [12:04] And then it's also more focused, but it's not adding to your latency. [12:08] So that's an example of why you'd want to use parallelization.

### [12:40](https://youtu.be/JC_pLC5EX_w?t=760)–13:04（0.4 分钟）

[12:40] like build Photoshop from scratch or something like that. [12:43] That's something that's going to require a lot of independent pieces. [12:46] It's like, OK, I need to build the UI. [12:48] I need to build the color picker. [12:50] So you can dispatch all these tasks and say, [12:53] OK, each of these sub-agents needs to work on this. [12:56] The same thing applies to workflows too. [12:58] And I'll show an example of an orchestrator worker [13:00] in a slide in the moment. [13:02] But basically, the LLM dynamically breaks down the tasks

### [14:08](https://youtu.be/JC_pLC5EX_w?t=848)–14:56（0.8 分钟）

[14:05] So what I mean by this is there's some situations where [14:09] maybe the type of feedback you want to optimize for [14:11] is human preferences or something like that that the LLM doesn't have [14:14] a good sense of. [14:15] Then you might need to think of more user-in-the-loop ways of optimizing [14:18] your system or something like that, rather than using an LLM for this. [14:22] But if you have these two conditions that there's [14:24] way to articulate the feedback and that LLMs are [14:27] capable of providing that feedback, or you could even [14:29] imagine some sort of external verifier providing this feedback, [14:33] then this is a pattern that's really nice for optimizing [14:36] the output there. [14:38] So that is, overall, the taxonomy. [14:41] I'm going to do an example of how we can compose these [14:44] and put them together. [14:46] Any questions about this taxonomy or design pattern [14:51] space? [14:56] Then I'm going to talk about how we can compose them.

### [17:56](https://youtu.be/JC_pLC5EX_w?t=1076)–18:22（0.4 分钟）

[17:53] but I think it's still an example of orchestrator workers, [17:56] where we generate a bunch of perspectives at the initial creation [18:01] of this program. [18:02] We didn't define that you need to create three perspectives, [18:05] and these are the perspectives. [18:07] Instead, we went from the topic and generated [18:09] however many perspectives we thought were relevant to this topic. [18:13] I think in the code itself, there's a hyperparameter [18:15] where you can set a maximum, but the LLM is actually [18:18] deciding how many perspectives should we generate for this article.

### [19:18](https://youtu.be/JC_pLC5EX_w?t=1158)–19:56（0.6 分钟）

[19:17] to form the outline. [19:18] So any questions about the storm system? [19:20] I'll show some results from it. [19:22] But this is how it applies. [19:23] Yes? [19:24] Do you have internet access, or do you [19:26] use a computer flight system? [19:28] Good question. [19:29] The question is, did it have internet access? [19:31] Yes. [19:31] It can search online to find sources. [19:35] Any other questions? [19:37] Yes. [19:38] I'm kind of sure why does it directly generate a graph [19:43] outline? [19:45] doesn't make a lot of sense to go through steps on the right [19:50] compared to what you just did on the left, which [19:53] is just direct generation. [19:54] Sure, yeah. [19:55] So the question is, why do you need

### [20:14](https://youtu.be/JC_pLC5EX_w?t=1214)–23:10（2.9 分钟）

[20:14] like that. [20:14] So that was the reason is inducing this diversity [20:17] and getting a broader perspectives, yeah. [20:22] Yes? [20:23] Yeah, a question. [20:23] So I think many of these are multi-agents. [20:25] So it's very hard to compare like a five or 10 or 20. [20:30] So they all can do the work, right? [20:33] Yeah, so the question or the, [20:35] I guess the statement is that a lot of them are multi-agents. [20:38] Seems like because they are multi-agent systems, [20:40] so it's hard to kind of compare them or benchmark them. [20:44] Yeah, so I guess the question is, [20:47] Like, how do you benchmark multi-agent systems [20:48] and compare against multi-agent systems? [20:52] Yeah. [20:52] So we're going to talk on next Monday about multi-agent systems. [20:55] So I will include some there. [20:58] I think you have to be careful about, like, [21:01] I guess you have to define what you care about to compare. …（另有 51 句）

### [23:24](https://youtu.be/JC_pLC5EX_w?t=1404)–23:46（0.4 分钟）

[23:20] use the same size LLM throughout the whole process. [23:24] But what I will say is that's another thing you can do, [23:27] is you can design the system to do this sort of. [23:30] That's somewhere where the ties into the evaluator optimizer [23:34] pattern, where your evaluator could be a bigger model [23:38] and decide that the work was sufficient or insufficient [23:40] from the smaller model and give it feedback to go work again [23:43] and stuff like that. [23:44] So I think you could imagine, I don't

### [26:24](https://youtu.be/JC_pLC5EX_w?t=1584)–27:36（1.2 分钟）

[26:21] And then the output is an architecture for a workflow. [26:24] So let's talk about what these inference time techniques are. [26:28] First of all, we have a generator. [26:31] And the generator just is the simplest thing. [26:34] It takes a query and it generates a response. [26:36] So that's just like a sort of building block [26:38] that you need to solve problems in this setting. [26:42] Fuser will take multiple candidate responses [26:44] and fuse them together into a single response. [26:46] So this is like aggregating, essentially. [26:48] And it's an LLM that does this. [26:50] So it looks at multiple inputs. [26:51] And it says, does some reasoning over it [26:54] and decides to fuse it together into one output. [26:58] Then we have a critic. [27:00] And so this will generate strengths and weaknesses for each candidate response. [27:03] So you can think of this as along that evaluator optimizer paradigm [27:07] where it's giving feedback on a response. [27:10] We have ranker. [27:12] And what the ranker does is take a bunch of responses, …（另有 7 句）

### [28:10](https://youtu.be/JC_pLC5EX_w?t=1690)–29:20（1.2 分钟）

[28:09] Question, yeah. [28:11] How are each of the models trained? [28:15] OK, the question is, how are each of the models trained? [28:17] They use off-the-shelf large language models, [28:19] and they just prompt them for these techniques. [28:21] Good question. [28:23] Any other questions? [28:24] Yes. [28:25] be, uh, the ranking, how do you, and why it's ranked, [28:28] so the model's got to be bigger, so it's still something [28:30] that you should kind of expect from that. [28:32] Uh, good question. The question is, [28:34] should we expect LMs to be good at ranking, [28:36] or is this something that they still need to improve on? [28:38] Uh, I think this is like a sort of, [28:40] like, difficult question to answer because it varies, [28:43] but I would say that, uh, [28:44] it's based on context quite a bit. [28:47] So if you're trying to rank a few things, uh, [28:49] I think LMs have gotten pretty good at, like, …（另有 14 句）

### [30:28](https://youtu.be/JC_pLC5EX_w?t=1828)–32:06（1.6 分钟）

[30:27] for math rather than I guess you can think of an alternative workflow is just generate [30:31] the answer or even like some human proposed systems of like self-critique and stuff like [30:36] that. [30:37] Yes, I'm seeing some questions. [30:39] Yeah. [30:40] So variance in kind of the different models in the generator. [30:44] So where did it response basically very different? [30:48] The question is do you get very different responses from the generator? [30:51] I think that's, yes, I think that that's the idea. [30:55] It's like why you'd want to scale up so many generators, [30:57] because if you're not getting much variance, [30:59] and they optimize over the models they selected too. [31:02] So they chose model, or ideally the search process [31:05] chose models that would answer in diverse ways. [31:07] If you don't have diversity, then your whole pipeline [31:10] collapses here. [31:11] So yeah, that's the idea. [31:12] All right, I think there was a question over here. [31:14] What's your approach? [31:16] Because what you've, all of this models, …（另有 21 句）

### [33:38](https://youtu.be/JC_pLC5EX_w?t=2018)–33:58（0.3 分钟）

[33:37] So I think with that, let's move on [33:39] to agents, which is, I guess, what you all signed up [33:41] for the class to do. [33:42] Vining workflows are still interesting, [33:44] but let's talk about agents now. [33:46] So agents, how it compares to a workflow, [33:49] as just a review, we'll have an LLM call, [33:52] interact with the environment, [33:54] get feedback from the environment, [33:55] and the LLM decides when to stop. [33:58] But in this, what we really need to design

### [42:34](https://youtu.be/JC_pLC5EX_w?t=2554)–44:38（2.1 分钟）

[42:33] I think part of this is avoiding trying [42:35] to build a more complicated retrieval over the memories, [42:38] but I will show you in the memory lecture on Wednesday, [42:42] several patterns for how to design memory [42:44] that allow you to have lots of prior experience [42:47] and actually retrieve from those. [42:48] So it's a good question. [42:50] Yes. [42:51] The hardness of the system, how does it actually [42:55] do the reflection is kind of like prompted itself [42:57] to do the reflection. [42:58] Yeah, yeah. [42:59] The question is, what's the hardness of the system? [43:00] How does it actually do the reflection? [43:02] It's all prompted. [43:03] So a lot of these earlier papers, they [43:06] don't have super sophisticated sandboxing and stuff like that. [43:09] It's really just prompt the model to reflect. [43:12] So look at the trajectory and write a reflection on it. [43:15] Yeah. …（另有 38 句）

### [48:30](https://youtu.be/JC_pLC5EX_w?t=2910)–49:12（0.7 分钟）

[48:28] But most of the time, the code leads to fewer actions [48:33] than having to take these JSON actions or text actions. [48:36] And so that is also more efficient. [48:39] Yes, question. [48:40] When you do this, how do you make sure [48:42] that you don't accidentally expose more tools than [48:45] necessarily? [48:46] Yeah, this is a good question. [48:47] The question is, how do you make sure you don't accidentally [48:49] expose more tools than necessary? [48:50] Because obviously, tools can then confuse the model. [48:54] So I'll show you in the context management section [48:57] a bit about this. [48:58] But there's an idea called procedural disclosure. [49:01] And so you disclose which tools are available only [49:05] when they are needed. [49:06] And so this is a way of accomplishing that, a good question.

### [49:28](https://youtu.be/JC_pLC5EX_w?t=2968)–51:18（1.8 分钟）

[49:25] So the first paper I'll talk about that does this [49:28] is called Riwoo, which is reasoning without observation. [49:33] And so what we have here is we are [49:36] going to create a plan based on this same QA-type task. [49:40] In the early days of agents, QA was maybe [49:44] the most common way to evaluate agents. [49:46] So you see a lot of papers doing this hotpot QA-style task. [49:50] So the idea is we're going to start [49:53] by trying to find what is the name of the cognac [49:56] house that makes the main ingredient of the henchata. [49:59] So actually, I'd be completely lost [50:00] if someone asked me this question. [50:02] I have no clue what they're talking about. [50:03] But what the agent does is it creates a plan. [50:07] So it will say, let's start by searching for more information [50:11] about the henchada. [50:12] And it decides to look at Wikipedia for the henchada. [50:15] Find out what the main ingredient of the henchada is. [50:18] It asks an LLM based on this article. [50:20] Given the context of the Wikipedia article, …（另有 21 句）

### [53:24](https://youtu.be/JC_pLC5EX_w?t=3204)–54:06（0.7 分钟）

[53:23] So that's the idea of the planning that executing. [53:27] One thing I'll mention about this is, in a lot of ways, [53:30] this has kind of been superseded by code generation. [53:33] Because, like I said, instead of having to generate a dynamic workflow [53:37] graph, you can have the model just generate all the code you want to execute. [53:40] And that gives you even more flexibility. [53:42] But I think it's important to talk about this pattern, [53:46] because planning within agents is also still an important concept [53:50] and still used for orchestration and stuff like that. [53:52] So any questions about this before I move on to the next section? [53:56] Yeah. [53:56] The question is, like, how does the dynamic aspect work?

### [56:10](https://youtu.be/JC_pLC5EX_w?t=3370)–56:56（0.8 分钟）

[56:09] the context of the LLM. [56:11] And I showed this figure in lecture two, [56:13] but I wanted to bring it back because it's now [56:15] relevant to what we're talking about here. [56:18] So this is the idea of prompt engineering versus context [56:20] engineering. [56:21] And so I'm sure everyone's familiar with prompt engineering [56:24] where you have to write a very specific prompt to get [56:26] the model to behave in the way that you'd like it to and then [56:29] respond. [56:31] And so this was all the rage in, I guess, what, 2022, 2023. [56:36] And now we have to worry about context engineering, where [56:38] we have so much possible context to give to the model, [56:41] so many different docs that we could provide, tools, [56:45] instructions, domain knowledge, all of these things. [56:48] And we need to snip it down and fit it in the context [56:50] window so that we can have the agent operate on that context. [56:54] And the reason that this is important, a slide that D had

### [57:14](https://youtu.be/JC_pLC5EX_w?t=3434)–57:34（0.3 分钟）

[57:13] The models, they're getting better and better and better. [57:16] But still, we should do this context engineering [57:19] to make the agents work with the models of today. [57:21] And even the best models will still do better [57:25] if you do good context engineering. [57:28] So we care about making sure the right contents are in the context. [57:34] So some principles of context engineering

### [58:10](https://youtu.be/JC_pLC5EX_w?t=3490)–58:34（0.4 分钟）

[58:09] and progress of the system. [58:11] When you're making changes to the context, [58:13] I think a simple context is just keeping all the history, [58:16] like I said. [58:17] And that will maintain all of the past things [58:20] that you've tried and all this. [58:21] But when we need to start snipping away at the context [58:24] and managing the context, what we don't want to lose [58:26] is design requirements and constraints that if we lose them, [58:30] then the agent will behave in ways that we didn't anticipate.

### [61:40](https://youtu.be/JC_pLC5EX_w?t=3700)–62:00（0.3 分钟）

[61:39] So any questions about what the event log is [61:42] or why we would care to have an event log for context management. [61:47] Cool. [61:48] Then the next idea is memory uploading. [61:51] I'm going to discuss this one very briefly, [61:53] because our lecture on Wednesday will be all about memory. [61:56] So I'm just going to have the one slide on memory for today. [62:00] But the idea here is we can store things to memory or write files.

### [62:48](https://youtu.be/JC_pLC5EX_w?t=3768)–63:24（0.6 分钟）

[62:47] and recall them from the file system. [62:49] So one way to do this context management [62:51] is to have these tool calls that enable [62:53] you to search over your memory, retrieve the memory, [62:56] so that the whole everything the model knows about you [62:59] doesn't have to be in the context window at any given time. [63:02] So like I said, we'll talk about this on Wednesday. [63:04] You can use RAG to do this, use tool calls. [63:07] There's several ways to actually implement the memory, [63:10] but this is one of the design patterns [63:11] is that you're going to want facts about the user [63:13] and things of that nature to be stored in the memory. [63:17] Any questions at a high level? [63:19] Like I said, we'll talk about this one in depth on Wednesday. [63:23] Cool. [63:24] Then compaction.

### [64:14](https://youtu.be/JC_pLC5EX_w?t=3854)–64:44（0.5 分钟）

[64:12] So this is a trade-off because the simplest thing [64:16] is to just, like I said, cut the context early [64:18] and then have the model compress it in the summary. [64:21] And that will be somewhat efficient. [64:22] But a better thing to do might be to have it use tools and stuff. [64:26] But as you probably know from interacting with agents, [64:28] you kind of have to sit there while it's compacting. [64:30] So there's some design decision trade-offs there. [64:33] But either way, this is one way of doing context management, [64:38] is to compress it when it gets too long. [64:40] But an alternative to compaction is observation masking.

### [66:06](https://youtu.be/JC_pLC5EX_w?t=3966)–66:44（0.6 分钟）

[66:06] OK, after 10 more turns, I'm going [66:08] to start dropping observations from earlier in the conversation. [66:11] Of course, this is like a challenge with the KV cache [66:14] because now every time you're changing the input [66:16] to the model, you're invalidating the KV cache. [66:19] So there are system trade-offs to be made. [66:21] And maybe you decide I'm only going to cut the observations [66:23] every 10 conversation turns or every five conversation turns [66:26] and then update my context and then re-prefill. [66:30] But this is a simpler solution. [66:32] Instead of having it do compaction, [66:34] you can do this sort of observation masking. [66:36] You might have to stack them together, because eventually, even [66:38] when you're doing this compression, you still [66:40] might hit your context limit. [66:42] But this is another idea that people do.

### [69:02](https://youtu.be/JC_pLC5EX_w?t=4142)–69:22（0.3 分钟）

[69:02] So the progressive disclosure idea [69:04] is we can have all of these skills and capabilities [69:06] that we want the model to be able to do, [69:08] but we don't need to have them all in the context. [69:10] We can have the model actually request the information [69:12] when it needs it to be able to do this. [69:16] And this is, like I said, in practice, [69:18] we do this through things like skill files.

### [69:42](https://youtu.be/JC_pLC5EX_w?t=4182)–71:16（1.6 分钟）

[69:41] Any questions about context management? [69:46] Yes. [69:48] Skills different from tools? [69:52] Yeah, so how are skills different than tools? [69:54] So tools are things that specifically take [69:57] action on the environment. [69:58] And so you can call a tool. [69:59] But when you call a skill, what happens [70:01] is it adds all that context to the agent's working memory, [70:06] like the context window. [70:07] And so it'll say, these are all the things you should do. [70:09] And then the agent still has to go call the tools [70:11] and everything to actually do it. [70:12] So it's this way of essentially putting that information [70:16] into the context. [70:17] That's the idea. [70:17] Yeah, good question. [70:18] Yeah, another question? [70:19] Yeah, this is a good question. [70:39] How do you list out all the skills and stuff like that is kind of the question. …（另有 15 句）

### [75:16](https://youtu.be/JC_pLC5EX_w?t=4516)–76:32（1.3 分钟）

[75:15] So, any questions about Pi? [75:18] I think this is close to the end, [75:19] so we have time for a question. Yes. [75:21] Why is it so good there? [75:22] But I can still build this thing. [75:25] There's no safeguards built on this. [75:27] Yeah, yeah. Question is, [75:28] why is it so good? It sounds dangerous. [75:31] So, the reason that Pi is surprisingly as good as it is, [75:35] I think, is like the underlying models have [75:37] gotten so good that building all of these fancy things around them [75:41] has started to become unnecessary. [75:43] So in a way, building the simple thing and building the extensions [75:46] for just what you need is actually a good design pattern. [75:50] It's interesting. [75:51] I do think the safety thing is risky, though, [75:53] depending on your application. [75:54] So I think that's maybe one area that PI is actively bad at, [75:58] is how safeguarded it is. [76:01] So yeah. …（另有 16 句）
