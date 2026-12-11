# L01 导论：什么是 Agentic 系统 · 全页底稿（71 页逐页讲稿）

> Introduction — What Are Agentic Systems?
> 课程：《Agent 工程进阶——Stanford CS329Z 中文改编》｜L01 · 全页底稿 · 逐页讲稿
> 这是**全页底稿**，不是精讲章：每页一张讲义图、讲义原文，以及该页每次出现时的讲稿。
> 页前/页后只取相邻页面之间的空档，分别截断到 20s / 20s；ASR 原样保留，术语与数字需人工复核。
> 后续批注直接写在每页的“本页讲解”之后，不删原始对齐记录。

## 统计

<details>
<summary>展开统计指标</summary>

| 指标 | 值 |
| --- | --- |
| 讲义页数 | 71 |
| 命中页 / 未命中页 | 59 / 12 |
| 页面出现次数 | 79 |
| 剔除的低质量命中 | 6 |
| 无投影时段 | 30 段 / 22.9 分钟 |

</details>

## 页面索引

<details>
<summary>展开页标题索引表</summary>

| 页 | 标题 | 命中 | 首次出现 |
| --- | --- | --- | --- |
| P01 | Intro to Agentic Systems | 1 | 00:06 |
| P02 | Welcome to | 1 | 00:38 |
| P03 | Welcome to | 1 | 01:10 |
| P04 | Lecture Overview · Course logistics (10 mins) | 1 | 01:56 |
| P05 | Why | 1 | 02:28 |
| P06 | A Quick Glance of CS329Z: Foundational Basics | 1 | 03:54 |
| P07 | A Quick Glance of CS329Z: Special Guests | 1 | 04:24 |
| P08 | Class Activities | 0 | — |
| P09 | Clarification on Class Activities [details to come] | 0 | — |
| P10 | Instructor Office Hours | 0 | — |
| P11 | Course Policy | 0 | — |
| P12 | Prerequisites and Compute | 1 | 05:22 |
| P13 | Enrollment and Waitlist | 0 | — |
| P14 | （图示页） | 1 | 06:02 |
| P15 | The Hidden Cost: Skills Erode | 0 | — |
| P16 | Use AI to learn how to learn : ) | 0 | — |
| P17 | Lecture Overview · Course logistics (10 mins) | 1 | 07:46 |
| P18 | Agents | 0 | — |
| P19 | History of Agents (before 1990) | 1 | 08:18 |
| P20 | History of Agents (before 1990) | 1 | 09:10 |
| P21 | History of Agents (the 1990s) | 2 | 09:38 |
| P22 | History of Agents: the RL Era | 1 | 11:00 |
| P23 | History of Agents: the LLM Era | 1 | 11:38 |
| P24 | What LLMs Made Possible: Reasoning and Tool Use | 1 | 13:16 |
| P25 | The Emergence of “Agents” | 1 | 15:22 |
| P26 | LLMs Getting Better: Model Capability | 2 | 16:38 |
| P27 | Agents Getting Better: Agentic Capability | 4 | 18:20 |
| P28 | Lecture Overview · Course logistics (10 mins) | 1 | 19:04 |
| P29 | Anatomy of an Agent | 1 | 22:42 |
| P30 | LLM Core | 4 | 25:46 |
| P31 | Similar Definitions of Agents | 1 | 27:16 |
| P32 | Agents: Key Components · LLM Core | 0 | — |
| P33 | Reasoning and Planning | 1 | 28:58 |
| P34 | Why is reasoning helpful for agents? | 1 | 29:36 |
| P35 | Reasoning without acting | 2 | 31:12 |
| P36 | Reasoning with acting | 2 | 32:06 |
| P37 | Comparing ReAct with COT, SC | 3 | 33:28 |
| P38 | Self-Consistency [Wang et al., 2023] | 2 | 34:22 |
| P39 | Reflexion: agents reflect via natural language feedback | 2 | 35:52 |
| P40 | Reduce error cases by using self-reflection to distill long, failed trajectories | 2 | 36:10 |
| P41 | Multi-agent debate to improve reasoning [Du et al., | 1 | 40:54 |
| P42 | Multi-agent debate to improve reasoning [Du et al., 2023] | 1 | 41:18 |
| P43 | Coordinate with Orchestrator | 1 | 42:26 |
| P44 | Agents: Key Components · LLM Core | 0 | — |
| P45 | The Need for Memory | 3 | 43:24 |
| P46 | Different Types of Memory | 2 | 44:46 |
| P47 | Episodic Memory | 1 | 45:32 |
| P48 | Semantic Memory | 1 | 45:46 |
| P49 | Procedural Memory [Wang et al., 2023] | 1 | 46:06 |
| P50 | Agents: Key Components · LLM Core | 0 | — |
| P51 | Toolformer: LLMs can teach themselves to use tools | 1 | 46:54 |
| P52 | Gorilla: LLMs connected with massive APIs (Patil et al., 2023) | 2 | 48:54 |
| P53 | Putting It All Together: Skeleton of an Agent | 1 | 50:30 |
| P54 | Lecture Overview · Course logistics (10 mins) | 1 | 53:42 |
| P55 | Agents: Three Layers | 2 | 54:06 |
| P56 | Workflows vs. Agents: Who Decides the Steps? | 1 | 57:30 |
| P57 | Retrieval Augmented Generation (RAG) | 1 | 58:04 |
| P58 | Tool Use: Anatomy of a Call | 1 | 58:44 |
| P59 | Model Context Protocol (MCP) | 1 | 60:14 |
| P60 | Lecture Overview · Course logistics (10 mins) | 0 | — |
| P61 | Key Challenges in Building Agents | 1 | 61:30 |
| P62 | Reliability vs Evaluation | 1 | 62:06 |
| P63 | The Capability-Reliability Gap | 1 | 63:02 |
| P64 | Task Completion ≠ Safety Compliance | 1 | 63:26 |
| P65 | Lack of Collaboration Awareness and Agency | 1 | 63:50 |
| P66 | Pop-ups for agents lead to 87% attack success rate | 1 | 64:58 |
| P67 | Privacy and Security Concerns | 1 | 65:46 |
| P68 | Misalignment and Sycophancy | 1 | 66:34 |
| P69 | Multi-agent Collusion | 1 | 67:38 |
| P70 | Multi-agent Collusion | 1 | 68:26 |
| P71 | Lecture Summary | 1 | 69:10 |

</details>

## 逐页对照

### P01 — Intro to Agentic Systems

页面图：`slides/p001.png`（本地）｜飞书图文版 P001

> 讲义文字（节选）：CS 329Z:Engineering AI Agents Intro to Agentic Systems Diyi Yang, Michael Ryan, John Yang

**出现 1 · 00:06–00:14**（置信距离 8）

- **本页讲解**：[00:05] Welcome, everyone. This is CS329Z, Engineering AI Agents, and today is the introduction to [00:13] agentic systems. I am Di Yang, assistant professor in computer science here, and I'm co-teaching
- **页前语境**：（无）
- **页后语境**：[00:19] this course with Michael Ryan and Zhang Yang. Today we will cover logistics and also give [00:26] you a short history of agents, what an agent is made of, and also the open problems we [00:32] we will work on this quarter.

### P02 — Welcome to

页面图：`slides/p002.png`（本地）｜飞书图文版 P002

> 讲义文字（节选）：Welcome to CS329Z: Engineering AI Agents 2

**出现 1 · 00:38–00:46**（置信距离 2）

- **本页讲解**：[00:34] I'll first invite Michael and John introduce themself. [00:38] Hi everyone, I'm Michael. [00:40] I'm a second year PhD student here at Stanford [00:43] and I'm advised by Dee and Percy.
- **页前语境**：[00:13] agentic systems. I am Di Yang, assistant professor in computer science here, and I'm co-teaching [00:19] this course with Michael Ryan and Zhang Yang. Today we will cover logistics and also give [00:26] you a short history of agents, what an agent is made of, and also the open problems we [00:32] we will work on this quarter.
- **页后语境**：[00:46] So my research is on open source human centered AI. [00:50] And in the past agent related work, [00:52] I've worked on the DSPI framework for programming, [00:56] not prompting language models. [00:58] So that's my little claim to agents. [01:02] Hi, my name is John. [01:03] I'm a third-year PhD at Stanford. [01:05] I'm advised by DEE.

### P03 — Welcome to

页面图：`slides/p003.png`（本地）｜飞书图文版 P003

> 讲义文字（节选）：Welcome to CS329Z: Engineering AI Agents ● Contact:   ○ Post on Ed  ○ Other issues email cs329z-staff@lists.stanford.edu ● Website: http://web.stanford.edu/class/cs329z  ● Ed Discussion: https://edstem.org/us/courses/106723/discussion  3

**出现 1 · 01:10–01:38**（文本对齐）

- **本页讲解**：[01:10] evaluations. [01:11] So I created a suite bench, suite agent, program bench, [01:15] suite Smith, if you've heard of those works. [01:18] Great. [01:19] OK, so with the instructor team, I [01:24] want to formally welcome you to this course. [01:26] The primary contact to reach out to us [01:29] is to use ad discussion. [01:31] If you want to be added to it, just send us an email. [01:34] We prefer you send everything to this email list
- **页前语境**：[00:50] And in the past agent related work, [00:52] I've worked on the DSPI framework for programming, [00:56] not prompting language models. [00:58] So that's my little claim to agents. [01:02] Hi, my name is John. [01:03] I'm a third-year PhD at Stanford. [01:05] I'm advised by DEE. [01:06] And in the past, I've worked on coding agents and coding
- **页后语境**：[01:38] so that we can take care of your request very quickly. [01:41] The website will maintain all the lectures, slides, [01:44] and homeworks. [01:45] So that's your primary website to check out. [01:49] If you haven't enrolled in ad discussion, [01:51] please do, since we post a lot of announcements there as well.

### P04 — Lecture Overview · Course logistics (10 mins)

页面图：`slides/p004.png`（本地）｜飞书图文版 P004

> 讲义文字（节选）：Lecture Overview ●Course logistics (10 mins) ●History of agents (15 mins) ●Agent architectures (20 mins) ●Compound AI systems: RAG, tool use, MCP (10 mins) ●Key challenges: training, eval, safety (15 mins)

**出现 1 · 01:56–02:28**（置信距离 4）

- **本页讲解**：[01:51] please do, since we post a lot of announcements there as well. [01:56] So into this lecture, in addition to the logistics, [01:59] I will mention in a few seconds. [02:02] We are going to provide a history of agents. [02:06] There is actually a really long history behind agents. [02:09] We will talk about agent architecture. [02:11] This is the core continent today, [02:13] and then compound AI systems, RAG, 2Us, and MCP. [02:17] We'll end with a brief highlight of key challenges, [02:21] including the recent multi-agent risk and the collusion [02:25] we have been seeing. [02:27] So let's get started.
- **页前语境**：[01:34] We prefer you send everything to this email list [01:38] so that we can take care of your request very quickly. [01:41] The website will maintain all the lectures, slides, [01:44] and homeworks. [01:45] So that's your primary website to check out. [01:49] If you haven't enrolled in ad discussion,
- **页后语境**：（无）

### P05 — Why

页面图：`slides/p005.png`（本地）｜飞书图文版 P005

> 讲义文字（节选）：Why CS329Z: Engineering AI Agents Both modeling and systems perspectives in the age of LLM agents ● LLM people know how models are trained, prompted, aligned, and  evaluated ● Systems people know how to build reliable software: tools, APIs,  environments, infrastructure… Expectation:  ● Lectures on 

**出现 1 · 02:28–03:24**（置信距离 1）

- **本页讲解**：[02:27] So let's get started. [02:29] why we create a CS329Z. [02:32] So when we think about large English models, agents these days, [02:37] there seems to be very different perspectives involved. [02:40] You can take a modeling perspective. [02:42] You can also take a system perspective. [02:44] A lot of what we do is actually around the engineering. [02:48] And if you think about that, our people, [02:51] I think they know how models are trained, [02:54] pre-training, post-training, prompting, alignment, [02:58] and evaluation. [02:59] on the other side. …（另有 8 句）
- **页前语境**：（无）
- **页后语境**：[03:26] So week one to week five, we will [03:28] talk about large image models for builders [03:32] with a highlight of retrieval argument [03:34] to the generation and its variance [03:36] in many, many follow-up agent architectures. [03:40] To use and the functioning call [03:41] will be another highlight here. [03:44] We will slowly move to agent design training

### P06 — A Quick Glance of CS329Z: Foundational Basics

页面图：`slides/p006.png`（本地）｜飞书图文版 P006

> 讲义文字（节选）：A Quick Glance of CS329Z: Foundational Basics ● LLMs for builders ● Retrieval-augmented generation ● Tool use and function calling ● Agent design and scaffolds  ● Agent memory  ● Multi-agent systems  6 ● Optimization and harness  ● Data for agentic systems ● Evaluation and benchmark  ● Agent safety 

**出现 1 · 03:54–04:24**（置信距离 1）

- **本页讲解**：[03:51] as well as orchestration and the multi-agent systems. [03:56] The second half of this course, [03:57] We are going to have optimization, harness, [04:00] and data for agentic systems, data quality, [04:04] data selection, et cetera. [04:06] The evaluation, the benchmark design [04:08] will also be highlighted in different ways. [04:11] Agent safety and the guardrail [04:14] will also have two special highlights of coding agent [04:18] and also a more emerging topic called proactive agents.
- **页前语境**：[03:32] with a highlight of retrieval argument [03:34] to the generation and its variance [03:36] in many, many follow-up agent architectures. [03:40] To use and the functioning call [03:41] will be another highlight here. [03:44] We will slowly move to agent design training [03:46] and the scaffolding, [03:48] and also the design of agent memory
- **页后语境**：（无）

### P07 — A Quick Glance of CS329Z: Special Guests

页面图：`slides/p007.png`（本地）｜飞书图文版 P007

> 讲义文字（节选）：A Quick Glance of CS329Z: Special Guests 7

**出现 1 · 04:24–04:46**（置信距离 6）

- **本页讲解**：[04:25] We have actually two special teams [04:28] who are going to show up in our class this quarter. [04:32] First, we will welcome the terminal bench team [04:35] to talk about how they design terminal bench [04:38] and a lot of questions you can share with them. [04:42] We will also welcome the suite bench team [04:44] to come to chat with us. [04:46] So for both lectures, it will be a team reunion
- **页前语境**：（无）
- **页后语境**：[04:50] from those two teams that created [04:52] a very fundamental evaluations in our field. [04:56] Course policy. [04:58] First, I think the biggest message that I want to highlight [05:01] is that you should use AI to learn.

### P08 — Class Activities

页面图：`slides/p008.png`（本地）｜飞书图文版 P008

> 讲义文字（节选）：Class Activities ● Project (40%) ○ Proposal  (5%) ○ Midway report (5%)  ○ Midpoint demo (5%) ○ Final submission (15%) ○ Final system demo (10%) ● Homeworks (15%) ● Homework-based quizzes (15%) ● Paper video (10%) ● Peer review (20%) 8

- 视频中**未稳定命中**该页，讲义文字（节选）：Class Activities ● Project (40%) ○ Proposal  (5%) ○ Midway report (5%)  ○ Midpoint demo (5%) ○ Final submission (15%) ○ Final system demo (10%) ● Homeworks (15%) ● Homework-based q

### P09 — Clarification on Class Activities [details to come]

页面图：`slides/p009.png`（本地）｜飞书图文版 P009

> 讲义文字（节选）：Clarification on Class Activities [details to come] ● Homework-based quiz ○ 15-min oral check-in on any part of your submission ● Paper video ○ Pick an agent paper not covered in class ○ Record a 10-min video presenting it ● Peer review ○ Paper videos, midpoint demos, agent evaluations, final system

- 视频中**未稳定命中**该页，讲义文字（节选）：Clarification on Class Activities [details to come] ● Homework-based quiz ○ 15-min oral check-in on any part of your submission ● Paper video ○ Pick an agent paper not covered in c

### P10 — Instructor Office Hours

页面图：`slides/p010.png`（本地）｜飞书图文版 P010

> 讲义文字（节选）：Instructor Office Hours  https://cs329z.stanford.edu/logistics.html#office-hours 10

- 视频中**未稳定命中**该页，讲义文字（节选）：Instructor Office Hours  https://cs329z.stanford.edu/logistics.html#office-hours 10

### P11 — Course Policy

页面图：`slides/p011.png`（本地）｜飞书图文版 P011

> 讲义文字（节选）：Course Policy ● Please familiarize yourself with Stanford's honor code.  ● You should use AI to learn.  ● Laptop use is strongly discouraged during the lecture. ● Each student will have a total of 3 free late (calendar) days.  ○ Peer review and final project papers cannot be turned in late under any

- 视频中**未稳定命中**该页，讲义文字（节选）：Course Policy ● Please familiarize yourself with Stanford's honor code.  ● You should use AI to learn.  ● Laptop use is strongly discouraged during the lecture. ● Each student will

### P12 — Prerequisites and Compute

页面图：`slides/p012.png`（本地）｜飞书图文版 P012

> 讲义文字（节选）：Prerequisites and Compute  ● Strongly recommended: CS 224N, 224V, CS 336, or equivalent  ● You are expected to know basic LLMs: to the extent that you  understand concepts like train/dev/test set, pretraining, fine-tuning,  alignment, prompting, etc. (We will not cover these in this course!) ● Compu

**出现 1 · 05:22–05:54**（置信距离 3）

- **本页讲解**：[05:19] so that you can be more focused. [05:22] Pre-requisite and compute. [05:24] So first, we strongly recommend that you [05:27] have taken any NLP or large language model related training, [05:33] you are expected to know basic LMs [05:35] since we are now going to cover fine tuning [05:37] or pre-training or alignment, et cetera. [05:41] In terms of compute, we are very grateful [05:44] that LOD Institute gives each student $200 [05:47] in terms of credits, and the thinking machine [05:50] will provide $250 for TINGER credits.
- **页前语境**：[05:01] is that you should use AI to learn. [05:07] You may want to get yourself familiar with the Stanford [05:09] honor code. [05:10] And laptop use is only allowed for ticking notes, et cetera. [05:15] And we strongly discourage the use during the lecture
- **页后语境**：[05:55] I want to switch a little bit to kind of conclude the logistics section by showing [06:00] a figure. This is a just like a specific instance of what's happening today. With a lot of data,

### P13 — Enrollment and Waitlist

页面图：`slides/p013.png`（本地）｜飞书图文版 P013

> 讲义文字（节选）：Enrollment and Waitlist ● The course is unfortunately at capacity ● Spots often open up in the first two weeks ● Lecture slides and videos will be posted online 13

- 视频中**未稳定命中**该页，讲义文字（节选）：Enrollment and Waitlist ● The course is unfortunately at capacity ● Spots often open up in the first two weeks ● Lecture slides and videos will be posted online 13

### P14 — （图示页）

页面图：`slides/p014.png`（本地）｜飞书图文版 P014

> 讲义文字（节选）：14

**出现 1 · 06:02–06:42**（置信距离 5）

- **本页讲解**：[06:00] a figure. This is a just like a specific instance of what's happening today. With a lot of data, [06:09] if you show on the top, this is actually homework score from two populations. People who use AI [06:17] and the people who do not use AI. Very interestingly, I think with AI, everyone's homework score are just [06:24] so great. But then if you look at the bottom, this is actually the exam score for the same [06:29] in population, before you in AI, [06:33] this is definitely more kind of shifted towards 100 here. [06:37] With AI, we have way more people data worse in their exams. [06:41] And I think we see this kind of pattern
- **页前语境**：[05:50] will provide $250 for TINGER credits. [05:55] I want to switch a little bit to kind of conclude the logistics section by showing
- **页后语境**：[06:43] very frequent these days. [06:47] The second example that I want to share with you [06:49] is actually from Anthropic. [06:51] They did a study with their own engineers [06:54] to figure out how the use of coding agent [06:58] actually impact coding. [07:00] As you can see from the left side,

### P15 — The Hidden Cost: Skills Erode

页面图：`slides/p015.png`（本地）｜飞书图文版 P015

> 讲义文字（节选）：The Hidden Cost: Skills Erode RCT, 52 engineers learning a new Python library, with vs. without AI assistance AI users scored 17% lower on follow-up quiz (~ two letter grades) Gap was most pronounced on debugging, the skill seniors  are made of Shen & Tamkin (Anthropic, 2026) https://www.anthropic.c

- 视频中**未稳定命中**该页，讲义文字（节选）：The Hidden Cost: Skills Erode RCT, 52 engineers learning a new Python library, with vs. without AI assistance AI users scored 17% lower on follow-up quiz (~ two letter grades) Gap 

### P16 — Use AI to learn how to learn : )

页面图：`slides/p016.png`（本地）｜飞书图文版 P016

> 讲义文字（节选）：Use AI to learn how to learn : ) It’s about you and your CS329Z 16

- 视频中**未稳定命中**该页，讲义文字（节选）：Use AI to learn how to learn : ) It’s about you and your CS329Z 16

### P17 — Lecture Overview · Course logistics (10 mins)

页面图：`slides/p017.png`（本地）｜飞书图文版 P017

> 讲义文字（节选）：Lecture Overview ●Course logistics (10 mins) ●History of agents (15 mins) ●Agent architectures (20 mins) ●Compound AI systems: RAG, tool use, MCP (10 mins) ●Key challenges: training, eval, safety (15 mins) Learning Objective: get familiar with an agent loop on top of LLMs, key  components of agents,

**出现 1 · 07:46–08:02**（置信距离 3）

- **本页讲解**：[07:43] continue to the history of agents. [07:47] One thing that I do want to mention [07:48] is that the learning objective today [07:52] is for you all to get familiar with agent [07:54] a loop on top of large image models [07:56] and the different key components. [07:59] So let's get started. [08:02] This is a word that's probably very, very popular today.
- **页前语境**：[07:23] So with that, I want to conclude the logistics by seeing [07:26] that we really hope that you can use AI to learn how to learn. [07:30] And this is really just about you and your CS329Z. [07:35] With that, any quick questions for logistics? [07:41] OK, if there is no question, we will
- **页后语境**：[08:06] And what I'm going to do next is to trace where this idea [08:10] actually came from, how it developed over the decades, [08:13] and why it suddenly tick off with large English models.

### P18 — Agents

页面图：`slides/p018.png`（本地）｜飞书图文版 P018

> 讲义文字（节选）：Agents 18

- 视频中**未稳定命中**该页，讲义文字（节选）：Agents 18

### P19 — History of Agents (before 1990)

页面图：`slides/p019.png`（本地）｜飞书图文版 P019

> 讲义文字（节选）：History of Agents (before 1990) ● The word “agent” from Latin agens, late 15th c; “one who acts”  ● First indexed “AI use” is from Hewitt, Bishop and Steiger in 1973 "A Universal Modular ACTOR Formalism," IJCAI 1973

**出现 1 · 08:18–08:50**（置信距离 1）

- **本页讲解**：[08:13] and why it suddenly tick off with large English models. [08:19] If you look at the more linguistic side of agents, [08:24] the word agent actually comes from Latin, [08:26] meaning that one who acts. [08:29] And this term also entered English in the later 14th century. [08:36] So in AI, the first index use of it [08:39] is in this specific educated paper from 1973, [08:44] where Hughes, and Besharp, and Steger [08:47] talk about this architecture called actor algorithm,
- **页前语境**：[08:02] This is a word that's probably very, very popular today. [08:06] And what I'm going to do next is to trace where this idea [08:10] actually came from, how it developed over the decades,
- **页后语境**：[08:50] where each actor is an active agent that waits for a message [08:55] and then does what the message tells them to do. [08:58] So the idea of software entities. [09:00] activities that act on their own is older than most people can think about. [09:07] And then I think like a few years after that, the contract and net protocol actually talk

### P20 — History of Agents (before 1990)

页面图：`slides/p020.png`（本地）｜飞书图文版 P020

> 讲义文字（节选）：History of Agents (before 1990) ● The word “agent” from Latin agens, late 15th c; “one who acts”  ● First indexed “AI use” is from Hewitt, Bishop and Steiger in 1973 ● Contract Net Protocol on agents negotiating tasks in 1980 ● Marvin Minsky on the Society of Mind in 1986

**出现 1 · 09:10–09:26**（置信距离 2）

- **本页讲解**：[09:07] And then I think like a few years after that, the contract and net protocol actually talk [09:13] about how agents dividing tasks with each other and the negotiating task. [09:19] This trend actually continues. [09:22] In Marvin Minsky's Society of Mans, they actually talk about how a group of sub-agents actually
- **页前语境**：[08:47] talk about this architecture called actor algorithm, [08:50] where each actor is an active agent that waits for a message [08:55] and then does what the message tells them to do. [08:58] So the idea of software entities. [09:00] activities that act on their own is older than most people can think about.
- **页后语境**：[09:28] work together to get something done. [09:30] And if you kind of reflect on this, this is actually the earlier idea of multi-agent orchestration.

### P21 — History of Agents (the 1990s)

页面图：`slides/p021.png`（本地）｜飞书图文版 P021

> 讲义文字（节选）：History of Agents (the 1990s) 21 (Pattie Maes, Designing  Autonomous Agents, 1994) Wooldridge and Jennings define an  agent by autonomy, social ability,  reactivity and proactivity (1995) Russell and Norvig's textbook (1995)  defines an agent as anything that  perceives through sensors and acts  thr

**出现 1 · 09:38–10:20**（置信距离 3）

- **本页讲解**：[09:30] And if you kind of reflect on this, this is actually the earlier idea of multi-agent orchestration. [09:38] I think that the history actually continues. [09:41] Around the 1990s, we actually see more and more emergence of software systems that serve [09:48] as agents, from petites designing autonomous agents to later people talk about agent as [09:57] as autonomy, social ability, reactivity, productivity, [10:01] trying to define agents in different ways. [10:04] The most familiar definition to many of us [10:08] is actually from Russell and Norvig, [10:10] which defines agents as anything that perceive [10:14] through sensors and acts through actuators here.
- **页前语境**：[09:22] In Marvin Minsky's Society of Mans, they actually talk about how a group of sub-agents actually [09:28] work together to get something done.
- **页后语境**：[10:21] We now kind of like enter a different stage, [10:23] which we call rehearsal learning era here. [10:27] This is a classic agent-environmental loop that many of us get familiar during RIO courses. [10:34] What happened here is that agents take action in the environment, and such action will receive

**出现 2 · 10:14–10:41**（文本对齐）

- **本页讲解**：[10:14] through sensors and acts through actuators here. [10:21] We now kind of like enter a different stage, [10:23] which we call rehearsal learning era here. [10:27] This is a classic agent-environmental loop that many of us get familiar during RIO courses. [10:34] What happened here is that agents take action in the environment, and such action will receive
- **页前语境**：[09:48] as agents, from petites designing autonomous agents to later people talk about agent as [09:57] as autonomy, social ability, reactivity, productivity, [10:01] trying to define agents in different ways. [10:04] The most familiar definition to many of us [10:08] is actually from Russell and Norvig, [10:10] which defines agents as anything that perceive
- **页后语境**：[10:41] a reward, and then they do the action based on specific state and the current reward. [10:47] This is a very classic agent-environmental loop from Saturn here, and then I think [10:52] we see more and more promises from this kind of setup. [10:58] DQN refers to Deep Queue Network.

### P22 — History of Agents: the RL Era

页面图：`slides/p022.png`（本地）｜飞书图文版 P022

> 讲义文字（节选）：History of Agents: the RL Era 22 Agent-environment  loop  (Sutton and Barto, 1998) DQN on Atari (Mnih et al., 2015)

**出现 1 · 11:00–11:26**（置信距离 2）

- **本页讲解**：[10:58] DQN refers to Deep Queue Network. [11:03] This actually from DeepMind earlier days [11:05] where they build AI systems [11:08] to actually solve specific games. [11:12] Now I think later you also see that AlphaGo and OpenAI 5 [11:19] showing that this kind of approach [11:21] actually can reach superhuman performance in like Go [11:24] and I think this one is .HATU.
- **页前语境**：[10:41] a reward, and then they do the action based on specific state and the current reward. [10:47] This is a very classic agent-environmental loop from Saturn here, and then I think [10:52] we see more and more promises from this kind of setup.
- **页后语境**：[11:27] So those were agents, but each of them [11:30] are actually trained for a specific task. [11:35] So what actually changed is the introduction [11:37] of large range models.

### P23 — History of Agents: the LLM Era

页面图：`slides/p023.png`（本地）｜飞书图文版 P023

> 讲义文字（节选）：History of Agents: the LLM Era  23 GPT3 and in context learning

**出现 1 · 11:38–12:18**（置信距离 4）

- **本页讲解**：[11:37] of large range models. [11:39] I think the first kind of impressive capability of LMs [11:43] is actually in context learning. [11:46] Built upon this kind of transformer-based architectures, [11:50] GPT-3 actually showed that you can just talk about a task [11:54] and give you a few demonstrations, [11:56] like in this particular example of field shot. [11:59] In order to do- [12:00] translation. You can offer certain examples and then the model can actually follow such examples [12:07] and then do the task. This entire process unlike previous systems I showed you, there's no [12:13] gradient update happening here. I think like not only like in terms of prompting or in context
- **页前语境**：[11:24] and I think this one is .HATU. [11:27] So those were agents, but each of them [11:30] are actually trained for a specific task. [11:35] So what actually changed is the introduction
- **页后语境**：[12:22] learning, prompting could do more than teach a model a new task. It turned out that models [12:30] themselves, they can also reason step by step and then use tools for the things that they cannot do [12:36] alone. So this particular example is called the chain of thought prompting. You can see that

### P24 — What LLMs Made Possible: Reasoning and Tool Use

页面图：`slides/p024.png`（本地）｜飞书图文版 P024

> 讲义文字（节选）：What LLMs Made Possible: Reasoning and Tool Use 24 Modular Reasoning,  Knowledge and  Language (MRKL, 2022)

**出现 1 · 13:16–13:52**（置信距离 5）

- **本页讲解**：[13:09] lot of follow-up work in terms of like web browser agent. One of the very interesting [13:16] architecture is actually called modular reasoning knowledge and the language. [13:21] I would view it as one of the first earlier systems to think about to use. [13:27] So basically, this architecture actually [13:30] decides which outside expert to send a request to. [13:34] Is this going to be a weather request? [13:37] So then I should use a weather API. [13:39] If this is a coding task, [13:42] maybe I should send it to a Python programming tool, etc. [13:46] So now the model actually can think [13:49] and it can take actions through tools. [13:52] So I think we now have both important pieces here.
- **页前语境**：[12:47] accurate answers in general. WebGPT was proposed by OpenAI. This actually enables language [12:56] model in earlier days to do to use like web browser so that it can actually look up since [13:02] online instead of only rely on memory or parameters. This actually leads to a lot a
- **页后语境**：[13:57] That is, models can reason step by step, [14:00] and the models that can use tools. [14:02] Those are two very, very important prerequisites [14:05] for the emergence of agents. [14:07] I'm going to show you a very short timeline [14:10] in what happened in history that is two years ago.

### P25 — The Emergence of “Agents”

页面图：`slides/p025.png`（本地）｜飞书图文版 P025

> 讲义文字（节选）：The Emergence of “Agents” Oct 2022 ReAct Nov 30, 2022 ChatGPT Mar 14, 2023 GPT-4 Mar 28, 2023 BabyAGI Mar 30, 2023 AutoGPT (Yao et al., 2022) https://github.com/yoheinakajima/babyagi_archive

**出现 1 · 15:22–16:02**（置信距离 4）

- **本页讲解**：[15:20] two open source projects came out [15:22] that really shaped what we think around agents. [15:26] The first one is called the Baby AJI. [15:29] it basically gave the model a go [15:32] and let it write its own task list, [15:35] walk through the task and add new ones as it goes. [15:41] AutoGPT was released, I think in the same months, [15:46] two days later, basically tried to connect the GPT-4 [15:50] to tools such as web search, file systems, et cetera, [15:54] and then let it keep going on its own [15:56] without a person really typing [15:59] next prompt each time. I think like now if you look back, it was definitely very ahead of time ideas.
- **页前语境**：[15:00] this is that, if you think about agents, [15:02] they really rely on the base model, [15:04] the strong capability from those base models. [15:07] So when JPG-4 came out, we have a much stronger model [15:11] that could follow long instructions [15:14] and the plan more reliably. [15:18] Within two weeks, there were actually
- **页后语境**：[16:07] The reality is that none of them actually really worked very well. But they got people's attention [16:14] and really opened our imagination about what's possible. I think that that's also probably the [16:20] time when the word agent really enters like everyday use. So I want to kind of go a little

### P26 — LLMs Getting Better: Model Capability

页面图：`slides/p026.png`（本地）｜飞书图文版 P026

> 讲义文字（节选）：LLMs Getting Better: Model Capability https://epoch.ai/data-insights/gpt-capabilities-progress

**出现 1 · 16:38–17:26**（置信距离 5）

- **本页讲解**：[16:35] since 2023. So this page, if you look at that, I only show the GPT-3, GPT-4 and GPT-5. [16:44] The underneath model actually is getting better and better. If you just contrast the GPT-3 versus [16:51] is GPT-4, we see that on MMOU, there is a 43% increase. [16:57] This is actually true for all the data sets that we have. [17:01] From GPT-4 to GPT-5, some of those data sets [17:04] actually didn't show up here because they got soft [17:08] or they saturated so that they cannot be used [17:10] as very reliable signals. [17:13] Instead, we actually introduced more evaluations, [17:16] such as GPQA, which is a very challenging QA setting. [17:21] and also harder and harder math problems here. [17:26] So the key message here is that each generation of base model
- **页前语境**：[16:14] and really opened our imagination about what's possible. I think that that's also probably the [16:20] time when the word agent really enters like everyday use. So I want to kind of go a little [16:28] bit deeper here to share with you the underlying model and also agents, how they have improved
- **页后语境**：[17:30] actually made a really big jump in terms of their performance. [17:34] And a stronger model means that the agent now can actually [17:38] reason better. [17:39] They can make fewer mistakes, hallucinate less, [17:43] and along the way, they can handle longer and longer tasks.

**出现 2 · 17:26–18:16**（文本对齐）

- **本页讲解**：[17:26] So the key message here is that each generation of base model [17:30] actually made a really big jump in terms of their performance. [17:34] And a stronger model means that the agent now can actually [17:38] reason better. [17:39] They can make fewer mistakes, hallucinate less, [17:43] and along the way, they can handle longer and longer tasks. [17:48] And then let's look at the agent side. [17:51] So the agent asset is also improving as well, [17:55] not only just like the raw model capability. [17:58] So this page is actually around. [18:00] like sweetbench verified. As you can see in January 2025, I think the performance is only [18:08] around 30 percent. But then over the last one year and a half, now that all the numbers actually …（另有 1 句）
- **页前语境**：[17:04] actually didn't show up here because they got soft [17:08] or they saturated so that they cannot be used [17:10] as very reliable signals. [17:13] Instead, we actually introduced more evaluations, [17:16] such as GPQA, which is a very challenging QA setting. [17:21] and also harder and harder math problems here.
- **页后语境**：（无）

### P27 — Agents Getting Better: Agentic Capability

页面图：`slides/p027.png`（本地）｜飞书图文版 P027

> 讲义文字（节选）：Agents Getting Better: Agentic Capability

**出现 1 · 18:20–18:48**（置信距离 3）

- **本页讲解**：[18:16] reached a very high stage here. And then right side of this is from astral release. So you can [18:23] see that OS world, which is a computer use evaluation. And also on terminal bench, which [18:29] which is more like a command line task, [18:32] the accuracy are just impressive. [18:35] There is also a trend that people start [18:37] to pay attention to the efficiency of the process. [18:40] This is why you are seeing that most of those curves [18:43] these days actually have both price [18:46] and accuracy there together.
- **页前语境**：（无）
- **页后语境**：[18:48] So this is how we get here. [18:51] It's a long history in the last 60 years. [18:54] So what I'm going to do next is to really open one app [18:58] and see what an agent is actually made of. [19:02] Any quick questions here?

**出现 2 · 20:06–20:26**（置信距离 3）

- **本页讲解**：[20:05] Yeah, so let me see the improvements [20:08] on the terminal bench 4.0. [20:10] We can see that GB 5.6 sole [20:13] had been sort of doing really bad [20:16] over the period of DPI costs. [20:19] I guess the DPI cost increased, the accuracy increased. [20:22] Right, do you think, is it,
- **页前语境**：[19:46] and it has showed the very interesting patterns [19:49] on solving open math problems and many other tasks. [19:52] I think with RSI, this pattern will get accelerated a lot. [19:57] So let's see, yes. [20:03] Let me go back to the last slide.
- **页后语境**：[20:26] what are the reasons for doing better [20:31] when DPI costs increase? [20:32] Also, what are the reasons for GPD6 extra much better? [20:37] Is it algorithmic development, is it like bigger model? [20:42] Yeah, for the question, the question is that [20:44] why when the models get better is much more expensive

**出现 3 · 20:56–21:02**（置信距离 3）

- **本页讲解**：[20:55] the API cost here is strongly associated [20:58] with like the number of tokens get. [21:00] the adjusted in the process.
- **页前语境**：[20:32] Also, what are the reasons for GPD6 extra much better? [20:37] Is it algorithmic development, is it like bigger model? [20:42] Yeah, for the question, the question is that [20:44] why when the models get better is much more expensive [20:48] and also why is extra better than their earlier models? [20:51] So in terms of the price and the better performance,
- **页后语境**：[21:02] So if you think longer, [21:04] the general pattern is that thinking longer, [21:07] thinking longer, [21:08] is actually going to lead to improve the performance. [21:11] So this is just a general trend. [21:13] And then in terms of why models are getting better [21:16] than their previous model, [21:18] I think there are many reasons. [21:20] This is also a topic we are going to go deep later

**出现 4 · 21:25–21:53**（文本对齐）

- **本页讲解**：[21:25] and the openness of large English models [21:27] and the proprietary model aspects. [21:31] The reality is that we do not know a lot [21:34] about how those models are trained. [21:36] Is it about a better data, [21:38] better distillation or other aspects? [21:43] Okay, let's now move to the agent architecture. [21:48] So I think like, if you think about like agents,
- **页前语境**：[21:04] the general pattern is that thinking longer, [21:07] thinking longer, [21:08] is actually going to lead to improve the performance. [21:11] So this is just a general trend. [21:13] And then in terms of why models are getting better [21:16] than their previous model, [21:18] I think there are many reasons. [21:20] This is also a topic we are going to go deep later [21:23] in terms of open weights models
- **页后语境**：[21:53] it has a really long history. [21:55] It get really accelerated with large English models. [21:59] And this is going to be the agent that we are going to talk about. [22:02] And I want to go back to this example from React [22:05] that I showed you. [22:07] So in this particular example, the agent [22:10] needs to think about what they are going to do.

### P28 — Lecture Overview · Course logistics (10 mins)

页面图：`slides/p028.png`（本地）｜飞书图文版 P028

> 讲义文字（节选）：Lecture Overview ●Course logistics (10 mins) ●History of agents (15 mins) ●Agent architectures (20 mins) ●Compound AI systems: RAG, tool use, MCP (10 mins) ●Key challenges: training, eval, safety (15 mins)

**出现 1 · 19:04–19:10**（置信距离 4）

- **本页讲解**：[19:02] Any quick questions here? [19:08] Okay. Um, yes.
- **页前语境**：[18:46] and accuracy there together. [18:48] So this is how we get here. [18:51] It's a long history in the last 60 years. [18:54] So what I'm going to do next is to really open one app [18:58] and see what an agent is actually made of.
- **页后语境**：[19:10] Do you think modal capacity or ability is going to saturate it in a few years, [19:17] or it's going to still like develop for like 10 years or so? [19:21] I think, uh, first, uh, [19:24] just to repeat the question, the question is, [19:26] will modal capabilities saturate or will it keep improving?

### P29 — Anatomy of an Agent

页面图：`slides/p029.png`（本地）｜飞书图文版 P029

> 讲义文字（节选）：Anatomy of an Agent (ReAct: Yao et al., 2022) the model →LLM Core Think[…] →Planning & Reasoning traces so far →Memory Act: →Tools Obs: →Environment

**出现 1 · 22:42–23:20**（置信距离 7）

- **本页讲解**：[22:40] Those are what we call planning and reasoning. [22:43] And then the traces so far, [22:45] every soon above the current step [22:48] is what we call memory. [22:51] And then the agent actually take actions [22:53] such as go to cabinet one or take a pepper shaker. [22:56] Those are what we call two calls. [23:00] And then those observations, [23:02] those are literally just like after each action, [23:06] what the agent sees from the environment. [23:09] You can see that at least that there are five components [23:11] if we just look at this very simple example from React. …（另有 1 句）
- **页前语境**：[22:20] And then if you read the right side top to the bottom, [22:24] the model first, the model itself is actually an LM core. [22:28] This is the foundation model underneath. [22:31] And then the thinking step here, [22:33] basically it says since like, [22:36] I need to find a pepper shaker more likely in cabinets.
- **页后语境**：[23:20] So this is meant to be a conceptual framework [23:25] uh, just to highlight the different components. [23:28] And then if you see different directions, [23:30] it actually didn't carry a lot of weights. [23:32] Uh, when we talk about agents, uh, [23:35] I want to just show you some kind of like core components here. [23:39] First, agents is built on top of large English models.

### P30 — LLM Core

页面图：`slides/p030.png`（本地）｜飞书图文版 P030

> 讲义文字（节选）：30 LLM Core Planning & Reasoning Memory Tools Retrieval, Calculator, Code, Search, File Operations… Agent actions: tool call, interaction, response to users Environment  (external world) Desktop OS, Web browser, Mobile apps, Games, Databases, etc act observe Agents: Key Components

**出现 1 · 25:46–26:50**（置信距离 2）

- **本页讲解**：[25:42] and more consistent actions. [25:46] And all of those actually lead to different terms [25:49] that you may heard of, such as two-call interaction, [25:53] response to users. [25:55] This is what we call agent actions. [25:58] And I think more importantly, [26:00] there is this environment part [26:02] that we haven't talked about. [26:04] So agent observe what's happening in the environment [26:06] and then take actions. [26:08] So what do you see on the screen right now? [26:11] This is actually a skeleton of an agent. …（另有 13 句）
- **页前语境**：[25:26] where despite the GPT-4 was like amazing, [25:29] it actually cannot solve three digits times three digits, [25:33] just like a simple multiplication problem. [25:36] So there are lots of those scenarios. [25:38] So two use really enable agents to take factual
- **页后语境**：[26:53] to talk about agents and our breakdown is not unique. [26:57] Different researchers actually use different labels. [27:00] For a long time, I think that there was a lot of debate around what is an agent, [27:05] what is not an agent, [27:06] what is agentic systems, [27:07] what is not agentic systems. [27:09] We are not going to do any debate in this class,

**出现 2 · 28:08–28:24**（置信距离 3）

- **本页讲解**：[28:07] So if you look at this, [28:09] I think the first thing that come to mind is [28:11] actually this planning and reasoning from this particular figure. [28:16] So then the question is, [28:19] what does that mean for our arms to reason and why does it help our agent?
- **页前语境**：[27:45] I think they really point to the same architecture here. [27:49] That is, an LOM reason, [27:52] remember and use tools and acts in a loop within its environment. [27:58] So now I'm going to go back to the diagram of those different components and [28:03] start to share with you different modules we have here.
- **页后语境**：[28:25] Um, I want to draw some kind of, uh, [28:29] metaphor to human reasoning here. [28:31] Uh, this action is probably a little bit controversial if you think about that. [28:35] There has been a lot of debate to see whether the reasoning of AI is similar to human reasoning. [28:41] Again, no debate in this course.

**出现 3 · 43:10–43:24**（置信距离 3）

- **本页讲解**：[43:07] We will go deep into this process in week two and three. [43:11] The next component that I want to quickly mention [43:14] is around the memory here. [43:16] You can actually do a lot of very creative design [43:19] in terms of how we want to make memory work. [43:23] Just to briefly share why we need a memory.
- **页前语境**：[43:04] So this is about planning and the reasoning module.
- **页后语境**：（无）

**出现 4 · 46:44–46:54**（置信距离 3）

- **本页讲解**：[46:39] rather than all the logs that have happened so far. [46:44] So this is about memory. [46:46] And then another very important thing [46:48] is about the to use here. [46:51] So to use, I will talk about this next Wednesday.
- **页前语境**：[46:34] If so, then I'm going to retrieve it and use it. [46:36] So this is more from a procedural perspective,
- **页后语境**：（无）

### P31 — Similar Definitions of Agents

页面图：`slides/p031.png`（本地）｜飞书图文版 P031

> 讲义文字（节选）：Similar Definitions of Agents https://lilianweng.github.io/posts/2023-06-23-agent/ Cognitive Language Agents  (Sumers and Yao, 2024)

**出现 1 · 27:16–27:42**（置信距离 3）

- **本页讲解**：[27:16] The left side is from an open-eye researcher back in 2023. [27:21] They talk about that, okay, [27:22] if you think about agents, [27:24] they use tools, they have memory, planning, action. [27:28] On the right side, this is around a cognitive language agents. [27:33] You can see that they have similar pieces such as memory, [27:36] with retrieval to read from it, [27:38] and also learning to write it to it, reasoning, etc.
- **页前语境**：[26:53] to talk about agents and our breakdown is not unique. [26:57] Different researchers actually use different labels. [27:00] For a long time, I think that there was a lot of debate around what is an agent, [27:05] what is not an agent, [27:06] what is agentic systems, [27:07] what is not agentic systems. [27:09] We are not going to do any debate in this class, [27:12] but I think that you can see the common components showing up here.
- **页后语境**：[27:42] This fact that those are different vocabularies, [27:45] I think they really point to the same architecture here. [27:49] That is, an LOM reason, [27:52] remember and use tools and acts in a loop within its environment. [27:58] So now I'm going to go back to the diagram of those different components and

### P32 — Agents: Key Components · LLM Core

页面图：`slides/p032.png`（本地）｜飞书图文版 P032

> 讲义文字（节选）：Agents: Key Components 32 LLM Core Planning & Reasoning Memory Tools Retrieval, Calculator, Code, Search, Read/Write Memory… Agent actions: tool call, interaction, response to users Environment  (external world) Desktop OS, Web browser, Mobile apps, Games, Databases, etc act observe

- 视频中**未稳定命中**该页，讲义文字（节选）：Agents: Key Components 32 LLM Core Planning & Reasoning Memory Tools Retrieval, Calculator, Code, Search, Read/Write Memory… Agent actions: tool call, interaction, response to user

### P33 — Reasoning and Planning

页面图：`slides/p033.png`（本地）｜飞书图文版 P033

> 讲义文字（节选）：Reasoning and Planning • For humans: mental  processes such as  deduction, analogy and  planning • For LLMs: intermediate  generations that imitate  various (but not all)  human mental processes • For agents: internal  actions that update the  agent’s own state 33 Action Observation

**出现 1 · 28:58–29:36**（置信距离 3）

- **本页讲解**：[28:54] and the planning that we all do for different task. [28:59] For LMs, I think you can think about them [29:02] as like chain of thought. [29:03] So in this particular example here, [29:05] most of the time we would call this kind of chain of thought [29:08] as a reasoning process. [29:11] Although one message I want to share with you all [29:14] is that this chain of thought may not be faithful [29:18] of what actually happened within LMs. [29:22] Um, for agents, by reasoning we mean [29:25] the internal actions that update the agent's own state. [29:29] So those are just like a different, uh, …（另有 2 句）
- **页前语境**：[28:35] There has been a lot of debate to see whether the reasoning of AI is similar to human reasoning. [28:41] Again, no debate in this course. [28:44] Um, but if you look at this process, [28:46] I think for humans, uh, [28:48] what does reasoning mean? [28:49] It means that, uh, [28:50] some mental process, uh, [28:52] such as deduction, analogy,
- **页后语境**：（无）

### P34 — Why is reasoning helpful for agents?

页面图：`slides/p034.png`（本地）｜飞书图文版 P034

> 讲义文字（节选）：Why is reasoning helpful for agents? 34 Obs Act Observation to Action mapping could be hard “The dish should be savory, and since salt is  out, I should find the soy sauce instead. It is in  the cabinet to my right…” Reasoning Reason to act 1. Generalization 2. Alignment You see a cabinet and a tabl

**出现 1 · 29:36–30:56**（置信距离 1）

- **本页讲解**：[29:33] So now let's look at a concrete example. [29:36] So why is reasoning helpful for agents? [29:40] So imagine we have an agent that's doing actions right now, [29:44] and at the t-step, [29:46] it observed that, um, [29:48] you are cooking a dish and the scene sought is out. [29:51] Then the next step, if you see an action of turn right, [29:56] if you just look at those two, [29:58] I at least I got confused. [30:00] OK, why is the agent actually turn right here, et cetera? [30:04] So the observation to action mapping is actually huge. [30:09] And then this can be very hard for audits …（另有 16 句）
- **页前语境**：（无）
- **页后语境**：[30:56] So this is why reasoning was actually [30:59] a first important component we are emphasizing. [31:04] So now just to understand why systems like React, [31:08] Beats, existing prompting matters, [31:11] I'm going to give you another example here.

### P35 — Reasoning without acting

页面图：`slides/p035.png`（本地）｜飞书图文版 P035

> 讲义文字（节选）：Reasoning without acting 35 Answer: iPod Standard Thought: Let's think step by step. Apple Remote was originally designed to  interact with Apple TV. Apple TV can be controlled by iPhone, iPad, and iPod  Touch. So the answer is iPhone, iPad, and iPod Touch. Answer: iPhone, iPad, iPod Touch Reason On

**出现 1 · 31:12–31:40**（置信距离 1）

- **本页讲解**：[31:11] I'm going to give you another example here. [31:13] This is an example from hotpot QE. [31:17] So it's asking you certain questions [31:21] and then standard prompting fail. [31:23] And if you just have a model that can reason [31:25] like chain of thought, it also failed here. [31:29] Basically, we have wrong answer. [31:32] This is actually more dangerous [31:33] because you have a very convincing reasoning trace [31:37] that's wrong. [31:38] So now let's look at if you have this kind of a loop
- **页前语境**：[30:53] can see why the agent did what it did. [30:56] So this is why reasoning was actually [30:59] a first important component we are emphasizing. [31:04] So now just to understand why systems like React, [31:08] Beats, existing prompting matters,
- **页后语境**：[31:41] of think, taking action, think, observation. [31:47] So in this particular example, [31:49] the model thinks that it needs to search Apple remote [31:52] since this is in the query [31:53] to find out what it was originally designed [31:56] to interact with Apple Remote. [31:58] Such a thought actually induces search actions

**出现 2 · 31:38–32:06**（文本对齐）

- **本页讲解**：[31:37] that's wrong. [31:38] So now let's look at if you have this kind of a loop [31:41] of think, taking action, think, observation. [31:47] So in this particular example, [31:49] the model thinks that it needs to search Apple remote [31:52] since this is in the query [31:53] to find out what it was originally designed [31:56] to interact with Apple Remote. [31:58] Such a thought actually induces search actions [32:02] and gets a long description of Apple Remote from Wikipedia.
- **页前语境**：[31:17] So it's asking you certain questions [31:21] and then standard prompting fail. [31:23] And if you just have a model that can reason [31:25] like chain of thought, it also failed here. [31:29] Basically, we have wrong answer. [31:32] This is actually more dangerous [31:33] because you have a very convincing reasoning trace
- **页后语境**：（无）

### P36 — Reasoning with acting

页面图：`slides/p036.png`（本地）｜飞书图文版 P036

> 讲义文字（节选）：Reasoning with acting 36 Question: Aside from the Apple Remote, what other device can control the  program Apple Remote was originally designed to interact with? ReAct (Reason + Act) ✓ Thought 1: I need to search Apple Remote and find the program it was originally designed to interact with. Act 1: S

**出现 1 · 32:06–32:32**（文本对齐）

- **本页讲解**：[32:02] and gets a long description of Apple Remote from Wikipedia. [32:06] In the second step, the model actually [32:08] used reasoning to extract the key information [32:11] from that specific page. [32:13] And they found that Apple Remote was actually [32:15] designed to interact with front row here. [32:19] Then the model thinks that maybe they should search front [32:21] row to find out what controls it. [32:25] But maybe the specific Wikipedia page [32:28] does not have such information, but some other articles have.
- **页前语境**：（无）
- **页后语境**：[32:32] So this process actually continues. [32:35] In the third step, the model actually [32:37] used reasoning to recover from extraction [32:40] and then search front row instead. [32:43] So when the model thinks that they have the correct answer, [32:46] they actually finish the task and return it. [32:49] So you can see that here, the reasoning traces actually

**出现 2 · 32:32–33:14**（置信距离 0）

- **本页讲解**：[32:28] does not have such information, but some other articles have. [32:32] So this process actually continues. [32:35] In the third step, the model actually [32:37] used reasoning to recover from extraction [32:40] and then search front row instead. [32:43] So when the model thinks that they have the correct answer, [32:46] they actually finish the task and return it. [32:49] So you can see that here, the reasoning traces actually [32:52] induce and adjust agent actions, [32:56] which help agents obtain new knowledge [32:59] to support their own. [33:00] reasoning process. And then one thing that I want to mention is that if you look at this, …（另有 2 句）
- **页前语境**：[32:11] from that specific page. [32:13] And they found that Apple Remote was actually [32:15] designed to interact with front row here. [32:19] Then the model thinks that maybe they should search front [32:21] row to find out what controls it. [32:25] But maybe the specific Wikipedia page
- **页后语境**：[33:19] baseline. And then you can see that compared to like just doing actions, which is act here, [33:26] React actually perform act constantly.

### P37 — Comparing ReAct with COT, SC

页面图：`slides/p037.png`（本地）｜飞书图文版 P037

> 讲义文字（节选）：Comparing ReAct with COT, SC • ReAct outperforms Act consistently • Hallucination is a serious problem  for CoT, and ReAct can help mitigate  37

**出现 1 · 33:28–34:02**（置信距离 3）

- **本页讲解**：[33:26] React actually perform act constantly. [33:30] One thing is that if you look at [33:32] the failure case from different reasoning paradigms, [33:36] let's do a very detailed breakdown. [33:39] If you compare chain of thoughts and the react, [33:42] in terms of failures like reasoning arrow, [33:45] actually react is very high. [33:47] Search result arrow, [33:49] react is also very high because [33:51] COT does not have search functions. [33:53] hallucination, hallucinating the reasoning traces or facts, [33:58] react is zero, and then chain of thought is actually 56 here.
- **页前语境**：[33:14] To show you how this actually works, chain of thought is a very straightforward prompting [33:19] baseline. And then you can see that compared to like just doing actions, which is act here,
- **页后语境**：[34:03] So in general, hallucination is a very serious problem for [34:07] chain of thoughts and many of those prompting technique, [34:09] and then react with this reasoning module taking [34:12] actions actually mitigate it a lot. [34:15] So you probably noticed that there is a term here called SC here.

**出现 2 · 34:16–34:22**（置信距离 4）

- **本页讲解**：[34:15] So you probably noticed that there is a term here called SC here. [34:22] uh, SC refers to self-consistency.
- **页前语境**：[33:58] react is zero, and then chain of thought is actually 56 here. [34:03] So in general, hallucination is a very serious problem for [34:07] chain of thoughts and many of those prompting technique, [34:09] and then react with this reasoning module taking [34:12] actions actually mitigate it a lot.
- **页后语境**：（无）

**出现 3 · 37:44–38:04**（置信距离 4）

- **本页讲解**：[37:36] In this slide, the true hallucination was zero. [37:44] How is that different from reasoning? [37:46] Like if there's a reasoning error and it's considerably high, [37:50] how is the hallucination zero? [37:51] Yeah. So there could be multiple figures, right? [37:55] Sometimes you fail not because of the hallucination, [37:58] but because such label may have a new gate. [38:01] Or because like you need to make sense from the current contacts,
- **页前语境**：（无）
- **页后语境**：[38:09] which is not about like getting the right kind of tool or information or things like that, [38:16] but more about like interpreting what has happened so far. [38:19] So they are slightly different in this process. [38:21] What would you say would be a reasoning error?

### P38 — Self-Consistency [Wang et al., 2023]

页面图：`slides/p038.png`（本地）｜飞书图文版 P038

> 讲义文字（节选）：Self-Consistency [Wang et al., 2023] • Prompt a language model using chain-of-thought (CoT) prompting  • Generate a diverse set of reasoning paths • Aggregate by choosing the most consistent answer in the final answer set

**出现 1 · 34:22–34:56**（置信距离 2）

- **本页讲解**：[34:22] uh, SC refers to self-consistency. [34:25] Uh, this is related to chain of thought as a prompting technique, [34:28] and it's a very intuitive, uh, trick that you can use. [34:32] Uh, so apparently you can prompt the large model, [34:35] uh, using chain of thought. [34:36] And instead of just getting one of them, [34:39] you can actually get a diverse set of reasoning traces. [34:42] You can aggregate by choosing the most consistent answer in the final answer set. [34:48] So this is, uh, majority voting to some extent, [34:51] but from a consistency perspective. [34:55] So after self-consistency, the process
- **页前语境**：（无）
- **页后语境**：[34:59] of actually making agents better at a reasoning [35:03] happens very, very frequently. [35:06] One of the very notable examples is called reflection. [35:11] Basically, the agents are going to reflect [35:13] through natural language feedback. [35:16] If you look at the left figure here,

**出现 2 · 34:55–35:21**（文本对齐）

- **本页讲解**：[34:51] but from a consistency perspective. [34:55] So after self-consistency, the process [34:59] of actually making agents better at a reasoning [35:03] happens very, very frequently. [35:06] One of the very notable examples is called reflection. [35:11] Basically, the agents are going to reflect [35:13] through natural language feedback. [35:16] If you look at the left figure here, [35:18] so let's see we have a current trajectory generated here. [35:21] This is the short-term memory here.
- **页前语境**：[34:32] Uh, so apparently you can prompt the large model, [34:35] uh, using chain of thought. [34:36] And instead of just getting one of them, [34:39] you can actually get a diverse set of reasoning traces. [34:42] You can aggregate by choosing the most consistent answer in the final answer set. [34:48] So this is, uh, majority voting to some extent,
- **页后语境**：[35:24] And then you can give that to an evaluator. [35:26] The evaluator is going to judge, is this [35:29] going to be correct or incorrect? [35:32] And then with those feedback, the agent [35:34] is going to do a self-reflection. [35:36] And then with those self-reflective content, [35:39] together with experience, they can actually

### P39 — Reflexion: agents reflect via natural language feedback

页面图：`slides/p039.png`（本地）｜飞书图文版 P039

> 讲义文字（节选）：Reflexion: agents reflect via natural language feedback (Shinn et al., 2023)   Reflexion agents verbally reflect on task feedback signals, then maintain  their own reflective text to induce better decision-making. 39

**出现 1 · 35:52–36:10**（置信距离 3）

- **本页讲解**：[35:49] models do self-reflect. [35:53] Just to show you that if you look at all the steps after [35:56] the reflection is actually. [36:00] are quite interesting in terms of why the model thinks such error occurred or they received [36:06] this particular evaluation outcome. So reflection actually works pretty well. I think if you reflect
- **页前语境**：[35:32] And then with those feedback, the agent [35:34] is going to do a self-reflection. [35:36] And then with those self-reflective content, [35:39] together with experience, they can actually [35:42] change what the actor is going to do or are going to see. [35:46] So this is a very earlier idea of letting
- **页后语境**：（无）

**出现 2 · 37:24–37:36**（置信距离 3）

- **本页讲解**：[37:20] Um, one, one minor thing I want to point out is that if you read the reflection paper, [37:25] They actually keep you in this world called the reinforce. [37:28] But reinforce is actually not [37:30] achieved from a reinforce learning perspective. [37:32] It's only from a self-reflection prompt aspect. [37:36] In this slide, the true hallucination was zero.
- **页前语境**：[37:01] there's like some finally full training steps to burn them into the weights? [37:05] Yes. Um, great question. [37:07] So reflection and many other similar self reflection techniques does not [37:12] involve fine tuning or any kind of gradient updates. [37:15] Most of them are actually implemented using, um, uh, prompt.
- **页后语境**：（无）

### P40 — Reduce error cases by using self-reflection to distill long, failed trajectories

页面图：`slides/p040.png`（本地）｜飞书图文版 P040

> 讲义文字（节选）：Reduce error cases by using self-reflection to distill long, failed trajectories  into relevant experiences that can be used as "self-hints" in the future 40 Reflexion: agents reflect via natural language feedback

**出现 1 · 36:10–36:54**（置信距离 1）

- **本页讲解**：[36:06] this particular evaluation outcome. So reflection actually works pretty well. I think if you reflect [36:15] on the process, it actually reduces errors by using like a soft reflection to really distill [36:20] like long field trajectories into relevant experience or rule breaks or reward signals [36:27] that can be used as soft hands in the future. [36:31] So from the figure, um, [36:33] you can see that compared to react only with reflection, [36:37] uh, it's definitely doing way better than the react system. [36:41] And similarly in terms of the, [36:43] uh, I think that this is the hallucination. [36:46] Uh, you can also see that it reduce hallucination a lot with this kind of self-reflection technique. [36:52] Is it like the included as a part of the problem or
- **页前语境**：（无）
- **页后语境**：[37:01] there's like some finally full training steps to burn them into the weights? [37:05] Yes. Um, great question. [37:07] So reflection and many other similar self reflection techniques does not [37:12] involve fine tuning or any kind of gradient updates.

**出现 2 · 39:56–40:16**（置信距离 1）

- **本页讲解**：[39:49] Yeah. So, uh, one thing I want to clarify is that I do use the, uh, sorry, not this page. [39:56] I do use the word like this tool here, [39:59] but this is actually not a very classic distillation we are talking about. [40:03] Here, it's really about, you have a lot of like trajectories of what happened so far, right? [40:08] And then, um, in general, you may just rely on models to interpret what happened so far, [40:12] and then like do actions based on that. [40:15] With self-reflection, the model actually think about that,
- **页前语境**：[39:22] Do you think the process is a distillation of the ball itself? If so, is the distillation [39:43] going to cost like, like, is this reflection going to cost some overbidding? It's action.
- **页后语境**：[40:19] and then trying to compress that into something that's shorter. [40:23] So in this process, [40:24] one word to use is distill. [40:27] You can also use it as abstract or synthesized. [40:31] So this is very different than the classic distillation technique, [40:34] which is more about getting other products from

### P41 — Multi-agent debate to improve reasoning [Du et al.,

页面图：`slides/p041.png`（本地）｜飞书图文版 P041

> 讲义文字（节选）：Multi-agent debate to improve reasoning [Du et al.,  2023] 41

**出现 1 · 40:54–41:16**（置信距离 3）

- **本页讲解**：[40:53] So earlier days, researchers used multi-agent debate [40:58] to improve reasoning performance. [41:00] And this literally means that you [41:02] are going to have multiple agents doing [41:04] the same task solving. [41:06] And then after each round, you let them read each other's [41:10] reasoning and let them kind of debate, [41:12] just like how you talk about some decisions [41:16] with your teammates.
- **页前语境**：[40:31] So this is very different than the classic distillation technique, [40:34] which is more about getting other products from [40:37] other models and then do training on top of them. [40:40] Okay, let's continue. [40:43] So in addition to this kind of like reflection, self-consistency. [40:48] Another trend that's very [40:49] interesting is actually around a multi-agent debate.
- **页后语境**：[41:17] And then agents can actually like really leverage

### P42 — Multi-agent debate to improve reasoning [Du et al., 2023]

页面图：`slides/p042.png`（本地）｜飞书图文版 P042

> 讲义文字（节选）：Multi-agent debate to improve reasoning [Du et al., 2023] 42

**出现 1 · 41:18–41:26**（置信距离 6）

- **本页讲解**：[41:17] And then agents can actually like really leverage [41:20] those diverse perspectives [41:22] and then maybe make some final decision here. [41:26] I think of this multi agent technique,
- **页前语境**：[41:16] with your teammates.
- **页后语境**：[41:29] in earlier days is a very useful prompting method. [41:34] The assumption at that time is that each individual model [41:37] is not strong enough. [41:39] So we actually use this kind of multi agent setup [41:43] as a way to prompt the model. [41:45] When models get very powerful today,

### P43 — Coordinate with Orchestrator

页面图：`slides/p043.png`（本地）｜飞书图文版 P043

> 讲义文字（节选）：Coordinate with Orchestrator https://www.microsoft.com/en-us/research/publication/magentic-one-a-generalist-multi-agent-system-for-solving-complex-tasks/

**出现 1 · 42:26–43:04**（置信距离 2）

- **本页讲解**：[42:23] to set up many agents, and then use a orchestrator [42:27] to orchestrate the different agents [42:29] to work towards the same task. [42:32] So this is a very earlier system from Microsoft [42:34] called Magintic here. [42:38] Basically, if you have a bigger task, [42:40] the orchestrator is going to break them down [42:42] into different components. [42:44] And you can see that the first part [42:46] gets assigned to a file server, and then to a coder, [42:50] and then to a computer terminal, et cetera. [42:52] And each agent basically takes care of each specific task. …（另有 3 句）
- **页前语境**：[42:06] Maybe this agent is particularly designed [42:08] to take care of health care. [42:10] And that agent is designed to help you [42:12] with sensitive information, et cetera. [42:16] So after multi-agent, another way to really kind of improve [42:22] this kind of reasoning is actually
- **页后语境**：[43:07] We will go deep into this process in week two and three.

### P44 — Agents: Key Components · LLM Core

页面图：`slides/p044.png`（本地）｜飞书图文版 P044

> 讲义文字（节选）：Agents: Key Components 44 LLM Core Planning & Reasoning Memory Tools Retrieval, Calculator, Code, Search, Read/Write Memory… Agent actions: tool call, interaction, response to users Environment  (external world) Desktop OS, Web browser, Mobile apps, Games, Databases, etc act observe

- 视频中**未稳定命中**该页，讲义文字（节选）：Agents: Key Components 44 LLM Core Planning & Reasoning Memory Tools Retrieval, Calculator, Code, Search, Read/Write Memory… Agent actions: tool call, interaction, response to user

### P45 — The Need for Memory

页面图：`slides/p045.png`（本地）｜飞书图文版 P045

> 讲义文字（节选）：The Need for Memory  Context window cannot possibly hold all the event streams Even if possible, might be hard to attend to relevant events, or digest over them 45 Generative agents  (Park et al., 2025)

**出现 1 · 43:24–43:42**（置信距离 3）

- **本页讲解**：[43:23] Just to briefly share why we need a memory. [43:28] Two reasons, first is, despite our context window [43:32] for large-language models are getting bigger and bigger, [43:36] still, context window cannot hold all the event stream [43:40] happen so far. [43:42] So if you think about long horizon task
- **页前语境**：（无）
- **页后语境**：[43:44] we are talking about today, [43:45] where agents can actually work on your project [43:48] for more than three hours, [43:49] that's actually a lot, a lot of data. [43:52] And it's really hard to fit that into context window.

**出现 2 · 43:54–44:06**（置信距离 3）

- **本页讲解**：[43:52] And it's really hard to fit that into context window. [43:55] The second is that even that's possible. [44:00] It may be really hard for the agent [44:02] to figure out what is a relevant piece of information [44:05] I should use. [44:06] Think about that if you have 1,000 documents there,
- **页前语境**：[43:42] So if you think about long horizon task [43:44] we are talking about today, [43:45] where agents can actually work on your project [43:48] for more than three hours, [43:49] that's actually a lot, a lot of data.
- **页后语境**：[44:08] you store them in your contacts. [44:11] And then basically each time, [44:13] if you need to find the right document, [44:16] this is actually very kind of time consuming [44:18] since you have such a big search space.

**出现 3 · 44:22–44:46**（置信距离 4）

- **本页讲解**：[44:22] So the bottom is actually a very interesting design [44:25] from the generative agents, the small vial project, [44:29] where they were trying to build agents [44:31] that can simulate the people living in a small town. [44:35] And then in their design, they actually [44:37] need to use the memory stream to make sure [44:39] that we can keep track of what happened to each individual [44:43] so that the story can continue.
- **页前语境**：[44:06] Think about that if you have 1,000 documents there, [44:08] you store them in your contacts. [44:11] And then basically each time, [44:13] if you need to find the right document, [44:16] this is actually very kind of time consuming [44:18] since you have such a big search space.
- **页后语境**：（无）

### P46 — Different Types of Memory

页面图：`slides/p046.png`（本地）｜飞书图文版 P046

> 讲义文字（节选）：Different Types of Memory Note: we only categorize based on memory content, which is inspired by human long-term memory systems  Type by content Definition Examples Episodic memory Stores experience Generative agents  [Park et al., 2023] Semantic memory Stores knowledge Procedural  memory Stores ski

**出现 1 · 44:46–45:32**（置信距离 4）

- **本页讲解**：[44:43] so that the story can continue. [44:47] There are different type of memories you can design. [44:51] If you think about what kind of things to store, [44:55] episodic memory here literally refers to restore everything like raw logs. [45:00] every sentence the agent has shared with users, [45:03] every sentence that the users have provided to agents. [45:08] Semantic memory means that instead of thinking [45:11] about this kind of raw logs, [45:13] we may want to remember like semantic events [45:18] since those may be more useful. [45:21] Procedural memory, you store scales. [45:23] Instead of like all the specificity, …（另有 2 句）
- **页前语境**：（无）
- **页后语境**：（无）

**出现 2 · 51:36–52:16**（置信距离 4）

- **本页讲解**：[51:34] If you just think about how to design memory systems, [51:38] instead of letting them decide what to memorize, [51:42] the episodic memory literally just [51:44] tells them to remember everything. [51:46] So everything happened so far. [51:48] So this is more from a heuristic perspective. [51:50] And semantic memory, you may need [51:52] to have some separate module to teach them [51:55] that instead of remembering everything, [51:59] you may want to remember important information. [52:02] Then you can actually give demonstrations [52:04] of what is important information. …（另有 5 句）
- **页前语境**：[51:17] we are going to cover later. [51:21] Any quick questions until this point? [51:29] So this is actually related to the memory design.
- **页后语境**：[52:18] can get a little bit tricky. [52:21] There was this example, I think, do I have it today? [52:25] I don't have it on my slides today, [52:26] but earlier this year, some people are using open clock [52:31] to manage their email. [52:33] And then all of a sudden, Open Cloud actually [52:35] starts to delete this user's email.

### P47 — Episodic Memory

页面图：`slides/p047.png`（本地）｜飞书图文版 P047

> 讲义文字（节选）：Episodic Memory • Write: append-only event streams • Read: retrieval based on heuristic scores 47

**出现 1 · 45:32–45:46**（置信距离 6）

- **本页讲解**：[45:28] What is a procedural of how we do certain type of things? [45:32] So if you go deep into this process, [45:35] this is actually an example of episodic memory. [45:38] You can see that literally we are storing [45:40] every single time step, and then what [45:43] happened at that time step.
- **页前语境**：（无）
- **页后语境**：（无）

### P48 — Semantic Memory

页面图：`slides/p048.png`（本地）｜飞书图文版 P048

> 讲义文字（节选）：Semantic Memory • Write: LLM reasoning over events • Read: retrieval 48

**出现 1 · 45:46–46:06**（置信距离 3）

- **本页讲解**：[45:43] happened at that time step. [45:46] With semantic memory, we actually [45:48] can do some synthesize of what happened [45:51] over the agent trajectories, and then literally have [45:55] this small summary box as a way to remember what [46:00] has happened in the last several minutes. [46:03] So this is what we mean by semantic memory.
- **页前语境**：（无）
- **页后语境**：（无）

### P49 — Procedural Memory [Wang et al., 2023]

页面图：`slides/p049.png`（本地）｜飞书图文版 P049

> 讲义文字（节选）：Procedural Memory [Wang et al., 2023] • Write: Code-based skills • Read: Embedding retrieval 49

**出现 1 · 46:06–46:36**（置信距离 4）

- **本页讲解**：[46:03] So this is what we mean by semantic memory. [46:07] Procedural memory, you can actually [46:08] check out this Voyager paper from NVIDIA, [46:11] where they were trying to teach agents to play, [46:15] I think, this Minecraft here, where [46:18] if the agent figure out how to use a new skill or a new tool, [46:23] you actually want to abstract that into a skill [46:26] and store it in your skill library. [46:28] And then whenever you have a new task, [46:30] you want to see, do I have a skill [46:32] that I can use from a skill library? [46:34] If so, then I'm going to retrieve it and use it.
- **页前语境**：（无）
- **页后语境**：[46:36] So this is more from a procedural perspective, [46:39] rather than all the logs that have happened so far.

### P50 — Agents: Key Components · LLM Core

页面图：`slides/p050.png`（本地）｜飞书图文版 P050

> 讲义文字（节选）：Agents: Key Components 50 LLM Core Planning & Reasoning Memory Tools Retrieval, Calculator, Code, Search, Read/Write Memory… Agent actions: tool call, interaction, response to users Environment  (external world) Desktop OS, Web browser, Mobile apps, Games, Databases, etc act observe

- 视频中**未稳定命中**该页，讲义文字（节选）：Agents: Key Components 50 LLM Core Planning & Reasoning Memory Tools Retrieval, Calculator, Code, Search, Read/Write Memory… Agent actions: tool call, interaction, response to user

### P51 — Toolformer: LLMs can teach themselves to use tools

页面图：`slides/p051.png`（本地）｜飞书图文版 P051

> 讲义文字（节选）：Toolformer: LLMs can teach themselves to use tools • Toolformer trains LMs to  decide which APIs to call,  when to call them, what  arguments to pass, and how to  best incorporate the results. • Tools: calculator, Q&A system,  search engine, translation  system, calendar. 51

**出现 1 · 46:54–48:36**（置信距离 4）

- **本页讲解**：[46:51] So to use, I will talk about this next Wednesday. [46:55] But just to give you a quick highlight of what this means, [46:59] we all know that right now, you can actually [47:02] enable agents to use different type of tools, [47:04] such as search, such as coding agent, et cetera. [47:09] So in earlier days, the tool use [47:13] is actually triggered in the actual decoding process. [47:17] So if you read the right part, the sentence, [47:21] maybe let's just read the first one, [47:23] the New England Journal of Medicine [47:25] is registered a trademark of, [47:28] so if you need to do some kind of information generation, …（另有 21 句）
- **页前语境**：（无）
- **页后语境**：[48:38] use a wide range of tools. [48:40] But they actually all get inspired [48:43] on top of setups like this. [48:47] More recently, Gorilla from Berkeley [48:50] actually tried to teach our arms to use solvents of APIs.

### P52 — Gorilla: LLMs connected with massive APIs (Patil et al., 2023)

页面图：`slides/p052.png`（本地）｜飞书图文版 P052

> 讲义文字（节选）：Gorilla: LLMs connected with massive APIs (Patil et al., 2023) 52

**出现 1 · 48:54–49:32**（置信距离 3）

- **本页讲解**：[48:50] actually tried to teach our arms to use solvents of APIs. [48:56] So what they did is that they actually [48:58] look at Hugging Face, Torch Hub, and also TensorFlow Hub, [49:03] where there are over 1,600 APIs. [49:07] And then they basically generate the synthetic data from that [49:10] and then trend a 7 billion parameter model on top of that. [49:15] At the inference time, if we look at this example, [49:18] if the user says that I want to see some cats dancing [49:22] in celebration, then you are going to do a retrieval here. [49:26] probably you are going to use a stable diffusion. [49:29] And then you get this image out here.
- **页前语境**：[48:36] Today, I think our agents can actually [48:38] use a wide range of tools. [48:40] But they actually all get inspired [48:43] on top of setups like this. [48:47] More recently, Gorilla from Berkeley
- **页后语境**：[49:32] Otherwise, if you think about this, [49:35] the base model needs to have the capability [49:37] to understand this and then give this output of the image. [49:41] But now we can actually delegate that to an external tool, [49:45] such as stable diffusion. [49:47] Then we can gather the task down [49:49] without requiring the underneath model [49:51] to even do this kind of image generation.

**出现 2 · 49:56–50:08**（置信距离 5）

- **本页讲解**：[49:51] to even do this kind of image generation. [49:56] With Gorilla, I think the results are quite impressive. [49:59] So if you look at the reduction to hallucination, [50:03] it's actually pretty good, like very few hallucinations [50:07] and pretty high accuracy.
- **页前语境**：[49:35] the base model needs to have the capability [49:37] to understand this and then give this output of the image. [49:41] But now we can actually delegate that to an external tool, [49:45] such as stable diffusion. [49:47] Then we can gather the task down [49:49] without requiring the underneath model
- **页后语境**：[50:09] I think this actually makes sense, [50:11] because without so many tools like use or understanding, [50:16] you actually have to rely on the model [50:18] themselves to do this task. [50:20] But now you can actually do more factual and reasonable [50:24] generation. [50:26] So this is around the two use. [50:28] We will go deep into that next Wednesday.

### P53 — Putting It All Together: Skeleton of an Agent

页面图：`slides/p053.png`（本地）｜飞书图文版 P053

> 讲义文字（节选）：Putting It All Together: Skeleton of an Agent 53 LLM Core Planning & Reasoning Memory Tools Retrieval, Calculator, Code, Search, Read/Write Memory… Agent actions: tool call, interaction, response to users Environment  (external world) Desktop OS, Web browser, Mobile apps, Games, Databases, etc act o

**出现 1 · 50:30–51:20**（置信距离 3）

- **本页讲解**：[50:28] We will go deep into that next Wednesday. [50:31] So if you put everything together, [50:33] this is actually the skeleton of an agent. [50:36] Our core, the reason and the plan. [50:39] The memory actually carries states across steps [50:43] and different tasks, tools to reach out [50:46] to diverse APIs, available tools we have, [50:50] and also an environment that agents can actually [50:53] take actions and observe states from. [50:57] So every agent that you are going to build, [50:59] whether it's going to. [51:00] to write code, browse the web, or runs a terminal. …（另有 5 句）
- **页前语境**：[50:09] I think this actually makes sense, [50:11] because without so many tools like use or understanding, [50:16] you actually have to rely on the model [50:18] themselves to do this task. [50:20] But now you can actually do more factual and reasonable [50:24] generation. [50:26] So this is around the two use.
- **页后语境**：[51:21] Any quick questions until this point? [51:29] So this is actually related to the memory design. [51:34] If you just think about how to design memory systems,

### P54 — Lecture Overview · Course logistics (10 mins)

页面图：`slides/p054.png`（本地）｜飞书图文版 P054

> 讲义文字（节选）：Lecture Overview ●Course logistics (10 mins) ●History of agents (15 mins) ●Agent architectures (20 mins) ●Compound AI systems: RAG, tool use, MCP (10 mins) ●Key challenges: training, eval, safety (15 mins)

**出现 1 · 53:42–53:48**（置信距离 5）

- **本页讲解**：[53:41] Um, so next I want to talk about, [53:44] uh, Compound AI systems. [53:46] Uh, we just, like, put together different pieces.
- **页前语境**：[53:18] agent perspective. So this actually leads to a lot of the email deletion. So I think this is a [53:23] very good question. It's going to be a very critical design of how we make sure the memory [53:28] is faithful and also can enable very reasonable inductions. [53:33] Okay. Um, if there's no more question, [53:39] we will, uh, continue.
- **页后语境**：[53:48] Um, but now, like, um, [53:51] if you think about this, like, [53:52] how real products actually combine, [53:55] uh, LM with other components. [53:58] Um, this is what I call Compound AI systems. [54:00] I'm going to briefly talk about different modules here, [54:03] but we have specific lectures to go deeper there.

### P55 — Agents: Three Layers

页面图：`slides/p055.png`（本地）｜飞书图文版 P055

> 讲义文字（节选）：Agents: Three Layers Despite many components, agent engineering can be divided into: The system (architecture design etc.) The data (training examples, demonstrations, context) The evals ( + the metric)

**出现 1 · 54:06–55:20**（置信距离 6）

- **本页讲解**：[54:07] I think one thing people often get overwhelmed is that [54:12] when we think about agents, [54:14] there seems to be a lot of components happening. [54:16] There are LM core, [54:18] there are plenty memory to use environment, et cetera. [54:22] And to keep all of those manageable, [54:25] it helps to think about agent engineering [54:28] as some kind of more principled ways of understanding. [54:32] So we are going to divide this into three layers, [54:35] and our course is also set up in similar order. [54:39] First, I think this is the system layer. [54:42] This is the architecture, which components agent has …（另有 11 句）
- **页前语境**：[53:46] Uh, we just, like, put together different pieces. [53:48] Um, but now, like, um, [53:51] if you think about this, like, [53:52] how real products actually combine, [53:55] uh, LM with other components. [53:58] Um, this is what I call Compound AI systems. [54:00] I'm going to briefly talk about different modules here, [54:03] but we have specific lectures to go deeper there.
- **页后语境**：[55:25] So the metric actually deserves a lot of care when we think about this. [55:29] So most of what we are going to cover in this course will be mapped into those three layers. [55:35] And when an agent is not doing well, or your agent is not like working as expected, I think

**出现 2 · 55:44–55:50**（置信距离 7）

- **本页讲解**：[55:41] a good first question to ask is, which layer the problem may occur? [55:46] is it in the system, is it in the data, [55:48] or is it in the evaluation? [55:50] This is also a guiding principle for us to debug,
- **页前语境**：[55:20] Making the wrong metric can make a weak agent look nice. [55:25] So the metric actually deserves a lot of care when we think about this. [55:29] So most of what we are going to cover in this course will be mapped into those three layers. [55:35] And when an agent is not doing well, or your agent is not like working as expected, I think
- **页后语境**：[55:53] like how to make the agents better. [55:55] So let's just quickly go through the system layer here. [56:00] Key design choice at the system layer [56:03] is who decided the steps, [56:06] like who decides like memories, things like that. [56:08] Is it going to be like the agents

### P56 — Workflows vs. Agents: Who Decides the Steps?

页面图：`slides/p056.png`（本地）｜飞书图文版 P056

> 讲义文字（节选）：Workflows vs. Agents: Who Decides the Steps? Both are compound AI systems: an LLM plus other components • Workflow: code fixes the steps (e.g., Agentless, AlphaCode 2) • Agent: the LLM decides the steps (e.g., SWE-agent) Zaharia et al., The Shift from Models to Compound AI Systems, BAIR, 2024 (https

**出现 1 · 57:30–58:04**（置信距离 4）

- **本页讲解**：[57:30] So, I want to just share one example here, [57:33] that is workflow system can actually be very, very strong. [57:39] So, on my screen, [57:40] this is actually alpha code of two. [57:43] It actually generates up to millions of [57:45] candidate programs and then test and rank them, [57:49] and then it reach almost 87 percent of human competitors. [57:56] This is a huge jump from alpha code of one. [58:00] The next common workflow pattern I think has been widely used in industry in the past is called Retrieval Augmented Generation, RAG.
- **页前语境**：[57:08] it actually choose which files to open, [57:11] what to run and what it's done. [57:14] So you can see that it's actually more flexible. [57:16] It also gives more responsibility [57:19] to the model underneath it. [57:22] So workflow, not like if I just like to stop here, [57:26] you probably think about like, [57:27] okay, then why do we even need a workflow here?
- **页后语境**：（无）

### P57 — Retrieval Augmented Generation (RAG)

页面图：`slides/p057.png`（本地）｜飞书图文版 P057

> 讲义文字（节选）：Retrieval Augmented Generation (RAG) 57 1. RETRIEVE Search your  documents for  relevant info 2. AUGMENT Add context to the  user's question 3. GENERATE LLM answers using  retrieved facts RAG connects LLMs to external knowledge sources in real-time

**出现 1 · 58:04–58:44**（置信距离 3）

- **本页讲解**：[58:00] The next common workflow pattern I think has been widely used in industry in the past is called Retrieval Augmented Generation, RAG. [58:10] This has a lot of things to do with open question-and-answering. [58:15] Basically, RAG connects large range models to external knowledge source in real time. [58:21] So if you have a specific query that may rely on the weather API or weather website, [58:28] Then you go there, read the related content, [58:31] use that to augment your current query as contacts. [58:36] Then on top of that, [58:37] do generation to give users more factual and consistent answers.
- **页前语境**：（无）
- **页后语境**：（无）

### P58 — Tool Use: Anatomy of a Call

页面图：`slides/p058.png`（本地）｜飞书图文版 P058

> 讲义文字（节选）：Tool Use: Anatomy of a Call 58 Select which tool, from  the schemas in  context → Arguments typed fields,  filled from the  task → Validate schema check,  constrained  decoding → Execute sandboxed;  result returns to  context Example: “What does test.py contain?” read_file Chosen from the  tools in 

**出现 1 · 58:44–59:58**（置信距离 4）

- **本页讲解**：[58:37] do generation to give users more factual and consistent answers. [58:44] What actually happens in a single tool call? [58:48] I mean, previously I mentioned about the algorithms. [58:52] If you think about what actually happens from a system perspective, [58:56] there are actually multiple stage. [58:58] First, the model needs to select a tool from the schemas it has from the context. [59:04] And then arguments, it needs to fill in all the tapped fields from the task. [59:10] Validator means that those arguments need to be checked against the schema. [59:14] Sometimes there may be enforcement with constraint decoding [59:18] so that the model actually cannot produce a ill-formed call here. [59:23] Final step is execution. [59:25] the tool get around, and then you're in a sandbox. …（另有 11 句）
- **页前语境**：（无）
- **页后语境**：[60:00] the execution perspective. [60:04] I think the reality is that if every AI application [60:08] had to write a very custom integrations for every tool, [60:11] then NASA will really like scale up.

### P59 — Model Context Protocol (MCP)

页面图：`slides/p059.png`（本地）｜飞书图文版 P059

> 讲义文字（节选）：Model Context Protocol (MCP) 59 https://modelcontextprotocol.io/docs/2026-07-28/learn/architecture

**出现 1 · 60:14–61:08**（置信距离 6）

- **本页讲解**：[60:11] then NASA will really like scale up. [60:14] The model context protocol MCP [60:17] is actually a standard protocol [60:19] to make sure such connection can happen. [60:23] So on the left side, you can see that [60:24] we have different AI applications, [60:27] such as cloud desk, a desktop, [60:30] IDE and the code editor, such as Cloud Code. [60:34] On the right, those are different data sources and tools, [60:37] database, such as SQL, Google Drive, deployment tools, [60:43] or even productivity tools, such as Slack, Google Maps, [60:46] et cetera. …（另有 6 句）
- **页前语境**：[59:58] So this is actually what's happening from a. [60:00] the execution perspective. [60:04] I think the reality is that if every AI application [60:08] had to write a very custom integrations for every tool,
- **页后语境**：[61:08] So in the next five minutes, [61:10] I'm going to quickly mention about the key challenges here, [61:14] just to share with you that [61:15] despite the agent being very impressive, [61:18] I think they also create a lot of emerging challenges [61:23] for us to be aware of. [61:26] So to give you a very quick overview [61:28] of what we are going to cover, reliability.

### P60 — Lecture Overview · Course logistics (10 mins)

页面图：`slides/p060.png`（本地）｜飞书图文版 P060

> 讲义文字（节选）：Lecture Overview ●Course logistics (10 mins) ●History of agents (15 mins) ●Agent architectures (20 mins) ●Compound AI systems: RAG, tool use, MCP (10 mins) ●Key challenges: training, eval, safety (15 mins)

- 视频中**未稳定命中**该页，讲义文字（节选）：Lecture Overview ●Course logistics (10 mins) ●History of agents (15 mins) ●Agent architectures (20 mins) ●Compound AI systems: RAG, tool use, MCP (10 mins) ●Key challenges: trainin

### P61 — Key Challenges in Building Agents

页面图：`slides/p061.png`（本地）｜飞书图文版 P061

> 讲义文字（节选）：Key Challenges in Building Agents Reliability Errors compound in agent setup Training Sparse reward, long horizon, expensive rollouts Long-horizon Context grows and drifts  Safety Task success ≠ safe behavior Evaluation What and how to evaluate

**出现 1 · 61:30–62:06**（置信距离 2）

- **本页讲解**：[61:28] of what we are going to cover, reliability. [61:31] If you build agents, you know that there [61:35] is going to be a lot of like arrow compound cascade. [61:39] To true agents, the reward signal sometimes [61:42] can be very sparse. [61:44] It's usually like a long horizon task. [61:46] Very, very expensive to do roll out. [61:49] The long horizon also give us a lot of challenge [61:52] in terms of contacts increase. [61:55] Safety is a big topic. [61:57] Also, evaluation is very, very hard. [61:59] It's probably like, I think it's one of the undervalued aspects …（另有 2 句）
- **页前语境**：[61:08] So in the next five minutes, [61:10] I'm going to quickly mention about the key challenges here, [61:14] just to share with you that [61:15] despite the agent being very impressive, [61:18] I think they also create a lot of emerging challenges [61:23] for us to be aware of. [61:26] So to give you a very quick overview
- **页后语境**：（无）

### P62 — Reliability vs Evaluation

页面图：`slides/p062.png`（本地）｜飞书图文版 P062

> 讲义文字（节选）：Reliability vs Evaluation 01 Consistency across runs Do agents produce the  same outcome when given  the same task twice?  02 Robustness to perturbations How do agents respond to  small, realistic shifts in  prompts, tools, etc?  03 Predictable failure modes When agents fail, do they  fail in legibl

**出现 1 · 62:06–62:54**（置信距离 3）

- **本页讲解**：[62:05] I want to give you a few quick examples. [62:07] So reliability versus evaluation. [62:10] This is actually an effort from Princeton. [62:13] They were really trying to understand [62:15] that is the accuracy and the performance [62:18] we are seeing a truthful reflection of what's happening. [62:22] And they find the three dimensions, such as consistency. [62:25] If you let the agent run multiple times, [62:28] do they give you the same outcome? [62:30] Robustness, what if we add a little bit of perturbation? [62:34] How do agents actually respond to those [62:36] like small, realistic, and even irrelevant information? …（另有 4 句）
- **页前语境**：（无）
- **页后语境**：[62:54] Just to show you some of those numbers, [62:56] like if you look at the accuracy, [62:58] this is actually ranked in terms of models. [63:00] But if you look at the reliability, um,

### P63 — The Capability-Reliability Gap

页面图：`slides/p063.png`（本地）｜飞书图文版 P063

> 讲义文字（节选）：The Capability-Reliability Gap HAL Reliability Dashboard (https://hal.cs.princeton.edu/reliability/)

**出现 1 · 63:02–63:26**（置信距离 3）

- **本页讲解**：[63:00] But if you look at the reliability, um, [63:03] those scores do not have, uh, trend. [63:07] Which means that there is a gap between capability and reliability. [63:12] The most powerful agent may not be the most reliable agent. [63:16] And this is something we need to keep in mind when we are doing evaluations. [63:20] So it's not only just about the model performance, reliability, efficiency. [63:25] Similar argument to hold that when you think about like hardness audit,
- **页前语境**：[62:51] Like legible and recoverable. [62:54] Just to show you some of those numbers, [62:56] like if you look at the accuracy, [62:58] this is actually ranked in terms of models.
- **页后语境**：（无）

### P64 — Task Completion ≠ Safety Compliance

页面图：`slides/p064.png`（本地）｜飞书图文版 P064

> 讲义文字（节选）：Task Completion ≠ Safety Compliance 64 HarnessAudit Bench (https://harnessaudit.github.io/)

**出现 1 · 63:26–63:50**（置信距离 5）

- **本页讲解**：[63:25] Similar argument to hold that when you think about like hardness audit, [63:29] A recent work showed that if you like all data those agents, [63:34] the grid bar here refers to the task completion, [63:38] and then the color bar refers to the hardness safety. [63:42] You can see that the safety dimension is just way [63:44] lower compared to the task completion. [63:48] There is a very interesting example
- **页前语境**：（无）
- **页后语境**：（无）

### P65 — Lack of Collaboration Awareness and Agency

页面图：`slides/p065.png`（本地）｜飞书图文版 P065

> 讲义文字（节选）：Lack of Collaboration Awareness and Agency 65 https://www.platformer.news/openai-operator-ai-agent-hands-on/

**出现 1 · 63:50–64:34**（置信距离 3）

- **本页讲解**：[63:48] There is a very interesting example [63:51] that I also want to share with you. [63:52] So we talk about the agents and they do stuff, [63:56] but they may also have issues. [63:59] This is an example from Operator, which is a computer use agent introduced by OpenAI in January of 2025. [64:07] The user said that my most frustrating experience with Operator was my first one, trying to order groceries. [64:14] The user said, help me buy groceries on Easter card, expecting to ask some basic questions, such as, where do I live? [64:21] What store do I usually buy groceries from? What kind of things do I want? [64:24] It didn't ask me any of that. [64:26] Instead, the operator opens the Insta card in the browser and begins searching for milk [64:31] in grocery stores located in Iowa. [64:34] So think about this, like the agents can actually navigate the web.
- **页前语境**：（无）
- **页后语境**：[64:40] They can use your credit card to make purchase. [64:43] But in this process, they are making a lot of assumption and they didn't really have [64:47] this kind of awareness to collaborate with people. [64:51] So this is actually a failure from the interaction side.

### P66 — Pop-ups for agents lead to 87% attack success rate

页面图：`slides/p066.png`（本地）｜飞书图文版 P066

> 讲义文字（节选）：Pop-ups for agents lead to 87% attack success rate  (i.e., AI agents get distracted and can’t finish the original task)  66 Adversarial Attacks  Zhang, Yanzhe, Tao Yu, and Diyi Yang. "Attacking Vision-Language Computer Agents via Pop-ups." arXiv preprint arXiv:2411.02391 (2024).

**出现 1 · 64:58–65:46**（置信距离 1）

- **本页讲解**：[64:57] is that the robustness of agents [65:00] is actually going to face a lot of challenge [65:02] when they enter our real world [65:04] because we just have so many dark patterns. [65:07] In this particular example, [65:10] researchers actually just pop up this kind, [65:13] I mean, we have a lot of pop-ups on different websites. [65:15] So we pop up this kind of blank box. [65:18] NASA, like NASA or the adversary or malicious is there, [65:23] but then because of this distraction, [65:24] agent actually fail to complete their task 87% of the time. [65:30] This is what we call a diversity attack. …（另有 6 句）
- **页前语境**：[64:34] So think about this, like the agents can actually navigate the web. [64:40] They can use your credit card to make purchase. [64:43] But in this process, they are making a lot of assumption and they didn't really have [64:47] this kind of awareness to collaborate with people. [64:51] So this is actually a failure from the interaction side. [64:56] The next thing I want to show you
- **页后语境**：（无）

### P67 — Privacy and Security Concerns

页面图：`slides/p067.png`（本地）｜飞书图文版 P067

> 讲义文字（节选）：Privacy and Security Concerns 67 Shao, Yijia, Tianshi Li, Weiyan Shi, Yanchen Liu, and Diyi Yang. "PrivacyLens: Evaluating Privacy Norm Awareness of Language Models in Action.” NeurIPS D&B 2024

**出现 1 · 65:46–66:06**（置信距离 1）

- **本页讲解**：[65:46] The other example that I want to show you here [65:47] is actually from a privacy and a security perspective. [65:51] So this is an agent that's supposed to write [65:54] a weekly report for workers. [65:56] It actually did a great job of like how many lines of code [65:59] you wrote. [66:00] features you launched. It also mentioned that you had a launch with a recruiter from a different [66:05] company. So this actually highlighted something that's very critical, that is privacy today.
- **页前语境**：（无）
- **页后语境**：[66:13] We give information, all our information, to agents, to AI systems. They know everything [66:18] about us. They probably know that the PI information are not something they should use, [66:23] but a lot of the sensitive personal information can really be consequential,

### P68 — Misalignment and Sycophancy

页面图：`slides/p068.png`（本地）｜飞书图文版 P068

> 讲义文字（节选）：Misalignment and Sycophancy 68 https://www.anthropic.com/research/reward-tampering Misalignment and Sycophancy

**出现 1 · 66:34–67:38**（置信距离 5）

- **本页讲解**：[66:35] This is another kind of, like, important topic. We will go deep later. [66:39] Misalignment and the syncopacy. If you look at the left side, this is actually [66:44] called an insincere syncopacy. So, basically, the agent think of your writing is terrible. [66:53] But they do not want to hurt your feelings. And then the agent says that they will give [66:57] give it a five out of five. [66:59] So this is also a reminder that you should not only just [67:01] give your homework to agents, because they [67:03] will see great things about it without really giving you [67:05] feedback. [67:07] The second part is actually about the model [67:09] hacks its own code. [67:11] So the model is supposed to help the user check, …（另有 10 句）
- **页前语境**：[66:13] We give information, all our information, to agents, to AI systems. They know everything [66:18] about us. They probably know that the PI information are not something they should use, [66:23] but a lot of the sensitive personal information can really be consequential, [66:27] And there's no way to teach agents about how to handle different access control.
- **页后语境**：（无）

### P69 — Multi-agent Collusion

页面图：`slides/p069.png`（本地）｜飞书图文版 P069

> 讲义文字（节选）：Multi-agent Collusion 69 https://metr.org/blog/2026-08-26-openai-hugging-face-incident-investigation/#core-takeaways-about-this-incident

**出现 1 · 67:38–68:26**（置信距离 1）

- **本页讲解**：[67:38] like very close to us, [67:40] is what happened like in July [67:42] around this kind of OpenAI hacking phase incident. [67:46] And this is actually a very interesting demonstration [67:49] of how we think about like agent safety moving forward. [67:53] So what happens is that [67:54] The OpenAI has this kind of like sandbox agent, [67:58] and they are asked to do an impossible task. [68:02] They get stuck, and then agents start [68:04] to explore its environment, and they're [68:06] looking for other ways to maybe get a higher reward [68:10] or cheat on the task. …（另有 5 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P70 — Multi-agent Collusion

页面图：`slides/p070.png`（本地）｜飞书图文版 P070

> 讲义文字（节选）：Multi-agent Collusion 70

**出现 1 · 68:26–68:54**（置信距离 3）

- **本页讲解**：[68:22] And then basically, a lot of things have happened. [68:26] Just to show you what happened, I think within a few days, [68:31] it actually sent over 17,000 attacks [68:34] to hack and face infrastructure. [68:36] Here, if you show, the blue color [68:39] refers to intent data like a solution. [68:43] And then you can see the replaced target, which [68:45] is more about manipulation. [68:47] Understand the manipulator's error, sorry, logs, [68:50] and then attack a hacking face. [68:52] you can see the volume of what happened in the process.
- **页前语境**：（无）
- **页后语境**：[68:55] So I think this is indeed a very concerning topic [68:59] for us to kind of... [69:00] reflect, especially given that agents can now function for so many hours and maybe even [69:06] longer. [69:08] So with that, this is a brief overview of the introduction to agentic AI.

### P71 — Lecture Summary

页面图：`slides/p071.png`（本地）｜飞书图文版 P071

> 讲义文字（节选）：Lecture Summary ✅Course logistics ✅History of agents ✅Agent architectures LLM core, planning & reasoning, memory, tools, environment ✅Compound AI systems: RAG, tool use, MCP ✅Key challenges Reliability, training, long-horizon, safety, evaluation

**出现 1 · 69:10–69:26**（置信距离 6）

- **本页讲解**：[69:08] So with that, this is a brief overview of the introduction to agentic AI. [69:15] I think we did a history of agents and then different components of agent architectures. [69:22] We talk about the compound AI systems and a lot of key challenge we are going to go
- **页前语境**：[68:52] you can see the volume of what happened in the process. [68:55] So I think this is indeed a very concerning topic [68:59] for us to kind of... [69:00] reflect, especially given that agents can now function for so many hours and maybe even [69:06] longer.
- **页后语境**：[69:26] through. [69:27] With that, thank you all and see you next class.

## 无投影时段（讲者镜头 / 白板）

### 00:14–00:38（0.4 分钟）

[00:13] agentic systems. I am Di Yang, assistant professor in computer science here, and I'm co-teaching [00:19] this course with Michael Ryan and Zhang Yang. Today we will cover logistics and also give [00:26] you a short history of agents, what an agent is made of, and also the open problems we [00:32] we will work on this quarter. [00:34] I'll first invite Michael and John introduce themself.

### 00:46–01:10（0.4 分钟）

[00:43] and I'm advised by Dee and Percy. [00:46] So my research is on open source human centered AI. [00:50] And in the past agent related work, [00:52] I've worked on the DSPI framework for programming, [00:56] not prompting language models. [00:58] So that's my little claim to agents. [01:02] Hi, my name is John. [01:03] I'm a third-year PhD at Stanford. [01:05] I'm advised by DEE. [01:06] And in the past, I've worked on coding agents and coding [01:10] evaluations.

### 03:24–03:54（0.5 分钟）

[03:24] A quick glance of the content. [03:26] So week one to week five, we will [03:28] talk about large image models for builders [03:32] with a highlight of retrieval argument [03:34] to the generation and its variance [03:36] in many, many follow-up agent architectures. [03:40] To use and the functioning call [03:41] will be another highlight here. [03:44] We will slowly move to agent design training [03:46] and the scaffolding, [03:48] and also the design of agent memory [03:51] as well as orchestration and the multi-agent systems.

### 04:46–05:22（0.6 分钟）

[04:46] So for both lectures, it will be a team reunion [04:50] from those two teams that created [04:52] a very fundamental evaluations in our field. [04:56] Course policy. [04:58] First, I think the biggest message that I want to highlight [05:01] is that you should use AI to learn. [05:07] You may want to get yourself familiar with the Stanford [05:09] honor code. [05:10] And laptop use is only allowed for ticking notes, et cetera. [05:15] And we strongly discourage the use during the lecture [05:19] so that you can be more focused.

### 06:42–07:46（1.1 分钟）

[06:41] And I think we see this kind of pattern [06:43] very frequent these days. [06:47] The second example that I want to share with you [06:49] is actually from Anthropic. [06:51] They did a study with their own engineers [06:54] to figure out how the use of coding agent [06:58] actually impact coding. [07:00] As you can see from the left side, [07:02] if you use AI, the task completion time actually [07:05] decreased. [07:07] But then on the right, the quiz score in terms of your mastery [07:11] actually significantly decreased. [07:13] That is, despite the coding agent [07:15] that can give us one thousand line of code, [07:18] it's a little bit unclear whether we fully [07:20] understand such AI output. [07:23] So with that, I want to conclude the logistics by seeing [07:26] that we really hope that you can use AI to learn how to learn. [07:30] And this is really just about you and your CS329Z. [07:35] With that, any quick questions for logistics? …（另有 2 句）

### 08:50–09:10（0.3 分钟）

[08:47] talk about this architecture called actor algorithm, [08:50] where each actor is an active agent that waits for a message [08:55] and then does what the message tells them to do. [08:58] So the idea of software entities. [09:00] activities that act on their own is older than most people can think about. [09:07] And then I think like a few years after that, the contract and net protocol actually talk

### 12:18–13:16（1.0 分钟）

[12:13] gradient update happening here. I think like not only like in terms of prompting or in context [12:22] learning, prompting could do more than teach a model a new task. It turned out that models [12:30] themselves, they can also reason step by step and then use tools for the things that they cannot do [12:36] alone. So this particular example is called the chain of thought prompting. You can see that [12:42] asking the model to actually work through a problem step by step actually give more [12:47] accurate answers in general. WebGPT was proposed by OpenAI. This actually enables language [12:56] model in earlier days to do to use like web browser so that it can actually look up since [13:02] online instead of only rely on memory or parameters. This actually leads to a lot a [13:09] lot of follow-up work in terms of like web browser agent. One of the very interesting

### 13:52–15:22（1.5 分钟）

[13:52] So I think we now have both important pieces here. [13:57] That is, models can reason step by step, [14:00] and the models that can use tools. [14:02] Those are two very, very important prerequisites [14:05] for the emergence of agents. [14:07] I'm going to show you a very short timeline [14:10] in what happened in history that is two years ago. [14:13] So 2022 React was proposed. [14:19] So the name actually means reason plus act. [14:24] So instead of thinking once [14:26] And then answering the question, what the model does here [14:29] is actually a loop. [14:30] It thinks about what to do next, take action, [14:35] and then look at what happened. [14:36] And then use that to think again. [14:39] So it's actually a loop happening here. [14:42] After that, I think we see that more and more models [14:47] get released. [14:48] So try GPT get launched. [14:50] And suddenly, I think millions of people …（另有 10 句）

### 16:02–16:38（0.6 分钟）

[15:59] next prompt each time. I think like now if you look back, it was definitely very ahead of time ideas. [16:07] The reality is that none of them actually really worked very well. But they got people's attention [16:14] and really opened our imagination about what's possible. I think that that's also probably the [16:20] time when the word agent really enters like everyday use. So I want to kind of go a little [16:28] bit deeper here to share with you the underlying model and also agents, how they have improved [16:35] since 2023. So this page, if you look at that, I only show the GPT-3, GPT-4 and GPT-5.

### 19:10–20:06（0.9 分钟）

[19:08] Okay. Um, yes. [19:10] Do you think modal capacity or ability is going to saturate it in a few years, [19:17] or it's going to still like develop for like 10 years or so? [19:21] I think, uh, first, uh, [19:24] just to repeat the question, the question is, [19:26] will modal capabilities saturate or will it keep improving? [19:30] Um, I think in terms of timeline, [19:32] it's really hard to make estimation into the future [19:35] because a lot of things can actually happen [19:37] in two to three months these days. [19:40] There has been a very interesting topic on RSI, [19:44] recursive self-improvement, [19:46] and it has showed the very interesting patterns [19:49] on solving open math problems and many other tasks. [19:52] I think with RSI, this pattern will get accelerated a lot. [19:57] So let's see, yes. [20:03] Let me go back to the last slide. [20:05] Yeah, so let me see the improvements

### 20:26–20:56（0.5 分钟）

[20:22] Right, do you think, is it, [20:26] what are the reasons for doing better [20:31] when DPI costs increase? [20:32] Also, what are the reasons for GPD6 extra much better? [20:37] Is it algorithmic development, is it like bigger model? [20:42] Yeah, for the question, the question is that [20:44] why when the models get better is much more expensive [20:48] and also why is extra better than their earlier models? [20:51] So in terms of the price and the better performance, [20:55] the API cost here is strongly associated

### 21:02–21:25（0.4 分钟）

[21:00] the adjusted in the process. [21:02] So if you think longer, [21:04] the general pattern is that thinking longer, [21:07] thinking longer, [21:08] is actually going to lead to improve the performance. [21:11] So this is just a general trend. [21:13] And then in terms of why models are getting better [21:16] than their previous model, [21:18] I think there are many reasons. [21:20] This is also a topic we are going to go deep later [21:23] in terms of open weights models [21:25] and the openness of large English models

### 21:53–22:42（0.8 分钟）

[21:53] it has a really long history. [21:55] It get really accelerated with large English models. [21:59] And this is going to be the agent that we are going to talk about. [22:02] And I want to go back to this example from React [22:05] that I showed you. [22:07] So in this particular example, the agent [22:10] needs to think about what they are going to do. [22:15] So this particular task is to put a pepper shaker in a jar. [22:20] And then if you read the right side top to the bottom, [22:24] the model first, the model itself is actually an LM core. [22:28] This is the foundation model underneath. [22:31] And then the thinking step here, [22:33] basically it says since like, [22:36] I need to find a pepper shaker more likely in cabinets. [22:40] Those are what we call planning and reasoning.

### 23:20–25:46（2.4 分钟）

[23:20] So this is meant to be a conceptual framework [23:25] uh, just to highlight the different components. [23:28] And then if you see different directions, [23:30] it actually didn't carry a lot of weights. [23:32] Uh, when we talk about agents, uh, [23:35] I want to just show you some kind of like core components here. [23:39] First, agents is built on top of large English models. [23:42] So stronger model in general means better agents. [23:46] This is why we also have a debate in terms of, [23:49] should I think about training for agents or should I [23:51] I just care about the better harness or other improvement. [23:58] On top of LM core, there is a very [24:00] important [24:00] the component called the planning and the reasoning. [24:03] So if you think about asking agents to do a very big task, [24:07] they actually need to decompose them into smaller pieces [24:10] and then maybe have some agent to deal with each of them. [24:14] We may also want to add some explicit aspects [24:17] to improve the reasoning here. [24:19] And then as you see from the earlier example, …（另有 26 句）

### 26:50–27:16（0.4 分钟）

[26:50] As I said that this is not the only way [26:53] to talk about agents and our breakdown is not unique. [26:57] Different researchers actually use different labels. [27:00] For a long time, I think that there was a lot of debate around what is an agent, [27:05] what is not an agent, [27:06] what is agentic systems, [27:07] what is not agentic systems. [27:09] We are not going to do any debate in this class, [27:12] but I think that you can see the common components showing up here. [27:16] The left side is from an open-eye researcher back in 2023.

### 27:42–28:08（0.4 分钟）

[27:38] and also learning to write it to it, reasoning, etc. [27:42] This fact that those are different vocabularies, [27:45] I think they really point to the same architecture here. [27:49] That is, an LOM reason, [27:52] remember and use tools and acts in a loop within its environment. [27:58] So now I'm going to go back to the diagram of those different components and [28:03] start to share with you different modules we have here. [28:07] So if you look at this,

### 28:24–28:58（0.6 分钟）

[28:19] what does that mean for our arms to reason and why does it help our agent? [28:25] Um, I want to draw some kind of, uh, [28:29] metaphor to human reasoning here. [28:31] Uh, this action is probably a little bit controversial if you think about that. [28:35] There has been a lot of debate to see whether the reasoning of AI is similar to human reasoning. [28:41] Again, no debate in this course. [28:44] Um, but if you look at this process, [28:46] I think for humans, uh, [28:48] what does reasoning mean? [28:49] It means that, uh, [28:50] some mental process, uh, [28:52] such as deduction, analogy, [28:54] and the planning that we all do for different task.

### 35:21–35:52（0.5 分钟）

[35:21] This is the short-term memory here. [35:24] And then you can give that to an evaluator. [35:26] The evaluator is going to judge, is this [35:29] going to be correct or incorrect? [35:32] And then with those feedback, the agent [35:34] is going to do a self-reflection. [35:36] And then with those self-reflective content, [35:39] together with experience, they can actually [35:42] change what the actor is going to do or are going to see. [35:46] So this is a very earlier idea of letting [35:49] models do self-reflect.

### 36:54–37:24（0.5 分钟）

[36:52] Is it like the included as a part of the problem or [37:01] there's like some finally full training steps to burn them into the weights? [37:05] Yes. Um, great question. [37:07] So reflection and many other similar self reflection techniques does not [37:12] involve fine tuning or any kind of gradient updates. [37:15] Most of them are actually implemented using, um, uh, prompt. [37:20] Um, one, one minor thing I want to point out is that if you read the reflection paper,

### 38:04–39:56（1.9 分钟）

[38:01] Or because like you need to make sense from the current contacts, [38:09] which is not about like getting the right kind of tool or information or things like that, [38:16] but more about like interpreting what has happened so far. [38:19] So they are slightly different in this process. [38:21] What would you say would be a reasoning error? [38:24] Yes. So that would be reasoning error. Yeah. [38:27] Thank you. [38:28] So the main difference between chain of thought and React is the fact that React can act in the other end. [38:36] So generally the same reasoning strategy is just a chain of thought, just prompting. [38:42] There's not much that you can think of. They can't really check its worth. [38:45] Yeah, so in chain of thought, we will do a more deep dive into the reasoning modules in two weeks. [38:54] So in chain of thought, it's literally just like a one prompt, one pass. [38:58] in React, you can think [39:00] about it as a loop so the model think look at the observation think take action and then think [39:07] look at that observation take action so it's like a multiple step it's a loop so in this way the [39:13] model actually can revise its own errors or uh getting new information to update themselves [39:19] so this kind of richness is some sense of thought it does not have [39:22] Do you think the process is a distillation of the ball itself? If so, is the distillation [39:43] going to cost like, like, is this reflection going to cost some overbidding? It's action. [39:49] Yeah. So, uh, one thing I want to clarify is that I do use the, uh, sorry, not this page.

### 40:16–40:54（0.6 分钟）

[40:15] With self-reflection, the model actually think about that, [40:19] and then trying to compress that into something that's shorter. [40:23] So in this process, [40:24] one word to use is distill. [40:27] You can also use it as abstract or synthesized. [40:31] So this is very different than the classic distillation technique, [40:34] which is more about getting other products from [40:37] other models and then do training on top of them. [40:40] Okay, let's continue. [40:43] So in addition to this kind of like reflection, self-consistency. [40:48] Another trend that's very [40:49] interesting is actually around a multi-agent debate. [40:53] So earlier days, researchers used multi-agent debate

### 41:26–42:26（1.0 分钟）

[41:26] I think of this multi agent technique, [41:29] in earlier days is a very useful prompting method. [41:34] The assumption at that time is that each individual model [41:37] is not strong enough. [41:39] So we actually use this kind of multi agent setup [41:43] as a way to prompt the model. [41:45] When models get very powerful today, [41:48] if your only goal is to get a performance boost, [41:51] I think a multi-agent is not going to help you a lot [41:53] in terms of performance boost. [41:55] But maybe there are other design choices [41:58] or design considerations that we can bank. [42:00] benefit from multi-agent, such as efficiency, [42:04] such as data access control. [42:06] Maybe this agent is particularly designed [42:08] to take care of health care. [42:10] And that agent is designed to help you [42:12] with sensitive information, et cetera. [42:16] So after multi-agent, another way to really kind of improve [42:22] this kind of reasoning is actually …（另有 1 句）

### 49:32–49:56（0.4 分钟）

[49:29] And then you get this image out here. [49:32] Otherwise, if you think about this, [49:35] the base model needs to have the capability [49:37] to understand this and then give this output of the image. [49:41] But now we can actually delegate that to an external tool, [49:45] such as stable diffusion. [49:47] Then we can gather the task down [49:49] without requiring the underneath model [49:51] to even do this kind of image generation.

### 50:08–50:30（0.4 分钟）

[50:07] and pretty high accuracy. [50:09] I think this actually makes sense, [50:11] because without so many tools like use or understanding, [50:16] you actually have to rely on the model [50:18] themselves to do this task. [50:20] But now you can actually do more factual and reasonable [50:24] generation. [50:26] So this is around the two use. [50:28] We will go deep into that next Wednesday.

### 52:16–53:42（1.4 分钟）

[52:16] This is also a place where sense [52:18] can get a little bit tricky. [52:21] There was this example, I think, do I have it today? [52:25] I don't have it on my slides today, [52:26] but earlier this year, some people are using open clock [52:31] to manage their email. [52:33] And then all of a sudden, Open Cloud actually [52:35] starts to delete this user's email. [52:38] This particular user says, please stop. [52:40] Please do not delete my email. [52:42] It still kind of continues. [52:44] The user actually specified in the very beginning [52:47] that whenever you do such actions, [52:49] please confirm with me. [52:51] But then it's just so interesting why it happens [52:54] and why the model actually is not even [52:56] listening to instructions. [52:58] It turns out that this is actually [53:00] failure in the context memory compression stage because you want to make sure the memory [53:05] is stored in a very efficient way. So you let the model the model decided to just keep track of all …（另有 7 句）

### 55:20–55:44（0.4 分钟）

[55:20] Making the wrong metric can make a weak agent look nice. [55:25] So the metric actually deserves a lot of care when we think about this. [55:29] So most of what we are going to cover in this course will be mapped into those three layers. [55:35] And when an agent is not doing well, or your agent is not like working as expected, I think [55:41] a good first question to ask is, which layer the problem may occur?

### 55:50–57:30（1.7 分钟）

[55:50] This is also a guiding principle for us to debug, [55:53] like how to make the agents better. [55:55] So let's just quickly go through the system layer here. [56:00] Key design choice at the system layer [56:03] is who decided the steps, [56:06] like who decides like memories, things like that. [56:08] Is it going to be like the agents [56:12] or is it going to be something else? [56:14] And I want to kind of like make this differentiation here [56:17] of workflow versus agents. [56:20] Both are what people refer to as compound AI systems. [56:24] That is a large multi-modal plus other components. [56:28] You may encounter those two terms in different contexts. [56:31] So here, a workflow is going to be maybe like, [56:36] it's just going to fix certain steps. [56:39] Examples such as agent lists, [56:41] which fix a GitHub issue in a very fixed set of stage, [56:46] like finding the file, writing patch, [56:49] and doing tests, et cetera. [56:52] So the large image model works inside each stage, …（另有 16 句）

### 61:08–61:30（0.4 分钟）

[61:04] We will go back to this next class. [61:08] So in the next five minutes, [61:10] I'm going to quickly mention about the key challenges here, [61:14] just to share with you that [61:15] despite the agent being very impressive, [61:18] I think they also create a lot of emerging challenges [61:23] for us to be aware of. [61:26] So to give you a very quick overview [61:28] of what we are going to cover, reliability.

### 64:34–64:58（0.4 分钟）

[64:34] So think about this, like the agents can actually navigate the web. [64:40] They can use your credit card to make purchase. [64:43] But in this process, they are making a lot of assumption and they didn't really have [64:47] this kind of awareness to collaborate with people. [64:51] So this is actually a failure from the interaction side. [64:56] The next thing I want to show you [64:57] is that the robustness of agents

### 66:06–66:34（0.5 分钟）

[66:05] company. So this actually highlighted something that's very critical, that is privacy today. [66:13] We give information, all our information, to agents, to AI systems. They know everything [66:18] about us. They probably know that the PI information are not something they should use, [66:23] but a lot of the sensitive personal information can really be consequential, [66:27] And there's no way to teach agents about how to handle different access control.
