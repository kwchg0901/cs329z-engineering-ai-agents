# L02 面向构建者的 LLM 内部机制 · 全页底稿（176 页逐页讲稿）

> LLMs for Builders
> 课程：《Agent 工程进阶——Stanford CS329Z 中文改编》｜L02 · 全页底稿 · 逐页讲稿
> 这是**全页底稿**，不是精讲章：每页一张讲义图、讲义原文，以及该页每次出现时的讲稿。
> 页前/页后只取相邻页面之间的空档，分别截断到 20s / 20s；ASR 原样保留，术语与数字需人工复核。
> 后续批注直接写在每页的“本页讲解”之后，不删原始对齐记录。

## 统计

<details>
<summary>展开统计指标</summary>

| 指标 | 值 |
| --- | --- |
| 讲义页数 | 176 |
| 命中页 / 未命中页 | 113 / 63 |
| 页面出现次数 | 130 |
| 剔除的低质量命中 | 35 |
| 无投影时段 | 30 段 / 25.5 分钟 |

</details>

## 页面索引

<details>
<summary>展开页标题索引表</summary>

| 页 | 标题 | 命中 | 首次出现 |
| --- | --- | --- | --- |
| P01 | Diyi Yang, Michael Ryan, John Yang | 1 | 00:32 |
| P02 | LLM | 1 | 02:10 |
| P03 | We are going to operate at the | 0 | — |
| P04 | Learning Objectives | 1 | 03:00 |
| P05 | Lecture Overview | 1 | 03:38 |
| P06 | What is a Language Model? | 0 | — |
| P07 | Probability of a | 1 | 04:04 |
| P08 | class · was | 1 | 05:00 |
| P09 | This is a Language | 0 | — |
| P10 | Generative vs. Discriminative | 1 | 05:26 |
| P11 | Learn to Distinguish Classes | 1 | 05:34 |
| P12 | Knowledge Check | 2 | 06:10 |
| P13 | LMs are generative, which means | 1 | 06:45 |
| P14 | Language Model Sampling | 0 | — |
| P15 | class · was | 3 | 07:48 |
| P16 | about · to | 1 | 08:20 |
| P17 | about · to | 2 | 08:32 |
| P18 | about · to | 1 | 08:58 |
| P19 | class · was | 0 | — |
| P20 | Temperature | 1 | 09:38 |
| P21 | Beam Search | 1 | 10:36 |
| P22 | Considerations for Sampling | 2 | 11:08 |
| P23 | Further Reading | 0 | — |
| P24 | Language Model Architecture | 0 | — |
| P25 | A brief history of Language Model Architectures | 3 | 15:56 |
| P26 | Transformers | 1 | 17:06 |
| P27 | Transformers: Attention Is All You Need (2017) | 1 | 17:34 |
| P28 | Decoder-only Transformer · was | 0 | — |
| P29 | Decoder-only Transformer · was | 1 | 17:56 |
| P30 | Decoder-only Transformer · was | 1 | 18:28 |
| P31 | Decoder-only Transformer · was | 1 | 18:50 |
| P32 | If you get lost here much of the rest of the lecture will be | 1 | 18:58 |
| P33 | was · class | 1 | 19:16 |
| P34 | was · class | 0 | — |
| P35 | Attention · Layer | 1 | 19:34 |
| P36 | Attention · Layer | 1 | 20:42 |
| P37 | Attention · Layer | 0 | — |
| P38 | Attention · Layer | 1 | 21:38 |
| P39 | Attention · Layer | 1 | 21:44 |
| P40 | Attention · Layer | 1 | 21:52 |
| P41 | )= · Attention | 0 | — |
| P42 | )= · Attention | 1 | 23:02 |
| P43 | )= · Attention | 0 | — |
| P44 | )= · was | 0 | — |
| P45 | Multi-Head · Attention | 0 | — |
| P46 | Multi-Head · Attention | 0 | — |
| P47 | Multi-Head · Attention | 1 | 26:54 |
| P48 | Multi-Head · Attention | 0 | — |
| P49 | Decoder-only · Transformer | 0 | — |
| P50 | Decoder-only · Transformer | 0 | — |
| P51 | Decoder-only · Transformer | 0 | — |
| P52 | Decoder-only · Transformer | 0 | — |
| P53 | Decoder-only · Transformer | 0 | — |
| P54 | Decoder-only · Transformer | 0 | — |
| P55 | … | 0 | — |
| P56 | Decoder-only · Transformer | 1 | 27:36 |
| P57 | Decoder-only · Transformer | 0 | — |
| P58 | Decoder-only · Transformer | 1 | 27:26 |
| P59 | Decoder-only · Transformer | 0 | — |
| P60 | was · class | 0 | — |
| P61 | Attention vs Recurrence | 2 | 28:40 |
| P62 | Transformers were better and cheaper | 1 | 29:46 |
| P63 | Linear Attention | 1 | 00:40 |
| P64 | )= · The | 2 | 30:16 |
| P65 | )= · The | 0 | — |
| P66 | The · … | 2 | 30:30 |
| P67 | The · … | 1 | 30:44 |
| P68 | The · … | 0 | — |
| P69 | The · … | 1 | 30:52 |
| P70 | The · … | 0 | — |
| P71 | The · … | 0 | — |
| P72 | The · … | 1 | 31:18 |
| P73 | The · … | 0 | — |
| P74 | The · … | 0 | — |
| P75 | The · … | 0 | — |
| P76 | The · … | 0 | — |
| P77 | The · … | 1 | 31:32 |
| P78 | The · … | 0 | — |
| P79 | The · … | 0 | — |
| P80 | The · … | 0 | — |
| P81 | The · … | 0 | — |
| P82 | The · … | 0 | — |
| P83 | Linear Attention is way faster and has a better memory footprint | 1 | 32:10 |
| P84 | However… it struggles more with longer context | 2 | 32:26 |
| P85 | A Note about Context Length | 1 | 33:22 |
| P86 | Bringing it together | 1 | 33:34 |
| P87 | Full Softmax Attention vs Linear Attention | 1 | 33:42 |
| P88 | In practice people mix global and linear attention | 0 | — |
| P89 | In practice people mix global and linear attention | 1 | 34:28 |
| P90 | Kimi K3 | 1 | 35:02 |
| P91 | Why does all of this matter for agents? | 1 | 35:26 |
| P92 | LLM Training | 0 | — |
| P93 | Defining the Loss | 0 | — |
| P94 | The class was about how | 1 | 36:26 |
| P95 | class · was | 0 | — |
| P96 | about · to | 1 | 36:56 |
| P97 | about · to | 0 | — |
| P98 | about · how | 0 | — |
| P99 | about · how | 1 | 37:12 |
| P100 | Cross Entropy Loss | 1 | 37:50 |
| P101 | Pretraining | 1 | 37:56 |
| P102 | Data · HTML | 1 | 38:18 |
| P103 | Data · In Search of the | 0 | — |
| P104 | Data · A 133 Billion- | 1 | 40:28 |
| P105 | AnimeSuki Forum ( | 1 | 41:20 |
| P106 | Data · Pile: An 800GB Dataset of Diverse | 1 | 41:44 |
| P107 | Data Mixing | 1 | 42:16 |
| P108 | Midtraining | 0 | — |
| P109 | Engineering · Change your data mix to be focused more | 1 | 42:36 |
| P110 | Engineering · Finetuner's Fallacy: When to | 1 | 43:04 |
| P111 | Engineering · Bridges Pretraining and | 0 | — |
| P112 | Posttraining | 0 | — |
| P113 | Instruction Finetuning | 1 | 44:10 |
| P114 | Learning from Human Preferences | 1 | 44:52 |
| P115 | Problems with Human Feedback | 1 | 46:04 |
| P116 | Reinforcement Learning with Verifiable | 1 | 46:50 |
| P117 | Agent-Specific Training (E.g. SWE-Smith) | 1 | 47:36 |
| P118 | SWE-Smith | 1 | 48:30 |
| P119 | LLM Inference | 0 | — |
| P120 | Prefill and Decode | 0 | — |
| P121 | GPUs | 1 | 53:26 |
| P122 | Roofline Performance Model | 2 | 53:46 |
| P123 | Prefill and Decode | 1 | 55:00 |
| P124 | )= · Prefill | 1 | 55:14 |
| P125 | )= · The | 0 | — |
| P126 | )= · The | 0 | — |
| P127 | )= · class | 1 | 56:18 |
| P128 | )= · The | 0 | — |
| P129 | )= · was | 0 | — |
| P130 | )= · The | 0 | — |
| P131 | )= · was | 0 | — |
| P132 | )= · The | 1 | 56:28 |
| P133 | was · class | 1 | 56:38 |
| P134 | Roofline Performance Model | 1 | 56:54 |
| P135 | Metrics | 1 | 57:28 |
| P136 | Speculative Decoding | 2 | 57:38 |
| P137 | Speculative Decoding | 2 | 59:06 |
| P138 | Inference Time Scaling (Test Time Scaling) | 0 | — |
| P139 | Chain of Thought | 1 | 60:20 |
| P140 | Reasoning LLM | 1 | 60:50 |
| P141 | Reasoning LLM | 1 | 61:28 |
| P142 | gpt-6-sol-and-luna/ | 1 | 61:40 |
| P143 | Setting the Reasoning Level (GPT-OSS) | 1 | 62:22 |
| P144 | Some ways it is done: | 2 | 62:36 |
| P145 | Scaling with Repeated Sampling | 1 | 64:00 |
| P146 | Scaling with Repeated Sampling | 1 | 64:14 |
| P147 | What if you don’t have a verifier? Self-Consistency | 1 | 64:26 |
| P148 | What if you don’t have a verifier? Self-Consistency | 1 | 64:50 |
| P149 | LLMs for Agents | 0 | — |
| P150 | （图示页） | 1 | 65:10 |
| P151 | Structured I/O | 0 | — |
| P152 | Motivating Structured I/O | 1 | 65:28 |
| P153 | Constrained Decoding | 1 | 65:40 |
| P154 | Constrained Decoding | 1 | 66:46 |
| P155 | DSPy Signatures | 1 | 67:00 |
| P156 | DSPy Signatures: Peek inside | 1 | 67:44 |
| P157 | Constrain the Model: Classifiers | 1 | 67:58 |
| P158 | Constrain the Model: System One Models | 1 | 68:48 |
| P159 | Example: Tool Calling | 2 | 69:38 |
| P160 | Context Engineering | 1 | 07:42 |
| P161 | effective-context-engineering-for-ai-agents | 1 | 70:48 |
| P162 | What goes in the context of an agent? | 1 | 71:00 |
| P163 | Why not just put everything? Context Rot | 1 | 71:34 |
| P164 | Why not just put everything? Context Rot | 1 | 72:12 |
| P165 | There is no one way to build the context, | 0 | — |
| P166 | Avoid bloat | 1 | 72:58 |
| P167 | Avoid bloat | 1 | 73:42 |
| P168 | was · class | 2 | 74:04 |
| P169 | was · class | 1 | 74:30 |
| P170 | Evaluate context choices empirically | 1 | 74:50 |
| P171 | Compaction | 1 | 75:14 |
| P172 | Language Models \| arxiv 2512.24601 | 1 | 76:04 |
| P173 | Recursive LMs (RLMs) | 1 | 77:12 |
| P174 | Summary | 0 | — |
| P175 | What are Language Models? | 1 | 77:28 |
| P176 | See you on Wednesday for RAG! | 0 | — |

</details>

## 逐页对照

### P01 — Diyi Yang, Michael Ryan, John Yang

页面图：`slides/p001.png`（本地）｜飞书图文版 P001

> 讲义文字（节选）：Diyi Yang, Michael Ryan, John Yang LLMs for Builders CS 329Z: Engineering AI Agents

**出现 1 · 00:32–00:40**（置信距离 5）

- **本页讲解**：[00:29] because I'm learning here too and I'd appreciate your feedback afterwards too. [00:33] Great. Okay. [00:35] So today we're talking about large language models, [00:37] which I'm sure you're all aware of what a large language model is,
- **页前语境**：[00:11] I'm Michael, I'm another one of the instructors. [00:14] I'm super excited to give this lecture because a little bit of inside lore. [00:18] This is the first time I've prepared a lecture and given it. [00:21] So, I am really excited to share it with you all, [00:24] but if there's anything at all that's confusing, [00:26] please stop me, let me know, raise your hand,
- **页后语境**：（无）

### P02 — LLM

页面图：`slides/p002.png`（本地）｜飞书图文版 P002

> 讲义文字（节选）：CS329Z: Engineering AI Agents CS329Z: Engineering AI Agents LLM  Applications LLM  Adaptation LLM  Engineering GPU Kernels Pretraining Architectures Post-training Distributed Compute Scaling Laws Finetuning Chatbots In-Context Learning Agents RAG Learning from Feedback (RLHF/DPO) LoRA Distillation T

**出现 1 · 02:10–02:42**（置信距离 5）

- **本页讲解**：[02:07] Then we have this kind of like broad part of the broad circle [02:13] here, which is CS224N, which is the Introduction Natural [02:18] Language Processing class. [02:20] And then at the very, very top of this stack [02:23] is kind of where we are going to sit for this class. [02:25] So we are going to be building on top of large language models [02:28] mostly. [02:29] So that's CS3299Z. [02:31] Now, you might notice that the circles overlap a bit. [02:34] So I did want to emphasize that we have [02:36] several things that would not be covered in CS224N. [02:39] But this is just to paint a picture here. …（另有 1 句）
- **页前语境**：[01:49] and what you should expect to learn about language models, [01:51] because it's not all of this. [01:54] So at the bottom of the stack here, I would say that's [01:57] the goal of CS336 here at Stanford, which [02:00] is language models from scratch. [02:02] And that's to teach you everything [02:03] you need to know to build a language model, which is a lot.
- **页后语境**：[02:45] of the large language model stack. [02:47] But today's goal is to teach you a bit more about how they work, [02:51] because there are pieces of it that you [02:53] need to understand about how language models are built that [02:56] will inform how you build things with language models. [03:00] So the.

### P03 — We are going to operate at the

页面图：`slides/p003.png`（本地）｜飞书图文版 P003

> 讲义文字（节选）：CS329Z: Engineering AI Agents We are going to operate at the  highest level of the LLM stack, but  it is still important to understand a  bit about how they work… CS329Z: Engineering AI Agents

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents We are going to operate at the  highest level of the LLM stack, but  it is still important to understand a  bit about how they work… CS329Z: Engineeri

### P04 — Learning Objectives

页面图：`slides/p004.png`（本地）｜飞书图文版 P004

> 讲义文字（节选）：CS329Z: Engineering AI Agents Learning Objectives • Understand and explain the core design decisions that go into training and  inferencing modern Large Language Models (LLMs).  • Synthesize how these design decisions lead to limitations that impact the  way in which applications leverage LLMs.

**出现 1 · 03:00–03:16**（置信距离 3）

- **本页讲解**：[03:00] So the. [03:00] Learning objectives today are to understand and explain [03:03] the core design decisions that go into training and inferencing [03:06] modern and large language models. [03:08] And we're going to synthesize how these design decisions will [03:12] lead to limitations that impact the way we [03:15] leverage large language models.
- **页前语境**：[02:42] I'm going to say that we're going to operate at this highest level [02:45] of the large language model stack. [02:47] But today's goal is to teach you a bit more about how they work, [02:51] because there are pieces of it that you [02:53] need to understand about how language models are built that [02:56] will inform how you build things with language models.
- **页后语境**：[03:16] So knowing things about how the KV cache works [03:19] and how different forms of attention work [03:21] will actually let you select which model that you should [03:23] use for your application, understand [03:25] will this work in long context settings or not, [03:28] and give you kind of this insight [03:31] into how the underlying technology is working. [03:34] But then in the rest of the class, [03:35] we're just gonna be using language models.

### P05 — Lecture Overview

页面图：`slides/p005.png`（本地）｜飞书图文版 P005

> 讲义文字（节选）：CS329Z: Engineering AI Agents Lecture Overview • What is a Language Model?  • Language Model Architecture  • Training  • Inference  • LLMs for Agents

**出现 1 · 03:38–03:50**（置信距离 1）

- **本页讲解**：[03:35] we're just gonna be using language models. [03:38] So the lecture overview today, [03:40] we're gonna start with what even is a language model. [03:43] We're gonna talk about language model architectures, [03:45] training, inference, and finally, [03:47] we will cover large language models [03:49] for agents in particular.
- **页前语境**：[03:16] So knowing things about how the KV cache works [03:19] and how different forms of attention work [03:21] will actually let you select which model that you should [03:23] use for your application, understand [03:25] will this work in long context settings or not, [03:28] and give you kind of this insight [03:31] into how the underlying technology is working. [03:34] But then in the rest of the class,
- **页后语境**：[03:51] So before I get started, [03:53] any questions on the goal of today's lecture? [03:59] then we're going to get started with what is a language [04:01] model, which I'm sure many of you have a sense of what a [04:04] language model is, but we're going to actually take it back

### P06 — What is a Language Model?

页面图：`slides/p006.png`（本地）｜飞书图文版 P006

> 讲义文字（节选）：CS329Z: Engineering AI Agents What is a Language Model? Language Models? Architecture Training Inference LLMs for Agents

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents What is a Language Model? Language Models? Architecture Training Inference LLMs for Agents

### P07 — Probability of a

页面图：`slides/p007.png`（本地）｜飞书图文版 P007

> 讲义文字（节选）：CS329Z: Engineering AI Agents Probability of a  sequence of tokens Equals Product from the  first to last token of the probability of the current  token given the previous tokens

**出现 1 · 04:04–04:32**（置信距离 5）

- **本页讲解**：[04:04] language model is, but we're going to actually take it back [04:06] to the underlying equation. [04:09] So this right here is a language model. [04:14] We're saying here the probability of a sequence of [04:16] tokens is equal to the product from the first to last token, [04:21] and you can think of tokens as words, for example, of the [04:25] probability of the current token given all the previous [04:28] tokens, and we're just going to take this product over all [04:30] the tokens. [04:31] So let me represent this.
- **页前语境**：[03:49] for agents in particular. [03:51] So before I get started, [03:53] any questions on the goal of today's lecture? [03:59] then we're going to get started with what is a language [04:01] model, which I'm sure many of you have a sense of what a
- **页后语境**：[04:33] I know this is going to be background knowledge for a lot [04:36] of people, but I promise that this will be informative for [04:38] when we get to the deeper stuff. [04:40] So we can say, OK, the probability of the, I'm going [04:44] to say it's a black box for now, and I'll peel that [04:46] black box away in a second. [04:48] The probability of the is 0.0377. [04:51] The probability of class given the is 0.0001.

### P08 — class · was

页面图：`slides/p008.png`（本地）｜飞书图文版 P008

> 讲义文字（节选）：CS329Z: Engineering AI Agents class was about agents . The P(                     ) = 0.0377 The The P(                     |                  ) = 0.0001 class The P(                     |                  ,                 ) = 0.0344 class was … The P(                     |                  ,      

**出现 1 · 05:00–05:16**（置信距离 1）

- **本页讲解**：[04:59] And what we'll do is we will take the product of all of that. [05:03] And we will say that this is the probability of this sequence of text. [05:10] And so in practice, we typically take the sum [05:11] of the log of the probabilities, because we're [05:13] operating with such, such small numbers. [05:14] And numerical stability is a real concern.
- **页前语境**：[04:38] when we get to the deeper stuff. [04:40] So we can say, OK, the probability of the, I'm going [04:44] to say it's a black box for now, and I'll peel that [04:46] black box away in a second. [04:48] The probability of the is 0.0377. [04:51] The probability of class given the is 0.0001. [04:56] And we can do this for every token in this sequence.
- **页后语境**：[05:17] But this is what a language model does. [05:19] It's actually just predicting the probability of a sequence of text. [05:23] And so this part here is the language model.

### P09 — This is a Language

页面图：`slides/p009.png`（本地）｜飞书图文版 P009

> 讲义文字（节选）：CS329Z: Engineering AI Agents This is a Language  Model

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents This is a Language  Model

### P10 — Generative vs. Discriminative

页面图：`slides/p010.png`（本地）｜飞书图文版 P010

> 讲义文字（节选）：CS329Z: Engineering AI Agents Generative vs. Discriminative  Models

**出现 1 · 05:26–05:34**（置信距离 6）

- **本页讲解**：[05:23] And so this part here is the language model. [05:26] And now I wanna say, what can we do with language models? [05:29] So first of all, let me point out what the difference [05:32] between generative and discriminative models are.
- **页前语境**：[05:14] And numerical stability is a real concern. [05:17] But this is what a language model does. [05:19] It's actually just predicting the probability of a sequence of text.
- **页后语境**：（无）

### P11 — Learn to Distinguish Classes

页面图：`slides/p011.png`（本地）｜飞书图文版 P011

> 讲义文字（节选）：CS329Z: Engineering AI Agents Learn to Distinguish Classes Learn Distribution of Data - Naive Bayes  - Diffusion models - Logistic Regression  - SVM E.g. E.g. Image Credit: Akanksha Malhotra | medium.com

**出现 1 · 05:34–06:10**（置信距离 6）

- **本页讲解**：[05:32] between generative and discriminative models are. [05:35] So discriminative models are learning [05:37] to distinguish classes. [05:38] So you may know about classifiers [05:40] or logistic regressions, sport vector machines. [05:43] And really this is like, [05:44] let's say the blue is a population of images of cats. [05:49] Red is a population of images of dogs. [05:51] What we're doing here is like, [05:53] you're learning a separator. [05:54] Like what is the difference between dogs and cats? [05:56] Or as a generative model would be able to produce an image. …（另有 2 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P12 — Knowledge Check

页面图：`slides/p012.png`（本地）｜飞书图文版 P012

> 讲义文字（节选）：CS329Z: Engineering AI Agents Knowledge Check Are Language Models that model the probability of a token sequence as shown below  generative or discriminative? This isn’t meant to be a trick question, but the notation here can make it tricky.

**出现 1 · 06:10–06:22**（置信距离 2）

- **本页讲解**：[06:05] that this set of pixels is a dog. So I have a quick question for the class here. So are language [06:14] models that model the probability of a token sugens as shown below, is this a generative or [06:20] discriminative model? Someone want to raise their hand and make a statement? Do we have some?
- **页前语境**：（无）
- **页后语境**：[06:31] So I think that this is a good point to- [06:36] I would say the difference between generative and discriminative is a fuzzy boundary. [06:40] I'm gonna- I'm gonna say that it's generative, [06:42] but the reason for that is because any,

**出现 2 · 06:20–06:45**（文本对齐）

- **本页讲解**：[06:20] discriminative model? Someone want to raise their hand and make a statement? Do we have some? [06:31] So I think that this is a good point to- [06:36] I would say the difference between generative and discriminative is a fuzzy boundary. [06:40] I'm gonna- I'm gonna say that it's generative, [06:42] but the reason for that is because any,
- **页前语境**：[06:05] that this set of pixels is a dog. So I have a quick question for the class here. So are language [06:14] models that model the probability of a token sugens as shown below, is this a generative or
- **页后语境**：（无）

### P13 — LMs are generative, which means

页面图：`slides/p013.png`（本地）｜飞书图文版 P013

> 讲义文字（节选）：CS329Z: Engineering AI Agents LMs are generative, which means  we can sample from them.

**出现 1 · 06:45–07:36**（文本对齐）

- **本页讲解**：[06:45] uh, the definition of generative means that any, [06:48] um, you can basically model the probability of any, [06:52] um, uh, input here. [06:54] And so because the tokens, [06:56] we are deciding between the tokens, [06:58] which is why it's a little bit fuzzy that it's a- you could think of it as a discriminative model. [07:02] But because we can model any token sequence and find the probability of it, [07:05] given a token sequence, [07:06] we can just say, what's the probability of this token sequence? [07:08] So we're not necessarily saying like, [07:10] what is the difference between this token and this token? [07:13] We're just modeling the probability of the token sequence. …（另有 8 句）
- **页前语境**：（无）
- **页后语境**：[07:39] Uh, so let me explain how we can sample from language models.

### P14 — Language Model Sampling

页面图：`slides/p014.png`（本地）｜飞书图文版 P014

> 讲义文字（节选）：CS329Z: Engineering AI Agents Language Model Sampling

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Language Model Sampling

### P15 — class · was

页面图：`slides/p015.png`（本地）｜飞书图文版 P015

> 讲义文字（节选）：CS329Z: Engineering AI Agents class was about The to as the a two “ time three getting how

**出现 1 · 07:48–07:56**（置信距离 8）

- **本页讲解**：[07:47] and then what we can do is we can have our entire vocabulary of [07:52] all possible things that we could say next. [07:55] Uh, now, if we were saying, uh,
- **页前语境**：（无）
- **页后语境**：[07:57] that the, uh, the class was about to or as, you know, [08:01] if we trained a model specifically for that, [08:03] that would be more of like a discriminative model. [08:05] But because we say the entire vocabulary, [08:08] again, the discriminative and generative is a little bit of a fuzzy term. [08:12] But we can say we're measuring the probability of all of these things. [08:16] And so what we'll do is we will take this and we will say,

**出现 2 · 14:02–14:26**（置信距离 8）

- **本页讲解**：[13:58] For instance, I might have a external verifier, [14:02] so I could be trying to solve a math problem [14:05] or something like that, [14:06] and I could have some value function [14:07] that's steering me or something like that, [14:09] but that is a good question [14:11] that I kind of didn't talk about in detail, [14:13] but you can have some way of selecting which beam is best, [14:16] and you could also use the language model itself [14:19] to try to say if the probability of this sequence [14:21] when we look five tokens into the future [14:23] was actually better, but yeah, that's a good question.
- **页前语境**：[13:42] I think that'd be fine. [13:45] In this context, how could you possibly discriminate [13:47] between means and means range? [13:49] Because in a traditional search context, [13:51] it's a particular way to get to, [13:52] but here, you can't really compare it, right? [13:54] With conditional probability. [13:55] Yeah, so it could be dependent on your tasks.
- **页后语境**：[14:28] or does it work? [14:30] Not typically. [14:32] Yeah, it's typically something you set afterwards. [14:35] You train with a certain temperature. [14:37] You don't use temperature in training at all. [14:38] But yeah, you use temperature for RL, actually,

**出现 3 · 14:40–15:00**（置信距离 8）

- **本页讲解**：[14:38] But yeah, you use temperature for RL, actually, [14:43] because you have to inference the model. [14:45] And so you'll produce, you'll use a certain temperature [14:48] when you're doing RL for a model. [14:50] But it's not usually something that you learn, [14:55] because I guess there isn't a gradient signal for that [14:57] since we're using it for inference primarily.
- **页前语境**：[14:23] was actually better, but yeah, that's a good question. [14:28] or does it work? [14:30] Not typically. [14:32] Yeah, it's typically something you set afterwards. [14:35] You train with a certain temperature. [14:37] You don't use temperature in training at all.
- **页后语境**：[15:01] When you're talking about sampling in this class, [15:03] are we referring to that it's usability and ROHF, [15:08] or your training, or inference? [15:11] Sampling is important in every aspect of the language model, [15:14] because it's going to be used for generating [15:17] text from the language model, which obviously the agent needs [15:19] to be able to generate text.

### P16 — about · to

页面图：`slides/p016.png`（本地）｜飞书图文版 P016

> 讲义文字（节选）：CS329Z: Engineering AI Agents about to as the a two “ time three getting how P(               |               ,               ,               ,               ) = 0.3171  The class to was about P(               |               ,               ,               ,               ) = 0.0491  The class as w

**出现 1 · 08:20–08:26**（置信距离 4）

- **本页讲解**：[08:19] what is the probability of two given the class was about? [08:23] What is the probability of as given the class was about? [08:26] So on, and we get a probability for each of these.
- **页前语境**：[07:57] that the, uh, the class was about to or as, you know, [08:01] if we trained a model specifically for that, [08:03] that would be more of like a discriminative model. [08:05] But because we say the entire vocabulary, [08:08] again, the discriminative and generative is a little bit of a fuzzy term. [08:12] But we can say we're measuring the probability of all of these things. [08:16] And so what we'll do is we will take this and we will say,
- **页后语境**：[08:29] Uh, and so what we will do is we will look,

### P17 — about · to

页面图：`slides/p017.png`（本地）｜飞书图文版 P017

> 讲义文字（节选）：CS329Z: Engineering AI Agents about to 0.3171  as 0.0491  the 0.036  a 0.033  two 0.0147  how 0.0124 getting 0.0101 three 0.01  time 0.0091  “ 0.0081

**出现 1 · 08:32–08:44**（置信距离 3）

- **本页讲解**：[08:32] uh, I have this little animation, [08:34] we represent the probabilities here, [08:36] and we're going to sample from it. [08:38] So we'll say, okay, two is the most likely thing. [08:41] Uh, so we're gonna say that that's the next token. [08:43] Um, and then we'll go and we will slide it over here,
- **页前语境**：[08:26] So on, and we get a probability for each of these. [08:29] Uh, and so what we will do is we will look,
- **页后语境**：[08:47] and now we have the class was about two, [08:49] and we can continue. So now we have B, begin, go. [08:52] Uh, but another thing that you can do when you're [08:54] sampling is this is a probability distribution. [08:56] So you don't actually have to take the most likely thing.

**出现 2 · 28:16–28:22**（置信距离 8）

- **本页讲解**：[28:15] So you'll remember that we had this, [28:17] and this is how we can then make our prediction [28:20] about what the next token should be. [28:22] So that is how a transformer works.
- **页前语境**：[27:54] And that is how we ultimately get our final vectors. [27:59] So we'll take that, we can split this back up, [28:01] because remember we kind of like made this [28:02] for representation purposes, stack them all like this. [28:05] We unstack them, and then right here is our last prediction. [28:11] So that is our prediction of the next token.
- **页后语境**：[28:26] Um, hopefully that wasn't too bad to follow. [28:29] I know it was a little bit, you know, in the weeds, [28:32] but I think it's important. So any questions about that? [28:37] Cool. Then, uh, we're going to talk about attention versus recurrence.

### P18 — about · to

页面图：`slides/p018.png`（本地）｜飞书图文版 P018

> 讲义文字（节选）：CS329Z: Engineering AI Agents about to be begin go start get graduate end take enter become 0.1501 0.0855  0.0627 0.0496  0.0390 0.0342 0.0313 0.0220  0.0192  0.0180  We don’t always have to pick the most  likely next token.  There are different  sampling (decoding) strategies.  • Greedy  • Nucleus 

**出现 1 · 08:58–09:30**（置信距离 7）

- **本页讲解**：[08:56] So you don't actually have to take the most likely thing. [08:59] So you can say. [09:00] uh, actually I'm going to sample begin. [09:02] Uh, and there's a couple of ways that you can do this sampling. [09:05] Uh, so greedy is always taking the most likely next token. [09:09] Um, then, uh, you have top P which is like, [09:12] let's say you're saying I'm going to look amongst the top 30 percent of things. [09:15] So you'll sum up these probabilities until it gets above 30 percent, [09:18] and you'll say I'm going to sample from those. [09:20] Uh, top K is like I'm going to say, [09:22] I'm only going to pick from like the top five most likely things. [09:25] So it would be B, begin, go, start, get. …（另有 1 句）
- **页前语境**：[08:43] Um, and then we'll go and we will slide it over here, [08:47] and now we have the class was about two, [08:49] and we can continue. So now we have B, begin, go. [08:52] Uh, but another thing that you can do when you're [08:54] sampling is this is a probability distribution.
- **页后语境**：[09:31] Um, and then, so I'd said, [09:33] begin and I put this little cute animation, [09:35] the class is about to begin. [09:36] So, uh, and then, um,

### P19 — class · was

页面图：`slides/p019.png`（本地）｜飞书图文版 P019

> 讲义文字（节选）：CS329Z: Engineering AI Agents class was about The to begin .

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents class was about The to begin .

### P20 — Temperature

页面图：`slides/p020.png`（本地）｜飞书图文版 P020

> 讲义文字（节选）：CS329Z: Engineering AI Agents Temperature Image Credit: https://towardsdatascience.com/ decoding-the-temperature-parameter-in-llms/  Divide all the  probabilities by  some temperature T  and then renormalize  to sum to 1.

**出现 1 · 09:38–10:24**（置信距离 4）

- **本页讲解**：[09:36] So, uh, and then, um, [09:39] the last things I wanted to talk about with sampling are that, [09:42] um, the other considerations is that temperature is a, [09:45] a way you can manipulate language model sampling. [09:48] So, um, here we have, um, [09:50] from this, uh, post I have this, um, [09:53] next token distribution for I am tired, [09:55] I will take a blank. [09:57] And what we'll do here is you take, [09:59] you set this temperature T, uh, [10:01] and this is a hyperparameter type of thing you can tune for your setting. [10:04] And if T is high, uh, …（另有 6 句）
- **页前语境**：[09:27] So this is the, the various decoding strategies here. [09:31] Um, and then, so I'd said, [09:33] begin and I put this little cute animation, [09:35] the class is about to begin.
- **页后语境**：[10:24] And so this is how you can kind of manipulate how diverse of a sample you're looking at and the other thing [10:30] That's kind of an interesting way of using language models for decoding is using beam search [10:35] So you don't actually have to just pick the next token at every time step

### P21 — Beam Search

页面图：`slides/p021.png`（本地）｜飞书图文版 P021

> 讲义文字（节选）：CS329Z: Engineering AI Agents Beam Search Image Credit: https://medium.com/@chawthirisan/ beam-search-navigating-possibilities-with-controlled- exploration-dde901e9baa7

**出现 1 · 10:36–10:54**（置信距离 6）

- **本页讲解**：[10:35] So you don't actually have to just pick the next token at every time step [10:39] You could also peer deeper into the chain [10:42] But the important thing and so you can see like maybe we wanted to start with the or arrived [10:47] So we're gonna try decoding on both and then eventually decide which one will continue with [10:51] Uh, the tricky thing about, uh, [10:54] this is like you can imagine this is a lot more expensive on time complexity and
- **页前语境**：[10:21] this temperature and then make sure you renormalize so everything sums to one. [10:24] And so this is how you can kind of manipulate how diverse of a sample you're looking at and the other thing [10:30] That's kind of an interesting way of using language models for decoding is using beam search
- **页后语境**：[10:58] memory, uh, complexity because you have to store, [11:01] uh, you know, all of these states, uh, to do this. [11:04] But, um, the last thing I'll note about sampling here is that,

### P22 — Considerations for Sampling

页面图：`slides/p022.png`（本地）｜飞书图文版 P022

> 讲义文字（节选）：CS329Z: Engineering AI Agents Considerations for Sampling • Each Sampling Strategy has different tradeoffs  • Temperature and Top-p/Top-k help with diversity  • The strategy you use may depend on your task  • Math/Code are more predictable (lower temperature)  • Creative Writing may benefit from hig

**出现 1 · 11:08–11:38**（置信距离 3）

- **本页讲解**：[11:04] But, um, the last thing I'll note about sampling here is that, [11:08] uh, each sampling strategy has these different trade-offs. [11:11] So you can use temperature, top P, [11:12] top K to help with diversity. [11:14] Um, the strategy that you'll use will depend on your task. [11:17] Um, so math and code, uh, [11:19] can be more predictable, which means you might use a lower [11:23] temperature for something like that. [11:24] Creative writing, you might benefit [11:26] from having a higher temperature to get higher diversity. [11:30] And your strategy will also depend on your budget. [11:33] So Beam Search, like I mentioned, …（另有 1 句）
- **页前语境**：[10:54] this is like you can imagine this is a lot more expensive on time complexity and [10:58] memory, uh, complexity because you have to store, [11:01] uh, you know, all of these states, uh, to do this.
- **页后语境**：[11:38] So now we're going to get a little bit deeper [11:41] into how language models work. [11:43] But I wanted to ask, for now, does anyone [11:45] have a question about what is a language model? [11:50] Yes. [11:51] Do you want temperature? [11:52] Yes. [11:53] Do I think more than one, two, [11:55] are those the bounds in general? [11:57] I assume not. [11:58] No, so the temperature is specific.

**出现 2 · 11:35–12:00**（文本对齐）

- **本页讲解**：[11:35] has a higher time and memory complexity. [11:38] So now we're going to get a little bit deeper [11:41] into how language models work. [11:43] But I wanted to ask, for now, does anyone [11:45] have a question about what is a language model? [11:50] Yes. [11:51] Do you want temperature? [11:52] Yes. [11:53] Do I think more than one, two, [11:55] are those the bounds in general? [11:57] I assume not. [11:58] No, so the temperature is specific. …（另有 1 句）
- **页前语境**：[11:14] Um, the strategy that you'll use will depend on your task. [11:17] Um, so math and code, uh, [11:19] can be more predictable, which means you might use a lower [11:23] temperature for something like that. [11:24] Creative writing, you might benefit [11:26] from having a higher temperature to get higher diversity. [11:30] And your strategy will also depend on your budget. [11:33] So Beam Search, like I mentioned,
- **页后语境**：[12:05] So it's not extremely interpretable. [12:08] To say a temperature of 5 means you'll see this. [12:14] But basically, it's just a scaling factor. [12:16] So you can kind of see that how we had NAP was very, very spiky here.

### P23 — Further Reading

页面图：`slides/p023.png`（本地）｜飞书图文版 P023

> 讲义文字（节选）：CS329Z: Engineering AI Agents Further Reading • Decoding Strategies in Large Language Models: https://huggingface.co/ blog/mlabonne/decoding-strategies   • Tokenizers: https://huggingface.co/learn/llm-course/en/chapter2/4   • Generative Models: https://deepgenerativemodels.github.io/notes/ introduct

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Further Reading • Decoding Strategies in Large Language Models: https://huggingface.co/ blog/mlabonne/decoding-strategies   • Tokenizers: https://hugg

### P24 — Language Model Architecture

页面图：`slides/p024.png`（本地）｜飞书图文版 P024

> 讲义文字（节选）：CS329Z: Engineering AI Agents Language Model Architecture Language Models? Architecture Training Inference LLMs for Agents

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Language Model Architecture Language Models? Architecture Training Inference LLMs for Agents

### P25 — A brief history of Language Model Architectures

页面图：`slides/p025.png`（本地）｜飞书图文版 P025

> 讲义文字（节选）：CS329Z: Engineering AI Agents A brief history of Language Model Architectures • N-gram Models (Pre 2010s)  • First Neural Language Model (2003)   • Recurrent Neural Network Language Models (2010)  • Long Short Term Memory (Invented 1997 & popularized for LMs 2014)

**出现 1 · 15:56–16:13**（文本对齐）

- **本页讲解**：[15:56] But, um, I think it's, uh, yeah, another one of the design decisions is like tuning the temperature for a reasoning model too. [16:02] But yeah, we'll talk about that in a moment. [16:03] Good question. [16:04] All right, I'm going to move on. [16:06] So the next topic is language model architecture. [16:10] And I'm going to start with just a very brief history of language
- **页前语境**：[15:31] Yeah. Cool. Uh, maybe if there's one more question I'll take it and then I think I should move on. Yeah. [15:37] Uh, but currently the model will sink or do some reasoning first before answering a question. [15:44] So, I wonder if the temperature still recorded? [15:47] Uh, good question about reasoning. So we're gonna actually cover reasoning models in a bit. [15:51] Uh, but yeah, so it actually, um, it does affect the reasoning as well.
- **页后语境**：[16:13] model architectures. [16:15] So we had n-gram models in the pre-2010s. [16:18] And all this was doing was just counting [16:20] how many times you see a certain token in a vocabulary [16:23] and estimating the probability based on raw count. [16:25] So you'd say, like, I see the comes after, [16:29] Or I'd see, like, dog comes after the 1,000 times.

**出现 2 · 16:10–16:26**（置信距离 3）

- **本页讲解**：[16:10] And I'm going to start with just a very brief history of language [16:13] model architectures. [16:15] So we had n-gram models in the pre-2010s. [16:18] And all this was doing was just counting [16:20] how many times you see a certain token in a vocabulary [16:23] and estimating the probability based on raw count. [16:25] So you'd say, like, I see the comes after,
- **页前语境**：[15:47] Uh, good question about reasoning. So we're gonna actually cover reasoning models in a bit. [15:51] Uh, but yeah, so it actually, um, it does affect the reasoning as well. [15:56] But, um, I think it's, uh, yeah, another one of the design decisions is like tuning the temperature for a reasoning model too. [16:02] But yeah, we'll talk about that in a moment. [16:03] Good question. [16:04] All right, I'm going to move on. [16:06] So the next topic is language model architecture.
- **页后语境**：[16:29] Or I'd see, like, dog comes after the 1,000 times. [16:34] And then I've looked at a million tokens. [16:36] So it's like that my percentage of seeing dog condition on the [16:40] is based on that.

**出现 3 · 16:42–16:54**（置信距离 4）

- **本页讲解**：[16:40] is based on that. [16:42] We have first neural language model in 2003, [16:45] recurrent neural networks in 2010. [16:48] LSTMs in, like, 2014 was when they were popularized for LMs. [16:52] We won't really talk about this in the interest of time,
- **页前语境**：[16:25] So you'd say, like, I see the comes after, [16:29] Or I'd see, like, dog comes after the 1,000 times. [16:34] And then I've looked at a million tokens. [16:36] So it's like that my percentage of seeing dog condition on the
- **页后语境**：[16:54] although I did prepare slides for all of these. [16:56] But I got some feedback that this needs to be cut down. [16:59] So we won't be talking about these. [17:00] But hopefully, if you're interested, this is kind of [17:03] like prior stuff that you can look at 224N and learn about.

### P26 — Transformers

页面图：`slides/p026.png`（本地）｜飞书图文版 P026

> 讲义文字（节选）：CS329Z: Engineering AI Agents Transformers Figure Credit: DeltaNet Explained (Part III) |  Songlin Yang

**出现 1 · 17:06–17:14**（置信距离 4）

- **本页讲解**：[17:03] like prior stuff that you can look at 224N and learn about. [17:06] So we're going to talk about transformers, which are [17:08] powering most of the modern, large language models, some [17:12] variants of transformers.
- **页前语境**：[16:52] We won't really talk about this in the interest of time, [16:54] although I did prepare slides for all of these. [16:56] But I got some feedback that this needs to be cut down. [16:59] So we won't be talking about these. [17:00] But hopefully, if you're interested, this is kind of
- **页后语境**：[17:14] So this is the architecture for a transformer. [17:18] It comes from this attention is all you need paper [17:20] from Google in 2017. [17:23] And this is actually an encoder-decoder model. [17:25] The encoder is on the left, and it is turning the input text [17:30] into embeddings, which are then fed into the decoder model

### P27 — Transformers: Attention Is All You Need (2017)

页面图：`slides/p027.png`（本地）｜飞书图文版 P027

> 讲义文字（节选）：CS329Z: Engineering AI Agents Transformers: Attention Is All You Need (2017) Ashish Vaswani, Noam Shazeer, Niki Parmar, Jakob Uszkoreit, Llion Jones, Aidan N. Gomez, Lukasz Kaiser, Illia Polosukhin Image Credit: Attention Is All You Need Decoder Encoder

**出现 1 · 17:34–17:48**（置信距离 7）

- **本页讲解**：[17:30] into embeddings, which are then fed into the decoder model [17:35] and mixed together, and outputs the log probabilities [17:39] that I talked about, the probabilities of the text. [17:41] But we will go way more in-depth into what this actually means. [17:44] I'm going to cut the encoder out. [17:45] A lot of modern language models are decoder only, [17:48] and it's all the same building blocks anyway.
- **页前语境**：[17:12] variants of transformers. [17:14] So this is the architecture for a transformer. [17:18] It comes from this attention is all you need paper [17:20] from Google in 2017. [17:23] And this is actually an encoder-decoder model. [17:25] The encoder is on the left, and it is turning the input text
- **页后语境**：[17:51] So I'm going to talk about how a decoder works. [17:54] So let's take this step by step here, okay.

### P28 — Decoder-only Transformer · was

页面图：`slides/p028.png`（本地）｜飞书图文版 P028

> 讲义文字（节选）：CS329Z: Engineering AI Agents Decoder-only Transformer was class about The

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Decoder-only Transformer was class about The

### P29 — Decoder-only Transformer · was

页面图：`slides/p029.png`（本地）｜飞书图文版 P029

> 讲义文字（节选）：CS329Z: Engineering AI Agents Decoder-only Transformer was class about The … … … … Embedding

**出现 1 · 17:56–18:20**（置信距离 5）

- **本页讲解**：[17:54] So let's take this step by step here, okay. [17:58] So this is gonna be... [18:00] how we model this. So we're going to have the class was about, [18:04] these are the tokens across the bottom here, [18:06] uh, and I'm going to compute the probability of the next token from this sequence. [18:13] So first of all, we're going to embed these, uh, [18:15] tokens which just means we're going to convert them into a vector representation. [18:20] Uh, I'm not going to talk too much about embedding,
- **页前语境**：[17:48] and it's all the same building blocks anyway. [17:51] So I'm going to talk about how a decoder works.
- **页后语境**：[18:22] but you can have like an embedding table that is trained, [18:24] that converts the tokens into, uh, vector embeddings.

### P30 — Decoder-only Transformer · was

页面图：`slides/p030.png`（本地）｜飞书图文版 P030

> 讲义文字（节选）：CS329Z: Engineering AI Agents Decoder-only Transformer was class about The … … … … … + … + … + … … … … … + Positional  Embedding

**出现 1 · 18:28–18:50**（置信距离 5）

- **本页讲解**：[18:24] that converts the tokens into, uh, vector embeddings. [18:28] Uh, then we're gonna have a positional embedding. [18:31] Uh, this is because as you'll see as we build out this architecture, [18:34] um, position is not, uh, [18:37] baked into anything in the architecture itself. [18:39] So you actually need to, uh, [18:41] mix this vector together to say like this is token in position one, [18:45] this is position two, three, four, so on. [18:47] Um, and then we're gonna, uh, [18:50] just sort of stack these all together into a matrix
- **页前语境**：[18:20] Uh, I'm not going to talk too much about embedding, [18:22] but you can have like an embedding table that is trained,
- **页后语境**：（无）

### P31 — Decoder-only Transformer · was

页面图：`slides/p031.png`（本地）｜飞书图文版 P031

> 讲义文字（节选）：CS329Z: Engineering AI Agents Decoder-only Transformer was class about The … … … … … + … + … + … … … … … + … … … …

**出现 1 · 18:50–18:58**（置信距离 3）

- **本页讲解**：[18:50] just sort of stack these all together into a matrix [18:52] because it's gonna make the representation look easier here. [18:55] Um, so here's an important thing and I can [18:58] tell everyone's paying close attention, so this is good.
- **页前语境**：（无）
- **页后语境**：（无）

### P32 — If you get lost here much of the rest of the lecture will be

页面图：`slides/p032.png`（本地）｜飞书图文版 P032

> 讲义文字（节选）：CS329Z: Engineering AI Agents If you get lost here much of the rest of the lecture will be  very confusing! Important!  Pay Close Attention Here!

**出现 1 · 18:58–19:16**（置信距离 8）

- **本页讲解**：[18:58] tell everyone's paying close attention, so this is good. [18:59] I was worried, you know, [19:01] that maybe I would have lost people by now, [19:02] but I think people are playing great attention. [19:04] So important, pay close attention here, [19:07] because we're going to talk about attention, [19:09] and this is incredibly important for the rest of the lecture, [19:13] and also probably the rest of your time working with transformers.
- **页前语境**：（无）
- **页后语境**：（无）

### P33 — was · class

页面图：`slides/p033.png`（本地）｜飞书图文版 P033

> 讲义文字（节选）：CS329Z: Engineering AI Agents was class about The … … … … … + … + … + … … … … … + … … … … Attention  Layer

**出现 1 · 19:16–19:22**（置信距离 5）

- **本页讲解**：[19:13] and also probably the rest of your time working with transformers. [19:16] So this is how the attention layer works. [19:19] So we're going to take a layer norm of these vectors,
- **页前语境**：（无）
- **页后语境**：[19:22] which is basically you're normalizing based on the mean and variance to get [19:27] sort of a uniform, uh, a unit vector for these, uh, [19:31] embeddings that have been, you know, [19:32] added with the positional embeddings.

### P34 — was · class

页面图：`slides/p034.png`（本地）｜飞书图文版 P034

> 讲义文字（节选）：CS329Z: Engineering AI Agents was class about The … … … … … + … + … + … … … … … + … … … … Layer Norm( ) Attention  Layer

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents was class about The … … … … … + … + … + … … … … … + … … … … Layer Norm( ) Attention  Layer

### P35 — Attention · Layer

页面图：`slides/p035.png`（本地）｜飞书图文版 P035

> 讲义文字（节选）：CS329Z: Engineering AI Agents Attention  Layer was class about The … … … … + … + … + … + … … … … Layer Norm( ) WQ WK WV Q V K T + + … + Matrix  Multiply to  obtain Q, K, V  activations … … … …

**出现 1 · 19:34–20:12**（置信距离 3）

- **本页讲解**：[19:32] added with the positional embeddings. [19:34] And we're gonna take three matrix multiplications, okay? [19:38] So I'm representing weights here by these blocks. [19:41] Um, activations which are like the product of, [19:44] of doing the matrix multiplication are the dots, okay? [19:47] And the, the weights are the blocks. [19:49] And so what we're doing is we're gonna take this matrix of, [19:52] uh, the embeddings and we're gonna multiply it by [19:56] WQ, which is the query weights, [20:00] and we're going to get our query vectors, [20:02] which are our activations here. [20:03] So you can see I tried to make the shapes make sense here. …（另有 3 句）
- **页前语境**：[19:19] So we're going to take a layer norm of these vectors, [19:22] which is basically you're normalizing based on the mean and variance to get [19:27] sort of a uniform, uh, a unit vector for these, uh, [19:31] embeddings that have been, you know,
- **页后语境**：[20:14] that's the sequence length. [20:16] So you can see the sequence length is shown here, [20:19] and then this is the dimension of our, [20:22] our hidden state, uh, for the- the key query values. [20:26] Uh, so we- we do this matrix multiplication for the weights of the keys, [20:30] the weights of the values, the weights of the queries,

### P36 — Attention · Layer

页面图：`slides/p036.png`（本地）｜飞书图文版 P036

> 讲义文字（节选）：CS329Z: Engineering AI Agents Attention  Layer was class about The … … … … + … + … + … + … … … … Layer Norm( ) WQ WK WV Q V K T + + X … + … … … …

**出现 1 · 20:42–21:00**（置信距离 3）

- **本页讲解**：[20:40] Um, and so then what we're gonna do is I have the equation for attention here on the left. [20:45] We're going to do the matrix, uh, [20:47] multiplication between the que- keys- sorry, [20:50] the queries and the transpose keys, [20:53] and we're going to get this n by n attention scores. [20:57] And so this is a function of the sequence length here.
- **页前语境**：[20:22] our hidden state, uh, for the- the key query values. [20:26] Uh, so we- we do this matrix multiplication for the weights of the keys, [20:30] the weights of the values, the weights of the queries, [20:32] uh, and we're gonna transpose, uh, [20:35] the- the key activations, um, [20:37] just because it'll make the matrix multiplications work.
- **页后语境**：[21:00] Uh, and we're going to apply a causal attention mask. [21:03] The reason for doing that is because you can't look ahead, uh, [21:06] in your, uh, it would not work for decoding. [21:10] Essentially, like it works now. [21:11] We can, we can have the attend to about, [21:14] and the attend to was when we have all of our data, [21:17] but when we're actually decoding, [21:18] uh, we don't know what the next sequence is going to be.

### P37 — Attention · Layer

页面图：`slides/p037.png`（本地）｜飞书图文版 P037

> 讲义文字（节选）：CS329Z: Engineering AI Agents Attention  Layer was class about The … … … … + … + … + … + … … … … Layer Norm( ) WQ WK WV Q V K T + + X … + Causal  Attention  Mask … … … …

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Attention  Layer was class about The … … … … + … + … + … + … … … … Layer Norm( ) WQ WK WV Q V K T + + X … + Causal  Attention  Mask … … … …

### P38 — Attention · Layer

页面图：`slides/p038.png`（本地）｜飞书图文版 P038

> 讲义文字（节选）：CS329Z: Engineering AI Agents Attention  Layer was class about The … … … … + … + … + … + … … … … Layer Norm( ) WQ WK WV Q V K T + + X … + ) ÷ ( … … … …

**出现 1 · 21:38–21:44**（置信距离 5）

- **本页讲解**：[21:33] So it's just enforcing that the next token is what we're looking at. [21:38] And then we just divide by the dimension for changing the size of the numbers
- **页前语境**：[21:17] but when we're actually decoding, [21:18] uh, we don't know what the next sequence is going to be. [21:20] So we're going to mask these out, [21:22] uh, which just means that about can interact with the, [21:26] But V cannot create its attention map based on about.
- **页后语境**：（无）

### P39 — Attention · Layer

页面图：`slides/p039.png`（本地）｜飞书图文版 P039

> 讲义文字（节选）：CS329Z: Engineering AI Agents Attention  Layer was class about The … … … … + … + … + … + … … … … Layer Norm( ) WQ WK WV Q V K T + + X … + ) ÷ ( Softmax( )= … … … …

**出现 1 · 21:44–21:52**（置信距离 3）

- **本页讲解**：[21:38] And then we just divide by the dimension for changing the size of the numbers [21:45] there for stability. [21:46] And we take the softmax, which just means that we make sure all of these rows [21:50] will sum to one.
- **页前语境**：（无）
- **页后语境**：（无）

### P40 — Attention · Layer

页面图：`slides/p040.png`（本地）｜飞书图文版 P040

> 讲义文字（节选）：CS329Z: Engineering AI Agents Attention  Layer was class about The … … … … + … + … + … + … … … … Layer Norm( ) WQ WK WV Q V K T + + X … + ) ÷ ( Softmax( )= X … … … …

**出现 1 · 21:52–22:02**（置信距离 2）

- **本页讲解**：[21:50] will sum to one. [21:53] We'll then take the matrix multiplication between those activations [21:56] and the value activations. [21:59] And we'll get our matrix there, which
- **页前语境**：（无）
- **页后语境**：[22:03] we multiply by a projection back to the model dimensions. [22:06] So you notice that this is the same shape as that. [22:10] And so then we just have a residual connection, [22:13] which helps with stability and training, [22:15] so that the gradients will flow nicely through the network. [22:18] And then that's actually, that's the attention layer.

### P41 — )= · Attention

页面图：`slides/p041.png`（本地）｜飞书图文版 P041

> 讲义文字（节选）：CS329Z: Engineering AI Agents )= Attention  Layer was class about The … … … … + … + … + … + … … … … Layer Norm( ) WQ WK WV Q V K T … + + + WO … … … … X X ÷ … + Softmax( Matrix  Multiply to  project back  to model  dimensions … … … …

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents )= Attention  Layer was class about The … … … … + … + … + … + … … … … Layer Norm( ) WQ WK WV Q V K T … + + + WO … … … … X X ÷ … + Softmax( Matrix  Mul

### P42 — )= · Attention

页面图：`slides/p042.png`（本地）｜飞书图文版 P042

> 讲义文字（节选）：CS329Z: Engineering AI Agents )= Attention  Layer was class about The … … … … + … + … + … + … … … … Layer Norm( ) WQ WK WV Q V K T … + + + WO … … … … X X ÷ … + Softmax( + Residual  Connection … … … …

**出现 1 · 23:02–23:08**（置信距离 2）

- **本页讲解**：[23:02] So you would randomly initialize all of these weights. [23:05] So we'll talk about training in a moment.
- **页前语境**：[22:40] These are biases. [22:42] So it's just the shape, the correct shape, [22:45] and you just add that to everything. [22:47] So not that important to your understanding, [22:49] but I'd include it in the diagram. [22:50] Good question. [22:50] Yes. [22:51] How do you feel from the embeddings of the words [22:54] to the greatest user in battle at work, how do you do it? [22:57] How does it frame that trick together? [23:01] So we're going to fine tune.
- **页后语境**：[23:08] But this will all be randomly initialized. [23:10] So when you actually run it the first time, [23:12] it's going to produce absolute nonsense. [23:14] And then, yeah. [23:17] These are fixed. [23:20] These are fixed numbers that will [23:22] be the same for everything. [23:25] Yeah, yeah, exactly. Mm-hmm. Good question.

### P43 — )= · Attention

页面图：`slides/p043.png`（本地）｜飞书图文版 P043

> 讲义文字（节选）：CS329Z: Engineering AI Agents )= Attention  Layer was class about The … … … … + … + … + … + … … … … Layer Norm( ) WQ WK WV Q V K T … + + + WO … … … … X X ÷ … + Softmax( + Multi-Head   Attention   Layer … … … …

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents )= Attention  Layer was class about The … … … … + … + … + … + … … … … Layer Norm( ) WQ WK WV Q V K T … + + + WO … … … … X X ÷ … + Softmax( + Multi-Hea

### P44 — )= · was

页面图：`slides/p044.png`（本地）｜飞书图文版 P044

> 讲义文字（节选）：CS329Z: Engineering AI Agents )= was class about The … … … … + … + … + … + … … … … Layer Norm( ) WQ WK WV Q V K T + + X X ÷ … + Softmax( Multi-Head   Attention   Layer 1. Multiple  Weight  Matrices … … … …

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents )= was class about The … … … … + … + … + … + … … … … Layer Norm( ) WQ WK WV Q V K T + + X X ÷ … + Softmax( Multi-Head   Attention   Layer 1. Multiple 

### P45 — Multi-Head · Attention

页面图：`slides/p045.png`（本地）｜飞书图文版 P045

> 讲义文字（节选）：CS329Z: Engineering AI Agents Multi-Head   Attention   Layer was class about The … … … … + … + … + … + … … … … Layer Norm( ) WQ WK WV Q V K T + + X X ÷dk)= … + WQ WQ WK WK WV WV ++ ++ + + ÷dk)= Softmax( ÷.   )= 1. Multiple  Weight  Matrices … … … …

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Multi-Head   Attention   Layer was class about The … … … … + … + … + … + … … … … Layer Norm( ) WQ WK WV Q V K T + + X X ÷dk)= … + WQ WQ WK WK WV WV ++

### P46 — Multi-Head · Attention

页面图：`slides/p046.png`（本地）｜飞书图文版 P046

> 讲义文字（节选）：CS329Z: Engineering AI Agents Multi-Head   Attention   Layer was class about The … … … … + … + … + … + … … … … Layer Norm( ) WQ WK WV Q V K T + + X X ÷dk)= … + WQ WQ WK WK WV WV ++ ++ + + ÷dk)= Softmax( ÷.   )= 1. Multiple  Weight  Matrices 2. Concatenate  Attention  Outputs … … … …

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Multi-Head   Attention   Layer was class about The … … … … + … + … + … + … … … … Layer Norm( ) WQ WK WV Q V K T + + X X ÷dk)= … + WQ WQ WK WK WV WV ++

### P47 — Multi-Head · Attention

页面图：`slides/p047.png`（本地）｜飞书图文版 P047

> 讲义文字（节选）：CS329Z: Engineering AI Agents Multi-Head   Attention   Layer was class about The … … … … + … + … + … + … … … … Layer Norm( ) WQ WK WV Q V K T … + + + WO … … … … X X ÷dk)= … + WQ WQ WK WK WV WV ++ ++ + + ÷dk)= Softmax( ÷.    + )= 1. Multiple  Weight  Matrices 2. Concatenate  Attention  Outputs 3. Big

**出现 1 · 26:54–27:02**（置信距离 3）

- **本页讲解**：[26:53] And then I'm going to project with a bigger projection matrix, but I'm still going to [26:56] end up with the same size. [26:57] So just so you know, like, the one attention thing I... [27:00] showed you isn't actually what people do. [27:01] They do this multi-headed attention.
- **页前语境**：[26:33] So the next thing is just multi-headed attention, which [26:38] is actually kind of a simple extension to attention. [26:40] We're just going to stack the weight matrices. [26:43] And so you can imagine we're just stacking everything here [26:44] and doing it a bunch of times. [26:46] The next thing we have to do is just concatenate those outputs. [26:49] So I had the three stacked. [26:51] I'm just going to put them next to each other.
- **页后语境**：[27:03] And it lets you have different representations [27:06] for the same sequence. [27:07] So you can kind of have multiple ways of representing the sequence [27:11] and stack them on top of each other. [27:14] So we'll take this. [27:15] We'll just call it our attention layer, [27:19] multi-headed causal self-attention layer. [27:22] And then we'll take the layer norm of that.

### P48 — Multi-Head · Attention

页面图：`slides/p048.png`（本地）｜飞书图文版 P048

> 讲义文字（节选）：CS329Z: Engineering AI Agents Multi-Head   Attention   Layer was class about The … … … … + … + … + … + … … … … Layer Norm( ) WQ WK WV Q V K T … + + + WO … … … … X X ÷dk)= … + WQ WQ WK WK WV WV ++ ++ + + ÷dk)= Softmax( ÷.    + )= … … … …

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Multi-Head   Attention   Layer was class about The … … … … + … + … + … + … … … … Layer Norm( ) WQ WK WV Q V K T … + + + WO … … … … X X ÷dk)= … + WQ WQ

### P49 — Decoder-only · Transformer

页面图：`slides/p049.png`（本地）｜飞书图文版 P049

> 讲义文字（节选）：CS329Z: Engineering AI Agents Decoder-only  Transformer was class about The … … … … … + … + … + … … … … Layer Norm( ) … + … … … … … … … …

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Decoder-only  Transformer was class about The … … … … … + … + … + … … … … Layer Norm( ) … + … … … … … … … …

### P50 — Decoder-only · Transformer

页面图：`slides/p050.png`（本地）｜飞书图文版 P050

> 讲义文字（节选）：CS329Z: Engineering AI Agents Decoder-only  Transformer was class about The … … … … … + … + … + … … … … Layer Norm( ) … + Multi-head, Causal  Self-Attention Layer … … … … … … … …

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Decoder-only  Transformer was class about The … … … … … + … + … + … … … … Layer Norm( ) … + Multi-head, Causal  Self-Attention Layer … … … … … … … …

### P51 — Decoder-only · Transformer

页面图：`slides/p051.png`（本地）｜飞书图文版 P051

> 讲义文字（节选）：CS329Z: Engineering AI Agents Decoder-only  Transformer was class about The … … … … … + … + … + … … … … Layer Norm( ) … + Multi-head, Causal  Self-Attention Layer … … … … Layer Norm( ) … … … …

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Decoder-only  Transformer was class about The … … … … … + … + … + … … … … Layer Norm( ) … + Multi-head, Causal  Self-Attention Layer … … … … Layer Nor

### P52 — Decoder-only · Transformer

页面图：`slides/p052.png`（本地）｜飞书图文版 P052

> 讲义文字（节选）：CS329Z: Engineering AI Agents Decoder-only  Transformer was class about The … … … … … + … + … + … … … … Layer Norm( ) … + Multi-head, Causal  Self-Attention Layer … … … … Layer Norm( ) + … … … …

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Decoder-only  Transformer was class about The … … … … … + … + … + … … … … Layer Norm( ) … + Multi-head, Causal  Self-Attention Layer … … … … Layer Nor

### P53 — Decoder-only · Transformer

页面图：`slides/p053.png`（本地）｜飞书图文版 P053

> 讲义文字（节选）：CS329Z: Engineering AI Agents Decoder-only  Transformer was class about The … … … … … + … + … + … … … … Layer Norm( ) … + Multi-head, Causal  Self-Attention Layer … … … … Layer Norm( ) + Feed Forward … … … … … … … …

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Decoder-only  Transformer was class about The … … … … … + … + … + … … … … Layer Norm( ) … + Multi-head, Causal  Self-Attention Layer … … … … Layer Nor

### P54 — Decoder-only · Transformer

页面图：`slides/p054.png`（本地）｜飞书图文版 P054

> 讲义文字（节选）：CS329Z: Engineering AI Agents Decoder-only  Transformer was class about The … … … … … + … + … + … … … … Layer Norm( ) … + Multi-head, Causal  Self-Attention Layer … … … … Layer Norm( ) + Feed Forward … … … … + … … … …

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Decoder-only  Transformer was class about The … … … … … + … + … + … … … … Layer Norm( ) … + Multi-head, Causal  Self-Attention Layer … … … … Layer Nor

### P55 — …

页面图：`slides/p055.png`（本地）｜飞书图文版 P055

> 讲义文字（节选）：CS329Z: Engineering AI Agents … … … … Decoder-only  Transformer was class about The … … … … … + … + … + … … … … Layer Norm( ) … + … … … …

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents … … … … Decoder-only  Transformer was class about The … … … … … + … + … + … … … … Layer Norm( ) … + … … … …

### P56 — Decoder-only · Transformer

页面图：`slides/p056.png`（本地）｜飞书图文版 P056

> 讲义文字（节选）：CS329Z: Engineering AI Agents Decoder-only  Transformer was class about The … … … … … + … + … + … … … … Layer Norm( ) … + Transformer  Block x N … … … … … … … …

**出现 1 · 27:36–27:44**（置信距离 5）

- **本页讲解**：[27:35] And this all together is what is called a transformer block. [27:40] And then to make it a deep neural network, [27:42] we stack a bunch of these. [27:43] And that is actually roughly, oh, and then we
- **页前语境**：[27:32] And then we add a residual there.
- **页后语境**：[27:46] have a language modeling head, which is just [27:48] the shape of your vocabulary that [27:50] will go from this hidden dimension back [27:52] to the number of tokens in your vocabulary. [27:54] And that is how we ultimately get our final vectors. [27:59] So we'll take that, we can split this back up, [28:01] because remember we kind of like made this [28:02] for representation purposes, stack them all like this.

### P57 — Decoder-only · Transformer

页面图：`slides/p057.png`（本地）｜飞书图文版 P057

> 讲义文字（节选）：CS329Z: Engineering AI Agents Decoder-only  Transformer was class about The … … … … … + … + … + … … … … Layer Norm( ) … + Transformer  Block x N … … … … Layer Norm( ) LM Head … … … …

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Decoder-only  Transformer was class about The … … … … … + … + … + … … … … Layer Norm( ) … + Transformer  Block x N … … … … Layer Norm( ) LM Head … … …

### P58 — Decoder-only · Transformer

页面图：`slides/p058.png`（本地）｜飞书图文版 P058

> 讲义文字（节选）：CS329Z: Engineering AI Agents Decoder-only  Transformer was class about The … … … … … + … + … + … … … … Layer Norm( ) … + Transformer  Block x N … … … … Layer Norm( ) LM Head … … … … … … … …

**出现 1 · 27:26–27:34**（置信距离 3）

- **本页讲解**：[27:24] And we will attach our residual connection [27:28] and just have a traditional feed forward, which [27:29] is just a matrix multiplication. [27:31] So simple. [27:32] And then we add a residual there.
- **页前语境**：[27:03] And it lets you have different representations [27:06] for the same sequence. [27:07] So you can kind of have multiple ways of representing the sequence [27:11] and stack them on top of each other. [27:14] So we'll take this. [27:15] We'll just call it our attention layer, [27:19] multi-headed causal self-attention layer. [27:22] And then we'll take the layer norm of that.
- **页后语境**：[27:35] And this all together is what is called a transformer block.

### P59 — Decoder-only · Transformer

页面图：`slides/p059.png`（本地）｜飞书图文版 P059

> 讲义文字（节选）：CS329Z: Engineering AI Agents Decoder-only  Transformer was class about The … … … … … + … + … + … … … … Layer Norm( ) … + Transformer  Block x N … … … … Layer Norm( ) LM Head … … … … Softmax( ) … … … …

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Decoder-only  Transformer was class about The … … … … … + … + … + … … … … Layer Norm( ) … + Transformer  Block x N … … … … Layer Norm( ) LM Head … … …

### P60 — was · class

页面图：`slides/p060.png`（本地）｜飞书图文版 P060

> 讲义文字（节选）：CS329Z: Engineering AI Agents was class about The … … … … … + … + … + … … … … Layer Norm( ) … + Transformer  Block x N … … … … Layer Norm( ) LM Head … … … … Softmax( ) … Softmax( ) … Softmax( ) … Softmax( ) … Softmax( ) … … … …

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents was class about The … … … … … + … + … + … … … … Layer Norm( ) … + Transformer  Block x N … … … … Layer Norm( ) LM Head … … … … Softmax( ) … Softmax( )

### P61 — Attention vs Recurrence

页面图：`slides/p061.png`（本地）｜飞书图文版 P061

> 讲义文字（节选）：CS329Z: Engineering AI Agents Attention vs Recurrence Table Credit: Attention Is All You Need O(1) Sequential Operations is a huge deal for parallel training on GPUs! O(n²) Sequence length means long context becomes expensive.

**出现 1 · 28:40–29:06**（置信距离 4）

- **本页讲解**：[28:37] Cool. Then, uh, we're going to talk about attention versus recurrence. [28:40] So, uh, if you look here, [28:42] this is a table from the original attention is all you need paper. Uh, [28:46] and so we're looking at the complexity per layer here. Uh, [28:50] and this is, um, also the number of sequential operations. [28:54] And so the O of 1 sequential operations [28:58] is a huge deal for parallel training on GPUs. [29:01] And this is a big reason why transformers [29:03] were as incredible as they were, is because we can,
- **页前语境**：[28:22] So that is how a transformer works. [28:26] Um, hopefully that wasn't too bad to follow. [28:29] I know it was a little bit, you know, in the weeds, [28:32] but I think it's important. So any questions about that?
- **页后语境**：[29:07] I showed you that whole thing. [29:09] We processed all four of those tokens all at once. [29:12] So if you have a huge corpus of text, [29:14] you can just do a forward pass through your model, [29:16] and you get, it's O of 1 in order [29:20] to process this whole sequence of text, one forward pass [29:23] through the model. [29:24] where is a recurrent model, which I didn't get to picture,

**出现 2 · 29:38–29:46**（置信距离 4）

- **本页讲解**：[29:36] But on the other hand, O of n squared in the sequence length [29:40] means that long context becomes extremely [29:42] expensive for transformer models. [29:46] But at the time, this is a table from the paper,
- **页前语境**：[29:16] and you get, it's O of 1 in order [29:20] to process this whole sequence of text, one forward pass [29:23] through the model. [29:24] where is a recurrent model, which I didn't get to picture, [29:27] but hopefully you remember that you generate a token, [29:30] you get a hidden dimension, and you [29:31] get to use that to generate the next token, [29:33] and the next token, and the next token. [29:34] That's O of n in the sequence.
- **页后语境**：（无）

### P62 — Transformers were better and cheaper

页面图：`slides/p062.png`（本地）｜飞书图文版 P062

> 讲义文字（节选）：CS329Z: Engineering AI Agents Transformers were better and cheaper Table Credit: Attention Is All You Need

**出现 1 · 29:46–30:06**（置信距离 0）

- **本页讲解**：[29:46] But at the time, this is a table from the paper, [29:49] transformers were better and cheaper. [29:52] You can see, funny enough, big in this table here, [29:54] when they're comparing to all these architectures. [29:57] I think it was about 200 million parameters or so. [30:00] which if you know large language models today are in the trillions of parameters. [30:04] So this would not be considered a big, [30:05] this would be extra, extra, extra small in today's tables.
- **页前语境**：（无）
- **页后语境**：[30:08] But that is, you know, transformers for you. [30:12] So then I'll quickly talk about linear attention, [30:15] which is just going to be a way that we're going to manipulate the attention layer here.

### P63 — Linear Attention

页面图：`slides/p063.png`（本地）｜飞书图文版 P063

> 讲义文字（节选）：CS329Z: Engineering AI Agents Linear Attention Figure Credit: DeltaNet Explained (Part III) |  Songlin Yang

**出现 1 · 00:40–00:46**（置信距离 8）

- **本页讲解**：[00:37] which I'm sure you're all aware of what a large language model is, [00:41] but language models have a lot of depth to them. [00:43] So we're going to talk about what I consider it to be the large language model stack.
- **页前语境**：（无）
- **页后语境**：[00:47] There's three layers here, [00:49] but this is arbitrary, [00:50] this is my own little creation here. [00:52] So I'd say there's these three levels, [00:55] LLM engineering, LLM adaptation where you swap it to work in [00:59] your setting and then applications you build on top of large language models. [01:03] And so what does this actually contain? [01:06] Well, LLM engineering is all of these things

### P64 — )= · The

页面图：`slides/p064.png`（本地）｜飞书图文版 P064

> 讲义文字（节选）：CS329Z: Engineering AI Agents )= The … + … Layer Norm( ) WQ WK WV Q V K T … + + + WO … X X ÷ … + Softmax( + … Attention  Layer Linear  Attention

**出现 1 · 30:16–30:30**（置信距离 2）

- **本页讲解**：[30:15] which is just going to be a way that we're going to manipulate the attention layer here. [30:20] And this is going to help us with some of that O of n squared context length issue. [30:26] But basically, we're going to go and we're going to [30:29] drop the softmax, uh,
- **页前语境**：[30:05] this would be extra, extra, extra small in today's tables. [30:08] But that is, you know, transformers for you. [30:12] So then I'll quickly talk about linear attention,
- **页后语境**：（无）

**出现 2 · 55:42–56:06**（置信距离 5）

- **本页讲解**：[55:41] respond and it's processed all this, now we care about the [55:44] next token. [55:44] So because it was easier for me to write the visualization, I [55:48] didn't change to make this an extension. [55:50] But you can imagine we've processed the prompt, and now [55:53] we're going on to the next part. [55:54] So we start with the, and we send that over, and now we [55:58] just have a single vector for all of this. [56:01] And then we can clear out. [56:03] So remember, we have the attention here [56:04] that we talked about earlier. [56:06] And now it's like just the top row.
- **页前语境**：（无）
- **页后语境**：[56:08] Everything's just the top row here. [56:10] And then we can clear out everything [56:12] that we don't need for the next token, which is everything

### P65 — )= · The

页面图：`slides/p065.png`（本地）｜飞书图文版 P065

> 讲义文字（节选）：CS329Z: Engineering AI Agents )= The … + … Layer Norm( ) WQ WK WV Q V K T … + + + WO … X X ÷ … + Softmax( + … Linear  Attention

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents )= The … + … Layer Norm( ) WQ WK WV Q V K T … + + + WO … X X ÷ … + Softmax( + … Linear  Attention

### P66 — The · …

页面图：`slides/p066.png`（本地）｜飞书图文版 P066

> 讲义文字（节选）：CS329Z: Engineering AI Agents The … + … Layer Norm( ) WQ WK WV Q V K T … + + + WO … X X … + + … Linear  Attention “Drop Softmax”

**出现 1 · 30:30–30:44**（置信距离 4）

- **本页讲解**：[30:29] drop the softmax, uh, [30:32] which now means that this whole sequence of matrix multiplications is a linear, [30:37] um, is, is linear, [30:39] which means that we can change the associativity. [30:42] Um, so what we'll do is instead multiply,
- **页前语境**：（无）
- **页后语境**：（无）

**出现 2 · 56:12–56:18**（置信距离 4）

- **本页讲解**：[56:12] that we don't need for the next token, which is everything [56:15] really besides the K activations and the V activations.
- **页前语境**：[56:06] And now it's like just the top row. [56:08] Everything's just the top row here. [56:10] And then we can clear out everything
- **页后语境**：（无）

### P67 — The · …

页面图：`slides/p067.png`（本地）｜飞书图文版 P067

> 讲义文字（节选）：CS329Z: Engineering AI Agents The … + … Layer Norm( ) WQ WK WV Q V K T … + + + WO … X X … + + … Linear  Attention “Drop Softmax” Everything here is  now linear! We can change the  associativity. Let’s Multiply K and  V instead.

**出现 1 · 30:44–30:50**（置信距离 3）

- **本页讲解**：[30:42] Um, so what we'll do is instead multiply, [30:45] uh, k and v instead of, uh, q and k. [30:49] Uh, so I'll show you what I mean by that.
- **页前语境**：（无）
- **页后语境**：[30:51] We're gonna take this, and now you can see we have a three by three,

### P68 — The · …

页面图：`slides/p068.png`（本地）｜飞书图文版 P068

> 讲义文字（节选）：CS329Z: Engineering AI Agents The … + … Layer Norm( ) WQ WK WV Q V K T + + … + … Linear  Attention

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents The … + … Layer Norm( ) WQ WK WV Q V K T + + … + … Linear  Attention

### P69 — The · …

页面图：`slides/p069.png`（本地）｜飞书图文版 P069

> 讲义文字（节选）：CS329Z: Engineering AI Agents The … + … Layer Norm( ) WQ WK WV Q V K T + + … + … Linear  Attention X S1

**出现 1 · 30:52–31:10**（置信距离 6）

- **本页讲解**：[30:51] We're gonna take this, and now you can see we have a three by three, [30:54] uh, matrix here, which is the dimension of the- the hidden dimension, [30:59] Not the sequence length. [31:00] So we had a 4 by 4 matrix before. [31:01] Now we have a 3 by 3. [31:03] And this is our state. [31:05] And so it's S1 denoted because we only have one token so far.
- **页前语境**：[30:49] Uh, so I'll show you what I mean by that.
- **页后语境**：[31:10] And we're going to matrix multiply that with q. [31:13] And now we're going to multiply by our projection. [31:16] And we're going to get our output for the layer.

### P70 — The · …

页面图：`slides/p070.png`（本地）｜飞书图文版 P070

> 讲义文字（节选）：CS329Z: Engineering AI Agents The … + … Layer Norm( ) WQ WK WV Q V K T + + … + … Linear  Attention X S1 X

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents The … + … Layer Norm( ) WQ WK WV Q V K T + + … + … Linear  Attention X S1 X

### P71 — The · …

页面图：`slides/p071.png`（本地）｜飞书图文版 P071

> 讲义文字（节选）：CS329Z: Engineering AI Agents The … + … Layer Norm( ) WQ WK WV Q V K T + + … + … Linear  Attention  X S1 X … + WO … +

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents The … + … Layer Norm( ) WQ WK WV Q V K T + + … + … Linear  Attention  X S1 X … + WO … +

### P72 — The · …

页面图：`slides/p072.png`（本地）｜飞书图文版 P072

> 讲义文字（节选）：CS329Z: Engineering AI Agents The … + … Layer Norm( ) WQ WK WV Q V K T + + … + … Linear  Attention  Update  Rule X S1 X … + WO … +

**出现 1 · 31:18–31:28**（置信距离 4）

- **本页讲解**：[31:16] And we're going to get our output for the layer. [31:19] And so what is the update rule? [31:21] How does that change? [31:22] Well, we clear the memory that we don't need. [31:25] And what we'll do is slide that state over, save it.
- **页前语境**：[31:05] And so it's S1 denoted because we only have one token so far. [31:10] And we're going to matrix multiply that with q. [31:13] And now we're going to multiply by our projection.
- **页后语境**：[31:29] And when we take the next token, what we're going to do is run it through here,

### P73 — The · …

页面图：`slides/p073.png`（本地）｜飞书图文版 P073

> 讲义文字（节选）：CS329Z: Engineering AI Agents The … + … Layer Norm( ) WQ WK WV Q V K T + + … + Linear  Attention  Update  Rule X S1 X … + WO + Clear  Unimportant  Memory

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents The … + … Layer Norm( ) WQ WK WV Q V K T + + … + Linear  Attention  Update  Rule X S1 X … + WO + Clear  Unimportant  Memory

### P74 — The · …

页面图：`slides/p074.png`（本地）｜飞书图文版 P074

> 讲义文字（节选）：CS329Z: Engineering AI Agents The … + … Layer Norm( ) WQ WK WV Q V K T + + … + Linear  Attention  Update  Rule X S1 X … + WO + Save the state

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents The … + … Layer Norm( ) WQ WK WV Q V K T + + … + Linear  Attention  Update  Rule X S1 X … + WO + Save the state

### P75 — The · …

页面图：`slides/p075.png`（本地）｜飞书图文版 P075

> 讲义文字（节选）：CS329Z: Engineering AI Agents The … + … Layer Norm( ) WQ WK WV Q V K T + + … + Linear  Attention  Update  Rule X X … + WO + S1 class The … … + … …

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents The … + … Layer Norm( ) WQ WK WV Q V K T + + … + Linear  Attention  Update  Rule X X … + WO + S1 class The … … + … …

### P76 — The · …

页面图：`slides/p076.png`（本地）｜飞书图文版 P076

> 讲义文字（节选）：CS329Z: Engineering AI Agents The … + … Layer Norm( ) WQ WK WV Q V K T + + … + Linear  Attention  Update  Rule X X … + WO + S1 class The … … + … …

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents The … + … Layer Norm( ) WQ WK WV Q V K T + + … + Linear  Attention  Update  Rule X X … + WO + S1 class The … … + … …

### P77 — The · …

页面图：`slides/p077.png`（本地）｜飞书图文版 P077

> 讲义文字（节选）：CS329Z: Engineering AI Agents The … + … Layer Norm( ) WQ WK WV Q V K T + + … + Linear  Attention  Update  Rule X X … + WO + S1 class The … … + … …

**出现 1 · 31:32–31:38**（置信距离 5）

- **本页讲解**：[31:29] And when we take the next token, what we're going to do is run it through here, [31:33] and we will produce another 3 by 3 matrix by multiplying the Q and the V. [31:38] And we actually just add those together, and that is our state.
- **页前语境**：[31:25] And what we'll do is slide that state over, save it.
- **页后语境**：[31:42] And then we multiply that by k, we get our next thing. [31:44] We clear, we slide it over, and we can just [31:47] keep doing this for every token. [31:48] We just keep updating the state. [31:51] And so this is kind of nice, because it means that our memory

### P78 — The · …

页面图：`slides/p078.png`（本地）｜飞书图文版 P078

> 讲义文字（节选）：CS329Z: Engineering AI Agents The … + … Layer Norm( ) WQ WK WV Q V K T + + … + Linear  Attention  Update  Rule X X … + WO + S1 class The … … + … … S2 +

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents The … + … Layer Norm( ) WQ WK WV Q V K T + + … + Linear  Attention  Update  Rule X X … + WO + S1 class The … … + … … S2 +

### P79 — The · …

页面图：`slides/p079.png`（本地）｜飞书图文版 P079

> 讲义文字（节选）：CS329Z: Engineering AI Agents The … + … Layer Norm( ) WQ WK WV Q V K T + + … + Linear  Attention  Update  Rule X X … + WO + S1 class The … … + … … S2 + …

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents The … + … Layer Norm( ) WQ WK WV Q V K T + + … + Linear  Attention  Update  Rule X X … + WO + S1 class The … … + … … S2 + …

### P80 — The · …

页面图：`slides/p080.png`（本地）｜飞书图文版 P080

> 讲义文字（节选）：CS329Z: Engineering AI Agents The … + … Layer Norm( ) WQ WK WV Q V K T + + … + Linear  Attention  Update  Rule X X … + WO + Clear  Unimportant  Memory S2 class … … + …

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents The … + … Layer Norm( ) WQ WK WV Q V K T + + … + Linear  Attention  Update  Rule X X … + WO + Clear  Unimportant  Memory S2 class … … + …

### P81 — The · …

页面图：`slides/p081.png`（本地）｜飞书图文版 P081

> 讲义文字（节选）：CS329Z: Engineering AI Agents The … + … Layer Norm( ) WQ WK WV Q V K T + + … + Linear  Attention  Update  Rule X X … + WO + S2 class The … … + … S3 + … was … … + … …

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents The … + … Layer Norm( ) WQ WK WV Q V K T + + … + Linear  Attention  Update  Rule X X … + WO + S2 class The … … + … S3 + … was … … + … …

### P82 — The · …

页面图：`slides/p082.png`（本地）｜飞书图文版 P082

> 讲义文字（节选）：CS329Z: Engineering AI Agents The … + … Layer Norm( ) WQ WK WV Q V K T + + … + Linear  Attention  Update  Rule X X … + WO + S3 class The … … + … S4 + … was … … + … … about … … + …

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents The … + … Layer Norm( ) WQ WK WV Q V K T + + … + Linear  Attention  Update  Rule X X … + WO + S3 class The … … + … S4 + … was … … + … … about … … + …

### P83 — Linear Attention is way faster and has a better memory footprint

页面图：`slides/p083.png`（本地）｜飞书图文版 P083

> 讲义文字（节选）：CS329Z: Engineering AI Agents Linear Attention is way faster and has a better memory footprint Figure Credit: Transformers are RNNs Fast  Autoregressive Transformers with Linear Attention

**出现 1 · 32:10–32:26**（置信距离 3）

- **本页讲解**：[32:09] linear attention is way faster and has a better memory footprint [32:13] because we have less things we need to store. [32:15] We can just kind of store just that state in between the tokens. [32:21] And it's not O of n squared. [32:22] Now it's d squared, the dimension of the model.
- **页前语境**：[31:48] We just keep updating the state. [31:51] And so this is kind of nice, because it means that our memory [31:58] It's constant. [31:59] We only have to keep track of the same fixed state matrix here [32:04] and just keep updating that. [32:05] But on the downside, and this is what I wanted to say here,
- **页后语境**：（无）

### P84 — However… it struggles more with longer context

页面图：`slides/p084.png`（本地）｜飞书图文版 P084

> 讲义文字（节选）：CS329Z: Engineering AI Agents However… it struggles more with longer context Figure Credit: RULER: What’s the Real Context  Size of Your Long-Context Language Models?

**出现 1 · 32:26–32:48**（置信距离 3）

- **本页讲解**：[32:22] Now it's d squared, the dimension of the model. [32:26] But on the other hand, it struggles with long context. [32:30] So this is a benchmark that's doing needle in a haystack. [32:32] So you'll give it an essay and say, [32:35] one of the special magic numbers is this. [32:37] And then you have more text. [32:39] And then you ask, what was the special magic number? [32:42] And if you think about what's happening [32:43] to happen in the model, it needs [32:45] to somehow remember all of this in that little condensed [32:48] matrix.
- **页前语境**：（无）
- **页后语境**：[32:48] Instead of being able to say, when [32:50] I ask, what is the special number, [32:51] I attend back to the sequence and find it, [32:54] I have to have remembered this whole way through, [32:56] condensed into that matrix. [32:57] So it matters for a long context. [32:59] You can see.

**出现 2 · 33:00–33:12**（置信距离 3）

- **本页讲解**：[32:59] You can see. [33:00] Um, llama is, uh, is the standard attention, uh, [33:04] whereas our WKV and Mamba use this linear attention, [33:07] and it, uh, they degrade more, uh, [33:10] on longer sequence tasks.
- **页前语境**：[32:48] matrix. [32:48] Instead of being able to say, when [32:50] I ask, what is the special number, [32:51] I attend back to the sequence and find it, [32:54] I have to have remembered this whole way through, [32:56] condensed into that matrix. [32:57] So it matters for a long context.
- **页后语境**：[33:12] Uh, and a note about context length is that nothing in [33:15] the transformer or linear attention in [33:16] forced district context length, uh, [33:18] except for the positional embeddings, uh, [33:21] which means in practice we need the model to

### P85 — A Note about Context Length

页面图：`slides/p085.png`（本地）｜飞书图文版 P085

> 讲义文字（节选）：CS329Z: Engineering AI Agents A Note about Context Length Nothing the Transformer or Linear Attention enforced a strict context length… except the way the model processes positional embeddings.  In practice we need the model to learn to use the positional embeddings so we are  limited to the context

**出现 1 · 33:22–33:34**（置信距离 8）

- **本页讲解**：[33:21] which means in practice we need the model to [33:23] learn how to use these positional embeddings. [33:26] And so our context length limitations come from, [33:29] uh, how long did we train the model? [33:31] Uh, how long context did we train the model with? [33:34] Uh, all right. Uh, any questions about that?
- **页前语境**：[33:10] on longer sequence tasks. [33:12] Uh, and a note about context length is that nothing in [33:15] the transformer or linear attention in [33:16] forced district context length, uh, [33:18] except for the positional embeddings, uh,
- **页后语境**：（无）

### P86 — Bringing it together

页面图：`slides/p086.png`（本地）｜飞书图文版 P086

> 讲义文字（节选）：CS329Z: Engineering AI Agents Bringing it together Figure Credit: DeltaNet Explained (Part III) |  Songlin Yang

**出现 1 · 33:34–33:42**（置信距离 5）

- **本页讲解**：[33:34] Uh, all right. Uh, any questions about that? [33:39] Otherwise, I think we're gonna be moving on. [33:41] I'm gonna do a quick note about bringing it together.
- **页前语境**：（无）
- **页后语境**：（无）

### P87 — Full Softmax Attention vs Linear Attention

页面图：`slides/p087.png`（本地）｜飞书图文版 P087

> 讲义文字（节选）：CS329Z: Engineering AI Agents Full Softmax Attention vs Linear Attention Full Softmax Attention Linear Attention - O(n²) in context length - O(n) in context length - All tokens can refer back to all  prior tokens  - Helps long context - New tokens interact with a  compressed state representation  - 

**出现 1 · 33:42–34:14**（置信距离 5）

- **本页讲解**：[33:41] I'm gonna do a quick note about bringing it together. [33:43] Uh, full softmax attention is O of n squared in context length, [33:47] whereas linear attention is O of n in context length. [33:50] Um, in full softmax attention, [33:52] all tokens can refer back to all prior tokens, [33:54] which helps for a long context. [33:56] But in linear attention, [33:58] we have to condense it into that state representation, [34:01] uh, which makes it harder for a long context. [34:03] In the full softmax, [34:04] the Kv, uh, grows in O of n, [34:07] and I'll- I'll show that, uh, …（另有 4 句）
- **页前语境**：（无）
- **页后语境**：[34:16] so delta net here is a linear attention, [34:18] and then we have global attention layers. [34:20] Uh, and so, uh, it helps because most of [34:22] the layers can do this linear attention, [34:24] but every once in a while, [34:25] we'll have this full global attention to get full interaction. [34:28] And you can see that that helps on these tasks.

### P88 — In practice people mix global and linear attention

页面图：`slides/p088.png`（本地）｜飞书图文版 P088

> 讲义文字（节选）：CS329Z: Engineering AI Agents In practice people mix global and linear attention Figure Credit: DeltaNet Explained (Part III) |  Songlin Yang

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents In practice people mix global and linear attention Figure Credit: DeltaNet Explained (Part III) |  Songlin Yang

### P89 — In practice people mix global and linear attention

页面图：`slides/p089.png`（本地）｜飞书图文版 P089

> 讲义文字（节选）：CS329Z: Engineering AI Agents In practice people mix global and linear attention Figure Credit: DeltaNet Explained (Part III) |  Songlin Yang

**出现 1 · 34:28–34:54**（置信距离 2）

- **本页讲解**：[34:28] And you can see that that helps on these tasks. [34:31] For example, the retrieval, which [34:34] is this task of pulling things from your context, [34:36] improves when you add either sliding window attention [34:39] or global attention is the one that I was talking about. [34:43] Whereas common sense, asking a very simple question, [34:47] which you don't need to think back to your context for, [34:50] does not degrade when you add that. [34:51] So this is just like an architecture change here. [34:54] And then the last thing is like,
- **页前语境**：[34:13] And so in practice, people will mix these, uh, [34:16] so delta net here is a linear attention, [34:18] and then we have global attention layers. [34:20] Uh, and so, uh, it helps because most of [34:22] the layers can do this linear attention, [34:24] but every once in a while, [34:25] we'll have this full global attention to get full interaction.
- **页后语境**：[34:55] Kimmy K3 is obviously like a pretty hot model to talk about right now. [34:59] It's like one of the best open models available. [35:01] And now, uh, if you look at the architecture,

### P90 — Kimi K3

页面图：`slides/p090.png`（本地）｜飞书图文版 P090

> 讲义文字（节选）：CS329Z: Engineering AI Agents Kimi K3 Figure Credit:  Kimi K3: Open Frontier  Intelligence | arxiv 2607.24653  Feed Forward Feed Forward Multi-Head  (Latent) Attention Linear Attention

**出现 1 · 35:02–35:26**（置信距离 5）

- **本页讲解**：[35:01] And now, uh, if you look at the architecture, [35:04] ideally you'll have a little bit of a sense of, you know, what's going on here. [35:07] We have linear attention, feed forward, uh, multi-head, uh, attention, [35:11] which is what I talked about, although it does it on latents. Um, [35:14] so there's a slight, some modifications here. Um, [35:16] and also there's like gates in the linear attention, but roughly speaking, [35:20] like you get a high level, you know, [35:21] what's going on in these, uh, modern state of the art, [35:24] large language models. [35:26] So why does all this matter for agents?
- **页前语境**：[34:54] And then the last thing is like, [34:55] Kimmy K3 is obviously like a pretty hot model to talk about right now. [34:59] It's like one of the best open models available.
- **页后语境**：（无）

### P91 — Why does all of this matter for agents?

页面图：`slides/p091.png`（本地）｜飞书图文版 P091

> 讲义文字（节选）：CS329Z: Engineering AI Agents Why does all of this matter for agents? • Agents can deal with extremely long contexts  • Inference efficiency is a design consideration in building agentic systems  • Knowing the underlying model architectures can help you select the right  model for your agentic appli

**出现 1 · 35:26–35:46**（置信距离 4）

- **本页讲解**：[35:26] So why does all this matter for agents? [35:28] Well, agents have to deal with extremely long contexts [35:30] and inference efficiency is a design consideration [35:33] in building these agentic systems. [35:36] So knowing the underlying model architectures [35:38] will help you select the right model [35:39] for your agentic application. [35:41] And when you're developing a harness [35:43] or a scaffold for the agent, [35:44] it'll help to know the limitations of that model.
- **页前语境**：（无）
- **页后语境**：[35:46] Like, am I going to be using a model [35:49] with linear attention and maybe in this case, [35:53] I should use a model with full global attention [35:56] because I'm handling long context tasks and stuff like that. [35:59] And if you have to use some. [36:00] vocabulary to talk about these things and and try things out. So that is the [36:05] architecture section. I'm going to move on now to language model training and

### P92 — LLM Training

页面图：`slides/p092.png`（本地）｜飞书图文版 P092

> 讲义文字（节选）：CS329Z: Engineering AI Agents LLM Training Language Models? Architecture Training Inference LLMs for Agents

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents LLM Training Language Models? Architecture Training Inference LLMs for Agents

### P93 — Defining the Loss

页面图：`slides/p093.png`（本地）｜飞书图文版 P093

> 讲义文字（节选）：CS329Z: Engineering AI Agents Defining the Loss

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Defining the Loss

### P94 — The class was about how

页面图：`slides/p094.png`（本地）｜飞书图文版 P094

> 讲义文字（节选）：CS329Z: Engineering AI Agents The class was about how  agents work, and how to  build AI systems that use  tools, retrieve information,  and carry out tasks across  multiple steps… Training Data (Example) Engineering

**出现 1 · 36:26–36:42**（置信距离 2）

- **本页讲解**：[36:26] I'm going to give you an example of a training data, a piece of training data [36:29] that we'll use this as training data. [36:31] It's gonna be, the class was about how agents work [36:34] and how to build AI systems. [36:36] So it's a little thing about our class. [36:38] And you'll see the class was about, [36:40] because I've been using that as our token sequence
- **页前语境**：[36:05] architecture section. I'm going to move on now to language model training and [36:10] we're going to start by defining the loss function. For any deep learning model [36:17] you need to have a loss function that will help you update the weights of the [36:21] model based on you know how far off it is from completing the objective and so
- **页后语境**：[36:42] this whole time. [36:43] And so we have, if you remember, [36:45] we have the class is about, [36:47] we have all of these probabilities of the next token [36:51] that we can model here. [36:52] And we look at our training data, [36:54] and we said the class was about how agents work.

### P95 — class · was

页面图：`slides/p095.png`（本地）｜飞书图文版 P095

> 讲义文字（节选）：CS329Z: Engineering AI Agents class was about The to as the a two “ time three getting how

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents class was about The to as the a two “ time three getting how

### P96 — about · to

页面图：`slides/p096.png`（本地）｜飞书图文版 P096

> 讲义文字（节选）：CS329Z: Engineering AI Agents about to as the a two “ time three getting how 0.3171  0.0491  0.036  0.033  0.0147  0.0124 0.0101 0.01  0.0091  0.0081  The class was about  how agents work…

**出现 1 · 36:56–37:02**（置信距离 2）

- **本页讲解**：[36:54] and we said the class was about how agents work. [36:58] So how is the actual ground truth next token? [37:01] And that was one of the things that our model
- **页前语境**：[36:40] because I've been using that as our token sequence [36:42] this whole time. [36:43] And so we have, if you remember, [36:45] we have the class is about, [36:47] we have all of these probabilities of the next token [36:51] that we can model here. [36:52] And we look at our training data,
- **页后语境**：[37:03] gave some probability mass to. [37:06] So that's good, it was like one of the top things. [37:09] And what we'll do for our loss function [37:11] is we're going to take the negative log

### P97 — about · to

页面图：`slides/p097.png`（本地）｜飞书图文版 P097

> 讲义文字（节选）：CS329Z: Engineering AI Agents about to as the a two “ time three getting how 0.3171  0.0491  0.036  0.033  0.0147  0.0124 0.0101 0.01  0.0091  0.0081  The class was about  how agents work…

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents about to as the a two “ time three getting how 0.3171  0.0491  0.036  0.033  0.0147  0.0124 0.0101 0.01  0.0091  0.0081  The class was about  how agen

### P98 — about · how

页面图：`slides/p098.png`（本地）｜飞书图文版 P098

> 讲义文字（节选）：CS329Z: Engineering AI Agents about how 0.0124 The class was about  how agents work…

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents about how 0.0124 The class was about  how agents work…

### P99 — about · how

页面图：`slides/p099.png`（本地）｜飞书图文版 P099

> 讲义文字（节选）：CS329Z: Engineering AI Agents about how 0.0124 The class was about  how agents work… Loss = - log(0.0124) =1.907

**出现 1 · 37:12–37:32**（置信距离 4）

- **本页讲解**：[37:11] is we're going to take the negative log [37:15] of the probability there from the model [37:18] and say that that is our score that we're assigning. [37:21] So the model, if it had given a higher probability to this, [37:25] it would have scored a lower loss, [37:27] which is good, you want to have a lower loss. [37:31] And so what we'll do is this is called the cross-entropy loss.
- **页前语境**：[37:01] And that was one of the things that our model [37:03] gave some probability mass to. [37:06] So that's good, it was like one of the top things. [37:09] And what we'll do for our loss function
- **页后语境**：[37:35] It's basically for every token in your vocabulary, [37:38] you're going to take this sort of like indicator where this is a one [37:42] when the token is in the data, or sorry, [37:45] when the token is the next token that you should have predicted. [37:47] It's a zero when it is not the token that you should have predicted.

### P100 — Cross Entropy Loss

页面图：`slides/p100.png`（本地）｜飞书图文版 P100

> 讲义文字（节选）：CS329Z: Engineering AI Agents Cross Entropy Loss For every token in  the vocabulary 1 when this is the  token in the data  0 when this is not the  token in the data log probability of that  token

**出现 1 · 37:50–37:56**（置信距离 7）

- **本页讲解**：[37:47] It's a zero when it is not the token that you should have predicted. [37:50] And then we'll just take the log of the probability [37:53] of what the model generated for that token, [37:54] And we can use that to train the model.
- **页前语境**：[37:31] And so what we'll do is this is called the cross-entropy loss. [37:35] It's basically for every token in your vocabulary, [37:38] you're going to take this sort of like indicator where this is a one [37:42] when the token is in the data, or sorry, [37:45] when the token is the next token that you should have predicted.
- **页后语境**：（无）

### P101 — Pretraining

页面图：`slides/p101.png`（本地）｜飞书图文版 P101

> 讲义文字（节选）：CS329Z: Engineering AI Agents Pretraining

**出现 1 · 37:56–38:04**（置信距离 2）

- **本页讲解**：[37:54] And we can use that to train the model. [37:58] So that's just a quick summary of what the loss function is. [38:03] Any questions?
- **页前语境**：（无）
- **页后语境**：[38:06] Excellent. [38:07] Then we'll talk about pre-training. [38:09] And this is all going to be a bit at a higher level. [38:11] So you can take a breather, because I [38:13] know the attention was very, very deep. [38:15] And then we're going to be just talking at a high level. [38:17] So pre-training, the way that we process our data

### P102 — Data · HTML

页面图：`slides/p102.png`（本地）｜飞书图文版 P102

> 讲义文字（节选）：CS329Z: Engineering AI Agents Data HTML Text  Extraction Deduplication Lang ID Final Training  Data Rule-Based  Filters Quality  Filters

**出现 1 · 38:18–39:24**（置信距离 6）

- **本页讲解**：[38:17] So pre-training, the way that we process our data [38:21] is, in a lot of ways, we get data from the internet. [38:25] So we start with these HTML files that [38:28] are taken from these web scrapes, these crawls [38:31] of the internet. [38:32] And we extract the text from them using [38:34] rule-based extraction tools that will turn it [38:37] from the raw HTML that has to be rendered by a browser [38:42] into just plain text. [38:44] These are things like Resilipar's Trafalatura. [38:46] There's a bunch of tools for this. [38:48] You'll run a language ID on it, depending …（另有 15 句）
- **页前语境**：[38:03] Any questions? [38:06] Excellent. [38:07] Then we'll talk about pre-training. [38:09] And this is all going to be a bit at a higher level. [38:11] So you can take a breather, because I [38:13] know the attention was very, very deep. [38:15] And then we're going to be just talking at a high level.
- **页后语境**：[39:25] And then you produce your final training data. [39:26] So an example of this is like DCLM is an open source [39:30] effort to train model, or to produce the highest quality [39:33] training data that they possibly can. [39:35] And they've made it like a competition. [39:37] And so you can see how they actually filter out their data. [39:40] So we have the common crawl. [39:42] Maybe I should do this with my mouse, just so it's easier

### P103 — Data · In Search of the

页面图：`slides/p103.png`（本地）｜飞书图文版 P103

> 讲义文字（节选）：CS329Z: Engineering AI Agents Data Image Credit: DataComp-LM: In Search of the  Next Generation of Training Sets for Language  Models. arXiv:2406.11794.

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Data Image Credit: DataComp-LM: In Search of the  Next Generation of Training Sets for Language  Models. arXiv:2406.11794.

### P104 — Data · A 133 Billion-

页面图：`slides/p104.png`（本地）｜飞书图文版 P104

> 讲义文字（节选）：CS329Z: Engineering AI Agents Data Image Credit: Nemotron-CC-Math: A 133 Billion- Token-Scale High Quality Math Pretraining  Dataset. arXiv:2508.15096

**出现 1 · 40:28–40:50**（置信距离 3）

- **本页讲解**：[40:26] And then this is another example of a data set. [40:32] So this one was math-focused, and so they [40:34] applied additional math filters and stuff like that. [40:37] But you can see, generally, these sequences [40:38] look very similar. [40:39] It's like you take the raw data, you filter it, [40:42] you turn it into text, and then you [40:44] deduplicate and decontaminate, and you end up [40:47] with a nice distribution of text [40:48] based on what you're trying to get.
- **页前语境**：[40:04] And finally, they keep 1.4% of the content that they process. [40:08] And that's what they'll train on. [40:10] Yeah? [40:10] Is this the file that they feed into the model or? [40:14] Basically, yeah. [40:16] It's the actual like, when you write the code, [40:19] you can manipulate it as you want. [40:21] But it is just text, yeah, yeah. [40:25] Yeah, I mean, you have to tokenize it.
- **页后语境**：[40:50] And so I pulled some examples of data from DCLM, [40:53] so you can get a sense that the data that models are [40:55] training on is a little wacky sometimes and like kind of you know there's some [41:00] quirks to the data so this is like I randomly pulled these documents but [41:05] this looks like some sort of anime about hacking that somebody wants to find so [41:09] it's some forum so the model would be trained to predict the tokens here we

### P105 — AnimeSuki Forum (

页面图：`slides/p105.png`（本地）｜飞书图文版 P105

> 讲义文字（节选）：CS329Z: Engineering AI Agents AnimeSuki Forum (  -   Suggestions (  -   -   trying something new (  tedybearsoka 2013-06-27 00:21  trying something new  anybody know of a hacking anime. ide like it to involve a person who is a legendary hacker or  something like that.the only other thing is can the 

**出现 1 · 41:20–41:32**（置信距离 3）

- **本页讲解**：[41:18] the start of an article about about that we have this is like a programming [41:24] thing, so some EOShift function in assembly language. [41:27] And it just happens to be on the internet that there's [41:29] documentation for this. [41:31] So you can see this is after extensive filtering.
- **页前语境**：[40:55] training on is a little wacky sometimes and like kind of you know there's some [41:00] quirks to the data so this is like I randomly pulled these documents but [41:05] this looks like some sort of anime about hacking that somebody wants to find so [41:09] it's some forum so the model would be trained to predict the tokens here we [41:13] have something about like the Culinary Institute of America and this is like
- **页后语境**：[41:34] This is the type of data that you end up [41:35] training the model on. [41:36] It's very, very disparate topics to try to get the [41:40] model to have a broad knowledge. [41:42] And so then if you look in the middle here, this is

### P106 — Data · Pile: An 800GB Dataset of Diverse

页面图：`slides/p106.png`（本地）｜飞书图文版 P106

> 讲义文字（节选）：CS329Z: Engineering AI Agents Data Image Credit: The Pile: An 800GB Dataset of Diverse  Text for Language Modeling. arXiv: 2101.00027

**出现 1 · 41:44–42:04**（置信距离 7）

- **本页讲解**：[41:42] And so then if you look in the middle here, this is [41:45] the internet. [41:46] But this is a data set that was publicly [41:49] released called the PIL. [41:51] And so they also pull from academic sources, dialogue, [41:55] miscellaneous things. [41:57] There was, I think, some books included in this originally. [42:00] but they may have been removed for copyright. [42:04] But essentially, you'll collect other sources
- **页前语境**：[41:31] So you can see this is after extensive filtering. [41:34] This is the type of data that you end up [41:35] training the model on. [41:36] It's very, very disparate topics to try to get the [41:40] model to have a broad knowledge.
- **页后语境**：[42:07] besides the internet. [42:08] And then what you have to do is mix them together. [42:10] I think it's, in the interest of time, [42:12] not worth talking too in-depth about this. [42:14] But basically, the idea is that you train a bunch of really

### P107 — Data Mixing

页面图：`slides/p107.png`（本地）｜飞书图文版 P107

> 讲义文字（节选）：CS329Z: Engineering AI Agents Data Mixing Image Credit: Olmix: A Framework for Data  MixingThroughout LM Development | arxiv 2602.12237

**出现 1 · 42:16–42:26**（置信距离 7）

- **本页讲解**：[42:14] But basically, the idea is that you train a bunch of really [42:17] small models, or you have to have some sort of proxy [42:19] to predict, is this distribution of data [42:21] actually useful for what I care about? [42:24] And then you optimize the mixture. [42:25] So you say, OK, I want 30% of my content
- **页前语境**：[42:04] But essentially, you'll collect other sources [42:07] besides the internet. [42:08] And then what you have to do is mix them together. [42:10] I think it's, in the interest of time, [42:12] not worth talking too in-depth about this.
- **页后语境**：[42:27] to come from the internet. [42:28] I want 20% to come from GitHub. [42:30] So you set those weights. [42:33] And then we go on to mid-training, which [42:36] is where you change your data mix to be focused more

### P108 — Midtraining

页面图：`slides/p108.png`（本地）｜飞书图文版 P108

> 讲义文字（节选）：CS329Z: Engineering AI Agents Midtraining Engineering

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Midtraining Engineering

### P109 — Engineering · Change your data mix to be focused more

页面图：`slides/p109.png`（本地）｜飞书图文版 P109

> 讲义文字（节选）：CS329Z: Engineering AI Agents Engineering Change your data mix to be focused more  on your target domains (math, code, etc) Image Credit: Curating 25 Trillion Tokens for LLM  Pretraining | https://openathena.ai

**出现 1 · 42:36–43:04**（置信距离 5）

- **本页讲解**：[42:36] is where you change your data mix to be focused more [42:38] on your target domains. [42:40] So this is an example from Marin, which [42:42] is this open language modeling effort. [42:44] They're training their model in the open right now. [42:46] And you can see they've got two data mixes here. [42:48] They've got their pre-training mix and their cool down mix. [42:51] And you can see the weights that they [42:52] put on everything changes. [42:54] So the quality, they put a little bit more weight [42:57] on business software in the cool down phase of training [43:02] than what they had put on during pre-training.
- **页前语境**：[42:25] So you say, OK, I want 30% of my content [42:27] to come from the internet. [42:28] I want 20% to come from GitHub. [42:30] So you set those weights. [42:33] And then we go on to mid-training, which
- **页后语境**：（无）

### P110 — Engineering · Finetuner's Fallacy: When to

页面图：`slides/p110.png`（本地）｜飞书图文版 P110

> 讲义文字（节选）：CS329Z: Engineering AI Agents Engineering Image Credit: The Finetuner's Fallacy: When to  Pretrain with Your Finetuning Data.  arxiv 2603.16177 Mixing in more of your target domain data  into “pretraining” tends to help

**出现 1 · 43:04–43:40**（置信距离 5）

- **本页讲解**：[43:02] than what they had put on during pre-training. [43:05] And there's just some evidence in the literature [43:07] that mixing in more of your target domain data [43:10] during pre-training, mid-training, tends to help. [43:12] So what this is showing here is when [43:15] you have a specialized domain like math or something [43:18] that you want to make your model especially good at, [43:21] if you mix it into the pre-training data [43:24] and then you fine tune on this data later, [43:27] then your domain test loss, which is like math test loss, [43:30] will get better with the specialized model. [43:33] But interestingly, after you do this fine tuning, …（另有 2 句）
- **页前语境**：（无）
- **页后语境**：[43:40] going to fine tune your model for, [43:42] you mix a little bit of that into the pre-training data. [43:45] And then the kind of intuition for this [43:47] is that you're mid-training, so eventually you [43:50] want to have the model be good at doing specifically [43:54] responding to queries or doing agentic tasks or things [43:57] that nature. So that is the like theta target where you want to get to, but mid

### P111 — Engineering · Bridges Pretraining and

页面图：`slides/p111.png`（本地）｜飞书图文版 P111

> 讲义文字（节选）：CS329Z: Engineering AI Agents Engineering Image Credit: Midtraining Bridges Pretraining and  Posttraining Distributions.  arxiv 2510.14865

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Engineering Image Credit: Midtraining Bridges Pretraining and  Posttraining Distributions.  arxiv 2510.14865

### P112 — Posttraining

页面图：`slides/p112.png`（本地）｜飞书图文版 P112

> 讲义文字（节选）：CS329Z: Engineering AI Agents Posttraining

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Posttraining

### P113 — Instruction Finetuning

页面图：`slides/p113.png`（本地）｜飞书图文版 P113

> 讲义文字（节选）：CS329Z: Engineering AI Agents Instruction Finetuning Image Credit: Scaling Instruction-Finetuned  Language Models.  arxiv 2210.11416

**出现 1 · 44:10–44:42**（置信距离 0）

- **本页讲解**：[44:08] about post training. So post training comes from a couple of things that we [44:13] do for post training. So one is instruction fine-tuning, which is still [44:17] important and relevant today where we basically give models an instruction. So [44:23] So this is also called supervised fine tuning [44:27] as a part of the phase of training, where we'll say, [44:30] please answer the following question. [44:32] What's the boiling point of nitrogen? [44:33] And we have the answer. [44:34] And we have it in a nicely written thing [44:37] that we want the language model to actually say. [44:39] And we're going to just update the model to speak more [44:41] like this chat assistant and stuff like that.
- **页前语境**：[43:47] is that you're mid-training, so eventually you [43:50] want to have the model be good at doing specifically [43:54] responding to queries or doing agentic tasks or things [43:57] that nature. So that is the like theta target where you want to get to, but mid [44:03] training can kind of be a way to bridge bridge that gap. And then I will talk
- **页后语境**：[44:43] So this is very focused data, nothing [44:45] like how we had on the internet where we're going [44:47] to throw everything at the model. [44:48] This is very specifically tuned to how we want the model [44:51] to actually behave.

### P114 — Learning from Human Preferences

页面图：`slides/p114.png`（本地）｜飞书图文版 P114

> 讲义文字（节选）：CS329Z: Engineering AI Agents Learning from Human Preferences Image Credit: Training language models to follow  instructions with human feedback.  arxiv 2203.02155

**出现 1 · 44:52–45:34**（置信距离 3）

- **本页讲解**：[44:51] to actually behave. [44:53] We'll also do some learning from human preferences. [44:55] So the idea here is this is from the original [44:59] like instruction. [45:00] EBT paper behind Chats EBT eventually. [45:04] The idea was you have a prompt where somebody writes a response [45:11] and then you SFT on that. [45:12] So that's what I was talking about in the prior slide. [45:14] Then what you do is you have a prompt [45:16] and you generate a bunch of responses. [45:18] And you ask people, which ones do you like? [45:20] Which ones do you not like? …（另有 7 句）
- **页前语境**：[44:41] like this chat assistant and stuff like that. [44:43] So this is very focused data, nothing [44:45] like how we had on the internet where we're going [44:47] to throw everything at the model. [44:48] This is very specifically tuned to how we want the model
- **页后语境**：[45:36] For one, human annotations are unreliable. [45:39] So I've done some studies on personalization, for instance. [45:41] And you'll ask somebody, which response do you like better? [45:43] This one or this one? [45:44] And then they'll tell you, oh, I like this one. [45:47] It was a bit more styled in a way that I really liked. [45:51] And you can ask them a few weeks later, the same thing.

### P115 — Problems with Human Feedback

页面图：`slides/p115.png`（本地）｜飞书图文版 P115

> 讲义文字（节选）：CS329Z: Engineering AI Agents Problems with Human Feedback Slide inspiration: CS329X • Human annotators can be unreliable  • Everyone has different preferences  • Leads to bad incentives for model optimization (sycophancy,  authoritativeness)  • The data itself can be sourced unethically

**出现 1 · 46:04–46:30**（置信距离 5）

- **本页讲解**：[46:04] Everyone also has different preferences. [46:06] So it's also when you say we're RL-ing on human [46:10] preferences, what does that actually mean? [46:12] It can lead to bad incentives for model optimization. [46:15] For example, people like it when the model says good [46:18] things about them. [46:18] And so the models can become kind of sycophantic. [46:22] And also, originally, the data could have been [46:26] source kind of unethically. [46:27] And there's still some questions about the data [46:30] sourcing, but definitely there were annotators in very low
- **页前语境**：[45:43] This one or this one? [45:44] And then they'll tell you, oh, I like this one. [45:47] It was a bit more styled in a way that I really liked. [45:51] And you can ask them a few weeks later, the same thing. [45:55] Like, which one do you like better? [45:56] And they're like, oh, I like the other one. [45:57] It was a bit more to the point. [45:59] So it's like people's preferences are not [46:01] consistent, and so this is tricky.
- **页后语境**：[46:33] income areas being paid to look at really nasty data, not [46:37] very much money. [46:38] So there was a lot of that going on. [46:40] And even today, the working hours of some of these data [46:42] workers are not great. [46:44] So it is important to think about the considerations of [46:48] the human feedback here.

### P116 — Reinforcement Learning with Verifiable

页面图：`slides/p116.png`（本地）｜飞书图文版 P116

> 讲义文字（节选）：CS329Z: Engineering AI Agents Reinforcement Learning with Verifiable  Rewards (RLVR) • Make the reward verifiable  • Great for math and code!  • Need to be careful about the verifier  design Verifiable Rewards - Unit Tests  - Lean Proof  - Exact Match  - System state  - … Image Credit: DeepSeekMath:

**出现 1 · 46:50–47:26**（置信距离 1）

- **本页讲解**：[46:48] the human feedback here. [46:50] So one thing we can do otherwise is reinforcement [46:54] learning with verifiable rewards. [46:56] And instead of having the reward model be trying to [47:00] predict what humans like or don't like, we can actually [47:03] rely on things that we can have a ground truth of, is [47:05] this correct or not? [47:07] And so we can make the reward verifiable, which is really [47:11] great for math and code, for instance, because we can [47:13] check, was the answer correct? [47:16] And then you apply your reward based on, did you pass [47:19] these test cases in the code when I generate an answer? …（另有 2 句）
- **页前语境**：[46:30] sourcing, but definitely there were annotators in very low [46:33] income areas being paid to look at really nasty data, not [46:37] very much money. [46:38] So there was a lot of that going on. [46:40] And even today, the working hours of some of these data [46:42] workers are not great. [46:44] So it is important to think about the considerations of
- **页后语境**：[47:27] can do this reinforcement learning to make the models better. [47:32] And then I wanted to talk about agent-specific training [47:35] a little bit.

### P117 — Agent-Specific Training (E.g. SWE-Smith)

页面图：`slides/p117.png`（本地）｜飞书图文版 P117

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agent-Specific Training (E.g. SWE-Smith) Image Credit: SWE-smith: Scaling Data for Software  Engineering Agents | arxiv 2504.21798

**出现 1 · 47:36–48:14**（置信距离 3）

- **本页讲解**：[47:35] a little bit. [47:37] So one thing that we can do is try to get coding-specific tasks. [47:41] And so what they did in this paper, this is just an example. [47:43] There's many papers like this. [47:45] But they will take GitHub repositories [47:49] and have an existing agent turn this into, [47:52] try to install the repo and see if they can get it working. [47:55] And if it can, then they'll make a Docker image out of this [47:57] repo, and they'll procedurally generate. [48:00] bugs in the repo. [48:01] So they'll reverse a PR using a language model, say, [48:04] undo all the changes here. …（另有 3 句）
- **页前语境**：[47:25] And so that is another way that we [47:27] can do this reinforcement learning to make the models better. [47:32] And then I wanted to talk about agent-specific training
- **页后语境**：[48:16] oh, please solve this task. [48:18] And if it passes all of the test cases [48:20] when it solves the task, then we [48:22] can say that the model was successful here. [48:24] And we can just train on a bunch of the synthetically [48:26] generated environment. [48:28] So this paper showed that they were able to get a QEN 2.5,

### P118 — SWE-Smith

页面图：`slides/p118.png`（本地）｜飞书图文版 P118

> 讲义文字（节选）：CS329Z: Engineering AI Agents SWE-Smith Image Credit: SWE-smith: Scaling Data for Software  Engineering Agents | arxiv 2504.21798

**出现 1 · 48:30–48:58**（置信距离 1）

- **本页讲解**：[48:28] So this paper showed that they were able to get a QEN 2.5, [48:33] like 32B model, up to like 40% on this sweetbench verified [48:37] task, where I think it started off around like 9% or something [48:41] like that. [48:41] So just by doing the synthetic data where you're generating [48:44] all of these things in the repository, introducing bugs, [48:48] and then training on the solutions. [48:51] So that's, and it can be the model itself that's [48:54] generating the solutions, and you're just [48:56] checking them against the test cases. [48:57] So that is all I wanted to talk about for training.
- **页前语境**：[48:13] And then they generate a description of, [48:16] oh, please solve this task. [48:18] And if it passes all of the test cases [48:20] when it solves the task, then we [48:22] can say that the model was successful here. [48:24] And we can just train on a bunch of the synthetically [48:26] generated environment.
- **页后语境**：[49:00] I think we have about a half hour left, which is good, [49:02] because I have a good amount of content [49:05] for inference and LLMs for agents. [49:07] So any questions though, before I move on, [49:10] about like how we train large language models to be agents? [49:15] Yes. [49:16] For training for model queries in past kind of last days

### P119 — LLM Inference

页面图：`slides/p119.png`（本地）｜飞书图文版 P119

> 讲义文字（节选）：CS329Z: Engineering AI Agents LLM Inference Language Models? Architecture Training Inference LLMs for Agents

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents LLM Inference Language Models? Architecture Training Inference LLMs for Agents

### P120 — Prefill and Decode

页面图：`slides/p120.png`（本地）｜飞书图文版 P120

> 讲义文字（节选）：CS329Z: Engineering AI Agents Prefill and Decode

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Prefill and Decode

### P121 — GPUs

页面图：`slides/p121.png`（本地）｜飞书图文版 P121

> 讲义文字（节选）：CS329Z: Engineering AI Agents GPUs Image Credit: https://developer.nvidia.com/blog/cuda- refresher-reviewing-the-origins-of-gpu-computing/

**出现 1 · 53:26–53:46**（置信距离 4）

- **本页讲解**：[53:26] But in a GPU, we actually care way more about massive amounts [53:30] of computing power and less about the control [53:34] and being able to branch. [53:36] So what we actually care about is just maximize, maximize, [53:40] maximize the amount of compute power. [53:43] And then we just want to throw a bunch of parallel operations [53:46] at it.
- **页前语境**：[53:04] With a CPU, if you've taken some intro CS classes, [53:10] you'll know that they have arithmetic logic units [53:12] that you will use. [53:14] And you'll dispatch instructions to the arithmetic logic units. [53:17] And they'll follow those instructions. [53:19] And then mainly, you're processing. [53:22] and you have the central processor is dispatching to the ALUs.
- **页后语境**：（无）

### P122 — Roofline Performance Model

页面图：`slides/p122.png`（本地）｜飞书图文版 P122

> 讲义文字（节选）：CS329Z: Engineering AI Agents Roofline Performance Model Image Credit: https://docs.nersc.gov/tools/ performance/roofline/

**出现 1 · 53:46–54:20**（置信距离 8）

- **本页讲解**：[53:46] at it. [53:47] So there's this roofline performance model. [53:49] And the idea here is peak flops per second is the absolute maximum that your chip is [53:56] able to handle in terms of how much compute that you're processing. [54:00] at any given time. [54:01] So flops is floating point operations. [54:03] And so flops per second, we're looking at how many [54:08] multiplications can I do in a second. [54:11] And then what we have is bandwidth [54:14] gigabytes per second. [54:15] And so this is about data transfer. [54:17] Because to actually run something on the GPU, you need …（另有 1 句）
- **页前语境**：（无）
- **页后语境**：[54:21] So if I need to pulse my KV cache from a different part of [54:30] memory and stuff, like this is how much it takes to move the data onto the GPU. [54:35] And so when we have fewer gigabytes per second getting to the GPU than it can actually process,

**出现 2 · 54:50–55:00**（置信距离 8）

- **本页讲解**：[54:50] memory into the GPU. [54:52] When we are above that point, now we're bound by compute and the thing that's bottlenecking [54:56] us is like how powerful is the chip? [54:59] So this is important, because prefill and decode will actually
- **页前语境**：[54:30] memory and stuff, like this is how much it takes to move the data onto the GPU. [54:35] And so when we have fewer gigabytes per second getting to the GPU than it can actually process, [54:44] we are bound by memory and it's about how much time it takes to actually transfer the
- **页后语境**：（无）

### P123 — Prefill and Decode

页面图：`slides/p123.png`（本地）｜飞书图文版 P123

> 讲义文字（节选）：CS329Z: Engineering AI Agents Prefill and Decode Image Credit: https://huggingface.co/blog/tngtech/llm- performance-prefill-decode-concurrent-requests

**出现 1 · 55:00–55:14**（置信距离 4）

- **本页讲解**：[54:59] So this is important, because prefill and decode will actually [55:02] be bottlenecked in different ways. [55:04] So prefill is kind of what I showed you before. [55:09] So we're going to process the entire sequence at the same [55:12] time, so you can imagine this is like I have my whole prompt.
- **页前语境**：（无）
- **页后语境**：（无）

### P124 — )= · Prefill

页面图：`slides/p124.png`（本地）｜飞书图文版 P124

> 讲义文字（节选）：CS329Z: Engineering AI Agents )= Prefill was class about The … … … … + … + … + … + … … … … Layer Norm( ) WQ WK WV Q V K T … + + + WO … … … … X X ÷ … + Softmax( + … … … …

**出现 1 · 55:14–55:42**（置信距离 3）

- **本页讲解**：[55:12] time, so you can imagine this is like I have my whole prompt. [55:15] I say this is still sort of next token prediction on the [55:20] same sequence, but like you can imagine, I send my prompt [55:22] off to chatgbt, I say help me with revising my essay. [55:25] I paste my essay in. [55:26] Well, I have all of those tokens already ready to go. [55:29] So I can process them all in one forward pass here. [55:32] And that will get me to be quite compute bound, because [55:36] there's a lot of matrix multiplications happening. [55:38] But when chatTBT has determined it's ready to [55:41] respond and it's processed all this, now we care about the
- **页前语境**：（无）
- **页后语境**：（无）

### P125 — )= · The

页面图：`slides/p125.png`（本地）｜飞书图文版 P125

> 讲义文字（节选）：CS329Z: Engineering AI Agents )= The … + … Layer Norm( ) WQ WK WV Q V K T … + + + WO … X X ÷ … + Softmax( + … Decode

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents )= The … + … Layer Norm( ) WQ WK WV Q V K T … + + + WO … X X ÷ … + Softmax( + … Decode

### P126 — )= · The

页面图：`slides/p126.png`（本地）｜飞书图文版 P126

> 讲义文字（节选）：CS329Z: Engineering AI Agents )= The … + … Layer Norm( ) WQ WK WV Q V K T … + + + WO X X ÷ … + Softmax( + Clear  Unimportant  Memory Decode

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents )= The … + … Layer Norm( ) WQ WK WV Q V K T … + + + WO X X ÷ … + Softmax( + Clear  Unimportant  Memory Decode

### P127 — )= · class

页面图：`slides/p127.png`（本地）｜飞书图文版 P127

> 讲义文字（节选）：CS329Z: Engineering AI Agents )= class The … … + … + … … Layer Norm( ) WQ WK WV Q V K T … + + + WO … X X ÷ … + Softmax( + … Decode

**出现 1 · 56:18–56:24**（置信距离 5）

- **本页讲解**：[56:15] really besides the K activations and the V activations. [56:19] And then we have our next token. [56:20] So we fill in the second row for everything here. [56:24] And then we clear everything out.
- **页前语境**：（无）
- **页后语境**：[56:25] And we fill in the next one, and we fill in the next one. [56:28] And what you'll notice here is everything

### P128 — )= · The

页面图：`slides/p128.png`（本地）｜飞书图文版 P128

> 讲义文字（节选）：CS329Z: Engineering AI Agents )= The … + … Layer Norm( ) WQ WK WV Q V K T … + + + WO X X ÷ … + Softmax( + Clear  Unimportant  Memory class … … + … Decode

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents )= The … + … Layer Norm( ) WQ WK WV Q V K T … + + + WO X X ÷ … + Softmax( + Clear  Unimportant  Memory class … … + … Decode

### P129 — )= · was

页面图：`slides/p129.png`（本地）｜飞书图文版 P129

> 讲义文字（节选）：CS329Z: Engineering AI Agents )= was class The … … … + … + … + … … … Layer Norm( ) WQ WK WV Q V K T … + + + WO … X X ÷ … + Softmax( + … Decode

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents )= was class The … … … + … + … + … … … Layer Norm( ) WQ WK WV Q V K T … + + + WO … X X ÷ … + Softmax( + … Decode

### P130 — )= · The

页面图：`slides/p130.png`（本地）｜飞书图文版 P130

> 讲义文字（节选）：CS329Z: Engineering AI Agents )= The … + … Layer Norm( ) WQ WK WV Q V K T … + + + WO X X ÷ … + Softmax( + Clear  Unimportant  Memory class … … + … was … … + … Decode

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents )= The … + … Layer Norm( ) WQ WK WV Q V K T … + + + WO X X ÷ … + Softmax( + Clear  Unimportant  Memory class … … + … was … … + … Decode

### P131 — )= · was

页面图：`slides/p131.png`（本地）｜飞书图文版 P131

> 讲义文字（节选）：CS329Z: Engineering AI Agents )= was class about The … … … … + … + … + … + … … … … Layer Norm( ) WQ WK WV Q V K T … + + + WO … X X ÷ … + Softmax( + … Decode

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents )= was class about The … … … … + … + … + … + … … … … Layer Norm( ) WQ WK WV Q V K T … + + + WO … X X ÷ … + Softmax( + … Decode

### P132 — )= · The

页面图：`slides/p132.png`（本地）｜飞书图文版 P132

> 讲义文字（节选）：CS329Z: Engineering AI Agents )= The … + … Layer Norm( ) WQ WK WV Q V K T … + + + WO X X ÷ … + Softmax( + Clear  Unimportant  Memory was class about The … … … … + … + … + … … … Decode

**出现 1 · 56:28–56:38**（置信距离 4）

- **本页讲解**：[56:28] And what you'll notice here is everything [56:30] is clearing out for the most part, except for we always [56:34] need these full K and V activations [56:37] to generate the next token.
- **页前语境**：[56:24] And then we clear everything out. [56:25] And we fill in the next one, and we fill in the next one.
- **页后语境**：（无）

### P133 — was · class

页面图：`slides/p133.png`（本地）｜飞书图文版 P133

> 讲义文字（节选）：CS329Z: Engineering AI Agents was class about The … … … … … + … + … + … … … … … + K T V KV Cache

**出现 1 · 56:38–56:46**（置信距离 6）

- **本页讲解**：[56:37] to generate the next token. [56:39] And so this is actually called the KV cache, which is important. [56:44] And we'll talk about managing the KV cache in a bit.
- **页前语境**：（无）
- **页后语境**：[56:47] But this is what grows in memory when we're doing [56:49] decode on a language model. [56:52] And so if we go back to this roofline performance model,

### P134 — Roofline Performance Model

页面图：`slides/p134.png`（本地）｜飞书图文版 P134

> 讲义文字（节选）：CS329Z: Engineering AI Agents Roofline Performance Model Image Credit: https://docs.nersc.gov/tools/ performance/roofline/   Prefill Decode

**出现 1 · 56:54–57:22**（置信距离 5）

- **本页讲解**：[56:52] And so if we go back to this roofline performance model, [56:55] I just talked about pre-fill and decode. [56:58] So pre-fill is compute bound because we're doing. [57:00] a ton of these matrix multiplications on not that much data, we just have to load the initial [57:04] weights in and the embeddings for the tokens, and then we can just process it. [57:11] But in the decode phase, now we're not actually saturating as much on what our actual maximum [57:18] performance could be, and so now we're back to being memory bound. [57:22] And so there's interesting ways that we can try to make the memory transfer more efficient
- **页前语境**：[56:44] And we'll talk about managing the KV cache in a bit. [56:47] But this is what grows in memory when we're doing [56:49] decode on a language model.
- **页后语境**：[57:25] and stuff like that. [57:26] But the metrics to care about are time to first token for pre-fill and time per output

### P135 — Metrics

页面图：`slides/p135.png`（本地）｜飞书图文版 P135

> 讲义文字（节选）：CS329Z: Engineering AI Agents Metrics Image Credit: https://docs.nersc.gov/tools/ performance/roofline/

**出现 1 · 57:28–57:34**（置信距离 8）

- **本页讲解**：[57:26] But the metrics to care about are time to first token for pre-fill and time per output [57:32] token for decode. [57:33] And so one thing that you can do to improve this, oh, I had a nicer version of this slide,
- **页前语境**：[57:22] And so there's interesting ways that we can try to make the memory transfer more efficient [57:25] and stuff like that.
- **页后语境**：（无）

### P136 — Speculative Decoding

页面图：`slides/p136.png`（本地）｜飞书图文版 P136

> 讲义文字（节选）：CS329Z: Engineering AI Agents Speculative Decoding Image Inspiration: Speed Up LLM Inference with  Speculative Decoding | medium.com a upon time Once Draft  Model Draft  Model Draft  Model Draft  Model time a there upon a upon time Once time a there upon Target Model

**出现 1 · 57:38–58:14**（置信距离 2）

- **本页讲解**：[57:33] And so one thing that you can do to improve this, oh, I had a nicer version of this slide, [57:40] is that you have speculative decoding. [57:43] So because what we'd like to do is be able to process a bunch of tokens at a time to [57:49] make us better saturate the amount of compute we have available, what we could do is have [57:54] a tiny model that we generate a bunch of tokens with. [57:57] And that is decode. [57:58] So this, you can see, is decode once upon a time there. [58:01] We've run the one token at a time decode. [58:04] And then we have our actual model that we care about as [58:07] our main model, our bigger model that we trust. [58:11] And we can actually process them all at the same time. [58:14] And so this is one of these ways.
- **页前语境**：（无）
- **页后语境**：[58:15] There's different tricks that you can use to try to get [58:18] more efficiency out of things. [58:19] But this is all sort of this philosophy I have of [58:23] We're peeling it back, because if you want to make things faster, [58:25] maybe you can use speculative decoding, for instance. [58:28] And that's a tool. [58:28] Yeah? [58:29] Should it be the work of the strong model? [58:33] Exactly. [58:34] So what we do is we run it the same way,

**出现 2 · 58:41–59:06**（文本对齐）

- **本页讲解**：[58:38] And then we'll see, depending on our decoding strategy, [58:41] let's say we were using greedy decoding, where [58:44] the most probable next, the thing that we always pick [58:50] is the thing that was most likely to be generated, [58:53] then we would check for all of these [58:54] was that actually the thing that would have been most likely [58:56] to be generated in that position? [58:59] And then you could reject. [59:01] If I rejected it at the A spot instead of there, [59:05] then I would have gone back to the draft model
- **页前语境**：[58:19] But this is all sort of this philosophy I have of [58:23] We're peeling it back, because if you want to make things faster, [58:25] maybe you can use speculative decoding, for instance. [58:28] And that's a tool. [58:28] Yeah? [58:29] Should it be the work of the strong model? [58:33] Exactly. [58:34] So what we do is we run it the same way, [58:36] and we get the log props for each of these things.
- **页后语境**：（无）

### P137 — Speculative Decoding

页面图：`slides/p137.png`（本地）｜飞书图文版 P137

> 讲义文字（节选）：CS329Z: Engineering AI Agents Speculative Decoding Image Credit: Accelerating Large Language Model  Decoding with Speculative Sampling | arxiv 2302.01318 Some domains are more  predictable than others

**出现 1 · 59:06–59:24**（文本对齐）

- **本页讲解**：[59:05] then I would have gone back to the draft model [59:06] and continued from there instead of. [59:08] So this is how we can speed things up, [59:11] because we reject it at a certain point in the decoding, [59:15] if that makes sense. [59:17] Any other questions? [59:20] Cool. [59:20] So speculative decoding, it leads to nice results here. [59:24] We can see that changing the number of draft tokens, which
- **页前语境**：（无）
- **页后语境**：[59:27] is how many things we generate with that smaller model, [59:30] allows us to improve the sampling time. [59:34] And we can see the acceptance rate between human eval [59:38] confusingly is a coding benchmark, [59:40] and xsum is a summarization benchmark. [59:43] So you can see that some domains are [59:44] more predictable because we actually accept more code

**出现 2 · 59:22–59:52**（置信距离 6）

- **本页讲解**：[59:20] So speculative decoding, it leads to nice results here. [59:24] We can see that changing the number of draft tokens, which [59:27] is how many things we generate with that smaller model, [59:30] allows us to improve the sampling time. [59:34] And we can see the acceptance rate between human eval [59:38] confusingly is a coding benchmark, [59:40] and xsum is a summarization benchmark. [59:43] So you can see that some domains are [59:44] more predictable because we actually accept more code [59:47] than we do like summarizations, [59:49] because maybe code is actually a more compressible and easy
- **页前语境**：[59:05] then I would have gone back to the draft model [59:06] and continued from there instead of. [59:08] So this is how we can speed things up, [59:11] because we reject it at a certain point in the decoding, [59:15] if that makes sense. [59:17] Any other questions? [59:20] Cool.
- **页后语境**：[59:52] to model thing. [59:55] So the last inference thing I want to talk about is inference [59:58] time scaling or test time scaling. [60:00] yelling. [60:00] and now we're getting back to reasoning models which was brought up earlier. [60:03] So the first thing is chain of thought prompting. [60:06] Uh, so this is kind of a class- it feels classic to me at this point technique, [60:11] where basically, uh, [60:12] you have your prompt and you want the model to reason about generating an answer.

### P138 — Inference Time Scaling (Test Time Scaling)

页面图：`slides/p138.png`（本地）｜飞书图文版 P138

> 讲义文字（节选）：CS329Z: Engineering AI Agents Inference Time Scaling (Test Time Scaling)

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Inference Time Scaling (Test Time Scaling)

### P139 — Chain of Thought

页面图：`slides/p139.png`（本地）｜飞书图文版 P139

> 讲义文字（节选）：CS329Z: Engineering AI Agents Chain of Thought Image Credit: Chain-of-Thought Prompting Elicits  Reasoning in Large Language Models | arxiv 2201.11903

**出现 1 · 60:20–60:42**（置信距离 1）

- **本页讲解**：[60:19] or you could also have like in the example here, [60:22] you do few shot where you put examples of reasoning in [60:25] the prompt and you want it to continue to reason. [60:28] And the difference is like here, the model had to just output directly, [60:32] whereas in the chain of thought setting, [60:34] the model generated its reasoning before and generating the answer. [60:38] And so this is a form of test time scaling or [60:40] inference time scaling because we're actually having
- **页前语境**：[60:00] yelling. [60:00] and now we're getting back to reasoning models which was brought up earlier. [60:03] So the first thing is chain of thought prompting. [60:06] Uh, so this is kind of a class- it feels classic to me at this point technique, [60:11] where basically, uh, [60:12] you have your prompt and you want the model to reason about generating an answer. [60:16] So at the time what people would do is either put like let's think step by step,
- **页后语境**：[60:42] the model spend more compute on the task at hand to solve it. [60:47] And so now we have reasoning LLMs which are trained to do this more than just prompted.

### P140 — Reasoning LLM

页面图：`slides/p140.png`（本地）｜飞书图文版 P140

> 讲义文字（节选）：CS329Z: Engineering AI Agents Reasoning LLM A jacket costs $80. The store raises  its price by 25%, then offers a 25%  discount on the new price.  What is the final price? After the 25% increase, the jacket  costs:  $80 × 1.25 = $100.  The 25% discount applies to that  new price:  $100 × 0.75 = $75.

**出现 1 · 60:50–61:18**（置信距离 3）

- **本页讲解**：[60:47] And so now we have reasoning LLMs which are trained to do this more than just prompted. [60:53] And so given a query such as this math problem, [60:57] maybe a traditional LM, even using chain of thought, [60:59] you know, would generate a little bit. [61:01] But a reasoning LM has been specifically [61:03] trained to reason at length. [61:05] And I'll talk about a little bit how this is done. [61:08] But you can see, like, this sequence of text [61:11] that's generated here has, like, mistakes where it's like, wait. [61:14] The cancellation would require both percentages. [61:16] So it can catch its own mistakes. [61:18] It can reflect.
- **页前语境**：[60:42] the model spend more compute on the task at hand to solve it.
- **页后语境**：[61:19] And this helps the model be better at the task. [61:21] But obviously, it's more expensive. [61:23] So this is why it's inference time scaling. [61:26] And I also get these aha moments where the model is reasoning

### P141 — Reasoning LLM

页面图：`slides/p141.png`（本地）｜飞书图文版 P141

> 讲义文字（节选）：CS329Z: Engineering AI Agents Reasoning LLM Image Credit: https://magazine.sebastianraschka.com/p/ controlling-reasoning-effort-in-llms

**出现 1 · 61:28–61:40**（置信距离 3）

- **本页讲解**：[61:26] And I also get these aha moments where the model is reasoning [61:31] and it's like, wait, that can't be right. [61:33] And so you can see this is going to lead to better solutions [61:35] because the model is less likely to commit to making [61:39] a mistake in its reasoning.
- **页前语境**：[61:18] It can reflect. [61:19] And this helps the model be better at the task. [61:21] But obviously, it's more expensive. [61:23] So this is why it's inference time scaling.
- **页后语境**：（无）

### P142 — gpt-6-sol-and-luna/

页面图：`slides/p142.png`（本地）｜飞书图文版 P142

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://openai.com/index/introducing- gpt-6-sol-and-luna/  Medium Max Low

**出现 1 · 61:40–62:06**（置信距离 2）

- **本页讲解**：[61:39] a mistake in its reasoning. [61:42] So to just make this a little more concrete, [61:44] if you see model releases today, you'll [61:46] often see these curves. [61:49] And what this is showing is cost per test on the x-axis [61:53] and score, but cost is really tokens. [61:56] So when we generate more tokens using different reasoning modes, [61:59] we can score better on these tasks. [62:01] In this case, it's agents last exam, [62:03] and this is from the GBT Astra release. [62:05] But this is another axis of scaling.
- **页前语境**：（无）
- **页后语境**：[62:08] And then the nice thing about inference scaling, [62:10] as opposed to weight parameter scaling and things like that, [62:12] is this is very much in the hands of the user. [62:14] You can say, I know this task is going to be really hard. [62:17] I'm willing to spend more on it and scale up [62:20] the amount of tokens that are spent on that task.

### P143 — Setting the Reasoning Level (GPT-OSS)

页面图：`slides/p143.png`（本地）｜飞书图文版 P143

> 讲义文字（节选）：CS329Z: Engineering AI Agents Setting the Reasoning Level (GPT-OSS) System Prompt Reasoning: low System Prompt Reasoning: medium System Prompt Reasoning: high User Prompt Solve this math problem...

**出现 1 · 62:22–62:36**（置信距离 0）

- **本页讲解**：[62:20] the amount of tokens that are spent on that task. [62:23] So this is kind of the way you set the reasoning level. [62:27] In GPT-OSS, for instance, you could actually [62:30] put it in the system prompt, and you say low, medium, high. [62:33] And it will generate more tokens for each of these. [62:35] And the way that this is actually done,
- **页前语境**：[62:05] But this is another axis of scaling. [62:08] And then the nice thing about inference scaling, [62:10] as opposed to weight parameter scaling and things like that, [62:12] is this is very much in the hands of the user. [62:14] You can say, I know this task is going to be really hard. [62:17] I'm willing to spend more on it and scale up
- **页后语境**：（无）

### P144 — Some ways it is done:

页面图：`slides/p144.png`（本地）｜飞书图文版 P144

> 讲义文字（节选）：CS329Z: Engineering AI Agents Some ways it is done: Inkling (Thinking Machines) Set Lambda higher for low effort  Set Lambda lower for high effort Kimi K3 (Moonshot) Reward = 1 for correct, 0 for wrong,  -1 for wrong and exceeds budget Student General Task  Teacher (High) General Task  Teacher (Med)

**出现 1 · 62:36–62:42**（置信距离 8）

- **本页讲解**：[62:35] And the way that this is actually done, [62:37] there are two models that I'll talk about here. [62:41] Thinking Machines has their Inkling model.
- **页前语境**：（无）
- **页后语境**：[62:43] And so remember, we were talking about these RL [62:45] with verifiable rewards, where you basically [62:47] put the model in a coding environment, [62:49] have it try to solve the task, and you can verify, [62:51] did it solve the coding test correctly or not, [62:53] what they'll do is they'll have a reward

**出现 2 · 62:54–64:00**（置信距离 7）

- **本页讲解**：[62:53] what they'll do is they'll have a reward [62:55] that they would have already given for the test, [62:57] and then based on if you would set the reasoning to low. [63:00] low, medium, or high, they penalize the number of tokens it took to solve the task differently. [63:05] And so that's how they encourage the model to learn that when I say low, you need to [63:09] generate less. [63:12] And then Kimi K3, what they do is they have a separate reward structure where they say [63:17] you get one point for being correct, you get zero points if you're wrong, and you actually [63:23] get negative one points if you're wrong and you exceed the budget. [63:27] So I guess you can think of the optimum here, [63:31] but it's, I guess, nice in a way that if you're [63:33] going to be right, OK, you can go over budget a little bit. …（另有 9 句）
- **页前语境**：[62:41] Thinking Machines has their Inkling model. [62:43] And so remember, we were talking about these RL [62:45] with verifiable rewards, where you basically [62:47] put the model in a coding environment, [62:49] have it try to solve the task, and you can verify, [62:51] did it solve the coding test correctly or not,
- **页后语境**：（无）

### P145 — Scaling with Repeated Sampling

页面图：`slides/p145.png`（本地）｜飞书图文版 P145

> 讲义文字（节选）：CS329Z: Engineering AI Agents Scaling with Repeated Sampling Image Credit: Large Language Monkeys: Scaling Inference  Compute with Repeated Sampling | arxiv 2407.21787

**出现 1 · 64:00–64:14**（置信距离 6）

- **本页讲解**：[63:55] into one student model, which is the Kimmy K3 model that they release. [64:00] So the other thing I was going to talk about briefly [64:03] is you can sample a bunch of times. [64:05] There's another inference time strategy. [64:07] Or if you have a hard verifier, you can check the answers. [64:10] So you can just generate a bunch. [64:12] And then you can say, OK, I found one that's correct.
- **页前语境**：（无）
- **页后语境**：（无）

### P146 — Scaling with Repeated Sampling

页面图：`slides/p146.png`（本地）｜飞书图文版 P146

> 讲义文字（节选）：CS329Z: Engineering AI Agents Scaling with Repeated Sampling Image Credit: Large Language Monkeys: Scaling Inference  Compute with Repeated Sampling | arxiv 2407.21787

**出现 1 · 64:14–64:26**（置信距离 6）

- **本页讲解**：[64:12] And then you can say, OK, I found one that's correct. [64:16] And then this leads to nice scaling properties [64:18] where you can see the number of samples scales with how many times [64:21] you can get the task right at least once, which is kind of intuitive. [64:25] But it's worth noting.
- **页前语境**：（无）
- **页后语境**：（无）

### P147 — What if you don’t have a verifier? Self-Consistency

页面图：`slides/p147.png`（本地）｜飞书图文版 P147

> 讲义文字（节选）：CS329Z: Engineering AI Agents What if you don’t have a verifier?  Self-Consistency Image Credit: Self-Consistency Improves Chain of Thought  Reasoning in Language Models | arxiv 2203.11171

**出现 1 · 64:26–64:50**（置信距离 1）

- **本页讲解**：[64:25] But it's worth noting. [64:27] And then what if you don't have a verifier and you want to do this? [64:31] Well, what you could do is actually generate the answer multiple times [64:35] and use the self-consistency as your verifier. [64:37] So what we have here is we had this model trying to solve a math problem. [64:43] It said the answer is $18, $26, $18 when we sampled it multiple times. [64:47] And we can say, well, it said $18 the most. [64:49] So that's the answer we'll go with.
- **页前语境**：（无）
- **页后语境**：（无）

### P148 — What if you don’t have a verifier? Self-Consistency

页面图：`slides/p148.png`（本地）｜飞书图文版 P148

> 讲义文字（节选）：CS329Z: Engineering AI Agents What if you don’t have a verifier?  Self-Consistency Image Credit: Self-Consistency Improves Chain of Thought  Reasoning in Language Models | arxiv 2203.11171

**出现 1 · 64:50–64:58**（置信距离 3）

- **本页讲解**：[64:49] So that's the answer we'll go with. [64:52] And then this also leads to some nice scaling properties [64:55] based on how many times you sample and stuff like that.
- **页前语境**：（无）
- **页后语境**：[64:58] All right, this is our last topic. [65:00] So any questions about inference? [65:02] Otherwise, I will talk about LLMs for agents, which is, I guess, [65:07] what you all came for. [65:09] So if you remember from lecture one, D had kind of motivated

### P149 — LLMs for Agents

页面图：`slides/p149.png`（本地）｜飞书图文版 P149

> 讲义文字（节选）：CS329Z: Engineering AI Agents LLMs for Agents Language Models? Architecture Training Inference LLMs for Agents

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents LLMs for Agents Language Models? Architecture Training Inference LLMs for Agents

### P150 — （图示页）

页面图：`slides/p150.png`（本地）｜飞书图文版 P150

> 讲义文字（节选）：CS329Z: Engineering AI Agents

**出现 1 · 65:10–65:24**（置信距离 5）

- **本页讲解**：[65:09] So if you remember from lecture one, D had kind of motivated [65:13] this agent architecture here. [65:16] And the idea, or what we've been talking about today is the LLM core. [65:20] So it's going to be worth talking about, [65:22] how do we structure things to pass it into this LLM core?
- **页前语境**：[64:55] based on how many times you sample and stuff like that. [64:58] All right, this is our last topic. [65:00] So any questions about inference? [65:02] Otherwise, I will talk about LLMs for agents, which is, I guess, [65:07] what you all came for.
- **页后语境**：[65:25] So first, I'm going to talk about structured input and output.

### P151 — Structured I/O

页面图：`slides/p151.png`（本地）｜飞书图文版 P151

> 讲义文字（节选）：CS329Z: Engineering AI Agents Structured I/O

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Structured I/O

### P152 — Motivating Structured I/O

页面图：`slides/p152.png`（本地）｜飞书图文版 P152

> 讲义文字（节选）：CS329Z: Engineering AI Agents Motivating Structured I/O Image Credit: https://bair.berkeley.edu/blog/2024/02/18/ compound-ai-systems/  Require a shared contract of how these system components will communicate.

**出现 1 · 65:28–65:40**（置信距离 1）

- **本页讲解**：[65:25] So first, I'm going to talk about structured input and output. [65:29] And so increasingly, models are being used in these compound systems [65:33] where we have to call them and call tools and all these things. [65:36] And so we actually need a shared contract for how these systems are [65:39] going to communicate.
- **页前语境**：[65:22] how do we structure things to pass it into this LLM core?
- **页后语境**：（无）

### P153 — Constrained Decoding

页面图：`slides/p153.png`（本地）｜飞书图文版 P153

> 讲义文字（节选）：CS329Z: Engineering AI Agents Constrained Decoding Force the language model to output to a particular structure Image Credit: SGLang: Efficient Execution of Structured  Language Model Programs | arxiv 2312.07104

**出现 1 · 65:40–66:22**（置信距离 2）

- **本页讲解**：[65:39] going to communicate. [65:41] And so one thing we can do is constrain decoding. [65:44] And so you can actually define, this is the output format that I want. [65:48] I need a JSON format. [65:49] And I need it to start with summary colon. [65:53] So I say, I'm going to be processing something, [65:55] and I need it to be in this particular format. [65:58] One thing, this comes from this library SG. [66:00] they can they actually produce a finite state machine for for decoding and what [66:05] they do is you can see normally what you'd have to do is have the language [66:10] model generate you'd have it generate the open like this is one token the [66:15] squiggly bricks and then the quote and then you process again and now it says …（另有 1 句）
- **页前语境**：（无）
- **页后语境**：[66:23] like if we know the output we forced the model to we could actually go to a [66:27] a finite state machine and only call the model when we don't know [66:31] deterministically what the next token needs to be. [66:33] And even if we have a branch, we could actually [66:36] limit the vocabulary to just those two tokens [66:40] and look at those tokens and stuff like that. [66:42] So we can actually force the model to respond a certain way.

### P154 — Constrained Decoding

页面图：`slides/p154.png`（本地）｜飞书图文版 P154

> 讲义文字（节选）：CS329Z: Engineering AI Agents Constrained Decoding Force the language model to output to a particular structure Image Credit: SGLang: Efficient Execution of Structured  Language Model Programs | arxiv 2312.07104 SGLang has Finite State Machines for decoding (among other optimizations)

**出现 1 · 66:46–67:00**（置信距离 0）

- **本页讲解**：[66:46] And this leads to actually way faster decoding as well, [66:50] which is a nice part. [66:52] The accuracy of outputting the format you care about is nice. [66:54] It's also nice that it's just way faster, [66:56] because we don't have to always call the language [66:58] model to output a token that we know what it should be.
- **页前语境**：[66:23] like if we know the output we forced the model to we could actually go to a [66:27] a finite state machine and only call the model when we don't know [66:31] deterministically what the next token needs to be. [66:33] And even if we have a branch, we could actually [66:36] limit the vocabulary to just those two tokens [66:40] and look at those tokens and stuff like that. [66:42] So we can actually force the model to respond a certain way.
- **页后语境**：（无）

### P155 — DSPy Signatures

页面图：`slides/p155.png`（本地）｜飞书图文版 P155

> 讲义文字（节选）：CS329Z: Engineering AI Agents DSPy Signatures Image Credit: https://dspy.ai/current/

**出现 1 · 67:00–67:44**（置信距离 7）

- **本页讲解**：[66:58] model to output a token that we know what it should be. [67:02] Another example is DSPI signatures. [67:04] So here I have this example where we've defined. [67:07] And I'm going to talk about DSPI when I come back to lecture [67:09] in a few weeks, I think next week. [67:12] And what we have is you can define inputs and outputs. [67:16] So you'll say, OK, I want to take as input a message, [67:21] and I want to produce a name, email, and intent. [67:25] And so I've defined it as input, output, output, and output here. [67:29] And then when I pass a message to the model where it's like, I'm Sarah. [67:34] Let's meet Thursday. [67:35] And she provides her email. …（另有 4 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P156 — DSPy Signatures: Peek inside

页面图：`slides/p156.png`（本地）｜飞书图文版 P156

> 讲义文字（节选）：CS329Z: Engineering AI Agents DSPy Signatures: Peek inside System Prompt  User Prompt  [[ ## message ## ]]  I'm Sarah(sarah@acme.co). Meet Thursday?  Respond with the corresponding output fields, starting with the field `[[ ## name ## ]]`, then `[[ ## email ## ]]` (must be formatted as a valid Pytho

**出现 1 · 67:44–67:58**（置信距离 3）

- **本页讲解**：[67:42] And the way that this actually works for DSPy behind the scenes [67:45] is it creates this prompt that says, this is how you have to respond. [67:49] And this is the details. [67:51] And then it can interact with libraries like SGLang [67:53] to make sure that it actually does that. [67:55] But this is kind of how it forces the model to generate that way.
- **页前语境**：（无）
- **页后语境**：（无）

### P157 — Constrain the Model: Classifiers

页面图：`slides/p157.png`（本地）｜飞书图文版 P157

> 讲义文字（节选）：CS329Z: Engineering AI Agents Constrain the Model: Classifiers Train a small head on top of embeddings to map to class labels Image Credit: https://jalammar.github.io/a-visual-guide-to- using-bert-for-the-first-time/

**出现 1 · 67:58–68:10**（置信距离 7）

- **本页讲解**：[67:55] But this is kind of how it forces the model to generate that way. [67:59] And then the other thing you could do [68:01] is if you know exactly which things you want scores for, [68:04] you could train a classifier. [68:05] And you can take the model and you put a little head on it [68:08] and say, if I go from these embeddings,
- **页前语境**：（无）
- **页后语境**：[68:11] I actually want to produce just two outputs. [68:14] I'm going to decide if it's positive or negative. [68:16] And this could be a way to use a language [68:18] model within a broader system. [68:19] You could imagine I just want this to use as a classifier. [68:22] And the reason I bring this up is it's actually a very hot topic right now, [68:25] the system one models. [68:27] So if you've been on Twitter in the last few weeks, [68:29] people have been really talking about these.

### P158 — Constrain the Model: System One Models

页面图：`slides/p158.png`（本地）｜飞书图文版 P158

> 讲义文字（节选）：CS329Z: Engineering AI Agents Constrain the Model: System One Models Popular term right now, but roughly classifiers with adaptable options (for “decisions”) Image Credit: https://contrastive-lm.notion.site/

**出现 1 · 68:48–69:28**（置信距离 3）

- **本页讲解**：[68:46] But this is like a Stanford blog that came out recently [68:49] where what they'll do is they actually have state, [68:52] which in this case is represented as a game. [68:54] But if we're talking about language models, [68:56] you can think of this as like just text also. [68:59] And you have actions. [69:00] which is like your multiple choice answers, [69:02] or I have my positive or negative for sentiment, [69:04] or I have my list of tools, [69:05] and I don't know which one to call. [69:07] And what you do is you embed both of these, [69:09] and you just look at, you compare the, …（另有 9 句）
- **页前语境**：[68:27] So if you've been on Twitter in the last few weeks, [68:29] people have been really talking about these. [68:31] And I mean, this is like a thing that's existed for a while, [68:33] but it's very, very hype right now. [68:35] And they're very secretive about how they actually [68:37] do it at the company that's doing this. [68:38] But there's an example in the open that may or may not [68:43] be similar to what they're doing at the company. [68:44] I'm not going to make any claims about that.
- **页后语境**：[69:29] like constrained, like I'm just going to use the model to output [69:32] this exact set of outputs that I care about. [69:36] And an example of where you would care about this [69:38] is tool calling.

### P159 — Example: Tool Calling

页面图：`slides/p159.png`（本地）｜飞书图文版 P159

> 讲义文字（节选）：CS329Z: Engineering AI Agents Example: Tool Calling Image Credit: Toolformer: Language Models Can  Teach Themselves to Use Tools | arxiv 2302.04761

**出现 1 · 69:38–70:02**（置信距离 7）

- **本页讲解**：[69:38] is tool calling. [69:39] So we actually care a lot that the model outputs the tools [69:42] in a way that we can use them. [69:43] So I took this from the tool former paper. [69:46] In practice, people have many, many different ways of actually [69:49] having the models call tools. [69:51] Maybe perhaps the most common and maybe most effective [69:53] is actually to have it write code to do bash calls [69:56] and stuff like that. [69:57] But you care that the model outputs it in a way [70:00] that you know how to parse that tool.
- **页前语境**：[69:28] And this is another way of doing this, [69:29] like constrained, like I'm just going to use the model to output [69:32] this exact set of outputs that I care about. [69:36] And an example of where you would care about this
- **页后语境**：[70:02] Because the model can say this, but if we can't parse it, [70:06] then we wouldn't know to call the calculator tool [70:09] or to call the search tool and stuff like that. [70:12] So any questions about structured I.O. for models? [70:17] Excellent. [70:17] Then we are on to our last few topics here, [70:20] which is context engineering. [70:22] And so prompt engineering and context engineering

**出现 2 · 70:00–70:26**（文本对齐）

- **本页讲解**：[69:57] But you care that the model outputs it in a way [70:00] that you know how to parse that tool. [70:02] Because the model can say this, but if we can't parse it, [70:06] then we wouldn't know to call the calculator tool [70:09] or to call the search tool and stuff like that. [70:12] So any questions about structured I.O. for models? [70:17] Excellent. [70:17] Then we are on to our last few topics here, [70:20] which is context engineering. [70:22] And so prompt engineering and context engineering [70:25] are kind of hot terms.
- **页前语境**：[69:39] So we actually care a lot that the model outputs the tools [69:42] in a way that we can use them. [69:43] So I took this from the tool former paper. [69:46] In practice, people have many, many different ways of actually [69:49] having the models call tools. [69:51] Maybe perhaps the most common and maybe most effective [69:53] is actually to have it write code to do bash calls [69:56] and stuff like that.
- **页后语境**：[70:27] And if you think back in the day when chatTBT was first [70:29] coming a thing, people were really, really focused on, [70:33] how should I do a prompt engineering? [70:34] And how should I write my thing and say, the world is [70:38] going to end if you don't answer this question? [70:39] And stuff like that. [70:40] And really, really have that model answer in a way that [70:46] you've crafted your prompts to make it behave well.

### P160 — Context Engineering

页面图：`slides/p160.png`（本地）｜飞书图文版 P160

> 讲义文字（节选）：CS329Z: Engineering AI Agents Context Engineering

**出现 1 · 07:42–07:48**（置信距离 3）

- **本页讲解**：[07:39] Uh, so let me explain how we can sample from language models. [07:43] Uh, so I had this sequence of tokens, [07:45] the class was about, um, [07:47] and then what we can do is we can have our entire vocabulary of
- **页前语境**：[07:36] uh, from the language model.
- **页后语境**：（无）

### P161 — effective-context-engineering-for-ai-agents

页面图：`slides/p161.png`（本地）｜飞书图文版 P161

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://www.anthropic.com/engineering/ effective-context-engineering-for-ai-agents

**出现 1 · 70:48–71:00**（置信距离 3）

- **本页讲解**：[70:46] you've crafted your prompts to make it behave well. [70:48] But now what matters is context engineering, which is [70:50] kind of a whole layer on top of this, where we have so [70:53] much information we can give to the model. [70:55] And what really matters is how do we structure that [70:58] and how do we trim it down. [71:00] So what goes into the context of an agent?
- **页前语境**：[70:27] And if you think back in the day when chatTBT was first [70:29] coming a thing, people were really, really focused on, [70:33] how should I do a prompt engineering? [70:34] And how should I write my thing and say, the world is [70:38] going to end if you don't answer this question? [70:39] And stuff like that. [70:40] And really, really have that model answer in a way that
- **页后语境**：（无）

### P162 — What goes in the context of an agent?

页面图：`slides/p162.png`（本地）｜飞书图文版 P162

> 讲义文字（节选）：CS329Z: Engineering AI Agents What goes in the context of an agent? • System Prompt  • Message History  • Memories  • Tool Call Results  • Attached Files

**出现 1 · 71:00–71:20**（置信距离 4）

- **本页讲解**：[71:00] So what goes into the context of an agent? [71:02] Well, these are a few things. [71:03] You can imagine even more than this, but system prompt [71:05] matters, the message history, if you're interacting with the [71:08] agent over multiple turns, things like memories, if the [71:12] model has saved memories. [71:13] And Dee talked about that last week, and we'll have a whole [71:15] lecture on how to do memory. [71:18] Tool call results, that I call my tool, and it returns my
- **页前语境**：（无）
- **页后语境**：[71:21] file and stuff like that, or returns a search and stuff. [71:25] how do I incorporate that into the context? [71:27] And then attached files and things like that. [71:30] So we, I guess one thing you could think is like, [71:34] why not just put everything in the context?

### P163 — Why not just put everything? Context Rot

页面图：`slides/p163.png`（本地）｜飞书图文版 P163

> 讲义文字（节选）：CS329Z: Engineering AI Agents Why not just put everything?  Context Rot Image Credit: OOLONG: Evaluating Long Context  Reasoning and Aggregation Capabilities | arxiv 2511.02817

**出现 1 · 71:34–72:12**（置信距离 3）

- **本页讲解**：[71:34] why not just put everything in the context? [71:36] Well, the reason for that is context rot. [71:38] And also I mentioned earlier, [71:40] and now you know that attention [71:42] is n squared in context length. [71:43] So it's very expensive to do this. [71:45] But even if we could, we wouldn't want to. [71:47] Because here's an example of a benchmark [71:50] where it's similar in like this needle [71:52] in a haystack type thing. [71:53] But basically, here's like all of these articles [71:57] and it asks like, were there more news articles …（另有 4 句）
- **页前语境**：[71:18] Tool call results, that I call my tool, and it returns my [71:21] file and stuff like that, or returns a search and stuff. [71:25] how do I incorporate that into the context? [71:27] And then attached files and things like that. [71:30] So we, I guess one thing you could think is like,
- **页后语境**：（无）

### P164 — Why not just put everything? Context Rot

页面图：`slides/p164.png`（本地）｜飞书图文版 P164

> 讲义文字（节选）：CS329Z: Engineering AI Agents Why not just put everything?  Context Rot Image Credit: OOLONG: Evaluating Long Context  Reasoning and Aggregation Capabilities | arxiv 2511.02817

**出现 1 · 72:12–72:42**（置信距离 3）

- **本页讲解**：[72:10] And this is, like, a really, really long context task. [72:12] And if we look at how models do on this task, this is called oolong is the benchmark, and [72:18] you can see that as the context length gets longer and longer, the models get worse and [72:23] worse at this task. [72:24] So you can see, like, maybe this yellow line is pretty illustrative of Gemini. [72:29] It's really quite good, almost 90 to, it's getting there in an almost 100% accuracy when [72:35] you have a short context and only a few documents. [72:38] But once you add a bunch of documents, like it's getting like 10% accuracy. [72:42] So we don't want to throw everything into the context.
- **页前语境**：（无）
- **页后语境**：[72:45] And so there's no one way to build the context. [72:48] And this will be something that you have to do in homework one is design the context [72:52] for your agent. [72:53] But instead, we'll provide some practical tips and considerations that you should should [72:57] focus on. So one thing is to avoid bloat. Sometimes a few tools is all you need. So

### P165 — There is no one way to build the context,

页面图：`slides/p165.png`（本地）｜飞书图文版 P165

> 讲义文字（节选）：CS329Z: Engineering AI Agents There is no one way to build the context,  this will be something you experiment with  in HW1.  Instead we will provide some practical tips  and considerations. Image Credit: OOLONG: Evaluating Long Context  Reasoning and Aggregation Capabilities | arxiv 2511.02817

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents There is no one way to build the context,  this will be something you experiment with  in HW1.  Instead we will provide some practical tips  and consi

### P166 — Avoid bloat

页面图：`slides/p166.png`（本地）｜飞书图文版 P166

> 讲义文字（节选）：CS329Z: Engineering AI Agents Avoid bloat Image Credit: https://arena.ai/blog/coding-agents-harness-tax  Sometimes a few tools are all you need.  Pi has just read, write, edit, and bash.

**出现 1 · 72:58–73:32**（置信距离 2）

- **本页讲解**：[72:57] focus on. So one thing is to avoid bloat. Sometimes a few tools is all you need. So [73:03] this is a benchmark that came out recently or a paper blog called the harness task attacks. [73:09] And they were looking at codecs, cloud code, and pi, which I'm sure you know, [73:14] codecs and cloud code, but pi is this open source agent harness. And it just has the tools read, [73:19] write, edit, and bash. And for every model they tested, and this table goes or this [73:23] this plot goes down further, except for Claude Fable, [73:27] it was best to use PI for solving the terminal bench tasks.
- **页前语境**：[72:42] So we don't want to throw everything into the context. [72:45] And so there's no one way to build the context. [72:48] And this will be something that you have to do in homework one is design the context [72:52] for your agent. [72:53] But instead, we'll provide some practical tips and considerations that you should should
- **页后语境**：[73:32] And so sometimes like a very focused set of context [73:37] is really all you need and you don't need to bloat it [73:38] with a bunch of extra tools. [73:40] And the other thing you might wanna use is Retrieval

### P167 — Avoid bloat

页面图：`slides/p167.png`（本地）｜飞书图文版 P167

> 讲义文字（节选）：CS329Z: Engineering AI Agents Avoid bloat Image Credit: https://developer.nvidia.com/blog/build-a-rag- agent-with-nvidia-nemotron/  Use retrieval to recover the most relevant memories or files More on this in the next lecture!

**出现 1 · 73:42–73:58**（置信距离 7）

- **本页讲解**：[73:40] And the other thing you might wanna use is Retrieval [73:43] to recover the most relevant memories or files. [73:46] So next lecture is on Retrieval. [73:48] So I'm not gonna go in depth here, [73:50] but essentially you can take a prompt [73:52] And you can use it to search over your documents, and then [73:55] only put those documents into the context of the model.
- **页前语境**：[73:32] And so sometimes like a very focused set of context [73:37] is really all you need and you don't need to bloat it [73:38] with a bunch of extra tools.
- **页后语境**：[74:00] Another thing that you should consider is adding to the [74:02] context sequentially, like over multiple conversation turns.

### P168 — was · class

页面图：`slides/p168.png`（本地）｜飞书图文版 P168

> 讲义文字（节选）：CS329Z: Engineering AI Agents was class about The … … … … … + … + … + … … … … … + K T V Add sequentially Avoid invalidating the KV Cache

**出现 1 · 74:04–74:12**（置信距离 6）

- **本页讲解**：[74:02] context sequentially, like over multiple conversation turns. [74:05] So I talked about the KV cache here. [74:07] Let's say that I wanted to add in a document at the [74:09] beginning of the context for some reason.
- **页前语境**：[73:55] only put those documents into the context of the model. [74:00] Another thing that you should consider is adding to the
- **页后语境**：[74:12] I think it's a natural thing to think if you don't think [74:14] about the KV cache. [74:15] Maybe I want to put at the very beginning, I'm having a [74:18] conversation, and then I'm like, oh, I'm asking about [74:20] this document, I've attached it to the front of your context. [74:24] Well, the issue there is that you've slid everything

**出现 2 · 74:24–74:30**（置信距离 7）

- **本页讲解**：[74:24] Well, the issue there is that you've slid everything [74:28] over to add this in. [74:29] So actually, the class was about,
- **页前语境**：[74:09] beginning of the context for some reason. [74:12] I think it's a natural thing to think if you don't think [74:14] about the KV cache. [74:15] Maybe I want to put at the very beginning, I'm having a [74:18] conversation, and then I'm like, oh, I'm asking about [74:20] this document, I've attached it to the front of your context.
- **页后语境**：（无）

### P169 — was · class

页面图：`slides/p169.png`（本地）｜飞书图文版 P169

> 讲义文字（节选）：CS329Z: Engineering AI Agents was class The … … … … + … + … … … … + K T V KV Cache Add sequentially Avoid invalidating the KV Cache Actually … … … + All of these position embeddings just changed. Invalidated

**出现 1 · 74:30–74:40**（置信距离 2）

- **本页讲解**：[74:29] So actually, the class was about, [74:31] and this just invalidated, changed [74:33] all of your position embeddings. [74:35] And the KV cache was dependent on those position embeddings. [74:38] So now the whole KV cache is invalidated.
- **页前语境**：（无）
- **页后语境**：[74:41] So you should add sequentially over time to your context. [74:45] The last thing is to evaluate context choices empirically.

### P170 — Evaluate context choices empirically

页面图：`slides/p170.png`（本地）｜飞书图文版 P170

> 讲义文字（节选）：CS329Z: Engineering AI Agents Evaluate context choices empirically You can setup benchmarks/evals and test your changes Image Credit: Toolformer: Language Models Can Teach  Themselves to Use Tools | arxiv 2302.04761

**出现 1 · 74:50–75:14**（置信距离 1）

- **本页讲解**：[74:45] The last thing is to evaluate context choices empirically. [74:50] So I have this example from the Toolformer paper, where they [74:53] test with and without tools, which is kind of a simple, [74:56] it's important for that paper, but this is a simple example. [74:59] But you can imagine, like, I might. [75:00] try, should I format my context in Markdown, or YAML, or something like that. [75:05] And you should just experiment with these different things, [75:08] and try them out, and run benchmarks, and see what happens. [75:11] Because this is a good way to turn this into an engineering practice.
- **页前语境**：[74:38] So now the whole KV cache is invalidated. [74:41] So you should add sequentially over time to your context.
- **页后语境**：（无）

### P171 — Compaction

页面图：`slides/p171.png`（本地）｜飞书图文版 P171

> 讲义文字（节选）：CS329Z: Engineering AI Agents Compaction • By the time you reach compaction the context has grown extremely long.  • The new decision is what to keep in the new context.  • Keep too much and you will have to compact again soon.  • Drop too much and you can lose critical context needed to complete th

**出现 1 · 75:14–75:50**（置信距离 4）

- **本页讲解**：[75:11] Because this is a good way to turn this into an engineering practice. [75:15] Last thing to note is compaction. [75:19] And so once you've reached compaction, your context has already [75:22] grown extremely long. [75:23] And it is with modern agent harnesses. [75:26] I'll talk in a second about a way to avoid compaction, potentially. [75:30] But with modern harnesses, this is a thing that happens. [75:32] You get too long. [75:33] So then your design decision is now, now what do we keep? [75:36] And if you make this mistake, I included this after Dee [75:38] mentioned it in the last lecture. [75:40] But somebody had this situation where they had an AI read …（另有 3 句）
- **页前语境**：（无）
- **页后语境**：[75:51] too long. [75:52] So it immediately compacted, and it was like, I don't [75:54] need the instructions anymore. [75:56] And so it got rid of that, and then [75:57] just deleted their emails. [75:58] So you've got to be careful about compaction. [76:02] This is, I believe, the very last topic today.

### P172 — Language Models | arxiv 2512.24601

页面图：`slides/p172.png`（本地）｜飞书图文版 P172

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: Recursive Language Models | arxiv 2512.24601 Different Philosophy:   Recursive LMs   (RLMs)

**出现 1 · 76:04–76:52**（置信距离 3）

- **本页讲解**：[76:02] This is, I believe, the very last topic today. [76:05] And it is recursive language models. [76:08] So this is a different philosophy to avoid compaction. [76:12] And this is kind of recent and new work. [76:15] But basically, the idea is what if you take the prompts to the language [76:18] model itself and make it a part of your environment? [76:21] So you put it in a variable. [76:22] And you say the prompt is in this variable. [76:24] And the language model has access to this code environment [76:29] where it can actually manipulate the prompt. [76:32] And so it can say, I want to look at the first 100 [76:34] characters of the prompt. …（另有 8 句）
- **页前语境**：[75:49] And then they put the whole inbox in, and it was just way [75:51] too long. [75:52] So it immediately compacted, and it was like, I don't [75:54] need the instructions anymore. [75:56] And so it got rid of that, and then [75:57] just deleted their emails. [75:58] So you've got to be careful about compaction.
- **页后语境**：[76:52] And so this is a kind of way of handling long context as well, [76:55] because then we can essentially rely on the sub-agents [77:01] to process parts of the context and return just what we want [77:04] and parse just the contents that we care about [77:08] from the final answer and return that. [77:09] So it's a sort of recursive structure. [77:12] And you can see that this helps GPT-5 mini

### P173 — Recursive LMs (RLMs)

页面图：`slides/p173.png`（本地）｜飞书图文版 P173

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://alexzhang13.github.io/blog/2025/rlm/  Recursive LMs (RLMs)

**出现 1 · 77:12–77:24**（置信距离 3）

- **本页讲解**：[77:12] And you can see that this helps GPT-5 mini [77:14] on this Oolong benchmark, the same one that I showed earlier. [77:17] It gets GPT-5 mini to the best performance on the benchmark [77:22] out-pacing GPT-5.
- **页前语境**：[76:48] But when we pass it to the subagent, it's also a prompt. [76:52] And so this is a kind of way of handling long context as well, [76:55] because then we can essentially rely on the sub-agents [77:01] to process parts of the context and return just what we want [77:04] and parse just the contents that we care about [77:08] from the final answer and return that. [77:09] So it's a sort of recursive structure.
- **页后语境**：[77:26] So in summary, what we talked about today,

### P174 — Summary

页面图：`slides/p174.png`（本地）｜飞书图文版 P174

> 讲义文字（节选）：CS329Z: Engineering AI Agents Summary Language Models? Architecture Training Inference LLMs for Agents

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Summary Language Models? Architecture Training Inference LLMs for Agents

### P175 — What are Language Models?

页面图：`slides/p175.png`（本地）｜飞书图文版 P175

> 讲义文字（节选）：CS329Z: Engineering AI Agents • What are Language Models?  • Language Model Architecture (Transformers, Linear Attention)  • Language Model Training (Pretraining, Midtraining, Posttraining, Agent  Training)  • Language Model Inference (Prefill/Decode, Inference Time Scaling)  • LLMs for Agents (Stru

**出现 1 · 77:28–77:38**（置信距离 7）

- **本页讲解**：[77:26] So in summary, what we talked about today, [77:28] what are language models? [77:30] We talked about language model architectures. [77:32] We talked about language model training, also inference. [77:36] And we concluded with a bit about how [77:37] to use LLMs for agents.
- **页前语境**：[77:22] out-pacing GPT-5.
- **页后语境**：[77:39] So I hope this was kind of a helpful introduction to LLMs. [77:43] And we won't be talking much about how LLMs work anymore, [77:45] so we'll just be using them. [77:46] And thank you, everyone. [77:47] Thank you.

### P176 — See you on Wednesday for RAG!

页面图：`slides/p176.png`（本地）｜飞书图文版 P176

> 讲义文字（节选）：CS329Z: Engineering AI Agents See you on Wednesday for RAG!

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents See you on Wednesday for RAG!

## 无投影时段（讲者镜头 / 白板）

### 00:00–00:32（0.5 分钟）

[00:05] So, first of all, welcome to the second lecture of CS329Z, Engineering AI Agents. [00:11] I'm Michael, I'm another one of the instructors. [00:14] I'm super excited to give this lecture because a little bit of inside lore. [00:18] This is the first time I've prepared a lecture and given it. [00:21] So, I am really excited to share it with you all, [00:24] but if there's anything at all that's confusing, [00:26] please stop me, let me know, raise your hand, [00:29] because I'm learning here too and I'd appreciate your feedback afterwards too.

### 00:46–02:10（1.4 分钟）

[00:43] So we're going to talk about what I consider it to be the large language model stack. [00:47] There's three layers here, [00:49] but this is arbitrary, [00:50] this is my own little creation here. [00:52] So I'd say there's these three levels, [00:55] LLM engineering, LLM adaptation where you swap it to work in [00:59] your setting and then applications you build on top of large language models. [01:03] And so what does this actually contain? [01:06] Well, LLM engineering is all of these things [01:08] that you're seeing here. [01:09] How do you set up distributed compute to train [01:11] models on massive clusters? [01:12] How do you write GPU kernels that can efficiently [01:15] do all of the matrix multiplications [01:17] that we need to process text? [01:20] You have architecture, scaling laws, post-training. [01:23] Then on the LLM adaptation layer, [01:26] this is about adapting LLMs to work [01:28] in your context and your situation. [01:30] So we have things like fine tuning, distillation, …（另有 13 句）

### 03:16–03:38（0.4 分钟）

[03:15] leverage large language models. [03:16] So knowing things about how the KV cache works [03:19] and how different forms of attention work [03:21] will actually let you select which model that you should [03:23] use for your application, understand [03:25] will this work in long context settings or not, [03:28] and give you kind of this insight [03:31] into how the underlying technology is working. [03:34] But then in the rest of the class, [03:35] we're just gonna be using language models.

### 04:32–05:00（0.5 分钟）

[04:31] So let me represent this. [04:33] I know this is going to be background knowledge for a lot [04:36] of people, but I promise that this will be informative for [04:38] when we get to the deeper stuff. [04:40] So we can say, OK, the probability of the, I'm going [04:44] to say it's a black box for now, and I'll peel that [04:46] black box away in a second. [04:48] The probability of the is 0.0377. [04:51] The probability of class given the is 0.0001. [04:56] And we can do this for every token in this sequence. [04:59] And what we'll do is we will take the product of all of that.

### 07:56–08:20（0.4 分钟）

[07:55] Uh, now, if we were saying, uh, [07:57] that the, uh, the class was about to or as, you know, [08:01] if we trained a model specifically for that, [08:03] that would be more of like a discriminative model. [08:05] But because we say the entire vocabulary, [08:08] again, the discriminative and generative is a little bit of a fuzzy term. [08:12] But we can say we're measuring the probability of all of these things. [08:16] And so what we'll do is we will take this and we will say, [08:19] what is the probability of two given the class was about?

### 12:00–14:02（2.0 分钟）

[12:00] Specifically, you're using that to divide the probability. [12:05] So it's not extremely interpretable. [12:08] To say a temperature of 5 means you'll see this. [12:14] But basically, it's just a scaling factor. [12:16] So you can kind of see that how we had NAP was very, very spiky here. [12:21] But as we divide and spread out the probability mass, it becomes lower. [12:25] So it's just basically a factor that we are dividing the probabilities by. [12:29] and it allows us to smooth out the distribution. [12:33] Yes. [12:34] If you can confirm those over all possible [12:38] to prove that we have stored English language every time. [12:41] Yes, so this is your vocabulary size. [12:44] And so I kind of glossed over tokenization, [12:47] but basically I, and I called it kind of words, [12:50] but what we actually do is split language [12:53] into like these small chunks and those are tokens. [12:56] And so you might have a tokenize, [12:57] So you might have a vocabulary of like 128,000 possible things. [13:02] And that's what we're doing the probability over. [13:04] So it is this fixed set of things. …（另有 25 句）

### 15:00–15:56（0.9 分钟）

[15:01] When you're talking about sampling in this class, [15:03] are we referring to that it's usability and ROHF, [15:08] or your training, or inference? [15:11] Sampling is important in every aspect of the language model, [15:14] because it's going to be used for generating [15:17] text from the language model, which obviously the agent needs [15:19] to be able to generate text. [15:21] We will use it for RL, because you generate rollouts. [15:24] So yeah, we'll use it. [15:26] Any time you use a language model, we have to, [15:28] in the context of this class, we'll be sampling from it. [15:31] Yeah. Cool. Uh, maybe if there's one more question I'll take it and then I think I should move on. Yeah. [15:37] Uh, but currently the model will sink or do some reasoning first before answering a question. [15:44] So, I wonder if the temperature still recorded? [15:47] Uh, good question about reasoning. So we're gonna actually cover reasoning models in a bit. [15:51] Uh, but yeah, so it actually, um, it does affect the reasoning as well. [15:56] But, um, I think it's, uh, yeah, another one of the design decisions is like tuning the temperature for a reasoning model too.

### 17:14–17:34（0.3 分钟）

[17:12] variants of transformers. [17:14] So this is the architecture for a transformer. [17:18] It comes from this attention is all you need paper [17:20] from Google in 2017. [17:23] And this is actually an encoder-decoder model. [17:25] The encoder is on the left, and it is turning the input text [17:30] into embeddings, which are then fed into the decoder model

### 20:12–20:42（0.5 分钟）

[20:11] So you can see when we have four things, [20:14] that's the sequence length. [20:16] So you can see the sequence length is shown here, [20:19] and then this is the dimension of our, [20:22] our hidden state, uh, for the- the key query values. [20:26] Uh, so we- we do this matrix multiplication for the weights of the keys, [20:30] the weights of the values, the weights of the queries, [20:32] uh, and we're gonna transpose, uh, [20:35] the- the key activations, um, [20:37] just because it'll make the matrix multiplications work. [20:40] Um, and so then what we're gonna do is I have the equation for attention here on the left.

### 21:00–21:38（0.6 分钟）

[20:57] And so this is a function of the sequence length here. [21:00] Uh, and we're going to apply a causal attention mask. [21:03] The reason for doing that is because you can't look ahead, uh, [21:06] in your, uh, it would not work for decoding. [21:10] Essentially, like it works now. [21:11] We can, we can have the attend to about, [21:14] and the attend to was when we have all of our data, [21:17] but when we're actually decoding, [21:18] uh, we don't know what the next sequence is going to be. [21:20] So we're going to mask these out, [21:22] uh, which just means that about can interact with the, [21:26] But V cannot create its attention map based on about. [21:33] So it's just enforcing that the next token is what we're looking at.

### 22:02–23:02（1.0 分钟）

[21:59] And we'll get our matrix there, which [22:03] we multiply by a projection back to the model dimensions. [22:06] So you notice that this is the same shape as that. [22:10] And so then we just have a residual connection, [22:13] which helps with stability and training, [22:15] so that the gradients will flow nicely through the network. [22:18] And then that's actually, that's the attention layer. [22:22] So I know this is dense. [22:26] And it might be frightening if you haven't seen it before. [22:29] I guess, are there questions about what is happening here? [22:34] Yeah. [22:34] What are the street or black persons who QK meet in her house? [22:39] Good question, yes. [22:40] These are biases. [22:42] So it's just the shape, the correct shape, [22:45] and you just add that to everything. [22:47] So not that important to your understanding, [22:49] but I'd include it in the diagram. [22:50] Good question. [22:50] Yes. …（另有 5 句）

### 23:08–26:54（3.8 分钟）

[23:05] So we'll talk about training in a moment. [23:08] But this will all be randomly initialized. [23:10] So when you actually run it the first time, [23:12] it's going to produce absolute nonsense. [23:14] And then, yeah. [23:17] These are fixed. [23:20] These are fixed numbers that will [23:22] be the same for everything. [23:25] Yeah, yeah, exactly. Mm-hmm. Good question. [23:29] Uh, any other- yes? [23:30] The asking that you do, um, [23:33] is that like, can you go into a little more of why that's necessary? [23:36] Yeah. So this is necessary because at training time, [23:39] I know that my whole sequence is the class was about, uh, [23:43] so I could have- and there are, um, [23:45] situations where that would be true for bidirectional, uh, attention. [23:49] But in the case that we want to use this now for inference, [23:52] I cannot say, I cannot like have my, I cannot be making predictions for the, based on the [24:00] things that [24:00] come in the future. Uh, so that's why we need to apply this causal attention mask, …（另有 59 句）

### 27:02–27:26（0.4 分钟）

[27:01] They do this multi-headed attention. [27:03] And it lets you have different representations [27:06] for the same sequence. [27:07] So you can kind of have multiple ways of representing the sequence [27:11] and stack them on top of each other. [27:14] So we'll take this. [27:15] We'll just call it our attention layer, [27:19] multi-headed causal self-attention layer. [27:22] And then we'll take the layer norm of that. [27:24] And we will attach our residual connection

### 27:44–28:16（0.5 分钟）

[27:43] And that is actually roughly, oh, and then we [27:46] have a language modeling head, which is just [27:48] the shape of your vocabulary that [27:50] will go from this hidden dimension back [27:52] to the number of tokens in your vocabulary. [27:54] And that is how we ultimately get our final vectors. [27:59] So we'll take that, we can split this back up, [28:01] because remember we kind of like made this [28:02] for representation purposes, stack them all like this. [28:05] We unstack them, and then right here is our last prediction. [28:11] So that is our prediction of the next token. [28:15] So you'll remember that we had this,

### 29:06–29:38（0.5 分钟）

[29:03] were as incredible as they were, is because we can, [29:07] I showed you that whole thing. [29:09] We processed all four of those tokens all at once. [29:12] So if you have a huge corpus of text, [29:14] you can just do a forward pass through your model, [29:16] and you get, it's O of 1 in order [29:20] to process this whole sequence of text, one forward pass [29:23] through the model. [29:24] where is a recurrent model, which I didn't get to picture, [29:27] but hopefully you remember that you generate a token, [29:30] you get a hidden dimension, and you [29:31] get to use that to generate the next token, [29:33] and the next token, and the next token. [29:34] That's O of n in the sequence. [29:36] But on the other hand, O of n squared in the sequence length

### 31:38–32:10（0.5 分钟）

[31:38] And we actually just add those together, and that is our state. [31:42] And then we multiply that by k, we get our next thing. [31:44] We clear, we slide it over, and we can just [31:47] keep doing this for every token. [31:48] We just keep updating the state. [31:51] And so this is kind of nice, because it means that our memory [31:58] It's constant. [31:59] We only have to keep track of the same fixed state matrix here [32:04] and just keep updating that. [32:05] But on the downside, and this is what I wanted to say here, [32:09] linear attention is way faster and has a better memory footprint

### 35:46–36:26（0.7 分钟）

[35:44] it'll help to know the limitations of that model. [35:46] Like, am I going to be using a model [35:49] with linear attention and maybe in this case, [35:53] I should use a model with full global attention [35:56] because I'm handling long context tasks and stuff like that. [35:59] And if you have to use some. [36:00] vocabulary to talk about these things and and try things out. So that is the [36:05] architecture section. I'm going to move on now to language model training and [36:10] we're going to start by defining the loss function. For any deep learning model [36:17] you need to have a loss function that will help you update the weights of the [36:21] model based on you know how far off it is from completing the objective and so [36:26] I'm going to give you an example of a training data, a piece of training data

### 39:24–40:28（1.1 分钟）

[39:22] there's exceptions to that. [39:25] And then you produce your final training data. [39:26] So an example of this is like DCLM is an open source [39:30] effort to train model, or to produce the highest quality [39:33] training data that they possibly can. [39:35] And they've made it like a competition. [39:37] And so you can see how they actually filter out their data. [39:40] So we have the common crawl. [39:42] Maybe I should do this with my mouse, just so it's easier [39:45] for people online. [39:46] So we have the common crawl, which is all of the documents [39:51] on the internet that they pulled. [39:53] And you can see they filter out some using the English [39:56] filter, which actually filters out a lot of the content. [39:58] They have all of these word length filters, [40:00] page length repetition. [40:02] They have the deduplication model-based filtering and stuff. [40:04] And finally, they keep 1.4% of the content that they process. [40:08] And that's what they'll train on. [40:10] Yeah? …（另有 7 句）

### 40:50–41:20（0.5 分钟）

[40:48] based on what you're trying to get. [40:50] And so I pulled some examples of data from DCLM, [40:53] so you can get a sense that the data that models are [40:55] training on is a little wacky sometimes and like kind of you know there's some [41:00] quirks to the data so this is like I randomly pulled these documents but [41:05] this looks like some sort of anime about hacking that somebody wants to find so [41:09] it's some forum so the model would be trained to predict the tokens here we [41:13] have something about like the Culinary Institute of America and this is like [41:18] the start of an article about about that we have this is like a programming

### 43:40–44:10（0.5 分钟）

[43:39] So it's good that if you know what you're [43:40] going to fine tune your model for, [43:42] you mix a little bit of that into the pre-training data. [43:45] And then the kind of intuition for this [43:47] is that you're mid-training, so eventually you [43:50] want to have the model be good at doing specifically [43:54] responding to queries or doing agentic tasks or things [43:57] that nature. So that is the like theta target where you want to get to, but mid [44:03] training can kind of be a way to bridge bridge that gap. And then I will talk [44:08] about post training. So post training comes from a couple of things that we

### 45:34–46:04（0.5 分钟）

[45:34] However, there are some problems with human feedback. [45:36] For one, human annotations are unreliable. [45:39] So I've done some studies on personalization, for instance. [45:41] And you'll ask somebody, which response do you like better? [45:43] This one or this one? [45:44] And then they'll tell you, oh, I like this one. [45:47] It was a bit more styled in a way that I really liked. [45:51] And you can ask them a few weeks later, the same thing. [45:55] Like, which one do you like better? [45:56] And they're like, oh, I like the other one. [45:57] It was a bit more to the point. [45:59] So it's like people's preferences are not [46:01] consistent, and so this is tricky. [46:04] Everyone also has different preferences.

### 46:30–46:50（0.3 分钟）

[46:30] sourcing, but definitely there were annotators in very low [46:33] income areas being paid to look at really nasty data, not [46:37] very much money. [46:38] So there was a lot of that going on. [46:40] And even today, the working hours of some of these data [46:42] workers are not great. [46:44] So it is important to think about the considerations of [46:48] the human feedback here.

### 48:58–53:26（4.5 分钟）

[48:57] So that is all I wanted to talk about for training. [49:00] I think we have about a half hour left, which is good, [49:02] because I have a good amount of content [49:05] for inference and LLMs for agents. [49:07] So any questions though, before I move on, [49:10] about like how we train large language models to be agents? [49:15] Yes. [49:16] For training for model queries in past kind of last days [49:21] or maybe even weeks, [49:22] what kind of training data is typically used? [49:25] That's a good question. [49:26] So one thing I didn't actually mention [49:28] is long context extension is an important part of training too. [49:32] So this happens in the, so I'll answer your question specifically [49:37] and then also mention long context extension happens [49:39] like because we train pre-training on like a certain token length [49:43] and then we also care like the model should be able to process really, [49:46] really long context as well. [49:48] So you can extend out and train on longer docs during pre-training as well [49:51] because I mentioned that we have to train those positional embeddings. …（另有 73 句）

### 54:20–54:50（0.5 分钟）

[54:20] to get the data there. [54:21] So if I need to pulse my KV cache from a different part of [54:30] memory and stuff, like this is how much it takes to move the data onto the GPU. [54:35] And so when we have fewer gigabytes per second getting to the GPU than it can actually process, [54:44] we are bound by memory and it's about how much time it takes to actually transfer the [54:50] memory into the GPU.

### 58:14–58:41（0.4 分钟）

[58:14] And so this is one of these ways. [58:15] There's different tricks that you can use to try to get [58:18] more efficiency out of things. [58:19] But this is all sort of this philosophy I have of [58:23] We're peeling it back, because if you want to make things faster, [58:25] maybe you can use speculative decoding, for instance. [58:28] And that's a tool. [58:28] Yeah? [58:29] Should it be the work of the strong model? [58:33] Exactly. [58:34] So what we do is we run it the same way, [58:36] and we get the log props for each of these things. [58:38] And then we'll see, depending on our decoding strategy,

### 59:52–60:20（0.5 分钟）

[59:49] because maybe code is actually a more compressible and easy [59:52] to model thing. [59:55] So the last inference thing I want to talk about is inference [59:58] time scaling or test time scaling. [60:00] yelling. [60:00] and now we're getting back to reasoning models which was brought up earlier. [60:03] So the first thing is chain of thought prompting. [60:06] Uh, so this is kind of a class- it feels classic to me at this point technique, [60:11] where basically, uh, [60:12] you have your prompt and you want the model to reason about generating an answer. [60:16] So at the time what people would do is either put like let's think step by step, [60:19] or you could also have like in the example here,

### 66:22–66:46（0.4 分钟）

[66:19] summary and then you process again and it puts the closing quote one thing is [66:23] like if we know the output we forced the model to we could actually go to a [66:27] a finite state machine and only call the model when we don't know [66:31] deterministically what the next token needs to be. [66:33] And even if we have a branch, we could actually [66:36] limit the vocabulary to just those two tokens [66:40] and look at those tokens and stuff like that. [66:42] So we can actually force the model to respond a certain way. [66:46] And this leads to actually way faster decoding as well,

### 68:10–68:48（0.6 分钟）

[68:08] and say, if I go from these embeddings, [68:11] I actually want to produce just two outputs. [68:14] I'm going to decide if it's positive or negative. [68:16] And this could be a way to use a language [68:18] model within a broader system. [68:19] You could imagine I just want this to use as a classifier. [68:22] And the reason I bring this up is it's actually a very hot topic right now, [68:25] the system one models. [68:27] So if you've been on Twitter in the last few weeks, [68:29] people have been really talking about these. [68:31] And I mean, this is like a thing that's existed for a while, [68:33] but it's very, very hype right now. [68:35] And they're very secretive about how they actually [68:37] do it at the company that's doing this. [68:38] But there's an example in the open that may or may not [68:43] be similar to what they're doing at the company. [68:44] I'm not going to make any claims about that. [68:46] But this is like a Stanford blog that came out recently

### 70:26–70:48（0.4 分钟）

[70:25] are kind of hot terms. [70:27] And if you think back in the day when chatTBT was first [70:29] coming a thing, people were really, really focused on, [70:33] how should I do a prompt engineering? [70:34] And how should I write my thing and say, the world is [70:38] going to end if you don't answer this question? [70:39] And stuff like that. [70:40] And really, really have that model answer in a way that [70:46] you've crafted your prompts to make it behave well.

### 76:52–77:12（0.3 分钟）

[76:48] But when we pass it to the subagent, it's also a prompt. [76:52] And so this is a kind of way of handling long context as well, [76:55] because then we can essentially rely on the sub-agents [77:01] to process parts of the context and return just what we want [77:04] and parse just the contents that we care about [77:08] from the final answer and return that. [77:09] So it's a sort of recursive structure. [77:12] And you can see that this helps GPT-5 mini
