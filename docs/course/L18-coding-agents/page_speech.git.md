# L18 编码与软件 Agent · 全页底稿（84 页逐页讲稿）

> Coding & Software Agents（Stanford CS329Z, W11）
> 课程：《Agent 工程进阶——Stanford CS329Z 中文改编》｜L18 · 全页底稿 · 逐页讲稿
> 这是**全页底稿**，不是精讲章：每页一张讲义图、讲义原文，以及该页每次出现时的讲稿。
> 页前/页后只取相邻页面之间的空档，分别截断到 20s / 20s；ASR 原样保留，术语与数字需人工复核。
> 后续批注直接写在每页的“本页讲解”之后，不删原始对齐记录。

## 统计

<details>
<summary>展开统计指标</summary>

| 指标 | 值 |
| --- | --- |
| 讲义页数 | 84 |
| 命中页 / 未命中页 | 70 / 14 |
| 页面出现次数 | 159 |
| 剔除的低质量命中 | 7 |
| 无投影时段 | 0 段 / 0.0 分钟 |

</details>

## 页面索引

<details>
<summary>展开页标题索引表</summary>

| 页 | 标题 | 命中 | 首次出现 |
| --- | --- | --- | --- |
| P01 | Coding & Software Agents | 0 | — |
| P02 | Roadmap | 2 | 02:24 |
| P03 | What’s a Coding Agent? | 0 | — |
| P04 | What’s a Coding Agent? · Coding agent billboards everywhere! OpenHands, | 1 | 03:50 |
| P05 | What’s a Coding Agent? · Recall, ReAct (Yao et al., 2023), one of the m | 1 | 04:22 |
| P06 | What’s a Coding Agent? · ReAct introduces a prompting paradigm that ada | 1 | 04:38 |
| P07 | What’s a Coding Agent? · We formally deﬁne “coding agent” as a speciﬁc  | 1 | 04:58 |
| P08 | What’s a Coding Agent? · We evaluate coding agents on tasks that can be | 1 | 05:38 |
| P09 | What’s a Coding Agent? · An agent writes code, then receives the standa | 1 | 06:48 |
| P10 | What’s a Coding Agent? · An agent writes code, then receives the standa | 0 | — |
| P11 | What’s a Coding Agent? · An agent writes code, then receives the standa | 9 | 01:54 |
| P12 | Machines that Code: A Brief History | 0 | — |
| P13 | Machines that Code · Programming systems evolved from symbolic synt | 5 | 00:05 |
| P14 | Machines that Code · [1950s] Compilers are often regarded as the ﬁr | 2 | 09:02 |
| P15 | Machines that Code · [1960s] Program Synthesis, a subﬁeld of Progra | 4 | 10:06 |
| P16 | Machines that Code · Inductive Synthesis introduced the notion of “ | 1 | 11:46 |
| P17 | Machines that Code · Inductive Synthesis introduced the notion of “ | 1 | 12:12 |
| P18 | Machines that Code · Inductive Synthesis introduced the notion of “ | 0 | — |
| P19 | Machines that Code · [1980s] Deductive Synthesis takes a formal spe | 2 | 12:48 |
| P20 | Machines that Code · [2010s] Researchers started looking at natural | 3 | 13:42 |
| P21 | Machines that Code · More methods start becoming neural. We trained | 2 | 15:04 |
| P22 | Machines that Code · By 2020s, several works had emerged adapting c | 3 | 15:54 |
| P23 | Machines that Code · By 2020s, several works had emerged adapting c | 4 | 17:12 |
| P24 | Machines that Code · By 2020s, several works had emerged adapting c | 1 | 18:39 |
| P25 | Machines that Code · By 2020s, several works had emerged adapting c | 2 | 19:32 |
| P26 | LMs that Code: Evaluation Pt. 1 | 2 | 20:48 |
| P27 | Evaluation Pt. 1 | 1 | 21:22 |
| P28 | Observation 1: Code similarity doesn’t really matter… | 2 | 22:08 |
| P29 | (1) Code similarity doesn’t really matter… · You can write code that looks very diﬀerent, b | 3 | 22:40 |
| P30 | (1) Code similarity doesn’t really matter… · HumanEval introduces execution-based evaluatio | 2 | 23:58 |
| P31 | (1) Code similarity doesn’t really matter… · In place of code similarity, HumanEval problem | 3 | 24:27 |
| P32 | (1) Code similarity doesn’t really matter… · HumanEval problems are easy to medium diﬃculty | 1 | 26:18 |
| P33 | (1) Code similarity doesn’t really matter… · Given the same task, coding agents don’t consi | 4 | 26:24 |
| P34 | Observation 2: Coding is interactive. | 1 | 28:00 |
| P35 | (2) Coding is interactive. | 1 | 28:56 |
| P36 | (2) Coding is interactive. | 1 | 29:10 |
| P37 | Humans write code in a fundamentally interactive manner and rely on constant | 2 | 29:20 |
| P38 | Instead of asking for a direct generation of the answer, let’s apply the ReAct | 0 | — |
| P39 | Instead of asking for a direct generation of the answer, let’s apply the ReAct | 3 | 30:16 |
| P40 | Models unilaterally perform better on all tasks when given an opportunity to write | 4 | 34:18 |
| P41 | Models unilaterally perform better on all tasks when given an opportunity to write | 2 | 36:30 |
| P42 | Observation 3: Existing problems don’t really reﬂect | 2 | 37:42 |
| P43 | … ok technically HumanEval reﬂects the interview stage of real world coding. | 3 | 38:15 |
| P44 | So what does real software work look like? Let’s look at a codebase: | 2 | 39:09 |
| P45 | So what does real software work look like? A case study of OSS development: | 0 | — |
| P46 | Could we try converting these issue-PR pairs into a coding task? · (3) Real coding tasks are way harder | 1 | 40:44 |
| P47 | Could we try converting these issue-PR pairs into a coding task? · (3) Real coding tasks are way harder | 1 | 41:00 |
| P48 | Could we try converting these issue-PR pairs into a coding task? · (3) Real coding tasks are way harder | 0 | — |
| P49 | Models really struggle at this task. | 2 | 41:44 |
| P50 | Evaluation Pt. 1 Summary | 5 | 42:28 |
| P51 | LMs that Code: Agents | 1 | 43:18 |
| P52 | Agents · Where we started (2020) | 3 | 43:50 |
| P53 | Agents · SWE-bench’s initial baselines were a RAG based | 2 | 45:56 |
| P54 | Agents · Why can’t we just plug GPT-4 into the terminal | 3 | 47:22 |
| P55 | Agents · LMs diﬀer from humans and software users | 1 | 48:52 |
| P56 | Agents · Introducing SWE-agent: Let’s take the ReAct-ba | 2 | 49:30 |
| P57 | Agents · “Agent Computer Interface”, “Harness”, “Scaﬀol | 0 | — |
| P58 | Agents · Why didn’t vanilla InterCode (models give bash | 3 | 50:22 |
| P59 | Agents · Why didn’t vanilla InterCode (models give bash | 0 | — |
| P60 | Agents · LMs (Claude 3 Opus, GPT 4-Turbo) | 2 | 52:48 |
| P61 | Agents · Performance improvements echo the boosts that  | 3 | 53:43 |
| P62 | Agents · You can ablate the eﬀects of diﬀerence harness | 2 | 54:42 |
| P63 | Agents · Analyzing agent trajectories surfaces interest | 6 | 55:16 |
| P64 | Agents · [2024 - now] An explosion of scaﬀold innovatio | 2 | 60:20 |
| P65 | In 2024 - early 2025, researchers continue to pursue both | 2 | 60:57 |
| P66 | Agents · AutoCodeRover (Zhang et al. 2024), remains a m | 1 | 61:38 |
| P67 | Agents · OpenHands (Wang et al. 2024) is SWE-agent-esqu | 5 | 62:50 |
| P68 | Agents · Agentless (Xia et al. 2024): Where SWE-agent l | 3 | 64:56 |
| P69 | Agents · SWE-search (Antoniades et al. 2024): Where SWE | 7 | 66:18 |
| P70 | Agents · mini-SWE-agent (Lieret et al. 2025): Where SWE | 2 | 68:32 |
| P71 | Agents · live-SWE-agent (Xia et al. 2025), built on top | 3 | 72:12 |
| P72 | Agents · [2024 - now] SWE-bench gains correlated with i | 2 | 72:59 |
| P73 | Agents · Where we started (2024) | 0 | — |
| P74 | LMs that Code: Evaluation Pt. 2 | 0 | — |
| P75 | Evaluation Pt. 2 · Evaluations and model capabilities have become | 0 | — |
| P76 | Evaluation Pt. 2 | 1 | 74:32 |
| P77 | Evaluation Pt. 2 · SWE-bench follow ups expanded language, reposi | 1 | 75:10 |
| P78 | Evaluation Pt. 2 · Can we go beyond just editing GitHub repositor | 2 | 75:30 |
| P79 | Evaluation Pt. 2 · MLE-bench, PaperBench, and PostTrainBench repr | 1 | 78:36 |
| P80 | Evaluation Pt. 2 · Commit0, NL2Repo, and ProgramBench test writin | 1 | 79:10 |
| P81 | Evaluation Pt. 2 · CyBench, CyberGym focuses on cybersecurity tas | 1 | 80:06 |
| P82 | Evaluation Pt. 2 · SWE-sweep, SWEeper-bench puts the burden of ﬁn | 1 | 80:50 |
| P83 | Summary | 0 | — |
| P84 | Summary | 1 | 81:48 |

</details>

## 逐页对照

### P01 — Coding & Software Agents

页面图：`slides/p001.png`（本地）｜飞书图文版 P001

> 讲义文字（节选）：CS329Z: Engineering AI Agents CS 329Z:Engineering AI Agents Coding & Software Agents Diyi Yang, Michael Ryan, John Yang

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents CS 329Z:Engineering AI Agents Coding & Software Agents Diyi Yang, Michael Ryan, John Yang

### P02 — Roadmap

页面图：`slides/p002.png`（本地）｜飞书图文版 P002

> 讲义文字（节选）：CS329Z: Engineering AI Agents Roadmap Coding & Software Agents ● What’s a coding/SWE-agent? (5 min) ● Machines that Code: A Brief History (10 min) ● LMs that Code: Evaluation Pt. 1 (30 min) ● LMs that Code: Agents (30 min) ● LMs that Code: Evaluation Pt. 2 (5 min) tl;dr: This lecture formalizes what

**出现 1 · 02:24–02:54**（置信距离 3）

- **本页讲解**：[02:21] So anyway, we're gonna do like this general outline today. [02:26] So I'll just briefly talk about like what, [02:28] how are we gonna define coding agent? [02:30] I think you guys have probably seen a coding agent [02:33] or software engineering agent pop up in a lot of contexts. [02:36] There's a lot of different definitions. [02:38] We'll just decide on one that we'll use today. [02:42] And then we'll talk a little bit about where it comes from. [02:45] I think like this machines that code thing, [02:47] like this is using AI to code is not sort of a recent desire [02:53] that people have had.
- **页前语境**：（无）
- **页后语境**：（无）

**出现 2 · 03:08–03:38**（置信距离 3）

- **本页讲解**：[03:06] but I think it's good to know the buildup. [03:08] And then we'll talk about sort of [03:10] the first spurt of evaluations that kind of led [03:14] to the modernization of AI coding as we know it, [03:20] the evolution of those agents [03:22] that come from this evaluation. [03:24] And then finally, sort of, you know, [03:26] people have been creating super challenging evals. [03:29] when we say super challenging, what has that meant? [03:32] And then maybe from those, you will have some takeaway [03:36] of like what it means for the future.
- **页前语境**：（无）
- **页后语境**：（无）

### P03 — What’s a Coding Agent?

页面图：`slides/p003.png`（本地）｜飞书图文版 P003

> 讲义文字（节选）：CS329Z: Engineering AI Agents What’s a Coding Agent?

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents What’s a Coding Agent?

### P04 — What’s a Coding Agent? · Coding agent billboards everywhere! OpenHands,

页面图：`slides/p004.png`（本地）｜飞书图文版 P004

> 讲义文字（节选）：CS329Z: Engineering AI Agents What’s a Coding Agent? Coding agent billboards everywhere! OpenHands, Claude Code, Codex, Cursor,  Devin, Factory, Muse Code, Antigravity, GitHub Copilot, xAI Grok Code 󰷺

**出现 1 · 03:50–04:14**（置信距离 0）

- **本页讲解**：[03:49] Okay, so starting with the basics, right? [03:51] There's like plenty of billboards. [03:52] If any of you have like driven up to SF, [03:55] I'm sure you've seen like a one-on-one [03:57] just like scattered with all these like different [04:00] advertisements. I'm certain some of you have maybe even [04:04] used probably use clock code and codecs. And you know, [04:08] there's like a new coding harness like every month for a [04:12] bit, there was one every day. What do we mean by sort of
- **页前语境**：（无）
- **页后语境**：（无）

### P05 — What’s a Coding Agent? · Recall, ReAct (Yao et al., 2023), one of the m

页面图：`slides/p005.png`（本地）｜飞书图文版 P005

> 讲义文字（节选）：CS329Z: Engineering AI Agents What’s a Coding Agent? Recall, ReAct (Yao et al., 2023), one of the most prominent agent design patterns  we discussed several lectures back.

**出现 1 · 04:22–04:38**（置信距离 3）

- **本页讲解**：[04:20] and agents available out there. So you'll probably get [04:24] variations of this answer. But I'll just go with like maybe [04:27] like the most core, you know, like stripped down MVP version [04:32] definition. You guys remember react at this point, it's been [04:36] drilled in pretty heavily within this class. And so like
- **页前语境**：（无）
- **页后语境**：（无）

### P06 — What’s a Coding Agent? · ReAct introduces a prompting paradigm that ada

页面图：`slides/p006.png`（本地）｜飞书图文版 P006

> 讲义文字（节选）：CS329Z: Engineering AI Agents What’s a Coding Agent? ReAct introduces a prompting paradigm that adapts LMs to be useful for interacting  with an environment via an action-observation loop. CoALA [Sumers et al., 2023]

**出现 1 · 04:38–04:58**（置信距离 3）

- **本页讲解**：[04:36] drilled in pretty heavily within this class. And so like [04:40] with react, it's like more general, right? Like here's [04:43] this prompting paradigm, you tell the model to provide an [04:46] action, and then it receives an observation. The react paradigm [04:50] is sort of very conceptual framework in that sense, it [04:54] doesn't actually sort of dictate what the environment [04:57] action or the observations need to be. Coding agent I would define as basically a react setup
- **页前语境**：（无）
- **页后语境**：（无）

### P07 — What’s a Coding Agent? · We formally deﬁne “coding agent” as a speciﬁc 

页面图：`slides/p007.png`（本地）｜飞书图文版 P007

> 讲义文字（节选）：CS329Z: Engineering AI Agents What’s a Coding Agent? We formally deﬁne “coding agent” as a speciﬁc instantiation of a ReAct set up,  where the environment is a terminal, and the action space is bash code.  [Yang et al., 2024]

**出现 1 · 04:58–05:26**（置信距离 3）

- **本页讲解**：[04:57] action or the observations need to be. Coding agent I would define as basically a react setup [05:03] but instantiated like for the terminal, right? So if you guys remember like from the terminal [05:08] bench guest lecture or the suite bench guest lecture this concept of like the environment [05:13] is a CLI and you know the model issues bash actions and it receives standard output as [05:20] observations or it can sort of like go and poke around the environment and look for what files [05:25] changed. This is what we generally define as a coding
- **页前语境**：（无）
- **页后语境**：（无）

### P08 — What’s a Coding Agent? · We evaluate coding agents on tasks that can be

页面图：`slides/p008.png`（本地）｜飞书图文版 P008

> 讲义文字（节选）：CS329Z: Engineering AI Agents What’s a Coding Agent? We evaluate coding agents on tasks that can be performed in the terminal, like  ﬁxing a GitHub issue or writing a codebase from scratch (vibecoding). [Jimenez et al., 2023]

**出现 1 · 05:38–06:22**（置信距离 2）

- **本页讲解**：[05:38] tasks, right? And we'll kind of like get to it a little bit [05:40] more. But complementary to the definition of sort of the [05:43] scaffold itself. There's also the kind of tasks that we ask [05:47] it to do. And these tasks started out kind of more [05:52] focused on like function completion or like software [05:56] engineering for the sake of software engineering. [05:58] But as we've mentioned in prior lectures, [06:01] and like Alex and Ryan mentioned in their terminal bench [06:04] lecture, turns out this setting is like very amenable [06:08] to putting all sorts of different types of tasks [06:10] in here. [06:11] So you'll kind of see like early on with the evaluations, …（另有 3 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P09 — What’s a Coding Agent? · An agent writes code, then receives the standa

页面图：`slides/p009.png`（本地）｜飞书图文版 P009

> 讲义文字（节选）：CS329Z: Engineering AI Agents What’s a Coding Agent? An agent writes code, then receives the standard output from executing the code  via the CLI. The code could also change the environment state. Then repeat! ProgramBench [Yang 2026]

**出现 1 · 06:48–07:04**（置信距离 7）

- **本页讲解**：[06:46] So the trajectory that we went through right here [06:49] is like kind of from program bench, [06:50] which is this eval where models are asked [06:53] to write a code base that mimics the behavior [06:57] of some target executable. [06:58] It's like reproducing FFmpeg or something like that, right? [07:01] So, you know, at the very beginning of the task, [07:04] it's like looking around and seeing what's available,
- **页前语境**：（无）
- **页后语境**：（无）

### P10 — What’s a Coding Agent? · An agent writes code, then receives the standa

页面图：`slides/p010.png`（本地）｜飞书图文版 P010

> 讲义文字（节选）：CS329Z: Engineering AI Agents What’s a Coding Agent? An agent writes code, then receives the standard output from executing the code  via the CLI. The code could also change the environment state. Then repeat! ProgramBench [Yang 2026]

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents What’s a Coding Agent? An agent writes code, then receives the standard output from executing the code  via the CLI. The code could also change the en

### P11 — What’s a Coding Agent? · An agent writes code, then receives the standa

页面图：`slides/p011.png`（本地）｜飞书图文版 P011

> 讲义文字（节选）：CS329Z: Engineering AI Agents What’s a Coding Agent? An agent writes code, then receives the standard output from executing the code  via the CLI. The code could also change the environment state. Then repeat! ProgramBench [Yang 2026]

**出现 1 · 01:54–02:24**（文本对齐）

- **本页讲解**：[01:54] what actually led to people then doing, [01:57] terminal bench after suite bench, [01:59] or when we did harnesses, [02:00] like you're looking at, you're working with harnesses [02:03] that are pretty simple now, like Mini Sweet Agent. [02:05] Does that mean we just never did complex harnesses? [02:08] No, we explored a lot of sort of different variations [02:12] to the Sweet Agent tooling, [02:13] but the arrival upon the sort of like more simplistic harness [02:17] that you're using today is very intentional. [02:21] So anyway, we're gonna do like this general outline today.
- **页前语境**：（无）
- **页后语境**：（无）

**出现 2 · 02:54–03:08**（文本对齐）

- **本页讲解**：[02:53] that people have had. [02:54] We've explored this question a lot, [02:56] especially in the programming languages [02:58] and software engineering community. [03:00] So we'll kind of look at sort of where it came from. [03:03] If anything, the content is like very independent [03:05] of like language models and agents, [03:06] but I think it's good to know the buildup.
- **页前语境**：（无）
- **页后语境**：（无）

**出现 3 · 03:38–03:50**（文本对齐）

- **本页讲解**：[03:36] of like what it means for the future. [03:38] What do the evals of like 2027 and 2028 and maybe, [03:43] 10 years from now, do we even need coding evals? [03:46] And if so, what would that look like? [03:49] Okay, so starting with the basics, right?
- **页前语境**：（无）
- **页后语境**：（无）

**出现 4 · 04:14–04:22**（文本对齐）

- **本页讲解**：[04:12] bit, there was one every day. What do we mean by sort of [04:15] like this huge potpourri of different kinds of products and [04:20] and agents available out there. So you'll probably get
- **页前语境**：（无）
- **页后语境**：（无）

**出现 5 · 05:26–05:38**（文本对齐）

- **本页讲解**：[05:25] changed. This is what we generally define as a coding [05:30] agent. It's just like react instantiated like for the [05:33] terminal. And so we evaluate coding agents on these kinds of [05:38] tasks, right? And we'll kind of like get to it a little bit
- **页前语境**：（无）
- **页后语境**：（无）

**出现 6 · 06:22–06:34**（文本对齐）

- **本页讲解**：[06:20] of traditional software engineering, [06:22] traditional just kind of meaning like, oh, [06:25] like writing code to fix unit tests. [06:27] And then it just kind of balloons [06:28] into like a lot more domains. [06:32] Cool, okay. [06:33] So this is just kind of like the close-up.
- **页前语境**：（无）
- **页后语境**：[06:35] I'll skip this, but just to kind of drill this through, right? [06:37] Like you've seen this a bunch of times in class already. [06:40] So action and you get some observation.

**出现 7 · 06:42–06:48**（置信距离 7）

- **本页讲解**：[06:40] So action and you get some observation. [06:43] And then you do this across a series of interactions. [06:46] So the trajectory that we went through right here
- **页前语境**：[06:33] So this is just kind of like the close-up. [06:35] I'll skip this, but just to kind of drill this through, right? [06:37] Like you've seen this a bunch of times in class already.
- **页后语境**：（无）

**出现 8 · 07:06–07:18**（置信距离 7）

- **本页讲解**：[07:04] it's like looking around and seeing what's available, [07:06] it's starting to read things, [07:08] and then it starts playing with the executable [07:10] and like invoking different actions, right? [07:12] So anyway, this is more just like a refresher. [07:14] I'm sure folks like are pretty dialed in at this point.
- **页前语境**：（无）
- **页后语境**：（无）

**出现 9 · 07:18–07:28**（文本对齐）

- **本页讲解**：[07:19] Any questions about this? [07:21] Okay, all right. [07:23] So I think understanding the history of this [07:26] is quite compelling. [07:27] And if you do decide to examine AI coding more closely,
- **页前语境**：（无）
- **页后语境**：（无）

### P12 — Machines that Code: A Brief History

页面图：`slides/p012.png`（本地）｜飞书图文版 P012

> 讲义文字（节选）：CS329Z: Engineering AI Agents Machines that Code: A Brief History or, “AI coding before it was called AI coding”

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Machines that Code: A Brief History or, “AI coding before it was called AI coding”

### P13 — Machines that Code · Programming systems evolved from symbolic synt

页面图：`slides/p013.png`（本地）｜飞书图文版 P013

> 讲义文字（节选）：CS329Z: Engineering AI Agents Machines that Code Programming systems evolved from symbolic synthesis to neural code generation.

**出现 1 · 00:05–01:54**（文本对齐）

- **本页讲解**：[00:05] Hi, everybody. [00:07] Hope you had a fantastic Thanksgiving break. [00:09] Thanks for joining. [00:10] I know it's like a little bit of a rainier day. [00:13] Yeah, this is the last lecture I'll give for this class. [00:16] So thanks for sticking around for this segment. [00:18] Hopefully, it was very interesting. [00:20] But for today, we're going to end on what at least [00:25] my last lecture will be about coding agents. [00:27] And I'm very excited about this section, [00:29] because A, this is kind of like where my personal research [00:33] has focused a lot. …（另有 28 句）
- **页前语境**：（无）
- **页后语境**：（无）

**出现 2 · 07:28–07:44**（置信距离 6）

- **本页讲解**：[07:27] And if you do decide to examine AI coding more closely, [07:32] I think it is always good to understand the prior literature [07:36] and understand even for the more seminal language models [07:40] that code works, where all of that was inspired from. [07:44] So roughly speaking, I think using AI to code,
- **页前语境**：（无）
- **页后语境**：（无）

**出现 3 · 07:44–08:08**（文本对齐）

- **本页讲解**：[07:44] So roughly speaking, I think using AI to code, [07:49] or in the past, like not even AI, [07:53] just using sort of like heuristics [07:56] or a lot of sort of like formal methods to generate code [07:59] is an idea that goes back like a long, long time. [08:02] Like basically since we've had programming languages, [08:04] this is something people that have thought about. [08:07] And so we'll talk about a couple of these,
- **页前语境**：（无）
- **页后语境**：（无）

**出现 4 · 08:08–08:48**（置信距离 8）

- **本页讲解**：[08:07] And so we'll talk about a couple of these, [08:10] but generally the past like, you know, [08:14] from 1960s to now, I guess past 80 years, [08:17] The buildup to this has been sort of like people [08:21] looking at systems that can kind of generate code [08:24] more procedurally, given the specification being [08:27] like a bunch of input output pairs [08:29] or like a formal specification or like constraints, [08:33] you kind of like define the space of coding solutions [08:39] that you want with respect to the problem. [08:41] And then you usually have a method that kind of goes [08:43] through that search base and identifies …（另有 1 句）
- **页前语境**：（无）
- **页后语境**：（无）

**出现 5 · 08:48–09:02**（文本对齐）

- **本页讲解**：[08:45] you know, a good candidate. More and more so we went from kind of like, you know, these sort of [08:51] more symbolic methods to more neural methods, meaning like you train a neural network and you [08:57] actually ask sort of a dense model to generate code. So I guess to like really ground it,
- **页前语境**：（无）
- **页后语境**：（无）

### P14 — Machines that Code · [1950s] Compilers are often regarded as the ﬁr

页面图：`slides/p014.png`（本地）｜飞书图文版 P014

> 讲义文字（节选）：CS329Z: Engineering AI Agents Machines that Code [1950s] Compilers are often regarded as the ﬁrst machines that can code. Provide a  program written in a high level language and the machine writes assembly for it. “Automatic Programming” Fortran to Assembly

**出现 1 · 09:02–09:46**（置信距离 2）

- **本页讲解**：[08:57] actually ask sort of a dense model to generate code. So I guess to like really ground it, [09:04] if you think about it, like compilers are like a really early version of this, right? Like I take [09:08] high-level code that is like a friendlier abstraction to the human developer that is [09:15] easier for folks to wrangle and to understand and you can add comments and whatever and I compile [09:21] it into a lower level representation that is actually ingestible by you know the CPU by like [09:28] the processor and then it runs the program right so you know from just the jump from kind of like [09:36] assembly and like instruction, you know, like computer instructions from like ISAs [09:41] to like Fortran and then later C and all these programming languages, I think like
- **页前语境**：（无）
- **页后语境**：（无）

**出现 2 · 09:46–10:06**（文本对齐）

- **本页讲解**：[09:47] in a very sort of rough, overly generalized way, you could almost think of programming languages [09:52] as like building abstractions for a layer below it, right? And so I think like the concept of like [09:59] how do you sort of like take a general phrase and then turn it into an executable program [10:06] has long existed it's just that before we operated at a much lower level and we're
- **页前语境**：（无）
- **页后语境**：（无）

### P15 — Machines that Code · [1960s] Program Synthesis, a subﬁeld of Progra

页面图：`slides/p015.png`（本地）｜飞书图文版 P015

> 讲义文字（节选）：CS329Z: Engineering AI Agents Machines that Code [1960s] Program Synthesis, a subﬁeld of Programming Languages, represented the  ﬁrst eﬀorts towards automatically generating a program from a speciﬁcation.

**出现 1 · 10:06–10:14**（文本对齐）

- **本页讲解**：[10:06] has long existed it's just that before we operated at a much lower level and we're [10:10] like nowhere close to natural language at that point right now people have thought about this
- **页前语境**：（无）
- **页后语境**：（无）

**出现 2 · 10:14–11:00**（置信距离 2）

- **本页讲解**：[10:10] like nowhere close to natural language at that point right now people have thought about this [10:15] where it's like oh wouldn't it be really cool that like if you could take natural language [10:20] or like a higher level specification and just have the program be developed automatically so [10:26] So I think people from the beginning were thinking like how do you just like not have [10:31] to deal with the implementation and just focus on defining the problem and then have [10:35] the implementation sort of be automatically derived. [10:39] So there's like two kinds of program synthesis, but generally at a high level, you know, [10:45] you would just like automatically generate a program from a specification. [10:49] These two classes, they vary by what the specification is, right? [10:53] So for deductive, it's given like a formal specification. [10:57] I guess like roughly you can think like, [11:00] imagine you're like writing a proof
- **页前语境**：（无）
- **页后语境**：（无）

**出现 3 · 11:00–11:20**（文本对齐）

- **本页讲解**：[11:00] imagine you're like writing a proof [11:03] and you're writing in lean, right? [11:04] And so, and sometimes in math proofs, [11:06] you're gonna sort of establish the constraints [11:09] of the problem, right? [11:10] Or I don't know, if you've done any sort of like [11:13] convex optimization in math and stuff like that, [11:15] you establish like a set, [11:18] you define a set of constraints [11:20] and then deductive program synthesis
- **页前语境**：（无）
- **页后语境**：（无）

**出现 4 · 11:20–11:46**（置信距离 2）

- **本页讲解**：[11:20] and then deductive program synthesis [11:22] is this sort of like repetition of like, [11:24] okay, can you actually like find a program [11:26] and then like prove that it satisfied the constraints. [11:30] Inductive is kind of a little bit less strict in some sense. [11:36] It's sort of what we're more used to, [11:38] sort of early lead code, right? [11:39] Like given these like input-output pairs, [11:41] like can you actually write a program [11:44] that like covers and satisfies them properly? [11:46] So yeah, let's not go through these two in depth,
- **页前语境**：（无）
- **页后语境**：（无）

### P16 — Machines that Code · Inductive Synthesis introduced the notion of “

页面图：`slides/p016.png`（本地）｜飞书图文版 P016

> 讲义文字（节选）：CS329Z: Engineering AI Agents Machines that Code Inductive Synthesis introduced the notion of “programming from examples”. Given  a bunch of input/output pairs, produce a program (modeled as a search space).

**出现 1 · 11:46–12:12**（置信距离 1）

- **本页讲解**：[11:46] So yeah, let's not go through these two in depth, [11:50] but like, yeah, inductive synthesis, [11:52] like programming from examples, [11:53] there's like a whole series of works here. [11:56] But yeah, you can typically just sort of like, [11:59] I think like the general idea is that you take [12:01] the input output pairs and you kind of model them [12:04] like as some sort of graph or tree structure. [12:07] And then by virtue of navigating the tree, [12:09] you can like arrive upon the program. [12:11] This is like pretty old school methods.
- **页前语境**：（无）
- **页后语境**：（无）

### P17 — Machines that Code · Inductive Synthesis introduced the notion of “

页面图：`slides/p017.png`（本地）｜飞书图文版 P017

> 讲义文字（节选）：CS329Z: Engineering AI Agents Machines that Code Inductive Synthesis introduced the notion of “programming from examples”. Given  a bunch of input/output pairs, produce a program (modeled as a search space).

**出现 1 · 12:12–12:44**（置信距离 3）

- **本页讲解**：[12:11] This is like pretty old school methods. [12:14] Yeah, if people have heard of like genetic programming [12:16] or stuff like this, where you can like evolve the program [12:19] to satisfy more constraints. [12:20] So there's kind of this more iterative approach of like, [12:23] okay, you have like 10 input output pairs. [12:27] Let's first just get a program that satisfies [12:31] like the first input output pair. [12:34] And then we'll then introduce the second input output pair [12:37] and we'll see how we can modify that program [12:40] to account for that one. [12:40] And then you just rinse and repeat …（另有 1 句）
- **页前语境**：（无）
- **页后语境**：[12:44] that you care about, right? [12:46] And so yeah, you can model this as a search space.

### P18 — Machines that Code · Inductive Synthesis introduced the notion of “

页面图：`slides/p018.png`（本地）｜飞书图文版 P018

> 讲义文字（节选）：CS329Z: Engineering AI Agents Machines that Code Inductive Synthesis introduced the notion of “programming from examples”. Given  a bunch of input/output pairs, produce a program (modeled as a search space).

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Machines that Code Inductive Synthesis introduced the notion of “programming from examples”. Given  a bunch of input/output pairs, produce a program (

### P19 — Machines that Code · [1980s] Deductive Synthesis takes a formal spe

页面图：`slides/p019.png`（本地）｜飞书图文版 P019

> 讲义文字（节选）：CS329Z: Engineering AI Agents Machines that Code [1980s] Deductive Synthesis takes a formal speciﬁcation (e.g., constraints,  invariants). The program then derived step by step, via proofs or  correctness-preserving rewrites, so it’s correct by construction.

**出现 1 · 12:48–13:04**（置信距离 6）

- **本页讲解**：[12:46] And so yeah, you can model this as a search space. [12:49] Deductive synthesis is, I think, something that honestly [12:53] still sticks around within the regime of mathematics [12:56] and things that are more formal. [12:59] I mean, there's plenty of programming that exists [13:02] where if you're doing very high precision things,
- **页前语境**：[12:42] until you've covered all of the input output pairs [12:44] that you care about, right?
- **页后语境**：（无）

**出现 2 · 13:04–13:40**（文本对齐）

- **本页讲解**：[13:02] where if you're doing very high precision things, [13:05] you're sending a satellite to the moon [13:07] or something like that. [13:09] You can't really afford to write a bunch [13:12] of input-output pairs that don't exhaustively cover [13:15] what you want your program to do, [13:17] you want it to be like provably correct, right? [13:19] So I think the word provably [13:22] refers to this kind of like whole field [13:24] of like formal methods and PL that we won't cover today. [13:27] But generally you can understand it as like, [13:29] how do you sort of like, yeah, …（另有 3 句）
- **页前语境**：（无）
- **页后语境**：[13:42] Cool, okay.

### P20 — Machines that Code · [2010s] Researchers started looking at natural

页面图：`slides/p020.png`（本地）｜飞书图文版 P020

> 讲义文字（节选）：CS329Z: Engineering AI Agents Machines that Code [2010s] Researchers started looking at natural language as a speciﬁcation format.  Papers talked about how programming and natural languages aren’t so diﬀerent.

**出现 1 · 13:42–14:26**（置信距离 2）

- **本页讲解**：[13:42] Cool, okay. [13:43] Now a little bit of a pivot. [13:45] I think this paper, at least for me, [13:46] and at least for a couple people I know in the space, [13:49] was a pretty fun idea where it's sort of [13:54] like before language models and like right around [13:57] when neural methods were taking off, [13:59] but not really for language, [14:01] more for computer vision and stuff like that. [14:04] There was this concept of like, [14:06] okay, the naturalness of software. [14:07] That if you, in the past 50 years up till the 2010s, …（另有 4 句）
- **页前语境**：（无）
- **页后语境**：（无）

**出现 2 · 14:26–14:44**（文本对齐）

- **本页讲解**：[14:24] And you have like software best practices, you have documentation, [14:28] you have Python and JavaScript that were designed very much for like [14:32] readability and Python removes the boilerplate that like Java had. [14:36] And the observation that was made in this particular [14:40] in this particular paper was this general argument [14:43] that actually, maybe we're not that far off
- **页前语境**：（无）
- **页后语境**：（无）

**出现 3 · 14:44–15:04**（置信距离 2）

- **本页讲解**：[14:43] that actually, maybe we're not that far off [14:46] from natural language being a specification. [14:49] Maybe the last layer where the software engineer exists, [14:54] which is to translate these natural language specifications [14:57] into some sort of functional program, [15:01] can we close that gap? [15:02] And so that's where this paper stood out.
- **页前语境**：（无）
- **页后语境**：（无）

### P21 — Machines that Code · More methods start becoming neural. We trained

页面图：`slides/p021.png`（本地）｜飞书图文版 P021

> 讲义文字（节选）：CS329Z: Engineering AI Agents Machines that Code More methods start becoming neural. We trained models to both behave like  programs (“program induction”) and write programs (“program synthesis”).

**出现 1 · 15:04–15:26**（置信距离 5）

- **本页讲解**：[15:02] And so that's where this paper stood out. [15:05] And then things started to kick off a bit. [15:07] So these papers are still in the 2010s, [15:10] But this is when people were like, all right, [15:13] we've been exploring a bunch of these programming language [15:16] methods where you build a context grammar [15:21] or a tree of the program or an AST of the program. [15:24] And then you do symbolic stuff there.
- **页前语境**：（无）
- **页后语境**：（无）

**出现 2 · 15:27–15:54**（文本对齐）

- **本页讲解**：[15:24] And then you do symbolic stuff there. [15:27] You can code a bunch of rules or do some meta-learning [15:30] about what the rules are to mutate your programs. [15:34] That's a whole class of methods. [15:35] People are getting excited about this deep learning [15:38] neural net stuff. [15:39] Well, why don't we try that? [15:40] And so I think this is sort of, [15:42] the early coding papers, if you look, [15:45] the models are sort of more specific, right? [15:47] Maybe they'll take like a classification model [15:50] and they'll apply it towards like classifying code …（另有 1 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P22 — Machines that Code · By 2020s, several works had emerged adapting c

页面图：`slides/p022.png`（本地）｜飞书图文版 P022

> 讲义文字（节选）：CS329Z: Engineering AI Agents Machines that Code By 2020s, several works had emerged adapting components of early Language  Models (BERT, ELMo), such as training and evaluation, to coding. code2vec (Alon et al. 2018)

**出现 1 · 15:54–16:18**（文本对齐）

- **本页讲解**：[15:54] as like different languages [15:55] or classifying sort of like predicting like, [15:58] okay, is this next entity in the code, [16:01] is it supposed to be like a type definition? [16:05] Is it supposed to be a variable name and assignment? [16:07] Like sort of still in the programming space, [16:09] kind of using neural methods to start to sort of benchmark them as to whether they're better [16:14] than sort of the heuristics. So these are sort of really early papers and then kind of when the
- **页前语境**：（无）
- **页后语境**：（无）

**出现 2 · 16:18–16:54**（置信距离 2）

- **本页讲解**：[16:14] than sort of the heuristics. So these are sort of really early papers and then kind of when the [16:22] BERT and ELMO in like 2017 and 2018 came around and in the NLP space when people were kind of like, [16:29] like, oh, we have pretty good men. [16:30] methods to turn models into vectors and then do stuff against those vectors, then a natural [16:37] question that arises was like, you know, like code is also represented in text. [16:42] Like what if we ran the same set of objectives against code? [16:46] Like does this produce a model that can make code retrieval easier or something like that? [16:54] So from these figures, like what you see,
- **页前语境**：（无）
- **页后语境**：（无）

**出现 3 · 16:54–17:12**（文本对齐）

- **本页讲解**：[16:54] So from these figures, like what you see, [16:56] like Code2Vec from Yuri Alon, [17:00] who's done a lot of really good coding work at CMU and Google, [17:04] like this is very taking from like the Word2Vec stuff [17:08] that you guys might've heard about, right? [17:11] And then from there, you also have an Elta Bash,
- **页前语境**：（无）
- **页后语境**：（无）

### P23 — Machines that Code · By 2020s, several works had emerged adapting c

页面图：`slides/p023.png`（本地）｜飞书图文版 P023

> 讲义文字（节选）：CS329Z: Engineering AI Agents Machines that Code By 2020s, several works had emerged adapting components of early Language  Models (BERT, ELMo), such as training and evaluation, to coding. NL2Bash (Lin et al. 2018)

**出现 1 · 17:12–17:56**（置信距离 2）

- **本页讲解**：[17:11] And then from there, you also have an Elta Bash, [17:15] which when Terminal Bench, which is like, [17:19] if you guys know the history, [17:21] like this was initially proposed by Ludwig, [17:23] who's a professor at Stanford. [17:25] And like when he was talking about it, [17:28] I thought, oh, okay, like how is it different [17:30] from like NL to VASH? [17:31] Turns out it's like way better and way more different. [17:34] But even in like 2018 from like Victoria Lynn, [17:37] I think this was a paper out of like UW [17:39] or Salesforce or something like that. …（另有 7 句）
- **页前语境**：（无）
- **页后语境**：（无）

**出现 2 · 17:56–18:14**（文本对齐）

- **本页讲解**：[17:55] So right now, as a reminder, [17:57] we're still nowhere close to the agentic phase right now. [18:01] We're still in this kind of very like, [18:03] seek to seek era, right? [18:05] In NL to bash, which is meant to be a benchmark, [18:08] there's no sense of the model [18:11] like iteratively trying against an environment. [18:13] It's just given the natural language command here,
- **页前语境**：（无）
- **页后语境**：（无）

**出现 3 · 18:14–18:30**（置信距离 2）

- **本页讲解**：[18:13] It's just given the natural language command here, [18:17] and then the authors derive like, [18:18] here's like a bunch of bash commands [18:20] that like would satisfy this. [18:22] And then you ask the model to generate, [18:25] and you grade by doing some sort of fuzzy text [18:28] matching between the two to check correctness.
- **页前语境**：（无）
- **页后语境**：（无）

**出现 4 · 18:30–18:39**（文本对齐）

- **本页讲解**：[18:28] matching between the two to check correctness. [18:32] But yeah, there's a whole wave of things. [18:34] So then, OK, now you have encoder models, [18:37] and then you have decoder models. [18:39] So with encoder models, we try to take code,
- **页前语境**：（无）
- **页后语境**：（无）

### P24 — Machines that Code · By 2020s, several works had emerged adapting c

页面图：`slides/p024.png`（本地）｜飞书图文版 P024

> 讲义文字（节选）：CS329Z: Engineering AI Agents Machines that Code By 2020s, several works had emerged adapting components of early Language  Models (BERT, ELMo), such as training and evaluation, to coding. CodeBERT (Feng et al. 2020)

**出现 1 · 18:39–19:32**（文本对齐）

- **本页讲解**：[18:39] So with encoder models, we try to take code, [18:42] we try to represent them as a bunch of vectors, [18:45] and then a bunch of papers talk about, [18:47] can we make code retrieval better? [18:49] If we try to retrieve code, or if we [18:51] try to query code by turning natural language and code [18:55] into embedding space and then doing similarity [18:58] at the embedding level, rather than at the text level, [19:01] does that give you better matches? [19:03] And generally, the papers show yes in this era. [19:05] With decoder or encoder to decoder models, [19:08] you start to have more exploration of, OK, …（另有 8 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P25 — Machines that Code · By 2020s, several works had emerged adapting c

页面图：`slides/p025.png`（本地）｜飞书图文版 P025

> 讲义文字（节选）：CS329Z: Engineering AI Agents Machines that Code By 2020s, several works had emerged adapting components of early Language  Models (BERT, ELMo), such as training and evaluation, to coding. CodeBLEU (Ren et al. 2020)

**出现 1 · 19:32–19:56**（文本对齐）

- **本页讲解**：[19:29] So if you look at a lot of language modeling, [19:32] the way it's typically taught [19:33] is kind of like causal language modeling, right? [19:35] You're like predicting the next token, [19:37] but fill in the middle is more the subjective of like, [19:39] okay, you have like the code that comes before, [19:42] you know, the target fill in the blank [19:44] and code that comes after. [19:46] So you take in the context from both [19:48] and you try to decide sort of what to put in there. [19:50] and code ended up being like a really good space [19:52] to try and show that fill in the middle …（另有 1 句）
- **页前语境**：（无）
- **页后语境**：（无）

**出现 2 · 19:56–20:48**（置信距离 4）

- **本页讲解**：[19:54] as an objective was like pretty solid, right? [19:58] And then of course, like in this class, [20:00] we emphasize verification and evaluation a lot. [20:05] So at the time, again, code blue, right? [20:07] Like we took like blue score [20:10] and a lot of these kinds of text similarity things. [20:13] And then, you know, people figured out like, [20:15] okay, this is how you have to adapt it for code [20:18] in the same way that blue score is kind of like a weighted score of like a bunch of certain different [20:23] ways to quantify similarity, they also sort of like did the same adjustment for code blue. [20:30] And then you just prove that the metric is good by showing that it scores high on pairs that are [20:35] supposed to be well aligned according to some human oracle or according to execution. …（另有 2 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P26 — LMs that Code: Evaluation Pt. 1

页面图：`slides/p026.png`（本地）｜飞书图文版 P026

> 讲义文字（节选）：CS329Z: Engineering AI Agents LMs that Code: Evaluation Pt. 1

**出现 1 · 20:48–20:56**（置信距离 6）

- **本页讲解**：[20:46] Cool. Okay. Any questions about that section? Good. Okay. All right. So let's move into the evaluation section, which is where things start to get fun. So as a reminder, again, like, you're going to see all these papers going to be like, oh, man, we've drilled into these so much at this point. That's true. I will try to emphasize and sort of on your end, like, try to pay attention to more of sort of like, why these things led to each other. And I think, you know, with the goal of if you're interested in code, then like, after that,
- **页前语境**：（无）
- **页后语境**：（无）

**出现 2 · 20:56–21:17**（文本对齐）

- **本页讲解**：[20:46] Cool. Okay. Any questions about that section? Good. Okay. All right. So let's move into the evaluation section, which is where things start to get fun. So as a reminder, again, like, you're going to see all these papers going to be like, oh, man, we've drilled into these so much at this point. That's true. I will try to emphasize and sort of on your end, like, try to pay attention to more of sort of like, why these things led to each other. And I think, you know, with the goal of if you're interested in code, then like, after that, [21:17] this class you can try to publish your own coding benchmark and I think that'd be really cool right
- **页前语境**：（无）
- **页后语境**：[21:21] but so right around like the late 2010s like early 2020s we have like a bunch of these like

### P27 — Evaluation Pt. 1

页面图：`slides/p027.png`（本地）｜飞书图文版 P027

> 讲义文字（节选）：CS329Z: Engineering AI Agents Evaluation Pt. 1 At this point… ● We have neural methods that can model and generate programs. ○ Code2Vec, CodeBERT: Convert code, queries to embeddings. ○ CodeXGlue, CodeT5, PLBart: Natural Language to coding. ● For generative approaches, we generally evaluate them by 

**出现 1 · 21:22–22:08**（置信距离 5）

- **本页讲解**：[21:21] but so right around like the late 2010s like early 2020s we have like a bunch of these like [21:29] neural methods like we can turn code into embeddings and we have some semblance of being [21:34] able to operationalize those embeddings for like retrieval and for generation right now the way [21:40] that we usually measure performance is not by execution it's by like surface form semantics [21:47] right? So these two things are about to change. One is the methods themselves and sort of like [21:53] what we use them for, and then the other one, which is kind of the bigger knob, is the evaluation, [21:58] right? And so basically, we're going to start, yeah, so we're going to go through the series [22:03] of the papers, it's going to really just match, map to like what you've done in the homework.
- **页前语境**：[21:17] this class you can try to publish your own coding benchmark and I think that'd be really cool right
- **页后语境**：（无）

### P28 — Observation 1: Code similarity doesn’t really matter…

页面图：`slides/p028.png`（本地）｜飞书图文版 P028

> 讲义文字（节选）：CS329Z: Engineering AI Agents Observation 1: Code similarity doesn’t really matter…

**出现 1 · 22:08–22:16**（置信距离 4）

- **本页讲解**：[22:08] But yeah, so the first observation is that code similarity doesn't really matter, right? Like, [22:13] Like I think this is probably quite obvious [22:15] to everyone in the room,
- **页前语境**：（无）
- **页后语境**：（无）

**出现 2 · 22:16–22:40**（文本对齐）

- **本页讲解**：[22:15] to everyone in the room, [22:17] but this was a fairly like meaningful pivot [22:20] about five to six years ago, [22:23] which is that like similar code [22:25] is not necessarily correct code, right? [22:27] Like the code can be very similar, [22:29] but if it's missing a semicolon in Python, [22:31] it's just as good as like broken, right? [22:33] And so this objective is not something [22:36] that A is representative, [22:37] or B was that like truly hill climbable.
- **页前语境**：（无）
- **页后语境**：（无）

### P29 — (1) Code similarity doesn’t really matter… · You can write code that looks very diﬀerent, b

页面图：`slides/p029.png`（本地）｜飞书图文版 P029

> 讲义文字（节选）：CS329Z: Engineering AI Agents (1) Code similarity doesn’t really matter… You can write code that looks very diﬀerent, but achieves the same purpose.

**出现 1 · 22:40–22:56**（文本对齐）

- **本页讲解**：[22:37] or B was that like truly hill climbable. [22:40] Like there were papers that later kind of tried [22:43] to see, well, if you just judge by the surface form, [22:46] does that potentially proxy execution as a reward? [22:50] And I think the answers are quite varied, [22:53] but generally, the conclusion is not really.
- **页前语境**：（无）
- **页后语境**：（无）

**出现 2 · 22:56–23:36**（置信距离 2）

- **本页讲解**：[22:53] but generally, the conclusion is not really. [22:56] And so this is kind of like an example put out there. [23:00] You can have candidate B, which looks really, really close [23:05] to the reference solution. [23:06] And this is the implementation of factorial. [23:09] And so if you use code blue or something [23:12] like that, between the reference and candidate B, [23:15] you could get a really high score. [23:17] But the reality is that this is incorrect. [23:20] If you were doing a coding interview, [23:22] the interviewer would say, oh, man, this is off. [23:25] You missed a very meaningful edge case. …（另有 4 句）
- **页前语境**：（无）
- **页后语境**：（无）

**出现 3 · 23:36–23:58**（文本对齐）

- **本页讲解**：[23:34] And so I think something that is worth even [23:38] thinking about here, because this idea probably [23:40] seems quite obvious and basic to you guys, and it is. [23:43] But I think what it also speaks to [23:45] is that when you do think about coding models, [23:48] the importance of the model coding [23:50] like a human versus the model coding a task correctly. [23:54] When you use Cloud Code and Codex, [23:56] it's kind of worth revisiting that thought from time
- **页前语境**：（无）
- **页后语境**：（无）

### P30 — (1) Code similarity doesn’t really matter… · HumanEval introduces execution-based evaluatio

页面图：`slides/p030.png`（本地）｜飞书图文版 P030

> 讲义文字（节选）：CS329Z: Engineering AI Agents (1) Code similarity doesn’t really matter… HumanEval introduces execution-based evaluation of Language Models that code.

**出现 1 · 23:58–24:24**（文本对齐）

- **本页讲解**：[23:56] it's kind of worth revisiting that thought from time [23:58] to time. [23:59] When you build methods, do you actually [24:01] care about the code aligning with how a human developer does [24:05] it, or do you care about it solving the problem? [24:08] there's not necessarily a really correct situation here. [24:11] If people use cloud code like a year ago, [24:14] one of the complaints then was that [24:16] cloud was just putting way too many [24:17] try accept statements into the code. [24:21] And what happens or the hypothesis is that
- **页前语境**：（无）
- **页后语境**：[24:27] the folks were like doing post training of these models

**出现 2 · 25:22–25:32**（置信距离 1）

- **本页讲解**：[25:20] So anyway, the big paper that kind of put this out there [25:24] and this is kind of like just for timeline purposes in 2021 [25:28] from a bunch of open AI folks with like Mark Chen [25:31] and you can probably see some anthropic folks on there too.
- **页前语境**：（无）
- **页后语境**：（无）

### P31 — (1) Code similarity doesn’t really matter… · In place of code similarity, HumanEval problem

页面图：`slides/p031.png`（本地）｜飞书图文版 P031

> 讲义文字（节选）：CS329Z: Engineering AI Agents (1) Code similarity doesn’t really matter… In place of code similarity, HumanEval problems are veriﬁed with unit tests. In this work, we focus on the task of generating standalone Python functions from docstrings,  and evaluate the correctness of code samples automatica

**出现 1 · 24:27–25:22**（文本对齐）

- **本页讲解**：[24:27] the folks were like doing post training of these models [24:30] and like the model was very incentivized [24:33] in a RL setting to not make mistakes [24:35] and to not surface errors. [24:37] Now, the problem with that is that it's not actually [24:40] solving the problem, it's just suppressing the errors. [24:42] So that's an example of the model is not actually [24:45] coding like a human, but it is accomplishing the task. [24:49] But then as we kind of mentioned in the past, [24:51] if your reward signal is kind of misaligned [24:54] or not representative or allows for some sort of weird edge [24:58] case or reward hack, you might see some weird behavior. …（另有 10 句）
- **页前语境**：[24:21] And what happens or the hypothesis is that
- **页后语境**：（无）

**出现 2 · 25:32–26:18**（置信距离 2）

- **本页讲解**：[25:31] and you can probably see some anthropic folks on there too. [25:34] they say, all right, we gotta just like, [25:36] we need a new benchmark for coding. [25:39] I guess like, if you know your language model history, [25:42] before Codex was a coding harness, [25:45] which that's what it is right now, [25:47] in 2021, Codex actually referred to like a coding model [25:50] that OpenAI had put out, right? [25:52] And so human eval was the benchmark [25:55] that came with the release of Codex, [25:58] or I guess like GPT-3 at that time. [26:01] And the idea was that like, …（另有 8 句）
- **页前语境**：（无）
- **页后语境**：（无）

**出现 3 · 26:40–27:04**（文本对齐）

- **本页讲解**：[26:39] So you've seen this in your homework assignment. [26:42] There's a reason why we ask you to run the model [26:47] on the problem multiple times as opposed to one time. [26:51] And it's not even because it's an agent. [26:54] This is more something that just [26:56] comes from language modeling. [26:57] So this is observed very early on because of neural methods, right? [27:04] So you don't really get this with like symbolic methods.
- **页前语境**：（无）
- **页后语境**：[27:06] It's like pretty deterministic. [27:07] But yeah, with these neural methods, they notice like, oh, you know, like if we run a model

### P32 — (1) Code similarity doesn’t really matter… · HumanEval problems are easy to medium diﬃculty

页面图：`slides/p032.png`（本地）｜飞书图文版 P032

> 讲义文字（节选）：CS329Z: Engineering AI Agents (1) Code similarity doesn’t really matter… HumanEval problems are easy to medium diﬃculty technical interview questions.

**出现 1 · 26:18–26:24**（置信距离 2）

- **本页讲解**：[26:15] execution meaning like input output pairs, right? [26:19] So, you know, this is kind of like [26:22] what a typical problem looks like. [26:23] You guys can probably do this.
- **页前语境**：（无）
- **页后语境**：（无）

### P33 — (1) Code similarity doesn’t really matter… · Given the same task, coding agents don’t consi

页面图：`slides/p033.png`（本地）｜飞书图文版 P033

> 讲义文字（节选）：CS329Z: Engineering AI Agents (1) Code similarity doesn’t really matter… Given the same task, coding agents don’t consistently write the same solution.

**出现 1 · 26:24–26:40**（置信距离 1）

- **本页讲解**：[26:23] You guys can probably do this. [26:25] And then beyond just like the, [26:29] using like execution based evaluation, [26:32] Another big thing that they formalized for the coding setting [26:35] was the pass at K metric, which we talked about two to three [26:39] weeks ago. [26:39] So you've seen this in your homework assignment.
- **页前语境**：（无）
- **页后语境**：（无）

**出现 2 · 27:08–27:38**（置信距离 1）

- **本页讲解**：[27:07] But yeah, with these neural methods, they notice like, oh, you know, like if we run a model [27:12] and have it generate solutions like one time, there's just like way too much variance. [27:17] So we generate like 100 solutions, and then we have this nice sort of like calculation [27:23] for pass at K that gets rid of the effect of ordering on calculating this metric and [27:30] we give you like a nice order agnostic metric of like, what's the likelihood given K rollouts [27:36] that a model will solve this task correctly is where the stat came from.
- **页前语境**：[27:04] So you don't really get this with like symbolic methods. [27:06] It's like pretty deterministic.
- **页后语境**：（无）

**出现 3 · 27:38–27:54**（文本对齐）

- **本页讲解**：[27:36] that a model will solve this task correctly is where the stat came from. [27:39] And now, if you read coding agent papers, you'll see this come up a lot. [27:44] They report a bunch of performances. [27:46] This is just like five years ago, which I don't know if you guys find it crazy, but [27:50] I think it's kind of mind-blowing that we went from, I don't know, 30% on leak code
- **页前语境**：（无）
- **页后语境**：（无）

**出现 4 · 27:54–28:00**（置信距离 1）

- **本页讲解**：[27:50] I think it's kind of mind-blowing that we went from, I don't know, 30% on leak code [27:58] problems that were pretty easy to now just solving crazy coding things from scratch kind
- **页前语境**：（无）
- **页后语境**：（无）

### P34 — Observation 2: Coding is interactive.

页面图：`slides/p034.png`（本地）｜飞书图文版 P034

> 讲义文字（节选）：CS329Z: Engineering AI Agents Observation 2: Coding is interactive. Humans tackle code as a write → execute → revise loop. We should similarly evaluate LMs in a multi-turn loop w/  execution feedback.

**出现 1 · 28:00–28:56**（置信距离 7）

- **本页讲解**：[27:58] problems that were pretty easy to now just solving crazy coding things from scratch kind [28:04] of stuff. [28:05] Anyway, that's human eval. [28:07] The next thing that happened is coding should be interactive. [28:13] The next observation that follows this one is human eval is still putting the model [28:18] in this kind of like seek-to-seek setting, given the problem, just like directly generate [28:22] the solution. [28:24] Don't worry too much about like, you know, anything else, right? [28:29] This is kind of where the inspiration of like, well, we don't do that, like we write the [28:32] program and then we run it and then we see like a bunch of errors or seg faults. [28:38] That's kind of like the inspiration that led to like, well, what happens like along with [28:43] sort of react and sort of more agentic LM as agent stuff emerging? …（另有 3 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P35 — (2) Coding is interactive.

页面图：`slides/p035.png`（本地）｜飞书图文版 P035

> 讲义文字（节选）：CS329Z: Engineering AI Agents (2) Coding is interactive. HumanEval, APPS, MBPP all evaluate models on function-completion style tasks. APPS (Hendrycks et al. 2021)

**出现 1 · 28:56–29:10**（置信距离 1）

- **本页讲解**：[28:55] code and refine it right so it's like a pretty basic idea but yeah to make it very very obvious [29:00] right human eval apps mpp it's all this kind of setting you just problem in code out run [29:07] it against a bunch of tests no interaction um the paper this is a little bit of like
- **页前语境**：（无）
- **页后语境**：（无）

### P36 — (2) Coding is interactive.

页面图：`slides/p036.png`（本地）｜飞书图文版 P036

> 讲义文字（节选）：CS329Z: Engineering AI Agents (2) Coding is interactive. Instead of asking for a direct generation of the answer, let’s apply the ReAct  paradigm and give LM’s a terminal environment to reﬁne their answers.

**出现 1 · 29:10–29:20**（置信距离 3）

- **本页讲解**：[29:07] it against a bunch of tests no interaction um the paper this is a little bit of like [29:13] like a self advertisement, but like following React, [29:18] intercode was a paper where we ended up taking
- **页前语境**：（无）
- **页后语境**：（无）

### P37 — Humans write code in a fundamentally interactive manner and rely on constant

页面图：`slides/p037.png`（本地）｜飞书图文版 P037

> 讲义文字（节选）：CS329Z: Engineering AI Agents Humans write code in a fundamentally interactive manner and rely on constant execution feedback to correct errors, resolve ambiguities, and decompose tasks.  While LLMs have recently exhibited promising coding capabilities, current coding  benchmarks mostly consider a s

**出现 1 · 29:20–30:02**（置信距离 5）

- **本页讲解**：[29:18] intercode was a paper where we ended up taking [29:22] a bunch of these static or non multi-turn environments. [29:28] So it includes like MBPP, includes human eval, [29:32] includes NL to bash. [29:33] And at the time, there was also a very popular [29:36] coding benchmark called bird SQL. [29:38] It was just like a large, [29:40] given the natural language request, [29:43] can you generate like a SQL command [29:45] that satisfies that command, right? [29:47] So the idea behind inter-code was like, [29:50] all right, we're like looking at …（另有 5 句）
- **页前语境**：（无）
- **页后语境**：（无）

**出现 2 · 30:02–30:12**（文本对齐）

- **本页讲解**：[30:01] So before sweet bench was sweet bench [30:04] and before terminal bench was terminal bench [30:06] there was inter-code. [30:08] And so pretty straightforward setup. [30:11] You single turn, you have the initial query,
- **页前语境**：（无）
- **页后语境**：[30:14] and then this is what we're doing right now.

### P38 — Instead of asking for a direct generation of the answer, let’s apply the ReAct

页面图：`slides/p038.png`（本地）｜飞书图文版 P038

> 讲义文字（节选）：CS329Z: Engineering AI Agents Instead of asking for a direct generation of the answer, let’s apply the ReAct  paradigm and give LM’s a terminal environment to reﬁne their answers. (2) Coding is interactive.

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Instead of asking for a direct generation of the answer, let’s apply the ReAct  paradigm and give LM’s a terminal environment to reﬁne their answers. 

### P39 — Instead of asking for a direct generation of the answer, let’s apply the ReAct

页面图：`slides/p039.png`（本地）｜飞书图文版 P039

> 讲义文字（节选）：CS329Z: Engineering AI Agents Instead of asking for a direct generation of the answer, let’s apply the ReAct  paradigm and give LM’s a terminal environment to reﬁne their answers. (2) Coding is interactive.

**出现 1 · 30:16–30:52**（置信距离 4）

- **本页讲解**：[30:14] and then this is what we're doing right now. [30:17] What happens if we put all of this stuff together? [30:20] I guess speaking from this personal experience, [30:24] the trickiness about this project [30:26] was more about literally just setting up the wiring. [30:30] I think Harbor and Dockerfile stuff [30:32] is pretty straightforward and obvious now. [30:35] But back in the day, literally just trying [30:37] to figure out how to pipe a GPP call into terminal [30:40] was like not as straightforward as it was today. [30:43] But yeah, I think a lot of the building blocks [30:45] really got introduced here, which is like, …（另有 2 句）
- **页前语境**：[30:11] You single turn, you have the initial query,
- **页后语境**：（无）

**出现 2 · 30:52–34:07**（文本对齐）

- **本页讲解**：[30:50] spin up a Docker container as an environment, yeah. [30:57] Mike, you said you're, like, how do you do that? [31:04] Is it for a question, or is it for a question? [31:10] Yeah, I guess to repeat the question, [31:11] it's like, how would you reward a multi-turn conversation? [31:15] Like, what's the reward signal for this interactive loop? [31:18] Yeah, it's a good question. [31:19] So I think coding today, [31:22] This kind of harkens back to our discussion [31:24] about the evals and stuff. [31:25] This is a little bit of question about process rewards [31:28] versus outcome rewards, right? …（另有 59 句）
- **页前语境**：（无）
- **页后语境**：[34:07] Cool, okay, yeah, no, so of course. [34:11] So going back to it, yeah.

**出现 3 · 34:12–34:18**（置信距离 5）

- **本页讲解**：[34:11] So going back to it, yeah. [34:13] For intercode, it kind of established [34:15] a lot of these like fundamentals [34:17] and sort of the takeaway from here
- **页前语境**：[34:05] But yeah, that would be an example. [34:07] Cool, okay, yeah, no, so of course.
- **页后语境**：（无）

### P40 — Models unilaterally perform better on all tasks when given an opportunity to write

页面图：`slides/p040.png`（本地）｜飞书图文版 P040

> 讲义文字（节选）：CS329Z: Engineering AI Agents Models unilaterally perform better on all tasks when given an opportunity to write  and debug their answers via the terminal. (2) Coding is interactive.

**出现 1 · 34:18–35:06**（置信距离 2）

- **本页讲解**：[34:17] and sort of the takeaway from here [34:19] is that we took like a bunch of models at the time [34:22] and then we compared the multi-turn setting [34:26] to the single turn slash like directly generate setting [34:30] on a bunch of benchmarks, right? [34:32] So, you know, this is just for intercode bash, [34:36] which is just like a bootstrap of like NL to bash. [34:40] And then we compared all of these models [34:42] and their performance in the single turn setting [34:45] where it doesn't have access to the terminal. [34:48] And then try again is just a kind of a [34:50] in hindsight poorly named version of like the react setting, …（另有 6 句）
- **页前语境**：（无）
- **页后语境**：（无）

**出现 2 · 35:06–35:38**（文本对齐）

- **本页讲解**：[35:05] oh, you know, like we're not gonna tell you [35:08] like how your code failed, [35:09] but we're just gonna tell you [35:10] like your solution is incorrect [35:12] and you need to like keep working on it, you know? [35:14] And so like, you know, certainly [35:17] if you read the paper closely [35:19] and you wanna be a good reviewer too, [35:21] problem with this is certainly like that represents like a little bit of information leakage that's [35:26] like kind of unfair. But the numbers speak for themselves in that sort of I think this iteration [35:33] seemed to help. The really cool thing about this is that like I think at the time this also revealed
- **页前语境**：（无）
- **页后语境**：（无）

**出现 3 · 35:38–35:58**（置信距离 3）

- **本页讲解**：[35:33] seemed to help. The really cool thing about this is that like I think at the time this also revealed [35:38] given the gains weren't that significant between like 40% to like 60% it's like a lot but it's [35:43] not 100% right. And so one of the takeaways from this paper was that the models at this time were [35:50] actually not completely ready [35:52] for this kind of interactive setting. [35:54] This is what Carlos was kind of saying the other day [35:56] about how for SWE Bench,
- **页前语境**：（无）
- **页后语境**：（无）

**出现 4 · 35:58–36:30**（文本对齐）

- **本页讲解**：[35:56] about how for SWE Bench, [35:59] we found that when building the SWE Agent Harness, [36:02] you had to do a lot of this kind of like massaging [36:05] of the prompts and massaging of the observations [36:09] to make something that was a terminal observation [36:11] look more conversational [36:13] because the models were trained as chat models. [36:15] So that was like a little weird phase, [36:17] But these kind of benchmarks started to expose it, [36:21] and then motivated a lot of the folks at the Frontier Labs [36:24] to say, OK, beyond chat dialogue, [36:27] we should probably train for these kinds of settings too. …（另有 1 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P41 — Models unilaterally perform better on all tasks when given an opportunity to write

页面图：`slides/p041.png`（本地）｜飞书图文版 P041

> 讲义文字（节选）：CS329Z: Engineering AI Agents Models unilaterally perform better on all tasks when given an opportunity to write  and debug their answers via the terminal. (2) Coding is interactive.

**出现 1 · 36:30–37:36**（置信距离 0）

- **本页讲解**：[36:30] And then that problem kind of went away. [36:32] Cool. [36:33] And then this is to kind of show. [36:35] This chart is pretty early. [36:37] I think you'll get different examples of this. [36:40] But I think this is effectively a very early sort [36:43] of test time compute chart. [36:45] the more turns you give a model or the more compute, [36:48] the more time, the more test time the model spends [36:52] on the problem, how much better does performance get, right? [36:56] And so like for these early models, [36:58] what we found was that like, you know, …（另有 14 句）
- **页前语境**：（无）
- **页后语境**：（无）

**出现 2 · 37:36–37:42**（文本对齐）

- **本页讲解**：[37:35] Given that there's this sort of discrepancy, [37:38] could you potentially shift the model weights over time [37:40] to kind of lean more towards the correct solution? [37:42] So I think this curve was sort of like a very, very early on inspiration for these kinds
- **页前语境**：（无）
- **页后语境**：（无）

### P42 — Observation 3: Existing problems don’t really reﬂect

页面图：`slides/p042.png`（本地）｜飞书图文版 P042

> 讲义文字（节选）：CS329Z: Engineering AI Agents Observation 3: Existing problems don’t really reﬂect  meaningful, real-world SWE.

**出现 1 · 37:42–37:50**（文本对齐）

- **本页讲解**：[37:42] So I think this curve was sort of like a very, very early on inspiration for these kinds [37:48] of things. [37:49] Okay. [37:50] And then last but not least, so we kind of talked in observation one about like the grading
- **页前语境**：（无）
- **页后语境**：（无）

**出现 2 · 37:50–38:10**（置信距离 6）

- **本页讲解**：[37:50] And then last but not least, so we kind of talked in observation one about like the grading [37:55] not being realistic and observation two, we talked about the setting not being that [38:00] realistic and with observation three, now we're talking about the problems not being [38:06] that realistic, right? [38:07] So I mean, this is like sort of the joke that like, you don't actually use lee code like
- **页前语境**：（无）
- **页后语境**：[38:15] day to day, right?

### P43 — … ok technically HumanEval reﬂects the interview stage of real world coding.

页面图：`slides/p043.png`（本地）｜飞书图文版 P043

> 讲义文字（节选）：CS329Z: Engineering AI Agents … ok technically HumanEval reﬂects the interview stage of real world coding. (3) Real coding tasks are way harder

**出现 1 · 38:15–38:32**（文本对齐）

- **本页讲解**：[38:15] day to day, right? [38:16] You just pass your merch store exam and then you have like good vibes with the interviewers [38:20] and then you get the job. [38:21] I still wish well that it goes that way for you guys, but certainly, you know, like after [38:27] you do merch store at once, God forbid you have to do it again because then that probably [38:31] means you're interviewing again.
- **页前语境**：[38:07] So I mean, this is like sort of the joke that like, you don't actually use lee code like
- **页后语境**：（无）

**出现 2 · 38:32–38:52**（置信距离 4）

- **本页讲解**：[38:31] means you're interviewing again. [38:33] Yeah, so like this is kind of like, [38:36] we won't spend too much time on sweet bench at this point, [38:38] but this is kind of like the lead in for it, right? [38:41] Where we're still looking at like lead code, code completion. [38:45] It's certainly quite useful and it's like quite impressive, [38:47] but like what's the next big jump? [38:50] And I think this general research question of like,
- **页前语境**：（无）
- **页后语境**：（无）

**出现 3 · 38:52–39:09**（文本对齐）

- **本页讲解**：[38:50] And I think this general research question of like, [38:52] okay, the models can do this now, but what about this? [38:56] Really characterizes like how coding evals evolved over time. [39:00] So, it's a simple but pretty powerful question. [39:04] And so, again, for Sweetbench, you guys know exactly what it is, but the segue from human
- **页前语境**：（无）
- **页后语境**：（无）

### P44 — So what does real software work look like? Let’s look at a codebase:

页面图：`slides/p044.png`（本地）｜飞书图文版 P044

> 讲义文字（节选）：CS329Z: Engineering AI Agents So what does real software work look like? Let’s look at a codebase: (3) Real coding tasks are way harder ● Large API of features ● Complex dependency graph ● Extensive documentation ● Many maintainers, many more users What are the challenges? ● Loooooong Context ● Iden

**出现 1 · 39:09–39:38**（文本对齐）

- **本页讲解**：[39:04] And so, again, for Sweetbench, you guys know exactly what it is, but the segue from human [39:09] eval into Sweetbench was that, okay, what is a realistic setting? [39:14] At the time, you can imagine, as Ryan and Alex talked about, creating terminal bench [39:19] problems by hand is really difficult, and if anything, that's what motivated all the [39:23] data vendors that exist now. [39:25] But while AI for code and especially language models for code existed kind of still more [39:31] in the academic realm, people still cared about like the ability to scale up these tasks [39:36] as well. [39:37] So in terms of like sweet bench is a problem, you're familiar with it.
- **页前语境**：（无）
- **页后语境**：（无）

**出现 2 · 39:38–40:44**（置信距离 0）

- **本页讲解**：[39:37] So in terms of like sweet bench is a problem, you're familiar with it. [39:41] But in terms of the motivation, I think it's just I'm just going to reemphasize like how [39:45] like with a lot of these problems, if you can find like a natural test bed that's amenable [39:50] to your setting, that's like really advantageous. [39:53] So beyond sort of like, oh, we need to make coding tasks more realistic, I think a very [39:58] meaningful aspect of suite bench was, hey, you know, like, we could either just like [40:03] sit there and have like 15 people like write a problem a day. [40:07] And that would probably work. [40:08] There's nothing wrong with that. [40:09] That is terminal bench. [40:10] But at the time, it was okay, like, MMLU and superglue and all these things are like [40:16] hundreds of thousands of tasks. …（另有 6 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P45 — So what does real software work look like? A case study of OSS development:

页面图：`slides/p045.png`（本地）｜飞书图文版 P045

> 讲义文字（节选）：CS329Z: Engineering AI Agents So what does real software work look like? A case study of OSS development: (3) Real coding tasks are way harder

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents So what does real software work look like? A case study of OSS development: (3) Real coding tasks are way harder

### P46 — Could we try converting these issue-PR pairs into a coding task? · (3) Real coding tasks are way harder

页面图：`slides/p046.png`（本地）｜飞书图文版 P046

> 讲义文字（节选）：CS329Z: Engineering AI Agents Could we try converting these issue-PR pairs into a coding task? (3) Real coding tasks are way harder [Jimenez et al., 2023]

**出现 1 · 40:44–40:55**（文本对齐）

- **本页讲解**：[40:43] issue. And so the scalability, I think, is something that like gets a little bit lost [40:47] these days, just because like, we've already scaled our model so much. But yeah, at the [40:51] time when models were only like millions of parameters, I think this was still a pretty [40:55] important idea. But anyway, we'll go through this part really quickly. You've seen these
- **页前语境**：（无）
- **页后语境**：[41:00] diagrams, I won't go through them again, but like, yeah, just as like a quick reminder,

### P47 — Could we try converting these issue-PR pairs into a coding task? · (3) Real coding tasks are way harder

页面图：`slides/p047.png`（本地）｜飞书图文版 P047

> 讲义文字（节选）：CS329Z: Engineering AI Agents Could we try converting these issue-PR pairs into a coding task? (3) Real coding tasks are way harder

**出现 1 · 41:00–41:44**（置信距离 4）

- **本页讲解**：[41:00] diagrams, I won't go through them again, but like, yeah, just as like a quick reminder, [41:04] this is typically what the problem looks like, right? It is still using that terminal setting [41:09] from that that inner code put forth. But compared to these, compared to these function [41:19] completion tasks were usually the models just given like one Python file or like one Java file [41:24] or something like that. Now you have like a whole code base and so something that was kind of fun to [41:29] see early on here is that like the models look at the code base and they spend like 90% of the turn [41:35] just like kind of 90% of like an agent trajectory like aimlessly looking around and like not finding [41:41] at all what's necessary. [41:43] And so I think like this idea of like, here's a code base.
- **页前语境**：[40:55] important idea. But anyway, we'll go through this part really quickly. You've seen these
- **页后语境**：（无）

### P48 — Could we try converting these issue-PR pairs into a coding task? · (3) Real coding tasks are way harder

页面图：`slides/p048.png`（本地）｜飞书图文版 P048

> 讲义文字（节选）：CS329Z: Engineering AI Agents Could we try converting these issue-PR pairs into a coding task? (3) Real coding tasks are way harder

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Could we try converting these issue-PR pairs into a coding task? (3) Real coding tasks are way harder

### P49 — Models really struggle at this task.

页面图：`slides/p049.png`（本地）｜飞书图文版 P049

> 讲义文字（节选）：CS329Z: Engineering AI Agents Models really struggle at this task. (3) Real coding tasks are way harder

**出现 1 · 41:44–42:08**（文本对齐）

- **本页讲解**：[41:43] And so I think like this idea of like, here's a code base. [41:48] You have to not only solve the bug, [41:49] but you have to actually like localize [41:51] and find the right files to begin with in the first place. [41:54] This was like a sub problem that like wasn't really a thing [41:57] and in the function completion setting. [41:59] So this is kind of like echoing like, [42:02] oh, sweet bench is like a long context evaluation [42:06] that Carlos talked about when they came
- **页前语境**：（无）
- **页后语境**：（无）

**出现 2 · 42:08–42:28**（置信距离 3）

- **本页讲解**：[42:06] that Carlos talked about when they came [42:08] for the guest lecture, but cool. [42:10] Anyway, you guys have seen these charts at this point. [42:14] The performance was really bad in September 2023, [42:18] and then people stopped using Sweetbench Verified [42:21] as of 2025 when the performance became insanely good. [42:24] But for a while, it was really good [42:27] for tracking performance improvements.
- **页前语境**：（无）
- **页后语境**：（无）

### P50 — Evaluation Pt. 1 Summary

页面图：`slides/p050.png`（本地）｜飞书图文版 P050

> 讲义文字（节选）：CS329Z: Engineering AI Agents Evaluation Pt. 1 Summary Where we started (2020) ● Models directly generate a program from a natural language prompt. ● We evaluate them on the semantic similarity between outputs and references. Where we got to (2024) ● Models write and develop their solutions inside a

**出现 1 · 42:28–42:42**（置信距离 4）

- **本页讲解**：[42:27] for tracking performance improvements. [42:30] Cool, okay, so now we're at this point [42:33] where we went from function completions [42:37] without interaction, the model's just kind of generating. [42:39] It's literally like if I asked you here and now,
- **页前语境**：（无）
- **页后语境**：[42:42] without touching your laptop,

**出现 2 · 42:44–43:04**（文本对齐）

- **本页讲解**：[42:42] without touching your laptop, [42:44] write merge sort on the board [42:46] and you just get like one go at it. [42:47] And that was kind of the setting. [42:49] And now we've gone from give the model a laptop, [42:52] like have it actually sort of try to interact, [42:57] very, very primitive forms of interaction [43:00] and have it try to edit the code base [43:01] and do some more realistic tasks. [43:04] So evals, the settings and the problem itself
- **页前语境**：[42:39] It's literally like if I asked you here and now,
- **页后语境**：（无）

**出现 3 · 43:04–43:12**（置信距离 3）

- **本页讲解**：[43:04] So evals, the settings and the problem itself [43:07] all got more interactive, [43:09] more realistic and more difficult. [43:11] Okay, are there any like questions about this
- **页前语境**：（无）
- **页后语境**：（无）

**出现 4 · 43:12–43:18**（文本对齐）

- **本页讲解**：[43:11] Okay, are there any like questions about this [43:14] before I move on? [43:16] Cool, okay. [43:17] So next in this agent section,
- **页前语境**：（无）
- **页后语境**：（无）

**出现 5 · 43:24–43:48**（置信距离 8）

- **本页讲解**：[43:23] on sort of that segue there, which is like, [43:25] okay, yes, we have these settings that are interactive, [43:30] but clearly the models are not that good at it so far, [43:32] right, like we saw from Intercode, [43:34] even from these like simple models with like, you know, [43:38] with these simple problems, most of these models [43:41] are not actually improving in terms of performance, [43:45] given more iterations. [43:46] So how do we deal with this?
- **页前语境**：（无）
- **页后语境**：[43:50] And so around this year is when a lot of investigation

### P51 — LMs that Code: Agents

页面图：`slides/p051.png`（本地）｜飞书图文版 P051

> 讲义文字（节选）：CS329Z: Engineering AI Agents LMs that Code: Agents

**出现 1 · 43:18–43:24**（置信距离 7）

- **本页讲解**：[43:17] So next in this agent section, [43:20] we're gonna hone in a little bit more [43:23] on sort of that segue there, which is like,
- **页前语境**：（无）
- **页后语境**：（无）

### P52 — Agents · Where we started (2020)

页面图：`slides/p052.png`（本地）｜飞书图文版 P052

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agents Where we started (2020) ● Models directly generate a program from a natural language prompt. ● We evaluate them on the semantic similarity between outputs and references. Where we got to (2024) ● Models write and develop their solutions inside a terminal environm

**出现 1 · 43:50–44:34**（置信距离 1）

- **本页讲解**：[43:50] And so around this year is when a lot of investigation [43:55] into harnesses started. [43:58] And so 2024 is like the year of the coding agent harness, [44:03] like its birth. [44:04] And then 2025, if you kind of look at like Darwin Goodell [44:07] machine and like meta harness from Stanford, [44:12] this is when people were like, okay, in 2024, [44:15] we explored like a lot about like what a harness [44:19] should look like and what tools it should have. [44:22] 2025, it's like, what if we point the harness at itself? [44:25] 2025 was also like, let's generate a lot of traces [44:28] and then see if the models can learn sort of …（另有 1 句）
- **页前语境**：[43:46] So how do we deal with this?
- **页后语境**：（无）

**出现 2 · 44:34–45:47**（文本对齐）

- **本页讲解**：[44:31] how to do these problems armed with this harness, right? [44:34] And then like, so in terms of 2026, [44:37] like now that we're at the year's end [44:38] and people are like very sort of trigger happy [44:41] about the word RSI, [44:43] I think like a way to potentially think about RSI [44:45] because a lot of it is like based on coding agents, right? [44:48] Like if you don't have a coding agent, [44:49] you don't really, [44:50] you can't really make an argument for RSI. [44:53] If you really want to kind of trace back [44:55] where RSI came from, …（另有 21 句）
- **页前语境**：（无）
- **页后语境**：[45:47] or trying to make the pre-train better, right? [45:49] So this is like kind of like collapsed everything

**出现 3 · 45:50–45:56**（置信距离 2）

- **本页讲解**：[45:49] So this is like kind of like collapsed everything [45:53] into like a three-minute spiel, [45:54] but this is sort of understanding the significance
- **页前语境**：[45:46] trying to make the post-training better, [45:47] or trying to make the pre-train better, right?
- **页后语境**：（无）

### P53 — Agents · SWE-bench’s initial baselines were a RAG based

页面图：`slides/p053.png`（本地）｜飞书图文版 P053

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agents SWE-bench’s initial baselines were a RAG based system. Given an issue, use a  spare retriever to identify relevant ﬁles, then have the model modify selected ﬁles. CodeLlama-Python 7/13b Llama 2 ﬁne-tuned on Code  and Python SWE-bench-train ●37 repositories ●19000

**出现 1 · 45:56–46:38**（置信距离 4）

- **本页讲解**：[45:54] but this is sort of understanding the significance [45:57] of sort of coding agent harnesses. [46:00] So to kind of like retell the story properly [46:04] with Sweetbench, as we mentioned a lot, [46:08] the initial baselines in the paper were not agentics. [46:11] So we did use the infrastructure from inner code, [46:14] but we actually didn't go full inner code. [46:16] It was just sort of like still like a retrieval [46:20] augmented generation, like a rack setup, right? [46:22] So take the code base. [46:24] This is kind of what you guys did in like homework one [46:26] of like building an index and then having the model …（另有 4 句）
- **页前语境**：（无）
- **页后语境**：（无）

**出现 2 · 46:38–47:22**（文本对齐）

- **本页讲解**：[46:36] and then sort of come up with the solution. [46:39] The thing that's different is that in homework one, [46:41] the agent, it's still an agent. [46:44] In this case, it's RAG, which is just retrieve [46:48] and then the model doesn't actually get to iterate. [46:50] It's just like, okay, the retrieval is just to identify [46:53] like which files are buggy [46:55] And then the generation is to sort of like, [46:57] hey, the model's like given these files [47:00] that BM25 identified as being sort of the most relevant [47:04] to this particular GitHub issue [47:08] and the model edits it and produces a patch, right? …（另有 5 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P54 — Agents · Why can’t we just plug GPT-4 into the terminal

页面图：`slides/p054.png`（本地）｜飞书图文版 P054

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agents Why can’t we just plug GPT-4 into the terminal? Simplest approach: 1. LM provides bash actions 2. Standard output given back to LM. But LMs struggle to make sense of raw  terminal output. Humans rely tools like bash, VSCode,  and vim to build software But, LMs ca

**出现 1 · 47:22–48:06**（置信距离 0）

- **本页讲解**：[47:21] And so the question at the time was like, all right, [47:25] Well, you have inner code, you have sweet bench, [47:26] why don't you just like put two and two together [47:28] and it will work, right? [47:29] Like inner code showed that it worked, right? [47:31] And so the problem that came up for why it didn't work [47:36] was that, okay, we took inner code as a setting, [47:39] but then we put like a much more difficult problem into it. [47:42] And it wasn't just iterating on a file, [47:44] it's iterating on a whole code base. [47:46] What are the failure modes that pop up, right? [47:48] And this is when you kind of start to see like, …（另有 8 句）
- **页前语境**：（无）
- **页后语境**：（无）

**出现 2 · 48:06–48:52**（文本对齐）

- **本页讲解**：[48:06] I remember like one trace from this [48:07] that I thought was kind of funny [48:09] was like this is like chat GPT like 3.5 [48:13] and the model like removed a file [48:16] and then the initial version of the agent [48:18] was just to kind of pipe in the empty output directly. [48:23] And we saw the model go like, [48:25] oh, the user must be upset at me [48:27] because they're not saying anything. [48:29] I should probably make sure I remove it properly this time. [48:33] And it's just like gaslighting itself [48:35] into thinking it's not doing a good job. …（另有 6 句）
- **页前语境**：（无）
- **页后语境**：（无）

**出现 3 · 50:02–50:11**（文本对齐）

- **本页讲解**：[49:59] And it's like very, very finicky when it comes to spacing. [50:02] And so if you just have the terminal setting, [50:04] it's very difficult for a model to kind of like, [50:07] A, it's not good at bash, [50:08] and B, it's also sort of like hasn't been trained enough
- **页前语境**：（无）
- **页后语境**：（无）

### P55 — Agents · LMs diﬀer from humans and software users

页面图：`slides/p055.png`（本地）｜飞书图文版 P055

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agents LMs diﬀer from humans and software users ● Take discrete steps in the environment ● Sensitive to noisy input ● Can’t rely on GUIs / visual information ● BUT, they could beneﬁt from many of the  features that humans do

**出现 1 · 48:52–49:30**（置信距离 5）

- **本页讲解**：[48:52] it sort of like precurses this idea of like, [48:55] okay, you kind of like try the language model [48:57] in a new setting. [48:58] You find out it's like not good for some set of reasons. [49:01] Like usually it's because like it doesn't have [49:03] the right actions or it's not ingesting [49:05] the observation properly. [49:06] The harness is almost like sort of the first level [49:09] of defense against this, right? [49:11] You use the harness to apply interventions. [49:14] In that particular case, we realized, [49:16] okay, we need to make it a little bit more conversational, …（另有 5 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P56 — Agents · Introducing SWE-agent: Let’s take the ReAct-ba

页面图：`slides/p056.png`（本地）｜飞书图文版 P056

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agents Introducing SWE-agent: Let’s take the ReAct-based loop for coding introduced by  InterCode, and apply it to SWE-bench! [Yang et al., 2024]

**出现 1 · 49:30–50:02**（置信距离 4）

- **本页讲解**：[49:27] Now, the harness, so SWE agent as a paper is. [49:30] more about harness, how can you do harness-level interventions [49:35] that enable a model to perform very, very well? [49:38] And these are things like, OK, if you're [49:43] using terminal at the time to edit a file, [49:46] the model doesn't have access to a VS code, right? [49:49] So canonically, if you just use the terminal to edit a file, [49:54] you're going to have to use this command called [49:56] like scd or sed. [49:58] It's like a find and replace command. [49:59] And it's like very, very finicky when it comes to spacing.
- **页前语境**：（无）
- **页后语境**：（无）

**出现 2 · 50:11–50:22**（文本对齐）

- **本页讲解**：[50:08] and B, it's also sort of like hasn't been trained enough [50:11] to sort of like actually sort of look at long context files, [50:14] isolate the correct part and then edit it, right? [50:16] And so one of the things that came up was, [50:18] okay, you need to build like a file editor [50:20] and stuff like that. [50:21] So again, like these are, there's like two diagrams
- **页前语境**：（无）
- **页后语境**：（无）

### P57 — Agents · “Agent Computer Interface”, “Harness”, “Scaﬀol

页面图：`slides/p057.png`（本地）｜飞书图文版 P057

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agents “Agent Computer Interface”, “Harness”, “Scaﬀold”, “Agent” ⇐ These terms refer to  same thing, an interface facilitating how LMs interact with a terminal environment. [Yang et al., 2024]

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Agents “Agent Computer Interface”, “Harness”, “Scaﬀold”, “Agent” ⇐ These terms refer to  same thing, an interface facilitating how LMs interact with a

### P58 — Agents · Why didn’t vanilla InterCode (models give bash

页面图：`slides/p058.png`（本地）｜飞书图文版 P058

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agents Why didn’t vanilla InterCode (models give bash ⇒ get standard output) just work?

**出现 1 · 50:22–51:40**（置信距离 2）

- **本页讲解**：[50:21] So again, like these are, there's like two diagrams [50:26] that are kind of like case studies here, right? [50:27] So in this one, it's just showing that like, you know, [50:32] beyond needing to provide an edit function, [50:36] because like if you look at this SED command, [50:38] basically you need to use these like backslashes [50:41] to like delineate the space. [50:42] Like you can't just put a space [50:44] if you want to replace a space, [50:45] you have to sort of use a delimiter to identify that. [50:48] And this kind of syntax was very, very difficult, right? [50:52] So the first change was, okay, …（另有 15 句）
- **页前语境**：（无）
- **页后语境**：（无）

**出现 2 · 51:40–51:57**（文本对齐）

- **本页讲解**：[51:40] One was an understanding problem too, [51:42] like, you know, with the understanding problem, [51:45] you have models then potentially introduce [51:47] like new bugs into the code. [51:49] And so something on top of this was, okay, [51:52] we can't just write an edit function. [51:54] we have to arm the edit function
- **页前语境**：（无）
- **页后语境**：[51:57] with this automatic like Python linter check

**出现 3 · 52:00–52:44**（置信距离 2）

- **本页讲解**：[51:57] with this automatic like Python linter check [52:01] that is fired off on the file that was just edited, right? [52:05] And so this kind of thing would say like, [52:07] okay, if you edited a file [52:10] and because you were confused about the inclusive exclusivity [52:14] of sort of the bounds and you accidentally introduced [52:16] like an extra curly brace or something like that, [52:19] instead of letting the model edit go through, [52:22] run the linter and then tell the model, [52:23] hey, I actually blocked your edit [52:25] because you would have introduced a bug. [52:27] The failure mode in this, which is pretty funny, …（另有 6 句）
- **页前语境**：[51:54] we have to arm the edit function
- **页后语境**：[52:44] And there's some additional examples of this, [52:47] but for sake of time, I won't go through it.

### P59 — Agents · Why didn’t vanilla InterCode (models give bash

页面图：`slides/p059.png`（本地）｜飞书图文版 P059

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agents Why didn’t vanilla InterCode (models give bash ⇒ get standard output) just work?

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Agents Why didn’t vanilla InterCode (models give bash ⇒ get standard output) just work?

### P60 — Agents · LMs (Claude 3 Opus, GPT 4-Turbo)

页面图：`slides/p060.png`（本地）｜飞书图文版 P060

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agents LMs (Claude 3 Opus, GPT 4-Turbo)  often exhibit “cascading” failures. Early investigations around context  management as an intervention to  prevent such error modes. Removing errant actions from the  history seemed to help model  performance.

**出现 1 · 52:48–53:14**（置信距离 7）

- **本页讲解**：[52:47] but for sake of time, I won't go through it. [52:51] And then another thing that was introduced [52:53] like memory management. So like, you know, if you have like failures and stuff like that, do you [52:59] take it out of the trajectory? Like if the model did an incorrect action and then let's just say [53:04] it recovered from that action. Do you like keep the mistake and the recovery in context or do you [53:10] remove it? I think there's arguments to both, right? Like maybe you want to keep these corrections
- **页前语境**：[52:43] over and over again. [52:44] And there's some additional examples of this,
- **页后语境**：（无）

**出现 2 · 53:14–53:43**（文本对齐）

- **本页讲解**：[53:10] remove it? I think there's arguments to both, right? Like maybe you want to keep these corrections [53:16] in context because then the model can refer back to it and know like, oh, I made a mistake there. [53:21] The counter argument to it is, oh, the model sees this mistake, and it's maybe overfitting a bit [53:26] on, oh, this is the right way to do it. I need to first make a mistake and then correct it. [53:31] So I think models have gotten way better. This is certainly not an issue anymore. But you guys have [53:38] played with memory, and you're thinking about multi-agent systems and memory. And memory has
- **页前语境**：（无）
- **页后语境**：（无）

### P61 — Agents · Performance improvements echo the boosts that 

页面图：`slides/p061.png`（本地）｜飞书图文版 P061

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agents Performance improvements echo the boosts that InterCode surfaced for models.

**出现 1 · 53:43–53:54**（文本对齐）

- **本页讲解**：[53:38] played with memory, and you're thinking about multi-agent systems and memory. And memory has [53:43] gotten a lot more complicated. I think a lot of these design choices come from, are baked into [53:49] to the harness. [53:51] Cool, okay, so yeah. [53:52] Sweet Agent makes the performance a lot better.
- **页前语境**：（无）
- **页后语境**：（无）

**出现 2 · 53:54–54:20**（置信距离 1）

- **本页讲解**：[53:52] Sweet Agent makes the performance a lot better. [53:55] The same model improves from just like solving [53:59] like 1.31% of problems. [54:02] This is like out of 2,294 problems to like 12.47%. [54:09] And this is like a pretty exciting time. [54:11] This is like early 2024. [54:14] And then Devin came out like right before this. [54:16] And this is when coding agents [54:18] like really, really took off, right? [54:19] So I think obviously like the actual case studies themselves
- **页前语境**：（无）
- **页后语境**：（无）

**出现 3 · 54:20–54:38**（文本对齐）

- **本页讲解**：[54:19] So I think obviously like the actual case studies themselves [54:24] used to be way simpler, but just going forwards [54:27] when you guys do like, you know, your own harnesses [54:29] or if you wanna put out some sort of coding agent competitor, [54:33] I think it's at the end of the day, [54:35] a lot of these harness design decisions
- **页前语境**：（无）
- **页后语境**：[54:38] that really sort of like make or break [54:41] how good your harness is, right?

### P62 — Agents · You can ablate the eﬀects of diﬀerence harness

页面图：`slides/p062.png`（本地）｜飞书图文版 P062

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agents You can ablate the eﬀects of diﬀerence harness design choices.

**出现 1 · 54:42–55:16**（置信距离 1）

- **本页讲解**：[54:41] how good your harness is, right? [54:42] And so here we do a bunch of oblations that show like, [54:45] oh, like if you vary the tooling [54:48] or if you vary certain different parameters in the tool, [54:50] and then like, oh, with the edit tool, [54:53] the performance is a lot better [54:55] on some subset of the full task. [54:58] With the file viewer, like, oh, you know, [54:59] if you like show different amounts of the file, [55:03] then, you know, performance will increase or decrease. [55:07] So like, yeah, like for example, for file viewer, [55:09] I think this was interesting in that like, …（另有 3 句）
- **页前语境**：[54:38] that really sort of like make or break
- **页后语境**：（无）

**出现 2 · 56:32–56:42**（置信距离 1）

- **本页讲解**：[56:32] Yes. [56:33] Then when you have a score like, you know, no edits for simple and simple, like what is [56:37] the score that to verify if you're a poem experiment is good enough when the ablation
- **页前语境**：（无）
- **页后语境**：（无）

### P63 — Agents · Analyzing agent trajectories surfaces interest

页面图：`slides/p063.png`（本地）｜飞书图文版 P063

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agents Analyzing agent trajectories surfaces interesting ﬁndings about model behavior.

**出现 1 · 55:16–56:32**（文本对齐）

- **本页讲解**：[55:16] Like you can't show like too little of the file context [55:19] when you have like a cat command [55:21] or like a file viewer command, [55:23] but let's just say you have like a thousand line file [55:25] and the model just like cats the whole file, [55:28] it's gonna overwhelm itself. [55:29] So I think something interesting, [55:30] if you kind of like control O [55:32] and look at your codex traces, [55:34] you'll even see a lot of these decisions [55:36] like within the model commands themselves. [55:38] Like sure, it doesn't use these kind of …（另有 17 句）
- **页前语境**：（无）
- **页后语境**：（无）

**出现 2 · 56:42–58:10**（文本对齐）

- **本页讲解**：[56:37] the score that to verify if you're a poem experiment is good enough when the ablation [56:45] tests need to be not intermediate to your poem experiment. Yeah for sure for sure yeah I guess [56:51] this question is generally just about like how do you execute the main results and the ablations [56:55] properly no it's a very good question um so yeah if you guys do papers in the future definitely [57:01] do your main results first like that's the main paper for agent stuff I would say you want to [57:06] to run it three to five times to have confidence bounds. [57:09] It doesn't have to be super small, [57:11] but people want to know, if I rerun your thing, [57:14] how much is it going to vary? [57:17] And then with this particular ablation, [57:19] we did a smaller subset of the eval set. [57:23] So in this case, it's literally just …（另有 15 句）
- **页前语境**：（无）
- **页后语境**：（无）

**出现 3 · 58:10–59:06**（置信距离 2）

- **本页讲解**：[58:10] And then of course, like, you know, [58:11] the beginnings of like agent analysis and harness analysis. [58:15] I think like, I mean, you guys are about to do [58:17] your like homework two quizzes this week [58:21] and like for your final projects [58:22] if you're doing benchmarks and stuff like that. [58:25] I think like trajectory analysis is quite cool [58:29] and especially these days with like people caring [58:32] not just about capabilities, but also safety. [58:36] Something that is quite interesting to think about [58:39] is how do you do trajectory monitoring at scale. [58:43] Here, this is pretty tractable. …（另有 8 句）
- **页前语境**：（无）
- **页后语境**：（无）

**出现 4 · 59:06–59:22**（文本对齐）

- **本页讲解**：[59:04] but this page is just meant to communicate that. [59:08] A good way to validate that your task is interesting [59:11] is to really go deep and analyze the trajectory. [59:14] And if you have more tasks and more rollouts, all the better. [59:16] You can take a look at all of them [59:19] and see what the aggregated trends are. [59:21] And so something nice about this paper was,
- **页前语境**：（无）
- **页后语境**：（无）

**出现 5 · 59:22–60:04**（置信距离 2）

- **本页讲解**：[59:21] And so something nice about this paper was, [59:23] okay, the model's not just doing random stuff all the time. [59:26] You can see early on, typically, in the very first turn, [59:32] it's doing one of two things. [59:34] Either it's running a search query of, [59:37] okay, given the GitHub issue, [59:38] I'm gonna try to find exactly what the problem is, [59:41] or it's gonna do a create. [59:43] Create is just a shorthand that we did for touch, [59:46] which is to create a file. [59:48] The reason that it did that is that [59:49] some of the GitHub issues include reproduction code. …（另有 4 句）
- **页前语境**：（无）
- **页后语境**：（无）

**出现 6 · 60:04–60:20**（文本对齐）

- **本页讲解**：[60:04] So the great thing about trajectories [60:06] and doing this kind of analysis, [60:07] I strongly encourage it, is to show [60:09] that your model is not just doing random things [60:12] and shooting in the dark. [60:13] There's actually something structured, [60:15] something meaningful going on. [60:18] OK, all right. [60:19] And then after that, if you look at, at least I
- **页前语境**：（无）
- **页后语境**：（无）

### P64 — Agents · [2024 - now] An explosion of scaﬀold innovatio

页面图：`slides/p064.png`（本地）｜飞书图文版 P064

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agents [2024 - now] An explosion of scaﬀold innovations soon followed. Scaﬀolds showed  better performance, more cost eﬃcient, more advanced tools. LLMStats

**出现 1 · 60:20–60:42**（置信距离 7）

- **本页讲解**：[60:19] And then after that, if you look at, at least I [60:24] I think Sweetbench Verified, especially between 2023 and 2026 [60:30] when it was used, does a pretty good job [60:33] at tracking both the models and the harness innovations [60:37] that came at this time. [60:38] So basically, this is a little bit of a speed run
- **页前语境**：（无）
- **页后语境**：（无）

**出现 2 · 60:42–60:57**（文本对齐）

- **本页讲解**：[60:38] So basically, this is a little bit of a speed run [60:42] through the next couple. [60:44] But you have both these kind of like sweet agent-style things, [60:48] which if you remember, this is kind of, [60:51] sweet agent is a setting where it's very much [60:53] left to the model's devices. [60:54] The model is not told to like first reproduce, [60:57] then do this, then do this.
- **页前语境**：（无）
- **页后语境**：（无）

### P65 — In 2024 - early 2025, researchers continue to pursue both

页面图：`slides/p065.png`（本地）｜飞书图文版 P065

> 讲义文字（节选）：CS329Z: Engineering AI Agents In 2024 - early 2025, researchers continue to pursue both  agent-based and workﬂow-based systems. By mid 2025, essentially all AI coding systems are agent based.

**出现 1 · 60:57–61:10**（文本对齐）

- **本页讲解**：[60:57] then do this, then do this. [60:58] There's no prescribed workflows, [60:59] just like here's the terminal, figure it out yourself. [61:02] If you wanna reproduce the bug first, [61:04] you can reproduce the bug. [61:05] If you wanna search for, run a search query first, [61:07] you can, there's no restriction there, right?
- **页前语境**：（无）
- **页后语境**：（无）

**出现 2 · 61:10–61:38**（置信距离 8）

- **本页讲解**：[61:07] you can, there's no restriction there, right? [61:10] The opposite of this is like a workflow based system. [61:13] Like, oh, you know, like you are having the model [61:16] solve this task, but you're telling it, okay, [61:18] like phase one, you should be figuring out [61:21] what files are problematic. [61:22] phase two, whatever, whatever. [61:25] There is a little bit of a debate [61:27] at the time of which one to proceed towards. [61:29] I think as the models get better, [61:32] the agent-based systems have become much more popular [61:34] than the workflow-based systems, but they're still …（另有 2 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P66 — Agents · AutoCodeRover (Zhang et al. 2024), remains a m

页面图：`slides/p066.png`（本地）｜飞书图文版 P066

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agents AutoCodeRover (Zhang et al. 2024), remains a more RAG oriented approach, but  heavily constrains the search

**出现 1 · 61:38–62:50**（置信距离 2）

- **本页讲解**：[61:38] So Autocode Rover was basically the one [61:41] that came right after Sweet Agent, [61:43] and this was more a workflow-based system. [61:46] So as you can see, their approach [61:49] was, OK, the models aren't super capable to decide [61:52] from themselves what the overarching plan is, [61:55] but they can do kind of like more specific things [61:57] if I sort of give it the right information, right? [61:59] So there's this kind of whole graph of like, [62:02] oh, we're gonna like do context retrieval [62:05] and that this is basically taking kind of [62:07] this we bench baseline, the rag baseline, …（另有 15 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P67 — Agents · OpenHands (Wang et al. 2024) is SWE-agent-esqu

页面图：`slides/p067.png`（本地）｜飞书图文版 P067

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agents OpenHands (Wang et al. 2024) is SWE-agent-esque, with a thorough study of a  broader toolkit + more expansive evaluation. Coding agents = general agents?

**出现 1 · 62:50–63:02**（文本对齐）

- **本页讲解**：[62:48] So they applied some interventions there. [62:51] Of course, with Sweet Agent, you know, [62:53] you no longer, the model's not generating a patch, [62:55] like we just do Git diff for it, [62:57] or you just take the whole code base. [62:59] Cool, okay, so that's like one workflow-oriented approach.
- **页前语境**：（无）
- **页后语境**：（无）

**出现 2 · 63:02–63:36**（置信距离 2）

- **本页讲解**：[62:59] Cool, okay, so that's like one workflow-oriented approach. [63:03] OpenHands soon came out after, [63:05] and it was very, very Sweet Agent-esque. [63:07] I think a lot of the stuff that OpenHands did very well [63:11] was to show that there's a whole infrastructure ecosystem [63:14] that you can build out. [63:16] Sweet Agent is kind of like, [63:17] all right, we're just keeping it simple. [63:19] Here's a harness, you know, [63:20] this is just the React loop operationalized in the terminal. [63:24] OpenHands did a lot of plumbing to say like, [63:27] oh, actually you can like plug in this kind of tool …（另有 3 句）
- **页前语境**：（无）
- **页后语境**：（无）

**出现 3 · 63:36–64:14**（文本对齐）

- **本页讲解**：[63:35] And then this is like a symbiosis between like [63:39] the harnesses being given like different tools [63:42] or like, oh, you find out if you give this kind of tool [63:44] the model actually can do this kind of thing. [63:46] Like, oh, the model can actually inspect images [63:48] if you give it like an image viewer tool. [63:50] And then a lot of these capabilities went very hand in hand [63:54] with then motivating benchmarks that go beyond the scope [63:57] of like original sweet bench, right? [63:58] So like, sweet bench multimodal was like, [64:01] the GitHub issue actually is just an image or like a video. [64:05] Assuming the model has the right tooling …（另有 3 句）
- **页前语境**：（无）
- **页后语境**：（无）

**出现 4 · 64:14–64:42**（置信距离 3）

- **本页讲解**：[64:12] And so, OpenHands did a good job [64:14] of like building out sort of the harness, [64:17] like really showing like what you can do at this layer. [64:21] And then also by virtue of that, [64:23] starting to show that like coding agents [64:25] are actually just generalist agents, right? [64:28] They're not just for Sweetbench. [64:30] You can accomplish, you can kind of bootstrap [64:33] a lot of different kinds of benchmarks [64:36] into the terminal setting. [64:37] And you can accomplish those tasks [64:39] with this sort of like coding agent framework. …（另有 1 句）
- **页前语境**：（无）
- **页后语境**：（无）

**出现 5 · 64:42–64:56**（文本对齐）

- **本页讲解**：[64:42] So this is, this sort of hinted at this idea that like, [64:45] yeah, you're not, it's not just like [64:48] solving leak code problems or get up issues. [64:50] The implications here are a lot more vast. [64:52] And I think that that idea has very much played out [64:55] over the last two years.
- **页前语境**：（无）
- **页后语境**：（无）

### P68 — Agents · Agentless (Xia et al. 2024): Where SWE-agent l

页面图：`slides/p068.png`（本地）｜飞书图文版 P068

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agents Agentless (Xia et al. 2024): Where SWE-agent lets the model decide every step,  Agentless removes the decisions entirely (localize → repair → validate) and stays  competitive at a fraction of the cost.

**出现 1 · 64:56–65:40**（置信距离 5）

- **本页讲解**：[64:55] over the last two years. [64:58] And then Agentless is another pretty neat one. [65:00] I think like, if you had to rewind [65:03] about like a workflow based approach, [65:04] like I would choose Agentless. [65:06] I think they do a lot of cool stuff. [65:08] This is from like a group at UIUC, [65:10] led by Professor Lingming Zhang, [65:13] and they've done a lot of PL work in the past. [65:16] So with this paper beyond the workflow stuff, [65:19] it's very interesting to see how they kind of incorporated [65:24] more traditional PL and suite techniques. …（另有 5 句）
- **页前语境**：（无）
- **页后语境**：（无）

**出现 2 · 65:40–66:18**（文本对齐）

- **本页讲解**：[65:40] Or like, for example, what if you ran a language server [65:43] and you were able to build like a whole graph [65:45] of your code base and kind of understand the relationships [65:48] between all the classes and the functions [65:50] and which things call which things [65:52] and calling and caller relationships. [65:54] Does that graph as context allow the model [65:57] to solve the problem more easily? [65:59] The answer is yes. [66:00] Agentless gets really good performance. [66:02] For a long time, when OpenAI was doing their reasoning [66:05] models, they wouldn't use kind of like SWE Agent …（另有 3 句）
- **页前语境**：（无）
- **页后语境**：（无）

**出现 3 · 81:16–81:48**（文本对齐）

- **本页讲解**：[81:16] So I think we're still in this regime [81:19] of people having to prompt the model, [81:21] like, hey, do this, do this, do this. [81:23] And it's almost like, you're nudging a thing forward. [81:27] It's like a workhorse, but you have [81:28] to like, keep track of the workhorse [81:31] and make sure it keeps moving forward, right? [81:33] I think an interesting question is, [81:34] can you build meaningfully motivated proactive evaluations [81:39] where the model as part of the problem formulation [81:42] also has to decide on what to fix in the first place? [81:47] And then, cool, okay, so yeah,
- **页前语境**：（无）
- **页后语境**：（无）

### P69 — Agents · SWE-search (Antoniades et al. 2024): Where SWE

页面图：`slides/p069.png`（本地）｜飞书图文版 P069

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agents SWE-search (Antoniades et al. 2024): Where SWE-agent commits to a single  trajectory, SWE-Search explores many with tree search and backtracks from dead  ends, spending more compute at test time for better results.

**出现 1 · 66:18–66:34**（文本对齐）

- **本页讲解**：[66:14] that kind of constrained the problem-solving space [66:18] to kind of be a little bit more defined. [66:20] Again, in general, I think it's a little bit faded away [66:23] in favor of like sort of more hands-off harnesses [66:26] like SWE Agent, but I think there's a lot [66:29] are really, really cool ideas that they inject in that paper. [66:32] And then beyond this, then, like, sweet search.
- **页前语境**：（无）
- **页后语境**：（无）

**出现 2 · 66:34–67:04**（置信距离 4）

- **本页讲解**：[66:32] And then beyond this, then, like, sweet search. [66:36] And then if you look at a paper from Azalea and some [66:41] of the folks at Stanford, like Jordan Jaravsky and Bradley [66:44] Brown, they talk about, like, code monkeys. [66:46] And this is this idea of, like, OK, well, you know, [66:50] Pass it K shows us that if we do 100 rollouts, [66:53] then the model will solve one of them. [66:55] Well, why don't we just, like, do this at inference time, [66:58] where the model literally just does 100 rollouts [67:01] at inference time, and then picks between them. [67:03] So it's like, OK, the model solved it at least once.
- **页前语境**：（无）
- **页后语境**：（无）

**出现 3 · 67:04–67:22**（文本对齐）

- **本页讲解**：[67:03] So it's like, OK, the model solved it at least once. [67:07] Let's just see if we can add a step or a phase [67:11] to our agent harness, where it generates all 100 rollouts, [67:14] and then it picks the correct solution between the two [67:17] to improve performance. [67:20] Does that make sense today, Luz? [67:21] OK, cool.
- **页前语境**：（无）
- **页后语境**：（无）

**出现 4 · 67:22–67:44**（置信距离 4）

- **本页讲解**：[67:21] OK, cool. [67:23] And so sweet search and code monkeys, [67:25] if you read those papers, it's more like this. [67:28] And then these papers, I think, really sort of show [67:30] that like, oh, you can get sort of like, [67:33] the more test time compute and the more tokens [67:35] you throw out the problem, the better the performance gets. [67:38] That leans very well into sort of like, [67:40] hey, why don't we like try to do post training [67:42] on these kinds of things. [67:44] Cool, okay, and then last but not least,
- **页前语境**：（无）
- **页后语境**：（无）

**出现 5 · 67:44–68:32**（文本对齐）

- **本页讲解**：[67:44] Cool, okay, and then last but not least, [67:46] to sort of end this section with like two more slides [67:49] before we do a final run of like evals today, [67:54] is that there is a little bit of like return to simplicity [67:56] in the past one or two years. [67:59] So I think this happened because like, [68:02] you have a lot of these complicated harnesses [68:04] and they expose different tools. [68:06] And a lot of the concern at the time was that like, [68:08] oh, you know, like if you have this harness [68:11] with this set of tools and this set of prompts [68:13] and like this type of customization, …（另有 4 句）
- **页前语境**：（无）
- **页后语境**：（无）

**出现 6 · 76:15–76:22**（文本对齐）

- **本页讲解**：[76:07] I think even terminal bench nowadays like it's more you know more about like co-designing tasks [76:15] with AI rather than just sort of like humans writing them from the ground up so that's [76:20] That's worth thinking about. [76:22] I think something also very cool.
- **页前语境**：（无）
- **页后语境**：（无）

**出现 7 · 77:04–78:36**（文本对齐）

- **本页讲解**：[76:57] observation of four which I think is potentially a good thesis to to chew on is that like don't [77:05] think about evals as still in the regime of like oh my code is broken can the model make it not [77:10] break and write sort of resolve unit tests I think it's much more interesting to think hey is [77:15] is there a route from like code to like an artifact? [77:19] Like for example, could you code a movie, right? [77:21] Like I think you could, like you could use Blender and 3JS [77:25] and you could have a model write a movie from scratch. [77:28] You could have a model paint from scratch. [77:30] You could have a model create like a Mac app from scratch, [77:34] right, and so there's a lot of any artifact [77:36] that exists digitally. [77:38] As long as you can hook it up to code at some point, …（另有 18 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P70 — Agents · mini-SWE-agent (Lieret et al. 2025): Where SWE

页面图：`slides/p070.png`（本地）｜飞书图文版 P070

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agents mini-SWE-agent (Lieret et al. 2025): Where SWE-agent argued that LMs need a  custom interface, mini-SWE-agent shows that once models are strong enough,  about 100 lines of bash-only scaﬀold is enough. Back to InterCode!

**出现 1 · 68:32–71:42**（文本对齐）

- **本页讲解**：[68:27] Underneath the hood, I think what happened is that like within a lot of these frontier [68:32] labs, they decided, oh, you know, like, hey, at the end of the day, we probably just need [68:37] a model that's like robust and works well with anybody's harnesses, right? [68:41] Like if you, I mean, if you look at the business model today, a lot of these things are like [68:44] bring your own harness. [68:46] Our model can do well whether you connect it to open code, or pie, or a cloud code, [68:52] or Gemini, CLI, or Quen CLI. [68:55] It doesn't matter. [68:56] The model can do very, very well. [68:58] The trend that happened was then you see these models, and they're doing rollouts on sweep [69:03] edge problems, and they're throwing it into a post-training loop where it's like solving [69:08] the problem. …（另有 53 句）
- **页前语境**：（无）
- **页后语境**：（无）

**出现 2 · 71:42–72:12**（置信距离 4）

- **本页讲解**：[71:41] So mini-suageant, which is a direct descendant [71:47] of suageant represents this. [71:49] Suageant at some point was like hundreds of thousands [71:51] of lines of code. [71:52] Mini-suageant says, okay, like we're not doing this anymore. [71:56] Let's just do a harness that's super simple, [71:58] super customizable, but really the selling point [72:02] is that it's literally just a hundred lines, right? [72:05] And so if you look, mini-suageant is used [72:07] by like a lot of benchmarks these days. [72:09] But yeah, this just kind of communicates harnesses [72:12] maybe don't need to be that complicated anymore.
- **页前语境**：（无）
- **页后语境**：（无）

### P71 — Agents · live-SWE-agent (Xia et al. 2025), built on top

页面图：`slides/p071.png`（本地）｜飞书图文版 P071

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agents live-SWE-agent (Xia et al. 2025), built on top of mini-SWE-agent, shows that models  can even start synthesizing their own tools on the ﬂy.

**出现 1 · 72:12–72:54**（置信距离 1）

- **本页讲解**：[72:12] maybe don't need to be that complicated anymore. [72:14] And to that point, a live suite agent [72:17] which builds on mini-suite agent [72:20] basically uses mini-suite agent [72:22] and runs a model on suite bench [72:24] with this additional line in the prompt saying that like, [72:28] hey, if you find that while you're solving the problem [72:32] you would benefit from any sort of tools. [72:35] Tools meaning like, hey, you're repeating [72:37] like a lot of actions, why don't you just write a script [72:39] that does like five turns worth of work in one turn [72:43] and you should create it. …（另有 4 句）
- **页前语境**：（无）
- **页后语境**：[72:56] get away with having a pretty simplistic harness, [72:59] maybe you don't really need sort of like human inductive bias

**出现 2 · 73:58–74:32**（文本对齐）

- **本页讲解**：[73:58] So with the last five minutes, [74:00] I'll do like a pretty quick round robin of like this is more sort of using examples [74:05] but just to end on the note of like you might be thinking to yourself like okay [74:09] well this seems pretty cool is there even any space to do a coding evaluation at this point [74:15] or an evaluation for coding agents and the answer I would say is like yes I do think like the [74:22] problems are much more difficult to come up with now just because like they're superhuman [74:26] in many ways, but there's plenty of empirical evidence to show that people are thinking [74:31] about these things and putting out good works.
- **页前语境**：[73:54] Okay. [73:56] And then the agent systems are super impressive.
- **页后语境**：（无）

**出现 3 · 75:56–76:15**（文本对齐）

- **本页讲解**：[75:50] tasks terminal bench of course takes like a very hand curated approach and so like in the past year [75:57] and a half that it's been around I think it actually has been quite viable it's maybe a [76:02] little bit debatable to what degree handwriting problems is still sort of the future but you know [76:07] I think even terminal bench nowadays like it's more you know more about like co-designing tasks
- **页前语境**：（无）
- **页后语境**：（无）

### P72 — Agents · [2024 - now] SWE-bench gains correlated with i

页面图：`slides/p072.png`（本地）｜飞书图文版 P072

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agents [2024 - now] SWE-bench gains correlated with improved model capabilities.  Companies emerged focusing on building strong scaﬀolds for agent capabilities

**出现 1 · 72:59–73:14**（文本对齐）

- **本页讲解**：[72:59] maybe you don't really need sort of like human inductive bias [73:03] in terms of like building out your tools [73:05] building out your harnesses, you can just let the model do it in a way that the model can take care [73:12] of it. And then, of course, LiveSuage, we won't mention it here, but this also led nicely to
- **页前语境**：[72:53] So this is kind of suggesting that not only do you [72:56] get away with having a pretty simplistic harness,
- **页后语境**：（无）

**出现 2 · 73:14–73:54**（置信距离 8）

- **本页讲解**：[73:12] of it. And then, of course, LiveSuage, we won't mention it here, but this also led nicely to [73:19] the meta-harness stuff and the recursive improvement stuff at the harness level. [73:24] Cool. And then the outcome of all of this was that a bunch of companies released, [73:31] a lot of coding agent companies came out of the woodworks. [73:34] Sweetbench went from like 2% to like 90%, [73:38] 98% as of the Opus 5.5 model card [73:43] and like, you know, the basic kind of like GitHub issue [73:48] as a task setting is like borderline solved at this point. [73:52] Yeah, cool. [73:54] Okay.
- **页前语境**：（无）
- **页后语境**：[73:56] And then the agent systems are super impressive.

### P73 — Agents · Where we started (2024)

页面图：`slides/p073.png`（本地）｜飞书图文版 P073

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agents Where we started (2024) ● Agent systems were still fairly workﬂow-oriented (RAG) Where we got to (2025) ● Agentic systems are heavily ReAct oriented - the LM is in the driver seat ● As models become more capable, they need less babysitting (prompts, tools) A co-e

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Agents Where we started (2024) ● Agent systems were still fairly workﬂow-oriented (RAG) Where we got to (2025) ● Agentic systems are heavily ReAct ori

### P74 — LMs that Code: Evaluation Pt. 2

页面图：`slides/p074.png`（本地）｜飞书图文版 P074

> 讲义文字（节选）：CS329Z: Engineering AI Agents LMs that Code: Evaluation Pt. 2

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents LMs that Code: Evaluation Pt. 2

### P75 — Evaluation Pt. 2 · Evaluations and model capabilities have become

页面图：`slides/p075.png`（本地）｜飞书图文版 P075

> 讲义文字（节选）：CS329Z: Engineering AI Agents Evaluation Pt. 2 Evaluations and model capabilities have become symbiotic: 1. Evaluations identify realistic, diﬃcult tasks that existing models struggle with. 2. Create tasks with environments resembling these evaluations at scale. 3. Post-train LMs on these tasks. 4. 

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Evaluation Pt. 2 Evaluations and model capabilities have become symbiotic: 1. Evaluations identify realistic, diﬃcult tasks that existing models strug

### P76 — Evaluation Pt. 2

页面图：`slides/p076.png`（本地）｜飞书图文版 P076

> 讲义文字（节选）：CS329Z: Engineering AI Agents Evaluation Pt. 2

**出现 1 · 74:32–75:10**（置信距离 4）

- **本页讲解**：[74:31] about these things and putting out good works. [74:35] This diagram I kind of like because it just shows you the timeline of different evals [74:41] and when they were reported on model cards. [74:44] The point of this is to show that building a good eval is important. [74:48] If you're really trying to break into working on AI and being very, very close to the frontier [74:55] on these things and like building an eval is a really, really good place to start. [75:00] And so as you can see, like even now, I mean, this doesn't even include terminal bench for [75:04] doesn't include deep suite doesn't include like all these things that got reported this [75:09] year and still get reported, right?
- **页前语境**：（无）
- **页后语境**：（无）

### P77 — Evaluation Pt. 2 · SWE-bench follow ups expanded language, reposi

页面图：`slides/p077.png`（本地）｜飞书图文版 P077

> 讲义文字（节选）：CS329Z: Engineering AI Agents Evaluation Pt. 2 SWE-bench follow ups expanded language, repository, functionality coverage.

**出现 1 · 75:10–75:30**（置信距离 3）

- **本页讲解**：[75:09] year and still get reported, right? [75:11] So sweet bench led to like a whole lineage of things, different languages, different multi [75:17] like multimodal, people looked at, you know, sweet bench science, you know, a live version [75:22] contamination-free version of Sweetbench where you like only take the problems from the last [75:27] months that definitely aren't in the model's pre-trained data. And then terminal bench is
- **页前语境**：（无）
- **页后语境**：（无）

### P78 — Evaluation Pt. 2 · Can we go beyond just editing GitHub repositor

页面图：`slides/p078.png`（本地）｜飞书图文版 P078

> 讲义文字（节选）：CS329Z: Engineering AI Agents Evaluation Pt. 2 Can we go beyond just editing GitHub repositories? Terminal-bench introduces  task potpourri style evaluations: sets of 70-100 hand-curated + reviewed tasks.

**出现 1 · 75:30–75:56**（置信距离 3）

- **本页讲解**：[75:27] months that definitely aren't in the model's pre-trained data. And then terminal bench is [75:33] obviously excellent as a benchmark. I think terminal bench did a really excellent job of [75:39] versioning like introducing this concept of like benchmarks are living and you know need to kind [75:44] of like plug up the holes of like different reward hacks or different problems with these [75:50] tasks terminal bench of course takes like a very hand curated approach and so like in the past year
- **页前语境**：（无）
- **页后语境**：（无）

**出现 2 · 76:22–77:04**（置信距离 4）

- **本页讲解**：[76:22] I think something also very cool. [76:23] I would encourage you to look at 1, and then 2.1, and 4.0, [76:28] and look at the lineage of the problems, [76:30] because the problems are very different. [76:32] One started off as, if you look at the original paper and one, [76:36] they have a nice table. [76:37] It's like 60% of the problems are [76:41] software engineering problems. [76:42] So there's a big sweet bench subset in there. [76:45] If you look at 2 and then 4, what happens [76:48] that like these problems are becoming less about just like software for the sake of better software [76:52] and more about like can models sort of wrangle like really big artifacts right so I think an …（另有 1 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P79 — Evaluation Pt. 2 · MLE-bench, PaperBench, and PostTrainBench repr

页面图：`slides/p079.png`（本地）｜飞书图文版 P079

> 讲义文字（节选）：CS329Z: Engineering AI Agents Evaluation Pt. 2 MLE-bench, PaperBench, and PostTrainBench represent another direction of  benchmarks that have examined models’ ability to train models. [Chan et al. 2024]; [Starace et al. 2025]; [Rank et al. 2026]

**出现 1 · 78:36–79:10**（置信距离 2）

- **本页讲解**：[78:36] Cool. [78:37] Okay. [78:38] Kind of to close things up, you have sort of MLE bench, paper bench, post train bench. [78:42] I think in some ways RSI is just sort of like getting models to do like AI research tasks, [78:49] so if the word kind of sounds very scary and floofy, it's really just if models can models [78:54] do a pre-training run properly, can they do algorithm or data edits that lead to lower [78:59] loss or for post-training can it improve you know QWEN on like math 500 or something like [79:05] that. So this is another regime if you want to think about that and you have access to some [79:09] GPUs, you know. I personally really like the coding from scratch regime. There's this whole
- **页前语境**：（无）
- **页后语境**：（无）

### P80 — Evaluation Pt. 2 · Commit0, NL2Repo, and ProgramBench test writin

页面图：`slides/p080.png`（本地）｜飞书图文版 P080

> 讲义文字（节选）：CS329Z: Engineering AI Agents Evaluation Pt. 2 Commit0, NL2Repo, and ProgramBench test writing a codebase from scratch. [Zhao et al., 2024] ^ [Yang et  al., 2026] ⇐ [Ding et  al., 2025]

**出现 1 · 79:10–80:06**（置信距离 1）

- **本页讲解**：[79:09] GPUs, you know. I personally really like the coding from scratch regime. There's this whole [79:16] lineage of projects now like commit zero in 2024, NL to repo in 2025, program bench in 2026, [79:23] where the idea is at increasing levels of difficulty, can a model write a code base [79:28] from scratch? Like the original motivation is, can we benchmark vibe coding? I think now it's got, [79:35] it's sort of got into the point where it's like hey program bench kind of insinuates that [79:41] models can maybe just create like big artifacts it's not just sort of like oh can it reimplement [79:46] like i don't know uh like simpy or something anymore it's like you know can it sort of like [79:52] code this thing that as long as it's representable and code kind of like the [79:56] more far-fetched ideas like you know videos or movies or or scripts or something like that [80:01] And you know, but yeah. [80:04] So coding from scratch, cybersecurity,
- **页前语境**：（无）
- **页后语境**：（无）

### P81 — Evaluation Pt. 2 · CyBench, CyberGym focuses on cybersecurity tas

页面图：`slides/p081.png`（本地）｜飞书图文版 P081

> 讲义文字（节选）：CS329Z: Engineering AI Agents Evaluation Pt. 2 CyBench, CyberGym focuses on cybersecurity tasks, such as capture-the-ﬂag. [Zhang et al., 2025] [Wang et al., 2025]

**出现 1 · 80:06–80:50**（置信距离 4）

- **本页讲解**：[80:04] So coding from scratch, cybersecurity, [80:07] I think ties in very well with safety [80:10] if you wanna play with cybersecurity. [80:12] I think the thing I like about cybersecurity [80:15] is that there is this competitive component to it. [80:19] So as opposed to these kind of unit test metrics, [80:22] you could have a cybersecurity eval [80:24] where it's more about kind of like models, red teaming, [80:26] like someone's maintaining a website, [80:28] the aggressor is like trying to DDoS the website [80:31] or something like that, and you have the models [80:32] kind of go at it, right? …（另有 6 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P82 — Evaluation Pt. 2 · SWE-sweep, SWEeper-bench puts the burden of ﬁn

页面图：`slides/p082.png`（本地）｜飞书图文版 P082

> 讲义文字（节选）：CS329Z: Engineering AI Agents Evaluation Pt. 2 SWE-sweep, SWEeper-bench puts the burden of ﬁnding bugs to ﬁx on the model.

**出现 1 · 80:50–81:16**（置信距离 1）

- **本页讲解**：[80:48] And then last but not least, I think one thing [80:52] that my colleague did, this is still Killian's paper, [80:55] which is sweep, sweep, is this idea of proactivity, [80:58] which I think is like, so for sweep, sweep, [81:00] It's basically sweet bench, but the problems [81:03] have been vetted such that you could meaningfully [81:07] expect a model to be able to identify the problem [81:10] without being given the problem statement. [81:12] So the model has to go and look for the problems [81:15] in the code base, right? [81:16] So I think we're still in this regime
- **页前语境**：（无）
- **页后语境**：（无）

### P83 — Summary

页面图：`slides/p083.png`（本地）｜飞书图文版 P083

> 讲义文字（节选）：CS329Z: Engineering AI Agents Summary

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Summary

### P84 — Summary

页面图：`slides/p084.png`（本地）｜飞书图文版 P084

> 讲义文字（节选）：CS329Z: Engineering AI Agents Summary ● Early automatic programming systems were symbolic. ● Early neural approaches were inspired heavily by mid 2010s LM research. ● HumanEval introduced execution as a core evaluation principle. ● Intercode, SWE-bench series, SWE-agent introduced agentic coding. ● 

**出现 1 · 81:48–82:22**（置信距离 5）

- **本页讲解**：[81:47] And then, cool, okay, so yeah, [81:50] just to kind of summarize today's lecture, [81:53] yeah, a lot has happened in the past like 70 years, [81:57] like with a huge inflection point within the past four to [82:01] five years. And so like at this point, now hopefully you have a [82:06] good understanding of where we've come from and sort of [82:08] what the latest things are. I think, you know, there's a lot [82:12] of sort of general concern about like, what is there left for us [82:15] to do, but I'll end on like a more optimistic note. I think [82:18] in terms of like evals and agents and building models, [82:21] there's still things to do in the near term. Cool. Thanks,
- **页前语境**：（无）
- **页后语境**：[82:25] everybody.

## 无投影时段（讲者镜头 / 白板）

（无）
