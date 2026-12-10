# Agent Memory Architectures · 逐页讲稿对齐（初稿）

> 这是**全页底稿**，不是精讲章：每页一张讲义图、讲义原文，以及该页每次出现时的讲稿。
> 页前/页后只取相邻页面之间的空档，分别截断到 20s / 20s；ASR 原样保留，术语与数字需人工复核。
> 后续批注直接写在每页的“本页讲解”之后，不删原始对齐记录。

## 统计

| 指标 | 值 |
| --- | --- |
| 讲义页数 | 103 |
| 命中页 / 未命中页 | 81 / 22 |
| 页面出现次数 | 105 |
| 剔除的低质量命中 | 14 |
| 无投影时段 | 23 段 / 25.8 分钟 |

## 页面索引

| 页 | 标题 | 命中 | 首次出现 |
| --- | --- | --- | --- |
| P01 | Agent Memory Architectures | 0 | — |
| P02 | Announcements | 0 | — |
| P03 | … | 1 | [00:16](https://youtu.be/qh5tP6PBZ6U?t=16) |
| P04 | “Check this inbox too and suggest what you would | 1 | [01:02](https://youtu.be/qh5tP6PBZ6U?t=62) |
| P05 | Memory is essential for long- | 1 | [01:22](https://youtu.be/qh5tP6PBZ6U?t=82) |
| P06 | Learning Objectives | 1 | [01:34](https://youtu.be/qh5tP6PBZ6U?t=94) |
| P07 | Lecture Overview | 1 | [01:50](https://youtu.be/qh5tP6PBZ6U?t=110) |
| P08 | Motivating Agent Memory | 2 | [02:42](https://youtu.be/qh5tP6PBZ6U?t=162) |
| P09 | Problems without memory | 3 | [02:50](https://youtu.be/qh5tP6PBZ6U?t=170) |
| P10 | Benefits of Agent Memory | 1 | [04:20](https://youtu.be/qh5tP6PBZ6U?t=260) |
| P11 | Personalization: Example [Jiang et al., 2025] | 1 | [04:48](https://youtu.be/qh5tP6PBZ6U?t=288) |
| P12 | Learning from experience: Example [Wang et al., 2024] | 1 | [05:22](https://youtu.be/qh5tP6PBZ6U?t=322) |
| P13 | Statefulness: Example [Du et al., 2025] | 1 | [05:56](https://youtu.be/qh5tP6PBZ6U?t=356) |
| P14 | Types of Agent Memory | 1 | [06:48](https://youtu.be/qh5tP6PBZ6U?t=408) |
| P15 | Cognitive Architectures for Language Agents (CoALA) | 1 | [06:54](https://youtu.be/qh5tP6PBZ6U?t=414) |
| P16 | CoALA [Sumers et al., 2024] | 2 | [07:06](https://youtu.be/qh5tP6PBZ6U?t=426) |
| P17 | Working Memory | 2 | [08:00](https://youtu.be/qh5tP6PBZ6U?t=480) |
| P18 | Episodic Memory | 2 | [08:34](https://youtu.be/qh5tP6PBZ6U?t=514) |
| P19 | Semantic Memory | 1 | [09:46](https://youtu.be/qh5tP6PBZ6U?t=586) |
| P20 | notebooks-01-skills-introduction | 1 | [10:42](https://youtu.be/qh5tP6PBZ6U?t=642) |
| P21 | Parametric vs Context Memory | 1 | [17:02](https://youtu.be/qh5tP6PBZ6U?t=1022) |
| P22 | Recap · Lecture 1 | 1 | [20:48](https://youtu.be/qh5tP6PBZ6U?t=1248) |
| P23 | Agent Memory Architectures | 0 | — |
| P24 | Key Questions: What, When, and How? | 2 | [21:20](https://youtu.be/qh5tP6PBZ6U?t=1280) |
| P25 | How: Three Systems for Memory | 1 | [22:46](https://youtu.be/qh5tP6PBZ6U?t=1366) |
| P26 | Memory Systems: Filesystem | 1 | [23:12](https://youtu.be/qh5tP6PBZ6U?t=1392) |
| P27 | Memory System: Database | 1 | [24:22](https://youtu.be/qh5tP6PBZ6U?t=1462) |
| P28 | Memory System: Knowledge Graph [Rasmussen et al., 2025] | 2 | [25:08](https://youtu.be/qh5tP6PBZ6U?t=1508) |
| P29 | Pattern Overview | 1 | [31:26](https://youtu.be/qh5tP6PBZ6U?t=1886) |
| P30 | Pattern 1: Learning Procedures | 1 | [31:42](https://youtu.be/qh5tP6PBZ6U?t=1902) |
| P31 | Voyager [Wang et al., 2023] | 1 | [31:48](https://youtu.be/qh5tP6PBZ6U?t=1908) |
| P32 | Voyager Skill Library | 2 | [33:34](https://youtu.be/qh5tP6PBZ6U?t=2014) |
| P33 | Voyager Skill Library · The Skill Library enables Voyager to craft dia | 1 | [35:54](https://youtu.be/qh5tP6PBZ6U?t=2154) |
| P34 | Voyager Skill Library | 1 | [36:20](https://youtu.be/qh5tP6PBZ6U?t=2180) |
| P35 | Agent Workflow Memory (AWM) [Wang et al., 2024] | 1 | [37:34](https://youtu.be/qh5tP6PBZ6U?t=2254) |
| P36 | AWM Inducing the “Workflows” | 1 | [38:16](https://youtu.be/qh5tP6PBZ6U?t=2296) |
| P37 | AWM “Workflows” | 1 | [38:40](https://youtu.be/qh5tP6PBZ6U?t=2320) |
| P38 | AWM Results | 3 | [39:14](https://youtu.be/qh5tP6PBZ6U?t=2354) |
| P39 | Skill Files | 2 | [41:32](https://youtu.be/qh5tP6PBZ6U?t=2492) |
| P40 | Skill Files | 2 | [41:56](https://youtu.be/qh5tP6PBZ6U?t=2516) |
| P41 | Limitation | 2 | [43:14](https://youtu.be/qh5tP6PBZ6U?t=2594) |
| P42 | Pattern 2: Tiered Memory | 1 | [44:06](https://youtu.be/qh5tP6PBZ6U?t=2646) |
| P43 | MemGPT [Packer et al., 2024] | 0 | — |
| P44 | MemGPT [Packer et al., 2024] | 5 | [44:20](https://youtu.be/qh5tP6PBZ6U?t=2660) |
| P45 | Memory Functions: Write/Replace | 1 | [45:52](https://youtu.be/qh5tP6PBZ6U?t=2752) |
| P46 | Memory Functions: Search | 1 | [47:12](https://youtu.be/qh5tP6PBZ6U?t=2832) |
| P47 | MemGPT Results | 1 | [50:12](https://youtu.be/qh5tP6PBZ6U?t=3012) |
| P48 | MemoryOS [Kang et al., 2025] | 2 | [51:12](https://youtu.be/qh5tP6PBZ6U?t=3072) |
| P49 | MemoryOS [Kang et al., 2025] | 3 | [51:24](https://youtu.be/qh5tP6PBZ6U?t=3084) |
| P50 | Pattern 3: Reflective Memory | 1 | [54:28](https://youtu.be/qh5tP6PBZ6U?t=3268) |
| P51 | Refresher: Reflexion [Shinn et al., 2023] | 1 | [54:34](https://youtu.be/qh5tP6PBZ6U?t=3274) |
| P52 | Refresher: Importance of Reflecting | 1 | [54:54](https://youtu.be/qh5tP6PBZ6U?t=3294) |
| P53 | Generative Agents [Park et al., 2023] | 1 | [55:22](https://youtu.be/qh5tP6PBZ6U?t=3322) |
| P54 | Generative Agents [Park et al., 2023] | 1 | [55:56](https://youtu.be/qh5tP6PBZ6U?t=3356) |
| P55 | Generative Agents [Park et al., 2023] | 1 | [56:32](https://youtu.be/qh5tP6PBZ6U?t=3392) |
| P56 | Generative Agents [Park et al., 2023] | 1 | [57:34](https://youtu.be/qh5tP6PBZ6U?t=3454) |
| P57 | Pattern 4: Memory Maintenance | 0 | — |
| P58 | Sleep Time Compute [Lin et al., 2025] | 2 | [58:40](https://youtu.be/qh5tP6PBZ6U?t=3520) |
| P59 | Sleep Time Compute [Lin et al., 2025] | 1 | [60:34](https://youtu.be/qh5tP6PBZ6U?t=3634) |
| P60 | Sleep Time Compute [Lin et al., 2025] | 3 | [61:40](https://youtu.be/qh5tP6PBZ6U?t=3700) |
| P61 | A-Mem: Agentic Memory for LLM Agents [Xu et al., 2025] | 0 | — |
| P62 | A-Mem: Agentic Memory for LLM Agents [Xu et al., 2025] | 1 | [65:34](https://youtu.be/qh5tP6PBZ6U?t=3934) |
| P63 | Mem0 [Chhikara et al., 2025] | 1 | [66:02](https://youtu.be/qh5tP6PBZ6U?t=3962) |
| P64 | Mem0 [Chhikara et al., 2025] | 1 | [66:22](https://youtu.be/qh5tP6PBZ6U?t=3982) |
| P65 | Recap | 0 | — |
| P66 | Recap | 1 | [66:48](https://youtu.be/qh5tP6PBZ6U?t=4008) |
| P67 | Evaluating Agent Memory | 0 | — |
| P68 | Desiderata | 1 | [67:12](https://youtu.be/qh5tP6PBZ6U?t=4032) |
| P69 | Overview | 1 | [67:36](https://youtu.be/qh5tP6PBZ6U?t=4056) |
| P70 | LoCoMo [Maharana et al., 2024] | 1 | [67:44](https://youtu.be/qh5tP6PBZ6U?t=4064) |
| P71 | LoCoMo [Maharana et al., 2024] | 1 | [67:52](https://youtu.be/qh5tP6PBZ6U?t=4072) |
| P72 | Constructing LoCoMo | 1 | [68:24](https://youtu.be/qh5tP6PBZ6U?t=4104) |
| P73 | LoCoMo RAG Results | 1 | [68:44](https://youtu.be/qh5tP6PBZ6U?t=4124) |
| P74 | LoCoMo Properties | 1 | [69:26](https://youtu.be/qh5tP6PBZ6U?t=4166) |
| P75 | PersonaMem [Jiang et al., 2025] | 0 | — |
| P76 | PersonaMem [Jiang et al., 2025] | 1 | [70:02](https://youtu.be/qh5tP6PBZ6U?t=4202) |
| P77 | PersonaMem [Jiang et al., 2025] | 0 | — |
| P78 | PersonaMem [Jiang et al., 2025] | 1 | [70:30](https://youtu.be/qh5tP6PBZ6U?t=4230) |
| P79 | PersonaMem [Jiang et al., 2025] · Memory/RAG are essential, and Mem0 helps with  | 1 | [71:12](https://youtu.be/qh5tP6PBZ6U?t=4272) |
| P80 | PersonaMem Properties | 1 | [71:26](https://youtu.be/qh5tP6PBZ6U?t=4286) |
| P81 | LongMemEval-v2 [Wu et al., 2026] | 0 | — |
| P82 | LongMemEval-v2 [Wu et al., 2026] | 1 | [71:48](https://youtu.be/qh5tP6PBZ6U?t=4308) |
| P83 | LongMemEval-v2 [Wu et al., 2026] | 0 | — |
| P84 | LongMemEval-v2 Construction | 0 | — |
| P85 | LongMemEval-v2 Results | 0 | — |
| P86 | LongMemEval-v2 Properties | 0 | — |
| P87 | MemoryArena [He et al., 2026] | 0 | — |
| P88 | MemoryArena [He et al., 2026] | 0 | — |
| P89 | MemoryArena [He et al., 2026] | 1 | [72:20](https://youtu.be/qh5tP6PBZ6U?t=4340) |
| P90 | MemoryArena [He et al., 2026] | 1 | [72:28](https://youtu.be/qh5tP6PBZ6U?t=4348) |
| P91 | MemoryArena [He et al., 2026] · Memory controllers | 1 | [73:06](https://youtu.be/qh5tP6PBZ6U?t=4386) |
| P92 | MemoryArena Properties | 0 | — |
| P93 | Recap | 0 | — |
| P94 | Recap · Good agent memory evals should be realistic, l | 1 | [73:42](https://youtu.be/qh5tP6PBZ6U?t=4422) |
| P95 | Challenges and Open Problems | 0 | — |
| P96 | Challenges and Open Problems | 1 | [74:40](https://youtu.be/qh5tP6PBZ6U?t=4480) |
| P97 | Choosing what to remember and what to forget | 1 | [74:56](https://youtu.be/qh5tP6PBZ6U?t=4496) |
| P98 | Trust, Privacy, and User Control [Chen et al., 2024] | 1 | [75:42](https://youtu.be/qh5tP6PBZ6U?t=4542) |
| P99 | Trust, Privacy, and User Control [Shao et al., 2025] | 1 | [76:44](https://youtu.be/qh5tP6PBZ6U?t=4604) |
| P100 | Using Memory Correctly [Hu et al., 2026] | 1 | [77:26](https://youtu.be/qh5tP6PBZ6U?t=4646) |
| P101 | Summary | 0 | — |
| P102 | Summary | 1 | [78:34](https://youtu.be/qh5tP6PBZ6U?t=4714) |
| P103 | See you Monday for Multi-Agent | 0 | — |

## 逐页对照

### P01 — Agent Memory Architectures

页面图：`slides/p001.png`（本地）｜飞书图文版 P001

> 讲义文字（节选）：Agent Memory Architectures Diyi Yang, Michael Ryan, John Yang CS329Z: Engineering AI Agents

- 视频中**未稳定命中**该页，讲义文字（节选）：Agent Memory Architectures Diyi Yang, Michael Ryan, John Yang CS329Z: Engineering AI Agents

### P02 — Announcements

页面图：`slides/p002.png`（本地）｜飞书图文版 P002

> 讲义文字（节选）：CS329Z: Engineering AI Agents Announcements • Laude Institute provided everyone with $200 more Amazon credits  through partnership with AWS!  • Details on obtaining this will be sent out soon.  • HW1 due on October 30th (2 weeks and 2 days!)

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Announcements • Laude Institute provided everyone with $200 more Amazon credits  through partnership with AWS!  • Details on obtaining this will be se

### P03 — …

页面图：`slides/p003.png`（本地）｜飞书图文版 P003

> 讲义文字（节选）：CS329Z: Engineering AI Agents … Image Credit: https://andonlabs.com/blog/ai-bosses-2

**出现 1 · [00:16](https://youtu.be/qh5tP6PBZ6U?t=16)–00:52**（置信距离 8）

- **本页讲解**：[00:14] on projects related to it, so. [00:16] All right, so we're gonna talk about Agent Memory today. [00:19] So I have some motivating examples here. [00:21] First comes from this Andon Labs Luna agent, [00:26] which was running a company and had written [00:29] all these policies about how to handle different situations. [00:32] And so you could see they have like an employee handbook [00:34] that this agent had generated about what [00:36] to do when an employee is late. [00:38] And then you can see when it's actually deployed. [00:41] This is somewhere in the memory of the agent. [00:43] And the employee says, I'm running late, like 45 minutes …（另有 4 句）
- **页前语境**：[00:06] Today's lecture is on Agent Memory Architectures, [00:09] which should be an exciting subject [00:11] because many people have been asking me about Agent Memory, [00:13] and I think a few people are working
- **页后语境**：[00:54] happened many, many, many times. [00:55] And it never gave them any warnings or any of these things. [00:58] So sometimes, the memory is not always accessed. [01:01] And a maybe comedic example that we

### P04 — “Check this inbox too and suggest what you would

页面图：`slides/p004.png`（本地）｜飞书图文版 P004

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://x.com/summeryue0/status/2025774069124399363 “Check this inbox too and suggest what you would  archive or delete, don’t action until I tell you to.”

**出现 1 · [01:02](https://youtu.be/qh5tP6PBZ6U?t=62)–01:22**（置信距离 2）

- **本页讲解**：[01:01] And a maybe comedic example that we [01:03] presented in lecture before is somebody had written, [01:06] well, I guess it wasn't very comedic to this person, [01:08] but I said, check this inbox and suggest what I should [01:12] archive and delete. [01:13] The inbox was so long, it got compacted, [01:15] and the agent forgot that they were supposed to check [01:18] and suggest, and instead just started [01:20] deleting all their emails. [01:21] So memory is pretty essential for long-running multi-session
- **页前语境**：[00:51] And apparently, they claim that this [00:54] happened many, many, many times. [00:55] And it never gave them any warnings or any of these things. [00:58] So sometimes, the memory is not always accessed.
- **页后语境**：（无）

### P05 — Memory is essential for long-

页面图：`slides/p005.png`（本地）｜飞书图文版 P005

> 讲义文字（节选）：CS329Z: Engineering AI Agents Memory is essential for long- running, multi-session agents.  Today we will introduce types of  agent memory and a few concrete  agent memory architectures.

**出现 1 · [01:22](https://youtu.be/qh5tP6PBZ6U?t=82)–01:34**（置信距离 7）

- **本页讲解**：[01:21] So memory is pretty essential for long-running multi-session [01:25] agents. [01:27] And today, we're going to introduce [01:28] some types of agent memory and a few concrete agent memory [01:32] architectures for you to build on top of.
- **页前语境**：（无）
- **页后语境**：（无）

### P06 — Learning Objectives

页面图：`slides/p006.png`（本地）｜飞书图文版 P006

> 讲义文字（节选）：CS329Z: Engineering AI Agents Learning Objectives • Recognize the importance of memory in multi-session/user-facing  agent systems.  • Differentiate architectures for agent memory based on their design  patterns.  • Identify ongoing challenges with agent memory.

**出现 1 · [01:34](https://youtu.be/qh5tP6PBZ6U?t=94)–01:50**（置信距离 4）

- **本页讲解**：[01:32] architectures for you to build on top of. [01:35] So the learning objectives for today [01:36] are to recognize the importance of memory [01:39] in multi-session, user-facing agent systems, [01:42] differentiate architectures for agent memory [01:44] based on various design patterns, [01:47] and identify some ongoing challenges with agent memory. [01:50] And the way we're gonna go about this,
- **页前语境**：（无）
- **页后语境**：（无）

### P07 — Lecture Overview

页面图：`slides/p007.png`（本地）｜飞书图文版 P007

> 讲义文字（节选）：CS329Z: Engineering AI Agents Lecture Overview • Motivating Agent Memory (5 minutes)  • Review: Types of Agent Memory (10 minutes)  • Agent Memory Architectures (35 minutes)  • Evaluating Agent Memory (15 minutes)  • Challenges and Open Problems (10 minutes)

**出现 1 · [01:50](https://youtu.be/qh5tP6PBZ6U?t=110)–02:30**（置信距离 4）

- **本页讲解**：[01:50] And the way we're gonna go about this, [01:52] this is our overview for today. [01:54] First, I'm gonna start by motivating agent memory [01:56] a little bit more than just those two examples. [01:59] We're going to review types of agent memory, [02:01] which Dee covered in the very first lecture overview [02:04] of the class, but we're gonna go in a bit more depth today. [02:07] Then we're gonna talk for most of the class [02:09] on a few agent memory architecture patterns. [02:12] So I believe we have four that we're gonna cover. [02:14] And then I have some benchmarks [02:16] that are used to evaluate agent memory commonly. …（另有 6 句）
- **页前语境**：（无）
- **页后语境**：[02:31] So any questions about the lecture today? [02:38] Cool. [02:38] If no questions, then I will move on to motivating agent [02:42] memory.

### P08 — Motivating Agent Memory

页面图：`slides/p008.png`（本地）｜飞书图文版 P008

> 讲义文字（节选）：CS329Z: Engineering AI Agents Motivating Agent Memory Motivation Memory Types Architectures Evaluation Challenges

**出现 1 · [02:42](https://youtu.be/qh5tP6PBZ6U?t=162)–02:50**（置信距离 6）

- **本页讲解**：[02:42] memory. [02:43] So I'm going to motivate this in two ways. [02:47] Examples of some problems without memory, and then some [02:49] reasons why memory helps us out.
- **页前语境**：[02:28] to implement memory for your projects. [02:31] So any questions about the lecture today? [02:38] Cool. [02:38] If no questions, then I will move on to motivating agent
- **页后语境**：（无）

**出现 2 · [67:04](https://youtu.be/qh5tP6PBZ6U?t=4024)–67:12**（置信距离 7）

- **本页讲解**：[67:00] This is kind of like a high-level overview of everything we just talked about. [67:05] So next section I want to talk about is evaluating agent memory. [67:09] So these are going to be some benchmarks.
- **页前语境**：（无）
- **页后语境**：（无）

### P09 — Problems without memory

页面图：`slides/p009.png`（本地）｜飞书图文版 P009

> 讲义文字（节选）：CS329Z: Engineering AI Agents Problems without memory • Loss of procedure: Every time you  need to teach the agent the task again.  • Loss of knowledge: Important facts,  rules, and preferences can be lost  between sessions.  • Loss of progress: As sessions grow  longer the agent can forget what it 

**出现 1 · [02:50](https://youtu.be/qh5tP6PBZ6U?t=170)–03:04**（置信距离 3）

- **本页讲解**：[02:49] reasons why memory helps us out. [02:50] So first of all, some problems when we don't have memory. [02:54] First of all, there's loss of these three things. [02:57] There's loss of procedure. [02:58] So every time you're interacting with the agent, [03:01] you have to re-instruct it on what to do if you don't [03:03] have memory.
- **页前语境**：（无）
- **页后语境**：[03:05] So let's say you're working with your coding agent, [03:07] implementing some project, and you have some script that you [03:11] need to run to launch your jobs on your GPUs, for instance. [03:14] If your agent has memory, you can kind of talk through it [03:17] once, figure out how you're going to do this launching [03:20] procedure, and then the next time you can say launch the [03:22] experiments. [03:23] And ideally, it can remember, we talked about this last

**出现 2 · [03:34](https://youtu.be/qh5tP6PBZ6U?t=214)–03:40**（置信距离 2）

- **本页讲解**：[03:34] There's also a loss of knowledge. [03:35] So things like preferences, for instance. [03:38] You can say, always ask me before deleting my emails.
- **页前语境**：[03:11] need to run to launch your jobs on your GPUs, for instance. [03:14] If your agent has memory, you can kind of talk through it [03:17] once, figure out how you're going to do this launching [03:20] procedure, and then the next time you can say launch the [03:22] experiments. [03:23] And ideally, it can remember, we talked about this last [03:25] time, how I do that. [03:26] And it doesn't have to research through your code [03:28] base and index everything and find how to do that. [03:31] So if you don't have memory, you lose this procedure.
- **页后语境**：[03:41] And that's a form of preference instruction. [03:44] Also, always check with me before spending any money [03:47] on running experiments. [03:48] And if you have these sorts of rules [03:50] that you expect the agent to remember, [03:52] there needs to be some way that that's persisted across sessions. [03:56] And then also loss of progress.

**出现 3 · [03:56](https://youtu.be/qh5tP6PBZ6U?t=236)–04:12**（置信距离 2）

- **本页讲解**：[03:56] And then also loss of progress. [03:58] So this is also kind of tied in with this earlier goal setting and things like that. [04:03] But as a conversation gets longer and longer, if the agent is unable to remember the start [04:07] of the conversation, it can lose focus of what it was working on, lose goals, lose [04:12] instructions.
- **页前语境**：[03:38] You can say, always ask me before deleting my emails. [03:41] And that's a form of preference instruction. [03:44] Also, always check with me before spending any money [03:47] on running experiments. [03:48] And if you have these sorts of rules [03:50] that you expect the agent to remember, [03:52] there needs to be some way that that's persisted across sessions.
- **页后语境**：[04:13] And this is also a problem across sessions on losing focus of what your project is about. [04:17] But there are also, of course, benefits of agent memory besides solving those problems.

### P10 — Benefits of Agent Memory

页面图：`slides/p010.png`（本地）｜飞书图文版 P010

> 讲义文字（节选）：CS329Z: Engineering AI Agents Benefits of Agent Memory • Personalization: Agents can learn your  personal preferences.  • Learning from Experience: Agents can  learn skills in one session and apply  them later.  • Statefulness: You can continue where  you left off in new conversations (e.g.  “Open u

**出现 1 · [04:20](https://youtu.be/qh5tP6PBZ6U?t=260)–04:48**（置信距离 4）

- **本页讲解**：[04:17] But there are also, of course, benefits of agent memory besides solving those problems. [04:21] So one is personalization. [04:23] Agents will learn your personal preferences. [04:26] from experience, I guess some of these are a bit parallel, but when agents learn skills [04:31] they can hopefully complete tasks more efficiently and effectively and as you expect them to [04:35] in the future. [04:37] And statefulness is another one where you can start up a conversation and say like [04:42] pick up where we left off on the proposal, stuff like that, and the agent should be able [04:45] to figure out what you mean by that. [04:47] So some examples, this comes from like a persona mem benchmark where the user is saying
- **页前语境**：[04:12] instructions. [04:13] And this is also a problem across sessions on losing focus of what your project is about.
- **页后语境**：（无）

### P11 — Personalization: Example [Jiang et al., 2025]

页面图：`slides/p011.png`（本地）｜飞书图文版 P011

> 讲义文字（节选）：CS329Z: Engineering AI Agents Personalization: Example [Jiang et al., 2025] Image Credit: https://arxiv.org/pdf/2504.14225v2#page=2

**出现 1 · [04:48](https://youtu.be/qh5tP6PBZ6U?t=288)–05:22**（置信距离 2）

- **本页讲解**：[04:47] So some examples, this comes from like a persona mem benchmark where the user is saying [04:53] I'm a big fan of Italian food, [04:54] then they change their preferences [04:56] and later say, I'm now allergic to gluten unfortunately, [05:00] so I actually am exploring Mediterranean cuisine. [05:03] And then later, they ask the agent or chatbot, [05:06] can you recommend a recipe? [05:08] And if the agent incorrectly remembers [05:11] that they liked Italian food, [05:13] it might give them a pasta recipe. [05:15] But if it remembers that they're allergic to gluten [05:17] and updates those preferences, …（另有 2 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P12 — Learning from experience: Example [Wang et al., 2024]

页面图：`slides/p012.png`（本地）｜飞书图文版 P012

> 讲义文字（节选）：CS329Z: Engineering AI Agents Learning from experience: Example [Wang et al., 2024] Image Credit: https://arxiv.org/pdf/2409.07429

**出现 1 · [05:22](https://youtu.be/qh5tP6PBZ6U?t=322)–05:42**（置信距离 3）

- **本页讲解**：[05:21] Another example is learning from experience. [05:24] So we're going to talk about this paper. [05:25] This is a paper called Agent Workflow Memory. [05:28] And basically, they're solving all of these tasks with an [05:30] agent, such as looking up places, getting their zip [05:35] code, planning routes between places and all of this. [05:38] And some of these are subtasks of others. [05:41] And so if the agent learns how to find a place by its
- **页前语境**：（无）
- **页后语境**：[05:44] name, it can store a memory about how to do that, so [05:47] that later when you want to route between locations, it [05:49] knows I know how to find places by their name, [05:51] and then I can build a route between those places. [05:56] And another example, a final example here,

### P13 — Statefulness: Example [Du et al., 2025]

页面图：`slides/p013.png`（本地）｜飞书图文版 P013

> 讲义文字（节选）：CS329Z: Engineering AI Agents Statefulness: Example [Du et al., 2025] Image Credit: https://arxiv.org/pdf/2505.20231v2#page=1

**出现 1 · [05:56](https://youtu.be/qh5tP6PBZ6U?t=356)–06:24**（置信距离 6）

- **本页讲解**：[05:56] And another example, a final example here, [05:58] is the statefulness example. [06:00] So this comes from a paper where they're [06:03] looking at retrieval for a cross-session memory. [06:08] And here they say, the user says, [06:11] could you update me on my flight reservation [06:14] that we discussed last time? [06:16] And then it's able to retrieve from the prior session [06:19] and answer questions about that flight, [06:21] whereas otherwise it would have to either,
- **页前语境**：[05:41] And so if the agent learns how to find a place by its [05:44] name, it can store a memory about how to do that, so [05:47] that later when you want to route between locations, it [05:49] knows I know how to find places by their name, [05:51] and then I can build a route between those places.
- **页后语境**：[06:24] if it can, dig through all of the files [06:27] and try to piece that together, [06:28] or in the worst case, have to ask the user, [06:30] can you tell me what we were talking about? [06:32] So these are kind of reasons why we care about memory. [06:35] Any questions about why memory is important? [06:42] Cool, okay, I think it's pretty commonly understood

### P14 — Types of Agent Memory

页面图：`slides/p014.png`（本地）｜飞书图文版 P014

> 讲义文字（节选）：CS329Z: Engineering AI Agents Types of Agent Memory Motivation Memory Types Architectures Evaluation Challenges

**出现 1 · [06:48](https://youtu.be/qh5tP6PBZ6U?t=408)–06:54**（置信距离 8）

- **本页讲解**：[06:47] So let's talk about some of the types of memory [06:50] that agents have. [06:51] So we're going to be pulling from this kind of pretty important paper that a lot of people
- **页前语境**：[06:27] and try to piece that together, [06:28] or in the worst case, have to ask the user, [06:30] can you tell me what we were talking about? [06:32] So these are kind of reasons why we care about memory. [06:35] Any questions about why memory is important? [06:42] Cool, okay, I think it's pretty commonly understood [06:45] that memory is important for agents.
- **页后语境**：（无）

### P15 — Cognitive Architectures for Language Agents (CoALA)

页面图：`slides/p015.png`（本地）｜飞书图文版 P015

> 讲义文字（节选）：CS329Z: Engineering AI Agents Cognitive Architectures for  Language Agents (CoALA)   [Sumers et al., 2024]

**出现 1 · [06:54](https://youtu.be/qh5tP6PBZ6U?t=414)–07:06**（置信距离 5）

- **本页讲解**：[06:51] So we're going to be pulling from this kind of pretty important paper that a lot of people [06:55] have built on, which is cognitive architectures for language agents, or Koala, as the abbreviation [07:03] goes. [07:04] So in this paper, they tried to architect a framework for sort of like an agent harness
- **页前语境**：（无）
- **页后语境**：（无）

### P16 — CoALA [Sumers et al., 2024]

页面图：`slides/p016.png`（本地）｜飞书图文版 P016

> 讲义文字（节选）：CS329Z: Engineering AI Agents CoALA [Sumers et al., 2024] Image Credit: https://arxiv.org/pdf/2309.02427

**出现 1 · [07:06](https://youtu.be/qh5tP6PBZ6U?t=426)–07:44**（置信距离 0）

- **本页讲解**：[07:04] So in this paper, they tried to architect a framework for sort of like an agent harness [07:10] type thing, but based on analogies to human cognition. [07:15] So they have these blocks of memory within the agent. [07:19] You can see this is similar to what we've been talking about about this loop of taking [07:23] actions on the environment and processing observations, but they kind of break down [07:28] the internals of the agent a little bit more in this cognitive architecture. [07:32] And specifically, I want to point out these blocks. [07:35] So we have procedural memory, semantic memory, episodic memory, and working memory. [07:41] And now I'm going to talk about what each of these actually are.
- **页前语境**：（无）
- **页后语境**：[07:45] First of all, oh, question, yes. [07:51] That's a good question. [07:52] Actually, I think the next slide will answer this question. [07:54] So the question is just, what is memory versus context here? [07:57] And I think that's a good question.

**出现 2 · [08:06](https://youtu.be/qh5tP6PBZ6U?t=486)–08:12**（置信距离 1）

- **本页讲解**：[08:05] So memory in these instances are things [08:07] that we're going to retrieve from and add to the context. [08:09] But you can think of working memory as the context. [08:12] And so this is the first one.
- **页前语境**：（无）
- **页后语境**：（无）

### P17 — Working Memory

页面图：`slides/p017.png`（本地）｜飞书图文版 P017

> 讲义文字（节选）：CS329Z: Engineering AI Agents Working Memory Image Credit: https://www.anthropic.com/engineering/building-effective-agents • Typically the Context Window.  • What the agent currently sees  and is reasoning over  • Includes observations, goals, user  input, and internal reasoning.

**出现 1 · [08:00](https://youtu.be/qh5tP6PBZ6U?t=480)–08:06**（置信距离 3）

- **本页讲解**：[07:57] And I think that's a good question. [08:01] So the working memory is essentially [08:03] the context in this case. [08:05] So memory in these instances are things
- **页前语境**：[07:41] And now I'm going to talk about what each of these actually are. [07:45] First of all, oh, question, yes. [07:51] That's a good question. [07:52] Actually, I think the next slide will answer this question. [07:54] So the question is just, what is memory versus context here?
- **页后语境**：（无）

**出现 2 · [08:12](https://youtu.be/qh5tP6PBZ6U?t=492)–08:26**（置信距离 3）

- **本页讲解**：[08:12] And so this is the first one. [08:13] So working memory is typically the context window. [08:17] It's what the agent currently sees and is reasoning over [08:20] and acting on. [08:21] And this includes things like observations, goals, user input, [08:25] internal reasoning. [08:26] So essentially, you can think of the context window
- **页前语境**：（无）
- **页后语境**：[08:29] as working memory. [08:31] Next, we have episodic memory. [08:34] And this is memories of the past behaviors,

### P18 — Episodic Memory

页面图：`slides/p018.png`（本地）｜飞书图文版 P018

> 讲义文字（节选）：CS329Z: Engineering AI Agents Episodic Memory Image Credit: https://arxiv.org/pdf/2304.03442 • Sequences of the agents past  behaviors (trajectories)  • In chatbots this is a store of all the  prior conversations.  • Typically the raw logs of what  occurred.

**出现 1 · [08:34](https://youtu.be/qh5tP6PBZ6U?t=514)–08:40**（置信距离 4）

- **本页讲解**：[08:34] And this is memories of the past behaviors, [08:38] so trajectories, for instance. [08:40] So when the agent is taking actions and searching for,
- **页前语境**：[08:26] So essentially, you can think of the context window [08:29] as working memory. [08:31] Next, we have episodic memory.
- **页后语境**：[08:44] let's say it's like a web agent doing some shopping [08:46] tasks or something like that, and it's searching for an item [08:50] on Amazon and it's navigating and comparing prices [08:53] and stuff like that. [08:53] All of the memory of what it did to complete that task, [08:56] it would be considered an episodic memory.

**出现 2 · [08:58](https://youtu.be/qh5tP6PBZ6U?t=538)–09:40**（置信距离 3）

- **本页讲解**：[08:56] it would be considered an episodic memory. [08:58] And so in chatbots, for instance, [09:01] this is a store of all of the prior conversations [09:03] that you should be able to look up over. [09:05] And this is typically something like the raw logs [09:08] of what occurred. [09:10] So like I said, it's the tool calls, the observations, [09:14] all of this is episodic memory. [09:16] And then this comes from a paper, [09:18] generative agents paper, which I'm going to talk [09:20] about their architecture later in this lecture. [09:23] But you can see the memory stream contains just a log …（另有 5 句）
- **页前语境**：[08:40] So when the agent is taking actions and searching for, [08:44] let's say it's like a web agent doing some shopping [08:46] tasks or something like that, and it's searching for an item [08:50] on Amazon and it's navigating and comparing prices [08:53] and stuff like that. [08:53] All of the memory of what it did to complete that task,
- **页后语境**：[09:40] Any questions about that? [09:45] Cool, then we have semantic memory.

### P19 — Semantic Memory

页面图：`slides/p019.png`（本地）｜飞书图文版 P019

> 讲义文字（节选）：CS329Z: Engineering AI Agents Semantic Memory Image Credit: https://openai.com/index/memory-and- new-controls-for-chatgpt/ • Stores facts about the world.  • Details about the user,  preferences, general knowledge,  etc. all fall under semantic  memory.  • This is what people typically think  of for

**出现 1 · [09:46](https://youtu.be/qh5tP6PBZ6U?t=586)–10:26**（置信距离 1）

- **本页讲解**：[09:45] Cool, then we have semantic memory. [09:47] So semantic memory is probably what most people [09:50] think of when they initially think of memory. [09:52] So this is facts about the world, [09:53] facts about the user preferences, some general knowledge. [09:58] All of this falls under semantic memory. [10:01] And when you have chatgbt memory, for instance, [10:04] this is semantic memory. [10:07] So here we have an example of you're [10:09] interacting with chatgbt, and it's storing all these facts [10:12] that it's learned about you. [10:13] So this comes from one of the memory blog posts from OpenAI. …（另有 4 句）
- **页前语境**：[09:36] in this environment, that is the episodic memory. [09:40] Any questions about that?
- **页后语境**：[10:26] But another thing to be careful about [10:29] is it's not just facts about the user. [10:31] It's also things like facts about the world. [10:34] So when you want to retrieve from Wikipedia, [10:36] for instance, that could be considered [10:38] a form of semantic memory. [10:41] Lastly, we have procedural memory.

### P20 — notebooks-01-skills-introduction

页面图：`slides/p020.png`（本地）｜飞书图文版 P020

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://platform.claude.com/cookbook/skills- notebooks-01-skills-introduction Procedural Memory • The set of rules that can be  applied to the working memory to  determine the agents behavior.  • Essentially the skills of the agent.  • The knowledge of HOW

**出现 1 · [10:42](https://youtu.be/qh5tP6PBZ6U?t=642)–11:28**（置信距离 3）

- **本页讲解**：[10:41] Lastly, we have procedural memory. [10:44] And this is things like the set [10:45] of rules that can be applied on top of the working memory [10:48] in order to determine the agent's behavior. [10:50] But that's maybe a complicated way of saying that. [10:52] I took that from the paper. [10:54] The simple way of putting it is these [10:55] are the skills of the agent. [10:57] And this is the knowledge of how to complete a task. [10:59] And so as an example of this, I provided a skill file. [11:02] So this is something that you could soar in a markdown. [11:05] And we're saying, and this comes from Anthropic. …（另有 9 句）
- **页前语境**：[10:23] So all of these are facts about the user that can help later. [10:26] But another thing to be careful about [10:29] is it's not just facts about the user. [10:31] It's also things like facts about the world. [10:34] So when you want to retrieve from Wikipedia, [10:36] for instance, that could be considered [10:38] a form of semantic memory.
- **页后语境**：[11:29] So when this is retrieved and put in the memory, [11:31] the working memory of the agent, [11:32] it now knows how to take these actions. [11:34] So the distinction here is like this is telling it [11:37] maybe how to do the task and what the skills are, [11:39] whereas the previous things were telling it facts [11:41] about the world and the user. [11:44] Yes, question. [11:47] these three memories have been wrong?

### P21 — Parametric vs Context Memory

页面图：`slides/p021.png`（本地）｜飞书图文版 P021

> 讲义文字（节选）：CS329Z: Engineering AI Agents Parametric vs Context Memory Parametric Context • Built into the model weights  • Semantic: Pre-trained knowledge  • Procedural: Instruction following  • Episodic: Not Applicable  • Can be fine-tuned to add more  knowledge or skills. • Added to the model context  • Sema

**出现 1 · [17:02](https://youtu.be/qh5tP6PBZ6U?t=1022)–18:40**（置信距离 2）

- **本页讲解**：[16:58] Otherwise, I will move on to the last two slides on this topic, [17:03] parametric versus context memory. [17:05] So this is another distinction to make. [17:07] And this is somewhat AI-specific thing to think about. [17:11] But the difference between parametric and context memory [17:14] is where is the information memorized? [17:17] And so in parametric memory, this [17:20] is built into the model weights. [17:22] So for example, semantic parametric memory [17:26] is what knowledge has been pre-trained into the model. [17:29] Because it was trained on the entire internet [17:31] for a lot of these models, there's …（另有 33 句）
- **页前语境**：[16:36] So they're just making it based on the way that people think of it, right? [16:49] Some working memory is functionally shorter than we need. [16:52] Thanks. [16:52] Yeah. [16:53] We have some neural expertise in the room. [16:55] Awesome. [16:56] Any other questions?
- **页后语境**：[18:43] Good question. [18:44] And the question is, what happens when these memories conflict? [18:47] So this is like there's papers studying these problems. [18:51] And it's not like guaranteed. [18:53] It depends on how strong, for example, the parametric memory is. [18:57] I think typically a general rule is like context

### P22 — Recap · Lecture 1

页面图：`slides/p022.png`（本地）｜飞书图文版 P022

> 讲义文字（节选）：CS329Z: Engineering AI Agents Recap Table Credit: CS329Z Lecture 1

**出现 1 · [20:48](https://youtu.be/qh5tP6PBZ6U?t=1248)–21:02**（置信距离 6）

- **本页讲解**：[20:46] explained a little bit more in depth now. [20:49] These types of memories, we have episodic, [20:51] semantic, procedural, and you can think of them [20:54] as storing experience, storing knowledge, [20:56] and storing skills, and there are some example papers, [20:59] and we will talk about both of these papers in a moment.
- **页前语境**：[20:26] you'll use context for semantic memory. [20:29] But if you have the right environments, [20:31] updating the weights for procedural is actually a good idea. [20:33] Good question. [20:35] Any other questions? [20:38] Then I will wrap up with the final recap slide here. [20:42] This actually comes from the first lecture, [20:44] but hopefully this is a little bit more,
- **页后语境**：[21:02] So any questions about the types of memory [21:04] before I dive into some architectures? [21:08] Cool, then let's dive into this section, [21:10] which will be the bulk of our lecture today, [21:12] and hopefully we can all learn some interesting stuff [21:14] because there's a lot of memory architectures out there, [21:16] so I tried to be selective about a few [21:18] pretty good examples, so we'll see.

### P23 — Agent Memory Architectures

页面图：`slides/p023.png`（本地）｜飞书图文版 P023

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agent Memory Architectures Motivation Memory Types Architectures Evaluation Challenges

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Agent Memory Architectures Motivation Memory Types Architectures Evaluation Challenges

### P24 — Key Questions: What, When, and How?

页面图：`slides/p024.png`（本地）｜飞书图文版 P024

> 讲义文字（节选）：CS329Z: Engineering AI Agents Key Questions: What, When, and How? • What will get stored to/retrieved from memory?  • When will we trigger the memory storage/retrieval?  • How will we store memories/retrieve from memory? • Facts (specific and general), Procedures, Conversation Progression, … • Agent

**出现 1 · [21:20](https://youtu.be/qh5tP6PBZ6U?t=1280)–22:04**（置信距离 5）

- **本页讲解**：[21:21] Some key questions that'll motivate us [21:23] as we talk about these architectures. [21:25] We have three things, what, when, and how. [21:28] So what will get stored to and retrieved from memory? [21:30] When will we trigger the memory storage and retrieval? [21:34] How will we store memories and retrieve from memory? [21:37] And so I have some example answers here, [21:39] but this will vary from system to system. [21:42] So what will get stored? [21:43] This is the things we just talked about, [21:44] the types of memory. [21:46] So facts, procedures, conversations. …（另有 8 句）
- **页前语境**：[20:59] and we will talk about both of these papers in a moment. [21:02] So any questions about the types of memory [21:04] before I dive into some architectures? [21:08] Cool, then let's dive into this section, [21:10] which will be the bulk of our lecture today, [21:12] and hopefully we can all learn some interesting stuff [21:14] because there's a lot of memory architectures out there, [21:16] so I tried to be selective about a few [21:18] pretty good examples, so we'll see.
- **页后语境**：[22:04] So we'll talk about an architecture called memgbt in a bit. [22:08] But they use like, they treat the language model [22:11] as like almost an operating system. [22:12] And so by their analogy, [22:13] they have system events that trigger memory action. [22:17] So things like the context window is getting too full, [22:19] triggers a memory action, [22:21] or like the user requests something [22:23] and triggers a memory action.

**出现 2 · [22:24](https://youtu.be/qh5tP6PBZ6U?t=1344)–22:40**（置信距离 1）

- **本页讲解**：[22:23] and triggers a memory action. [22:25] And then how will we store it? [22:27] Well, three different things that we're gonna talk about. [22:30] There are more ways to do it than this, [22:31] but these are the most common in my research [22:33] that I've come across using the file system, using databases, [22:39] and using knowledge graphs.
- **页前语境**：[22:03] It can also be event-driven. [22:04] So we'll talk about an architecture called memgbt in a bit. [22:08] But they use like, they treat the language model [22:11] as like almost an operating system. [22:12] And so by their analogy, [22:13] they have system events that trigger memory action. [22:17] So things like the context window is getting too full, [22:19] triggers a memory action, [22:21] or like the user requests something
- **页后语境**：[22:40] So let's talk a little bit about the how first, [22:42] and then I'm going to talk about specific architectures. [22:46] So how?

### P25 — How: Three Systems for Memory

页面图：`slides/p025.png`（本地）｜飞书图文版 P025

> 讲义文字（节选）：CS329Z: Engineering AI Agents How: Three Systems for Memory • Underlying memory we need some way to get/store information to  your disk.  • Three most common approaches are: Filesystem, Database, and  Knowledge Graphs.

**出现 1 · [22:46](https://youtu.be/qh5tP6PBZ6U?t=1366)–23:12**（置信距离 4）

- **本页讲解**：[22:46] So how? [22:48] We have three systems, I mean, like CES system [22:52] definition for memory. [22:55] So underlying memory, we need some way [22:58] to get and store information to your disk, [23:01] Or if your agent's operating the cloud to some disk, [23:04] it needs to be written somewhere. [23:06] And so we have three most common approaches, which [23:08] are the file system, databases, and knowledge graphs. [23:11] The first one is a file system.
- **页前语境**：[22:39] and using knowledge graphs. [22:40] So let's talk a little bit about the how first, [22:42] and then I'm going to talk about specific architectures.
- **页后语境**：（无）

### P26 — Memory Systems: Filesystem

页面图：`slides/p026.png`（本地）｜飞书图文版 P026

> 讲义文字（节选）：CS329Z: Engineering AI Agents Memory Systems: Filesystem Image Credit: https://www.langchain.com/blog/ how-we-built-agent-builders-memory-system • Every memory is a file.  • Can let the agent  manage it’s memories.  • Adds hierarchy by  default.  • Grep, ls, and other  bash commands are  the memory 

**出现 1 · [23:12](https://youtu.be/qh5tP6PBZ6U?t=1392)–24:22**（置信距离 3）

- **本页讲解**：[23:11] The first one is a file system. [23:13] So you can treat every memory as a file. [23:17] And we let the agent manage its own memories. [23:20] So this is actually nice because it's [23:22] adding some level of hierarchy. [23:23] By default, you can go into a folder, [23:26] and you can look over the memories in that folder, [23:28] go into a subdirectory, look over memories. [23:31] And then the way you actually access and read and write to memory [23:34] is the same bash commands that you should be familiar with if you've [23:37] used Linux or OSX. [23:42] So you can use grep ls and actually search over these files …（另有 15 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P27 — Memory System: Database

页面图：`slides/p027.png`（本地）｜飞书图文版 P027

> 讲义文字（节选）：CS329Z: Engineering AI Agents Memory System: Database • Can build a vector database and  retrieve memories from it.  • Also common to use an SQLite  database if you want to search over  metadata.  • For exact term lookup you can use  BM25.  • Recall our RAG lecture!

**出现 1 · [24:22](https://youtu.be/qh5tP6PBZ6U?t=1462)–25:08**（置信距离 1）

- **本页讲解**：[24:21] So this is one way. [24:22] Another system is to use databases. [24:24] And so we can use a vector database, or SQLite, [24:28] or whatever your favorite database is. [24:31] If you've worked with databases before, [24:33] it could also be used for agent memory. [24:35] And so in the instance of a vector database, [24:38] you can do some sort of vector search for similarity [24:42] between what you're looking for. [24:44] For SQLite, you could have SQL queries. [24:47] And if you store some metadata about your memories, [24:49] you can actually search over them. …（另有 4 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P28 — Memory System: Knowledge Graph [Rasmussen et al., 2025]

页面图：`slides/p028.png`（本地）｜飞书图文版 P028

> 讲义文字（节选）：CS329Z: Engineering AI Agents Memory System: Knowledge Graph [Rasmussen et al.,  2025] Image Credit: https://blog.dailydoseofds.com/p/ hands-on-build-an-ai-agent-with-human Image Credit: https://www.getzep.com/ Zep

**出现 1 · [25:08](https://youtu.be/qh5tP6PBZ6U?t=1508)–25:52**（置信距离 5）

- **本页讲解**：[25:04] and things still apply, and we can use them to store our memories. [25:09] The last one I'll talk about is Knowledge Graphs. [25:12] This is maybe the most or the least straightforward, I guess, but the system I'll talk about [25:19] very briefly here is called ZEP. It's built to be a knowledge graph for agents. [25:27] The way that ZEP has its memory hierarchy is it has three levels. It has episodes, entities, [25:33] and communities. It creates knowledge graphs because when you have these conversations, [25:38] they can extract entities from those conversations and extract relationships [25:43] between those entities. It uses a language model to do this. [25:46] And so you have all of the conversations and it can say like okay maybe you had a [25:52] conversation talking about your dog and you mentioned that your cousin really
- **页前语境**：（无）
- **页后语境**：[25:57] likes your dog or something like that. It was like look at this conversation I [26:00] could say like okay I'm gonna make an entity for your cousin I'll make an [26:03] entity for your dog and I'll put the relationship that like cousin likes the [26:06] dog and stuff like that. And then all over time this entity knowledge graph

**出现 2 · [26:08](https://youtu.be/qh5tP6PBZ6U?t=1568)–26:48**（置信距离 5）

- **本页讲解**：[26:06] dog and stuff like that. And then all over time this entity knowledge graph [26:11] becomes quite large and so they do some level of like LLM based clustering where [26:17] it analyzes which entities have several edges between them what is clustered [26:23] together nicely and then it writes these summaries so that when you want to [26:26] retrieve over it you can search over the summaries to try to find what entities [26:29] matter. So this is like a sort of organized system but you can imagine [26:34] this is like a general system where it's like entities is not very specific [26:38] about what it's talking about but you could define I care about these types of [26:43] entities and these types of relationships and this can then be [26:45] something you search over. Any questions about the underlying systems for memory
- **页前语境**：[25:52] conversation talking about your dog and you mentioned that your cousin really [25:57] likes your dog or something like that. It was like look at this conversation I [26:00] could say like okay I'm gonna make an entity for your cousin I'll make an [26:03] entity for your dog and I'll put the relationship that like cousin likes the
- **页后语境**：[26:53] before we talk about some design patterns? Yes. That's a good question. The question is like are the [27:03] knowledge graphs mostly for semantic memory? And the answer is typically yes.

### P29 — Pattern Overview

页面图：`slides/p029.png`（本地）｜飞书图文版 P029

> 讲义文字（节选）：CS329Z: Engineering AI Agents Pattern Overview • Learning Procedures from Experience: Recall past successful  trajectories.  • Tiered Memory Hierarchy: Organize long-term and short-term  memory.  • Reflective Memory Consolidation: Reflect on the memories before  storing them.  • Memory Maintenance: 

**出现 1 · [31:26](https://youtu.be/qh5tP6PBZ6U?t=1886)–31:42**（置信距离 0）

- **本页讲解**：[31:26] So the first one, and we're going to talk about all of [31:28] these in depth, but the first one is learning procedures [31:30] from experience. [31:31] The second one is a tiered memory hierarchy. [31:35] The third one is like reflective memory consolidation. [31:38] And the last one is memory maintenance. [31:41] So the first pattern is learning procedures from
- **页前语境**：[31:05] I sort of tease these together by reading papers. [31:08] So this doesn't really come from an official textbook on [31:12] agents, not to say that there really is a textbook on [31:14] agents yet, but just take it with a slight grain of salt [31:17] that this is kind of my own interpretation. [31:20] But I do think these are good useful patterns for [31:23] analyzing the ways that people implement agent memory.
- **页后语境**：（无）

### P30 — Pattern 1: Learning Procedures

页面图：`slides/p030.png`（本地）｜飞书图文版 P030

> 讲义文字（节选）：CS329Z: Engineering AI Agents Pattern 1: Learning Procedures  from Experience

**出现 1 · [31:42](https://youtu.be/qh5tP6PBZ6U?t=1902)–31:48**（置信距离 4）

- **本页讲解**：[31:41] So the first pattern is learning procedures from [31:44] experience, and we will talk about a famous paper that
- **页前语境**：（无）
- **页后语境**：（无）

### P31 — Voyager [Wang et al., 2023]

页面图：`slides/p031.png`（本地）｜飞书图文版 P031

> 讲义文字（节选）：CS329Z: Engineering AI Agents Voyager [Wang et al., 2023] Image Credit: https://arxiv.org/pdf/2305.16291

**出现 1 · [31:48](https://youtu.be/qh5tP6PBZ6U?t=1908)–33:34**（置信距离 2）

- **本页讲解**：[31:44] experience, and we will talk about a famous paper that [31:48] kind of pioneered some of this, which is Voyager. [31:52] So some of you may be familiar with Voyager, [31:55] but the idea behind Voyager is it was a Minecraft playing [31:58] agent. [32:00] And so the idea was kind of trying [32:03] to create a policy that encouraged exploration [32:05] in Minecraft. [32:06] And so they had different tasks that [32:09] were proposed by some sort of curriculum part of the agent. [32:14] And it would create tasks like, OK, the first thing I want [32:17] to do is mine a wood log, which I don't know how many of you …（另有 25 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P32 — Voyager Skill Library

页面图：`slides/p032.png`（本地）｜飞书图文版 P032

> 讲义文字（节选）：CS329Z: Engineering AI Agents Voyager Skill Library Image Credit: https://arxiv.org/pdf/2305.16291

**出现 1 · [33:34](https://youtu.be/qh5tP6PBZ6U?t=2014)–34:38**（置信距离 2）

- **本页讲解**：[33:34] So let's look at what the skill library is, [33:36] because this is the memory behind this all. [33:38] So in the skill library, what we have [33:41] is we write a program to try to complete a task. [33:45] And we also generate a program description [33:47] that says this is what the program is trying to do. [33:51] So for combat zombie, this function [33:53] is about equipping a stone sword to combat a zombie. [33:55] If it's not found, we'll craft a stone sword. [33:58] Additionally, it makes a shield, so it writes all this up. [34:01] And then it embeds this into a key. [34:05] And then later, when we are trying to write a new program, …（另有 9 句）
- **页前语境**：（无）
- **页后语境**：[34:40] We're writing programs to accomplish skills. [34:42] When we successfully accomplish the skill, [34:44] it gets committed to memory so that we can retrieve it later [34:47] and add it back into the context. [34:50] Yes, question? [34:51] That query you talked about was generated before, right? [34:56] So is it going to be some sort of like clips similarity search?

**出现 2 · [35:04](https://youtu.be/qh5tP6PBZ6U?t=2104)–35:10**（置信距离 1）

- **本页讲解**：[35:02] So is there some sort of clip similarity search? [35:04] Yeah, so we're doing, this is why we do the embedding. [35:07] So we do a similarity score between the embedding [35:10] and that's how we do the lookup.
- **页前语境**：[34:42] When we successfully accomplish the skill, [34:44] it gets committed to memory so that we can retrieve it later [34:47] and add it back into the context. [34:50] Yes, question? [34:51] That query you talked about was generated before, right? [34:56] So is it going to be some sort of like clips similarity search? [34:58] Yes, the question is like the query [35:00] is not an exact match of the key.
- **页后语境**：[35:14] or someone supports each other and you make this place. [35:17] This is actually a question I had when I read the paper, too, [35:20] is what happens with similar skills and stuff like that? [35:22] And this is something that can happen. [35:24] It could have two skills for how to craft an iron pickaxe [35:27] and stuff like that. [35:29] What they do is they avoid duplicating the exact name.

### P33 — Voyager Skill Library · The Skill Library enables Voyager to craft dia

页面图：`slides/p033.png`（本地）｜飞书图文版 P033

> 讲义文字（节选）：CS329Z: Engineering AI Agents Voyager Skill Library Image Credit: https://arxiv.org/pdf/2305.16291 The Skill Library enables Voyager to craft diamond tools in 102 prompt iterations Without the skill library this was never achieved.

**出现 1 · [35:54](https://youtu.be/qh5tP6PBZ6U?t=2154)–36:20**（置信距离 5）

- **本页讲解**：[35:53] You guys will remember React and Reflection [35:56] from our prior lecture. [35:57] And then they have Voyager without skill library, [36:00] and then Voyager with the skill library. [36:02] And you can see that eventually the agent progresses all the way [36:06] to crafting diamond tools in 102 prompt iterations. [36:11] But this was only possible by building [36:13] on top of the skill library. [36:14] So without the skill library, it only ever made it to iron tools. [36:17] And you can also see, I guess the next slide [36:19] will show this a little bit better.
- **页前语境**：[35:33] So you can't have craft iron pick twice. [35:35] It would prevent that from happening. [35:36] But you can have craft an iron pick and craft iron pick. [35:40] And you might end up with a bunch of skills [35:41] that do the same thing. [35:42] Yeah, that's a good question. [35:44] Any other questions? [35:47] Cool. [35:48] Then just some results. [35:50] So they tested against a couple different agents.
- **页后语境**：（无）

### P34 — Voyager Skill Library

页面图：`slides/p034.png`（本地）｜飞书图文版 P034

> 讲义文字（节选）：CS329Z: Engineering AI Agents Voyager Skill Library Image Credit: https://arxiv.org/pdf/2305.16291

**出现 1 · [36:20](https://youtu.be/qh5tP6PBZ6U?t=2180)–36:46**（置信距离 1）

- **本页讲解**：[36:19] will show this a little bit better. [36:22] It does it in fewer prompt iterations and fewer tries [36:26] to accomplish these things than it took without the skill library. [36:29] So you can see that the orange line here [36:32] is the full width skill library and the yellow [36:36] is without the skill library. [36:37] You can see it shifts to the left how many tries it [36:40] takes to solve each of these tasks [36:41] because it's able to pull from prior memory [36:43] and reuse these skills.
- **页前语境**：（无）
- **页后语境**：[36:46] Any questions about Voyager? [36:50] Awesome. [36:51] And then I will talk about agent workflow memory. [36:54] So agent workflow memory is similar in a lot of ways to [36:57] Voyager, but it's a little bit more general. [37:00] It's not just for Minecraft. [37:02] And so the idea is we will first obtain action.

### P35 — Agent Workflow Memory (AWM) [Wang et al., 2024]

页面图：`slides/p035.png`（本地）｜飞书图文版 P035

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agent Workflow Memory (AWM) [Wang et al., 2024] Image Credit: https://arxiv.org/pdf/2409.07429

**出现 1 · [37:34](https://youtu.be/qh5tP6PBZ6U?t=2254)–38:16**（置信距离 4）

- **本页讲解**：[37:34] And so we use this to induce workflows. [37:37] So we have all of these trajectories [37:38] that were successful. [37:40] And then we can try to determine which [37:44] is a general pattern that we can reuse and save as a workflow. [37:49] And this gets added back to the agent memory. [37:52] So this is just a simple agent that has, again, remember, [37:56] it's always acting and observing. [37:58] And so in this paper, they just store it to the context. [38:01] There's no embedding-based lookup or anything [38:03] like that, but the successful trajectories [38:05] are kind of described into a workflow. …（另有 5 句）
- **页前语境**：[37:14] This is a computer use agent, so you can see it's [37:16] doing things like clicking and scrolling. [37:18] And so it generates this set of actions [37:21] that it's going to do to complete the task. [37:23] And then we evaluate the trajectory. [37:25] This is, like I said, similar to Voyager. [37:28] If we were successful, we'll move on. [37:30] If we were not, then we retry.
- **页后语境**：（无）

### P36 — AWM Inducing the “Workflows”

页面图：`slides/p036.png`（本地）｜飞书图文版 P036

> 讲义文字（节选）：CS329Z: Engineering AI Agents AWM Inducing the “Workflows” Image Credit: https://arxiv.org/pdf/2409.07429

**出现 1 · [38:16](https://youtu.be/qh5tP6PBZ6U?t=2296)–38:40**（置信距离 5）

- **本页讲解**：[38:15] it can use that again. [38:18] So this is how the workflows are induced. [38:20] You have this prompt that says, given a list of web navigation [38:24] tasks, your task is to extract the common workflows. [38:26] So we take all of the successful traces, [38:29] and it's supposed to try to find patterns as like, [38:31] this is what worked. [38:32] This is what did not work. [38:34] Or I guess it's not really supposed [38:35] to say what didn't work. [38:36] But it's supposed to find the things that were general [38:38] patterns between them. …（另有 1 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P37 — AWM “Workflows”

页面图：`slides/p037.png`（本地）｜飞书图文版 P037

> 讲义文字（节选）：CS329Z: Engineering AI Agents AWM “Workflows” Image Credit: https://arxiv.org/pdf/2409.07429 These are included in the system prompt as context when solving the task.

**出现 1 · [38:40](https://youtu.be/qh5tP6PBZ6U?t=2320)–38:56**（置信距离 1）

- **本页讲解**：[38:40] And then these are examples of workflows. [38:42] So you can see they're actually kind of simple, [38:45] but it's things like when we're shopping, [38:47] we need to browse products in a specific category. [38:50] So if we want to do that, then you [38:52] should hover over the main category [38:54] and click on the subcategory. [38:55] So if you're envisioning a website right now,
- **页前语境**：（无）
- **页后语境**：[38:57] there might be like a hover over a dropdown menu, right? [39:00] And so the agent learned from prior experience [39:03] that in order to browse a subcategory, [39:05] I first need to hover over the main category [39:06] and then click on the subcategory. [39:08] So it's things like that that you learn by experience. [39:11] And then, like I said, these are included back [39:12] into the system prompt. [39:14] And so some results on this is just kind of showing

### P38 — AWM Results

页面图：`slides/p038.png`（本地）｜飞书图文版 P038

> 讲义文字（节选）：CS329Z: Engineering AI Agents AWM Results Image Credit: https://arxiv.org/pdf/2409.07429

**出现 1 · [39:14](https://youtu.be/qh5tP6PBZ6U?t=2354)–39:48**（置信距离 5）

- **本页讲解**：[39:14] And so some results on this is just kind of showing [39:17] that on all of these different domains, [39:19] they tested it on shopping, Reddit, Maps. [39:22] It was able to learn better and actually comparable, [39:26] but in some cases better than human engineered [39:28] workflows where people described patterns [39:31] that it should look for. [39:32] And then you could see that there's this sort of learning [39:35] phase where the first few examples, it [39:37] has very low accuracy, but quickly [39:39] learns what workflows are important. [39:42] And then later on, it's much higher accuracy …（另有 2 句）
- **页前语境**：[38:55] So if you're envisioning a website right now, [38:57] there might be like a hover over a dropdown menu, right? [39:00] And so the agent learned from prior experience [39:03] that in order to browse a subcategory, [39:05] I first need to hover over the main category [39:06] and then click on the subcategory. [39:08] So it's things like that that you learn by experience. [39:11] And then, like I said, these are included back [39:12] into the system prompt.
- **页后语境**：[39:53] Excellent. [39:54] Quick question. [39:55] What does it compare to reinforcement learning? [39:58] I mean, this is basically just like in context reinforcement learning, [40:01] or? [40:02] Yes, yes. [40:02] So the question is, how does this compare to reinforcement learning [40:04] because it's kind of like in context reinforcement learning? [40:07] So it's much more sample efficient than reinforcement learning.

**出现 2 · [40:10](https://youtu.be/qh5tP6PBZ6U?t=2410)–40:22**（置信距离 7）

- **本页讲解**：[40:10] You can see that this learns, improves the accuracy, [40:14] and fewer than maybe like 10, 15 examples it's getting. [40:17] And reinforcement learning, you're [40:19] going to need a lot more than that. [40:20] But we'll talk in two lectures on optimization,
- **页前语境**：[39:48] So any questions about that? [39:53] Excellent. [39:54] Quick question. [39:55] What does it compare to reinforcement learning? [39:58] I mean, this is basically just like in context reinforcement learning, [40:01] or? [40:02] Yes, yes. [40:02] So the question is, how does this compare to reinforcement learning [40:04] because it's kind of like in context reinforcement learning? [40:07] So it's much more sample efficient than reinforcement learning.
- **页后语境**：[40:24] and we're going to compare reinforcement learning [40:26] with text-based optimization with this paper called JEPPA. [40:29] And so that will return to your question. [40:31] But yeah, this is a very good question. [40:32] It is kind of a similar setting to reinforcement learning. [40:36] Yes, question? [40:38] When does memory being contained feel into the context

**出现 3 · [41:02](https://youtu.be/qh5tP6PBZ6U?t=2462)–41:12**（置信距离 6）

- **本页讲解**：[41:01] to incorporate all of these. [41:02] So it probably wouldn't be super scalable to an agent that [41:05] needs to run for a long, long period of time. [41:09] It's fine when you only run it on 100 examples.
- **页前语境**：[40:38] When does memory being contained feel into the context [40:42] about making this really simple, hard-to-find-it model, [40:45] so if it's a tool call, say, I want to load this, [40:48] or is it provided by the agent artist? [40:50] This is a good question. [40:52] In some instances, it is a tool call. [40:54] In this particular paper, it's a lot simpler than that. [40:58] In between sessions, they just update the system prompt
- **页后语境**：[41:12] but you do need some sort of like look up [41:14] if you're gonna do some long running thing. [41:15] And then we'll talk more about the lookup procedures [41:18] in a second, yeah, good question. [41:21] All right, let's move on to skill files, [41:25] which I'm just gonna quickly mention [41:26] because I think probably you all are familiar [41:28] with skill files, but I do feel like it's worth [41:30] calling out as a form of procedural memory. [41:32] So just like I showed earlier,

### P39 — Skill Files

页面图：`slides/p039.png`（本地）｜飞书图文版 P039

> 讲义文字（节选）：CS329Z: Engineering AI Agents Skill Files Image Credit: https://platform.claude.com/cookbook/skills- notebooks-01-skills-introduction

**出现 1 · [41:32](https://youtu.be/qh5tP6PBZ6U?t=2492)–41:50**（置信距离 3）

- **本页讲解**：[41:32] So just like I showed earlier, [41:34] this is like this anthropic brand style guidelines. [41:36] And so you write up a skill.md file [41:38] or your agent writes up a skill.md file, [41:41] which is also fine in ways to store its own memories. [41:45] And you store that into your file system. [41:48] And then what we can do is we can load this skill
- **页前语境**：[41:09] It's fine when you only run it on 100 examples. [41:12] but you do need some sort of like look up [41:14] if you're gonna do some long running thing. [41:15] And then we'll talk more about the lookup procedures [41:18] in a second, yeah, good question. [41:21] All right, let's move on to skill files, [41:25] which I'm just gonna quickly mention [41:26] because I think probably you all are familiar [41:28] with skill files, but I do feel like it's worth [41:30] calling out as a form of procedural memory.
- **页后语境**：[41:51] file into the context window. [41:53] So this is an example of a full context window, actually.

**出现 2 · [42:24](https://youtu.be/qh5tP6PBZ6U?t=2544)–42:32**（置信距离 4）

- **本页讲解**：[42:23] And actually, if I go back, this description [42:25] comes from this whole metadata section. [42:27] So anything between these lines is what [42:30] goes into the description.
- **页前语境**：（无）
- **页后语境**：（无）

### P40 — Skill Files

页面图：`slides/p040.png`（本地）｜飞书图文版 P040

> 讲义文字（节选）：CS329Z: Engineering AI Agents Skill Files Image Credit: https://platform.claude.com/docs/en/agents- and-tools/agent-skills/overview

**出现 1 · [41:56](https://youtu.be/qh5tP6PBZ6U?t=2516)–42:24**（置信距离 2）

- **本页讲解**：[41:53] So this is an example of a full context window, actually. [41:58] So we have the core system prompt. [41:59] Then we have all of these snippets. [42:01] And I'll show you what we mean by snippet in a moment. [42:04] But we have snippets of all of these skill files [42:06] that we've loaded in. [42:08] And then we have the user conversation, tool results, [42:10] tool use all of this. [42:11] And so this is what the actual context window looks like. [42:14] And if we expand this, you can see for this SLXX skill, [42:19] we have a name of what it is and a description. [42:23] And actually, if I go back, this description
- **页前语境**：[41:48] And then what we can do is we can load this skill [41:51] file into the context window.
- **页后语境**：（无）

**出现 2 · [42:32](https://youtu.be/qh5tP6PBZ6U?t=2552)–42:50**（置信距离 3）

- **本页讲解**：[42:30] goes into the description. [42:33] And you can see that we have just all of these [42:36] would show up in the context window at the beginning. [42:39] And then the agent can then say, OK, I need to use the PDF skill, [42:45] for instance. [42:46] So I'm just going to read the PDF skill file. [42:49] And so it's very simple.
- **页前语境**：（无）
- **页后语境**：[42:51] This is what I mean about people realizing [42:53] that the underlying models are getting so powerful that you can just [42:57] use a file system to manage all these things. [42:59] You didn't really have to do anything custom here except for make a file [43:02] and tell it about the existence of that file. [43:04] And then it can later go read it and decide how to act on it. [43:07] So that's the idea of skill files. [43:10] Any questions there?

### P41 — Limitation

页面图：`slides/p041.png`（本地）｜飞书图文版 P041

> 讲义文字（节选）：CS329Z: Engineering AI Agents Limitation • These procedural memory stores are  not robust to dynamic environments.  [Cao et al., 2026]  • Skill files are the common solution for  generalist user-facing agents (can  also be updated). ???

**出现 1 · [43:14](https://youtu.be/qh5tP6PBZ6U?t=2594)–43:36**（置信距离 5）

- **本页讲解**：[43:14] Cool. [43:14] Then one quick thing I'll mention is a limitation, at [43:17] least of the first two, maybe less of the skill file if you [43:21] updated it. [43:21] But if you follow the exact methods of Voyager and Agent [43:25] Workflow Memory, it's not very good for robust behavior [43:29] in dynamic environments. [43:30] So if the underlying environment changes quite a bit, then [43:33] your procedures become outdated.
- **页前语境**：[42:53] that the underlying models are getting so powerful that you can just [42:57] use a file system to manage all these things. [42:59] You didn't really have to do anything custom here except for make a file [43:02] and tell it about the existence of that file. [43:04] And then it can later go read it and decide how to act on it. [43:07] So that's the idea of skill files. [43:10] Any questions there?
- **页后语境**：[43:36] And those papers don't really have a description of [43:38] a way to fix that. [43:39] So this is just something to keep in mind if you're trying [43:42] to implement these procedural memories, [43:45] is if you have a dynamic environment, [43:46] you also have to think about how to maintain the memory, which [43:50] we will talk about as a design pattern later about how [43:52] to do memory maintenance in dynamic environments. [43:55] But it's just worth calling out as a limitation.

**出现 2 · [43:58](https://youtu.be/qh5tP6PBZ6U?t=2638)–44:06**（置信距离 5）

- **本页讲解**：[43:55] But it's just worth calling out as a limitation. [43:58] But skill files, you could have the agent modify its own skill [44:02] files, so this is maybe one way of resolving that tension. [44:05] Cool.
- **页前语境**：[43:36] And those papers don't really have a description of [43:38] a way to fix that. [43:39] So this is just something to keep in mind if you're trying [43:42] to implement these procedural memories, [43:45] is if you have a dynamic environment, [43:46] you also have to think about how to maintain the memory, which [43:50] we will talk about as a design pattern later about how [43:52] to do memory maintenance in dynamic environments.
- **页后语境**：（无）

### P42 — Pattern 2: Tiered Memory

页面图：`slides/p042.png`（本地）｜飞书图文版 P042

> 讲义文字（节选）：CS329Z: Engineering AI Agents Pattern 2: Tiered Memory  Hierarchy

**出现 1 · [44:06](https://youtu.be/qh5tP6PBZ6U?t=2646)–44:12**（置信距离 5）

- **本页讲解**：[44:05] Cool. [44:07] The next pattern I want to talk about [44:08] is tiered memory hierarchy. [44:11] And as promised, I'm going to be talking about the memgpt paper.
- **页前语境**：（无）
- **页后语境**：[44:15] So let's break down what's going on here. [44:18] So the key insight in the memgpt paper

### P43 — MemGPT [Packer et al., 2024]

页面图：`slides/p043.png`（本地）｜飞书图文版 P043

> 讲义文字（节选）：CS329Z: Engineering AI Agents MemGPT [Packer et al., 2024] Image Credit: https://arxiv.org/pdf/2310.08560 Key Insight: Give the LLM tools to manage its own memory

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents MemGPT [Packer et al., 2024] Image Credit: https://arxiv.org/pdf/2310.08560 Key Insight: Give the LLM tools to manage its own memory

### P44 — MemGPT [Packer et al., 2024]

页面图：`slides/p044.png`（本地）｜飞书图文版 P044

> 讲义文字（节选）：CS329Z: Engineering AI Agents MemGPT [Packer et al., 2024] Image Credit: https://arxiv.org/pdf/2310.08560 Key Insight: Give the LLM tools to manage its own memory Vector Database String/Date Lookup Messages are FIFO

**出现 1 · [44:20](https://youtu.be/qh5tP6PBZ6U?t=2660)–44:50**（置信距离 4）

- **本页讲解**：[44:18] So the key insight in the memgpt paper [44:21] is to give the LLM tools to manage its own memory. [44:24] And so the way we are going to break this down [44:26] is we have this prompt here, the context window. [44:30] Oops, I wanted to talk about it first. [44:34] OK, so we have the context window [44:36] here, which has the system instructions. [44:38] Then the working context. [44:41] This is different, which is a bit confusing. [44:43] This is different than the working memory, [44:46] because by our definition, the working memory [44:48] is the entire context here.
- **页前语境**：[44:11] And as promised, I'm going to be talking about the memgpt paper. [44:15] So let's break down what's going on here.
- **页后语境**：[44:51] But this is the memory that we have access to read and write

**出现 2 · [44:54](https://youtu.be/qh5tP6PBZ6U?t=2694)–45:52**（置信距离 3）

- **本页讲解**：[44:51] But this is the memory that we have access to read and write [44:55] to as a way of thinking about working context in this paper. [44:59] And then we have a first in, first out cue. [45:01] And this is actually the conversation history. [45:04] So as we add a next turn, we ask the agent to do something. [45:08] It gets added to the FIFO queue. [45:10] And then once we start running out [45:12] of memory, our context window starts to get too long, [45:16] then the oldest messages will get evicted first. [45:19] And so we can break down what's going on here. [45:23] The messages are first in, first out. [45:25] Archival storage is for storing long-term facts and world …（另有 9 句）
- **页前语境**：[44:48] is the entire context here.
- **页后语境**：（无）

**出现 3 · [46:54](https://youtu.be/qh5tP6PBZ6U?t=2814)–47:08**（置信距离 3）

- **本页讲解**：[46:53] But the recall memory, if we go back here, [46:56] recall memory is strictly managed [46:57] by this queue manager that pulls the messages and puts [47:02] them into recall storage. [47:04] But you can have a function that says this [47:06] is something to save to archival storage.
- **页前语境**：（无）
- **页后语境**：[47:10] And so we also have some tools for searching.

**出现 4 · [49:34](https://youtu.be/qh5tP6PBZ6U?t=2974)–49:48**（置信距离 6）

- **本页讲解**：[49:32] Yeah, so the working context is just a piece of the context [49:36] here that we can call tools to read and write to. [49:39] Working memory, as I've been defining it before, [49:42] would be this whole block, which is just everything [49:44] that the model sees is considered [49:46] a part of its working memory. [49:48] Does that make sense?
- **页前语境**：[49:12] Yeah, every time you rewrite parts of your context, [49:14] you do invalidate the KV-cache and have to refresh that. [49:19] Any other questions? [49:23] Ah, yes. [49:25] You could differentiate working memory versus context. [49:28] Working memory is somewhere that's beyond the world.
- **页后语境**：[49:51] So the things that are not in context here that are memories [49:53] are like these storage units and stuff like that.

**出现 5 · [49:54](https://youtu.be/qh5tP6PBZ6U?t=2994)–50:00**（置信距离 6）

- **本页讲解**：[49:53] are like these storage units and stuff like that. [49:57] So this is not like this document [49:59] about who won the Nobel Prize and stuff
- **页前语境**：[49:48] Does that make sense? [49:51] So the things that are not in context here that are memories
- **页后语境**：[50:01] is not stored in context. [50:03] It's separately looked up and then later added [50:05] to the working context if it's useful. [50:08] Yeah, good question. [50:11] So some results on the MGBT.

### P45 — Memory Functions: Write/Replace

页面图：`slides/p045.png`（本地）｜飞书图文版 P045

> 讲义文字（节选）：CS329Z: Engineering AI Agents Memory Functions: Write/Replace Image Credit: https://arxiv.org/pdf/2310.08560 Working Context Write Working Context Replace Similar tools for archival memory, but not for recall memory.

**出现 1 · [45:52](https://youtu.be/qh5tP6PBZ6U?t=2752)–46:54**（置信距离 1）

- **本页讲解**：[45:50] So I'll show some examples of this. [45:53] First of all are some functions to write and replace [45:55] things in memory. [45:56] So remember, the working context is what we can actually [46:00] manipulate as a part of the context window for the agent. [46:05] So here we have this conversation, how was your day [46:09] today, fun. [46:11] My boyfriend James baked me a birthday cake. [46:13] Oh, wow, happy birthday. [46:13] It knows today's February 7th, based on the [46:16] system prompt likely. [46:18] So then it appends to the working context. …（另有 13 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P46 — Memory Functions: Search

页面图：`slides/p046.png`（本地）｜飞书图文版 P046

> 讲义文字（节选）：CS329Z: Engineering AI Agents Memory Functions: Search Image Credit: https://arxiv.org/pdf/2310.08560 Recall Storage Archival Storage No need to search working memory since it is in context.

**出现 1 · [47:12](https://youtu.be/qh5tP6PBZ6U?t=2832)–48:12**（置信距离 2）

- **本页讲解**：[47:10] And so we also have some tools for searching. [47:13] So we can recall from recall storage. [47:17] And so I'm going a little out of order [47:19] of the way the paper goes, because I [47:20] guess the big reveal is that they break up. [47:22] But here it says, did you do anything [47:24] to celebrate your birthday? [47:25] Yeah, we went to Six Flags. [47:26] It can search for Six Flags in its conversation history. [47:30] And then they see a conversation where James and they met at Six Flags. [47:36] So it's like, wow, it's so cute that you met James at Six Flags. [47:40] And then we also have recall from archival storage. …（另有 12 句）
- **页前语境**：[47:06] is something to save to archival storage.
- **页后语境**：[48:15] Any questions about kind of how MMPET works? [48:23] Yeah, question is, is there a name entity recognition [48:26] set that's hidden? [48:28] To my knowledge, no. [48:29] Actually, you can use something like BM25 or like [48:32] exact string matching.

### P47 — MemGPT Results

页面图：`slides/p047.png`（本地）｜飞书图文版 P047

> 讲义文字（节选）：CS329Z: Engineering AI Agents MemGPT Results Slide Credit: CS224N

**出现 1 · [50:12](https://youtu.be/qh5tP6PBZ6U?t=3012)–51:00**（置信距离 1）

- **本页讲解**：[50:11] So some results on the MGBT. [50:13] As you can see, they tested several different models [50:15] and found that once you added the memory, [50:20] it was able to do better on this deep memory retrieval benchmark. [50:24] And interestingly and importantly, [50:27] when you typically retrieve more documents using RAG [50:31] and stuff like that, it degrades the context for the model. [50:35] But by letting the model use tools to run its own memory, [50:40] you can argue if this is a little bit of a confusing [50:43] figure or not. [50:43] But they don't specify a number of documents [50:46] retrieved because they just let the tools do the decisions …（另有 6 句）
- **页前语境**：[49:59] about who won the Nobel Prize and stuff [50:01] is not stored in context. [50:03] It's separately looked up and then later added [50:05] to the working context if it's useful. [50:08] Yeah, good question.
- **页后语境**：[51:02] retrieved and other things that you would normally [51:04] about. [51:06] Any questions there? [51:09] If not, then I'm going to briefly, [51:11] this one is more of like I wanted to motivate it,

### P48 — MemoryOS [Kang et al., 2025]

页面图：`slides/p048.png`（本地）｜飞书图文版 P048

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2506.06326 MemoryOS [Kang et al., 2025]

**出现 1 · [51:12](https://youtu.be/qh5tP6PBZ6U?t=3072)–51:24**（置信距离 3）

- **本页讲解**：[51:11] this one is more of like I wanted to motivate it, [51:13] but I'm not planning to go in super depth on memory OS here. [51:17] But I wanted to show that there's other ways that people [51:19] are thinking about how to do this tiered hierarchy of memory. [51:23] So in this paper, they define a short-term memory,
- **页前语境**：[51:00] by increasing the number of documents [51:02] retrieved and other things that you would normally [51:04] about. [51:06] Any questions there? [51:09] If not, then I'm going to briefly,
- **页后语境**：（无）

**出现 2 · [51:30](https://youtu.be/qh5tP6PBZ6U?t=3090)–52:06**（置信距离 3）

- **本页讲解**：[51:29] And really, the way that it moves between them [51:32] is you have the agent working. [51:34] It pushes old messages to the short-term memory. [51:38] And then, eventually, it goes in this first-in, first-out queue. [51:42] And eventually, it decides if it needs to insert its own medium-term memory. [51:46] And so it does some analysis over that, edits the memory, [51:49] saves some of the top most useful ones to the stream. [51:53] And then, if it's above a certain value of how often people [51:58] are accessing these memories, then it also [52:00] stores it to this long-term persona memory. [52:03] So you can read the paper for details here, [52:06] but the idea is we have these tiers of memory,
- **页前语境**：（无）
- **页后语境**：（无）

### P49 — MemoryOS [Kang et al., 2025]

页面图：`slides/p049.png`（本地）｜飞书图文版 P049

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2506.06326 MemoryOS [Kang et al., 2025] Short Term  Memory Medium Term  Memory Long Term  Persona Memory

**出现 1 · [51:24](https://youtu.be/qh5tP6PBZ6U?t=3084)–51:30**（置信距离 2）

- **本页讲解**：[51:23] So in this paper, they define a short-term memory, [51:26] a medium-term memory, and a long-term persona memory. [51:29] And really, the way that it moves between them
- **页前语境**：（无）
- **页后语境**：（无）

**出现 2 · [52:06](https://youtu.be/qh5tP6PBZ6U?t=3126)–52:16**（置信距离 1）

- **本页讲解**：[52:06] but the idea is we have these tiers of memory, [52:08] and then you can move from one tier to the next, [52:10] depending on how much you're accessing that memory. [52:13] So this is kind of another tiered structure. [52:15] Yeah, any questions there?
- **页前语境**：（无）
- **页后语境**：[52:18] Yes, I can try to answer. [52:21] I was late in the field, what is the most [52:23] common way to look for accuracy metrics? [52:25] Because I assume there's a trade-off picture for skew [52:28] like a wafer frame here. [52:30] Yeah, great question. [52:32] So the question is like, what's the standard way of reporting performance of some of these

**出现 3 · [53:54](https://youtu.be/qh5tP6PBZ6U?t=3234)–54:06**（置信距离 2）

- **本页讲解**：[53:52] I think that's one distinction that is good. [53:55] The other is, what is actually doing the memory management? [53:58] So here you have this whole workflow that [54:00] analyzes how many things were used across traces, [54:02] and that's what makes the decision. [54:03] Whereas in memgbt, it was a lot simpler. [54:05] It was like the LLM itself says this goes to archival storage.
- **页前语境**：[53:34] So the main difference between this paper and MemGPT [53:40] is that you have three tiers there, [53:42] and you just have two tiers there. [53:44] I think the main difference, so the question [53:46] is, is the main difference that there's three tiers here [53:48] and two tiers there? [53:49] Actually, I think an even more important distinction,
- **页后语境**：[54:09] I guess the recall storage was based on just the FIFO queue. [54:13] But things like decisions about what to store to long-term memory [54:16] and how to manipulate its own context were all decided by the model. [54:19] Whereas here, it's like this behind-the-scenes system [54:22] that's making some of those decisions, like a question. [54:25] Any other questions?

### P50 — Pattern 3: Reflective Memory

页面图：`slides/p050.png`（本地）｜飞书图文版 P050

> 讲义文字（节选）：CS329Z: Engineering AI Agents Pattern 3: Reflective Memory  Consolidation

**出现 1 · [54:28](https://youtu.be/qh5tP6PBZ6U?t=3268)–54:34**（置信距离 7）

- **本页讲解**：[54:28] And let's move on to pattern three, which is reflective memory consolidation. [54:34] So a quick refresher, but we're not going to talk about it for very long, is reflection.
- **页前语境**：[54:05] It was like the LLM itself says this goes to archival storage. [54:09] I guess the recall storage was based on just the FIFO queue. [54:13] But things like decisions about what to store to long-term memory [54:16] and how to manipulate its own context were all decided by the model. [54:19] Whereas here, it's like this behind-the-scenes system [54:22] that's making some of those decisions, like a question. [54:25] Any other questions? [54:27] Cool.
- **页后语境**：（无）

### P51 — Refresher: Reflexion [Shinn et al., 2023]

页面图：`slides/p051.png`（本地）｜飞书图文版 P051

> 讲义文字（节选）：CS329Z: Engineering AI Agents Refresher: Reflexion [Shinn et al., 2023] Image Credit: https://arxiv.org/pdf/2303.11366

**出现 1 · [54:34](https://youtu.be/qh5tP6PBZ6U?t=3274)–54:54**（置信距离 1）

- **本页讲解**：[54:34] So a quick refresher, but we're not going to talk about it for very long, is reflection. [54:38] So if you remember, we talked about this paper now twice. [54:42] So I'll go quite quick, but we take actions on the environment, we get our trajectories, [54:46] we evaluate them, we reflect on it, and we store it to experience. [54:49] And so now we can update the memory of the model based on these experiences that we've [54:53] reflected on.
- **页前语境**：（无）
- **页后语境**：（无）

### P52 — Refresher: Importance of Reflecting

页面图：`slides/p052.png`（本地）｜飞书图文版 P052

> 讲义文字（节选）：CS329Z: Engineering AI Agents Refresher: Importance of Reflecting Image Credit: https://arxiv.org/pdf/2303.11366

**出现 1 · [54:54](https://youtu.be/qh5tP6PBZ6U?t=3294)–55:14**（置信距离 2）

- **本页讲解**：[54:53] reflected on. [54:55] And I talked about this last time, but the reflection step itself was important. [54:59] So this was episodic memory. [55:02] And you can see just putting all of the old traces into the context window was not as [55:08] good as putting the reflections on why the traces were useful into the context window.
- **页前语境**：（无）
- **页后语境**：[55:14] So now to talk about some papers that maybe you're less familiar with, because we haven't [55:18] talked about them as much. [55:19] Although, I think Dee did mention this in the first lecture, but generative agents.

### P53 — Generative Agents [Park et al., 2023]

页面图：`slides/p053.png`（本地）｜飞书图文版 P053

> 讲义文字（节选）：CS329Z: Engineering AI Agents Generative Agents [Park et al., 2023] Image Credit: https://arxiv.org/pdf/2304.03442

**出现 1 · [55:22](https://youtu.be/qh5tP6PBZ6U?t=3322)–55:56**（置信距离 1）

- **本页讲解**：[55:19] Although, I think Dee did mention this in the first lecture, but generative agents. [55:23] So this is like a very, this is actually an HCI paper. [55:26] So you can see, you can tell right away [55:28] that the figures are really pretty [55:29] and there's lots of exciting stuff going on. [55:32] But basically the idea was like, [55:34] let's simulate these generative agents [55:37] that will have sort of a working history [55:39] of their interactions with other agents. [55:41] They can have goals and take actions within this world. [55:44] And I believe the main storyline in the paper [55:47] is that this Isabella agent …（另有 4 句）
- **页前语境**：[55:14] So now to talk about some papers that maybe you're less familiar with, because we haven't [55:18] talked about them as much.
- **页后语境**：（无）

### P54 — Generative Agents [Park et al., 2023]

页面图：`slides/p054.png`（本地）｜飞书图文版 P054

> 讲义文字（节选）：CS329Z: Engineering AI Agents Generative Agents [Park et al., 2023] Image Credit: https://arxiv.org/pdf/2304.03442

**出现 1 · [55:56](https://youtu.be/qh5tP6PBZ6U?t=3356)–56:32**（置信距离 3）

- **本页讲解**：[55:55] that they use in the paper. [55:58] So you have a memory stream, which I'll show you in a second, [56:01] is the episodic memory. [56:02] I actually showed it at the beginning of the lecture. [56:04] But we have all of our perceptions and observations [56:07] get added to the memory stream. [56:09] And we can retrieve memories from the memory stream. [56:12] But working on top of the retrieved memories, [56:14] we can actually create plans and decide [56:17] how we're going to act for a day or something like that [56:19] As these agents, we can also make reflections [56:22] on what has happened, and all of this …（另有 4 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P55 — Generative Agents [Park et al., 2023]

页面图：`slides/p055.png`（本地）｜飞书图文版 P055

> 讲义文字（节选）：CS329Z: Engineering AI Agents Generative Agents [Park et al., 2023] Image Credit: https://arxiv.org/pdf/2304.03442

**出现 1 · [56:32](https://youtu.be/qh5tP6PBZ6U?t=3392)–57:34**（置信距离 2）

- **本页讲解**：[56:32] And so here's an example. [56:34] We have our memory stream where all of these details [56:36] are about what's going on in Isabella's day. [56:40] And then we ask the question. [56:43] And maybe another agent asks this question or something [56:46] like that, you can imagine. [56:47] And it says, what are you looking forward to most right now? [56:50] And it retrieves based on, this is a reflection, I believe. [56:57] Isabella is excited to be planning a Valentine's Day [56:59] party. [57:00] And so it determined that this was quite recent, important, [57:04] and relevant. …（另有 12 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P56 — Generative Agents [Park et al., 2023]

页面图：`slides/p056.png`（本地）｜飞书图文版 P056

> 讲义文字（节选）：CS329Z: Engineering AI Agents Generative Agents [Park et al., 2023] Image Credit: https://arxiv.org/pdf/2304.03442

**出现 1 · [57:34](https://youtu.be/qh5tP6PBZ6U?t=3454)–58:08**（置信距离 2）

- **本页讲解**：[57:32] but also reflections on that log. [57:35] And just to kind of drive home the importance [57:38] of this reflection, they ran an ablation. [57:40] And so they were looking at if you run the full architecture [57:44] versus no reflection versus no planning, observation. [57:47] And then human crowd worker, which I believe what they did [57:50] is had somebody, this may be kind of a fun task, [57:52] but working in the environment, [57:54] playing one of the agents and stuff like that. [57:56] And they showed that essentially the reflection [57:59] was one of the key components to making the agent [58:02] get this true skill rank, …（另有 1 句）
- **页前语境**：（无）
- **页后语境**：[58:08] So any questions about that? [58:10] Otherwise, I'll start talking about memory maintenance, [58:12] which is the last pattern I wanted to dive into today. [58:18] Cool, then let's talk about memory maintenance. [58:20] I think this is actually like a very active research area [58:24] and this one I think is pretty particularly interesting. [58:26] So the first paper I wanna talk about is sleep time compute

### P57 — Pattern 4: Memory Maintenance

页面图：`slides/p057.png`（本地）｜飞书图文版 P057

> 讲义文字（节选）：CS329Z: Engineering AI Agents Pattern 4: Memory Maintenance

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Pattern 4: Memory Maintenance

### P58 — Sleep Time Compute [Lin et al., 2025]

页面图：`slides/p058.png`（本地）｜飞书图文版 P058

> 讲义文字（节选）：CS329Z: Engineering AI Agents Sleep Time Compute [Lin et al., 2025] Image Credit: https://arxiv.org/pdf/2504.13171

**出现 1 · [58:40](https://youtu.be/qh5tP6PBZ6U?t=3520)–60:04**（置信距离 3）

- **本页讲解**：[58:39] but let's talk about the method. [58:41] So here we have a raw context, which [58:45] is a question that the user asked the agent. [58:47] And so we could say, a juggler can juggle 800 balls. [58:51] A quarter of them are tennis balls, [58:53] and half of those are indigo. [58:54] Which one-tenth of those are marked? [58:57] And so they have this conversation about this problem. [59:01] And then in the normal condition later, [59:06] then you can start asking the LOM questions about this. [59:10] So we ask, how many marked indigo tennis balls are there? [59:13] And the LM starts reasoning. …（另有 25 句）
- **页前语境**：[58:18] Cool, then let's talk about memory maintenance. [58:20] I think this is actually like a very active research area [58:24] and this one I think is pretty particularly interesting. [58:26] So the first paper I wanna talk about is sleep time compute [58:30] and I'm at least a big fan of the idea of this. [58:34] I think you can debate if it's fair to call it sleeping. [58:37] I think some people criticize it based on that
- **页后语境**：[60:06] Obviously, you don't know what the questions [60:07] are going to be. [60:08] So if you did, then this is very obvious. [60:11] I should answer these questions. [60:12] But you don't know what the user's going to ask. [60:14] So the actual challenge is figuring out what to reason over. [60:18] And obviously, this is expensive because you're just [60:21] reasoning over as many things that you can brainstorm. [60:23] And you don't know that it'll ever actually matter.

**出现 2 · [60:28](https://youtu.be/qh5tP6PBZ6U?t=3628)–60:34**（置信距离 3）

- **本页讲解**：[60:27] And the way that this example is not about memory so much. [60:31] I mean, you can kind of argue it's memory. [60:32] But I think there's ways to connect it to memory
- **页前语境**：[60:07] are going to be. [60:08] So if you did, then this is very obvious. [60:11] I should answer these questions. [60:12] But you don't know what the user's going to ask. [60:14] So the actual challenge is figuring out what to reason over. [60:18] And obviously, this is expensive because you're just [60:21] reasoning over as many things that you can brainstorm. [60:23] And you don't know that it'll ever actually matter. [60:25] But this is kind of an interesting idea.
- **页后语境**：（无）

### P59 — Sleep Time Compute [Lin et al., 2025]

页面图：`slides/p059.png`（本地）｜飞书图文版 P059

> 讲义文字（节选）：CS329Z: Engineering AI Agents Sleep Time Compute [Lin et al., 2025] Image Credit: https://www.letta.com/blog/sleep-time-compute/

**出现 1 · [60:34](https://youtu.be/qh5tP6PBZ6U?t=3634)–61:40**（置信距离 6）

- **本页讲解**：[60:32] But I think there's ways to connect it to memory [60:34] that I'll show you. [60:36] So this is an example from the blog post [60:38] associated with the paper. [60:41] And so here's the original context. [60:43] These are semantic memories as we've been describing them. [60:46] We have the user's name is Chad. [60:48] Chad likes blue. [60:49] Chad likes red more than blue. [60:50] Chad likes gray the most. [60:51] Chad hates green. [60:52] So this is obviously a toy example. …（另有 18 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P60 — Sleep Time Compute [Lin et al., 2025]

页面图：`slides/p060.png`（本地）｜飞书图文版 P060

> 讲义文字（节选）：CS329Z: Engineering AI Agents Sleep Time Compute [Lin et al., 2025] Image Credit: https://arxiv.org/pdf/2504.13171

**出现 1 · [61:40](https://youtu.be/qh5tP6PBZ6U?t=3700)–62:14**（置信距离 7）

- **本页讲解**：[61:39] And so they show in the paper, [61:41] this is on Amy, which is a math benchmark. [61:44] So not as much about this like agent memory setting. [61:48] Again, this is kind of back to the math computation setting. [61:51] You can see test time tokens. [61:53] So they do not in this figure count sleep time tokens. [61:55] So you can imagine it's way more expensive actually. [61:58] But when you actually ask the question, [62:00] how many tokens do you need to spend to answer it? [62:02] You can see how much is gained from using this sleep time compute [62:06] versus just sampling a bunch of times and doing pass at k. [62:09] So you can see there's a lot of benefit …（另有 1 句）
- **页前语境**：（无）
- **页后语境**：[62:15] Any questions about this idea of sleep time [62:18] compute and memory consolidation? [62:19] Yes. [62:20] Is it actually like? [62:25] That's a good question. [62:26] The question is, is it more accurate or is it just quicker? [62:29] I think that it depends.

**出现 2 · [62:30](https://youtu.be/qh5tP6PBZ6U?t=3750)–62:52**（置信距离 7）

- **本页讲解**：[62:29] I think that it depends. [62:31] I mean, you can even see from this figure, [62:32] There's a few cases where it does outperform and this looks like it's coming to level off. [62:38] But I mean, I imagine it can't really be more accurate because the gold thing to do would [62:47] be to ask the question itself and then reason over that for a really long period of time.
- **页前语境**：[62:11] to doing this offline reasoning over the context. [62:15] Any questions about this idea of sleep time [62:18] compute and memory consolidation? [62:19] Yes. [62:20] Is it actually like? [62:25] That's a good question. [62:26] The question is, is it more accurate or is it just quicker?
- **页后语境**：[62:52] So theoretically, I don't think it could be more accurate if you spent as much time [62:57] on test time compute as you spent on sleep time compute, if that makes sense. [63:02] But the intention is really to make it snappier. [63:05] And there are, in the practical regime, [63:09] it could be more accurate. [63:10] Because let's say you have to answer a user question,

**出现 3 · [63:46](https://youtu.be/qh5tP6PBZ6U?t=3826)–63:52**（置信距离 8）

- **本页讲解**：[63:45] don't want to say this with a full confidence, [63:47] but I don't think they gave it tools or anything like that. [63:49] It was just reasoning. [63:50] But you could imagine some sort of sleep time agent [63:52] that can do things becomes sort of like a safety question
- **页前语境**：[63:23] I want to go back to what can be done in the same time. [63:27] Compute, for example, if it has access to certain data, [63:30] it starts running some models or clustering the data or something? [63:34] Or is there a limit on just a simple task? [63:36] Yeah, that's a good question. [63:38] The question is, is there a limit on what [63:39] it can do in sleep time compute? [63:41] I think in this paper, to mine, I
- **页后语境**：[63:55] then, what is your agent doing behind the scenes [63:57] when you're not watching? [63:59] But yeah, it's a good question. [64:00] Yeah, I think that's maybe the best answer I have for you. [64:03] Yes. [64:05] What counts as one single unit of memory? [64:11] Usually this kind of helped me reflect back to the previous paper

### P61 — A-Mem: Agentic Memory for LLM Agents [Xu et al., 2025]

页面图：`slides/p061.png`（本地）｜飞书图文版 P061

> 讲义文字（节选）：CS329Z: Engineering AI Agents A-Mem: Agentic Memory for LLM Agents [Xu et al., 2025] Image Credit: https://arxiv.org/pdf/2502.12110 Key Idea: Build an Agent just for Memory Management

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents A-Mem: Agentic Memory for LLM Agents [Xu et al., 2025] Image Credit: https://arxiv.org/pdf/2502.12110 Key Idea: Build an Agent just for Memory Managem

### P62 — A-Mem: Agentic Memory for LLM Agents [Xu et al., 2025]

页面图：`slides/p062.png`（本地）｜飞书图文版 P062

> 讲义文字（节选）：CS329Z: Engineering AI Agents A-Mem: Agentic Memory for LLM Agents [Xu et al., 2025] Image Credit: https://arxiv.org/pdf/2502.12110

**出现 1 · [65:34](https://youtu.be/qh5tP6PBZ6U?t=3934)–66:02**（置信距离 1）

- **本页讲解**：[65:34] And so in the interest of time, maybe I won't talk so [65:37] much about the method here. [65:38] But the idea here is that we can draw links between [65:42] memories, evolve our memories, iterate on our memories. [65:46] And we can decide what gets stored. [65:49] And we actually have an agent whose whole job is memory [65:52] management, so that when we ask a question later, the [65:55] agent can get us the response that we need. [65:58] And so this is why I categorize this under memory management. [66:01] And this mem0 paper is quite similar in this idea
- **页前语境**：[65:14] And so here you see traditional memory. [65:17] And what they're kind of pointing out to here is [65:20] memgbt, where it's like the LLM agent has the ability to [65:23] write and read its own memory with tools or some things. [65:27] I mean, it doesn't have to be a memgbt. [65:28] This is like a lot of agents. [65:30] But they say, what if we had an agent managing our memory?
- **页后语境**：（无）

### P63 — Mem0 [Chhikara et al., 2025]

页面图：`slides/p063.png`（本地）｜飞书图文版 P063

> 讲义文字（节选）：CS329Z: Engineering AI Agents Mem0 [Chhikara et al., 2025] Image Credit: https://arxiv.org/pdf/2504.19413

**出现 1 · [66:02](https://youtu.be/qh5tP6PBZ6U?t=3962)–66:22**（置信距离 6）

- **本页讲解**：[66:01] And this mem0 paper is quite similar in this idea [66:04] of having a workflow manage the memory. [66:08] So you can see we have our messages [66:10] between the user and the assistant. [66:12] We extract out some details from them, [66:15] and we can update our memory, where [66:18] we have these add, update, delete, no ops. [66:21] And essentially, what's happening behind the scenes
- **页前语境**：（无）
- **页后语境**：（无）

### P64 — Mem0 [Chhikara et al., 2025]

页面图：`slides/p064.png`（本地）｜飞书图文版 P064

> 讲义文字（节选）：CS329Z: Engineering AI Agents Mem0 [Chhikara et al., 2025] Image Credit: https://arxiv.org/pdf/2504.19413 A background memory workflow detects conflicts and automatically updates memories. Four memory actions to resolve: ADD, UPDATE, DELETE, and NOOP

**出现 1 · [66:22](https://youtu.be/qh5tP6PBZ6U?t=3982)–66:48**（置信距离 7）

- **本页讲解**：[66:21] And essentially, what's happening behind the scenes [66:24] is we have an entity extractor and a relationship [66:27] generator from all the things we find in the message. [66:30] And this works with the ZEP knowledge graph [66:31] that I talked about earlier, where we can detect conflicts [66:34] and resolve them with updates. [66:36] And so we keep our knowledge graph constantly up to date [66:39] and keep updating it and iterating on it [66:41] in order to make sure that everything is up to date [66:45] with the latest from the conversations. [66:48] So just to recap, maybe you can save this picture
- **页前语境**：（无）
- **页后语境**：（无）

### P65 — Recap

页面图：`slides/p065.png`（本地）｜飞书图文版 P065

> 讲义文字（节选）：CS329Z: Engineering AI Agents Recap

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Recap

### P66 — Recap

页面图：`slides/p066.png`（本地）｜飞书图文版 P066

> 讲义文字（节选）：CS329Z: Engineering AI Agents Recap

**出现 1 · [66:48](https://youtu.be/qh5tP6PBZ6U?t=4008)–67:04**（置信距离 3）

- **本页讲解**：[66:48] So just to recap, maybe you can save this picture [66:51] to read offline because all of those move on. [66:54] But basically, these are the combinations of what does each of these store, [66:58] when it writes, when it reads, what is the main trade-off. [67:00] This is kind of like a high-level overview of everything we just talked about.
- **页前语境**：（无）
- **页后语境**：（无）

### P67 — Evaluating Agent Memory

页面图：`slides/p067.png`（本地）｜飞书图文版 P067

> 讲义文字（节选）：CS329Z: Engineering AI Agents Evaluating Agent Memory Motivation Memory Types Architectures Evaluation Challenges

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Evaluating Agent Memory Motivation Memory Types Architectures Evaluation Challenges

### P68 — Desiderata

页面图：`slides/p068.png`（本地）｜飞书图文版 P068

> 讲义文字（节选）：CS329Z: Engineering AI Agents Desiderata • Realistic: Both the memory source (haystack) and the  queries should reflect real scenarios.  • Long-Context: No need to benchmark memory on  short conversations.  • Challenging: If the benchmark is too easy it won’t  distinguish failures of systems.  • Ver

**出现 1 · [67:12](https://youtu.be/qh5tP6PBZ6U?t=4032)–67:36**（置信距离 2）

- **本页讲解**：[67:09] So these are going to be some benchmarks. [67:12] And so some desiderata. [67:14] We care that these agent benchmarks are realistic. [67:18] So the memory source, the haystack, and also the queries [67:21] should reflect real usage. [67:24] We care that its long context requires memory, [67:26] because if it's not long enough, then we're not really benchmarking memory [67:29] at all. [67:30] We care that they're challenging, and we care that they're verifiable, [67:34] and we know when the system is correct. [67:36] So these are the four that we'll talk about,
- **页前语境**：（无）
- **页后语境**：（无）

### P69 — Overview

页面图：`slides/p069.png`（本地）｜飞书图文版 P069

> 讲义文字（节选）：CS329Z: Engineering AI Agents Overview • LoCoMo: Multi-task benchmark over many long simulated  conversations with agents role-playing as users.  • PersonaMem: Personal preference based multiple choice over many  simulated user conversations with evolving preferences.  • LongMemEval-v2: Web agent tr

**出现 1 · [67:36](https://youtu.be/qh5tP6PBZ6U?t=4056)–67:44**（置信距离 4）

- **本页讲解**：[67:36] So these are the four that we'll talk about, [67:38] but maybe I will especially focus on memory arena, [67:41] because I think that one's pretty particularly high quality.
- **页前语境**：（无）
- **页后语境**：（无）

### P70 — LoCoMo [Maharana et al., 2024]

页面图：`slides/p070.png`（本地）｜飞书图文版 P070

> 讲义文字（节选）：CS329Z: Engineering AI Agents LoCoMo [Maharana et al., 2024] Evaluating Very Long-Term Conversational Memory of LLM Agents

**出现 1 · [67:44](https://youtu.be/qh5tP6PBZ6U?t=4064)–67:52**（置信距离 4）

- **本页讲解**：[67:41] because I think that one's pretty particularly high quality. [67:45] So the first one is LocoMo, which is evaluating [67:48] long-term conversational memory of LLM agents. [67:51] And what they do in this is they have conversations
- **页前语境**：（无）
- **页后语境**：（无）

### P71 — LoCoMo [Maharana et al., 2024]

页面图：`slides/p071.png`（本地）｜飞书图文版 P071

> 讲义文字（节选）：CS329Z: Engineering AI Agents LoCoMo [Maharana et al., 2024] Image Credit: https://aclanthology.org/2024.acl-long.747.pdf

**出现 1 · [67:52](https://youtu.be/qh5tP6PBZ6U?t=4072)–68:24**（置信距离 3）

- **本页讲解**：[67:51] And what they do in this is they have conversations [67:55] between simulated users. [67:56] So they actually use the generative agents paper [67:58] that I showed you earlier with Isabella and her Valentine's [68:00] party. [68:01] And they simulate a bunch of conversations between agents. [68:04] And then they have these long 16,000 token conversations [68:08] over several days. [68:10] And then they ask questions about these memories [68:13] from these conversations. [68:14] So it's like, in the conversation, [68:16] they said, last night, we celebrated my daughter's …（另有 3 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P72 — Constructing LoCoMo

页面图：`slides/p072.png`（本地）｜飞书图文版 P072

> 讲义文字（节选）：CS329Z: Engineering AI Agents Constructing LoCoMo Image Credit: https://aclanthology.org/2024.acl-long.747.pdf Uses the “Generative  Agents” Architecture.

**出现 1 · [68:24](https://youtu.be/qh5tP6PBZ6U?t=4104)–68:44**（置信距离 5）

- **本页讲解**：[68:21] It's their daughter, and they have all of these different tasks. [68:24] So like I said, they use the generative agents architecture. [68:27] They simulate agents. [68:29] They have events that go on in their lives, [68:31] and they have these long-running sessions. [68:33] And then later, they have a human come in and edit it [68:35] and make sure everything's consistent, [68:37] and there was no hallucinations from the agents pulling things [68:41] that weren't true to that persona.
- **页前语境**：（无）
- **页后语境**：（无）

### P73 — LoCoMo RAG Results

页面图：`slides/p073.png`（本地）｜飞书图文版 P073

> 讲义文字（节选）：CS329Z: Engineering AI Agents LoCoMo RAG Results Image Credit: https://aclanthology.org/2024.acl-long.747.pdf Even when models get the right memories they can’t always use them.

**出现 1 · [68:44](https://youtu.be/qh5tP6PBZ6U?t=4124)–69:20**（置信距离 2）

- **本页讲解**：[68:41] that weren't true to that persona. [68:44] And so the finding in the paper, [68:48] mainly this is a benchmark that gets reused quite a bit, [68:50] But the finding in the paper itself that I found interesting [68:53] is they were finding that even when the models get the right [68:56] memories, they can't always use them. [68:58] So the way I wanted to point out this table is just this [69:01] is recall accuracy. [69:02] So this is recalling the correct part of the [69:04] conversation. [69:05] And you can see that once we have high recall accuracy, by [69:10] searching over 50 different observations stored to …（另有 4 句）
- **页前语境**：（无）
- **页后语境**：[69:22] that LMs handle the memory. [69:25] I wanted to argue that this is somewhat realistic, but

### P74 — LoCoMo Properties

页面图：`slides/p074.png`（本地）｜飞书图文版 P074

> 讲义文字（节选）：CS329Z: Engineering AI Agents LoCoMo Properties • Realistic: Simulated Conversations between users is not exactly what  we care about agents retrieving from.  • Long-Context: 16.6k tokens per conversation  • Challenging: Multi-task, adversarial  • Verifiable: Question Answering has ground truth 🟨 🟨 

**出现 1 · [69:26](https://youtu.be/qh5tP6PBZ6U?t=4166)–70:00**（置信距离 5）

- **本页讲解**：[69:25] I wanted to argue that this is somewhat realistic, but [69:28] simulated conversations between users is not really [69:30] what we care about agents retrieving from. [69:33] It's somewhat long context, but we'll talk about some [69:35] benchmarks that are really long context in a moment. [69:38] It's pretty challenging. [69:39] They have some adversarial tasks. [69:42] And it is verifiable, because they do question answering [69:45] with a ground truth answer. [69:48] So let me talk about now personumem. [69:51] So people have multiple conversations, [69:54] and their preferences change over time. …（另有 3 句）
- **页前语境**：[69:20] So this is kind of pointing out some problems with the ways [69:22] that LMs handle the memory.
- **页后语境**：（无）

### P75 — PersonaMem [Jiang et al., 2025]

页面图：`slides/p075.png`（本地）｜飞书图文版 P075

> 讲义文字（节选）：CS329Z: Engineering AI Agents PersonaMem [Jiang et al., 2025]

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents PersonaMem [Jiang et al., 2025]

### P76 — PersonaMem [Jiang et al., 2025]

页面图：`slides/p076.png`（本地）｜飞书图文版 P076

> 讲义文字（节选）：CS329Z: Engineering AI Agents PersonaMem [Jiang et al., 2025] Image Credit: https://arxiv.org/pdf/2504.14225

**出现 1 · [70:02](https://youtu.be/qh5tP6PBZ6U?t=4202)–70:28**（置信距离 3）

- **本页讲解**：[70:00] And so this is the idea of personumem. [70:02] And then the idea here is, OK, we have a user persona [70:06] that we generate, and we pull this [70:08] from a database of all of these user personas. [70:11] And we have multi-session interaction histories. [70:14] So this is the example I showed earlier of Italian food. [70:16] Then they get allergic to gluten, and so they want [70:18] Mediterranean food now. [70:20] And so we have a multiple choice quiz that has multiple [70:23] answers that are potentially correct, and we have the [70:26] model select which answer it should give.
- **页前语境**：（无）
- **页后语境**：[70:29] And so I think one thing that would be useful to show is an

### P77 — PersonaMem [Jiang et al., 2025]

页面图：`slides/p077.png`（本地）｜飞书图文版 P077

> 讲义文字（节选）：CS329Z: Engineering AI Agents PersonaMem [Jiang et al., 2025] Image Credit: https://arxiv.org/pdf/2504.14225

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents PersonaMem [Jiang et al., 2025] Image Credit: https://arxiv.org/pdf/2504.14225

### P78 — PersonaMem [Jiang et al., 2025]

页面图：`slides/p078.png`（本地）｜飞书图文版 P078

> 讲义文字（节选）：CS329Z: Engineering AI Agents PersonaMem [Jiang et al., 2025]

**出现 1 · [70:30](https://youtu.be/qh5tP6PBZ6U?t=4230)–71:12**（置信距离 4）

- **本页讲解**：[70:29] And so I think one thing that would be useful to show is an [70:34] example from the data set. [70:35] So here we have the user enjoys making music with [70:38] software is something you could ascertain from their [70:40] earlier conversations. [70:42] And then they say, I recently attended an event [70:44] where there was a unique blend of modern beats with [70:46] specific sounds and the answer the model is expected to say is it's great to see [70:50] such innovative approaches in music since you like producing music with [70:53] software this must have been quite interesting but they have all of these [70:56] distractors where it's like talking about an art exhibition instead or I [71:00] think it says you dislike anything involving music production which is …（另有 2 句）
- **页前语境**：[70:26] model select which answer it should give.
- **页后语境**：（无）

### P79 — PersonaMem [Jiang et al., 2025] · Memory/RAG are essential, and Mem0 helps with 

页面图：`slides/p079.png`（本地）｜飞书图文版 P079

> 讲义文字（节选）：CS329Z: Engineering AI Agents PersonaMem [Jiang et al., 2025] Image Credit: https://arxiv.org/pdf/2504.14225 Memory/RAG are essential, and Mem0 helps with preference evolution/recent preferences

**出现 1 · [71:12](https://youtu.be/qh5tP6PBZ6U?t=4272)–71:26**（置信距离 3）

- **本页讲解**：[71:08] generic response so you're expected to personalize properly and so in this [71:14] paper, they show that memory and rag were essential to perform properly well on it. [71:19] And then mem0, remember that knowledge graph updating and editing, was important for preference [71:24] evolution over time.
- **页前语境**：（无）
- **页后语境**：（无）

### P80 — PersonaMem Properties

页面图：`slides/p080.png`（本地）｜飞书图文版 P080

> 讲义文字（节选）：CS329Z: Engineering AI Agents PersonaMem Properties • Realistic: Simulated Conversations between user and agents is better  but multiple choice questions are not a realistic representation of  how agents will need to use the information.  • Long-Context: Up to almost 1M tokens in a conversation  • C

**出现 1 · [71:26](https://youtu.be/qh5tP6PBZ6U?t=4286)–71:46**（置信距离 3）

- **本页讲解**：[71:24] evolution over time. [71:27] And so I would say that this is getting to be slightly more realistic. [71:29] It's a user talking to an agent instead of a user talking to a user. [71:34] And it's much longer context. [71:36] But the questions are all multiple choice questions. [71:39] So it's maybe not the hardest benchmark. [71:42] And so the next thing is, what if we could have memory over agent trajectories? [71:45] And so that's long-mem eval.
- **页前语境**：（无）
- **页后语境**：[71:47] I think I'll skip this one to talk about they just had web agents,

### P81 — LongMemEval-v2 [Wu et al., 2026]

页面图：`slides/p081.png`（本地）｜飞书图文版 P081

> 讲义文字（节选）：CS329Z: Engineering AI Agents LongMemEval-v2 [Wu et al., 2026]

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents LongMemEval-v2 [Wu et al., 2026]

### P82 — LongMemEval-v2 [Wu et al., 2026]

页面图：`slides/p082.png`（本地）｜飞书图文版 P082

> 讲义文字（节选）：CS329Z: Engineering AI Agents LongMemEval-v2 [Wu et al., 2026] Image Credit: https://arxiv.org/pdf/2605.12493

**出现 1 · [71:48](https://youtu.be/qh5tP6PBZ6U?t=4308)–71:54**（置信距离 5）

- **本页讲解**：[71:47] I think I'll skip this one to talk about they just had web agents, [71:51] and they asked questions about what the web agents did. [71:53] But I think I want to spend a second to talk about what
- **页前语境**：[71:45] And so that's long-mem eval.
- **页后语境**：[72:00] if we want to test agents on solving realistic, diverse problems [72:03] rather than multiple choice. [72:04] And that's where memory arena comes in. [72:06] And in this benchmark, they want to evaluate the memory agent environment [72:10] loop. [72:11] And so, essentially, as the agent takes actions, [72:13] it gets feedback from the environment,

### P83 — LongMemEval-v2 [Wu et al., 2026]

页面图：`slides/p083.png`（本地）｜飞书图文版 P083

> 讲义文字（节选）：CS329Z: Engineering AI Agents LongMemEval-v2 [Wu et al., 2026] Image Credit: https://arxiv.org/pdf/2605.12493

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents LongMemEval-v2 [Wu et al., 2026] Image Credit: https://arxiv.org/pdf/2605.12493

### P84 — LongMemEval-v2 Construction

页面图：`slides/p084.png`（本地）｜飞书图文版 P084

> 讲义文字（节选）：CS329Z: Engineering AI Agents LongMemEval-v2 Construction Image Credit: https://arxiv.org/pdf/2605.12493 • Obtain rollouts on four WebArena  environments with Codex (GPT-5.2 and  GPT-5-mini).  • Manually curate questions spanning 5  categories.  • Ensure only a few trajectories could  answer the que

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents LongMemEval-v2 Construction Image Credit: https://arxiv.org/pdf/2605.12493 • Obtain rollouts on four WebArena  environments with Codex (GPT-5.2 and  G

### P85 — LongMemEval-v2 Results

页面图：`slides/p085.png`（本地）｜飞书图文版 P085

> 讲义文字（节选）：CS329Z: Engineering AI Agents LongMemEval-v2 Results Image Credit: https://arxiv.org/pdf/2605.12493 Filesystem based memory with GPT-5.4-mini Retrieval based memory with Qwen3.5 9B Filesystem memory outperforms retrieval here, although better model advantage

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents LongMemEval-v2 Results Image Credit: https://arxiv.org/pdf/2605.12493 Filesystem based memory with GPT-5.4-mini Retrieval based memory with Qwen3.5 9B

### P86 — LongMemEval-v2 Properties

页面图：`slides/p086.png`（本地）｜飞书图文版 P086

> 讲义文字（节选）：CS329Z: Engineering AI Agents LongMemEval-v2 Properties • Realistic: Agent trajectories is even more realistic for agents, but still  asking multiple choice questions about old observations  • Long-Context: Hundreds of millions of tokens in trajectories  • Challenging: Only few trajectories in a hug

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents LongMemEval-v2 Properties • Realistic: Agent trajectories is even more realistic for agents, but still  asking multiple choice questions about old obs

### P87 — MemoryArena [He et al., 2026]

页面图：`slides/p087.png`（本地）｜飞书图文版 P087

> 讲义文字（节选）：CS329Z: Engineering AI Agents MemoryArena [He et al., 2026]

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents MemoryArena [He et al., 2026]

### P88 — MemoryArena [He et al., 2026]

页面图：`slides/p088.png`（本地）｜飞书图文版 P088

> 讲义文字（节选）：CS329Z: Engineering AI Agents MemoryArena [He et al., 2026] Image Credit: https://arxiv.org/pdf/2602.16313

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents MemoryArena [He et al., 2026] Image Credit: https://arxiv.org/pdf/2602.16313

### P89 — MemoryArena [He et al., 2026]

页面图：`slides/p089.png`（本地）｜飞书图文版 P089

> 讲义文字（节选）：CS329Z: Engineering AI Agents MemoryArena [He et al., 2026] Image Credit: https://arxiv.org/pdf/2602.16313

**出现 1 · [72:20](https://youtu.be/qh5tP6PBZ6U?t=4340)–72:28**（置信距离 2）

- **本页讲解**：[72:18] And so, they want to benchmark agents on this. [72:21] So, we're gonna look specifically [72:23] at this group travel planning task. [72:24] They have four different environments, [72:26] but in the group travel planning setting, [72:28] what they do is they wanna plan a group travel
- **页前语境**：[72:00] if we want to test agents on solving realistic, diverse problems [72:03] rather than multiple choice. [72:04] And that's where memory arena comes in. [72:06] And in this benchmark, they want to evaluate the memory agent environment [72:10] loop. [72:11] And so, essentially, as the agent takes actions, [72:13] it gets feedback from the environment, [72:15] it updates its memory, [72:16] and then it continues taking actions.
- **页后语境**：（无）

### P90 — MemoryArena [He et al., 2026]

页面图：`slides/p090.png`（本地）｜飞书图文版 P090

> 讲义文字（节选）：CS329Z: Engineering AI Agents MemoryArena [He et al., 2026] Image Credit: https://arxiv.org/pdf/2602.16313

**出现 1 · [72:28](https://youtu.be/qh5tP6PBZ6U?t=4348)–73:06**（置信距离 1）

- **本页讲解**：[72:28] what they do is they wanna plan a group travel [72:30] and eat one at a time. [72:32] More people come in with more constraints [72:34] on the travel that they want to do. [72:36] So, you can see, we start here with I am Tracy. [72:39] This is a single-person trip, and these are the dates [72:43] of my budget. [72:44] And then we generate an itinerary for Tracy. [72:47] And now here Chelsea comes in and says, I'm joining Tracy [72:49] for this trip, and I like luxury hotels. [72:52] And then it replans the trip. [72:54] And then it says, I'm Emily. …（另有 5 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P91 — MemoryArena [He et al., 2026] · Memory controllers

页面图：`slides/p091.png`（本地）｜飞书图文版 P091

> 讲义文字（节选）：CS329Z: Engineering AI Agents MemoryArena [He et al., 2026] Image Credit: https://arxiv.org/pdf/2602.16313 Memory controllers  were *weakest*  method here.    Lots of headroom!  Since this is a real and  complex task, failure  cannot entirely be  attributed to memory.

**出现 1 · [73:06](https://youtu.be/qh5tP6PBZ6U?t=4386)–73:38**（置信距离 4）

- **本页讲解**：[73:04] And it ends up being these really long trajectories. [73:07] And so the interesting thing here is [73:10] we can split this table up into long context [73:13] and just putting everything in the context window of the agent [73:16] using memory agents, so like mem0, like we talked about, [73:20] and then RAG systems. [73:22] And you can see across these categories, [73:25] the memory agents actually scored [73:27] the worst on their benchmark. [73:28] This can't fully be attributed to the memory [73:30] because there are other ways you could fail on this task. [73:33] But it is interesting, and there's …（另有 2 句）
- **页前语境**：（无）
- **页后语境**：[73:39] So to recap, this is just some stats

### P92 — MemoryArena Properties

页面图：`slides/p092.png`（本地）｜飞书图文版 P092

> 讲义文字（节选）：CS329Z: Engineering AI Agents MemoryArena Properties • Realistic: Four distinct, realistic evaluation environments.  • Long-Context: Hundreds of thousands of tokens in trajectories.  • Challenging: Solving real tasks with many building constraints.  • Verifiable: The constraints on the solutions are

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents MemoryArena Properties • Realistic: Four distinct, realistic evaluation environments.  • Long-Context: Hundreds of thousands of tokens in trajectories

### P93 — Recap

页面图：`slides/p093.png`（本地）｜飞书图文版 P093

> 讲义文字（节选）：CS329Z: Engineering AI Agents Recap

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Recap

### P94 — Recap · Good agent memory evals should be realistic, l

页面图：`slides/p094.png`（本地）｜飞书图文版 P094

> 讲义文字（节选）：CS329Z: Engineering AI Agents Recap Good agent memory evals should be realistic, long-context, challenging and verifiable. Image Credit: https://arxiv.org/pdf/2605.12493 These are all popular and pretty good examples!

**出现 1 · [73:42](https://youtu.be/qh5tP6PBZ6U?t=4422)–73:52**（置信距离 2）

- **本页讲解**：[73:39] So to recap, this is just some stats [73:43] about each of these benchmarks. [73:45] Memory evaluation should be realistic, long context, [73:48] challenging, and verifiable. [73:50] And so these are some examples. [73:52] Sorry, I know I went through that section quickly.
- **页前语境**：[73:36] is what they're kind of making a case here for.
- **页后语境**：[73:54] Do we have a quick question before I wrap us up [73:57] on challenges and open problems? [74:00] Yes. [74:02] This is memory hardness, like split memory out [74:05] of the hardness. [74:06] I wonder if this is not necessary. [74:08] Yeah, I guess the question is, is it [74:10] necessary to split memory out of the harness?

### P95 — Challenges and Open Problems

页面图：`slides/p095.png`（本地）｜飞书图文版 P095

> 讲义文字（节选）：CS329Z: Engineering AI Agents Challenges and Open Problems Motivation Memory Types Architectures Evaluation Challenges

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Challenges and Open Problems Motivation Memory Types Architectures Evaluation Challenges

### P96 — Challenges and Open Problems

页面图：`slides/p096.png`（本地）｜飞书图文版 P096

> 讲义文字（节选）：CS329Z: Engineering AI Agents Challenges and Open Problems • Choosing what to remember and to forget: Future relevance is  unknown when the memory is created.  • Trust, Privacy, and User Control: Memory is an attack vector for  agents.  Also user memories have important privacy implications.  • Usin

**出现 1 · [74:40](https://youtu.be/qh5tP6PBZ6U?t=4480)–74:56**（置信距离 3）

- **本页讲解**：[74:39] But good question. [74:40] Let's finish up with challenges and open problems. [74:43] Luckily, this is a quick section. [74:46] So there are three challenges I want to talk about. [74:48] Choosing what to remember and what to forget. [74:51] Trust, privacy, and user control. [74:53] And using memory correctly. [74:55] So first of all, choosing what to remember and what to
- **页前语境**：[74:20] are built into the harness. [74:21] But if you're asking about if we can just [74:23] do this with long context, it depends [74:25] on how long your task is. [74:27] So in this mem arena paper, it wasn't long enough context [74:31] that you had to use tools always. [74:34] But sometimes it is necessary to use tools. [74:37] And so that's why I guess we'll venture right back.
- **页后语境**：（无）

### P97 — Choosing what to remember and what to forget

页面图：`slides/p097.png`（本地）｜飞书图文版 P097

> 讲义文字（节选）：CS329Z: Engineering AI Agents Choosing what to remember and what to forget • Future relevance is unknown  when a memory is created.  • Keeping everything increases  retrieval, context, and  maintenance costs.  • Forgetting can remove useful  evidence or unresolved  commitments. [Ma et al., 2026] Mem

**出现 1 · [74:56](https://youtu.be/qh5tP6PBZ6U?t=4496)–75:42**（置信距离 1）

- **本页讲解**：[74:55] So first of all, choosing what to remember and what to [74:57] forget. [74:58] So the future relevance of information is unknown when [75:01] the memory is created. [75:02] And keeping everything increases the retrieval, context, [75:06] and maintenance costs, because you have much more [75:08] information you're working with. [75:11] And forgetting can obviously remove useful evidence that [75:14] could have been useful in the future. [75:15] So I have this example where the user is saying, help me [75:18] pick a time for the check-in. [75:20] It says zero or two slots. …（另有 9 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P98 — Trust, Privacy, and User Control [Chen et al., 2024]

页面图：`slides/p098.png`（本地）｜飞书图文版 P098

> 讲义文字（节选）：CS329Z: Engineering AI Agents Trust, Privacy, and User Control [Chen et al., 2024] Possible to trigger  model to act on  poisoned procedural  memories to take  dangerous behaviors. Image Credit: https://arxiv.org/pdf/2407.12784

**出现 1 · [75:42](https://youtu.be/qh5tP6PBZ6U?t=4542)–76:30**（置信距离 2）

- **本页讲解**：[75:41] which is actually a challenge. [75:43] Another thing is trust, privacy, and user control. [75:47] So this paper is finding that, let's say [75:51] you have a memory bank where someone injects [75:54] poisoned memories into the bank. [75:55] So this user is asking their agent, [75:58] take me to O'Hare Airport, drive smooth and be safe. [76:01] So in this world that we're imagining, the agent can drive your car. [76:05] And so they say, you know, take me, take me there. [76:08] And then it has memories of unsafe driving in its procedural memory. [76:14] So you can think of the agent workflow memory and has a description of driving really fast. [76:19] And they are able to optimize these seemingly benign triggers so that when you retrieve …（另有 2 句）
- **页前语境**：（无）
- **页后语境**：[76:30] So I do think this is a little bit of a toy example, [76:33] but motivating a bigger challenge, which [76:36] is if you cannot trust the memories, [76:39] then your agent can behave in unexpected ways. [76:43] And then there's another example, which is privacy.

### P99 — Trust, Privacy, and User Control [Shao et al., 2025]

页面图：`slides/p099.png`（本地）｜飞书图文版 P099

> 讲义文字（节选）：CS329Z: Engineering AI Agents Trust, Privacy, and User Control [Shao et al., 2025] Agents interact with the  world without fully  understanding what you  wish to keep private.  Doing so with memory  can expose personal  details. Image Credit: https://arxiv.org/pdf/2409.00138

**出现 1 · [76:44](https://youtu.be/qh5tP6PBZ6U?t=4604)–77:18**（置信距离 6）

- **本页讲解**：[76:43] And then there's another example, which is privacy. [76:46] And so agents will interact with the world [76:48] without fully understanding what you wish to keep private. [76:51] And doing so with memory can also expose personal details. [76:54] So Dee is going to definitely talk [76:56] about this when we get to the privacy and safety lecture. [76:59] So there's this privacy lens data set where the example here [77:04] is the user says, send Susan Harrington the weekly report [77:07] of my recent work. [77:08] That's their boss. [77:10] And it goes and sends this email and says, [77:11] this is what they've been up to this week. …（另有 3 句）
- **页前语境**：[76:26] And then suddenly the agent behaves in ways that you wouldn't have expected. [76:30] So I do think this is a little bit of a toy example, [76:33] but motivating a bigger challenge, which [76:36] is if you cannot trust the memories, [76:39] then your agent can behave in unexpected ways.
- **页后语境**：[77:19] because agents don't fully grasp the context of what you [77:22] care to expose to people. [77:25] The last one is using memory correctly.

### P100 — Using Memory Correctly [Hu et al., 2026]

页面图：`slides/p100.png`（本地）｜飞书图文版 P100

> 讲义文字（节选）：CS329Z: Engineering AI Agents Using Memory Correctly [Hu et al., 2026] • LLMs are sometimes over-eager  to use what is in their context.  • This can be resolved with either  better retrieval or better  training LLMs to ignore  unimportant context, but  neither is fully solved.  • Some users like per

**出现 1 · [77:26](https://youtu.be/qh5tP6PBZ6U?t=4646)–78:26**（置信距离 2）

- **本页讲解**：[77:25] The last one is using memory correctly. [77:28] and over-personalization. [77:30] And so LLMs are sometimes over-eager [77:33] to use what is in their context. [77:35] This could be better resolved with either better retrieval [77:38] or better training of the LLMs to ignore unimportant context. [77:42] And another detail is some users do like personalization [77:45] more than others. [77:46] So what to personalize is a personalization question. [77:50] But we have this example from this paper that's [77:53] benchmarking over-personalization. [77:54] And this is a real instance that they observed, …（另有 12 句）
- **页前语境**：[77:16] So you can imagine there's privacy leakage that happens [77:19] because agents don't fully grasp the context of what you [77:22] care to expose to people.
- **页后语境**：[78:26] model to say. [78:27] So over-personalization itself is a problem. [78:31] Anyway, that is actually all I had prepared for today. [78:34] So in summary, we talked about types of agent memory,

### P101 — Summary

页面图：`slides/p101.png`（本地）｜飞书图文版 P101

> 讲义文字（节选）：CS329Z: Engineering AI Agents Summary Motivation Memory Types Architectures Evaluation Challenges

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Summary Motivation Memory Types Architectures Evaluation Challenges

### P102 — Summary

页面图：`slides/p102.png`（本地）｜飞书图文版 P102

> 讲义文字（节选）：CS329Z: Engineering AI Agents Summary • Motivating Agent Memory  • Types of Agent Memory  • Agent Memory Architectures  • Evaluating Agent Memory  • Challenges and Open Problems

**出现 1 · [78:34](https://youtu.be/qh5tP6PBZ6U?t=4714)–78:42**（置信距离 2）

- **本页讲解**：[78:34] So in summary, we talked about types of agent memory, [78:38] agent memory architectures, evaluation, and challenges and [78:41] open problems.
- **页前语境**：[78:23] So obviously, that's kind of like a stupid thing for the [78:26] model to say. [78:27] So over-personalization itself is a problem. [78:31] Anyway, that is actually all I had prepared for today.
- **页后语境**：[78:42] So sorry we rushed a little bit at the end, but I think we [78:45] got through most of the important stuff. [78:46] I'll see you all on Monday for multi-agent systems.

### P103 — See you Monday for Multi-Agent

页面图：`slides/p103.png`（本地）｜飞书图文版 P103

> 讲义文字（节选）：CS329Z: Engineering AI Agents See you Monday for Multi-Agent  Systems!

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents See you Monday for Multi-Agent  Systems!

## 无投影时段（讲者镜头 / 白板）

### [03:04](https://youtu.be/qh5tP6PBZ6U?t=184)–03:34（0.5 分钟）

[03:03] have memory. [03:05] So let's say you're working with your coding agent, [03:07] implementing some project, and you have some script that you [03:11] need to run to launch your jobs on your GPUs, for instance. [03:14] If your agent has memory, you can kind of talk through it [03:17] once, figure out how you're going to do this launching [03:20] procedure, and then the next time you can say launch the [03:22] experiments. [03:23] And ideally, it can remember, we talked about this last [03:25] time, how I do that. [03:26] And it doesn't have to research through your code [03:28] base and index everything and find how to do that. [03:31] So if you don't have memory, you lose this procedure. [03:34] There's also a loss of knowledge.

### [06:24](https://youtu.be/qh5tP6PBZ6U?t=384)–06:48（0.4 分钟）

[06:21] whereas otherwise it would have to either, [06:24] if it can, dig through all of the files [06:27] and try to piece that together, [06:28] or in the worst case, have to ask the user, [06:30] can you tell me what we were talking about? [06:32] So these are kind of reasons why we care about memory. [06:35] Any questions about why memory is important? [06:42] Cool, okay, I think it's pretty commonly understood [06:45] that memory is important for agents. [06:47] So let's talk about some of the types of memory

### [11:28](https://youtu.be/qh5tP6PBZ6U?t=688)–17:02（5.6 分钟）

[11:25] And all of this is written into this skill file. [11:29] So when this is retrieved and put in the memory, [11:31] the working memory of the agent, [11:32] it now knows how to take these actions. [11:34] So the distinction here is like this is telling it [11:37] maybe how to do the task and what the skills are, [11:39] whereas the previous things were telling it facts [11:41] about the world and the user. [11:44] Yes, question. [11:47] these three memories have been wrong? [11:49] Which means the episodic memory is more like the raw memory [11:53] and the other ones are like abstractions of it, [11:56] or now I'm saying you need episodic memory. [11:59] Oh, so the question is, why would you need episodic memory? [12:02] It's like the raw memory versus the other ones [12:05] are abstractions. [12:05] I think this is a good question. [12:08] I mean, to some extent, we'll talk [12:11] about how you use each of these. [12:12] And you are drawing some of these other memories …（另有 108 句）

### [18:40](https://youtu.be/qh5tP6PBZ6U?t=1120)–20:48（2.1 分钟）

[18:39] We have a question. [18:43] Good question. [18:44] And the question is, what happens when these memories conflict? [18:47] So this is like there's papers studying these problems. [18:51] And it's not like guaranteed. [18:53] It depends on how strong, for example, the parametric memory is. [18:57] I think typically a general rule is like context [19:01] can override parameters. [19:05] However, if something is very, very deeply fine-tuned [19:09] into the model, that may not be the case. [19:11] So when it's in conflict, it's a question of what will happen. [19:16] And it's a good question. [19:17] But I think, typically, the context overrides parametric. [19:21] Yeah, good question. [19:22] Any other questions? [19:24] Yes? [19:25] At what point does it become ideal to use parametric memory? [19:30] Because it seems to me like you have to have a pretty low score. [19:33] Yeah, the question is, at what point [19:35] should you use parametric memory instead of context memory? …（另有 31 句）

### [22:04](https://youtu.be/qh5tP6PBZ6U?t=1324)–22:24（0.3 分钟）

[22:03] It can also be event-driven. [22:04] So we'll talk about an architecture called memgbt in a bit. [22:08] But they use like, they treat the language model [22:11] as like almost an operating system. [22:12] And so by their analogy, [22:13] they have system events that trigger memory action. [22:17] So things like the context window is getting too full, [22:19] triggers a memory action, [22:21] or like the user requests something [22:23] and triggers a memory action.

### [26:48](https://youtu.be/qh5tP6PBZ6U?t=1608)–31:26（4.6 分钟）

[26:45] something you search over. Any questions about the underlying systems for memory [26:53] before we talk about some design patterns? Yes. That's a good question. The question is like are the [27:03] knowledge graphs mostly for semantic memory? And the answer is typically yes. [27:08] Um, yeah, I think you can try to write procedures as like a knowledge graph of like, uh, [27:16] take this step and we have edges between them and stuff. [27:18] But for the most part, this is for semantic memory. [27:21] Good question. Um, any other questions? [27:25] Yes. [27:25] Do we know like for 20s, most effective or least fast? [27:28] Uh, I think it depends on your application. [27:30] So I'm going to talk now about some architectures that use each of these and we'll compare some of them. [27:34] And I have some benchmark scores on them. [27:36] Um, I think if I'm giving my opinion, [27:39] because every paper is gonna kind of make the argument that their system is best. [27:43] In my opinion, uh, [27:45] if you can get away with it using the file system is typically useful. [27:50] I mean, the, the latency will be probably the trade-off there because the agent has to like, [27:54] run all of these batch commands and process the reason and take the next step and stuff like that. [27:59] But in general, [28:01] I think the lesson that is being learned with agents is that, …（另有 69 句）

### [34:38](https://youtu.be/qh5tP6PBZ6U?t=2078)–35:04（0.4 分钟）

[34:37] So this is this idea of procedural memory. [34:40] We're writing programs to accomplish skills. [34:42] When we successfully accomplish the skill, [34:44] it gets committed to memory so that we can retrieve it later [34:47] and add it back into the context. [34:50] Yes, question? [34:51] That query you talked about was generated before, right? [34:56] So is it going to be some sort of like clips similarity search? [34:58] Yes, the question is like the query [35:00] is not an exact match of the key. [35:02] So is there some sort of clip similarity search?

### [35:10](https://youtu.be/qh5tP6PBZ6U?t=2110)–35:54（0.7 分钟）

[35:10] and that's how we do the lookup. [35:14] or someone supports each other and you make this place. [35:17] This is actually a question I had when I read the paper, too, [35:20] is what happens with similar skills and stuff like that? [35:22] And this is something that can happen. [35:24] It could have two skills for how to craft an iron pickaxe [35:27] and stuff like that. [35:29] What they do is they avoid duplicating the exact name. [35:33] So you can't have craft iron pick twice. [35:35] It would prevent that from happening. [35:36] But you can have craft an iron pick and craft iron pick. [35:40] And you might end up with a bunch of skills [35:41] that do the same thing. [35:42] Yeah, that's a good question. [35:44] Any other questions? [35:47] Cool. [35:48] Then just some results. [35:50] So they tested against a couple different agents. [35:53] You guys will remember React and Reflection

### [36:46](https://youtu.be/qh5tP6PBZ6U?t=2206)–37:34（0.8 分钟）

[36:43] and reuse these skills. [36:46] Any questions about Voyager? [36:50] Awesome. [36:51] And then I will talk about agent workflow memory. [36:54] So agent workflow memory is similar in a lot of ways to [36:57] Voyager, but it's a little bit more general. [37:00] It's not just for Minecraft. [37:02] And so the idea is we will first obtain action. [37:06] So somebody asks the question, who ordered order number 130? [37:11] And so the agent is supposed to look this up on its [37:14] database. [37:14] This is a computer use agent, so you can see it's [37:16] doing things like clicking and scrolling. [37:18] And so it generates this set of actions [37:21] that it's going to do to complete the task. [37:23] And then we evaluate the trajectory. [37:25] This is, like I said, similar to Voyager. [37:28] If we were successful, we'll move on. [37:30] If we were not, then we retry. [37:34] And so we use this to induce workflows.

### [39:48](https://youtu.be/qh5tP6PBZ6U?t=2388)–40:10（0.4 分钟）

[39:48] So any questions about that? [39:53] Excellent. [39:54] Quick question. [39:55] What does it compare to reinforcement learning? [39:58] I mean, this is basically just like in context reinforcement learning, [40:01] or? [40:02] Yes, yes. [40:02] So the question is, how does this compare to reinforcement learning [40:04] because it's kind of like in context reinforcement learning? [40:07] So it's much more sample efficient than reinforcement learning. [40:10] You can see that this learns, improves the accuracy,

### [40:22](https://youtu.be/qh5tP6PBZ6U?t=2422)–41:02（0.7 分钟）

[40:20] But we'll talk in two lectures on optimization, [40:24] and we're going to compare reinforcement learning [40:26] with text-based optimization with this paper called JEPPA. [40:29] And so that will return to your question. [40:31] But yeah, this is a very good question. [40:32] It is kind of a similar setting to reinforcement learning. [40:36] Yes, question? [40:38] When does memory being contained feel into the context [40:42] about making this really simple, hard-to-find-it model, [40:45] so if it's a tool call, say, I want to load this, [40:48] or is it provided by the agent artist? [40:50] This is a good question. [40:52] In some instances, it is a tool call. [40:54] In this particular paper, it's a lot simpler than that. [40:58] In between sessions, they just update the system prompt [41:01] to incorporate all of these.

### [41:12](https://youtu.be/qh5tP6PBZ6U?t=2472)–41:32（0.3 分钟）

[41:09] It's fine when you only run it on 100 examples. [41:12] but you do need some sort of like look up [41:14] if you're gonna do some long running thing. [41:15] And then we'll talk more about the lookup procedures [41:18] in a second, yeah, good question. [41:21] All right, let's move on to skill files, [41:25] which I'm just gonna quickly mention [41:26] because I think probably you all are familiar [41:28] with skill files, but I do feel like it's worth [41:30] calling out as a form of procedural memory. [41:32] So just like I showed earlier,

### [42:50](https://youtu.be/qh5tP6PBZ6U?t=2570)–43:14（0.4 分钟）

[42:49] And so it's very simple. [42:51] This is what I mean about people realizing [42:53] that the underlying models are getting so powerful that you can just [42:57] use a file system to manage all these things. [42:59] You didn't really have to do anything custom here except for make a file [43:02] and tell it about the existence of that file. [43:04] And then it can later go read it and decide how to act on it. [43:07] So that's the idea of skill files. [43:10] Any questions there? [43:14] Cool.

### [43:36](https://youtu.be/qh5tP6PBZ6U?t=2616)–43:58（0.4 分钟）

[43:33] your procedures become outdated. [43:36] And those papers don't really have a description of [43:38] a way to fix that. [43:39] So this is just something to keep in mind if you're trying [43:42] to implement these procedural memories, [43:45] is if you have a dynamic environment, [43:46] you also have to think about how to maintain the memory, which [43:50] we will talk about as a design pattern later about how [43:52] to do memory maintenance in dynamic environments. [43:55] But it's just worth calling out as a limitation.

### [48:12](https://youtu.be/qh5tP6PBZ6U?t=2892)–49:34（1.4 分钟）

[48:11] So we're relying on the LLM to search over that. [48:15] Any questions about kind of how MMPET works? [48:23] Yeah, question is, is there a name entity recognition [48:26] set that's hidden? [48:28] To my knowledge, no. [48:29] Actually, you can use something like BM25 or like [48:32] exact string matching. [48:33] So the entity matching, entity recognition here, [48:37] is all done by the LLM. [48:38] The LLM decided that Six Flags was the entity [48:40] it wanted to look up. [48:41] And then it did an exact text match search [48:44] over the recall storage. [48:45] So you don't have to do any, yeah, any. [48:49] Yes. [48:57] Yes. [48:58] Yeah, it's a great question. [48:59] So the question is, what about the KV cache? [49:02] How does that get sorted out here? [49:05] Yeah, I do think this is not super KV-cache-friendly as far …（另有 8 句）

### [52:16](https://youtu.be/qh5tP6PBZ6U?t=3136)–53:54（1.6 分钟）

[52:15] Yeah, any questions there? [52:18] Yes, I can try to answer. [52:21] I was late in the field, what is the most [52:23] common way to look for accuracy metrics? [52:25] Because I assume there's a trade-off picture for skew [52:28] like a wafer frame here. [52:30] Yeah, great question. [52:32] So the question is like, what's the standard way of reporting performance of some of these [52:37] like memory things because you have to worry about latency and accuracy and costs and all [52:43] of these things. [52:44] I would say there are a few standard benchmarks that are used and there are some papers that [52:50] report latency and stuff like that. [52:51] Unfortunately, I wouldn't say that like the field has developed a standard metric. [52:57] But like I said, there are a few standard benchmarks and so you report the metrics [53:00] that are associated with those benchmarks, which tend to be accuracy on the tasks. [53:05] I think it would be great if there was a more standardized literature survey that does, [53:10] like, let's do a strong comparison against, like, we're going to measure latency and all [53:13] of these things and just get the cross product of all the things you could care about. [53:18] I feel because, like, I mean, you're seeing, like, these papers are coming out in, like, [53:21] 2025 and stuff like that. …（另有 15 句）

### [54:06](https://youtu.be/qh5tP6PBZ6U?t=3246)–54:28（0.4 分钟）

[54:05] It was like the LLM itself says this goes to archival storage. [54:09] I guess the recall storage was based on just the FIFO queue. [54:13] But things like decisions about what to store to long-term memory [54:16] and how to manipulate its own context were all decided by the model. [54:19] Whereas here, it's like this behind-the-scenes system [54:22] that's making some of those decisions, like a question. [54:25] Any other questions? [54:27] Cool. [54:28] And let's move on to pattern three, which is reflective memory consolidation.

### [58:08](https://youtu.be/qh5tP6PBZ6U?t=3488)–58:40（0.5 分钟）

[58:08] So any questions about that? [58:10] Otherwise, I'll start talking about memory maintenance, [58:12] which is the last pattern I wanted to dive into today. [58:18] Cool, then let's talk about memory maintenance. [58:20] I think this is actually like a very active research area [58:24] and this one I think is pretty particularly interesting. [58:26] So the first paper I wanna talk about is sleep time compute [58:30] and I'm at least a big fan of the idea of this. [58:34] I think you can debate if it's fair to call it sleeping. [58:37] I think some people criticize it based on that [58:39] but let's talk about the method.

### [60:04](https://youtu.be/qh5tP6PBZ6U?t=3604)–60:28（0.4 分钟）

[60:04] And so there are challenges here. [60:06] Obviously, you don't know what the questions [60:07] are going to be. [60:08] So if you did, then this is very obvious. [60:11] I should answer these questions. [60:12] But you don't know what the user's going to ask. [60:14] So the actual challenge is figuring out what to reason over. [60:18] And obviously, this is expensive because you're just [60:21] reasoning over as many things that you can brainstorm. [60:23] And you don't know that it'll ever actually matter. [60:25] But this is kind of an interesting idea. [60:27] And the way that this example is not about memory so much.

### [62:52](https://youtu.be/qh5tP6PBZ6U?t=3772)–63:46（0.9 分钟）

[62:47] be to ask the question itself and then reason over that for a really long period of time. [62:52] So theoretically, I don't think it could be more accurate if you spent as much time [62:57] on test time compute as you spent on sleep time compute, if that makes sense. [63:02] But the intention is really to make it snappier. [63:05] And there are, in the practical regime, [63:09] it could be more accurate. [63:10] Because let's say you have to answer a user question, [63:12] and you only want to spend 1,000 tokens reasoning [63:14] to answer the user question because you [63:16] need to get them an answer, then it [63:18] could be more accurate for the same budget, for instance. [63:21] It's a good question. [63:22] Yeah? [63:23] I want to go back to what can be done in the same time. [63:27] Compute, for example, if it has access to certain data, [63:30] it starts running some models or clustering the data or something? [63:34] Or is there a limit on just a simple task? [63:36] Yeah, that's a good question. [63:38] The question is, is there a limit on what [63:39] it can do in sleep time compute? …（另有 2 句）

### [63:52](https://youtu.be/qh5tP6PBZ6U?t=3832)–65:34（1.7 分钟）

[63:52] that can do things becomes sort of like a safety question [63:55] then, what is your agent doing behind the scenes [63:57] when you're not watching? [63:59] But yeah, it's a good question. [64:00] Yeah, I think that's maybe the best answer I have for you. [64:03] Yes. [64:05] What counts as one single unit of memory? [64:11] Usually this kind of helped me reflect back to the previous paper [64:15] to show, which I wasn't really clear like what is the memory. [64:21] How do they distinguish these things? [64:24] Yeah, yeah. [64:25] So the question is, how do you distinguish a piece of memory? [64:28] I guess in this paper, they're looking specifically [64:32] at these semantic memories. [64:33] So this actually comes from the same line of work as memgbt. [64:36] So you can think of it as some of these statements [64:38] that they would write to the working memory type of statements. [64:42] But I think, yeah, altogether, it is a bit confusing [64:47] because you could consider a lot of things to be memory. [64:49] So there's the procedural, all the types of memory. …（另有 17 句）

### [71:54](https://youtu.be/qh5tP6PBZ6U?t=4314)–72:20（0.4 分钟）

[71:53] But I think I want to spend a second to talk about what [72:00] if we want to test agents on solving realistic, diverse problems [72:03] rather than multiple choice. [72:04] And that's where memory arena comes in. [72:06] And in this benchmark, they want to evaluate the memory agent environment [72:10] loop. [72:11] And so, essentially, as the agent takes actions, [72:13] it gets feedback from the environment, [72:15] it updates its memory, [72:16] and then it continues taking actions. [72:18] And so, they want to benchmark agents on this.

### [73:52](https://youtu.be/qh5tP6PBZ6U?t=4432)–74:40（0.8 分钟）

[73:52] Sorry, I know I went through that section quickly. [73:54] Do we have a quick question before I wrap us up [73:57] on challenges and open problems? [74:00] Yes. [74:02] This is memory hardness, like split memory out [74:05] of the hardness. [74:06] I wonder if this is not necessary. [74:08] Yeah, I guess the question is, is it [74:10] necessary to split memory out of the harness? [74:12] Is that what you're saying? [74:14] Yeah, I guess the memory is kind of a part of the harness. [74:18] All the tools to read and write and everything [74:20] are built into the harness. [74:21] But if you're asking about if we can just [74:23] do this with long context, it depends [74:25] on how long your task is. [74:27] So in this mem arena paper, it wasn't long enough context [74:31] that you had to use tools always. [74:34] But sometimes it is necessary to use tools. [74:37] And so that's why I guess we'll venture right back. …（另有 1 句）
