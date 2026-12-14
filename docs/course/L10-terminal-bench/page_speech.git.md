# L10 客座讲座：Terminal-Bench · 全页底稿（64 页逐页讲稿）

> 这是**全页底稿**，不是精讲章：每页一张讲义图、讲义原文，以及该页每次出现时的讲稿。
> 页前/页后只取相邻页面之间的空档，分别截断到 20s / 20s；ASR 原样保留，术语与数字需人工复核。
> 后续批注直接写在每页的“本页讲解”之后，不删原始对齐记录。

## 统计

<details>
<summary>展开统计指标</summary>

| 指标 | 值 |
| --- | --- |
| 讲义页数 | 64 |
| 命中页 / 未命中页 | 47 / 17 |
| 页面出现次数 | 64 |
| 剔除的低质量命中 | 0 |
| 无投影时段 | 24 段 / 39.0 分钟 |

</details>

## 页面索引

<details>
<summary>展开页标题索引表</summary>

| 页 | 标题 | 命中 | 首次出现 |
| --- | --- | --- | --- |
| P01 | EVALUATING AGENTS | 2 | 00:05 |
| P02 | The rise of software engineering | 1 | 01:20 |
| P03 | 1940s: write numeric instructions directly for | 1 | 01:24 |
| P04 | 48 83 C0 05 | 0 | — |
| P05 | Early 1950s: write assembly | 1 | 01:54 |
| P06 | add rax, 5 | 0 | — |
| P07 | Many programmers of the freewheeling | 1 | 02:19 |
| P08 | Late 1950s: write high level code | 1 | 02:47 |
| P09 | x += 5 | 0 | — |
| P10 | Computer programming is an exact science | 1 | 03:21 |
| P11 | Deductive technology creation | 1 | 04:59 |
| P12 | "FORTRAN should virtually eliminate coding | 1 | 04:26 |
| P13 | The rise of ML | 0 | — |
| P14 | （无文字） | 1 | 05:47 |
| P15 | Inductive technology creation | 3 | 06:26 |
| P16 | （无文字） | 2 | 07:26 |
| P17 | Software → ML → LLMs → Agents | 2 | 08:44 |
| P18 | My fondest dream is to someday build a | 1 | 10:42 |
| P19 | All digital technology development is | 1 | 11:16 |
| P20 | 1. Models (learned from data) | 2 | 11:42 |
| P21 | （无文字） | 1 | 12:29 |
| P22 | （无文字） | 2 | 13:21 |
| P23 | Rules vs. outputs as the source of truth | 1 | 13:54 |
| P24 | （无文字） | 1 | 14:03 |
| P25 | （无文字） | 1 | 14:29 |
| P26 | Specification → Evaluation | 1 | 15:23 |
| P27 | Specifier = Software Engineer | 1 | 15:46 |
| P28 | Evaluator = ? | 0 | — |
| P29 | What does training and test data look like for | 2 | 16:48 |
| P30 | Example: Terminal-Bench | 0 | — |
| P31 | insight | 1 | 17:46 |
| P32 | model cards | 1 | 18:37 |
| P33 | contributors | 1 | 19:25 |
| P34 | GitHub participants | 1 | 19:55 |
| P35 | 5k+ | 1 | 20:01 |
| P36 | 7M+ | 1 | 20:11 |
| P37 | First Terminal-Bench Commit (Jan ‘25) | 0 | — |
| P38 | INSTRUCTION.MD | 1 | 23:03 |
| P39 | ~ONE BENCHMARK | 1 | 24:12 |
| P40 | harbor | 1 | 24:52 |
| P41 | （图示页） | 0 | — |
| P42 | DEFINITIONS | 1 | 26:16 |
| P43 | AGENT AGNOSTIC | 3 | 27:54 |
| P44 | WRITING TASKS | 1 | 29:47 |
| P45 | INSTRUCTIONS | 1 | 31:07 |
| P46 | ORIGINAL | 1 | 31:58 |
| P47 | ENVIRONMENTS | 1 | 33:12 |
| P48 | ORIGINAL | 1 | 34:26 |
| P49 | VERIFIERS | 0 | — |
| P50 | （图示页） | 0 | — |
| P51 | REWARD HACKING | 1 | 40:44 |
| P52 | （无文字） | 1 | 41:38 |
| P53 | SOLUTION | 0 | — |
| P54 | （无文字） | 0 | — |
| P55 | （图示页） | 0 | — |
| P56 | EVAL INFRA | 0 | — |
| P57 | ROLLOUT INFRA | 0 | — |
| P58 | （图示页） | 0 | — |
| P59 | TASKS BREAK IN SUBTLE WAYS | 3 | 47:48 |
| P60 | CONTINUOUS BENCHMARKS | 2 | 51:15 |
| P61 | regrade | 2 | 52:43 |
| P62 | FULL RECEIPTS FOR EVERY ROW | 3 | 54:35 |
| P63 | （图示页） | 0 | — |
| P64 | EVALUATING AGENTS | 2 | 57:23 |

</details>

## 逐页对照

### P01 — EVALUATING AGENTS

页面图：`slides/p001.png`（本地）｜飞书图文版 P001

> 讲义文字（节选）：EVALUATING AGENTS  TERMINAL-BENCH AND HARBOR ALEX SHAW AND RYAN MARTEN OCTOBER 26 2026 CS 329Z

**出现 1 · 00:05–00:46**（文本对齐）

- **本页讲解**：[00:05] Our lecture today will be on terminal bench and we have Ryan Martin and Alex Shaw from the LOD Institute. [00:12] They created terminal bench together and it's a large effort and they led this effort. [00:18] So terminal bench, if you're unfamiliar, is one of the frontier evaluations for agents used today. [00:25] It evaluates agents in the terminal solving very, very long horizon hard tasks. [00:31] And they also created the Harbor framework for evaluating agents. [00:34] Um, so all of this will come together in your homework to, uh, where you'll be building [00:38] evals for agents, uh, building it on top of some of the stuff they've built in Harbor. [00:42] So I think we'll all learn a lot from them today. [00:44] I'm very excited to learn from them as well.
- **页前语境**：（无）
- **页后语境**：（无）

**出现 2 · 00:46–00:52**（画面相似度 0.99）

- **本页讲解**：[00:47] Okay. [00:47] So my name is Alex Shaw. [00:50] This is Ryan and, uh, we were invited to give a lecture today about terminal
- **页前语境**：（无）
- **页后语境**：[00:56] bench and Harbor, and you don't have to know what either of those are. [01:00] We'll describe it. [01:02] um, maybe you've seen terminal bench before and perhaps you've used Harbor. [01:07] But just in case you haven't, [01:10] we'll lay a very,

### P02 — The rise of software engineering

页面图：`slides/p002.png`（本地）｜飞书图文版 P002

> 讲义文字（节选）：The rise of software engineering

**出现 1 · 01:20–01:24**（画面相似度 0.96）

- **本页讲解**：[01:12] very basic foundation by going back in time all the way to the year 1940, [01:21] uh, which is the rise of software engineering.
- **页前语境**：[00:56] bench and Harbor, and you don't have to know what either of those are. [01:00] We'll describe it. [01:02] um, maybe you've seen terminal bench before and perhaps you've used Harbor. [01:07] But just in case you haven't, [01:10] we'll lay a very,
- **页后语境**：（无）

### P03 — 1940s: write numeric instructions directly for

页面图：`slides/p003.png`（本地）｜飞书图文版 P003

> 讲义文字（节选）：1940s: write numeric instructions directly for  the CPU

**出现 1 · 01:24–01:44**（画面相似度 0.96）

- **本页讲解**：[01:21] uh, which is the rise of software engineering. [01:24] So in the 1940s, [01:27] this is kind of where like the first computers were created, [01:31] and you could store like instruction sets and memory, [01:33] which meant you could- you could reprogram [01:36] a computer without having to physically change anything about it. [01:39] So the way that you program the computer was you would [01:41] write numeric instructions directly for the CPU.
- **页前语境**：（无）
- **页后语境**：[01:45] So it looks something like this. [01:46] Here's some like hexadecimal characters. [01:48] So of course, you know what this program does just by looking at that. [01:53] Um, and then a few years later,

### P04 — 48 83 C0 05

页面图：`slides/p004.png`（本地）｜飞书图文版 P004

> 讲义文字（节选）：48 83 C0 05

- 视频中**未稳定命中**该页，讲义文字（节选）：48 83 C0 05

### P05 — Early 1950s: write assembly

页面图：`slides/p005.png`（本地）｜飞书图文版 P005

> 讲义文字（节选）：Early 1950s: write assembly

**出现 1 · 01:54–02:06**（画面相似度 0.95）

- **本页讲解**：[01:53] Um, and then a few years later, [01:57] so maybe a decade later, uh, [01:59] people decided, hey, it's really complicated [02:02] to write programs like this. [02:03] How about we invent this thing called assembly language?
- **页前语境**：[01:41] write numeric instructions directly for the CPU. [01:45] So it looks something like this. [01:46] Here's some like hexadecimal characters. [01:48] So of course, you know what this program does just by looking at that.
- **页后语境**：[02:06] And now the program starts to look like this. [02:08] So still not the most readable, but I [02:11] think you start to get a somewhat better idea of what's [02:14] happening here. [02:16] And at the time, there were people who would look at this [02:18] and know exactly what it's doing.

### P06 — add rax, 5

页面图：`slides/p006.png`（本地）｜飞书图文版 P006

> 讲义文字（节选）：add rax, 5

- 视频中**未稳定命中**该页，讲义文字（节选）：add rax, 5

### P07 — Many programmers of the freewheeling

页面图：`slides/p007.png`（本地）｜飞书图文版 P007

> 讲义文字（节选）：Many programmers of the freewheeling  1950s began to regard themselves as  members of a priesthood guarding skills and  mysteries far too complex for ordinary  mortals. (John Backus)

**出现 1 · 02:19–02:42**（画面相似度 0.98）

- **本页讲解**：[02:18] and know exactly what it's doing. [02:21] There's a funny quote that I found while I was putting [02:24] these slides together from John Bacchus, who I think [02:27] is the person who created FORTRAN. [02:30] And it says many programmers of the freewheeling 1950s [02:33] began to regard themselves as members of a priesthood [02:36] guarding skills and mysteries [02:38] far too complex for ordinary mortals. [02:40] So vaguely reminiscent of some companies today,
- **页前语境**：[02:03] How about we invent this thing called assembly language? [02:06] And now the program starts to look like this. [02:08] So still not the most readable, but I [02:11] think you start to get a somewhat better idea of what's [02:14] happening here. [02:16] And at the time, there were people who would look at this
- **页后语境**：[02:44] I won't say who. [02:47] And then in the late 1950s,

### P08 — Late 1950s: write high level code

页面图：`slides/p008.png`（本地）｜飞书图文版 P008

> 讲义文字（节选）：Late 1950s: write high level code

**出现 1 · 02:47–02:54**（画面相似度 0.96）

- **本页讲解**：[02:47] And then in the late 1950s, [02:50] now people started to write high level code. [02:53] So this was mostly with the introduction of Fortran,
- **页前语境**：[02:40] So vaguely reminiscent of some companies today, [02:44] I won't say who.
- **页后语境**：[02:57] which was one of the first high level [02:58] programming languages. [03:01] you now have a program that looks like this. [03:03] So I think hopefully everybody in this room can understand this program. [03:07] Although in five years, [03:09] maybe people won't even understand this program because it will be as

### P09 — x += 5

页面图：`slides/p009.png`（本地）｜飞书图文版 P009

> 讲义文字（节选）：x += 5

- 视频中**未稳定命中**该页，讲义文字（节选）：x += 5

### P10 — Computer programming is an exact science

页面图：`slides/p010.png`（本地）｜飞书图文版 P010

> 讲义文字（节选）：Computer programming is an exact science  in that all the properties of a program and all  the consequences of executing it in any given  environment can, in principle, be found out  from the text of the program itself by means  of purely deductive reasoning. (C.A.R. (Tony) Hoare, An Axiomatic Basis

**出现 1 · 03:21–03:58**（画面相似度 0.98）

- **本页讲解**：[03:21] Here's a quote from the person who invented Quicksort, [03:27] and also I think invented null pointer references and says it's [03:30] his biggest mistake he's ever made in life. [03:34] He calls it his billion dollar mistake [03:36] was inventing the null pointer reference. [03:38] He says computer programming is an exact science [03:42] in that all the properties of a program [03:45] and all the consequences of executing it [03:48] in any given environment can, in principle, [03:51] be found out from the text of the program itself [03:53] by means of purely deductive reasoning. [03:56] So this is a very important attribute
- **页前语境**：[03:01] you now have a program that looks like this. [03:03] So I think hopefully everybody in this room can understand this program. [03:07] Although in five years, [03:09] maybe people won't even understand this program because it will be as [03:15] separated from the actual creation of technology as some of these programs are to us now.
- **页后语境**：[04:00] of traditional software engineering [04:02] that we're gonna talk about today [04:03] because actually a lot of digital technology creation today [04:07] is shifting away from this ability, [04:09] which is deductively creating software [04:14] that you can understand based on the legibility [04:17] of the rules of the software itself.

### P11 — Deductive technology creation

页面图：`slides/p011.png`（本地）｜飞书图文版 P011

> 讲义文字（节选）：Deductive technology creation Rules + Inputs → Outputs ● Humans write the rules (code) ● The program applies them to new inputs

**出现 1 · 04:59–05:21**（画面相似度 0.93）

- **本页讲解**：[04:58] so what this quote refers to, [05:00] it's essentially like you start with some axioms, right? [05:04] So maybe all of the fundamental basics [05:07] of a programming language, [05:08] and then you as the human specify these rules, [05:11] so these instruction sets for what the program does. [05:14] And then when you execute that based on some inputs, [05:17] then the program applies that [05:19] and produces some outcome or some output.
- **页前语境**：[04:37] And they even said that they thought [04:41] that the job role of a programmer [04:42] was gonna be like drastically minimized [04:45] and most programmers were gonna be out of a job. [04:47] So also very interesting cycles that you see in society. [04:56] For deductive technology creation,
- **页后语境**：[05:23] Okay, so this kind of, you saw the 1940s, 1950s, [05:28] Software engineering, as we know, today kind of came to be. [05:31] And then 70s and 80s, personal computers become super popular. [05:35] And this kind of continues for the first, like, 50 years-ish, maybe 60 years [05:40] of programming.

### P12 — "FORTRAN should virtually eliminate coding

页面图：`slides/p012.png`（本地）｜飞书图文版 P012

> 讲义文字（节选）："FORTRAN should virtually eliminate coding  and debugging." (IBM FORTRAN Preliminary Report, 1954)

**出现 1 · 04:26–04:33**（画面相似度 0.98）

- **本页讲解**：[04:26] Yes, when they wrote Fortran, they said, [04:27] Fortran should virtually eliminate coding and debugging. [04:31] And they thought that they were writing it [04:33] so that managers and non-technical people
- **页前语境**：[04:03] because actually a lot of digital technology creation today [04:07] is shifting away from this ability, [04:09] which is deductively creating software [04:14] that you can understand based on the legibility [04:17] of the rules of the software itself. [04:19] Oh, fun fact as well about Fortran is [04:22] when they wrote Fortran, [04:23] actually maybe I have the quote in here.
- **页后语境**：[04:36] could go start programming. [04:37] And they even said that they thought [04:41] that the job role of a programmer [04:42] was gonna be like drastically minimized [04:45] and most programmers were gonna be out of a job. [04:47] So also very interesting cycles that you see in society.

### P13 — The rise of ML

页面图：`slides/p013.png`（本地）｜飞书图文版 P013

> 讲义文字（节选）：The rise of ML

- 视频中**未稳定命中**该页，讲义文字（节选）：The rise of ML

### P14 — （无文字）

页面图：`slides/p014.png`（本地）｜飞书图文版 P014

> 讲义文字（节选）：

**出现 1 · 05:47–06:03**（画面相似度 0.98）

- **本页讲解**：[05:44] of a new type of technology creation, which is machine learning. [05:48] I have this snippet from an article here from Chris Anderson from 2008. [05:55] And he says, the end of theory, the data deluge, [05:57] makes the scientific method obsolete. [06:00] his argument that he makes in this article is that like there's these companies like Google and they
- **页前语境**：[05:23] Okay, so this kind of, you saw the 1940s, 1950s, [05:28] Software engineering, as we know, today kind of came to be. [05:31] And then 70s and 80s, personal computers become super popular. [05:35] And this kind of continues for the first, like, 50 years-ish, maybe 60 years [05:40] of programming. [05:41] But eventually, we do start to see this rise
- **页后语境**：[06:05] just have so much data that they don't even need a hypothesis. Like they can just throw all of the [06:11] data at some learning algorithm and that algorithm finds all of the correlations. They don't even [06:16] care if it's a causation as long as it has predictive power. They don't care what the [06:21] cause of that is, so why the inputs correspond to certain outputs. They only care that it works.

### P15 — Inductive technology creation

页面图：`slides/p015.png`（本地）｜飞书图文版 P015

> 讲义文字（节选）：Inductive technology creation Inputs + Outputs → Rules ● Humans provide examples (data + labels) ● Training infers the rules (the model)

**出现 1 · 06:26–06:54**（文本对齐）

- **本页讲解**：[06:26] And then that kind of is like Google search, Google ads, a lot of recommender systems that [06:32] started to become popular. So like Netflix, Spotify, things like that. And this was the [06:37] first kind of shift into this inductive space. So you have the deductive starting from like [06:43] known principles and then deriving instructions from those to now inductive, which is saying [06:49] instead of giving you rules as a way of producing a program, I'm going to give you inputs and
- **页前语境**：[06:05] just have so much data that they don't even need a hypothesis. Like they can just throw all of the [06:11] data at some learning algorithm and that algorithm finds all of the correlations. They don't even [06:16] care if it's a causation as long as it has predictive power. They don't care what the [06:21] cause of that is, so why the inputs correspond to certain outputs. They only care that it works.
- **页后语境**：[06:54] outputs and then you can use those inputs and outputs to [06:58] detect patterns that you can then use to guess what the rules of the system are. [07:04] And the way you know how good your guess is, [07:06] is by evaluating it on more types of inputs and outputs and seeing if it is [07:11] able to predict the outputs based on the inputs. [07:13] So the human role shifts,

**出现 2 · 06:49–07:04**（画面相似度 0.92）

- **本页讲解**：[06:49] instead of giving you rules as a way of producing a program, I'm going to give you inputs and [06:54] outputs and then you can use those inputs and outputs to [06:58] detect patterns that you can then use to guess what the rules of the system are. [07:04] And the way you know how good your guess is,
- **页前语境**：[06:26] And then that kind of is like Google search, Google ads, a lot of recommender systems that [06:32] started to become popular. So like Netflix, Spotify, things like that. And this was the [06:37] first kind of shift into this inductive space. So you have the deductive starting from like [06:43] known principles and then deriving instructions from those to now inductive, which is saying
- **页后语境**：[07:06] is by evaluating it on more types of inputs and outputs and seeing if it is [07:11] able to predict the outputs based on the inputs. [07:13] So the human role shifts,

**出现 3 · 07:15–07:26**（画面相似度 0.92）

- **本页讲解**：[07:13] So the human role shifts, [07:15] now you're kind of responsible for data labels, [07:18] maybe picking the learning algorithms, [07:20] and then training itself is just like [07:22] and fighting these rules and that's what the models are.
- **页前语境**：[07:04] And the way you know how good your guess is, [07:06] is by evaluating it on more types of inputs and outputs and seeing if it is [07:11] able to predict the outputs based on the inputs.
- **页后语境**：（无）

### P16 — （无文字）

页面图：`slides/p016.png`（本地）｜飞书图文版 P016

> 讲义文字（节选）：

**出现 1 · 07:26–08:44**（画面相似度 0.99）

- **本页讲解**：[07:22] and fighting these rules and that's what the models are. [07:27] So these two types of technology development, [07:30] even though they're similar in the sense [07:32] that you end up with some program [07:33] that takes in inputs and produces outputs, [07:36] the life cycle of how it's created [07:38] is actually very fundamentally different. [07:41] So for software engineering, which is deductive, [07:43] you start with your specifications, [07:45] so some design doc, maybe, [07:47] and then you have a person go and implement that, [07:50] you test it, and then eventually you deploy it. …（另有 21 句）
- **页前语境**：（无）
- **页后语境**：（无）

**出现 2 · 13:23–13:25**（画面相似度 0.99）

- **本页讲解**：[13:23] We had here it was SWE and ML
- **页前语境**：（无）
- **页后语境**：（无）

### P17 — Software → ML → LLMs → Agents

页面图：`slides/p017.png`（本地）｜飞书图文版 P017

> 讲义文字（节选）：Software → ML → LLMs → Agents

**出现 1 · 08:44–09:16**（画面相似度 0.95）

- **本页讲解**：[08:42] to a better result. [08:45] So we started with software and then for 50, 60, 70 years, [08:51] the majority of digital technology was created [08:53] by software engineers and it was deductive. [08:56] And then only in the maybe early 2000s and stuff, [08:59] you started to see this. [09:00] like a growing percentage of programs becoming models [09:05] that were learned deductively. [09:07] And then in like the late 20 teens, early 2020s, [09:10] you saw the beginning of this LLM type of, [09:14] which is kind of just like a subset of ML technically,
- **页前语境**：（无）
- **页后语境**：[09:17] which is people saying, well, what if the inputs [09:19] and the outputs are just text [09:21] and we're just predicting the next token. [09:23] So we have like a ton of text on the internet, [09:25] which means we just have a massive labeled dataset [09:28] And they derived these things called the scaling laws, [09:30] which said like, with a sufficient amount of data [09:32] and compute, you can just see like, [09:34] increasingly better generalization and performance.

**出现 2 · 10:00–10:07**（画面相似度 0.95）

- **本页讲解**：[09:58] which was very broadly adopted by now. [10:01] And then more recently, we see this shift to agents, [10:04] which is them saying, hey, what if we're not just producing text, [10:07] but what if when we produce text in a very specific pattern,
- **页前语境**：[09:40] it's good if we train a really smart AI [09:43] and it's in English or it's a language model [09:45] because we can understand it and it can understand us, [09:48] so it helps solve the alignment problem. [09:51] And then we saw these really good models [09:54] start to get released and then chat GPD [09:55] kind of productized it and made it famous.
- **页后语境**：[10:11] that actually gets translated by some program [10:14] into inputs for another program, or maybe even just another program [10:18] itself that gets executed. [10:19] So that's like a coding model generating a program [10:22] that the hardest then takes and executes on some sandbox or some computer. [10:27] And now we have the extreme of inductive software,

### P18 — My fondest dream is to someday build a

页面图：`slides/p018.png`（本地）｜飞书图文版 P018

> 讲义文字（节选）：My fondest dream is to someday build a  machine that really thinks, learns,  communicates with humans and manipulates  its environment in a fairly sophisticated way. (Claude Shannon)

**出现 1 · 10:42–11:07**（画面相似度 0.98）

- **本页讲解**：[10:39] but were just learned based on massive data sets. [10:43] And this is something that people were predicting for a long time. [10:47] So you have Claude Shannon, who, fun fact, [10:49] is the person who, anthropics Claude, is named after, [10:53] saying, my fondest dream. [10:54] And this is, I think, in the 1950s. [10:56] He says, my fondest dream is to someday build a machine [10:59] that really thinks, learns, communicates with humans, [11:02] and manipulates its environment in a fairly sophisticated way.
- **页前语境**：[10:19] So that's like a coding model generating a program [10:22] that the hardest then takes and executes on some sandbox or some computer. [10:27] And now we have the extreme of inductive software, [10:32] which is models that are just doing arbitrary things on computers [10:37] that were not programmed by people,
- **页后语境**：[11:08] So it feels like we really have come that far. [11:10] And in just the last few years, we're [11:12] starting to experience this vision of Claude Shannon.

### P19 — All digital technology development is

页面图：`slides/p019.png`（本地）｜飞书图文版 P019

> 讲义文字（节选）：All digital technology development is  becoming inductive

**出现 1 · 11:16–11:33**（画面相似度 0.97）

- **本页讲解**：[11:12] starting to experience this vision of Claude Shannon. [11:17] And then our thesis and what we're [11:21] going to be talking about with Terminal Bench and Harbor [11:23] is fundamentally built on this belief [11:27] that all digital technology development is slowly [11:30] going to become inductive, which means [11:33] that the role of a human in software creation
- **页前语境**：[11:02] and manipulates its environment in a fairly sophisticated way. [11:08] So it feels like we really have come that far. [11:10] And in just the last few years, we're
- **页后语境**：[11:36] is going to fundamentally change over the next few years [11:39] and decades. [11:42] And this is true for all three types of digital software

### P20 — 1. Models (learned from data)

页面图：`slides/p020.png`（本地）｜飞书图文版 P020

> 讲义文字（节选）：1. Models (learned from data) 2. Agents (developed via evaluation) 3. Software (generated by agents)

**出现 1 · 11:42–12:21**（画面相似度 0.98）

- **本页讲解**：[11:42] And this is true for all three types of digital software [11:45] that exist right now. [11:46] So models, of course, have always [11:47] been inductively learned from data. [11:50] Agents, as we've seen, people are starting to realize, [11:54] oh, I can't just program an agent and read the code [11:57] know what it's going to do, like the creator of Fortran said. [12:00] because now there's this stochastic piece of the code, [12:04] which is the model calls. [12:05] So now I'm developing agents via empirical evaluation. [12:09] So now agents are becoming this inductive piece of software [12:12] and then even software itself. …（另有 4 句）
- **页前语境**：[11:33] that the role of a human in software creation [11:36] is going to fundamentally change over the next few years [11:39] and decades.
- **页后语境**：[12:24] and test it and understand what it can do [12:26] based on the tests. [12:27] Here's another quote from Francois Chollet,

**出现 2 · 12:53–13:00**（画面相似度 0.98）

- **本页讲解**：[12:52] So he's kind of emphasizing point number three here, [12:55] which is that when you generate code, [12:57] I guess in theory you could go read all of it
- **页前语境**：（无）
- **页后语境**：[13:00] and then now it's becoming slightly more deductive [13:03] because you know what it's doing [13:04] and then you're inferring what it can do. [13:06] But he's saying like people are just gonna be generating [13:08] so much of this code that we should actually [13:10] stop inspecting the rules of the program [13:14] and start inspecting the outputs of the program [13:16] and just treat it as like this inductively created artifact.

### P21 — （无文字）

页面图：`slides/p021.png`（本地）｜飞书图文版 P021

> 讲义文字（节选）：

**出现 1 · 12:29–12:53**（画面相似度 0.98）

- **本页讲解**：[12:27] Here's another quote from Francois Chollet, [12:31] the only person I think I've quoted who's still live today. [12:34] He's the creator of CARES and Arc AGI prize. [12:39] And he says, [12:40] agentic coding is a form of machine learning. [12:43] Generated code is best treated as a black box artifact [12:47] whose behavior and generalization should be managed [12:49] via empirical evaluation like with any MO model. [12:52] So he's kind of emphasizing point number three here,
- **页前语境**：[12:20] that we have to generate different variants of [12:24] and test it and understand what it can do [12:26] based on the tests.
- **页后语境**：（无）

### P22 — （无文字）

页面图：`slides/p022.png`（本地）｜飞书图文版 P022

> 讲义文字（节选）：

**出现 1 · 13:21–13:23**（画面相似度 0.99）

- **本页讲解**：[13:16] and just treat it as like this inductively created artifact. [13:21] So we can update our chart, right? [13:23] We had here it was SWE and ML
- **页前语境**：[13:00] and then now it's becoming slightly more deductive [13:03] because you know what it's doing [13:04] and then you're inferring what it can do. [13:06] But he's saying like people are just gonna be generating [13:08] so much of this code that we should actually [13:10] stop inspecting the rules of the program [13:14] and start inspecting the outputs of the program
- **页后语境**：（无）

**出现 2 · 13:25–13:43**（画面相似度 0.99）

- **本页讲解**：[13:23] We had here it was SWE and ML [13:26] And now we're saying like old sweet life cycle, [13:29] which is becoming less and less common. [13:32] And then the new just digital technology [13:35] development life cycle, which is you start [13:38] with your objective, your evaluation, your experiments [13:40] and your optimization, and then you iterate.
- **页前语境**：（无）
- **页后语境**：[13:44] So, and this brings us to like, [13:46] what is the source of truth now for these programs? [13:49] Like where can we go to understand [13:52] what these programs can and cannot do?

### P23 — Rules vs. outputs as the source of truth

页面图：`slides/p023.png`（本地）｜飞书图文版 P023

> 讲义文字（节选）：Rules vs. outputs as the source of truth

**出现 1 · 13:54–14:03**（画面相似度 0.96）

- **本页讲解**：[13:52] what these programs can and cannot do? [13:55] We can't really go and do what the Fortran creator said, [13:59] which is to inspect the rules, so now outputs become the source of truth.
- **页前语境**：[13:40] and your optimization, and then you iterate. [13:44] So, and this brings us to like, [13:46] what is the source of truth now for these programs? [13:49] Like where can we go to understand
- **页后语境**：（无）

### P24 — （无文字）

页面图：`slides/p024.png`（本地）｜飞书图文版 P024

> 讲义文字（节选）：

**出现 1 · 14:03–14:29**（画面相似度 1.00）

- **本页讲解**：[13:59] which is to inspect the rules, so now outputs become the source of truth. [14:05] And here's just a quick example of that. [14:07] So here's like a 2020 program where you wrote this function, [14:14] extract phone number, and it's in charge of extracting phone numbers from text. [14:20] And if we ran this a million times, I think [14:24] we could all guess exactly what's gonna come out [14:26] the other side of this program, right? [14:29] But then, if we just do a quick little update
- **页前语境**：（无）
- **页后语境**：（无）

### P25 — （无文字）

页面图：`slides/p025.png`（本地）｜飞书图文版 P025

> 讲义文字（节选）：

**出现 1 · 14:29–14:53**（画面相似度 0.99）

- **本页讲解**：[14:29] But then, if we just do a quick little update [14:32] to the 2026 version of this program, [14:37] then we see like, okay, [14:38] we're not gonna do the regex anymore, [14:40] and so we're gonna make a GPT 5.5 call, [14:43] maybe we'll do a GPT 6 Astra call now. [14:46] And now I, so this program's better, strictly better, [14:51] right, because, well, not strictly, [14:52] but it is under most assessments better
- **页前语境**：（无）
- **页后语境**：[14:55] because it will catch more types of phone numbers [14:58] than the program before, it's less brittle. [15:00] more generalized, but if I ran this a million times in a row on that exact input, I'm actually [15:07] not 100% confident that it's going to produce the same output every time. [15:13] It probably is close to 100% of the time because this is a super easy task, but we give these

### P26 — Specification → Evaluation

页面图：`slides/p026.png`（本地）｜飞书图文版 P026

> 讲义文字（节选）：Specification → Evaluation

**出现 1 · 15:23–15:39**（画面相似度 0.95）

- **本页讲解**：[15:18] models much, much harder tasks, and that makes it much, much more unpredictable. [15:23] So the role of people in creating technology and the development lifecycle is kind of [15:31] of shifting maybe a little bit away from specification [15:34] or implementation and towards evaluation. [15:37] So your ability to evaluate what the technology can do
- **页前语境**：[15:00] more generalized, but if I ran this a million times in a row on that exact input, I'm actually [15:07] not 100% confident that it's going to produce the same output every time. [15:13] It probably is close to 100% of the time because this is a super easy task, but we give these
- **页后语境**：[15:41] based on what was created by models. [15:45] So if you wanna draw the analogs,

### P27 — Specifier = Software Engineer

页面图：`slides/p027.png`（本地）｜飞书图文版 P027

> 讲义文字（节选）：Specifier = Software Engineer

**出现 1 · 15:46–15:57**（画面相似度 0.96）

- **本页讲解**：[15:45] So if you wanna draw the analogs, [15:48] it's like the specifier of the past [15:50] was just the software engineer. [15:52] So specification created this like massive job category [15:55] where I think GitHub's slogan was,
- **页前语境**：[15:37] So your ability to evaluate what the technology can do [15:41] based on what was created by models.
- **页后语境**：[15:58] every company is a software company. [16:00] So in other words, every company in the world [16:02] had people who were writing software [16:04] and were these specifiers. [16:07] And then the question is like, [16:08] well, who are the evaluators? [16:10] Like, what is this new category of role gonna be? [16:14] Or is it just, you know, existing categories [16:16] that kind of adopt new development methods?

### P28 — Evaluator = ?

页面图：`slides/p028.png`（本地）｜飞书图文版 P028

> 讲义文字（节选）：Evaluator = ?

- 视频中**未稳定命中**该页，讲义文字（节选）：Evaluator = ?

### P29 — What does training and test data look like for

页面图：`slides/p029.png`（本地）｜飞书图文版 P029

> 讲义文字（节选）：What does training and test data look like for  agents?

**出现 1 · 16:48–17:06**（文本对齐）

- **本页讲解**：[16:48] it's pretty easy to imagine what the training data [16:51] looks like and what the test data looks like [16:54] because it's probably just like some tabular [16:56] numerical data. [16:58] But when I start to say like, oh, let's automate front office, [17:02] desk work at a dental practice, all of a sudden, [17:06] now you're like, wait, what does that training data look like?
- **页前语境**：[16:28] to create the right tools for it. [16:29] they're trying to create the right systems in place [16:33] and the right roles and everything. [16:35] So that's what Ryan and I wanted to talk about today. [16:39] And then maybe the last note I'll leave you guys on [16:40] before I hand it over to Ryan is, [16:43] I think if I were to tell you like, [16:44] oh, let's train a machine learning model [16:46] that predicts housing prices,
- **页后语境**：[17:09] What does that evaluation data look like? [17:12] And that's where I think Harbor and some of these tools [17:14] that we've been building come into the mix. [17:16] So I'll hand over to Ryan next. [17:19] OK, so Alex provided us with the broad philosophical overview [17:25] of the shift in development from traditional software to ML and now agents.

**出现 2 · 17:05–17:12**（画面相似度 0.96）

- **本页讲解**：[17:02] desk work at a dental practice, all of a sudden, [17:06] now you're like, wait, what does that training data look like? [17:09] What does that evaluation data look like? [17:12] And that's where I think Harbor and some of these tools
- **页前语境**：[16:44] oh, let's train a machine learning model [16:46] that predicts housing prices, [16:48] it's pretty easy to imagine what the training data [16:51] looks like and what the test data looks like [16:54] because it's probably just like some tabular [16:56] numerical data. [16:58] But when I start to say like, oh, let's automate front office,
- **页后语境**：[17:14] that we've been building come into the mix. [17:16] So I'll hand over to Ryan next. [17:19] OK, so Alex provided us with the broad philosophical overview [17:25] of the shift in development from traditional software to ML and now agents.

### P30 — Example: Terminal-Bench

页面图：`slides/p030.png`（本地）｜飞书图文版 P030

> 讲义文字（节选）：Example: Terminal-Bench

- 视频中**未稳定命中**该页，讲义文字（节选）：Example: Terminal-Bench

### P31 — insight

页面图：`slides/p031.png`（本地）｜飞书图文版 P031

> 讲义文字（节选）：1 insight aws ec2 run-instances \     --image-id ami-0abcdef1234567890 \  --instance-type t2.micro \      --key-name my-key \      --security-groups ssh-access \      --associate-public-ip-address vs bash is the one tool to rule them all

**出现 1 · 17:46–18:30**（画面相似度 0.97）

- **本页讲解**：[17:46] So the insight for terminal bench really boils down to a very, [17:51] a very simple thing, which is Bash is the one tool to rule them all. [17:56] So Bash is a very efficient way with interacting with a computer language. [18:00] models take text as input and output, [18:03] and the terminal is just text-based. [18:07] And you can call arbitrary programs from the terminal [18:11] and execute arbitrary code. [18:12] So you can see here in the bottom, [18:15] there is an example of setting up an EC2 instance via the web [18:21] interface and then via the terminal. [18:24] So you can see the web interface takes a lot of clicks. [18:26] There's a lot of stuff going on. …（另有 1 句）
- **页前语境**：[17:25] of the shift in development from traditional software to ML and now agents. [17:32] So I'm going to talk about terminal bench in Harbor, [17:36] which is actually the instantiation of this philosophy into a benchmark, [17:41] and then Harbor is tools to build benchmarks.
- **页后语境**：[18:31] So you can imagine that language models are uniquely good at generating [18:36] these commands.

### P32 — model cards

页面图：`slides/p032.png`（本地）｜飞书图文版 P032

> 讲义文字（节选）：64 model cards

**出现 1 · 18:37–19:25**（画面相似度 0.99）

- **本页讲解**：[18:36] these commands. [18:38] So terminal bench is a benchmark that has been out for over a year and a half. [18:45] And you can see here that these are a bunch of different benchmarks [18:51] that appear on model cards. [18:53] And then for every square, every column is a different model release. [18:58] and every square represents how prominently [19:01] that benchmark was represented in that model release. [19:04] So the dark square means it got like a big headline figure [19:08] and then a gray square means that it was in the main chart, [19:13] the model card, and then a light gray square means [19:15] that it was in the system card. [19:17] And you can see terminal benches here at the top. …（另有 2 句）
- **页前语境**：[18:28] And then via the terminal, it's a single command. [18:31] So you can imagine that language models are uniquely good at generating
- **页后语境**：（无）

### P33 — contributors

页面图：`slides/p033.png`（本地）｜飞书图文版 P033

> 讲义文字（节选）：171 contributors

**出现 1 · 19:25–19:36**（画面相似度 0.99）

- **本页讲解**：[19:21] and measuring agent capabilities. [19:26] Terminal bench was also created by a large group [19:29] of people in the open source community, [19:32] so over 171 contributors. [19:35] And this is reflected in this core insight
- **页前语境**：（无）
- **页后语境**：[19:39] of agents are good at using terminals [19:43] to get stuff done on the computer. [19:44] Well, getting stuff done on the computer is extremely broad. [19:47] So we source tasks from a very broad group [19:50] of people in the community [19:52] to get as many diverse problems as possible.

### P34 — GitHub participants

页面图：`slides/p034.png`（本地）｜飞书图文版 P034

> 讲义文字（节选）：GitHub participants 1k+

**出现 1 · 19:55–20:01**（画面相似度 0.98）

- **本页讲解**：[19:52] to get as many diverse problems as possible. [19:56] And then even more people participated [19:58] in reviewing and finding issues. [19:59] So this is a huge community project.
- **页前语境**：[19:35] And this is reflected in this core insight [19:39] of agents are good at using terminals [19:43] to get stuff done on the computer. [19:44] Well, getting stuff done on the computer is extremely broad. [19:47] So we source tasks from a very broad group [19:50] of people in the community
- **页后语境**：（无）

### P35 — 5k+

页面图：`slides/p035.png`（本地）｜飞书图文版 P035

> 讲义文字（节选）：5k+ Discord Community Members

**出现 1 · 20:01–20:11**（画面相似度 0.98）

- **本页讲解**：[19:59] So this is a huge community project. [20:03] Similarly, there's about a bunch of people [20:05] on Discord and a bunch of offshoot projects, [20:07] terminal bench shines, open thoughts, agent, and so forth.
- **页前语境**：（无）
- **页后语境**：（无）

### P36 — 7M+

页面图：`slides/p036.png`（本地）｜飞书图文版 P036

> 讲义文字（节选）：7M+ benchmark runs

**出现 1 · 20:11–20:27**（画面相似度 0.99）

- **本页讲解**：[20:07] terminal bench shines, open thoughts, agent, and so forth. [20:12] And then terminal bench has been run over seven million times. [20:16] So you can see that the utility of this benchmark [20:21] is high not only at the final stages of development [20:24] where you're releasing a model and seeing what it can do, [20:27] But also, intermediate, every checkpoint that you're training,
- **页前语境**：（无）
- **页后语境**：[20:30] and then people who are developing harnesses, [20:33] people also want to evaluate that. [20:37] So there's a lot of different uses [20:39] for the terminal bench benchmark. [20:41] Okay, so actually going back to the start, [20:44] maybe Alex can talk about the origins of terminal bench

### P37 — First Terminal-Bench Commit (Jan ‘25)

页面图：`slides/p037.png`（本地）｜飞书图文版 P037

> 讲义文字（节选）：First Terminal-Bench Commit (Jan ‘25) Claude Code Released (Feb ‘25)

- 视频中**未稳定命中**该页，讲义文字（节选）：First Terminal-Bench Commit (Jan ‘25) Claude Code Released (Feb ‘25)

### P38 — INSTRUCTION.MD

页面图：`slides/p038.png`（本地）｜飞书图文版 P038

> 讲义文字（节选）：INSTRUCTION.MD I'd like you to output a STEP file in /app/out.step which contains  the object described by the 2d schematic in /app/schematic.png. ENVIRONMENT/DOCKERFILE FROM python:3.12-slim COPY schematic.png /app/schematic.png TEST/TEST_OUTPUTS.PY assert valid_step_file() assert watertight() asse

**出现 1 · 23:03–23:52**（画面相似度 0.96）

- **本页讲解**：[23:02] So the actual components of a task, so you have your instruction file, [23:08] which is just some thing that you might tell an agent to do. [23:12] And then you have your environment specification, which [23:15] in this example is a Docker file. [23:17] It can be like any infras code. [23:18] It just needs some way to spin up an environment for the agent [23:22] to interact with. [23:24] Usually, it's a Docker image. [23:26] And then you have a bunch of tests [23:28] at the bottom, which can either be unit tests, [23:32] like you see in this case, or it can be LLM as a judge [23:36] or agent as a judge. …（另有 7 句）
- **页前语境**：[22:42] that could kind of super sell every other tool [22:46] that you might want for a computer. [22:47] So the combination of all of those insights [22:50] of wanting a new benchmark, [22:51] wanting to test terminal capabilities, wanting to generalize [22:54] what a task on a computer has led to what terminal bench is today. [22:58] And that was shortly before cloud code was released in February.
- **页后语境**：[23:54] but on all different disciplines, [23:57] this is sort of like CAD design related. [24:00] There's tasks, obviously computer programming, networking, security, biology, chemistry, music, graphic design. [24:09] So terminal bench, the broad idea of terminal bench is to measure agents doing things on a computer.

### P39 — ~ONE BENCHMARK

页面图：`slides/p039.png`（本地）｜飞书图文版 P039

> 讲义文字（节选）：~ONE BENCHMARK WE MAKE THE EVAL LESSONS TBENCH harbor ENABLE MILLIONS OF BENCHMARKS YOU MAKE THE EVAL TOOLS

**出现 1 · 24:12–24:54**（画面相似度 1.00）

- **本页讲解**：[24:09] So terminal bench, the broad idea of terminal bench is to measure agents doing things on a computer. [24:18] And then what we mainly want to talk about today is how to actually do that evaluation. [24:24] So what is the proper way to measure agents? [24:28] And terminal bench is the benchmark and the data set, [24:33] and Harbor is our eval formulation and infrastructure. [24:38] So everything we talk about will sort of be formalized [24:43] by Harbor and then we'll take examples from terminal bench. [24:47] And in building Harbor, we took all the lessons [24:50] from building terminal bench and then turned them [24:53] into tools so everyone could get the best practices
- **页前语境**：[23:52] The benchmark looks like a bunch of these things, [23:54] but on all different disciplines, [23:57] this is sort of like CAD design related. [24:00] There's tasks, obviously computer programming, networking, security, biology, chemistry, music, graphic design.
- **页后语境**：[24:56] of building agent evaluations [24:58] without having to recreate the infrastructure [25:00] every single time. [25:02] So this is going back to what Alex was talking about, [25:05] this big shift between the way people built things before [25:09] and the way that people build things now. [25:11] So at a very high level, [25:12] Harbor is a set of tools for eval-driven development.

### P40 — harbor

页面图：`slides/p040.png`（本地）｜飞书图文版 P040

> 讲义文字（节选）：harbor TOOLS FOR EVAL-DRIVEN DEVELOPMENT [BEFORE] TRADITIONAL SOFTWARE [NOW] AGENTIC WORLD harborframework.com CODE AS SOURCE OF TRUTH EVALS AS SOURCE OF TRUTH STOCHASTIC DETERMINISTIC EMPIRICAL DEDUCTIVE SOFTWARE IS HANDCRAFTED SOFTWARE IS LEARNED UNDERSTAND AND IMPROVE AGENTS

**出现 1 · 24:52–25:50**（文本对齐）

- **本页讲解**：[24:50] from building terminal bench and then turned them [24:53] into tools so everyone could get the best practices [24:56] of building agent evaluations [24:58] without having to recreate the infrastructure [25:00] every single time. [25:02] So this is going back to what Alex was talking about, [25:05] this big shift between the way people built things before [25:09] and the way that people build things now. [25:11] So at a very high level, [25:12] Harbor is a set of tools for eval-driven development. [25:16] And the goal is to understand and improve agents. [25:20] Because of everything that Alex talked about, …（另有 7 句）
- **页前语境**：[24:28] And terminal bench is the benchmark and the data set, [24:33] and Harbor is our eval formulation and infrastructure. [24:38] So everything we talk about will sort of be formalized [24:43] by Harbor and then we'll take examples from terminal bench. [24:47] And in building Harbor, we took all the lessons
- **页后语境**：[25:53] which is called Demystifying Evals for AI Agents. [25:56] And we'll just walk through, um, [25:58] sort of the fundamentals of doing agent evals. [26:01] So this is just to illustrate what's different now that we're [26:04] evaluating agent instead of just purely a language model call. [26:08] So obviously, um,

### P41 — （图示页）

页面图：`slides/p041.png`（本地）｜飞书图文版 P041

> 讲义文字（节选）：https://www.anthropic.com/research/demystifying-evals-for-ai-agents

- 视频中**未稳定命中**该页，讲义文字（节选）：https://www.anthropic.com/research/demystifying-evals-for-ai-agents

### P42 — DEFINITIONS

页面图：`slides/p042.png`（本地）｜飞书图文版 P042

> 讲义文字（节选）：DEFINITIONS TASK // single test with defined inputs and success criteria TRIAL // attempt at a task BENCHMARK [EVALUATION SUITE] // task set measuring specific capabilities VERIFIER [GRADER] // logic that scores agent’s performance TRAJECTORY [TRACE] [TRANSCRIPT] // complete record of a trial EVALUA

**出现 1 · 26:16–27:54**（文本对齐）

- **本页讲解**：[26:16] And you can see here that given a task prompt, [26:19] the agent is interacting with the environment and calling different tools. [26:22] And then you can see that the grading logic is a little bit more complicated, [26:26] instead of just string matching, [26:28] there's actually some logic that needs to be executed. [26:32] So at a very, very high level, [26:33] when you shift from single model calls to agent evaluations, [26:37] there's an explosion of these problems [26:38] that you need to deal with. [26:40] Okay, and then here is just a very standard set [26:43] of definitions, so we make sure that we're all [26:45] on the same page as we're talking through this. …（另有 19 句）
- **页前语境**：[25:56] And we'll just walk through, um, [25:58] sort of the fundamentals of doing agent evals. [26:01] So this is just to illustrate what's different now that we're [26:04] evaluating agent instead of just purely a language model call. [26:08] So obviously, um, [26:10] you have this additional element which is the environment in which the agent acts.
- **页后语境**：[27:55] Okay, so this is actually a Harbor task. [27:58] And if you go read that anthropic blog post, [28:02] a lot of this stuff just maps directly [28:04] into what Harbor has encoded directly into the format [28:08] and the standards in the framework. [28:10] So you can see here that our goals [28:13] are to keep this agent agnostic.

### P43 — AGENT AGNOSTIC

页面图：`slides/p043.png`（本地）｜飞书图文版 P043

> 讲义文字（节选）：AGENT AGNOSTIC EASY TO DEFINE PORTABLE EXPRESSIVE TASK my-task/ ├── instruction.md ├── task.toml ├── environment/ │   ├── Dockerfile ├── solution/ │   ├── solve.sh │   └── ... └── tests/     ├── test.sh     └── ... INDEPENDENT

**出现 1 · 27:54–29:49**（画面相似度 1.00）

- **本页讲解**：[27:52] that exists around the model. [27:55] Okay, so this is actually a Harbor task. [27:58] And if you go read that anthropic blog post, [28:02] a lot of this stuff just maps directly [28:04] into what Harbor has encoded directly into the format [28:08] and the standards in the framework. [28:10] So you can see here that our goals [28:13] are to keep this agent agnostic. [28:15] So this is completely separated [28:16] from the agent system itself. [28:19] So any agent should be able to be installed [28:21] in this environment so it can be evaluated. …（另有 32 句）
- **页前语境**：[27:32] all the messages, and all the responses from the system. [27:37] And then the evaluation harness is the infrastructure [27:39] that actually runs the eval. [27:40] So benchmark plus evaluation harness [27:44] plus agent harness equals actually running your evals. [27:47] And then the agent harness is of course just [27:51] as you've been learning about the system
- **页后语境**：[29:51] So as Alex was talking about previously, [29:55] Evaluations are essentially just specification. [30:00] in terms of what capabilities you wanna achieve. [30:03] So when it comes down to the task, [30:06] you wanna figure out what exactly are you measuring, [30:09] and then are you measuring it correctly,

**出现 2 · 36:57–37:04**（画面相似度 1.00）

- **本页讲解**：[36:54] So if you go back to the task definition, [36:57] if you define your task like this [36:59] and then you run it through the framework, [37:01] then you can just assume that you'll get this independence.
- **页前语境**：[36:36] where you can get a fresh instance container [36:40] or even virtual machine where there's complete independence [36:45] between every run, which is pretty important. [36:48] But this is all sort of taken care of [36:51] by the eval infrastructure rather than the task definition.
- **页后语境**：[37:05] And then verifier design is probably the hardest part [37:09] and also the most valuable part [37:10] of defining agent evaluation, [37:14] determining what is actually a correct target outcome [37:18] for the agent to perform in the environment. [37:20] And you can think about verifiers [37:23] essentially as classifiers.

**出现 3 · 47:32–47:44**（画面相似度 1.00）

- **本页讲解**：[47:32] This is a lot of code and all this code will have bugs in it. [47:36] So we should expect to have to maintain this similarly [47:41] that you'd have to maintain a software package.
- **页前语境**：[47:10] on task creation, which we'll talk about. [47:13] So this last section, eval maintenance is important [47:18] when thinking about building both terminal bench [47:21] but any arbitrary benchmark is that [47:25] these tasks are complex pieces of software. [47:28] So let me just go back to here.
- **页后语境**：（无）

### P44 — WRITING TASKS

页面图：`slides/p044.png`（本地）｜飞书图文版 P044

> 讲义文字（节选）：WRITING TASKS [What are you measuring? Are you measuring it correctly?] ALIGNING INSTRUCTION AND VERIFIER PREVENTING REWARD HACKING REALISTIC AND FAIR AND INTERESTING

**出现 1 · 29:47–31:07**（文本对齐）

- **本页讲解**：[29:47] and what are the best practices here. [29:51] So as Alex was talking about previously, [29:55] Evaluations are essentially just specification. [30:00] in terms of what capabilities you wanna achieve. [30:03] So when it comes down to the task, [30:06] you wanna figure out what exactly are you measuring, [30:09] and then are you measuring it correctly, [30:11] which sounds extremely simple, [30:13] but it's non-trivial and companies get paid [30:17] thousands of dollars or tens of thousands of dollars [30:20] to do this correctly for a single task. [30:23] So the three main hard things to do in writing agent tasks …（另有 11 句）
- **页前语境**：[29:26] And then oftentimes you want a solution [29:29] to see if your task is correctly specified. [29:33] We'll talk more about that after. [29:34] And then lastly, test, which is the Verifier Log. [29:38] And now we'll actually talk about [29:41] what it takes to define a task like this [29:45] and what are some of the ways you can go wrong
- **页后语境**：（无）

### P45 — INSTRUCTIONS

页面图：`slides/p045.png`（本地）｜飞书图文版 P045

> 讲义文字（节选）：INSTRUCTIONS [Depends on your goals, you may want to measure under different circumstances] FULLY SPECIFIED AS CONCISE AS POSSIBLE AS NATURAL AS POSSIBLE

**出现 1 · 31:07–31:33**（文本对齐）

- **本页讲解**：[31:04] then maybe you do want to break tasks subtly [31:07] to see how agents interact in sort of degraded environments. [31:12] But typically what you want to do is keep [31:15] the instruction fully specified. [31:17] So there's no ambiguity in terms of what the outcomes are [31:21] that are expected. [31:22] And then you want to keep it as concise as possible. [31:25] Oftentimes, adding more extraneous details [31:29] makes it easier to write a task that is broken [31:33] because it doesn't actually map onto the verifier,
- **页前语境**：（无）
- **页后语境**：[31:35] which goes into that instruction verifier alignment. [31:38] And then lastly, as natural as possible. [31:41] So you want this instruction to actually mimic [31:43] what people would write into, say, a Cloud Code instance, [31:47] which if you've ever used it yourself, [31:50] usually you're not writing out a 10-page document.

### P46 — ORIGINAL

页面图：`slides/p046.png`（本地）｜飞书图文版 P046

> 讲义文字（节选）：ORIGINAL AFTER FEEDBACK

**出现 1 · 31:58–32:47**（画面相似度 0.93）

- **本页讲解**：[31:56] So here's a good example. [31:59] This is pretty long. [32:00] So I'll just give like the brief overview, [32:03] but on the left is an instruction [32:06] before the task made it into terminal bench. [32:09] And then on the right is the instruction [32:11] after the task made it into terminal bench. [32:13] And just from a broad standpoint, [32:15] there is a bunch of repetition here. [32:18] There's a bunch of things which can be discovered [32:20] in the environment instead of explicitly told to the agent. [32:23] So for example, telling it the versions of software …（另有 7 句）
- **页前语境**：[31:35] which goes into that instruction verifier alignment. [31:38] And then lastly, as natural as possible. [31:41] So you want this instruction to actually mimic [31:43] what people would write into, say, a Cloud Code instance, [31:47] which if you've ever used it yourself, [31:50] usually you're not writing out a 10-page document. [31:53] You're sort of just like, [31:54] spamming and saying like, do this.
- **页后语境**：[32:47] So after the instruction, [32:49] the next element is the environment. [32:52] and the environment is essentially the place [32:55] that is simulating the distribution that you care about [32:59] in which you. [33:00] the agents to complete these tasks in prod. So besides the prompt you put additional input [33:07] in the environments just as documents or code or even states so there could be running processes

### P47 — ENVIRONMENTS

页面图：`slides/p047.png`（本地）｜飞书图文版 P047

> 讲义文字（节选）：ENVIRONMENTS [Where the agent acts, simulating “prod” distribution as close as possible] ADDITIONAL INPUT (documents, code, state) ACTUAL SOFTWARE / SERVICES > MOCKS (multicontainer) AS OPEN WORLD AS POSSIBLE (internet has it’s tradeoffs) REDUCE FLAKINESS BY BAKING IN NETWORK DEPENDENCIES AS APPROPR

**出现 1 · 33:12–33:40**（文本对齐）

- **本页讲解**：[33:07] in the environments just as documents or code or even states so there could be running processes [33:12] in the in the virtual computer. And then another point about environments is oftentimes people [33:19] will try to mock things to to pretend to be like some piece of software that exists in the world [33:26] But of course, you want your distribution to match as much as possible. [33:30] So using actual software and services is great. [33:34] And then lastly, there's this trade-off between keeping your environment as open as possible.
- **页前语境**：[32:49] the next element is the environment. [32:52] and the environment is essentially the place [32:55] that is simulating the distribution that you care about [32:59] in which you. [33:00] the agents to complete these tasks in prod. So besides the prompt you put additional input
- **页后语境**：[33:40] So for example, having access to the Internet or not. [33:44] But there's a lot of trade-offs there in that the Internet is a thing that is not static. [33:51] So every time you run the eval, the Internet will be different. [33:53] And then two, there's often opportunities for contamination. [33:59] And then three, there's a lot of safety questions.

### P48 — ORIGINAL

页面图：`slides/p048.png`（本地）｜飞书图文版 P048

> 讲义文字（节选）：ORIGINAL AFTER FEEDBACK

**出现 1 · 34:26–35:29**（画面相似度 0.96）

- **本页讲解**：[34:24] Here's an example from TerminalBunch where the task is to reverse engineer this poster [34:32] given the input images. [34:34] So you can imagine that you're at a company and someone has made some graphic at the [34:42] company and you have access to the company's raw assets, asset bank of images, but you [34:49] You only have the final rendered raster image, [34:53] but you want to get the editable version of that image [34:56] so then you can update that graphic [34:58] and replace it wherever it was. [34:59] So in the original task, it was given just the assets [35:04] that are required to make the image, [35:05] but then to make the task more realistic and interesting. [35:10] In the updated version of the task, …（另有 4 句）
- **页前语境**：[34:06] may not be the best thing. [34:08] And then reducing flakiness in the environment [34:12] is often very important. [34:13] So people often think about, well, [34:16] what needs to be downloaded at runtime, [34:19] and then what can be baked in directly to the image [34:21] before you run the task.
- **页后语境**：[35:29] Yes. [35:31] Building your environment, [35:32] how do you think about sandboxing the agents? [35:35] Because I imagine you might want to change [35:37] how you give the agent access to the external environment [35:41] on a task by task basis. [35:42] So I'm curious within Harbor, [35:45] what you do for sandboxing the agents. [35:49] When you say sandboxing,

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

**出现 1 · 40:44–41:37**（文本对齐）

- **本页讲解**：[40:44] in this separate verifier mode, where the agent operates in one container, [40:51] And then it does its work, and the work is collected in artifacts. [40:55] So the artifact might be a piece of data, or it might be a piece of code. [40:59] And then that is downloaded, and then the agent container is torn down. [41:04] So everything in the agent container is killed. [41:08] And then a separate verifier container is spun up, [41:10] and the artifact is uploaded there where tests run. [41:14] So the agent cannot leave any processes running in the container [41:18] that would mess with the verifier. [41:20] And because agent code can be the- can be an artifact, [41:24] you also have to protect against [41:26] arbitrary code execution and the verifier itself. …（另有 4 句）
- **页前语境**：[40:22] underlying infrastructure. From a task design's perspective, you want to think about task-specific [40:29] reward hacks and how to remove those. And here is a diagram that's more on the eval [40:38] infrastructure side. So when we run tasks through Harbor, you can specify your tasks to be run
- **页后语境**：（无）

### P52 — （无文字）

页面图：`slides/p052.png`（本地）｜飞书图文版 P052

> 讲义文字（节选）：

**出现 1 · 41:38–41:56**（画面相似度 0.93）

- **本页讲解**：[41:37] So here's one that's a little bit more task specific, [41:42] which is, um, there are bugs in the lean kernel, [41:46] so tasks that required proving some things in [41:50] were able to be bypassed by exploiting these bugs. [41:54] One of the things I talked about was building
- **页前语境**：（无）
- **页后语境**：[42:00] solution for this task. So, not all agent benchmarks need solutions, but they're [42:04] really useful tools to verify that your verifier works correctly and your [42:09] environment is configured correctly. And a solution isn't just meant to be this [42:14] hard-coded values that pass to the verifier. The solution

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

**出现 1 · 47:48–49:05**（画面相似度 1.00）

- **本页讲解**：[47:41] that you'd have to maintain a software package. [47:49] And there's a lot that we try to do [47:52] in creating terminal bench. [47:53] And this is sort of best practices for creating agent evals [47:57] that you try to do before you start using the evaluation. [48:00] which is heavy quality assurance. [48:02] So there's a lot of anti-patterns that exist out there. [48:07] Over time, you'll recognize these patterns [48:09] and you build these into checks [48:10] that you run against every task. [48:12] So some of these tasks, [48:14] some of these checks might be static analysis, …（另有 10 句）
- **页前语境**：（无）
- **页后语境**：[49:05] What is an Oracle agent here? Is it given access to the solution? [49:11] The Oracle agent actually just is the solution here. So the agent, it's an agent but it's not a model-based agent. [49:18] It's just executing the solution.sh. [49:21] But you can have multiple solutions, and it is also an interesting idea of giving a solution to an agent and seeing

**出现 2 · 48:55–49:21**（文本对齐）

- **本页讲解**：[48:55] And then of course you can use other agents to read these trajectories from these trials and see if there's anything interesting that shows that the task is broken. [49:05] What is an Oracle agent here? Is it given access to the solution? [49:11] The Oracle agent actually just is the solution here. So the agent, it's an agent but it's not a model-based agent. [49:18] It's just executing the solution.sh.
- **页前语境**：[48:32] What is this requirement map to and the instruction to the verifier and then this piece at the end here is? [48:41] Actually running a bunch of different type of agents on this task to observe the behavior within the task and see if there's anything broken [48:48] So the solution which is the Oracle agent running actual frontier agents and then red teaming the task trying to break it
- **页后语境**：[49:21] But you can have multiple solutions, and it is also an interesting idea of giving a solution to an agent and seeing [49:32] what it does with it. That's another type is giving a hint to an agent and [49:38] seeing what the minimal hint is for an agent to complete the task. It sort of gives you an idea of what the task

**出现 3 · 49:57–50:42**（画面相似度 1.00）

- **本页讲解**：[49:53] Yeah, this is the first two ones will directly output either some failure, so it's failed [50:05] some check or a warning, so you can imagine that a static check might check for some basic [50:12] configuration like the task automo or maybe you can configure a stack check like the instructions [50:17] should not be like more than 10,000 characters or something like that. [50:21] And then the agent judge might be like something like all the requirements in the instruction [50:27] are in the verifier. [50:28] So then you would get these sort of failed signals and you go back and operate it. [50:34] Actually running the agents and reading those trajectories can often find just interesting [50:40] things in general. [50:41] So an example would be that the package version that's installed in the environment doesn't
- **页前语境**：[49:32] what it does with it. That's another type is giving a hint to an agent and [49:38] seeing what the minimal hint is for an agent to complete the task. It sort of gives you an idea of what the task [49:45] difficulty crux is. [49:47] Another quick question is the point of running this, like, for you to observe it and see how you should improve the task based on it?
- **页后语境**：[50:49] work for this particular task or something like that. [50:54] Or oftentimes what you usually find here is [50:57] the reason why you think the task is difficult [51:00] is different than the reason why the task

### P60 — CONTINUOUS BENCHMARKS

页面图：`slides/p060.png`（本地）｜飞书图文版 P060

> 讲义文字（节选）：CONTINUOUS BENCHMARKS CI/CD v1.1.0 tbench.ai ! benchmark  runs new tasks issues USAGE → BUG REPORTS FLAKINESS FALSE NEGATIVES NEW MODELS = NEW BEHAVIOR INFRA NOISE/COMPATIBILITY REWARD HACKING TASKS ARE SOFTWARE SOFTWARE HAS BUGS

**出现 1 · 51:15–52:22**（画面相似度 1.00）

- **本页讲解**：[51:12] it's not meant to be part of the difficulty of the task. [51:16] So for terminal bench, we've set up this process [51:19] where we have this task QA before the tasks go out, [51:24] but then just like software, [51:26] you find bugs out in the wild and you want to, [51:29] you want to patch those and you want to continuously improve [51:32] the benchmark as you go. [51:33] So as new models come out and they become more powerful, [51:37] you'll see new behavior. [51:38] So a great example of this is new reward hacks. [51:43] So as they become more sophisticated, [51:45] they can do more unexpected things to get rewards. …（另有 13 句）
- **页前语境**：[50:54] Or oftentimes what you usually find here is [50:57] the reason why you think the task is difficult [51:00] is different than the reason why the task [51:02] is actually difficult for agents. [51:05] So this like broken package [51:08] is obviously not like part of the difficulty,
- **页后语境**：[52:23] So this is something that we've worked on in Harbor [52:26] And to go back to one of the original goals [52:31] of evaluation infrastructure was fast, [52:34] but also sort of encapsulated and fast is cost [52:40] and using your resources as officially as possible.

**出现 2 · 52:50–52:57**（画面相似度 1.00）

- **本页讲解**：[52:49] based off of changes you've made in it. [52:51] So let's say you figure out there's an issue [52:53] in the Verifier from some run that you've [52:56] done on the benchmark.
- **页前语境**：（无）
- **页后语境**：（无）

### P61 — regrade

页面图：`slides/p061.png`（本地）｜飞书图文版 P061

> 讲义文字（节选）：regrade rerun reuse (x+1,y,z) (x,y,z+1) (x,y+1,z) Agent Environment Verifier Metadata - Update documentation  - Fix oracle flakiness - Pin moving dependencies - Fix typo in prompt  - Fix overly-strict verifier  - Eliminate reward hacks - Re-tune a judge - Reduce verifier flakiness  - Adjust verifier

**出现 1 · 52:43–52:50**（画面相似度 0.99）

- **本页讲解**：[52:43] So we've also devised this versioning system, [52:46] which is semantic versioning for tasks [52:49] based off of changes you've made in it.
- **页前语境**：[52:23] So this is something that we've worked on in Harbor [52:26] And to go back to one of the original goals [52:31] of evaluation infrastructure was fast, [52:34] but also sort of encapsulated and fast is cost [52:40] and using your resources as officially as possible.
- **页后语境**：（无）

**出现 2 · 52:57–53:41**（画面相似度 0.99）

- **本页讲解**：[52:56] done on the benchmark. [52:58] Then you could go in, and you could just update the Verifier [53:02] and patch a reward hack. [53:03] And then you could take existing agent trials [53:06] and then just regrade those without having [53:08] to run the expensive part, which is actually [53:10] running the agents in the environment. [53:13] And similarly, there's task changes, [53:16] which don't require rerunning tasks on agents [53:19] that you've already run before. [53:20] So an example would be fixing an Oracle solution, [53:23] because the Oracle solution is independent …（另有 7 句）
- **页前语境**：（无）
- **页后语境**：[53:42] So this is something that is handled [53:43] in the evaluation structure. [53:47] So earlier, you were talking about there's like 60 model [53:50] cards where the terminal message is listed. [53:53] But I guess if there's constant changes, which makes sense for software engineering development, [53:57] the benchmark itself, the underlying benchmark is going to change. [54:00] change. So is there like some, like if you change,

### P62 — FULL RECEIPTS FOR EVERY ROW

页面图：`slides/p062.png`（本地）｜飞书图文版 P062

> 讲义文字（节选）：FULL RECEIPTS FOR EVERY ROW PER TRIAL TRAJECTORY, LOGS, ARTIFACTS, REWARDS RESULTS

**出现 1 · 54:35–55:40**（文本对齐）

- **本页讲解**：[54:35] something changing in the middle. [54:37] And then we do this, so we will update our leaderboard as quickly as possible and then [54:44] have all the historical results so you can still compare against all the historical models. [54:49] And then lastly, you'll see when every model is released, they provide a table and then [54:55] they give the values for other models as well. [54:59] So even if you don't memorize [55:02] what the performance of other models are, [55:04] they always are gonna report that right in the card. [55:06] So that's kind of a convenient thing. [55:08] Although I think it makes sense for the entire industry [55:11] to move past these baked image PNGs with data [55:17] and to actually connect it to the full results, …（另有 8 句）
- **页前语境**：[54:15] Yeah, it's a good question because one of our explicit goals of benchmarks is [54:19] being able to compare results. Um, [54:21] and there's a couple of things here that we try to do. [54:24] So one is that we aren't shipping updates every day. [54:27] So, there's some cadence which allows people to reasonably release things without having
- **页后语境**：[55:42] by the evaluation infrastructure. [55:44] So you can obviously still see your percentage out of 100, [55:49] but then if you click into it, [55:51] then you get per trial information that's very rich. [55:55] So obviously the entire trajectory, so every single step [55:59] that the agent has taken throughout the trial,

**出现 2 · 55:36–56:13**（画面相似度 1.00）

- **本页讲解**：[55:36] So when we publish results on tbench.ai, [55:40] you can see the full results that's generated [55:42] by the evaluation infrastructure. [55:44] So you can obviously still see your percentage out of 100, [55:49] but then if you click into it, [55:51] then you get per trial information that's very rich. [55:55] So obviously the entire trajectory, so every single step [55:59] that the agent has taken throughout the trial, [56:02] and then a bunch of aggregate statistics [56:05] about timing and cost and so forth, [56:07] and then also logs from both the evaluation infrastructure [56:11] and the agent harness. …（另有 1 句）
- **页前语境**：[55:11] to move past these baked image PNGs with data [55:17] and to actually connect it to the full results, [55:21] which I'll talk about in a little bit, [55:24] which we do on the terminal bench website. [55:26] So actually giving the full set of trials [55:28] and the full set of rewards [55:30] instead of just the single static number. [55:34] So that's this right here.
- **页后语境**：[56:16] when you ran the evaluation. [56:19] So this is pretty much what we had for today. [56:24] And then this last slide here is just a sort of reminder [56:28] that the evaluation that we're talking about here [56:31] with everything is just one type of evaluation,

**出现 3 · 72:17–72:28**（画面相似度 1.00）

- **本页讲解**：[72:15] So when we release terminal bench results, people from the community will look through [72:19] it and find these reward hacks or find these interesting behaviors. [72:25] is someone who even made a plot of the size of the artifact.
- **页前语境**：[71:57] You mentioned that companies should report more than a member. [72:00] In that case, do they need to upload all the traces to the website? [72:06] I think that that would be the best thing. [72:09] Because so much interesting insight comes from being able to look at the traces.
- **页后语境**：[72:29] So the artifact is like the agent deliverable. [72:32] So for a lot of tasks, it's like, write this script. [72:35] And then they would plot the size of that piece of code [72:39] when evaluating Opus and GPT-6. [72:44] And you can see like, which model is basically [72:46] writing slop code that is a bunch of lines.

### P63 — （图示页）

页面图：`slides/p063.png`（本地）｜飞书图文版 P063

> 讲义文字（节选）：https://www.anthropic.com/research/demystifying-evals-for-ai-agents

- 视频中**未稳定命中**该页，讲义文字（节选）：https://www.anthropic.com/research/demystifying-evals-for-ai-agents

### P64 — EVALUATING AGENTS

页面图：`slides/p064.png`（本地）｜飞书图文版 P064

> 讲义文字（节选）：EVALUATING AGENTS  TERMINAL-BENCH AND HARBOR ALEX SHAW AND RYAN MARTEN OCTOBER 26 2026 QUESTIONS

**出现 1 · 57:23–57:27**（画面相似度 0.99）

- **本页讲解**：[57:18] is setting a good hill to climb and then making your agents better. Cool.
- **页前语境**：[57:00] evaluation which doesn't really scale so there's a ton of different trade-offs here but the goal [57:07] with harbor and terminal bench is to provide good tools to do offline automated evals which also [57:13] provides the tightest loop for hill climbing which is ultimately the goal of building an evaluation
- **页后语境**：[57:40] So they recently came up with Telecom, [57:42] which is essentially where the agents are [57:45] simulating humans at once.

**出现 2 · 58:31–58:57**（文本对齐）

- **本页讲解**：[58:27] So you can simulate a user as part of an environment. [58:31] In Harbor, what that looks like is for agents that use ACP, [58:36] you can pass the instruction to a user agent, [58:41] which then drives the agent, [58:42] which you're evaluating via ACP. [58:47] We didn't talk about this, [58:48] but you can set up arbitrary environments [58:51] with multiple containers that are networked. [58:55] And this is just one example
- **页前语境**：[58:08] because agents are going to get more information [58:12] from the human and then do a task and then go back [58:14] and then do the task, [58:15] rather than having one concise task description. [58:20] Yeah, totally. [58:22] Alice can talk more about this, [58:23] but it basically, you can set it up [58:26] as part of the environment.
- **页后语境**：[58:57] of doing a more complex environment. [59:00] But if you want to add anything to that. [59:03] Does that answer your question? [59:08] the ability of the agent simulating the user. [59:10] So some of you need to construct the emails of the agent [59:14] with simulating the user, and then use that construct environment

## 无投影时段（讲者镜头 / 白板）

### 00:52–01:20（0.5 分钟）

[00:50] This is Ryan and, uh, we were invited to give a lecture today about terminal [00:56] bench and Harbor, and you don't have to know what either of those are. [01:00] We'll describe it. [01:02] um, maybe you've seen terminal bench before and perhaps you've used Harbor. [01:07] But just in case you haven't, [01:10] we'll lay a very, [01:12] very basic foundation by going back in time all the way to the year 1940,

### 02:54–03:21（0.5 分钟）

[02:53] So this was mostly with the introduction of Fortran, [02:57] which was one of the first high level [02:58] programming languages. [03:01] you now have a program that looks like this. [03:03] So I think hopefully everybody in this room can understand this program. [03:07] Although in five years, [03:09] maybe people won't even understand this program because it will be as [03:15] separated from the actual creation of technology as some of these programs are to us now. [03:21] Here's a quote from the person who invented Quicksort,

### 03:58–04:26（0.5 分钟）

[03:56] So this is a very important attribute [04:00] of traditional software engineering [04:02] that we're gonna talk about today [04:03] because actually a lot of digital technology creation today [04:07] is shifting away from this ability, [04:09] which is deductively creating software [04:14] that you can understand based on the legibility [04:17] of the rules of the software itself. [04:19] Oh, fun fact as well about Fortran is [04:22] when they wrote Fortran, [04:23] actually maybe I have the quote in here. [04:26] Yes, when they wrote Fortran, they said,

### 04:33–04:59（0.4 分钟）

[04:33] so that managers and non-technical people [04:36] could go start programming. [04:37] And they even said that they thought [04:41] that the job role of a programmer [04:42] was gonna be like drastically minimized [04:45] and most programmers were gonna be out of a job. [04:47] So also very interesting cycles that you see in society. [04:56] For deductive technology creation, [04:58] so what this quote refers to,

### 05:21–05:47（0.4 分钟）

[05:19] and produces some outcome or some output. [05:23] Okay, so this kind of, you saw the 1940s, 1950s, [05:28] Software engineering, as we know, today kind of came to be. [05:31] And then 70s and 80s, personal computers become super popular. [05:35] And this kind of continues for the first, like, 50 years-ish, maybe 60 years [05:40] of programming. [05:41] But eventually, we do start to see this rise [05:44] of a new type of technology creation, which is machine learning.

### 09:16–10:00（0.7 分钟）

[09:14] which is kind of just like a subset of ML technically, [09:17] which is people saying, well, what if the inputs [09:19] and the outputs are just text [09:21] and we're just predicting the next token. [09:23] So we have like a ton of text on the internet, [09:25] which means we just have a massive labeled dataset [09:28] And they derived these things called the scaling laws, [09:30] which said like, with a sufficient amount of data [09:32] and compute, you can just see like, [09:34] increasingly better generalization and performance. [09:37] And then they also thought to themselves, [09:40] it's good if we train a really smart AI [09:43] and it's in English or it's a language model [09:45] because we can understand it and it can understand us, [09:48] so it helps solve the alignment problem. [09:51] And then we saw these really good models [09:54] start to get released and then chat GPD [09:55] kind of productized it and made it famous. [09:58] which was very broadly adopted by now.

### 10:07–10:42（0.6 分钟）

[10:07] but what if when we produce text in a very specific pattern, [10:11] that actually gets translated by some program [10:14] into inputs for another program, or maybe even just another program [10:18] itself that gets executed. [10:19] So that's like a coding model generating a program [10:22] that the hardest then takes and executes on some sandbox or some computer. [10:27] And now we have the extreme of inductive software, [10:32] which is models that are just doing arbitrary things on computers [10:37] that were not programmed by people, [10:39] but were just learned based on massive data sets.

### 14:53–15:23（0.5 分钟）

[14:52] but it is under most assessments better [14:55] because it will catch more types of phone numbers [14:58] than the program before, it's less brittle. [15:00] more generalized, but if I ran this a million times in a row on that exact input, I'm actually [15:07] not 100% confident that it's going to produce the same output every time. [15:13] It probably is close to 100% of the time because this is a super easy task, but we give these [15:18] models much, much harder tasks, and that makes it much, much more unpredictable.

### 15:57–16:48（0.9 分钟）

[15:55] where I think GitHub's slogan was, [15:58] every company is a software company. [16:00] So in other words, every company in the world [16:02] had people who were writing software [16:04] and were these specifiers. [16:07] And then the question is like, [16:08] well, who are the evaluators? [16:10] Like, what is this new category of role gonna be? [16:14] Or is it just, you know, existing categories [16:16] that kind of adopt new development methods? [16:20] But I think that the jury is still out on that one. [16:22] And people are just now starting to account [16:25] for this new style of development. [16:26] I think people are still trying [16:28] to create the right tools for it. [16:29] they're trying to create the right systems in place [16:33] and the right roles and everything. [16:35] So that's what Ryan and I wanted to talk about today. [16:39] And then maybe the last note I'll leave you guys on [16:40] before I hand it over to Ryan is, …（另有 4 句）

### 17:12–17:46（0.6 分钟）

[17:12] And that's where I think Harbor and some of these tools [17:14] that we've been building come into the mix. [17:16] So I'll hand over to Ryan next. [17:19] OK, so Alex provided us with the broad philosophical overview [17:25] of the shift in development from traditional software to ML and now agents. [17:32] So I'm going to talk about terminal bench in Harbor, [17:36] which is actually the instantiation of this philosophy into a benchmark, [17:41] and then Harbor is tools to build benchmarks. [17:46] So the insight for terminal bench really boils down to a very,

### 20:27–23:03（2.6 分钟）

[20:27] But also, intermediate, every checkpoint that you're training, [20:30] and then people who are developing harnesses, [20:33] people also want to evaluate that. [20:37] So there's a lot of different uses [20:39] for the terminal bench benchmark. [20:41] Okay, so actually going back to the start, [20:44] maybe Alex can talk about the origins of terminal bench [20:49] and where this original idea came from [20:51] and the original group that created it. [20:54] Yes, so I think it's too bad John isn't here today because [21:00] prior to creating terminal bench, [21:03] we actually spent me and other folks [21:05] at LOD Institute at the time, [21:08] spent like three months of the end of 2024, [21:13] creating this competition called the K Prize, [21:15] which was this $1 million prize [21:18] around a continuously updating version of suite bench. [21:21] So we spent a ton of time [21:23] inside the original suite bench code base, [21:25] which John programmed a lot of …（另有 30 句）

### 25:50–26:16（0.4 分钟）

[25:50] which is really good, and everyone here should read it, [25:53] which is called Demystifying Evals for AI Agents. [25:56] And we'll just walk through, um, [25:58] sort of the fundamentals of doing agent evals. [26:01] So this is just to illustrate what's different now that we're [26:04] evaluating agent instead of just purely a language model call. [26:08] So obviously, um, [26:10] you have this additional element which is the environment in which the agent acts. [26:16] And you can see here that given a task prompt,

### 31:33–31:58（0.4 分钟）

[31:33] because it doesn't actually map onto the verifier, [31:35] which goes into that instruction verifier alignment. [31:38] And then lastly, as natural as possible. [31:41] So you want this instruction to actually mimic [31:43] what people would write into, say, a Cloud Code instance, [31:47] which if you've ever used it yourself, [31:50] usually you're not writing out a 10-page document. [31:53] You're sort of just like, [31:54] spamming and saying like, do this. [31:56] So here's a good example.

### 33:40–34:26（0.8 分钟）

[33:34] And then lastly, there's this trade-off between keeping your environment as open as possible. [33:40] So for example, having access to the Internet or not. [33:44] But there's a lot of trade-offs there in that the Internet is a thing that is not static. [33:51] So every time you run the eval, the Internet will be different. [33:53] And then two, there's often opportunities for contamination. [33:59] And then three, there's a lot of safety questions. [34:01] So if your agent is writing on a German message board, [34:06] may not be the best thing. [34:08] And then reducing flakiness in the environment [34:12] is often very important. [34:13] So people often think about, well, [34:16] what needs to be downloaded at runtime, [34:19] and then what can be baked in directly to the image [34:21] before you run the task. [34:24] Here's an example from TerminalBunch where the task is to reverse engineer this poster

### 35:29–36:57（1.5 分钟）

[35:24] So making that a little harder for the agent. [35:29] Yes. [35:31] Building your environment, [35:32] how do you think about sandboxing the agents? [35:35] Because I imagine you might want to change [35:37] how you give the agent access to the external environment [35:41] on a task by task basis. [35:42] So I'm curious within Harbor, [35:45] what you do for sandboxing the agents. [35:49] When you say sandboxing, [35:50] Are you talking about specifically access to the internet or isolating each instance [35:54] of the agent as it's running in? [35:56] I was going to try to isolate in the instances, but the internet's not sure. [36:00] Yeah, that is built directly into Harbor. [36:05] The goal is to keep as every task is independent, [36:09] every trial is also independent. [36:10] So you don't want any shared state [36:12] or resources really between tasks. [36:16] So when we were building terminal bench, [36:20] we were mostly using local Docker. …（另有 10 句）

### 37:04–40:44（3.7 分钟）

[37:01] then you can just assume that you'll get this independence. [37:05] And then verifier design is probably the hardest part [37:09] and also the most valuable part [37:10] of defining agent evaluation, [37:14] determining what is actually a correct target outcome [37:18] for the agent to perform in the environment. [37:20] And you can think about verifiers [37:23] essentially as classifiers. [37:26] So often, well for terminal bench, it's binary reward. [37:32] So it's either a pass or a fail. [37:34] You could of course create tasks that have verifiers [37:37] with some sort of continuous reward. [37:40] But for the purposes of this, [37:41] you can think about it as a classifier [37:43] and similar with classifiers, [37:45] when you're tuning classifiers, [37:46] you're thinking about false positives and false negatives. [37:51] And then you also wanna make sure [37:54] that you have a complete one-to-one mapping [37:57] between requirements in the instruction and the verifier, …（另有 37 句）

### 41:56–47:32（5.6 分钟）

[41:54] One of the things I talked about was building [42:00] solution for this task. So, not all agent benchmarks need solutions, but they're [42:04] really useful tools to verify that your verifier works correctly and your [42:09] environment is configured correctly. And a solution isn't just meant to be this [42:14] hard-coded values that pass to the verifier. The solution [42:19] ideally should be something that executes in the environment and [42:22] actually interacts in the environment in somewhat of a similar way to the agent [42:26] to to both test the verifier in the environment. So a good example of a solution here is this task [42:35] which is the music harmony task. So I'll just summarize it because this is pretty small. [42:40] Essentially the idea is to compose a piece of music which adheres to these specific harmonization [42:47] rules in classical music composition which can be programmatically checked. And then the solution [42:56] into this in the task itself is not just a hard-coded composition. [43:01] So it's not just a bunch of notes, [43:03] it's actually a program itself, [43:06] which would be akin to something that the agent would write. [43:09] So this program here is back tracing algorithm. [43:13] So it, it looks at, [43:15] it starts at the beginning of the piece of the music and then it [43:18] tries out different combinations and if it breaks a rule, [43:21] then it goes backwards and then tries to rewrite that piece. …（另有 88 句）

### 49:21–49:57（0.6 分钟）

[49:18] It's just executing the solution.sh. [49:21] But you can have multiple solutions, and it is also an interesting idea of giving a solution to an agent and seeing [49:32] what it does with it. That's another type is giving a hint to an agent and [49:38] seeing what the minimal hint is for an agent to complete the task. It sort of gives you an idea of what the task [49:45] difficulty crux is. [49:47] Another quick question is the point of running this, like, for you to observe it and see how you should improve the task based on it? [49:53] Yeah, this is the first two ones will directly output either some failure, so it's failed

### 50:42–51:15（0.6 分钟）

[50:41] So an example would be that the package version that's installed in the environment doesn't [50:49] work for this particular task or something like that. [50:54] Or oftentimes what you usually find here is [50:57] the reason why you think the task is difficult [51:00] is different than the reason why the task [51:02] is actually difficult for agents. [51:05] So this like broken package [51:08] is obviously not like part of the difficulty, [51:12] it's not meant to be part of the difficulty of the task.

### 53:41–54:35（0.9 分钟）

[53:40] the trials that you've run before. [53:42] So this is something that is handled [53:43] in the evaluation structure. [53:47] So earlier, you were talking about there's like 60 model [53:50] cards where the terminal message is listed. [53:53] But I guess if there's constant changes, which makes sense for software engineering development, [53:57] the benchmark itself, the underlying benchmark is going to change. [54:00] change. So is there like some, like if you change, [54:04] do you ship out the new version? And if like one model releases one week and another [54:09] model releases the next week, like the benchmark itself could have changed or like, [54:12] how do you handle that? And like recording? [54:15] Yeah, it's a good question because one of our explicit goals of benchmarks is [54:19] being able to compare results. Um, [54:21] and there's a couple of things here that we try to do. [54:24] So one is that we aren't shipping updates every day. [54:27] So, there's some cadence which allows people to reasonably release things without having

### 56:13–57:23（1.2 分钟）

[56:13] So a complete picture of what happened in the simulation [56:16] when you ran the evaluation. [56:19] So this is pretty much what we had for today. [56:24] And then this last slide here is just a sort of reminder [56:28] that the evaluation that we're talking about here [56:31] with everything is just one type of evaluation, [56:35] which can be considered this automated offline evaluation, [56:39] but there are other types of evaluation you can do, [56:42] particularly in online evaluation. [56:45] So if you have an agent that's in production, [56:47] you can actually look at production traces [56:50] where you may or may not have verification signal, [56:53] but maybe able to get something out of it. [56:57] And then, of course, you can always use manual. [57:00] evaluation which doesn't really scale so there's a ton of different trade-offs here but the goal [57:07] with harbor and terminal bench is to provide good tools to do offline automated evals which also [57:13] provides the tightest loop for hill climbing which is ultimately the goal of building an evaluation [57:18] is setting a good hill to climb and then making your agents better. Cool.

### 57:27–58:31（1.1 分钟）

[57:40] So they recently came up with Telecom, [57:42] which is essentially where the agents are [57:45] simulating humans at once. [57:48] But hardware is mostly OK, so it's [57:49] for all the instruction in the task. [57:52] And then how does hardware actually deal with the agent? [57:57] Are these where the agent is interacting with the human [58:00] or like the agent to get more information out of it [58:03] rather than specifying everything in the task? [58:06] Because that's kind of a real, worse scenario, [58:08] because agents are going to get more information [58:12] from the human and then do a task and then go back [58:14] and then do the task, [58:15] rather than having one concise task description. [58:20] Yeah, totally. [58:22] Alice can talk more about this, [58:23] but it basically, you can set it up [58:26] as part of the environment. [58:27] So you can simulate a user as part of an environment.

### 58:57–72:17（13.3 分钟）

[58:55] And this is just one example [58:57] of doing a more complex environment. [59:00] But if you want to add anything to that. [59:03] Does that answer your question? [59:08] the ability of the agent simulating the user. [59:10] So some of you need to construct the emails of the agent [59:14] with simulating the user, and then use that construct environment [59:18] where you are actually doing the data. [59:20] Yeah, I think it's a similar problem to the one [59:24] that you run into using agent as a judge, which is, [59:27] you're just introducing another point of randomness [59:30] and stochasticity and another model that you have to tune. [59:34] So I think that, in general, there's [59:37] not really a silver bullet for this. [59:39] You could literally go build an eval for that agent. [59:41] I don't know what that eval would look like exactly, [59:44] but I think like humans and just really some model [59:47] that they trained to try to be better at simulating a user [59:50] that they use that in their training runs [59:52] to train an agent that's better at interacting …（另有 223 句）

### 72:28–73:23（0.9 分钟）

[72:25] is someone who even made a plot of the size of the artifact. [72:29] So the artifact is like the agent deliverable. [72:32] So for a lot of tasks, it's like, write this script. [72:35] And then they would plot the size of that piece of code [72:39] when evaluating Opus and GPT-6. [72:44] And you can see like, which model is basically [72:46] writing slop code that is a bunch of lines. [72:49] So there's just like a ton of questions [72:51] you can answer with the full data [72:53] that you can't answer with just, oh, [72:55] it got 60 out of 100 versus 55 out of 100. [72:59] Because agent behavior is very high dimensional. [73:02] And the point of an eval is to reduce it down [73:05] to this one dimension for convenience, [73:07] but you sort of want to have all that back room data [73:11] to be able to answer those other questions. [73:14] Well, I think we're out of time, [73:16] so let's give one more round of applause for him. [73:17] Thank you.
