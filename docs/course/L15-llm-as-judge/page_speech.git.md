# L15 LLM-as-Judge 与评测基础设施 · 全页底稿（88 页逐页讲稿）

> LLM-as-Judge & Evaluation Infrastructure
> 课程：《Agent 工程进阶——Stanford CS329Z 中文改编》｜L15 · 全页底稿 · 逐页讲稿
> 这是**全页底稿**，不是精讲章：每页一张讲义图、讲义原文，以及该页每次出现时的讲稿。
> 页前/页后只取相邻页面之间的空档，分别截断到 20s / 20s；ASR 原样保留，术语与数字需人工复核。
> 后续批注直接写在每页的“本页讲解”之后，不删原始对齐记录。

## 统计

<details>
<summary>展开统计指标</summary>

| 指标 | 值 |
| --- | --- |
| 讲义页数 | 88 |
| 命中页 / 未命中页 | 70 / 18 |
| 页面出现次数 | 87 |
| 剔除的低质量命中 | 6 |
| 无投影时段 | 51 段 / 44.8 分钟 |

</details>

## 页面索引

<details>
<summary>展开页标题索引表</summary>

| 页 | 标题 | 命中 | 首次出现 |
| --- | --- | --- | --- |
| P01 | LLM-as-Judge & Evaluation Infrastructure | 0 | — |
| P02 | Roadmap | 3 | 00:44 |
| P03 | Motivation | 0 | — |
| P04 | Motivation · Recall from last lecture, the 3 components of  | 1 | 04:12 |
| P05 | Motivation · Recall from last lecture, the 3 components of  | 0 | — |
| P06 | Motivation · What diﬀerent kinds of veriﬁcation techniques  | 3 | 04:36 |
| P07 | Motivation · But many agent tasks don’t have deterministic, | 2 | 06:48 |
| P08 | Motivation · A miscalibrated grader may also artiﬁcially de | 2 | 08:46 |
| P09 | Motivation · Agents are non-deterministic. Across multiple  | 2 | 11:10 |
| P10 | Motivation · Let’s say you run a task 5 times, and get: ❌ ✅ | 1 | 12:20 |
| P11 | Motivation · Each section of today’s lecture addresses seve | 1 | 14:56 |
| P12 | Grader Types | 0 | — |
| P13 | Grader Types | 2 | 15:16 |
| P14 | Code Based Graders · Deterministic checks encoded as runnable scrip | 1 | 16:04 |
| P15 | Code Based Graders · Diﬀerent tasks’ unit tests check diﬀerent comp | 2 | 19:20 |
| P16 | Code Based Graders · But code-oriented grading is not perfect! They | 2 | 21:36 |
| P17 | Human Graders · People judge the work directly, can be eﬀectiv | 1 | 23:54 |
| P18 | Human Graders · Diﬀerent evaluations, depending on their topic | 2 | 24:08 |
| P19 | Human Graders · Human voting is a gold standard (high ﬁdelity  | 1 | 26:42 |
| P20 | LM-as-a-Judge Graders · Use an LM as a stand in for a human grader! Pr | 2 | 27:46 |
| P21 | LM-as-a-Judge Graders · Benchmarks diﬀer in how much judgment they ask | 1 | 30:12 |
| P22 | LM-as-a-Judge Graders · Scales like code, judges like human, but inher | 1 | 30:24 |
| P23 | Summary | 1 | 30:32 |
| P24 | LM-as-a-Judge | 0 | — |
| P25 | LM-as-a-Judge | 1 | 31:36 |
| P26 | [Phase 1] NLP Metrics | 0 | — |
| P27 | G-Eval · Motivation: Can an LLM evaluate open-ended tex | 1 | 32:10 |
| P28 | G-Eval · Method: Give GPT-4 the criteria (e.g., “cohere | 1 | 33:56 |
| P29 | G-Eval · Findings: 0.514 Spearman with humans on summar | 1 | 35:04 |
| P30 | GPTScore · Motivation: Can a generative LM score any aspe | 1 | 36:32 |
| P31 | GPTScore · Method: Prompt LM with instruction describing  | 1 | 37:00 |
| P32 | GPTScore · Findings: Tested 19 LMs (80M–175B) on 4 tasks, | 1 | 38:54 |
| P33 | Can LLMs Replace Human Evaluation? · Motivation: Human evaluation is hard to reprod | 1 | 39:24 |
| P34 | Can LLMs Replace Human Evaluation? · Method: Give LLMs the identical instructions,  | 1 | 40:06 |
| P35 | Can LLMs Replace Human Evaluation? · Findings: LLMs rank texts the way experts do,  | 1 | 40:56 |
| P36 | [Phase 2] Human Preferences | 1 | 42:08 |
| P37 | [Phase 2] Human Preferences · Phase 1 asked whether LMs can replace text met | 1 | 42:34 |
| P38 | A Brief Primer | 2 | 43:18 |
| P39 | Learning to summarize from human feedback · Motivation: ROUGE and reference summaries are  | 2 | 45:22 |
| P40 | Learning to summarize from human feedback · Method: Collect | 2 | 47:34 |
| P41 | Learning to summarize from human feedback · Findings: Summaries beat human references + la | 1 | 50:28 |
| P42 | InstructGPT · Motivation: Generalizes the “Learning to Summa | 1 | 51:22 |
| P43 | InstructGPT · Method: The 3 steps | 1 | 52:00 |
| P44 | InstructGPT · Findings: Labelers preferred outputs from the  | 0 | — |
| P45 | MT-Bench + Chatbot Arena · Motivation: Can an LM stand in for human prefe | 1 | 52:50 |
| P46 | MT-Bench + Chatbot Arena · Method: | 1 | 53:04 |
| P47 | MT-Bench + Chatbot Arena · Findings: GPT-4 agrees with humans over 80% of | 2 | 53:36 |
| P48 | MT-Bench + Chatbot Arena · Findings: GPT-4 agrees with humans over 80% of | 2 | 54:48 |
| P49 | Prometheus · Motivation: Can you train an OSS model to judg | 1 | 56:56 |
| P50 | Prometheus · Method: Fine-tune Llama-2-Chat-13B on the Feed | 1 | 57:56 |
| P51 | Prometheus · Findings: 0.897 Pearson with humans on | 1 | 58:08 |
| P52 | Brieﬂy, what do rubrics look like? [Pointwise vs. Pairwise] | 1 | 59:02 |
| P53 | [Phase 2] Human Preferences · Can an LM judge which output people would pref | 1 | 60:00 |
| P54 | [Phase 3] Human Actions | 0 | — |
| P55 | [Phase 3] Human Actions · Phase 2 is very single-turn / dialogue centric | 1 | 60:20 |
| P56 | WebVoyager · Motivation: Live websites don’t have an answer | 1 | 63:12 |
| P57 | WebVoyager · Method: Save screenshots of agent's navigation | 1 | 65:06 |
| P58 | WebVoyager · Findings: WebVoyager reaches 59.1% success on  | 1 | 66:02 |
| P59 | WebVoyager · Findings: The GPT-4V judge agrees with humans  | 0 | — |
| P60 | Autonomous Evaluation of Digital Agents · Motivation: Web and device agents only get gra | 1 | 66:58 |
| P61 | Autonomous Evaluation of Digital Agents · Method: Vision-language evaluators read the in | 1 | 69:08 |
| P62 | Autonomous Evaluation | 0 | — |
| P63 | Autonomous Evaluation of Digital Agents · Findings: 74.4 to 92.9% agreement with oracle  | 0 | — |
| P64 | Agent-as-a-Judge · Motivation: Agents produce workspaces, not jus | 1 | 70:02 |
| P65 | Agent-as-a-Judge · Method: DevAI: 55 AI-dev tasks with 365 hierar | 1 | 70:20 |
| P66 | Agent-as-a-Judge · Findings: ~90% agreement with human experts vs | 1 | 70:30 |
| P67 | [Phase 3] Human Actions · Phase 3: can an LM judge an agent’s actions an | 1 | 70:48 |
| P68 | [Phase 3] Human Actions · Phase 3: can an LM judge an agent’s actions an | 0 | — |
| P69 | Biases + Validating Judgment | 0 | — |
| P70 | Biases + Validating Judgment · LM judges may have arbitrary biases. Let’s tak | 1 | 71:02 |
| P71 | LLMs Are Not Fair Evaluators · Motivation: When a judge compares 2 answers, d | 1 | 71:38 |
| P72 | LLMs Are Not Fair Evaluators · Method: DevAI: 55 AI-dev tasks with 365 hierar | 1 | 71:32 |
| P73 | LLMs Are Not Fair Evaluators · Method: DevAI: 55 AI-dev tasks with 365 hierar | 1 | 71:50 |
| P74 | LLMs Are Not Fair Evaluators · Findings: ~90% agreement with human experts vs | 0 | — |
| P75 | Length-Controlled AlpacaEval · Motivation: LLM judges favor longer answers, a | 1 | 72:06 |
| P76 | Length-Controlled AlpacaEval · Method: Fit regression that predicts judge’s p | 1 | 73:00 |
| P77 | Length-Controlled AlpacaEval · Findings: Much harder to game with verbosity,  | 1 | 73:16 |
| P78 | Length-Controlled AlpacaEval · Findings: Much harder to game with verbosity,  | 0 | — |
| P79 | AutoMetrics · Motivation: Real user feedback is the gold sta | 1 | 73:42 |
| P80 | AutoMetrics · Method: Get candidates from 48 existing metric | 1 | 74:44 |
| P81 | AutoMetrics · Findings: +33.4% Kendall correlation with huma | 0 | — |
| P82 | Biases + Validating Judgment · LM judges may be biased by the order of answer | 0 | — |
| P83 | Handling Nondeterminism | 0 | — |
| P84 | Handling Nondeterminism | 1 | 75:48 |
| P85 | pass@k | 1 | 76:04 |
| P86 | pass^k | 1 | 77:48 |
| P87 | Why not just report the average? | 1 | 78:16 |
| P88 | Which one should you use? | 1 | 79:16 |

</details>

## 逐页对照

### P01 — LLM-as-Judge & Evaluation Infrastructure

页面图：`slides/p001.png`（本地）｜飞书图文版 P001

> 讲义文字（节选）：CS329Z: Engineering AI Agents CS 329Z:Engineering AI Agents LLM-as-Judge & Evaluation Infrastructure Diyi Yang, Michael Ryan, John Yang

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents CS 329Z:Engineering AI Agents LLM-as-Judge & Evaluation Infrastructure Diyi Yang, Michael Ryan, John Yang

### P02 — Roadmap

页面图：`slides/p002.png`（本地）｜飞书图文版 P002

> 讲义文字（节选）：CS329Z: Engineering AI Agents Roadmap LLM-as-Judge & Evaluation Infrastructure tl;dr: Last lecture we discussed the high level concepts and best practices around  agent benchmarks. This lecture we’ll zoom in on the nitty gritty of veriﬁcation:  general approaches, their mechanics, and how to ensure 

**出现 1 · 00:44–01:10**（置信距离 2）

- **本页讲解**：[00:43] So today what we're gonna do is we're gonna zoom in [00:47] on verification very specifically, [00:49] and we're gonna just sort of really closely inspect [00:52] sort of like what makes verification tick. [00:55] So in the first seven minutes, we'll talk a bit [00:57] about why we even care about verification [01:00] in the first place, like why is this important? [01:03] I think everybody already has a pretty good idea of why, [01:07] but then we'll take a look at different types of graders.
- **页前语境**：[00:17] Last time we talked a lot about benchmarks and we got into the nitty gritty of sort of like how they generally work, [00:24] the environment, the problem statement, the verification, these sort of general three building blocks, [00:30] and then how that template is very conducive to then seeding [00:34] very sort of practical types of tasks and evaluations [00:38] in coding and web use and computer use, [00:41] you know, everything like that, right?
- **页后语境**：[01:10] So maybe you kind of remember this [01:12] from the prior lecture already, [01:15] but we kind of alluded to how with different benchmarks, [01:17] there's different metrics you can use [01:19] to report model performance. [01:22] To develop those metrics, [01:24] there's different types of grading that you can apply. [01:27] So, is this unit testing? [01:30] Is this sort of with something like LM Arena

**出现 2 · 02:04–02:16**（置信距离 2）

- **本页讲解**：[02:00] being the main language model. [02:05] But we'll kind of look at very quickly how, you know, [02:09] LM as a judge manifests in different ways [02:12] from purely just sort of like, [02:14] hey, can we replace things like Blue Score and Rouge
- **页前语境**：[01:41] Can we potentially use language models as a stand in? [01:46] And I think that idea started out [01:48] as like a pretty simple concept in NLP literature. [01:52] So even as far back as like 2019, 2018, [01:56] we were already thinking about these things [01:58] sort of in the more modern era of Transformers
- **页后语境**：[02:17] and these like very traditional kind of compare [02:21] this block of text with this block of text [02:23] in terms of like semantic similarity. [02:26] So things that are a little bit deeper [02:27] and more oriented around human preference [02:29] and that sort of prefaced a lot of the stuff [02:31] that led to RLHF and led a lot to sort of like reward models [02:36] that resemble human preference.

**出现 3 · 03:16–03:46**（置信距离 2）

- **本页讲解**：[03:13] that was generated as a way to do grading and then we'll talk about sort of the [03:17] problems with respect to you know models are not perfect like you know there's [03:21] people and then there's models and these models try to emulate people but [03:26] there's some certain issues that might come up in terms of biases how do we [03:29] kind of establish good ways to test that models are consistent in their grading [03:35] and that they are aligned with human preference right and then last but not [03:39] least we'll also kind of talk about non-determinism which is more separate [03:44] from language model as a judge this kind of like quickly pivots back into
- **页前语境**：[02:55] Maybe just having a bunch of deterministic unit tests, [02:59] it's very exhaustive. [03:00] there's certain aspects of the website that are not necessarily sort of [03:05] constrained to like specific right answers and so maybe in those settings [03:09] you want an agent to actually play with the website or play with the artifact
- **页后语境**：[03:48] this question of like okay once you've run your verification and you have [03:53] scores if you have one task and you run the model on that task multiple times [03:59] how do you actually sort of report performance when you have sort of [04:03] multiple samples on a task. Cool? As usual, like please feel free to stop and ask

### P03 — Motivation

页面图：`slides/p003.png`（本地）｜飞书图文版 P003

> 讲义文字（节选）：CS329Z: Engineering AI Agents Motivation

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Motivation

### P04 — Motivation · Recall from last lecture, the 3 components of 

页面图：`slides/p004.png`（本地）｜飞书图文版 P004

> 讲义文字（节选）：CS329Z: Engineering AI Agents Motivation Recall from last lecture, the 3 components of a benchmark’s task formulation

**出现 1 · 04:12–04:34**（置信距离 6）

- **本页讲解**：[04:09] questions whenever. But okay, let's start with the motivation. So hopefully this [04:13] chart is becoming like all too familiar. This is in your homework too as well in [04:19] case people have started homework too. And hopefully with homework too you're [04:24] also kind of getting some experience with like running a hardware task and [04:27] and like getting exposed to what different [04:30] coding benchmarks actually look like. [04:33] And so today, we're gonna focus
- **页前语境**：[03:48] this question of like okay once you've run your verification and you have [03:53] scores if you have one task and you run the model on that task multiple times [03:59] how do you actually sort of report performance when you have sort of [04:03] multiple samples on a task. Cool? As usual, like please feel free to stop and ask
- **页后语境**：[04:36] on the verification section, right?

### P05 — Motivation · Recall from last lecture, the 3 components of 

页面图：`slides/p005.png`（本地）｜飞书图文版 P005

> 讲义文字（节选）：CS329Z: Engineering AI Agents Motivation Recall from last lecture, the 3 components of a benchmark’s task formulation

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Motivation Recall from last lecture, the 3 components of a benchmark’s task formulation

### P06 — Motivation · What diﬀerent kinds of veriﬁcation techniques 

页面图：`slides/p006.png`（本地）｜飞书图文版 P006

> 讲义文字（节选）：CS329Z: Engineering AI Agents Motivation What diﬀerent kinds of veriﬁcation techniques are there? One popular technique is  to encode expected behavior as deterministic checks in the form of unit tests. Find a Fact BrowseComp Fix a Bug SWE-bench Place an Order Tau-bench answer == gold pytest all pas

**出现 1 · 04:36–04:58**（置信距离 7）

- **本页讲解**：[04:36] on the verification section, right? [04:37] So to motivate it a little bit, in your homework, [04:41] you have engaged with three benchmarks, or you will, [04:46] human eval, suite bench, and terminal bench. [04:49] These are like pretty representative [04:52] of sort of the broader lineage of coding benchmarks [04:56] since like 2021. And so, as with in the prior lecture, you've also noticed at this point with
- **页前语境**：[04:33] And so today, we're gonna focus
- **页后语境**：[05:03] data and with our benchmarks that pretty much a lot of the verification for coding related tasks [05:09] is going to be unit test oriented, right, which is like pretty natural. They occur in the wild [05:16] in production and in many ways when we do coding, like we do test driven development,

**出现 2 · 05:52–06:14**（置信距离 7）

- **本页讲解**：[05:51] So as with these three columns, [05:53] like out of these suite benches, [05:55] technically the only one that's really a coding task, right? [05:58] We talked about towel bench, [05:59] which is the one [06:00] with a simulated user in the loop. [06:02] And for there, you can apply unit tests [06:05] to check that the database that was modified [06:10] ends up in sort of an end state that has certain properties,
- **页前语境**：[05:28] And so early on for a lot of benchmarks, unit tests or sort of more broadly speaking, [05:34] like programmatic coding-based tests are pretty good because they're deterministic. [05:40] Once you generate them, unlike a language model or a human, you don't need to kind of pay [05:45] this entity again to do regrading, right? You just rerun the test. [05:48] generally coding is very, very expressive.
- **页后语境**：[06:15] like, oh, your user wanted to cancel an order or something [06:17] like that, then look at the database [06:19] and check whether that particular record or row [06:22] corresponding to that order has a canceled status. [06:24] You can encode that easily as a unit test. [06:27] And the same is for browser comp, right?

**出现 3 · 06:28–06:48**（置信距离 3）

- **本页讲解**：[06:27] And the same is for browser comp, right? [06:28] for anything where like you're looking for an exact match, [06:33] I mean, stemming from like even examination style benchmarks [06:37] where you're just looking for one right answer, [06:39] it's very easy to sort of codify these checks [06:42] as programmatic things. [06:44] But of course, they're not entirely comprehensive [06:48] for a couple reasons, right?
- **页前语境**：[06:10] ends up in sort of an end state that has certain properties, [06:15] like, oh, your user wanted to cancel an order or something [06:17] like that, then look at the database [06:19] and check whether that particular record or row [06:22] corresponding to that order has a canceled status. [06:24] You can encode that easily as a unit test.
- **页后语境**：（无）

### P07 — Motivation · But many agent tasks don’t have deterministic,

页面图：`slides/p007.png`（本地）｜飞书图文版 P007

> 讲义文字（节选）：CS329Z: Engineering AI Agents Motivation But many agent tasks don’t have deterministic, singular solutions. Deterministic, Code Abstract, Judgment Find a Fact BrowseComp Fix a Bug SWE-bench Write a Paper Better Code  Readability Make a great  TV Show Unit tests might not cover… ● 2+ valid answers, b

**出现 1 · 06:48–07:18**（置信距离 2）

- **本页讲解**：[06:48] for a couple reasons, right? [06:49] So one of the first ones is that yes, [06:52] they're deterministic, you can check the exact things. [06:55] a lot of tasks don't have exact solutions [06:58] as we've seen a lot in this class. [07:01] The big sort of recurring example [07:05] being instruction following, right? [07:06] Like we created chatbot arena [07:09] to have sort of more open-ended questions [07:12] be a form of evaluation. [07:14] And in that case, both the creation of the question [07:17] and also the grading is very, very fickle
- **页前语境**：（无）
- **页后语境**：[07:20] and very sort of like specific to the person [07:23] that created it, or like the subpopulation [07:26] that is being asked to grade these questions. [07:28] And so there's plenty of examples of tasks [07:31] that have sort of good motivations, [07:34] but are not sort of like, [07:36] hey, there's just this one canonical reference solution.

**出现 2 · 08:06–08:20**（置信距离 2）

- **本页讲解**：[08:04] The simplest example is if you do actually [08:08] have web browsing as a component in your task, [08:13] well, if I run a Google search action today versus four years [08:17] ago with the same query, I'm going to get different things. [08:19] So you can certainly try to sort of make environment
- **页前语境**：[07:46] of a model sort of, [07:49] the distribution of tasks that is difficult for a model [07:53] kind of changing over time or changing as you do post-training. [07:56] Even here, there's tasks where maybe the answer [08:00] is going to change with time or with some sort of evolving [08:03] thing.
- **页后语境**：[08:22] adjustments to make the query engine and the things [08:26] that it produces fixed. [08:28] But sometimes that's quite difficult. [08:30] So you want your grading to be more robust to these [08:33] potentially non-deterministic, evolving noise or signal

### P08 — Motivation · A miscalibrated grader may also artiﬁcially de

页面图：`slides/p008.png`（本地）｜飞书图文版 P008

> 讲义文字（节选）：CS329Z: Engineering AI Agents Motivation A miscalibrated grader may also artiﬁcially deﬂate or inﬂate benchmark scores. True Positive False Negative: On τ²-bench,  Claude Opus 4.5 found a  better solution that grader did  not account for. [A\ Blog] False Positive: In SWE-bench,  some patches pass F2

**出现 1 · 08:46–09:10**（置信距离 7）

- **本页讲解**：[08:46] is that in the vein, but not quite exactly like the reward [08:51] packing stuff that we've talked before. [08:54] Then we kind of hammered on this idea [08:56] that you wanna make sure that, [08:57] hey, your verification is like very well aligned. [09:00] with your problem statement, right? [09:01] And that is echoed here as well. [09:04] Verification is certainly very important [09:06] because beyond the alignment, it does need to be good. [09:08] And so like, you want your verification
- **页前语境**：[08:26] that it produces fixed. [08:28] But sometimes that's quite difficult. [08:30] So you want your grading to be more robust to these [08:33] potentially non-deterministic, evolving noise or signal [08:41] over time. [08:42] OK, and another thing that we'll talk about today
- **页后语境**：[09:11] to ultimately grade things that are actually correct [09:14] to be marked as correct. [09:16] And the things that are wrong to be actually marked as wrong. [09:18] Conceptually, this sounds very, very simple. [09:21] In practice, it is important to pay attention to this [09:24] because like, you know, you have some examples. [09:26] So for Sweet Bench, there was a paper called [09:28] like the sweet bench illusion tagged here

**出现 2 · 10:28–10:52**（置信距离 6）

- **本页讲解**：[10:27] So that's sort of not a great situation. [10:30] On the other hand, yeah, if you read that [10:33] anthropic blog that they released [10:34] when they put out Opus 4.5, [10:37] they found that for Tau squared bench, [10:40] basically like the second version of Tau bench [10:43] where they kind of expanded to different domains [10:45] and have different kinds of interactions, [10:47] Opus 4.5 came up with a good solution [10:49] that wasn't accounted for by its verification, right? [10:52] So I think with evaluation, you'll find that
- **页前语境**：[10:08] with them and they're sort of over calibrated [10:10] to some details in the repo. [10:13] The point being that maybe the solution [10:16] is actually incorrect, but then if the greater, [10:19] if it only runs sort of a partial set of tests, [10:21] then it's going to incorrectly mark that solution [10:25] as passing, right?
- **页后语境**：[10:54] a lot of these concepts are quite simple. [10:56] There's nothing mind-blowing about it, [10:58] but it's just sort of having this checklist [11:00] and making sure you have all these things in mind. [11:03] It's really important, cool. [11:06] And then we'll talk about this more closely [11:08] with sort of the non-determinism section at the end, right?

### P09 — Motivation · Agents are non-deterministic. Across multiple 

页面图：`slides/p009.png`（本地）｜飞书图文版 P009

> 讲义文字（节选）：CS329Z: Engineering AI Agents Motivation Agents are non-deterministic. Across multiple attempts on the same task, some  attempts may fail while others will succeed, how do we account for this variance? Let’s say you run 5 rollouts / trials of an agent on a task, and get: ❌ ✅ ❌ ❌ ✅ How do you report 

**出现 1 · 11:10–11:36**（置信距离 7）

- **本页讲解**：[11:08] with sort of the non-determinism section at the end, right? [11:10] But if you have a task [11:14] and you run a model a couple times on it, [11:17] as we've talked about before, [11:19] with a lot of agentic tasks, you're [11:21] going to get variation in the outcome. [11:24] It's not the case that if you just [11:26] turn the temperature to zero or something like that, [11:29] that every time you run the model on this agent task, [11:33] it's going to arrive upon the same solution every single time.
- **页前语境**：[10:52] So I think with evaluation, you'll find that [10:54] a lot of these concepts are quite simple. [10:56] There's nothing mind-blowing about it, [10:58] but it's just sort of having this checklist [11:00] and making sure you have all these things in mind. [11:03] It's really important, cool. [11:06] And then we'll talk about this more closely
- **页后语境**：[11:37] I think if you want to understand why that non-determinism [11:39] occurs, it really kind of goes into the math [11:42] that 336 and some of these more canonical language modeling [11:47] courses we'll talk about. [11:48] But yeah, for this, we'll just stop at the abstraction [11:51] that we know language models, even if you turn down [11:54] the temperature to zero. [11:55] In a multi-turn long horizon setting,

**出现 2 · 12:04–12:20**（置信距离 6）

- **本页讲解**：[12:00] level of like non-determinism there, right? And so when you have this, let's [12:05] just say you do five rollouts and like two of the five the model perfectly [12:10] solves and three out of the five there's some issues or it just completely fails. [12:14] How do you actually report that, right? And so, you know, there's like sort of [12:18] three techniques we'll take a look at. So yes, you could report the average and
- **页前语境**：[11:42] that 336 and some of these more canonical language modeling [11:47] courses we'll talk about. [11:48] But yeah, for this, we'll just stop at the abstraction [11:51] that we know language models, even if you turn down [11:54] the temperature to zero. [11:55] In a multi-turn long horizon setting, [11:58] there is going to be some.
- **页后语境**：（无）

### P10 — Motivation · Let’s say you run a task 5 times, and get: ❌ ✅

页面图：`slides/p010.png`（本地）｜飞书图文版 P010

> 讲义文字（节选）：CS329Z: Engineering AI Agents Motivation Let’s say you run a task 5 times, and get: ❌ ✅ ❌ ❌ ✅ How do you report this outcome? ● Average (40%): Communicates expected success rate per try. ⇒ Hides: So is each attempt a coin ﬂip? Or tasks are always all pass/fail? ● At least once (Yes): Says whether ag

**出现 1 · 12:20–12:52**（置信距离 5）

- **本页讲解**：[12:18] three techniques we'll take a look at. So yes, you could report the average and [12:24] this probably works quite well if the reward for your task is something that [12:28] is binary, like if the task outcome is either 0 or 1, right? But imagine your [12:33] task reward is continuous. It's 0 to 1, not 0 or 1. Now it becomes a question of [12:40] like, okay, well, did you score 40% on all of the runs, or is it sort of two runs [12:45] got 1 and three runs got 0, right? And so that's something that the average sort [12:50] of obfuscates unintentionally. So you could deal with that with like, okay, you
- **页前语境**：（无）
- **页后语境**：[12:55] have a really hard task and all you care about. Let's say like you know I'm sure [12:59] people are quite familiar with like the Navier-Stokes millennium problem like [13:04] these sort of really incredible things. Yeah in that case I don't really care if [13:08] I solve this problem sort of 40% of the time. If I just solve the you know

### P11 — Motivation · Each section of today’s lecture addresses seve

页面图：`slides/p011.png`（本地）｜飞书图文版 P011

> 讲义文字（节选）：CS329Z: Engineering AI Agents Motivation Each section of today’s lecture addresses several key questions centered around  how to set up reliable, fair veriﬁers for a benchmark / task: ● Grader Types: What kinds of graders exist? When do I use each? ● LM-as-a-Judge: When would I need LM-as-a-judge? H

**出现 1 · 14:56–15:04**（置信距离 3）

- **本页讲解**：[14:55] or which one's most appropriate. [14:56] But okay, we spend a lot of time on Motivate. [15:00] So I'll like cut a little bit short on the other parts. [15:04] Okay, any questions before we move into greater types?
- **页前语境**：[14:35] then pass at K slowly gets higher and higher [14:37] because you have more trials, [14:39] pass carry K gets lower and lower, right? [14:40] And so at the end of the day, [14:42] the point of this is to communicate, [14:44] there's not actually one right answer [14:46] for like which metric to report. [14:47] it's very sort of catered to the type of task [14:50] that you're evaluating the model on [14:52] and depending on its difficulty [14:54] and the nature of that task
- **页后语境**：[15:07] I think it's pretty, okay, great, all right. [15:09] So we'll go through the three of these really quickly. [15:11] So the mental model, as you kind of follow along [15:14] in lecture is we're gonna talk about

### P12 — Grader Types

页面图：`slides/p012.png`（本地）｜飞书图文版 P012

> 讲义文字（节选）：CS329Z: Engineering AI Agents Grader Types

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Grader Types

### P13 — Grader Types

页面图：`slides/p013.png`（本地）｜飞书图文版 P013

> 讲义文字（节选）：CS329Z: Engineering AI Agents Grader Types Depending on the task, diﬀerent graders are more or less eﬀective at analyzing  task artifacts meaningfully across a range of cost considerations. Cost Speed Reliable Flexibility Scale Nuance Code Cheap Fast Yes Low High Low Human Expensive Slow Partly High

**出现 1 · 15:16–15:42**（置信距离 4）

- **本页讲解**：[15:14] in lecture is we're gonna talk about [15:17] in the next 10 minutes, [15:18] like all of these different grading techniques. [15:20] Generally, you can think of just as three, [15:22] you know, you have unit tests, [15:24] you have actually using human annotation [15:26] and you have sort of language model as judge, [15:28] sort of supplanting human effort, right? [15:31] And this table, you know, you can imagine like cost [15:35] is like, okay, how expensive is it to use this grader [15:38] of speed and all that you figure out the other six. [15:41] So we'll do that first and then we'll launch
- **页前语境**：[15:04] Okay, any questions before we move into greater types? [15:07] I think it's pretty, okay, great, all right. [15:09] So we'll go through the three of these really quickly. [15:11] So the mental model, as you kind of follow along
- **页后语境**：[15:43] into looking at LM as judged specifically. [15:46] And for those 30 minutes, we're gonna kind of look [15:48] at the lineage of like LM just as like a stand-in [15:50] for Rouge and Blue Score to replacing human preference [15:54] to simulating human actions. [15:56] And we'll kind of talk about the non-determinism stuff. [15:58] So cool, all right, so starting with this, [16:01] we already talked about this quite a bit,

**出现 2 · 17:30–17:50**（置信距离 4）

- **本页讲解**：[17:24] I think the benefits here as sort of like shown in the previous slide is that it's really [17:30] cheap and it's really fast. [17:32] I mean these before we would crawl for unit tests in the wild like we bench like now for [17:37] terminal bench you know people wrote those and now the language models are genuinely [17:41] very good enough that like you know you can ask it to generate tests against sort of [17:46] you know the expected artifact that you want to check and you only have to generate those
- **页前语境**：[17:05] If there's a certain amount of variance in the solution, [17:11] any solution that has AACG as a repeating pattern or something [17:15] like that that has to occur three times in your sequence [17:18] or whatever, great. [17:20] Write it as a unit test. [17:21] So I personally really like unit testing.
- **页后语境**：[17:51] tests once, you know, 5.0, sorry, GPT, you know, 6.1 sole generates the tests and [17:58] you can sort of use those till the end of time, right? [18:00] And so there's a lot of benefits to this. [18:02] Now, the main issues is that flexibility and nuance, [18:06] it's kind of like a more high-level term [18:07] to explain it a little bit more. [18:09] Flexibility simply means,

### P14 — Code Based Graders · Deterministic checks encoded as runnable scrip

页面图：`slides/p014.png`（本地）｜飞书图文版 P014

> 讲义文字（节选）：CS329Z: Engineering AI Agents Code Based Graders Deterministic checks encoded as runnable scripts that operate on env. or transcript. Common Checks ● String / regex match ● Unit tests (F2P, P2P) ● Environment state checks ● Static analysis ● Tool-call checks (was X called?)

**出现 1 · 16:04–16:20**（置信距离 6）

- **本页讲解**：[16:02] but as mentioned, code is actually pretty expressive, [16:05] and I think especially for your guys' [16:08] homework two assignment, my guess is gonna be [16:11] that a lot of you end up doing unit testing, right? [16:15] Like, let's say you have, I don't know, [16:19] if some of you, I'm talking a little bit out of pocket here,
- **页前语境**：[15:43] into looking at LM as judged specifically. [15:46] And for those 30 minutes, we're gonna kind of look [15:48] at the lineage of like LM just as like a stand-in [15:50] for Rouge and Blue Score to replacing human preference [15:54] to simulating human actions. [15:56] And we'll kind of talk about the non-determinism stuff. [15:58] So cool, all right, so starting with this, [16:01] we already talked about this quite a bit,
- **页后语境**：[16:22] so please feel free to correct me, [16:23] but if you're doing like a biology task [16:26] or something like that, like if you want inspiration, [16:28] like a terminal bench science, right? [16:29] And let's just say that, you know, [16:31] oh, you are like annotating a genome or something like that. [16:34] Again, like I'm not a bio expert. [16:36] So I very much am making things up, [16:39] but certainly like, oh, you know,

### P15 — Code Based Graders · Diﬀerent tasks’ unit tests check diﬀerent comp

页面图：`slides/p015.png`（本地）｜飞书图文版 P015

> 讲义文字（节选）：CS329Z: Engineering AI Agents Code Based Graders Diﬀerent tasks’ unit tests check diﬀerent components of a rollout on a task. Checks Codebase Checks Environment SWE-bench Checks repo’s  own F2P + P2P  tests Terminal-Bench Checks  task-speciﬁc tests  run in the  container OSWorld Checks per-task  scr

**出现 1 · 19:20–19:38**（置信距离 7）

- **本页讲解**：[19:19] right? [19:20] So again, this is just to show unit tests are still good. [19:23] I think there's like just a range of things [19:25] that you can express in unit tests. [19:26] And oftentimes, if you're creative [19:28] with your verification, you can get away [19:31] with a lot of great types of tasks. [19:34] So one example is for coding tasks. [19:37] If you think about it, you could write a unit test
- **页前语境**：[18:59] but it's kind of like fossil fuel in some sense, right? [19:01] Like once those tests are used, [19:02] like it's not going to give you sort of, [19:05] in training it's not going to give you [19:07] RL signal anymore, in benchmark land [19:09] it's not going to give you sort of [19:10] the discriminatory signal you're looking for anymore, right? [19:13] But anyway, I'm harping on this a little bit long [19:16] just to remind folks, [19:16] but I'm sure you guys get the concept at this point,
- **页后语境**：[19:41] where the model's supposed to implement a code base, [19:45] and the unit test is inspecting that this specific function [19:50] or this specific class with this specific method header [19:54] is implemented a certain way, right? [19:55] Like, I don't know, if you're like implementing Fibonacci [19:58] or something like that.

**出现 2 · 20:30–20:55**（文本对齐）

- **本页讲解**：[20:30] is it takes the model's code base, [20:32] compiles it into an executable, [20:35] and then runs that, and the tests are formed [20:37] as like invocation of executable on an input with some flags [20:43] and asserting that sort of the output artifact [20:45] or standard output follows the thing. [20:46] So the reason that's interesting [20:48] is because they're both unit tests, [20:50] but in the setting with program bench, [20:53] you're not constraining on the implementation anymore.
- **页前语境**：[20:09] On the other hand, if you look at [20:11] sort of a more recent benchmark, [20:13] so there's one called program bench, [20:15] and the idea there is the model is given an executable, [20:18] like FFmpeg or JQ or rip-rap, [20:21] whatever your favorite CLI I-term tool is, [20:25] those are also technically unit tests, [20:28] but the way that the model solution is asserted
- **页后语境**：[20:55] You're saying like, hey, [20:57] I am just at a higher order of abstraction. [21:00] that is where I'm sort of doing my verification. [21:02] I'm not doing verification against [21:04] what your code base looks like, [21:06] I'm doing verification against [21:07] what your code base compiles into. [21:09] And so a nice way, if you get stuck, [21:11] of like, oh man, I really wanna grade this hard task, [21:14] but the problem is that like,

### P16 — Code Based Graders · But code-oriented grading is not perfect! They

页面图：`slides/p016.png`（本地）｜飞书图文版 P016

> 讲义文字（节选）：CS329Z: Engineering AI Agents Code Based Graders But code-oriented grading is not perfect! They capture exactly what they capture,  and nothing more. Prescriptive If a function or class is  checked, the solution  must have that function  or class. Static Tests don’t evolve over  time. Once they’re  

**出现 1 · 21:36–22:00**（置信距离 5）

- **本页讲解**：[21:34] of sort of like what this diagram is showing. [21:37] We've talked about this, right? [21:38] So the big constraints here is that ultimately, [21:41] even in program bench, you could say, [21:43] so for program bench, like you could say, all right, [21:45] the underlying capability of the task or the benchmark [21:49] is you wanna test a model's ability [21:51] to generate a repository from scratch, right? [21:54] Then like, that's kind of the goal. [21:55] Oh, can a model vibe code [21:57] to something really, really cool, right? [21:59] Now, with something like program bench,
- **页前语境**：[21:16] my verification can't be too fine grained [21:18] in the sense that it constrains the solution space, [21:20] then sort of a way to sort of think about it [21:24] is like, how do you go one order of abstraction up [21:27] in terms of like, where your verification sits? [21:30] So hopefully that made sense. [21:32] That's just a very spelled out explanation
- **页后语境**：[22:02] it's still kind of problematic [22:04] because the verification is still constraining [22:06] sort of like what your program must look like, right? [22:09] Like if you're re-implementing FFmpeg [22:11] and you're doing testing against executable invocations, [22:15] then the verification is still implying [22:16] that okay, the model has to ingest an MOV file [22:20] and the flag has to be named this exact thing, right?

**出现 2 · 22:44–23:06**（置信距离 5）

- **本页讲解**：[22:43] Okay, all right, I see some nods, great. [22:45] Static, we've talked about, right, [22:46] they don't really evolve over time, [22:48] and reductive is echoing that idea earlier on [22:52] of like, okay, I want a model to implement some solution, [22:58] are the tests actually representing full coverage of that solution space? [23:03] And depending on your task, that can be very, very difficult, right? [23:06] Like, yeah, I want to do.
- **页前语境**：[22:22] So prescriptive just means that by virtue [22:25] of how the verification is presented [22:28] in that it's against this level of abstraction, [22:31] whether it's a function or an executable invocation [22:33] or something higher, that the abstraction itself [22:36] becomes sort of like something that's necessary, [22:39] so it's not purely open-ended. [22:41] Does that make sense, hopefully?
- **页后语境**：[23:08] I mean, like, if this is kind of like a very theoretical computer science problem, [23:12] like if you want to empirically verify that a model does Fibonacci properly, [23:17] you know, you can write sort of the tests for like the first 1000 Fibonacci numbers, [23:23] but then maybe you don't have tests for the 1001 Fibonacci number, right?

### P17 — Human Graders · People judge the work directly, can be eﬀectiv

页面图：`slides/p017.png`（本地）｜飞书图文版 P017

> 讲义文字（节选）：CS329Z: Engineering AI Agents Human Graders People judge the work directly, can be eﬀective for more open-ended work. Common Setups ● Expert review (domain  specialists) ● Crowd votes (many  non-experts) ● Pairwise preference: A vs. B  ● Live use: real users work with  the agent, then rate it

**出现 1 · 23:54–24:08**（置信距离 2）

- **本页讲解**：[23:52] Then like the flip side of it is like alright well like a human ask the task just get the human to create it, right? [23:58] So we won't spend too much time here. This is very [24:00] much sort of like the MT bench chatbot arena stuff [24:04] that we've talked about before, [24:06] you just have sort of people look at [24:08] and vote over the responses.
- **页前语境**：[23:31] But anyway, the point is that like sometimes your unit test might not actually cover the whole solution space that well, okay, so [23:39] given these weaknesses which mainly [23:43] Have revolved around sort of a lack of like the static mix and a lack of nuance and a lack of sort of like [23:50] potentially not full coverage
- **页后语境**：（无）

### P18 — Human Graders · Diﬀerent evaluations, depending on their topic

页面图：`slides/p018.png`（本地）｜飞书图文版 P018

> 讲义文字（节选）：CS329Z: Engineering AI Agents Human Graders Diﬀerent evaluations, depending on their topic, will consult diﬀerent demographics. Chatbot Arena Who: anonymous crowd How: vote between two  anonymous models’ replies Score: votes aggregated  into Elo ratings GDPval Who: occupational experts  across 44 oc

**出现 1 · 24:08–24:32**（置信距离 0）

- **本页讲解**：[24:08] and vote over the responses. [24:10] Now, the main interesting thing here [24:12] is that people have gotten more creative [24:14] with like how they use human annotation, right? [24:16] So with chatbot arena, you just kind of vote [24:19] between two open-ended questions. [24:21] But yeah, with like GDP val, which is an evaluation [24:25] created by some folks at OpenAI [24:28] that takes a look at this suite of economically [24:31] very useful tasks.
- **页前语境**：（无）
- **页后语境**：[24:32] And if you look at the task, a lot of them [24:34] are kind of like finance things or sort of whatever, [24:37] and they're kind of operating over spreadsheets [24:39] or a lot of Microsoft Office type things [24:41] that sort of like a lot of white collar work uses, right? [24:44] So in this case, yes, they use human grading [24:47] because it's kind of difficult to rate unit tests [24:49] for a PowerPoint slide or for an Excel sheet

**出现 2 · 25:00–25:34**（置信距离 0）

- **本页讲解**：[24:59] and column B is this. [25:00] So to accommodate for all of that flexibility [25:03] in the original release, [25:05] GDPVOW talks about how they use human experts to grade [25:08] and they show that, wow, you know, [25:10] like I think it's like GPT-4 something at the time [25:13] or 5 something was very, very good at this. [25:18] And then for COJIM, which is from DE's group by IJA, [25:22] again, this is kind of like another setting [25:24] where like you have an agent collaborate [25:27] was a human, and there you have sort of the model, [25:29] that person grade, like how well did that collaboration go? …（另有 1 句）
- **页前语境**：[24:39] or a lot of Microsoft Office type things [24:41] that sort of like a lot of white collar work uses, right? [24:44] So in this case, yes, they use human grading [24:47] because it's kind of difficult to rate unit tests [24:49] for a PowerPoint slide or for an Excel sheet [24:54] in the sense that yeah, the human just has [24:56] to answer a question. [24:57] It doesn't actually matter whether column A is this
- **页后语境**：[25:36] between these kinds of tasks is that [25:39] unit tests don't really work here [25:41] because your solution space is very large [25:44] and it's kind of very subject to the whims [25:45] of like how the task worker executes on it. [25:48] You could sort of like try to make unit tests work [25:52] by making your problem statements super explicit.

### P19 — Human Graders · Human voting is a gold standard (high ﬁdelity 

页面图：`slides/p019.png`（本地）｜飞书图文版 P019

> 讲义文字（节选）：CS329Z: Engineering AI Agents Human Graders Human voting is a gold standard (high ﬁdelity to reality), but collection takes time. Expensive Every new model needs  a new round of raters.  Days or weeks per  evaluation Disagreement Two raters can reach  diﬀerent verdicts. Report inter-annotator  agree

**出现 1 · 26:42–27:04**（置信距离 2）

- **本页讲解**：[26:42] But then of course, we're very expensive [26:44] and rightfully so, I think, I hope it stays that way. [26:49] So yeah, certainly like you need to pay humans [26:51] to annotate the test. [26:52] The bigger potential issue is more so to me, [26:57] I think disagreement, right? [26:58] That like you have, it's not determinant. [27:00] like code, if you have the same solution, the same unit test, and you run it [27:03] multiple times, barring the unit test being kind of flaky, you're going to get
- **页前语境**：[26:22] So this sort of like tug of war between [26:24] the prescriptiveness of the problem statement [26:27] and then sort of the comprehensiveness of the unit test, [26:30] you can kind of break out of it [26:32] by having a human judge in the loop [26:34] because human grading is sort of like, [26:37] we're trading it essentially as like, [26:38] we're the oracles of what we want done, yeah.
- **页后语境**：[27:07] pass or fail every single time. You might not even get sort of consistency from [27:12] the same human grader, right? And so that's something to account for, you [27:17] know, one day you wake up and you kind of look at the same rubric and you [27:20] interpret it a little bit differently, right? And so it's not that human [27:23] grading is not good to use and the disagreement is not sort of like, you

### P20 — LM-as-a-Judge Graders · Use an LM as a stand in for a human grader! Pr

页面图：`slides/p020.png`（本地）｜飞书图文版 P020

> 讲义文字（节选）：CS329Z: Engineering AI Agents LM-as-a-Judge Graders Use an LM as a stand in for a human grader! Prompt the LM with a rubric. Common Checks ● Reference-based: Does it  match the gold answer? ● Rubric scoring: Rate 1-10 ● Pairwise: Which is better?  ● Assertions: is this statement  about the output tr

**出现 1 · 27:46–28:00**（置信距离 5）

- **本页讲解**：[27:44] hard to rerun. So that motivates very well of like, okay, well, language [27:49] models are getting so good, why don't we sort of use them as a stand-in for [27:55] humans more and more, and that will constitute sort of the next 30 minutes of today's lecture. [28:00] So to preface it a little bit, with language model as judge, there's a couple ways that we kind of generally can frame
- **页前语境**：[27:23] grading is not good to use and the disagreement is not sort of like, you [27:27] know, an Achilles heel, you can use human graders, but then sort of the [27:32] expectation is that you have done some sort of confidence interval, you know, [27:36] statistical testing to ensure that, you know, the human grading is reliable and [27:40] sort of reproducible. But even then, that's sort of costly and difficult and
- **页后语境**：[28:09] the way [28:11] judgment is carried out, right? So generally you can think of it as like, here's a solution. Here's a model. [28:17] Here's some, either some rubric. Okay, so sorry.

**出现 2 · 28:36–29:02**（置信距离 5）

- **本页讲解**：[28:36] So reference-based and rubric scoring and assertions, [28:40] this is kind of like, hey model, here's a rubric [28:42] or here's some sort of checklist of things [28:44] that needs to happen or some text, [28:47] apply this body of text to sort of this artifact. [28:51] And so those are sort of the specific instantiations. [28:54] The pairwise one, which we've seen over and over and over again, is the chatbot arena one, right? [29:00] Like, here's A, here's B, pick the one that you like more, right?
- **页前语境**：[28:11] judgment is carried out, right? So generally you can think of it as like, here's a solution. Here's a model. [28:17] Here's some, either some rubric. Okay, so sorry. [28:21] Here's the model. [28:23] Here's a rubric and a solution. [28:26] the model applies the rubric to the solution. [28:28] The alternative is here's the model, here's two solutions. [28:32] The model chooses between the two [28:34] or does some sort of ranking related thing.
- **页后语境**：[29:03] And sometimes in there, when it's supposed to pick the one that it likes more, [29:06] you can put a rubric in there, right? [29:07] So, conceptually, pretty straightforward. [29:09] I think it just looks like what's on the right, but yeah. [29:14] And so, we'll kind of dive deeply into this in the next set of slides. [29:19] But again, like, the nice thing is that, [29:22] The nice thing with LM as judge is that you can imagine it kind of doing the full spectrum of both unit tests and humans in that like, yes, you can write some things where it's like, you do want the language model to check that for this GDP valve question that, you know, I don't know when it filed this financial form or when it does, I don't know, a tax bench or something like that.

### P21 — LM-as-a-Judge Graders · Benchmarks diﬀer in how much judgment they ask

页面图：`slides/p021.png`（本地）｜飞书图文版 P021

> 讲义文字（节选）：CS329Z: Engineering AI Agents LM-as-a-Judge Graders Benchmarks diﬀer in how much judgment they ask of the model. Speciﬁc: Does it match? Open-ended Preferences BrowseComp / HLE Judge sees Response + gold answer Decides Is the ﬁnal answer  equivalent? MT-bench Judge sees Multi-turn conversation Decid

**出现 1 · 30:12–30:24**（置信距离 5）

- **本页讲解**：[30:11] But point is to say that if you look [30:13] at the spectrum of benchmarks that use LM as a judge, [30:17] you see this range of both exact checks [30:20] and also more open-ended like, tell me what you think, [30:24] but this is generally what I'm looking for.
- **页前语境**：[29:47] There's no way around it. And so the language model is judged. It should be able to do that, right? On the other hand [29:53] it's like, okay, you know, I [29:56] Yeah, I mean, I don't know about for a text a text bench what an open-ended preference is maybe sort of [30:00] of the shady or gray area things, where the model applies [30:05] your deductions very well or whatever. [30:06] And so there's no exact answer there. [30:08] Point of, sorry, that was kind of a weird analogy.
- **页后语境**：（无）

### P22 — LM-as-a-Judge Graders · Scales like code, judges like human, but inher

页面图：`slides/p022.png`（本地）｜飞书图文版 P022

> 讲义文字（节选）：CS329Z: Engineering AI Agents LM-as-a-Judge Graders Scales like code, judges like human, but inherits problems of both. Non-deterministic The same input can get  diﬀerent verdicts. Run multiple judges or  samples Biased Favors certain positions,  longer answers, its own  style. How to deal with bias

**出现 1 · 30:24–30:32**（置信距离 2）

- **本页讲解**：[30:24] but this is generally what I'm looking for. [30:26] And so again, post-lecture, if you want, [30:29] You can just kind of look at that table [30:31] from the original first slide in this section,
- **页前语境**：（无）
- **页后语境**：（无）

### P23 — Summary

页面图：`slides/p023.png`（本地）｜飞书图文版 P023

> 讲义文字（节选）：CS329Z: Engineering AI Agents Summary Evals sometimes use combinations of graders: deterministic, code-based unit tests  where possible; LM where necessary; humans judiciously. Multiple ways you can aggregate eval results  together: ● All must pass: tests pass and the LM  rubric says the code is cle

**出现 1 · 30:32–30:50**（置信距离 1）

- **本页讲解**：[30:31] from the original first slide in this section, [30:35] but there's sort of pros and cons to all of them. [30:38] So before we dive deeply into Element as a Judge, [30:41] when you think about your homework too [30:42] and how you're gonna do grading there, [30:44] you can just kind of like do these checks and balances [30:46] and weighing of like which one's better and which one's not. [30:49] Any questions before we move on to Element as a Judge?
- **页前语境**：（无）
- **页后语境**：[30:55] Okay, cool. [30:56] All right, so Element as a Judge has shown up [30:59] like in a lot of different ways over time. [31:03] I think even before language models as we know them today [31:06] in terms of transformers and attention and blah, blah, blah,

### P24 — LM-as-a-Judge

页面图：`slides/p024.png`（本地）｜飞书图文版 P024

> 讲义文字（节选）：CS329Z: Engineering AI Agents LM-as-a-Judge

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents LM-as-a-Judge

### P25 — LM-as-a-Judge

页面图：`slides/p025.png`（本地）｜飞书图文版 P025

> 讲义文字（节选）：CS329Z: Engineering AI Agents LM-as-a-Judge Let’s review the emergence and development of LM-as-a-judge grading. ● [Phase 1] NLP Metrics: Can LMs supplant metrics for traditional NLP tasks (e.g.,  dialogue generation, text summarization) ● [Phase 2] Human Preferences: Can LMs decide which completion

**出现 1 · 31:36–32:08**（置信距离 1）

- **本页讲解**：[31:31] on like sort of modern LMs that came about in 2017 and stuff. [31:36] So I'm going to break it down into three phases. [31:39] So the first one is like if you guys kind of remember from the benchmark lecture last [31:46] week where we talked about all these examination style benchmarks and whatever. [31:51] And even before that, sorry, when we talked about kind of like the canonical things [31:54] It's like entailment or like NER or stuff like that. [31:59] We'll talk about how we use language models [32:00] to replace things like blue score [32:02] and exact match and stuff like that. [32:04] And we'll talk about human preference [32:05] and then human action. [32:06] And you've read the slide at this point.
- **页前语境**：[31:15] artificial intelligence sort of in the most general term [31:19] to sort of like do human judgment. [31:21] So we're not gonna focus on those things. [31:23] We're just gonna talk about like post 2018, 2019 [31:26] kind of innovations that came with sort of like Bert and Elmo and kind of like the early
- **页后语境**：[32:09] So cool, let's dive in.

### P26 — [Phase 1] NLP Metrics

页面图：`slides/p026.png`（本地）｜飞书图文版 P026

> 讲义文字（节选）：CS329Z: Engineering AI Agents [Phase 1] NLP Metrics

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents [Phase 1] NLP Metrics

### P27 — G-Eval · Motivation: Can an LLM evaluate open-ended tex

页面图：`slides/p027.png`（本地）｜飞书图文版 P027

> 讲义文字（节选）：CS329Z: Engineering AI Agents G-Eval Motivation: Can an LLM evaluate open-ended text better than n-gram overlap? Text Summarization Dialogue Generation Liu et al., “G-Eval: NLG Evaluation using GPT-4 with Better Human Alignment,” EMNLP 2023

**出现 1 · 32:10–32:40**（置信距离 2）

- **本页讲解**：[32:09] So cool, let's dive in. [32:10] So one of the first papers to take a look at this, [32:14] or I guess it's a little bit more modern, [32:16] but sort of like address this question quite specifically [32:20] is this paper called GE Valve. [32:21] So the idea here is that before [32:24] we would grade text summarization by taking a document, [32:28] having gotten a reference summary from somewhere, [32:32] and then the model generates the summary, [32:34] and then we compare the summary against the reference [32:38] by doing n-gram overlap. [32:39] And so the idea there is that, okay,
- **页前语境**：[32:06] And you've read the slide at this point.
- **页后语境**：[32:42] in theory, we want a model to generate a summary [32:45] that shares a similar set of tokens [32:48] and says a similar set of things [32:51] as some reference written by some human expert. [32:54] So remember, this is before the language models [32:56] that we have today, we're generating. [32:58] Text is cheap. [32:59] We're talking about like.

### P28 — G-Eval · Method: Give GPT-4 the criteria (e.g., “cohere

页面图：`slides/p028.png`（本地）｜飞书图文版 P028

> 讲义文字（节选）：CS329Z: Engineering AI Agents G-Eval Method: Give GPT-4 the criteria (e.g., “coherence”), have it ﬁrst write out how it will  judge, then ask for a 1–5 score. Score = average over likelihood of 1, 2, 3, 4, 5. Given news article + AI  summary, GPT-4 assigns 1 - 5  score for factual consistency.

**出现 1 · 33:56–34:40**（置信距离 4）

- **本页讲解**：[33:53] So this is like a pretty straightforward. [33:58] Instead of using n-gram overlap, grade it with a person. [34:01] The main thing, oh sorry, instead of n-gram overlap, [34:04] grade it with a language model, not a person. [34:07] The main thing to pay attention to [34:09] is that very quickly in this paper, [34:13] they noticed that like setting the model [34:15] at a certain temperature or whatever, [34:18] it's not going to generate the same, [34:20] it give it the same score every single time. [34:22] So the task set up is here's the summary, [34:25] here's maybe like the reference summary …（另有 4 句）
- **页前语境**：[33:36] And so you can apply the same sort of skepticism [33:40] to engram overlap grading for summarization, right? [33:44] It doesn't account for sort of [33:45] those meaning level similarities. [33:48] So they do this on two tasks. [33:51] They're also the dialogue generation one.
- **页后语境**：[34:41] So this is, I think, very early on in a very distinct flavor, [34:46] echoes this kind of pass-it-case stuff that we'll [34:48] talk about before. [34:49] So to account for that variance, [34:51] they do multiple rollouts. [34:53] And that's where you get this distribution on the bottom here. [34:55] And then you simply take like the weight of the distribution [34:58] or like the average, you know. [34:59] So that's sort of like a very simple way to express that

### P29 — G-Eval · Findings: 0.514 Spearman with humans on summar

页面图：`slides/p029.png`（本地）｜飞书图文版 P029

> 讲义文字（节选）：CS329Z: Engineering AI Agents G-Eval Findings: 0.514 Spearman with humans on summarization, beating prior metrics by  a large margin. Early warning: it may favor LLM-written text.

**出现 1 · 35:04–35:34**（置信距离 2）

- **本页讲解**：[34:59] So that's sort of like a very simple way to express that [35:04] like, oh, you know, like, hey, in our table, [35:07] we show that compared to these sort of traditional [35:11] like compare the semantic form of the text [35:14] and you have these sort of like big compositions [35:16] of heuristics that do this [35:18] or they do some sort of clever statistical modeling [35:21] of the text as a distribution [35:23] and then compare those distributions, [35:26] let's kind of throw away all that complexity. [35:28] Turns out the models are pretty dang good. [35:30] And so what they show here is they …（另有 1 句）
- **页前语境**：[34:41] So this is, I think, very early on in a very distinct flavor, [34:46] echoes this kind of pass-it-case stuff that we'll [34:48] talk about before. [34:49] So to account for that variance, [34:51] they do multiple rollouts. [34:53] And that's where you get this distribution on the bottom here. [34:55] And then you simply take like the weight of the distribution [34:58] or like the average, you know.
- **页后语境**：[35:38] with a human's score along the same dimension, right? [35:41] So the model is going to sort of like the human annotation [35:48] pool, given sort of all of these sort of qualities [35:53] that you're looking for in your summary is rating all of them.

### P30 — GPTScore · Motivation: Can a generative LM score any aspe

页面图：`slides/p030.png`（本地）｜飞书图文版 P030

> 讲义文字（节选）：CS329Z: Engineering AI Agents GPTScore Motivation: Can a generative LM score any aspect of text, given only an NL  description of that aspect? Fu et al., “GPTScore: Evaluate as You Desire,” NAACL 2024 (arXiv Feb 2023)

**出现 1 · 36:32–37:00**（置信距离 1）

- **本页讲解**：[36:29] cool and so like GPT score does something quite similar as well but like [36:36] it sort of starts to generalize things right so beyond just sort of like here's [36:41] a reference and then here's sort of what the model generated compare the two [36:45] this is a little bit sort of like what happened with T5 from a modeling [36:50] perspective when we took all those tasks and kind of united them under the [36:54] same general sort of like given an input generating an output formulation [36:58] for GPT score, they expand this to a whole suite
- **页前语境**：[36:10] can see some sentiment of like okay we need to show that the language model is [36:16] capable of supplanting whatever the traditional metric was and a good way to [36:21] show this is that it aligns with human preference right and you're gonna [36:24] you're gonna see this echoed again and again throughout this entire section
- **页后语境**：（无）

### P31 — GPTScore · Method: Prompt LM with instruction describing 

页面图：`slides/p031.png`（本地）｜飞书图文版 P031

> 讲义文字（节选）：CS329Z: Engineering AI Agents GPTScore Method: Prompt LM with instruction describing the aspect (e.g., “write a summary  of…”), then score candidate text by how probable the LM ﬁnds it as a continuation.

**出现 1 · 37:00–37:26**（置信距离 2）

- **本页讲解**：[36:58] for GPT score, they expand this to a whole suite [37:03] of like different types of tasks [37:05] and also different types of dimensions. [37:07] So I think that this table is probably [37:09] like the main takeaway from it. [37:11] So summarization, dialogue, machine translation, [37:15] slash, you know, Google translate. [37:18] And I think a couple, okay, I guess not too many in this [37:23] but then you also have all these dimensions, right? [37:26] So if like from the previous paper
- **页前语境**：（无）
- **页后语境**：[37:28] we saw on that table, there were four dimensions, [37:30] you can get really, really sort of like thorough [37:33] and granular with like, how do you rate a body of text, [37:36] right? [37:37] I think the funny thing about this is if you look [37:40] at sort of papers in this era, you'll typically see [37:43] that like a lot of them tackle sort of grating of text

### P32 — GPTScore · Findings: Tested 19 LMs (80M–175B) on 4 tasks,

页面图：`slides/p032.png`（本地）｜飞书图文版 P032

> 讲义文字（节选）：CS329Z: Engineering AI Agents GPTScore Findings: Tested 19 LMs (80M–175B) on 4 tasks, 22 aspects, 37 datasets: describing  the task + aspect in the instruction makes scores more reliable.

**出现 1 · 38:54–39:24**（置信距离 4）

- **本页讲解**：[38:54] Yeah, again, they do this sort of big sweeping run, [38:57] 19 language models of varying sizes on four. [39:00] four different tasks, those 22 aspects that we talked about. [39:04] They run a bunch of data sets through this. [39:06] And then they show that using a language model as grading [39:11] is just kind of more correlated with human preference. [39:14] So it's kind of the same story as before. [39:16] The point of this paper is just to show that sort of it [39:18] gets expanded to more tasks. [39:22] And the conclusions hold across more models.
- **页前语境**：[38:33] So the funny thing is we do this, [38:35] and then at some point, [38:36] especially when chatbot arena and MT arena come around, [38:40] they kind of just decide like, [38:41] all right, the human is just gonna, [38:43] like the human just represents all of this. [38:44] So we're not gonna sort of like get like super granular [38:47] and specific with how we break down the quality of text [38:53] anymore.
- **页后语境**：（无）

### P33 — Can LLMs Replace Human Evaluation? · Motivation: Human evaluation is hard to reprod

页面图：`slides/p033.png`（本地）｜飞书图文版 P033

> 讲义文字（节选）：CS329Z: Engineering AI Agents Can LLMs Replace Human Evaluation? Motivation: Human evaluation is hard to reproduce and unstable. Can an LLM ﬁll  out the exact questionnaire human raters get? Chiang & Lee, “Can Large Language Models Be an Alternative to Human Evaluations?” ACL 2023

**出现 1 · 39:24–40:06**（置信距离 4）

- **本页讲解**：[39:22] And the conclusions hold across more models. [39:25] Cool. [39:25] OK. [39:26] And then this paper just kind of outright [39:30] asks the question that is sort of the fundamental research [39:34] question behind language models as a judge. [39:37] And this one sort of starts to inspect more [39:40] of the reliability. [39:42] So again, human evaluation is hard to reproduce [39:46] and unstable, as we talked about. [39:47] It's difficult to do those reruns. [39:50] So if we have a language model, …（另有 6 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P34 — Can LLMs Replace Human Evaluation? · Method: Give LLMs the identical instructions, 

页面图：`slides/p034.png`（本地）｜飞书图文版 P034

> 讲义文字（节选）：CS329Z: Engineering AI Agents Can LLMs Replace Human Evaluation? Method: Give LLMs the identical instructions, samples, and questions used with  expert raters (English teachers), on story generation and adversarial attacks.

**出现 1 · 40:06–40:30**（置信距离 0）

- **本页讲解**：[40:06] when presented with the same set of judgments, right? [40:08] And so, you know, the setup is quite straightforward. [40:13] So you give the language model identical instructions, [40:15] samples, questions used with expert raters [40:18] on these sort of like two general tasks here. [40:21] So as you might notice here with the tasks, [40:25] they're kind of much more open-ended [40:27] than the ones that we were looking at before. [40:30] And so like open-ended story generation,
- **页前语境**：（无）
- **页后语境**：[40:33] and then yeah, we present the language models [40:35] and the human evaluators with a short description [40:38] and the story to be evaluated. [40:40] And then there's this kind of like four grading criteria. [40:43] So unlike before where the solutions are a bit more exact, [40:47] we're kind of asking this question of like, [40:49] can it deal with open-ended tasks better?

### P35 — Can LLMs Replace Human Evaluation? · Findings: LLMs rank texts the way experts do, 

页面图：`slides/p035.png`（本地）｜飞书图文版 P035

> 讲义文字（节选）：CS329Z: Engineering AI Agents Can LLMs Replace Human Evaluation? Findings: LLMs rank texts the way experts do, and are stable across instruction  wording and sampling. But they are more lenient than experts on unnatural text.

**出现 1 · 40:56–41:10**（置信距离 1）

- **本页讲解**：[40:56] but it's the same as before, which is like, [40:59] yeah, the language models are super aligned [41:01] with the experts, which is great, [41:02] and they're actually sort of quite stable [41:04] in the sense that they give you the same answers, [41:06] but they are more lenient than experts on unnatural text. [41:10] So this line prefaces,
- **页前语境**：[40:35] and the human evaluators with a short description [40:38] and the story to be evaluated. [40:40] And then there's this kind of like four grading criteria. [40:43] So unlike before where the solutions are a bit more exact, [40:47] we're kind of asking this question of like, [40:49] can it deal with open-ended tasks better? [40:52] And so, okay, I guess the conclusion [40:54] kind of gets repeated here,
- **页后语境**：[41:12] I don't think we'll get to this explicitly [41:15] as a paper in the lecture today, [41:17] but if you're interested, [41:18] this starts to lean into the separate research question of, [41:22] if I have Opus 5.5, GPT 6.1, Sol, I don't know, [41:29] Gemini 4, and Muse Wonder, and they all generate

### P36 — [Phase 2] Human Preferences

页面图：`slides/p036.png`（本地）｜飞书图文版 P036

> 讲义文字（节选）：CS329Z: Engineering AI Agents [Phase 2] Human Preferences

**出现 1 · 42:08–42:14**（置信距离 4）

- **本页讲解**：[42:08] Cool, okay, now we're gonna move on to human preference. [42:12] So before we were kind of talking about, [42:14] all right, are language models better
- **页前语境**：[41:47] but I think that is sort of a very interesting set [41:50] of like a more specific category [41:53] of like LMS judge robustness that we're checking. [41:56] And so what they do show is that, yeah, [41:58] the models like at least. [42:00] at least a year or two ago, [42:02] tend to have preferences for their own generations, yeah.
- **页后语境**：[42:16] than traditional NLP metrics? [42:17] And we came back and said yes for a lot of these. [42:20] So as we saw, the verification continues to rely on, [42:26] oh, you know, or validating the verification [42:30] relies on showing that it's very aligned [42:32] with human preference. [42:33] So then the natural question is then,

### P37 — [Phase 2] Human Preferences · Phase 1 asked whether LMs can replace text met

页面图：`slides/p037.png`（本地）｜飞书图文版 P037

> 讲义文字（节选）：CS329Z: Engineering AI Agents [Phase 2] Human Preferences Phase 1 asked whether LMs can replace text metrics. Phase 2 asks: can an LM  judge which output people would prefer? 1. Can we learn a judge from human preferences? 2. Can a prompted LM stand in for human raters? 3. How do we make these judge

**出现 1 · 42:34–43:18**（置信距离 1）

- **本页讲解**：[42:33] So then the natural question is then, [42:35] can language models just like resemble [42:36] human preference altogether, right? [42:38] And so there's kind of three questions [42:40] that we'll answer across the next three papers. [42:42] Can we learn a judge from human preferences, right? [42:45] So if we have a language model, [42:47] how do you post train it or just kind of do [42:50] some data intervention on top of it [42:53] to make it mimic the things that you and I prefer? [42:56] Maybe it's an individual human, [42:57] usually it's kind of across a large population of humans, right? …（另有 8 句）
- **页前语境**：[42:14] all right, are language models better [42:16] than traditional NLP metrics? [42:17] And we came back and said yes for a lot of these. [42:20] So as we saw, the verification continues to rely on, [42:26] oh, you know, or validating the verification [42:30] relies on showing that it's very aligned [42:32] with human preference.
- **页后语境**：（无）

### P38 — A Brief Primer

页面图：`slides/p038.png`（本地）｜飞书图文版 P038

> 讲义文字（节选）：CS329Z: Engineering AI Agents A Brief Primer There has been a long history of developing neural methods that mimic humans. Christiano, Paul F., et al. "Deep reinforcement learning from human preferences." NeurIPS 2017.

**出现 1 · 43:18–43:28**（置信距离 4）

- **本页讲解**：[43:17] like sort of how reliable is it? [43:19] So I would say this area of research is quite interesting [43:24] because it does constitute a good amount [43:27] of what, oh, yes, a question.
- **页前语境**：（无）
- **页后语境**：[43:31] Yes. [43:33] Does this refer to unnatural text? [43:35] Oh, unnatural text, yeah. [43:37] The question is, what the heck does unnatural things refer to? [43:42] You can think of this as actually a very strange form [43:45] of reward hacking, right? [43:46] So OK, maybe not strange. [43:48] Maybe a simple thing is like, we'll

**出现 2 · 45:00–45:22**（置信距离 2）

- **本页讲解**：[44:57] summary that repeats the same sentence 10 times. Great question. [45:00] Cool, so yeah, continuing here, I think something that's quite, that I like about this research [45:08] that maybe it will be cool to you as well, is that a good amount of this actually constituted [45:12] what like opening I was doing like early on where they were just kind of like a nonprofit [45:18] publishing NURBS papers. [45:20] And so, you know, we'll dive into some of these, right?
- **页前语境**：[44:38] because especially in this regime of human preference [44:42] and stuff like that, it is definitely gray [44:44] in that we are projecting our own preferences onto it. [44:48] And so unnatural in a very fine grained sense [44:50] could mean very different things to you and me. [44:52] But I think in their case, they're [44:54] just referring to everybody agrees [44:55] that it's really weird if you have
- **页后语境**：（无）

### P39 — Learning to summarize from human feedback · Motivation: ROUGE and reference summaries are 

页面图：`slides/p039.png`（本地）｜飞书图文版 P039

> 讲义文字（节选）：CS329Z: Engineering AI Agents Learning to summarize from human feedback Motivation: ROUGE and reference summaries are rough proxies for quality. Can we  train a model to predict what humans prefer, and optimize for that instead? Stiennon et al., “Learning to summarize from human feedback,” NeurIPS 2

**出现 1 · 45:22–45:34**（置信距离 4）

- **本页讲解**：[45:20] And so, you know, we'll dive into some of these, right? [45:24] So one of the first ones that is quite popular, and I think we highlight this lineage of [45:30] of works specifically, is because this actually very much
- **页前语境**：（无）
- **页后语境**：[45:35] prefaced everything that led to RLHF, which I think hopefully [45:39] people have talked about, if not in this course [45:41] then in separate language model courses, where RLHF generally [45:47] refers to this paradigm of reinforcement learning [45:51] from human feedback, where we took the base model, [45:54] we applied SFT instruction tuning to it

**出现 2 · 46:20–46:38**（置信距离 3）

- **本页讲解**：[46:19] right, so in this section, again, [46:22] they start with like a similar practice of like, [46:24] okay, Rouge and reference summaries, [46:26] like this is still sort of traditional NLP metrics. [46:30] They only proxy quality, [46:31] but they don't directly address it, right? [46:33] So can we train a model to predict [46:35] exactly what humans prefer? [46:37] And so in this case, it's the modeling objective
- **页前语境**：[46:00] of applying some kind of post-training slash RL [46:04] slash preference-based rewards to language models [46:08] as a training technique, right? [46:10] So I won't go into full detail about how it works, [46:13] but it's kind of very similar to kind of the GRPO stuff [46:16] that we talked about when we went over data and evals,
- **页后语境**：[46:40] is less sort of GE Val in the way that like, [46:44] oh, you just kind of see if the model [46:46] produces course that are similar. [46:47] And it's like more of like we're showing [46:49] that it's able to predict what a human predicts. [46:52] So it's kind of subtle, but the different, [46:55] But again, I guess I don't know how to state it better.

### P40 — Learning to summarize from human feedback · Method: Collect

页面图：`slides/p040.png`（本地）｜飞书图文版 P040

> 讲义文字（节选）：CS329Z: Engineering AI Agents Learning to summarize from human feedback Method: Collect  human comparisons  between summaries,  train a reward model  to predict the  preferred one, then  use it as the reward  to ﬁne-tune a  summarizer with RL.

**出现 1 · 47:34–48:16**（置信距离 7）

- **本页讲解**：[47:34] So what they do is they basically just do LM Arena at scale [47:38] and if people are kind of tapped into it, [47:40] this is very much the kind of data [47:42] that like LM Arena has sold to companies. [47:44] It's all this kind of human preference data, right? [47:46] Like I have model generation A, model generation B, [47:50] human establishes the preference, [47:52] And then what I do is I train a reward model [47:55] that takes those two, two model gen. [48:00] and predicts which one the human prefers, right? [48:03] So it's like a very simple preference-wise reward model. [48:08] Given A or B, I asked the model to predict. …（另有 2 句）
- **页前语境**：[47:14] if models can gauge what we prefer. [47:16] The more interesting thing about this paper [47:19] is sort of like the training paradigm that they come up with. [47:21] So at least it's first an evaluation paradigm, [47:23] but then it lends itself very, very well [47:26] into then sort of training a language model, [47:28] like turning the benchmark into data [47:30] as we've seen repeated a lot in this course so far, right?
- **页后语境**：[48:16] So data collection to generate tuples of [48:21] sort of output one, output two, [48:24] which one was preferred between the two. [48:26] Once you have that huge list of tuples of training records, [48:31] then you can train a reward model on top of it. [48:33] And the reward model simply just says, OK,

**出现 2 · 48:14–48:42**（文本对齐）

- **本页讲解**：[48:14] but you train a model on that kind of data, right? [48:16] So data collection to generate tuples of [48:21] sort of output one, output two, [48:24] which one was preferred between the two. [48:26] Once you have that huge list of tuples of training records, [48:31] then you can train a reward model on top of it. [48:33] And the reward model simply just says, OK, [48:36] I'm trained to mimic human preferences [48:39] by being trained on this objective of given these two samples. [48:42] I'm going to predict the one that the human likes more.
- **页前语境**：[47:52] And then what I do is I train a reward model [47:55] that takes those two, two model gen. [48:00] and predicts which one the human prefers, right? [48:03] So it's like a very simple preference-wise reward model. [48:08] Given A or B, I asked the model to predict. [48:11] So this is basically just chat bot arena and MT bench,
- **页后语境**：[48:44] Once you have that reward model, [48:46] you can then apply it as sort of what generates [48:50] rewards for a model, for a language model. [48:56] So, to kind of explain this more explicitly, [48:58] now, you know, we can incorporate tasks like summarization,

### P41 — Learning to summarize from human feedback · Findings: Summaries beat human references + la

页面图：`slides/p041.png`（本地）｜飞书图文版 P041

> 讲义文字（节选）：CS329Z: Engineering AI Agents Learning to summarize from human feedback Findings: Summaries beat human references + larger supervised models; reward  model predicts human preferences better than ROUGE and transfers to news.

**出现 1 · 50:28–50:58**（置信距离 3）

- **本页讲解**：[50:26] Cool, okay, all right, and then with this paper [50:30] they kind of like do an early prototype of this [50:32] and then they just show like kind of echoing [50:35] the prior papers that we saw, [50:36] that like hey, this training paradigm works very well. [50:40] In the prior papers we were showing that the metrics, [50:44] we validated the metrics with respect to sort of, [50:48] we validated the verification. [50:49] Here we're validating that sort of this training paradigm [50:53] that incorporates this verification at scale [50:56] works very well. [50:57] So, TLDR, I train a model on human pressure.
- **页前语境**：[50:08] So we're training our reward model [50:09] as a stand-in for the human. [50:10] So the point here is to show that like [50:13] beyond the benchmarking, which we've talked a lot, [50:15] this is a way that sort of preference data [50:18] was operationalized in a way to sort of like [50:20] train models to follow, mimic, [50:23] and then follow human preferences more.
- **页后语境**：[51:00] and use that to provide reward signal when I do post training on a separate [51:05] language model and I show that sort of the language model gets better at [51:08] generating text that you and I really like. Cool? Okay, all right. And then you'll [51:15] see a couple more follow-up papers that do this. So in the previous one we took

### P42 — InstructGPT · Motivation: Generalizes the “Learning to Summa

页面图：`slides/p042.png`（本地）｜飞书图文版 P042

> 讲义文字（节选）：CS329Z: Engineering AI Agents InstructGPT Motivation: Generalizes the “Learning to Summarize…” strategy to beyond  summarization.  Ouyang, Long, et al. "Training language models to follow instructions with human feedback." NeurIPS 2022

**出现 1 · 51:22–51:46**（置信距离 1）

- **本页讲解**：[51:20] a look at just summarization and struct GPT is a very very sort of a [51:26] Milestone like a big paper where they kind of like did this but they of course applied like a bunch of other tasks to this [51:33] Right. So again another [51:35] Repetition of the paradigm of you kind of make it work for one NLP task and then you can kind of apply the same [51:41] Procedure to like a whole suite of things right so before a summarization on the right as you can see
- **页前语境**：[51:00] and use that to provide reward signal when I do post training on a separate [51:05] language model and I show that sort of the language model gets better at [51:08] generating text that you and I really like. Cool? Okay, all right. And then you'll [51:15] see a couple more follow-up papers that do this. So in the previous one we took
- **页后语境**：[51:46] We can throw a lot of different kinds of open-ended text generation problems and it won't work [51:52] cool and then that's where you get kind of like the RLHF stuff so it's funny [51:57] in that like these two are like kind of two separate diagrams from these two

### P43 — InstructGPT · Method: The 3 steps

页面图：`slides/p043.png`（本地）｜飞书图文版 P043

> 讲义文字（节选）：CS329Z: Engineering AI Agents InstructGPT Method: The 3 steps  introduced in “Learning  to Summarize” works in  general!

**出现 1 · 52:00–52:32**（置信距离 6）

- **本页讲解**：[51:57] in that like these two are like kind of two separate diagrams from these two [52:01] papers but you know it really is sort of like spiritually it's kind of like [52:05] communicating the same stuff at the end of the day right collect annotations [52:08] that I think the main thing that's like kind of interesting here is as we kind [52:14] of talked about before with alum as a judge you can instantiate the grading [52:19] in like a lot of different ways. [52:20] Is it sort of like a rubric? [52:22] Is it preference? [52:22] Is it yada, yada, yada? [52:24] Depending on the task, you can collect [52:26] a lot of different kinds of sort of human preferences [52:29] with respect to text generation. …（另有 1 句）
- **页前语境**：[51:41] Procedure to like a whole suite of things right so before a summarization on the right as you can see [51:46] We can throw a lot of different kinds of open-ended text generation problems and it won't work [51:52] cool and then that's where you get kind of like the RLHF stuff so it's funny
- **页后语境**：[52:33] the way you train the reward model [52:35] to be more accommodating of all of those different kinds [52:38] of formulations of that data. [52:41] So that's all that's happening here. [52:42] It's pretty much the exact same recipe as before, though. [52:45] And then, again, they show improvement on open-ended things. [52:50] So, cool, okay, and I'll speed up a little bit,

### P44 — InstructGPT · Findings: Labelers preferred outputs from the 

页面图：`slides/p044.png`（本地）｜飞书图文版 P044

> 讲义文字（节选）：CS329Z: Engineering AI Agents InstructGPT Findings: Labelers preferred outputs from the 1.3B InstructGPT over the 175B  GPT-3, a model 100× larger. Also more truthful, less toxic, with minimal regressions.

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents InstructGPT Findings: Labelers preferred outputs from the 1.3B InstructGPT over the 175B  GPT-3, a model 100× larger. Also more truthful, less toxic, 

### P45 — MT-Bench + Chatbot Arena · Motivation: Can an LM stand in for human prefe

页面图：`slides/p045.png`（本地）｜飞书图文版 P045

> 讲义文字（节选）：CS329Z: Engineering AI Agents MT-Bench + Chatbot Arena Motivation: Can an LM stand in for human preference when grading chatbots? Zheng et al., “Judging LLM-as-a-Judge with MT-Bench and Chatbot Arena,” NeurIPS 2023

**出现 1 · 52:50–53:04**（置信距离 1）

- **本页讲解**：[52:50] So, cool, okay, and I'll speed up a little bit, [52:54] I'm a little behind. [52:55] So, chatbot arena, I think we can probably just go through [52:58] this really quickly, [52:59] because this might be the second or third time [53:01] that we've seen this, right? [53:02] And so, similar to before,
- **页前语境**：[52:31] And then you just sort of like update [52:33] the way you train the reward model [52:35] to be more accommodating of all of those different kinds [52:38] of formulations of that data. [52:41] So that's all that's happening here. [52:42] It's pretty much the exact same recipe as before, though. [52:45] And then, again, they show improvement on open-ended things.
- **页后语境**：（无）

### P46 — MT-Bench + Chatbot Arena · Method:

页面图：`slides/p046.png`（本地）｜飞书图文版 P046

> 讲义文字（节选）：CS329Z: Engineering AI Agents MT-Bench + Chatbot Arena Method: ● Collect human preferences (80  multi-turn MT-Bench questions +  Chatbot Arena votes) ● Then test 3 judge formats:

**出现 1 · 53:04–53:36**（置信距离 3）

- **本页讲解**：[53:02] And so, similar to before, [53:04] I think the main contribution of this paper, [53:07] if you read deeply into this, [53:08] is to show, to explore different kinds [53:12] of elements, judge variation, [53:14] So they kind of make what we talked about earlier explicit, [53:16] like pairwise voting, single answer grading. [53:21] And if you give the reference to a language model, [53:24] does it grade it a bit better? [53:25] They kind of create a lot of examples [53:29] of what these kind of different setups look like. [53:32] I think the main contribution behind Chatbot Arena …（另有 1 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P47 — MT-Bench + Chatbot Arena · Findings: GPT-4 agrees with humans over 80% of

页面图：`slides/p047.png`（本地）｜飞书图文版 P047

> 讲义文字（节选）：CS329Z: Engineering AI Agents MT-Bench + Chatbot Arena Findings: GPT-4 agrees with humans over 80% of the time, the same rate humans  agree with each other. But it shows position, verbosity, self-enhancement biases.

**出现 1 · 53:36–54:02**（置信距离 2）

- **本页讲解**：[53:35] is that they do a lot of confidence bounds [53:38] with respect to sort of the reliability of the language [53:43] model, like how well it represents actual human judgment and then sort of its reliability. [53:49] So if you want to investigate that paper more, that has plenty of math there that demonstrates [53:55] sort of how to show that sort of language models as judge works very well. [54:00] So the one thing that's kind of worth pointing out here
- **页前语境**：（无）
- **页后语境**：[54:04] that we'll then dive into into a later slide [54:07] is that they show there are biases, right? [54:10] So one of the simple things that showed up [54:13] is you have two answers based on whether it's answer A [54:17] or answer B, this, the A or B itself leads [54:21] to sort of like inconsistencies in the judgment, right?

**出现 2 · 54:54–55:10**（置信距离 2）

- **本页讲解**：[54:54] and they identify different biases. [54:55] So it's just biases towards the ordering of the answers, [55:00] or biases towards the length of the answers, [55:03] or these different spurious signals [55:06] that you don't actually care about. [55:07] And so this is kind of like, it's
- **页前语境**：（无）
- **页后语境**：[55:10] not really unnatural text, but this [55:12] is just unnatural or unwarranted biases popping up at scale. [55:17] And so that's something that they identify. [55:21] I think with a lot of these things, [55:22] like the intervention to suppress [55:25] these kinds of bad preferences is actually quite simple. [55:29] You can then create a whole data set of Q&A questions

### P48 — MT-Bench + Chatbot Arena · Findings: GPT-4 agrees with humans over 80% of

页面图：`slides/p048.png`（本地）｜飞书图文版 P048

> 讲义文字（节选）：CS329Z: Engineering AI Agents MT-Bench + Chatbot Arena Findings: GPT-4 agrees with humans over 80% of the time, the same rate humans  agree with each other. But it shows position, verbosity, self-enhancement biases.

**出现 1 · 54:48–54:54**（置信距离 5）

- **本页讲解**：[54:47] So these kinds of biases, you then [54:50] kind of see a lineage of papers that sort of emerge, [54:54] and they identify different biases.
- **页前语境**：[54:25] So position bias of different language model judges [54:28] that they've applied. [54:30] Consistency is the percentage of cases [54:32] where when you swap the results, like A becomes B, [54:35] B becomes A, the model still answers [54:37] with sort of like it's consistent in this preference. [54:40] And as you can see, yeah, it's biased [54:43] towards the first one, a huge percentage of the time.
- **页后语境**：（无）

**出现 2 · 55:50–56:16**（置信距离 4）

- **本页讲解**：[55:49] And then again, I think the fun thing here [55:52] is that because they created a whole platform [55:56] to collect human questions, and it's not constrained [56:02] to the traditional NLP tasks that we've seen before, [56:04] is that they show, oh, well, with chatbot arena, [56:08] if you create a good platform, and you gamify it a little bit, [56:10] and you make it presentable to the world, [56:13] people ask all sorts of different questions.
- **页前语境**：[55:29] You can then create a whole data set of Q&A questions [55:35] like this and take the same question [55:37] and mix up the order of what you're supposed to prefer. [55:41] And you just kind of use data to whack-a-mole this kind [55:46] of behavior out. [55:47] Makes sense, right? [55:48] Cool.
- **页后语境**：[56:16] And so for all sorts of different questions [56:20] across very sort of broad sweeping categories, [56:24] we can just show that like, [56:25] oh, the judge sort of agrees with the human a lot. [56:28] So one of the sort of, [56:29] this table is answering the question of like, [56:32] okay, how much does LM as a judge vary [56:35] with respect to alignment with humans and consistency

### P49 — Prometheus · Motivation: Can you train an OSS model to judg

页面图：`slides/p049.png`（本地）｜飞书图文版 P049

> 讲义文字（节选）：CS329Z: Engineering AI Agents Prometheus Motivation: Can you train an OSS model to judge with rubrics? (instead of GPT-4) Kim et al., “Prometheus: Inducing Fine-grained Evaluation Capability in Language Models,” ICLR 2024

**出现 1 · 56:56–57:40**（置信距离 6）

- **本页讲解**：[56:55] Okay, and then last but not least, [56:57] before we kind of move on to the language model. [57:00] agent section, sort of the question here which we've already kind of seen is like [57:05] can you train an open source model to judge with rubrics, right? So this is [57:11] from a group at like a CMU or like a PhD student who's now at CMU and what [57:20] they did was like with a lot of these prior works that OpenAI had done this [57:23] was like for their GPT-3 models and wasn't quite wasn't quite open source. [57:27] this paper put put out sort of a nice recipe that just sort of makes very [57:33] explicit and provides concrete assets for kind of that reward model training [57:38] loop that we saw from before right so as you can see here you know we have
- **页前语境**：[56:35] with respect to alignment with humans and consistency [56:38] when it's judging coding-related questions [56:41] or math-related questions or extraction-related questions. [56:45] Today, it probably seems quite obvious that like, [56:48] it would generalize well, [56:49] but people weren't as bought into the idea [56:52] of transfer back then, yeah.
- **页后语境**：[57:44] fine-grained evaluation with user-defined score rubrics so they just [57:48] kind of take this stuff that was already in the literature of RLHF and they [57:52] sort of operationalize it and so yeah they take a bunch of open source

### P50 — Prometheus · Method: Fine-tune Llama-2-Chat-13B on the Feed

页面图：`slides/p050.png`（本地）｜飞书图文版 P050

> 讲义文字（节选）：CS329Z: Engineering AI Agents Prometheus Method: Fine-tune Llama-2-Chat-13B on the Feedback Collection (1K rubrics, 20K  instructions, 100K GPT-4 feedback); input includes a rubric and a reference answer.

**出现 1 · 57:56–58:08**（置信距离 3）

- **本页讲解**：[57:52] sort of operationalize it and so yeah they take a bunch of open source [57:57] models, a lot of different rubrics, a lot of different instructions. This recipe [58:01] just sort of like imbues a model with the behaviors that we've been talking [58:06] about this whole time. So cool. And then the main reporting that's yeah you'll
- **页前语境**：[57:38] loop that we saw from before right so as you can see here you know we have [57:44] fine-grained evaluation with user-defined score rubrics so they just [57:48] kind of take this stuff that was already in the literature of RLHF and they
- **页后语境**：（无）

### P51 — Prometheus · Findings: 0.897 Pearson with humans on

页面图：`slides/p051.png`（本地）｜飞书图文版 P051

> 讲义文字（节选）：CS329Z: Engineering AI Agents Prometheus Findings: 0.897 Pearson with humans on  45 custom rubrics, on par with GPT-4  (0.882) and far above GPT-3.5 (0.392).

**出现 1 · 58:08–58:40**（置信距离 6）

- **本页讲解**：[58:06] about this whole time. So cool. And then the main reporting that's yeah you'll [58:12] kind of see this heat map in like other papers as well which is just to show [58:17] that like okay each punnet sorry each square represents how correlated this [58:22] judge is with humans and sort of the rubrics on sort of like some particular [58:28] data set here so usually when you want to show that with this paper it's less [58:34] a benchmark paper more like a modeling paper with a modeling paper you [58:38] typically want to show that like hey you know like my model is like
- **页前语境**：（无）
- **页后语境**：[58:42] comparable to the state of art and the training paradigm that I've put forth [58:46] is generalizable and it works well for all sorts of different kinds of [58:50] instruction following benchmarks and it's like not over fit to one particular [58:54] thing. Cool okay yeah I guess like a brief excerpt before we end this section

### P52 — Brieﬂy, what do rubrics look like? [Pointwise vs. Pairwise]

页面图：`slides/p052.png`（本地）｜飞书图文版 P052

> 讲义文字（节选）：CS329Z: Engineering AI Agents Brieﬂy, what do rubrics look like? [Pointwise vs. Pairwise] Two ways to ask a judge: “how good is this?” or “which is better?” Prompt: Explain why the sky is blue to a 10-year-old. Response A: “Sunlight hits air molecules,  and shorter wavelengths undergo stronger  Rayl

**出现 1 · 59:02–59:28**（置信距离 5）

- **本页讲解**：[58:54] thing. Cool okay yeah I guess like a brief excerpt before we end this section [59:04] is sort of like what the rubrics look like we've kind of talked about this [59:07] hinted at this a little earlier but kind of with like Prometheus and RLHF [59:13] right like there's kind of different ways that you can do grading right so [59:16] on the right the pairwise stuff that we're super familiar with on the left [59:20] you can make the model generate sort of like separate scores for each of them [59:24] and then compare those scores I think it's there's no at least I haven't seen
- **页前语境**：[58:42] comparable to the state of art and the training paradigm that I've put forth [58:46] is generalizable and it works well for all sorts of different kinds of [58:50] instruction following benchmarks and it's like not over fit to one particular
- **页后语境**：[59:30] any paper that sort of clearly shows that like one is better than the other [59:34] I think people come up with a lot of these sort of different grading [59:37] paradigms simply to sort of demonstrate that like hey for different types of [59:42] rubrics where you want the model to generate a score versus a preference or [59:46] or whatever, sort of the downstream training objective

### P53 — [Phase 2] Human Preferences · Can an LM judge which output people would pref

页面图：`slides/p053.png`（本地）｜飞书图文版 P053

> 讲义文字（节选）：CS329Z: Engineering AI Agents [Phase 2] Human Preferences Can an LM judge which output people would prefer? 1. Can we learn a judge from human preferences? Learning from summarizing, InstructGPT 2. Can a prompted LM stand in for human raters? MT-bench & ChatbotArena 3. How do we make these judges be

**出现 1 · 60:00–60:10**（置信距离 1）

- **本页讲解**：[60:00] So. [60:00] Yeah, for sort of the original questions that we pose, [60:04] like each of these papers goes about answering it. [60:07] Okay, I have like 20 minutes left, [60:09] so I'm gonna sort of like be a little quicker
- **页前语境**：[59:37] paradigms simply to sort of demonstrate that like hey for different types of [59:42] rubrics where you want the model to generate a score versus a preference or [59:46] or whatever, sort of the downstream training objective [59:51] is amenable to ingesting preferences [59:54] presented in a variety of ways. [59:58] Okay, all right.
- **页后语境**：[60:11] with the last couple sections, [60:13] but are there any questions before I move forward? [60:17] Cool, okay, all right, so last but not least, [60:19] I think this is the most, out of the three,

### P54 — [Phase 3] Human Actions

页面图：`slides/p054.png`（本地）｜飞书图文版 P054

> 讲义文字（节选）：CS329Z: Engineering AI Agents [Phase 3] Human Actions

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents [Phase 3] Human Actions

### P55 — [Phase 3] Human Actions · Phase 2 is very single-turn / dialogue centric

页面图：`slides/p055.png`（本地）｜飞书图文版 P055

> 讲义文字（节选）：CS329Z: Engineering AI Agents [Phase 3] Human Actions Phase 2 is very single-turn / dialogue centric. Phase 3 asks: can an LM judge an  agent’s actions and their eﬀects, not just its words? ● Can an LM tell whether an agent’s trajectory succeeded? ● Can the judge act like an agent, inspecting the en

**出现 1 · 60:20–60:54**（置信距离 1）

- **本页讲解**：[60:19] I think this is the most, out of the three, [60:21] sort of the most sort of like evolving, [60:23] like cutting edge sort of like [60:27] what people are investigating today, right? [60:29] So it's just that like, hey, you know, [60:31] From before, what we had is the language model [60:33] produces some artifact, [60:35] typically just some sort of text output. [60:37] Can the model choose between them [60:39] or apply the right scoring to them correctly? [60:42] This makes an observation that, [60:44] okay, language models are becoming very capable. …（另有 3 句）
- **页前语境**：[60:09] so I'm gonna sort of like be a little quicker [60:11] with the last couple sections, [60:13] but are there any questions before I move forward? [60:17] Cool, okay, all right, so last but not least,
- **页后语境**：[60:57] you know, you have a language model generate like a Minecraft reproduction or something [61:02] like that. [61:03] And you want to grade like how well it's reproduced Minecraft, right? [61:06] Well, if you want to take Minecraft as its code form as sort of like something that's [61:12] runnable in the browser or whatever, it's very difficult to kind of just like dump the

### P56 — WebVoyager · Motivation: Live websites don’t have an answer

页面图：`slides/p056.png`（本地）｜飞书图文版 P056

> 讲义文字（节选）：CS329Z: Engineering AI Agents WebVoyager Motivation: Live websites don’t have an answer key or database to check. Can a  VLM look at what an agent did and judge whether it succeeded? He et al., “WebVoyager: Building an End-to-End Web Agent with Large Multimodal Models,” ACL 2024

**出现 1 · 63:12–63:38**（置信距离 1）

- **本页讲解**：[63:09] problem-solving sequence. So Web Voyager is one of the first papers that takes [63:17] a look at this for web benchmarks and for sort of like these web-style tasks [63:22] that we've talked a lot about at this point. And so what you can imagine is [63:26] is that if you, let's say that you wanted to grade a model [63:31] on its ability to like recreate Airbnb.com [63:36] or something like that, right? [63:37] So one way you could go about it would be like,
- **页前语境**：[62:49] then just sort of like carry outgrading as an agent itself. [62:52] And again, sort of the reliability question. [62:55] So another sort of small difference here [62:59] that's worth noting is that. [63:00] beyond the grading of sort of the end state of the environment that we're now [63:06] thinking about grading against the trajectory as well or like sort of the
- **页后语境**：[63:40] okay, well, I have the Airbnb source code, [63:43] the model generates the source code, [63:45] I can write a bunch of unit tests, [63:47] generate it against sort of the reference [63:49] Airbnb source code, [63:50] and then I can sort of run the model solution [63:52] against that set of tests created [63:56] based on the reference, right? [63:58] And that would work.

### P57 — WebVoyager · Method: Save screenshots of agent's navigation

页面图：`slides/p057.png`（本地）｜飞书图文版 P057

> 讲义文字（节选）：CS329Z: Engineering AI Agents WebVoyager Method: Save screenshots of agent's navigation, then have GPT-4V judge the  trajectory and ﬁnal answer; humans grade the same tasks to check the judge.

**出现 1 · 65:06–65:30**（置信距离 4）

- **本页讲解**：[65:05] source code, right? So methodologically what they do is similar to kind of like [65:10] the web arena papers before where we kind of talked about how you take these [65:14] different surfaces that are not necessarily super amenable to what a [65:19] the language model is able to do natively, [65:21] and you kind of like take the surface, [65:23] create bounding boxes and clickable things. [65:25] Like if people have played with like Selenium [65:27] or like web scraping stuff like this, [65:29] beautiful soup or whatever, you create,
- **页前语境**：[64:45] That trajectory, in and of itself, [64:46] should be replayable on a model solution [64:50] attempts to recreate airbnb.com, right? And so you are sort of using language [64:56] models as agents to generate sort of a trajectory that serves as verification [65:00] and sort of that replaces the need to sort of like actually have the original
- **页后语境**：[65:32] take the website, you ingest it, [65:34] sort of expose the things that are clickable [65:37] along with sort of the screenshot itself, [65:39] and you make it possible for the agent [65:41] to kind of navigate around, right? [65:43] So save screenshots of the agent's navigation [65:45] where it clicked and it went from this website [65:47] to this one to this one, [65:48] and then have a judge model take a look

### P58 — WebVoyager · Findings: WebVoyager reaches 59.1% success on 

页面图：`slides/p058.png`（本地）｜飞书图文版 P058

> 讲义文字（节选）：CS329Z: Engineering AI Agents WebVoyager Findings: WebVoyager reaches 59.1% success on live websites (vs. 40.1% text-only),  and the GPT-4V judge’s scores track human labels closely overall (57.1%), though  individual sites can diﬀer by 10+ points.

**出现 1 · 66:02–66:12**（置信距离 3）

- **本页讲解**：[66:00] And then they of course show that it works quite well. [66:05] So I think something that's kind of worth poking [66:09] into this paper, if this kind of stuff interests you,
- **页前语境**：[65:41] to kind of navigate around, right? [65:43] So save screenshots of the agent's navigation [65:45] where it clicked and it went from this website [65:47] to this one to this one, [65:48] and then have a judge model take a look [65:50] at the trajectory and the final answer. [65:53] And so this is basically trying to create [65:55] like a language model judge for web-based tasks.
- **页后语境**：[66:12] is that they do some oblations of like, [66:14] okay, when we only give the text to the model. [66:18] Or in this case, like they give all the tools, [66:21] they give all the screenshots, [66:22] they give the whole trajectory, [66:23] like everything it needs for grading. [66:25] And then for sort of a lot of these things, [66:27] they like swap out the model or they only present [66:30] like a subset of this information [66:32] that doesn't include sort of any visual components,

### P59 — WebVoyager · Findings: The GPT-4V judge agrees with humans 

页面图：`slides/p059.png`（本地）｜飞书图文版 P059

> 讲义文字（节选）：CS329Z: Engineering AI Agents WebVoyager Findings: The GPT-4V judge agrees with humans 85.3% of the time (κ = 0.70),  making live-website evaluation scalable.

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents WebVoyager Findings: The GPT-4V judge agrees with humans 85.3% of the time (κ = 0.70),  making live-website evaluation scalable.

### P60 — Autonomous Evaluation of Digital Agents · Motivation: Web and device agents only get gra

页面图：`slides/p060.png`（本地）｜飞书图文版 P060

> 讲义文字（节选）：CS329Z: Engineering AI Agents Autonomous Evaluation of Digital Agents Motivation: Web and device agents only get graded by hand-written benchmark  checks. Can a model judge a trajectory, and use that to improve the agent? Pan et al., “Autonomous Evaluation and Refinement of Digital Agents,” COLM 202

**出现 1 · 66:58–67:24**（置信距离 3）

- **本页讲解**：[66:57] And then there's high agreement there. [66:59] And then, so similar to how like web and Kua [67:03] have interacted in the benchmarking regime, [67:06] you then sort of have this expansion of like, [67:08] all right, like let's step back from web stuff [67:11] and let's take a look at computer use, right? [67:13] So the motivation here is for things like, you know, [67:17] OS world, like these kind of like web and device agents [67:20] only get graded by handwritten benchmark checks, right? [67:23] Like if you look at OS world,
- **页前语境**：[66:36] And so generally I think what this speaks to [66:40] is that when you apply a language model [66:43] as agent for grading, it could be, you know, [66:46] it's worth thinking about, like, [66:48] from the rollout of this task, [66:50] which artifacts do you actually wanna give the model [66:52] to ask it to come up with a score for? [66:55] Cool, okay.
- **页后语境**：[67:25] all of that verification was human generated. [67:29] In this case, this is kind of more inspecting [67:32] or more asking the question, can a model judge a trajectory [67:35] and use that to improve the agent? [67:37] So it's kind of like, OK, assume the setting where [67:40] you don't have human-written verification anymore. [67:44] Can we just sort of look at the trajectory itself directly

### P61 — Autonomous Evaluation of Digital Agents · Method: Vision-language evaluators read the in

页面图：`slides/p061.png`（本地）｜飞书图文版 P061

> 讲义文字（节选）：CS329Z: Engineering AI Agents Autonomous Evaluation of Digital Agents Method: Vision-language evaluators read the instruction plus screenshots of the  agent’s trajectory and output success or failure.

**出现 1 · 69:08–69:36**（置信距离 4）

- **本页讲解**：[69:05] sort of evaluate the trajectory directly, right? And so, yeah, there's some examples [69:10] here, right? Like here's the original problem statement, the model does click [69:14] and scroll and sort of this web trajectory that we've seen before and [69:17] then you have like a model kind of reason over like, okay, well, it looks [69:21] like the user's intent was to post LGTM and the task is successful despite [69:26] at the early stop. [69:27] This is like the verdict. [69:30] And then the evaluator correctly judges the task execution [69:33] as successful despite the task ending with an exception.
- **页前语境**：[68:46] of giving the screenshot, annotate, [68:48] describe what's happening, and then the language model [68:51] reasons across those text annotations, [68:53] whether the agent succeeded, right? [68:56] The second approach is like, all right, [68:57] there's no need to do this kind of like OCR, and then re- [69:00] across the OCR, can we just take like a very strong vision model and have it
- **页后语境**：[69:37] So what this paper showed, and this is also [69:40] kind of revealed in some of the coding agent trajectories [69:43] as well, is that models are actually not particularly good [69:47] out of the box at determining, given a trajectory, [69:51] did the model sort of succeed at the task. [69:53] So this kind of judgment against trajectory stuff [69:55] did not work as well as we thought immediately.

### P62 — Autonomous Evaluation

页面图：`slides/p062.png`（本地）｜飞书图文版 P062

> 讲义文字（节选）：CS329Z: Engineering AI Agents Autonomous Evaluation Method: Vision-language evaluators read the  instruction plus screenshots of the agent’s  trajectory and output success or failure.

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Autonomous Evaluation Method: Vision-language evaluators read the  instruction plus screenshots of the agent’s  trajectory and output success or failu

### P63 — Autonomous Evaluation of Digital Agents · Findings: 74.4 to 92.9% agreement with oracle 

页面图：`slides/p063.png`（本地）｜飞书图文版 P063

> 讲义文字（节选）：CS329Z: Engineering AI Agents Autonomous Evaluation of Digital Agents Findings: 74.4 to 92.9% agreement with oracle metrics. Used as a reward, they  improve a WebArena agent by 29% (relative) and an iOS agent by ~75%.

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Autonomous Evaluation of Digital Agents Findings: 74.4 to 92.9% agreement with oracle metrics. Used as a reward, they  improve a WebArena agent by 29%

### P64 — Agent-as-a-Judge · Motivation: Agents produce workspaces, not jus

页面图：`slides/p064.png`（本地）｜飞书图文版 P064

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agent-as-a-Judge Motivation: Agents produce workspaces, not just answers. Can judge be an agent? Zhuge et al., “Agent-as-a-Judge: Evaluate Agents with Agents,” ICML 2025

**出现 1 · 70:02–70:20**（置信距离 3）

- **本页讲解**：[70:00] So yeah, we're working a little low on time. [70:02] So I'll skip over the graphics a bit. [70:05] Agent as a judge explores this for all sorts [70:09] of different domains. [70:10] So again, like before, not just web, not just Kula, [70:13] we're taking a look at coding. [70:15] We're taking a look at anything that might [70:18] be worth throwing an agent at. [70:20] And so they come up with a separate benchmark
- **页前语境**：[69:40] kind of revealed in some of the coding agent trajectories [69:43] as well, is that models are actually not particularly good [69:47] out of the box at determining, given a trajectory, [69:51] did the model sort of succeed at the task. [69:53] So this kind of judgment against trajectory stuff [69:55] did not work as well as we thought immediately.
- **页后语境**：（无）

### P65 — Agent-as-a-Judge · Method: DevAI: 55 AI-dev tasks with 365 hierar

页面图：`slides/p065.png`（本地）｜飞书图文版 P065

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agent-as-a-Judge Method: DevAI: 55 AI-dev tasks with 365 hierarchical requirements. Judge agent  explores workspace (locate, read, search, check the trajectory) to verify.

**出现 1 · 70:20–70:30**（置信距离 3）

- **本页讲解**：[70:20] And so they come up with a separate benchmark [70:23] to demonstrate this use case. [70:25] And as you can see, there's a whole list of rubrics [70:28] that come with every query. [70:30] And so they show here, again, with all of these papers,
- **页前语境**：（无）
- **页后语境**：（无）

### P66 — Agent-as-a-Judge · Findings: ~90% agreement with human experts vs

页面图：`slides/p066.png`（本地）｜飞书图文版 P066

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agent-as-a-Judge Findings: ~90% agreement with human experts vs. ~70% for LLM-as-a-Judge, at  ~97% less time and cost than a panel of three experts.

**出现 1 · 70:30–70:48**（置信距离 2）

- **本页讲解**：[70:30] And so they show here, again, with all of these papers, [70:33] they always show the language model as a judge. [70:37] Or in this case, the agent as a judge [70:39] is better than whatever the prior method is. [70:41] It's aligned with human preference, [70:43] but that there's some issues in consistency and stuff like that. [70:47] So cool.
- **页前语境**：（无）
- **页后语境**：（无）

### P67 — [Phase 3] Human Actions · Phase 3: can an LM judge an agent’s actions an

页面图：`slides/p067.png`（本地）｜飞书图文版 P067

> 讲义文字（节选）：CS329Z: Engineering AI Agents [Phase 3] Human Actions Phase 3: can an LM judge an agent’s actions and their eﬀects, not just its words? ● Can an LM tell whether an agent’s trajectory succeeded? WebVoyager: VLMs reading screenshots agree with humans 85% of the time,  and with oracle checks 74–93%. ● 

**出现 1 · 70:48–71:00**（置信距离 3）

- **本页讲解**：[70:47] So cool. [70:48] Anyway, I kind of zoomed through this section [70:50] a little bit, because we're not going [70:52] and make it all the way through today. [70:53] But hopefully that made sense. [70:55] Are there any quick questions about this section? [70:58] No? [70:59] Okay. [71:00] All right.
- **页前语境**：（无）
- **页后语境**：[71:01] So biases and validating judgment.

### P68 — [Phase 3] Human Actions · Phase 3: can an LM judge an agent’s actions an

页面图：`slides/p068.png`（本地）｜飞书图文版 P068

> 讲义文字（节选）：CS329Z: Engineering AI Agents [Phase 3] Human Actions Phase 3: can an LM judge an agent’s actions and their eﬀects, not just its words? ● How reliable are these judges compared with human experts? Good enough to train with (Pan: +29% on WebArena), but oﬀ by 10+ points on  some slices (WebVoyager’s p

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents [Phase 3] Human Actions Phase 3: can an LM judge an agent’s actions and their eﬀects, not just its words? ● How reliable are these judges compared wit

### P69 — Biases + Validating Judgment

页面图：`slides/p069.png`（本地）｜飞书图文版 P069

> 讲义文字（节选）：CS329Z: Engineering AI Agents Biases + Validating Judgment

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Biases + Validating Judgment

### P70 — Biases + Validating Judgment · LM judges may have arbitrary biases. Let’s tak

页面图：`slides/p070.png`（本地）｜飞书图文版 P070

> 讲义文字（节选）：CS329Z: Engineering AI Agents Biases + Validating Judgment LM judges may have arbitrary biases. Let’s take a look at some of them + how  we’ve dealt with them. ● LM judges may be biased by the order of answers. ● LM judges may be biased by the length of answers. ● How do we build a judge that matche

**出现 1 · 71:02–71:28**（置信距离 2）

- **本页讲解**：[71:01] So biases and validating judgment. [71:03] We've hinted at this before. [71:04] This is just pointing at this idea [71:08] that with your language models, [71:10] when you create a reward model, [71:12] you need to properly sort of make sure [71:15] that they're giving rewards for the right reason, right? [71:17] And so the two case studies we'll look at [71:19] is from before, we already saw a reward model [71:22] might be biased by the order of your answers, [71:25] and you don't want that, and then also by the length. [71:27] So the order I'll go through very, very quickly.
- **页前语境**：[71:00] All right.
- **页后语境**：[71:29] So this is a paper that examines this very directly, which

### P71 — LLMs Are Not Fair Evaluators · Motivation: When a judge compares 2 answers, d

页面图：`slides/p071.png`（本地）｜飞书图文版 P071

> 讲义文字（节选）：CS329Z: Engineering AI Agents LLMs Are Not Fair Evaluators Motivation: When a judge compares 2 answers, does it matter which is shown ﬁrst? Wang et al., “Large Language Models are not Fair Evaluators,” ACL 2024 (arXiv May 2023)

**出现 1 · 71:38–71:46**（置信距离 2）

- **本页讲解**：[71:35] And so oops, that's repeating the text from before. [71:39] But yeah, it's a very simple thing where it's like, yeah, [71:41] we swap the order of the responses, [71:43] and we just check if the models are consistent. [71:45] The paper shows that the models are not consistent,
- **页前语境**：（无）
- **页后语境**：[71:48] and then they devise sort of a way [71:49] to sort of make them more consistent, right?

### P72 — LLMs Are Not Fair Evaluators · Method: DevAI: 55 AI-dev tasks with 365 hierar

页面图：`slides/p072.png`（本地）｜飞书图文版 P072

> 讲义文字（节选）：CS329Z: Engineering AI Agents LLMs Are Not Fair Evaluators Method: DevAI: 55 AI-dev tasks with 365 hierarchical requirements. Judge agent  explores workspace (locate, read, search, check the trajectory) to verify.

**出现 1 · 71:32–71:38**（置信距离 6）

- **本页讲解**：[71:29] So this is a paper that examines this very directly, which [71:32] we saw in the previous paper. [71:35] And so oops, that's repeating the text from before.
- **页前语境**：[71:27] So the order I'll go through very, very quickly.
- **页后语境**：（无）

### P73 — LLMs Are Not Fair Evaluators · Method: DevAI: 55 AI-dev tasks with 365 hierar

页面图：`slides/p073.png`（本地）｜飞书图文版 P073

> 讲义文字（节选）：CS329Z: Engineering AI Agents LLMs Are Not Fair Evaluators Method: DevAI: 55 AI-dev tasks with 365 hierarchical requirements. Judge agent  explores workspace (locate, read, search, check the trajectory) to verify.

**出现 1 · 71:50–72:02**（置信距离 3）

- **本页讲解**：[71:49] to sort of make them more consistent, right? [71:51] And so, yeah, there's some stuff, [71:54] there's some math and paper, [71:55] I think there's like sort of a, [71:57] they develop a lot of sort of formalizations that prop. [72:00] address this you can sort of read the paper more thoroughly if you want to
- **页前语境**：[71:45] The paper shows that the models are not consistent, [71:48] and then they devise sort of a way
- **页后语境**：[72:04] understand how but anyway that's one thing the other thing is like sort of

### P74 — LLMs Are Not Fair Evaluators · Findings: ~90% agreement with human experts vs

页面图：`slides/p074.png`（本地）｜飞书图文版 P074

> 讲义文字（节选）：CS329Z: Engineering AI Agents LLMs Are Not Fair Evaluators Findings: ~90% agreement with human experts vs. ~70% for LLM-as-a-Judge, at  ~97% less time and cost than a panel of three experts.

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents LLMs Are Not Fair Evaluators Findings: ~90% agreement with human experts vs. ~70% for LLM-as-a-Judge, at  ~97% less time and cost than a panel of thre

### P75 — Length-Controlled AlpacaEval · Motivation: LLM judges favor longer answers, a

页面图：`slides/p075.png`（本地）｜飞书图文版 P075

> 讲义文字（节选）：CS329Z: Engineering AI Agents Length-Controlled AlpacaEval Motivation: LLM judges favor longer answers, and models learned to exploit it. Can  we remove a known bias after the fact? Dubois et al., “Length-Controlled AlpacaEval: A Simple Way to Debias Automatic Evaluators,” COLM 2024

**出现 1 · 72:06–72:28**（置信距离 4）

- **本页讲解**：[72:04] understand how but anyway that's one thing the other thing is like sort of [72:09] concurrent to the chatbot arena stuff we kind of have probably talked about the [72:13] alpaca paper before and with alpaca what they did was like okay let's take a [72:18] look at using GPT-40 or GPT-4 mini as the judge instead of humans to allow [72:24] for automated benchmarking of instruction following a follow-up paper
- **页前语境**：[72:00] address this you can sort of read the paper more thoroughly if you want to
- **页后语境**：[72:29] from Yan Dubois, one of the original members of the Apaka Group, as they found out that [72:35] if you don't constrain the length of the summarization or the length of the model's output, that [72:42] your reward model is going to start sort of training and biasing, like be trained in [72:48] a way where it's like biased towards the length of the completion and longer answers

### P76 — Length-Controlled AlpacaEval · Method: Fit regression that predicts judge’s p

页面图：`slides/p076.png`（本地）｜飞书图文版 P076

> 讲义文字（节选）：CS329Z: Engineering AI Agents Length-Controlled AlpacaEval Method: Fit regression that predicts judge’s preference from LM, the instruction,  and the length diﬀerence; then ask what it would prefer if lengths were equal.

**出现 1 · 73:00–73:14**（置信距离 4）

- **本页讲解**：[72:58] So here they apply sort of like the general sort of high level ideas that like, all right, [73:03] we're going to investigate the setting where like, let's apply like a length penalty, uh, [73:08] both to the benchmark, but then also sort of to the, to the, uh, post training objective [73:13] for instruction falling.
- **页前语境**：[72:35] if you don't constrain the length of the summarization or the length of the model's output, that [72:42] your reward model is going to start sort of training and biasing, like be trained in [72:48] a way where it's like biased towards the length of the completion and longer answers [72:51] are better, right? [72:52] And so this is clearly not something that's good, especially when it comes to something [72:56] like summarization.
- **页后语境**：[73:15] Let's see what happens. [73:16] Um, and so what they show here is that like, yeah, like with these original models, if

### P77 — Length-Controlled AlpacaEval · Findings: Much harder to game with verbosity, 

页面图：`slides/p077.png`（本地）｜飞书图文版 P077

> 讲义文字（节选）：CS329Z: Engineering AI Agents Length-Controlled AlpacaEval Findings: Much harder to game with verbosity, and Spearman correlation with  Chatbot Arena rises from 0.94 to 0.98.

**出现 1 · 73:16–73:40**（置信距离 3）

- **本页讲解**：[73:16] Um, and so what they show here is that like, yeah, like with these original models, if [73:20] you just sort of like grade, um, in sort of the vanilla alpaca eval setting, uh, you'll [73:26] see that like you know the verbose completions always score better than like [73:31] the more concise ones and that's evidence of the models being biased [73:34] towards longer things once we control for length sort of the scores get sort of [73:39] more normalized. Cool okay and then automatrix which is Michael's paper is
- **页前语境**：[73:13] for instruction falling. [73:15] Let's see what happens.
- **页后语境**：（无）

### P78 — Length-Controlled AlpacaEval · Findings: Much harder to game with verbosity, 

页面图：`slides/p078.png`（本地）｜飞书图文版 P078

> 讲义文字（节选）：CS329Z: Engineering AI Agents Length-Controlled AlpacaEval Findings: Much harder to game with verbosity, and Spearman correlation with  Chatbot Arena rises from 0.94 to 0.98.

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Length-Controlled AlpacaEval Findings: Much harder to game with verbosity, and Spearman correlation with  Chatbot Arena rises from 0.94 to 0.98.

### P79 — AutoMetrics · Motivation: Real user feedback is the gold sta

页面图：`slides/p079.png`（本地）｜飞书图文版 P079

> 讲义文字（节选）：CS329Z: Engineering AI Agents AutoMetrics Motivation: Real user feedback is the gold standard, but it’s scarce for new tasks.  Can a handful of human labels produce a judge that matches their judgment? Ryan et al., “AutoMetrics: Approximate Human Judgments with Automatically Generated Evaluators,” I

**出现 1 · 73:42–74:32**（置信距离 2）

- **本页讲解**：[73:39] more normalized. Cool okay and then automatrix which is Michael's paper is [73:48] with some tasks some open-ended text completion tasks it's pretty easy to [73:55] grade, you know, the questions are not particularly challenging and so you [74:00] don't really need an expert to grade that instruction, right? And here what [74:06] automatrix takes a look at is it's motivated by like, all right, there's some [74:10] sort of new tasks where like this paradigm of like having these new tasks [74:17] and then generating a bunch of like human preferences that vote between [74:21] between different completions, it's pretty expensive. [74:24] And so like, can we very quickly use sort of like [74:27] bootstrap, just like a handful of human labels [74:29] that produces a judge that like mimics this judgment, right?
- **页前语境**：（无）
- **页后语境**：[74:32] So this is, I guess like before people called it [74:36] kind of few shot learning, but it's like [74:37] when you have a much more limited data sample, [74:40] can you properly mimic human judges? [74:42] And like the idea here is that like

### P80 — AutoMetrics · Method: Get candidates from 48 existing metric

页面图：`slides/p080.png`（本地）｜飞书图文版 P080

> 讲义文字（节选）：CS329Z: Engineering AI Agents AutoMetrics Method: Get candidates from 48 existing metrics (MetricBank) plus auto-generated  LLM-judge criteria. Fit a regression to the human labels to pick and weight them.

**出现 1 · 74:44–75:10**（置信距离 5）

- **本页讲解**：[74:42] And like the idea here is that like [74:44] Michael kind of devised this like big, you know, [74:48] set of metrics along with sort of like, [74:51] and then filtering down these metrics. [74:53] So there's this whole pipeline. [74:55] But the idea is that we identify a set of metrics [74:59] that are most of the way up. [75:00] in line for this particular task to this human judgment. So I think like a [75:06] simplified way to understand this is that like hey you have a lot of sort of
- **页前语境**：[74:29] that produces a judge that like mimics this judgment, right? [74:32] So this is, I guess like before people called it [74:36] kind of few shot learning, but it's like [74:37] when you have a much more limited data sample, [74:40] can you properly mimic human judges?
- **页后语境**：[75:11] like a metric bank and you have sort of varied a very different set of tasks [75:17] that you might grade on then sort of a human population. How do you kind of like [75:21] create sort of more customized metrics for these type of tasks and these type [75:26] of language model grading, oh sorry, and these types of human graders very quickly, so it's

### P81 — AutoMetrics · Findings: +33.4% Kendall correlation with huma

页面图：`slides/p081.png`（本地）｜飞书图文版 P081

> 讲义文字（节选）：CS329Z: Engineering AI Agents AutoMetrics Findings: +33.4% Kendall correlation with human ratings than LLM-as-a-Judge, from  fewer than 100 labels; also works as a proxy reward as well as a veriﬁable one.

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents AutoMetrics Findings: +33.4% Kendall correlation with human ratings than LLM-as-a-Judge, from  fewer than 100 labels; also works as a proxy reward as 

### P82 — Biases + Validating Judgment · LM judges may be biased by the order of answer

页面图：`slides/p082.png`（本地）｜飞书图文版 P082

> 讲义文字（节选）：CS329Z: Engineering AI Agents Biases + Validating Judgment ● LM judges may be biased by the order of answers. Position, length, self-preference: errors that always lean the same way, so more  examples don’t cancel them out. ● LM judges may be biased by the length of answers. Wang et al. 2023 (positi

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Biases + Validating Judgment ● LM judges may be biased by the order of answers. Position, length, self-preference: errors that always lean the same wa

### P83 — Handling Nondeterminism

页面图：`slides/p083.png`（本地）｜飞书图文版 P083

> 讲义文字（节选）：CS329Z: Engineering AI Agents Handling Nondeterminism

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Handling Nondeterminism

### P84 — Handling Nondeterminism

页面图：`slides/p084.png`（本地）｜飞书图文版 P084

> 讲义文字（节选）：CS329Z: Engineering AI Agents Handling Nondeterminism Recall: Let’s say you run a task 5 times, and get: ❌ ✅ ❌ ❌ ✅ How do you report this outcome? ● Average (40%): Communicates expected success rate per try. ⇒ Hides: So is each attempt a coin ﬂip? Or tasks are always all pass/fail? ● At least once (

**出现 1 · 75:48–76:04**（置信距离 4）

- **本页讲解**：[75:46] get through the rest of this, for the non-determinism, we kind of covered, so we kind of covered [75:53] this question like early on of like when you have multiple rollouts this is kind [75:57] of taking a step back from language model as judges like how do you kind of [76:01] like report the scores properly right and so you've already seen this slide
- **页前语境**：[75:26] of language model grading, oh sorry, and these types of human graders very quickly, so it's [75:31] like customized to like more specific populations of human grading and sort of types of tasks [75:40] and generating judges for those very quickly. [75:42] So anyway, sorry, this is very quick, I know I have like three minutes left, so just to
- **页后语境**：（无）

### P85 — pass@k

页面图：`slides/p085.png`（本地）｜飞书图文版 P085

> 讲义文字（节选）：CS329Z: Engineering AI Agents pass@k Introduced in HumanEval (Chen et al 2023), pass@k = “probability that at least one  of k independent solution attempts will succeed”.

**出现 1 · 76:04–76:42**（置信距离 3）

- **本页讲解**：[76:01] like report the scores properly right and so you've already seen this slide [76:05] before so to kind of go through each of these concretely right a pass it came [76:09] was it was introduced before the human eval paper there already some coding [76:14] problems that looked at it but this is the one where they kind of made it [76:17] explicit. And in this case, especially for your, your homework [76:23] two, I think pass a K is worse using as your key metric, if you [76:29] find that like, you are challenging the language model [76:35] with a task that is fundamentally quite difficult, and [76:38] you just care that it passed at least once, right. So the math [76:42] on the right.
- **页前语境**：（无）
- **页后语境**：[76:44] Um, so, so the high level goal here is like you, [76:46] you want a metric that just reports like how often does the model [76:51] at- solve the task at least once. [76:53] Um, the reason we, [76:54] we have these kind of like combinatorics and sort of [76:56] this expected value and all this sort of math around it, [76:59] is to sort of make the calculation of this metric agnostic to order.

### P86 — pass^k

页面图：`slides/p086.png`（本地）｜飞书图文版 P086

> 讲义文字（节选）：CS329Z: Engineering AI Agents pass^k Introduced in tau-bench (Yao et al 2024), pass@k = “of all the ways to pick k of n  trials, what fraction of these combinations are all passes?”.

**出现 1 · 77:48–78:16**（置信距离 3）

- **本页讲解**：[77:47] So this is kind of like the towel bench scenario, [77:50] where with customer service or something, [77:52] you care more that the language model gets the problem [77:55] correct every single time. [77:57] And so this score is simply measuring like, hey, if you [78:00] Thank you. [78:00] you do like N rollouts and you're calculating [78:04] like a pass caret K or something like that, [78:06] then like how many times, like if you do these three trials, [78:10] what's the likelihood that like every single trial [78:13] is going to result in a pass? [78:14] And so that's like a different way to report this metric.
- **页前语境**：[77:26] basically means like, hey, if we do three runs, [77:30] like how many times does it pass [77:31] at least once out of those three? [77:34] And you can do this kind of calculation [77:35] and make sure that the score that you report is agnostic [77:38] are sort of like the ordering of these trials, [77:41] if that makes sense. [77:43] Cool, OK. [77:44] Pass carry k is basically like the inverse of this, right?
- **页后语境**：（无）

### P87 — Why not just report the average?

页面图：`slides/p087.png`（本地）｜飞书图文版 P087

> 讲义文字（节选）：CS329Z: Engineering AI Agents Why not just report the average? Two agents can share the same average and behave completely diﬀerently. Average pass@2 pass^2 A 50% 83% 17% B 50% 50% 50% A: retrying helps a lot, but you  can’t count on any single run. B: retrying doesn’t help, but what  it solves, it 

**出现 1 · 78:16–78:40**（置信距离 5）

- **本页讲解**：[78:14] And so that's like a different way to report this metric. [78:17] And then this is sort of just making it very explicit [78:21] about why average is potentially sort of [78:24] like not a good idea, right? [78:25] So just to sort of make it very concrete, right? [78:28] Like, you guys will create your one task for homework two, [78:32] and you can imagine when you do rollouts. [78:34] So when you run Gemini 3.8 on all of those tasks, [78:38] it can look very different, right? [78:39] So I guess in the homework case,
- **页前语境**：（无）
- **页后语境**：[78:41] you're only gonna sort of create one task, [78:45] but if you created a benchmark [78:46] where you have multiple tasks, right? [78:48] Agent A and Agent B, [78:50] they solve it clearly in very, very different ways. [78:53] If you simply report the average, [78:54] it's gonna look the same, right? [78:56] but if you report pass at K versus pass care at K, [78:59] you'll get very, very different numbers

### P88 — Which one should you use?

页面图：`slides/p088.png`（本地）｜飞书图文版 P088

> 讲义文字（节选）：CS329Z: Engineering AI Agents Which one should you use? It really depends on how your agent is being used. pass@k You can retry, and a check picks  the winner. ● Coding with tests: sample k  patches, keep one that passes ● Research or Search: any  correct ﬁnd is enough pass^k Every attempt reaches a

**出现 1 · 79:16–79:32**（置信距离 4）

- **本页讲解**：[79:16] like with pass at K, you know, like, yeah, [79:19] this is sort of like, you know, [79:20] maybe you have like a super hard math problem, [79:23] you're not afraid of throwing a lot of compute at it, [79:25] you just care that it gets solved once. [79:27] Past Kara-K, you care more about reliability. [79:30] Okay, cool. [79:31] All right, this is the last slide.
- **页前语境**：[78:56] but if you report pass at K versus pass care at K, [78:59] you'll get very, very different numbers [79:01] for the performance of A and B. [79:03] And so again, at the end of the day, [79:05] depends on the task in terms of which one you report. [79:08] There's not necessarily like a absolutely correct one [79:12] to use, right? [79:13] Cool, okay, so I guess to summarize a little bit
- **页后语境**：[79:32] I guess I won't see you guys for the next lecture [79:36] where the next week will kind of talk about agent safety. [79:40] The next lecture we'll have Carlos and Alex [79:43] who are part of the original Sweet Bench team come. [79:46] So we'll do sort of a guest lecture with them on Monday. [79:49] And then I'll see you guys one last time [79:51] for the Coding Agents Lecture after Thanksgiving.

## 无投影时段（讲者镜头 / 白板）

### 00:00–00:44（0.7 分钟）

[00:05] We're going to talk a little bit about language models being used as judges and also just sort of details related to evaluation. [00:14] So just as like a little bit of a rehash. [00:17] Last time we talked a lot about benchmarks and we got into the nitty gritty of sort of like how they generally work, [00:24] the environment, the problem statement, the verification, these sort of general three building blocks, [00:30] and then how that template is very conducive to then seeding [00:34] very sort of practical types of tasks and evaluations [00:38] in coding and web use and computer use, [00:41] you know, everything like that, right? [00:43] So today what we're gonna do is we're gonna zoom in

### 01:10–02:04（0.9 分钟）

[01:07] but then we'll take a look at different types of graders. [01:10] So maybe you kind of remember this [01:12] from the prior lecture already, [01:15] but we kind of alluded to how with different benchmarks, [01:17] there's different metrics you can use [01:19] to report model performance. [01:22] To develop those metrics, [01:24] there's different types of grading that you can apply. [01:27] So, is this unit testing? [01:30] Is this sort of with something like LM Arena [01:32] or with chat bots? [01:33] Like, are you doing human preference voting? [01:36] And, you know, there's only so many people [01:38] and so much time that those people can spend on grading. [01:41] Can we potentially use language models as a stand in? [01:46] And I think that idea started out [01:48] as like a pretty simple concept in NLP literature. [01:52] So even as far back as like 2019, 2018, [01:56] we were already thinking about these things [01:58] sort of in the more modern era of Transformers …（另有 1 句）

### 02:16–03:16（1.0 分钟）

[02:14] hey, can we replace things like Blue Score and Rouge [02:17] and these like very traditional kind of compare [02:21] this block of text with this block of text [02:23] in terms of like semantic similarity. [02:26] So things that are a little bit deeper [02:27] and more oriented around human preference [02:29] and that sort of prefaced a lot of the stuff [02:31] that led to RLHF and led a lot to sort of like reward models [02:36] that resemble human preference. [02:38] And then we'll take a look at sort of the more recent uses [02:43] of LM as a judge where beyond preferences now, [02:47] the judge is actually agentic, right? [02:49] So if you want to create a model on its ability [02:52] to create a website or something like that. [02:55] Maybe just having a bunch of deterministic unit tests, [02:59] it's very exhaustive. [03:00] there's certain aspects of the website that are not necessarily sort of [03:05] constrained to like specific right answers and so maybe in those settings [03:09] you want an agent to actually play with the website or play with the artifact [03:13] that was generated as a way to do grading and then we'll talk about sort of the

### 03:46–04:12（0.4 分钟）

[03:44] from language model as a judge this kind of like quickly pivots back into [03:48] this question of like okay once you've run your verification and you have [03:53] scores if you have one task and you run the model on that task multiple times [03:59] how do you actually sort of report performance when you have sort of [04:03] multiple samples on a task. Cool? As usual, like please feel free to stop and ask [04:09] questions whenever. But okay, let's start with the motivation. So hopefully this

### 04:58–05:52（0.9 分钟）

[04:56] since like 2021. And so, as with in the prior lecture, you've also noticed at this point with [05:03] data and with our benchmarks that pretty much a lot of the verification for coding related tasks [05:09] is going to be unit test oriented, right, which is like pretty natural. They occur in the wild [05:16] in production and in many ways when we do coding, like we do test driven development, [05:21] We, you know, write all sorts of tests, unit tests, integration tests, end-to-end testing. [05:28] And so early on for a lot of benchmarks, unit tests or sort of more broadly speaking, [05:34] like programmatic coding-based tests are pretty good because they're deterministic. [05:40] Once you generate them, unlike a language model or a human, you don't need to kind of pay [05:45] this entity again to do regrading, right? You just rerun the test. [05:48] generally coding is very, very expressive. [05:51] So as with these three columns,

### 07:18–08:06（0.8 分钟）

[07:17] and also the grading is very, very fickle [07:20] and very sort of like specific to the person [07:23] that created it, or like the subpopulation [07:26] that is being asked to grade these questions. [07:28] And so there's plenty of examples of tasks [07:31] that have sort of good motivations, [07:34] but are not sort of like, [07:36] hey, there's just this one canonical reference solution. [07:40] Beyond this, I think you can imagine that [07:44] in the same way that we've talked about this idea [07:46] of a model sort of, [07:49] the distribution of tasks that is difficult for a model [07:53] kind of changing over time or changing as you do post-training. [07:56] Even here, there's tasks where maybe the answer [08:00] is going to change with time or with some sort of evolving [08:03] thing. [08:04] The simplest example is if you do actually

### 08:20–08:46（0.4 分钟）

[08:19] So you can certainly try to sort of make environment [08:22] adjustments to make the query engine and the things [08:26] that it produces fixed. [08:28] But sometimes that's quite difficult. [08:30] So you want your grading to be more robust to these [08:33] potentially non-deterministic, evolving noise or signal [08:41] over time. [08:42] OK, and another thing that we'll talk about today [08:46] is that in the vein, but not quite exactly like the reward

### 09:10–10:28（1.3 分钟）

[09:08] And so like, you want your verification [09:11] to ultimately grade things that are actually correct [09:14] to be marked as correct. [09:16] And the things that are wrong to be actually marked as wrong. [09:18] Conceptually, this sounds very, very simple. [09:21] In practice, it is important to pay attention to this [09:24] because like, you know, you have some examples. [09:26] So for Sweet Bench, there was a paper called [09:28] like the sweet bench illusion tagged here [09:31] if you wanna look at it later. [09:33] But the idea here is that they found that, okay, [09:35] according to, if you actually run the proposed solution [09:41] on all of the tests in the code base, [09:43] you'll find that the model solution actually fails. [09:48] The problem with sweet benches task construction [09:51] is that because sometimes you have a repository [09:55] where running the whole test suite takes a very long time. [09:59] Or there are some tests native to the repository [10:03] that are just kind of flaky. [10:05] Or even those tests might self might have some issues …（另有 8 句）

### 11:36–12:04（0.5 分钟）

[11:33] it's going to arrive upon the same solution every single time. [11:37] I think if you want to understand why that non-determinism [11:39] occurs, it really kind of goes into the math [11:42] that 336 and some of these more canonical language modeling [11:47] courses we'll talk about. [11:48] But yeah, for this, we'll just stop at the abstraction [11:51] that we know language models, even if you turn down [11:54] the temperature to zero. [11:55] In a multi-turn long horizon setting, [11:58] there is going to be some. [12:00] level of like non-determinism there, right? And so when you have this, let's

### 12:52–14:56（2.1 分钟）

[12:50] of obfuscates unintentionally. So you could deal with that with like, okay, you [12:55] have a really hard task and all you care about. Let's say like you know I'm sure [12:59] people are quite familiar with like the Navier-Stokes millennium problem like [13:04] these sort of really incredible things. Yeah in that case I don't really care if [13:08] I solve this problem sort of 40% of the time. If I just solve the you know [13:13] millennium problem once that's already insanely impressive right. So maybe you [13:18] have a task where it's less about whether it gets it every single time [13:22] and more about whether it even solves at once right and so this is sort of [13:27] another way to account for variance which we'll look at which is like pass [13:30] at K. So if folks remember like the human eval when we talked about it last [13:36] lecture or even like in your homework too there should be a brief excerpt on [13:40] why they chose to report pass at K which is to account for variance and [13:44] also because they care about the model simply solving the coding task at [13:48] at least once, they don't care about sort of [13:51] how reliable it is. [13:52] Now, if you use this metric in like a customer service [13:54] setting, that's gonna be terrible, right? [13:56] Because you don't want your model to just succeed [13:58] at least once on a user query, [14:00] you want it to succeed reliably …（另有 24 句）

### 15:42–16:04（0.4 分钟）

[15:41] So we'll do that first and then we'll launch [15:43] into looking at LM as judged specifically. [15:46] And for those 30 minutes, we're gonna kind of look [15:48] at the lineage of like LM just as like a stand-in [15:50] for Rouge and Blue Score to replacing human preference [15:54] to simulating human actions. [15:56] And we'll kind of talk about the non-determinism stuff. [15:58] So cool, all right, so starting with this, [16:01] we already talked about this quite a bit, [16:02] but as mentioned, code is actually pretty expressive,

### 16:20–17:30（1.2 分钟）

[16:19] if some of you, I'm talking a little bit out of pocket here, [16:22] so please feel free to correct me, [16:23] but if you're doing like a biology task [16:26] or something like that, like if you want inspiration, [16:28] like a terminal bench science, right? [16:29] And let's just say that, you know, [16:31] oh, you are like annotating a genome or something like that. [16:34] Again, like I'm not a bio expert. [16:36] So I very much am making things up, [16:39] but certainly like, oh, you know, [16:41] like I do some DNA, RNA transcription, blah, blah, blah. [16:44] Input takes in this sequence. [16:46] The model has to do a bunch of things. [16:48] It ends up spitting out an artifact where, you know, [16:50] it's just a string of AC GT or something like that, right? [16:54] You can write a unit test for that. [16:55] Like depending on the task, [16:57] If it has to be sort of this exact, I don't know, [17:00] 32-character sequence of text, then that's great. [17:02] Write a unit test that does equals equals for it. …（另有 7 句）

### 17:50–19:20（1.5 分钟）

[17:46] you know the expected artifact that you want to check and you only have to generate those [17:51] tests once, you know, 5.0, sorry, GPT, you know, 6.1 sole generates the tests and [17:58] you can sort of use those till the end of time, right? [18:00] And so there's a lot of benefits to this. [18:02] Now, the main issues is that flexibility and nuance, [18:06] it's kind of like a more high-level term [18:07] to explain it a little bit more. [18:09] Flexibility simply means, [18:12] we've talked about this idea of staticness [18:15] when we went through benchmarks, right? [18:16] That you have these benchmarks where you create the task, [18:20] you create the unit tests, [18:21] and once the models are good enough [18:23] and they pass those unit tests, [18:25] that task is not useful anymore, right? [18:28] suite bench verified is fully saturated at this point, [18:30] so is suite bench multilingual, [18:32] so is terminal bench 1.0, so is WebArena. [18:35] A lot of that has to do with this concept [18:39] that they all use coding unit test grading. …（另有 16 句）

### 19:38–20:30（0.9 分钟）

[19:37] If you think about it, you could write a unit test [19:41] where the model's supposed to implement a code base, [19:45] and the unit test is inspecting that this specific function [19:50] or this specific class with this specific method header [19:54] is implemented a certain way, right? [19:55] Like, I don't know, if you're like implementing Fibonacci [19:58] or something like that. [19:59] And now you could write a unit test that's like, [20:01] places these sort of pretty constraining assumptions [20:04] on the form factor of the code to have to look like this. [20:07] The method header has to look like this. [20:09] On the other hand, if you look at [20:11] sort of a more recent benchmark, [20:13] so there's one called program bench, [20:15] and the idea there is the model is given an executable, [20:18] like FFmpeg or JQ or rip-rap, [20:21] whatever your favorite CLI I-term tool is, [20:25] those are also technically unit tests, [20:28] but the way that the model solution is asserted [20:30] is it takes the model's code base,

### 20:55–21:36（0.7 分钟）

[20:53] you're not constraining on the implementation anymore. [20:55] You're saying like, hey, [20:57] I am just at a higher order of abstraction. [21:00] that is where I'm sort of doing my verification. [21:02] I'm not doing verification against [21:04] what your code base looks like, [21:06] I'm doing verification against [21:07] what your code base compiles into. [21:09] And so a nice way, if you get stuck, [21:11] of like, oh man, I really wanna grade this hard task, [21:14] but the problem is that like, [21:16] my verification can't be too fine grained [21:18] in the sense that it constrains the solution space, [21:20] then sort of a way to sort of think about it [21:24] is like, how do you go one order of abstraction up [21:27] in terms of like, where your verification sits? [21:30] So hopefully that made sense. [21:32] That's just a very spelled out explanation [21:34] of sort of like what this diagram is showing.

### 22:00–22:44（0.7 分钟）

[21:59] Now, with something like program bench, [22:02] it's still kind of problematic [22:04] because the verification is still constraining [22:06] sort of like what your program must look like, right? [22:09] Like if you're re-implementing FFmpeg [22:11] and you're doing testing against executable invocations, [22:15] then the verification is still implying [22:16] that okay, the model has to ingest an MOV file [22:20] and the flag has to be named this exact thing, right? [22:22] So prescriptive just means that by virtue [22:25] of how the verification is presented [22:28] in that it's against this level of abstraction, [22:31] whether it's a function or an executable invocation [22:33] or something higher, that the abstraction itself [22:36] becomes sort of like something that's necessary, [22:39] so it's not purely open-ended. [22:41] Does that make sense, hopefully? [22:43] Okay, all right, I see some nods, great.

### 23:06–23:54（0.8 分钟）

[23:06] Like, yeah, I want to do. [23:08] I mean, like, if this is kind of like a very theoretical computer science problem, [23:12] like if you want to empirically verify that a model does Fibonacci properly, [23:17] you know, you can write sort of the tests for like the first 1000 Fibonacci numbers, [23:23] but then maybe you don't have tests for the 1001 Fibonacci number, right? [23:27] And so certainly with with that example, you know, you can talk about formal methods and stuff [23:31] But anyway, the point is that like sometimes your unit test might not actually cover the whole solution space that well, okay, so [23:39] given these weaknesses which mainly [23:43] Have revolved around sort of a lack of like the static mix and a lack of nuance and a lack of sort of like [23:50] potentially not full coverage [23:52] Then like the flip side of it is like alright well like a human ask the task just get the human to create it, right?

### 24:32–25:00（0.5 分钟）

[24:31] very useful tasks. [24:32] And if you look at the task, a lot of them [24:34] are kind of like finance things or sort of whatever, [24:37] and they're kind of operating over spreadsheets [24:39] or a lot of Microsoft Office type things [24:41] that sort of like a lot of white collar work uses, right? [24:44] So in this case, yes, they use human grading [24:47] because it's kind of difficult to rate unit tests [24:49] for a PowerPoint slide or for an Excel sheet [24:54] in the sense that yeah, the human just has [24:56] to answer a question. [24:57] It doesn't actually matter whether column A is this [24:59] and column B is this.

### 25:34–26:42（1.1 分钟）

[25:33] So the nice thing about, the commonality [25:36] between these kinds of tasks is that [25:39] unit tests don't really work here [25:41] because your solution space is very large [25:44] and it's kind of very subject to the whims [25:45] of like how the task worker executes on it. [25:48] You could sort of like try to make unit tests work [25:52] by making your problem statements super explicit. [25:54] Like for example, I don't know, [25:56] If for GDP value, you can imagine one of the tasks [25:58] is like vetting an S1 filing or something like that, right? [26:02] Now you could frame the task as like, okay, [26:04] when you do this, make sure your Excel sheet is named [26:07] like S1 anthropic dot XLSX and that column A, B, C, D [26:13] have to look like this or whatever. [26:14] But then that's where by virtue of making the verification [26:18] for unit testing work, your problem statements [26:20] suddenly become super prescriptive. [26:22] So this sort of like tug of war between [26:24] the prescriptiveness of the problem statement …（另有 7 句）

### 27:04–27:46（0.7 分钟）

[27:03] multiple times, barring the unit test being kind of flaky, you're going to get [27:07] pass or fail every single time. You might not even get sort of consistency from [27:12] the same human grader, right? And so that's something to account for, you [27:17] know, one day you wake up and you kind of look at the same rubric and you [27:20] interpret it a little bit differently, right? And so it's not that human [27:23] grading is not good to use and the disagreement is not sort of like, you [27:27] know, an Achilles heel, you can use human graders, but then sort of the [27:32] expectation is that you have done some sort of confidence interval, you know, [27:36] statistical testing to ensure that, you know, the human grading is reliable and [27:40] sort of reproducible. But even then, that's sort of costly and difficult and [27:44] hard to rerun. So that motivates very well of like, okay, well, language

### 28:00–28:36（0.6 分钟）

[28:00] So to preface it a little bit, with language model as judge, there's a couple ways that we kind of generally can frame [28:09] the way [28:11] judgment is carried out, right? So generally you can think of it as like, here's a solution. Here's a model. [28:17] Here's some, either some rubric. Okay, so sorry. [28:21] Here's the model. [28:23] Here's a rubric and a solution. [28:26] the model applies the rubric to the solution. [28:28] The alternative is here's the model, here's two solutions. [28:32] The model chooses between the two [28:34] or does some sort of ranking related thing. [28:36] So reference-based and rubric scoring and assertions,

### 29:02–30:12（1.2 分钟）

[29:00] Like, here's A, here's B, pick the one that you like more, right? [29:03] And sometimes in there, when it's supposed to pick the one that it likes more, [29:06] you can put a rubric in there, right? [29:07] So, conceptually, pretty straightforward. [29:09] I think it just looks like what's on the right, but yeah. [29:14] And so, we'll kind of dive deeply into this in the next set of slides. [29:19] But again, like, the nice thing is that, [29:22] The nice thing with LM as judge is that you can imagine it kind of doing the full spectrum of both unit tests and humans in that like, yes, you can write some things where it's like, you do want the language model to check that for this GDP valve question that, you know, I don't know when it filed this financial form or when it does, I don't know, a tax bench or something like that. [29:43] It has to have to have to put down your social security number or your mock number, right? [29:47] There's no way around it. And so the language model is judged. It should be able to do that, right? On the other hand [29:53] it's like, okay, you know, I [29:56] Yeah, I mean, I don't know about for a text a text bench what an open-ended preference is maybe sort of [30:00] of the shady or gray area things, where the model applies [30:05] your deductions very well or whatever. [30:06] And so there's no exact answer there. [30:08] Point of, sorry, that was kind of a weird analogy. [30:11] But point is to say that if you look

### 30:50–31:36（0.8 分钟）

[30:49] Any questions before we move on to Element as a Judge? [30:55] Okay, cool. [30:56] All right, so Element as a Judge has shown up [30:59] like in a lot of different ways over time. [31:03] I think even before language models as we know them today [31:06] in terms of transformers and attention and blah, blah, blah, [31:10] you know, we have, you know, tried to use [31:15] artificial intelligence sort of in the most general term [31:19] to sort of like do human judgment. [31:21] So we're not gonna focus on those things. [31:23] We're just gonna talk about like post 2018, 2019 [31:26] kind of innovations that came with sort of like Bert and Elmo and kind of like the early [31:31] on like sort of modern LMs that came about in 2017 and stuff.

### 32:40–33:56（1.3 分钟）

[32:39] And so the idea there is that, okay, [32:42] in theory, we want a model to generate a summary [32:45] that shares a similar set of tokens [32:48] and says a similar set of things [32:51] as some reference written by some human expert. [32:54] So remember, this is before the language models [32:56] that we have today, we're generating. [32:58] Text is cheap. [32:59] We're talking about like. [33:00] seven years ago when generating text was less cheap. [33:04] So as you can imagine, also within your homework, [33:09] remember with BM25, I think you guys [33:11] have all been doing sort of the quizzes, [33:14] even there folks have identified, [33:15] okay well one of the issues with BM25 [33:17] is that if you have a query that has the word, [33:21] I don't know, queen in it, and it's looking [33:24] for similar text, it's not going to match [33:29] with text that has empress or princess [33:32] or things that have sort of meaning level similarity …（另有 8 句）

### 34:40–35:04（0.4 分钟）

[34:39] get the same number every time. [34:41] So this is, I think, very early on in a very distinct flavor, [34:46] echoes this kind of pass-it-case stuff that we'll [34:48] talk about before. [34:49] So to account for that variance, [34:51] they do multiple rollouts. [34:53] And that's where you get this distribution on the bottom here. [34:55] And then you simply take like the weight of the distribution [34:58] or like the average, you know. [34:59] So that's sort of like a very simple way to express that

### 35:34–36:32（1.0 分钟）

[35:34] show how well each metric correlates [35:38] with a human's score along the same dimension, right? [35:41] So the model is going to sort of like the human annotation [35:48] pool, given sort of all of these sort of qualities [35:53] that you're looking for in your summary is rating all of them. [35:56] And then they see how well this metric sort of correlates [35:59] with the human. [36:00] score or preference there. So I think a lot of the ideas in this paper get [36:06] developed sort of like and become their own things later on but even here you [36:10] can see some sentiment of like okay we need to show that the language model is [36:16] capable of supplanting whatever the traditional metric was and a good way to [36:21] show this is that it aligns with human preference right and you're gonna [36:24] you're gonna see this echoed again and again throughout this entire section [36:29] cool and so like GPT score does something quite similar as well but like

### 37:26–38:54（1.5 分钟）

[37:26] So if like from the previous paper [37:28] we saw on that table, there were four dimensions, [37:30] you can get really, really sort of like thorough [37:33] and granular with like, how do you rate a body of text, [37:36] right? [37:37] I think the funny thing about this is if you look [37:40] at sort of papers in this era, you'll typically see [37:43] that like a lot of them tackle sort of grating of text [37:47] by sort of like being very, very comprehensive [37:52] and exhaustive in their listing of sort of like [37:55] what makes a body of text good. [37:58] And they'll typically cater it for one type of text generation [38:05] task. [38:05] And then what typically happens is that when language models [38:09] come around, people decide, oh, actually you [38:11] can unify these tasks, both in terms [38:14] of how they're presented to the model [38:15] and how they're expected to output their solution, [38:18] and then in terms of their grading as well. [38:20] And so you see the repetition of this aggregation …（另有 14 句）

### 40:30–40:56（0.4 分钟）

[40:30] And so like open-ended story generation, [40:33] and then yeah, we present the language models [40:35] and the human evaluators with a short description [40:38] and the story to be evaluated. [40:40] And then there's this kind of like four grading criteria. [40:43] So unlike before where the solutions are a bit more exact, [40:47] we're kind of asking this question of like, [40:49] can it deal with open-ended tasks better? [40:52] And so, okay, I guess the conclusion [40:54] kind of gets repeated here, [40:56] but it's the same as before, which is like,

### 41:10–42:08（1.0 分钟）

[41:10] So this line prefaces, [41:12] I don't think we'll get to this explicitly [41:15] as a paper in the lecture today, [41:17] but if you're interested, [41:18] this starts to lean into the separate research question of, [41:22] if I have Opus 5.5, GPT 6.1, Sol, I don't know, [41:29] Gemini 4, and Muse Wonder, and they all generate [41:31] summaries or something like that, [41:33] but my grading model is just Opus 5.5, [41:36] there's Opus 5.5 grade its own stuff better, [41:39] compared to other models, right? [41:40] And so, that's a separate lineage of papers [41:43] that this sort of starts to hint at, [41:45] we're not gonna dive into that, [41:47] but I think that is sort of a very interesting set [41:50] of like a more specific category [41:53] of like LMS judge robustness that we're checking. [41:56] And so what they do show is that, yeah, [41:58] the models like at least. [42:00] at least a year or two ago, …（另有 1 句）

### 42:14–42:34（0.3 分钟）

[42:14] all right, are language models better [42:16] than traditional NLP metrics? [42:17] And we came back and said yes for a lot of these. [42:20] So as we saw, the verification continues to rely on, [42:26] oh, you know, or validating the verification [42:30] relies on showing that it's very aligned [42:32] with human preference. [42:33] So then the natural question is then,

### 43:28–45:00（1.5 分钟）

[43:27] of what, oh, yes, a question. [43:31] Yes. [43:33] Does this refer to unnatural text? [43:35] Oh, unnatural text, yeah. [43:37] The question is, what the heck does unnatural things refer to? [43:42] You can think of this as actually a very strange form [43:45] of reward hacking, right? [43:46] So OK, maybe not strange. [43:48] Maybe a simple thing is like, we'll [43:50] see this in a couple of slides later. [43:53] What they found was summarization with some language [43:56] model responses is that a language model grader will [43:59] be biased towards longer responses. [44:01] If you don't constrain how long your summarization can be [44:06] and your grading rubric is not accounting for that, [44:10] the model could just say, OK, I'm learning [44:12] to generate a summarization where I just repeat [44:14] the same sentence over and over again. [44:16] It's a simple reward hack where the summary is one sentence. [44:20] But if I just say the same sentence three times, …（另有 16 句）

### 45:34–46:20（0.8 分钟）

[45:30] of works specifically, is because this actually very much [45:35] prefaced everything that led to RLHF, which I think hopefully [45:39] people have talked about, if not in this course [45:41] then in separate language model courses, where RLHF generally [45:47] refers to this paradigm of reinforcement learning [45:51] from human feedback, where we took the base model, [45:54] we applied SFT instruction tuning to it [45:56] to be able to do dialogue. [45:58] but this was kind of one of the first instances [46:00] of applying some kind of post-training slash RL [46:04] slash preference-based rewards to language models [46:08] as a training technique, right? [46:10] So I won't go into full detail about how it works, [46:13] but it's kind of very similar to kind of the GRPO stuff [46:16] that we talked about when we went over data and evals, [46:19] right, so in this section, again,

### 46:38–47:34（0.9 分钟）

[46:37] And so in this case, it's the modeling objective [46:40] is less sort of GE Val in the way that like, [46:44] oh, you just kind of see if the model [46:46] produces course that are similar. [46:47] And it's like more of like we're showing [46:49] that it's able to predict what a human predicts. [46:52] So it's kind of subtle, but the different, [46:55] But again, I guess I don't know how to state it better. [46:59] It's more about predicting what humans prefer, [47:02] so modeling humans. [47:04] And so I guess the motivation is quite similar to before. [47:09] So don't worry if I lost you a little bit there. [47:12] Ultimately, it's just sort of like seeing [47:14] if models can gauge what we prefer. [47:16] The more interesting thing about this paper [47:19] is sort of like the training paradigm that they come up with. [47:21] So at least it's first an evaluation paradigm, [47:23] but then it lends itself very, very well [47:26] into then sort of training a language model, [47:28] like turning the benchmark into data …（另有 2 句）

### 48:42–50:28（1.8 分钟）

[48:42] I'm going to predict the one that the human likes more. [48:44] Once you have that reward model, [48:46] you can then apply it as sort of what generates [48:50] rewards for a model, for a language model. [48:56] So, to kind of explain this more explicitly, [48:58] now, you know, we can incorporate tasks like summarization, [49:03] like, you know, like, I don't know, like joke understanding, [49:07] or like these things that are a little bit more open-ended, [49:11] and we have the model sort of generate the solution, [49:13] and then instead of having to pay human annotators [49:16] to rate these things and be part of the training loop, [49:19] we remove the human completely from the training loop, [49:21] right, so, and sort of the reward model [49:23] is what's giving back reward to this. [49:26] So the model generates, like given this, [49:29] it generates multiple summaries, [49:31] and then the reward model picks which summary is the best, [49:34] and that's how we train the model. [49:35] Does this make sense? [49:36] Hopefully it didn't lose people in the middle. …（另有 20 句）

### 50:58–51:22（0.4 分钟）

[50:57] So, TLDR, I train a model on human pressure. [51:00] and use that to provide reward signal when I do post training on a separate [51:05] language model and I show that sort of the language model gets better at [51:08] generating text that you and I really like. Cool? Okay, all right. And then you'll [51:15] see a couple more follow-up papers that do this. So in the previous one we took [51:20] a look at just summarization and struct GPT is a very very sort of a

### 54:02–54:48（0.8 分钟）

[54:00] So the one thing that's kind of worth pointing out here [54:04] that we'll then dive into into a later slide [54:07] is that they show there are biases, right? [54:10] So one of the simple things that showed up [54:13] is you have two answers based on whether it's answer A [54:17] or answer B, this, the A or B itself leads [54:21] to sort of like inconsistencies in the judgment, right? [54:25] So position bias of different language model judges [54:28] that they've applied. [54:30] Consistency is the percentage of cases [54:32] where when you swap the results, like A becomes B, [54:35] B becomes A, the model still answers [54:37] with sort of like it's consistent in this preference. [54:40] And as you can see, yeah, it's biased [54:43] towards the first one, a huge percentage of the time. [54:47] So these kinds of biases, you then

### 55:10–55:50（0.7 分钟）

[55:07] And so this is kind of like, it's [55:10] not really unnatural text, but this [55:12] is just unnatural or unwarranted biases popping up at scale. [55:17] And so that's something that they identify. [55:21] I think with a lot of these things, [55:22] like the intervention to suppress [55:25] these kinds of bad preferences is actually quite simple. [55:29] You can then create a whole data set of Q&A questions [55:35] like this and take the same question [55:37] and mix up the order of what you're supposed to prefer. [55:41] And you just kind of use data to whack-a-mole this kind [55:46] of behavior out. [55:47] Makes sense, right? [55:48] Cool. [55:49] And then again, I think the fun thing here

### 56:16–56:56（0.7 分钟）

[56:13] people ask all sorts of different questions. [56:16] And so for all sorts of different questions [56:20] across very sort of broad sweeping categories, [56:24] we can just show that like, [56:25] oh, the judge sort of agrees with the human a lot. [56:28] So one of the sort of, [56:29] this table is answering the question of like, [56:32] okay, how much does LM as a judge vary [56:35] with respect to alignment with humans and consistency [56:38] when it's judging coding-related questions [56:41] or math-related questions or extraction-related questions. [56:45] Today, it probably seems quite obvious that like, [56:48] it would generalize well, [56:49] but people weren't as bought into the idea [56:52] of transfer back then, yeah. [56:55] Okay, and then last but not least,

### 58:40–59:02（0.4 分钟）

[58:38] typically want to show that like hey you know like my model is like [58:42] comparable to the state of art and the training paradigm that I've put forth [58:46] is generalizable and it works well for all sorts of different kinds of [58:50] instruction following benchmarks and it's like not over fit to one particular [58:54] thing. Cool okay yeah I guess like a brief excerpt before we end this section

### 59:28–60:00（0.5 分钟）

[59:24] and then compare those scores I think it's there's no at least I haven't seen [59:30] any paper that sort of clearly shows that like one is better than the other [59:34] I think people come up with a lot of these sort of different grading [59:37] paradigms simply to sort of demonstrate that like hey for different types of [59:42] rubrics where you want the model to generate a score versus a preference or [59:46] or whatever, sort of the downstream training objective [59:51] is amenable to ingesting preferences [59:54] presented in a variety of ways. [59:58] Okay, all right. [60:00] So.

### 60:54–63:12（2.3 分钟）

[60:53] And so a nice motivation you can imagine here is, [60:57] you know, you have a language model generate like a Minecraft reproduction or something [61:02] like that. [61:03] And you want to grade like how well it's reproduced Minecraft, right? [61:06] Well, if you want to take Minecraft as its code form as sort of like something that's [61:12] runnable in the browser or whatever, it's very difficult to kind of just like dump the [61:17] whole thing into sort of the language model's context window and just ask for an answer, [61:21] right? [61:22] And so, in the same way that language models are sort of agents when they come to solving [61:26] the problem, why not make language models agents when they go about grading the problem, right? [61:31] And so for something like game development, you can imagine that's like super well motivated. [61:36] The language model is actually able to like click different buttons and go to different screens, [61:41] make sure that the button works, make sure that the screen and sort of the aesthetics of it look [61:45] good and that like, you know, if you do different button combinations or something that things are [61:49] working, right? And that's just for games. You can imagine sort of a lot of digital [61:53] artifacts where language model as an agent is like a very very effective [61:59] grading paradigm. So a couple things that we'll kind of look at which are a [62:05] little bit different from the prior questions that were addressed is A, so [62:11] can a language model tell whether an agent's trajectory succeeded? So the [62:15] first thing is like okay switch out sort of like a summary or something like …（另有 13 句）

### 63:38–65:06（1.5 分钟）

[63:37] So one way you could go about it would be like, [63:40] okay, well, I have the Airbnb source code, [63:43] the model generates the source code, [63:45] I can write a bunch of unit tests, [63:47] generate it against sort of the reference [63:49] Airbnb source code, [63:50] and then I can sort of run the model solution [63:52] against that set of tests created [63:56] based on the reference, right? [63:58] And that would work. [63:59] Problem is that we don't have Airbnb source code. [64:02] We can just sort of see only sort of the website [64:07] and sort of the public facing artifact, right? [64:09] And so with Web Voyager, what they say is like, [64:12] all right, maybe instead of requiring the source code, [64:15] the way to sort of overcome this [64:17] is you have a language model, [64:19] or in this case, you have a user sort of send query, [64:22] return query, whatever the case may be, [64:24] the model can do sort of like a random walk on the website, …（另有 12 句）

### 65:30–66:02（0.5 分钟）

[65:29] beautiful soup or whatever, you create, [65:32] take the website, you ingest it, [65:34] sort of expose the things that are clickable [65:37] along with sort of the screenshot itself, [65:39] and you make it possible for the agent [65:41] to kind of navigate around, right? [65:43] So save screenshots of the agent's navigation [65:45] where it clicked and it went from this website [65:47] to this one to this one, [65:48] and then have a judge model take a look [65:50] at the trajectory and the final answer. [65:53] And so this is basically trying to create [65:55] like a language model judge for web-based tasks. [66:00] And then they of course show that it works quite well.

### 66:12–66:58（0.8 分钟）

[66:09] into this paper, if this kind of stuff interests you, [66:12] is that they do some oblations of like, [66:14] okay, when we only give the text to the model. [66:18] Or in this case, like they give all the tools, [66:21] they give all the screenshots, [66:22] they give the whole trajectory, [66:23] like everything it needs for grading. [66:25] And then for sort of a lot of these things, [66:27] they like swap out the model or they only present [66:30] like a subset of this information [66:32] that doesn't include sort of any visual components, [66:34] like how does that affect the grading, right? [66:36] And so generally I think what this speaks to [66:40] is that when you apply a language model [66:43] as agent for grading, it could be, you know, [66:46] it's worth thinking about, like, [66:48] from the rollout of this task, [66:50] which artifacts do you actually wanna give the model [66:52] to ask it to come up with a score for? [66:55] Cool, okay. …（另有 1 句）

### 67:24–69:08（1.7 分钟）

[67:23] Like if you look at OS world, [67:25] all of that verification was human generated. [67:29] In this case, this is kind of more inspecting [67:32] or more asking the question, can a model judge a trajectory [67:35] and use that to improve the agent? [67:37] So it's kind of like, OK, assume the setting where [67:40] you don't have human-written verification anymore. [67:44] Can we just sort of look at the trajectory itself directly [67:47] and skip all of the need to sort of have human annotators [67:52] create unit tests and stuff for the trajectory [67:54] and just have the model come up with, OK, [67:56] it looks like the trajectory failed here. [67:59] We can immediately propagate this as a reward signal [68:02] to make the upstream model perform better. [68:07] So we propose to automatically evaluate user instructions [68:10] and arbitrary agent trajectories with domain [68:15] general neural models as revisiting that reward model [68:18] paradigm that we saw from before. [68:21] And so the rest of it just talks [68:23] about there's kind of two ways they surface the reward. …（另有 13 句）

### 69:36–70:02（0.4 分钟）

[69:33] as successful despite the task ending with an exception. [69:37] So what this paper showed, and this is also [69:40] kind of revealed in some of the coding agent trajectories [69:43] as well, is that models are actually not particularly good [69:47] out of the box at determining, given a trajectory, [69:51] did the model sort of succeed at the task. [69:53] So this kind of judgment against trajectory stuff [69:55] did not work as well as we thought immediately. [70:00] So yeah, we're working a little low on time.

### 72:28–73:00（0.5 分钟）

[72:24] for automated benchmarking of instruction following a follow-up paper [72:29] from Yan Dubois, one of the original members of the Apaka Group, as they found out that [72:35] if you don't constrain the length of the summarization or the length of the model's output, that [72:42] your reward model is going to start sort of training and biasing, like be trained in [72:48] a way where it's like biased towards the length of the completion and longer answers [72:51] are better, right? [72:52] And so this is clearly not something that's good, especially when it comes to something [72:56] like summarization. [72:58] So here they apply sort of like the general sort of high level ideas that like, all right,

### 75:10–75:48（0.6 分钟）

[75:06] simplified way to understand this is that like hey you have a lot of sort of [75:11] like a metric bank and you have sort of varied a very different set of tasks [75:17] that you might grade on then sort of a human population. How do you kind of like [75:21] create sort of more customized metrics for these type of tasks and these type [75:26] of language model grading, oh sorry, and these types of human graders very quickly, so it's [75:31] like customized to like more specific populations of human grading and sort of types of tasks [75:40] and generating judges for those very quickly. [75:42] So anyway, sorry, this is very quick, I know I have like three minutes left, so just to [75:46] get through the rest of this, for the non-determinism, we kind of covered, so we kind of covered

### 76:42–77:48（1.1 分钟）

[76:42] on the right. [76:44] Um, so, so the high level goal here is like you, [76:46] you want a metric that just reports like how often does the model [76:51] at- solve the task at least once. [76:53] Um, the reason we, [76:54] we have these kind of like combinatorics and sort of [76:56] this expected value and all this sort of math around it, [76:59] is to sort of make the calculation of this metric agnostic to order. [77:04] Um, and so like you can read the paper a little bit more specifically, [77:07] but it's basically saying like, okay, [77:09] if we do five rollouts, um, [77:11] and you have a couple numbers, right? [77:13] So five in this case is gonna be N [77:15] and your K is gonna be three. [77:17] Like, okay, let's do like five rollouts. [77:20] What is our pass at three [77:21] given we're doing five rollouts, right? [77:23] And so the idea here is that like your pass at three [77:26] basically means like, hey, if we do three runs, [77:30] like how many times does it pass …（另有 8 句）

### 78:40–79:16（0.6 分钟）

[78:39] So I guess in the homework case, [78:41] you're only gonna sort of create one task, [78:45] but if you created a benchmark [78:46] where you have multiple tasks, right? [78:48] Agent A and Agent B, [78:50] they solve it clearly in very, very different ways. [78:53] If you simply report the average, [78:54] it's gonna look the same, right? [78:56] but if you report pass at K versus pass care at K, [78:59] you'll get very, very different numbers [79:01] for the performance of A and B. [79:03] And so again, at the end of the day, [79:05] depends on the task in terms of which one you report. [79:08] There's not necessarily like a absolutely correct one [79:12] to use, right? [79:13] Cool, okay, so I guess to summarize a little bit [79:16] like with pass at K, you know, like, yeah,

### 79:32–80:02（0.5 分钟）

[79:31] All right, this is the last slide. [79:32] I guess I won't see you guys for the next lecture [79:36] where the next week will kind of talk about agent safety. [79:40] The next lecture we'll have Carlos and Alex [79:43] who are part of the original Sweet Bench team come. [79:46] So we'll do sort of a guest lecture with them on Monday. [79:49] And then I'll see you guys one last time [79:51] for the Coding Agents Lecture after Thanksgiving. [79:54] Thanks everybody. Thanks.
