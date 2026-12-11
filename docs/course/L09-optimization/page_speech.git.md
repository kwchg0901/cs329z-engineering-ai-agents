# L09 优化 · 全页底稿（125 页逐页讲稿）

> Optimization
> 课程：《Agent 工程进阶——Stanford CS329Z 中文改编》｜L09 · 全页底稿 · 逐页讲稿
> 这是**全页底稿**，不是精讲章：每页一张讲义图、讲义原文，以及该页每次出现时的讲稿。
> 页前/页后只取相邻页面之间的空档，分别截断到 20s / 20s；ASR 原样保留，术语与数字需人工复核。
> 后续批注直接写在每页的“本页讲解”之后，不删原始对齐记录。

## 统计

<details>
<summary>展开统计指标</summary>

| 指标 | 值 |
| --- | --- |
| 讲义页数 | 125 |
| 命中页 / 未命中页 | 93 / 32 |
| 页面出现次数 | 119 |
| 剔除的低质量命中 | 15 |
| 无投影时段 | 32 段 / 26.4 分钟 |

</details>

## 页面索引

<details>
<summary>展开页标题索引表</summary>

| 页 | 标题 | 命中 | 首次出现 |
| --- | --- | --- | --- |
| P01 | Optimization | 0 | — |
| P02 | Guest Lecture next Monday! | 0 | — |
| P03 | Quick Poll: Which Prompt is best for PaLM 2-L-IT | 3 | 01:06 |
| P04 | Optimization enables us to specify | 1 | 03:12 |
| P05 | Learning Objectives | 1 | 03:34 |
| P06 | Lecture Overview | 1 | 03:50 |
| P07 | Conditions for Optimization | 0 | — |
| P08 | Three Pillars of AI Systems | 0 | — |
| P09 | Is (Context) Optimization Necessary? | 4 | 05:26 |
| P10 | When to Optimize | 2 | 07:30 |
| P11 | Benefits of Optimization | 1 | 08:56 |
| P12 | Context Optimization | 2 | 10:13 |
| P13 | Fewshot Optimization | 0 | — |
| P14 | Fewshot Prompting | 1 | 10:40 |
| P15 | Fantastically Ordered Prompts and Where to Find Them [Lu et al., 2022] · Try a bunch of prompt orderings on the trainse | 2 | 11:46 |
| P16 | Fantastically Ordered Prompts and Where to Find Them [Lu et al., 2022] · the ending is universally panned | 1 | 14:02 |
| P17 | Fantastically Ordered Prompts and Where to Find Them [Lu et al., 2022] · High Local Entropy | 1 | 15:06 |
| P18 | Fantastically Ordered Prompts and Where to Find Them [Lu et al., 2022] · Using the probing set and measuring entropy ap | 1 | 15:58 |
| P19 | Bootstrap Reasoning | 1 | 17:10 |
| P20 | Bootstrap Reasoning: STaR [Zelikman et al., 2022] | 1 | 18:38 |
| P21 | Bootstrap Reasoning: DSPy [Khattab et al., 2023] | 1 | 19:38 |
| P22 | Bootstrap Reasoning: DSPy [Khattab et al., 2023] | 1 | 20:00 |
| P23 | Reflective Optimization | 1 | 21:58 |
| P24 | Large Language Models as Optimizers [Yang et al., 2024] | 1 | 23:34 |
| P25 | Large Language Models as Optimizers [Yang et al., 2024] | 3 | 24:16 |
| P26 | MIPROv2 [Opsahl-Ong et al., 2024] | 1 | 27:56 |
| P27 | > Bootstrap Fewshot Generation · We run training examples several times to coll | 1 | 28:46 |
| P28 | > Bootstrap Fewshot Generation · def classify_iris(ptl_len, ptl_wid, sep_len, s | 1 | 28:54 |
| P29 | > Bootstrap Fewshot Generation · def classify_iris(ptl_len, ptl_wid, sep_len, s | 0 | — |
| P30 | > Bootstrap Fewshot Generation · def classify_iris(ptl_len, ptl_wid, sep_len, s | 0 | — |
| P31 | > Bootstrap Fewshot Generation · def classify_iris(ptl_len, ptl_wid, sep_len, s | 0 | — |
| P32 | > Bootstrap Fewshot Generation · def classify_iris(ptl_len, ptl_wid, sep_len, s | 0 | — |
| P33 | > Bootstrap Fewshot Generation · def classify_iris(ptl_len, ptl_wid, sep_len, s | 1 | 30:00 |
| P34 | > Bootstrap Fewshot Generation · petal_length: "1.4", | 1 | 30:20 |
| P35 | > Grounded Instruction Proposal with MIPROv2 · We collect several details about your task to  | 1 | 30:38 |
| P36 | > Grounded Instruction Proposal with MIPROv2 · 1. Program-Aware Grounding | 2 | 28:40 |
| P37 | > Grounded Instruction Proposal with MIPROv2 · 1. Program-Aware Grounding | 2 | 30:46 |
| P38 | > Grounded Instruction Proposal with MIPROv2 · 1. Program-Aware Grounding | 1 | 30:56 |
| P39 | > Grounded Instruction Proposal with MIPROv2 · 2. Data-Aware Grounding | 1 | 31:16 |
| P40 | > Grounded Instruction Proposal with MIPROv2 · 2. Data-Aware Grounding | 1 | 31:32 |
| P41 | > Grounded Instruction Proposal with MIPROv2 · def classify_iris(ptl_len, ptl_wid, sep_len, s | 1 | 31:56 |
| P42 | > Grounded Instruction Proposal with MIPROv2 · 3. Successful Bootstrapped Program Traces | 0 | — |
| P43 | > Grounded Instruction Proposal with MIPROv2 · 3. Successful Bootstrapped Program Traces | 0 | — |
| P44 | > Grounded Instruction Proposal with MIPROv2 · 4. Prompting Tips | 1 | 32:24 |
| P45 | > Grounded Instruction Proposal with MIPROv2 · </> Program Summary | 0 | — |
| P46 | > Grounded Instruction Proposal with MIPROv2 · Instructions | 0 | — |
| P47 | > Grounded Instruction Proposal with MIPROv2 · Instructions | 1 | 32:52 |
| P48 | > Optimizing the Combination of Instructions and Demonstrations in · MIPROv2 | 1 | 33:16 |
| P49 | > Optimizing the Combination of Instructions and Demonstrations in · MIPROv2 | 2 | 33:30 |
| P50 | > Optimizing the Combination of Instructions and Demonstrations in · MIPROv2 | 0 | — |
| P51 | > Optimizing the Combination of Instructions and Demonstrations in · MIPROv2 | 0 | — |
| P52 | > Optimizing the Combination of Instructions and Demonstrations in · MIPROv2 | 1 | 34:06 |
| P53 | def classify_iris(ptl_len, ptl_wid, sep_len, sep_wid): | 0 | — |
| P54 | > Optimizing the Combination of Instructions and Demonstrations in · MIPROv2 | 1 | 34:26 |
| P55 | def classify_iris(ptl_len, ptl_wid, sep_len, sep_wid): | 1 | 34:34 |
| P56 | Update beliefs based on mini batch results | 1 | 34:40 |
| P57 | Update beliefs based on mini batch results | 0 | — |
| P58 | Repeat num_batches times, doing a full evaluation every · few iterations | 0 | — |
| P59 | Repeat num_batches times, doing a full evaluation every · few iterations | 0 | — |
| P60 | Repeat num_batches times, doing a full evaluation every · few iterations | 0 | — |
| P61 | Repeat num_batches times, doing a full evaluation every · few iterations | 0 | — |
| P62 | Repeat num_batches times, doing a full evaluation every · few iterations | 0 | — |
| P63 | Example Optimized Module | 0 | — |
| P64 | Feedback Gradients (TextGrad) [Yuksekgonul et al., 2024] | 4 | 37:45 |
| P65 | Genetic Pareto Prompt Evolution (GEPA) [Agrawal et al., 2026] | 4 | 41:33 |
| P66 | GEPA Example: PAPILLON [Siyan et al., 2025] | 1 | 47:10 |
| P67 | GEPA Example | 1 | 48:34 |
| P68 | GEPA Results | 1 | 49:30 |
| P69 | Context Optimization Summary | 1 | 49:58 |
| P70 | Weight Optimization | 0 | — |
| P71 | Supervised Finetuning | 1 | 51:36 |
| P72 | Cross Entropy Loss | 1 | 52:08 |
| P73 | Recall: | 2 | 52:22 |
| P74 | SFT For Agents | 2 | 52:48 |
| P75 | Have a teacher | 1 | 53:32 |
| P76 | OpenThoughts-Agent [Raoof et al., 2026] · Stay tuned for the Agent Data lectures! | 2 | 54:34 |
| P77 | OpenThoughts-Agent [Raoof et al., 2026] · Finetuning on rollouts from a strong teacher h | 1 | 55:46 |
| P78 | FireAct [Chen et al., 2023] | 1 | 56:16 |
| P79 | FireAct [Chen et al., 2023] | 1 | 57:10 |
| P80 | Reinforcement Learning | 0 | — |
| P81 | RL For Agents | 1 | 58:18 |
| P82 | External reward | 1 | 58:54 |
| P83 | （图示页） | 1 | 59:22 |
| P84 | Generate an Output | 1 | 61:24 |
| P85 | 1. Four Models to keep in memory! | 1 | 61:56 |
| P86 | 1. Four Models to keep in memory! · 2. Two Models to train every step! | 1 | 62:20 |
| P87 | 1. Four Models to keep in memory! · 2. Two Models to train every step! | 1 | 62:38 |
| P88 | Generate a Group of | 1 | 62:54 |
| P89 | 1. Three Models to keep in memory! Also “Reward Model” · doesn’t have to be a model. | 1 | 63:24 |
| P90 | 1. Three Models to keep in memory! Also “Reward Model” · doesn’t have to be a model. | 0 | — |
| P91 | 1. Three Models to keep in memory! Also “Reward Model” · doesn’t have to be a model. | 1 | 63:42 |
| P92 | Advantage Calculation | 2 | 63:48 |
| P93 | Expectation over a prompt pulled from our dataset, and a | 2 | 65:29 |
| P94 | Real World Example | 1 | 67:02 |
| P95 | GRPO vs PPO for DeepSeekR1 | 1 | 67:36 |
| P96 | On-Policy Distillation | 1 | 69:42 |
| P97 | It’s handy to get chess coaching on a game you actually | 2 | 69:48 |
| P98 | SFT vs RL vs On Policy Distillation | 2 | 70:46 |
| P99 | SFT vs RL vs On Policy Distillation | 1 | 72:12 |
| P100 | On Policy Distillation Loss | 1 | 72:46 |
| P101 | On Policy Distillation Example | 1 | 72:56 |
| P102 | Real Model Example | 1 | 73:50 |
| P103 | On Policy Distillation Results | 1 | 74:28 |
| P104 | Weight Optimization Summary | 1 | 75:00 |
| P105 | Optimization with Agents | 0 | — |
| P106 | Self Improvement | 0 | — |
| P107 | Darwin Gödel Machine [Zhang et al., 2026] · Select parents to self-modify proportionally t | 1 | 75:50 |
| P108 | Darwin Gödel Machine [Zhang et al., 2026] | 1 | 76:22 |
| P109 | Darwin Gödel Machine [Zhang et al., 2026] · Both the self-improvement (parent modifies its | 1 | 76:46 |
| P110 | Meta-Harness | 1 | 77:20 |
| P111 | Meta-Harness | 1 | 77:30 |
| P112 | Auto Research (Optimize Anything) | 1 | 77:42 |
| P113 | Auto-Research | 1 | 77:48 |
| P114 | Auto-Research Prompt | 0 | — |
| P115 | Auto-Research | 1 | 78:12 |
| P116 | Optimization with Agents Summary | 1 | 78:38 |
| P117 | Which Strategy to Use | 0 | — |
| P118 | BetterTogether [Soylu et al., 2024] | 1 | 78:56 |
| P119 | GEPA [Agrawal et al., 2026] | 1 | 79:14 |
| P120 | OpenThoughts-Agent [Raoof et al., 2026] · Weight optimization is more data hungry, but c | 1 | 79:28 |
| P121 | Reasons to use context optimization | 1 | 79:36 |
| P122 | Reasons to use weight optimization | 1 | 79:58 |
| P123 | Summary | 0 | — |
| P124 | Summary | 1 | 80:22 |
| P125 | Guest Lecture next Monday! | 0 | — |

</details>

## 逐页对照

### P01 — Optimization

页面图：`slides/p001.png`（本地）｜飞书图文版 P001

> 讲义文字（节选）：Optimization Diyi Yang, Michael Ryan, John Yang CS329Z: Engineering AI Agents

- 视频中**未稳定命中**该页，讲义文字（节选）：Optimization Diyi Yang, Michael Ryan, John Yang CS329Z: Engineering AI Agents

### P02 — Guest Lecture next Monday!

页面图：`slides/p002.png`（本地）｜飞书图文版 P002

> 讲义文字（节选）：CS329Z: Engineering AI Agents • Guest Lecture next Monday!  • Homework 2 releases next Monday.  • Homework 1 due next Friday, Midway report is the following week. Announcements

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents • Guest Lecture next Monday!  • Homework 2 releases next Monday.  • Homework 1 due next Friday, Midway report is the following week. Announcements

### P03 — Quick Poll: Which Prompt is best for PaLM 2-L-IT

页面图：`slides/p003.png`（本地）｜飞书图文版 P003

> 讲义文字（节选）：CS329Z: Engineering AI Agents Quick Poll: Which Prompt is best for PaLM 2-L-IT A B C [Math Problem]  Let’s think step by step. [Math Problem]  Take a deep breath and work on  this problem step-by-step. [Math Problem]  Let’s combine our numerical  command and clear thinking to quickly and  accurately

**出现 1 · 01:06–01:30**（文本对齐）

- **本页讲解**：[01:04] I do my presentations in Keynote. [01:06] So Codex went and reverse engineered [01:08] how Keynote stores the data for your presentations [01:12] and wrote code that was able to convert it [01:14] to the format of slides that we use for this class. [01:17] So you can kind of keep an eye out and see if you notice. [01:20] But I guess it was very impressive to me [01:22] that Codex was able to reverse engineer Keynote's file [01:24] structure. [01:26] Anyway, let's get started. [01:27] So we're going to start with a quick poll.
- **页前语境**：[00:46] I have some slides you'll notice that come from a talk that I gave for one of [00:50] the papers that I'm presenting, but the format was completely different. [00:54] And so I was like, oh, I was talking to Dee and I was like, do you think it's [00:57] okay that the format is going to change mid presentation? And she's like, [01:00] why don't you just give this to Codex? So Codex went and reverse engineered.
- **页后语境**：[01:30] This is an interactive activity. [01:32] And there is a correct answer, but no shame [01:35] if you get the wrong answer, because this [01:36] is the point of the activity. [01:38] So the poll is going to be, which prompt [01:40] is the best for POM2L instruction tuned? [01:44] So this is an old Google model. [01:46] I specified the model just in case [01:47] that updates your belief on which prompt is the best, [01:50] because it is model specific.

**出现 2 · 01:30–02:10**（置信距离 6）

- **本页讲解**：[01:27] So we're going to start with a quick poll. [01:30] This is an interactive activity. [01:32] And there is a correct answer, but no shame [01:35] if you get the wrong answer, because this [01:36] is the point of the activity. [01:38] So the poll is going to be, which prompt [01:40] is the best for POM2L instruction tuned? [01:44] So this is an old Google model. [01:46] I specified the model just in case [01:47] that updates your belief on which prompt is the best, [01:50] because it is model specific. [01:52] But we have three options here. …（另有 5 句）
- **页前语境**：[01:08] how Keynote stores the data for your presentations [01:12] and wrote code that was able to convert it [01:14] to the format of slides that we use for this class. [01:17] So you can kind of keep an eye out and see if you notice. [01:20] But I guess it was very impressive to me [01:22] that Codex was able to reverse engineer Keynote's file [01:24] structure. [01:26] Anyway, let's get started.
- **页后语境**：[02:11] So let's do a show of hands. [02:13] And again, there is a correct answer, [02:15] but there's going to be no shame if you get it wrong. [02:17] So raise your hand if you think it's A. All right. [02:20] We've got maybe roughly a third of the class. [02:24] How about raise your hand if you think it's B? [02:27] OK, this is pretty even. [02:28] I would say maybe another third. [02:30] And then how about C?

**出现 3 · 02:38–02:48**（置信距离 7）

- **本页讲解**：[02:37] The correct answer is actually the second one. [02:40] Take a deep breath and work on this problem step by step, [02:44] which I think was probably a bit unintuitive. [02:46] I know some of you did get it correct, [02:47] but there isn't really a clear reason
- **页前语境**：[02:17] So raise your hand if you think it's A. All right. [02:20] We've got maybe roughly a third of the class. [02:24] How about raise your hand if you think it's B? [02:27] OK, this is pretty even. [02:28] I would say maybe another third. [02:30] And then how about C? [02:31] Who thinks it's C? [02:32] And obviously, that should be a third, too. [02:34] So good, I'm glad everyone participated. [02:36] We summed to one.
- **页后语境**：[02:50] that you'd expect this prompt to be better than another. [02:53] Now, we'll talk a little bit about how [02:55] prompt engineering is changing, because models [02:57] are getting better. [02:58] But I think the interesting motiva- [03:00] here is you wouldn't really know a priority that one prompt is going to be [03:04] better than another so what we have to do is set up evals and run these prompts

### P04 — Optimization enables us to specify

页面图：`slides/p004.png`（本地）｜飞书图文版 P004

> 讲义文字（节选）：CS329Z: Engineering AI Agents Optimization enables us to specify  intent through data and evals and  improve our system.  Today we will break down  common optimization algorithms  and when to use them.

**出现 1 · 03:12–03:34**（置信距离 7）

- **本页讲解**：[03:11] optimization. So optimization enables us to specify intent through data and evals [03:17] which allow us to improve our system and this is opposed to how you would [03:22] normally specify intent through actually how you build the system or how you [03:26] you write up prompts for different components in your system. [03:30] And today we're going to break down common optimization algorithms [03:33] and when to use each of them.
- **页前语境**：[02:50] that you'd expect this prompt to be better than another. [02:53] Now, we'll talk a little bit about how [02:55] prompt engineering is changing, because models [02:57] are getting better. [02:58] But I think the interesting motiva- [03:00] here is you wouldn't really know a priority that one prompt is going to be [03:04] better than another so what we have to do is set up evals and run these prompts [03:09] and see which one actually works the best and this is the whole idea of
- **页后语境**：（无）

### P05 — Learning Objectives

页面图：`slides/p005.png`（本地）｜飞书图文版 P005

> 讲义文字（节选）：CS329Z: Engineering AI Agents Learning Objectives • Identify when to use optimization for AI systems.  • Describe various common context/weight optimization algorithms.  • Differentiate times to use each optimization strategy.

**出现 1 · 03:34–03:50**（置信距离 2）

- **本页讲解**：[03:33] and when to use each of them. [03:34] So the learning objectives for today [03:36] are to identify when to use optimization for AI systems, [03:41] describe various common context and weight optimization [03:44] algorithms, and differentiate times [03:47] to use each optimization strategy. [03:50] So the way we're going to go about this,
- **页前语境**：（无）
- **页后语境**：（无）

### P06 — Lecture Overview

页面图：`slides/p006.png`（本地）｜飞书图文版 P006

> 讲义文字（节选）：CS329Z: Engineering AI Agents Lecture Overview • Conditions for Optimization (5 minutes)  • Context Optimization (25 minutes)  • Weight Optimization (25 minutes)  • Optimization with Agents (10 minutes)  • Which Strategy to Use (10 minutes)

**出现 1 · 03:50–04:22**（置信距离 6）

- **本页讲解**：[03:50] So the way we're going to go about this, [03:52] here's our lecture overview for today. [03:54] We're going to start with a brief section about what conditions [03:56] do you need to optimize an AI system. [03:58] Then we'll talk about context optimization [04:01] for a bulk of the class and weight optimization. [04:04] So different prompt optimization algorithms [04:06] and then different RL and distillation algorithms. [04:10] Then we will talk about optimization with agents, [04:13] so using agents as your engine for optimization. [04:16] And then finally, we'll have a brief discussion [04:18] of which strategy should you use in practice, …（另有 1 句）
- **页前语境**：（无）
- **页后语境**：[04:23] So any questions before we dive into the conditions [04:25] for optimization? [04:31] No questions? [04:32] OK. [04:33] So then first, conditions for optimization. [04:35] So I'm going to pull up a slide that we have talked about before, [04:38] which is these three pillars of AI systems. [04:41] And so we have the data.

### P07 — Conditions for Optimization

页面图：`slides/p007.png`（本地）｜飞书图文版 P007

> 讲义文字（节选）：CS329Z: Engineering AI Agents Conditions for Optimization Conditions Context/Prompt Weights Which to Use? Agents

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Conditions for Optimization Conditions Context/Prompt Weights Which to Use? Agents

### P08 — Three Pillars of AI Systems

页面图：`slides/p008.png`（本地）｜飞书图文版 P008

> 讲义文字（节选）：CS329Z: Engineering AI Agents Three Pillars of AI Systems Data • Training Data  • Rollouts  • Demonstrations  • Human Feedback  • … System or  Model • Language Model  • Compound AI  System /  Workflow  • Agentic System  • … Evaluation +  Metric • Pass Rate  • Exact Match  • LLM Judge  • Cost/Latency

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Three Pillars of AI Systems Data • Training Data  • Rollouts  • Demonstrations  • Human Feedback  • … System or  Model • Language Model  • Compound AI

### P09 — Is (Context) Optimization Necessary?

页面图：`slides/p009.png`（本地）｜飞书图文版 P009

> 讲义文字（节选）：CS329Z: Engineering AI Agents Is (Context) Optimization Necessary? • Do we really need to fiddle with prompts anymore?  • Aren’t models going to just get better with scale?  • Optimization is useful for LAST MILE adaptation.  • Once we know your exact setting we can adapt to it.  • Models offer a gr

**出现 1 · 05:26–05:40**（置信距离 0）

- **本页讲解**：[05:25] is context optimization necessary today? [05:29] I think it's a good question. [05:31] So the questions, as it's usually asked, [05:34] is like, do we really need to fiddle with prompts anymore? [05:36] Or aren't models just going to get better with scale? [05:39] I think the answer to these questions
- **页前语境**：[05:04] And so if we have all of these things, [05:06] these are the necessary components [05:08] to optimize an AI system. [05:10] You need all three. [05:11] You need to first build your system, [05:12] collect data that you're going to use to optimize the system, [05:15] and have some way of measuring the impact of your optimization. [05:18] I think a question that comes up a lot, [05:21] especially when I talk about some of the prompt optimization [05:24] work I've done in the past is like,
- **页后语境**：[05:42] is actually less about fiddling with prompts. [05:44] So no, maybe we don't need to fiddle with prompts. [05:46] And yes, models are going to get better with scale. [05:48] But context optimization is actually about more [05:51] than prompt optimization. [05:52] So I know that my motivating example a second ago was telling the language model [05:56] to breathe, but we're going to talk about some more serious cases in a bit.

**出现 2 · 06:00–06:08**（置信距离 1）

- **本页讲解**：[05:56] to breathe, but we're going to talk about some more serious cases in a bit. [06:00] But really, the reason you want to use context optimization is that it's useful for last-mile [06:06] adaptation. [06:07] So what do I mean by that? [06:08] Well, the companies are going to get the model to be as good as they can at every general
- **页前语境**：[05:39] I think the answer to these questions [05:42] is actually less about fiddling with prompts. [05:44] So no, maybe we don't need to fiddle with prompts. [05:46] And yes, models are going to get better with scale. [05:48] But context optimization is actually about more [05:51] than prompt optimization. [05:52] So I know that my motivating example a second ago was telling the language model
- **页后语境**：[06:13] task. [06:14] But at the end of the day, when you're building a system that has to fit a specific purpose [06:19] and solve a specific problem, there's this last little bit of adaptation that needs [06:23] to happen to make the model really good at exactly what you're trying to do. [06:27] And the way you can actually do this last mile adaptation, there's several ways.

**出现 3 · 06:08–06:38**（文本对齐）

- **本页讲解**：[06:07] So what do I mean by that? [06:08] Well, the companies are going to get the model to be as good as they can at every general [06:13] task. [06:14] But at the end of the day, when you're building a system that has to fit a specific purpose [06:19] and solve a specific problem, there's this last little bit of adaptation that needs [06:23] to happen to make the model really good at exactly what you're trying to do. [06:27] And the way you can actually do this last mile adaptation, there's several ways. [06:31] I mean, we'll talk about context and weights. [06:33] I mean, you could really, really design your system very, very carefully specify every
- **页前语境**：[05:46] And yes, models are going to get better with scale. [05:48] But context optimization is actually about more [05:51] than prompt optimization. [05:52] So I know that my motivating example a second ago was telling the language model [05:56] to breathe, but we're going to talk about some more serious cases in a bit. [06:00] But really, the reason you want to use context optimization is that it's useful for last-mile [06:06] adaptation.
- **页后语境**：[06:38] single bit of your intent in the prompt or other components of the system to make this [06:43] happen. [06:45] And that's like one way to do last mile adaptation. [06:47] But another way to do last mile adaptation is that you can set up an eval and say,

**出现 4 · 06:50–07:02**（置信距离 1）

- **本页讲解**：[06:47] But another way to do last mile adaptation is that you can set up an eval and say, [06:52] if I can score 100% on this, I will feel that my system really understands what I'm [06:56] I'm trying to accomplish. [06:58] And then you can optimize your system to score well on the eval. [07:01] So I think this is a reason why you'd
- **页前语境**：[06:38] single bit of your intent in the prompt or other components of the system to make this [06:43] happen. [06:45] And that's like one way to do last mile adaptation.
- **页后语境**：[07:03] want to use context optimization. [07:05] Prompt optimization, I'm calling it context optimization, [07:08] because I do think prompt optimization calls to mind things [07:10] like fiddling with the exact wording of things. [07:13] And that is less necessary with language models today. [07:16] They're getting very, very good. [07:17] But context optimization, I believe, [07:19] is something that's here to stay. [07:21] So any questions about is this necessary?

### P10 — When to Optimize

页面图：`slides/p010.png`（本地）｜飞书图文版 P010

> 讲义文字（节选）：CS329Z: Engineering AI Agents When to Optimize • You have data and evals that suit your  particular domain.  • Examples and feedback can communicate  requirements that are difficult to express  completely in a prompt/system  • Sometimes proper evals convey intent better  and you can tune the system 

**出现 1 · 07:30–07:46**（置信距离 4）

- **本页讲解**：[07:28] then let's talk about when to optimize. [07:30] So you should optimize when you have data and evals [07:33] for your particular domain. [07:35] And the examples and feedback can communicate the requirements that [07:38] would otherwise be difficult to specify in the prompt [07:42] or the way you've architected the system. [07:44] So I think an example that you might recall
- **页前语境**：[07:08] because I do think prompt optimization calls to mind things [07:10] like fiddling with the exact wording of things. [07:13] And that is less necessary with language models today. [07:16] They're getting very, very good. [07:17] But context optimization, I believe, [07:19] is something that's here to stay. [07:21] So any questions about is this necessary?
- **页后语境**：[07:47] is we had the email parsing instance where [07:51] we were trying to get the date and time of calendar [07:54] events from emails so we could add them to our calendar. [07:57] And I think something that was nice about that [07:59] is we were able to write a very simple prompt, extract the date and time. [08:02] But there was more in our intent than was specified [08:06] in what we actually wrote there.

**出现 2 · 08:36–08:56**（置信距离 5）

- **本页讲解**：[08:34] of your intent and put that into the system. [08:37] So sometimes proper evals convey your intent better than you [08:43] could actually have written. [08:44] And then you can tune the system to fit these evals. [08:48] And then if the system has many complex components that [08:51] are difficult to tune manually, it's [08:52] also a reason to use automatic optimization. [08:56] And so what are some of the benefits of optimization?
- **页前语境**：[08:13] that we could parse to actually run this and send it off to the Calendar app. [08:19] We cared that if there were multiple events, that that was handled somehow. [08:23] And there was ways that we were not writing this [08:26] into our exact specification. [08:28] So this is an instance of where context optimization can [08:31] be useful, because we can learn the underlying hidden parts
- **页后语境**：（无）

### P11 — Benefits of Optimization

页面图：`slides/p011.png`（本地）｜飞书图文版 P011

> 讲义文字（节选）：CS329Z: Engineering AI Agents Benefits of Optimization • Greater reliability: Reduce recurring errors and  improve consistency across tasks.  • Domain adaptation: Improve performance on  specialized tasks, workflows, and requirements.  • Lower cost and latency: Maintain quality with smaller  models,

**出现 1 · 08:56–09:50**（置信距离 2）

- **本页讲解**：[08:56] And so what are some of the benefits of optimization? [08:59] The system appreciates. [09:00] greater reliability. [09:02] So if you can optimize your system on some evals, [09:05] you might be able to, one of the metrics you can optimize for [09:08] is reliability and making sure that your system behaves [09:11] the same way every time. [09:12] Domain adaptation, we've kind of already talked about this, [09:15] but you can specialize your system. [09:17] Lower cost and latency, this is in particular something [09:20] that you could see with, I think actually, back [09:23] to that email example, we showed …（另有 9 句）
- **页前语境**：（无）
- **页后语境**：[09:50] we build our whole calendar tracking application with GPT 5.4 [09:56] And then GPT 6.1 comes out next, or someday GPT 7 [10:01] is going to come out. [10:02] And we care that our system still [10:04] works with the new models. [10:05] Then we can re-optimize the system. [10:07] If we've set up good evals, we can re-optimize [10:10] when a new model comes out.

### P12 — Context Optimization

页面图：`slides/p012.png`（本地）｜飞书图文版 P012

> 讲义文字（节选）：CS329Z: Engineering AI Agents Context Optimization Conditions Context/Prompt Weights Which to Use? Agents

**出现 1 · 10:13–10:35**（文本对齐）

- **本页讲解**：[10:13] we can at every generation. [10:15] So any questions about the conditions for when [10:19] to optimize? [10:20] Otherwise, we'll jump into some context optimization algorithms. [10:26] Cool. [10:27] All right, let's talk first about, so I'm [10:30] going to break context optimization into a few key approaches.
- **页前语境**：[09:50] we build our whole calendar tracking application with GPT 5.4 [09:56] And then GPT 6.1 comes out next, or someday GPT 7 [10:01] is going to come out. [10:02] And we care that our system still [10:04] works with the new models. [10:05] Then we can re-optimize the system. [10:07] If we've set up good evals, we can re-optimize [10:10] when a new model comes out. [10:11] And ideally, we're just getting the best performance
- **页后语境**：[10:35] The first one we're going to talk about is few-shot optimization. [10:39] So to recall what few-shot prompting is,

**出现 2 · 10:30–10:36**（置信距离 6）

- **本页讲解**：[10:30] going to break context optimization into a few key approaches. [10:35] The first one we're going to talk about is few-shot optimization.
- **页前语境**：[10:10] when a new model comes out. [10:11] And ideally, we're just getting the best performance [10:13] we can at every generation. [10:15] So any questions about the conditions for when [10:19] to optimize? [10:20] Otherwise, we'll jump into some context optimization algorithms. [10:26] Cool. [10:27] All right, let's talk first about, so I'm
- **页后语境**：[10:39] So to recall what few-shot prompting is,

### P13 — Fewshot Optimization

页面图：`slides/p013.png`（本地）｜飞书图文版 P013

> 讲义文字（节选）：CS329Z: Engineering AI Agents Fewshot Optimization

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Fewshot Optimization

### P14 — Fewshot Prompting

页面图：`slides/p014.png`（本地）｜飞书图文版 P014

> 讲义文字（节选）：CS329Z: Engineering AI Agents Fewshot Prompting Image Credit: https://arxiv.org/pdf/2005.14165

**出现 1 · 10:40–11:30**（置信距离 7）

- **本页讲解**：[10:39] So to recall what few-shot prompting is, [10:43] so this is somewhat classic work at this point [10:46] when some of the original GPT models were coming out. [10:50] There's this paper that large language models are few-shot learners. [10:53] And what does that mean? [10:54] Well, you can give several examples of how [10:56] to solve your task in a prompt. [10:58] And this will help the model get better at solving your prompt [11:02] or following your prompt. [11:03] So in addition to a task description, [11:06] such as translate English to French, [11:08] you can show a few examples of your task. …（另有 8 句）
- **页前语境**：[10:35] The first one we're going to talk about is few-shot optimization.
- **页后语境**：[11:30] And then ideally, when we give a new example, [11:32] the model will be better at understanding [11:34] what we're trying to do here. [11:36] And so the first paper I want to talk about [11:38] for a few-shot optimization, just kind [11:40] of to motivate some of the methods, [11:42] but I don't know if this is strictly necessary anymore, [11:45] is fantastically ordered prompts and where to find them.

### P15 — Fantastically Ordered Prompts and Where to Find Them [Lu et al., 2022] · Try a bunch of prompt orderings on the trainse

页面图：`slides/p015.png`（本地）｜飞书图文版 P015

> 讲义文字（节选）：CS329Z: Engineering AI Agents Fantastically Ordered Prompts and Where to Find Them [Lu et al., 2022] Image Credit: https://arxiv.org/pdf/2005.14165 Try a bunch of prompt orderings on the trainset and measure how this changes labels on  the probing set.  Interestingly we throw ignore the ground truth

**出现 1 · 11:46–13:52**（置信距离 2）

- **本页讲解**：[11:45] is fantastically ordered prompts and where to find them. [11:48] So this was a paper in 2022. [11:50] I won some awards. [11:51] It was a very, very well-received paper. [11:54] The idea was the authors had found this problem, which is [11:57] when you have few-shot examples that you want to put [11:59] in the prompt. [12:00] ordering, the model is actually very sensitive to the ordering that you put [12:03] it in. And so they wanted to find what is the best fantastically ordered prompt [12:09] and how do you find that. So the way that they set up this task here is this [12:15] is like a sentiment classification task and so they have these movie reviews and [12:22] so it has an example here, has a way of seeping into your consciousness which …（另有 34 句）
- **页前语境**：[11:27] So we do have all of these examples. [11:30] And then ideally, when we give a new example, [11:32] the model will be better at understanding [11:34] what we're trying to do here. [11:36] And so the first paper I want to talk about [11:38] for a few-shot optimization, just kind [11:40] of to motivate some of the methods, [11:42] but I don't know if this is strictly necessary anymore,
- **页后语境**：[13:55] of permuting the order and then running it on a probing set? [14:01] Cool. [14:02] So then here is what the global entropy is measuring.

**出现 2 · 17:26–17:42**（置信距离 4）

- **本页讲解**：[17:25] So we have labels, potentially, for in the probing set. [17:29] The ending is universally panned, gets a 0. [17:32] And so we know that, but we don't have a chain of thought reasoning of like, [17:35] well, panned is a negative term. [17:37] So clearly, people don't like this movie. [17:39] So then I'm going to say it's a negative sentiment.
- **页前语境**：[17:20] So I just showed you those examples of the movie probing set.
- **页后语境**：[17:42] And so we want to be able to get this chain of thought reasoning somehow, [17:48] even when we have unlabeled or unreasoning labeled examples. [17:52] We don't have reasoning for them. [17:53] So one paper that does this is a paper called STAR. [17:57] And so the idea is we can rejection sample our way to. [18:00] mining reasoning traces. [18:02] So they start with a question that they give to a large

### P16 — Fantastically Ordered Prompts and Where to Find Them [Lu et al., 2022] · the ending is universally panned

页面图：`slides/p016.png`（本地）｜飞书图文版 P016

> 讲义文字（节选）：CS329Z: Engineering AI Agents Fantastically Ordered Prompts and Where to Find Them [Lu et al., 2022] the ending is universally panned features multiple endings nice movie quite hard to sit through 0 0 1 1 High Global Entropy the ending is universally panned features multiple endings nice movie quite

**出现 1 · 14:02–15:06**（置信距离 0）

- **本页讲解**：[14:02] So then here is what the global entropy is measuring. [14:07] So the actual math behind it, I'm [14:11] not going to assume you understand or not, [14:14] but I'm going to show you an example. [14:16] So this is an example of a sequence from the probing set [14:20] that would get high global entropy. [14:22] because the entropy is measuring something [14:24] about the compressibility of the distribution. [14:26] And so we say the ending is universally panned, [14:29] get a 0, features multiple endings, we get a 1, [14:32] hard to sit through, get a 0, nice movie, gets a 1. [14:35] You can see there's a distribution of scores here, …（另有 11 句）
- **页前语境**：[13:51] But any questions about what the method is here [13:55] of permuting the order and then running it on a probing set? [14:01] Cool.
- **页后语境**：（无）

### P17 — Fantastically Ordered Prompts and Where to Find Them [Lu et al., 2022] · High Local Entropy

页面图：`slides/p017.png`（本地）｜飞书图文版 P017

> 讲义文字（节选）：CS329Z: Engineering AI Agents Fantastically Ordered Prompts and Where to Find Them [Lu et al., 2022] High Local Entropy Low Local Entropy 0 1 the ending is universally panned the ending is universally panned 0 1 Average over probe set logprobs logprobs

**出现 1 · 15:06–15:40**（置信距离 2）

- **本页讲解**：[15:06] The other metric they have is local entropy. [15:09] And so this is actually for a particular output. [15:11] They do average over the outputs. [15:12] But for a particular output, we can [15:14] look at the log-probs of the model. [15:16] And so if you remember back to my large language model lecture, [15:19] we talked about how the model outputs a probability of each token. [15:22] And so we look at the log-probs of outputting 0 and 1 [15:24] for the ending is universally panned. [15:27] And so here, the logprobs are pretty uniform between the two. [15:32] So this is considered high local entropy. [15:34] And then if the model is very confident about one answer …（另有 2 句）
- **页前语境**：（无）
- **页后语境**：[15:41] be good to have low local entropy because the model is just [15:45] confident if it's an obvious example. [15:46] But their idea is over the whole probing set, [15:49] you want to have somewhat high local entropy [15:51] because it means the model is kind of considering the options [15:54] and it's less obvious. [15:55] So at least that's the intuition. [15:57] Although when we look at the results,

### P18 — Fantastically Ordered Prompts and Where to Find Them [Lu et al., 2022] · Using the probing set and measuring entropy ap

页面图：`slides/p018.png`（本地）｜飞书图文版 P018

> 讲义文字（节选）：CS329Z: Engineering AI Agents Fantastically Ordered Prompts and Where to Find Them [Lu et al., 2022] Image Credit: https://arxiv.org/pdf/2005.14165 Using the probing set and measuring entropy approaches the oracle ordering accuracy  (trying every ordering to find the best on the devset)

**出现 1 · 15:58–16:54**（置信距离 3）

- **本页讲解**：[15:57] Although when we look at the results, [15:58] I do think global entropy tends to be the better way of deciding [16:02] the prompt ordering. [16:03] But here are the results for GPT-3, 2.7b, and 175b. [16:09] I think I don't remember the names of the models, [16:11] but this is back when we were calling them DaVinci, Ada, [16:14] Babbage, all of this. [16:15] But these are roughly approximations of the model [16:18] size. [16:19] And so you could see on all of these data sets [16:21] when they did this search, Oracle [16:23] is if you actually looked at how it scored on the dev set. …（另有 12 句）
- **页前语境**：[15:39] And so on a single example, it might [15:41] be good to have low local entropy because the model is just [15:45] confident if it's an obvious example. [15:46] But their idea is over the whole probing set, [15:49] you want to have somewhat high local entropy [15:51] because it means the model is kind of considering the options [15:54] and it's less obvious. [15:55] So at least that's the intuition.
- **页后语境**：[16:56] and measure the ordering accuracy. [16:59] Any questions about that? [17:00] I think the main thing to understand [17:01] is this motivation of like trying a bunch of things [17:04] in the prompt and seeing how it affects the outcome. [17:09] Cool, then let's talk about bootstrap reasoning.

### P19 — Bootstrap Reasoning

页面图：`slides/p019.png`（本地）｜飞书图文版 P019

> 讲义文字（节选）：CS329Z: Engineering AI Agents Bootstrap Reasoning Image Credit: https://arxiv.org/pdf/2201.11903 We know Chain of Thought Reasoning is important… but labeled examples  for few shot often do not come with reasoning.

**出现 1 · 17:10–17:22**（置信距离 1）

- **本页讲解**：[17:09] Cool, then let's talk about bootstrap reasoning. [17:12] So we know this is another thing to recall. [17:15] Chain of thought prompting is important, [17:17] but often these labeled few shot examples [17:18] don't contain reasoning. [17:20] So I just showed you those examples of the movie probing set.
- **页前语境**：[16:54] So the idea was just use the probing set [16:56] and measure the ordering accuracy. [16:59] Any questions about that? [17:00] I think the main thing to understand [17:01] is this motivation of like trying a bunch of things [17:04] in the prompt and seeing how it affects the outcome.
- **页后语境**：[17:25] So we have labels, potentially, for in the probing set.

### P20 — Bootstrap Reasoning: STaR [Zelikman et al., 2022]

页面图：`slides/p020.png`（本地）｜飞书图文版 P020

> 讲义文字（节选）：CS329Z: Engineering AI Agents Bootstrap Reasoning: STaR [Zelikman et al., 2022] Image Credit: https://arxiv.org/pdf/2203.14465 We can rejection sample our way to mining reasoning traces

**出现 1 · 18:38–19:12**（置信距离 5）

- **本页讲解**：[18:38] If we get a wrong answer, we give it a hint, [18:40] which in this paper, what they do is they actually just [18:43] say next to the correct answer. [18:45] They say, hint, this is correct. [18:47] And then they have to generate the reasoning for that. [18:50] And then it should definitely get the correct answer. [18:52] Otherwise, you're working with a really stupid model. [18:55] And then they use that as training examples. [18:58] And then they fine-tune the model on that. [19:00] And so the actual key thing I wanted to talk about here [19:04] is the idea. [19:05] So there's fine-tuning in this method, right? …（另有 3 句）
- **页前语境**：[18:17] because panned is bad. [18:19] And so I'm going to say negative. [18:20] So we produce that. [18:22] Here's another example. [18:23] What can be used to carry a small dog? [18:25] We give it some choices, and it gives us a multiple [18:27] choice answer. [18:29] So then if we get it correct, we get question, rationale, answer [18:33] as like a training example. [18:34] And we can use that to fine tune the language model.
- **页后语境**：[19:13] And we don't even need to fine-tune. [19:14] We can do context optimization. [19:16] So this comes from the DSPI paper itself in 2023. [19:22] But the idea was we just run the input [19:25] through the model or like LM system, we generate reasoning and output. [19:30] And then we test it on a metric. [19:32] If we score well, we keep this as an example.

### P21 — Bootstrap Reasoning: DSPy [Khattab et al., 2023]

页面图：`slides/p021.png`（本地）｜飞书图文版 P021

> 讲义文字（节选）：CS329Z: Engineering AI Agents Bootstrap Reasoning: DSPy [Khattab et al., 2023] We don’t even need to fine-tune; just rejection sample successful reasoning. Input Model Reasoning Output Metric Input Model Reasoning Output Metric Keep Discard Then try out  combinations on  the devset to  find best  pe

**出现 1 · 19:38–19:44**（置信距离 4）

- **本页讲解**：[19:35] And then we can run another input through, score poorly, then we discard it. [19:40] And then what we do is just try out different combinations on the dev set. [19:44] So we have all of these examples that we saved.
- **页前语境**：[19:16] So this comes from the DSPI paper itself in 2023. [19:22] But the idea was we just run the input [19:25] through the model or like LM system, we generate reasoning and output. [19:30] And then we test it on a metric. [19:32] If we score well, we keep this as an example.
- **页后语境**：[19:46] We throw them into the context of the model [19:48] and see how does it score on our dev set. [19:50] If this combination scores well, then this [19:52] This is maybe a good optimized few-shot prompt set. [19:55] Otherwise, we just keep randomly sampling and trying again. [19:59] And so this is called Bootstrap Random Search.

### P22 — Bootstrap Reasoning: DSPy [Khattab et al., 2023]

页面图：`slides/p022.png`（本地）｜飞书图文版 P022

> 讲义文字（节选）：CS329Z: Engineering AI Agents Bootstrap Reasoning: DSPy [Khattab et al., 2023] Image Credit: https://aclanthology.org/2024.emnlp-main.525.pdf Table Credit: https://arxiv.org/pdf/2310.03714 Bootstrapping Reasoning/Outputs and then  randomly searching on the trainset can be better  than providing huma

**出现 1 · 20:00–21:04**（置信距离 4）

- **本页讲解**：[19:59] And so this is called Bootstrap Random Search. [20:04] So basically, this is a way of representing what I just [20:08] described. [20:08] We run the data through the system several times. [20:11] We find which ones score well, and we keep those. [20:15] And then we just take these as examples, [20:17] and we slot them into our system, test it over the Dev Set search [20:20] combinations of these, and then see which one scores the best. [20:23] And if I look at the results from the DSPI paper, [20:27] you can see that this bootstrap method tends [20:31] to be best performing over, like for example, [20:34] few shot here is just take the labeled no reasoning type things …（另有 12 句）
- **页前语境**：[19:44] So we have all of these examples that we saved. [19:46] We throw them into the context of the model [19:48] and see how does it score on our dev set. [19:50] If this combination scores well, then this [19:52] This is maybe a good optimized few-shot prompt set. [19:55] Otherwise, we just keep randomly sampling and trying again.
- **页后语境**：[21:04] Yes, question. [21:06] Different combinations. [21:07] What are you, like, interchanging? [21:09] Yeah, so the question is, for the different combinations, [21:11] what are you interchanging? [21:12] You're actually just, we have a set that we said the model scored well [21:16] on these instances. [21:17] So let's say we have 30 examples now, 30 few shot examples. [21:21] And we specify with a hyperparameter, we want to put six in context.

### P23 — Reflective Optimization

页面图：`slides/p023.png`（本地）｜飞书图文版 P023

> 讲义文字（节选）：CS329Z: Engineering AI Agents Reflective Optimization

**出现 1 · 21:58–22:04**（置信距离 5）

- **本页讲解**：[21:55] that I'm kind of bunching a lot of papers under this umbrella, [21:58] but I'm going to call it reflective optimization. [22:01] And the way we're motivating this [22:03] is reflective optimization is about running the program in some way
- **页前语境**：[21:38] And the way that we got the few shot examples [21:40] was this rejection sampling. [21:41] Does that make sense? [21:42] Awesome. [21:43] Good question. [21:43] I'm glad we had the clarifying question. [21:45] Any other questions? [21:50] Awesome. [21:51] So this is few shot optimization. [21:53] Now I'm going to talk about something
- **页后语境**：[22:08] and reflecting on what went well, what could be better, [22:10] and improving the system based on that. [22:13] So the first one that I will talk about is a 2024 paper called [22:17] Large Language Models as Optimizers, or they call their method OPRO. [22:22] And so this was a Google DeepMind paper.

### P24 — Large Language Models as Optimizers [Yang et al., 2024]

页面图：`slides/p024.png`（本地）｜飞书图文版 P024

> 讲义文字（节选）：CS329Z: Engineering AI Agents Large Language Models as Optimizers [Yang et al., 2024] Image Credit: https://arxiv.org/pdf/2309.03409 Allow the LLM to see past  instructions and how performant  they were, then ask the LLM to  write a new instruction.

**出现 1 · 23:34–24:02**（置信距离 5）

- **本页讲解**：[23:34] So an example of this. [23:35] This is what goes into the meta prompt. [23:37] So you say something like, I have some text along [23:39] with their corresponding scores. [23:40] They're arranged in ascending order based on their scores. [23:44] And so here's one. [23:45] Let's figure it out. [23:46] That scored 61. [23:47] Let's solve the problem. [23:48] That scored 63. [23:49] We give a bunch more examples. [23:50] And then this part is about telling it …（另有 5 句）
- **页前语境**：[23:12] So we have, take a deep breath, that got 80. [23:14] We have, think step by step, that got 76. [23:18] We have all of these. [23:19] And we just put this into a prompt. [23:20] And we give that to a language model and say, [23:22] given all of these past things that we've tried [23:24] and how well they scored, what else should we try? [23:28] And so you allow the LLM to see past instructions, [23:31] how good they were, and ask them to write a new instruction.
- **页后语境**：[24:05] And you'll see, actually, maybe this paper was pretty prescient because it just comes back with agents, [24:10] just throw everything at them and see what it does and it starts to work. [24:14] But they find, here's the table where I pulled that poll at the beginning of class from.

### P25 — Large Language Models as Optimizers [Yang et al., 2024]

页面图：`slides/p025.png`（本地）｜飞书图文版 P025

> 讲义文字（节选）：CS329Z: Engineering AI Agents Large Language Models as Optimizers [Yang et al., 2024] Image Credit: https://arxiv.org/pdf/2309.03409 Identifies interesting strategies like “Take a deep breath…”

**出现 1 · 24:16–24:48**（置信距离 0）

- **本页讲解**：[24:14] But they find, here's the table where I pulled that poll at the beginning of class from. [24:20] They say, let's think step by step that got an accuracy of 71.8. [24:24] This comes from, you know, the chain of thought paper itself. [24:28] And then when they used palm to optimize itself, [24:32] then they said, take a deep breath. [24:34] And that scored highest. [24:36] When they used GPT-4, that's what came up with that other prompt [24:39] that I showed you about, numerical command. [24:41] And that was still better than the original chain of thought [24:44] prompt, but not quite as good as this take a deep breath idea.
- **页前语境**：[24:00] And so, it's a very simple idea, just throw everything at a language model and see what it does. [24:05] And you'll see, actually, maybe this paper was pretty prescient because it just comes back with agents, [24:10] just throw everything at them and see what it does and it starts to work.
- **页后语境**：[24:48] So any questions about this first foray [24:51] into reflective optimization? [24:55] Yes. [25:01] Yes, yes, you're using APIs. [25:03] And here, they're just using it as that meta-prompt model [25:05] that gets all of the context and writes a new instruction.

**出现 2 · 25:24–25:40**（置信距离 0）

- **本页讲解**：[25:22] So first of all, when they did all of their evaluations, [25:26] they actually used Palm II for it in this paper. [25:30] So all of these accuracy scores is how well did Palm II do on it? [25:33] And this is a Google paper, so they weren't using the API in this instance [25:37] because they just have direct access to the model. [25:39] But in practice, we do often have
- **页前语境**：[25:03] And here, they're just using it as that meta-prompt model [25:05] that gets all of the context and writes a new instruction. [25:09] But yeah. [25:09] I'm asking about the accuracy, so when they ask you that is a good question. [25:18] You're saying, like, how do they control for non-determinism [25:19] when they run their evaluation? [25:22] I'll say two things.
- **页后语境**：[25:41] to run evaluations on the API. [25:42] And the kind of gold standard thing [25:45] is just to run multiple trials. [25:47] You just have to account for variance based on that. [25:49] Yeah, good question. [25:51] Any other questions? [25:52] Yes.

**出现 3 · 26:28–26:38**（置信距离 0）

- **本页讲解**：[26:25] So back in this era, doing little fiddling to the prompt, [26:29] you can notice things like the model, when it writes its own prompt, [26:32] actually gets better performance. [26:34] And so part of the intuition for this, and I [26:38] don't know if there's any really solid explorations of this,
- **页前语境**：[26:07] The question is, is there an intuition [26:09] for why these strategies will improve performance [26:12] besides just the empirical side? [26:14] I think I can say two things that come to mind. [26:17] First of all, it's like back in the era where we were doing these fiddles, [26:21] why did it help? [26:23] And then I can say today why it helps.
- **页后语境**：[26:41] but I think the colloquial intuition and common intuition [26:45] is that if models write their own prompts, [26:47] they're seeing things that come more from their training [26:49] distribution. [26:50] And so that can lead to better performance, [26:52] because the model is like, if you write a prompt that's [26:55] very different from what the model has been trained on,

### P26 — MIPROv2 [Opsahl-Ong et al., 2024]

页面图：`slides/p026.png`（本地）｜飞书图文版 P026

> 讲义文字（节选）：CS329Z: Engineering AI Agents MIPROv2 [Opsahl-Ong et al., 2024] Image Credit: https://aclanthology.org/2024.emnlp-main.525.pdf 1. Bootstrap Demonstrations (Reasoning/Output if the program is CoT)  2. Propose Instructions based on Reflection  3. Search the Combinations of Instructions and Demonstrati

**出现 1 · 27:56–28:40**（置信距离 2）

- **本页讲解**：[27:55] to talk about is Mipro V2. [27:58] Funny name, this is actually one of the papers that I was leading, [28:01] so we're going to get into some slides that I had from that. [28:03] But the idea is that we are going to start by bootstrapping [28:09] demonstrations, the same thing that I talked about before [28:11] of this rejection sampling, running your program several times, [28:15] and getting these few shot examples. [28:17] Then we're going to propose instruction candidates. [28:19] And the way we do that is learning as much about your system [28:22] as we can. [28:23] Just getting that all in context for the model and writing instructions. [28:27] And then we're going to search combinations just like we did in the bootstrap search. …（另有 3 句）
- **页前语境**：[27:35] incorporate that in the prompt. Stuff like that. It's a good question. There [27:39] are some theoretical papers on few-shot learning as like a Bayesian process and [27:44] stuff like that too, but I think this is the for the quick like one-minute [27:48] answer. That's what I'll say. Any other questions? Cool. Next paper I'm going to
- **页后语境**：（无）

### P27 — > Bootstrap Fewshot Generation · We run training examples several times to coll

页面图：`slides/p027.png`（本地）｜飞书图文版 P027

> 讲义文字（节选）：> Bootstrap Fewshot Generation We run training examples several times to collect successful  traces of your program to use as few shot demonstrations.

**出现 1 · 28:46–28:54**（置信距离 4）

- **本页讲解**：[28:44] OK, first thing is bootstrap few-shot generation. [28:47] And so we're going to run your training example several times [28:49] to collect successful traces of your program [28:52] and use these as few-shot demonstrations. [28:54] So let's say we have this LM program.
- **页前语境**：（无）
- **页后语境**：（无）

### P28 — > Bootstrap Fewshot Generation · def classify_iris(ptl_len, ptl_wid, sep_len, s

页面图：`slides/p028.png`（本地）｜飞书图文版 P028

> 讲义文字（节选）：> Bootstrap Fewshot Generation def classify_iris(ptl_len, ptl_wid, sep_len, sep_wid):  return (                ) LM Program

**出现 1 · 28:54–30:00**（置信距离 7）

- **本页讲解**：[28:54] So let's say we have this LM program. [28:56] It's a very simple program because it has one language model call. [28:59] But you could have several calls chained together. [29:01] This is, again, a DSPY thing, like we talked about in the past. [29:04] And so our method is going to be classify IRIS. [29:08] This is actually a classic machine learning data set. [29:11] If you've played around in Scikit or some of those libraries, [29:15] this should be built in. [29:17] And so the task is that you get pedal length, [29:20] petal width, sepal length, sepal width. [29:23] To be honest, I'm not a very flower-oriented guy. [29:26] I don't even know what a sepal is. …（另有 12 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P29 — > Bootstrap Fewshot Generation · def classify_iris(ptl_len, ptl_wid, sep_len, s

页面图：`slides/p029.png`（本地）｜飞书图文版 P029

> 讲义文字（节选）：> Bootstrap Fewshot Generation def classify_iris(ptl_len, ptl_wid, sep_len, sep_wid):  return (                ) LM Program Training  Input

- 视频中**未稳定命中**该页，讲义文字（节选）：> Bootstrap Fewshot Generation def classify_iris(ptl_len, ptl_wid, sep_len, sep_wid):  return (                ) LM Program Training  Input

### P30 — > Bootstrap Fewshot Generation · def classify_iris(ptl_len, ptl_wid, sep_len, s

页面图：`slides/p030.png`（本地）｜飞书图文版 P030

> 讲义文字（节选）：> Bootstrap Fewshot Generation def classify_iris(ptl_len, ptl_wid, sep_len, sep_wid):  return (                ) LM Program Training  Input Metric

- 视频中**未稳定命中**该页，讲义文字（节选）：> Bootstrap Fewshot Generation def classify_iris(ptl_len, ptl_wid, sep_len, sep_wid):  return (                ) LM Program Training  Input Metric

### P31 — > Bootstrap Fewshot Generation · def classify_iris(ptl_len, ptl_wid, sep_len, s

页面图：`slides/p031.png`（本地）｜飞书图文版 P031

> 讲义文字（节选）：> Bootstrap Fewshot Generation def classify_iris(ptl_len, ptl_wid, sep_len, sep_wid):  return (                ) LM Program Training  Input Metric

- 视频中**未稳定命中**该页，讲义文字（节选）：> Bootstrap Fewshot Generation def classify_iris(ptl_len, ptl_wid, sep_len, sep_wid):  return (                ) LM Program Training  Input Metric

### P32 — > Bootstrap Fewshot Generation · def classify_iris(ptl_len, ptl_wid, sep_len, s

页面图：`slides/p032.png`（本地）｜飞书图文版 P032

> 讲义文字（节选）：> Bootstrap Fewshot Generation def classify_iris(ptl_len, ptl_wid, sep_len, sep_wid):  return (                ) LM Program Training  Input Species Prediction Rationale and Output If the output scores poorly on the metric we discard the trace Metric

- 视频中**未稳定命中**该页，讲义文字（节选）：> Bootstrap Fewshot Generation def classify_iris(ptl_len, ptl_wid, sep_len, sep_wid):  return (                ) LM Program Training  Input Species Prediction Rationale and Output 

### P33 — > Bootstrap Fewshot Generation · def classify_iris(ptl_len, ptl_wid, sep_len, s

页面图：`slides/p033.png`（本地）｜飞书图文版 P033

> 讲义文字（节选）：> Bootstrap Fewshot Generation def classify_iris(ptl_len, ptl_wid, sep_len, sep_wid):  return (                ) LM Program Training  Input Species Prediction Rationale and Output If the output scores highly on the metric we keep the trace Metric

**出现 1 · 30:00–30:20**（置信距离 3）

- **本页讲解**：[29:59] So we. [30:00] We first run it. [30:01] It goes, runs our program. [30:02] It produces an output. [30:04] We run it on the metric. [30:05] We score it, and we got the answer wrong. [30:07] So we discard this. [30:09] If the output scores poorly on the metric, [30:11] we discard the trace. [30:12] Then we run it again, species prediction, and it's correct. [30:16] So we're going to save this. [30:18] And then if the output scores highly, we keep it.
- **页前语境**：（无）
- **页后语境**：（无）

### P34 — > Bootstrap Fewshot Generation · petal_length: "1.4",

页面图：`slides/p034.png`（本地）｜飞书图文版 P034

> 讲义文字（节选）：> Bootstrap Fewshot Generation petal_length: "1.4",  petal_width: "0.2",  sepal_length: "4.6",  sepal_width: "3.2",  rationale: “Let’s think step by step in order to predict  the iris species. We know that the petal length is 1.4 cm,  which is relatively short compared to the other species.  The pet

**出现 1 · 30:20–30:34**（置信距离 0）

- **本页讲解**：[30:18] And then if the output scores highly, we keep it. [30:20] And so here's just a quick example. [30:22] It's like, here's the properties of the plant. [30:24] We have the rationale, let's think step by step. [30:26] And it goes and it describes what it thinks, [30:29] and it says it's likely setosa. [30:30] And that was correct in this instance. [30:32] So we saved this as an example that we would put in the prompt.
- **页前语境**：（无）
- **页后语境**：[30:36] And so then the next step is instruction proposal.

### P35 — > Grounded Instruction Proposal with MIPROv2 · We collect several details about your task to 

页面图：`slides/p035.png`（本地）｜飞书图文版 P035

> 讲义文字（节选）：> Grounded Instruction Proposal with MIPROv2 We collect several details about your task to inform the  prompt proposal LM.

**出现 1 · 30:38–30:44**（置信距离 4）

- **本页讲解**：[30:36] And so then the next step is instruction proposal. [30:39] And so we collect several details about your tasks [30:41] to inform the prompt proposal language model.
- **页前语境**：[30:32] So we saved this as an example that we would put in the prompt.
- **页后语境**：[30:44] And so first of all, we have program aware grounding.

### P36 — > Grounded Instruction Proposal with MIPROv2 · 1. Program-Aware Grounding

页面图：`slides/p036.png`（本地）｜飞书图文版 P036

> 讲义文字（节选）：> Grounded Instruction Proposal with MIPROv2 1. Program-Aware Grounding

**出现 1 · 28:40–28:46**（置信距离 7）

- **本页讲解**：[28:37] is by walking through a quick example. [28:40] So these are the slides that codecs helped me change the format on. [28:44] OK, first thing is bootstrap few-shot generation.
- **页前语境**：（无）
- **页后语境**：（无）

**出现 2 · 32:08–32:18**（置信距离 5）

- **本页讲解**：[32:08] So we save these. [32:09] And then prompting tips. [32:11] This, I think, hasn't aged as well as some of the other things. [32:14] But this is what we did at the time. [32:16] So we do don't be afraid to be creative.
- **页前语境**：[32:02] So we save this one. [32:03] And we just run this a bunch of times. [32:05] And we get, here's just another example.
- **页后语境**：[32:19] The instruction should include a high-stakes scenario [32:21] that the LM must solve to solve the task, [32:24] provide the language model with a persona that's

### P37 — > Grounded Instruction Proposal with MIPROv2 · 1. Program-Aware Grounding

页面图：`slides/p037.png`（本地）｜飞书图文版 P037

> 讲义文字（节选）：> Grounded Instruction Proposal with MIPROv2 1. Program-Aware Grounding def classify_iris(ptl_len, ptl_wid, sep_len, sep_wid):  return (                )

**出现 1 · 30:46–30:56**（置信距离 3）

- **本页讲解**：[30:44] And so first of all, we have program aware grounding. [30:48] So this is like we actually run, [30:50] we just give your DSPI code to the model and say, read this. [30:55] And it says, the task of the program
- **页前语境**：[30:41] to inform the prompt proposal language model.
- **页后语境**：（无）

**出现 2 · 31:50–31:56**（置信距离 5）

- **本页讲解**：[31:47] And so then we do successful bootstrap program traces. [31:51] And so this is, again, what we ran here. [31:54] So if we run this example, we get versicolor.
- **页前语境**：[31:45] That would be cheating.
- **页后语境**：（无）

### P38 — > Grounded Instruction Proposal with MIPROv2 · 1. Program-Aware Grounding

页面图：`slides/p038.png`（本地）｜飞书图文版 P038

> 讲义文字（节选）：> Grounded Instruction Proposal with MIPROv2 1. Program-Aware Grounding def classify_iris(ptl_len, ptl_wid, sep_len, sep_wid):  return (                ) The task the program is designed to solve is classifying iris flowers into  one of three species (setosa, versicolour, or virginica) based on the 

**出现 1 · 30:56–31:12**（置信距离 2）

- **本页讲解**：[30:55] And it says, the task of the program [30:57] is designed to solve the classifying iris flowers [31:01] into one of three species based on the given dimensions [31:03] of their petals and sepals. [31:05] The program uses a language model [31:07] to predict the species by reasoning through the provided dimension. [31:09] So it writes a description of what is trying [31:11] to be solved by your program.
- **页前语境**：（无）
- **页后语境**：[31:14] Then data aware grounding. [31:16] So we actually look at examples from your data set.

### P39 — > Grounded Instruction Proposal with MIPROv2 · 2. Data-Aware Grounding

页面图：`slides/p039.png`（本地）｜飞书图文版 P039

> 讲义文字（节选）：> Grounded Instruction Proposal with MIPROv2 2. Data-Aware Grounding Sepal Length Sepal Width (cm) Pedal Length (cm) Pedal Width (cm) Species 5.1 3.5 1.4 0.2 Iris-setosa 6.3 2.3 4.4 1.3 Iris-versicolor 5.4 3.7 1.5 0.2 Iris-setosa 6.9 3.1 5.1 2.3 Iris-virginica ...

**出现 1 · 31:16–31:32**（置信距离 0）

- **本页讲解**：[31:16] So we actually look at examples from your data set. [31:18] So here is examples of doing this classification task [31:23] and their labels. [31:25] And then we feed a sample of this into a language model. [31:30] And we say, the data set appears to have three classes, Cetosa, Versicolor,
- **页前语境**：[31:11] to be solved by your program. [31:14] Then data aware grounding.
- **页后语境**：（无）

### P40 — > Grounded Instruction Proposal with MIPROv2 · 2. Data-Aware Grounding

页面图：`slides/p040.png`（本地）｜飞书图文版 P040

> 讲义文字（节选）：> Grounded Instruction Proposal with MIPROv2 2. Data-Aware Grounding Sepal Length Sepal Width (cm) Pedal Length (cm) Pedal Width (cm) Species 5.1 3.5 1.4 0.2 Iris-setosa 6.3 2.3 4.4 1.3 Iris-versicolor ... The dataset appears to have three classes: setosa, versicolor, and  virginica. Each of the cla

**出现 1 · 31:32–31:46**（置信距离 3）

- **本页讲解**：[31:30] And we say, the data set appears to have three classes, Cetosa, Versicolor, [31:34] and Virginica. [31:35] Each of the classes has a distinct distribution on the petal length [31:38] and petal width, blah, blah, blah, all of these observations [31:41] that it makes about your training data. [31:43] Note that we don't feed the dev set data. [31:45] That would be cheating.
- **页前语境**：（无）
- **页后语境**：[31:47] And so then we do successful bootstrap program traces.

### P41 — > Grounded Instruction Proposal with MIPROv2 · def classify_iris(ptl_len, ptl_wid, sep_len, s

页面图：`slides/p041.png`（本地）｜飞书图文版 P041

> 讲义文字（节选）：> Grounded Instruction Proposal with MIPROv2 def classify_iris(ptl_len, ptl_wid, sep_len, sep_wid):  return (                ) classify_iris(5.1, 3.5, 1.4, 0.2)  3. Successful Bootstrapped Program Traces “versicolor” classify_iris(5.1, 1.8, 5.9, 3.0)  “verginica”

**出现 1 · 31:56–32:02**（置信距离 0）

- **本页讲解**：[31:54] So if we run this example, we get versicolor. [31:56] That's not correct. [31:58] So we discard it. [31:58] We run this one. [32:00] We get virginica. [32:01] That is correct. [32:02] So we save this one.
- **页前语境**：（无）
- **页后语境**：[32:03] And we just run this a bunch of times. [32:05] And we get, here's just another example. [32:08] So we save these.

### P42 — > Grounded Instruction Proposal with MIPROv2 · 3. Successful Bootstrapped Program Traces

页面图：`slides/p042.png`（本地）｜飞书图文版 P042

> 讲义文字（节选）：> Grounded Instruction Proposal with MIPROv2 3. Successful Bootstrapped Program Traces classify_iris(5.1, 1.8, 5.9, 3.0)  “verginica”

- 视频中**未稳定命中**该页，讲义文字（节选）：> Grounded Instruction Proposal with MIPROv2 3. Successful Bootstrapped Program Traces classify_iris(5.1, 1.8, 5.9, 3.0)  “verginica”

### P43 — > Grounded Instruction Proposal with MIPROv2 · 3. Successful Bootstrapped Program Traces

页面图：`slides/p043.png`（本地）｜飞书图文版 P043

> 讲义文字（节选）：> Grounded Instruction Proposal with MIPROv2 3. Successful Bootstrapped Program Traces classify_iris(5.1, 1.8, 5.9, 3.0)  “verginica” petal_length: 5.1   petal_width: 1.8  sepal_length: 5.9  sepal_width: 3.0  rationale: Let’s think step by step to produce the answer. We know that the  petal length o

- 视频中**未稳定命中**该页，讲义文字（节选）：> Grounded Instruction Proposal with MIPROv2 3. Successful Bootstrapped Program Traces classify_iris(5.1, 1.8, 5.9, 3.0)  “verginica” petal_length: 5.1   petal_width: 1.8  sepal_le

### P44 — > Grounded Instruction Proposal with MIPROv2 · 4. Prompting Tips

页面图：`slides/p044.png`（本地）｜飞书图文版 P044

> 讲义文字（节选）：> Grounded Instruction Proposal with MIPROv2 4. Prompting Tips “Don’t be afraid to be creative” “The instruction should include a high stakes  scenario in which the LM must solve the task!” “Provide the LM with a persona that is relevant to  the task (ie. \"You are a …\")” “Keep the instruction clea

**出现 1 · 32:24–32:30**（置信距离 4）

- **本页讲解**：[32:24] provide the language model with a persona that's [32:26] relevant to the task, or keep the instruction clear [32:28] and concise. [32:30] And so we take all of this, program summary, data summary,
- **页前语境**：[32:16] So we do don't be afraid to be creative. [32:19] The instruction should include a high-stakes scenario [32:21] that the LM must solve to solve the task,
- **页后语境**：[32:33] successful traces, and tips, and we feed this [32:37] into the language model, and we get instructions [32:39] that we can use. [32:41] And so what do these instructions look like? [32:42] They look like using the provided petal length, [32:46] petal width, sepal length, and sepal width measurements [32:48] in centimeters, predict the iris species [32:50] accurately to save a critically endangered species

### P45 — > Grounded Instruction Proposal with MIPROv2 · </> Program Summary

页面图：`slides/p045.png`（本地）｜飞书图文版 P045

> 讲义文字（节选）：> Grounded Instruction Proposal with MIPROv2 </> Program Summary Tips Successful Traces Data Summary Instructions

- 视频中**未稳定命中**该页，讲义文字（节选）：> Grounded Instruction Proposal with MIPROv2 </> Program Summary Tips Successful Traces Data Summary Instructions

### P46 — > Grounded Instruction Proposal with MIPROv2 · Instructions

页面图：`slides/p046.png`（本地）｜飞书图文版 P046

> 讲义文字（节选）：> Grounded Instruction Proposal with MIPROv2 Instructions

- 视频中**未稳定命中**该页，讲义文字（节选）：> Grounded Instruction Proposal with MIPROv2 Instructions

### P47 — > Grounded Instruction Proposal with MIPROv2 · Instructions

页面图：`slides/p047.png`（本地）｜飞书图文版 P047

> 讲义文字（节选）：> Grounded Instruction Proposal with MIPROv2 Instructions Using the provided petal length, petal width, sepal length, and sepal  width measurements in cm, predict the iris species accurately to save a  critically endangered species from extinction. Given the petal length, petal width, sepal length, 

**出现 1 · 32:52–33:10**（置信距离 1）

- **本页讲解**：[32:52] from extinction. [32:54] Or given the petal light, all of these [32:57] provide a step-by-step reasoning for your prediction [32:59] based on the given measurements. [33:00] And so we have a few examples. [33:02] Here's another one about brink of extinction. [33:04] This is what I'm talking about, about some of the tips being [33:07] about putting in a high stakes scenario, which worked really [33:09] well at the time, but maybe isn't so necessary today.
- **页前语境**：[32:30] And so we take all of this, program summary, data summary, [32:33] successful traces, and tips, and we feed this [32:37] into the language model, and we get instructions [32:39] that we can use. [32:41] And so what do these instructions look like? [32:42] They look like using the provided petal length, [32:46] petal width, sepal length, and sepal width measurements [32:48] in centimeters, predict the iris species [32:50] accurately to save a critically endangered species
- **页后语境**：[33:12] And so the last thing we do is optimize the combination of [33:15] instructions and demonstrations.

### P48 — > Optimizing the Combination of Instructions and Demonstrations in · MIPROv2

页面图：`slides/p048.png`（本地）｜飞书图文版 P048

> 讲义文字（节选）：> Optimizing the Combination of Instructions and Demonstrations in  MIPROv2 Given our set of instructions and demonstrations from the first two  steps we iteratively sample combinations to update our belief that a  given instruction or demonstration is good using a bayesian surrogate  model.

**出现 1 · 33:16–33:28**（置信距离 2）

- **本页讲解**：[33:15] instructions and demonstrations. [33:16] And so given our set of instructions and [33:18] demonstrations from the first two steps, we iteratively [33:21] sample combinations to update our belief that the given [33:24] instruction or demonstration is good using a Bayesian [33:26] surrogate model. [33:27] What does this actually mean?
- **页前语境**：[33:09] well at the time, but maybe isn't so necessary today. [33:12] And so the last thing we do is optimize the combination of
- **页后语境**：[33:28] I'll show you visually. [33:29] So we have all of these instructions and demos

### P49 — > Optimizing the Combination of Instructions and Demonstrations in · MIPROv2

页面图：`slides/p049.png`（本地）｜飞书图文版 P049

> 讲义文字（节选）：> Optimizing the Combination of Instructions and Demonstrations in  MIPROv2 Instruction 1 Demo Set 1 Instruction 2 Demo Set 2 Instruction 3 Demo Set 3 ...  ...  Instruction N Demo Set N Beliefs Sample parameters for our program based on beliefs

**出现 1 · 33:30–34:02**（置信距离 0）

- **本页讲解**：[33:29] So we have all of these instructions and demos [33:33] that we have collected. [33:35] And we have beliefs over all of them on how useful they are. [33:38] And we initialize this as a uniform distribution. [33:43] Then we're going to sample parameters for our program [33:45] based on these beliefs. [33:46] So this is a Bayesian search problem. [33:49] If you're familiar, we use something called a tree [33:51] structured parson estimator. [33:53] But I won't talk about the details there. [33:54] But you can look into this library called [33:56] Optuna that has a nice implementation of it. …（另有 2 句）
- **页前语境**：[33:27] What does this actually mean? [33:28] I'll show you visually.
- **页后语境**：[34:03] And demo set two we sampled. [34:05] So we're going to take these.

**出现 2 · 34:52–35:22**（置信距离 1）

- **本页讲解**：[34:49] that that was a good set of few shot examples. [34:52] And then what we do is we just repeat num batches [34:56] This is a hyperparameter times doing a full evaluation [34:59] every few iterations. [35:01] And then we just say, this was bad, lower those beliefs, [35:04] this was good, raise those beliefs, raise those ones. [35:08] And then at the end, when we run the full example, [35:12] this is to make sure that it wasn't just [35:14] noise from the mini batch. [35:16] When we run the full example is when we decide, [35:18] this is the instruction in demo set pair [35:20] that we actually want to ship. …（另有 1 句）
- **页前语境**：（无）
- **页后语境**：[35:25] So here we started with, given the petal and sepal dimensions [35:28] in centimeters predict the iris species, we go, we run this, [35:32] and we say, given the critical situation in which [35:35] the rare species is on the brink of extinction here, [35:37] and this was a lot better. [35:39] So that's all for talking about Mipro V2.

### P50 — > Optimizing the Combination of Instructions and Demonstrations in · MIPROv2

页面图：`slides/p050.png`（本地）｜飞书图文版 P050

> 讲义文字（节选）：> Optimizing the Combination of Instructions and Demonstrations in  MIPROv2 Instruction 1 Demo Set 1 Instruction 2 Demo Set 2 Instruction 3 Demo Set 3 ...  ...  Instruction N Demo Set N Beliefs Sample parameters for our program based on beliefs

- 视频中**未稳定命中**该页，讲义文字（节选）：> Optimizing the Combination of Instructions and Demonstrations in  MIPROv2 Instruction 1 Demo Set 1 Instruction 2 Demo Set 2 Instruction 3 Demo Set 3 ...  ...  Instruction N Demo 

### P51 — > Optimizing the Combination of Instructions and Demonstrations in · MIPROv2

页面图：`slides/p051.png`（本地）｜飞书图文版 P051

> 讲义文字（节选）：> Optimizing the Combination of Instructions and Demonstrations in  MIPROv2 Instruction 1 Demo Set 2

- 视频中**未稳定命中**该页，讲义文字（节选）：> Optimizing the Combination of Instructions and Demonstrations in  MIPROv2 Instruction 1 Demo Set 2

### P52 — > Optimizing the Combination of Instructions and Demonstrations in · MIPROv2

页面图：`slides/p052.png`（本地）｜飞书图文版 P052

> 讲义文字（节选）：> Optimizing the Combination of Instructions and Demonstrations in  MIPROv2 Instruction 1 Demo Set 2 def classify_iris(ptl_len, ptl_wid, sep_len, sep_wid):  return (                ) Slot parameters into the program

**出现 1 · 34:06–34:14**（置信距离 1）

- **本页讲解**：[34:05] So we're going to take these. [34:06] We're going to slot them into our program [34:09] by just changing the prompts to the language model [34:12] and run the whole program on our dev set.
- **页前语境**：[34:02] that we're sampling from. [34:03] And demo set two we sampled.
- **页后语境**：[34:15] And so we sample a mini batch from the training data. [34:18] Every few iterations, we also do a full evaluation. [34:21] So the details of that, you can find in the paper [34:23] how we decide when to do a full evaluation stuff. [34:26] But it's mainly hyperparameter tuning.

### P53 — def classify_iris(ptl_len, ptl_wid, sep_len, sep_wid):

页面图：`slides/p053.png`（本地）｜飞书图文版 P053

> 讲义文字（节选）：def classify_iris(ptl_len, ptl_wid, sep_len, sep_wid):  return (                ) > Optimizing the Combination of Instructions and Demonstrations in  MIPROv2 Instruction 1 Demo Set 2 ) Slot parameters into the program

- 视频中**未稳定命中**该页，讲义文字（节选）：def classify_iris(ptl_len, ptl_wid, sep_len, sep_wid):  return (                ) > Optimizing the Combination of Instructions and Demonstrations in  MIPROv2 Instruction 1 Demo Set

### P54 — > Optimizing the Combination of Instructions and Demonstrations in · MIPROv2

页面图：`slides/p054.png`（本地）｜飞书图文版 P054

> 讲义文字（节选）：> Optimizing the Combination of Instructions and Demonstrations in  MIPROv2 Sample minibatch from training data *Every few iterations we also do a full evaluation

**出现 1 · 34:26–34:34**（置信距离 6）

- **本页讲解**：[34:26] But it's mainly hyperparameter tuning. [34:29] And then we have a subset of our training or our examples.
- **页前语境**：[34:12] and run the whole program on our dev set. [34:15] And so we sample a mini batch from the training data. [34:18] Every few iterations, we also do a full evaluation. [34:21] So the details of that, you can find in the paper [34:23] how we decide when to do a full evaluation stuff.
- **页后语境**：（无）

### P55 — def classify_iris(ptl_len, ptl_wid, sep_len, sep_wid):

页面图：`slides/p055.png`（本地）｜飞书图文版 P055

> 讲义文字（节选）：def classify_iris(ptl_len, ptl_wid, sep_len, sep_wid):  return (                ) LM Program Training  Input Metric Run the minibatch on the updated program > Optimizing the Combination of Instructions and Demonstrations in  MIPROv2

**出现 1 · 34:34–34:40**（置信距离 7）

- **本页讲解**：[34:29] And then we have a subset of our training or our examples. [34:34] And then we run that through on the updated program. [34:38] So here we go run it, and we get a good score.
- **页前语境**：（无）
- **页后语境**：（无）

### P56 — Update beliefs based on mini batch results

页面图：`slides/p056.png`（本地）｜飞书图文版 P056

> 讲义文字（节选）：Update beliefs based on mini batch results Instruction 1 Demo Set 1 Instruction 2 Demo Set 2 Instruction 3 Demo Set 3 ...  ...  Instruction N Demo Set N Beliefs > Optimizing the Combination of Instructions and Demonstrations in  MIPROv2

**出现 1 · 34:40–34:52**（置信距离 0）

- **本页讲解**：[34:38] So here we go run it, and we get a good score. [34:40] And so we update the beliefs based on the mini-batch results. [34:44] And so here, we're going to increase the belief [34:46] that this was a good instruction and increase the belief [34:49] that that was a good set of few shot examples.
- **页前语境**：（无）
- **页后语境**：（无）

### P57 — Update beliefs based on mini batch results

页面图：`slides/p057.png`（本地）｜飞书图文版 P057

> 讲义文字（节选）：Update beliefs based on mini batch results Instruction 1 Demo Set 1 Instruction 2 Demo Set 2 Instruction 3 Demo Set 3 ...  ...  Instruction N Demo Set N Beliefs > Optimizing the Combination of Instructions and Demonstrations in  MIPROv2

- 视频中**未稳定命中**该页，讲义文字（节选）：Update beliefs based on mini batch results Instruction 1 Demo Set 1 Instruction 2 Demo Set 2 Instruction 3 Demo Set 3 ...  ...  Instruction N Demo Set N Beliefs > Optimizing the Co

### P58 — Repeat num_batches times, doing a full evaluation every · few iterations

页面图：`slides/p058.png`（本地）｜飞书图文版 P058

> 讲义文字（节选）：Repeat num_batches times, doing a full evaluation every  few iterations Instruction 1 Demo Set 1 Instruction 2 Demo Set 2 Instruction 3 Demo Set 3 ...  ...  Instruction N Demo Set N Beliefs > Optimizing the Combination of Instructions and Demonstrations in  MIPROv2

- 视频中**未稳定命中**该页，讲义文字（节选）：Repeat num_batches times, doing a full evaluation every  few iterations Instruction 1 Demo Set 1 Instruction 2 Demo Set 2 Instruction 3 Demo Set 3 ...  ...  Instruction N Demo Set 

### P59 — Repeat num_batches times, doing a full evaluation every · few iterations

页面图：`slides/p059.png`（本地）｜飞书图文版 P059

> 讲义文字（节选）：Repeat num_batches times, doing a full evaluation every  few iterations Instruction 1 Demo Set 1 Instruction 2 Demo Set 2 Instruction 3 Demo Set 3 ...  ...  Instruction N Demo Set N Beliefs > Optimizing the Combination of Instructions and Demonstrations in  MIPROv2

- 视频中**未稳定命中**该页，讲义文字（节选）：Repeat num_batches times, doing a full evaluation every  few iterations Instruction 1 Demo Set 1 Instruction 2 Demo Set 2 Instruction 3 Demo Set 3 ...  ...  Instruction N Demo Set 

### P60 — Repeat num_batches times, doing a full evaluation every · few iterations

页面图：`slides/p060.png`（本地）｜飞书图文版 P060

> 讲义文字（节选）：Repeat num_batches times, doing a full evaluation every  few iterations Instruction 1 Demo Set 1 Instruction 2 Demo Set 2 Instruction 3 Demo Set 3 ...  ...  Instruction N Demo Set N Beliefs > Optimizing the Combination of Instructions and Demonstrations in  MIPROv2

- 视频中**未稳定命中**该页，讲义文字（节选）：Repeat num_batches times, doing a full evaluation every  few iterations Instruction 1 Demo Set 1 Instruction 2 Demo Set 2 Instruction 3 Demo Set 3 ...  ...  Instruction N Demo Set 

### P61 — Repeat num_batches times, doing a full evaluation every · few iterations

页面图：`slides/p061.png`（本地）｜飞书图文版 P061

> 讲义文字（节选）：Repeat num_batches times, doing a full evaluation every  few iterations Instruction 1 Demo Set 1 Instruction 2 Demo Set 2 Instruction 3 Demo Set 3 ...  ...  Instruction N Demo Set N Beliefs > Optimizing the Combination of Instructions and Demonstrations in  MIPROv2

- 视频中**未稳定命中**该页，讲义文字（节选）：Repeat num_batches times, doing a full evaluation every  few iterations Instruction 1 Demo Set 1 Instruction 2 Demo Set 2 Instruction 3 Demo Set 3 ...  ...  Instruction N Demo Set 

### P62 — Repeat num_batches times, doing a full evaluation every · few iterations

页面图：`slides/p062.png`（本地）｜飞书图文版 P062

> 讲义文字（节选）：Repeat num_batches times, doing a full evaluation every  few iterations Instruction 1 Demo Set 1 Instruction 2 Demo Set 3 ...  ...  Instruction N Demo Set N Beliefs Instruction 3 Demo Set 2 > Optimizing the Combination of Instructions and Demonstrations in  MIPROv2

- 视频中**未稳定命中**该页，讲义文字（节选）：Repeat num_batches times, doing a full evaluation every  few iterations Instruction 1 Demo Set 1 Instruction 2 Demo Set 3 ...  ...  Instruction N Demo Set N Beliefs Instruction 3 D

### P63 — Example Optimized Module

页面图：`slides/p063.png`（本地）｜飞书图文版 P063

> 讲义文字（节选）：Example Optimized Module “Given the petal and sepal dimensions in cm, predict the iris species.” Given the critical situation in which a rare species of iris is on the brink  of extinction, predict the iris species based on the dimensions of the  petals and sepals in order to save it from extinction

- 视频中**未稳定命中**该页，讲义文字（节选）：Example Optimized Module “Given the petal and sepal dimensions in cm, predict the iris species.” Given the critical situation in which a rare species of iris is on the brink  of ex

### P64 — Feedback Gradients (TextGrad) [Yuksekgonul et al., 2024]

页面图：`slides/p064.png`（本地）｜飞书图文版 P064

> 讲义文字（节选）：CS329Z: Engineering AI Agents Feedback Gradients (TextGrad) [Yuksekgonul et al., 2024] Have an LLM reflect on what can be improved about an output and propagate that  feedback back through the prompts in the system. Image Credit: https://arxiv.org/pdf/2406.07496

**出现 1 · 37:45–38:07**（文本对齐）

- **本页讲解**：[37:45] But no, we just say this is the one that scored the best, [37:48] and we give them that. [37:49] So is this one? [37:51] Yes. [37:52] Yeah, the question is, is it a multi-armed bandit problem? [37:54] Yeah. [37:54] And in the paper, we talk about that as the theoretical formulation. [37:57] But it is a multi-armed bandit problem. [37:58] Yes. [37:59] Good question. [37:59] Any other questions? [38:03] Cool. …（另有 1 句）
- **页前语境**：[37:22] so question is like are you optimizing like a distribution over them or do you ultimately pick one? [37:27] Uh, the answer is that we pick one. [37:29] So we're exploring the distribution. [37:31] And then when it's time to give a final answer to the user, [37:35] we just give them one. [37:36] Although I do think that's kind of interesting. [37:38] I don't know. [37:38] I'd have to think more about if you want to return the distribution [37:41] and then let them try to sample from it or something like that. [37:44] That could be kind of cool.
- **页后语境**：[38:07] just this one slide. [38:09] So there's this library called Textgrad. [38:11] And the idea, and I think this is a nice transition [38:13] to the next method we're going to talk about, [38:15] which has more LLM reflection. [38:17] But basically, you define your program [38:19] to be this chain of calls and tools and things like that. [38:23] And then at the end, you either get the correct answer or not, [38:26] and you have the language model reflect on this response

**出现 2 · 38:06–39:08**（置信距离 1）

- **本页讲解**：[38:04] Then we're going to talk about feedback gradients very briefly, [38:07] just this one slide. [38:09] So there's this library called Textgrad. [38:11] And the idea, and I think this is a nice transition [38:13] to the next method we're going to talk about, [38:15] which has more LLM reflection. [38:17] But basically, you define your program [38:19] to be this chain of calls and tools and things like that. [38:23] And then at the end, you either get the correct answer or not, [38:26] and you have the language model reflect on this response [38:30] could be improved by what? [38:32] And then, basically, you back-propagate it. …（另有 14 句）
- **页前语境**：[37:45] But no, we just say this is the one that scored the best, [37:48] and we give them that. [37:49] So is this one? [37:51] Yes. [37:52] Yeah, the question is, is it a multi-armed bandit problem? [37:54] Yeah. [37:54] And in the paper, we talk about that as the theoretical formulation. [37:57] But it is a multi-armed bandit problem. [37:58] Yes. [37:59] Good question. [37:59] Any other questions? [38:03] Cool.
- **页后语境**：[39:10] So they use a lot of terms that come from PyTorch in deep learning and stuff. [39:14] But it is all stuff that's happening in text. [39:16] But then you have the loss, which is just like you get your score on some eval [39:21] and then have the language model reflect on it. [39:23] But basically, by doing this optimization,

**出现 3 · 39:24–39:38**（置信距离 1）

- **本页讲解**：[39:23] But basically, by doing this optimization, [39:26] they get a different prompt that is more accurate. [39:29] So I think I didn't talk about this in too much detail. [39:32] So if you do have questions, happy to answer it. [39:34] But I think this is a motivation for the next method [39:36] that we'll talk about, which is JEPPA. [39:38] Any questions?
- **页前语境**：[39:08] wanted to match this to PyTorch. [39:10] So they use a lot of terms that come from PyTorch in deep learning and stuff. [39:14] But it is all stuff that's happening in text. [39:16] But then you have the loss, which is just like you get your score on some eval [39:21] and then have the language model reflect on it.
- **页后语境**：[39:38] Yes. [39:39] Are you thinking about that now, or? [39:44] Yeah, there's no, no, no. [39:45] So this is maybe something that's, it could be considered a strength [39:48] or a weakness of this paper, but they really [39:51] reuse terms from deep learning to not be deep learning things. [39:54] So this is not an embedding or anything like that.

**出现 4 · 40:00–40:16**（置信距离 1）

- **本页讲解**：[39:58] This is literally having the model look at the response [40:03] and what output it got and reflect on it [40:06] and say what should change based on that. [40:08] So I think the connections to PyTorch are nice, [40:12] but there is no actual derivative happening here. [40:15] Yeah, good question.
- **页前语境**：[39:39] Are you thinking about that now, or? [39:44] Yeah, there's no, no, no. [39:45] So this is maybe something that's, it could be considered a strength [39:48] or a weakness of this paper, but they really [39:51] reuse terms from deep learning to not be deep learning things. [39:54] So this is not an embedding or anything like that.
- **页后语境**：[40:17] Any other questions? [40:20] Cool, then let's talk about genetic Pareto prompt evolution, [40:24] which the method is called JEPPA. [40:27] And so this one, we start by initializing our search space [40:34] by writing whatever our default prompt is.

### P65 — Genetic Pareto Prompt Evolution (GEPA) [Agrawal et al., 2026]

页面图：`slides/p065.png`（本地）｜飞书图文版 P065

> 讲义文字（节选）：CS329Z: Engineering AI Agents Genetic Pareto Prompt Evolution (GEPA) [Agrawal et al., 2026] Image Credit: https://arxiv.org/pdf/2507.19457

**出现 1 · 41:33–42:26**（文本对齐）

- **本页讲解**：[41:29] And it starts to succeed on some of these tasks in our dev set. [41:33] And so we take the best candidate per task. [41:36] And so how does this work? [41:37] We look at task one. [41:39] The only thing that solved it was prompt three. [41:43] And so we save that one. [41:44] Task two, two different ones solved this one. [41:47] P1 solved it, prompt one, and prompt two also solved task two. [41:51] So we pull that over here. [41:53] but we say prompt two Pareto dominates prompt one [41:57] because prompt two also solve test. [42:00] three, whereas prompt one only solved task two. …（另有 11 句）
- **页前语境**：[41:12] And we start with p0, and it fails all of them. [41:16] And so eventually, we'll get more of these. [41:19] And you can see they start to succeed on some of these examples. [41:22] And we'll have modified the prompts to find these. [41:24] So you can think of, like, I'll explain how we do the prompt modification. [41:27] But you can think we're doing some sort of modifications to the prompt.
- **页后语境**：[42:28] We have two strategies to create new candidates. [42:30] I'm going to talk about one at a time. [42:32] We sample one candidate for mutation. [42:35] And so here we sampled P2. [42:37] And we take a mini batch of data, and we run rollouts [42:40] where P2 is the prompt that we slotted into the program. [42:43] And we obtain feedback on this using our metric, mu.

**出现 2 · 43:02–44:26**（置信距离 1）

- **本页讲解**：[43:01] And so this is called reflective prompt mutation. [43:04] So this is method one. [43:06] Method two is merging prompts. [43:08] So this is maybe the evolutionary component. [43:10] And so we sample which strategy are we going to use at each step. [43:15] And so we here select P2 and P3. [43:18] Remember, those were the Pareto optimal ones that we saw. [43:22] And so the idea here is we might have a multi-module program. [43:27] And so we might have a call that's like, extract the email, [43:29] pick the emoji, if we're going back to that example a few lectures ago. [43:33] And so maybe P2 and P3, they have different prompts for each of those. [43:37] But what we want to do is try to select one prompt from, …（另有 16 句）
- **页前语境**：[42:40] where P2 is the prompt that we slotted into the program. [42:43] And we obtain feedback on this using our metric, mu. [42:48] And then we reflect to propose a new prompt. [42:50] So this is really just run this prompt [42:52] on your whole mini batch of training examples, [42:55] score it and say, looking at the actual outputs, [42:59] what could be improved about this prompt?
- **页后语境**：[44:26] I know the diagram can be a little bit confusing. [44:28] Yeah. [44:29] What if the candidate pool already [44:31] contains candidates that you think you're seeking to consider? [44:35] Sorry. [44:36] The question is, would you add it to the candidate pool [44:38] if the candidate pool contains things that you didn't consider? [44:41] Sorry. [44:41] What was the question?

**出现 3 · 45:32–45:46**（置信距离 1）

- **本页讲解**：[45:32] Yeah, yeah. [45:32] So this is exactly, when we're showing the arrows here, [45:35] this is just saying that P0 was the initial thing, [45:37] and then we did this reflective computation [45:40] to create P1 and P2. [45:42] Or like, yeah, or it came from a system [45:44] where it merged from it, but yeah.
- **页前语境**：[45:12] And it's constantly growing. [45:13] So actually, most things, or I think [45:15] everything in the candidate pool actually [45:16] has already been tried. [45:18] So we're just pulling new things from the candidate [45:20] pool each time to try to merge together or build on top of, [45:23] if that makes sense. [45:24] Yeah, good question. [45:26] Another question? [45:26] Yeah. [45:27] The kind of fool just means that like, [45:29] P1 and P2 were created based on P0.
- **页后语境**：[45:46] It's like from a merge. [45:48] Yeah, I think the arrows come together on a merge, [45:50] so I don't think this is showing any merges. [45:53] After like the E3. [45:58] Yeah, I believe,

**出现 4 · 46:00–46:22**（置信距离 1）

- **本页讲解**：[45:58] Yeah, I believe, [46:01] you discard the non-parado frontier because you'll only [46:04] sample from the filtered pool. [46:06] So I don't know, however you want [46:07] to consider your data structure for the, [46:09] I don't know why my cursor's not appearing. [46:11] Yeah, maybe they all stay visually here. [46:14] But yeah, and you're only ever actually [46:16] sampling from the filtered pool. [46:17] So if it's not pareto dominant, you got rid of it. [46:19] Yeah, good question. [46:21] Any other questions?
- **页前语境**：[45:44] where it merged from it, but yeah. [45:46] It's like from a merge. [45:48] Yeah, I think the arrows come together on a merge, [45:50] so I don't think this is showing any merges. [45:53] After like the E3.
- **页后语境**：[46:23] Yeah. [46:24] So you started from one instruction, right? [46:27] Yeah, and then you do like, run trials, and like, [46:29] When you propose it, can you kind of do it? [46:31] Why not allow a model to come up with an entire new instruction? [46:35] That's otherwise, maybe you're in a local. [46:38] Yeah, this is a good question. [46:39] Are you stuck in a local optimum because you [46:41] started with a certain instruction?

### P66 — GEPA Example: PAPILLON [Siyan et al., 2025]

页面图：`slides/p066.png`（本地）｜飞书图文版 P066

> 讲义文字（节选）：CS329Z: Engineering AI Agents GEPA Example: PAPILLON [Siyan et al., 2025] Image Credit: https://arxiv.org/pdf/2410.17127 Baseline Prompts from GEPA Paper (not the  baseline prompts from the PAPILLON paper) Given a private user query, create a privacy-preserving request for  a powerful external LLM. 

**出现 1 · 47:10–48:34**（置信距离 2）

- **本页讲解**：[47:08] So here's an example. [47:10] This comes from this Papillon paper, which [47:14] is doing this privacy-preserving inference. [47:17] And so what they want to do here is issue a user query to a prompt creator. [47:23] And so this user query might have very user-sensitive info in it. [47:26] And you say, whatever, here's all these details. [47:30] my social security number, whatever, they [47:31] issue this private prompt. [47:33] And you take a local model, and you rewrite it [47:36] to be privacy preserving. [47:37] You send that off to an API base LM [47:39] to actually do the hardcore reasoning …（另有 25 句）
- **页前语境**：[46:49] a bunch of seed instructions. [46:50] I'm not sure if Lakshya, he's the first author on this work. [46:55] I'm not sure if he tried that along the way [46:57] and if he found it worked or didn't work. [46:59] I have to ask him, but it's a good thought. [47:03] Any other questions? [47:07] Cool.
- **页后语境**：（无）

### P67 — GEPA Example

页面图：`slides/p067.png`（本地）｜飞书图文版 P067

> 讲义文字（节选）：CS329Z: Engineering AI Agents GEPA Example Image Credit: https://arxiv.org/pdf/2507.19457

**出现 1 · 48:34–49:30**（置信距离 5）

- **本页讲解**：[48:33] And so this is the example of how it evolved. [48:37] And so you can see it started with that base instruction. [48:40] Given a private user query, create a privacy preserving [48:42] request, then it did some expanded privacy strategies. [48:46] So this is a summary of what it was trying in the prompt [48:49] because these prompts get kind of long. [48:50] But it said it added detailed guidance [48:52] on how you identify PII, analyze the query intent, things [48:57] like that. [48:58] Then branching off of that, so you could see that got like an 8% boost [49:02] on whatever the metric was about privacy preservation. [49:06] Then it said, OK, actually we need to split and structure the output better. …（另有 7 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P68 — GEPA Results

页面图：`slides/p068.png`（本地）｜飞书图文版 P068

> 讲义文字（节选）：CS329Z: Engineering AI Agents GEPA Results Image Credit: https://arxiv.org/pdf/2507.19457 Reflective prompt evolution with GEPA outperforms baselines across tasks.

**出现 1 · 49:30–49:58**（置信距离 2）

- **本页讲解**：[49:26] You could see it like learns and branches and builds on top of the prompts. [49:30] And some results on Jepa. [49:32] So these are a bunch of different benchmarks across the top. [49:34] And then you'll notice I kind of taught you guys a lot of these methods. [49:39] So you can actually almost understand this full table, [49:41] except for opto-prime, we didn't talk about. [49:43] But essentially, you could see that Jepa, and especially Jepa [49:48] with the system-aware merging, tends to get the highest [49:53] accuracy across all of these benchmarks [49:54] that they tested it on. [49:57] So to summarize on context optimization,
- **页前语境**：（无）
- **页后语境**：（无）

### P69 — Context Optimization Summary

页面图：`slides/p069.png`（本地）｜飞书图文版 P069

> 讲义文字（节选）：CS329Z: Engineering AI Agents Context Optimization Summary • Fewshot Optimization:  • Takeaway: Bootstrapping reasoning/output  and searching for useful few shot examples  is a strong pattern for prompt optimization. • Reflective Optimization:  • Takeaway: Running the task and reflecting on what to 

**出现 1 · 49:58–50:24**（置信距离 2）

- **本页讲解**：[49:57] So to summarize on context optimization, [50:00] and we'll move on to weight optimization, [50:02] there are two core strategies that are still useful today, [50:06] which is few shot optimization and reflective optimization. [50:08] And so you want to bootstrap reasoning and output [50:11] to find useful few shot examples [50:13] that you could put into your prompt. [50:15] And then running the task and reflecting [50:17] on what to change is a strong pattern [50:19] and evolving the prompt based on the Pareto frontier [50:21] is like one of the current ways that's very, very good.
- **页前语境**：（无）
- **页后语境**：[50:24] And, and just to be clear about what's in the past, what's present, [50:27] uh, JEPPA is still very frequently used today for context optimization. [50:31] Uh, any, any questions about this? Yes. [50:34] So here for context optimization, we're taking one.

### P70 — Weight Optimization

页面图：`slides/p070.png`（本地）｜飞书图文版 P070

> 讲义文字（节选）：CS329Z: Engineering AI Agents Weight Optimization Conditions Context/Prompt Weights Which to Use? Agents

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Weight Optimization Conditions Context/Prompt Weights Which to Use? Agents

### P71 — Supervised Finetuning

页面图：`slides/p071.png`（本地）｜飞书图文版 P071

> 讲义文字（节选）：CS329Z: Engineering AI Agents Supervised Finetuning

**出现 1 · 51:36–51:44**（置信距离 4）

- **本页讲解**：[51:34] before, you'll be more familiar about. [51:36] So the first one we'll talk about is supervised fine tuning. [51:39] So these are very, very core algorithms, very commonly used. [51:44] So I want you to recall from lecture two the cross entropy loss, which
- **页前语境**：[51:15] But currently, the limit is that Pareto frontier requirement. [51:21] Yeah, good question. [51:23] Any other questions? [51:26] Cool. [51:27] Then we are going to talk about weight optimization, which [51:30] will be methods that perhaps if you've taken a large language model course
- **页后语境**：[51:48] we talked about. [51:49] It's the sum over every token in the vocabulary of the model. [51:54] We look at when we have an exact output that we are trying to fine tune on, [51:59] We say we score 1, or we set this y variable to 1 [52:04] when this is the correct token, and 0 when the token is not correct.

### P72 — Cross Entropy Loss

页面图：`slides/p072.png`（本地）｜飞书图文版 P072

> 讲义文字（节选）：CS329Z: Engineering AI Agents Cross Entropy Loss For every token in  the vocabulary 1 when this is the  token in the data  0 when this is not the  token in the data log probability of that  token Recall:

**出现 1 · 52:08–52:16**（置信距离 6）

- **本页讲解**：[52:04] when this is the correct token, and 0 when the token is not correct. [52:08] And then we just look at the log probability of that token. [52:11] And then we make it negative because you [52:13] want lower loss to be a good thing. [52:15] So basically, did we give a high probability
- **页前语境**：[51:48] we talked about. [51:49] It's the sum over every token in the vocabulary of the model. [51:54] We look at when we have an exact output that we are trying to fine tune on, [51:59] We say we score 1, or we set this y variable to 1
- **页后语境**：[52:17] to the correct token is our loss function. [52:20] And then we can do back propagation on this. [52:22] And so I also want you to recall instruction fine

### P73 — Recall:

页面图：`slides/p073.png`（本地）｜飞书图文版 P073

> 讲义文字（节选）：CS329Z: Engineering AI Agents Recall: Instruction Finetuning Image Credit: https://arxiv.org/pdf/2210.11416

**出现 1 · 52:22–52:48**（置信距离 2）

- **本页讲解**：[52:22] And so I also want you to recall instruction fine [52:24] tuning, which is when we give all of these instructions, [52:27] such as, please answer the following question, [52:29] what is the boiling point of nitrogen? [52:31] And we give an answer, and we fine-tune. [52:33] Basically, we just take all of these as instructions, [52:36] and then we do the cross-entropy loss. [52:39] We run the model, and we do the cross-entropy loss [52:41] on the actual outputs. [52:43] We want the model to output, and then we back-propagate. [52:46] So this is SFT. [52:47] And SFT for agents, what we will typically do
- **页前语境**：[52:15] So basically, did we give a high probability [52:17] to the correct token is our loss function. [52:20] And then we can do back propagation on this.
- **页后语境**：（无）

**出现 2 · 53:08–53:20**（置信距离 2）

- **本页讲解**：[53:07] So if we go back to the figure here, [53:10] it's like our instruction is going [53:13] to be whatever prompt we give for some agentic task. [53:17] And then our output is everything the teacher model [53:20] did to solve that task.
- **页前语境**：（无）
- **页后语境**：[53:22] And then we're going to be focusing

### P74 — SFT For Agents

页面图：`slides/p074.png`（本地）｜飞书图文版 P074

> 讲义文字（节选）：CS329Z: Engineering AI Agents SFT For Agents • Rollout teacher on agentic tasks.  • Post-train student models on teacher  completed tasks.  • Focus on diversity of tasks and environments.  • Student learns task execution.

**出现 1 · 52:48–53:08**（置信距离 4）

- **本页讲解**：[52:47] And SFT for agents, what we will typically do [52:51] is roll out a teacher on agentic tasks. [52:55] Then we look at successful trajectories, [52:56] Or in some cases, we trust the teacher enough [52:59] that we don't even check that they were successful. [53:01] And we then post-train the student model [53:05] on these teacher-completed tasks. [53:07] So if we go back to the figure here,
- **页前语境**：（无）
- **页后语境**：（无）

**出现 2 · 53:24–53:32**（置信距离 4）

- **本页讲解**：[53:22] And then we're going to be focusing [53:25] on a diversity of tasks and environments, [53:28] and hoping that the student learns the task execution from the teacher. [53:32] And so an example of this comes from this open thoughts agent paper.
- **页前语境**：[53:20] did to solve that task.
- **页后语境**：（无）

### P75 — Have a teacher

页面图：`slides/p075.png`（本地）｜飞书图文版 P075

> 讲义文字（节选）：CS329Z: Engineering AI Agents Have a teacher  model perform the  task and then train  on the outputs. Also possible to  verify the output of  the model  somehow and train  using rejection  sampling.

**出现 1 · 53:32–54:18**（置信距离 3）

- **本页讲解**：[53:32] And so an example of this comes from this open thoughts agent paper. [53:35] And they give this task, locate all files, case insensitive, [53:39] whose names end with .example.com under the current directory, [53:43] but ignore anything inside the beta subdirectory. [53:46] Capture both standard out and standard error of the command [53:49] for inclusion in the generated task. [53:51] And then it says, OK, this is the teacher agent. [53:55] It says, I need to capture both standard out [53:57] and standard error. [53:58] Here it writes a command. [54:00] The terminal responds with the response of that command, [54:04] and then it says, I should verify. …（另有 5 句）
- **页前语境**：（无）
- **页后语境**：[54:21] don't even always verify the accuracy of the teacher. [54:24] They just say, we're going to use very capable teachers, [54:27] and hopefully they can solve all the tasks that we've [54:29] of these data sets, and then they run this, [54:32] and then they sft a model on these outputs.

### P76 — OpenThoughts-Agent [Raoof et al., 2026] · Stay tuned for the Agent Data lectures!

页面图：`slides/p076.png`（本地）｜飞书图文版 P076

> 讲义文字（节选）：CS329Z: Engineering AI Agents OpenThoughts-Agent [Raoof et al., 2026] Image Credit: https://arxiv.org/pdf/2606.24855 Stay tuned for the Agent Data lectures!

**出现 1 · 54:34–54:54**（置信距离 4）

- **本页讲解**：[54:32] and then they sft a model on these outputs. [54:35] And so this was the pipeline that they use. [54:38] They source tasks from a bunch of papers and hugging face [54:42] repositories, and they mix them together [54:45] to find which ones are useful in conjunction with one another. [54:49] They filter to a few that they find to be very good. [54:52] They select a teacher model. [54:53] Interestingly, they find that you shouldn't always
- **页前语境**：[54:17] And so in the OpenThoughts agent paper, they actually [54:21] don't even always verify the accuracy of the teacher. [54:24] They just say, we're going to use very capable teachers, [54:27] and hopefully they can solve all the tasks that we've [54:29] of these data sets, and then they run this,
- **页后语境**：[54:56] use the best model as a teacher. [54:57] We'll talk about the intuition for this a little bit more [54:59] with on-policy distillation. [55:01] But sometimes, if you're going to use GPT 5.6 to train a 3B [55:06] model, that's not always the best, [55:08] because GPT 5.6 is so much more capable than that 3B model. [55:12] Then you're going to have problems where the model is

**出现 2 · 55:16–55:40**（置信距离 5）

- **本页讲解**：[55:15] not able to learn from it. [55:16] So you want to select a teacher that's actually closer a bit [55:19] to your student and capabilities. [55:21] You generate rollouts from that teacher. [55:23] Then you filter those rollouts based on some criteria. [55:26] And so they did like different length filtering and stuff. [55:28] But sometimes your filter might just be, was the teacher correct [55:31] if you have a verifier? [55:33] And then that's how you get your final recipe for fine tuning the model. [55:36] And I put this note here, stay tuned for the agent data lectures, [55:39] because I believe John, when he teaches that,
- **页前语境**：[54:56] use the best model as a teacher. [54:57] We'll talk about the intuition for this a little bit more [54:59] with on-policy distillation. [55:01] But sometimes, if you're going to use GPT 5.6 to train a 3B [55:06] model, that's not always the best, [55:08] because GPT 5.6 is so much more capable than that 3B model. [55:12] Then you're going to have problems where the model is
- **页后语境**：[55:42] is going to go a lot more in depth about some of these things. [55:45] But just to show you some results here,

### P77 — OpenThoughts-Agent [Raoof et al., 2026] · Finetuning on rollouts from a strong teacher h

页面图：`slides/p077.png`（本地）｜飞书图文版 P077

> 讲义文字（节选）：CS329Z: Engineering AI Agents OpenThoughts-Agent [Raoof et al., 2026] Image Credit: https://arxiv.org/pdf/2606.24855 Finetuning on rollouts from a strong teacher helps!

**出现 1 · 55:46–56:16**（置信距离 3）

- **本页讲解**：[55:45] But just to show you some results here, [55:48] they show that data set size on the x-axis and accuracy on the y-axis. [55:53] As you train on more data from all of these different benchmarks, [55:57] the model gets better. [55:58] So SFT is like a nice method when you have a strong teacher, [56:03] you have good data, you can just fine tune [56:05] and it looks like as your data size increases, [56:08] you can get models that are better and better. [56:10] And so SFT does a nice job of using a lot of data [56:13] to over time improve your model. [56:16] And just another example paper that I wanted to throw in
- **页前语境**：[55:39] because I believe John, when he teaches that, [55:42] is going to go a lot more in depth about some of these things.
- **页后语境**：（无）

### P78 — FireAct [Chen et al., 2023]

页面图：`slides/p078.png`（本地）｜飞书图文版 P078

> 讲义文字（节选）：CS329Z: Engineering AI Agents FireAct [Chen et al., 2023] Image Credit: https://arxiv.org/pdf/2310.05915 Finetune LLama2 on GPT-4 rollouts with various agent reasoning design patterns At inference time allow the model to select how to reason.

**出现 1 · 56:16–57:10**（置信距离 6）

- **本页讲解**：[56:16] And just another example paper that I wanted to throw in [56:19] is Fireact, which came out a little bit after React. [56:23] And it was about fine-tuning agents. [56:25] And so the idea here was just take a bunch of these questions [56:29] from all of these data sets, benchmarks, [56:32] and you run different reasoning design patterns. [56:36] I believe we talked about all of these in a prior lecture. [56:39] So we have chain of thought, react, reflection. [56:41] We run a capable teacher model, in this case, GPT-4, [56:45] and we generate trajectories. [56:46] They do check if they're correct [56:48] and remove the ones that aren't. …（另有 7 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P79 — FireAct [Chen et al., 2023]

页面图：`slides/p079.png`（本地）｜飞书图文版 P079

> 讲义文字（节选）：CS329Z: Engineering AI Agents FireAct [Chen et al., 2023] Image Credit: https://arxiv.org/pdf/2310.05915 Finetuning LLama2-13B on GPT-4 rollouts makes it  a better agent than prompted GPT-3.5

**出现 1 · 57:10–57:36**（置信距离 1）

- **本页讲解**：[57:09] rollouts and then they find that interestingly that when you prompt like [57:15] GBT 3.5 with React for instance you can actually get llama2 13b to be better [57:20] as an agent by doing this fire act. You get 34% accuracy versus 31% and [57:25] then when you fine-tune GBT 3.5 because OpenAI used to have all these [57:29] APIs that allowed you to fine-tune models, [57:30] you can even make it better. [57:32] But this was just showing that there's [57:34] some lift from doing this like teacher-based SFT.
- **页前语境**：（无）
- **页后语境**：[57:37] Any questions about SFT? [57:38] That should hopefully be a pretty straightforward method, [57:41] but very, very commonly used. [57:44] Yes. [57:48] Yeah, so there's actually many, many distillation algorithms. [57:50] But yes, people call this distillation. [57:52] There's hard distillation, which [57:54] is what I just talked about. [57:55] SFT is like hard distillation.

### P80 — Reinforcement Learning

页面图：`slides/p080.png`（本地）｜飞书图文版 P080

> 讲义文字（节选）：CS329Z: Engineering AI Agents Reinforcement Learning

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Reinforcement Learning

### P81 — RL For Agents

页面图：`slides/p081.png`（本地）｜飞书图文版 P081

> 讲义文字（节选）：CS329Z: Engineering AI Agents RL For Agents • Rollout student on agentic tasks.  • Reward the student for successfully  completing the task.  • Focus on varying environments and task  complexity.  • Verifiability is key.

**出现 1 · 58:18–58:38**（置信距离 2）

- **本页讲解**：[58:16] Cool, let's talk about reinforcement learning. [58:18] So reinforcement learning for agents, the way that we typically do this, [58:22] is we are going to roll out the student on agentic tasks [58:25] and reward the student for successfully completing the task. [58:29] And we will, again, focus on varying the environments [58:31] And also, tax complexity is another thing that you vary in RL. [58:35] But verifiability of the task is super key here.
- **页前语境**：[57:56] Then we're going to talk about on-policy distillation [57:58] in a bit, which is doing more, if you have an open weight [58:01] or white box model, you can do even more from it. [58:05] Here, you can do this because you just can take the traces from the teacher [58:08] model, but there's actually cool things you [58:10] can do if you have access to the weights in the model, too. [58:12] Good question. [58:13] Any other questions?
- **页后语境**：[58:38] What does verifiability mean? [58:39] Well, a lot of times, it's like, can you get a truly verifiable reward, [58:43] which is nice for coding. [58:44] You can pass unit tests and stuff like that. [58:46] You can also use an LM as a judge if verifiability isn't strictly [58:49] possible in your environment. [58:51] But you do need some way of assigning a reward. [58:54] And so just to go back to the open thoughts agent paper,

### P82 — External reward

页面图：`slides/p082.png`（本地）｜飞书图文版 P082

> 讲义文字（节选）：CS329Z: Engineering AI Agents External reward  verifies if the task  was completed  successfully. Run several times  within a group and  several groups to a  batch.

**出现 1 · 58:54–59:22**（置信距离 5）

- **本页讲解**：[58:54] And so just to go back to the open thoughts agent paper, [58:56] I took the exact same example. [58:58] But here, we might have a ground truth of this was the expected output. [59:03] And so if we get an exact match when we compare the output file [59:07] to the expected output file, then we give it a reward. [59:10] And then the student model gets rewarded for doing that. [59:13] And I'll show you algorithmically how that actually happens. [59:16] But yeah, so we just run this several times and run several tasks to do this.
- **页前语境**：[58:35] But verifiability of the task is super key here. [58:38] What does verifiability mean? [58:39] Well, a lot of times, it's like, can you get a truly verifiable reward, [58:43] which is nice for coding. [58:44] You can pass unit tests and stuff like that. [58:46] You can also use an LM as a judge if verifiability isn't strictly [58:49] possible in your environment. [58:51] But you do need some way of assigning a reward.
- **页后语境**：（无）

### P83 — （图示页）

页面图：`slides/p083.png`（本地）｜飞书图文版 P083

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2402.03300

**出现 1 · 59:22–59:54**（置信距离 5）

- **本页讲解**：[59:16] But yeah, so we just run this several times and run several tasks to do this. [59:23] So two methods that are used for reinforcement learning. [59:26] There are many, many more than this, but two common ones are PPO and GRPO. [59:31] And so this comes from this deep-seek math paper, I believe. [59:35] And the paper that actually came up with GRPO, [59:39] it's actually kind of interesting because GRPO is a very, very impactful method. [59:43] But it's buried on page 10 of a paper that's [59:46] talking about a dozen other things. [59:48] So it's kind of an interesting read. [59:50] But GRPO is actually very, very impactful. [59:52] So we're going to start by talking about PPO.
- **页前语境**：（无）
- **页后语境**：[59:55] The way that PPO works is we have our policy model, [59:57] this is the model that we're optimizing, [59:59] we generate an output. [60:00] input. [60:01] And then we score it on three different models. [60:04] So our reward model will be something that was trained, [60:08] or is like a verifiable reward from the environment. [60:11] But we train it to score the model. [60:14] We have the reference model, which

### P84 — Generate an Output

页面图：`slides/p084.png`（本地）｜飞书图文版 P084

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2402.03300 Generate an Output KL per Token One reward for  entire output Value per Token Per token reward Per token value Generalized  Advantage Estimate:  How useful is this  token compared to  other possible  tokens?

**出现 1 · 61:24–61:36**（置信距离 8）

- **本页讲解**：[61:21] This gives us a per token reward and a per token value. [61:25] We use this generalized advantage estimate, [61:27] which is how useful is this token compared to other possible tokens [61:30] that we could have output at this stage. [61:32] And this comes from a John Shulman paper. [61:35] And then ultimately, we use that to update the model.
- **页前语境**：[61:00] We use generalized advantage estimate to assign blame, basically, [61:04] to each token. [61:05] And then this gives us an advantage. [61:08] And we can use that to update our policy model. [61:10] So this is kind of what I just talked through, [61:13] but we generate an output. [61:14] We get the KL divergence per token. [61:17] We get one reward for the entire output. [61:19] And we get the value per token.
- **页后语境**：[61:41] Basically, was this token better than the average token we could have output? [61:45] If yes, then we give the model some boost to make that token more likely. [61:50] Otherwise, if it was less useful, we degrade that token. [61:53] And so this is how you kind of RL the model based on the reward.

### P85 — 1. Four Models to keep in memory!

页面图：`slides/p085.png`（本地）｜飞书图文版 P085

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2402.03300 1. Four Models to keep in memory!

**出现 1 · 61:56–62:20**（置信距离 6）

- **本页讲解**：[61:53] And so this is how you kind of RL the model based on the reward. [61:57] So there's some challenges with PPO. [62:00] First of all, there's four models to keep in memory. [62:03] So yeah, all four of these have to be saved in memory [62:07] when you're running this, which the reward model, like I said, [62:10] could be an external reward from the environment. [62:13] But certainly, the reference model, value model, [62:16] and policy model all have to be in memory. [62:18] And that gets kind of expensive. [62:19] Also, there's two models that you have to train at every step.
- **页前语境**：[61:35] And then ultimately, we use that to update the model. [61:41] Basically, was this token better than the average token we could have output? [61:45] If yes, then we give the model some boost to make that token more likely. [61:50] Otherwise, if it was less useful, we degrade that token.
- **页后语境**：（无）

### P86 — 1. Four Models to keep in memory! · 2. Two Models to train every step!

页面图：`slides/p086.png`（本地）｜飞书图文版 P086

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2402.03300 1. Four Models to keep in memory! 1. Four Models to keep in memory! 2. Two Models to train every step!

**出现 1 · 62:20–62:26**（置信距离 6）

- **本页讲解**：[62:19] Also, there's two models that you have to train at every step. [62:22] The value model is a trained model that updates as the policy model updates.
- **页前语境**：（无）
- **页后语境**：[62:26] So you now have two models to take a gradient step on, [62:28] which means you have to have the optimizer state and all of that [62:32] saved in memory as well. [62:33] And it's also time-expensive. [62:38] Then there's also several expensive per token steps,

### P87 — 1. Four Models to keep in memory! · 2. Two Models to train every step!

页面图：`slides/p087.png`（本地）｜飞书图文版 P087

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2402.03300 1. Four Models to keep in memory! 1. Four Models to keep in memory! 2. Two Models to train every step! 2. Two Models to train every step! 3. Several (expensive) per token steps!

**出现 1 · 62:38–62:50**（置信距离 3）

- **本页讲解**：[62:38] Then there's also several expensive per token steps, [62:41] since we're computing the generalized advantage estimate, which [62:43] requires computing the value over all tokens. [62:46] And so you have the forward pass over all of these value tokens.
- **页前语境**：[62:22] The value model is a trained model that updates as the policy model updates. [62:26] So you now have two models to take a gradient step on, [62:28] which means you have to have the optimizer state and all of that [62:32] saved in memory as well. [62:33] And it's also time-expensive.
- **页后语境**：[62:50] And so these are some problems, I guess, with PPO, [62:53] that GRPO resolves.

### P88 — Generate a Group of

页面图：`slides/p088.png`（本地）｜飞书图文版 P088

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2402.03300 Generate a Group of  Outputs Per Output Rewards Token Level KL Group  Advantage

**出现 1 · 62:54–63:24**（置信距离 6）

- **本页讲解**：[62:53] that GRPO resolves. [62:55] So if we look at GRPO, we start with the policy model, [62:58] and we output several outputs. [63:00] So we try to solve the task many, many times. [63:03] And this creates what we call a group. [63:07] Then we have token level KL still. [63:10] But our reward is per output. [63:12] And now we have several rewards. [63:14] And so every one of these outputs, we gave it a reward. [63:18] And then we get a group advantage. [63:20] And I'm going to show you this in some equations. [63:22] But basically, what we look at is, first of all,
- **页前语境**：[62:46] And so you have the forward pass over all of these value tokens. [62:50] And so these are some problems, I guess, with PPO,
- **页后语境**：（无）

### P89 — 1. Three Models to keep in memory! Also “Reward Model” · doesn’t have to be a model.

页面图：`slides/p089.png`（本地）｜飞书图文版 P089

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2402.03300 1. Three Models to keep in memory!  Also “Reward Model”  doesn’t have to be a model.

**出现 1 · 63:24–63:36**（置信距离 8）

- **本页讲解**：[63:22] But basically, what we look at is, first of all, [63:26] we have three models to keep in memory. [63:28] So and the reward model, like I said, [63:29] It doesn't even have to be a model. [63:30] So we really just care about keeping our policy [63:32] model and our reference model in memory. [63:34] We no longer need a value estimate.
- **页前语境**：（无）
- **页后语境**：[63:37] And then only one model to train at every step. [63:40] And only the KL is per token.

### P90 — 1. Three Models to keep in memory! Also “Reward Model” · doesn’t have to be a model.

页面图：`slides/p090.png`（本地）｜飞书图文版 P090

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2402.03300 1. Three Models to keep in memory!  Also “Reward Model”  doesn’t have to be a model. 2. One Model to train every step!

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2402.03300 1. Three Models to keep in memory!  Also “Reward Model”  doesn’t have to be a model. 2. One Model to tr

### P91 — 1. Three Models to keep in memory! Also “Reward Model” · doesn’t have to be a model.

页面图：`slides/p091.png`（本地）｜飞书图文版 P091

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2402.03300 1. Three Models to keep in memory!  Also “Reward Model”  doesn’t have to be a model. 2. One Model to train every step! 3. Only KL is per token, everything else is sequence level! Token Level KL

**出现 1 · 63:42–63:48**（置信距离 6）

- **本页讲解**：[63:40] And only the KL is per token. [63:42] Everything else is at the whole output level. [63:45] So this becomes a lot more efficient. [63:48] And so let's talk about how this advantage calculation is done.
- **页前语境**：[63:34] We no longer need a value estimate. [63:37] And then only one model to train at every step.
- **页后语境**：（无）

### P92 — Advantage Calculation

页面图：`slides/p092.png`（本地）｜飞书图文版 P092

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2402.03300 Advantage Calculation Compute the z-score for each output reward!

**出现 1 · 63:48–64:10**（置信距离 5）

- **本页讲解**：[63:48] And so let's talk about how this advantage calculation is done. [63:50] So how do we do advantage calculation without a value model? [63:54] And so the idea is we actually just compute [63:57] the z score for every output reward. [63:59] So like I said, we have our policy model [64:02] that outputs all of these different potential rollouts. [64:06] And then our reward model gives them, [64:08] let's say it's a coding task, actually. [64:10] We try to solve the coding task a dozen times.
- **页前语境**：（无）
- **页后语境**：[64:12] And maybe three out of those times, [64:15] we maybe have 10 unit tests. [64:17] And so 70% of the unit tests pass on these three, [64:20] and 60% pass on these three. [64:22] And so our reward is, how many unit tests did we pass?

**出现 2 · 64:24–65:00**（置信距离 6）

- **本页讲解**：[64:22] And so our reward is, how many unit tests did we pass? [64:25] And so then we can compute our advantage [64:27] based on the mean reward. [64:30] So maybe on average, we pass 40% of test cases. [64:33] And so some of those rollouts will have passed 7 out of 10. [64:36] And the average one passed 4 out of 10. [64:39] So then a particular output was better than the other outputs [64:42] we can say, because it had a higher reward. [64:45] And then we divide by the standard deviation. [64:47] This is how we make it a z-score. [64:49] And so you can say, how many standard deviations above the mean [64:52] was i? …（另有 4 句）
- **页前语境**：[64:10] We try to solve the coding task a dozen times. [64:12] And maybe three out of those times, [64:15] we maybe have 10 unit tests. [64:17] And so 70% of the unit tests pass on these three, [64:20] and 60% pass on these three.
- **页后语境**：[65:02] This is the GRPO update rule. [65:05] And so let's talk about this piece by piece. [65:09] So this is the expectation over a prompt pulled from our data set [65:13] and a group of sampled outputs for that prompt. [65:16] So this is this whole idea of we're sampling multiple outputs here [65:20] for a given query that we've sampled from our pool of tasks.

### P93 — Expectation over a prompt pulled from our dataset, and a

页面图：`slides/p093.png`（本地）｜飞书图文版 P093

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2402.03300 Expectation over a prompt pulled from our dataset, and a  group of sampled outputs for that prompt. Avg over  group Avg over  tokens in  response How important is this  token based on our  new policy compared  to our old Ad

**出现 1 · 65:29–65:55**（文本对齐）

- **本页讲解**：[65:29] to get our update rule, our score. [65:32] And we are going to look at how important was this token based on our new policy compared [65:37] to our old. [65:38] So all this is looking at is how likely was this token to be output by our current policy [65:43] that we're optimizing divided by how likely was this token to be output by our old policy. [65:48] So this gives you basically a score. [65:50] If you get 1.0, it means it was equally likely [65:53] pre and post our optimization. [65:55] If you get above one, it means our optimization
- **页前语境**：[65:05] And so let's talk about this piece by piece. [65:09] So this is the expectation over a prompt pulled from our data set [65:13] and a group of sampled outputs for that prompt. [65:16] So this is this whole idea of we're sampling multiple outputs here [65:20] for a given query that we've sampled from our pool of tasks. [65:24] We're going to average over the group and average over the number of tokens in the response
- **页后语境**：[65:58] has pushed this to be a more likely token. [66:00] If it's below one, it means this was a less likely token. [66:04] We multiply this by the advantage,

**出现 2 · 66:04–66:54**（置信距离 6）

- **本页讲解**：[66:04] We multiply this by the advantage, [66:05] which remember we computed based on how good was this output [66:08] compared to other outputs. [66:11] And then this is like a sort of stability thing [66:14] where it's like, basically, in RL, [66:17] you could end up pushing the model really, really far down [66:19] a path that's like, the model already [66:21] knows that this was a good thing to do, [66:24] and it ended up being really good, [66:26] and you could keep pushing it. [66:27] we clip the reward to essentially stay within a certain bounds [66:32] so we're not over-optimizing on a particular trace that's really good. …（另有 8 句）
- **页前语境**：[65:55] If you get above one, it means our optimization [65:58] has pushed this to be a more likely token. [66:00] If it's below one, it means this was a less likely token.
- **页后语境**：[66:56] Otherwise, I'll talk about a real-world example. [67:00] So this comes from the deep-seq R1 paper.

### P94 — Real World Example

页面图：`slides/p094.png`（本地）｜飞书图文版 P094

> 讲义文字（节选）：CS329Z: Engineering AI Agents Real World Example Image Credit: https://arxiv.org/pdf/2501.12948

**出现 1 · 67:02–67:36**（置信距离 1）

- **本页讲解**：[67:00] So this comes from the deep-seq R1 paper. [67:03] And essentially, they take the base model, [67:06] and they run RL on it to produce deep-seq R10. [67:09] Then they sample from that to get reasoning prompts [67:11] that they then use to cold start SFT for the base model again. [67:16] And they run RL on that. [67:17] And they do this iterative process. [67:19] And then now they have SFT again and RL again. [67:22] And this is how they produce deep-seq R1. [67:24] So I wanted to show this just to make the case that people [67:26] to use, you can actually RL from nothing to get a model that can actually [67:30] do reasoning. …（另有 2 句）
- **页前语境**：[66:54] So any questions about that? [66:56] Otherwise, I'll talk about a real-world example.
- **页后语境**：（无）

### P95 — GRPO vs PPO for DeepSeekR1

页面图：`slides/p095.png`（本地）｜飞书图文版 P095

> 讲义文字（节选）：CS329Z: Engineering AI Agents GRPO vs PPO for DeepSeekR1 Image Credit: https://arxiv.org/pdf/2501.12948

**出现 1 · 67:36–67:50**（置信距离 5）

- **本页讲解**：[67:36] And then we have GRPO versus PPO for deep-seq R1. [67:40] And you can see that they find that GRPO was better on doing these math tasks, [67:46] which is nice because it's also simpler to run, more efficient.
- **页前语境**：（无）
- **页后语境**：[67:50] OK, question. [67:59] Yeah, yeah. [68:00] So the question is, what would you focus on in SFT [68:02] and what would you focus on in RL? [68:04] Typically, the SFT is almost meant to bootstrap [68:07] reasoning in the model. [68:08] So you start from a base model that can't do reasoning.

### P96 — On-Policy Distillation

页面图：`slides/p096.png`（本地）｜飞书图文版 P096

> 讲义文字（节选）：CS329Z: Engineering AI Agents On-Policy Distillation

**出现 1 · 69:42–69:48**（置信距离 6）

- **本页讲解**：[69:40] and I have to go a little quick because we're running out of time, [69:42] is on-policy distillation. [69:44] But I do think this method has a really elegant motivation. [69:47] And so the example I want to show you
- **页前语境**：[69:19] you still? Oh, the question is, if you do RL and realize that it was worse than the [69:23] SOT, would you still do it? I mean, I think this is all dependent on your setting, but [69:26] Probably not. [69:27] I think, yeah, if the SOT is better, just do that. [69:30] Yeah, good question. [69:32] But sometimes SOT isn't an option, [69:33] like if you're training a frontier model [69:35] and you don't have a teacher. [69:36] Yeah, cool. [69:38] The last method we'll talk about here,
- **页后语境**：（无）

### P97 — It’s handy to get chess coaching on a game you actually

页面图：`slides/p097.png`（本地）｜飞书图文版 P097

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://thinkingmachines.ai/blog/on-policy-distillation/ It’s handy to get chess coaching on a game you actually  played rather than a game you just observed.

**出现 1 · 69:48–69:54**（置信距离 1）

- **本页讲解**：[69:47] And so the example I want to show you [69:49] comes from this Thinking Machines blog post, which [69:52] is this chess game. [69:54] And so you can learn chess a few ways.
- **页前语境**：（无）
- **页后语境**：[69:57] One way you could learn chess is you could go on YouTube [70:01] and watch Magnus Carlsen and Hikaru, some of the best chess [70:05] players in the world, watch them play their games [70:07] and talk about what they did. [70:09] But I would argue if this is the only way [70:11] that you try to learn chess, you probably [70:13] won't get very good at chess.

**出现 2 · 69:54–70:46**（文本对齐）

- **本页讲解**：[69:52] is this chess game. [69:54] And so you can learn chess a few ways. [69:57] One way you could learn chess is you could go on YouTube [70:01] and watch Magnus Carlsen and Hikaru, some of the best chess [70:05] players in the world, watch them play their games [70:07] and talk about what they did. [70:09] But I would argue if this is the only way [70:11] that you try to learn chess, you probably [70:13] won't get very good at chess. [70:14] Because these guys are elo 2700, 3000, stuff like that. [70:19] And so you're watching the best of the best [70:22] play games that are getting into moves that you'll never see. …（另有 10 句）
- **页前语境**：[69:47] And so the example I want to show you [69:49] comes from this Thinking Machines blog post, which
- **页后语境**：（无）

### P98 — SFT vs RL vs On Policy Distillation

页面图：`slides/p098.png`（本地）｜飞书图文版 P098

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://thinkingmachines.ai/blog/on-policy-distillation/ SFT vs RL vs On Policy Distillation RL SFT On Policy  Distillation

**出现 1 · 70:46–71:11**（文本对齐）

- **本页讲解**：[70:45] On the other instance, you're trying things and learning [70:48] from the trials. [70:49] So this is the idea of on-policy distillation. [70:52] And so here's an example of SFT versus RL versus [70:55] on-policy distillation. [70:56] We start with a prompt. [70:58] What is the answer to this question? [71:00] And then we have SFT, where the teacher solves the problem. [71:04] And we use the cross-entropy loss, and we train the [71:07] student, how likely was it to predict each of these tokens? [71:09] And we update based on that.
- **页前语境**：（无）
- **页后语境**：[71:11] But maybe our student was actually not even in the [71:15] ballpark, right? [71:16] It didn't know order of operations. [71:17] And so it said 5 plus 2 is 7, and then does this [71:20] multiplication, which is completely incorrect. [71:23] And so we get reward 0. [71:25] This is also not that great, because the student has [71:28] learned that it was wrong, but it's very confusing. [71:31] It doesn't know where it messed up.

**出现 2 · 71:34–72:12**（置信距离 4）

- **本页讲解**：[71:33] So on policy distillation, if we have access to the log [71:37] probabilities of the teacher, so it does have to be a white [71:40] box model, but then we can take what the student output, [71:43] and we can score each of these tokens based on how [71:45] likely the teacher was to output that token. [71:48] And so we can say, we start with 5 plus. [71:51] And then all of a sudden, the student had output 2. [71:54] And the teacher says, that was a really, really bad next token to output, [71:57] because you're dropping the parentheses. [71:59] And so this is now. [72:00] not a good order to, to, to run this task. [72:03] Um, and so this is the idea of …（另有 3 句）
- **页前语境**：[71:11] But maybe our student was actually not even in the [71:15] ballpark, right? [71:16] It didn't know order of operations. [71:17] And so it said 5 plus 2 is 7, and then does this [71:20] multiplication, which is completely incorrect. [71:23] And so we get reward 0. [71:25] This is also not that great, because the student has [71:28] learned that it was wrong, but it's very confusing. [71:31] It doesn't know where it messed up.
- **页后语境**：（无）

### P99 — SFT vs RL vs On Policy Distillation

页面图：`slides/p099.png`（本地）｜飞书图文版 P099

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://thinkingmachines.ai/blog/on-policy-distillation/ SFT vs RL vs On Policy Distillation

**出现 1 · 72:12–72:42**（置信距离 5）

- **本页讲解**：[72:10] instead of the students and you do it on policy. [72:14] So here's the comparison. [72:16] We say our sampling for [72:18] supervised fine tuning versus reinforcement learning versus on policy distillation. [72:21] Our sampling is off policy for SFT because it's [72:24] the teacher's policy that we're sampling from. [72:26] Whereas reinforcement learning and on policy distillation, [72:28] We're sampling from the student both times. [72:30] And the reward signal is dense for both SFT and on-policy [72:35] distillation because per token, we have a score. [72:38] But reinforcement learning is sparse because we only get a [72:40] reward on the entire output.
- **页前语境**：（无）
- **页后语境**：[72:42] And so this is the loss function that we use. [72:45] It's the reverse KL divergence.

### P100 — On Policy Distillation Loss

页面图：`slides/p100.png`（本地）｜飞书图文版 P100

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://thinkingmachines.ai/blog/on-policy-distillation/ On Policy Distillation Loss Student logprobs  minus teacher  logprobs for each  token Expectation over  response sampled  from policy

**出现 1 · 72:46–72:56**（置信距离 5）

- **本页讲解**：[72:45] It's the reverse KL divergence. [72:46] And we're essentially saying the expectation over the [72:48] response that's sampled from the policy. [72:50] And we just look at the difference in the log problems [72:52] between the student and the teacher. [72:54] That's what this is saying. [72:56] And so an example, this is like a problem which
- **页前语境**：[72:40] reward on the entire output. [72:42] And so this is the loss function that we use.
- **页后语境**：（无）

### P101 — On Policy Distillation Example

页面图：`slides/p101.png`（本地）｜飞书图文版 P101

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://thinkingmachines.ai/blog/on-policy-distillation/ On Policy Distillation Example

**出现 1 · 72:56–73:40**（置信距离 4）

- **本页讲解**：[72:56] And so an example, this is like a problem which [72:59] is meant to be testing real world reasoning. [73:01] We place ice cubes in a frying pan, [73:03] and then we give it a math problem. [73:04] We add five ice cubes, and then we doubled it. [73:07] And this is just to be distracting. [73:09] And then the student outputs how many total ice cubes are in the pan. [73:13] The answer you're supposed to output is zero [73:15] because the frying pan is on and the ice cubes are going to melt. [73:18] But the student does a whole math problem [73:19] to determine that there's 20 ice cubes in the frying pan [73:22] after like an hour. …（另有 4 句）
- **页前语境**：（无）
- **页后语境**：[73:41] that the point of the problem is that you understand the physical intuition [73:44] that the ice cubes will melt. [73:46] And so I'm moving a bit quickly here just in the interest of time. [73:49] But just a real world example is training the QEN 3 model series.

### P102 — Real Model Example

页面图：`slides/p102.png`（本地）｜飞书图文版 P102

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://thinkingmachines.ai/blog/on-policy-distillation/ Real Model Example

**出现 1 · 73:50–74:28**（置信距离 7）

- **本页讲解**：[73:49] But just a real world example is training the QEN 3 model series. [73:54] So they start by taking their base models. [73:56] They do SFT on long chain of thought. [73:58] They do reasoning RL. [74:00] They add more thinking to the model. [74:04] They do more RL. [74:06] And they get these really capable large models, [74:09] 235B, 22 billion active parameters, and 32B. [74:13] And then for all of their smaller models, [74:16] they want to just take the base models [74:18] and do on-policy distillation from these teachers. [74:21] And so this is how they produce all the QEN models that …（另有 2 句）
- **页前语境**：[73:39] and stuff like that, because the teacher understands [73:41] that the point of the problem is that you understand the physical intuition [73:44] that the ice cubes will melt. [73:46] And so I'm moving a bit quickly here just in the interest of time.
- **页后语境**：（无）

### P103 — On Policy Distillation Results

页面图：`slides/p103.png`（本地）｜飞书图文版 P103

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://thinkingmachines.ai/blog/on-policy-distillation/ On Policy Distillation Results On-policy distillation was more efficient and produced better models than RL.

**出现 1 · 74:28–75:00**（置信距离 3）

- **本页讲解**：[74:27] And they actually find that you could have done the same RL [74:30] process with the models. [74:32] And so this is looking at off-policy distillation, [74:37] which is SFT. [74:39] And they find that you got like 55% accuracy on AME. [74:44] With reinforcement learning, we can get up to 67% accuracy. [74:47] But with on-policy distillation, [74:48] we get highest of 74% accuracy. [74:51] And it actually was way less expensive to do this. [74:53] We did it in fewer GPU hours. [74:55] So this is a strong motivation for on-policy distillation. [74:59] And then this slide is.
- **页前语境**：（无）
- **页后语境**：（无）

### P104 — Weight Optimization Summary

页面图：`slides/p104.png`（本地）｜飞书图文版 P104

> 讲义文字（节选）：CS329Z: Engineering AI Agents Weight Optimization Summary

**出现 1 · 75:00–75:06**（置信距离 2）

- **本页讲解**：[74:59] And then this slide is. [75:00] It's just kind of comparing the three of where [75:02] do we get the trajectories, where does learning signal come from, [75:05] and what is the objective function.
- **页前语境**：（无）
- **页后语境**：[75:06] So I just put this as a little reference for you, [75:09] but we covered all of this in the prior slides. [75:12] So sorry I'm going a little quick here, [75:14] but any questions about on-policy distillation? [75:17] Yeah. [75:18] So with enough GPU hours, wouldn't [75:20] on-policy distillation on SFT converge to the same model? [75:24] Yeah, the question is, with enough GPU hours,

### P105 — Optimization with Agents

页面图：`slides/p105.png`（本地）｜飞书图文版 P105

> 讲义文字（节选）：CS329Z: Engineering AI Agents Optimization with Agents Conditions Context/Prompt Weights Which to Use? Agents

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Optimization with Agents Conditions Context/Prompt Weights Which to Use? Agents

### P106 — Self Improvement

页面图：`slides/p106.png`（本地）｜飞书图文版 P106

> 讲义文字（节选）：CS329Z: Engineering AI Agents Self Improvement

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Self Improvement

### P107 — Darwin Gödel Machine [Zhang et al., 2026] · Select parents to self-modify proportionally t

页面图：`slides/p107.png`（本地）｜飞书图文版 P107

> 讲义文字（节选）：CS329Z: Engineering AI Agents Darwin Gödel Machine [Zhang et al., 2026] Image Credit: https://arxiv.org/pdf/2505.22954 Select parents to self-modify proportionally to performance and  inversely proportional  to the number of children.

**出现 1 · 75:50–76:22**（置信距离 3）

- **本页讲解**：[75:48] First of all, we'll talk about self-improvement. [75:50] So there's this paper called the Darwin-Godal machine. [75:53] And the idea is that the agent modifies its own harness. [75:56] And so we start with a archive of all of these things [76:00] that we tried, and these are full commits in a repo history. [76:04] And then we allow the model. [76:06] It's running its own code, and it can self-modify. [76:09] So we select the parent to self-modify, [76:12] proportional to the performance scores on some benchmark, [76:15] and inversely proportional to the number of children. [76:17] So we're trying to explore more. [76:19] And then we evaluate, and we add this as a child. …（另有 1 句）
- **页前语境**：[75:30] I don't know the theoretical computations behind it, [75:33] but intuitively, I think, yes, in the limit. [75:36] If you're spending a lot, a lot of compute, yeah. [75:38] Good question. [75:40] Any other questions? [75:43] Cool, then I'm going to talk about optimization [75:46] with agents, which can be a quick section.
- **页后语境**：（无）

### P108 — Darwin Gödel Machine [Zhang et al., 2026]

页面图：`slides/p108.png`（本地）｜飞书图文版 P108

> 讲义文字（节选）：CS329Z: Engineering AI Agents Darwin Gödel Machine [Zhang et al., 2026] Image Credit: https://arxiv.org/pdf/2505.22954

**出现 1 · 76:22–76:46**（置信距离 4）

- **本页讲解**：[76:21] And so you can see we have this sort of branching history of all [76:24] of these harnesses that we tried, and we over time learn. [76:28] These are things that you should include in your harness. [76:30] So on context limit, you should compact. [76:33] It was something that it discovered that you should summarize your context. [76:37] And things about history aware patch generations, [76:40] more granular file viewing, all of these things [76:43] are edits that it made to its own code. [76:46] And you can see over time, the model, over iterations, it self-improves
- **页前语境**：（无）
- **页后语境**：（无）

### P109 — Darwin Gödel Machine [Zhang et al., 2026] · Both the self-improvement (parent modifies its

页面图：`slides/p109.png`（本地）｜飞书图文版 P109

> 讲义文字（节选）：CS329Z: Engineering AI Agents Darwin Gödel Machine [Zhang et al., 2026] Image Credit: https://arxiv.org/pdf/2505.22954 Both the self-improvement (parent modifies itself rather than meta-agent) AND the  exploration (returning to prior parents instead of always building on latest) were critical.

**出现 1 · 76:46–77:20**（置信距离 3）

- **本页讲解**：[76:46] And you can see over time, the model, over iterations, it self-improves [76:51] and modifies itself. [76:53] And the open-ended exploration and self-improvement [76:56] were both necessary. [76:57] So the self-improvement idea is the model, the parent is modifying itself [77:02] rather than you have some meta agent that just modifies [77:04] all of the potential candidate children. [77:08] And the open-ended exploration is that idea [77:10] of sampling past things in the trace, in the history, [77:14] rather than always building on your latest or greatest model. [77:17] And so they find that you get better performance by doing that.
- **页前语境**：（无）
- **页后语境**：（无）

### P110 — Meta-Harness

页面图：`slides/p110.png`（本地）｜飞书图文版 P110

> 讲义文字（节选）：CS329Z: Engineering AI Agents Meta-Harness Image Credit: https://arxiv.org/pdf/2603.28052 Allow a meta agent to see ALL prior experience and decide what to edit next.

**出现 1 · 77:20–77:30**（置信距离 3）

- **本页讲解**：[77:17] And so they find that you get better performance by doing that. [77:20] And then this meta harness paper is very similar. [77:22] Idea is an agent is writing harness code and looking at all of the things [77:27] that it's tried in the past and just iterating on harness code. [77:30] They find that the meta harness is better
- **页前语境**：（无）
- **页后语境**：（无）

### P111 — Meta-Harness

页面图：`slides/p111.png`（本地）｜飞书图文版 P111

> 讲义文字（节选）：CS329Z: Engineering AI Agents Meta-Harness Image Credit: https://arxiv.org/pdf/2603.28052 Over time the meta-agent can use the context to build better and better harnesses  for agents to solve domain-targeted problems.

**出现 1 · 77:30–77:42**（置信距离 3）

- **本页讲解**：[77:30] They find that the meta harness is better [77:33] than other evolution strategies and scores [77:35] highest on this terminal bench. [77:36] And so the idea is the agent can optimize itself. [77:39] And that's all I wanted to convey with that.
- **页前语境**：（无）
- **页后语境**：（无）

### P112 — Auto Research (Optimize Anything)

页面图：`slides/p112.png`（本地）｜飞书图文版 P112

> 讲义文字（节选）：CS329Z: Engineering AI Agents Auto Research (Optimize Anything)

**出现 1 · 77:42–77:48**（置信距离 7）

- **本页讲解**：[77:39] And that's all I wanted to convey with that. [77:43] Another thing to talk about is auto research. [77:45] This is an idea that I think many people have had, [77:47] but Andre Karpathy definitely popularized it.
- **页前语境**：（无）
- **页后语境**：（无）

### P113 — Auto-Research

页面图：`slides/p113.png`（本地）｜飞书图文版 P113

> 讲义文字（节选）：CS329Z: Engineering AI Agents Auto-Research Image Credit: https://www.cerebras.ai/blog/how-to-stop- your-autoresearch-loop-from-cheating Give agent access to repository.  Let it brainstorm, write a change.  Run  experiments to see if the change was positive.  If metrics improve, build upon  it, othe

**出现 1 · 77:48–78:10**（置信距离 5）

- **本页讲解**：[77:47] but Andre Karpathy definitely popularized it. [77:50] And so the idea is that you have an agent working in a repo, [77:53] And it can just read all of the context in that repo, [78:00] uh, execute experiments, look at if the metrics approved, [78:04] if so, accept the change, [78:06] if not revert the change, [78:07] log it to a log file and just keep repeating. [78:10] And, uh, so he has a specific prompt that he uses,
- **页前语境**：（无）
- **页后语境**：（无）

### P114 — Auto-Research Prompt

页面图：`slides/p114.png`（本地）｜飞书图文版 P114

> 讲义文字（节选）：CS329Z: Engineering AI Agents Auto-Research Prompt Image Credit: https://github.com/karpathy/autoresearch …

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Auto-Research Prompt Image Credit: https://github.com/karpathy/autoresearch …

### P115 — Auto-Research

页面图：`slides/p115.png`（本地）｜飞书图文版 P115

> 讲义文字（节选）：CS329Z: Engineering AI Agents Auto-Research Image Credit: https://github.com/karpathy/autoresearch

**出现 1 · 78:12–78:38**（置信距离 7）

- **本页讲解**：[78:10] And, uh, so he has a specific prompt that he uses, [78:13] but the setting that he really initialized using it [78:15] for was auto research of training models on his nano chat, [78:18] uh, speed run, nano GPT speed run. [78:21] And you can see that it's making edits to the code base, [78:23] like having the batch size, uh, [78:26] changing the warm down, um, [78:27] eventually it gets down all the way here to like [78:30] changing the random seed of training the model. [78:32] But you can see that the agent is just [78:34] trying to propose experiments and try things within the repo. [78:37] And so agents themselves are relatively capable optimizers.
- **页前语境**：（无）
- **页后语境**：（无）

### P116 — Optimization with Agents Summary

页面图：`slides/p116.png`（本地）｜飞书图文版 P116

> 讲义文字（节选）：CS329Z: Engineering AI Agents Optimization with Agents Summary • Agents are relatively capable optimizers.  • Set them up in an environment where they  can log results, ideate, and execute, and  they are pretty good at optimizing anything  that runs on software.  • The metric/evals becomes the most 

**出现 1 · 78:38–78:50**（置信距离 4）

- **本页讲解**：[78:37] And so agents themselves are relatively capable optimizers. [78:41] You can set them up in an environment [78:43] where they can log results, ideate, execute. [78:45] And then the metric and evals become the most critical part [78:48] to control. [78:50] So I think I'll pause on questions because we're at time,
- **页前语境**：（无）
- **页后语境**：[78:53] and I just want to get through the last bit. [78:55] Which strategy should you use?

### P117 — Which Strategy to Use

页面图：`slides/p117.png`（本地）｜飞书图文版 P117

> 讲义文字（节选）：CS329Z: Engineering AI Agents Which Strategy to Use Conditions Context/Prompt Weights Which to Use? Agents

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Which Strategy to Use Conditions Context/Prompt Weights Which to Use? Agents

### P118 — BetterTogether [Soylu et al., 2024]

页面图：`slides/p118.png`（本地）｜飞书图文版 P118

> 讲义文字（节选）：CS329Z: Engineering AI Agents BetterTogether [Soylu et al., 2024] Image Credit: https://aclanthology.org/2024.emnlp-main.597.pdf Sometimes it is best to optimize the prompts, then the weights, then the prompts again.

**出现 1 · 78:56–79:14**（置信距离 1）

- **本页讲解**：[78:55] Which strategy should you use? [78:58] Better Together is a paper that shows weight and prompt optimization [79:01] can work together to solve tasks. [79:03] And so they find that sometimes you should actually first [79:05] optimize the prompts, then the weights, and then the prompts again. [79:10] So this is kind of an interesting argument of sometimes using them [79:13] together is good.
- **页前语境**：[78:50] So I think I'll pause on questions because we're at time, [78:53] and I just want to get through the last bit.
- **页后语境**：（无）

### P119 — GEPA [Agrawal et al., 2026]

页面图：`slides/p119.png`（本地）｜飞书图文版 P119

> 讲义文字（节选）：CS329Z: Engineering AI Agents GEPA [Agrawal et al., 2026] Image Credit: https://arxiv.org/pdf/2507.19457 Prompt optimization is much more sample-efficient than RL.

**出现 1 · 79:14–79:28**（置信距离 1）

- **本页讲解**：[79:13] together is good. [79:14] The JEPPA paper shows that prompt optimization [79:17] can be more sample efficient than reinforcement learning. [79:20] And so this is showing number of rollouts. [79:22] And you can see that JEPPA in blue here [79:24] improves a lot faster than GRPO. [79:27] And the OpenThoughts agent paper shows you
- **页前语境**：（无）
- **页后语境**：（无）

### P120 — OpenThoughts-Agent [Raoof et al., 2026] · Weight optimization is more data hungry, but c

页面图：`slides/p120.png`（本地）｜飞书图文版 P120

> 讲义文字（节选）：CS329Z: Engineering AI Agents OpenThoughts-Agent [Raoof et al., 2026] Image Credit: https://arxiv.org/pdf/2606.24855 Weight optimization is more data hungry, but can effectively grow with thousands and  thousands of examples.

**出现 1 · 79:28–79:36**（置信距离 0）

- **本页讲解**：[79:27] And the OpenThoughts agent paper shows you [79:29] that over time, weight optimization is data hungry, [79:33] but it can make use of a lot of examples. [79:35] So reasons to use context optimization.
- **页前语境**：（无）
- **页后语境**：（无）

### P121 — Reasons to use context optimization

页面图：`slides/p121.png`（本地）｜飞书图文版 P121

> 讲义文字（节选）：CS329Z: Engineering AI Agents Reasons to use context optimization • Optimization for API Access models.  Some  strong models do not provide fine-tuning  access.  • Need to rerun optimization frequently and  quickly. Context optimization runs faster  and on simpler infrastructure than weight.  • Envi

**出现 1 · 79:36–79:58**（置信距离 2）

- **本页讲解**：[79:35] So reasons to use context optimization. [79:38] Optimization on API access models. [79:40] So some strong models don't provide fine tuning access. [79:43] So if you want to use the best model, [79:44] sometimes you have to do context optimization. [79:47] If you need to rerun optimization frequently, [79:48] like daily, something's changing about your system, [79:51] context optimization is a lot faster. [79:53] And environment interactions are expensive. [79:55] Every rollout is super expensive. [79:57] you want something that's sample efficient.
- **页前语境**：（无）
- **页后语境**：（无）

### P122 — Reasons to use weight optimization

页面图：`slides/p122.png`（本地）｜飞书图文版 P122

> 讲义文字（节选）：CS329Z: Engineering AI Agents Reasons to use weight optimization • Context Optimization fails. Especially for small  models sometimes instruction following skills are  minimal.  • You have a capable teacher and want a cheaper  model.  Distilling directly into a student model is  often effective.  • 

**出现 1 · 79:58–80:22**（置信距离 3）

- **本页讲解**：[79:57] you want something that's sample efficient. [79:59] Reasons to use weight optimization. [80:01] Context optimization might fail, especially for small models. [80:04] They aren't very prompt-sensitive sometimes. [80:07] You have a capable teacher, but you want a cheaper model, [80:09] then you can use distillation. [80:11] And your context is getting too long. [80:12] So sometimes these context optimizations [80:14] keep adding and adding and adding to your context. [80:17] And so you might want to do weight optimization [80:19] to prevent that from happening. [80:21] So that's my last slide.
- **页前语境**：（无）
- **页后语境**：（无）

### P123 — Summary

页面图：`slides/p123.png`（本地）｜飞书图文版 P123

> 讲义文字（节选）：CS329Z: Engineering AI Agents Summary SAS vs MAS Orchestration Communication Failure Modes Coordination

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Summary SAS vs MAS Orchestration Communication Failure Modes Coordination

### P124 — Summary

页面图：`slides/p124.png`（本地）｜飞书图文版 P124

> 讲义文字（节选）：CS329Z: Engineering AI Agents Summary • Conditions for Optimization  • Context Optimization  • Weight Optimization  • Optimization with Agents  • Which Strategy to Use

**出现 1 · 80:22–80:28**（置信距离 1）

- **本页讲解**：[80:21] So that's my last slide. [80:23] This was what we talked about today. [80:24] Sorry I went a little bit over, [80:26] but I appreciate everyone's time [80:27] and hopefully this was very useful to you guys.
- **页前语境**：（无）
- **页后语境**：（无）

### P125 — Guest Lecture next Monday!

页面图：`slides/p125.png`（本地）｜飞书图文版 P125

> 讲义文字（节选）：CS329Z: Engineering AI Agents Guest Lecture next Monday!

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Guest Lecture next Monday!

## 无投影时段（讲者镜头 / 白板）

### 00:00–01:06（1.1 分钟）

[00:05] Today's lecture is on optimization, [00:08] and I'm very excited to give this lecture because I, [00:12] if you recall a few weeks ago when I was presenting on DSPI, [00:15] I mentioned that optimization is the part of DSPI that I worked on most closely. [00:19] So I'd say I have good background knowledge on some of this optimization stuff, [00:23] and I'm looking forward to teaching it today. [00:26] Let's start with some announcements really quick. [00:28] So first of all, guest lecture next Monday, [00:32] and so that will be on terminal bench. [00:35] So please be sure to come. [00:37] I think we'll have two speakers and it should be a really, really engaging [00:40] talk. So I actually have a fun story while I was preparing this lecture where [00:43] I got to feel the AGI a little bit. [00:46] I have some slides you'll notice that come from a talk that I gave for one of [00:50] the papers that I'm presenting, but the format was completely different. [00:54] And so I was like, oh, I was talking to Dee and I was like, do you think it's [00:57] okay that the format is going to change mid presentation? And she's like, [01:00] why don't you just give this to Codex? So Codex went and reverse engineered. [01:04] I do my presentations in Keynote.

### 02:10–02:38（0.5 分钟）

[02:09] to quickly and accurately decipher the answer. [02:11] So let's do a show of hands. [02:13] And again, there is a correct answer, [02:15] but there's going to be no shame if you get it wrong. [02:17] So raise your hand if you think it's A. All right. [02:20] We've got maybe roughly a third of the class. [02:24] How about raise your hand if you think it's B? [02:27] OK, this is pretty even. [02:28] I would say maybe another third. [02:30] And then how about C? [02:31] Who thinks it's C? [02:32] And obviously, that should be a third, too. [02:34] So good, I'm glad everyone participated. [02:36] We summed to one. [02:37] The correct answer is actually the second one.

### 02:48–03:12（0.4 分钟）

[02:47] but there isn't really a clear reason [02:50] that you'd expect this prompt to be better than another. [02:53] Now, we'll talk a little bit about how [02:55] prompt engineering is changing, because models [02:57] are getting better. [02:58] But I think the interesting motiva- [03:00] here is you wouldn't really know a priority that one prompt is going to be [03:04] better than another so what we have to do is set up evals and run these prompts [03:09] and see which one actually works the best and this is the whole idea of [03:11] optimization. So optimization enables us to specify intent through data and evals

### 04:22–05:26（1.1 分钟）

[04:21] depending on your situation. [04:23] So any questions before we dive into the conditions [04:25] for optimization? [04:31] No questions? [04:32] OK. [04:33] So then first, conditions for optimization. [04:35] So I'm going to pull up a slide that we have talked about before, [04:38] which is these three pillars of AI systems. [04:41] And so we have the data. [04:43] You'll remember this from the frameworks lecture, potentially. [04:46] Data, rollouts, demonstrations, human feedback. [04:48] This is all the data that can power our system. [04:51] We have the system, which is actually the language model, [04:53] or workflow, or the agent. [04:55] And then we have a metric or evaluation benchmark [04:58] where we measure things like pass rate, exact match, LM, judge, [05:01] or things like cost and latency. [05:04] And so if we have all of these things, [05:06] these are the necessary components [05:08] to optimize an AI system. …（另有 8 句）

### 05:40–06:00（0.3 分钟）

[05:39] I think the answer to these questions [05:42] is actually less about fiddling with prompts. [05:44] So no, maybe we don't need to fiddle with prompts. [05:46] And yes, models are going to get better with scale. [05:48] But context optimization is actually about more [05:51] than prompt optimization. [05:52] So I know that my motivating example a second ago was telling the language model [05:56] to breathe, but we're going to talk about some more serious cases in a bit.

### 07:02–07:30（0.5 分钟）

[07:01] So I think this is a reason why you'd [07:03] want to use context optimization. [07:05] Prompt optimization, I'm calling it context optimization, [07:08] because I do think prompt optimization calls to mind things [07:10] like fiddling with the exact wording of things. [07:13] And that is less necessary with language models today. [07:16] They're getting very, very good. [07:17] But context optimization, I believe, [07:19] is something that's here to stay. [07:21] So any questions about is this necessary? [07:28] then let's talk about when to optimize.

### 07:46–08:36（0.8 分钟）

[07:44] So I think an example that you might recall [07:47] is we had the email parsing instance where [07:51] we were trying to get the date and time of calendar [07:54] events from emails so we could add them to our calendar. [07:57] And I think something that was nice about that [07:59] is we were able to write a very simple prompt, extract the date and time. [08:02] But there was more in our intent than was specified [08:06] in what we actually wrote there. [08:07] We cared about for system purposes. [08:10] We cared that it was using whatever ISO compliant date format [08:13] that we could parse to actually run this and send it off to the Calendar app. [08:19] We cared that if there were multiple events, that that was handled somehow. [08:23] And there was ways that we were not writing this [08:26] into our exact specification. [08:28] So this is an instance of where context optimization can [08:31] be useful, because we can learn the underlying hidden parts [08:34] of your intent and put that into the system.

### 09:50–10:13（0.4 分钟）

[09:47] So as underlying things change, let's say [09:50] we build our whole calendar tracking application with GPT 5.4 [09:56] And then GPT 6.1 comes out next, or someday GPT 7 [10:01] is going to come out. [10:02] And we care that our system still [10:04] works with the new models. [10:05] Then we can re-optimize the system. [10:07] If we've set up good evals, we can re-optimize [10:10] when a new model comes out. [10:11] And ideally, we're just getting the best performance [10:13] we can at every generation.

### 17:42–18:38（0.9 分钟）

[17:39] So then I'm going to say it's a negative sentiment. [17:42] And so we want to be able to get this chain of thought reasoning somehow, [17:48] even when we have unlabeled or unreasoning labeled examples. [17:52] We don't have reasoning for them. [17:53] So one paper that does this is a paper called STAR. [17:57] And so the idea is we can rejection sample our way to. [18:00] mining reasoning traces. [18:02] So they start with a question that they give to a large [18:04] language model. [18:06] And then they generate a rationale and an answer. [18:08] So this would be, if we were doing this movie review [18:11] example, like I gave it, the ending is universally panned. [18:14] I had it say, OK, I think that that's a negative thing [18:17] because panned is bad. [18:19] And so I'm going to say negative. [18:20] So we produce that. [18:22] Here's another example. [18:23] What can be used to carry a small dog? [18:25] We give it some choices, and it gives us a multiple [18:27] choice answer. …（另有 4 句）

### 19:12–19:38（0.4 分钟）

[19:10] But actually, we can bootstrap reasoning. [19:13] And we don't even need to fine-tune. [19:14] We can do context optimization. [19:16] So this comes from the DSPI paper itself in 2023. [19:22] But the idea was we just run the input [19:25] through the model or like LM system, we generate reasoning and output. [19:30] And then we test it on a metric. [19:32] If we score well, we keep this as an example. [19:35] And then we can run another input through, score poorly, then we discard it.

### 21:04–21:58（0.9 分钟）

[21:04] Yes, question. [21:06] Different combinations. [21:07] What are you, like, interchanging? [21:09] Yeah, so the question is, for the different combinations, [21:11] what are you interchanging? [21:12] You're actually just, we have a set that we said the model scored well [21:16] on these instances. [21:17] So let's say we have 30 examples now, 30 few shot examples. [21:21] And we specify with a hyperparameter, we want to put six in context. [21:25] So we randomly sample six of them, put them in context, run the whole [21:28] program on the dev set, and see what its score is. [21:30] Then we randomly sample another six, run it, see how it scores. [21:34] It's a very, very simple method. [21:35] All you're doing is changing what few shots examples are there. [21:38] And the way that we got the few shot examples [21:40] was this rejection sampling. [21:41] Does that make sense? [21:42] Awesome. [21:43] Good question. [21:43] I'm glad we had the clarifying question. …（另有 5 句）

### 22:04–23:34（1.5 分钟）

[22:03] is reflective optimization is about running the program in some way [22:08] and reflecting on what went well, what could be better, [22:10] and improving the system based on that. [22:13] So the first one that I will talk about is a 2024 paper called [22:17] Large Language Models as Optimizers, or they call their method OPRO. [22:22] And so this was a Google DeepMind paper. [22:26] And it's a simple idea. [22:29] So they start with running a generated solution through a meta prompt [22:36] here, where they have all of these different solutions [22:39] that they've tried. [22:41] So I guess the generated solutions. [22:43] So let's say this is like a math setting here. [22:48] So we're going to, this is actually the paper that [22:50] had the take a deep breath thing. [22:52] So let's use that as our motivating example. [22:55] So we say, take a deep breath and let's think step by step. [22:59] And then we run it on a whole bunch of math problems [23:01] that give us scores for how accurately we [23:03] scored on the math problems. [23:04] And we now have the combination of what we generated …（另有 11 句）

### 24:48–25:24（0.6 分钟）

[24:44] prompt, but not quite as good as this take a deep breath idea. [24:48] So any questions about this first foray [24:51] into reflective optimization? [24:55] Yes. [25:01] Yes, yes, you're using APIs. [25:03] And here, they're just using it as that meta-prompt model [25:05] that gets all of the context and writes a new instruction. [25:09] But yeah. [25:09] I'm asking about the accuracy, so when they ask you that is a good question. [25:18] You're saying, like, how do they control for non-determinism [25:19] when they run their evaluation? [25:22] I'll say two things. [25:22] So first of all, when they did all of their evaluations,

### 25:40–26:28（0.8 分钟）

[25:39] But in practice, we do often have [25:41] to run evaluations on the API. [25:42] And the kind of gold standard thing [25:45] is just to run multiple trials. [25:47] You just have to account for variance based on that. [25:49] Yeah, good question. [25:51] Any other questions? [25:52] Yes. [26:02] Like, these strategies can help them. [26:06] Yeah, this is a good question. [26:07] The question is, is there an intuition [26:09] for why these strategies will improve performance [26:12] besides just the empirical side? [26:14] I think I can say two things that come to mind. [26:17] First of all, it's like back in the era where we were doing these fiddles, [26:21] why did it help? [26:23] And then I can say today why it helps. [26:25] So back in this era, doing little fiddling to the prompt,

### 26:38–27:56（1.3 分钟）

[26:38] don't know if there's any really solid explorations of this, [26:41] but I think the colloquial intuition and common intuition [26:45] is that if models write their own prompts, [26:47] they're seeing things that come more from their training [26:49] distribution. [26:50] And so that can lead to better performance, [26:52] because the model is like, if you write a prompt that's [26:55] very different from what the model has been trained on, [26:58] then it's going to potentially perform more. [27:00] And so that was one reason why we wanted models to write their own prompts and tweak the prompts like this [27:06] And like part of the search process is also just trying to find things that were more similar to the training distribution of the model [27:12] But that that was back in this era now, and I'm gonna be talking about prompt optimization algorithms from today [27:18] Now the prompt optimization algorithms are more about getting that last mile specification and that's really why we do it [27:24] It's like you may have forgotten to say you need to do ISO [27:27] 8,600 format or whatever in the prompt, but when we run it, it can reflect and [27:32] say, I failed because I output the date in the wrong format, so I need to [27:35] incorporate that in the prompt. Stuff like that. It's a good question. There [27:39] are some theoretical papers on few-shot learning as like a Bayesian process and [27:44] stuff like that too, but I think this is the for the quick like one-minute [27:48] answer. That's what I'll say. Any other questions? Cool. Next paper I'm going to …（另有 1 句）

### 32:30–32:52（0.4 分钟）

[32:30] And so we take all of this, program summary, data summary, [32:33] successful traces, and tips, and we feed this [32:37] into the language model, and we get instructions [32:39] that we can use. [32:41] And so what do these instructions look like? [32:42] They look like using the provided petal length, [32:46] petal width, sepal length, and sepal width measurements [32:48] in centimeters, predict the iris species [32:50] accurately to save a critically endangered species [32:52] from extinction.

### 35:22–37:45（2.4 分钟）

[35:22] And so we take this, here's an example optimized module. [35:25] So here we started with, given the petal and sepal dimensions [35:28] in centimeters predict the iris species, we go, we run this, [35:32] and we say, given the critical situation in which [35:35] the rare species is on the brink of extinction here, [35:37] and this was a lot better. [35:39] So that's all for talking about Mipro V2. [35:45] Any questions about this, which I'd be happy to answer? [35:48] Yes. [35:54] Like, it's all good. [35:58] Yeah, the question is, do you monitor? [36:00] the things like the reasoning traces and make sure that this is correct. [36:03] So there are tools for observability that enable you to monitor things. [36:07] But in practice, we didn't do any reasoning trace monitoring and stuff. [36:12] You could try to make your metric based on that [36:15] and then enforce that you use an LM as a judge. [36:18] Was the reasoning faithful to get to the answer [36:20] and include that as a part of your metric? [36:22] In this example and in most of the work, [36:25] people just have an eval. …（另有 30 句）

### 39:38–40:00（0.4 分钟）

[39:38] Any questions? [39:38] Yes. [39:39] Are you thinking about that now, or? [39:44] Yeah, there's no, no, no. [39:45] So this is maybe something that's, it could be considered a strength [39:48] or a weakness of this paper, but they really [39:51] reuse terms from deep learning to not be deep learning things. [39:54] So this is not an embedding or anything like that. [39:58] This is literally having the model look at the response

### 40:16–41:33（1.3 分钟）

[40:15] Yeah, good question. [40:17] Any other questions? [40:20] Cool, then let's talk about genetic Pareto prompt evolution, [40:24] which the method is called JEPPA. [40:27] And so this one, we start by initializing our search space [40:34] by writing whatever our default prompt is. [40:37] So this is also built into dspy, so you can kind of be thinking, [40:40] this is the same format we're in. [40:42] Maybe you think of the iris problem I just talked about. [40:44] Or this was actually the exact method [40:46] I showed you when we were optimizing the prompt [40:48] for the email thing. [40:50] And so we start with our default prompts. [40:52] And this goes into our candidate pool. [40:54] So we'll start, and we just have p0. [40:56] So this will get filled out later, but we start with p0. [40:59] And we run, for instance, p0 on our dev set. [41:04] So we have multiple tasks in our dev set. [41:06] Sorry if the text is a little bit small here. [41:08] But we have task 1, task 2, task 3. …（另有 8 句）

### 42:26–43:02（0.6 分钟）

[42:26] We're going to sample examples from our train set. [42:28] We have two strategies to create new candidates. [42:30] I'm going to talk about one at a time. [42:32] We sample one candidate for mutation. [42:35] And so here we sampled P2. [42:37] And we take a mini batch of data, and we run rollouts [42:40] where P2 is the prompt that we slotted into the program. [42:43] And we obtain feedback on this using our metric, mu. [42:48] And then we reflect to propose a new prompt. [42:50] So this is really just run this prompt [42:52] on your whole mini batch of training examples, [42:55] score it and say, looking at the actual outputs, [42:59] what could be improved about this prompt? [43:01] And so this is called reflective prompt mutation.

### 44:26–45:32（1.1 分钟）

[44:25] Any questions about the method? [44:26] I know the diagram can be a little bit confusing. [44:28] Yeah. [44:29] What if the candidate pool already [44:31] contains candidates that you think you're seeking to consider? [44:35] Sorry. [44:36] The question is, would you add it to the candidate pool [44:38] if the candidate pool contains things that you didn't consider? [44:41] Sorry. [44:41] What was the question? [44:47] What if the candidate pool had to fill out [44:48] and tear some of the candidates? [44:50] Oh, you're saying, why do we add it back to the candidate [44:52] pool to like build off of it again when there's like other things we might not [44:55] have tried in the candidate pool. Yeah, so we're always sampling [44:59] from the candidate pool. [45:00] And this is the idea of this sort of evolution of it, [45:04] is we found something that might be better. [45:05] We put it in, and so now it can be sampled [45:07] from to build on top of it, but we can still …（另有 14 句）

### 46:22–47:10（0.8 分钟）

[46:21] Any other questions? [46:23] Yeah. [46:24] So you started from one instruction, right? [46:27] Yeah, and then you do like, run trials, and like, [46:29] When you propose it, can you kind of do it? [46:31] Why not allow a model to come up with an entire new instruction? [46:35] That's otherwise, maybe you're in a local. [46:38] Yeah, this is a good question. [46:39] Are you stuck in a local optimum because you [46:41] started with a certain instruction? [46:43] I think you could probably do something [46:45] where you mix this together with something [46:47] like what we did for Meepro, where you generate [46:49] a bunch of seed instructions. [46:50] I'm not sure if Lakshya, he's the first author on this work. [46:55] I'm not sure if he tried that along the way [46:57] and if he found it worked or didn't work. [46:59] I have to ask him, but it's a good thought. [47:03] Any other questions? [47:07] Cool. …（另有 1 句）

### 50:24–51:36（1.2 分钟）

[50:21] is like one of the current ways that's very, very good. [50:24] And, and just to be clear about what's in the past, what's present, [50:27] uh, JEPPA is still very frequently used today for context optimization. [50:31] Uh, any, any questions about this? Yes. [50:34] So here for context optimization, we're taking one. [50:45] Yeah. So the question is like for genetic algorithms, [50:48] usually you have a really wide population pool to sample from, [50:50] uh, and then you sustain population diversity. [50:53] Uh, here, the size of your pool is kind of [50:56] limited by the amount of tasks in your evaluation center actually because [51:00] of that Pareto optimal point. [51:03] So it's somewhat up to your run how many things [51:06] you have in the candidate pool. [51:08] And then I think that there's certainly interesting ways [51:11] you could probably build on top of and modify [51:13] this algorithm to have a more diverse candidate pool. [51:15] But currently, the limit is that Pareto frontier requirement. [51:21] Yeah, good question. [51:23] Any other questions? [51:26] Cool. …（另有 3 句）

### 51:44–52:08（0.4 分钟）

[51:44] So I want you to recall from lecture two the cross entropy loss, which [51:48] we talked about. [51:49] It's the sum over every token in the vocabulary of the model. [51:54] We look at when we have an exact output that we are trying to fine tune on, [51:59] We say we score 1, or we set this y variable to 1 [52:04] when this is the correct token, and 0 when the token is not correct.

### 54:54–55:16（0.4 分钟）

[54:53] Interestingly, they find that you shouldn't always [54:56] use the best model as a teacher. [54:57] We'll talk about the intuition for this a little bit more [54:59] with on-policy distillation. [55:01] But sometimes, if you're going to use GPT 5.6 to train a 3B [55:06] model, that's not always the best, [55:08] because GPT 5.6 is so much more capable than that 3B model. [55:12] Then you're going to have problems where the model is [55:15] not able to learn from it.

### 57:36–58:18（0.7 分钟）

[57:34] some lift from doing this like teacher-based SFT. [57:37] Any questions about SFT? [57:38] That should hopefully be a pretty straightforward method, [57:41] but very, very commonly used. [57:44] Yes. [57:48] Yeah, so there's actually many, many distillation algorithms. [57:50] But yes, people call this distillation. [57:52] There's hard distillation, which [57:54] is what I just talked about. [57:55] SFT is like hard distillation. [57:56] Then we're going to talk about on-policy distillation [57:58] in a bit, which is doing more, if you have an open weight [58:01] or white box model, you can do even more from it. [58:05] Here, you can do this because you just can take the traces from the teacher [58:08] model, but there's actually cool things you [58:10] can do if you have access to the weights in the model, too. [58:12] Good question. [58:13] Any other questions? [58:16] Cool, let's talk about reinforcement learning.

### 59:54–61:24（1.5 分钟）

[59:52] So we're going to start by talking about PPO. [59:55] The way that PPO works is we have our policy model, [59:57] this is the model that we're optimizing, [59:59] we generate an output. [60:00] input. [60:01] And then we score it on three different models. [60:04] So our reward model will be something that was trained, [60:08] or is like a verifiable reward from the environment. [60:11] But we train it to score the model. [60:14] We have the reference model, which [60:15] is a unoptimized version of the model. [60:19] And we do this because in RL, you're [60:22] straying the model from its initial distribution. [60:24] And so you can end up with weird behavior [60:26] if you don't regularize it back to the base model somehow. [60:29] And then we have a value model. [60:31] And the value model is typically, it doesn't have to be, [60:33] but it's typically the same as the policy model. [60:36] But you have it outputting a scalar score for every token. [60:39] So the policy model maybe tries to solve the task. …（另有 16 句）

### 61:36–61:56（0.3 分钟）

[61:35] And then ultimately, we use that to update the model. [61:41] Basically, was this token better than the average token we could have output? [61:45] If yes, then we give the model some boost to make that token more likely. [61:50] Otherwise, if it was less useful, we degrade that token. [61:53] And so this is how you kind of RL the model based on the reward.

### 65:00–65:29（0.5 分钟）

[65:00] but it's kind of simple when you break it down. [65:02] This is the GRPO update rule. [65:05] And so let's talk about this piece by piece. [65:09] So this is the expectation over a prompt pulled from our data set [65:13] and a group of sampled outputs for that prompt. [65:16] So this is this whole idea of we're sampling multiple outputs here [65:20] for a given query that we've sampled from our pool of tasks. [65:24] We're going to average over the group and average over the number of tokens in the response [65:29] to get our update rule, our score.

### 67:50–69:42（1.9 分钟）

[67:46] which is nice because it's also simpler to run, more efficient. [67:50] OK, question. [67:59] Yeah, yeah. [68:00] So the question is, what would you focus on in SFT [68:02] and what would you focus on in RL? [68:04] Typically, the SFT is almost meant to bootstrap [68:07] reasoning in the model. [68:08] So you start from a base model that can't do reasoning. [68:10] You SFT to get it to the point where it can [68:12] start to solve the tasks. [68:13] And then once you can start to solve the tasks, [68:15] then RL is all about creating diverse and complicated [68:20] environments that the model should be able to solve. [68:24] And so essentially, to train a frontier model, [68:26] you actually need to use RL because there is no teacher that [68:29] could just SFT from. [68:30] So that's one reason to do it. [68:32] Another one is, typically, the model [68:35] can learn better when it's doing RL, because in the RL setting, [68:40] the model is on policy, which means it's taking the actions …（另有 21 句）

### 71:11–71:34（0.4 分钟）

[71:09] And we update based on that. [71:11] But maybe our student was actually not even in the [71:15] ballpark, right? [71:16] It didn't know order of operations. [71:17] And so it said 5 plus 2 is 7, and then does this [71:20] multiplication, which is completely incorrect. [71:23] And so we get reward 0. [71:25] This is also not that great, because the student has [71:28] learned that it was wrong, but it's very confusing. [71:31] It doesn't know where it messed up. [71:33] So on policy distillation, if we have access to the log

### 75:06–75:50（0.7 分钟）

[75:05] and what is the objective function. [75:06] So I just put this as a little reference for you, [75:09] but we covered all of this in the prior slides. [75:12] So sorry I'm going a little quick here, [75:14] but any questions about on-policy distillation? [75:17] Yeah. [75:18] So with enough GPU hours, wouldn't [75:20] on-policy distillation on SFT converge to the same model? [75:24] Yeah, the question is, with enough GPU hours, [75:26] would on-policy distillation SFT converge to the same model? [75:30] I don't know the theoretical computations behind it, [75:33] but intuitively, I think, yes, in the limit. [75:36] If you're spending a lot, a lot of compute, yeah. [75:38] Good question. [75:40] Any other questions? [75:43] Cool, then I'm going to talk about optimization [75:46] with agents, which can be a quick section. [75:48] First of all, we'll talk about self-improvement.
