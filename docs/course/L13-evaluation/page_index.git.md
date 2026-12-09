# L13 评测基础与基准设计

> 课程：《Agent 工程进阶——Stanford CS329Z 中文改编》｜L13 · 全页底稿 · 页级索引
> Evaluation Fundamentals & Benchmark Design

**导航**：[全页底稿总索引](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/01-page-index.md) ｜ 本讲 Git 目录：`docs/course/L13-evaluation` ｜ 图文版（带页面图）不入库，只在本机 `page_index.md` 与飞书图文版里看

> **全页底稿（文字版）**：该讲 PDF 的每一页都在这里，按页号排列，供检索、引用和写批注。
> 源文件：`W07-lecture13.pdf`｜页数：71。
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
| P001 | Evaluation Fundamentals & Benchmark Design |
| P002 | Roadmap |
| P003 | What is a benchmark? |
| P004 | What is a benchmark? · Recall everything we’ve discussed so far: |
| P005 | What is a benchmark? · Let’s think back to the many ways we evaluate  |
| P006 | What is a benchmark? · You can certainly just focus on training until |
| P007 | What is a benchmark? · For such tasks, we can formulate evaluation ge |
| P008 | What is a benchmark? · For such tasks, we can formulate evaluation ge |
| P009 | What is a benchmark? · For such tasks, we can formulate evaluation ge |
| P010 | What is a benchmark? · Large task collection bundles of many NL tasks |
| P011 | What is a benchmark? · As LMs became more capable, subsequence evalua |
| P012 | Let’s brieﬂy review a bunch of popular, non-agentic LM |
| P013 | Exam Benchmarks |
| P014 | Massive Multitask Language Understanding (MMLU) |
| P015 | MMLU-Pro |
| P016 | Graduate-Level Google-Proof Q&A (GPQA) |
| P017 | Humanity’s Last Exam |
| P018 | Chat Benchmarks |
| P019 | AlpacaEval |
| P020 | ChatbotArena |
| P021 | Safety Benchmarks |
| P022 | HarmBench |
| P023 | AIR-Bench |
| P024 | What is a benchmark? · Summary |
| P025 | Why benchmarks matter |
| P026 | Why are benchmarks important? |
| P027 | Why are benchmarks important? |
| P028 | The Dark Side of Benchmarks |
| P029 | Agent Benchmarks: |
| P030 | How do we generally deﬁne an agent benchmark? |
| P031 | Agent Benchmarks |
| P032 | Agent benchmarks can be modeled as 2 major components: |
| P033 | Agent Benchmarks |
| P034 | Task Formulation · Problem Statement: What are you asking your ag |
| P035 | Task Formulation · Environment: Where is your agent going to carr |
| P036 | Task Formulation · Veriﬁcation: How is the agent’s output scored? |
| P037 | Evaluation Protocol |
| P038 | Case Studies: Let’s apply this framework to agent benchmarks |
| P039 | TextWorld |
| P040 | ALFWorld |
| P041 | WebShop |
| P042 | SWE-bench |
| P043 | WebArena |
| P044 | Tau-bench |
| P045 | Terminal-bench |
| P046 | OSWorld |
| P047 | CodeClash |
| P048 | BrowseComp |
| P049 | VendingBench |
| P050 | AIRS-bench |
| P051 | What makes a benchmark “good”? |
| P052 | “Good” Benchmarks |
| P053 | “Good” Benchmarks |
| P054 | Challenging |
| P055 | Natural |
| P056 | Discriminative |
| P057 | Easy to Run |
| P058 | Easy to Verify |
| P059 | Interpretable |
| P060 | Durable |
| P061 | Benchmarks Lifecycle |
| P062 | “Good” Benchmarks Checklist |
| P063 | What makes a score trustworthy? |
| P064 | What makes a score trustworthy? |
| P065 | Fair |
| P066 | Reproducible |
| P067 | Transparent |
| P068 | Honest |
| P069 | Trustworthy Score Checklist |
| P070 | Summary |
| P071 | Summary |

</details>

## 逐页

### P001 — Evaluation Fundamentals & Benchmark Design

> 讲义文字（节选）：CS329Z: Engineering AI Agents CS 329Z:Engineering AI Agents Evaluation Fundamentals &  Benchmark Design Diyi Yang, Michael Ryan, John Yang

页面图：`slides/p001.png`（本地）｜飞书图文版 P001

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P002 — Roadmap

> 讲义文字（节选）：CS329Z: Engineering AI Agents Roadmap Evaluation Fundamentals & Benchmark Design ● What’s a benchmark? [25 min] ● Why benchmarks matter [5 min] ● Agent Benchmarks [25 min] ● What makes a benchmark good? [15 min] ● What makes a score trustworthy? [10 min] tl;dr: We’ll cover the core tenants of agent 

页面图：`slides/p002.png`（本地）｜飞书图文版 P002

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P003 — What is a benchmark?

> 讲义文字（节选）：CS329Z: Engineering AI Agents What is a benchmark?

页面图：`slides/p003.png`（本地）｜飞书图文版 P003

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P004 — What is a benchmark? · Recall everything we’ve discussed so far:

> 讲义文字（节选）：CS329Z: Engineering AI Agents What is a benchmark? Recall everything we’ve discussed so far: 1. How to build an LM-based agent system ● Frameworks & Agent Design ● Memory & Multi-Agent Systems 2. How to train an LM-based agent system to have stronger agent capabilities ● Optimization ● Data for Agen

页面图：`slides/p004.png`（本地）｜飞书图文版 P004

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P005 — What is a benchmark? · Let’s think back to the many ways we evaluate 

> 讲义文字（节选）：CS329Z: Engineering AI Agents What is a benchmark? Let’s think back to the many ways we evaluate language models in general.  Starting from the basics. Recall the LLMs for Builders lecture. Modeling Training Objective

页面图：`slides/p005.png`（本地）｜飞书图文版 P005

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P006 — What is a benchmark? · You can certainly just focus on training until

> 讲义文字（节选）：CS329Z: Engineering AI Agents What is a benchmark? You can certainly just focus on training until your loss can’t get any lower. But why  stop there? Can an LM actually do real world, natural language (NL) tasks? Many of these tasks have long been studied by linguists. With the emergence of  early L

页面图：`slides/p006.png`（本地）｜飞书图文版 P006

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P007 — What is a benchmark? · For such tasks, we can formulate evaluation ge

> 讲义文字（节选）：CS329Z: Engineering AI Agents What is a benchmark? For such tasks, we can formulate evaluation generally as response = LM(prompt).

页面图：`slides/p007.png`（本地）｜飞书图文版 P007

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P008 — What is a benchmark? · For such tasks, we can formulate evaluation ge

> 讲义文字（节选）：CS329Z: Engineering AI Agents What is a benchmark? For such tasks, we can formulate evaluation generally as response = LM(prompt).

页面图：`slides/p008.png`（本地）｜飞书图文版 P008

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P009 — What is a benchmark? · For such tasks, we can formulate evaluation ge

> 讲义文字（节选）：CS329Z: Engineering AI Agents What is a benchmark? For such tasks, we can formulate evaluation generally as response = LM(prompt). T5 [Raﬀel et al. 2019]

页面图：`slides/p009.png`（本地）｜飞书图文版 P009

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P010 — What is a benchmark? · Large task collection bundles of many NL tasks

> 讲义文字（节选）：CS329Z: Engineering AI Agents What is a benchmark? Large task collection bundles of many NL tasks emerged for comprehensive evals. [Srivastava et. al 2023] [Wang et. al 2019] [Hendrycks et. al 2021] [Rajpurkar et al. 2016] [Wang et al. 2019] [Liang et al. 2023]

页面图：`slides/p010.png`（本地）｜飞书图文版 P010

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P011 — What is a benchmark? · As LMs became more capable, subsequence evalua

> 讲义文字（节选）：CS329Z: Engineering AI Agents What is a benchmark? As LMs became more capable, subsequence evaluations pose more diﬃcult tasks. ● Can LMs do well on tests that humans usually do? (e.g., SAT, AMC 12, AIME,  GRE, APhO, Bar Examination) ⇒ Examination benchmarks ● Can LMs respond well to open ended ques

页面图：`slides/p011.png`（本地）｜飞书图文版 P011

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P012 — Let’s brieﬂy review a bunch of popular, non-agentic LM

> 讲义文字（节选）：CS329Z: Engineering AI Agents Let’s brieﬂy review a bunch of popular, non-agentic LM  benchmarks. But for this class, we’re generally focused on  evaluations for LM agents.

页面图：`slides/p012.png`（本地）｜飞书图文版 P012

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P013 — Exam Benchmarks

> 讲义文字（节选）：CS329Z: Engineering AI Agents Exam Benchmarks

页面图：`slides/p013.png`（本地）｜飞书图文版 P013

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P014 — Massive Multitask Language Understanding (MMLU)

> 讲义文字（节选）：CS329Z: Engineering AI Agents Massive Multitask Language Understanding (MMLU) [Hendrycks 2020] Multiple Choice, Knowledge questions covering 57 domains.

页面图：`slides/p014.png`（本地）｜飞书图文版 P014

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P015 — MMLU-Pro

> 讲义文字（节选）：CS329Z: Engineering AI Agents MMLU-Pro [Wang 2024] 4 ⇒ 10 options, noise questions ended up getting removed.

页面图：`slides/p015.png`（本地）｜飞书图文版 P015

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P016 — Graduate-Level Google-Proof Q&A (GPQA)

> 讲义文字（节选）：CS329Z: Engineering AI Agents Graduate-Level Google-Proof Q&A (GPQA) [Rein 2023] An even harder exam written by PhD students.

页面图：`slides/p016.png`（本地）｜飞书图文版 P016

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P017 — Humanity’s Last Exam

> 讲义文字（节选）：CS329Z: Engineering AI Agents Humanity’s Last Exam [Phan 2025] And then an even harder one, both multiple choice and short answer

页面图：`slides/p017.png`（本地）｜飞书图文版 P017

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P018 — Chat Benchmarks

> 讲义文字（节选）：CS329Z: Engineering AI Agents Chat Benchmarks

页面图：`slides/p018.png`（本地）｜飞书图文版 P018

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P019 — AlpacaEval

> 讲义文字（节选）：CS329Z: Engineering AI Agents AlpacaEval [Leaderboard] Chat based evaluations use win rate or Elo as the main metric

页面图：`slides/p019.png`（本地）｜飞书图文版 P019

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P020 — ChatbotArena

> 讲义文字（节选）：CS329Z: Engineering AI Agents ChatbotArena [Chiang 2024] Extends AlpacaEval setup to live, in-the-wild prompts.

页面图：`slides/p020.png`（本地）｜飞书图文版 P020

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P021 — Safety Benchmarks

> 讲义文字（节选）：CS329Z: Engineering AI Agents Safety Benchmarks

页面图：`slides/p021.png`（本地）｜飞书图文版 P021

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P022 — HarmBench

> 讲义文字（节选）：CS329Z: Engineering AI Agents HarmBench [Mazeika 2024] How often can red-teaming attacks elicit harmful responses?

页面图：`slides/p022.png`（本地）｜飞书图文版 P022

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P023 — AIR-Bench

> 讲义文字（节选）：CS329Z: Engineering AI Agents AIR-Bench [Zeng 2024] 5694 prompts across 314 risk categories that LMs should refuse.

页面图：`slides/p023.png`（本地）｜飞书图文版 P023

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P024 — What is a benchmark? · Summary

> 讲义文字（节选）：CS329Z: Engineering AI Agents What is a benchmark? Summary ● We use benchmarks to measure if we’ve improved the behavior and/or  capabilities of an LM-based system. ● Benchmarks generally consist of a set of prompts (e.g., questions, instructions,  requests) along with a metric for reporting perform

页面图：`slides/p024.png`（本地）｜飞书图文版 P024

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P025 — Why benchmarks matter

> 讲义文字（节选）：CS329Z: Engineering AI Agents Why benchmarks matter

页面图：`slides/p025.png`（本地）｜飞书图文版 P025

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P026 — Why are benchmarks important?

> 讲义文字（节选）：CS329Z: Engineering AI Agents Why are benchmarks important? The concept of a benchmark is not unique to Natural Language Processing or AI. Computer Vision Recommender Systems Robotics ML for Science

页面图：`slides/p026.png`（本地）｜飞书图文版 P026

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P027 — Why are benchmarks important?

> 讲义文字（节选）：CS329Z: Engineering AI Agents Why are benchmarks important? Benchmarks are an important artifact for several reasons: 1. Measurement: They enable practitioners to develop their models, prompts,  scaﬀolds against empirical experiments. 2. Direction: They unite a ﬁeld around shared problems and reﬂect

页面图：`slides/p027.png`（本地）｜飞书图文版 P027

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P028 — The Dark Side of Benchmarks

> 讲义文字（节选）：CS329Z: Engineering AI Agents The Dark Side of Benchmarks Goodhart’s Law: "Any observed statistical regularity will tend to collapse once  pressure is placed upon it for control purposes." When a measure becomes a target, it ceases to be a good measure. “Grade essays by length  and you’ll get long  

页面图：`slides/p028.png`（本地）｜飞书图文版 P028

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P029 — Agent Benchmarks:

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agent Benchmarks: Task Deﬁnition + Evaluation Protocol

页面图：`slides/p029.png`（本地）｜飞书图文版 P029

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P030 — How do we generally deﬁne an agent benchmark?

> 讲义文字（节选）：CS329Z: Engineering AI Agents How do we generally deﬁne an agent benchmark? An agent benchmark asks a system to accomplish a task by acting in an  environment over many steps, then grades what it accomplished. Agent Benchmarks How do they diﬀer from exam, chat, safety, other benchmarks? ● Input: Not

页面图：`slides/p030.png`（本地）｜飞书图文版 P030

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P031 — Agent Benchmarks

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agent Benchmarks

页面图：`slides/p031.png`（本地）｜飞书图文版 P031

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P032 — Agent benchmarks can be modeled as 2 major components:

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agent benchmarks can be modeled as 2 major components: 1. Task formulation: Deﬁne the task you want to be solved 2. Evaluation protocol: Agent-speciﬁc parameters for how an  LM agent system should be run on the task.

页面图：`slides/p032.png`（本地）｜飞书图文版 P032

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P033 — Agent Benchmarks

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agent Benchmarks Benchmarks can be thought of as a task formulation + evaluation protocol

页面图：`slides/p033.png`（本地）｜飞书图文版 P033

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P034 — Task Formulation · Problem Statement: What are you asking your ag

> 讲义文字（节选）：CS329Z: Engineering AI Agents Task Formulation Problem Statement: What are you asking your agent to do? What is the deliverable  the agent is expected to produce?

页面图：`slides/p034.png`（本地）｜飞书图文版 P034

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P035 — Task Formulation · Environment: Where is your agent going to carr

> 讲义文字（节选）：CS329Z: Engineering AI Agents Task Formulation Environment: Where is your agent going to carry out this task? What initial assets  are available to the agent to complete this task?

页面图：`slides/p035.png`（本地）｜飞书图文版 P035

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P036 — Task Formulation · Veriﬁcation: How is the agent’s output scored?

> 讲义文字（节选）：CS329Z: Engineering AI Agents Task Formulation Veriﬁcation: How is the agent’s output scored?

页面图：`slides/p036.png`（本地）｜飞书图文版 P036

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P037 — Evaluation Protocol

> 讲义文字（节选）：CS329Z: Engineering AI Agents Evaluation Protocol Agent-speciﬁc parameters that aren’t tied to the benchmark. ● How many attempts / rollouts / runs per task? ● How does a rollout terminate? A maximum number of turns / wall clock time /  compute budget? By the agent’s own accord? ● What are the LM co

页面图：`slides/p037.png`（本地）｜飞书图文版 P037

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P038 — Case Studies: Let’s apply this framework to agent benchmarks

> 讲义文字（节选）：CS329Z: Engineering AI Agents Case Studies: Let’s apply this framework to agent benchmarks  spanning across coding, web, and user interaction domains.

页面图：`slides/p038.png`（本地）｜飞书图文版 P038

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P039 — TextWorld

> 讲义文字（节选）：CS329Z: Engineering AI Agents TextWorld [Côté 2018] A sandbox that procedurally generates text-adventure games; agents  read room descriptions and type commands to complete quests.

页面图：`slides/p039.png`（本地）｜飞书图文版 P039

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P040 — ALFWorld

> 讲义文字（节选）：CS329Z: Engineering AI Agents ALFWorld [Shridhar 2020] Household tasks (“put a clean mug in the coﬀee machine”) played  as text games that mirror a 3D simulator.

页面图：`slides/p040.png`（本地）｜飞书图文版 P040

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P041 — WebShop

> 讲义文字（节选）：CS329Z: Engineering AI Agents WebShop [Yao 2022] Buy a product matching a user’s instruction on a simulated e-commerce  site; graded by how well the purchased item matches.

页面图：`slides/p041.png`（本地）｜飞书图文版 P041

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P042 — SWE-bench

> 讲义文字（节选）：CS329Z: Engineering AI Agents SWE-bench [Jimenez 2023] Resolve real GitHub issues in popular Python repos; graded by  running the repo’s own unit tests.

页面图：`slides/p042.png`（本地）｜飞书图文版 P042

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P043 — WebArena

> 讲义文字（节选）：CS329Z: Engineering AI Agents WebArena [Zhou 2023] Complete everyday web tasks on self-hosted copies of real sites  (shopping, forums, GitLab, maps); graded on the outcome.

页面图：`slides/p043.png`（本地）｜飞书图文版 P043

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P044 — Tau-bench

> 讲义文字（节选）：CS329Z: Engineering AI Agents Tau-bench [Yao 2024] Customer-service agents follow domain policies while talking to an  LLM-simulated user; graded on the ﬁnal database state.

页面图：`slides/p044.png`（本地）｜飞书图文版 P044

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P045 — Terminal-bench

> 讲义文字（节选）：CS329Z: Engineering AI Agents Terminal-bench [Merrill 2026] 89 hard tasks from real workﬂows, done entirely in a terminal, each  with its own Docker environment and tests.

页面图：`slides/p045.png`（本地）｜飞书图文版 P045

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P046 — OSWorld

> 讲义文字（节选）：CS329Z: Engineering AI Agents OSWorld [Xie 2024] Complete real desktop tasks across apps in a full operating system,  working from screenshots; graded by checking the ﬁnal system state.

页面图：`slides/p046.png`（本地）｜飞书图文版 P046

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P047 — CodeClash

> 讲义文字（节选）：CS329Z: Engineering AI Agents CodeClash [Yang 2025] Agents improve their codebases across multi-round tournaments, then  compete head-to-head in code arenas; given goals, not instructions.

页面图：`slides/p047.png`（本地）｜飞书图文版 P047

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P048 — BrowseComp

> 讲义文字（节选）：CS329Z: Engineering AI Agents BrowseComp [Wei 2025] Find obscure facts that take persistent, creative web browsing to track  down but are easy to verify once found.

页面图：`slides/p048.png`（本地）｜飞书图文版 P048

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P049 — VendingBench

> 讲义文字（节选）：CS329Z: Engineering AI Agents VendingBench [Backlund 2025] Run a simulated vending-machine business over many days  (inventory, pricing, suppliers); scored by ﬁnal net worth.

页面图：`slides/p049.png`（本地）｜飞书图文版 P049

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P050 — AIRS-bench

> 讲义文字（节选）：CS329Z: Engineering AI Agents AIRS-bench [Lupidi 2026] 20 ML research tasks drawn from state-of-the-art papers; agents go  from idea to experiments w/o baseline code and are scored against human SOTA.

页面图：`slides/p050.png`（本地）｜飞书图文版 P050

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P051 — What makes a benchmark “good”?

> 讲义文字（节选）：CS329Z: Engineering AI Agents What makes a benchmark “good”?

页面图：`slides/p051.png`（本地）｜飞书图文版 P051

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P052 — “Good” Benchmarks

> 讲义文字（节选）：CS329Z: Engineering AI Agents “Good” Benchmarks A “good” benchmark encompasses a number of qualities. We put forth several, but  there are certainly other properties worth consideration! ● Challenging ● Natural ● Discriminative ● Easy to Run ● Easy to Verify ● Interpretable ● Durable (a) There is a 

页面图：`slides/p052.png`（本地）｜飞书图文版 P052

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P053 — “Good” Benchmarks

> 讲义文字（节选）：CS329Z: Engineering AI Agents “Good” Benchmarks A “good” benchmark encompasses a number of qualities. We put forth several, but  there are certainly other properties worth consideration! ● Challenging ● Natural ● Discriminative ● Easy to Run ● Easy to Verify ● Interpretable ● Durable (a) There is a 

页面图：`slides/p053.png`（本地）｜飞书图文版 P053

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P054 — Challenging

> 讲义文字（节选）：CS329Z: Engineering AI Agents Challenging Tasks should be suﬃciently diﬃcult to point out behavioral or capability gaps.

页面图：`slides/p054.png`（本地）｜飞书图文版 P054

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P055 — Natural

> 讲义文字（节选）：CS329Z: Engineering AI Agents Natural Or, realistic. Tasks reﬂect what people want, not diﬃcult for the sake of diﬃculty.

页面图：`slides/p055.png`（本地）｜飞书图文版 P055

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P056 — Discriminative

> 讲义文字（节选）：CS329Z: Engineering AI Agents Discriminative A benchmark that distinguishes between LMs surfaces ﬁne-grained discrepancies

页面图：`slides/p056.png`（本地）｜飞书图文版 P056

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P057 — Easy to Run

> 讲义文字（节选）：CS329Z: Engineering AI Agents Easy to Run Make your benchmark runnable with as few commands (1 ideally) as possible. Avoid  a set up that requires too many steps for others to reproduce. ● Have 1 script that sets up everything ● Make system requirements explicit ● Expose conﬁgurations easily (set vi

页面图：`slides/p057.png`（本地）｜飞书图文版 P057

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P058 — Easy to Verify

> 讲义文字（节选）：CS329Z: Engineering AI Agents Easy to Verify A diﬃcult, natural task: “Write a really good TV show”. Easy-to-verify means a task’s  veriﬁcation should be (a) smoothly runnable, and (b) is a useful metric. LM-as-a-Judge Live Evaluation Heuristics Have an LM score the script  against a rubric. Release

页面图：`slides/p058.png`（本地）｜飞书图文版 P058

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P059 — Interpretable

> 讲义文字（节选）：CS329Z: Engineering AI Agents Interpretable Easy to understand how the model acted on the task. Trajectories can be analyzed.

页面图：`slides/p059.png`（本地）｜飞书图文版 P059

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P060 — Durable

> 讲义文字（节选）：CS329Z: Engineering AI Agents Durable Resists contamination and gaming. The score is meaningful with respect to the  capability that it attempts to measure. Ensure task can’t be reward hacked.

页面图：`slides/p060.png`（本地）｜飞书图文版 P060

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P061 — Benchmarks Lifecycle

> 讲义文字（节选）：CS329Z: Engineering AI Agents Benchmarks Lifecycle Propose ⇒ Adapt ⇒ Saturate ⇒ Replace ● Exams: MMLU ⇒ MMLU-Pro ⇒ GPQA ⇒ HLE ● Math: GSM8K ⇒ MATH ⇒ AIME ⇒ FrontierMath ● Chat: MT-Bench ⇒ AlpacaEval (length-controlled) ⇒ Arena-Hard ● Coding: SWE-bench Veriﬁed ⇒ Multilingual ⇒ Pro ⇒ DeepSWE ● CUA / W

页面图：`slides/p061.png`（本地）｜飞书图文版 P061

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P062 — “Good” Benchmarks Checklist

> 讲义文字（节选）：CS329Z: Engineering AI Agents “Good” Benchmarks Checklist ❏ Challenging: Is there headroom for the model to improve? ❏ Natural: Are the tasks something that reﬂects real work? ❏ Discriminative: Does it separate the systems you care about? ❏ Easy to Run: Can a classmate run it in an afternoon? ❏ Easy

页面图：`slides/p062.png`（本地）｜飞书图文版 P062

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P063 — What makes a score trustworthy?

> 讲义文字（节选）：CS329Z: Engineering AI Agents What makes a score trustworthy?

页面图：`slides/p063.png`（本地）｜飞书图文版 P063

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P064 — What makes a score trustworthy?

> 讲义文字（节选）：CS329Z: Engineering AI Agents What makes a score trustworthy? Good benchmarks provides guidelines for eﬀective task formulations. Score trustworthiness is about best practices to respect the evaluation protocol.

页面图：`slides/p064.png`（本地）｜飞书图文版 P064

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P065 — Fair

> 讲义文字（节选）：CS329Z: Engineering AI Agents Fair Follow the protocol to ensure numbers across a leaderboard are comparable. Match the benchmark’s ● Scaﬀold + Tools ● Turn / Time / Cost Budgets ● Model settings ● Attempts per task ● Internet + Resource access If you deviate, be clear how and why!

页面图：`slides/p065.png`（本地）｜飞书图文版 P065

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P066 — Reproducible

> 讲义文字（节选）：CS329Z: Engineering AI Agents Reproducible Make all model, system details explicit so that others can get the same number. Match the benchmark’s ● Scaﬀold + Tools ● Turn / Time / Cost Budgets ● Model settings ● Attempts per task ● Internet + Resource access If you deviate, be clear how and why!

页面图：`slides/p066.png`（本地）｜飞书图文版 P066

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P067 — Transparent

> 讲义文字（节选）：CS329Z: Engineering AI Agents Transparent Report more than the numbers: runs, error bars, costs, settings Interpretation: At face value, 70% > 67%, but with more information: the 3% gap sits  inside the error bars, and higher scores cost 3x more per task.

页面图：`slides/p067.png`（本地）｜飞书图文版 P067

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P068 — Honest

> 讲义文字（节选）：CS329Z: Engineering AI Agents Honest Use the test set to measure performance, never to tune or optimize for it. Don’t tune on test Don’t cherry-pick runs Ship the system you  report In the 2015, ImageNet  competition, a team was  disqualiﬁed for submitting  to the test set too many  times. Reporting

页面图：`slides/p068.png`（本地）｜飞书图文版 P068

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P069 — Trustworthy Score Checklist

> 讲义文字（节选）：CS329Z: Engineering AI Agents Trustworthy Score Checklist ❏ Fair: Did you use the benchmark’s harness, budget, and settings? If not, did  you say how you deviated? ❏ Reproducible: Are the model snapshot, harness, dataset, and image versions  pinned and recorded? ❏ Transparent: Did you report runs, e

页面图：`slides/p069.png`（本地）｜飞书图文版 P069

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P070 — Summary

> 讲义文字（节选）：CS329Z: Engineering AI Agents Summary

页面图：`slides/p070.png`（本地）｜飞书图文版 P070

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P071 — Summary

> 讲义文字（节选）：CS329Z: Engineering AI Agents Summary ● To improve LM-based agent systems, we must know how to measure their  behavior and performance. Benchmarks are the main vehicle for doing this. ● Benchmarks can be conceptually decomposed into 3 key components: a  problem statement, an environment, and a metri

页面图：`slides/p071.png`（本地）｜飞书图文版 P071

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。
