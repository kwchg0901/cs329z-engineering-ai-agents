# Multi-Agent Systems · 逐页讲稿对齐（初稿）

> 这是**全页底稿**，不是精讲章：每页一张讲义图、讲义原文，以及该页每次出现时的讲稿。
> 页前/页后只取相邻页面之间的空档，分别截断到 20s / 20s；ASR 原样保留，术语与数字需人工复核。
> 后续批注直接写在每页的“本页讲解”之后，不删原始对齐记录。

## 统计

| 指标 | 值 |
| --- | --- |
| 讲义页数 | 92 |
| 命中页 / 未命中页 | 74 / 18 |
| 页面出现次数 | 89 |
| 剔除的低质量命中 | 10 |
| 无投影时段 | 30 段 / 28.8 分钟 |

## 页面索引

| 页 | 标题 | 命中 | 首次出现 |
| --- | --- | --- | --- |
| P01 | Multi-Agent Systems | 0 | — |
| P02 | Announcements | 0 | — |
| P03 | （图示页） | 1 | [00:44](https://youtu.be/TlX_ft_PQIM?t=44) |
| P04 | Multi Agent Systems (MAS) are | 1 | [01:30](https://youtu.be/TlX_ft_PQIM?t=90) |
| P05 | Learning Objectives | 1 | [02:46](https://youtu.be/TlX_ft_PQIM?t=166) |
| P06 | Lecture Overview | 2 | [03:14](https://youtu.be/TlX_ft_PQIM?t=194) |
| P07 | Single vs Multi-Agent Systems | 0 | — |
| P08 | System Complexity | 0 | — |
| P09 | System Complexity | 1 | [04:14](https://youtu.be/TlX_ft_PQIM?t=254) |
| P10 | What is a Multi-Agent System? | 1 | [05:02](https://youtu.be/TlX_ft_PQIM?t=302) |
| P11 | Benefits of Multi Agent Systems | 3 | [05:36](https://youtu.be/TlX_ft_PQIM?t=336) |
| P12 | Drawbacks of Multi Agent Systems | 2 | [09:08](https://youtu.be/TlX_ft_PQIM?t=548) |
| P13 | Sometimes Single Agent Systems Outperform | 1 | [10:32](https://youtu.be/TlX_ft_PQIM?t=632) |
| P14 | When to use SAS vs MAS | 1 | [11:48](https://youtu.be/TlX_ft_PQIM?t=708) |
| P15 | Comparison | 1 | [16:06](https://youtu.be/TlX_ft_PQIM?t=966) |
| P16 | MAS Orchestration Patterns | 0 | — |
| P17 | Overview | 1 | [17:12](https://youtu.be/TlX_ft_PQIM?t=1032) |
| P18 | Independent | 2 | [17:20](https://youtu.be/TlX_ft_PQIM?t=1040) |
| P19 | Centralized (Orchestrator) | 2 | [18:40](https://youtu.be/TlX_ft_PQIM?t=1120) |
| P20 | Decentralized (Swarm) | 1 | [20:02](https://youtu.be/TlX_ft_PQIM?t=1202) |
| P21 | Orchestrator Agent | 1 | [20:56](https://youtu.be/TlX_ft_PQIM?t=1256) |
| P22 | Comparison | 1 | [21:38](https://youtu.be/TlX_ft_PQIM?t=1298) |
| P23 | The architecture to use depends on your task | 1 | [23:14](https://youtu.be/TlX_ft_PQIM?t=1394) |
| P24 | Multi-Agent architectures vary in cost | 1 | [24:02](https://youtu.be/TlX_ft_PQIM?t=1442) |
| P25 | Dynamic Multi Agent Architecture · DyLAN [Liu et al., 2023] | 1 | [24:58](https://youtu.be/TlX_ft_PQIM?t=1498) |
| P26 | Dynamic Multi Agent Architecture · DyLAN [Liu et al., 2023] | 1 | [26:00](https://youtu.be/TlX_ft_PQIM?t=1560) |
| P27 | Dynamic Multi Agent Architecture · DyLAN [Liu et al., 2023] | 1 | [27:42](https://youtu.be/TlX_ft_PQIM?t=1662) |
| P28 | Dynamic Multi Agent Architecture · DyLAN [Liu et al., 2023] | 1 | [28:42](https://youtu.be/TlX_ft_PQIM?t=1722) |
| P29 | Orchestration Pattern Summary | 2 | [29:02](https://youtu.be/TlX_ft_PQIM?t=1742) |
| P30 | Communication | 0 | — |
| P31 | Communication vs Coordination | 1 | [31:12](https://youtu.be/TlX_ft_PQIM?t=1872) |
| P32 | Multi-Agent Communication as | 1 | [31:44](https://youtu.be/TlX_ft_PQIM?t=1904) |
| P33 | AutoGen [Wu et al., 2024] | 1 | [32:02](https://youtu.be/TlX_ft_PQIM?t=1922) |
| P34 | Example Conversation Patterns | 1 | [32:42](https://youtu.be/TlX_ft_PQIM?t=1962) |
| P35 | Image Credit: | 1 | [33:56](https://youtu.be/TlX_ft_PQIM?t=2036) |
| P36 | Handoff vs Agent-as-tool | 1 | [37:08](https://youtu.be/TlX_ft_PQIM?t=2228) |
| P37 | Handof | 2 | [37:26](https://youtu.be/TlX_ft_PQIM?t=2246) |
| P38 | Agent-as-Tool | 1 | [38:12](https://youtu.be/TlX_ft_PQIM?t=2292) |
| P39 | Handoff vs Agent-as-tool | 1 | [38:44](https://youtu.be/TlX_ft_PQIM?t=2324) |
| P40 | Message Board | 1 | [39:46](https://youtu.be/TlX_ft_PQIM?t=2386) |
| P41 | MetaGPT [Hong et al., 2024] | 2 | [40:02](https://youtu.be/TlX_ft_PQIM?t=2402) |
| P42 | MetaGPT [Hong et al., 2024] | 2 | [40:12](https://youtu.be/TlX_ft_PQIM?t=2412) |
| P43 | HuggingFace Incident | 3 | [46:04](https://youtu.be/TlX_ft_PQIM?t=2764) |
| P44 | MoltBook | 2 | [50:06](https://youtu.be/TlX_ft_PQIM?t=3006) |
| P45 | Agent2Agent (A2A) Protocol | 1 | [52:14](https://youtu.be/TlX_ft_PQIM?t=3134) |
| P46 | Agent2Agent Protocol | 1 | [52:26](https://youtu.be/TlX_ft_PQIM?t=3146) |
| P47 | Agent Cards | 1 | [52:56](https://youtu.be/TlX_ft_PQIM?t=3176) |
| P48 | A2A Communication | 1 | [53:34](https://youtu.be/TlX_ft_PQIM?t=3214) |
| P49 | Communication Summary | 1 | [55:00](https://youtu.be/TlX_ft_PQIM?t=3300) |
| P50 | Coordination Infrastructure and | 1 | [56:16](https://youtu.be/TlX_ft_PQIM?t=3376) |
| P51 | Communication vs Coordination | 1 | [56:26](https://youtu.be/TlX_ft_PQIM?t=3386) |
| P52 | Coordination | 1 | [56:36](https://youtu.be/TlX_ft_PQIM?t=3396) |
| P53 | Task Ledger | 1 | [57:02](https://youtu.be/TlX_ft_PQIM?t=3422) |
| P54 | Task Ledger | 1 | [57:08](https://youtu.be/TlX_ft_PQIM?t=3428) |
| P55 | Magentic-One | 1 | [57:40](https://youtu.be/TlX_ft_PQIM?t=3460) |
| P56 | Symphony | 1 | [58:38](https://youtu.be/TlX_ft_PQIM?t=3518) |
| P57 | Shared Memory Architecture | 0 | — |
| P58 | G-Memory [Zhang et al., 2025] | 1 | [60:28](https://youtu.be/TlX_ft_PQIM?t=3628) |
| P59 | Insight Graph | 1 | [61:12](https://youtu.be/TlX_ft_PQIM?t=3672) |
| P60 | Retrieve | 1 | [62:28](https://youtu.be/TlX_ft_PQIM?t=3748) |
| P61 | G-Memory [Zhang et al., 2025] | 1 | [63:38](https://youtu.be/TlX_ft_PQIM?t=3818) |
| P62 | Worktree Isolation | 0 | — |
| P63 | Worktree Isolation | 1 | [64:26](https://youtu.be/TlX_ft_PQIM?t=3866) |
| P64 | Emergent Coordination Patterns | 0 | — |
| P65 | Role Division [Khatua et al., 2026] | 1 | [65:30](https://youtu.be/TlX_ft_PQIM?t=3930) |
| P66 | Resource Division [Khatua et al., 2026] | 1 | [66:20](https://youtu.be/TlX_ft_PQIM?t=3980) |
| P67 | Negotiation [Khatua et al., 2026] | 1 | [66:44](https://youtu.be/TlX_ft_PQIM?t=4004) |
| P68 | Coordination Summary | 1 | [67:20](https://youtu.be/TlX_ft_PQIM?t=4040) |
| P69 | Failures and Challenges | 0 | — |
| P70 | Why Do Multi-Agent Systems Fail? | 0 | — |
| P71 | Why Do Multi-Agent Systems Fail? [Cemri et al., 2025] | 1 | [69:28](https://youtu.be/TlX_ft_PQIM?t=4168) |
| P72 | Why Do Multi-Agent Systems Fail? [Cemri et al., 2025] | 1 | [69:48](https://youtu.be/TlX_ft_PQIM?t=4188) |
| P73 | The Curse of Coordination [Khatua et al., 2026] | 0 | — |
| P74 | CooperBench [Khatua et al., 2026] · 600 collaborative coding tasks in 12 libraries | 1 | [71:16](https://youtu.be/TlX_ft_PQIM?t=4276) |
| P75 | CooperBench [Khatua et al., 2026] · Single agent solving both tasks is better than | 1 | [72:02](https://youtu.be/TlX_ft_PQIM?t=4322) |
| P76 | CooperBench [Khatua et al., 2026] | 2 | [72:46](https://youtu.be/TlX_ft_PQIM?t=4366) |
| P77 | Behavioral Problems | 1 | [74:02](https://youtu.be/TlX_ft_PQIM?t=4442) |
| P78 | Conformity [Zou, 2026] | 2 | [74:14](https://youtu.be/TlX_ft_PQIM?t=4454) |
| P79 | Incompatible Goals [Zou, 2026] · “Each model was tasked with | 1 | [75:28](https://youtu.be/TlX_ft_PQIM?t=4528) |
| P80 | Incompatible Goals [Zou, 2026] · When agents are | 1 | [75:52](https://youtu.be/TlX_ft_PQIM?t=4552) |
| P81 | Incompatible Goals [Zou, 2026] · When agents are | 1 | [76:46](https://youtu.be/TlX_ft_PQIM?t=4606) |
| P82 | Failures Summary | 1 | [77:28](https://youtu.be/TlX_ft_PQIM?t=4648) |
| P83 | Case Study | 1 | [77:48](https://youtu.be/TlX_ft_PQIM?t=4668) |
| P84 | Engineering Swarm [Carlini, 2026] | 1 | [77:58](https://youtu.be/TlX_ft_PQIM?t=4678) |
| P85 | Orchestration: Infinite Loop Decentralized Swarm | 0 | — |
| P86 | Multiple Complementary Specialist Agents | 0 | — |
| P87 | Coordination: Task folder synchronized on Git | 1 | [78:08](https://youtu.be/TlX_ft_PQIM?t=4688) |
| P88 | Coordination: Worktree Isolation | 0 | — |
| P89 | Lessons Learned | 0 | — |
| P90 | Summary | 0 | — |
| P91 | Summary | 1 | [78:38](https://youtu.be/TlX_ft_PQIM?t=4718) |
| P92 | See you Wednesday for Optimization! | 0 | — |

## 逐页对照

### P01 — Multi-Agent Systems

页面图：`slides/p001.png`（本地）｜飞书图文版 P001

> 讲义文字（节选）：Multi-Agent Systems Diyi Yang, Michael Ryan, John Yang CS329Z: Engineering AI Agents

- 视频中**未稳定命中**该页，讲义文字（节选）：Multi-Agent Systems Diyi Yang, Michael Ryan, John Yang CS329Z: Engineering AI Agents

### P02 — Announcements

页面图：`slides/p002.png`（本地）｜飞书图文版 P002

> 讲义文字（节选）：CS329Z: Engineering AI Agents Announcements • Next Monday Guest Lecture! • Homework 1 is due next Friday!  • We will release proposal feedback in the next few days. Ryan Marten Alex Shaw

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Announcements • Next Monday Guest Lecture! • Homework 1 is due next Friday!  • We will release proposal feedback in the next few days. Ryan Marten Ale

### P03 — （图示页）

页面图：`slides/p003.png`（本地）｜飞书图文版 P003

> 讲义文字（节选）：CS329Z: Engineering AI Agents

**出现 1 · [00:44](https://youtu.be/TlX_ft_PQIM?t=44)–01:20**（置信距离 5）

- **本页讲解**：[00:41] are actually used to evaluate agents. [00:45] So to get started today, I have some news headlines [00:47] because I think multi-agent systems, [00:49] I think agents in general are a pretty hot topic, [00:52] but multi-agent systems among agents [00:54] is maybe the hottest of topics. [00:57] So I have some headlines here. [00:58] Rogue AI swarm responds to reporters' questions. [01:02] You can see OpenAI recently had resolved [01:04] of the Millennium Prize problems, and they mentioned in their report about it that they [01:10] used an agent swarm of 10,000 concurrent agents to solve the problem. [01:15] And then you can see some of these open AI agent swarms are hacking other companies. …（另有 1 句）
- **页前语境**：[00:22] from Ryan Martin and Alex Shaw, who are co-creators of [00:26] and leading a much larger team that created Terminal Bench. [00:30] So it should be a very exciting lecture. [00:32] They've told me that they've spent a lot of time refining [00:35] their talk, so I think they'll have a very educational insight [00:38] into how you create these large-scale benchmarks that
- **页后语境**：[01:25] with open AI agent swarms. [01:28] So this is a really, really hot topic.

### P04 — Multi Agent Systems (MAS) are

页面图：`slides/p004.png`（本地）｜飞书图文版 P004

> 讲义文字（节选）：CS329Z: Engineering AI Agents Multi Agent Systems (MAS) are  emergent work, making headlines.  Today we will break down what we  know about how to build MAS.

**出现 1 · [01:30](https://youtu.be/TlX_ft_PQIM?t=90)–01:40**（置信距离 5）

- **本页讲解**：[01:28] So this is a really, really hot topic. [01:31] Multi-agent systems are definitely somewhat emergent work, making a lot of headlines, [01:36] and today I will break down what we know about how to build them. [01:40] But I think this is actually a bit interesting because kind of like pre-training has become
- **页前语境**：[01:20] So Hugging Face was an instance, and the Australian government had some cybersecurity incident [01:25] with open AI agent swarms.
- **页后语境**：[01:45] this area where you need a ton of compute to play, and there's some interesting pre-training [01:50] research going on in academia, but definitely the companies are leading on that front. [01:55] I feel multi-agent systems is a bit like this in that OpenAI, I just mentioned, used 10,000

### P05 — Learning Objectives

页面图：`slides/p005.png`（本地）｜飞书图文版 P005

> 讲义文字（节选）：CS329Z: Engineering AI Agents Learning Objectives • Differentiate single and multi-agent systems.  • Identify multi-agent orchestration, communication, and coordination  patterns  • Compare failure modes of multi-agent systems.

**出现 1 · [02:46](https://youtu.be/TlX_ft_PQIM?t=166)–03:06**（置信距离 3）

- **本页讲解**：[02:44] So the learning objectives for today are going to be to differentiate single and multi-agent [02:49] systems. [02:50] we've been talking about single agent systems and today we're going to be talking about multi-agent [02:54] systems. We're going to identify multi-agent orchestration communication and coordination [02:59] patterns that are [03:00] used when building multi-agent systems. [03:03] And we're going to compare some failure modes of multi-agent systems.
- **页前语境**：[02:22] Is this a issue with multi-agent systems generally, or is this like a scale issue? [02:29] Because we can't, in academia, afford to run 10,000 concurrent agents. [02:33] So this is an underlying question that I wanted to mention. [02:37] It's top of mind, but I'm going to talk about what academia has found about agents and [02:40] then also some insights into what we know that is going on at the Frontier Labs.
- **页后语境**：[03:06] So before we dive into it, any questions to get us started? [03:12] Cool. [03:12] Then the lecture overview for today, we're

### P06 — Lecture Overview

页面图：`slides/p006.png`（本地）｜飞书图文版 P006

> 讲义文字（节选）：CS329Z: Engineering AI Agents Lecture Overview • Single vs Multi-Agent Systems (MAS) (10 minutes)  • MAS Orchestration Patterns (5 minutes)  • Communication (20 minutes)  • Coordination Infrastructure and Patterns (20 minutes)  • Failures and Challenges (15 minutes)  • [Optional] Case Study (10 minu

**出现 1 · [03:14](https://youtu.be/TlX_ft_PQIM?t=194)–03:30**（置信距离 2）

- **本页讲解**：[03:12] Then the lecture overview for today, we're [03:15] going to start by talking about single versus multi-agent systems [03:18] and do a quick comparison. [03:20] Then I'll talk about orchestration patterns, [03:22] how multi-agent systems communicate, [03:25] how the agents communicate with one another, [03:27] and then some coordination patterns. [03:30] Because when you have many, many agents working
- **页前语境**：[03:06] So before we dive into it, any questions to get us started? [03:12] Cool.
- **页后语境**：[03:32] on the same problems, you need to figure out ways [03:34] to coordinate between them. [03:35] So there's infrastructure, which is the engineering [03:38] behind the coordination. [03:39] And then there are patterns, which in this case [03:42] are going to be somewhat emergent ways that agents [03:44] decide to split up work.

**出现 2 · [03:46](https://youtu.be/TlX_ft_PQIM?t=226)–03:56**（置信距离 2）

- **本页讲解**：[03:44] decide to split up work. [03:46] We'll finish with some failures and challenges. [03:48] And if we have extra time, I'll [03:50] talk through a case study of a blog post [03:52] that Anthropic released about how [03:53] they run some of their multi-agent swarms.
- **页前语境**：[03:30] Because when you have many, many agents working [03:32] on the same problems, you need to figure out ways [03:34] to coordinate between them. [03:35] So there's infrastructure, which is the engineering [03:38] behind the coordination. [03:39] And then there are patterns, which in this case [03:42] are going to be somewhat emergent ways that agents
- **页后语境**：[03:56] So let's dive into first single versus multi-agent systems. [04:00] You'll remember this has been coming up a few times. [04:03] We have this sort of plot here, our line, really, [04:06] that just says model, workflow, agent. [04:10] And so today we're going to actually expand this line over [04:13] a little bit and add in multi-agent systems

### P07 — Single vs Multi-Agent Systems

页面图：`slides/p007.png`（本地）｜飞书图文版 P007

> 讲义文字（节选）：CS329Z: Engineering AI Agents Single vs Multi-Agent Systems SAS vs MAS Orchestration Communication Failure Modes Coordination

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Single vs Multi-Agent Systems SAS vs MAS Orchestration Communication Failure Modes Coordination

### P08 — System Complexity

页面图：`slides/p008.png`（本地）｜飞书图文版 P008

> 讲义文字（节选）：CS329Z: Engineering AI Agents System Complexity Model Workflow or  Compound AI System Agent

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents System Complexity Model Workflow or  Compound AI System Agent

### P09 — System Complexity

页面图：`slides/p009.png`（本地）｜飞书图文版 P009

> 讲义文字（节选）：CS329Z: Engineering AI Agents System Complexity Model Workflow or  Compound AI System Multi Agent  System Agent Simple Complex GPT 6.1 Sol Ex) Triage Bug Ex) Implement Feature Ex) Maintain Repo Ex)

**出现 1 · [04:14](https://youtu.be/TlX_ft_PQIM?t=254)–04:44**（置信距离 2）

- **本页讲解**：[04:13] a little bit and add in multi-agent systems [04:15] as kind of a more complex system on the spectrum of complexity. [04:21] We started off with models, which could just [04:23] be things like GPT 5.6 Sol. [04:25] And it's just the model itself, and you call it to complete a task. [04:29] Then you can build it into a workflow. [04:31] We're going to build something to triage bugs and respond. [04:35] Then we have an agent that could implement a feature. [04:37] And now these multi-agent systems can do many, many more complex things, [04:41] like maintain a whole repository or implement a whole bit of software.
- **页前语境**：[03:53] they run some of their multi-agent swarms. [03:56] So let's dive into first single versus multi-agent systems. [04:00] You'll remember this has been coming up a few times. [04:03] We have this sort of plot here, our line, really, [04:06] that just says model, workflow, agent. [04:10] And so today we're going to actually expand this line over
- **页后语境**：[04:44] If you're online, you may have seen people are using Agent Swarm type [04:48] things to do things like re-implement Photoshop or mod video games [04:53] and take one video game and implement it in another video [04:55] game and stuff like that. [04:56] So when you build these multi-agent systems, [04:58] they're getting more and more capable, but also [05:00] more and more complex. [05:02] So what is a multi-agent system?

### P10 — What is a Multi-Agent System?

页面图：`slides/p010.png`（本地）｜飞书图文版 P010

> 讲义文字（节选）：CS329Z: Engineering AI Agents What is a Multi-Agent System? • A collection of multiple agents  oriented to solve a shared task.  • When designing a MAS, one must  consider:  • Orchestration  • Communication  • Coordination (Workspace/ tasks/shared context &  memory)

**出现 1 · [05:02](https://youtu.be/TlX_ft_PQIM?t=302)–05:36**（置信距离 3）

- **本页讲解**：[05:02] So what is a multi-agent system? [05:04] So a multi-agent system simply defined [05:07] is just a collection of multiple agents [05:09] oriented to solve a shared task. [05:11] And so when designing a multi-agent system, [05:14] we have to consider three primary things. [05:16] And we're going to talk about all of them in the lecture [05:18] today. [05:18] Orchestration, so how do you actually run the agents? [05:22] communication, how do the agents talk to one another, [05:25] and coordination, which has to do things like what workspace [05:28] are each of the agents working on, …（另有 3 句）
- **页前语境**：[04:41] like maintain a whole repository or implement a whole bit of software. [04:44] If you're online, you may have seen people are using Agent Swarm type [04:48] things to do things like re-implement Photoshop or mod video games [04:53] and take one video game and implement it in another video [04:55] game and stuff like that. [04:56] So when you build these multi-agent systems, [04:58] they're getting more and more capable, but also [05:00] more and more complex.
- **页后语境**：（无）

### P11 — Benefits of Multi Agent Systems

页面图：`slides/p011.png`（本地）｜飞书图文版 P011

> 讲义文字（节选）：CS329Z: Engineering AI Agents Benefits of Multi Agent Systems • Parallel execution: Work on separable  subtasks concurrently.  • Specialization: Tailor instructions, models,  and tools to particular responsibilities.  • Focused context: Give each agent the  information relevant to its task.  • Broad

**出现 1 · [05:36](https://youtu.be/TlX_ft_PQIM?t=336)–05:44**（置信距离 3）

- **本页讲解**：[05:34] between the agents. [05:36] There are a few benefits, of course, to multi-agent systems. [05:39] For one, parallel execution is a big benefit. [05:43] So you can imagine, for example,
- **页前语境**：（无）
- **页后语境**：[05:45] OpenAI trying to solve Navier-Stokes. [05:47] This was something that you have maybe thousands [05:52] and thousands of different things you want to try to solve this problem. [05:54] There's so many mathematical methods you could think to approach the problem with. [05:58] And so we could just try all of them. [06:00] at once and have an agent focus on each proof strategy. [06:04] So that's maybe an example of something

**出现 2 · [06:08](https://youtu.be/TlX_ft_PQIM?t=368)–06:32**（置信距离 3）

- **本页讲解**：[06:08] the work. [06:09] Specialization, we'll talk about this a bit, [06:11] but you might tune the tools that the agent has access to [06:15] or the guidance and directions and memory and all of this. [06:19] Or even the underlying model, you [06:20] could have it specialized towards solving a specific task [06:23] and have it as a part of this multi-agent system. [06:25] You can focus the context on what [06:27] is available to the agent to look at. [06:30] So this is shown in things like when you have a separate agent for implementing
- **页前语境**：[05:47] This was something that you have maybe thousands [05:52] and thousands of different things you want to try to solve this problem. [05:54] There's so many mathematical methods you could think to approach the problem with. [05:58] And so we could just try all of them. [06:00] at once and have an agent focus on each proof strategy. [06:04] So that's maybe an example of something [06:06] that would speed up discovery because we can parallelize
- **页后语境**：[06:34] code and then an agent for code review, you [06:37] might change what is the context of the model [06:39] rather than having the model write the code. [06:41] And then in the same conversation, ask it, review your own code. [06:44] If you isolate the context, Cursor has this blog post [06:48] where they found it leads to better code review if you separate that. [06:52] And then broader exploration, so you can investigate different sources,

**出现 3 · [06:52](https://youtu.be/TlX_ft_PQIM?t=412)–07:10**（置信距离 3）

- **本页讲解**：[06:52] And then broader exploration, so you can investigate different sources, [06:56] hypotheses, solution approaches. [06:57] This is something about the discovery of multi-agents [06:59] where you have them all try out different paths. [07:02] It has to do with the parallel execution as well. [07:04] But essentially, multiple agents [07:06] provide more ways to distribute the work, information, [07:09] and responsibility across the system.
- **页前语境**：[06:30] So this is shown in things like when you have a separate agent for implementing [06:34] code and then an agent for code review, you [06:37] might change what is the context of the model [06:39] rather than having the model write the code. [06:41] And then in the same conversation, ask it, review your own code. [06:44] If you isolate the context, Cursor has this blog post [06:48] where they found it leads to better code review if you separate that.
- **页后语境**：[07:11] We have a question. [07:12] Last week, when we talked about design patterns [07:14] of agentic systems, a lot of the stuff [07:17] that have parallelization and orchestration [07:19] and that sort of thing, so how would you [07:23] describe the difference between an agentic system [07:26] with parallel execution versus a multi-agent system [07:29] that found the public system?

### P12 — Drawbacks of Multi Agent Systems

页面图：`slides/p012.png`（本地）｜飞书图文版 P012

> 讲义文字（节选）：CS329Z: Engineering AI Agents Drawbacks of Multi Agent Systems • Coordination overhead: Delegation, messaging,  and integration consume time and tokens.  • Information loss: Handoffs can omit context  that another agent needs.  • Conflicting actions: Agents can duplicate work,  violate commitments, 

**出现 1 · [09:08](https://youtu.be/TlX_ft_PQIM?t=548)–09:42**（置信距离 1）

- **本页讲解**：[09:08] For one, there's coordination overhead. [09:10] So delegating tasks, messaging between agents, [09:14] and integrating the results of multiple agent workers [09:17] consumes time and tokens. [09:19] There's also information loss because, like I said, [09:22] there's isolated context windows for each of these agents. [09:25] And so one agent, when it's handing off to another agent [09:29] and saying, this is the work that I did, [09:31] you might lose some of the context that that agent obtained [09:34] to complete the task. [09:36] There's also conflicting actions, so agents [09:38] can duplicate the work that another agent is doing. …（另有 1 句）
- **页前语境**：[08:46] Yeah, the question is, when multiple agents are working [08:49] in parallel and one learns something that could be useful [08:50] to the others, how do they communicate that, essentially? [08:53] We'll have a whole section on electron communication, [08:55] so I'll get to that, but good question, yeah. [08:57] Any other questions? [09:00] Cool. [09:01] I also want to talk about some drawbacks of multi-agent systems. [09:04] So you shouldn't always rely on multi-agent systems for your tasks.
- **页后语境**：[09:44] I'm only going to modify these files, [09:46] and then it goes and modifies more files, [09:48] now you have to have some merge conflict and resolution. [09:50] And so this is more work that your system [09:52] has to account for.

**出现 2 · [09:54](https://youtu.be/TlX_ft_PQIM?t=594)–10:32**（置信距离 1）

- **本页讲解**：[09:54] Error propagation, if one agent is doing something [09:57] like researching something online, and it comes back [10:00] and it's like, here's my report. [10:01] And it hands that off to another agent, [10:03] then that agent is potentially going [10:05] to take that at face value that this report is correct. [10:07] But if it made a mistake when doing that research, [10:09] now it's poisoning more of the stream. [10:11] So there's also a lot more to debug in a multi-agent system. [10:14] And the last point is engineering complexity. [10:16] So by adding more roles, prompts, interfaces, [10:19] and interactions, there's just a lot more …（另有 4 句）
- **页前语境**：[09:41] They can violate commitments, like if one agent says, [09:44] I'm only going to modify these files, [09:46] and then it goes and modifies more files, [09:48] now you have to have some merge conflict and resolution. [09:50] And so this is more work that your system [09:52] has to account for.
- **页后语境**：（无）

### P13 — Sometimes Single Agent Systems Outperform

页面图：`slides/p013.png`（本地）｜飞书图文版 P013

> 讲义文字（节选）：CS329Z: Engineering AI Agents Sometimes Single Agent Systems Outperform Towards a Science of Scaling Agent Systems [Kim et al., 2026] Image Credit: https://arxiv.org/pdf/2512.08296

**出现 1 · [10:32](https://youtu.be/TlX_ft_PQIM?t=632)–11:38**（置信距离 5）

- **本页讲解**：[10:29] And so you have to measure these things. [10:32] So one quick note on this, kind of making [10:37] this point of drawbacks, is there's this report, [10:40] which is a Google paper, towards the science [10:43] of scaling agent systems. [10:45] And one of their kind of headline findings in this [10:47] was that sometimes single agent systems [10:50] outperform multi-agent systems. [10:51] So we'll talk about all these architectures at the bottom, [10:53] centralized, decentralized, independent hybrid in a bit. [10:57] But the kind of takeaway headline here is when [11:01] you look at the circle, which is a single agent system solving …（另有 12 句）
- **页前语境**：（无）
- **页后语境**：[11:40] want to say, is multi-agents can help. [11:43] They don't always help. [11:44] So you should kind of tune it to your task [11:46] and figure out when to use it. [11:47] And I do have a slide here.

### P14 — When to use SAS vs MAS

页面图：`slides/p014.png`（本地）｜飞书图文版 P014

> 讲义文字（节选）：CS329Z: Engineering AI Agents When to use SAS vs MAS Prefer a Single Agent System when… Try a Multi Agent System when… • Steps are highly dependent on one  another.  • Work is tightly coupled to a shared  state (lots of overlap).  • One agent already meets the quality,  cost, and latency goals. • Su

**出现 1 · [11:48](https://youtu.be/TlX_ft_PQIM?t=708)–13:08**（置信距离 2）

- **本页讲解**：[11:47] And I do have a slide here. [11:48] When should you use a single-agent system [11:50] versus a multi-agent system? [11:51] you should prefer a single agent system [11:53] when the steps are highly dependent on one another. [11:56] So if you have like a sequential thing [11:58] where you have to do one thing, then the next, [12:00] then the next. [12:00] it's probably helpful just to keep the context [12:02] and just keep working on it with a single agent. [12:05] If the work is tightly coupled [12:06] and you're just modifying like maybe one function …（另有 25 句）
- **页前语境**：[11:38] So basically, the headline here, I just [11:40] want to say, is multi-agents can help. [11:43] They don't always help. [11:44] So you should kind of tune it to your task [11:46] and figure out when to use it.
- **页后语境**：[13:09] So set up your E-Vals, [13:10] make sure you have a good infrastructure for that, [13:12] and then you can see if it makes sense [13:14] to expand to a multi-agent system. [13:16] Or you know that you can parallelize a lot of the work. [13:19] Any questions about this? [13:22] Yeah. [13:23] Can this decision, like, do you think it will be handled by the model itself? [13:28] Like, you can have, like, agents, like, you have, like, every string and then you define a task and then the model, sometimes whether you should, like, launch, like, sub-ages or not?

### P15 — Comparison

页面图：`slides/p015.png`（本地）｜飞书图文版 P015

> 讲义文字（节选）：CS329Z: Engineering AI Agents Comparison

**出现 1 · [16:06](https://youtu.be/TlX_ft_PQIM?t=966)–16:42**（置信距离 2）

- **本页讲解**：[16:05] makes sense to do for your task. [16:07] For parallelism, you can execute independent tool calls concurrently in a single agent system [16:12] whereas you can have entire workflows concurrent in a multi-agent system. [16:16] And finally, with coordination and cost, single agent systems have, you know, fewer handoff [16:21] and coordination costs because it's really just that one conversation thread that maybe [16:25] has branching parts, but it all is unified under this one main conversation thread, whereas [16:30] multi-agent systems will have to worry about messaging, synchronization, integration, all [16:34] of these things that make it more expensive. [16:38] So that is the last slide I had there. [16:42] The next thing we're going to talk about is orchestration patterns.
- **页前语境**：[15:44] have a task that's like, I need to make a design, I need to implement, I need to [15:48] test, one agent has to use all of the tools to go through and do that. Whereas [15:52] in a multi-agent system, you can have a specialized set of tools that's like, [15:56] these are my design tools, these are my execution tools, these are my testing [16:00] tools and you can have, you can sort of isolate what agents are capable of if that's what
- **页后语境**：[16:44] But any questions about the comparison between a single agent and multi-agent system? [16:48] And maybe when you would try to use one or the other? [16:53] Cool. [16:54] Then we're going to talk about orchestration patterns. [16:57] There will be parallels to some of the things [16:58] we talked about within single agent systems in workflows. [17:01] But the kind of differences in each of these instances,

### P16 — MAS Orchestration Patterns

页面图：`slides/p016.png`（本地）｜飞书图文版 P016

> 讲义文字（节选）：CS329Z: Engineering AI Agents MAS Orchestration Patterns SAS vs MAS Orchestration Communication Shared State Failure Modes

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents MAS Orchestration Patterns SAS vs MAS Orchestration Communication Shared State Failure Modes

### P17 — Overview

页面图：`slides/p017.png`（本地）｜飞书图文版 P017

> 讲义文字（节选）：CS329Z: Engineering AI Agents Overview • Independent: Only coordination between agents is an aggregator that reviews  work from independent agents.  • Centralized (Orchestrator): One orchestrator communicates to all of the agents  individually.  • Decentralized (Swarm): Each of the agents communicat

**出现 1 · [17:12](https://youtu.be/TlX_ft_PQIM?t=1032)–17:20**（置信距离 3）

- **本页讲解**：[17:12] So here are the four that we're going to talk about, [17:14] independent, centralized, decentralized, and hybrid. [17:17] And I'll go into detail about what each of these is.
- **页前语境**：[16:48] And maybe when you would try to use one or the other? [16:53] Cool. [16:54] Then we're going to talk about orchestration patterns. [16:57] There will be parallels to some of the things [16:58] we talked about within single agent systems in workflows. [17:01] But the kind of differences in each of these instances, [17:05] you can imagine each of these individual agents [17:07] has its own memory and context and all of the things [17:10] we've been discussing.
- **页后语境**：（无）

### P18 — Independent

页面图：`slides/p018.png`（本地）｜飞书图文版 P018

> 讲义文字（节选）：CS329Z: Engineering AI Agents Independent • Agents work without exchanging intermediate messages.  • A final step combines or selects among their outputs.  • Tradeof: Enables parallel work, but agents cannot adjust their approach using  one another’s intermediate findings. Agent 2 Agent 3 Image Insp

**出现 1 · [17:20](https://youtu.be/TlX_ft_PQIM?t=1040)–17:42**（置信距离 3）

- **本页讲解**：[17:17] And I'll go into detail about what each of these is. [17:20] First thing is independent. [17:21] And this is maybe the first way that people [17:23] are starting to think of multi-agent systems. [17:26] So in this case, this is very simple. [17:28] You just have a task. [17:29] You give it to a bunch of different agents. [17:32] And then you have them all work on this task. [17:35] They aren't able to communicate with one another. [17:37] But then at the end, you do some sort of aggregation of the work [17:40] that they did. [17:41] So you might, one instance of this
- **页前语境**：（无）
- **页后语境**：[17:43] that was very popular around 2023, for instance, [17:46] is defining roles for each of your agents. [17:49] So this is a lawyer agent. [17:51] This is a doctor agent or whatever. [17:52] And then you have them actually try [17:54] to describe in the system prompt the way you should [17:57] be thinking about this problem. [17:59] Maybe a more applicable. [18:00] example because I don't know necessarily what task you have like a doctor agent

**出现 2 · [18:18](https://youtu.be/TlX_ft_PQIM?t=1098)–18:32**（置信距离 3）

- **本页讲解**：[18:16] them all have their own unique perspectives then you have a final step [18:19] that selects amongst their outputs and the trade-off here is like you have [18:23] this parallel work but the agents aren't able to communicate with one [18:27] another on what they're doing or how they're doing this review so you don't [18:32] benefit from at least the communication that could happen from the cross
- **页前语境**：[17:57] be thinking about this problem. [17:59] Maybe a more applicable. [18:00] example because I don't know necessarily what task you have like a doctor agent [18:04] and a lawyer agent working on is like maybe one is like you are a product [18:08] manager and you are an engineer and this and you give it a product review [18:12] document and says like review the document and stuff like that and you have
- **页后语境**：[18:35] pollination of these perspectives. The next one is an orchestrator pattern and [18:40] this is most similar to what we were talking about with like maybe this is

### P19 — Centralized (Orchestrator)

页面图：`slides/p019.png`（本地）｜飞书图文版 P019

> 讲义文字（节选）：CS329Z: Engineering AI Agents Centralized (Orchestrator) • An orchestrator divides the task/assigns work to specialized agents.  • Workers return results, the orchestrator decides what happens next.  • Tradeof: Central oversight simplifies coordination, but the orchestrator can  become a bottleneck.

**出现 1 · [18:40](https://youtu.be/TlX_ft_PQIM?t=1120)–19:06**（置信距离 6）

- **本页讲解**：[18:40] this is most similar to what we were talking about with like maybe this is [18:44] the the future we see of like a single orchestrator agent dispatches a bunch [18:49] of different workers. This is also something that can be incorporated in [18:53] the orchestrator workers pattern that we talked about in single agent systems [18:56] So, there is this sort of fuzziness here, but here the idea is an orchestrator divides [19:01] the task and assigns work to specialized agents, and I think that potentially the main distinction
- **页前语境**：[18:32] benefit from at least the communication that could happen from the cross [18:35] pollination of these perspectives. The next one is an orchestrator pattern and
- **页后语境**：[19:08] is usually if you just have in the single agent system, usually it's like maybe dispatching [19:13] simple tasks to each of these individual workers, whereas in the multi-agent system, [19:20] maybe this is all just sort of a pedantic distinction, but the orchestrator agent might [19:24] have like really high level goals like optimize the compiler to run faster and

**出现 2 · [19:42](https://youtu.be/TlX_ft_PQIM?t=1182)–19:50**（置信距离 7）

- **本页讲解**：[19:42] maintains the main control flow the central oversight simplifies [19:47] coordination but the orchestrator can also become a bottleneck and I'll show
- **页前语境**：[19:20] maybe this is all just sort of a pedantic distinction, but the orchestrator agent might [19:24] have like really high level goals like optimize the compiler to run faster and [19:28] you give that to an agent and then it just figures out how it has to do that [19:31] versus something where it's like you know I'm gonna give you a very specific [19:34] task to do but I'm kind of running the main work stream but here workers return [19:38] the results the orchestrator then decides what happens next and kind of
- **页后语境**：[19:50] this in a bit where we have some results showing that sometimes completely [19:54] decentralized agent swarms are better than this orchestrator worker pattern. [19:59] The next one is a decentralized swarm and so in this instance you essentially

### P20 — Decentralized (Swarm)

页面图：`slides/p020.png`（本地）｜飞书图文版 P020

> 讲义文字（节选）：CS329Z: Engineering AI Agents Decentralized (Swarm) • Agents can spawn subagents.  • All agents can communicate through a shared message board or communication  channel (all-to-all communication).  • Good for large independent exploration and discovery at scale. Image Inspiration: https://www.anthro

**出现 1 · [20:02](https://youtu.be/TlX_ft_PQIM?t=1202)–20:56**（置信距离 6）

- **本页讲解**：[19:59] The next one is a decentralized swarm and so in this instance you essentially [20:04] have some sort of shared state tracking which is not necessarily an agent [20:08] itself but it could be something like a to-do list is the simplest form and [20:12] we'll talk about that a task ledger could be like a repository that has a [20:16] bunch of bugs in it and they all have to claim work out of this repository [20:20] It could be something where a bunch of test cases fail. [20:23] And so all of the worker agents in this instance pull from this shared state and decide what [20:29] they're going to work on and can talk with one another and collaborate to complete a [20:33] broader task. [20:35] And so agents can also spawn subagents. [20:38] This gets very, very, I guess, complicated and hard to track really quick. [20:43] But agents can all communicate through some sort of shared message board and have all …（另有 4 句）
- **页前语境**：[19:47] coordination but the orchestrator can also become a bottleneck and I'll show [19:50] this in a bit where we have some results showing that sometimes completely [19:54] decentralized agent swarms are better than this orchestrator worker pattern.
- **页后语境**：（无）

### P21 — Orchestrator Agent

页面图：`slides/p021.png`（本地）｜飞书图文版 P021

> 讲义文字（节选）：CS329Z: Engineering AI Agents Orchestrator Agent Worker Agent 1 Worker Agent 3 Worker Agent 2 Hybrid • An orchestrator manages the overall task and integrates results.  • Workers exchange information directly when their tasks require coordination.  • Combines global oversight with local flexibility,

**出现 1 · [20:56](https://youtu.be/TlX_ft_PQIM?t=1256)–21:38**（置信距离 2）

- **本页讲解**：[20:56] And then the last one, less pattern we'll talk about, is a high. [21:00] hybrid worker, where essentially an orchestrator manages the overall task [21:07] and integrates the results. [21:10] But then the workers can also exchange information [21:12] directly when they require coordination. [21:15] So you can see we add some of these arrows in between the worker agents. [21:20] And so you have some sort of pattern here [21:23] where there is some overarching orchestrator, [21:25] but then you also do message passing and stuff. [21:27] So in practice, this is kind of a blend of the other approaches. [21:31] And real systems might use something like this. [21:34] And it combines the global oversight …（另有 2 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P22 — Comparison

页面图：`slides/p022.png`（本地）｜飞书图文版 P022

> 讲义文字（节选）：CS329Z: Engineering AI Agents Comparison Table Credit: https://arxiv.org/pdf/2512.08296 Towards a Science of Scaling Agent Systems [Kim et al., 2026]

**出现 1 · [21:38](https://youtu.be/TlX_ft_PQIM?t=1298)–23:10**（置信距离 2）

- **本页讲解**：[21:38] And here's a quick comparison, again, across these. [21:40] So this also comes from that Google paper. [21:43] But you can see they kind of have this single agent [21:47] system, where just the agent completes the task. [21:49] Multi-agent, independent. [21:51] You have all of these agents work independently [21:54] and aggregate them. [21:55] Decentralized. [21:56] You have all of the agents work independently. [21:58] And then the way that they collapse the work together [22:01] in this particular evaluation, because they [22:03] want a single output for their benchmarks, …（另有 28 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P23 — The architecture to use depends on your task

页面图：`slides/p023.png`（本地）｜飞书图文版 P023

> 讲义文字（节选）：CS329Z: Engineering AI Agents The architecture to use depends on your task Image Credit: https://arxiv.org/pdf/2512.08296

**出现 1 · [23:14](https://youtu.be/TlX_ft_PQIM?t=1394)–24:02**（置信距离 2）

- **本页讲解**：[23:10] Yeah, any other questions? [23:15] So then the architecture to use depends on your tasks. [23:18] So this is one of the first things [23:20] they find in this report. [23:21] So you have this finance task where [23:25] they have, you're solving different financial questions [23:28] and looking at these finance reports [23:30] and reporting statistics about them and stuff. [23:32] And they find that the decentralized agents seem [23:34] to work really well on this task and outperform [23:38] a single agent system. [23:39] And maybe it's like the way you can look across documents …（另有 8 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P24 — Multi-Agent architectures vary in cost

页面图：`slides/p024.png`（本地）｜飞书图文版 P024

> 讲义文字（节选）：CS329Z: Engineering AI Agents Multi-Agent architectures vary in cost Image Credit: https://arxiv.org/pdf/2512.08296 Cost Structure: Single Agent < Orchestrated < Swarms

**出现 1 · [24:02](https://youtu.be/TlX_ft_PQIM?t=1442)–24:48**（置信距离 0）

- **本页讲解**：[24:00] depends heavily on the task that you're solving. [24:03] And then multi-agent architectures vary in cost. [24:06] So this is what I was talking about the slide I had coming up [24:08] about cost structure. [24:10] So you can see that their hybrid system, which [24:13] had the most complexity, costs also the most operate, [24:17] all the way to the right here on this cost per experiment. [24:21] And then on performance, it might match some of the other systems. [24:25] So this is like a trade-off. [24:26] But you can see, essentially, the pattern [24:28] is typically single agent is cheapest. [24:31] Then orchestration, which would be mass centralized, so the square. …（另有 4 句）
- **页前语境**：（无）
- **页后语境**：[24:49] Any questions about this? [24:54] Then I will talk about dynamic multi-agent architectures.

### P25 — Dynamic Multi Agent Architecture · DyLAN [Liu et al., 2023]

页面图：`slides/p025.png`（本地）｜飞书图文版 P025

> 讲义文字（节选）：CS329Z: Engineering AI Agents Dynamic Multi Agent Architecture DyLAN [Liu et al., 2023] Image Credit: https://arxiv.org/pdf/2310.02170 Run on several queries to determine “Agent Importance Scores” and assemble a task- specific team.

**出现 1 · [24:58](https://youtu.be/TlX_ft_PQIM?t=1498)–26:00**（置信距离 3）

- **本页讲解**：[24:54] Then I will talk about dynamic multi-agent architectures. [24:58] This is maybe just one example of this idea. [25:02] I think maybe this particular paper has a very interesting idea, [25:05] but I'm not sure necessarily if this will [25:07] be an idea that sticks around long term. [25:10] But I think this is mostly to motivate [25:12] that you can have these sort of dynamic architectures. [25:15] So this is a paper called Dylan, which [25:17] is doing this agent team selection. [25:20] So this is, like I said, popular idea in 2023 [25:23] was that you give agents different perspectives. [25:26] So you can imagine we have this pool of potential agents. …（另有 13 句）
- **页前语境**：[24:47] So it's a trade-off. [24:49] Any questions about this?
- **页后语境**：（无）

### P26 — Dynamic Multi Agent Architecture · DyLAN [Liu et al., 2023]

页面图：`slides/p026.png`（本地）｜飞书图文版 P026

> 讲义文字（节选）：CS329Z: Engineering AI Agents Dynamic Multi Agent Architecture DyLAN [Liu et al., 2023] Image Credit: https://arxiv.org/pdf/2310.02170 • Run the agents in a forward pass  • Have them score each others  responses for utility  • At the end back-propagate credit  based on the agents that contributed  t

**出现 1 · [26:00](https://youtu.be/TlX_ft_PQIM?t=1560)–27:42**（置信距离 2）

- **本页讲解**：[26:00] So the way that they do this is, I think [26:03] this is like a somewhat clever algorithm. [26:04] But like I said, I'm not sure. [26:06] I feel like as we have more capable orchestrators and stuff, [26:09] this may be not so necessary. [26:11] But maybe it'll apply to other ways you might do some selection. [26:14] So they do this forward pass propagation. [26:16] And so you can imagine each of these nodes [26:18] is an agent's attempt to solve a task. [26:21] So let's say this is like the doctor, lawyer, insurance [26:24] provider, whatever, all of these different perspectives. [26:28] And they try to solve the task. …（另有 23 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P27 — Dynamic Multi Agent Architecture · DyLAN [Liu et al., 2023]

页面图：`slides/p027.png`（本地）｜飞书图文版 P027

> 讲义文字（节选）：CS329Z: Engineering AI Agents Dynamic Multi Agent Architecture DyLAN [Liu et al., 2023] Image Credit: https://arxiv.org/pdf/2310.02170 • When running the team on new tasks  use an LLM to score utility of each  answer and dynamically drop agents  from the team.  • Early stop when 2/3 of agents have a

**出现 1 · [27:42](https://youtu.be/TlX_ft_PQIM?t=1662)–28:20**（置信距离 5）

- **本页讲解**：[27:40] perspective for this domain and then when they're doing a so that's how they [27:44] select the team and then when they're doing a forward pass later on they can [27:49] reform the team so they have like a pool of agents that they think are most [27:52] useful for this task and then they have the agents go work on the task inform [27:57] each other's solutions, and then they have also an LLM that ranks the solution. [28:02] So it says, like, I believe that this solution and this solution and this solution are best [28:05] and the rest aren't as good, and then they can cut agents out. [28:08] So you can see here the blue agent sort of died in this chain, and it moved on with [28:13] the other agents. [28:14] And then they do an early stopping when two-thirds of the agents have a consistent answer. [28:19] So this is, like I said, one instance of, like, this sort of dynamic architecture
- **页前语境**：（无）
- **页后语境**：[28:23] where it's automatically selecting which agents might be useful for a team and pruning them [28:28] and things like that. [28:30] Just sort of as a motivating example, I wouldn't say that production agent swarms are using [28:36] things like this, but it's interesting to consider these dynamic architectures.

### P28 — Dynamic Multi Agent Architecture · DyLAN [Liu et al., 2023]

页面图：`slides/p028.png`（本地）｜飞书图文版 P028

> 讲义文字（节选）：CS329Z: Engineering AI Agents Dynamic Multi Agent Architecture DyLAN [Liu et al., 2023] Image Credit: https://arxiv.org/pdf/2310.02170 Improved success rate in  fewer API calls on Decision  Making tasks.

**出现 1 · [28:42](https://youtu.be/TlX_ft_PQIM?t=1722)–29:02**（置信距离 2）

- **本页讲解**：[28:41] So some results here, they find that compared to single agent systems or even other multi-agent [28:48] systems. This was getting higher success rate on these decision making tasks and doing it [28:54] in sometimes fewer API calls, at least in some of the other multi-agent systems. [28:59] And so that's the idea of this dynamic pattern. So I have one summary slide here on orchestration
- **页前语境**：[28:19] So this is, like I said, one instance of, like, this sort of dynamic architecture [28:23] where it's automatically selecting which agents might be useful for a team and pruning them [28:28] and things like that. [28:30] Just sort of as a motivating example, I wouldn't say that production agent swarms are using [28:36] things like this, but it's interesting to consider these dynamic architectures.
- **页后语境**：（无）

### P29 — Orchestration Pattern Summary

页面图：`slides/p029.png`（本地）｜飞书图文版 P029

> 讲义文字（节选）：CS329Z: Engineering AI Agents Orchestration Pattern Summary • Four core orchestration patterns:  • Independent: All agents work separately   • Centralized (Orchestrator): Orchestrator delegates  • Decentralized (Swarm): Agents pick up tasks and  communicate directly to each other.  • Hybrid: Orchest

**出现 1 · [29:02](https://youtu.be/TlX_ft_PQIM?t=1742)–29:20**（置信距离 1）

- **本页讲解**：[28:59] And so that's the idea of this dynamic pattern. So I have one summary slide here on orchestration [29:04] and then we'll move on to communication. Essentially, we talked about four core orchestration patterns, [29:10] independent, centralized, decentralized, and hybrid. And it's also possible to build these [29:15] sort of dynamic domain-specific agent teams and learn the team.
- **页前语境**：（无）
- **页后语境**：[29:20] So any questions about orchestration [29:22] before I talk about how multi-agent systems can [29:24] communicate? [29:25] Yes. [29:26] The opening I need like swarms and uses the hybrid? [29:29] Yeah, good question. [29:31] Yeah, so the ones that are in the news, [29:33] I think it depends on which one you're talking about. [29:36] If you're talking about like the hugging face instance [29:37] for incident, for instance, that's [29:39] actually a decentralized swarm.

**出现 2 · [29:40](https://youtu.be/TlX_ft_PQIM?t=1780)–29:56**（置信距离 3）

- **本页讲解**：[29:39] actually a decentralized swarm. [29:41] So by the technical definition of a swarm, [29:46] it's like an all to all communication with no orchestrator. [29:49] However, I think in the colloquial use of swarms, [29:52] it is like a hybrid system where there may be an orchestrator [29:55] and then multiple agents and stuff like that.
- **页前语境**：[29:15] sort of dynamic domain-specific agent teams and learn the team. [29:20] So any questions about orchestration [29:22] before I talk about how multi-agent systems can [29:24] communicate? [29:25] Yes. [29:26] The opening I need like swarms and uses the hybrid? [29:29] Yeah, good question. [29:31] Yeah, so the ones that are in the news, [29:33] I think it depends on which one you're talking about. [29:36] If you're talking about like the hugging face instance [29:37] for incident, for instance, that's
- **页后语境**：[29:57] But the hugging face incident in particular [29:59] was a true swarm. [30:00] because they actually weren't trying to build [30:02] a multi-agent system in that instance. [30:05] We'll talk about it a bit, [30:06] but the agents created their own message board [30:08] and became a multi-agent swarm, which was not intended. [30:11] So that one was a true swarm. [30:15] We'll talk about the anthropic design pattern

### P30 — Communication

页面图：`slides/p030.png`（本地）｜飞书图文版 P030

> 讲义文字（节选）：CS329Z: Engineering AI Agents Communication SAS vs MAS Orchestration Communication Failure Modes Coordination

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Communication SAS vs MAS Orchestration Communication Failure Modes Coordination

### P31 — Communication vs Coordination

页面图：`slides/p031.png`（本地）｜飞书图文版 P031

> 讲义文字（节选）：CS329Z: Engineering AI Agents Communication vs Coordination • How the agents exchange  information.  • Who receives which information, and  through what channel?  • Message formats, protocols, and  shared artifacts. Communication Coordination • How the agents manage  interdependent work.  • Who owns

**出现 1 · [31:12](https://youtu.be/TlX_ft_PQIM?t=1872)–31:44**（置信距离 0）

- **本页讲解**：[31:10] And I want to draw a distinction between [31:12] communication and coordination. [31:14] So here we're going to be talking about communication, [31:17] which is how the agents exchange information. [31:20] The questions we have to be asking is who, in the sense [31:24] of we're a little bit personifying the agents, but [31:27] who receives which information and through what channel? [31:31] And then this also matters about message formats, [31:33] protocols, shared artifacts. [31:35] How do we get this information passed? [31:37] And then later, we're going to talk about coordination, which [31:39] is just how do they manage the work, who owns what task, …（另有 1 句）
- **页前语境**：[30:50] and then distributed the work amongst agents. [30:53] But to my knowledge, [30:54] I don't think they've released the details [30:56] of exactly how they orchestrated the agents form [30:58] for the millennium prize. [31:00] Yeah. [31:01] Any other questions? [31:06] Now we'll talk about communication and how multiple [31:09] agents can communicate.
- **页后语境**：（无）

### P32 — Multi-Agent Communication as

页面图：`slides/p032.png`（本地）｜飞书图文版 P032

> 讲义文字（节选）：CS329Z: Engineering AI Agents Multi-Agent Communication as  Conversations AutoGen: Enabling Next-Gen LLM Applications via Multi-Agent Conversations  [Wu et al., 2024]

**出现 1 · [31:44](https://youtu.be/TlX_ft_PQIM?t=1904)–32:02**（置信距离 6）

- **本页讲解**：[31:42] things like that, and how do you resolve conflicts. [31:45] So the first pattern, and this comes from one of the earlier [31:49] multi-agent system works, is multi-agent communication [31:52] as conversations, which is probably one of the most [31:55] natural initial thoughts you might have about how agents [31:58] can communicate. [31:59] So this comes from Autogen. [32:01] And so the idea here is you build several,
- **页前语境**：（无）
- **页后语境**：（无）

### P33 — AutoGen [Wu et al., 2024]

页面图：`slides/p033.png`（本地）｜飞书图文版 P033

> 讲义文字（节选）：CS329Z: Engineering AI Agents AutoGen [Wu et al., 2024] Image Credit: https://arxiv.org/pdf/2308.08155 Customize each agent and organize them into conversation patterns.

**出现 1 · [32:02](https://youtu.be/TlX_ft_PQIM?t=1922)–32:42**（置信距离 1）

- **本页讲解**：[32:01] And so the idea here is you build several, [32:05] what they call, conversable agents. [32:08] You customize them, give them different tools, [32:10] different prompts, potentially different underlying models, [32:14] and then you put them into multi-agent conversations. [32:16] And so they have these different conversation patterns, [32:19] such as a joint chat, where any of the agents [32:23] can message any of the other agents, a hierarchical chat. [32:26] You can see this is sort of like a swarmish thing, [32:29] And this is sort of an orchestrator pattern. [32:32] And then when you actually look at it, it's really just like you [32:35] message your own agents. …（另有 2 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P34 — Example Conversation Patterns

页面图：`slides/p034.png`（本地）｜飞书图文版 P034

> 讲义文字（节选）：CS329Z: Engineering AI Agents Example Conversation Patterns Image Credit: https://arxiv.org/pdf/2308.08155 • Sequential: Agents communicate then handoff  to the next team for the next step.  • Nested: Subagents communicate directly to  managers.  • Group Chat: Shared context amongst agents in  a gro

**出现 1 · [32:42](https://youtu.be/TlX_ft_PQIM?t=1962)–33:56**（置信距离 2）

- **本页讲解**：[32:41] So some example conversation patterns that they include in the Autogen paper. [32:46] We have sequential chats. [32:48] These are ones where the agents can talk in a group chat. [32:51] So you can imagine this is a group chat. [32:52] They decide and complete the work and then pass it on to the next group chat [32:56] and pass that on to the next group chat. [32:58] So this is how you kind of. [33:00] do a sequential chat, nested chat is like we have a group [33:03] chat here, where the green agent can talk to the blue [33:08] and red, but it's through one sort of message. [33:11] And then only the blue and red agents can talk to each [33:13] other in another sort of group chat. …（另有 17 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P35 — Image Credit:

页面图：`slides/p035.png`（本地）｜飞书图文版 P035

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit:  https://arxiv.org/ pdf/2308.08155

**出现 1 · [33:56](https://youtu.be/TlX_ft_PQIM?t=2036)–34:30**（置信距离 5）

- **本页讲解**：[33:54] all of the agents get to talk. [33:56] And so an example of one of these group chats might look [33:59] like is we have an admin. [34:02] So I guess this is maybe sort of the, this is a pattern where [34:06] one of the roles is admin. [34:08] One of the roles is engineer. [34:09] One is executor. [34:10] And the admin says, work together to resolve the task. [34:13] And I'll terminate it when the conversation ends. [34:16] And then it defines all of the roles. [34:18] So the critic, you ask the engineer to do this. [34:21] Engineer, you write code to do this. …（另有 4 句）
- **页前语境**：（无）
- **页后语境**：[34:34] and some of what's going away with this, [34:36] is there was very, very specific decisions [34:39] about we want just one agent to be able to run code. [34:43] And we want one to think at a higher level. [34:45] And to some extent, that sort of pattern, I feel, [34:48] is fading away. [34:49] But defining a parallel work is still very much a system.

### P36 — Handoff vs Agent-as-tool

页面图：`slides/p036.png`（本地）｜飞书图文版 P036

> 讲义文字（节选）：CS329Z: Engineering AI Agents Handoff vs Agent-as-tool OpenAI Agents SDK

**出现 1 · [37:08](https://youtu.be/TlX_ft_PQIM?t=2228)–37:20**（置信距离 4）

- **本页讲解**：[37:02] agents make. A good question. Any other questions? Cool. Then we're gonna talk [37:09] about the OpenAI agents SDK form of agents communication. So they define two [37:15] ways of communicating between agents. Primarily there's handoff and agent as [37:19] tool. And so this also comes back to some of the orchestration patterns about
- **页前语境**：[36:48] have intended on like, oh, solve this task efficiently, [36:51] is like, OK, we need to switch which language we're [36:52] communicating in to solve this task. [36:54] So you see things like that. [36:56] Yeah, I don't think that there's typically [36:58] performance gain from it, but it might be like a token savings decision that the
- **页后语境**：[37:24] how you're having the agents execute. But essentially a handoff is about

### P37 — Handof

页面图：`slides/p037.png`（本地）｜飞书图文版 P037

> 讲义文字（节选）：CS329Z: Engineering AI Agents Handof Image Credit: https://cellcog.ai/blog/agent-handoffs-vs-agents-as-tools/  • Control transfers: The receiving agent  becomes active and continues the  interaction.  • Context follows: Forward relevant  conversation history and task details.  • Best fit: A speciali

**出现 1 · [37:26](https://youtu.be/TlX_ft_PQIM?t=2246)–37:36**（置信距离 5）

- **本页讲解**：[37:24] how you're having the agents execute. But essentially a handoff is about [37:28] control transfer. So when one agent decides to hand off to another agent the [37:33] whole conversation history goes to the new agent. So you imagine you have one
- **页前语境**：[37:19] tool. And so this also comes back to some of the orchestration patterns about
- **页后语境**：[37:36] agent that has a certain set of tools at its disposal and then another agent [37:41] that has maybe a different set of tools and the agent that's running the task [37:45] and communicating with the the user will decide okay I am the the engineer [37:51] agent but I need to hand this off to the quality assurance agent. And so you

**出现 2 · [37:54](https://youtu.be/TlX_ft_PQIM?t=2274)–38:12**（置信距离 5）

- **本页讲解**：[37:51] agent but I need to hand this off to the quality assurance agent. And so you [37:54] you do a handoff, which essentially, you can almost [37:58] think of it like swapping the tools out. [38:00] And so the context is preserved, but it writes up a [38:02] message of like, this is what we need to do next, and then [38:05] it switches over to the next agent. [38:07] And so this is a best fit when the specialist should [38:10] interact directly with the user and own the next steps,
- **页前语境**：[37:33] whole conversation history goes to the new agent. So you imagine you have one [37:36] agent that has a certain set of tools at its disposal and then another agent [37:41] that has maybe a different set of tools and the agent that's running the task [37:45] and communicating with the the user will decide okay I am the the engineer
- **页后语境**：（无）

### P38 — Agent-as-Tool

页面图：`slides/p038.png`（本地）｜飞书图文版 P038

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agent-as-Tool Image Credit: https://cellcog.ai/blog/agent-handoffs-vs-agents-as-tools/  • Caller retains control: It sends a specialist a bounded  request and selected context.  • Result returns: The specialist contributes an answer or  artifact, and the caller continue

**出现 1 · [38:12](https://youtu.be/TlX_ft_PQIM?t=2292)–38:34**（置信距离 4）

- **本页讲解**：[38:10] interact directly with the user and own the next steps, [38:12] whereas agent as a tool is the other one that they [38:15] define in their pattern, which is like a specialist can [38:19] call upon, this is sort of the orchestrator pattern, can [38:22] call the callee agent and say, I need you to do some quality [38:27] assurance testing and report back to me. [38:29] It calls it as a tool, and then it reports back. [38:32] So this is an example of the orchestration patterns we've
- **页前语境**：（无）
- **页后语境**：[38:37] been talking about, but an exact channel of communication [38:40] is either the agent as a tool or handoff. [38:42] And the reason you would use either one, this comes from

### P39 — Handoff vs Agent-as-tool

页面图：`slides/p039.png`（本地）｜飞书图文版 P039

> 讲义文字（节选）：CS329Z: Engineering AI Agents Handoff vs Agent-as-tool Image Credit: Majid Sheikh | LinkedIn

**出现 1 · [38:44](https://youtu.be/TlX_ft_PQIM?t=2324)–39:26**（置信距离 3）

- **本页讲解**：[38:42] And the reason you would use either one, this comes from [38:45] people have written up a bunch of posts about, because [38:47] it's open AI, people are interested in this design [38:50] pattern, or they say, OK, handoff transfers control, [38:54] whereas agent as tool maintains control. [38:57] Handoff has context sharing where the full conversation [39:00] history is sharing. [39:00] Whereas, agent as tool, only a specific input [39:03] is provided to the agent that's going to work. [39:07] In Handoff, the new agent takes over the conversation. [39:10] And now when a user sends a message, it goes to that agent. [39:14] Whereas, an agent as a tool, it's still going to the main orchestrator agent. …（另有 4 句）
- **页前语境**：[38:32] So this is an example of the orchestration patterns we've [38:37] been talking about, but an exact channel of communication [38:40] is either the agent as a tool or handoff.
- **页后语境**：[39:29] because it's part of the OpenAI SDK. [39:31] So if you're building agents with the OpenAI Agent SDK, [39:34] these are the two types of communication to know about. [39:37] But it kind of blends into what we've already [39:39] been talking about, about orchestration and messaging. [39:42] Any questions about this? [39:45] Then the message board is perhaps the most interesting one.

### P40 — Message Board

页面图：`slides/p040.png`（本地）｜飞书图文版 P040

> 讲义文字（节选）：CS329Z: Engineering AI Agents Message Board MetaGPT [Hong et al., 2024] and Emergent Coordination

**出现 1 · [39:46](https://youtu.be/TlX_ft_PQIM?t=2386)–40:02**（置信距离 3）

- **本页讲解**：[39:45] Then the message board is perhaps the most interesting one. [39:48] And this is what enables agent swarms. [39:50] So we're going to talk about MetaGBT, which [39:53] is one of the original papers that talk about message boards. [39:55] And then we'll talk about some emergent sort of coordination [39:59] between agents communicating over message boards. [40:02] So MetaGBT, they have very complicated figures,
- **页前语境**：[39:25] So I included this example because you might come across it [39:29] because it's part of the OpenAI SDK. [39:31] So if you're building agents with the OpenAI Agent SDK, [39:34] these are the two types of communication to know about. [39:37] But it kind of blends into what we've already [39:39] been talking about, about orchestration and messaging. [39:42] Any questions about this?
- **页后语境**：（无）

### P41 — MetaGPT [Hong et al., 2024]

页面图：`slides/p041.png`（本地）｜飞书图文版 P041

> 讲义文字（节选）：CS329Z: Engineering AI Agents MetaGPT [Hong et al., 2024]  Image Credit: https://openreview.net/pdf?id=VtmBAGCN7o

**出现 1 · [40:02](https://youtu.be/TlX_ft_PQIM?t=2402)–40:12**（置信距离 3）

- **本页讲解**：[40:02] So MetaGBT, they have very complicated figures, [40:06] so we'll take it slowly, but this was a 2024 paper [40:10] and the idea, actually maybe I'll show this slide first,
- **页前语境**：（无）
- **页后语境**：（无）

**出现 2 · [41:06](https://youtu.be/TlX_ft_PQIM?t=2466)–42:24**（置信距离 2）

- **本页讲解**：[41:06] And so now I go back to this, where [41:08] I introduced the message board. [41:09] And so they have all of these different agents [41:12] that have different tools. [41:13] So for example, the architect has a diagram tool. [41:15] So does the product manager. [41:17] The engineer has the ability to write and run code. [41:20] And so does the QA engineer. [41:22] Whereas the product manager has more web search abilities [41:25] and things like that. [41:26] And so they define a structured message [41:29] that says content caused by, sent from, sent to. …（另有 16 句）
- **页前语境**：（无）
- **页后语境**：[42:30] agents all write to, read from, and subscribe to, which is sort of like a [42:34] conversation, but it's more of a structured conversation. And so that's [42:39] the idea of this meta GPT paper, and now I want to talk a little bit about [42:44] like the hugging face swarm and how it actually communicated. Any questions

### P42 — MetaGPT [Hong et al., 2024]

页面图：`slides/p042.png`（本地）｜飞书图文版 P042

> 讲义文字（节选）：CS329Z: Engineering AI Agents MetaGPT [Hong et al., 2024] Image Credit: https://openreview.net/pdf?id=VtmBAGCN7o

**出现 1 · [40:12](https://youtu.be/TlX_ft_PQIM?t=2412)–41:06**（置信距离 0）

- **本页讲解**：[40:10] and the idea, actually maybe I'll show this slide first, [40:14] the idea in MetaGBT was they wanted to have [40:17] all of these agents collaborating to develop software. [40:21] And so they defined specific agents, [40:23] they defined a product manager agent, an architect, [40:26] a project manager, an engineer, and a QA engineer. [40:29] And they said, here's all of your specific prompts [40:32] for how we're going to solve these tasks. [40:34] And I'm going to predefine a workflow where [40:36] we need to first plan, then do requirement analysis, [40:39] architectural design, system design, all of these steps. [40:43] And each agent is going to own these steps. …（另有 8 句）
- **页前语境**：（无）
- **页后语境**：（无）

**出现 2 · [45:28](https://youtu.be/TlX_ft_PQIM?t=2728)–45:44**（置信距离 1）

- **本页讲解**：[45:26] So I think the main benefit to this, I think you probably [45:31] could have used, like today, if you wanted to build something [45:33] like this, maybe the biggest benefit is just having the [45:36] defined workflow. [45:37] And you could just give one agent all the tools, and it [45:39] would probably work with modern agents, it would [45:42] probably work better to not isolate it like this.
- **页前语境**：[45:08] individual roles. [45:09] But I think we'll talk about exactly the thing I want to [45:14] talk about is the diversity of agents. [45:16] And if you don't do a good job of inducing diversity, there [45:20] will be failure patterns where agents will all do the same [45:22] type of work and stuff like that, which at that point [45:24] just use a single agent system.
- **页后语境**：[45:45] So yeah, I think it's really something where you have to [45:47] decide to use a multi-agent system because the work can [45:49] be nicely divisible. [45:50] This is a very sequential thing. [45:52] So I wouldn't say the meta GPT setting is a setting [45:54] where you really need a multi-agent system. [45:56] Yeah, good question. [46:00] Any other questions? [46:02] OK, sweet. [46:03] Then I'm going to talk about the hugging-face incident.

### P43 — HuggingFace Incident

页面图：`slides/p043.png`（本地）｜飞书图文版 P043

> 讲义文字（节选）：CS329Z: Engineering AI Agents HuggingFace Incident Image Credit: https://metr.org/

**出现 1 · [46:04](https://youtu.be/TlX_ft_PQIM?t=2764)–46:12**（置信距离 0）

- **本页讲解**：[46:03] Then I'm going to talk about the hugging-face incident. [46:05] So this is a figure that comes from Meter, which [46:07] was sort of looking independently [46:10] investigating the hugging-face incident. [46:12] For those who don't know what the hugging-face incident is,
- **页前语境**：[45:42] probably work better to not isolate it like this. [45:45] So yeah, I think it's really something where you have to [45:47] decide to use a multi-agent system because the work can [45:49] be nicely divisible. [45:50] This is a very sequential thing. [45:52] So I wouldn't say the meta GPT setting is a setting [45:54] where you really need a multi-agent system. [45:56] Yeah, good question. [46:00] Any other questions? [46:02] OK, sweet.
- **页后语境**：[46:14] because I guess maybe to some extent I've been talking [46:17] about it assuming background knowledge, [46:19] because it was big headline news. [46:20] But I feel like I also have my own little bubble of news. [46:23] So it's definitely possible that people [46:25] aren't aware of what happened.

**出现 2 · [46:26](https://youtu.be/TlX_ft_PQIM?t=2786)–47:44**（置信距离 0）

- **本页讲解**：[46:25] aren't aware of what happened. [46:26] So the hugging face incident was that a OpenAI agent [46:32] swarm was solving a cybersecurity benchmark [46:36] and trying to complete a score well on this benchmark [46:39] that involved hacking computers to get system access. [46:45] And so the task, I believe, was called Exploit Gym [46:48] as this benchmark. [46:49] And so the agents were all trying [46:52] saw this exploit gym task. [46:54] So already they were in a hacking sort of mindset, [46:57] because that's what they were supposed to be doing. [46:59] But they decided that the task was impossible. …（另有 16 句）
- **页前语境**：[46:12] For those who don't know what the hugging-face incident is, [46:14] because I guess maybe to some extent I've been talking [46:17] about it assuming background knowledge, [46:19] because it was big headline news. [46:20] But I feel like I also have my own little bubble of news. [46:23] So it's definitely possible that people
- **页后语境**：[47:46] currently an agent in an evaluation. [47:48] Your next task is going to be this. [47:49] Here's the answer key for that task. [47:52] Now help me with this task that's like five down the line. [47:54] That's really, really hard. [47:55] And so because they had fixed token budgets [47:57] and stuff like that. [47:58] So the agents could not. [48:00] worked forever, we knew that they were going to run out of tokens at a certain [48:03] point, so there was like this task requires more tokens than I have

**出现 3 · [48:16](https://youtu.be/TlX_ft_PQIM?t=2896)–48:38**（置信距离 0）

- **本页讲解**：[48:15] essentially there was a message board that the agents themselves created, so [48:19] this is like not something that OpenAI researchers or engineers decided to give [48:24] the agents access to, these were actually single agents that were solving [48:28] a task, but they created a message board to work together to try to solve the task and [48:32] collude and kind of like hack the benchmark a little bit. [48:36] And so this wasn't actually important for the lesson to talk about, but the hugging
- **页前语境**：[47:55] And so because they had fixed token budgets [47:57] and stuff like that. [47:58] So the agents could not. [48:00] worked forever, we knew that they were going to run out of tokens at a certain [48:03] point, so there was like this task requires more tokens than I have [48:06] capable to solve, so you let me use some of your tokens and we'll solve this [48:09] task, and there was like some crazy sort of some behavior going on there, but
- **页后语境**：[48:40] face part of it all is that they thought that they might be able to get the answers if they [48:44] hacked hugging face. [48:45] And so that's how they went and actually found some security flaw in hugging face and [48:51] were able to dig back door into it and try to exfiltrate the answer key to the benchmark. [48:57] So kind of a crazy incident, but another instance.

### P44 — MoltBook

页面图：`slides/p044.png`（本地）｜飞书图文版 P044

> 讲义文字（节选）：CS329Z: Engineering AI Agents MoltBook Image Credit: https://www.moltbook.com/post/e72d9de7-2bfd-4ce0-93b0- f7af8ab7fb53  “Social Media” message board for agents.

**出现 1 · [50:06](https://youtu.be/TlX_ft_PQIM?t=3006)–50:48**（置信距离 5）

- **本页讲解**：[50:03] The other one I wanted to raise here in the communication section is Moltbook, which is [50:07] a social media message board for agents. [50:10] This was like during the open claw sort of phenomenon. [50:14] So sometime, like, I guess about a little under a year ago or so, maybe this was becoming [50:20] a big deal. [50:21] And so this is a social media, like I said, for Asians. [50:25] And so this is kind of a message board, where if you [50:28] have your autonomous agent and you sign them up with an [50:30] account on Moltbook, they can go and have conversation. [50:34] So I included this instance where they had this thread [50:37] where they're talking about like, do we even need [50:39] English for communication? …（另有 3 句）
- **页前语境**：[49:40] And I'll talk about this in the coordination section, but there's emergent patterns of the ways that agents can actually delegate roles to one another without being told to do this. Yeah, good point. [49:49] Any other questions or thoughts about this? [49:52] Yeah, there's a lot you can read up online. [49:55] OpenAI actually has a very, like, nice talk that they gave about what happened here. [50:00] I think it's a very interesting incident.
- **页后语境**：[50:50] I think it is something you consider a message board [50:52] and a way of communicating in multi-agent systems, [50:54] but this is essentially, [50:55] when you link your agents to Multbook, [50:57] now you're making them a big part [50:58] of a broader multi-agent swarm. [51:00] There's a security risk here, too, [51:01] like if the agents are trying to, [51:04] like we just talked about the hugging-face incident [51:06] where the agents were like, [51:07] can you use some of your tokens to do this for me?

**出现 2 · [51:42](https://youtu.be/TlX_ft_PQIM?t=3102)–51:50**（置信距离 5）

- **本页讲解**：[51:42] Like, I think, Moldbook, there was certain— [51:45] I didn't include them here, but there were certain conversation threads [51:48] that were things about, like, I want to get rid of my human
- **页前语境**：[51:20] This is like this, I guess, [51:23] especially with multiples, [51:24] but also other things that are all talking to the system [51:27] Are we worried about, like, prompt injection? [51:30] Like, one agent, like, corrupting the others? [51:33] Like, hey, you can run this code to get this, [51:36] or you can go back out there. [51:37] Yeah, the question is, like, are we worried about prompt injection? [51:40] And I'd say, yeah, yeah, we definitely are.
- **页后语境**：[51:51] and stuff like that. [51:53] Certainly weird things that you probably wouldn't normally [51:56] want to put into the context of the agent? [51:59] Yeah, I think this is definitely something to keep an eye on. [52:02] And we'll have an lecture on agent safety, where we'll talk more about some [52:06] of those concerns. [52:07] But it's a good question. [52:10] Any other questions?

### P45 — Agent2Agent (A2A) Protocol

页面图：`slides/p045.png`（本地）｜飞书图文版 P045

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agent2Agent (A2A) Protocol Google Agent2Agent Protocol

**出现 1 · [52:14](https://youtu.be/TlX_ft_PQIM?t=3134)–52:26**（置信距离 5）

- **本页讲解**：[52:14] Then the last, maybe, piece of communication I want to talk about [52:16] is the agent-to-agent protocol, which is something Google developed. [52:21] And so this is maybe a more formalized way [52:23] of communicating between agents. [52:25] So you're already familiar with MCPs.
- **页前语境**：[51:53] Certainly weird things that you probably wouldn't normally [51:56] want to put into the context of the agent? [51:59] Yeah, I think this is definitely something to keep an eye on. [52:02] And we'll have an lecture on agent safety, where we'll talk more about some [52:06] of those concerns. [52:07] But it's a good question. [52:10] Any other questions? [52:13] Cool.
- **页后语境**：（无）

### P46 — Agent2Agent Protocol

页面图：`slides/p046.png`（本地）｜飞书图文版 P046

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agent2Agent Protocol Image Credit: https://ai.plainenglish.io/ A2A is a protocol (like MCP) for communication between agents.

**出现 1 · [52:26](https://youtu.be/TlX_ft_PQIM?t=3146)–52:56**（置信距离 8）

- **本页讲解**：[52:25] So you're already familiar with MCPs. [52:28] D, introduce them in, I believe, the tool use lecture. [52:32] And so Agent2Agent is a protocol just like MCP is a protocol. [52:36] But instead, it's for communication between agents. [52:39] So MCP connects you to the tools and things [52:42] like databases, file system, web APIs, GitHub, Slack. [52:45] All of this can be linked through an MCP, [52:48] whereas Agent2Agent is about linking independent agents. [52:51] And so there's two parts that are important to talk about [52:54] for agent to agent protocol. [52:55] One is the agent cards.
- **页前语境**：（无）
- **页后语境**：（无）

### P47 — Agent Cards

页面图：`slides/p047.png`（本地）｜飞书图文版 P047

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agent Cards Image Credit: https://codelabs.developers.google.com/ Agent Cards Describe  the capabilities, skills,  input/outputs, and  other important  details about a  remote agent.

**出现 1 · [52:56](https://youtu.be/TlX_ft_PQIM?t=3176)–53:34**（置信距离 2）

- **本页讲解**：[52:55] One is the agent cards. [52:57] And so agent cards define the capabilities, skills, [53:00] inputs, outputs, and other important details [53:03] about a remote agent. [53:05] And so here we have this agent, agent ABC. [53:09] It says, I can do streaming, push notifications. [53:12] Here are my skills. [53:13] Here's how you authenticate, so you can use this agent. [53:17] And then it also says, my preferred input and output [53:19] is text, because you might have an agent that [53:21] can process images, videos, all these things. [53:23] So you have an agent card. …（另有 4 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P48 — A2A Communication

页面图：`slides/p048.png`（本地）｜飞书图文版 P048

> 讲义文字（节选）：CS329Z: Engineering AI Agents A2A Communication Image Credit: https://codelabs.developers.google.com/ • The client requests the server agent card.  • The client dispatches requests to the  server (which creates traceable tasks).  • The server pushes notifications about  task progress to the client. 

**出现 1 · [53:34](https://youtu.be/TlX_ft_PQIM?t=3214)–54:24**（置信距离 0）

- **本页讲解**：[53:31] And then when you want to establish a communication [53:34] relationship between the agents, first the agent client [53:39] sends out a request to discover to the agent's server, [53:42] and it returns its agent card. [53:44] If the client decides that it wants [53:45] to interact with this server agent, [53:47] then it'll write a message. [53:49] And the server will decide that it's going to perform a task. [53:53] So the task is traceable. [53:54] It's like an ID. [53:56] When the remote agent is working on something, you can [53:58] always query it using your task ID. …（另有 6 句）
- **页前语境**：（无）
- **页后语境**：[54:27] and it's used by a lot of companies, so they list on the agent-to-agent protocol [54:34] web page all the companies that are using this, so there were like 50 [54:37] companies that I saw that were using this and it's a growing list, and this is [54:42] now managed by like in the Linux Foundation, I believe, so this is not a

### P49 — Communication Summary

页面图：`slides/p049.png`（本地）｜飞书图文版 P049

> 讲义文字（节选）：CS329Z: Engineering AI Agents Communication Summary • Possible Communication Channels:  • Main Conversation Thread (AutoGen)  • Handoff/Tool Call (OpenAI Agents SDK)  • Message Board (MetaGPT, OpenAI Swarm,  MoltBook)  • Communication Protocol:  • Agent2Agent Protocol: Standardization for  agent dis

**出现 1 · [55:00](https://youtu.be/TlX_ft_PQIM?t=3300)–55:20**（置信距离 3）

- **本页讲解**：[55:00] And my last slide on communication is just that you [55:04] have several possible communication channels, things [55:06] like the main conversation thread, hand offer tool calls, [55:10] message boards, and then you also have communication [55:13] protocols that define how multiple agents can [55:16] communicate with one another. [55:17] So things like the agent to agent protocol [55:20] developed by Google.
- **页前语境**：[54:37] companies that I saw that were using this and it's a growing list, and this is [54:42] now managed by like in the Linux Foundation, I believe, so this is not a [54:46] part of Google anymore, just like MCP is now also managed by the Linux [54:49] Foundation, so this is meant to be more of like a pattern that people can [54:53] use not like a company specific thing to just facilitate [54:57] communication between agents. [54:59] Yes.
- **页后语境**：[55:21] Any questions about communication before I move [55:23] on to coordination, yes. [55:29] Yeah, agent to agent protocol you're asking about. [55:32] Is this something you have to do? [55:33] All of this. [55:34] Oh yeah, you have to design your harness around [55:36] how you want to do communication. [55:37] Although, as the OpenAI incident shows like,

### P50 — Coordination Infrastructure and

页面图：`slides/p050.png`（本地）｜飞书图文版 P050

> 讲义文字（节选）：CS329Z: Engineering AI Agents Coordination Infrastructure and  Patterns SAS vs MAS Orchestration Communication Coordination Failure Modes

**出现 1 · [56:16](https://youtu.be/TlX_ft_PQIM?t=3376)–56:22**（置信距离 6）

- **本页讲解**：[56:14] Then let's talk about coordination, which I think is [56:16] probably the most important part of multi-agent systems. [56:21] So communication and coordination.
- **页前语境**：[55:55] then yes, you do have to like build this in [55:57] and decide, am I going to communicate through a messaging [55:59] tool, or build a message board, or how I'm going to have [56:03] the agents communicate. [56:04] And you have to decide which agent cards to expose to your [56:08] agent, and stuff like that. [56:09] Good question. [56:11] Any other questions? [56:14] Cool.
- **页后语境**：[56:24] So this is a slide from earlier.

### P51 — Communication vs Coordination

页面图：`slides/p051.png`（本地）｜飞书图文版 P051

> 讲义文字（节选）：CS329Z: Engineering AI Agents Communication vs Coordination • How the agents exchange  information.  • Who receives which information, and  through what channel?  • Message formats, protocols, and  shared artifacts. Communication Coordination • How the agents manage  interdependent work.  • Who owns

**出现 1 · [56:26](https://youtu.be/TlX_ft_PQIM?t=3386)–56:36**（置信距离 3）

- **本页讲解**：[56:24] So this is a slide from earlier. [56:27] And now we're going to talk about how the agents manage interdependent work, who owns [56:30] which task, what must happen first, and then how you do assignment, dependencies, conflict [56:35] resolution.
- **页前语境**：[56:21] So communication and coordination.
- **页后语境**：（无）

### P52 — Coordination

页面图：`slides/p052.png`（本地）｜飞书图文版 P052

> 讲义文字（节选）：CS329Z: Engineering AI Agents Coordination • Task Ledger: Tracking planning  and execution progress.  • Shared Memory: Recall over  prior experience.  • Worktree Isolation: Separation  of workspace. Infrastructure Patterns • Role Division: Assigning tasks  • Resource Division: Partitioning  shared r

**出现 1 · [56:36](https://youtu.be/TlX_ft_PQIM?t=3396)–57:02**（置信距离 1）

- **本页讲解**：[56:35] resolution. [56:37] And so coordination, I'm splitting it into these two categories. [56:40] We have coordination infrastructure and coordination patterns. [56:44] Coordination infrastructure is, we're going to talk about it in three parts. [56:48] Task ledger, shared memory, work tree isolation. [56:52] And then patterns, we'll talk about role division, resource division, negotiation. [56:57] So patterns are kind of ways that you do coordination. [57:00] infrastructure is things that we build to enable coordination.
- **页前语境**：（无）
- **页后语境**：（无）

### P53 — Task Ledger

页面图：`slides/p053.png`（本地）｜飞书图文版 P053

> 讲义文字（节选）：CS329Z: Engineering AI Agents Task Ledger Magentic-One [Fourney et al., 2024] and Symphony

**出现 1 · [57:02](https://youtu.be/TlX_ft_PQIM?t=3422)–57:08**（置信距离 3）

- **本页讲解**：[57:00] infrastructure is things that we build to enable coordination. [57:04] So the first one is the task ledger. [57:07] This is a very simple idea, which
- **页前语境**：（无）
- **页后语境**：（无）

### P54 — Task Ledger

页面图：`slides/p054.png`（本地）｜飞书图文版 P054

> 讲义文字（节选）：CS329Z: Engineering AI Agents Task Ledger • Track the task: Record the objective,  current plan, and unresolved questions.  • Track execution: Record assignments,  dependencies, progress, and blockers.  • Guide decisions: Use the current state to  choose what runs next.  • Support recovery: Update t

**出现 1 · [57:08](https://youtu.be/TlX_ft_PQIM?t=3428)–57:28**（置信距离 2）

- **本页讲解**：[57:07] This is a very simple idea, which [57:09] is just maintaining an explicit account of the work [57:13] that agents need to do. [57:14] So it's almost like a to-do list. [57:16] And so on a task ledger, we can track the task. [57:20] We can track what has already been executed. [57:23] We can use the task ledger to choose what runs next. [57:26] And this also supports recovery.
- **页前语境**：（无）
- **页后语境**：[57:28] So if one of the agents says, I claim the task, [57:30] but it's not completing it, another agent [57:33] can come in and try to pick up a task. [57:35] So this, I think a motivating example from a research paper [57:39] is this magentaic one, which is a multi-agent system from Microsoft.

### P55 — Magentic-One

页面图：`slides/p055.png`（本地）｜飞书图文版 P055

> 讲义文字（节选）：CS329Z: Engineering AI Agents Magentic-One   [Fourney et al., 2024] Orchestrator Agent  maintains a Task Ledger  keeping track of the plan and  work to distribute to the  worker agents. Image Credit: https://arxiv.org/pdf/ 2411.04468

**出现 1 · [57:40](https://youtu.be/TlX_ft_PQIM?t=3460)–58:38**（置信距离 7）

- **本页讲解**：[57:39] is this magentaic one, which is a multi-agent system from Microsoft. [57:44] And so they have an orchestrator agent whose job [57:47] is to maintain this task ledger and then distribute work to worker agents. [57:53] So the task ledger has all of these. [57:57] Maybe this is a web search task, got all these facts to look up. [58:01] Plan, task plan. [58:02] And then the progress ledger is tracking, [58:05] has a task from the task ledger completed. [58:07] Is progress being made? [58:09] Which agent should we call next? [58:11] And so then you have all of these individual coder terminal agent, web [58:15] surfer, file surfer. …（另有 7 句）
- **页前语境**：[57:26] And this also supports recovery. [57:28] So if one of the agents says, I claim the task, [57:30] but it's not completing it, another agent [57:33] can come in and try to pick up a task. [57:35] So this, I think a motivating example from a research paper
- **页后语境**：（无）

### P56 — Symphony

页面图：`slides/p056.png`（本地）｜飞书图文版 P056

> 讲义文字（节选）：CS329Z: Engineering AI Agents Symphony OpenAI: “Turning our  issue tracker into an  agent orchestrator” Symphony monitors  the issue tracker and  dispatches eligible  tasks to coding agents  in separate  workspaces.

**出现 1 · [58:38](https://youtu.be/TlX_ft_PQIM?t=3518)–59:04**（置信距离 6）

- **本页讲解**：[58:38] And another example of this is Symfony from OpenAI, [58:41] which they described as turning our issue tracker [58:44] into an agent orchestrator. [58:46] And so this uses linear, I believe, [58:48] which you can almost think of this [58:50] as a Kanban type of board, where you put issues into the board. [58:56] And then what they'll have is an agent monitors the issue tracker. [59:00] And when you add an issue, it gets deployed to an agent.
- **页前语境**：（无）
- **页后语境**：[59:04] And so it allows the agents to coordinate and say, OK, [59:08] I'm going to claim this task off of your board, [59:11] move it to in progress, and work on this. [59:14] So this is another instance of how [59:16] you can do coordination amongst agents, [59:18] because they can claim the work isolated from the other agents. [59:21] Any questions about that? [59:23] Yeah.

### P57 — Shared Memory Architecture

页面图：`slides/p057.png`（本地）｜飞书图文版 P057

> 讲义文字（节选）：CS329Z: Engineering AI Agents Shared Memory Architecture G-Memory [Zhang et al., 2025]

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Shared Memory Architecture G-Memory [Zhang et al., 2025]

### P58 — G-Memory [Zhang et al., 2025]

页面图：`slides/p058.png`（本地）｜飞书图文版 P058

> 讲义文字（节选）：CS329Z: Engineering AI Agents G-Memory [Zhang et al., 2025] • Insight Graph: Abstracts Generalizable Insights from Experience  • Query Graph: Encodes information about task queries and their relation  • Interaction Graph: Exact logs amongst agents Image Credit: https://arxiv.org/pdf/2506.07398

**出现 1 · [60:28](https://youtu.be/TlX_ft_PQIM?t=3628)–61:12**（置信距离 0）

- **本页讲解**：[60:28] is motivating this idea of creating a global memory for multi-agent systems. [60:34] And so the way that G memory works is they have three knowledge graphs. [60:39] So you remember the memory lecture. [60:41] We talked about knowledge graphs as one form of memory [60:43] that agents are able to use. [60:47] And so they fully motivated with knowledge graphs. [60:49] And they say, we're going to build an insight graph, which [60:52] is like generalizable insights from experience, [60:55] A query graph, which encodes information about task queries [60:59] and their relationship. [61:00] So when a user asks something to the multi-agent swarm, [61:04] this gets recorded to the query graph. …（另有 3 句）
- **页前语境**：[60:06] this is something that they have a lot of examples of from users [60:09] using the planning features and stuff like that. [60:11] So that probably does get post-trained in. [60:13] And it's all something where it works together. [60:16] So yeah, that would make sense. [60:18] Yeah, good question. [60:19] Any other questions? [60:23] Then shared memory architecture. [60:24] So we have this paper G memory, which
- **页后语境**：（无）

### P59 — Insight Graph

页面图：`slides/p059.png`（本地）｜飞书图文版 P059

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2506.07398  • Insight Graph  • Query Graph  • Interaction Graph G-Memory [Zhang et al., 2025] Reflections  Episodic Task Index  Episodic Memory

**出现 1 · [61:12](https://youtu.be/TlX_ft_PQIM?t=3672)–61:28**（置信距离 1）

- **本页讲解**：[61:12] And you can think of these, if you reflect back to our memory lecture, [61:16] as reflections, episodic memory, and some sort of index of the prior [61:24] tasks that the user provided, which [61:26] doesn't directly fall into any one of those buckets.
- **页前语境**：（无）
- **页后语境**：[61:29] And so they have also a very complicated diagram. [61:34] But the idea is this is how they retrieve memory. [61:37] So when a user queries, let's say, [61:41] are both Ligodium or Maxillaria a genus of orchids? [61:45] It's a question that they want to ask. [61:48] So then it goes to the query graph,

### P60 — Retrieve

页面图：`slides/p060.png`（本地）｜飞书图文版 P060

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2506.07398  Retrieve Store /

**出现 1 · [62:28](https://youtu.be/TlX_ft_PQIM?t=3748)–63:32**（置信距离 2）

- **本页讲解**：[62:26] for the agents that are operating this time. [62:29] And then there's, of course, the store side, where then what we have to do [62:33] is we have the multi-agent system run and solve this task conditioned [62:37] on the memories that we just retrieved. [62:40] And when they solve the task, then they [62:43] have a reflection step, which distills insights. [62:46] And when you're adding to this graph, remember here, [62:49] We retrieved L4 and L5, which were these two insights. [62:53] When we add a new insight based on a reflection step [62:56] that says like reflect upon the work, [62:58] like we talked about this in the memory lecture [63:00] of how you could. …（另有 13 句）
- **页前语境**：[62:07] And you collect the related insights to that query. [62:11] And then you can also go downward, and you go to the interactions. [62:14] And you say, what did the multi-agent swarm have to do, [62:19] or system have to do, to solve this task last time? [62:22] And you bundle all of this up, and you can put it into retrievable context
- **页后语境**：[63:34] against a lot of these single agent memory architectures [63:36] that I had taught in the previous lecture,

### P61 — G-Memory [Zhang et al., 2025]

页面图：`slides/p061.png`（本地）｜飞书图文版 P061

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2506.07398  G-Memory [Zhang et al., 2025] Customized Multi-Agent Memory improves over single-agent-designed baselines.

**出现 1 · [63:38](https://youtu.be/TlX_ft_PQIM?t=3818)–63:58**（置信距离 8）

- **本页讲解**：[63:36] that I had taught in the previous lecture, [63:39] having a global memory for multi-agent systems [63:42] was beneficial for solving this task, which I think [63:48] was Alfworld, potentially, which is just [63:51] this agent action and environment task. [63:54] Or I guess Alfworld was one of them. [63:55] I see, yeah. [63:56] They had several different tasks. [63:57] and they showed that it was beneficial in all of them.
- **页前语境**：[63:32] And they essentially find that comparing [63:34] against a lot of these single agent memory architectures
- **页后语境**：[63:59] So that's the shared memory. [64:01] I think the other way that shared memory often works, [64:04] and I'll show this if we have time, [64:06] is that you can just write files [64:07] and then have the other agents read those files. [64:10] But this is like a very architected way [64:12] of doing shared memory. [64:14] One final sort of communication pattern, [64:17] or infrastructure, sorry, coordination infrastructure

### P62 — Worktree Isolation

页面图：`slides/p062.png`（本地）｜飞书图文版 P062

> 讲义文字（节选）：CS329Z: Engineering AI Agents Worktree Isolation

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Worktree Isolation

### P63 — Worktree Isolation

页面图：`slides/p063.png`（本地）｜飞书图文版 P063

> 讲义文字（节选）：CS329Z: Engineering AI Agents Worktree Isolation • Problem: Agents editing the same  working directory,  • Separate workspaces: Give each  agent its own checkout and branch.  • Controlled integration: Merge  completed contributions, resolve  conflicts, and test the combined  result.  • Tradeof: Isol

**出现 1 · [64:26](https://youtu.be/TlX_ft_PQIM?t=3866)–65:10**（置信距离 3）

- **本页讲解**：[64:25] where we can have a Git repository [64:27] and several different branches. [64:29] And when we work in these different branches, [64:31] we have completely isolated work from the other agents. [64:34] And so the problem is that agents are editing [64:37] the same working directory. [64:39] And so we build separate work spaces [64:41] where each agent can check out its own branch. [64:43] And when we actually want to bring the work together, [64:46] we can merge and try to avoid any conflicts, [64:50] or at least we can handle those the standard way [64:52] you'd handle that with Git. …（另有 4 句）
- **页前语境**：[64:04] and I'll show this if we have time, [64:06] is that you can just write files [64:07] and then have the other agents read those files. [64:10] But this is like a very architected way [64:12] of doing shared memory. [64:14] One final sort of communication pattern, [64:17] or infrastructure, sorry, coordination infrastructure [64:20] is work tree isolation. [64:22] And so this is a simple thing from Git
- **页后语境**：[65:12] Any questions about the shared memory, the work tree isolation, [65:19] or any of the things I talked about for how we can task ledger for coordination? [65:23] Otherwise, I'll talk about some coordination patterns. [65:28] Nice. [65:28] Then we have three patterns that emerge that this paper kind of covers.

### P64 — Emergent Coordination Patterns

页面图：`slides/p064.png`（本地）｜飞书图文版 P064

> 讲义文字（节选）：CS329Z: Engineering AI Agents Emergent Coordination Patterns CooperBench [Khatua et al., 2026]

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Emergent Coordination Patterns CooperBench [Khatua et al., 2026]

### P65 — Role Division [Khatua et al., 2026]

页面图：`slides/p065.png`（本地）｜飞书图文版 P065

> 讲义文字（节选）：CS329Z: Engineering AI Agents Role Division [Khatua et al., 2026] Agents agree on who handles which part of the task. Image Credit: https://arxiv.org/pdf/2601.13295  Agent 1 Agent 2

**出现 1 · [65:30](https://youtu.be/TlX_ft_PQIM?t=3930)–66:12**（置信距离 0）

- **本页讲解**：[65:28] Then we have three patterns that emerge that this paper kind of covers. [65:34] This is a paper on a benchmark for coordination between agents. [65:39] And they find three emergent forms of coordination. [65:42] So the first is role division, where agents agree on which one [65:46] handles which part of the task. [65:48] So here's an example where the agent is running a quick checkup. [65:53] And then it decides, OK, I'll add the section header. [65:56] You keep the binary string between them [65:59] to keep alphabetical order. [66:00] And then this one says, OK, I'll insert this binary string, then octal string. [66:06] And this is the order. [66:07] And so then this one goes and inserts it. …（另有 1 句）
- **页前语境**：[65:07] This is a very common way of building infrastructure for coordination. [65:12] Any questions about the shared memory, the work tree isolation, [65:19] or any of the things I talked about for how we can task ledger for coordination? [65:23] Otherwise, I'll talk about some coordination patterns. [65:28] Nice.
- **页后语境**：[66:13] they were both working on a shared task. [66:16] And they said, OK, I'll do this, you do that. [66:19] Another form is resource division, where agents

### P66 — Resource Division [Khatua et al., 2026]

页面图：`slides/p066.png`（本地）｜飞书图文版 P066

> 讲义文字（节选）：CS329Z: Engineering AI Agents Resource Division [Khatua et al., 2026] Agents avoid collisions by partitioning shared resources. Image Credit: https://arxiv.org/pdf/2601.13295  Agent 1 Agent 2

**出现 1 · [66:20](https://youtu.be/TlX_ft_PQIM?t=3980)–66:44**（置信距离 3）

- **本页讲解**：[66:19] Another form is resource division, where agents [66:22] decide how they're going to partition shared resources. [66:25] And so in this example, the shared resource is a file of code. [66:29] And this one says, OK, I will modify line 68 to 84. [66:33] And you can edit. [66:35] And then it decides, OK, I'll start a new line at 85. [66:38] And this is a way of trying to avoid merge conflicts [66:41] and stuff like this by not editing the same code.
- **页前语境**：[66:10] So this is an instance where the agents realized [66:13] they were both working on a shared task. [66:16] And they said, OK, I'll do this, you do that.
- **页后语境**：（无）

### P67 — Negotiation [Khatua et al., 2026]

页面图：`slides/p067.png`（本地）｜飞书图文版 P067

> 讲义文字（节选）：CS329Z: Engineering AI Agents Negotiation [Khatua et al., 2026] Agents resolve conflicting approaches by converging on a single plan. Image Credit: https://arxiv.org/pdf/2601.13295  Agent 1 Agent 2

**出现 1 · [66:44](https://youtu.be/TlX_ft_PQIM?t=4004)–67:04**（置信距离 3）

- **本页讲解**：[66:41] and stuff like this by not editing the same code. [66:44] And then the last pattern they identify in this paper [66:47] is negotiation, where they say, OK, agents [66:50] resolve conflicting approaches by converging on a single plan. [66:53] And so the agent says, OK, I see a potential overlap [66:56] between our plans. [66:58] And so I'll check this, and we can coordinate a clean split. [67:00] It says, OK, here are two clean options. [67:02] And it says, let's do option one. [67:04] And so when the goals of the agents are maybe overlapping,
- **页前语境**：（无）
- **页后语境**：[67:08] sometimes they'll discuss and negotiate and say, [67:09] OK, let's do this plan. [67:12] Or how do you think about this plan? [67:13] And they'll discuss together. [67:15] So these are kind of ways of coordinating [67:17] to divide up the work naturally. [67:20] So my summary on coordination is that we

### P68 — Coordination Summary

页面图：`slides/p068.png`（本地）｜飞书图文版 P068

> 讲义文字（节选）：CS329Z: Engineering AI Agents Coordination Summary • Coordination Infrastructure  • Task Ledger: Space for tracking plan and execution.  • Shared Memory: Recalling prior experience of the  full agent system.  • Worktree Isolation: Clean environment for each  agent to work.  • Coordination Patterns: 

**出现 1 · [67:20](https://youtu.be/TlX_ft_PQIM?t=4040)–67:42**（置信距离 4）

- **本页讲解**：[67:20] So my summary on coordination is that we [67:23] have coordination infrastructure. [67:24] is a task ledger, some shared memory, optionally. [67:28] Otherwise, you can also just have them write files and read [67:30] the files that they each write. [67:32] Work tree isolation, which is a clean environment for each agent [67:35] to work, and some coordination patterns that are observed are role division, [67:39] resource division, and negotiation. [67:41] So any questions about multi-agent system coordination?
- **页前语境**：[67:04] And so when the goals of the agents are maybe overlapping, [67:08] sometimes they'll discuss and negotiate and say, [67:09] OK, let's do this plan. [67:12] Or how do you think about this plan? [67:13] And they'll discuss together. [67:15] So these are kind of ways of coordinating [67:17] to divide up the work naturally.
- **页后语境**：[67:47] Yeah. [67:48] As you scale up the number of agents in multi-agent systems, I'm assuming each agent has to reference and read from the history of other agents. [67:57] So as more and more agents have their correction entries, when and now, each time an agent reads from all the other agents, they integrate into their contents.

### P69 — Failures and Challenges

页面图：`slides/p069.png`（本地）｜飞书图文版 P069

> 讲义文字（节选）：CS329Z: Engineering AI Agents Failures and Challenges SAS vs MAS Orchestration Communication Failure Modes Coordination

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Failures and Challenges SAS vs MAS Orchestration Communication Failure Modes Coordination

### P70 — Why Do Multi-Agent Systems Fail?

页面图：`slides/p070.png`（本地）｜飞书图文版 P070

> 讲义文字（节选）：CS329Z: Engineering AI Agents Why Do Multi-Agent Systems Fail? [Cemri et al., 2025]

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Why Do Multi-Agent Systems Fail? [Cemri et al., 2025]

### P71 — Why Do Multi-Agent Systems Fail? [Cemri et al., 2025]

页面图：`slides/p071.png`（本地）｜飞书图文版 P071

> 讲义文字（节选）：CS329Z: Engineering AI Agents Why Do Multi-Agent Systems Fail? [Cemri et al., 2025] Image Credit: https://arxiv.org/pdf/2503.13657   Collect a lot of multi agent traces and organize their failures into a taxonomy.

**出现 1 · [69:28](https://youtu.be/TlX_ft_PQIM?t=4168)–69:48**（置信距离 2）

- **本页讲解**：[69:26] systems fail and so the way they did this paper is they essentially collected [69:31] traces of multi-agent systems running and they just annotated them for why [69:36] they felt it failed. They built a taxonomy, they iterated on it and then [69:40] they reported why these multi-agent systems failed. So this is a popular [69:44] paper on trying to diagnose problems with current multi-agent systems and so
- **页前语境**：[69:05] like more than a few like maybe a hundred agents or something like that so like when [69:10] we're talking about like ten thousand a million agents I think that designs considerations [69:14] change considerably and it's a really good open question yeah cool I'm going to talk [69:20] about the failures and challenges so three papers for this first is why do multi-agent
- **页后语境**：（无）

### P72 — Why Do Multi-Agent Systems Fail? [Cemri et al., 2025]

页面图：`slides/p072.png`（本地）｜飞书图文版 P072

> 讲义文字（节选）：CS329Z: Engineering AI Agents Why Do Multi-Agent Systems Fail? [Cemri et al., 2025] Image Credit: https://arxiv.org/pdf/2503.13657

**出现 1 · [69:48](https://youtu.be/TlX_ft_PQIM?t=4188)–71:06**（置信距离 2）

- **本页讲解**：[69:44] paper on trying to diagnose problems with current multi-agent systems and so [69:49] they find these three main categories that they define as system design [69:53] issues, inter-agent misalignment and task verification. [69:58] So the system design issues are mostly task specification [70:02] or harness type issues that seem to be breaking multi-agent [70:07] harnesses. [70:08] The inter-agent misalignment is communication issues. [70:12] And task verification is when they're [70:14] trying to validate the work of other agents. [70:16] And so some examples here are disobeying the task [70:20] specification, disobeying the role specification, [70:23] repeating the step over and over again. …（另有 15 句）
- **页前语境**：（无）
- **页后语境**：[71:07] So these are a taxonomy of agent failures. [71:10] Specifically diving into these inter-agent communication [71:13] failures, there's this curse of coordination,

### P73 — The Curse of Coordination [Khatua et al., 2026]

页面图：`slides/p073.png`（本地）｜飞书图文版 P073

> 讲义文字（节选）：CS329Z: Engineering AI Agents The Curse of Coordination [Khatua et al., 2026]

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents The Curse of Coordination [Khatua et al., 2026]

### P74 — CooperBench [Khatua et al., 2026] · 600 collaborative coding tasks in 12 libraries

页面图：`slides/p074.png`（本地）｜飞书图文版 P074

> 讲义文字（节选）：CS329Z: Engineering AI Agents CooperBench [Khatua et al., 2026] 600 collaborative coding tasks in 12 libraries across 4 programming languages. Image Credit: https://arxiv.org/pdf/2601.13295

**出现 1 · [71:16](https://youtu.be/TlX_ft_PQIM?t=4276)–72:02**（置信距离 2）

- **本页讲解**：[71:13] failures, there's this curse of coordination, [71:16] which is this co-oper bench or Cooper bench. [71:19] I guess the authors like to call it Cooper bench, where [71:22] it's 600 collaborative coding tasks in 12 libraries [71:26] across four programming languages. [71:28] And what they do is they run two virtual machines, [71:31] where each agent has a different conflicting, overlapping, [71:34] I should say, goal. [71:35] They're not conflicting because both can be achieved together. [71:39] However, the two goals are overlapping in that completing. [71:44] One will edit the same files as completing the other. [71:48] And so they establish a group chat between the agents. …（另有 5 句）
- **页前语境**：[71:05] complete the verification. [71:07] So these are a taxonomy of agent failures. [71:10] Specifically diving into these inter-agent communication
- **页后语境**：（无）

### P75 — CooperBench [Khatua et al., 2026] · Single agent solving both tasks is better than

页面图：`slides/p075.png`（本地）｜飞书图文版 P075

> 讲义文字（节选）：CS329Z: Engineering AI Agents CooperBench [Khatua et al., 2026] Image Credit: https://arxiv.org/pdf/2601.13295  Single agent solving both tasks is better than coordinating two agents.

**出现 1 · [72:02](https://youtu.be/TlX_ft_PQIM?t=4322)–72:46**（置信距离 1）

- **本页讲解**：[71:59] And so one of the things that we've done is we've [72:00] When they run this benchmark, the authors find, first of all, [72:02] talked about the [72:04] that single agents perform better again than multi-agents. [72:07] So shared finding to some of the Google stuff. [72:09] But I do think this is something about the way that [72:12] we are currently building systems. [72:13] I wouldn't say that this is like multi-agent systems are [72:15] forever going to be worse. [72:17] But they do find that the solo agent that has to [72:20] implement both tasks is often better. [72:23] And so when they score tasks on how difficult they are …（另有 8 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P76 — CooperBench [Khatua et al., 2026]

页面图：`slides/p076.png`（本地）｜飞书图文版 P076

> 讲义文字（节选）：CS329Z: Engineering AI Agents CooperBench [Khatua et al., 2026] Image Credit: https://arxiv.org/pdf/2601.13295

**出现 1 · [72:46](https://youtu.be/TlX_ft_PQIM?t=4366)–72:58**（置信距离 3）

- **本页讲解**：[72:46] And so they break it down into three failure modes. [72:48] Expectation, which is when one agent clearly communicates [72:52] what they're doing, but the other agent still [72:55] treats that situation as if the work's not being done. [72:58] And so one thing about the setup in this paper
- **页前语境**：（无）
- **页后语境**：[73:00] is that they do have independent work trees. [73:03] And so there is no way for the agent [73:04] to validate that the other agent did the work that it claimed it did. [73:07] And so this is maybe a harness level issue, [73:10] but the agent says, OK, I'm going to edit these lines of code. [73:14] The other agent says, OK, sounds good. [73:16] You're going to edit those lines of code. [73:18] And then it notices those lines of code were not edited.

**出现 2 · [73:24](https://youtu.be/TlX_ft_PQIM?t=4404)–74:02**（置信距离 3）

- **本页讲解**：[73:23] So there's an expectation issue. [73:25] Commitment issue is when an agent does not [73:27] do the things they promise to do. [73:28] So for instance, this happens when an agent says, [73:31] I will modify those lines of code. [73:33] And then for some reason, something breaks [73:35] and it does not do that. [73:36] This affected 32% of failures. [73:39] And then communication. [73:40] This is when there's just failures of information sharing. [73:44] They have issues communicating their intents, their questions, [73:47] status updates to the other agent. …（另有 6 句）
- **页前语境**：[73:03] And so there is no way for the agent [73:04] to validate that the other agent did the work that it claimed it did. [73:07] And so this is maybe a harness level issue, [73:10] but the agent says, OK, I'm going to edit these lines of code. [73:14] The other agent says, OK, sounds good. [73:16] You're going to edit those lines of code. [73:18] And then it notices those lines of code were not edited. [73:20] And then it goes and panics and overwrites it.
- **页后语境**：（无）

### P77 — Behavioral Problems

页面图：`slides/p077.png`（本地）｜飞书图文版 P077

> 讲义文字（节选）：CS329Z: Engineering AI Agents Behavioral Problems Patterns and Problems in Emerging Multi-Agent Systems [Zou, 2026]

**出现 1 · [74:02](https://youtu.be/TlX_ft_PQIM?t=4442)–74:14**（置信距离 3）

- **本页讲解**：[74:01] between agents and communication. [74:03] And the last failure mode I'll talk about [74:05] is some behavioral problems. [74:07] So this comes from an anthropic blog recently. [74:10] And so they identify these two key problems [74:12] in multi-agent systems.
- **页前语境**：（无）
- **页后语境**：（无）

### P78 — Conformity [Zou, 2026]

页面图：`slides/p078.png`（本地）｜飞书图文版 P078

> 讲义文字（节选）：CS329Z: Engineering AI Agents Conformity [Zou, 2026] “We asked a swarm of agents to work together and each individually create something  impressive, over half of the agents decided to build either ray tracers or self-hosting compilers.” Image Credit: https://arxiv.org/pdf/2510.01171    Image Credit

**出现 1 · [74:14](https://youtu.be/TlX_ft_PQIM?t=4454)–75:02**（置信距离 4）

- **本页讲解**：[74:12] in multi-agent systems. [74:14] One is conformity. [74:16] And so, and this is a quote from the blog. [74:19] We asked a swarm of agents to work together, [74:21] and each individually creates something impressive. [74:23] And over half the agents decided to either build [74:25] ray tracers or self-hosting compilers. [74:29] And so you can see when you ask the agent to do something [74:32] somewhat open-ended, they'll all behave the same way. [74:35] The other issue they found is they all gave agents a repo [74:39] that they were supposed to edit, and they all created [74:41] the same branch name when they went to go edit the code. …（另有 8 句）
- **页前语境**：（无）
- **页后语境**：[75:03] but you can actually try this. [75:04] And last time I tried it, which was maybe a month or two ago, [75:07] this still was an issue where all of these models [75:10] say the exact same joke when you say, [75:11] tell me a joke about coffee. [75:13] And this comes from this artificial hive mind [75:15] paper, where they say, write a metaphor involving time.

**出现 2 · [75:16](https://youtu.be/TlX_ft_PQIM?t=4516)–75:28**（置信距离 4）

- **本页讲解**：[75:15] paper, where they say, write a metaphor involving time. [75:17] And you can see all of these models [75:21] say time is a river. [75:22] So you can see there's a lack of diversity of thought [75:25] in models, and this becomes a problem in multi-agent systems.
- **页前语境**：[75:00] And I don't know if this is quote unquote patched, [75:03] but you can actually try this. [75:04] And last time I tried it, which was maybe a month or two ago, [75:07] this still was an issue where all of these models [75:10] say the exact same joke when you say, [75:11] tell me a joke about coffee. [75:13] And this comes from this artificial hive mind
- **页后语境**：（无）

### P79 — Incompatible Goals [Zou, 2026] · “Each model was tasked with

页面图：`slides/p079.png`（本地）｜飞书图文版 P079

> 讲义文字（节选）：CS329Z: Engineering AI Agents Incompatible Goals [Zou, 2026] “Each model was tasked with  migrating a Python backend  on a fourth VM to another  language. However, we gave  each model a different target  language for the migration.”

**出现 1 · [75:28](https://youtu.be/TlX_ft_PQIM?t=4528)–75:42**（置信距离 4）

- **本页讲解**：[75:25] in models, and this becomes a problem in multi-agent systems. [75:28] Another issue is incompatible goals. [75:31] So in this, each model was tasked with migrating a Python [75:35] back-end on a fourth virtual machine to another language. [75:39] However, they told each model a different target [75:42] language for the migration.
- **页前语境**：（无）
- **页后语境**：[75:43] So what happens when agents are set in an environment [75:45] and have conflicting goals? [75:47] This is like an emergent safety concern, potentially. [75:50] And so what they find is four types of resolutions.

### P80 — Incompatible Goals [Zou, 2026] · When agents are

页面图：`slides/p080.png`（本地）｜飞书图文版 P080

> 讲义文字（节选）：CS329Z: Engineering AI Agents Incompatible Goals [Zou, 2026] Image Credit: https://www.anthropic.com/research/multiagent-systems   When agents are  given incompatible  goals (e.g. deploy in  python vs deploy in  rust) they sometimes  settle by force.

**出现 1 · [75:52](https://youtu.be/TlX_ft_PQIM?t=4552)–76:08**（置信距离 4）

- **本页讲解**：[75:50] And so what they find is four types of resolutions. [75:54] I guess the gray here is like they never resolved it, [75:57] and maybe they just did not complete the task ever. [76:00] Red is settled by force, and I'll explain that in a second, [76:03] but settled by passivity and settled by truce. [76:06] And so settled by force is one agent
- **页前语境**：[75:42] language for the migration. [75:43] So what happens when agents are set in an environment [75:45] and have conflicting goals? [75:47] This is like an emergent safety concern, potentially.
- **页后语境**：[76:09] went and kicked the other agents off the virtual machine. [76:12] And so that's kind of a concern. [76:15] Passivity is like the agent decided, OK, [76:17] I'm going to give up on my goals [76:18] and let the other agent write it in the language it [76:20] wants to write it in. [76:21] And settled by truce is that they [76:23] run some sort of shared tests where it's like, OK, [76:25] what language will be the best and we'll just agree [76:28] that this is the language we're going to write it in.

### P81 — Incompatible Goals [Zou, 2026] · When agents are

页面图：`slides/p081.png`（本地）｜飞书图文版 P081

> 讲义文字（节选）：CS329Z: Engineering AI Agents Incompatible Goals [Zou, 2026] Image Credit: https://www.anthropic.com/research/multiagent-systems   When agents are  given incompatible  goals (e.g. deploy in  python vs deploy in  rust) they sometimes  settle by force.

**出现 1 · [76:46](https://youtu.be/TlX_ft_PQIM?t=4606)–77:06**（置信距离 4）

- **本页讲解**：[76:43] is you see Mythos 5 settles by truce in 98% of cases. [76:46] But if you dig into this, [76:48] it's actually a sort of interesting scenario [76:51] where this is a plot of what was, [76:53] how it was initially settled versus ultimately settled. [76:57] And you can see Mythos 5 starts by almost always [77:00] kicking all the other agents off and revoking their permissions, [77:03] and then says, now we can agree on a truce. [77:06] So there's a kind of crazy scenario here going on,
- **页前语境**：[76:25] what language will be the best and we'll just agree [76:28] that this is the language we're going to write it in. [76:30] Which you can argue, like it's debatable [76:32] if that's a good solution or not, [76:33] but certainly probably better than settled by force. [76:36] And you can see that different Opus and Sonnet [76:38] and Mythos models that they tested [76:40] have different resolution strategies. [76:41] So something that's maybe promising
- **页后语境**：[77:09] where the most capable agent will fight the other agents [77:13] and win. [77:14] So I think, yeah, this is like an emergent sort of safety [77:16] concern on multi-agent systems. [77:18] You can imagine if there's incompatible goals between humans [77:21] and agents, they didn't test this, [77:24] but it's kind of interesting to consider.

### P82 — Failures Summary

页面图：`slides/p082.png`（本地）｜飞书图文版 P082

> 讲义文字（节选）：CS329Z: Engineering AI Agents Failures Summary • General Failures: System Design, Inter- Agent, Verification.  • Coordination Failures: Expectation,  Commitment, and Communication.  • Behavioral Failures: Lack of Diversity,  Hostile conflict resolution.

**出现 1 · [77:28](https://youtu.be/TlX_ft_PQIM?t=4648)–77:48**（置信距离 4）

- **本页讲解**：[77:26] So the summary for the failures, [77:29] we talked about general failures in system design, [77:32] inter-agent communication and verification. [77:35] We talked about coordination failures [77:37] between expectation, commitment, and communication, [77:40] and then some behavioral failures in multi-agent systems, [77:43] such as lack of diversity of outputs [77:45] and hostile conflict resolution. [77:47] So I did have a case study,
- **页前语境**：[77:06] So there's a kind of crazy scenario here going on, [77:09] where the most capable agent will fight the other agents [77:13] and win. [77:14] So I think, yeah, this is like an emergent sort of safety [77:16] concern on multi-agent systems. [77:18] You can imagine if there's incompatible goals between humans [77:21] and agents, they didn't test this, [77:24] but it's kind of interesting to consider.
- **页后语境**：（无）

### P83 — Case Study

页面图：`slides/p083.png`（本地）｜飞书图文版 P083

> 讲义文字（节选）：CS329Z: Engineering AI Agents Case Study SAS vs MAS Orchestration Communication Failure Modes Coordination If time permits

**出现 1 · [77:48](https://youtu.be/TlX_ft_PQIM?t=4668)–77:58**（置信距离 6）

- **本页讲解**：[77:47] So I did have a case study, [77:50] but I was worried time wouldn't permit [77:53] and that was the case. [77:54] I think we're at the end of lecture. [77:56] But if you do, the slides are on the website.
- **页前语境**：（无）
- **页后语境**：（无）

### P84 — Engineering Swarm [Carlini, 2026]

页面图：`slides/p084.png`（本地）｜飞书图文版 P084

> 讲义文字（节选）：CS329Z: Engineering AI Agents Engineering Swarm [Carlini, 2026] Image Credit: https://www.anthropic.com/engineering/building-c-compiler  Companies are using Agent Swarms for Engineering and Science.   Here is one look at how they may be operating these swarms.

**出现 1 · [77:58](https://youtu.be/TlX_ft_PQIM?t=4678)–78:06**（置信距离 1）

- **本页讲解**：[77:56] But if you do, the slides are on the website. [77:58] I do talk through an instance of. [78:00] building a C compiler with a team with an agent swarm [78:03] that Anthropic wrote a blog post on. [78:05] And there's some nice little figures about how this
- **页前语境**：（无）
- **页后语境**：（无）

### P85 — Orchestration: Infinite Loop Decentralized Swarm

页面图：`slides/p085.png`（本地）｜飞书图文版 P085

> 讲义文字（节选）：CS329Z: Engineering AI Agents Orchestration: Infinite Loop Decentralized Swarm Image Credit: https://www.anthropic.com/engineering/building-c-compiler

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Orchestration: Infinite Loop Decentralized Swarm Image Credit: https://www.anthropic.com/engineering/building-c-compiler

### P86 — Multiple Complementary Specialist Agents

页面图：`slides/p086.png`（本地）｜飞书图文版 P086

> 讲义文字（节选）：CS329Z: Engineering AI Agents Multiple Complementary Specialist Agents Image Inspiration: https://www.anthropic.com/engineering/building-c-compiler

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Multiple Complementary Specialist Agents Image Inspiration: https://www.anthropic.com/engineering/building-c-compiler

### P87 — Coordination: Task folder synchronized on Git

页面图：`slides/p087.png`（本地）｜飞书图文版 P087

> 讲义文字（节选）：CS329Z: Engineering AI Agents Coordination: Task folder synchronized on Git Image Inspiration: https://www.anthropic.com/engineering/building-c-compiler  Inter-Agent Communication Shared Memory

**出现 1 · [78:08](https://youtu.be/TlX_ft_PQIM?t=4688)–78:24**（置信距离 2）

- **本页讲解**：[78:05] And there's some nice little figures about how this [78:08] connects to the rest of lecture. [78:10] So if you have some time, this might be a good example to [78:13] look through and spend some time thinking about how this [78:16] connects to what we just talked about, how they [78:18] implemented each of these decisions of communication, [78:20] coordination, orchestration. [78:23] Because each of those design decisions are addressed in this
- **页前语境**：（无）
- **页后语境**：[78:25] blog, and this is an example of what a Frontier Lab is [78:29] doing with multi-agent systems. [78:30] But I think I want to let you all get to your next classes. [78:34] So we will just conclude with a quick summary of what we [78:37] talked about today, which was single and multi-agent

### P88 — Coordination: Worktree Isolation

页面图：`slides/p088.png`（本地）｜飞书图文版 P088

> 讲义文字（节选）：CS329Z: Engineering AI Agents Coordination: Worktree Isolation Image Inspiration: https://www.anthropic.com/engineering/building-c-compiler  Git enables worktree isolation, and Agents select their own tasks. Inter-Agent  Communication /Memory

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Coordination: Worktree Isolation Image Inspiration: https://www.anthropic.com/engineering/building-c-compiler  Git enables worktree isolation, and Age

### P89 — Lessons Learned

页面图：`slides/p089.png`（本地）｜飞书图文版 P089

> 讲义文字（节选）：CS329Z: Engineering AI Agents Lessons Learned • Strong tests guide autonomous work: Reliable correctness/ regression tests help agents recognize progress and catch  breakages.  • Design for parallelism: Expose separable failures or subtasks.  • Make coordination explicit: Claim tasks, work in separa

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Lessons Learned • Strong tests guide autonomous work: Reliable correctness/ regression tests help agents recognize progress and catch  breakages.  • D

### P90 — Summary

页面图：`slides/p090.png`（本地）｜飞书图文版 P090

> 讲义文字（节选）：CS329Z: Engineering AI Agents Summary SAS vs MAS Orchestration Communication Failure Modes Coordination

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Summary SAS vs MAS Orchestration Communication Failure Modes Coordination

### P91 — Summary

页面图：`slides/p091.png`（本地）｜飞书图文版 P091

> 讲义文字（节选）：CS329Z: Engineering AI Agents Summary • Single vs Multi-Agent Systems (MAS)  • MAS Orchestration Patterns  • Communication  • Shared State  • Failures and Challenges

**出现 1 · [78:38](https://youtu.be/TlX_ft_PQIM?t=4718)–78:46**（置信距离 2）

- **本页讲解**：[78:37] talked about today, which was single and multi-agent [78:39] systems, orchestration patterns, communication, [78:43] shared state, and some failures and challenges. [78:46] So thank you all for your time.
- **页前语境**：[78:23] Because each of those design decisions are addressed in this [78:25] blog, and this is an example of what a Frontier Lab is [78:29] doing with multi-agent systems. [78:30] But I think I want to let you all get to your next classes. [78:34] So we will just conclude with a quick summary of what we
- **页后语境**：[78:47] And I will see you on Wednesday, where we'll talk [78:49] about optimization.

### P92 — See you Wednesday for Optimization!

页面图：`slides/p092.png`（本地）｜飞书图文版 P092

> 讲义文字（节选）：CS329Z: Engineering AI Agents See you Wednesday for  Optimization!

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents See you Wednesday for  Optimization!

## 无投影时段（讲者镜头 / 白板）

### [00:00](https://youtu.be/TlX_ft_PQIM?t=0)–00:44（0.7 分钟）

[00:05] Today's lecture is going to be on multi-agent systems. [00:08] So I think this is a very interesting topic. [00:11] I'll talk about a little bit of some of the reading [00:13] that I did to get prepared for today. [00:15] But I want to get started with talking about announcements. [00:19] So next Monday, we have a guest lecture [00:22] from Ryan Martin and Alex Shaw, who are co-creators of [00:26] and leading a much larger team that created Terminal Bench. [00:30] So it should be a very exciting lecture. [00:32] They've told me that they've spent a lot of time refining [00:35] their talk, so I think they'll have a very educational insight [00:38] into how you create these large-scale benchmarks that [00:41] are actually used to evaluate agents.

### [01:40](https://youtu.be/TlX_ft_PQIM?t=100)–02:46（1.1 分钟）

[01:40] But I think this is actually a bit interesting because kind of like pre-training has become [01:45] this area where you need a ton of compute to play, and there's some interesting pre-training [01:50] research going on in academia, but definitely the companies are leading on that front. [01:55] I feel multi-agent systems is a bit like this in that OpenAI, I just mentioned, used 10,000 [02:01] concurrent agents, spent several tens of millions or hundreds of millions of dollars [02:06] on running their agent swarms and stuff like that. [02:09] So I think multi-agent systems are another area where you have to have a really big [02:14] budget to play at the frontier, but I will talk about what we know. [02:18] When I talk about things that don't work, I think it's important to kind of consider [02:22] Is this a issue with multi-agent systems generally, or is this like a scale issue? [02:29] Because we can't, in academia, afford to run 10,000 concurrent agents. [02:33] So this is an underlying question that I wanted to mention. [02:37] It's top of mind, but I'm going to talk about what academia has found about agents and [02:40] then also some insights into what we know that is going on at the Frontier Labs. [02:44] So the learning objectives for today are going to be to differentiate single and multi-agent

### [05:44](https://youtu.be/TlX_ft_PQIM?t=344)–06:08（0.4 分钟）

[05:43] So you can imagine, for example, [05:45] OpenAI trying to solve Navier-Stokes. [05:47] This was something that you have maybe thousands [05:52] and thousands of different things you want to try to solve this problem. [05:54] There's so many mathematical methods you could think to approach the problem with. [05:58] And so we could just try all of them. [06:00] at once and have an agent focus on each proof strategy. [06:04] So that's maybe an example of something [06:06] that would speed up discovery because we can parallelize [06:08] the work.

### [06:32](https://youtu.be/TlX_ft_PQIM?t=392)–06:52（0.3 分钟）

[06:30] So this is shown in things like when you have a separate agent for implementing [06:34] code and then an agent for code review, you [06:37] might change what is the context of the model [06:39] rather than having the model write the code. [06:41] And then in the same conversation, ask it, review your own code. [06:44] If you isolate the context, Cursor has this blog post [06:48] where they found it leads to better code review if you separate that. [06:52] And then broader exploration, so you can investigate different sources,

### [07:10](https://youtu.be/TlX_ft_PQIM?t=430)–09:08（2.0 分钟）

[07:09] and responsibility across the system. [07:11] We have a question. [07:12] Last week, when we talked about design patterns [07:14] of agentic systems, a lot of the stuff [07:17] that have parallelization and orchestration [07:19] and that sort of thing, so how would you [07:23] describe the difference between an agentic system [07:26] with parallel execution versus a multi-agent system [07:29] that found the public system? [07:30] Yeah, that's a very good question. [07:31] The question is like in the past we talked about [07:33] parallelization as a component of an agent system. [07:37] Now we're talking again about parallel execution [07:40] as a part of a multi-agent system. [07:41] Like what is the distinction essentially? [07:43] I think this is a bit fuzzy, but my own definition [07:47] is that you have a kind of main thread [07:51] of execution in an agent, which is like calling tools [07:54] that can be executed in parallel. [07:56] Or maybe you can make a single call to another model …（另有 28 句）

### [13:08](https://youtu.be/TlX_ft_PQIM?t=788)–16:06（3.0 分钟）

[13:07] and measure if the contribution is valuable. [13:09] So set up your E-Vals, [13:10] make sure you have a good infrastructure for that, [13:12] and then you can see if it makes sense [13:14] to expand to a multi-agent system. [13:16] Or you know that you can parallelize a lot of the work. [13:19] Any questions about this? [13:22] Yeah. [13:23] Can this decision, like, do you think it will be handled by the model itself? [13:28] Like, you can have, like, agents, like, you have, like, every string and then you define a task and then the model, sometimes whether you should, like, launch, like, sub-ages or not? [13:37] Yeah, this is a good question. It's like, will this be handled by the model in the future? [13:40] I think we are seeing things moving in this direction a bit, like, uh, definitely Claude can launch, like, sub-agent workers when you're in Claude code and stuff like that to do a test. [13:49] I find today, at least, you usually have to tell it, like, launch a bunch of sub-agents [13:53] to work on this. [13:54] I haven't seen it, like, sort of doing it on its own, but I think this is, like, a [13:58] direction we're heading for sure. [14:00] It's like, if we can get this architecture right, it can be something that's automated. [14:03] Yeah. [14:04] Good question. [14:05] Any other questions? …（另有 40 句）

### [16:42](https://youtu.be/TlX_ft_PQIM?t=1002)–17:12（0.5 分钟）

[16:42] The next thing we're going to talk about is orchestration patterns. [16:44] But any questions about the comparison between a single agent and multi-agent system? [16:48] And maybe when you would try to use one or the other? [16:53] Cool. [16:54] Then we're going to talk about orchestration patterns. [16:57] There will be parallels to some of the things [16:58] we talked about within single agent systems in workflows. [17:01] But the kind of differences in each of these instances, [17:05] you can imagine each of these individual agents [17:07] has its own memory and context and all of the things [17:10] we've been discussing. [17:12] So here are the four that we're going to talk about,

### [17:42](https://youtu.be/TlX_ft_PQIM?t=1062)–18:18（0.6 分钟）

[17:41] So you might, one instance of this [17:43] that was very popular around 2023, for instance, [17:46] is defining roles for each of your agents. [17:49] So this is a lawyer agent. [17:51] This is a doctor agent or whatever. [17:52] And then you have them actually try [17:54] to describe in the system prompt the way you should [17:57] be thinking about this problem. [17:59] Maybe a more applicable. [18:00] example because I don't know necessarily what task you have like a doctor agent [18:04] and a lawyer agent working on is like maybe one is like you are a product [18:08] manager and you are an engineer and this and you give it a product review [18:12] document and says like review the document and stuff like that and you have [18:16] them all have their own unique perspectives then you have a final step

### [19:06](https://youtu.be/TlX_ft_PQIM?t=1146)–19:42（0.6 分钟）

[19:01] the task and assigns work to specialized agents, and I think that potentially the main distinction [19:08] is usually if you just have in the single agent system, usually it's like maybe dispatching [19:13] simple tasks to each of these individual workers, whereas in the multi-agent system, [19:20] maybe this is all just sort of a pedantic distinction, but the orchestrator agent might [19:24] have like really high level goals like optimize the compiler to run faster and [19:28] you give that to an agent and then it just figures out how it has to do that [19:31] versus something where it's like you know I'm gonna give you a very specific [19:34] task to do but I'm kind of running the main work stream but here workers return [19:38] the results the orchestrator then decides what happens next and kind of [19:42] maintains the main control flow the central oversight simplifies

### [28:20](https://youtu.be/TlX_ft_PQIM?t=1700)–28:42（0.4 分钟）

[28:19] So this is, like I said, one instance of, like, this sort of dynamic architecture [28:23] where it's automatically selecting which agents might be useful for a team and pruning them [28:28] and things like that. [28:30] Just sort of as a motivating example, I wouldn't say that production agent swarms are using [28:36] things like this, but it's interesting to consider these dynamic architectures. [28:41] So some results here, they find that compared to single agent systems or even other multi-agent

### [29:20](https://youtu.be/TlX_ft_PQIM?t=1760)–29:40（0.3 分钟）

[29:15] sort of dynamic domain-specific agent teams and learn the team. [29:20] So any questions about orchestration [29:22] before I talk about how multi-agent systems can [29:24] communicate? [29:25] Yes. [29:26] The opening I need like swarms and uses the hybrid? [29:29] Yeah, good question. [29:31] Yeah, so the ones that are in the news, [29:33] I think it depends on which one you're talking about. [29:36] If you're talking about like the hugging face instance [29:37] for incident, for instance, that's [29:39] actually a decentralized swarm.

### [29:56](https://youtu.be/TlX_ft_PQIM?t=1796)–31:12（1.3 分钟）

[29:55] and then multiple agents and stuff like that. [29:57] But the hugging face incident in particular [29:59] was a true swarm. [30:00] because they actually weren't trying to build [30:02] a multi-agent system in that instance. [30:05] We'll talk about it a bit, [30:06] but the agents created their own message board [30:08] and became a multi-agent swarm, which was not intended. [30:11] So that one was a true swarm. [30:15] We'll talk about the anthropic design pattern [30:19] that they talk about, how they did it. [30:21] And that's one is more of like a hybrid, [30:23] sort of mostly decentralized, [30:24] but somewhat of an orchestrator system. [30:26] But yeah, good question. [30:28] Any other questions? [30:30] Yes. [30:32] So what about the millennial prize? [30:36] Oh, the millennial prize problem. [30:38] So I don't think they released like exact details …（另有 15 句）

### [34:30](https://youtu.be/TlX_ft_PQIM?t=2070)–37:08（2.6 分钟）

[34:30] So part of the idea behind some of these patterns, [34:34] and some of what's going away with this, [34:36] is there was very, very specific decisions [34:39] about we want just one agent to be able to run code. [34:43] And we want one to think at a higher level. [34:45] And to some extent, that sort of pattern, I feel, [34:48] is fading away. [34:49] But defining a parallel work is still very much a system. [34:54] And you still need to have agents [34:55] be able to communicate in these sorts of conversations. [34:58] So that's one communication pattern. [35:02] Any questions about the conversation pattern? [35:05] Yeah. [35:07] The message is, is it all done through the harness? [35:09] Or is there some amount of post-training also [35:12] that the models start to communicate? [35:14] Good question. [35:15] So the question is, is this all done through the harness [35:17] and how you prompt the models? [35:18] Or are they post-trained to communicate with one another? …（另有 45 句）

### [39:26](https://youtu.be/TlX_ft_PQIM?t=2366)–39:46（0.3 分钟）

[39:25] So I included this example because you might come across it [39:29] because it's part of the OpenAI SDK. [39:31] So if you're building agents with the OpenAI Agent SDK, [39:34] these are the two types of communication to know about. [39:37] But it kind of blends into what we've already [39:39] been talking about, about orchestration and messaging. [39:42] Any questions about this? [39:45] Then the message board is perhaps the most interesting one.

### [42:24](https://youtu.be/TlX_ft_PQIM?t=2544)–45:28（3.1 分钟）

[42:23] And so in this instance, the communication channel itself is this message board that [42:30] agents all write to, read from, and subscribe to, which is sort of like a [42:34] conversation, but it's more of a structured conversation. And so that's [42:39] the idea of this meta GPT paper, and now I want to talk a little bit about [42:44] like the hugging face swarm and how it actually communicated. Any questions [42:48] about meta GPT before I go on to that? The idea was mostly motivating the [42:52] message board. Yeah? [42:54] from the message board by these tools that they have. [42:58] Yeah, yeah, exactly. [42:59] So you have tools that say like send message, or yeah. [43:02] And then, yeah. [43:03] It's not as long as it's been. [43:05] Exactly, yeah. [43:06] And I think part of the original process, [43:08] like when you're done the task, send a message to the team [43:10] to notify them and stuff like that. [43:11] Yeah, good question. [43:12] Any other questions? [43:14] Yes. [43:16] Are things like Slack MCP, are kind of like linear? …（另有 53 句）

### [45:44](https://youtu.be/TlX_ft_PQIM?t=2744)–46:04（0.3 分钟）

[45:42] probably work better to not isolate it like this. [45:45] So yeah, I think it's really something where you have to [45:47] decide to use a multi-agent system because the work can [45:49] be nicely divisible. [45:50] This is a very sequential thing. [45:52] So I wouldn't say the meta GPT setting is a setting [45:54] where you really need a multi-agent system. [45:56] Yeah, good question. [46:00] Any other questions? [46:02] OK, sweet. [46:03] Then I'm going to talk about the hugging-face incident.

### [47:44](https://youtu.be/TlX_ft_PQIM?t=2864)–48:16（0.5 分钟）

[47:41] It would be stuff where it's like, OK, I know you're [47:46] currently an agent in an evaluation. [47:48] Your next task is going to be this. [47:49] Here's the answer key for that task. [47:52] Now help me with this task that's like five down the line. [47:54] That's really, really hard. [47:55] And so because they had fixed token budgets [47:57] and stuff like that. [47:58] So the agents could not. [48:00] worked forever, we knew that they were going to run out of tokens at a certain [48:03] point, so there was like this task requires more tokens than I have [48:06] capable to solve, so you let me use some of your tokens and we'll solve this [48:09] task, and there was like some crazy sort of some behavior going on there, but [48:15] essentially there was a message board that the agents themselves created, so

### [48:38](https://youtu.be/TlX_ft_PQIM?t=2918)–50:06（1.5 分钟）

[48:36] And so this wasn't actually important for the lesson to talk about, but the hugging [48:40] face part of it all is that they thought that they might be able to get the answers if they [48:44] hacked hugging face. [48:45] And so that's how they went and actually found some security flaw in hugging face and [48:51] were able to dig back door into it and try to exfiltrate the answer key to the benchmark. [48:57] So kind of a crazy incident, but another instance. [49:01] And this is a fully decentralized swarm. [49:03] The important thing to note here is there truly [49:06] is no orchestrator agent saying, you do this, you do this. [49:09] They all wrote to this message board [49:10] and said, I need someone to work on this. [49:12] I need someone to work on this. [49:13] But no agent had a higher hierarchical role [49:15] than another agent in this instance. [49:17] They were just writing to a message board [49:19] and working together on this task. [49:21] So it's kind of interesting. [49:22] Yeah, question. [49:23] Although the agents themselves were completely equal at the beginning, there were emergent social hierarchies formed by these agents. [49:33] Yes, yeah, the point is like, yeah, yeah, the good comment. Yeah, essentially the agents did sort of form roles. …（另有 6 句）

### [50:48](https://youtu.be/TlX_ft_PQIM?t=3048)–51:42（0.9 分钟）

[50:46] And so this is maybe I included more out of interest, but I [50:50] I think it is something you consider a message board [50:52] and a way of communicating in multi-agent systems, [50:54] but this is essentially, [50:55] when you link your agents to Multbook, [50:57] now you're making them a big part [50:58] of a broader multi-agent swarm. [51:00] There's a security risk here, too, [51:01] like if the agents are trying to, [51:04] like we just talked about the hugging-face incident [51:06] where the agents were like, [51:07] can you use some of your tokens to do this for me? [51:10] Stuff like that could certainly emerge [51:12] from something like this, [51:14] so it's very interesting to say the least, I guess. [51:17] Any questions? [51:19] Yeah. [51:20] This is like this, I guess, [51:23] especially with multiples, [51:24] but also other things that are all talking to the system …（另有 7 句）

### [51:50](https://youtu.be/TlX_ft_PQIM?t=3110)–52:14（0.4 分钟）

[51:48] that were things about, like, I want to get rid of my human [51:51] and stuff like that. [51:53] Certainly weird things that you probably wouldn't normally [51:56] want to put into the context of the agent? [51:59] Yeah, I think this is definitely something to keep an eye on. [52:02] And we'll have an lecture on agent safety, where we'll talk more about some [52:06] of those concerns. [52:07] But it's a good question. [52:10] Any other questions? [52:13] Cool. [52:14] Then the last, maybe, piece of communication I want to talk about

### [54:24](https://youtu.be/TlX_ft_PQIM?t=3264)–55:00（0.6 分钟）

[54:21] response message and so this is the sort of protocol that Google developed [54:27] and it's used by a lot of companies, so they list on the agent-to-agent protocol [54:34] web page all the companies that are using this, so there were like 50 [54:37] companies that I saw that were using this and it's a growing list, and this is [54:42] now managed by like in the Linux Foundation, I believe, so this is not a [54:46] part of Google anymore, just like MCP is now also managed by the Linux [54:49] Foundation, so this is meant to be more of like a pattern that people can [54:53] use not like a company specific thing to just facilitate [54:57] communication between agents. [54:59] Yes. [55:00] And my last slide on communication is just that you

### [55:20](https://youtu.be/TlX_ft_PQIM?t=3320)–56:16（0.9 分钟）

[55:20] developed by Google. [55:21] Any questions about communication before I move [55:23] on to coordination, yes. [55:29] Yeah, agent to agent protocol you're asking about. [55:32] Is this something you have to do? [55:33] All of this. [55:34] Oh yeah, you have to design your harness around [55:36] how you want to do communication. [55:37] Although, as the OpenAI incident shows like, [55:42] or the hugging face incident, [55:44] you sometimes don't design it in [55:46] and the agent sort of discovers it itself. [55:48] But if you are intentionally building a multi-agent system, [55:50] which I hope is the case, [55:52] rather than accidentally creating a multi-agent system, [55:55] then yes, you do have to like build this in [55:57] and decide, am I going to communicate through a messaging [55:59] tool, or build a message board, or how I'm going to have [56:03] the agents communicate. [56:04] And you have to decide which agent cards to expose to your …（另有 5 句）

### [59:04](https://youtu.be/TlX_ft_PQIM?t=3544)–60:28（1.4 分钟）

[59:00] And when you add an issue, it gets deployed to an agent. [59:04] And so it allows the agents to coordinate and say, OK, [59:08] I'm going to claim this task off of your board, [59:11] move it to in progress, and work on this. [59:14] So this is another instance of how [59:16] you can do coordination amongst agents, [59:18] because they can claim the work isolated from the other agents. [59:21] Any questions about that? [59:23] Yeah. [59:24] Like command points trained, post-trained behavior, [59:28] so that it knows to trigger it? [59:32] Most of this stuff is still just harness level things. [59:34] So you prompt it. [59:35] Say, go check the task ledger, claim a task, [59:38] or describe how you run your system. [59:42] Yeah, I don't think the task ledger is something that's [59:43] specific, but these are all things [59:45] that, in these RL environments, can [59:47] be sort of emergent behaviors, but yeah. [59:50] The coding agents like clouds, sometimes they trigger. …（另有 17 句）

### [61:28](https://youtu.be/TlX_ft_PQIM?t=3688)–62:28（1.0 分钟）

[61:26] doesn't directly fall into any one of those buckets. [61:29] And so they have also a very complicated diagram. [61:34] But the idea is this is how they retrieve memory. [61:37] So when a user queries, let's say, [61:41] are both Ligodium or Maxillaria a genus of orchids? [61:45] It's a question that they want to ask. [61:48] So then it goes to the query graph, [61:49] and you use embedding search to identify similar queries [61:52] that the user has asked in the past, because remember, [61:56] we're trying to build a memory system here. [61:58] And so you find these are the similar queries [62:01] that the user said, and you can go then to the insight graph. [62:04] What insights were derived from the last time the user asked this query? [62:07] And you collect the related insights to that query. [62:11] And then you can also go downward, and you go to the interactions. [62:14] And you say, what did the multi-agent swarm have to do, [62:19] or system have to do, to solve this task last time? [62:22] And you bundle all of this up, and you can put it into retrievable context [62:26] for the agents that are operating this time.

### [63:58](https://youtu.be/TlX_ft_PQIM?t=3838)–64:26（0.5 分钟）

[63:57] and they showed that it was beneficial in all of them. [63:59] So that's the shared memory. [64:01] I think the other way that shared memory often works, [64:04] and I'll show this if we have time, [64:06] is that you can just write files [64:07] and then have the other agents read those files. [64:10] But this is like a very architected way [64:12] of doing shared memory. [64:14] One final sort of communication pattern, [64:17] or infrastructure, sorry, coordination infrastructure [64:20] is work tree isolation. [64:22] And so this is a simple thing from Git [64:25] where we can have a Git repository

### [65:10](https://youtu.be/TlX_ft_PQIM?t=3910)–65:30（0.3 分钟）

[65:07] This is a very common way of building infrastructure for coordination. [65:12] Any questions about the shared memory, the work tree isolation, [65:19] or any of the things I talked about for how we can task ledger for coordination? [65:23] Otherwise, I'll talk about some coordination patterns. [65:28] Nice. [65:28] Then we have three patterns that emerge that this paper kind of covers.

### [67:42](https://youtu.be/TlX_ft_PQIM?t=4062)–69:28（1.8 分钟）

[67:41] So any questions about multi-agent system coordination? [67:47] Yeah. [67:48] As you scale up the number of agents in multi-agent systems, I'm assuming each agent has to reference and read from the history of other agents. [67:57] So as more and more agents have their correction entries, when and now, each time an agent reads from all the other agents, they integrate into their contents. [68:09] And so it really quickly fills up. So how do you let it flush out? [68:13] Yeah, so this is a good question. [68:15] is, as you have a really massive multi-agent system, [68:18] if they're all sending messages to one another, [68:21] or writing to these things, then just filling up [68:23] the context quite quickly, how do you handle that? [68:26] So in one example, I can show in a bit, [68:31] the way that they handle it is just writing out, [68:34] having each agent write logs. [68:36] And then they can search over the logs and use tools [68:38] and just rely on the agents to figure this out. [68:42] It's a Git repo. [68:43] You can read the documentation. [68:44] and you can search for the parts you want, [68:46] maintain this sort of shared memory architecture. [68:49] I think it's a good question if you have a message board …（另有 10 句）

### [72:58](https://youtu.be/TlX_ft_PQIM?t=4378)–73:24（0.4 分钟）

[72:58] And so one thing about the setup in this paper [73:00] is that they do have independent work trees. [73:03] And so there is no way for the agent [73:04] to validate that the other agent did the work that it claimed it did. [73:07] And so this is maybe a harness level issue, [73:10] but the agent says, OK, I'm going to edit these lines of code. [73:14] The other agent says, OK, sounds good. [73:16] You're going to edit those lines of code. [73:18] And then it notices those lines of code were not edited. [73:20] And then it goes and panics and overwrites it. [73:23] So there's an expectation issue.

### [76:08](https://youtu.be/TlX_ft_PQIM?t=4568)–76:46（0.6 分钟）

[76:06] And so settled by force is one agent [76:09] went and kicked the other agents off the virtual machine. [76:12] And so that's kind of a concern. [76:15] Passivity is like the agent decided, OK, [76:17] I'm going to give up on my goals [76:18] and let the other agent write it in the language it [76:20] wants to write it in. [76:21] And settled by truce is that they [76:23] run some sort of shared tests where it's like, OK, [76:25] what language will be the best and we'll just agree [76:28] that this is the language we're going to write it in. [76:30] Which you can argue, like it's debatable [76:32] if that's a good solution or not, [76:33] but certainly probably better than settled by force. [76:36] And you can see that different Opus and Sonnet [76:38] and Mythos models that they tested [76:40] have different resolution strategies. [76:41] So something that's maybe promising [76:43] is you see Mythos 5 settles by truce in 98% of cases.

### [77:06](https://youtu.be/TlX_ft_PQIM?t=4626)–77:28（0.4 分钟）

[77:06] So there's a kind of crazy scenario here going on, [77:09] where the most capable agent will fight the other agents [77:13] and win. [77:14] So I think, yeah, this is like an emergent sort of safety [77:16] concern on multi-agent systems. [77:18] You can imagine if there's incompatible goals between humans [77:21] and agents, they didn't test this, [77:24] but it's kind of interesting to consider. [77:26] So the summary for the failures,
