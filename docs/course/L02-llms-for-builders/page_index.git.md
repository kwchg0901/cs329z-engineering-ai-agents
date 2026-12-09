# L02 面向构建者的 LLM 内部机制

> 课程：《Agent 工程进阶——Stanford CS329Z 中文改编》｜L02 · 全页底稿 · 页级索引
> LLMs for Builders

**导航**：[全页底稿总索引](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/01-page-index.md) ｜ 本讲 Git 目录：`docs/course/L02-llms-for-builders` ｜ 图文版（带页面图）不入库，只在本机 `page_index.md` 与飞书图文版里看

> **全页底稿（文字版）**：该讲 PDF 的每一页都在这里，按页号排列，供检索、引用和写批注。
> 源文件：`W02-lecture02.pdf`｜页数：176。
> 页面图未随仓库分发（版权归 Stanford 及作者）。图在本地 `slides/pNNN.png`，
> 也在飞书图文版里；本篇刻意不写图片语法，避免在 GitHub/Gitee 上出现裂图。

## 飞书在线文档

<details>
<summary>展开飞书在线文档索引</summary>

- [00 课程改造方案 ·《Agent 工程进阶——Stanford CS329Z 中文改编》](https://my.feishu.cn/docx/QGEWdoDEjon6erxKkL0c689nnXc)
- [01 全页底稿总索引（17 份讲义 / 1491 页）](https://my.feishu.cn/docx/BSbEdOp4KoueWpx7ig3c4L6cnpe)
- [《Agent 工程进阶——Stanford CS329Z 中文改编》· 总目录](https://my.feishu.cn/docx/KLGZdrQRboNixxxoSZ8c3p5fn2m)
- [L01 全页底稿：71 页逐页索引（图文版）](https://my.feishu.cn/docx/CAHFdA34DoVGhdxUZBycWBIQnGL)
- [L02 全页底稿：176 页逐页索引（图文版）](https://my.feishu.cn/docx/S3K5deQH8oTZnCxZzIlc6r8inYg)
- [L03 全页底稿：63 页逐页索引（图文版）](https://my.feishu.cn/docx/F1mNdNbEkopFLLxF0t0cpmpfnVd)
- [L04 全页底稿：68 页逐页索引（图文版）](https://my.feishu.cn/docx/WIh3dWAJOohlyfx72xzcfkoYnXd)
- [L05 全页底稿：132 页逐页索引（图文版）](https://my.feishu.cn/docx/DfS4dBUWtojNiBxoHdGcsrbcnIb)
- [L06 全页底稿：86 页逐页讲稿对齐](https://my.feishu.cn/docx/MxMedwAZuogjyRxLCiGcBAren5e)
- [L06 精讲章：Agent 设计模式（控制权、行动与上下文）](https://my.feishu.cn/docx/Z2y8duZjsoUjiOxgVqHcuouvn0d)
- [L07 全页底稿：103 页逐页索引（图文版）](https://my.feishu.cn/docx/AWyKd3sjfoUMwgxWSqdcYMGwnfd)
- [L08 全页底稿：92 页逐页索引（图文版）](https://my.feishu.cn/docx/FrPrdqf64oOe9Sx4fARc6gAGnhh)
- [L09 全页底稿：125 页逐页索引（图文版）](https://my.feishu.cn/docx/U8nxdGOz9o2GOixyJByc5aXRno9)
- [L10 全页底稿：64 页逐页索引（图文版）](https://my.feishu.cn/docx/I76EdA0Bzo87cWxhcPmcM5L8ny7)
- [L11 全页底稿：75 页逐页讲稿对齐](https://my.feishu.cn/docx/Cb3JdrdCZomeyBxJWRgcTcI3nVh)
- [L11 精讲章：Agent 需要什么样的数据（轨迹、环境与五种采集策略）](https://my.feishu.cn/docx/LYyPdl4Yno6QrWxMumKcc58LnHh)
- [L12 全页底稿：70 页逐页索引（图文版）](https://my.feishu.cn/docx/JJ77dEA1voMO9txmyEPcamR8nkc)
- [L13 全页底稿：71 页逐页讲稿对齐](https://my.feishu.cn/docx/I24rd2zOCoreLJxZCmwcmHMIneh)
- [L13 精讲章：评测基础与基准设计（基准的坑与可信分数）](https://my.feishu.cn/docx/FAQfdcovZo8hcRxtaACcP2VWnlh)
- [L15 全页底稿：88 页逐页索引（图文版）](https://my.feishu.cn/docx/AVO7d88ncopavPx8IQqcWETJn9f)
- [L17 全页底稿：64 页逐页索引（图文版）](https://my.feishu.cn/docx/SG1QdoUshodhfExvYDpc1LxBnqh)
- [L18 全页底稿：84 页逐页讲稿对齐](https://my.feishu.cn/docx/S8zOd2MJNoR6ORxCzsAczblJnAe)
- [L18 精讲章：编码 Agent（评测与脚手架如何互相逼出来）](https://my.feishu.cn/docx/ScI9dM0Q0obZZXxzGPpcz3ytn00)
- [L19 全页底稿：59 页逐页索引（图文版）](https://my.feishu.cn/docx/J1BZdsbdBo5NnFxyXRJcQGcKnof)

</details>

## 页面总览

<details>
<summary>展开页标题总览表</summary>

| 页 | 标题 |
| --- | --- |
| P001 | Diyi Yang, Michael Ryan, John Yang |
| P002 | LLM |
| P003 | We are going to operate at the |
| P004 | Learning Objectives |
| P005 | Lecture Overview |
| P006 | What is a Language Model? |
| P007 | Probability of a |
| P008 | class · was |
| P009 | This is a Language |
| P010 | Generative vs. Discriminative |
| P011 | Learn to Distinguish Classes |
| P012 | Knowledge Check |
| P013 | LMs are generative, which means |
| P014 | Language Model Sampling |
| P015 | class · was |
| P016 | about · to |
| P017 | about · to |
| P018 | about · to |
| P019 | class · was |
| P020 | Temperature |
| P021 | Beam Search |
| P022 | Considerations for Sampling |
| P023 | Further Reading |
| P024 | Language Model Architecture |
| P025 | A brief history of Language Model Architectures |
| P026 | Transformers |
| P027 | Transformers: Attention Is All You Need (2017) |
| P028 | Decoder-only Transformer · was |
| P029 | Decoder-only Transformer · was |
| P030 | Decoder-only Transformer · was |
| P031 | Decoder-only Transformer · was |
| P032 | If you get lost here much of the rest of the lecture will be |
| P033 | was · class |
| P034 | was · class |
| P035 | Attention · Layer |
| P036 | Attention · Layer |
| P037 | Attention · Layer |
| P038 | Attention · Layer |
| P039 | Attention · Layer |
| P040 | Attention · Layer |
| P041 | )= · Attention |
| P042 | )= · Attention |
| P043 | )= · Attention |
| P044 | )= · was |
| P045 | Multi-Head · Attention |
| P046 | Multi-Head · Attention |
| P047 | Multi-Head · Attention |
| P048 | Multi-Head · Attention |
| P049 | Decoder-only · Transformer |
| P050 | Decoder-only · Transformer |
| P051 | Decoder-only · Transformer |
| P052 | Decoder-only · Transformer |
| P053 | Decoder-only · Transformer |
| P054 | Decoder-only · Transformer |
| P055 | … |
| P056 | Decoder-only · Transformer |
| P057 | Decoder-only · Transformer |
| P058 | Decoder-only · Transformer |
| P059 | Decoder-only · Transformer |
| P060 | was · class |
| P061 | Attention vs Recurrence |
| P062 | Transformers were better and cheaper |
| P063 | Linear Attention |
| P064 | )= · The |
| P065 | )= · The |
| P066 | The · … |
| P067 | The · … |
| P068 | The · … |
| P069 | The · … |
| P070 | The · … |
| P071 | The · … |
| P072 | The · … |
| P073 | The · … |
| P074 | The · … |
| P075 | The · … |
| P076 | The · … |
| P077 | The · … |
| P078 | The · … |
| P079 | The · … |
| P080 | The · … |
| P081 | The · … |
| P082 | The · … |
| P083 | Linear Attention is way faster and has a better memory footprint |
| P084 | However… it struggles more with longer context |
| P085 | A Note about Context Length |
| P086 | Bringing it together |
| P087 | Full Softmax Attention vs Linear Attention |
| P088 | In practice people mix global and linear attention |
| P089 | In practice people mix global and linear attention |
| P090 | Kimi K3 |
| P091 | Why does all of this matter for agents? |
| P092 | LLM Training |
| P093 | Defining the Loss |
| P094 | The class was about how |
| P095 | class · was |
| P096 | about · to |
| P097 | about · to |
| P098 | about · how |
| P099 | about · how |
| P100 | Cross Entropy Loss |
| P101 | Pretraining |
| P102 | Data · HTML |
| P103 | Data · In Search of the |
| P104 | Data · A 133 Billion- |
| P105 | AnimeSuki Forum ( |
| P106 | Data · Pile: An 800GB Dataset of Diverse |
| P107 | Data Mixing |
| P108 | Midtraining |
| P109 | Engineering · Change your data mix to be focused more |
| P110 | Engineering · Finetuner's Fallacy: When to |
| P111 | Engineering · Bridges Pretraining and |
| P112 | Posttraining |
| P113 | Instruction Finetuning |
| P114 | Learning from Human Preferences |
| P115 | Problems with Human Feedback |
| P116 | Reinforcement Learning with Verifiable |
| P117 | Agent-Specific Training (E.g. SWE-Smith) |
| P118 | SWE-Smith |
| P119 | LLM Inference |
| P120 | Prefill and Decode |
| P121 | GPUs |
| P122 | Roofline Performance Model |
| P123 | Prefill and Decode |
| P124 | )= · Prefill |
| P125 | )= · The |
| P126 | )= · The |
| P127 | )= · class |
| P128 | )= · The |
| P129 | )= · was |
| P130 | )= · The |
| P131 | )= · was |
| P132 | )= · The |
| P133 | was · class |
| P134 | Roofline Performance Model |
| P135 | Metrics |
| P136 | Speculative Decoding |
| P137 | Speculative Decoding |
| P138 | Inference Time Scaling (Test Time Scaling) |
| P139 | Chain of Thought |
| P140 | Reasoning LLM |
| P141 | Reasoning LLM |
| P142 | gpt-6-sol-and-luna/ |
| P143 | Setting the Reasoning Level (GPT-OSS) |
| P144 | Some ways it is done: |
| P145 | Scaling with Repeated Sampling |
| P146 | Scaling with Repeated Sampling |
| P147 | What if you don’t have a verifier? Self-Consistency |
| P148 | What if you don’t have a verifier? Self-Consistency |
| P149 | LLMs for Agents |
| P150 | （图示页） |
| P151 | Structured I/O |
| P152 | Motivating Structured I/O |
| P153 | Constrained Decoding |
| P154 | Constrained Decoding |
| P155 | DSPy Signatures |
| P156 | DSPy Signatures: Peek inside |
| P157 | Constrain the Model: Classifiers |
| P158 | Constrain the Model: System One Models |
| P159 | Example: Tool Calling |
| P160 | Context Engineering |
| P161 | effective-context-engineering-for-ai-agents |
| P162 | What goes in the context of an agent? |
| P163 | Why not just put everything? Context Rot |
| P164 | Why not just put everything? Context Rot |
| P165 | There is no one way to build the context, |
| P166 | Avoid bloat |
| P167 | Avoid bloat |
| P168 | was · class |
| P169 | was · class |
| P170 | Evaluate context choices empirically |
| P171 | Compaction |
| P172 | Language Models \| arxiv 2512.24601 |
| P173 | Recursive LMs (RLMs) |
| P174 | Summary |
| P175 | What are Language Models? |
| P176 | See you on Wednesday for RAG! |

</details>

## 逐页

### P001 — Diyi Yang, Michael Ryan, John Yang

> 讲义文字（节选）：Diyi Yang, Michael Ryan, John Yang LLMs for Builders CS 329Z: Engineering AI Agents

页面图：`slides/p001.png`（本地）｜飞书图文版 P001

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P002 — LLM

> 讲义文字（节选）：CS329Z: Engineering AI Agents CS329Z: Engineering AI Agents LLM  Applications LLM  Adaptation LLM  Engineering GPU Kernels Pretraining Architectures Post-training Distributed Compute Scaling Laws Finetuning Chatbots In-Context Learning Agents RAG Learning from Feedback (RLHF/DPO) LoRA Distillation T

页面图：`slides/p002.png`（本地）｜飞书图文版 P002

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P003 — We are going to operate at the

> 讲义文字（节选）：CS329Z: Engineering AI Agents We are going to operate at the  highest level of the LLM stack, but  it is still important to understand a  bit about how they work… CS329Z: Engineering AI Agents

页面图：`slides/p003.png`（本地）｜飞书图文版 P003

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P004 — Learning Objectives

> 讲义文字（节选）：CS329Z: Engineering AI Agents Learning Objectives • Understand and explain the core design decisions that go into training and  inferencing modern Large Language Models (LLMs).  • Synthesize how these design decisions lead to limitations that impact the  way in which applications leverage LLMs.

页面图：`slides/p004.png`（本地）｜飞书图文版 P004

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P005 — Lecture Overview

> 讲义文字（节选）：CS329Z: Engineering AI Agents Lecture Overview • What is a Language Model?  • Language Model Architecture  • Training  • Inference  • LLMs for Agents

页面图：`slides/p005.png`（本地）｜飞书图文版 P005

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P006 — What is a Language Model?

> 讲义文字（节选）：CS329Z: Engineering AI Agents What is a Language Model? Language Models? Architecture Training Inference LLMs for Agents

页面图：`slides/p006.png`（本地）｜飞书图文版 P006

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P007 — Probability of a

> 讲义文字（节选）：CS329Z: Engineering AI Agents Probability of a  sequence of tokens Equals Product from the  first to last token of the probability of the current  token given the previous tokens

页面图：`slides/p007.png`（本地）｜飞书图文版 P007

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P008 — class · was

> 讲义文字（节选）：CS329Z: Engineering AI Agents class was about agents . The P(                     ) = 0.0377 The The P(                     |                  ) = 0.0001 class The P(                     |                  ,                 ) = 0.0344 class was … The P(                     |                  ,      

页面图：`slides/p008.png`（本地）｜飞书图文版 P008

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P009 — This is a Language

> 讲义文字（节选）：CS329Z: Engineering AI Agents This is a Language  Model

页面图：`slides/p009.png`（本地）｜飞书图文版 P009

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P010 — Generative vs. Discriminative

> 讲义文字（节选）：CS329Z: Engineering AI Agents Generative vs. Discriminative  Models

页面图：`slides/p010.png`（本地）｜飞书图文版 P010

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P011 — Learn to Distinguish Classes

> 讲义文字（节选）：CS329Z: Engineering AI Agents Learn to Distinguish Classes Learn Distribution of Data - Naive Bayes  - Diffusion models - Logistic Regression  - SVM E.g. E.g. Image Credit: Akanksha Malhotra | medium.com

页面图：`slides/p011.png`（本地）｜飞书图文版 P011

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P012 — Knowledge Check

> 讲义文字（节选）：CS329Z: Engineering AI Agents Knowledge Check Are Language Models that model the probability of a token sequence as shown below  generative or discriminative? This isn’t meant to be a trick question, but the notation here can make it tricky.

页面图：`slides/p012.png`（本地）｜飞书图文版 P012

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P013 — LMs are generative, which means

> 讲义文字（节选）：CS329Z: Engineering AI Agents LMs are generative, which means  we can sample from them.

页面图：`slides/p013.png`（本地）｜飞书图文版 P013

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P014 — Language Model Sampling

> 讲义文字（节选）：CS329Z: Engineering AI Agents Language Model Sampling

页面图：`slides/p014.png`（本地）｜飞书图文版 P014

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P015 — class · was

> 讲义文字（节选）：CS329Z: Engineering AI Agents class was about The to as the a two “ time three getting how

页面图：`slides/p015.png`（本地）｜飞书图文版 P015

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P016 — about · to

> 讲义文字（节选）：CS329Z: Engineering AI Agents about to as the a two “ time three getting how P(               |               ,               ,               ,               ) = 0.3171  The class to was about P(               |               ,               ,               ,               ) = 0.0491  The class as w

页面图：`slides/p016.png`（本地）｜飞书图文版 P016

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P017 — about · to

> 讲义文字（节选）：CS329Z: Engineering AI Agents about to 0.3171  as 0.0491  the 0.036  a 0.033  two 0.0147  how 0.0124 getting 0.0101 three 0.01  time 0.0091  “ 0.0081

页面图：`slides/p017.png`（本地）｜飞书图文版 P017

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P018 — about · to

> 讲义文字（节选）：CS329Z: Engineering AI Agents about to be begin go start get graduate end take enter become 0.1501 0.0855  0.0627 0.0496  0.0390 0.0342 0.0313 0.0220  0.0192  0.0180  We don’t always have to pick the most  likely next token.  There are different  sampling (decoding) strategies.  • Greedy  • Nucleus 

页面图：`slides/p018.png`（本地）｜飞书图文版 P018

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P019 — class · was

> 讲义文字（节选）：CS329Z: Engineering AI Agents class was about The to begin .

页面图：`slides/p019.png`（本地）｜飞书图文版 P019

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P020 — Temperature

> 讲义文字（节选）：CS329Z: Engineering AI Agents Temperature Image Credit: https://towardsdatascience.com/ decoding-the-temperature-parameter-in-llms/  Divide all the  probabilities by  some temperature T  and then renormalize  to sum to 1.

页面图：`slides/p020.png`（本地）｜飞书图文版 P020

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P021 — Beam Search

> 讲义文字（节选）：CS329Z: Engineering AI Agents Beam Search Image Credit: https://medium.com/@chawthirisan/ beam-search-navigating-possibilities-with-controlled- exploration-dde901e9baa7

页面图：`slides/p021.png`（本地）｜飞书图文版 P021

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P022 — Considerations for Sampling

> 讲义文字（节选）：CS329Z: Engineering AI Agents Considerations for Sampling • Each Sampling Strategy has different tradeoffs  • Temperature and Top-p/Top-k help with diversity  • The strategy you use may depend on your task  • Math/Code are more predictable (lower temperature)  • Creative Writing may benefit from hig

页面图：`slides/p022.png`（本地）｜飞书图文版 P022

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P023 — Further Reading

> 讲义文字（节选）：CS329Z: Engineering AI Agents Further Reading • Decoding Strategies in Large Language Models: https://huggingface.co/ blog/mlabonne/decoding-strategies   • Tokenizers: https://huggingface.co/learn/llm-course/en/chapter2/4   • Generative Models: https://deepgenerativemodels.github.io/notes/ introduct

页面图：`slides/p023.png`（本地）｜飞书图文版 P023

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P024 — Language Model Architecture

> 讲义文字（节选）：CS329Z: Engineering AI Agents Language Model Architecture Language Models? Architecture Training Inference LLMs for Agents

页面图：`slides/p024.png`（本地）｜飞书图文版 P024

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P025 — A brief history of Language Model Architectures

> 讲义文字（节选）：CS329Z: Engineering AI Agents A brief history of Language Model Architectures • N-gram Models (Pre 2010s)  • First Neural Language Model (2003)   • Recurrent Neural Network Language Models (2010)  • Long Short Term Memory (Invented 1997 & popularized for LMs 2014)

页面图：`slides/p025.png`（本地）｜飞书图文版 P025

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P026 — Transformers

> 讲义文字（节选）：CS329Z: Engineering AI Agents Transformers Figure Credit: DeltaNet Explained (Part III) |  Songlin Yang

页面图：`slides/p026.png`（本地）｜飞书图文版 P026

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P027 — Transformers: Attention Is All You Need (2017)

> 讲义文字（节选）：CS329Z: Engineering AI Agents Transformers: Attention Is All You Need (2017) Ashish Vaswani, Noam Shazeer, Niki Parmar, Jakob Uszkoreit, Llion Jones, Aidan N. Gomez, Lukasz Kaiser, Illia Polosukhin Image Credit: Attention Is All You Need Decoder Encoder

页面图：`slides/p027.png`（本地）｜飞书图文版 P027

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P028 — Decoder-only Transformer · was

> 讲义文字（节选）：CS329Z: Engineering AI Agents Decoder-only Transformer was class about The

页面图：`slides/p028.png`（本地）｜飞书图文版 P028

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P029 — Decoder-only Transformer · was

> 讲义文字（节选）：CS329Z: Engineering AI Agents Decoder-only Transformer was class about The … … … … Embedding

页面图：`slides/p029.png`（本地）｜飞书图文版 P029

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P030 — Decoder-only Transformer · was

> 讲义文字（节选）：CS329Z: Engineering AI Agents Decoder-only Transformer was class about The … … … … … + … + … + … … … … … + Positional  Embedding

页面图：`slides/p030.png`（本地）｜飞书图文版 P030

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P031 — Decoder-only Transformer · was

> 讲义文字（节选）：CS329Z: Engineering AI Agents Decoder-only Transformer was class about The … … … … … + … + … + … … … … … + … … … …

页面图：`slides/p031.png`（本地）｜飞书图文版 P031

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P032 — If you get lost here much of the rest of the lecture will be

> 讲义文字（节选）：CS329Z: Engineering AI Agents If you get lost here much of the rest of the lecture will be  very confusing! Important!  Pay Close Attention Here!

页面图：`slides/p032.png`（本地）｜飞书图文版 P032

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P033 — was · class

> 讲义文字（节选）：CS329Z: Engineering AI Agents was class about The … … … … … + … + … + … … … … … + … … … … Attention  Layer

页面图：`slides/p033.png`（本地）｜飞书图文版 P033

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P034 — was · class

> 讲义文字（节选）：CS329Z: Engineering AI Agents was class about The … … … … … + … + … + … … … … … + … … … … Layer Norm( ) Attention  Layer

页面图：`slides/p034.png`（本地）｜飞书图文版 P034

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P035 — Attention · Layer

> 讲义文字（节选）：CS329Z: Engineering AI Agents Attention  Layer was class about The … … … … + … + … + … + … … … … Layer Norm( ) WQ WK WV Q V K T + + … + Matrix  Multiply to  obtain Q, K, V  activations … … … …

页面图：`slides/p035.png`（本地）｜飞书图文版 P035

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P036 — Attention · Layer

> 讲义文字（节选）：CS329Z: Engineering AI Agents Attention  Layer was class about The … … … … + … + … + … + … … … … Layer Norm( ) WQ WK WV Q V K T + + X … + … … … …

页面图：`slides/p036.png`（本地）｜飞书图文版 P036

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P037 — Attention · Layer

> 讲义文字（节选）：CS329Z: Engineering AI Agents Attention  Layer was class about The … … … … + … + … + … + … … … … Layer Norm( ) WQ WK WV Q V K T + + X … + Causal  Attention  Mask … … … …

页面图：`slides/p037.png`（本地）｜飞书图文版 P037

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P038 — Attention · Layer

> 讲义文字（节选）：CS329Z: Engineering AI Agents Attention  Layer was class about The … … … … + … + … + … + … … … … Layer Norm( ) WQ WK WV Q V K T + + X … + ) ÷ ( … … … …

页面图：`slides/p038.png`（本地）｜飞书图文版 P038

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P039 — Attention · Layer

> 讲义文字（节选）：CS329Z: Engineering AI Agents Attention  Layer was class about The … … … … + … + … + … + … … … … Layer Norm( ) WQ WK WV Q V K T + + X … + ) ÷ ( Softmax( )= … … … …

页面图：`slides/p039.png`（本地）｜飞书图文版 P039

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P040 — Attention · Layer

> 讲义文字（节选）：CS329Z: Engineering AI Agents Attention  Layer was class about The … … … … + … + … + … + … … … … Layer Norm( ) WQ WK WV Q V K T + + X … + ) ÷ ( Softmax( )= X … … … …

页面图：`slides/p040.png`（本地）｜飞书图文版 P040

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P041 — )= · Attention

> 讲义文字（节选）：CS329Z: Engineering AI Agents )= Attention  Layer was class about The … … … … + … + … + … + … … … … Layer Norm( ) WQ WK WV Q V K T … + + + WO … … … … X X ÷ … + Softmax( Matrix  Multiply to  project back  to model  dimensions … … … …

页面图：`slides/p041.png`（本地）｜飞书图文版 P041

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P042 — )= · Attention

> 讲义文字（节选）：CS329Z: Engineering AI Agents )= Attention  Layer was class about The … … … … + … + … + … + … … … … Layer Norm( ) WQ WK WV Q V K T … + + + WO … … … … X X ÷ … + Softmax( + Residual  Connection … … … …

页面图：`slides/p042.png`（本地）｜飞书图文版 P042

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P043 — )= · Attention

> 讲义文字（节选）：CS329Z: Engineering AI Agents )= Attention  Layer was class about The … … … … + … + … + … + … … … … Layer Norm( ) WQ WK WV Q V K T … + + + WO … … … … X X ÷ … + Softmax( + Multi-Head   Attention   Layer … … … …

页面图：`slides/p043.png`（本地）｜飞书图文版 P043

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P044 — )= · was

> 讲义文字（节选）：CS329Z: Engineering AI Agents )= was class about The … … … … + … + … + … + … … … … Layer Norm( ) WQ WK WV Q V K T + + X X ÷ … + Softmax( Multi-Head   Attention   Layer 1. Multiple  Weight  Matrices … … … …

页面图：`slides/p044.png`（本地）｜飞书图文版 P044

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P045 — Multi-Head · Attention

> 讲义文字（节选）：CS329Z: Engineering AI Agents Multi-Head   Attention   Layer was class about The … … … … + … + … + … + … … … … Layer Norm( ) WQ WK WV Q V K T + + X X ÷dk)= … + WQ WQ WK WK WV WV ++ ++ + + ÷dk)= Softmax( ÷.   )= 1. Multiple  Weight  Matrices … … … …

页面图：`slides/p045.png`（本地）｜飞书图文版 P045

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P046 — Multi-Head · Attention

> 讲义文字（节选）：CS329Z: Engineering AI Agents Multi-Head   Attention   Layer was class about The … … … … + … + … + … + … … … … Layer Norm( ) WQ WK WV Q V K T + + X X ÷dk)= … + WQ WQ WK WK WV WV ++ ++ + + ÷dk)= Softmax( ÷.   )= 1. Multiple  Weight  Matrices 2. Concatenate  Attention  Outputs … … … …

页面图：`slides/p046.png`（本地）｜飞书图文版 P046

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P047 — Multi-Head · Attention

> 讲义文字（节选）：CS329Z: Engineering AI Agents Multi-Head   Attention   Layer was class about The … … … … + … + … + … + … … … … Layer Norm( ) WQ WK WV Q V K T … + + + WO … … … … X X ÷dk)= … + WQ WQ WK WK WV WV ++ ++ + + ÷dk)= Softmax( ÷.    + )= 1. Multiple  Weight  Matrices 2. Concatenate  Attention  Outputs 3. Big

页面图：`slides/p047.png`（本地）｜飞书图文版 P047

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P048 — Multi-Head · Attention

> 讲义文字（节选）：CS329Z: Engineering AI Agents Multi-Head   Attention   Layer was class about The … … … … + … + … + … + … … … … Layer Norm( ) WQ WK WV Q V K T … + + + WO … … … … X X ÷dk)= … + WQ WQ WK WK WV WV ++ ++ + + ÷dk)= Softmax( ÷.    + )= … … … …

页面图：`slides/p048.png`（本地）｜飞书图文版 P048

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P049 — Decoder-only · Transformer

> 讲义文字（节选）：CS329Z: Engineering AI Agents Decoder-only  Transformer was class about The … … … … … + … + … + … … … … Layer Norm( ) … + … … … … … … … …

页面图：`slides/p049.png`（本地）｜飞书图文版 P049

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P050 — Decoder-only · Transformer

> 讲义文字（节选）：CS329Z: Engineering AI Agents Decoder-only  Transformer was class about The … … … … … + … + … + … … … … Layer Norm( ) … + Multi-head, Causal  Self-Attention Layer … … … … … … … …

页面图：`slides/p050.png`（本地）｜飞书图文版 P050

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P051 — Decoder-only · Transformer

> 讲义文字（节选）：CS329Z: Engineering AI Agents Decoder-only  Transformer was class about The … … … … … + … + … + … … … … Layer Norm( ) … + Multi-head, Causal  Self-Attention Layer … … … … Layer Norm( ) … … … …

页面图：`slides/p051.png`（本地）｜飞书图文版 P051

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P052 — Decoder-only · Transformer

> 讲义文字（节选）：CS329Z: Engineering AI Agents Decoder-only  Transformer was class about The … … … … … + … + … + … … … … Layer Norm( ) … + Multi-head, Causal  Self-Attention Layer … … … … Layer Norm( ) + … … … …

页面图：`slides/p052.png`（本地）｜飞书图文版 P052

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P053 — Decoder-only · Transformer

> 讲义文字（节选）：CS329Z: Engineering AI Agents Decoder-only  Transformer was class about The … … … … … + … + … + … … … … Layer Norm( ) … + Multi-head, Causal  Self-Attention Layer … … … … Layer Norm( ) + Feed Forward … … … … … … … …

页面图：`slides/p053.png`（本地）｜飞书图文版 P053

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P054 — Decoder-only · Transformer

> 讲义文字（节选）：CS329Z: Engineering AI Agents Decoder-only  Transformer was class about The … … … … … + … + … + … … … … Layer Norm( ) … + Multi-head, Causal  Self-Attention Layer … … … … Layer Norm( ) + Feed Forward … … … … + … … … …

页面图：`slides/p054.png`（本地）｜飞书图文版 P054

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P055 — …

> 讲义文字（节选）：CS329Z: Engineering AI Agents … … … … Decoder-only  Transformer was class about The … … … … … + … + … + … … … … Layer Norm( ) … + … … … …

页面图：`slides/p055.png`（本地）｜飞书图文版 P055

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P056 — Decoder-only · Transformer

> 讲义文字（节选）：CS329Z: Engineering AI Agents Decoder-only  Transformer was class about The … … … … … + … + … + … … … … Layer Norm( ) … + Transformer  Block x N … … … … … … … …

页面图：`slides/p056.png`（本地）｜飞书图文版 P056

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P057 — Decoder-only · Transformer

> 讲义文字（节选）：CS329Z: Engineering AI Agents Decoder-only  Transformer was class about The … … … … … + … + … + … … … … Layer Norm( ) … + Transformer  Block x N … … … … Layer Norm( ) LM Head … … … …

页面图：`slides/p057.png`（本地）｜飞书图文版 P057

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P058 — Decoder-only · Transformer

> 讲义文字（节选）：CS329Z: Engineering AI Agents Decoder-only  Transformer was class about The … … … … … + … + … + … … … … Layer Norm( ) … + Transformer  Block x N … … … … Layer Norm( ) LM Head … … … … … … … …

页面图：`slides/p058.png`（本地）｜飞书图文版 P058

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P059 — Decoder-only · Transformer

> 讲义文字（节选）：CS329Z: Engineering AI Agents Decoder-only  Transformer was class about The … … … … … + … + … + … … … … Layer Norm( ) … + Transformer  Block x N … … … … Layer Norm( ) LM Head … … … … Softmax( ) … … … …

页面图：`slides/p059.png`（本地）｜飞书图文版 P059

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P060 — was · class

> 讲义文字（节选）：CS329Z: Engineering AI Agents was class about The … … … … … + … + … + … … … … Layer Norm( ) … + Transformer  Block x N … … … … Layer Norm( ) LM Head … … … … Softmax( ) … Softmax( ) … Softmax( ) … Softmax( ) … Softmax( ) … … … …

页面图：`slides/p060.png`（本地）｜飞书图文版 P060

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P061 — Attention vs Recurrence

> 讲义文字（节选）：CS329Z: Engineering AI Agents Attention vs Recurrence Table Credit: Attention Is All You Need O(1) Sequential Operations is a huge deal for parallel training on GPUs! O(n²) Sequence length means long context becomes expensive.

页面图：`slides/p061.png`（本地）｜飞书图文版 P061

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P062 — Transformers were better and cheaper

> 讲义文字（节选）：CS329Z: Engineering AI Agents Transformers were better and cheaper Table Credit: Attention Is All You Need

页面图：`slides/p062.png`（本地）｜飞书图文版 P062

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P063 — Linear Attention

> 讲义文字（节选）：CS329Z: Engineering AI Agents Linear Attention Figure Credit: DeltaNet Explained (Part III) |  Songlin Yang

页面图：`slides/p063.png`（本地）｜飞书图文版 P063

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P064 — )= · The

> 讲义文字（节选）：CS329Z: Engineering AI Agents )= The … + … Layer Norm( ) WQ WK WV Q V K T … + + + WO … X X ÷ … + Softmax( + … Attention  Layer Linear  Attention

页面图：`slides/p064.png`（本地）｜飞书图文版 P064

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P065 — )= · The

> 讲义文字（节选）：CS329Z: Engineering AI Agents )= The … + … Layer Norm( ) WQ WK WV Q V K T … + + + WO … X X ÷ … + Softmax( + … Linear  Attention

页面图：`slides/p065.png`（本地）｜飞书图文版 P065

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P066 — The · …

> 讲义文字（节选）：CS329Z: Engineering AI Agents The … + … Layer Norm( ) WQ WK WV Q V K T … + + + WO … X X … + + … Linear  Attention “Drop Softmax”

页面图：`slides/p066.png`（本地）｜飞书图文版 P066

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P067 — The · …

> 讲义文字（节选）：CS329Z: Engineering AI Agents The … + … Layer Norm( ) WQ WK WV Q V K T … + + + WO … X X … + + … Linear  Attention “Drop Softmax” Everything here is  now linear! We can change the  associativity. Let’s Multiply K and  V instead.

页面图：`slides/p067.png`（本地）｜飞书图文版 P067

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P068 — The · …

> 讲义文字（节选）：CS329Z: Engineering AI Agents The … + … Layer Norm( ) WQ WK WV Q V K T + + … + … Linear  Attention

页面图：`slides/p068.png`（本地）｜飞书图文版 P068

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P069 — The · …

> 讲义文字（节选）：CS329Z: Engineering AI Agents The … + … Layer Norm( ) WQ WK WV Q V K T + + … + … Linear  Attention X S1

页面图：`slides/p069.png`（本地）｜飞书图文版 P069

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P070 — The · …

> 讲义文字（节选）：CS329Z: Engineering AI Agents The … + … Layer Norm( ) WQ WK WV Q V K T + + … + … Linear  Attention X S1 X

页面图：`slides/p070.png`（本地）｜飞书图文版 P070

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P071 — The · …

> 讲义文字（节选）：CS329Z: Engineering AI Agents The … + … Layer Norm( ) WQ WK WV Q V K T + + … + … Linear  Attention  X S1 X … + WO … +

页面图：`slides/p071.png`（本地）｜飞书图文版 P071

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P072 — The · …

> 讲义文字（节选）：CS329Z: Engineering AI Agents The … + … Layer Norm( ) WQ WK WV Q V K T + + … + … Linear  Attention  Update  Rule X S1 X … + WO … +

页面图：`slides/p072.png`（本地）｜飞书图文版 P072

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P073 — The · …

> 讲义文字（节选）：CS329Z: Engineering AI Agents The … + … Layer Norm( ) WQ WK WV Q V K T + + … + Linear  Attention  Update  Rule X S1 X … + WO + Clear  Unimportant  Memory

页面图：`slides/p073.png`（本地）｜飞书图文版 P073

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P074 — The · …

> 讲义文字（节选）：CS329Z: Engineering AI Agents The … + … Layer Norm( ) WQ WK WV Q V K T + + … + Linear  Attention  Update  Rule X S1 X … + WO + Save the state

页面图：`slides/p074.png`（本地）｜飞书图文版 P074

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P075 — The · …

> 讲义文字（节选）：CS329Z: Engineering AI Agents The … + … Layer Norm( ) WQ WK WV Q V K T + + … + Linear  Attention  Update  Rule X X … + WO + S1 class The … … + … …

页面图：`slides/p075.png`（本地）｜飞书图文版 P075

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P076 — The · …

> 讲义文字（节选）：CS329Z: Engineering AI Agents The … + … Layer Norm( ) WQ WK WV Q V K T + + … + Linear  Attention  Update  Rule X X … + WO + S1 class The … … + … …

页面图：`slides/p076.png`（本地）｜飞书图文版 P076

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P077 — The · …

> 讲义文字（节选）：CS329Z: Engineering AI Agents The … + … Layer Norm( ) WQ WK WV Q V K T + + … + Linear  Attention  Update  Rule X X … + WO + S1 class The … … + … …

页面图：`slides/p077.png`（本地）｜飞书图文版 P077

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P078 — The · …

> 讲义文字（节选）：CS329Z: Engineering AI Agents The … + … Layer Norm( ) WQ WK WV Q V K T + + … + Linear  Attention  Update  Rule X X … + WO + S1 class The … … + … … S2 +

页面图：`slides/p078.png`（本地）｜飞书图文版 P078

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P079 — The · …

> 讲义文字（节选）：CS329Z: Engineering AI Agents The … + … Layer Norm( ) WQ WK WV Q V K T + + … + Linear  Attention  Update  Rule X X … + WO + S1 class The … … + … … S2 + …

页面图：`slides/p079.png`（本地）｜飞书图文版 P079

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P080 — The · …

> 讲义文字（节选）：CS329Z: Engineering AI Agents The … + … Layer Norm( ) WQ WK WV Q V K T + + … + Linear  Attention  Update  Rule X X … + WO + Clear  Unimportant  Memory S2 class … … + …

页面图：`slides/p080.png`（本地）｜飞书图文版 P080

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P081 — The · …

> 讲义文字（节选）：CS329Z: Engineering AI Agents The … + … Layer Norm( ) WQ WK WV Q V K T + + … + Linear  Attention  Update  Rule X X … + WO + S2 class The … … + … S3 + … was … … + … …

页面图：`slides/p081.png`（本地）｜飞书图文版 P081

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P082 — The · …

> 讲义文字（节选）：CS329Z: Engineering AI Agents The … + … Layer Norm( ) WQ WK WV Q V K T + + … + Linear  Attention  Update  Rule X X … + WO + S3 class The … … + … S4 + … was … … + … … about … … + …

页面图：`slides/p082.png`（本地）｜飞书图文版 P082

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P083 — Linear Attention is way faster and has a better memory footprint

> 讲义文字（节选）：CS329Z: Engineering AI Agents Linear Attention is way faster and has a better memory footprint Figure Credit: Transformers are RNNs Fast  Autoregressive Transformers with Linear Attention

页面图：`slides/p083.png`（本地）｜飞书图文版 P083

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P084 — However… it struggles more with longer context

> 讲义文字（节选）：CS329Z: Engineering AI Agents However… it struggles more with longer context Figure Credit: RULER: What’s the Real Context  Size of Your Long-Context Language Models?

页面图：`slides/p084.png`（本地）｜飞书图文版 P084

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P085 — A Note about Context Length

> 讲义文字（节选）：CS329Z: Engineering AI Agents A Note about Context Length Nothing the Transformer or Linear Attention enforced a strict context length… except the way the model processes positional embeddings.  In practice we need the model to learn to use the positional embeddings so we are  limited to the context

页面图：`slides/p085.png`（本地）｜飞书图文版 P085

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P086 — Bringing it together

> 讲义文字（节选）：CS329Z: Engineering AI Agents Bringing it together Figure Credit: DeltaNet Explained (Part III) |  Songlin Yang

页面图：`slides/p086.png`（本地）｜飞书图文版 P086

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P087 — Full Softmax Attention vs Linear Attention

> 讲义文字（节选）：CS329Z: Engineering AI Agents Full Softmax Attention vs Linear Attention Full Softmax Attention Linear Attention - O(n²) in context length - O(n) in context length - All tokens can refer back to all  prior tokens  - Helps long context - New tokens interact with a  compressed state representation  - 

页面图：`slides/p087.png`（本地）｜飞书图文版 P087

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P088 — In practice people mix global and linear attention

> 讲义文字（节选）：CS329Z: Engineering AI Agents In practice people mix global and linear attention Figure Credit: DeltaNet Explained (Part III) |  Songlin Yang

页面图：`slides/p088.png`（本地）｜飞书图文版 P088

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P089 — In practice people mix global and linear attention

> 讲义文字（节选）：CS329Z: Engineering AI Agents In practice people mix global and linear attention Figure Credit: DeltaNet Explained (Part III) |  Songlin Yang

页面图：`slides/p089.png`（本地）｜飞书图文版 P089

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P090 — Kimi K3

> 讲义文字（节选）：CS329Z: Engineering AI Agents Kimi K3 Figure Credit:  Kimi K3: Open Frontier  Intelligence | arxiv 2607.24653  Feed Forward Feed Forward Multi-Head  (Latent) Attention Linear Attention

页面图：`slides/p090.png`（本地）｜飞书图文版 P090

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P091 — Why does all of this matter for agents?

> 讲义文字（节选）：CS329Z: Engineering AI Agents Why does all of this matter for agents? • Agents can deal with extremely long contexts  • Inference efficiency is a design consideration in building agentic systems  • Knowing the underlying model architectures can help you select the right  model for your agentic appli

页面图：`slides/p091.png`（本地）｜飞书图文版 P091

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P092 — LLM Training

> 讲义文字（节选）：CS329Z: Engineering AI Agents LLM Training Language Models? Architecture Training Inference LLMs for Agents

页面图：`slides/p092.png`（本地）｜飞书图文版 P092

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P093 — Defining the Loss

> 讲义文字（节选）：CS329Z: Engineering AI Agents Defining the Loss

页面图：`slides/p093.png`（本地）｜飞书图文版 P093

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P094 — The class was about how

> 讲义文字（节选）：CS329Z: Engineering AI Agents The class was about how  agents work, and how to  build AI systems that use  tools, retrieve information,  and carry out tasks across  multiple steps… Training Data (Example) Engineering

页面图：`slides/p094.png`（本地）｜飞书图文版 P094

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P095 — class · was

> 讲义文字（节选）：CS329Z: Engineering AI Agents class was about The to as the a two “ time three getting how

页面图：`slides/p095.png`（本地）｜飞书图文版 P095

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P096 — about · to

> 讲义文字（节选）：CS329Z: Engineering AI Agents about to as the a two “ time three getting how 0.3171  0.0491  0.036  0.033  0.0147  0.0124 0.0101 0.01  0.0091  0.0081  The class was about  how agents work…

页面图：`slides/p096.png`（本地）｜飞书图文版 P096

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P097 — about · to

> 讲义文字（节选）：CS329Z: Engineering AI Agents about to as the a two “ time three getting how 0.3171  0.0491  0.036  0.033  0.0147  0.0124 0.0101 0.01  0.0091  0.0081  The class was about  how agents work…

页面图：`slides/p097.png`（本地）｜飞书图文版 P097

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P098 — about · how

> 讲义文字（节选）：CS329Z: Engineering AI Agents about how 0.0124 The class was about  how agents work…

页面图：`slides/p098.png`（本地）｜飞书图文版 P098

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P099 — about · how

> 讲义文字（节选）：CS329Z: Engineering AI Agents about how 0.0124 The class was about  how agents work… Loss = - log(0.0124) =1.907

页面图：`slides/p099.png`（本地）｜飞书图文版 P099

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P100 — Cross Entropy Loss

> 讲义文字（节选）：CS329Z: Engineering AI Agents Cross Entropy Loss For every token in  the vocabulary 1 when this is the  token in the data  0 when this is not the  token in the data log probability of that  token

页面图：`slides/p100.png`（本地）｜飞书图文版 P100

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P101 — Pretraining

> 讲义文字（节选）：CS329Z: Engineering AI Agents Pretraining

页面图：`slides/p101.png`（本地）｜飞书图文版 P101

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P102 — Data · HTML

> 讲义文字（节选）：CS329Z: Engineering AI Agents Data HTML Text  Extraction Deduplication Lang ID Final Training  Data Rule-Based  Filters Quality  Filters

页面图：`slides/p102.png`（本地）｜飞书图文版 P102

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P103 — Data · In Search of the

> 讲义文字（节选）：CS329Z: Engineering AI Agents Data Image Credit: DataComp-LM: In Search of the  Next Generation of Training Sets for Language  Models. arXiv:2406.11794.

页面图：`slides/p103.png`（本地）｜飞书图文版 P103

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P104 — Data · A 133 Billion-

> 讲义文字（节选）：CS329Z: Engineering AI Agents Data Image Credit: Nemotron-CC-Math: A 133 Billion- Token-Scale High Quality Math Pretraining  Dataset. arXiv:2508.15096

页面图：`slides/p104.png`（本地）｜飞书图文版 P104

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P105 — AnimeSuki Forum (

> 讲义文字（节选）：CS329Z: Engineering AI Agents AnimeSuki Forum (  -   Suggestions (  -   -   trying something new (  tedybearsoka 2013-06-27 00:21  trying something new  anybody know of a hacking anime. ide like it to involve a person who is a legendary hacker or  something like that.the only other thing is can the 

页面图：`slides/p105.png`（本地）｜飞书图文版 P105

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P106 — Data · Pile: An 800GB Dataset of Diverse

> 讲义文字（节选）：CS329Z: Engineering AI Agents Data Image Credit: The Pile: An 800GB Dataset of Diverse  Text for Language Modeling. arXiv: 2101.00027

页面图：`slides/p106.png`（本地）｜飞书图文版 P106

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P107 — Data Mixing

> 讲义文字（节选）：CS329Z: Engineering AI Agents Data Mixing Image Credit: Olmix: A Framework for Data  MixingThroughout LM Development | arxiv 2602.12237

页面图：`slides/p107.png`（本地）｜飞书图文版 P107

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P108 — Midtraining

> 讲义文字（节选）：CS329Z: Engineering AI Agents Midtraining Engineering

页面图：`slides/p108.png`（本地）｜飞书图文版 P108

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P109 — Engineering · Change your data mix to be focused more

> 讲义文字（节选）：CS329Z: Engineering AI Agents Engineering Change your data mix to be focused more  on your target domains (math, code, etc) Image Credit: Curating 25 Trillion Tokens for LLM  Pretraining | https://openathena.ai

页面图：`slides/p109.png`（本地）｜飞书图文版 P109

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P110 — Engineering · Finetuner's Fallacy: When to

> 讲义文字（节选）：CS329Z: Engineering AI Agents Engineering Image Credit: The Finetuner's Fallacy: When to  Pretrain with Your Finetuning Data.  arxiv 2603.16177 Mixing in more of your target domain data  into “pretraining” tends to help

页面图：`slides/p110.png`（本地）｜飞书图文版 P110

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P111 — Engineering · Bridges Pretraining and

> 讲义文字（节选）：CS329Z: Engineering AI Agents Engineering Image Credit: Midtraining Bridges Pretraining and  Posttraining Distributions.  arxiv 2510.14865

页面图：`slides/p111.png`（本地）｜飞书图文版 P111

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P112 — Posttraining

> 讲义文字（节选）：CS329Z: Engineering AI Agents Posttraining

页面图：`slides/p112.png`（本地）｜飞书图文版 P112

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P113 — Instruction Finetuning

> 讲义文字（节选）：CS329Z: Engineering AI Agents Instruction Finetuning Image Credit: Scaling Instruction-Finetuned  Language Models.  arxiv 2210.11416

页面图：`slides/p113.png`（本地）｜飞书图文版 P113

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P114 — Learning from Human Preferences

> 讲义文字（节选）：CS329Z: Engineering AI Agents Learning from Human Preferences Image Credit: Training language models to follow  instructions with human feedback.  arxiv 2203.02155

页面图：`slides/p114.png`（本地）｜飞书图文版 P114

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P115 — Problems with Human Feedback

> 讲义文字（节选）：CS329Z: Engineering AI Agents Problems with Human Feedback Slide inspiration: CS329X • Human annotators can be unreliable  • Everyone has different preferences  • Leads to bad incentives for model optimization (sycophancy,  authoritativeness)  • The data itself can be sourced unethically

页面图：`slides/p115.png`（本地）｜飞书图文版 P115

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P116 — Reinforcement Learning with Verifiable

> 讲义文字（节选）：CS329Z: Engineering AI Agents Reinforcement Learning with Verifiable  Rewards (RLVR) • Make the reward verifiable  • Great for math and code!  • Need to be careful about the verifier  design Verifiable Rewards - Unit Tests  - Lean Proof  - Exact Match  - System state  - … Image Credit: DeepSeekMath:

页面图：`slides/p116.png`（本地）｜飞书图文版 P116

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P117 — Agent-Specific Training (E.g. SWE-Smith)

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agent-Specific Training (E.g. SWE-Smith) Image Credit: SWE-smith: Scaling Data for Software  Engineering Agents | arxiv 2504.21798

页面图：`slides/p117.png`（本地）｜飞书图文版 P117

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P118 — SWE-Smith

> 讲义文字（节选）：CS329Z: Engineering AI Agents SWE-Smith Image Credit: SWE-smith: Scaling Data for Software  Engineering Agents | arxiv 2504.21798

页面图：`slides/p118.png`（本地）｜飞书图文版 P118

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P119 — LLM Inference

> 讲义文字（节选）：CS329Z: Engineering AI Agents LLM Inference Language Models? Architecture Training Inference LLMs for Agents

页面图：`slides/p119.png`（本地）｜飞书图文版 P119

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P120 — Prefill and Decode

> 讲义文字（节选）：CS329Z: Engineering AI Agents Prefill and Decode

页面图：`slides/p120.png`（本地）｜飞书图文版 P120

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P121 — GPUs

> 讲义文字（节选）：CS329Z: Engineering AI Agents GPUs Image Credit: https://developer.nvidia.com/blog/cuda- refresher-reviewing-the-origins-of-gpu-computing/

页面图：`slides/p121.png`（本地）｜飞书图文版 P121

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P122 — Roofline Performance Model

> 讲义文字（节选）：CS329Z: Engineering AI Agents Roofline Performance Model Image Credit: https://docs.nersc.gov/tools/ performance/roofline/

页面图：`slides/p122.png`（本地）｜飞书图文版 P122

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P123 — Prefill and Decode

> 讲义文字（节选）：CS329Z: Engineering AI Agents Prefill and Decode Image Credit: https://huggingface.co/blog/tngtech/llm- performance-prefill-decode-concurrent-requests

页面图：`slides/p123.png`（本地）｜飞书图文版 P123

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P124 — )= · Prefill

> 讲义文字（节选）：CS329Z: Engineering AI Agents )= Prefill was class about The … … … … + … + … + … + … … … … Layer Norm( ) WQ WK WV Q V K T … + + + WO … … … … X X ÷ … + Softmax( + … … … …

页面图：`slides/p124.png`（本地）｜飞书图文版 P124

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P125 — )= · The

> 讲义文字（节选）：CS329Z: Engineering AI Agents )= The … + … Layer Norm( ) WQ WK WV Q V K T … + + + WO … X X ÷ … + Softmax( + … Decode

页面图：`slides/p125.png`（本地）｜飞书图文版 P125

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P126 — )= · The

> 讲义文字（节选）：CS329Z: Engineering AI Agents )= The … + … Layer Norm( ) WQ WK WV Q V K T … + + + WO X X ÷ … + Softmax( + Clear  Unimportant  Memory Decode

页面图：`slides/p126.png`（本地）｜飞书图文版 P126

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P127 — )= · class

> 讲义文字（节选）：CS329Z: Engineering AI Agents )= class The … … + … + … … Layer Norm( ) WQ WK WV Q V K T … + + + WO … X X ÷ … + Softmax( + … Decode

页面图：`slides/p127.png`（本地）｜飞书图文版 P127

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P128 — )= · The

> 讲义文字（节选）：CS329Z: Engineering AI Agents )= The … + … Layer Norm( ) WQ WK WV Q V K T … + + + WO X X ÷ … + Softmax( + Clear  Unimportant  Memory class … … + … Decode

页面图：`slides/p128.png`（本地）｜飞书图文版 P128

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P129 — )= · was

> 讲义文字（节选）：CS329Z: Engineering AI Agents )= was class The … … … + … + … + … … … Layer Norm( ) WQ WK WV Q V K T … + + + WO … X X ÷ … + Softmax( + … Decode

页面图：`slides/p129.png`（本地）｜飞书图文版 P129

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P130 — )= · The

> 讲义文字（节选）：CS329Z: Engineering AI Agents )= The … + … Layer Norm( ) WQ WK WV Q V K T … + + + WO X X ÷ … + Softmax( + Clear  Unimportant  Memory class … … + … was … … + … Decode

页面图：`slides/p130.png`（本地）｜飞书图文版 P130

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P131 — )= · was

> 讲义文字（节选）：CS329Z: Engineering AI Agents )= was class about The … … … … + … + … + … + … … … … Layer Norm( ) WQ WK WV Q V K T … + + + WO … X X ÷ … + Softmax( + … Decode

页面图：`slides/p131.png`（本地）｜飞书图文版 P131

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P132 — )= · The

> 讲义文字（节选）：CS329Z: Engineering AI Agents )= The … + … Layer Norm( ) WQ WK WV Q V K T … + + + WO X X ÷ … + Softmax( + Clear  Unimportant  Memory was class about The … … … … + … + … + … … … Decode

页面图：`slides/p132.png`（本地）｜飞书图文版 P132

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P133 — was · class

> 讲义文字（节选）：CS329Z: Engineering AI Agents was class about The … … … … … + … + … + … … … … … + K T V KV Cache

页面图：`slides/p133.png`（本地）｜飞书图文版 P133

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P134 — Roofline Performance Model

> 讲义文字（节选）：CS329Z: Engineering AI Agents Roofline Performance Model Image Credit: https://docs.nersc.gov/tools/ performance/roofline/   Prefill Decode

页面图：`slides/p134.png`（本地）｜飞书图文版 P134

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P135 — Metrics

> 讲义文字（节选）：CS329Z: Engineering AI Agents Metrics Image Credit: https://docs.nersc.gov/tools/ performance/roofline/

页面图：`slides/p135.png`（本地）｜飞书图文版 P135

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P136 — Speculative Decoding

> 讲义文字（节选）：CS329Z: Engineering AI Agents Speculative Decoding Image Inspiration: Speed Up LLM Inference with  Speculative Decoding | medium.com a upon time Once Draft  Model Draft  Model Draft  Model Draft  Model time a there upon a upon time Once time a there upon Target Model

页面图：`slides/p136.png`（本地）｜飞书图文版 P136

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P137 — Speculative Decoding

> 讲义文字（节选）：CS329Z: Engineering AI Agents Speculative Decoding Image Credit: Accelerating Large Language Model  Decoding with Speculative Sampling | arxiv 2302.01318 Some domains are more  predictable than others

页面图：`slides/p137.png`（本地）｜飞书图文版 P137

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P138 — Inference Time Scaling (Test Time Scaling)

> 讲义文字（节选）：CS329Z: Engineering AI Agents Inference Time Scaling (Test Time Scaling)

页面图：`slides/p138.png`（本地）｜飞书图文版 P138

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P139 — Chain of Thought

> 讲义文字（节选）：CS329Z: Engineering AI Agents Chain of Thought Image Credit: Chain-of-Thought Prompting Elicits  Reasoning in Large Language Models | arxiv 2201.11903

页面图：`slides/p139.png`（本地）｜飞书图文版 P139

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P140 — Reasoning LLM

> 讲义文字（节选）：CS329Z: Engineering AI Agents Reasoning LLM A jacket costs $80. The store raises  its price by 25%, then offers a 25%  discount on the new price.  What is the final price? After the 25% increase, the jacket  costs:  $80 × 1.25 = $100.  The 25% discount applies to that  new price:  $100 × 0.75 = $75.

页面图：`slides/p140.png`（本地）｜飞书图文版 P140

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P141 — Reasoning LLM

> 讲义文字（节选）：CS329Z: Engineering AI Agents Reasoning LLM Image Credit: https://magazine.sebastianraschka.com/p/ controlling-reasoning-effort-in-llms

页面图：`slides/p141.png`（本地）｜飞书图文版 P141

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P142 — gpt-6-sol-and-luna/

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://openai.com/index/introducing- gpt-6-sol-and-luna/  Medium Max Low

页面图：`slides/p142.png`（本地）｜飞书图文版 P142

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P143 — Setting the Reasoning Level (GPT-OSS)

> 讲义文字（节选）：CS329Z: Engineering AI Agents Setting the Reasoning Level (GPT-OSS) System Prompt Reasoning: low System Prompt Reasoning: medium System Prompt Reasoning: high User Prompt Solve this math problem...

页面图：`slides/p143.png`（本地）｜飞书图文版 P143

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P144 — Some ways it is done:

> 讲义文字（节选）：CS329Z: Engineering AI Agents Some ways it is done: Inkling (Thinking Machines) Set Lambda higher for low effort  Set Lambda lower for high effort Kimi K3 (Moonshot) Reward = 1 for correct, 0 for wrong,  -1 for wrong and exceeds budget Student General Task  Teacher (High) General Task  Teacher (Med)

页面图：`slides/p144.png`（本地）｜飞书图文版 P144

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P145 — Scaling with Repeated Sampling

> 讲义文字（节选）：CS329Z: Engineering AI Agents Scaling with Repeated Sampling Image Credit: Large Language Monkeys: Scaling Inference  Compute with Repeated Sampling | arxiv 2407.21787

页面图：`slides/p145.png`（本地）｜飞书图文版 P145

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P146 — Scaling with Repeated Sampling

> 讲义文字（节选）：CS329Z: Engineering AI Agents Scaling with Repeated Sampling Image Credit: Large Language Monkeys: Scaling Inference  Compute with Repeated Sampling | arxiv 2407.21787

页面图：`slides/p146.png`（本地）｜飞书图文版 P146

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P147 — What if you don’t have a verifier? Self-Consistency

> 讲义文字（节选）：CS329Z: Engineering AI Agents What if you don’t have a verifier?  Self-Consistency Image Credit: Self-Consistency Improves Chain of Thought  Reasoning in Language Models | arxiv 2203.11171

页面图：`slides/p147.png`（本地）｜飞书图文版 P147

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P148 — What if you don’t have a verifier? Self-Consistency

> 讲义文字（节选）：CS329Z: Engineering AI Agents What if you don’t have a verifier?  Self-Consistency Image Credit: Self-Consistency Improves Chain of Thought  Reasoning in Language Models | arxiv 2203.11171

页面图：`slides/p148.png`（本地）｜飞书图文版 P148

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P149 — LLMs for Agents

> 讲义文字（节选）：CS329Z: Engineering AI Agents LLMs for Agents Language Models? Architecture Training Inference LLMs for Agents

页面图：`slides/p149.png`（本地）｜飞书图文版 P149

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P150 — （图示页）

> 讲义文字（节选）：CS329Z: Engineering AI Agents

页面图：`slides/p150.png`（本地）｜飞书图文版 P150

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P151 — Structured I/O

> 讲义文字（节选）：CS329Z: Engineering AI Agents Structured I/O

页面图：`slides/p151.png`（本地）｜飞书图文版 P151

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P152 — Motivating Structured I/O

> 讲义文字（节选）：CS329Z: Engineering AI Agents Motivating Structured I/O Image Credit: https://bair.berkeley.edu/blog/2024/02/18/ compound-ai-systems/  Require a shared contract of how these system components will communicate.

页面图：`slides/p152.png`（本地）｜飞书图文版 P152

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P153 — Constrained Decoding

> 讲义文字（节选）：CS329Z: Engineering AI Agents Constrained Decoding Force the language model to output to a particular structure Image Credit: SGLang: Efficient Execution of Structured  Language Model Programs | arxiv 2312.07104

页面图：`slides/p153.png`（本地）｜飞书图文版 P153

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P154 — Constrained Decoding

> 讲义文字（节选）：CS329Z: Engineering AI Agents Constrained Decoding Force the language model to output to a particular structure Image Credit: SGLang: Efficient Execution of Structured  Language Model Programs | arxiv 2312.07104 SGLang has Finite State Machines for decoding (among other optimizations)

页面图：`slides/p154.png`（本地）｜飞书图文版 P154

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P155 — DSPy Signatures

> 讲义文字（节选）：CS329Z: Engineering AI Agents DSPy Signatures Image Credit: https://dspy.ai/current/

页面图：`slides/p155.png`（本地）｜飞书图文版 P155

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P156 — DSPy Signatures: Peek inside

> 讲义文字（节选）：CS329Z: Engineering AI Agents DSPy Signatures: Peek inside System Prompt  User Prompt  [[ ## message ## ]]  I'm Sarah(sarah@acme.co). Meet Thursday?  Respond with the corresponding output fields, starting with the field `[[ ## name ## ]]`, then `[[ ## email ## ]]` (must be formatted as a valid Pytho

页面图：`slides/p156.png`（本地）｜飞书图文版 P156

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P157 — Constrain the Model: Classifiers

> 讲义文字（节选）：CS329Z: Engineering AI Agents Constrain the Model: Classifiers Train a small head on top of embeddings to map to class labels Image Credit: https://jalammar.github.io/a-visual-guide-to- using-bert-for-the-first-time/

页面图：`slides/p157.png`（本地）｜飞书图文版 P157

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P158 — Constrain the Model: System One Models

> 讲义文字（节选）：CS329Z: Engineering AI Agents Constrain the Model: System One Models Popular term right now, but roughly classifiers with adaptable options (for “decisions”) Image Credit: https://contrastive-lm.notion.site/

页面图：`slides/p158.png`（本地）｜飞书图文版 P158

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P159 — Example: Tool Calling

> 讲义文字（节选）：CS329Z: Engineering AI Agents Example: Tool Calling Image Credit: Toolformer: Language Models Can  Teach Themselves to Use Tools | arxiv 2302.04761

页面图：`slides/p159.png`（本地）｜飞书图文版 P159

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P160 — Context Engineering

> 讲义文字（节选）：CS329Z: Engineering AI Agents Context Engineering

页面图：`slides/p160.png`（本地）｜飞书图文版 P160

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P161 — effective-context-engineering-for-ai-agents

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://www.anthropic.com/engineering/ effective-context-engineering-for-ai-agents

页面图：`slides/p161.png`（本地）｜飞书图文版 P161

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P162 — What goes in the context of an agent?

> 讲义文字（节选）：CS329Z: Engineering AI Agents What goes in the context of an agent? • System Prompt  • Message History  • Memories  • Tool Call Results  • Attached Files

页面图：`slides/p162.png`（本地）｜飞书图文版 P162

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P163 — Why not just put everything? Context Rot

> 讲义文字（节选）：CS329Z: Engineering AI Agents Why not just put everything?  Context Rot Image Credit: OOLONG: Evaluating Long Context  Reasoning and Aggregation Capabilities | arxiv 2511.02817

页面图：`slides/p163.png`（本地）｜飞书图文版 P163

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P164 — Why not just put everything? Context Rot

> 讲义文字（节选）：CS329Z: Engineering AI Agents Why not just put everything?  Context Rot Image Credit: OOLONG: Evaluating Long Context  Reasoning and Aggregation Capabilities | arxiv 2511.02817

页面图：`slides/p164.png`（本地）｜飞书图文版 P164

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P165 — There is no one way to build the context,

> 讲义文字（节选）：CS329Z: Engineering AI Agents There is no one way to build the context,  this will be something you experiment with  in HW1.  Instead we will provide some practical tips  and considerations. Image Credit: OOLONG: Evaluating Long Context  Reasoning and Aggregation Capabilities | arxiv 2511.02817

页面图：`slides/p165.png`（本地）｜飞书图文版 P165

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P166 — Avoid bloat

> 讲义文字（节选）：CS329Z: Engineering AI Agents Avoid bloat Image Credit: https://arena.ai/blog/coding-agents-harness-tax  Sometimes a few tools are all you need.  Pi has just read, write, edit, and bash.

页面图：`slides/p166.png`（本地）｜飞书图文版 P166

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P167 — Avoid bloat

> 讲义文字（节选）：CS329Z: Engineering AI Agents Avoid bloat Image Credit: https://developer.nvidia.com/blog/build-a-rag- agent-with-nvidia-nemotron/  Use retrieval to recover the most relevant memories or files More on this in the next lecture!

页面图：`slides/p167.png`（本地）｜飞书图文版 P167

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P168 — was · class

> 讲义文字（节选）：CS329Z: Engineering AI Agents was class about The … … … … … + … + … + … … … … … + K T V Add sequentially Avoid invalidating the KV Cache

页面图：`slides/p168.png`（本地）｜飞书图文版 P168

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P169 — was · class

> 讲义文字（节选）：CS329Z: Engineering AI Agents was class The … … … … + … + … … … … + K T V KV Cache Add sequentially Avoid invalidating the KV Cache Actually … … … + All of these position embeddings just changed. Invalidated

页面图：`slides/p169.png`（本地）｜飞书图文版 P169

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P170 — Evaluate context choices empirically

> 讲义文字（节选）：CS329Z: Engineering AI Agents Evaluate context choices empirically You can setup benchmarks/evals and test your changes Image Credit: Toolformer: Language Models Can Teach  Themselves to Use Tools | arxiv 2302.04761

页面图：`slides/p170.png`（本地）｜飞书图文版 P170

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P171 — Compaction

> 讲义文字（节选）：CS329Z: Engineering AI Agents Compaction • By the time you reach compaction the context has grown extremely long.  • The new decision is what to keep in the new context.  • Keep too much and you will have to compact again soon.  • Drop too much and you can lose critical context needed to complete th

页面图：`slides/p171.png`（本地）｜飞书图文版 P171

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P172 — Language Models | arxiv 2512.24601

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: Recursive Language Models | arxiv 2512.24601 Different Philosophy:   Recursive LMs   (RLMs)

页面图：`slides/p172.png`（本地）｜飞书图文版 P172

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P173 — Recursive LMs (RLMs)

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://alexzhang13.github.io/blog/2025/rlm/  Recursive LMs (RLMs)

页面图：`slides/p173.png`（本地）｜飞书图文版 P173

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P174 — Summary

> 讲义文字（节选）：CS329Z: Engineering AI Agents Summary Language Models? Architecture Training Inference LLMs for Agents

页面图：`slides/p174.png`（本地）｜飞书图文版 P174

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P175 — What are Language Models?

> 讲义文字（节选）：CS329Z: Engineering AI Agents • What are Language Models?  • Language Model Architecture (Transformers, Linear Attention)  • Language Model Training (Pretraining, Midtraining, Posttraining, Agent  Training)  • Language Model Inference (Prefill/Decode, Inference Time Scaling)  • LLMs for Agents (Stru

页面图：`slides/p175.png`（本地）｜飞书图文版 P175

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P176 — See you on Wednesday for RAG!

> 讲义文字（节选）：CS329Z: Engineering AI Agents See you on Wednesday for RAG!

页面图：`slides/p176.png`（本地）｜飞书图文版 P176

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。
