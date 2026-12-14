# L10 客座讲座：Terminal-Bench · 全页底稿（64 页逐页讲稿）

> Guest Lecture: Terminal-Bench
> 课程：《Agent 工程进阶——Stanford CS329Z 中文改编》｜L10 · 全页底稿 · 逐页讲稿
> 这是**全页底稿**，不是精讲章：每页一张讲义图、讲义原文，以及该页每次出现时的讲稿。
> 页前/页后只取相邻页面之间的空档，分别截断到 20s / 20s；ASR 原样保留，术语与数字需人工复核。
> 后续批注直接写在每页的“本页讲解”之后，不删原始对齐记录。

## 统计

<details>
<summary>展开统计指标</summary>

| 指标 | 值 |
| --- | --- |
| 讲义页数 | 64 |
| 命中页 / 未命中页 | 30 / 34 |
| 页面出现次数 | 63 |
| 剔除的低质量命中 | 1 |
| 无投影时段 | 36 段 / 31.1 分钟 |

</details>

## 页面索引

<details>
<summary>展开页标题索引表</summary>

| 页 | 标题 | 命中 | 首次出现 |
| --- | --- | --- | --- |
| P01 | EVALUATING AGENTS | 1 | 00:05 |
| P02 | The rise of software engineering | 1 | 01:21 |
| P03 | 1940s: write numeric instructions directly for | 1 | 01:41 |
| P04 | 48 83 C0 05 | 0 | — |
| P05 | Early 1950s: write assembly | 1 | 02:02 |
| P06 | add rax, 5 | 0 | — |
| P07 | Many programmers of the freewheeling | 1 | 02:24 |
| P08 | Late 1950s: write high level code | 2 | 02:44 |
| P09 | x += 5 | 0 | — |
| P10 | Computer programming is an exact science | 1 | 03:30 |
| P11 | Deductive technology creation | 6 | 03:07 |
| P12 | "FORTRAN should virtually eliminate coding | 2 | 04:14 |
| P13 | The rise of ML | 0 | — |
| P14 | （无文字） | 0 | — |
| P15 | Inductive technology creation | 0 | — |
| P16 | （无文字） | 0 | — |
| P17 | Software → ML → LLMs → Agents | 0 | — |
| P18 | My fondest dream is to someday build a | 1 | 10:39 |
| P19 | All digital technology development is | 1 | 11:20 |
| P20 | 1. Models (learned from data) | 2 | 11:42 |
| P21 | （无文字） | 0 | — |
| P22 | （无文字） | 0 | — |
| P23 | Rules vs. outputs as the source of truth | 1 | 13:08 |
| P24 | （无文字） | 0 | — |
| P25 | （无文字） | 0 | — |
| P26 | Specification → Evaluation | 1 | 15:23 |
| P27 | Specifier = Software Engineer | 1 | 15:45 |
| P28 | Evaluator = ? | 0 | — |
| P29 | What does training and test data look like for | 1 | 16:07 |
| P30 | Example: Terminal-Bench | 0 | — |
| P31 | insight | 1 | 17:32 |
| P32 | model cards | 1 | 18:45 |
| P33 | contributors | 0 | — |
| P34 | GitHub participants | 0 | — |
| P35 | 5k+ | 1 | 19:29 |
| P36 | 7M+ | 4 | 20:12 |
| P37 | First Terminal-Bench Commit (Jan ‘25) | 0 | — |
| P38 | INSTRUCTION.MD | 0 | — |
| P39 | ~ONE BENCHMARK | 1 | 24:32 |
| P40 | harbor | 1 | 24:52 |
| P41 | （图示页） | 0 | — |
| P42 | DEFINITIONS | 11 | 26:22 |
| P43 | AGENT AGNOSTIC | 9 | 28:13 |
| P44 | WRITING TASKS | 1 | 30:03 |
| P45 | INSTRUCTIONS | 0 | — |
| P46 | ORIGINAL | 0 | — |
| P47 | ENVIRONMENTS | 2 | 59:08 |
| P48 | ORIGINAL | 0 | — |
| P49 | VERIFIERS | 0 | — |
| P50 | （图示页） | 0 | — |
| P51 | REWARD HACKING | 0 | — |
| P52 | （无文字） | 0 | — |
| P53 | SOLUTION | 0 | — |
| P54 | （无文字） | 0 | — |
| P55 | （图示页） | 0 | — |
| P56 | EVAL INFRA | 0 | — |
| P57 | ROLLOUT INFRA | 0 | — |
| P58 | （图示页） | 0 | — |
| P59 | TASKS BREAK IN SUBTLE WAYS | 2 | 63:34 |
| P60 | CONTINUOUS BENCHMARKS | 1 | 67:07 |
| P61 | regrade | 2 | 70:22 |
| P62 | FULL RECEIPTS FOR EVERY ROW | 2 | 65:00 |
| P63 | （图示页） | 0 | — |
| P64 | EVALUATING AGENTS | 0 | — |

</details>

## 逐页对照

### P01 — EVALUATING AGENTS

页面图：`slides/p001.png`（本地）｜飞书图文版 P001

> 讲义文字（节选）：EVALUATING AGENTS  TERMINAL-BENCH AND HARBOR ALEX SHAW AND RYAN MARTEN OCTOBER 26 2026 CS 329Z

**出现 1 · 00:05–01:21**（文本对齐）

- **本页讲解**：[00:05] Our lecture today will be on terminal bench and we have Ryan Martin and Alex Shaw from the LOD Institute. [00:12] They created terminal bench together and it's a large effort and they led this effort. [00:18] So terminal bench, if you're unfamiliar, is one of the frontier evaluations for agents used today. [00:25] It evaluates agents in the terminal solving very, very long horizon hard tasks. [00:31] And they also created the Harbor framework for evaluating agents. [00:34] Um, so all of this will come together in your homework to, uh, where you'll be building [00:38] evals for agents, uh, building it on top of some of the stuff they've built in Harbor. [00:42] So I think we'll all learn a lot from them today. [00:44] I'm very excited to learn from them as well. [00:47] Okay. [00:47] So my name is Alex Shaw. [00:50] This is Ryan and, uh, we were invited to give a lecture today about terminal …（另有 6 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P02 — The rise of software engineering

页面图：`slides/p002.png`（本地）｜飞书图文版 P002

> 讲义文字（节选）：The rise of software engineering

**出现 1 · 01:21–01:41**（文本对齐）

- **本页讲解**：[01:21] uh, which is the rise of software engineering. [01:24] So in the 1940s, [01:27] this is kind of where like the first computers were created, [01:31] and you could store like instruction sets and memory, [01:33] which meant you could- you could reprogram [01:36] a computer without having to physically change anything about it. [01:39] So the way that you program the computer was you would
- **页前语境**：（无）
- **页后语境**：（无）

### P03 — 1940s: write numeric instructions directly for

页面图：`slides/p003.png`（本地）｜飞书图文版 P003

> 讲义文字（节选）：1940s: write numeric instructions directly for  the CPU

**出现 1 · 01:41–02:02**（文本对齐）

- **本页讲解**：[01:39] So the way that you program the computer was you would [01:41] write numeric instructions directly for the CPU. [01:45] So it looks something like this. [01:46] Here's some like hexadecimal characters. [01:48] So of course, you know what this program does just by looking at that. [01:53] Um, and then a few years later, [01:57] so maybe a decade later, uh, [01:59] people decided, hey, it's really complicated [02:02] to write programs like this.
- **页前语境**：（无）
- **页后语境**：（无）

### P04 — 48 83 C0 05

页面图：`slides/p004.png`（本地）｜飞书图文版 P004

> 讲义文字（节选）：48 83 C0 05

- 视频中**未稳定命中**该页，讲义文字（节选）：48 83 C0 05

### P05 — Early 1950s: write assembly

页面图：`slides/p005.png`（本地）｜飞书图文版 P005

> 讲义文字（节选）：Early 1950s: write assembly

**出现 1 · 02:02–02:24**（文本对齐）

- **本页讲解**：[02:02] to write programs like this. [02:03] How about we invent this thing called assembly language? [02:06] And now the program starts to look like this. [02:08] So still not the most readable, but I [02:11] think you start to get a somewhat better idea of what's [02:14] happening here. [02:16] And at the time, there were people who would look at this [02:18] and know exactly what it's doing. [02:21] There's a funny quote that I found while I was putting
- **页前语境**：（无）
- **页后语境**：（无）

### P06 — add rax, 5

页面图：`slides/p006.png`（本地）｜飞书图文版 P006

> 讲义文字（节选）：add rax, 5

- 视频中**未稳定命中**该页，讲义文字（节选）：add rax, 5

### P07 — Many programmers of the freewheeling

页面图：`slides/p007.png`（本地）｜飞书图文版 P007

> 讲义文字（节选）：Many programmers of the freewheeling  1950s began to regard themselves as  members of a priesthood guarding skills and  mysteries far too complex for ordinary  mortals. (John Backus)

**出现 1 · 02:24–02:44**（文本对齐）

- **本页讲解**：[02:24] these slides together from John Bacchus, who I think [02:27] is the person who created FORTRAN. [02:30] And it says many programmers of the freewheeling 1950s [02:33] began to regard themselves as members of a priesthood [02:36] guarding skills and mysteries [02:38] far too complex for ordinary mortals. [02:40] So vaguely reminiscent of some companies today, [02:44] I won't say who.
- **页前语境**：（无）
- **页后语境**：（无）

### P08 — Late 1950s: write high level code

页面图：`slides/p008.png`（本地）｜飞书图文版 P008

> 讲义文字（节选）：Late 1950s: write high level code

**出现 1 · 02:44–03:07**（文本对齐）

- **本页讲解**：[02:44] I won't say who. [02:47] And then in the late 1950s, [02:50] now people started to write high level code. [02:53] So this was mostly with the introduction of Fortran, [02:57] which was one of the first high level [02:58] programming languages. [03:01] you now have a program that looks like this. [03:03] So I think hopefully everybody in this room can understand this program. [03:07] Although in five years,
- **页前语境**：（无）
- **页后语境**：（无）

**出现 2 · 73:18–73:24**（置信距离 3）

- **本页讲解**：[73:17] Thank you.
- **页前语境**：[72:55] it got 60 out of 100 versus 55 out of 100. [72:59] Because agent behavior is very high dimensional. [73:02] And the point of an eval is to reduce it down [73:05] to this one dimension for convenience, [73:07] but you sort of want to have all that back room data [73:11] to be able to answer those other questions. [73:14] Well, I think we're out of time, [73:16] so let's give one more round of applause for him.
- **页后语境**：（无）

### P09 — x += 5

页面图：`slides/p009.png`（本地）｜飞书图文版 P009

> 讲义文字（节选）：x += 5

- 视频中**未稳定命中**该页，讲义文字（节选）：x += 5

### P10 — Computer programming is an exact science

页面图：`slides/p010.png`（本地）｜飞书图文版 P010

> 讲义文字（节选）：Computer programming is an exact science  in that all the properties of a program and all  the consequences of executing it in any given  environment can, in principle, be found out  from the text of the program itself by means  of purely deductive reasoning. (C.A.R. (Tony) Hoare, An Axiomatic Basis

**出现 1 · 03:30–04:14**（文本对齐）

- **本页讲解**：[03:27] and also I think invented null pointer references and says it's [03:30] his biggest mistake he's ever made in life. [03:34] He calls it his billion dollar mistake [03:36] was inventing the null pointer reference. [03:38] He says computer programming is an exact science [03:42] in that all the properties of a program [03:45] and all the consequences of executing it [03:48] in any given environment can, in principle, [03:51] be found out from the text of the program itself [03:53] by means of purely deductive reasoning. [03:56] So this is a very important attribute [04:00] of traditional software engineering …（另有 4 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P11 — Deductive technology creation

页面图：`slides/p011.png`（本地）｜飞书图文版 P011

> 讲义文字（节选）：Deductive technology creation Rules + Inputs → Outputs ● Humans write the rules (code) ● The program applies them to new inputs

**出现 1 · 03:07–03:30**（文本对齐）

- **本页讲解**：[03:07] Although in five years, [03:09] maybe people won't even understand this program because it will be as [03:15] separated from the actual creation of technology as some of these programs are to us now. [03:21] Here's a quote from the person who invented Quicksort, [03:27] and also I think invented null pointer references and says it's
- **页前语境**：（无）
- **页后语境**：（无）

**出现 2 · 04:36–05:19**（文本对齐）

- **本页讲解**：[04:33] so that managers and non-technical people [04:36] could go start programming. [04:37] And they even said that they thought [04:41] that the job role of a programmer [04:42] was gonna be like drastically minimized [04:45] and most programmers were gonna be out of a job. [04:47] So also very interesting cycles that you see in society. [04:56] For deductive technology creation, [04:58] so what this quote refers to, [05:00] it's essentially like you start with some axioms, right? [05:04] So maybe all of the fundamental basics [05:07] of a programming language, …（另有 4 句）
- **页前语境**：（无）
- **页后语境**：[05:19] and produces some outcome or some output. [05:23] Okay, so this kind of, you saw the 1940s, 1950s, [05:28] Software engineering, as we know, today kind of came to be. [05:31] And then 70s and 80s, personal computers become super popular. [05:35] And this kind of continues for the first, like, 50 years-ish, maybe 60 years

**出现 3 · 05:40–06:26**（文本对齐）

- **本页讲解**：[05:40] of programming. [05:41] But eventually, we do start to see this rise [05:44] of a new type of technology creation, which is machine learning. [05:48] I have this snippet from an article here from Chris Anderson from 2008. [05:55] And he says, the end of theory, the data deluge, [05:57] makes the scientific method obsolete. [06:00] his argument that he makes in this article is that like there's these companies like Google and they [06:05] just have so much data that they don't even need a hypothesis. Like they can just throw all of the [06:11] data at some learning algorithm and that algorithm finds all of the correlations. They don't even [06:16] care if it's a causation as long as it has predictive power. They don't care what the [06:21] cause of that is, so why the inputs correspond to certain outputs. They only care that it works. [06:26] And then that kind of is like Google search, Google ads, a lot of recommender systems that
- **页前语境**：[05:19] and produces some outcome or some output. [05:23] Okay, so this kind of, you saw the 1940s, 1950s, [05:28] Software engineering, as we know, today kind of came to be. [05:31] And then 70s and 80s, personal computers become super popular. [05:35] And this kind of continues for the first, like, 50 years-ish, maybe 60 years
- **页后语境**：[06:32] started to become popular. So like Netflix, Spotify, things like that. And this was the [06:37] first kind of shift into this inductive space. So you have the deductive starting from like [06:43] known principles and then deriving instructions from those to now inductive, which is saying

**出现 4 · 06:49–07:53**（文本对齐）

- **本页讲解**：[06:43] known principles and then deriving instructions from those to now inductive, which is saying [06:49] instead of giving you rules as a way of producing a program, I'm going to give you inputs and [06:54] outputs and then you can use those inputs and outputs to [06:58] detect patterns that you can then use to guess what the rules of the system are. [07:04] And the way you know how good your guess is, [07:06] is by evaluating it on more types of inputs and outputs and seeing if it is [07:11] able to predict the outputs based on the inputs. [07:13] So the human role shifts, [07:15] now you're kind of responsible for data labels, [07:18] maybe picking the learning algorithms, [07:20] and then training itself is just like [07:22] and fighting these rules and that's what the models are. …（另有 12 句）
- **页前语境**：[06:26] And then that kind of is like Google search, Google ads, a lot of recommender systems that [06:32] started to become popular. So like Netflix, Spotify, things like that. And this was the [06:37] first kind of shift into this inductive space. So you have the deductive starting from like
- **页后语境**：[07:56] where you kind of know what's happening as you write it [07:59] because you can understand the code. [08:01] And then for ML, on the other hand, [08:03] it's a very different development life cycle. [08:05] So you start with some objective, [08:07] which you want the model to be able to do, [08:10] and then you need some way of evaluating it, [08:12] and then you run some set of experiments.

**出现 5 · 08:34–08:56**（文本对齐）

- **本页讲解**：[08:34] that's linear, the ML lifecycle is very iterative [08:38] where you're running lots of different experiments [08:40] and kind of trial or error getting your way [08:42] to a better result. [08:45] So we started with software and then for 50, 60, 70 years, [08:51] the majority of digital technology was created [08:53] by software engineers and it was deductive.
- **页前语境**：[08:14] So these are like ablations, [08:16] and then you can run some amount of optimization over that. [08:20] So that's like the optimization is almost analogous [08:23] to the implementation phase of the suite lifecycle [08:25] because that's where the program is actually [08:27] getting changed and updated. [08:29] And then unlike software engineering, [08:31] which is maybe more deterministic of a process
- **页后语境**：[08:56] And then only in the maybe early 2000s and stuff, [08:59] you started to see this. [09:00] like a growing percentage of programs becoming models [09:05] that were learned deductively. [09:07] And then in like the late 20 teens, early 2020s, [09:10] you saw the beginning of this LLM type of, [09:14] which is kind of just like a subset of ML technically,

**出现 6 · 09:58–10:18**（文本对齐）

- **本页讲解**：[09:58] which was very broadly adopted by now. [10:01] And then more recently, we see this shift to agents, [10:04] which is them saying, hey, what if we're not just producing text, [10:07] but what if when we produce text in a very specific pattern, [10:11] that actually gets translated by some program [10:14] into inputs for another program, or maybe even just another program
- **页前语境**：[09:37] And then they also thought to themselves, [09:40] it's good if we train a really smart AI [09:43] and it's in English or it's a language model [09:45] because we can understand it and it can understand us, [09:48] so it helps solve the alignment problem. [09:51] And then we saw these really good models [09:54] start to get released and then chat GPD [09:55] kind of productized it and made it famous.
- **页后语境**：（无）

### P12 — "FORTRAN should virtually eliminate coding

页面图：`slides/p012.png`（本地）｜飞书图文版 P012

> 讲义文字（节选）："FORTRAN should virtually eliminate coding  and debugging." (IBM FORTRAN Preliminary Report, 1954)

**出现 1 · 04:14–04:36**（文本对齐）

- **本页讲解**：[04:09] which is deductively creating software [04:14] that you can understand based on the legibility [04:17] of the rules of the software itself. [04:19] Oh, fun fact as well about Fortran is [04:22] when they wrote Fortran, [04:23] actually maybe I have the quote in here. [04:26] Yes, when they wrote Fortran, they said, [04:27] Fortran should virtually eliminate coding and debugging. [04:31] And they thought that they were writing it [04:33] so that managers and non-technical people
- **页前语境**：（无）
- **页后语境**：（无）

**出现 2 · 10:18–10:39**（文本对齐）

- **本页讲解**：[10:14] into inputs for another program, or maybe even just another program [10:18] itself that gets executed. [10:19] So that's like a coding model generating a program [10:22] that the hardest then takes and executes on some sandbox or some computer. [10:27] And now we have the extreme of inductive software, [10:32] which is models that are just doing arbitrary things on computers [10:37] that were not programmed by people, [10:39] but were just learned based on massive data sets.
- **页前语境**：（无）
- **页后语境**：（无）

### P13 — The rise of ML

页面图：`slides/p013.png`（本地）｜飞书图文版 P013

> 讲义文字（节选）：The rise of ML

- 视频中**未稳定命中**该页，讲义文字（节选）：The rise of ML

### P14 — （无文字）

页面图：`slides/p014.png`（本地）｜飞书图文版 P014

> 讲义文字（节选）：

- 视频中**未稳定命中**该页，讲义文字（节选）：

### P15 — Inductive technology creation

页面图：`slides/p015.png`（本地）｜飞书图文版 P015

> 讲义文字（节选）：Inductive technology creation Inputs + Outputs → Rules ● Humans provide examples (data + labels) ● Training infers the rules (the model)

- 视频中**未稳定命中**该页，讲义文字（节选）：Inductive technology creation Inputs + Outputs → Rules ● Humans provide examples (data + labels) ● Training infers the rules (the model)

### P16 — （无文字）

页面图：`slides/p016.png`（本地）｜飞书图文版 P016

> 讲义文字（节选）：

- 视频中**未稳定命中**该页，讲义文字（节选）：

### P17 — Software → ML → LLMs → Agents

页面图：`slides/p017.png`（本地）｜飞书图文版 P017

> 讲义文字（节选）：Software → ML → LLMs → Agents

- 视频中**未稳定命中**该页，讲义文字（节选）：Software → ML → LLMs → Agents

### P18 — My fondest dream is to someday build a

页面图：`slides/p018.png`（本地）｜飞书图文版 P018

> 讲义文字（节选）：My fondest dream is to someday build a  machine that really thinks, learns,  communicates with humans and manipulates  its environment in a fairly sophisticated way. (Claude Shannon)

**出现 1 · 10:39–11:20**（文本对齐）

- **本页讲解**：[10:39] but were just learned based on massive data sets. [10:43] And this is something that people were predicting for a long time. [10:47] So you have Claude Shannon, who, fun fact, [10:49] is the person who, anthropics Claude, is named after, [10:53] saying, my fondest dream. [10:54] And this is, I think, in the 1950s. [10:56] He says, my fondest dream is to someday build a machine [10:59] that really thinks, learns, communicates with humans, [11:02] and manipulates its environment in a fairly sophisticated way. [11:08] So it feels like we really have come that far. [11:10] And in just the last few years, we're [11:12] starting to experience this vision of Claude Shannon. …（另有 1 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P19 — All digital technology development is

页面图：`slides/p019.png`（本地）｜飞书图文版 P019

> 讲义文字（节选）：All digital technology development is  becoming inductive

**出现 1 · 11:20–11:42**（文本对齐）

- **本页讲解**：[11:17] And then our thesis and what we're [11:21] going to be talking about with Terminal Bench and Harbor [11:23] is fundamentally built on this belief [11:27] that all digital technology development is slowly [11:30] going to become inductive, which means [11:33] that the role of a human in software creation [11:36] is going to fundamentally change over the next few years [11:39] and decades.
- **页前语境**：（无）
- **页后语境**：（无）

### P20 — 1. Models (learned from data)

页面图：`slides/p020.png`（本地）｜飞书图文版 P020

> 讲义文字（节选）：1. Models (learned from data) 2. Agents (developed via evaluation) 3. Software (generated by agents)

**出现 1 · 11:42–12:26**（文本对齐）

- **本页讲解**：[11:42] And this is true for all three types of digital software [11:45] that exist right now. [11:46] So models, of course, have always [11:47] been inductively learned from data. [11:50] Agents, as we've seen, people are starting to realize, [11:54] oh, I can't just program an agent and read the code [11:57] know what it's going to do, like the creator of Fortran said. [12:00] because now there's this stochastic piece of the code, [12:04] which is the model calls. [12:05] So now I'm developing agents via empirical evaluation. [12:09] So now agents are becoming this inductive piece of software [12:12] and then even software itself. …（另有 5 句）
- **页前语境**：（无）
- **页后语境**：[12:26] based on the tests. [12:27] Here's another quote from Francois Chollet, [12:31] the only person I think I've quoted who's still live today. [12:34] He's the creator of CARES and Arc AGI prize. [12:39] And he says, [12:40] agentic coding is a form of machine learning. [12:43] Generated code is best treated as a black box artifact

**出现 2 · 12:47–13:08**（文本对齐）

- **本页讲解**：[12:47] whose behavior and generalization should be managed [12:49] via empirical evaluation like with any MO model. [12:52] So he's kind of emphasizing point number three here, [12:55] which is that when you generate code, [12:57] I guess in theory you could go read all of it [13:00] and then now it's becoming slightly more deductive [13:03] because you know what it's doing [13:04] and then you're inferring what it can do. [13:06] But he's saying like people are just gonna be generating [13:08] so much of this code that we should actually
- **页前语境**：[12:26] based on the tests. [12:27] Here's another quote from Francois Chollet, [12:31] the only person I think I've quoted who's still live today. [12:34] He's the creator of CARES and Arc AGI prize. [12:39] And he says, [12:40] agentic coding is a form of machine learning. [12:43] Generated code is best treated as a black box artifact
- **页后语境**：（无）

### P21 — （无文字）

页面图：`slides/p021.png`（本地）｜飞书图文版 P021

> 讲义文字（节选）：

- 视频中**未稳定命中**该页，讲义文字（节选）：

### P22 — （无文字）

页面图：`slides/p022.png`（本地）｜飞书图文版 P022

> 讲义文字（节选）：

- 视频中**未稳定命中**该页，讲义文字（节选）：

### P23 — Rules vs. outputs as the source of truth

页面图：`slides/p023.png`（本地）｜飞书图文版 P023

> 讲义文字（节选）：Rules vs. outputs as the source of truth

**出现 1 · 13:08–14:14**（文本对齐）

- **本页讲解**：[13:08] so much of this code that we should actually [13:10] stop inspecting the rules of the program [13:14] and start inspecting the outputs of the program [13:16] and just treat it as like this inductively created artifact. [13:21] So we can update our chart, right? [13:23] We had here it was SWE and ML [13:26] And now we're saying like old sweet life cycle, [13:29] which is becoming less and less common. [13:32] And then the new just digital technology [13:35] development life cycle, which is you start [13:38] with your objective, your evaluation, your experiments [13:40] and your optimization, and then you iterate. …（另有 8 句）
- **页前语境**：（无）
- **页后语境**：[14:14] extract phone number, and it's in charge of extracting phone numbers from text. [14:20] And if we ran this a million times, I think [14:24] we could all guess exactly what's gonna come out [14:26] the other side of this program, right? [14:29] But then, if we just do a quick little update [14:32] to the 2026 version of this program,

### P24 — （无文字）

页面图：`slides/p024.png`（本地）｜飞书图文版 P024

> 讲义文字（节选）：

- 视频中**未稳定命中**该页，讲义文字（节选）：

### P25 — （无文字）

页面图：`slides/p025.png`（本地）｜飞书图文版 P025

> 讲义文字（节选）：

- 视频中**未稳定命中**该页，讲义文字（节选）：

### P26 — Specification → Evaluation

页面图：`slides/p026.png`（本地）｜飞书图文版 P026

> 讲义文字（节选）：Specification → Evaluation

**出现 1 · 15:23–15:44**（文本对齐）

- **本页讲解**：[15:18] models much, much harder tasks, and that makes it much, much more unpredictable. [15:23] So the role of people in creating technology and the development lifecycle is kind of [15:31] of shifting maybe a little bit away from specification [15:34] or implementation and towards evaluation. [15:37] So your ability to evaluate what the technology can do [15:41] based on what was created by models.
- **页前语境**：[15:00] more generalized, but if I ran this a million times in a row on that exact input, I'm actually [15:07] not 100% confident that it's going to produce the same output every time. [15:13] It probably is close to 100% of the time because this is a super easy task, but we give these
- **页后语境**：（无）

### P27 — Specifier = Software Engineer

页面图：`slides/p027.png`（本地）｜飞书图文版 P027

> 讲义文字（节选）：Specifier = Software Engineer

**出现 1 · 15:45–16:07**（文本对齐）

- **本页讲解**：[15:45] So if you wanna draw the analogs, [15:48] it's like the specifier of the past [15:50] was just the software engineer. [15:52] So specification created this like massive job category [15:55] where I think GitHub's slogan was, [15:58] every company is a software company. [16:00] So in other words, every company in the world [16:02] had people who were writing software [16:04] and were these specifiers.
- **页前语境**：（无）
- **页后语境**：（无）

### P28 — Evaluator = ?

页面图：`slides/p028.png`（本地）｜飞书图文版 P028

> 讲义文字（节选）：Evaluator = ?

- 视频中**未稳定命中**该页，讲义文字（节选）：Evaluator = ?

### P29 — What does training and test data look like for

页面图：`slides/p029.png`（本地）｜飞书图文版 P029

> 讲义文字（节选）：What does training and test data look like for  agents?

**出现 1 · 16:07–17:32**（文本对齐）

- **本页讲解**：[16:04] and were these specifiers. [16:07] And then the question is like, [16:08] well, who are the evaluators? [16:10] Like, what is this new category of role gonna be? [16:14] Or is it just, you know, existing categories [16:16] that kind of adopt new development methods? [16:20] But I think that the jury is still out on that one. [16:22] And people are just now starting to account [16:25] for this new style of development. [16:26] I think people are still trying [16:28] to create the right tools for it. [16:29] they're trying to create the right systems in place …（另有 21 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P30 — Example: Terminal-Bench

页面图：`slides/p030.png`（本地）｜飞书图文版 P030

> 讲义文字（节选）：Example: Terminal-Bench

- 视频中**未稳定命中**该页，讲义文字（节选）：Example: Terminal-Bench

### P31 — insight

页面图：`slides/p031.png`（本地）｜飞书图文版 P031

> 讲义文字（节选）：1 insight aws ec2 run-instances \     --image-id ami-0abcdef1234567890 \  --instance-type t2.micro \      --key-name my-key \      --security-groups ssh-access \      --associate-public-ip-address vs bash is the one tool to rule them all

**出现 1 · 17:32–18:21**（文本对齐）

- **本页讲解**：[17:32] So I'm going to talk about terminal bench in Harbor, [17:36] which is actually the instantiation of this philosophy into a benchmark, [17:41] and then Harbor is tools to build benchmarks. [17:46] So the insight for terminal bench really boils down to a very, [17:51] a very simple thing, which is Bash is the one tool to rule them all. [17:56] So Bash is a very efficient way with interacting with a computer language. [18:00] models take text as input and output, [18:03] and the terminal is just text-based. [18:07] And you can call arbitrary programs from the terminal [18:11] and execute arbitrary code. [18:12] So you can see here in the bottom, [18:15] there is an example of setting up an EC2 instance via the web
- **页前语境**：（无）
- **页后语境**：[18:21] interface and then via the terminal. [18:24] So you can see the web interface takes a lot of clicks. [18:26] There's a lot of stuff going on. [18:28] And then via the terminal, it's a single command. [18:31] So you can imagine that language models are uniquely good at generating [18:36] these commands. [18:38] So terminal bench is a benchmark that has been out for over a year and a half.

### P32 — model cards

页面图：`slides/p032.png`（本地）｜飞书图文版 P032

> 讲义文字（节选）：64 model cards

**出现 1 · 18:45–19:29**（文本对齐）

- **本页讲解**：[18:38] So terminal bench is a benchmark that has been out for over a year and a half. [18:45] And you can see here that these are a bunch of different benchmarks [18:51] that appear on model cards. [18:53] And then for every square, every column is a different model release. [18:58] and every square represents how prominently [19:01] that benchmark was represented in that model release. [19:04] So the dark square means it got like a big headline figure [19:08] and then a gray square means that it was in the main chart, [19:13] the model card, and then a light gray square means [19:15] that it was in the system card. [19:17] And you can see terminal benches here at the top. [19:19] So it's become a very prominent benchmark …（另有 2 句）
- **页前语境**：[18:24] So you can see the web interface takes a lot of clicks. [18:26] There's a lot of stuff going on. [18:28] And then via the terminal, it's a single command. [18:31] So you can imagine that language models are uniquely good at generating [18:36] these commands.
- **页后语境**：（无）

### P33 — contributors

页面图：`slides/p033.png`（本地）｜飞书图文版 P033

> 讲义文字（节选）：171 contributors

- 视频中**未稳定命中**该页，讲义文字（节选）：171 contributors

### P34 — GitHub participants

页面图：`slides/p034.png`（本地）｜飞书图文版 P034

> 讲义文字（节选）：GitHub participants 1k+

- 视频中**未稳定命中**该页，讲义文字（节选）：GitHub participants 1k+

### P35 — 5k+

页面图：`slides/p035.png`（本地）｜飞书图文版 P035

> 讲义文字（节选）：5k+ Discord Community Members

**出现 1 · 19:29–20:12**（文本对齐）

- **本页讲解**：[19:26] Terminal bench was also created by a large group [19:29] of people in the open source community, [19:32] so over 171 contributors. [19:35] And this is reflected in this core insight [19:39] of agents are good at using terminals [19:43] to get stuff done on the computer. [19:44] Well, getting stuff done on the computer is extremely broad. [19:47] So we source tasks from a very broad group [19:50] of people in the community [19:52] to get as many diverse problems as possible. [19:56] And then even more people participated [19:58] in reviewing and finding issues. …（另有 4 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P36 — 7M+

页面图：`slides/p036.png`（本地）｜飞书图文版 P036

> 讲义文字（节选）：7M+ benchmark runs

**出现 1 · 20:12–20:54**（文本对齐）

- **本页讲解**：[20:07] terminal bench shines, open thoughts, agent, and so forth. [20:12] And then terminal bench has been run over seven million times. [20:16] So you can see that the utility of this benchmark [20:21] is high not only at the final stages of development [20:24] where you're releasing a model and seeing what it can do, [20:27] But also, intermediate, every checkpoint that you're training, [20:30] and then people who are developing harnesses, [20:33] people also want to evaluate that. [20:37] So there's a lot of different uses [20:39] for the terminal bench benchmark. [20:41] Okay, so actually going back to the start, [20:44] maybe Alex can talk about the origins of terminal bench …（另有 2 句）
- **页前语境**：（无）
- **页后语境**：[20:54] Yes, so I think it's too bad John isn't here today because [21:00] prior to creating terminal bench, [21:03] we actually spent me and other folks [21:05] at LOD Institute at the time, [21:08] spent like three months of the end of 2024, [21:13] creating this competition called the K Prize,

**出现 2 · 22:02–22:23**（文本对齐）

- **本页讲解**：[22:02] Like, why can't this just be anything you want to do on a computer? [22:07] Um, and people can go and specify those things. [22:10] So what's the most general version of like an agents task on a computer? [22:14] And then, uh, at the same time that we released this benchmark, or I guess [22:18] this competition at the end of 2024, we ran into Ludwig and Mike, who were
- **页前语境**：[21:41] to evaluate the agents that people submitted. [21:44] Um, but in creating the K-Prize, uh, [21:47] we spent a lot of time looking at these sweet bench tasks and we started to ask questions like, [21:54] Um, you know, why does this have to be a GitHub repo? [21:58] Why does this have to be a GitHub issue and a pull requests and unit tests?
- **页后语境**：[22:23] Ludwig, professor at Stanford at the time, [22:25] and then Mike was joining as a postdoc. [22:27] And Ludwig was obsessed with the terminal. [22:29] Actually, Andy was obsessed with the terminal as well. [22:32] Andy's the co-founder of Law Institute [22:34] and Perplexity and Databricks. [22:36] And they just both believed that the terminal, [22:40] as Ryan said, was this super powerful tool [22:42] that could kind of super sell every other tool

**出现 3 · 22:46–23:08**（文本对齐）

- **本页讲解**：[22:42] that could kind of super sell every other tool [22:46] that you might want for a computer. [22:47] So the combination of all of those insights [22:50] of wanting a new benchmark, [22:51] wanting to test terminal capabilities, wanting to generalize [22:54] what a task on a computer has led to what terminal bench is today. [22:58] And that was shortly before cloud code was released in February. [23:02] So the actual components of a task, so you have your instruction file,
- **页前语境**：[22:25] and then Mike was joining as a postdoc. [22:27] And Ludwig was obsessed with the terminal. [22:29] Actually, Andy was obsessed with the terminal as well. [22:32] Andy's the co-founder of Law Institute [22:34] and Perplexity and Databricks. [22:36] And they just both believed that the terminal, [22:40] as Ryan said, was this super powerful tool
- **页后语境**：[23:08] which is just some thing that you might tell an agent to do. [23:12] And then you have your environment specification, which [23:15] in this example is a Docker file. [23:17] It can be like any infras code. [23:18] It just needs some way to spin up an environment for the agent [23:22] to interact with. [23:24] Usually, it's a Docker image. [23:26] And then you have a bunch of tests

**出现 4 · 23:49–24:32**（文本对齐）

- **本页讲解**：[23:48] The environment is simple. [23:49] and the tests are relatively simple. [23:52] The benchmark looks like a bunch of these things, [23:54] but on all different disciplines, [23:57] this is sort of like CAD design related. [24:00] There's tasks, obviously computer programming, networking, security, biology, chemistry, music, graphic design. [24:09] So terminal bench, the broad idea of terminal bench is to measure agents doing things on a computer. [24:18] And then what we mainly want to talk about today is how to actually do that evaluation. [24:24] So what is the proper way to measure agents? [24:28] And terminal bench is the benchmark and the data set,
- **页前语境**：[23:28] at the bottom, which can either be unit tests, [23:32] like you see in this case, or it can be LLM as a judge [23:36] or agent as a judge. [23:37] So it's meant to be pretty flexible. [23:41] So this is just to give an idea of what a terminal bench task is. [23:45] This is a pretty simple one. [23:46] As you can tell, the instruction is simple.
- **页后语境**：（无）

### P37 — First Terminal-Bench Commit (Jan ‘25)

页面图：`slides/p037.png`（本地）｜飞书图文版 P037

> 讲义文字（节选）：First Terminal-Bench Commit (Jan ‘25) Claude Code Released (Feb ‘25)

- 视频中**未稳定命中**该页，讲义文字（节选）：First Terminal-Bench Commit (Jan ‘25) Claude Code Released (Feb ‘25)

### P38 — INSTRUCTION.MD

页面图：`slides/p038.png`（本地）｜飞书图文版 P038

> 讲义文字（节选）：INSTRUCTION.MD I'd like you to output a STEP file in /app/out.step which contains  the object described by the 2d schematic in /app/schematic.png. ENVIRONMENT/DOCKERFILE FROM python:3.12-slim COPY schematic.png /app/schematic.png TEST/TEST_OUTPUTS.PY assert valid_step_file() assert watertight() asse

- 视频中**未稳定命中**该页，讲义文字（节选）：INSTRUCTION.MD I'd like you to output a STEP file in /app/out.step which contains  the object described by the 2d schematic in /app/schematic.png. ENVIRONMENT/DOCKERFILE FROM pytho

### P39 — ~ONE BENCHMARK

页面图：`slides/p039.png`（本地）｜飞书图文版 P039

> 讲义文字（节选）：~ONE BENCHMARK WE MAKE THE EVAL LESSONS TBENCH harbor ENABLE MILLIONS OF BENCHMARKS YOU MAKE THE EVAL TOOLS

**出现 1 · 24:32–24:52**（文本对齐）

- **本页讲解**：[24:28] And terminal bench is the benchmark and the data set, [24:33] and Harbor is our eval formulation and infrastructure. [24:38] So everything we talk about will sort of be formalized [24:43] by Harbor and then we'll take examples from terminal bench. [24:47] And in building Harbor, we took all the lessons [24:50] from building terminal bench and then turned them
- **页前语境**：（无）
- **页后语境**：（无）

### P40 — harbor

页面图：`slides/p040.png`（本地）｜飞书图文版 P040

> 讲义文字（节选）：harbor TOOLS FOR EVAL-DRIVEN DEVELOPMENT [BEFORE] TRADITIONAL SOFTWARE [NOW] AGENTIC WORLD harborframework.com CODE AS SOURCE OF TRUTH EVALS AS SOURCE OF TRUTH STOCHASTIC DETERMINISTIC EMPIRICAL DEDUCTIVE SOFTWARE IS HANDCRAFTED SOFTWARE IS LEARNED UNDERSTAND AND IMPROVE AGENTS

**出现 1 · 24:52–26:01**（文本对齐）

- **本页讲解**：[24:50] from building terminal bench and then turned them [24:53] into tools so everyone could get the best practices [24:56] of building agent evaluations [24:58] without having to recreate the infrastructure [25:00] every single time. [25:02] So this is going back to what Alex was talking about, [25:05] this big shift between the way people built things before [25:09] and the way that people build things now. [25:11] So at a very high level, [25:12] Harbor is a set of tools for eval-driven development. [25:16] And the goal is to understand and improve agents. [25:20] Because of everything that Alex talked about, …（另有 11 句）
- **页前语境**：（无）
- **页后语境**：[26:04] evaluating agent instead of just purely a language model call. [26:08] So obviously, um, [26:10] you have this additional element which is the environment in which the agent acts. [26:16] And you can see here that given a task prompt, [26:19] the agent is interacting with the environment and calling different tools.

### P41 — （图示页）

页面图：`slides/p041.png`（本地）｜飞书图文版 P041

> 讲义文字（节选）：https://www.anthropic.com/research/demystifying-evals-for-ai-agents

- 视频中**未稳定命中**该页，讲义文字（节选）：https://www.anthropic.com/research/demystifying-evals-for-ai-agents

### P42 — DEFINITIONS

页面图：`slides/p042.png`（本地）｜飞书图文版 P042

> 讲义文字（节选）：DEFINITIONS TASK // single test with defined inputs and success criteria TRIAL // attempt at a task BENCHMARK [EVALUATION SUITE] // task set measuring specific capabilities VERIFIER [GRADER] // logic that scores agent’s performance TRAJECTORY [TRACE] [TRANSCRIPT] // complete record of a trial EVALUA

**出现 1 · 26:22–28:13**（文本对齐）

- **本页讲解**：[26:19] the agent is interacting with the environment and calling different tools. [26:22] And then you can see that the grading logic is a little bit more complicated, [26:26] instead of just string matching, [26:28] there's actually some logic that needs to be executed. [26:32] So at a very, very high level, [26:33] when you shift from single model calls to agent evaluations, [26:37] there's an explosion of these problems [26:38] that you need to deal with. [26:40] Okay, and then here is just a very standard set [26:43] of definitions, so we make sure that we're all [26:45] on the same page as we're talking through this. [26:47] So we already showed you an example of this. …（另有 24 句）
- **页前语境**：[26:01] So this is just to illustrate what's different now that we're [26:04] evaluating agent instead of just purely a language model call. [26:08] So obviously, um, [26:10] you have this additional element which is the environment in which the agent acts. [26:16] And you can see here that given a task prompt,
- **页后语境**：（无）

**出现 2 · 36:22–37:31**（文本对齐）

- **本页讲解**：[36:22] And then at some point, Alex was like, [36:25] well, we have to run hundreds or thousands of trials [36:29] and that's gonna take forever on a single laptop. [36:32] So started using these NeoCloud sandbox providers [36:36] where you can get a fresh instance container [36:40] or even virtual machine where there's complete independence [36:45] between every run, which is pretty important. [36:48] But this is all sort of taken care of [36:51] by the eval infrastructure rather than the task definition. [36:54] So if you go back to the task definition, [36:57] if you define your task like this [36:59] and then you run it through the framework, …（另有 9 句）
- **页前语境**：（无）
- **页后语境**：[37:32] So it's either a pass or a fail. [37:34] You could of course create tasks that have verifiers [37:37] with some sort of continuous reward. [37:40] But for the purposes of this, [37:41] you can think about it as a classifier [37:43] and similar with classifiers, [37:45] when you're tuning classifiers, [37:46] you're thinking about false positives and false negatives.

**出现 3 · 37:54–38:18**（文本对齐）

- **本页讲解**：[37:51] And then you also wanna make sure [37:54] that you have a complete one-to-one mapping [37:57] between requirements in the instruction and the verifier, [38:02] such that the agent, [38:05] if it follows the instructions absolutely, [38:08] then it is expected to get a full reward. [38:12] So as you can imagine, [38:13] if you have test under coverage, [38:18] then the agents could actually provide a full solution
- **页前语境**：[37:32] So it's either a pass or a fail. [37:34] You could of course create tasks that have verifiers [37:37] with some sort of continuous reward. [37:40] But for the purposes of this, [37:41] you can think about it as a classifier [37:43] and similar with classifiers, [37:45] when you're tuning classifiers, [37:46] you're thinking about false positives and false negatives.
- **页后语境**：[38:22] and get a reward of one and the same way the other way around. [38:29] And then as Alex was talking about, [38:30] there's multiple ways in which you can design verifiers. [38:33] So programmatic checks are reliable [38:37] and easy to think about,

**出现 4 · 39:02–39:24**（文本对齐）

- **本页讲解**：[39:02] So introducing a model-based verifier is this heavy trade-off. [39:08] Um, and in fact, uh, [39:10] as the sort of meta point is, [39:11] if you're developing a model-based verifier, [39:14] then that itself is something which you can run an evaluation on. [39:19] So you can imagine building a benchmark just for [39:21] your verifier and then optimizing your verifier. [39:24] So, uh, reward hacking is
- **页前语境**：[38:40] but they're also limited in that things [38:44] which require more fuzzy subjective verification, [38:48] you often wanna use a language model judge. [38:50] So there's a little bit more about this here [38:53] and you can read about it in the blog, [38:55] but essentially you have these trade-offs [38:58] where you don't want. [39:00] really any stochasticity in your verifier.
- **页后语境**：[39:31] the other big problem when designing verifiers which is agents getting rewarded for an outcome [39:42] which is not actually the expected outcome for the task. Obviously we've seen lots of examples

**出现 5 · 40:15–41:42**（文本对齐）

- **本页讲解**：[40:04] point actually you can expect that models can find arbitrary zero-day exploits in infrastructure, [40:15] and there's only so much you can do. [40:17] So from a task design perspective, without thinking about the evaluation harness and [40:22] underlying infrastructure. From a task design's perspective, you want to think about task-specific [40:29] reward hacks and how to remove those. And here is a diagram that's more on the eval [40:38] infrastructure side. So when we run tasks through Harbor, you can specify your tasks to be run [40:44] in this separate verifier mode, where the agent operates in one container, [40:51] And then it does its work, and the work is collected in artifacts. [40:55] So the artifact might be a piece of data, or it might be a piece of code. [40:59] And then that is downloaded, and then the agent container is torn down. [41:04] So everything in the agent container is killed. [41:08] And then a separate verifier container is spun up, …（另有 10 句）
- **页前语境**：[39:50] of reward hacking in the news recently and agents are getting more and more capable so [39:57] So preventing reward hacking is this game that is probably never ending, and at some
- **页后语境**：[41:42] which is, um, there are bugs in the lean kernel, [41:46] so tasks that required proving some things in [41:50] were able to be bypassed by exploiting these bugs. [41:54] One of the things I talked about was building [42:00] solution for this task. So, not all agent benchmarks need solutions, but they're

**出现 6 · 42:26–42:47**（文本对齐）

- **本页讲解**：[42:26] to to both test the verifier in the environment. So a good example of a solution here is this task [42:35] which is the music harmony task. So I'll just summarize it because this is pretty small. [42:40] Essentially the idea is to compose a piece of music which adheres to these specific harmonization [42:47] rules in classical music composition which can be programmatically checked. And then the solution
- **页前语境**：[42:04] really useful tools to verify that your verifier works correctly and your [42:09] environment is configured correctly. And a solution isn't just meant to be this [42:14] hard-coded values that pass to the verifier. The solution [42:19] ideally should be something that executes in the environment and [42:22] actually interacts in the environment in somewhat of a similar way to the agent
- **页后语境**：[42:56] into this in the task itself is not just a hard-coded composition. [43:01] So it's not just a bunch of notes, [43:03] it's actually a program itself, [43:06] which would be akin to something that the agent would write.

**出现 7 · 43:31–43:53**（文本对齐）

- **本页讲解**：[43:28] which executes in the agent environment [43:31] to actually solve the task. [43:33] So we've mostly talked about creating tasks right now, [43:38] but there's a whole life cycle to this. [43:40] So we can also go through the other parts here. [43:43] So if you think about this section right here, [43:47] this is what we've covered. [43:48] And in the middle is mostly about the eval harness,
- **页前语境**：[43:09] So this program here is back tracing algorithm. [43:13] So it, it looks at, [43:15] it starts at the beginning of the piece of the music and then it [43:18] tries out different combinations and if it breaks a rule, [43:21] then it goes backwards and then tries to rewrite that piece. [43:24] So this is a programmatic solver
- **页后语境**：[43:53] which is Harbor itself, and we'll go over that briefly. [43:57] So in terms of eval infrastructure, what is the goal? [44:01] Well, the goal is to have something which is reliable [44:04] so it doesn't break all the time, [44:06] it doesn't fall over, it's reproducible. [44:09] Because agents are stochastic, [44:13] there's already quite a lot of variance

**出现 8 · 46:04–47:10**（文本对齐）

- **本页讲解**：[46:04] it's actually the same exact thing. [46:06] So the Harbor task format you saw there for terminal bench [46:10] is the same exact things that people are selling [46:13] to the labs for the models to train on. [46:15] So this underlying eval infrastructure [46:18] and all of these problems that exists [46:20] with eval infrastructure are the same problems [46:23] that exist with the rollout server [46:27] and the training infrastructure [46:29] and actually oftentimes is a similar set of problems [46:32] that you have when you're actually running these agents [46:35] in production. …（另有 13 句）
- **页前语境**：[45:44] you need to be really sure that these results [45:46] are comparable and that you're able to get them [45:49] as quickly as cheaply as possible. [45:52] So this goes back to what Alex was saying previously, [45:55] which is agent training data and agent test data [45:59] are very similar. [46:01] They're just like the test train split in ML.
- **页后语境**：[47:13] So this last section, eval maintenance is important [47:18] when thinking about building both terminal bench [47:21] but any arbitrary benchmark is that [47:25] these tasks are complex pieces of software. [47:28] So let me just go back to here.

**出现 9 · 47:52–48:12**（文本对齐）

- **本页讲解**：[47:52] in creating terminal bench. [47:53] And this is sort of best practices for creating agent evals [47:57] that you try to do before you start using the evaluation. [48:00] which is heavy quality assurance. [48:02] So there's a lot of anti-patterns that exist out there. [48:07] Over time, you'll recognize these patterns [48:09] and you build these into checks [48:10] that you run against every task.
- **页前语境**：[47:32] This is a lot of code and all this code will have bugs in it. [47:36] So we should expect to have to maintain this similarly [47:41] that you'd have to maintain a software package. [47:49] And there's a lot that we try to do
- **页后语境**：[48:12] So some of these tasks, [48:14] some of these checks might be static analysis, [48:17] which is programmatic. [48:18] You can check for misconfiguration. [48:21] Some of these checks might be [48:23] require a little bit more intelligence. [48:24] So when I was talking about this instruction [48:27] Verifier alignment that actually usually takes a lot of intelligence to figure out well

**出现 10 · 52:18–52:39**（文本对齐）

- **本页讲解**：[52:18] that maybe there's something that can be improved [52:21] on the task there. [52:23] So this is something that we've worked on in Harbor [52:26] And to go back to one of the original goals [52:31] of evaluation infrastructure was fast, [52:34] but also sort of encapsulated and fast is cost
- **页前语境**：（无）
- **页后语境**：[52:40] and using your resources as officially as possible. [52:43] So we've also devised this versioning system, [52:46] which is semantic versioning for tasks [52:49] based off of changes you've made in it. [52:51] So let's say you figure out there's an issue [52:53] in the Verifier from some run that you've [52:56] done on the benchmark. [52:58] Then you could go in, and you could just update the Verifier

**出现 11 · 55:40–57:07**（文本对齐）

- **本页讲解**：[55:40] you can see the full results that's generated [55:42] by the evaluation infrastructure. [55:44] So you can obviously still see your percentage out of 100, [55:49] but then if you click into it, [55:51] then you get per trial information that's very rich. [55:55] So obviously the entire trajectory, so every single step [55:59] that the agent has taken throughout the trial, [56:02] and then a bunch of aggregate statistics [56:05] about timing and cost and so forth, [56:07] and then also logs from both the evaluation infrastructure [56:11] and the agent harness. [56:13] So a complete picture of what happened in the simulation …（另有 15 句）
- **页前语境**：[55:17] and to actually connect it to the full results, [55:21] which I'll talk about in a little bit, [55:24] which we do on the terminal bench website. [55:26] So actually giving the full set of trials [55:28] and the full set of rewards [55:30] instead of just the single static number. [55:34] So that's this right here. [55:36] So when we publish results on tbench.ai,
- **页后语境**：[57:13] provides the tightest loop for hill climbing which is ultimately the goal of building an evaluation [57:18] is setting a good hill to climb and then making your agents better. Cool.

### P43 — AGENT AGNOSTIC

页面图：`slides/p043.png`（本地）｜飞书图文版 P043

> 讲义文字（节选）：AGENT AGNOSTIC EASY TO DEFINE PORTABLE EXPRESSIVE TASK my-task/ ├── instruction.md ├── task.toml ├── environment/ │   ├── Dockerfile ├── solution/ │   ├── solve.sh │   └── ... └── tests/     ├── test.sh     └── ... INDEPENDENT

**出现 1 · 28:13–28:36**（文本对齐）

- **本页讲解**：[28:10] So you can see here that our goals [28:13] are to keep this agent agnostic. [28:15] So this is completely separated [28:16] from the agent system itself. [28:19] So any agent should be able to be installed [28:21] in this environment so it can be evaluated. [28:23] We also wanted this to be easy to define. [28:26] So as you can see, there's not many moving parts here [28:28] and it's very declarative. [28:30] Like what you see is what you get. [28:31] You're just looking at the file tree [28:32] and then put things in there and it gets added to the task.
- **页前语境**：（无）
- **页后语境**：[28:36] We wanted this to be portable across different [28:38] infrastructure and as flexible as possible [28:41] to express the whole wide world of possible tasks [28:45] that agents can do. [28:46] And then lastly, independence. [28:48] So tasks are self-contained, little packages. [28:52] So as we were talking about before [28:53] and you saw in the CAD example, [28:55] We have an instruction that's simply just the prompt.

**出现 2 · 28:58–30:03**（文本对齐）

- **本页讲解**：[28:58] And then there's some configuration which can have metadata [29:02] but also information about how the execution, [29:05] the orchestration of the task is. [29:07] And then the environment which describes [29:10] what the place that the agent actually operates in. [29:14] So here, as Alex was talking about, [29:16] this can be any sort of arbitrary environment definition [29:19] but often is a Dockerfile to represent a virtual computer [29:24] that the agent is operating in. [29:26] And then oftentimes you want a solution [29:29] to see if your task is correctly specified. [29:33] We'll talk more about that after. …（另有 8 句）
- **页前语境**：[28:36] We wanted this to be portable across different [28:38] infrastructure and as flexible as possible [28:41] to express the whole wide world of possible tasks [28:45] that agents can do. [28:46] And then lastly, independence. [28:48] So tasks are self-contained, little packages. [28:52] So as we were talking about before [28:53] and you saw in the CAD example, [28:55] We have an instruction that's simply just the prompt.
- **页后语境**：（无）

**出现 3 · 31:59–32:41**（文本对齐）

- **本页讲解**：[31:59] This is pretty long. [32:00] So I'll just give like the brief overview, [32:03] but on the left is an instruction [32:06] before the task made it into terminal bench. [32:09] And then on the right is the instruction [32:11] after the task made it into terminal bench. [32:13] And just from a broad standpoint, [32:15] there is a bunch of repetition here. [32:18] There's a bunch of things which can be discovered [32:20] in the environment instead of explicitly told to the agent. [32:23] So for example, telling it the versions of software [32:26] in the environment, …（另有 5 句）
- **页前语境**：（无）
- **页后语境**：[32:43] of information necessary to complete the task and no more. [32:47] So after the instruction, [32:49] the next element is the environment. [32:52] and the environment is essentially the place [32:55] that is simulating the distribution that you care about [32:59] in which you. [33:00] the agents to complete these tasks in prod. So besides the prompt you put additional input

**出现 4 · 34:12–34:32**（文本对齐）

- **本页讲解**：[34:12] is often very important. [34:13] So people often think about, well, [34:16] what needs to be downloaded at runtime, [34:19] and then what can be baked in directly to the image [34:21] before you run the task. [34:24] Here's an example from TerminalBunch where the task is to reverse engineer this poster [34:32] given the input images.
- **页前语境**：[33:51] So every time you run the eval, the Internet will be different. [33:53] And then two, there's often opportunities for contamination. [33:59] And then three, there's a lot of safety questions. [34:01] So if your agent is writing on a German message board, [34:06] may not be the best thing. [34:08] And then reducing flakiness in the environment
- **页后语境**：[34:34] So you can imagine that you're at a company and someone has made some graphic at the [34:42] company and you have access to the company's raw assets, asset bank of images, but you [34:49] You only have the final rendered raster image,

**出现 5 · 34:53–36:22**（文本对齐）

- **本页讲解**：[34:49] You only have the final rendered raster image, [34:53] but you want to get the editable version of that image [34:56] so then you can update that graphic [34:58] and replace it wherever it was. [34:59] So in the original task, it was given just the assets [35:04] that are required to make the image, [35:05] but then to make the task more realistic and interesting. [35:10] In the updated version of the task, [35:13] we also added assets that are sort of distractors [35:17] that would feasibly be in the same asset pack, [35:21] but don't actually show up in the target image. [35:24] So making that a little harder for the agent. …（另有 20 句）
- **页前语境**：[34:32] given the input images. [34:34] So you can imagine that you're at a company and someone has made some graphic at the [34:42] company and you have access to the company's raw assets, asset bank of images, but you
- **页后语境**：（无）

**出现 6 · 48:32–50:27**（文本对齐）

- **本页讲解**：[48:32] What is this requirement map to and the instruction to the verifier and then this piece at the end here is? [48:41] Actually running a bunch of different type of agents on this task to observe the behavior within the task and see if there's anything broken [48:48] So the solution which is the Oracle agent running actual frontier agents and then red teaming the task trying to break it [48:55] And then of course you can use other agents to read these trajectories from these trials and see if there's anything interesting that shows that the task is broken. [49:05] What is an Oracle agent here? Is it given access to the solution? [49:11] The Oracle agent actually just is the solution here. So the agent, it's an agent but it's not a model-based agent. [49:18] It's just executing the solution.sh. [49:21] But you can have multiple solutions, and it is also an interesting idea of giving a solution to an agent and seeing [49:32] what it does with it. That's another type is giving a hint to an agent and [49:38] seeing what the minimal hint is for an agent to complete the task. It sort of gives you an idea of what the task [49:45] difficulty crux is. [49:47] Another quick question is the point of running this, like, for you to observe it and see how you should improve the task based on it? …（另有 6 句）
- **页前语境**：[48:12] So some of these tasks, [48:14] some of these checks might be static analysis, [48:17] which is programmatic. [48:18] You can check for misconfiguration. [48:21] Some of these checks might be [48:23] require a little bit more intelligence. [48:24] So when I was talking about this instruction [48:27] Verifier alignment that actually usually takes a lot of intelligence to figure out well
- **页后语境**：[50:28] So then you would get these sort of failed signals and you go back and operate it. [50:34] Actually running the agents and reading those trajectories can often find just interesting [50:40] things in general. [50:41] So an example would be that the package version that's installed in the environment doesn't

**出现 7 · 50:49–51:33**（文本对齐）

- **本页讲解**：[50:41] So an example would be that the package version that's installed in the environment doesn't [50:49] work for this particular task or something like that. [50:54] Or oftentimes what you usually find here is [50:57] the reason why you think the task is difficult [51:00] is different than the reason why the task [51:02] is actually difficult for agents. [51:05] So this like broken package [51:08] is obviously not like part of the difficulty, [51:12] it's not meant to be part of the difficulty of the task. [51:16] So for terminal bench, we've set up this process [51:19] where we have this task QA before the tasks go out, [51:24] but then just like software, …（另有 4 句）
- **页前语境**：[50:28] So then you would get these sort of failed signals and you go back and operate it. [50:34] Actually running the agents and reading those trajectories can often find just interesting [50:40] things in general.
- **页后语境**：[51:37] you'll see new behavior. [51:38] So a great example of this is new reward hacks. [51:43] So as they become more sophisticated, [51:45] they can do more unexpected things to get rewards. [51:48] And then as models become more powerful, [51:51] oftentimes they will be able to solve the task correctly,

**出现 8 · 51:56–52:18**（文本对齐）

- **本页讲解**：[51:56] but your verifier doesn't actually grade [51:59] their correct solution is correct, [52:01] even though before they might have just like [52:02] completely fallen over at our earlier stage. [52:05] So both for false negatives and reward hacks, [52:07] over time these are very useful signals [52:09] to then plug back into the task itself. [52:13] And then of course we've talked about infra [52:15] and task flakiness as oftentimes you'll see in a while [52:18] that maybe there's something that can be improved
- **页前语境**：[51:33] So as new models come out and they become more powerful, [51:37] you'll see new behavior. [51:38] So a great example of this is new reward hacks. [51:43] So as they become more sophisticated, [51:45] they can do more unexpected things to get rewards. [51:48] And then as models become more powerful, [51:51] oftentimes they will be able to solve the task correctly,
- **页后语境**：（无）

**出现 9 · 57:42–58:46**（文本对齐）

- **本页讲解**：[57:40] So they recently came up with Telecom, [57:42] which is essentially where the agents are [57:45] simulating humans at once. [57:48] But hardware is mostly OK, so it's [57:49] for all the instruction in the task. [57:52] And then how does hardware actually deal with the agent? [57:57] Are these where the agent is interacting with the human [58:00] or like the agent to get more information out of it [58:03] rather than specifying everything in the task? [58:06] Because that's kind of a real, worse scenario, [58:08] because agents are going to get more information [58:12] from the human and then do a task and then go back …（另有 11 句）
- **页前语境**：[57:18] is setting a good hill to climb and then making your agents better. Cool.
- **页后语境**：[58:47] We didn't talk about this, [58:48] but you can set up arbitrary environments [58:51] with multiple containers that are networked. [58:55] And this is just one example [58:57] of doing a more complex environment. [59:00] But if you want to add anything to that. [59:03] Does that answer your question?

### P44 — WRITING TASKS

页面图：`slides/p044.png`（本地）｜飞书图文版 P044

> 讲义文字（节选）：WRITING TASKS [What are you measuring? Are you measuring it correctly?] ALIGNING INSTRUCTION AND VERIFIER PREVENTING REWARD HACKING REALISTIC AND FAIR AND INTERESTING

**出现 1 · 30:03–31:59**（文本对齐）

- **本页讲解**：[30:03] So when it comes down to the task, [30:06] you wanna figure out what exactly are you measuring, [30:09] and then are you measuring it correctly, [30:11] which sounds extremely simple, [30:13] but it's non-trivial and companies get paid [30:17] thousands of dollars or tens of thousands of dollars [30:20] to do this correctly for a single task. [30:23] So the three main hard things to do in writing agent tasks [30:28] tasks are aligning the instruction and the verifier and preventing reward hacking, [30:34] which we'll talk more about in a little bit, [30:36] and then making the task realistic, fair, and interesting. [30:41] And this goes into the, …（另有 26 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P45 — INSTRUCTIONS

页面图：`slides/p045.png`（本地）｜飞书图文版 P045

> 讲义文字（节选）：INSTRUCTIONS [Depends on your goals, you may want to measure under different circumstances] FULLY SPECIFIED AS CONCISE AS POSSIBLE AS NATURAL AS POSSIBLE

- 视频中**未稳定命中**该页，讲义文字（节选）：INSTRUCTIONS [Depends on your goals, you may want to measure under different circumstances] FULLY SPECIFIED AS CONCISE AS POSSIBLE AS NATURAL AS POSSIBLE

### P46 — ORIGINAL

页面图：`slides/p046.png`（本地）｜飞书图文版 P046

> 讲义文字（节选）：ORIGINAL AFTER FEEDBACK

- 视频中**未稳定命中**该页，讲义文字（节选）：ORIGINAL AFTER FEEDBACK

### P47 — ENVIRONMENTS

页面图：`slides/p047.png`（本地）｜飞书图文版 P047

> 讲义文字（节选）：ENVIRONMENTS [Where the agent acts, simulating “prod” distribution as close as possible] ADDITIONAL INPUT (documents, code, state) ACTUAL SOFTWARE / SERVICES > MOCKS (multicontainer) AS OPEN WORLD AS POSSIBLE (internet has it’s tradeoffs) REDUCE FLAKINESS BY BAKING IN NETWORK DEPENDENCIES AS APPROPR

**出现 1 · 59:08–59:30**（文本对齐）

- **本页讲解**：[59:03] Does that answer your question? [59:08] the ability of the agent simulating the user. [59:10] So some of you need to construct the emails of the agent [59:14] with simulating the user, and then use that construct environment [59:18] where you are actually doing the data. [59:20] Yeah, I think it's a similar problem to the one [59:24] that you run into using agent as a judge, which is, [59:27] you're just introducing another point of randomness [59:30] and stochasticity and another model that you have to tune.
- **页前语境**：[58:47] We didn't talk about this, [58:48] but you can set up arbitrary environments [58:51] with multiple containers that are networked. [58:55] And this is just one example [58:57] of doing a more complex environment. [59:00] But if you want to add anything to that.
- **页后语境**：[59:34] So I think that, in general, there's [59:37] not really a silver bullet for this. [59:39] You could literally go build an eval for that agent. [59:41] I don't know what that eval would look like exactly, [59:44] but I think like humans and just really some model [59:47] that they trained to try to be better at simulating a user

**出现 2 · 61:00–61:41**（文本对齐）

- **本页讲解**：[61:00] As you were tapping into sort of the next bench [61:03] that you wanted to tell, [61:04] how do you think about being able to come up [61:08] with like very realistic environments [61:11] that truly reflect how people are working in the real world? [61:16] Yeah, it's a good question. [61:17] There's a lot you can do here. [61:20] So what dimensions of realism you choose to go after [61:26] basically determines how you can approach this. [61:28] So one way to chase this is to create messier environments. [61:34] So you could be modeling a user's laptop. [61:38] Let's say you're going for this cloud code use case. …（另有 1 句）
- **页前语境**：[60:40] bench I think it's much more like a data science task and then a software engineering task and [60:46] a debugging task and then a systems infrastructure task so it's much more diverse and not as much [60:53] pulled directly from like real world data.
- **页后语境**：[61:43] There's files scattered on the desktop and downloads [61:46] and different versions of things and all of that. [61:49] So that could be one simple way of just matching [61:54] the messiness of real world. [61:56] A sort of different way is maybe you want your agent

### P48 — ORIGINAL

页面图：`slides/p048.png`（本地）｜飞书图文版 P048

> 讲义文字（节选）：ORIGINAL AFTER FEEDBACK

- 视频中**未稳定命中**该页，讲义文字（节选）：ORIGINAL AFTER FEEDBACK

### P49 — VERIFIERS

页面图：`slides/p049.png`（本地）｜飞书图文版 P049

> 讲义文字（节选）：VERIFIERS [Outcome based classifiers on the state of the environment] CONFUSION MATRIX: FP/NP/TP/TN 1-1 MAPPING TO REQUIREMENTS IN THE INSTRUCTION PROGRAMMATIC CHECKS AGENT/LLM JUDGES

- 视频中**未稳定命中**该页，讲义文字（节选）：VERIFIERS [Outcome based classifiers on the state of the environment] CONFUSION MATRIX: FP/NP/TP/TN 1-1 MAPPING TO REQUIREMENTS IN THE INSTRUCTION PROGRAMMATIC CHECKS AGENT/LLM JUD

### P50 — （图示页）

页面图：`slides/p050.png`（本地）｜飞书图文版 P050

> 讲义文字（节选）：https://www.anthropic.com/research/demystifying-evals-for-ai-agents

- 视频中**未稳定命中**该页，讲义文字（节选）：https://www.anthropic.com/research/demystifying-evals-for-ai-agents

### P51 — REWARD HACKING

页面图：`slides/p051.png`（本地）｜飞书图文版 P051

> 讲义文字（节选）：REWARD HACKING LOCKED DOWN AGENT ENVIRONMENT VERIFIER ENVIRONMENT ISOLATION AGENT CODE EXECUTION ISOLATION VERIFIER ENV ARTIFACT TESTS AGENT ENV ARTIFACT

- 视频中**未稳定命中**该页，讲义文字（节选）：REWARD HACKING LOCKED DOWN AGENT ENVIRONMENT VERIFIER ENVIRONMENT ISOLATION AGENT CODE EXECUTION ISOLATION VERIFIER ENV ARTIFACT TESTS AGENT ENV ARTIFACT

### P52 — （无文字）

页面图：`slides/p052.png`（本地）｜飞书图文版 P052

> 讲义文字（节选）：

- 视频中**未稳定命中**该页，讲义文字（节选）：

### P53 — SOLUTION

页面图：`slides/p053.png`（本地）｜飞书图文版 P053

> 讲义文字（节选）：SOLUTION DEBUGGING YOUR VERIFIER AND ENVIRONMENT TRY TO MATCH THE ACTIONS AN AGENT WOULD TAKE (no hardcode)

- 视频中**未稳定命中**该页，讲义文字（节选）：SOLUTION DEBUGGING YOUR VERIFIER AND ENVIRONMENT TRY TO MATCH THE ACTIONS AN AGENT WOULD TAKE (no hardcode)

### P54 — （无文字）

页面图：`slides/p054.png`（本地）｜飞书图文版 P054

> 讲义文字（节选）：

- 视频中**未稳定命中**该页，讲义文字（节选）：

### P55 — （图示页）

页面图：`slides/p055.png`（本地）｜飞书图文版 P055

> 讲义文字（节选）：https://www.anthropic.com/research/demystifying-evals-for-ai-agents

- 视频中**未稳定命中**该页，讲义文字（节选）：https://www.anthropic.com/research/demystifying-evals-for-ai-agents

### P56 — EVAL INFRA

页面图：`slides/p056.png`（本地）｜飞书图文版 P056

> 讲义文字（节选）：EVAL INFRA RELIABLE (FAULT TOLERANT) REPRODUCIBLE  FAST (PARALLELIZE INDEPENDENT TRIALS)  PORTABILE (LOCAL AND CLOUD SANDBOXES)

- 视频中**未稳定命中**该页，讲义文字（节选）：EVAL INFRA RELIABLE (FAULT TOLERANT) REPRODUCIBLE  FAST (PARALLELIZE INDEPENDENT TRIALS)  PORTABILE (LOCAL AND CLOUD SANDBOXES)

### P57 — ROLLOUT INFRA

页面图：`slides/p057.png`（本地）｜飞书图文版 P057

> 讲义文字（节选）：ROLLOUT INFRA TEST / TRAIN / PROD

- 视频中**未稳定命中**该页，讲义文字（节选）：ROLLOUT INFRA TEST / TRAIN / PROD

### P58 — （图示页）

页面图：`slides/p058.png`（本地）｜飞书图文版 P058

> 讲义文字（节选）：https://www.anthropic.com/research/demystifying-evals-for-ai-agents

- 视频中**未稳定命中**该页，讲义文字（节选）：https://www.anthropic.com/research/demystifying-evals-for-ai-agents

### P59 — TASKS BREAK IN SUBTLE WAYS

页面图：`slides/p059.png`（本地）｜飞书图文版 P059

> 讲义文字（节选）：TASKS BREAK IN SUBTLE WAYS AVOID ANTI-PATTERNS TASK QA task static  checks agent  judge oracle agent frontier  agents cheat  agents agent judge on trajectories STATIC + AGENTIC CHECKS

**出现 1 · 63:34–63:54**（文本对齐）

- **本页讲解**：[63:34] of the object, how do you make sure you've got all these tasks? [63:38] Yeah, I think that a lot of this comes down to there's a certain amount you can do on [63:44] the infrastructure side and the framework and the tooling side and then there's a certain [63:48] amount that you just need from the person who understands the task that is being created.
- **页前语境**：[63:30] type of combinations that I'm wondering like how do you assess like kind of like the beauty
- **页后语境**：[63:54] So I think in general what we've seen building terminal bench is that this is not a very [64:00] scalable process and we're not going to be the ones who are creating the [64:04] benchmarks that dictate the frontier for the next 10 years and instead it's [64:08] better for us to spend our time building Harbor which puts the same tools that [64:13] we used when it was easy to build terminal bench into everybody's hands

**出现 2 · 64:17–64:39**（文本对齐）

- **本页讲解**：[64:17] who can then go and build the exact set of tasks that they specifically care [64:22] about that they deeply understand and they can take advantage of all of the [64:27] things that the tools do for you, which is helping you to run these things. [64:31] Also giving you a certain amount of like, uh, like linters and checks and things [64:35] like that for the creation process, as well as infrastructure that is hardened
- **页前语境**：[63:54] So I think in general what we've seen building terminal bench is that this is not a very [64:00] scalable process and we're not going to be the ones who are creating the [64:04] benchmarks that dictate the frontier for the next 10 years and instead it's [64:08] better for us to spend our time building Harbor which puts the same tools that [64:13] we used when it was easy to build terminal bench into everybody's hands
- **页后语境**：[64:39] against like reward hacking when you're actually running this stuff and [64:42] helps you parallelize to produce more stuff and then like tooling to help [64:45] you analyze the stuff that comes out the other side. [64:47] Um, but then they can also leverage the fact that they have like a very [64:51] narrow slice of things that they care about and they just want to build [64:55] an eval that represents that, and they deeply understand it, [64:59] and they don't actually, you know,

### P60 — CONTINUOUS BENCHMARKS

页面图：`slides/p060.png`（本地）｜飞书图文版 P060

> 讲义文字（节选）：CONTINUOUS BENCHMARKS CI/CD v1.1.0 tbench.ai ! benchmark  runs new tasks issues USAGE → BUG REPORTS FLAKINESS FALSE NEGATIVES NEW MODELS = NEW BEHAVIOR INFRA NOISE/COMPATIBILITY REWARD HACKING TASKS ARE SOFTWARE SOFTWARE HAS BUGS

**出现 1 · 67:07–67:28**（文本对齐）

- **本页讲解**：[67:07] So those are the sort of like immediate terms [67:09] for building a terminal bench five, [67:12] but who knows where, at what number, [67:16] we think it's like not as interesting [67:18] to build a new version, [67:20] but I think there's still some stuff to be done. [67:23] Your inspiration initially to join or storm, [67:27] because we heard a little bit, [67:28] But I wonder what did you think before contributing
- **页前语境**：[66:47] for this formulation. [66:49] Obviously, there's a huge distribution of things [66:52] that people do on the computers, [66:53] and this is extremely, extremely constrained [66:55] and small sample of that. [66:56] So just increasing coverage is one way, [66:59] but then also increasing the complexity of the environment [67:03] and how long horizon the tasks are is another dimension.
- **页后语境**：[67:32] such as significant benchmarks? [67:37] I mean, the thing is, I think if you just come in [67:40] and you try to do an unreasonable, [67:44] you try to do an unreasonably high quality

### P61 — regrade

页面图：`slides/p061.png`（本地）｜飞书图文版 P061

> 讲义文字（节选）：regrade rerun reuse (x+1,y,z) (x,y,z+1) (x,y+1,z) Agent Environment Verifier Metadata - Update documentation  - Fix oracle flakiness - Pin moving dependencies - Fix typo in prompt  - Fix overly-strict verifier  - Eliminate reward hacks - Re-tune a judge - Reduce verifier flakiness  - Adjust verifier

**出现 1 · 70:22–70:46**（文本对齐）

- **本页讲解**：[70:19] or if you actually have literally the file system, [70:22] which you can then take a copy of. [70:25] But even by observing someone doing the task correctly [70:29] or someone doing the task incorrectly, [70:31] it's like you have this one data point for your classifier. [70:35] And it's like to create a good verifier, [70:37] you actually wanna like imagine [70:38] all those different data points [70:40] and draw the right decision boundary. [70:42] So right now, people are creating synthetic data,
- **页前语境**：[70:02] which is the verifier is the hardest and most valuable part. [70:05] So from observation, you can usually get the instruction, [70:10] you can maybe get a partial snapshot [70:13] of what the environment is, [70:14] depends on if you're just recording someone
- **页后语境**：[70:47] but there's still pretty big issues with that. [70:51] So obviously depends on the type of task [70:53] and what you're doing. [70:54] But as Alex was talking about, [70:57] this job of the evaluator is probably the point [71:01] of highest leverage for people. [71:03] So if you're gonna spend like 100 calories of your brain,

**出现 2 · 71:08–71:30**（文本对齐）

- **本页讲解**：[71:08] probably your best like leverage in this new world [71:11] is to spend those calories on deciding [71:14] that decision boundary for the verifier. [71:16] Because then when you have this offline task, [71:19] all of this automated machinery can work against that [71:21] to hill climb towards that ability. [71:24] So for the time being, [71:27] it makes sense to try to do like a bit of both,
- **页前语境**：[70:47] but there's still pretty big issues with that. [70:51] So obviously depends on the type of task [70:53] and what you're doing. [70:54] But as Alex was talking about, [70:57] this job of the evaluator is probably the point [71:01] of highest leverage for people. [71:03] So if you're gonna spend like 100 calories of your brain,
- **页后语境**：[71:30] like try to capture some state in the world, [71:32] try to synthetically massage it into an offline eval, [71:35] but then have a person look at that verifier [71:38] and see if it's correct. [71:39] Because if you're running thousands of trials [71:41] against this one verifier, [71:43] that like little bit of human work [71:45] on improving the verifier [71:46] has just a ton of downstream impact.

### P62 — FULL RECEIPTS FOR EVERY ROW

页面图：`slides/p062.png`（本地）｜飞书图文版 P062

> 讲义文字（节选）：FULL RECEIPTS FOR EVERY ROW PER TRIAL TRAJECTORY, LOGS, ARTIFACTS, REWARDS RESULTS

**出现 1 · 65:00–65:22**（文本对齐）

- **本页讲解**：[65:00] they want it to get saturated, right? [65:02] Like they want this to get automated. [65:04] So if you have like one of those for every single industry [65:08] or every single feature of every single product, [65:10] like all of a sudden this starts to like become [65:13] like generalized model evaluation. [65:20] So my question, what is it gonna pass? [65:22] Your individual motivation and experience
- **页前语境**：[64:39] against like reward hacking when you're actually running this stuff and [64:42] helps you parallelize to produce more stuff and then like tooling to help [64:45] you analyze the stuff that comes out the other side. [64:47] Um, but then they can also leverage the fact that they have like a very [64:51] narrow slice of things that they care about and they just want to build [64:55] an eval that represents that, and they deeply understand it, [64:59] and they don't actually, you know,
- **页后语境**：[65:24] coming into the project, [65:26] of what you should do to have to come to this project. [65:30] I think I want to hear some stories about that. [65:33] And also, how many regions, region, [65:36] tournament of the intellectual order in 10 years? [65:39] Like 20, 36, right? [65:41] And I started talking a lot about what's your region

**出现 2 · 65:44–66:06**（文本对齐）

- **本页讲解**：[65:44] for a project in terms of pitch? [65:48] 10 years is a long time. [65:50] It's a good question. [65:54] I think that this formula, as people have pointed out, [66:00] is not representative of every single thing in the world. [66:04] So it is very, it's like neat and packaged.
- **页前语境**：[65:24] coming into the project, [65:26] of what you should do to have to come to this project. [65:30] I think I want to hear some stories about that. [65:33] And also, how many regions, region, [65:36] tournament of the intellectual order in 10 years? [65:39] Like 20, 36, right? [65:41] And I started talking a lot about what's your region
- **页后语境**：[66:06] It's like one specific thing and that's good by design [66:08] because you sort of wanna like have the cheapest [66:12] and smallest unit test to be able to test the capability. [66:16] But we're probably gonna, in 10 years, [66:19] we're gonna look back at this and be like, [66:21] this was so simple. [66:23] It's like sentiment classifications. [66:25] Like us looking back and being like,

### P63 — （图示页）

页面图：`slides/p063.png`（本地）｜飞书图文版 P063

> 讲义文字（节选）：https://www.anthropic.com/research/demystifying-evals-for-ai-agents

- 视频中**未稳定命中**该页，讲义文字（节选）：https://www.anthropic.com/research/demystifying-evals-for-ai-agents

### P64 — EVALUATING AGENTS

页面图：`slides/p064.png`（本地）｜飞书图文版 P064

> 讲义文字（节选）：EVALUATING AGENTS  TERMINAL-BENCH AND HARBOR ALEX SHAW AND RYAN MARTEN OCTOBER 26 2026 QUESTIONS

- 视频中**未稳定命中**该页，讲义文字（节选）：EVALUATING AGENTS  TERMINAL-BENCH AND HARBOR ALEX SHAW AND RYAN MARTEN OCTOBER 26 2026 QUESTIONS

## 无投影时段（讲者镜头 / 白板）

### 05:19–05:40（0.4 分钟）

[05:19] and produces some outcome or some output. [05:23] Okay, so this kind of, you saw the 1940s, 1950s, [05:28] Software engineering, as we know, today kind of came to be. [05:31] And then 70s and 80s, personal computers become super popular. [05:35] And this kind of continues for the first, like, 50 years-ish, maybe 60 years [05:40] of programming.

### 06:26–06:49（0.4 分钟）

[06:26] And then that kind of is like Google search, Google ads, a lot of recommender systems that [06:32] started to become popular. So like Netflix, Spotify, things like that. And this was the [06:37] first kind of shift into this inductive space. So you have the deductive starting from like [06:43] known principles and then deriving instructions from those to now inductive, which is saying

### 07:53–08:34（0.7 分钟）

[07:53] and it's a very linear development life cycle [07:56] where you kind of know what's happening as you write it [07:59] because you can understand the code. [08:01] And then for ML, on the other hand, [08:03] it's a very different development life cycle. [08:05] So you start with some objective, [08:07] which you want the model to be able to do, [08:10] and then you need some way of evaluating it, [08:12] and then you run some set of experiments. [08:14] So these are like ablations, [08:16] and then you can run some amount of optimization over that. [08:20] So that's like the optimization is almost analogous [08:23] to the implementation phase of the suite lifecycle [08:25] because that's where the program is actually [08:27] getting changed and updated. [08:29] And then unlike software engineering, [08:31] which is maybe more deterministic of a process [08:34] that's linear, the ML lifecycle is very iterative

### 08:56–09:58（1.0 分钟）

[08:53] by software engineers and it was deductive. [08:56] And then only in the maybe early 2000s and stuff, [08:59] you started to see this. [09:00] like a growing percentage of programs becoming models [09:05] that were learned deductively. [09:07] And then in like the late 20 teens, early 2020s, [09:10] you saw the beginning of this LLM type of, [09:14] which is kind of just like a subset of ML technically, [09:17] which is people saying, well, what if the inputs [09:19] and the outputs are just text [09:21] and we're just predicting the next token. [09:23] So we have like a ton of text on the internet, [09:25] which means we just have a massive labeled dataset [09:28] And they derived these things called the scaling laws, [09:30] which said like, with a sufficient amount of data [09:32] and compute, you can just see like, [09:34] increasingly better generalization and performance. [09:37] And then they also thought to themselves, [09:40] it's good if we train a really smart AI [09:43] and it's in English or it's a language model …（另有 6 句）

### 12:26–12:47（0.4 分钟）

[12:26] based on the tests. [12:27] Here's another quote from Francois Chollet, [12:31] the only person I think I've quoted who's still live today. [12:34] He's the creator of CARES and Arc AGI prize. [12:39] And he says, [12:40] agentic coding is a form of machine learning. [12:43] Generated code is best treated as a black box artifact [12:47] whose behavior and generalization should be managed

### 14:14–15:23（1.2 分钟）

[14:07] So here's like a 2020 program where you wrote this function, [14:14] extract phone number, and it's in charge of extracting phone numbers from text. [14:20] And if we ran this a million times, I think [14:24] we could all guess exactly what's gonna come out [14:26] the other side of this program, right? [14:29] But then, if we just do a quick little update [14:32] to the 2026 version of this program, [14:37] then we see like, okay, [14:38] we're not gonna do the regex anymore, [14:40] and so we're gonna make a GPT 5.5 call, [14:43] maybe we'll do a GPT 6 Astra call now. [14:46] And now I, so this program's better, strictly better, [14:51] right, because, well, not strictly, [14:52] but it is under most assessments better [14:55] because it will catch more types of phone numbers [14:58] than the program before, it's less brittle. [15:00] more generalized, but if I ran this a million times in a row on that exact input, I'm actually [15:07] not 100% confident that it's going to produce the same output every time. [15:13] It probably is close to 100% of the time because this is a super easy task, but we give these [15:18] models much, much harder tasks, and that makes it much, much more unpredictable.

### 18:21–18:45（0.4 分钟）

[18:15] there is an example of setting up an EC2 instance via the web [18:21] interface and then via the terminal. [18:24] So you can see the web interface takes a lot of clicks. [18:26] There's a lot of stuff going on. [18:28] And then via the terminal, it's a single command. [18:31] So you can imagine that language models are uniquely good at generating [18:36] these commands. [18:38] So terminal bench is a benchmark that has been out for over a year and a half.

### 20:54–22:02（1.1 分钟）

[20:51] and the original group that created it. [20:54] Yes, so I think it's too bad John isn't here today because [21:00] prior to creating terminal bench, [21:03] we actually spent me and other folks [21:05] at LOD Institute at the time, [21:08] spent like three months of the end of 2024, [21:13] creating this competition called the K Prize, [21:15] which was this $1 million prize [21:18] around a continuously updating version of suite bench. [21:21] So we spent a ton of time [21:23] inside the original suite bench code base, [21:25] which John programmed a lot of [21:26] um, to create this pipeline that would generate new tasks that we [21:31] could use to generate a dataset for the competition, um, [21:35] but then also a dataset once the competition ended so that we could kind of like [21:38] generate a new batch of data that we actually use as the test data [21:41] to evaluate the agents that people submitted. [21:44] Um, but in creating the K-Prize, uh, [21:47] we spent a lot of time looking at these sweet bench tasks and we started to ask questions like, [21:54] Um, you know, why does this have to be a GitHub repo? …（另有 2 句）

### 22:23–22:46（0.4 分钟）

[22:18] this competition at the end of 2024, we ran into Ludwig and Mike, who were [22:23] Ludwig, professor at Stanford at the time, [22:25] and then Mike was joining as a postdoc. [22:27] And Ludwig was obsessed with the terminal. [22:29] Actually, Andy was obsessed with the terminal as well. [22:32] Andy's the co-founder of Law Institute [22:34] and Perplexity and Databricks. [22:36] And they just both believed that the terminal, [22:40] as Ryan said, was this super powerful tool [22:42] that could kind of super sell every other tool

### 23:08–23:49（0.7 分钟）

[23:02] So the actual components of a task, so you have your instruction file, [23:08] which is just some thing that you might tell an agent to do. [23:12] And then you have your environment specification, which [23:15] in this example is a Docker file. [23:17] It can be like any infras code. [23:18] It just needs some way to spin up an environment for the agent [23:22] to interact with. [23:24] Usually, it's a Docker image. [23:26] And then you have a bunch of tests [23:28] at the bottom, which can either be unit tests, [23:32] like you see in this case, or it can be LLM as a judge [23:36] or agent as a judge. [23:37] So it's meant to be pretty flexible. [23:41] So this is just to give an idea of what a terminal bench task is. [23:45] This is a pretty simple one. [23:46] As you can tell, the instruction is simple. [23:48] The environment is simple.

### 26:01–26:22（0.4 分钟）

[26:01] So this is just to illustrate what's different now that we're [26:04] evaluating agent instead of just purely a language model call. [26:08] So obviously, um, [26:10] you have this additional element which is the environment in which the agent acts. [26:16] And you can see here that given a task prompt, [26:19] the agent is interacting with the environment and calling different tools.

### 28:36–28:58（0.4 分钟）

[28:32] and then put things in there and it gets added to the task. [28:36] We wanted this to be portable across different [28:38] infrastructure and as flexible as possible [28:41] to express the whole wide world of possible tasks [28:45] that agents can do. [28:46] And then lastly, independence. [28:48] So tasks are self-contained, little packages. [28:52] So as we were talking about before [28:53] and you saw in the CAD example, [28:55] We have an instruction that's simply just the prompt.

### 32:41–34:12（1.5 分钟）

[32:41] You want to really just provide the minimum amount [32:43] of information necessary to complete the task and no more. [32:47] So after the instruction, [32:49] the next element is the environment. [32:52] and the environment is essentially the place [32:55] that is simulating the distribution that you care about [32:59] in which you. [33:00] the agents to complete these tasks in prod. So besides the prompt you put additional input [33:07] in the environments just as documents or code or even states so there could be running processes [33:12] in the in the virtual computer. And then another point about environments is oftentimes people [33:19] will try to mock things to to pretend to be like some piece of software that exists in the world [33:26] But of course, you want your distribution to match as much as possible. [33:30] So using actual software and services is great. [33:34] And then lastly, there's this trade-off between keeping your environment as open as possible. [33:40] So for example, having access to the Internet or not. [33:44] But there's a lot of trade-offs there in that the Internet is a thing that is not static. [33:51] So every time you run the eval, the Internet will be different. [33:53] And then two, there's often opportunities for contamination. [33:59] And then three, there's a lot of safety questions. [34:01] So if your agent is writing on a German message board, …（另有 3 句）

### 34:32–34:53（0.3 分钟）

[34:32] given the input images. [34:34] So you can imagine that you're at a company and someone has made some graphic at the [34:42] company and you have access to the company's raw assets, asset bank of images, but you [34:49] You only have the final rendered raster image,

### 37:31–37:54（0.4 分钟）

[37:32] So it's either a pass or a fail. [37:34] You could of course create tasks that have verifiers [37:37] with some sort of continuous reward. [37:40] But for the purposes of this, [37:41] you can think about it as a classifier [37:43] and similar with classifiers, [37:45] when you're tuning classifiers, [37:46] you're thinking about false positives and false negatives. [37:51] And then you also wanna make sure

### 38:18–39:02（0.7 分钟）

[38:18] then the agents could actually provide a full solution [38:22] and get a reward of one and the same way the other way around. [38:29] And then as Alex was talking about, [38:30] there's multiple ways in which you can design verifiers. [38:33] So programmatic checks are reliable [38:37] and easy to think about, [38:40] but they're also limited in that things [38:44] which require more fuzzy subjective verification, [38:48] you often wanna use a language model judge. [38:50] So there's a little bit more about this here [38:53] and you can read about it in the blog, [38:55] but essentially you have these trade-offs [38:58] where you don't want. [39:00] really any stochasticity in your verifier. [39:02] So introducing a model-based verifier is this heavy trade-off.

### 39:24–40:15（0.8 分钟）

[39:24] So, uh, reward hacking is [39:31] the other big problem when designing verifiers which is agents getting rewarded for an outcome [39:42] which is not actually the expected outcome for the task. Obviously we've seen lots of examples [39:50] of reward hacking in the news recently and agents are getting more and more capable so [39:57] So preventing reward hacking is this game that is probably never ending, and at some [40:04] point actually you can expect that models can find arbitrary zero-day exploits in infrastructure,

### 41:42–42:26（0.7 分钟）

[41:42] which is, um, there are bugs in the lean kernel, [41:46] so tasks that required proving some things in [41:50] were able to be bypassed by exploiting these bugs. [41:54] One of the things I talked about was building [42:00] solution for this task. So, not all agent benchmarks need solutions, but they're [42:04] really useful tools to verify that your verifier works correctly and your [42:09] environment is configured correctly. And a solution isn't just meant to be this [42:14] hard-coded values that pass to the verifier. The solution [42:19] ideally should be something that executes in the environment and [42:22] actually interacts in the environment in somewhat of a similar way to the agent [42:26] to to both test the verifier in the environment. So a good example of a solution here is this task

### 42:47–43:31（0.7 分钟）

[42:47] rules in classical music composition which can be programmatically checked. And then the solution [42:56] into this in the task itself is not just a hard-coded composition. [43:01] So it's not just a bunch of notes, [43:03] it's actually a program itself, [43:06] which would be akin to something that the agent would write. [43:09] So this program here is back tracing algorithm. [43:13] So it, it looks at, [43:15] it starts at the beginning of the piece of the music and then it [43:18] tries out different combinations and if it breaks a rule, [43:21] then it goes backwards and then tries to rewrite that piece. [43:24] So this is a programmatic solver [43:28] which executes in the agent environment

### 43:53–46:04（2.2 分钟）

[43:48] And in the middle is mostly about the eval harness, [43:53] which is Harbor itself, and we'll go over that briefly. [43:57] So in terms of eval infrastructure, what is the goal? [44:01] Well, the goal is to have something which is reliable [44:04] so it doesn't break all the time, [44:06] it doesn't fall over, it's reproducible. [44:09] Because agents are stochastic, [44:13] there's already quite a lot of variance [44:14] in the outputs that you're going to see. [44:16] So ideally, you don't have variance from other sources [44:20] such as your infrastructure itself. [44:24] And then you want things to be fast. [44:27] So related to what you asked about [44:29] in terms of isolating trials, [44:31] you also get this benefit from having independent trials, [44:34] which is paralyzation. [44:36] So you can run as many trials as you can at the same time, [44:40] which gets you to your final, [44:41] and you've all resolved as quickly as possible. [44:43] And sometimes paralyzation is actually more tricky …（另有 30 句）

### 47:10–47:52（0.7 分钟）

[47:10] on task creation, which we'll talk about. [47:13] So this last section, eval maintenance is important [47:18] when thinking about building both terminal bench [47:21] but any arbitrary benchmark is that [47:25] these tasks are complex pieces of software. [47:28] So let me just go back to here. [47:32] This is a lot of code and all this code will have bugs in it. [47:36] So we should expect to have to maintain this similarly [47:41] that you'd have to maintain a software package. [47:49] And there's a lot that we try to do [47:52] in creating terminal bench.

### 48:12–48:32（0.3 分钟）

[48:10] that you run against every task. [48:12] So some of these tasks, [48:14] some of these checks might be static analysis, [48:17] which is programmatic. [48:18] You can check for misconfiguration. [48:21] Some of these checks might be [48:23] require a little bit more intelligence. [48:24] So when I was talking about this instruction [48:27] Verifier alignment that actually usually takes a lot of intelligence to figure out well [48:32] What is this requirement map to and the instruction to the verifier and then this piece at the end here is?

### 50:27–50:49（0.4 分钟）

[50:27] are in the verifier. [50:28] So then you would get these sort of failed signals and you go back and operate it. [50:34] Actually running the agents and reading those trajectories can often find just interesting [50:40] things in general. [50:41] So an example would be that the package version that's installed in the environment doesn't

### 51:33–51:56（0.4 分钟）

[51:33] So as new models come out and they become more powerful, [51:37] you'll see new behavior. [51:38] So a great example of this is new reward hacks. [51:43] So as they become more sophisticated, [51:45] they can do more unexpected things to get rewards. [51:48] And then as models become more powerful, [51:51] oftentimes they will be able to solve the task correctly,

### 52:39–55:40（3.0 分钟）

[52:34] but also sort of encapsulated and fast is cost [52:40] and using your resources as officially as possible. [52:43] So we've also devised this versioning system, [52:46] which is semantic versioning for tasks [52:49] based off of changes you've made in it. [52:51] So let's say you figure out there's an issue [52:53] in the Verifier from some run that you've [52:56] done on the benchmark. [52:58] Then you could go in, and you could just update the Verifier [53:02] and patch a reward hack. [53:03] And then you could take existing agent trials [53:06] and then just regrade those without having [53:08] to run the expensive part, which is actually [53:10] running the agents in the environment. [53:13] And similarly, there's task changes, [53:16] which don't require rerunning tasks on agents [53:19] that you've already run before. [53:20] So an example would be fixing an Oracle solution, [53:23] because the Oracle solution is independent [53:26] from any of the trials that you run. …（另有 41 句）

### 57:07–57:42（0.6 分钟）

[57:07] with harbor and terminal bench is to provide good tools to do offline automated evals which also [57:13] provides the tightest loop for hill climbing which is ultimately the goal of building an evaluation [57:18] is setting a good hill to climb and then making your agents better. Cool. [57:40] So they recently came up with Telecom,

### 58:46–59:08（0.4 分钟）

[58:42] which you're evaluating via ACP. [58:47] We didn't talk about this, [58:48] but you can set up arbitrary environments [58:51] with multiple containers that are networked. [58:55] And this is just one example [58:57] of doing a more complex environment. [59:00] But if you want to add anything to that. [59:03] Does that answer your question?

### 59:30–61:00（1.5 分钟）

[59:30] and stochasticity and another model that you have to tune. [59:34] So I think that, in general, there's [59:37] not really a silver bullet for this. [59:39] You could literally go build an eval for that agent. [59:41] I don't know what that eval would look like exactly, [59:44] but I think like humans and just really some model [59:47] that they trained to try to be better at simulating a user [59:50] that they use that in their training runs [59:52] to train an agent that's better at interacting [59:54] with the user. [59:55] So it's just like avals all the way down [59:57] and like training all the way down. [60:01] I have a question, how do you see the relationship between suite bench and the terminal bench? [60:07] Are they similar skills or do you think they will merge someday? [60:13] From a methodological perspective, suite bench is a subset of terminal bench. [60:19] So anything in suite bench can be represented as a task in terminal bench but not vice versa. [60:24] From an actual benchmark perspective, suite bench is much more software engineering focus [60:30] and I think you end up seeing agents use significantly more tokens in context just [60:35] because it's like real code bases with massive files and things like that whereas in terminal [60:40] bench I think it's much more like a data science task and then a software engineering task and …（另有 3 句）

### 61:41–63:34（1.9 分钟）

[61:41] And they have these huge file systems. [61:43] There's files scattered on the desktop and downloads [61:46] and different versions of things and all of that. [61:49] So that could be one simple way of just matching [61:54] the messiness of real world. [61:56] A sort of different way is maybe you want your agent [62:01] to operate within a production environment, [62:06] which is a bunch of microservices [62:09] that exist within a company. [62:10] And it's sort of this like sophisticated infrastructure [62:13] that's running around the agent. [62:15] And this is really sort of task dependent [62:20] and also benchmark dependent [62:23] on how you wanna tackle this. [62:25] But each one of these dimensions is sort of a challenge [62:29] for the task creator to think about. [62:32] But with Harbor, we've tried to make it [62:34] as expressive as possible. [62:36] So a task can hold an arbitrary file system, basically. [62:42] And then with mimicking infrastructure, …（另有 7 句）

### 63:54–64:17（0.4 分钟）

[63:48] amount that you just need from the person who understands the task that is being created. [63:54] So I think in general what we've seen building terminal bench is that this is not a very [64:00] scalable process and we're not going to be the ones who are creating the [64:04] benchmarks that dictate the frontier for the next 10 years and instead it's [64:08] better for us to spend our time building Harbor which puts the same tools that [64:13] we used when it was easy to build terminal bench into everybody's hands [64:17] who can then go and build the exact set of tasks that they specifically care

### 64:39–65:00（0.4 分钟）

[64:35] like that for the creation process, as well as infrastructure that is hardened [64:39] against like reward hacking when you're actually running this stuff and [64:42] helps you parallelize to produce more stuff and then like tooling to help [64:45] you analyze the stuff that comes out the other side. [64:47] Um, but then they can also leverage the fact that they have like a very [64:51] narrow slice of things that they care about and they just want to build [64:55] an eval that represents that, and they deeply understand it, [64:59] and they don't actually, you know, [65:00] they want it to get saturated, right?

### 65:22–65:44（0.4 分钟）

[65:22] Your individual motivation and experience [65:24] coming into the project, [65:26] of what you should do to have to come to this project. [65:30] I think I want to hear some stories about that. [65:33] And also, how many regions, region, [65:36] tournament of the intellectual order in 10 years? [65:39] Like 20, 36, right? [65:41] And I started talking a lot about what's your region [65:44] for a project in terms of pitch?

### 66:06–67:07（1.0 分钟）

[66:04] So it is very, it's like neat and packaged. [66:06] It's like one specific thing and that's good by design [66:08] because you sort of wanna like have the cheapest [66:12] and smallest unit test to be able to test the capability. [66:16] But we're probably gonna, in 10 years, [66:19] we're gonna look back at this and be like, [66:21] this was so simple. [66:23] It's like sentiment classifications. [66:25] Like us looking back and being like, [66:26] I can't believe that people like did their entire PhDs [66:28] Like, is this sentence positive or negative? [66:31] So, oh no. [66:37] So, but practically we're focused on what the next version [66:41] of terminal bench is, and there's still, [66:44] I think, a lot of gasoline left in the tank [66:47] for this formulation. [66:49] Obviously, there's a huge distribution of things [66:52] that people do on the computers, [66:53] and this is extremely, extremely constrained [66:55] and small sample of that. …（另有 4 句）

### 67:28–70:22（2.9 分钟）

[67:28] But I wonder what did you think before contributing [67:32] such as significant benchmarks? [67:37] I mean, the thing is, I think if you just come in [67:40] and you try to do an unreasonable, [67:44] you try to do an unreasonably high quality [67:48] implementation of some idea that maybe actually [67:51] isn't the most unique idea in the world, [67:53] but nobody else has thought it was reasonable enough [67:56] to put in that much work to make it like, [67:58] what does it look like to make it the most general task [68:01] you could possibly make and the most high quality, [68:03] like some quality bar that, you know, at the time [68:07] was unreasonable for other benchmarks to hold themselves to. [68:09] Like if you just try to push one or two dimensions [68:12] past the point where anybody else has pushed them, [68:15] then I think that that already does like a huge service [68:17] to the community as long as it's a dimension [68:20] people care about. [68:22] Yeah, I think I had come in, I did the Cape Prize, [68:25] so that was like the main thing that gave me context …（另有 42 句）

### 70:46–71:08（0.4 分钟）

[70:42] So right now, people are creating synthetic data, [70:47] but there's still pretty big issues with that. [70:51] So obviously depends on the type of task [70:53] and what you're doing. [70:54] But as Alex was talking about, [70:57] this job of the evaluator is probably the point [71:01] of highest leverage for people. [71:03] So if you're gonna spend like 100 calories of your brain, [71:08] probably your best like leverage in this new world

### 71:30–73:18（1.8 分钟）

[71:27] it makes sense to try to do like a bit of both, [71:30] like try to capture some state in the world, [71:32] try to synthetically massage it into an offline eval, [71:35] but then have a person look at that verifier [71:38] and see if it's correct. [71:39] Because if you're running thousands of trials [71:41] against this one verifier, [71:43] that like little bit of human work [71:45] on improving the verifier [71:46] has just a ton of downstream impact. [71:57] You mentioned that companies should report more than a member. [72:00] In that case, do they need to upload all the traces to the website? [72:06] I think that that would be the best thing. [72:09] Because so much interesting insight comes from being able to look at the traces. [72:15] So when we release terminal bench results, people from the community will look through [72:19] it and find these reward hacks or find these interesting behaviors. [72:25] is someone who even made a plot of the size of the artifact. [72:29] So the artifact is like the agent deliverable. [72:32] So for a lot of tasks, it's like, write this script. [72:35] And then they would plot the size of that piece of code …（另有 15 句）
