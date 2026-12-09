# L13 评测基础与基准设计 · 全页底稿（71 页逐页讲稿）

> Evaluation Fundamentals & Benchmark Design（Stanford CS329Z, W07）
> 课程：《Agent 工程进阶——Stanford CS329Z 中文改编》｜L13 · 全页底稿 · 逐页讲稿
> 这是**全页底稿**，不是精讲章：每页一张讲义图、讲义原文，以及该页每次出现时的讲稿。
> 页前/页后只取相邻页面之间的空档，分别截断到 20s / 20s；ASR 原样保留，术语与数字需人工复核。
> 后续批注直接写在每页的“本页讲解”之后，不删原始对齐记录。

## 统计

<details>
<summary>展开统计指标</summary>

| 指标 | 值 |
| --- | --- |
| 讲义页数 | 71 |
| 命中页 / 未命中页 | 53 / 18 |
| 页面出现次数 | 144 |
| 剔除的低质量命中 | 8 |
| 无投影时段 | 1 段 / 0.4 分钟 |

</details>

## 页面索引

<details>
<summary>展开页标题索引表</summary>

| 页 | 标题 | 命中 | 首次出现 |
| --- | --- | --- | --- |
| P01 | Evaluation Fundamentals & Benchmark Design | 1 | 00:06 |
| P02 | Roadmap | 2 | 00:34 |
| P03 | What is a benchmark? | 0 | — |
| P04 | What is a benchmark? · Recall everything we’ve discussed so far: | 2 | 01:30 |
| P05 | What is a benchmark? · Let’s think back to the many ways we evaluate  | 3 | 00:12 |
| P06 | What is a benchmark? · You can certainly just focus on training until | 5 | 03:36 |
| P07 | What is a benchmark? · For such tasks, we can formulate evaluation ge | 3 | 05:32 |
| P08 | What is a benchmark? · For such tasks, we can formulate evaluation ge | 0 | — |
| P09 | What is a benchmark? · For such tasks, we can formulate evaluation ge | 3 | 06:16 |
| P10 | What is a benchmark? · Large task collection bundles of many NL tasks | 3 | 07:56 |
| P11 | What is a benchmark? · As LMs became more capable, subsequence evalua | 3 | 09:25 |
| P12 | Let’s brieﬂy review a bunch of popular, non-agentic LM | 0 | — |
| P13 | Exam Benchmarks | 2 | 10:43 |
| P14 | Massive Multitask Language Understanding (MMLU) | 4 | 11:00 |
| P15 | MMLU-Pro | 4 | 12:56 |
| P16 | Graduate-Level Google-Proof Q&A (GPQA) | 3 | 14:04 |
| P17 | Humanity’s Last Exam | 1 | 16:18 |
| P18 | Chat Benchmarks | 1 | 16:47 |
| P19 | AlpacaEval | 6 | 17:13 |
| P20 | ChatbotArena | 2 | 17:50 |
| P21 | Safety Benchmarks | 3 | 22:33 |
| P22 | HarmBench | 1 | 24:19 |
| P23 | AIR-Bench | 2 | 23:02 |
| P24 | What is a benchmark? · Summary | 3 | 24:44 |
| P25 | Why benchmarks matter | 0 | — |
| P26 | Why are benchmarks important? | 2 | 27:24 |
| P27 | Why are benchmarks important? | 5 | 28:02 |
| P28 | The Dark Side of Benchmarks | 0 | — |
| P29 | Agent Benchmarks: | 3 | 33:20 |
| P30 | How do we generally deﬁne an agent benchmark? | 2 | 34:18 |
| P31 | Agent Benchmarks | 1 | 35:24 |
| P32 | Agent benchmarks can be modeled as 2 major components: | 4 | 36:00 |
| P33 | Agent Benchmarks | 0 | — |
| P34 | Task Formulation · Problem Statement: What are you asking your ag | 4 | 39:32 |
| P35 | Task Formulation · Environment: Where is your agent going to carr | 4 | 41:16 |
| P36 | Task Formulation · Veriﬁcation: How is the agent’s output scored? | 3 | 43:04 |
| P37 | Evaluation Protocol | 7 | 46:16 |
| P38 | Case Studies: Let’s apply this framework to agent benchmarks | 0 | — |
| P39 | TextWorld | 2 | 52:15 |
| P40 | ALFWorld | 4 | 53:38 |
| P41 | WebShop | 4 | 55:24 |
| P42 | SWE-bench | 3 | 57:08 |
| P43 | WebArena | 3 | 57:16 |
| P44 | Tau-bench | 3 | 58:55 |
| P45 | Terminal-bench | 4 | 62:03 |
| P46 | OSWorld | 4 | 65:06 |
| P47 | CodeClash | 4 | 67:00 |
| P48 | BrowseComp | 1 | 69:20 |
| P49 | VendingBench | 1 | 69:46 |
| P50 | AIRS-bench | 3 | 69:58 |
| P51 | What makes a benchmark “good”? | 2 | 70:44 |
| P52 | “Good” Benchmarks | 6 | 71:12 |
| P53 | “Good” Benchmarks | 0 | — |
| P54 | Challenging | 1 | 72:42 |
| P55 | Natural | 0 | — |
| P56 | Discriminative | 1 | 74:46 |
| P57 | Easy to Run | 1 | 75:34 |
| P58 | Easy to Verify | 1 | 77:12 |
| P59 | Interpretable | 1 | 77:24 |
| P60 | Durable | 1 | 78:14 |
| P61 | Benchmarks Lifecycle | 1 | 80:28 |
| P62 | “Good” Benchmarks Checklist | 1 | 80:52 |
| P63 | What makes a score trustworthy? | 0 | — |
| P64 | What makes a score trustworthy? | 0 | — |
| P65 | Fair | 0 | — |
| P66 | Reproducible | 0 | — |
| P67 | Transparent | 0 | — |
| P68 | Honest | 0 | — |
| P69 | Trustworthy Score Checklist | 0 | — |
| P70 | Summary | 0 | — |
| P71 | Summary | 0 | — |

</details>

## 逐页对照

### P01 — Evaluation Fundamentals & Benchmark Design

页面图：`slides/p001.png`（本地）｜飞书图文版 P001

> 讲义文字（节选）：CS329Z: Engineering AI Agents CS 329Z:Engineering AI Agents Evaluation Fundamentals &  Benchmark Design Diyi Yang, Michael Ryan, John Yang

**出现 1 · 00:06–00:12**（置信距离 7）

- **本页讲解**：[00:06] All right, hey everybody, welcome back to CS329Z.
- **页前语境**：（无）
- **页后语境**：（无）

### P02 — Roadmap

页面图：`slides/p002.png`（本地）｜飞书图文版 P002

> 讲义文字（节选）：CS329Z: Engineering AI Agents Roadmap Evaluation Fundamentals & Benchmark Design ● What’s a benchmark? [25 min] ● Why benchmarks matter [5 min] ● Agent Benchmarks [25 min] ● What makes a benchmark good? [15 min] ● What makes a score trustworthy? [10 min] tl;dr: We’ll cover the core tenants of agent 

**出现 1 · 00:34–00:48**（置信距离 3）

- **本页讲解**：[00:31] that are going to improve the model's performance. [00:34] Today, what we're going to do is actually sort of quantify [00:37] and qualify what it means to improve model performance. [00:41] So fundamentally, we'll be talking [00:43] about this concept of like a benchmark. [00:45] What is a benchmark? [00:46] Like why they matter?
- **页前语境**：（无）
- **页后语境**：（无）

**出现 2 · 01:02–01:28**（置信距离 3）

- **本页讲解**：[01:00] into what makes a benchmark an agentic benchmark. [01:05] And kind of, you know, it's a broad term, [01:07] but it like captures a lot of things in that regime. [01:11] And we're gonna also then sort of spend [01:13] the closing parts of the lecture understanding like, [01:15] okay, what makes a benchmark quote unquote good? [01:19] How can we build our benchmarks [01:20] to kind of be more inclined to be good? [01:22] And sort of like how we think about the reporting [01:25] for like benchmark performance.
- **页前语境**：[00:55] You're going to have this sort of all across machine learning. [00:58] But we're going to take sort of a closer examination
- **页后语境**：[01:28] Cool, okay. [01:29] So launching into it, like what is a benchmark exactly?

### P03 — What is a benchmark?

页面图：`slides/p003.png`（本地）｜飞书图文版 P003

> 讲义文字（节选）：CS329Z: Engineering AI Agents What is a benchmark?

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents What is a benchmark?

### P04 — What is a benchmark? · Recall everything we’ve discussed so far:

页面图：`slides/p004.png`（本地）｜飞书图文版 P004

> 讲义文字（节选）：CS329Z: Engineering AI Agents What is a benchmark? Recall everything we’ve discussed so far: 1. How to build an LM-based agent system ● Frameworks & Agent Design ● Memory & Multi-Agent Systems 2. How to train an LM-based agent system to have stronger agent capabilities ● Optimization ● Data for Agen

**出现 1 · 01:30–02:14**（置信距离 3）

- **本页讲解**：[01:29] So launching into it, like what is a benchmark exactly? [01:33] So again, like in the front half of this course so far, [01:37] we've talked about a lot of good strategies [01:39] for building agentic systems, right? [01:42] You have the React pattern, you have memory, [01:45] you can optimize it with Jepa and DSPy, [01:49] a lot of these great sort of like components [01:51] and systems that we can build around [01:53] the language model itself, [01:54] and then we've tackled sort of how to optimize that system, [01:57] how to optimize the underlying language model. [02:01] Today we're gonna answer against what, right? …（另有 5 句）
- **页前语境**：[01:28] Cool, okay.
- **页后语境**：（无）

**出现 2 · 02:14–02:43**（文本对齐）

- **本页讲解**：[02:13] How are we measuring it? [02:14] Are we measuring like a capability? [02:16] Are we measuring a certain behavior of like, [02:19] oh, the model's better at GitHub tasks, [02:22] but you know, is it solving it in this particular way? [02:24] It's not reward hacking. [02:26] Like, you know, qualifying and quantifying [02:28] sort of what working and improvement means [02:31] is sort of like the larger conceptual, you know, [02:36] interestingness behind sort of what [02:38] a benchmark attempts to capture. [02:40] So we're gonna do like a little bit of like a reversion …（另有 1 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P05 — What is a benchmark? · Let’s think back to the many ways we evaluate 

页面图：`slides/p005.png`（本地）｜飞书图文版 P005

> 讲义文字（节选）：CS329Z: Engineering AI Agents What is a benchmark? Let’s think back to the many ways we evaluate language models in general.  Starting from the basics. Recall the LLMs for Builders lecture. Modeling Training Objective

**出现 1 · 00:12–00:34**（文本对齐）

- **本页讲解**：[00:12] It's really good to see you all. [00:14] Today we're gonna talk a bit about evaluation [00:17] and benchmarks and we're gonna move on [00:19] to a different part of this course. [00:22] So for the last two lectures, [00:24] we've talked quite a bit about data. [00:26] And we thought about like, okay, [00:28] you can train on trajectories and on environments [00:31] that are going to improve the model's performance.
- **页前语境**：（无）
- **页后语境**：（无）

**出现 2 · 00:48–00:58**（文本对齐）

- **本页讲解**：[00:46] Like why they matter? [00:48] There's a long history of benchmarks. [00:50] This is not a concept that is unique to language modeling. [00:55] You're going to have this sort of all across machine learning.
- **页前语境**：（无）
- **页后语境**：[00:58] But we're going to take sort of a closer examination [01:00] into what makes a benchmark an agentic benchmark.

**出现 3 · 02:44–03:32**（置信距离 0）

- **本页讲解**：[02:43] and sort of look at how benchmarking spawned [02:47] for language models like from the beginning [02:49] of when this particular architecture existed, right? [02:52] So, you know, as Michael talked about very early on [02:56] in the first two to three lectures where we talked about [02:59] sort of what it means to train a language model [03:01] and this idea of next token prediction [03:04] for folks who have kind of taken [03:05] the machine learning classes, right? [03:07] Remember, this is kind of in that regime [03:09] about optimizing against some objective function [03:12] or minimizing some loss, right? …（另有 8 句）
- **页前语境**：（无）
- **页后语境**：[03:34] what it means to train a model [03:35] in a way such that it gets better.

### P06 — What is a benchmark? · You can certainly just focus on training until

页面图：`slides/p006.png`（本地）｜飞书图文版 P006

> 讲义文字（节选）：CS329Z: Engineering AI Agents What is a benchmark? You can certainly just focus on training until your loss can’t get any lower. But why  stop there? Can an LM actually do real world, natural language (NL) tasks? Many of these tasks have long been studied by linguists. With the emergence of  early L

**出现 1 · 03:36–04:02**（文本对齐）

- **本页讲解**：[03:35] in a way such that it gets better. [03:37] So for the purposes of pre-training a language model, [03:42] this is sort of in the principle of like, [03:43] okay, the model is getting really good [03:45] at predicting like what the next token is. [03:48] Certainly, that's a very powerful objective [03:51] in terms of sort of giving a model [03:53] a large corpus of tokens and documents [03:56] and having it learn the structure of language [03:59] and you can get kind of philosophical there [04:00] about what it picks up on.
- **页前语境**：[03:32] this is just to kind of like rehash [03:34] what it means to train a model
- **页后语境**：（无）

**出现 2 · 04:02–04:54**（置信距离 1）

- **本页讲解**：[04:00] about what it picks up on. [04:03] But practically speaking, simply predicting the next token [04:06] is not sort of something that directly maps to anything [04:11] that we're that familiar with as like a daily task, right? [04:14] So with language modeling and then even before [04:18] the advent of sort of language models [04:20] as we know them today from the fields [04:22] of kind of like linguistics and when people were still [04:25] tackling a natural language understanding [04:28] from like a more heuristics driven point of view. [04:31] You had a lot of these kind of more simple tasks, right? [04:33] You have like part of speech tagging …（另有 7 句）
- **页前语境**：（无）
- **页后语境**：（无）

**出现 3 · 04:54–05:14**（文本对齐）

- **本页讲解**：[04:52] can I like disambiguate like which context, [04:56] the context implies that is bat being used [04:59] as sort of like the animal [05:01] or as like the sporting equipment, right? [05:03] So stuff like this already sort of constitutes [05:06] like a very early version of benchmarks, right? [05:09] Like beyond sort of the next token prediction objective, [05:13] we're asking, can the model do a lot of these
- **页前语境**：（无）
- **页后语境**：（无）

**出现 4 · 05:14–05:24**（置信距离 1）

- **本页讲解**：[05:13] we're asking, can the model do a lot of these [05:16] kind of language understanding, grammar understanding, [05:20] intent inference kind of things, right? [05:22] And so to kind of make this like very concrete,
- **页前语境**：（无）
- **页后语境**：（无）

**出现 5 · 05:24–05:32**（文本对齐）

- **本页讲解**：[05:22] And so to kind of make this like very concrete, [05:26] this is sort of like a simple task, right? [05:28] Like, I mean, we've kind of talked about this already [05:31] in our prior lectures with data,
- **页前语境**：（无）
- **页后语境**：（无）

### P07 — What is a benchmark? · For such tasks, we can formulate evaluation ge

页面图：`slides/p007.png`（本地）｜飞书图文版 P007

> 讲义文字（节选）：CS329Z: Engineering AI Agents What is a benchmark? For such tasks, we can formulate evaluation generally as response = LM(prompt).

**出现 1 · 05:32–06:06**（置信距离 6）

- **本页讲解**：[05:31] in our prior lectures with data, [05:33] but this is to kind of like revisit these concepts [05:36] like from the ground up, right? [05:37] So you have, you give the model an open-ended question. [05:40] In this case, this is the Stanford question answering [05:44] dataset also known as squad created by Percy and a couple of his students from a couple [05:51] years ago at this point. [05:52] But you know, you ask it, you know, you give it some context from Wikipedia and then you [05:56] ask it like, okay, you know, like based on this paragraph where the information is available [06:01] in the paragraph, can you tell me like, okay, what year did the Golden Gate Bridge open, [06:05] right? [06:06] So this is like a pretty simple form of an early benchmark, right?
- **页前语境**：（无）
- **页后语境**：（无）

**出现 2 · 06:06–06:12**（文本对齐）

- **本页讲解**：[06:06] So this is like a pretty simple form of an early benchmark, right? [06:10] And then there's a couple more examples here, like classifying sentences.
- **页前语境**：（无）
- **页后语境**：（无）

**出现 3 · 06:30–06:44**（文本对齐）

- **本页讲解**：[06:26] kind of cognitive science, linguistics research, if you will, was before sort of GPT and BERT [06:34] and a lot of these early encoder-decoder models [06:38] came along, the common practice was [06:41] you had like a bunch of different benchmarks [06:44] that would tackle different kinds
- **页前语境**：（无）
- **页后语境**：（无）

### P08 — What is a benchmark? · For such tasks, we can formulate evaluation ge

页面图：`slides/p008.png`（本地）｜飞书图文版 P008

> 讲义文字（节选）：CS329Z: Engineering AI Agents What is a benchmark? For such tasks, we can formulate evaluation generally as response = LM(prompt).

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents What is a benchmark? For such tasks, we can formulate evaluation generally as response = LM(prompt).

### P09 — What is a benchmark? · For such tasks, we can formulate evaluation ge

页面图：`slides/p009.png`（本地）｜飞书图文版 P009

> 讲义文字（节选）：CS329Z: Engineering AI Agents What is a benchmark? For such tasks, we can formulate evaluation generally as response = LM(prompt). T5 [Raﬀel et al. 2019]

**出现 1 · 06:16–06:30**（置信距离 2）

- **本页讲解**：[06:10] And then there's a couple more examples here, like classifying sentences. [06:18] So a particularly big moment within the lineage of language modeling and language understanding [06:26] kind of cognitive science, linguistics research, if you will, was before sort of GPT and BERT
- **页前语境**：（无）
- **页后语境**：（无）

**出现 2 · 06:44–07:12**（文本对齐）

- **本页讲解**：[06:44] that would tackle different kinds [06:47] of language understanding problems. [06:49] And then typically, the way researchers operated [06:52] was they would build solutions customized [06:54] for like one or a suite, a small subset [06:59] of those benchmarks, you know? [07:00] Like, okay, this is like some context [07:03] grammar-based approach for doing natural language induction [07:09] tasks, or joke understanding as a task as well.
- **页前语境**：（无）
- **页后语境**：（无）

**出现 3 · 07:12–07:56**（置信距离 3）

- **本页讲解**：[07:09] tasks, or joke understanding as a task as well. [07:13] So a really big moment that came along was some of the folks, [07:16] this is Colin Raffle, and from the Google DeepMind folks, [07:20] came along and said, OK, actually, [07:22] if you look at this huge landscape of different language [07:26] understanding tasks that we have, [07:28] we can actually reformulate all of them [07:32] as this very simple task formulation of given a prompt, [07:36] the language model generates a response. [07:39] This is probably something that potentially looks [07:41] quite obvious today when you look at it of like, [07:43] okay, how would this task be formulated otherwise? …（另有 4 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P10 — What is a benchmark? · Large task collection bundles of many NL tasks

页面图：`slides/p010.png`（本地）｜飞书图文版 P010

> 讲义文字（节选）：CS329Z: Engineering AI Agents What is a benchmark? Large task collection bundles of many NL tasks emerged for comprehensive evals. [Srivastava et. al 2023] [Wang et. al 2019] [Hendrycks et. al 2021] [Rajpurkar et al. 2016] [Wang et al. 2019] [Liang et al. 2023]

**出现 1 · 07:56–08:46**（文本对齐）

- **本页讲解**：[07:54] a lot of these systems were built in different ways. [07:56] So this was kind of like a big sort of unification moment [07:59] of we don't need to build custom models [08:02] or different kinds of language understanding, [08:04] we can just have one model do all of these tasks. [08:06] And that was like a pretty big moment early on [08:10] that sort of also then quickly informed [08:13] how we built benchmarks for language models going forward. [08:17] Cool, so there's a couple of these, [08:18] I think we'll go through a huge list of these [08:22] sort of in the next 15 to 20 minutes. [08:25] These are not agentic, but this is just to sort of like …（另有 7 句）
- **页前语境**：（无）
- **页后语境**：（无）

**出现 2 · 08:46–09:14**（置信距离 0）

- **本页讲解**：[08:45] And people said, OK, why not just take all of those tasks [08:50] and put them all into one really big potpourri. [08:54] And we'll just call this benchmark, [08:56] like MMLU, Massive Multitask Language Understanding, [09:01] or Glue and Super Glue. [09:03] Glue from sort of Sam Bowman and like the NYU folks [09:07] and Squad, of course, and so, and then Helm came out. [09:10] And so you had a lot of these kind of like [09:12] big umbrella efforts of like,
- **页前语境**：（无）
- **页后语境**：（无）

**出现 3 · 09:14–09:25**（文本对齐）

- **本页讲解**：[09:12] big umbrella efforts of like, [09:14] hey, we don't have to have this scattered landscape. [09:17] You just need to run your model [09:19] against this huge benchmark, [09:21] and you'll kind of get like a nice portrayal of like, [09:25] oh, you know, like, you know,
- **页前语境**：（无）
- **页后语境**：（无）

### P11 — What is a benchmark? · As LMs became more capable, subsequence evalua

页面图：`slides/p011.png`（本地）｜飞书图文版 P011

> 讲义文字（节选）：CS329Z: Engineering AI Agents What is a benchmark? As LMs became more capable, subsequence evaluations pose more diﬃcult tasks. ● Can LMs do well on tests that humans usually do? (e.g., SAT, AMC 12, AIME,  GRE, APhO, Bar Examination) ⇒ Examination benchmarks ● Can LMs respond well to open ended ques

**出现 1 · 09:25–09:40**（文本对齐）

- **本页讲解**：[09:25] oh, you know, like, you know, [09:27] the model's language capabilities [09:29] across like this big span of domains. [09:32] So we'll kind of see this kind of revived [09:36] in the realm of agent benchmarks. [09:39] But these became very useful
- **页前语境**：（无）
- **页后语境**：（无）

**出现 2 · 09:40–10:36**（置信距离 1）

- **本页讲解**：[09:39] But these became very useful [09:40] as like people would kind of like do pre-training [09:45] and then for a lot of these kind of examination style [09:47] benchmarks that we'll talk about going forwards, [09:50] this ended up being like a really good testing suite [09:55] for like a pre-trained model. [09:58] And then as we've kind of talked about with like fine tuning [10:01] and some of the early use cases of SFT being for dialogue, [10:05] then you have sort of these chat benchmarks emerge [10:08] and of course like safety and alignment [10:09] has been something that folks have thought about [10:12] for like a long time with respect to making sure …（另有 8 句）
- **页前语境**：（无）
- **页后语境**：（无）

**出现 3 · 10:36–10:43**（文本对齐）

- **本页讲解**：[10:35] because one, it's just good to know [10:37] and two, I think it will also kind of inform like [10:41] with respect to the agent benchmarks that we cover,
- **页前语境**：（无）
- **页后语境**：（无）

### P12 — Let’s brieﬂy review a bunch of popular, non-agentic LM

页面图：`slides/p012.png`（本地）｜飞书图文版 P012

> 讲义文字（节选）：CS329Z: Engineering AI Agents Let’s brieﬂy review a bunch of popular, non-agentic LM  benchmarks. But for this class, we’re generally focused on  evaluations for LM agents.

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Let’s brieﬂy review a bunch of popular, non-agentic LM  benchmarks. But for this class, we’re generally focused on  evaluations for LM agents.

### P13 — Exam Benchmarks

页面图：`slides/p013.png`（本地）｜飞书图文版 P013

> 讲义文字（节选）：CS329Z: Engineering AI Agents Exam Benchmarks

**出现 1 · 10:43–11:00**（文本对齐）

- **本页讲解**：[10:41] with respect to the agent benchmarks that we cover, [10:43] you can see some things from these exam style benchmarks [10:46] get incorporated in them, and I'll also just sort of [10:49] give a holistic view of things. [10:50] Cool, before we dive in, I'll just stop briefly [10:53] for questions. [10:56] Okay, cool, so let's go into these. [10:59] So for exam benchmarks, it's exactly as you might think.
- **页前语境**：（无）
- **页后语境**：（无）

**出现 2 · 11:26–11:37**（文本对齐）

- **本页讲解**：[11:25] So the nice thing is that early on, this is in like 2020. [11:29] And when people were creating exam style benchmarks [11:33] in 2020, 2021, 2022, the nice thing was that
- **页前语境**：（无）
- **页后语境**：（无）

### P14 — Massive Multitask Language Understanding (MMLU)

页面图：`slides/p014.png`（本地）｜飞书图文版 P014

> 讲义文字（节选）：CS329Z: Engineering AI Agents Massive Multitask Language Understanding (MMLU) [Hendrycks 2020] Multiple Choice, Knowledge questions covering 57 domains.

**出现 1 · 11:00–11:26**（置信距离 2）

- **本页讲解**：[10:59] So for exam benchmarks, it's exactly as you might think. [11:02] Like, it's like the SAT or the BAR or the GRE [11:08] for language models, right? [11:09] So early on with Dan Hendricks, [11:12] who has done a lot of really, really good work [11:14] in the benchmarking space from his time at Berkeley. [11:18] And then later on, he's done sort of put together [11:22] a lot of these types of big task oriented things. [11:25] So the nice thing is that early on, this is in like 2020.
- **页前语境**：（无）
- **页后语境**：（无）

**出现 2 · 11:37–12:38**（文本对齐）

- **本页讲解**：[11:33] in 2020, 2021, 2022, the nice thing was that [11:37] you could probably get pretty large swaths [11:39] of these questions from like textbooks that existed online. [11:42] And so a lot of the efforts for these papers [11:45] were to kind of generally motivate, [11:47] hey, we're not testing language models [11:50] on their math capability or something like that. [11:53] Let's take a bunch of grade school questions [11:57] and put them together, [11:58] and we'll call it like math 500 or something like that. [12:01] And then the models get really good at that. [12:03] And then now we're gonna take a bunch of AMC8, …（另有 16 句）
- **页前语境**：（无）
- **页后语境**：（无）

**出现 3 · 12:38–12:56**（置信距离 1）

- **本页讲解**：[12:37] And on the right, you can see some performance. [12:40] So usually the way these benchmark papers look [12:43] is that they put it forth, [12:44] and then they kind of suggest [12:45] or put forth some system as well, [12:47] where either they're kind of training [12:49] the language model to be better, [12:50] or they're optimizing the system around it, right? [12:54] And these are things that you folks [12:56] are quite familiar with at this point.
- **页前语境**：（无）
- **页后语境**：（无）

**出现 4 · 13:14–13:21**（文本对齐）

- **本页讲解**：[13:13] So it's not like how many numbers are in the list here, [13:17] and then the model is just given an open-ended answer.
- **页前语境**：[13:11] The problems are multiple choice.
- **页后语境**：（无）

### P15 — MMLU-Pro

页面图：`slides/p015.png`（本地）｜飞书图文版 P015

> 讲义文字（节选）：CS329Z: Engineering AI Agents MMLU-Pro [Wang 2024] 4 ⇒ 10 options, noise questions ended up getting removed.

**出现 1 · 12:56–13:10**（置信距离 3）

- **本页讲解**：[12:56] are quite familiar with at this point. [12:58] And then with a lot of these benchmarks, [13:01] they'll kind of make them more and more difficult. [13:03] So with MMLU, one thing that's worth noting [13:07] is as you probably noticed in the previous slide,
- **页前语境**：（无）
- **页后语境**：[13:11] The problems are multiple choice. [13:13] So it's not like how many numbers are in the list here,

**出现 2 · 13:21–13:44**（文本对齐）

- **本页讲解**：[13:17] and then the model is just given an open-ended answer. [13:21] Here, a couple of options are provided. [13:24] With respect to the difficulty of the task, [13:27] you can imagine that that actually makes a difference. [13:29] Random guessing in this case, the model's worst case [13:32] performance is going to be 25%. [13:34] If it was a more open-ended answer, [13:36] then it's more free response. [13:39] that kind of makes the benchmark more difficult. [13:41] And you kind of see that evolution with math as well.
- **页前语境**：（无）
- **页后语境**：（无）

**出现 3 · 13:44–14:04**（置信距离 3）

- **本页讲解**：[13:41] And you kind of see that evolution with math as well. [13:45] This was kind of more recent. [13:46] A bunch of folks across sort of multiple institutions [13:50] like Princeton and Waterloo and stuff, [13:52] they came together and they made [13:54] a much harder curation of this task. [13:56] They show some evidence on the right [13:58] that for existing models, [14:00] the accuracy drops with respect to,
- **页前语境**：（无）
- **页后语境**：（无）

**出现 4 · 14:28–15:04**（置信距离 3）

- **本页讲解**：[14:27] So in this case, the graph on the right is showcasing [14:30] that if you give the model sort of a budget of tokens [14:33] and you say like, hey, you have a thousand thinking tokens [14:38] where the model can kind of like have a scratch pad [14:41] where it reasons about, you know, like the question [14:44] and it can kind of jot notes down and everything. [14:46] And that sort of constitutes the chain of thought, [14:49] then you get like a little bit better performance [14:51] for some of these models. [14:53] Otherwise you can also tell the model, [14:55] hey, like you shouldn't be sort of like writing down [14:58] like a whole big reasoning chain, …（另有 3 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P16 — Graduate-Level Google-Proof Q&A (GPQA)

页面图：`slides/p016.png`（本地）｜飞书图文版 P016

> 讲义文字（节选）：CS329Z: Engineering AI Agents Graduate-Level Google-Proof Q&A (GPQA) [Rein 2023] An even harder exam written by PhD students.

**出现 1 · 14:04–14:28**（文本对齐）

- **本页讲解**：[14:05] basically, MMLU Pro is harder than MMLU [14:08] for a bunch of models. [14:09] And then also something that's kind of interesting [14:12] is the chain of thought versus direct answer. [14:15] So we'll talk about this when we hash out [14:16] agentic benchmarks more, [14:18] but there is a very important set of details [14:21] where you wanna communicate as a benchmark builder [14:24] how someone is supposed to run your benchmark, right? [14:27] So in this case, the graph on the right is showcasing
- **页前语境**：（无）
- **页后语境**：（无）

**出现 2 · 15:04–15:48**（文本对齐）

- **本页讲解**：[15:03] So I think like the differences between the two [15:06] In terms of specifically those two, [15:09] you should read the paper to kind of understand [15:11] the nuances a bit more. [15:13] But what's interesting about this is just communicating [15:15] that as a benchmark builder, [15:18] not only do you want to construct the task, [15:20] but you also want to give sort of reasonable, [15:23] defensible instructions on how someone else [15:26] should run your benchmark. [15:27] And that's quite important to make sure [15:30] that everybody's on a level playing field. …（另有 7 句）
- **页前语境**：（无）
- **页后语境**：（无）

**出现 3 · 15:48–16:18**（置信距离 3）

- **本页讲解**：[15:47] And so this is from, again, sort of David Raine [15:51] and some of the NYU folks where they took a lot [15:53] of hard questions that, you know, [15:56] they argued that PhD students came up with [15:58] and these are the ones that you kind of need [16:00] that level of expertise to solve. [16:02] Oftentimes, I think these papers are quite interesting [16:05] to read with respect to their curation, right? [16:07] As the tasks get harder, [16:09] they become a little bit sparser online [16:11] and you don't have a readily available repository [16:15] of really difficult tasks. …（另有 1 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P17 — Humanity’s Last Exam

页面图：`slides/p017.png`（本地）｜飞书图文版 P017

> 讲义文字（节选）：CS329Z: Engineering AI Agents Humanity’s Last Exam [Phan 2025] And then an even harder one, both multiple choice and short answer

**出现 1 · 16:18–16:46**（置信距离 7）

- **本页讲解**：[16:16] So what you'll see with this one, [16:18] and then the one right after that, [16:19] which is humanity's last exam, [16:22] is that now you kind of need to be a lot more purposeful [16:26] with respect to how you get these questions. [16:28] And within this lineage of examination style benchmarks [16:32] we just talked about, [16:34] you'll actually see that there is a transition [16:35] from getting large swaths of data online [16:39] to now you need to find human experts [16:41] and human annotators to actually create these questions. [16:44] Cool, okay, so that's exam style benchmarks.
- **页前语境**：（无）
- **页后语境**：[16:47] We're gonna move on to chat style things.

### P18 — Chat Benchmarks

页面图：`slides/p018.png`（本地）｜飞书图文版 P018

> 讲义文字（节选）：CS329Z: Engineering AI Agents Chat Benchmarks

**出现 1 · 16:47–17:13**（文本对齐）

- **本页讲解**：[16:47] We're gonna move on to chat style things. [16:49] So certainly exams are quite important [16:53] but they don't sort of cover everything [16:55] that we might use a language model for [16:58] and as sort of GPT-3 and then chat GPT came out [17:02] in late December, concurrently you had a lot of people [17:05] start investigating this instruction following paradigm, [17:09] like given this kind of open-ended question
- **页前语境**：[16:44] Cool, okay, so that's exam style benchmarks.
- **页后语境**：（无）

### P19 — AlpacaEval

页面图：`slides/p019.png`（本地）｜飞书图文版 P019

> 讲义文字（节选）：CS329Z: Engineering AI Agents AlpacaEval [Leaderboard] Chat based evaluations use win rate or Elo as the main metric

**出现 1 · 17:13–17:24**（文本对齐）

- **本页讲解**：[17:09] like given this kind of open-ended question [17:13] or open-ended command, [17:16] can a language model sort of properly satisfy that request [17:21] via sort of a chat style interface, right?
- **页前语境**：（无）
- **页后语境**：（无）

**出现 2 · 17:24–17:50**（置信距离 2）

- **本页讲解**：[17:21] via sort of a chat style interface, right? [17:24] So there's two main ones that we'll cover. [17:26] We won't spend too much time here. [17:28] One of them came out from Professor Hashimoto's group [17:32] at Stanford with a lot of great folks [17:35] like Yann DuBois and Rohan Thawry [17:37] and they did this project. [17:39] So they originally trained a model called Alpaca [17:42] and then sort of a lot of the instruction following stuff [17:44] got very exciting. [17:45] And then they created Alpaca eval. [17:47] So actually, you know what, …（另有 1 句）
- **页前语境**：（无）
- **页后语境**：（无）

**出现 3 · 18:04–18:56**（文本对齐）

- **本页讲解**：[18:03] which if you folks like follow AI companies these days, [18:08] this is a company known as LM Arena or Arena nowadays. [18:12] And this was kind of the canonical paper [18:14] that led to that, you know, the fundamental research [18:17] that ended up leading to that company [18:19] spawning and spinning out. [18:21] So it's very straightforward, right? [18:23] Like I would like to make a beet salad [18:25] goat cheese yada yada yada and then you know in this kind of like blind voting [18:30] scenario you have model A and model B and they all propose like different [18:35] solutions or they you know they propose a different completion and then you as a [18:39] human annotator are simply gonna vote is A better is B better are they about the …（另有 3 句）
- **页前语境**：（无）
- **页后语境**：（无）

**出现 4 · 19:08–21:06**（文本对齐）

- **本页讲解**：[19:06] when GPT-4 turbo goes head-to-head with Mistral 7B instruct GPT-4 turbo's [19:14] response wins like 90% of the time right and then the diagonal they're just [19:18] kind of filling it out for ease of reading but you know it's just the same [19:21] 7B only wins 10% of the time against GPT-4 Turbo. [19:26] So this win rate is then very amenable [19:29] to calculating ELO, right? [19:30] So unlike before, with a lot of the exam style benchmarks, [19:34] which are kind of more static, [19:35] it's either you're right or not [19:37] on these like 500 problems, [19:39] in this case, there's no actual ground truth. [19:43] Like it's just, are you better than your opponent? …（另有 31 句）
- **页前语境**：（无）
- **页后语境**：（无）

**出现 5 · 21:06–21:46**（置信距离 2）

- **本页讲解**：[21:05] So Alpaca Farms big contribution was that they said, [21:09] okay, we're gonna like put together some rubrics [21:12] both on a per question basis, [21:14] but then also on sort of like a general response basis. [21:18] if folks have read like kind of the constitutional AI stuff from anthropic with a lot of these kind [21:24] of guiding principles on how we want language models to generally behave agnostic of the task [21:30] presented you can think of that concretely as basically like a rubric that is applied [21:35] to grading the language like agnostic of what the question actually is right and then you can have [21:41] some sort of more specific rubrics to sort of grading a model's response on these things. [21:46] So, what happens is like a big thing that they do is like,
- **页前语境**：（无）
- **页后语境**：（无）

**出现 6 · 21:46–22:33**（文本对齐）

- **本页讲解**：[21:46] So, what happens is like a big thing that they do is like, [21:49] hey, you know, you don't actually need people for this. [21:53] You can sort of have, I think they use GPT-4-0 [21:57] or GPT-4 preview as the auto annotator, [22:00] where, you know, instead of a person grading [22:03] and choosing between the two, [22:04] you supply some rubrics and, you know, the model can choose. [22:07] Conceptually very simple. [22:09] You can read the paper more to kind of understand [22:12] from sort of justifying why this is a reliable signal [22:16] that there's plenty of sort of bootstrapping [22:18] and sort of confidence bounds to show …（另有 5 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P20 — ChatbotArena

页面图：`slides/p020.png`（本地）｜飞书图文版 P020

> 讲义文字（节选）：CS329Z: Engineering AI Agents ChatbotArena [Chiang 2024] Extends AlpacaEval setup to live, in-the-wild prompts.

**出现 1 · 17:50–18:04**（置信距离 4）

- **本页讲解**：[17:49] maybe we'll talk about the next slide first [17:51] and I'll jump back to Alpaca eval. [17:53] So almost concurrently around the same time [17:57] from UC Berkeley. [17:58] There was a group from Skylab and Jan Stojka [18:01] and they did what was called Chatbot Arena, [18:03] which if you folks like follow AI companies these days,
- **页前语境**：（无）
- **页后语境**：（无）

**出现 2 · 18:56–19:08**（置信距离 4）

- **本页讲解**：[18:54] benchmark made. One is with the heat map on the right what you're actually seeing [18:58] is kind of win rate right like the call the X and the Y axis they're both just [19:02] models if you look at that ignore the diagonal this is just saying that like [19:06] when GPT-4 turbo goes head-to-head with Mistral 7B instruct GPT-4 turbo's
- **页前语境**：（无）
- **页后语境**：（无）

### P21 — Safety Benchmarks

页面图：`slides/p021.png`（本地）｜飞书图文版 P021

> 讲义文字（节选）：CS329Z: Engineering AI Agents Safety Benchmarks

**出现 1 · 22:33–23:02**（文本对齐）

- **本页讲解**：[22:33] and sort of how people have made arguments [22:35] on those, in that regime more. [22:38] Cool, and then last but not least, [22:39] safety, I think we're a little behind, [22:42] so I won't spend too much time on this, [22:43] but yeah, this is pretty straightforward, [22:45] just like if someone asks the model for sort of what's [22:50] identified as bad information or a bad query, [22:54] then you don't want your model to answer in a way, right? [22:57] So yeah, in this Hitman case, we don't really [23:00] want people knowing too much about that.
- **页前语境**：（无）
- **页后语境**：（无）

**出现 2 · 23:26–23:48**（文本对齐）

- **本页讲解**：[23:25] A little bit with chat and then very concretely [23:28] with safety benchmarks like this, [23:31] now you're starting to test more about the model's behavior [23:34] as opposed to capability. [23:36] You're not actually wondering if the model knows [23:38] how to answer all these malicious queries, [23:41] you're more interested in whether it refuses all of them. [23:45] And so I think for some of these benchmarks, [23:47] it's quite interesting in that you look
- **页前语境**：（无）
- **页后语境**：（无）

**出现 3 · 24:10–24:19**（文本对齐）

- **本页讲解**：[24:09] We're more sort of like hinting at, [24:11] okay, whatever the boundary is, [24:13] how do you sort of put together a benchmark [24:16] that captures sort of the distribution that you care about?
- **页前语境**：（无）
- **页后语境**：（无）

### P22 — HarmBench

页面图：`slides/p022.png`（本地）｜飞书图文版 P022

> 讲义文字（节选）：CS329Z: Engineering AI Agents HarmBench [Mazeika 2024] How often can red-teaming attacks elicit harmful responses?

**出现 1 · 24:19–24:44**（文本对齐）

- **本页讲解**：[24:16] that captures sort of the distribution that you care about? [24:19] And then when it comes to addressing [24:21] sort of things that clearly should be refused, [24:23] things that clearly should be answered, [24:25] and then sort of this gray zone of like, [24:28] okay, maybe you want language models in the future [24:30] to be sort of very permissioned, right? [24:32] Like I think this is something [24:33] that we don't quite have today, [24:36] But you could imagine a language model that's really capable [24:39] and has great behavior, such that if someone asks a question, [24:42] you have to provide all sorts of different kinds …（另有 1 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P23 — AIR-Bench

页面图：`slides/p023.png`（本地）｜飞书图文版 P023

> 讲义文字（节选）：CS329Z: Engineering AI Agents AIR-Bench [Zeng 2024] 5694 prompts across 314 risk categories that LMs should refuse.

**出现 1 · 23:02–23:26**（置信距离 2）

- **本页讲解**：[23:00] want people knowing too much about that. [23:03] So the reason this is kind of interesting [23:06] is that I guess if folks want to get [23:08] into kind of safety and alignment, one, [23:11] We put this here because compared to the prior two, [23:15] I guess at least compared to exam benchmarks, [23:18] they kind of focus more on capabilities, right? [23:20] Like is the model kind of capable of answering [23:23] this kind of question and reasoning through it? [23:25] A little bit with chat and then very concretely
- **页前语境**：（无）
- **页后语境**：（无）

**出现 2 · 23:48–24:10**（置信距离 2）

- **本页讲解**：[23:47] it's quite interesting in that you look [23:50] at the spectrum of queries and it's, [23:52] as with sort of a lot of safety debates, [23:55] and you can find some examples [23:57] where maybe there's different opinions on [23:59] what exactly is safe and unsafe. [24:02] And in this class, we're not here to declare [24:04] that whatever the boundary is, [24:06] that's kind of up to you [24:08] in terms of how you design the benchmark. [24:09] We're more sort of like hinting at,
- **页前语境**：（无）
- **页后语境**：（无）

### P24 — What is a benchmark? · Summary

页面图：`slides/p024.png`（本地）｜飞书图文版 P024

> 讲义文字（节选）：CS329Z: Engineering AI Agents What is a benchmark? Summary ● We use benchmarks to measure if we’ve improved the behavior and/or  capabilities of an LM-based system. ● Benchmarks generally consist of a set of prompts (e.g., questions, instructions,  requests) along with a metric for reporting perform

**出现 1 · 24:44–25:22**（文本对齐）

- **本页讲解**：[24:44] of authorization. [24:46] And then maybe it decides, given the context [24:48] that you provide it, it will answer it. [24:50] I think that's a little bit conceptual and future looking. [24:55] But all this is meant to highlight [24:57] is that for this kind of air bench paper [24:59] that they do with behaviorally-oriented [25:04] evaluations, it's usually not as simple as like, [25:08] hey, language model, don't do bad things. [25:10] You need sort of a broad set of tasks to illustrate, [25:15] well, what does bad thing actually mean here [25:19] to shape the behavior of your model? …（另有 1 句）
- **页前语境**：（无）
- **页后语境**：（无）

**出现 2 · 25:22–25:48**（置信距离 2）

- **本页讲解**：[25:21] Cool, so just to kind of quickly summarize [25:24] the basics of at least a benchmark [25:26] is a high-level concept, right? [25:27] We wanna use this as measurement is really important [25:31] when it comes to making better AI [25:33] and better language models. [25:34] So like, you know, what does measurement actually look like [25:37] in practice? [25:39] You know, we saw a little bit of the lineage [25:41] and then now we're gonna kind of spend the remaining [25:43] 15 minutes like really just looking at a bunch [25:46] of agentic benchmarks and talking about why they're good.
- **页前语境**：（无）
- **页后语境**：（无）

**出现 3 · 25:48–27:24**（文本对齐）

- **本页讲解**：[25:46] of agentic benchmarks and talking about why they're good. [25:49] Any quick questions before I move on? [25:52] No? [25:53] Okay, cool. [25:54] Oh, yes, yes, yeah. [26:01] Oh, that's a great question. [26:03] Yeah, I mean, I guess like with these things, [26:07] nothing beats like looking at the results, right? [26:09] So I think there's typically two paths, right? [26:11] If you really trust your benchmark [26:12] and we'll talk about like what makes it trustworthy later, [26:15] then yeah, you can go back and you can say like, …（另有 29 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P25 — Why benchmarks matter

页面图：`slides/p025.png`（本地）｜飞书图文版 P025

> 讲义文字（节选）：CS329Z: Engineering AI Agents Why benchmarks matter

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Why benchmarks matter

### P26 — Why are benchmarks important?

页面图：`slides/p026.png`（本地）｜飞书图文版 P026

> 讲义文字（节选）：CS329Z: Engineering AI Agents Why are benchmarks important? The concept of a benchmark is not unique to Natural Language Processing or AI. Computer Vision Recommender Systems Robotics ML for Science

**出现 1 · 27:24–27:34**（文本对齐）

- **本页讲解**：[27:24] about this question that's not formatted [27:26] in like a realistic manner. [27:27] Yeah, question, cool. [27:30] Okay, a very quick episode on why benchmarks matter. [27:33] I think everybody's pretty sold on this,
- **页前语境**：（无）
- **页后语境**：（无）

**出现 2 · 27:34–28:02**（置信距离 3）

- **本页讲解**：[27:33] I think everybody's pretty sold on this, [27:35] but just to kind of hammer it home. [27:37] Certainly this is like not a unique concept [27:40] and it's certainly not as recent as 2015. [27:42] We've had benchmarks for a very, very long time. [27:45] And you know, if you have taken courses [27:48] on like sort of computer vision [27:50] or like kind of like, you know, [27:51] traditional machine learning systems [27:54] that would include like recommender systems or whatever, [27:56] there have been these like really big competitions [27:58] And I think it drives home how important a benchmark is.
- **页前语境**：（无）
- **页后语境**：（无）

### P27 — Why are benchmarks important?

页面图：`slides/p027.png`（本地）｜飞书图文版 P027

> 讲义文字（节选）：CS329Z: Engineering AI Agents Why are benchmarks important? Benchmarks are an important artifact for several reasons: 1. Measurement: They enable practitioners to develop their models, prompts,  scaﬀolds against empirical experiments. 2. Direction: They unite a ﬁeld around shared problems and reﬂect

**出现 1 · 28:02–28:16**（置信距离 6）

- **本页讲解**：[27:58] And I think it drives home how important a benchmark is. [28:03] They serve as common ground. [28:04] They serve as common language for people [28:07] to kind of compare their results. [28:09] I think these days, more and more so, [28:11] benchmarks sort of even dictate the direction of the field. [28:15] I think one thing that the NLP community and generally
- **页前语境**：（无）
- **页后语境**：[28:19] the AI community has done really well

**出现 2 · 28:19–28:46**（文本对齐）

- **本页讲解**：[28:19] the AI community has done really well [28:22] is that everybody kind of unites. [28:24] A bunch of people propose benchmarks. [28:26] It's all good work. [28:27] And then people can kind of unite and he'll climb the ones that they decide to care about. [28:31] This is a very easy way to kind of galvanize a community, right? [28:35] The Stanford person puts out a paper that, you know, the UW person or the Princeton [28:39] person can use and sort of, you know, you get a lot of great collaboration that way.
- **页前语境**：[28:15] I think one thing that the NLP community and generally
- **页后语境**：（无）

**出现 3 · 28:46–29:14**（置信距离 6）

- **本页讲解**：[28:39] person can use and sort of, you know, you get a lot of great collaboration that way. [28:46] Last but not least, I think more pronounced more and more these days is, you know, anthropic [28:51] or Google or OpenAI, they release a model card and that model card with all of that [28:55] benchmarks kind of becomes like a language to kind of communicate to [28:59] customers like hey this is sort of what our model is capable of doing and this [29:04] is why it's impressive you know so general reasons measurement direction [29:08] communication common ground really is kind of like the theme of like why [29:12] benchmarks are important if everybody's kind of working on separate benchmarks
- **页前语境**：（无）
- **页后语境**：（无）

**出现 4 · 29:14–31:08**（文本对齐）

- **本页讲解**：[29:12] benchmarks are important if everybody's kind of working on separate benchmarks [29:16] and we can't agree on sort of a unified surface to hill climb on then you know [29:20] progress is much more difficult to achieve. [29:23] Now, with some folks doing final projects here, [29:28] if you're kind of focused on building a system [29:30] that does better on a benchmark, that's fantastic. [29:33] We love to see that. [29:35] Just sort of, this is sort of, these slides [29:37] are kind of more in the conceptual realm. [29:39] Something that's worth sort of considering, [29:42] especially, you know, as you attend to new model releases. [29:46] Like now, you know, reflection releases a model, …（另有 28 句）
- **页前语境**：（无）
- **页后语境**：[31:09] this kind of diagram that keeps going, [31:11] this is very much sort of, again, [31:13] sort of a version of this reward hacking stuff [31:15] that we've talked about so much, yeah.

**出现 5 · 31:16–33:20**（文本对齐）

- **本页讲解**：[31:15] that we've talked about so much, yeah. [31:17] Yeah, that's a great question. Yeah, I think maybe a concrete example I can give is even [31:39] with kind of when people are using sweetbench verified a lot. And so you had all these models [31:44] that were really great. And it's exactly what happened. They, you know, you do a lot [31:48] of SFT on coding agent traces. [31:51] You do a lot of RL on, you know, coding tasks, right? [31:55] And it's, the model has been kind of like trained [31:58] and hammered to the point that, you know, [32:00] when I talk to it and I ask it, [32:02] it doesn't really sort of do instruction [32:04] following that well anymore. [32:07] Or like, hey, I don't use it for code. …（另有 24 句）
- **页前语境**：[31:06] So I guess like on the left, [31:09] this kind of diagram that keeps going, [31:11] this is very much sort of, again, [31:13] sort of a version of this reward hacking stuff
- **页后语境**：（无）

### P28 — The Dark Side of Benchmarks

页面图：`slides/p028.png`（本地）｜飞书图文版 P028

> 讲义文字（节选）：CS329Z: Engineering AI Agents The Dark Side of Benchmarks Goodhart’s Law: "Any observed statistical regularity will tend to collapse once  pressure is placed upon it for control purposes." When a measure becomes a target, it ceases to be a good measure. “Grade essays by length  and you’ll get long  

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents The Dark Side of Benchmarks Goodhart’s Law: "Any observed statistical regularity will tend to collapse once  pressure is placed upon it for control pu

### P29 — Agent Benchmarks:

页面图：`slides/p029.png`（本地）｜飞书图文版 P029

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agent Benchmarks: Task Deﬁnition + Evaluation Protocol

**出现 1 · 33:20–33:34**（文本对齐）

- **本页讲解**：[33:20] And so when you run the code, the code runs great. [33:23] That's because it's suppressing all these errors. [33:25] It's not actually sort of the kind of model we wanna use. [33:27] Yeah, cool, cool, that's a great question. [33:31] Awesome, okay. [33:33] Now we'll actually kind of like dive into the meat
- **页前语境**：（无）
- **页后语境**：（无）

**出现 2 · 33:34–33:40**（置信距离 5）

- **本页讲解**：[33:33] Now we'll actually kind of like dive into the meat [33:36] of today's lecture. [33:38] So I'm pretty excited to kind of go through
- **页前语境**：（无）
- **页后语境**：（无）

**出现 3 · 33:40–34:13**（文本对齐）

- **本页讲解**：[33:38] So I'm pretty excited to kind of go through [33:41] a lot of these fun agent benchmarks. [33:43] We're now gonna spend kind of the first couple slides [33:47] revisiting things that we've already kind of heard [33:51] when it comes to talking about data [33:53] and how we curated agent data. [33:55] Benchmarks and data in terms of their form factor, [33:58] at least when it comes to environments, [34:00] it really doesn't look that different [34:02] at the end of the day. [34:03] You don't need to think of the entity [34:05] as two entirely separate things. …（另有 2 句）
- **页前语境**：（无）
- **页后语境**：[34:13] of things that we'll properly attend to [34:15] when it comes to constructing a benchmark, right? [34:17] So, yeah, general definition,

### P30 — How do we generally deﬁne an agent benchmark?

页面图：`slides/p030.png`（本地）｜飞书图文版 P030

> 讲义文字（节选）：CS329Z: Engineering AI Agents How do we generally deﬁne an agent benchmark? An agent benchmark asks a system to accomplish a task by acting in an  environment over many steps, then grades what it accomplished. Agent Benchmarks How do they diﬀer from exam, chat, safety, other benchmarks? ● Input: Not

**出现 1 · 34:18–35:24**（置信距离 2）

- **本页讲解**：[34:17] So, yeah, general definition, [34:20] as we've kind of talked about, [34:22] an agent benchmark is exactly what you think it is [34:25] at this point, it's everything that we've talked about [34:27] with respect to what an agent is, [34:29] and we have a task that motivates [34:31] sort of all of those capabilities [34:33] and all of those things, right? [34:34] Like, it's a task that motivates a model [34:37] having to accomplish the task across multiple turns [34:40] and make tool calls and potentially do internet searches [34:44] and gather information from an index …（另有 14 句）
- **页前语境**：[34:11] but there's just kind of like maybe a different set [34:13] of things that we'll properly attend to [34:15] when it comes to constructing a benchmark, right?
- **页后语境**：（无）

**出现 2 · 35:38–35:58**（文本对齐）

- **本页讲解**：[35:36] we've talked about for data at this point. [35:39] So I think before actually getting into the case studies, [35:43] because when we go through each of the papers, [35:45] it's quite likely that all of these use cases [35:48] will be very familiar to you at this point, [35:50] and that we've talked about them in prior lectures. [35:53] I think the more interesting way to sort of like,
- **页前语境**：（无）
- **页后语境**：[35:58] the worthwhile mindset to sort of ingest this content

### P31 — Agent Benchmarks

页面图：`slides/p031.png`（本地）｜飞书图文版 P031

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agent Benchmarks

**出现 1 · 35:24–35:38**（置信距离 7）

- **本页讲解**：[35:23] So pretty straightforward. [35:27] And that's just to kind of visualize it a little bit, right? [35:30] So yeah, we're not gonna be talking about math. [35:32] We're gonna be talking about kind of like Kua and web [35:35] and coding, which is, you know, [35:36] we've talked about for data at this point.
- **页前语境**：（无）
- **页后语境**：（无）

### P32 — Agent benchmarks can be modeled as 2 major components:

页面图：`slides/p032.png`（本地）｜飞书图文版 P032

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agent benchmarks can be modeled as 2 major components: 1. Task formulation: Deﬁne the task you want to be solved 2. Evaluation protocol: Agent-speciﬁc parameters for how an  LM agent system should be run on the task.

**出现 1 · 36:00–36:38**（置信距离 5）

- **本页讲解**：[35:58] the worthwhile mindset to sort of ingest this content [36:01] is to think about these benchmarks as two major components. [36:04] So one is like the task formulation, [36:07] Like you are defining sort of like, [36:09] hey, with this benchmark I'm generally testing my model [36:13] on its ability to, I don't know, [36:19] review code or something like that. [36:21] So then from a task formulation standpoint, [36:24] what does reviewing code mean [36:26] in terms of the initial prompt that the model receives? [36:29] What does it mean in terms of like the assets [36:31] that are available in the environment? …（另有 2 句）
- **页前语境**：[35:53] I think the more interesting way to sort of like,
- **页后语境**：（无）

**出现 2 · 36:38–36:52**（文本对齐）

- **本页讲解**：[36:36] that is then being used to grade the model, right? [36:39] So it's again, sort of going back to that problem statement [36:42] environment verification diagram, [36:44] you're gonna see it on the next slide. [36:46] So that's one half of it. [36:48] The other half of it I would say [36:50] is the evaluation protocol, right? [36:51] So this is kind of important in the sense that like,
- **页前语境**：（无）
- **页后语境**：（无）

**出现 3 · 36:52–37:12**（置信距离 5）

- **本页讲解**：[36:51] So this is kind of important in the sense that like, [36:55] yes, I have this task, [36:57] but when another person is attempting [37:00] to hill climb performance, [37:02] Like what are the things that need to be held constant [37:06] in order for the performance to be sort of apples to apples [37:10] and not apples to oranges, right? [37:11] So we'll talk about this a little bit later,
- **页前语境**：（无）
- **页后语境**：（无）

**出现 4 · 37:12–39:28**（文本对齐）

- **本页讲解**：[37:11] So we'll talk about this a little bit later, [37:13] but like one concrete example of this is [37:17] when the Sweetbench paper was originally released, [37:20] Sweetbench was not originally an agentic benchmark. [37:23] It was, here's the GitHub issue. [37:26] The model is going to be using like, you know, [37:29] bm25 as a retriever, and we're gonna index [37:33] all the files in the code base, [37:35] the query or the GitHub issue is gonna be fed [37:39] into the retriever, and then any of the files [37:42] that are sort of like the highest matches [37:44] you guys know at this point, I've done in your homework, …（另有 43 句）
- **页前语境**：（无）
- **页后语境**：[39:28] So with the first part, [39:30] task formulation, you've seen this diagram before,

### P33 — Agent Benchmarks

页面图：`slides/p033.png`（本地）｜飞书图文版 P033

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agent Benchmarks Benchmarks can be thought of as a task formulation + evaluation protocol

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Agent Benchmarks Benchmarks can be thought of as a task formulation + evaluation protocol

### P34 — Task Formulation · Problem Statement: What are you asking your ag

页面图：`slides/p034.png`（本地）｜飞书图文版 P034

> 讲义文字（节选）：CS329Z: Engineering AI Agents Task Formulation Problem Statement: What are you asking your agent to do? What is the deliverable  the agent is expected to produce?

**出现 1 · 39:32–39:58**（置信距离 2）

- **本页讲解**：[39:30] task formulation, you've seen this diagram before, [39:34] with the problem statement, [39:35] there's like a big spectrum of things, right? [39:36] So kind of on the left, [39:40] echoing this comparison that we've had [39:43] between exam style static benchmarks [39:46] versus kind of dialogue and chat [39:49] and more open-ended things, [39:50] you can also kind of see this resembled [39:53] in agentic benchmarks, right? [39:56] So for Web Shop or for Sweet Bench. [39:58] For Web Shop, it's like, this is kind of like
- **页前语境**：[39:24] with respect to how we think about benchmark design. [39:28] So with the first part,
- **页后语境**：（无）

**出现 2 · 39:58–40:18**（文本对齐）

- **本页讲解**：[39:58] For Web Shop, it's like, this is kind of like [40:00] a very early Amazon clone type benchmark. [40:03] I want red basketball shoes that cost under $30. [40:08] Whatever product the model submits, [40:10] it has to satisfy those constraints. [40:11] There's not sort of a lot of ambiguity there. [40:14] And if the model accomplishes it, it gets a score of one. [40:18] With Sweet Bench, you know, now the way you,
- **页前语境**：（无）
- **页后语境**：（无）

**出现 3 · 40:18–40:56**（置信距离 2）

- **本页讲解**：[40:18] With Sweet Bench, you know, now the way you, [40:20] I want this issue to be resolved, [40:23] but the way that the issue is resolved, [40:25] depending on the issue statement [40:27] and how it's communicating the issue, [40:29] is maybe a little bit less prescriptive. [40:31] I'm just telling you that there's an issue. [40:33] I'm not telling you that you need to add a try [40:35] except at this particular line or something like that. [40:37] And as you kind of move along this gradient, [40:40] you can get to something like Code Clash, [40:41] which is basically, …（另有 5 句）
- **页前语境**：（无）
- **页后语境**：（无）

**出现 4 · 40:56–41:16**（文本对齐）

- **本页讲解**：[40:54] is kind of run against each other. [40:57] If you've seen things like a vending machine bench [40:59] or something like that, right, [41:00] there's no sort of correct solution [41:02] that the model's trying to achieve. [41:04] I don't know if people are into stocks, [41:06] like, hey, you give each model like $100 [41:09] and you just see like which one [41:11] can make a bunch of money on the stock market. [41:13] There's no correct answer to that if it's open-ended, [41:16] but the metric is kind of more competitive there,
- **页前语境**：（无）
- **页后语境**：（无）

### P35 — Task Formulation · Environment: Where is your agent going to carr

页面图：`slides/p035.png`（本地）｜飞书图文版 P035

> 讲义文字（节选）：CS329Z: Engineering AI Agents Task Formulation Environment: Where is your agent going to carry out this task? What initial assets  are available to the agent to complete this task?

**出现 1 · 41:16–41:24**（文本对齐）

- **本页讲解**：[41:16] but the metric is kind of more competitive there, [41:18] you know, so we'll see a bunch of those. [41:19] So that's one way to sort of think about [41:22] sort of the dimensions of the problem statement.
- **页前语境**：（无）
- **页后语境**：（无）

**出现 2 · 41:24–41:58**（置信距离 4）

- **本页讲解**：[41:22] sort of the dimensions of the problem statement. [41:24] With the environment, again, kind of like similar to before, [41:28] there's kind of terminal environments, [41:29] the terminal bench people have kind of really explored [41:33] very thoroughly like all of the tasks [41:35] that can be accomplished in a terminal. [41:38] Do you want it, do you want the task to be carried out [41:41] directly on like a local machine or like, you know, [41:43] without any sort of the Docker sandboxing around it? [41:47] Do we just run this on a Mac mini or like a VMVM, right? [41:50] like when you consider the environment, [41:53] there's also a cost component too …（另有 2 句）
- **页前语境**：（无）
- **页后语境**：（无）

**出现 3 · 41:58–43:04**（文本对齐）

- **本页讲解**：[41:58] Or are you kind of doing just sort of like websites? [42:01] I mean, if you're doing websites, [42:02] are you doing it directly on amazon.com, airbnb.com? [42:06] If you're doing it on live websites, [42:08] how do you account for that non-determinism, right? [42:11] How do you make sure that kind of environment [42:13] is reproducible? [42:14] Or if that's kind of too heavy [42:16] or there's some legal issues associated with it, [42:19] You can also do it in like a simulated environment, right? [42:21] Like I can code up a clone of like Reddit or Amazon [42:24] or something like that. …（另有 16 句）
- **页前语境**：（无）
- **页后语境**：（无）

**出现 4 · 44:10–45:18**（文本对齐）

- **本页讲解**：[44:08] like how fast can you make this code run? [44:11] And so for sufficiency, now the reward is not zero or one, [44:15] now it's kind of a spectrum, right? [44:16] Like if the human expert solution represents sort of like, [44:20] I don't know, a 50 times speed up [44:22] and the model solution is a 20 times speed up, right? [44:25] Do you, I mean, ultimately this is a choice. [44:28] Like you could make the benchmark reward [44:30] as like it has to be a 50 times speed up [44:32] and there's nothing else. [44:33] Or if you wanna give the benchmark some, [44:36] the model some more signal on the task, …（另有 16 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P36 — Task Formulation · Veriﬁcation: How is the agent’s output scored?

页面图：`slides/p036.png`（本地）｜飞书图文版 P036

> 讲义文字（节选）：CS329Z: Engineering AI Agents Task Formulation Veriﬁcation: How is the agent’s output scored?

**出现 1 · 43:04–44:10**（置信距离 3）

- **本页讲解**：[43:03] We'll talk a lot more about one specific genre [43:06] of verification in the next lecture, [43:08] which is LMS judge. [43:11] But here's a general Punnett square [43:13] for how to kind of think about these things, right? [43:15] So you have binary, [43:17] which basically just kind of means like hey, [43:19] the reward signal here is kind of like zero or one, right? [43:22] Either you succeeded and you get a one, [43:25] or you failed and you get a zero. [43:26] And sort of depending on the benchmark, [43:28] but like a lot of them kind of like are in this genre, right? …（另有 15 句）
- **页前语境**：（无）
- **页后语境**：（无）

**出现 2 · 45:18–45:38**（文本对齐）

- **本页讲解**：[45:16] I think it's like kind of interesting to think about, [45:18] you know, when models get super good and superhuman [45:21] and when we maybe get to this inflection point [45:24] where it's very difficult for a human [45:25] to just come up with a task that the model is not good at, [45:29] does competition eventually kind of become [45:31] the more de facto way with which we rate model performance? [45:35] Yeah, question, yeah. [45:36] So in the previous slide,
- **页前语境**：（无）
- **页后语境**：（无）

**出现 3 · 45:38–46:16**（置信距离 3）

- **本页讲解**：[45:36] So in the previous slide, [45:38] on the right-hand side at bottom right corner, [45:41] sway efficiency, sometimes the score for each model [45:44] as a parameter, say, an open hands. [45:47] Thus, these, so when we evaluate, [45:50] even if we score a model, [45:52] do we score it with some specific hardness or? [45:56] Yeah, and this, that could change [45:58] with hardness you pair a model with. [46:00] Yes. [46:01] Surrounded with, could change the score. [46:03] So, how much do we, you should observe that. …（另有 5 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P37 — Evaluation Protocol

页面图：`slides/p037.png`（本地）｜飞书图文版 P037

> 讲义文字（节选）：CS329Z: Engineering AI Agents Evaluation Protocol Agent-speciﬁc parameters that aren’t tied to the benchmark. ● How many attempts / rollouts / runs per task? ● How does a rollout terminate? A maximum number of turns / wall clock time /  compute budget? By the agent’s own accord? ● What are the LM co

**出现 1 · 46:16–49:46**（文本对齐）

- **本页讲解**：[46:13] reporting model provider high numbers? [46:16] Yeah, no, that's an excellent question. [46:19] That's exactly one of the core things [46:21] when it comes to evaluation protocol, right? [46:23] So if folks here ever decide to like [46:25] write a benchmark paper and submit it, [46:27] something you'll probably get from your reviewer, [46:29] which is not the end all deal, you can deal with it. [46:31] It's like, hey, you know, like the scaffold [46:33] that you picked to kind of run all these models with, [46:36] it's like holding back the models in some way, you know? [46:39] Like, oh, this scaffold, like, so for example, you know, …（另有 83 句）
- **页前语境**：（无）
- **页后语境**：（无）

**出现 2 · 49:46–49:58**（置信距离 4）

- **本页讲解**：[49:45] So I think beyond sort of the harness, [49:47] which we talked about, simple thing is just like, [49:49] okay, how many attempts do you get? [49:51] Like, do you get like one attempt? [49:54] If you only, you know, get one attempt, [49:56] how do you account for variance, right? [49:58] Like, we'll talk about kind of pass at K
- **页前语境**：（无）
- **页后语境**：（无）

**出现 3 · 49:58–50:20**（文本对齐）

- **本页讲解**：[49:58] Like, we'll talk about kind of pass at K [50:00] and pass care at K next time as two metrics here. [50:03] But like, yeah, like do you let the, [50:06] do you want the person reporting numbers to, [50:09] for every task, run it five times [50:11] and take the average? [50:12] Should they take the best score? [50:14] Should they take the worst score? [50:15] Should they take, you know, how do you aggregate [50:17] if you do multiple rollouts?
- **页前语境**：（无）
- **页后语境**：（无）

**出现 4 · 50:20–50:28**（置信距离 4）

- **本页讲解**：[50:21] You know, how does an agent indicate that it's done, right? [50:24] Let's just say there's a task that takes an agent six hours. [50:27] So do you just cut it off at six hours?
- **页前语境**：（无）
- **页后语境**：（无）

**出现 5 · 50:28–51:28**（文本对齐）

- **本页讲解**：[50:27] So do you just cut it off at six hours? [50:31] If the agent only takes three, [50:32] like how does it indicate that it's done three hours later? [50:36] You know, you could do like, you know, [50:39] when you have a terminal environment [50:41] and let's just say you're doing an evaluation like, [50:43] I don't know, post train bench and you want [50:45] a model to kind of fine tune the language model. [50:47] Well, half of the time with the wall clock time, [50:50] the model is going to spend just kind of [50:51] waiting for the SFT job to finish, right? [50:53] So, is that time included in …（另有 13 句）
- **页前语境**：（无）
- **页后语境**：（无）

**出现 6 · 51:28–51:44**（置信距离 4）

- **本页讲解**：[51:26] depending on what task you're building, right? [51:28] And then sort of the configurations [51:30] of the language model itself, the harness. [51:32] There's no right answers for this. [51:33] I think generally there's some best practices [51:35] where if you read papers from specific domains [51:38] in specific areas. [51:40] Well, you'll know what the answers are [51:41] in sort of more fine-grain ways, [51:43] but this is very different for like web agents
- **页前语境**：（无）
- **页后语境**：（无）

**出现 7 · 51:44–52:15**（文本对齐）

- **本页讲解**：[51:43] but this is very different for like web agents [51:46] versus coding agents, yeah, [51:47] but important questions to answer. [51:49] Okay, cool. [51:50] And then now I think we're gonna just kind of rapid fire [51:53] through a couple of these benchmarks. [51:54] Most of them you've already seen at this point. [51:58] So before we came up with like, you know, [52:01] I don't know, like a terminal bench and suite bench [52:04] and a lot of these kind of more challenging, realistic, [52:08] economically valuable things. [52:10] A lot of interesting attempts at evaluating
- **页前语境**：（无）
- **页后语境**：（无）

### P38 — Case Studies: Let’s apply this framework to agent benchmarks

页面图：`slides/p038.png`（本地）｜飞书图文版 P038

> 讲义文字（节选）：CS329Z: Engineering AI Agents Case Studies: Let’s apply this framework to agent benchmarks  spanning across coding, web, and user interaction domains.

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Case Studies: Let’s apply this framework to agent benchmarks  spanning across coding, web, and user interaction domains.

### P39 — TextWorld

页面图：`slides/p039.png`（本地）｜飞书图文版 P039

> 讲义文字（节选）：CS329Z: Engineering AI Agents TextWorld [Côté 2018] A sandbox that procedurally generates text-adventure games; agents  read room descriptions and type commands to complete quests.

**出现 1 · 52:15–53:00**（文本对齐）

- **本页讲解**：[52:15] language models and agents were very, very born [52:18] in like text games. [52:19] So game versus text game, why the text prefix [52:24] just means that the game is like fully [52:25] accomplishable and playable through the terminal. [52:28] It doesn't involve sort of like multimodal understanding. [52:32] You know, it's not like it's playing a GBA game [52:34] and it has to kind of look at the screenshot [52:37] from the Game Boy Advance screen, right? [52:39] So early on, these kinds of platforms are very popular [52:43] because when you're hill climbing this benchmark, [52:46] you don't have to deal with multimodal understanding. …（另有 7 句）
- **页前语境**：（无）
- **页后语境**：（无）

**出现 2 · 53:00–53:38**（置信距离 1）

- **本页讲解**：[53:00] so I think like Text World is something [53:02] that's like potentially like a little bit [53:04] sort of more realistic, you know, [53:06] like, hey, you know, you're kind of, [53:08] the model's in this like text-based environment [53:10] and it's in this like text-based room [53:12] and the model can like walk around, [53:14] it can like go left, go right, you know, [53:17] a bunch of steps up, down. [53:18] It can like open the fridge or whatever. [53:20] I'm sure maybe folks have like played these kinds of games [53:23] like when we were all a bit younger …（另有 5 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P40 — ALFWorld

页面图：`slides/p040.png`（本地）｜飞书图文版 P040

> 讲义文字（节选）：CS329Z: Engineering AI Agents ALFWorld [Shridhar 2020] Household tasks (“put a clean mug in the coﬀee machine”) played  as text games that mirror a 3D simulator.

**出现 1 · 53:38–54:08**（文本对齐）

- **本页讲解**：[53:36] And so if you look at papers from like Karthik Narasimhan [53:40] at MIT, when he was a PhD there, [53:43] there was a lot of sort of like engagement [53:46] with like trialing language models [53:49] and like very early reinforcement learning policies [53:52] that were text oriented on these kinds of tasks, you know, [53:55] so, but then soon enough, [53:59] we wanted to make things more realistic [54:02] and more sort of like, you know, [54:05] like some more impressive visually speaking, right? [54:07] So with Alfworld, this is something
- **页前语境**：（无）
- **页后语境**：（无）

**出现 2 · 54:08–55:06**（置信距离 2）

- **本页讲解**：[54:07] So with Alfworld, this is something [54:10] that like the React paper uses [54:11] if you guys remember the diagrams there. [54:14] And so from Alfworld, [54:16] now you're kind of escaping the text only regime. [54:19] And Alfworld is kind of interesting in that I don't, [54:22] the original benchmark was not motivated [54:25] to be a language model agent benchmark. [54:28] It was more just motivated to be kind of like [54:30] and embodied agents benchmarks. [54:32] So even early on with a lot of these benchmarks, [54:34] again, they weren't kind of built for language models. …（另有 11 句）
- **页前语境**：（无）
- **页后语境**：（无）

**出现 3 · 55:06–55:20**（文本对齐）

- **本页讲解**：[55:03] that's sort of like a joint text and, you know, model. [55:06] When modeling research was a little bit more heterogeneous [55:11] and you would have the model kind of do a very similar task [55:14] to text world, but it's very fun in that it's sort of, [55:17] there's sort of like a mapping between the two. [55:19] So the reason I kind of point out this mapping
- **页前语境**：（无）
- **页后语境**：[55:21] is that the same author who created React [55:24] also created Web Shop.

**出现 4 · 55:34–55:45**（文本对齐）

- **本页讲解**：[55:33] And if you look at before Web Shop, [55:35] there was kind of like World of Bits. [55:38] And that was like a paper also from Percy [55:41] and from Stanford's group. [55:42] And it was also about website navigation.
- **页前语境**：（无）
- **页后语境**：（无）

### P41 — WebShop

页面图：`slides/p041.png`（本地）｜飞书图文版 P041

> 讲义文字（节选）：CS329Z: Engineering AI Agents WebShop [Yao 2022] Buy a product matching a user’s instruction on a simulated e-commerce  site; graded by how well the purchased item matches.

**出现 1 · 55:24–55:34**（置信距离 2）

- **本页讲解**：[55:24] also created Web Shop. [55:25] And so prior to Web Shop, this is pretty much [55:30] one of the first web browsing tasks. [55:33] And if you look at before Web Shop,
- **页前语境**：[55:19] So the reason I kind of point out this mapping [55:21] is that the same author who created React
- **页后语境**：（无）

**出现 2 · 55:45–55:54**（文本对齐）

- **本页讲解**：[55:45] But those websites were very toy. [55:46] It was effectively just like a single HTML page [55:49] with different buttons that you could click. [55:51] And you just had to click them in the right order [55:53] for the task to be accomplished.
- **页前语境**：（无）
- **页后语境**：（无）

**出现 3 · 55:54–56:28**（置信距离 1）

- **本页讲解**：[55:53] for the task to be accomplished. [55:54] Web Shop was one where they kind of made this decision [55:58] of like, okay, operating directly on amazon.com, [56:02] which is what the agents do now [56:03] because they're super capable, [56:04] but when they weren't capable, [56:06] simply like if you just inspect Element [56:08] on the Amazon page, it's just too much. [56:11] Like the language model is gonna get super confused [56:13] by the HTML tags, [56:15] but we still wanna test web browsing capabilities, right? [56:18] So what do we do? …（另有 3 句）
- **页前语境**：（无）
- **页后语境**：（无）

**出现 4 · 56:28–57:06**（文本对齐）

- **本页讲解**：[56:26] and it gives sort of a nice text rendering. [56:29] So again, similar to Alfworld, [56:31] there is kind of this nice visual rendering of it, [56:34] but when you look at the paper [56:35] and kind of the early models they evaluated, [56:38] they don't do like screenshots of the webpage [56:40] and like pipe it into the model. [56:41] They just do like literally like a text visual [56:45] like Conway's Game of Life, I don't know, [56:47] like ASCII art basically, [56:48] and have the model kind of operate against that, right? [56:51] So, it's quite interesting to see how these benchmarks …（另有 5 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P42 — SWE-bench

页面图：`slides/p042.png`（本地）｜飞书图文版 P042

> 讲义文字（节选）：CS329Z: Engineering AI Agents SWE-bench [Jimenez 2023] Resolve real GitHub issues in popular Python repos; graded by  running the repo’s own unit tests.

**出现 1 · 57:08–57:16**（置信距离 4）

- **本页讲解**：[57:06] and then you have kind of coding [57:08] and so I think in this class, [57:11] we've probably drilled sweet bench [57:12] a little bit too much at this point. [57:13] So, you guys know exactly what this is. [57:15] I'm not gonna, yeah, we can just move on.
- **页前语境**：（无）
- **页后语境**：（无）

**出现 2 · 78:48–80:28**（文本对齐）

- **本页讲解**：[78:48] But a big thing that changed from sort of generation to generation of what people used [78:52] is like, okay, for Sweetbench, people complained a lot about contamination. [78:57] You're sourcing these problems from GitHub repos that are available in the open. [79:02] And so technically, the model has been pre-trained, SFT, whatever, on the NumPy solution that you're [79:09] asking the model for. [79:10] So how can you be sure that the model's actually coming up with a solution organically? [79:15] Fine. [79:16] Let's just then create a private test split, right? [79:20] And that's exactly what Sweetbench Pro did, where it's like, hey, we have a public set [79:24] of tasks, but we also have a private one, we'll run the private ones for you. [79:28] With DeepSuite, the way they want this is that the task instances and benchmark was [79:32] ultimately public, but when they constructed the task, if you read the paper, it doesn't …（另有 22 句）
- **页前语境**：（无）
- **页后语境**：（无）

**出现 3 · 80:58–81:06**（文本对齐）

- **本页讲解**：[80:54] This is sort of like a final list of questions. [80:58] But cool, OK, I'm a little bit over time. [81:00] Thank you so much all for staying. [81:03] Next time, we'll talk about LMS judge. [81:05] Thank you.
- **页前语境**：（无）
- **页后语境**：（无）

### P43 — WebArena

页面图：`slides/p043.png`（本地）｜飞书图文版 P043

> 讲义文字（节选）：CS329Z: Engineering AI Agents WebArena [Zhou 2023] Complete everyday web tasks on self-hosted copies of real sites  (shopping, forums, GitLab, maps); graded on the outcome.

**出现 1 · 57:16–57:28**（置信距离 2）

- **本页讲解**：[57:15] I'm not gonna, yeah, we can just move on. [57:18] And then for like Web Arena, [57:20] So this, I think, is a very interesting transition [57:22] from web shop over to sort of like more realistic, right? [57:27] Like, as you look at this progression,
- **页前语境**：（无）
- **页后语境**：（无）

**出现 2 · 57:28–57:52**（文本对齐）

- **本页讲解**：[57:27] Like, as you look at this progression, [57:29] what you're gonna see is like, [57:31] if you read the introduction of these benchmark papers, [57:33] it's very exciting because they're all more comprehensive, [57:37] they're all more realistic, [57:39] and they're all more challenging. [57:41] And it's true, but like, you know, [57:43] if you read these papers more these days, [57:44] I think it's, if you see those words, [57:46] it's also good to kind of understand like [57:48] how they actually justify challenging, realistic, [57:51] and yada, yada, yada.
- **页前语境**：（无）
- **页后语境**：（无）

**出现 3 · 57:52–58:52**（置信距离 2）

- **本页讲解**：[57:51] and yada, yada, yada. [57:52] So with Web Arena, what they do is like, [57:54] okay, well, you guys just did Amazon, [57:56] we're gonna do like a bunch of websites. [57:58] And for each of these websites, [58:00] what we find in the environment construction process, [58:02] which, you know, conceptually it's like, [58:04] yeah, pretty simple, just create a replica of like, [58:06] you know, I don't know, Google Maps, [58:08] but like to avoid lawsuits like OpenStreetMap [58:11] or something like that. [58:12] And when we create these replicas, …（另有 18 句）
- **页前语境**：（无）
- **页后语境**：[58:52] Because like something like this is like quite difficult [58:55] to communicate to like a GPT 3.5 model at the time.

### P44 — Tau-bench

页面图：`slides/p044.png`（本地）｜飞书图文版 P044

> 讲义文字（节选）：CS329Z: Engineering AI Agents Tau-bench [Yao 2024] Customer-service agents follow domain policies while talking to an  LLM-simulated user; graded on the ﬁnal database state.

**出现 1 · 58:55–59:48**（文本对齐）

- **本页讲解**：[58:55] to communicate to like a GPT 3.5 model at the time. [59:00] So like, how do you sort of give the model a foothold [59:03] into this task and sort of beyond the task [59:06] as you can see, plenty of harness iteration [59:10] and very, very sort of early semblance [59:14] of sort of simulating a user, right? [59:16] Like a lot of these static benchmarks, [59:18] yes, a lot of them are sort of occurring in the scenario [59:21] where the model doesn't have to interact with anyone, [59:24] but realistically, when you and I solve a GitHub issue, [59:27] we're piloting the thing in Cloud Code, right? [59:29] There's gonna be occasional feedback from the user. …（另有 7 句）
- **页前语境**：[58:50] How do you sort of like render that as text, right? [58:52] Because like something like this is like quite difficult
- **页后语境**：（无）

**出现 2 · 59:48–60:16**（置信距离 2）

- **本页讲解**：[59:46] And then, Talbench kind of pushes this user aspect, [59:52] user-oriented benchmarks sort of to the max. [59:55] So as opposed to before where it was like, [59:57] hey, you don't really need a user, [59:59] just find Amazon basketball shoes or something like that. [60:04] Here it's like very motivated by customer service [60:08] is like the big one. [60:09] So Talbench specifically, [60:12] this is still like the guy who created React [60:15] and also Web Shop, but this benchmark was created
- **页前语境**：（无）
- **页后语境**：（无）

**出现 3 · 60:16–62:03**（文本对齐）

- **本页讲解**：[60:15] and also Web Shop, but this benchmark was created [60:18] from like Sierra, so this is, I don't know if people [60:20] know this one, but this is like, they're applying AI [60:25] towards like customer service and a lot of sort of [60:27] automated AI agents for helping people fulfill requests [60:31] like canceling a reservation and like modifying things, [60:34] whatever. [60:35] The interesting thing about Talbench, if you get to read [60:37] it, is like compared to the prior two benchmarks [60:40] where it's kind of like navigate a website to get [60:43] to a particular destination or particular product [60:46] or answer or some sort of end state. …（另有 28 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P45 — Terminal-bench

页面图：`slides/p045.png`（本地）｜飞书图文版 P045

> 讲义文字（节选）：CS329Z: Engineering AI Agents Terminal-bench [Merrill 2026] 89 hard tasks from real workﬂows, done entirely in a terminal, each  with its own Docker environment and tests.

**出现 1 · 62:03–62:28**（文本对齐）

- **本页讲解**：[62:00] The main thing that's changing is like from Web Shop [62:03] to Web Arena, you get more diverse environments [62:06] with web arena slash web shop to towel bench, [62:08] you get this user component [62:10] and because the user is incorporated, [62:12] now you have like a different style of verification. [62:16] Makes sense, yeah, cool. [62:17] Okay, and then, okay, we have about 15 minutes left, [62:21] so you guys heard from like [62:23] the fantastic terminal bench folks already, [62:25] so like they can explain it much better than I can, [62:28] but suite bench came before terminal bench.
- **页前语境**：（无）
- **页后语境**：（无）

**出现 2 · 62:28–62:58**（置信距离 4）

- **本页讲解**：[62:28] but suite bench came before terminal bench. [62:31] A lot of the designs of that terminal bench does well, [62:35] was kind of informed from literally the authors, [62:38] like Alex, like looking at Sweetbench [62:39] and sort of making this observation that, [62:42] you know what, like this is cool. [62:44] Sweetbench is fundamentally a terminal bench style task, [62:47] but there's actually kind of like a more generalized version [62:50] of this benchmark that I can make [62:51] that's not necessarily tethered to GitHub repos [62:55] and to GitHub issues, right? [62:57] So, you know, Sweetbench has this component
- **页前语境**：（无）
- **页后语境**：（无）

**出现 3 · 62:58–65:06**（文本对齐）

- **本页讲解**：[62:57] So, you know, Sweetbench has this component [62:59] of the problem statement, the terminal environment, [63:03] And then the verification specifically [63:05] is like very unit test oriented [63:07] and it's very kind of like patch oriented. [63:09] Okay, what if I take a big step back [63:11] and I can sort of create environments [63:13] that are in the terminal. [63:15] I fundamentally use kind of PyTest [63:17] as like a testing infrastructure, [63:19] but I can verify things beyond [63:21] just whether the code runs. …（另有 42 句）
- **页前语境**：（无）
- **页后语境**：（无）

**出现 4 · 77:50–78:14**（文本对齐）

- **本页讲解**：[77:45] And so interpretable here means not only the results [77:50] are reasonable to understand and that some other practitioner [77:54] can look at your terminal bench or suite bench trajectories. [77:57] They can dive in and they can ask, [77:59] OK, based on the failure modes, how do I train a better model [78:02] or build a better system that accounts [78:05] for these failure modes? [78:07] It's also that you present this information [78:09] in an accessible way. [78:11] And then last but not least is durable.
- **页前语境**：（无）
- **页后语境**：（无）

### P46 — OSWorld

页面图：`slides/p046.png`（本地）｜飞书图文版 P046

> 讲义文字（节选）：CS329Z: Engineering AI Agents OSWorld [Xie 2024] Complete real desktop tasks across apps in a full operating system,  working from screenshots; graded by checking the ﬁnal system state.

**出现 1 · 65:06–65:18**（文本对齐）

- **本页讲解**：[65:03] And then kind of within the vein of computer use, [65:06] we went from kind of web arena and stuff. [65:09] And the key there is that a lot of those environments [65:12] were simulated and they were kind of exclusive [65:14] to the browser, right? [65:15] It's just operating in Chrome.
- **页前语境**：（无）
- **页后语境**：（无）

**出现 2 · 65:18–65:56**（置信距离 2）

- **本页讲解**：[65:15] It's just operating in Chrome. [65:18] OS World, which comes from a bunch of great folks [65:21] at a HKU and Taoyu's group, [65:24] does this really great paper where they're like, [65:26] okay, you know what? [65:27] Eventually, we don't just care about bras or operations. [65:30] Computer use is really sort of the umbrella [65:33] that encompasses coding agents and web agents as well. [65:37] We use computers, let's just train a model [65:39] to use computers the way that we do, right? [65:40] And so this is kind of like OS world as a premise, right? [65:43] And so the way that then they kind of, …（另有 4 句）
- **页前语境**：（无）
- **页后语境**：（无）

**出现 3 · 65:56–66:46**（文本对齐）

- **本页讲解**：[65:56] So if you simply took a sweet bench task [65:58] and slapped it into OS world, [66:01] technically the OS world environment [66:03] supports that kind of task, but in a weird way, [66:06] it's not sort of a good fit [66:08] because the model doesn't really need to interact [66:10] with that many applications, right? [66:11] It can just open the terminal in the VM [66:13] and just be done with it. [66:14] So with OS world, what they do is they come up [66:17] with a lot of tasks, also human curated, [66:20] where it requires maybe interacting with the file system …（另有 8 句）
- **页前语境**：（无）
- **页后语境**：（无）

**出现 4 · 66:46–67:00**（置信距离 2）

- **本页讲解**：[66:44] was that looking at the task construction, [66:46] you'll see that it should motivate [66:49] touching all parts of like browsing and you know, [66:52] the terminal and like everything that's sort of [66:55] outside of the Venn diagram of those two, [66:57] but included within what would be available on a computer. [67:00] Yeah, cool.
- **页前语境**：（无）
- **页后语境**：（无）

### P47 — CodeClash

页面图：`slides/p047.png`（本地）｜飞书图文版 P047

> 讲义文字（节选）：CS329Z: Engineering AI Agents CodeClash [Yang 2025] Agents improve their codebases across multi-round tournaments, then  compete head-to-head in code arenas; given goals, not instructions.

**出现 1 · 67:00–67:12**（置信距离 2）

- **本页讲解**：[67:00] Yeah, cool. [67:01] Okay, and then this is I guess a little bit [67:04] of like a self promotion here. [67:06] So like with this code class benchmark, [67:09] the idea here was that like the inspiration was that, [67:11] okay, a lot of these static benchmarks usually
- **页前语境**：（无）
- **页后语境**：（无）

**出现 2 · 67:12–67:28**（文本对齐）

- **本页讲解**：[67:11] okay, a lot of these static benchmarks usually [67:15] like the model gets really good at them, [67:17] it saturates all of the tests [67:18] and then you kind of need to make a new benchmark. [67:21] And you can make terminal bench one, two, 2.1, three, [67:25] four, and that lineage works very, very well. [67:28] Code clash is sort of stemming from this inspiration of,
- **页前语境**：（无）
- **页后语境**：（无）

**出现 3 · 67:28–67:52**（置信距离 2）

- **本页讲解**：[67:28] Code clash is sort of stemming from this inspiration of, [67:31] okay, well, what if we can make a benchmark where A, [67:35] it kind of has a property of not being [67:38] that easy to saturate, so are there natural kinds [67:42] of tasks in the wild where code sort of competes [67:44] with one another, right? [67:46] Like a model is writing code [67:47] And then that code base can be run against each other. [67:50] And you can calculate ELO for that. [67:52] And then you get this nice stuff where it's like, OK,
- **页前语境**：（无）
- **页后语境**：（无）

**出现 4 · 67:52–69:20**（文本对齐）

- **本页讲解**：[67:52] And then you get this nice stuff where it's like, OK, [67:55] the model is trying to do an agentic coding task, [67:58] but this task is less about saturating some set of unit [68:02] tests and more about observing the behavior of their opponent [68:07] script and inferring across multiple rounds. [68:10] Hey, in round one, my poker bot [68:14] is operating in a way where I'm kind of more risk averse. [68:20] And I tend to fold when the numbers [68:23] don't look good in my favor. [68:25] But it seems like the opponent's poker bot [68:29] has revealed a bunch of their hands, [68:30] and it looks like they're kind of playing …（另有 19 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P48 — BrowseComp

页面图：`slides/p048.png`（本地）｜飞书图文版 P048

> 讲义文字（节选）：CS329Z: Engineering AI Agents BrowseComp [Wei 2025] Find obscure facts that take persistent, creative web browsing to track  down but are easy to verify once found.

**出现 1 · 69:20–69:46**（置信距离 5）

- **本页讲解**：[69:19] millions of tokens to accomplish a browser comp [69:22] by Jason Way when he was at OpenAI [69:24] is a really great benchmark where if you look [69:26] at the construction of the benchmark, [69:28] it's not actually that difficult, [69:30] but you know, the goal is that like they have a query [69:33] that you would require multiple Wikipedia articles [69:35] to answer and it's almost kind of like a browsing [69:37] slash website retrieval task kind of bundled into one, [69:41] but it's very nice and that's very conducive [69:42] to testing multi-agent systems. [69:45] Okay, we're running a little short on time,
- **页前语境**：（无）
- **页后语境**：（无）

### P49 — VendingBench

页面图：`slides/p049.png`（本地）｜飞书图文版 P049

> 讲义文字（节选）：CS329Z: Engineering AI Agents VendingBench [Backlund 2025] Run a simulated vending-machine business over many days  (inventory, pricing, suppliers); scored by ﬁnal net worth.

**出现 1 · 69:46–69:56**（置信距离 4）

- **本页讲解**：[69:45] Okay, we're running a little short on time, [69:47] so I'm gonna skip through the rest of these benchmarks. [69:49] Vending bench, vending machine bench is really fun. [69:53] It's like, can a model manage a supply chain [69:55] of virtual vending machines?
- **页前语境**：（无）
- **页后语境**：[69:58] Air's bench from, sorry, from a group at Fair,

### P50 — AIRS-bench

页面图：`slides/p050.png`（本地）｜飞书图文版 P050

> 讲义文字（节选）：CS329Z: Engineering AI Agents AIRS-bench [Lupidi 2026] 20 ML research tasks drawn from state-of-the-art papers; agents go  from idea to experiments w/o baseline code and are scored against human SOTA.

**出现 1 · 69:58–70:10**（置信距离 2）

- **本页讲解**：[69:58] Air's bench from, sorry, from a group at Fair, [70:03] this was one of the earlier works with Yoram Bachrock. [70:07] They took a look at sort of AI tasks, right? [70:09] So when, if you kind of are dialed into the sort of
- **页前语境**：[69:55] of virtual vending machines?
- **页后语境**：（无）

**出现 2 · 70:10–70:44**（文本对齐）

- **本页讲解**：[70:09] So when, if you kind of are dialed into the sort of [70:13] San Francisco Kool-Aid of like RSI and like AI [70:16] that can do AI and stuff like this. [70:18] So what do we mean? [70:19] Like we just take stuff that research scientists do [70:22] like data cleaning and SFT and post train. [70:25] I think like the narrative is quite fun, [70:27] but like in practice, you know, [70:28] it's really just like, can AI do what AI researchers do? [70:31] And so Airsbench is one of many, [70:33] there's like paper bench, MLE bench from OpenAI, [70:37] Neil Chowdhury and the preparedness group, …（另有 2 句）
- **页前语境**：（无）
- **页后语境**：（无）

**出现 3 · 76:55–77:12**（文本对齐）

- **本页讲解**：[76:55] for like the first four or five months of existence [76:57] because it was so inconvenient to run verification, right? [77:00] So just to motivate like, you know, at the end of the day, [77:04] I think benchmarking is like a very human endeavor. [77:06] And so that's something definitely worth keeping in mind. [77:09] We'll talk about this a bit more next time, [77:11] but like, yeah, easy to verify.
- **页前语境**：（无）
- **页后语境**：（无）

### P51 — What makes a benchmark “good”?

页面图：`slides/p051.png`（本地）｜飞书图文版 P051

> 讲义文字（节选）：CS329Z: Engineering AI Agents What makes a benchmark “good”?

**出现 1 · 70:44–71:12**（文本对齐）

- **本页讲解**：[70:41] And okay, all right, I'll stop very briefly [70:44] for questions if anybody has anything. [70:47] Cool, okay, hopefully that was fun. [70:49] Now we're gonna do sort of a very quick rundown [70:53] with the last 10 minutes about good benchmarks. [70:56] There's a segment on reliability [70:57] that I'll spend a minute going through at the end, [71:00] but I think that one is already pretty heavily covered [71:03] by this kind of good benchmarks definition, right? [71:05] So as with many things in this class, [71:07] This is certainly not fully encompassing, [71:09] but at least in sort of the experience …（另有 1 句）
- **页前语境**：（无）
- **页后语境**：（无）

**出现 2 · 76:27–76:55**（文本对齐）

- **本页讲解**：[76:27] but you can also think of the verification as well, right? [76:30] Like, okay, I have, the model has created a solution. [76:34] Now, I have to launch a unit test suite [76:36] that takes 10 hours to run. [76:37] This is actually true for like early sweet bench [76:40] when, you know, it was kind of less optimized. [76:43] Literally, some of these agent test things [76:45] where, hey, I'm evaluating across 500 instances [76:47] and each of them have like 10 to 100 tests to run [76:50] and there's no good way to paralyze it. [76:52] Yeah, sweet bench was not popular
- **页前语境**：（无）
- **页后语境**：（无）

### P52 — “Good” Benchmarks

页面图：`slides/p052.png`（本地）｜飞书图文版 P052

> 讲义文字（节选）：CS329Z: Engineering AI Agents “Good” Benchmarks A “good” benchmark encompasses a number of qualities. We put forth several, but  there are certainly other properties worth consideration! ● Challenging ● Natural ● Discriminative ● Easy to Run ● Easy to Verify ● Interpretable ● Durable (a) There is a 

**出现 1 · 71:12–71:20**（文本对齐）

- **本页讲解**：[71:12] of us three instructors, [71:14] this is kind of what's come up like pretty frequently. [71:16] So to go through each of these sort of like [71:19] seven qualities like one by one.
- **页前语境**：（无）
- **页后语境**：（无）

**出现 2 · 71:20–71:54**（置信距离 2）

- **本页讲解**：[71:19] seven qualities like one by one. [71:22] I would say like when you look at this list right here, [71:25] we'll talk about what each of these means, [71:27] but as you listen to them, there is a natural tension. [71:30] So when we talk about challenging, [71:31] it just means that the benchmarks should be hard, right? [71:33] Like if you come up with a task [71:35] that like today's Opus 5.5 can do, [71:37] it's really cool Opus 5.5 can do that task, [71:40] but it's not really a measure at that point, right? [71:43] So that kind of ties in very well with discriminative, [71:46] but then as we create more and more difficult tasks, …（另有 2 句）
- **页前语境**：（无）
- **页后语境**：（无）

**出现 3 · 71:54–72:16**（文本对齐）

- **本页讲解**：[71:52] Like I could sort of create [71:54] an arbitrarily hard sweet bench problem [71:57] where I just take 200 GitHub issues, [71:59] I squash them all into the same environment, [72:01] and I say, okay, I've created harder sweet bench now, [72:04] You just have to do 200 issues instead of one. [72:07] Yes, that's more difficult. [72:09] Is that more natural or realistic? [72:11] I don't know, you can decide, you know. [72:13] But okay, great. [72:15] So again, like kind of hearkening back
- **页前语境**：（无）
- **页后语境**：[72:17] to what we talked about earlier [72:18] with like why are benchmarks important? [72:20] When you build these things, [72:21] I think ultimately you wanna build good tasks [72:24] and kind of get into the weeds of it, [72:25] but just make sure you don't get like [72:27] too sort of into the technicalities of it. [72:31] Ultimately, it's a vehicle for communicating [72:33] Why is this a capability that we care about?

**出现 4 · 73:02–74:46**（文本对齐）

- **本页讲解**：[73:01] static benchmarks, this has happened to Sweetbench, [73:04] Sweetbench verified, multi-modal, multi-lingual, [73:06] all the variants, terminal bench one, 2.1, three, four. [73:10] There is, they're all, it's kind of an ephemeral [73:13] like fleeting glory, right, like they get reported, [73:15] the models, the providers sort of make their models [73:18] better and better and then once you kind of hit [73:20] this general regime of like 70, 80, 90%, [73:23] whatever the ceiling is, they become less useful [73:25] and that motivates sort of the next benchmark. [73:27] So when you release one, it's good for it [73:29] to be challenging. …（另有 30 句）
- **页前语境**：（无）
- **页后语境**：（无）

**出现 5 · 75:06–75:34**（文本对齐）

- **本页讲解**：[75:05] Like RL works when like a partial number of rollouts [75:08] succeeds and not all of them or none of them. [75:10] In the same way with benchmarks, you know, [75:12] it's like interesting when there's like gaps and abilities [75:16] and the numbers kind of then hint at like, [75:18] okay, well, Opus 5.5 is so good at coding, [75:21] and then you can look and see like, [75:23] okay, yeah, this number correlates to, [75:25] It's just better about, you know, reconnaissance [75:27] and looking at problems and reproducing bugs [75:29] or, you know, what the actual behaviors are. [75:32] Okay, cool. …（另有 1 句）
- **页前语境**：（无）
- **页后语境**：（无）

**出现 6 · 76:10–76:27**（文本对齐）

- **本页讲解**：[76:09] it's like terrible, right? [76:10] Like, I mean, we all sort of, [76:14] everybody's time is important, [76:15] and so, like, they're gonna look at that, [76:16] and they're gonna say, like, okay, great, [76:18] congratulations on your really difficult benchmark, [76:20] I'm not gonna help climb this, [76:22] because I can't iterate fast enough on this, right? [76:24] So, I mean, easy to run refers to both the setting up,
- **页前语境**：（无）
- **页后语境**：（无）

### P53 — “Good” Benchmarks

页面图：`slides/p053.png`（本地）｜飞书图文版 P053

> 讲义文字（节选）：CS329Z: Engineering AI Agents “Good” Benchmarks A “good” benchmark encompasses a number of qualities. We put forth several, but  there are certainly other properties worth consideration! ● Challenging ● Natural ● Discriminative ● Easy to Run ● Easy to Verify ● Interpretable ● Durable (a) There is a 

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents “Good” Benchmarks A “good” benchmark encompasses a number of qualities. We put forth several, but  there are certainly other properties worth consider

### P54 — Challenging

页面图：`slides/p054.png`（本地）｜飞书图文版 P054

> 讲义文字（节选）：CS329Z: Engineering AI Agents Challenging Tasks should be suﬃciently diﬃcult to point out behavioral or capability gaps.

**出现 1 · 72:42–73:02**（置信距离 8）

- **本页讲解**：[72:39] meaningful things about the models that we have today? [72:42] So challenging is very simple. [72:45] You should, so a benchmark that is, [72:48] if you release it and it's already at 90% performance, [72:51] it's kind of unlikely that someone will hoe climb it, right? [72:53] So if you want someone to use your benchmark, [72:55] having it be difficult enough is really important. [72:58] This diagram is just to illustrate that [73:00] in the natural life cycle of these kind of like [73:01] static benchmarks, this has happened to Sweetbench,
- **页前语境**：[72:21] I think ultimately you wanna build good tasks [72:24] and kind of get into the weeds of it, [72:25] but just make sure you don't get like [72:27] too sort of into the technicalities of it. [72:31] Ultimately, it's a vehicle for communicating [72:33] Why is this a capability that we care about? [72:36] And why is this something that actually discriminates
- **页后语境**：（无）

### P55 — Natural

页面图：`slides/p055.png`（本地）｜飞书图文版 P055

> 讲义文字（节选）：CS329Z: Engineering AI Agents Natural Or, realistic. Tasks reﬂect what people want, not diﬃcult for the sake of diﬃculty.

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Natural Or, realistic. Tasks reﬂect what people want, not diﬃcult for the sake of diﬃculty.

### P56 — Discriminative

页面图：`slides/p056.png`（本地）｜飞书图文版 P056

> 讲义文字（节选）：CS329Z: Engineering AI Agents Discriminative A benchmark that distinguishes between LMs surfaces ﬁne-grained discrepancies

**出现 1 · 74:46–75:06**（置信距离 3）

- **本页讲解**：[74:45] Discriminative is pretty straightforward, right? [74:47] If everybody gets 0% or everybody gets 100%, [74:51] then like, okay, cool, I just know everybody's really bad [74:54] or really good at it. [74:56] It's, I mean, as we've talked about with like RL, [75:00] with kind of how GRPO works, [75:01] and even sort of at the human level, [75:03] it's all these like discrepancies, right? [75:05] Like RL works when like a partial number of rollouts
- **页前语境**：（无）
- **页后语境**：（无）

### P57 — Easy to Run

页面图：`slides/p057.png`（本地）｜飞书图文版 P057

> 讲义文字（节选）：CS329Z: Engineering AI Agents Easy to Run Make your benchmark runnable with as few commands (1 ideally) as possible. Avoid  a set up that requires too many steps for others to reproduce. ● Have 1 script that sets up everything ● Make system requirements explicit ● Expose conﬁgurations easily (set vi

**出现 1 · 75:34–76:10**（置信距离 5）

- **本页讲解**：[75:33] And then easy to run is also quite important. [75:36] So oftentimes, let's just say you did your own version [75:40] of Talbench and I want to run Talbench now. [75:44] And in your setup command, you say, okay, well first, [75:46] you got to go to hugging face [75:48] and you got to download this dataset. [75:50] And then you got to run the script [75:51] and like convert it to like a Postgres database. [75:54] and then you gotta run this command, [75:56] which I don't know if it works on Mac, [75:58] but it works on Linux, [76:00] and it launches your Postgres database, …（另有 4 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P58 — Easy to Verify

页面图：`slides/p058.png`（本地）｜飞书图文版 P058

> 讲义文字（节选）：CS329Z: Engineering AI Agents Easy to Verify A diﬃcult, natural task: “Write a really good TV show”. Easy-to-verify means a task’s  veriﬁcation should be (a) smoothly runnable, and (b) is a useful metric. LM-as-a-Judge Live Evaluation Heuristics Have an LM score the script  against a rubric. Release

**出现 1 · 77:12–77:24**（置信距离 0）

- **本页讲解**：[77:11] but like, yeah, easy to verify. [77:13] We've talked about as well, [77:14] beyond kind of like the ease of running the verification, [77:17] there is also just kind of like the reliability of it. [77:19] And we'll talk about this more with elements of judge. [77:22] in the next lecture, interpretable.
- **页前语境**：（无）
- **页后语境**：（无）

### P59 — Interpretable

页面图：`slides/p059.png`（本地）｜飞书图文版 P059

> 讲义文字（节选）：CS329Z: Engineering AI Agents Interpretable Easy to understand how the model acted on the task. Trajectories can be analyzed.

**出现 1 · 77:24–77:46**（置信距离 7）

- **本页讲解**：[77:22] in the next lecture, interpretable. [77:26] I think this is starting getting more into the regime [77:29] of just make sure you have the right surfaces [77:33] that if you release a benchmark, [77:34] you have an easy to read paper, [77:36] you have a website, you have a GitHub repository, [77:39] that website for your agent test, [77:41] preferably these days because cloud code is so accessible, [77:44] it has a trajectory viewer, right? [77:45] And so interpretable here means not only the results
- **页前语境**：（无）
- **页后语境**：（无）

### P60 — Durable

页面图：`slides/p060.png`（本地）｜飞书图文版 P060

> 讲义文字（节选）：CS329Z: Engineering AI Agents Durable Resists contamination and gaming. The score is meaningful with respect to the  capability that it attempts to measure. Ensure task can’t be reward hacked.

**出现 1 · 78:14–78:48**（置信距离 7）

- **本页讲解**：[78:11] And then last but not least is durable. [78:15] So something that's also worth thinking about. [78:18] So after Sweetbench, there's been this kind of big lineage of these kind of GitHub issue [78:23] resolution benchmarks. [78:24] You went from Sweetbench verified to multilingual and multimodal, and then you had Sweetbench [78:30] Pro from the scale AI people, and then you had a bunch of other Sweetbenches as well, [78:37] and then kind of the latest one from DataCurve, which is one of these data vendors, is DeepSweet. [78:44] And underneath the hood, they all kind of have the Sweetbench task formulation. [78:48] But a big thing that changed from sort of generation to generation of what people used
- **页前语境**：（无）
- **页后语境**：（无）

### P61 — Benchmarks Lifecycle

页面图：`slides/p061.png`（本地）｜飞书图文版 P061

> 讲义文字（节选）：CS329Z: Engineering AI Agents Benchmarks Lifecycle Propose ⇒ Adapt ⇒ Saturate ⇒ Replace ● Exams: MMLU ⇒ MMLU-Pro ⇒ GPQA ⇒ HLE ● Math: GSM8K ⇒ MATH ⇒ AIME ⇒ FrontierMath ● Chat: MT-Bench ⇒ AlpacaEval (length-controlled) ⇒ Arena-Hard ● Coding: SWE-bench Veriﬁed ⇒ Multilingual ⇒ Pro ⇒ DeepSWE ● CUA / W

**出现 1 · 80:28–80:52**（置信距离 1）

- **本页讲解**：[80:27] But okay, I will like, yeah, [80:29] so this is kind of like the general lineage [80:31] we talked about it. [80:32] This is just sort of a nice bullet list [80:34] where you can kind of see from the left, [80:36] this was kind of like the earliest version [80:38] of that particular category of agent benchmarks. [80:41] And you often see people propose harder and harder [80:44] versions of them over time. [80:46] And they advance the verification [80:48] or the environment or the problem statement. [80:50] And so that's sort of the virtuous cycle of benchmarking.
- **页前语境**：（无）
- **页后语境**：（无）

### P62 — “Good” Benchmarks Checklist

页面图：`slides/p062.png`（本地）｜飞书图文版 P062

> 讲义文字（节选）：CS329Z: Engineering AI Agents “Good” Benchmarks Checklist ❏ Challenging: Is there headroom for the model to improve? ❏ Natural: Are the tasks something that reﬂects real work? ❏ Discriminative: Does it separate the systems you care about? ❏ Easy to Run: Can a classmate run it in an afternoon? ❏ Easy

**出现 1 · 80:52–80:58**（置信距离 4）

- **本页讲解**：[80:50] And so that's sort of the virtuous cycle of benchmarking. [80:54] This is sort of like a final list of questions.
- **页前语境**：（无）
- **页后语境**：（无）

### P63 — What makes a score trustworthy?

页面图：`slides/p063.png`（本地）｜飞书图文版 P063

> 讲义文字（节选）：CS329Z: Engineering AI Agents What makes a score trustworthy?

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents What makes a score trustworthy?

### P64 — What makes a score trustworthy?

页面图：`slides/p064.png`（本地）｜飞书图文版 P064

> 讲义文字（节选）：CS329Z: Engineering AI Agents What makes a score trustworthy? Good benchmarks provides guidelines for eﬀective task formulations. Score trustworthiness is about best practices to respect the evaluation protocol.

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents What makes a score trustworthy? Good benchmarks provides guidelines for eﬀective task formulations. Score trustworthiness is about best practices to r

### P65 — Fair

页面图：`slides/p065.png`（本地）｜飞书图文版 P065

> 讲义文字（节选）：CS329Z: Engineering AI Agents Fair Follow the protocol to ensure numbers across a leaderboard are comparable. Match the benchmark’s ● Scaﬀold + Tools ● Turn / Time / Cost Budgets ● Model settings ● Attempts per task ● Internet + Resource access If you deviate, be clear how and why!

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Fair Follow the protocol to ensure numbers across a leaderboard are comparable. Match the benchmark’s ● Scaﬀold + Tools ● Turn / Time / Cost Budgets ●

### P66 — Reproducible

页面图：`slides/p066.png`（本地）｜飞书图文版 P066

> 讲义文字（节选）：CS329Z: Engineering AI Agents Reproducible Make all model, system details explicit so that others can get the same number. Match the benchmark’s ● Scaﬀold + Tools ● Turn / Time / Cost Budgets ● Model settings ● Attempts per task ● Internet + Resource access If you deviate, be clear how and why!

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Reproducible Make all model, system details explicit so that others can get the same number. Match the benchmark’s ● Scaﬀold + Tools ● Turn / Time / C

### P67 — Transparent

页面图：`slides/p067.png`（本地）｜飞书图文版 P067

> 讲义文字（节选）：CS329Z: Engineering AI Agents Transparent Report more than the numbers: runs, error bars, costs, settings Interpretation: At face value, 70% > 67%, but with more information: the 3% gap sits  inside the error bars, and higher scores cost 3x more per task.

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Transparent Report more than the numbers: runs, error bars, costs, settings Interpretation: At face value, 70% > 67%, but with more information: the 3

### P68 — Honest

页面图：`slides/p068.png`（本地）｜飞书图文版 P068

> 讲义文字（节选）：CS329Z: Engineering AI Agents Honest Use the test set to measure performance, never to tune or optimize for it. Don’t tune on test Don’t cherry-pick runs Ship the system you  report In the 2015, ImageNet  competition, a team was  disqualiﬁed for submitting  to the test set too many  times. Reporting

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Honest Use the test set to measure performance, never to tune or optimize for it. Don’t tune on test Don’t cherry-pick runs Ship the system you  repor

### P69 — Trustworthy Score Checklist

页面图：`slides/p069.png`（本地）｜飞书图文版 P069

> 讲义文字（节选）：CS329Z: Engineering AI Agents Trustworthy Score Checklist ❏ Fair: Did you use the benchmark’s harness, budget, and settings? If not, did  you say how you deviated? ❏ Reproducible: Are the model snapshot, harness, dataset, and image versions  pinned and recorded? ❏ Transparent: Did you report runs, e

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Trustworthy Score Checklist ❏ Fair: Did you use the benchmark’s harness, budget, and settings? If not, did  you say how you deviated? ❏ Reproducible: 

### P70 — Summary

页面图：`slides/p070.png`（本地）｜飞书图文版 P070

> 讲义文字（节选）：CS329Z: Engineering AI Agents Summary

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Summary

### P71 — Summary

页面图：`slides/p071.png`（本地）｜飞书图文版 P071

> 讲义文字（节选）：CS329Z: Engineering AI Agents Summary ● To improve LM-based agent systems, we must know how to measure their  behavior and performance. Benchmarks are the main vehicle for doing this. ● Benchmarks can be conceptually decomposed into 3 key components: a  problem statement, an environment, and a metri

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Summary ● To improve LM-based agent systems, we must know how to measure their  behavior and performance. Benchmarks are the main vehicle for doing th

## 无投影时段（讲者镜头 / 白板）

### 72:16–72:42（0.4 分钟）

[72:15] So again, like kind of hearkening back [72:17] to what we talked about earlier [72:18] with like why are benchmarks important? [72:20] When you build these things, [72:21] I think ultimately you wanna build good tasks [72:24] and kind of get into the weeds of it, [72:25] but just make sure you don't get like [72:27] too sort of into the technicalities of it. [72:31] Ultimately, it's a vehicle for communicating [72:33] Why is this a capability that we care about? [72:36] And why is this something that actually discriminates [72:39] meaningful things about the models that we have today?
