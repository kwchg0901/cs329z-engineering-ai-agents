# L19 主动式 Agent

> 课程：《Agent 工程进阶——Stanford CS329Z 中文改编》｜L19 · 全页底稿 · 页级索引
> Proactive Agents

**导航**：[全页底稿总索引](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/01-page-index.md) ｜ 本讲 Git 目录：`docs/course/L19-proactive-agents` ｜ 图文版（带页面图）不入库，只在本机 `page_index.md` 与飞书图文版里看

> **全页底稿（文字版）**：该讲 PDF 的每一页都在这里，按页号排列，供检索、引用和写批注。
> 源文件：`W11-lecture19.pdf`｜页数：59。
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
| P001 | Proactive Agents |
| P002 | Announcements |
| P003 | Overview · Why proactive agents now (10 min) |
| P004 | Personal & Proactive Agent |
| P005 | Why Proactive Agents Now |
| P006 | Reactive vs. Proactive Agent |
| P007 | Comparison btw Reactive vs. Proactive Agents |
| P008 | Benefits of Proactive Agents |
| P009 | 1970s: User Models |
| P010 | 1980s: GOMS and KLM |
| P011 | 1990s: Interface Agents |
| P012 | 1990s: Mixed-Initiative Systems (Horvitz, 1999) |
| P013 | 1990s: Mixed-Initiative Systems (Horvitz, 1999) |
| P014 | Overview · Why proactive agents now (10 min) |
| P015 | Proactive Agents |
| P016 | Key Components of Proactive Agents |
| P017 | OpenClaw: Mac Mini and Cloud API |
| P018 | OpenClaw: Agents and Templates |
| P019 | Always-On Agent (Anthropic 2026) |
| P020 | How these Components Fit Together |
| P021 | Overview · Why proactive agents now (10 min) |
| P022 | Always-On Agents: Three Designs |
| P023 | （无文字） |
| P024 | @diyi, where is your |
| P025 | Each Step in GUM Parameterized by LLMs |
| P026 | GUMBO: Proactive and Private Assistant on top of GUM |
| P027 | GUMBO: When to Suggest |
| P028 | （无文字） |
| P029 | Evaluating GUMBO |
| P030 | Overview · Why proactive agents now (10 min) |
| P031 | （无文字） |
| P032 | Next Action Prediction (NAP) |
| P033 | Formulate Next Action Prediction (NAP) |
| P034 | NAPsack: Labeling Interaction Data at Scale |
| P035 | LongNAP: Long-context Next Action Prediction |
| P036 | 𝓏retrieve ~ 𝑝𝜃⋅\|ℇ𝑡−𝑘:𝑡 |
| P037 | Some users are more predictable than others |
| P038 | LongNAP is likely to |
| P039 | Overview · Why proactive agents now (10 min) |
| P040 | Evaluating Proactivity |
| P041 | Scoring Proactive Agent (Lu et al., 2024) |
| P042 | Synthetic Data to Train Proactive Agent |
| P043 | Performance on the Constructed ProactiveBench |
| P044 | Scoring both Timing vs. Content (Tang et al., 2026) |
| P045 | Results on When / How to Assist |
| P046 | Case Study: Build Proactive Agent Coco |
| P047 | Dual-Agent Architecture for Proactive Agent |
| P048 | 1: User reactions |
| P049 | Two Learning Signals for Observer Agent |
| P050 | Deep Personalization Improves Proactive Support |
| P051 | Overview · Why proactive agents now (10 min) |
| P052 | Privacy vs. Proactive Agent |
| P053 | Privacy vs. Proactive Agent: Issues |
| P054 | Privacy vs. Proactive Agent: Mitigations |
| P055 | On-device/Local Compute for Proactive Agent |
| P056 | Deeper into the Agentic System Stack |
| P057 | Summary |
| P058 | Open Questions for Proactive Agent |
| P059 | Congrats on finishing CS329Z : ) |

</details>

## 逐页

### P001 — Proactive Agents

> 讲义文字（节选）：CS 329Z:Engineering AI Agents Proactive Agents Diyi Yang

页面图：`slides/p001.png`（本地）｜飞书图文版 P001

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P002 — Announcements

> 讲义文字（节选）：Announcements Final Presentation • 3:30-6:30pm, Dec 9th  • <=7 mins presentation & 3 mins QA  “Leaving the Lab” by Braden Hancock  • Today 2:35-2:50pm  2

页面图：`slides/p002.png`（本地）｜飞书图文版 P002

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P003 — Overview · Why proactive agents now (10 min)

> 讲义文字（节选）：Overview • Why proactive agents now (10 min) • Perceive: the always-on loop (5 min) • Model: learning the user (15 min) • Predict: the next action (10 min) • Act: when to help, and how to judge it (20 min) • Privacy and open questions (5 min) 3 Learning objective: Explain how a proactive agent uses 

页面图：`slides/p003.png`（本地）｜飞书图文版 P003

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P004 — Personal & Proactive Agent

> 讲义文字（节选）：Personal & Proactive Agent  4 OpenClaw (open source), Jan 2026 Computer (Perplexity), Feb 2026 Gemini Spark (Google), May 2026 Siri AI (Apple), Jun 2026 Grok Bot (xAI), Aug 2026 Muse (Meta), Sep 2026 dots (OpenAI), Sep 2026 Claude Duet (Anthropic), Oct 2026

页面图：`slides/p004.png`（本地）｜飞书图文版 P004

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P005 — Why Proactive Agents Now

> 讲义文字（节选）：Why Proactive Agents Now • Models are getting better at understanding user intent • Long-horizon tasks become possible • Running a model in the background gets cheaper • Agents can reach email, calendar, and files through tools & MCPs • Memory carries context across sessions 5

页面图：`slides/p005.png`（本地）｜飞书图文版 P005

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P006 — Reactive vs. Proactive Agent

> 讲义文字（节选）：Reactive vs. Proactive Agent Reactive Agent: Wait for an explicit instruction The user must specify everything Limited model of you Proactive Agent: Anticipate what you need; act before you ask Fill in unstated goals, contexts, preferences  Evolving model of you

页面图：`slides/p006.png`（本地）｜飞书图文版 P006

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P007 — Comparison btw Reactive vs. Proactive Agents

> 讲义文字（节选）：Comparison btw Reactive vs. Proactive Agents (Lu et al., 2024)

页面图：`slides/p007.png`（本地）｜飞书图文版 P007

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P008 — Benefits of Proactive Agents

> 讲义文字（节选）：Benefits of Proactive Agents  Higher productivity  (chen et al., 2025) Lower prompting burden   Asynchronous work  chatgpt pulse (Openai, 2025)

页面图：`slides/p008.png`（本地）｜飞书图文版 P008

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P009 — 1970s: User Models

> 讲义文字（节选）：1970s: User Models Good Regulator theorem  (Conant & Ashby, 1970): any  system that regulates another  must contain a model of it.  (Finin's GUMS, 1979)

页面图：`slides/p009.png`（本地）｜飞书图文版 P009

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P010 — 1980s: GOMS and KLM

> 讲义文字（节选）：1980s: GOMS and KLM KLM & GOMS (Card, Moran & Newell, 1983): model how an expert reaches a goal

页面图：`slides/p010.png`（本地）｜飞书图文版 P010

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P011 — 1990s: Interface Agents

> 讲义文字（节选）：1990s: Interface Agents Interface agents (Maes & Kozierok, 1993): Learn from past user actions and use  confidence to decide when to suggest or act.

页面图：`slides/p011.png`（本地）｜飞书图文版 P011

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P012 — 1990s: Mixed-Initiative Systems (Horvitz, 1999)

> 讲义文字（节选）：1990s: Mixed-Initiative Systems (Horvitz, 1999) 12 A  agent acts  G  user has the goal  p = p(G | E)  the goal is real, given evidence E

页面图：`slides/p012.png`（本地）｜飞书图文版 P012

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P013 — 1990s: Mixed-Initiative Systems (Horvitz, 1999)

> 讲义文字（节选）：1990s: Mixed-Initiative Systems (Horvitz, 1999) 1 Value-added automation 2 Uncertainty about user goals 3 User’s attention and timing 4 Costs, benefits, uncertainty →  ideal action 5 Dialog to resolve key  uncertainties 6 Direct invocation and  termination 7 Minimize cost of poor guesses 8 Scope pre

页面图：`slides/p013.png`（本地）｜飞书图文版 P013

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P014 — Overview · Why proactive agents now (10 min)

> 讲义文字（节选）：Overview • Why proactive agents now (10 min) • Perceive: the always-on loop (5 min) • Model: learning the user (15 min) • Predict: the next action (10 min) • Act: when to help, and how to judge it (20 min) • Privacy and open questions (5 min) 14

页面图：`slides/p014.png`（本地）｜飞书图文版 P014

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P015 — Proactive Agents

> 讲义文字（节选）：Proactive Agents Perceive Observe the user: interactions, everyday computer use Model Infer latent structure: preferences, knowledge, goals, habits Predict Anticipate what the user will do and need next Act Decide whether, when and how to help

页面图：`slides/p015.png`（本地）｜飞书图文版 P015

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P016 — Key Components of Proactive Agents

> 讲义文字（节选）：Key Components of Proactive Agents Environment Perceive & observe continuously, e.g., screen, apps, calendar Memory User model across sessions, such as preferences, goals, habits Planning & Reasoning Predicts the next suggestion and drafts the help LLM Core Tools Retrieval, coding, or computer use i

页面图：`slides/p016.png`（本地）｜飞书图文版 P016

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P017 — OpenClaw: Mac Mini and Cloud API

> 讲义文字（节选）：OpenClaw: Mac Mini and Cloud API Your phone Mac mini at home Cloud model API Chat app Telegram, WhatsApp,  iMessage OpenClaw Gateway Always on: reads files,  controls apps Runs the model Paid per use message reply Chat  request Token  stream

页面图：`slides/p017.png`（本地）｜飞书图文版 P017

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P018 — OpenClaw: Agents and Templates

> 讲义文字（节选）：OpenClaw: Agents and Templates 18 Instructions What the job is and  where it stops Skills Steps to follow  each time Plugins, MCP Tools and services,  shared across agents Automations Runs w/o  being  asked (e.g.,  scheduled) https://huggingface.co/blog/chansung/openclaw-on-demand  https://huggingfa

页面图：`slides/p018.png`（本地）｜飞书图文版 P018

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P019 — Always-On Agent (Anthropic 2026)

> 讲义文字（节选）：Always-On Agent (Anthropic 2026) 19 The loop: event inbox, timers, memory, permissions, outbox https://claude.com/resources/articles/building-always-on-agents

页面图：`slides/p019.png`（本地）｜飞书图文版 P019

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P020 — How these Components Fit Together

> 讲义文字（节选）：How these Components Fit Together 20 Always on: each run is brief, but the cycle never stops

页面图：`slides/p020.png`（本地）｜飞书图文版 P020

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P021 — Overview · Why proactive agents now (10 min)

> 讲义文字（节选）：Overview • Why proactive agents now (10 min) • Perceive: the always-on loop (5 min) • Model: learning the user (15 min) • Predict: the next action (10 min) • Act: when to help, and how to judge it (20 min) • Privacy and open questions (5 min) 21

页面图：`slides/p021.png`（本地）｜飞书图文版 P021

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P022 — Always-On Agents: Three Designs

> 讲义文字（节选）：Always-On Agents: Three Designs 22 OpenClaw Anthropic General User Model Wakes on Messages &  scheduled automations Events and timers What the user does on  screen Remembers in Markdown files Memory files Propositions about the  user, with confidence Acts through Skills, MCP servers Tools, within pe

页面图：`slides/p022.png`（本地）｜飞书图文版 P022

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P023 — （无文字）

> 讲义文字（节选）：（无文字）

页面图：`slides/p023.png`（本地）｜飞书图文版 P023

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P024 — @diyi, where is your

> 讲义文字（节选）：@diyi, where is your  talk slides? Procrastinated on  slides for the talk I drafted a message to your student  Omar: if you send it, he will finish  talk slides for you SAIL   seminar Slides credit to Omar Shaikh

页面图：`slides/p024.png`（本地）｜飞书图文版 P024

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P025 — Each Step in GUM Parameterized by LLMs

> 讲义文字（节选）：Each Step in GUM Parameterized by LLMs Bank statement:  -$23,456 Observe and Audit Transcribe screenshots in detail Privacy assessment via contextual integrity    Retrieve  Fetch similar propositions Propose Propose new propositions   Revise  Skip, merge, or update propositions   Procrastinated on  

页面图：`slides/p025.png`（本地）｜飞书图文版 P025

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P026 — GUMBO: Proactive and Private Assistant on top of GUM

> 讲义文字（节选）：GUMBO: Proactive and Private Assistant on top of GUM I drafted a message to your student  Omar: if you send it , he will finish talk  slides for you Searching across all students  GUM GUMBO 0.6 0.8 1.0 Procrastinated on  slides for the talk Shaikh, Omar, Shardul Sapkota, Shan Rizvi, Eric Horvitz, Jo

页面图：`slides/p026.png`（本地）｜飞书图文版 P026

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P027 — GUMBO: When to Suggest

> 讲义文字（节选）：GUMBO: When to Suggest 𝐸𝑈𝑖𝑛𝑡𝑒𝑟𝑟𝑢𝑝𝑡= 𝑷𝝉⋅𝑩+ 1 −𝑷𝝉 ⋅(−𝑪𝑭𝑷) 𝐸𝑈¬ 𝑖𝑛𝑡𝑒𝑟𝑟𝑢𝑝𝑡= 𝑷𝝉⋅(−𝑪𝑭𝑵) + 1 −𝑷𝝉 ⋅0 𝐸𝑈𝑖𝑛𝑡𝑒𝑟𝑟𝑢𝑝𝑡> 𝐸𝑈¬ 𝑖𝑛𝑡𝑒𝑟𝑟𝑢𝑝𝑡 Trigger Condition:  Confidence that the  suggestion is useful Benefit of completing  a useful suggestion Cost of false positive  (unhelpful suggestion) Cost of false negative  (miss

页面图：`slides/p027.png`（本地）｜飞书图文版 P027

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P028 — （无文字）

> 讲义文字（节选）：（无文字）

页面图：`slides/p028.png`（本地）｜飞书图文版 P028

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P029 — Evaluating GUMBO

> 讲义文字（节选）：Evaluating GUMBO

页面图：`slides/p029.png`（本地）｜飞书图文版 P029

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P030 — Overview · Why proactive agents now (10 min)

> 讲义文字（节选）：Overview • Why proactive agents now (10 min) • Perceive: the always-on loop (5 min) • Model: learning the user (15 min) • Predict: the next action (10 min) • Act: when to help, and how to judge it (20 min) • Privacy and open questions (5 min) 30

页面图：`slides/p030.png`（本地）｜飞书图文版 P030

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P031 — （无文字）

> 讲义文字（节选）：（无文字）

页面图：`slides/p031.png`（本地）｜飞书图文版 P031

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P032 — Next Action Prediction (NAP)

> 讲义文字（节选）：Next Action Prediction (NAP) 32 NAP operates over event sequences ℇ= {𝑒1, 𝑒2, … 𝑒𝑇}  and predicts future events given recent context Omar Shaikh, Valentin Teutschbein, Kanishk Gandhi, Yikun Chi, Nick Haber, Thomas Robinson, Nilam Ram, Byron Reeves, Sherry Yang, Michael S. Bernstein, and  Diyi Yang. 

页面图：`slides/p032.png`（本地）｜飞书图文版 P032

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P033 — Formulate Next Action Prediction (NAP)

> 讲义文字（节选）：Formulate Next Action Prediction (NAP) 33 Context; recent event history Next actions: predicted events VLM policy Future context window size Past context window size  ℇ𝑡+1:𝑡+ℎ ~ 𝑝𝜃 𝜋⋅|ℇ𝑡−𝑘:𝑡

页面图：`slides/p033.png`（本地）｜飞书图文版 P033

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P034 — NAPsack: Labeling Interaction Data at Scale

> 讲义文字（节选）：NAPsack: Labeling Interaction Data at Scale 34 1800h of screen use, 1.9M screenshots, 360K annotated actions

页面图：`slides/p034.png`（本地）｜飞书图文版 P034

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P035 — LongNAP: Long-context Next Action Prediction

> 讲义文字（节选）：35 LongNAP: Long-context Next Action Prediction

页面图：`slides/p035.png`（本地）｜飞书图文版 P035

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P036 — 𝓏retrieve ~ 𝑝𝜃⋅|ℇ𝑡−𝑘:𝑡

> 讲义文字（节选）：36 𝓏retrieve ~ 𝑝𝜃⋅|ℇ𝑡−𝑘:𝑡 𝐷= ℛ(𝓏retrieve) 𝓏predict ~ 𝑝𝜃⋅|ℇ𝑡−𝑘:𝑡, 𝓏retrieve, 𝐷 ℇ𝑡+1:𝑡+ℎ ~ 𝜋𝜃⋅|ℇ𝑡−𝑘:𝑡, 𝐷, 𝓏predict You get reward by just “watching and waiting”

页面图：`slides/p036.png`（本地）｜飞书图文版 P036

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P037 — Some users are more predictable than others

> 讲义文字（节选）：Some users are more predictable than others 37 LongNAP outperforms baselines by 39.4%

页面图：`slides/p037.png`（本地）｜飞书图文版 P037

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P038 — LongNAP is likely to

> 讲义文字（节选）：38 LongNAP is likely to  retrieve over a  substantial part of  its past context to  predict what a user  will do next The user’s actions suggest a habitual and possibly patterned behavior of  completing surveys and managing their Yahoo Mail inbox. This could  involve clicking ”Next” on a survey to ”

页面图：`slides/p038.png`（本地）｜飞书图文版 P038

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P039 — Overview · Why proactive agents now (10 min)

> 讲义文字（节选）：Overview • Why proactive agents now (10 min) • Perceive: the always-on loop (5 min) • Model: learning the user (15 min) • Predict: the next action (10 min) • Act: when to help, and how to judge it (20 min) • Privacy and open questions (5 min) 39

页面图：`slides/p039.png`（本地）｜飞书图文版 P039

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P040 — Evaluating Proactivity

> 讲义文字（节选）：Evaluating Proactivity  40 Timing When to chime  When to stay quiet Boundaries What not to suggest Contextual integrity Relevance What to suggest Context appropriateness  Outcome Tasks completion User preference

页面图：`slides/p040.png`（本地）｜飞书图文版 P040

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P041 — Scoring Proactive Agent (Lu et al., 2024)

> 讲义文字（节选）：Scoring Proactive Agent (Lu et al., 2024)  𝑃𝑡= 𝑓𝜃𝐸𝑡, 𝐴𝑡 𝑃𝑡 denotes the prediction about possible task at  time t, and can be nothing if no task is needed  𝑅𝑡= 𝑔(𝑃𝑡, 𝐴𝑡) 𝑅𝑡 indicates acceptance or rejection, conditioned  on whether the user needs assistance  max 𝜃 𝔼[𝑅𝑡] Maximize the  expected  accept

页面图：`slides/p041.png`（本地）｜飞书图文版 P041

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P042 — Synthetic Data to Train Proactive Agent

> 讲义文字（节选）：Synthetic Data to Train Proactive Agent Reward model: • Humans accept or reject predicted tasks • Model learns that judgment: 91.8% F1 • Then scores any agent automatically

页面图：`slides/p042.png`（本地）｜飞书图文版 P042

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P043 — Performance on the Constructed ProactiveBench

> 讲义文字（节选）：Performance on the Constructed ProactiveBench

页面图：`slides/p043.png`（本地）｜飞书图文版 P043

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P044 — Scoring both Timing vs. Content (Tang et al., 2026)

> 讲义文字（节选）：Scoring both Timing vs. Content (Tang et al., 2026) Timing: When to Assist  • Screen-record user activities and determines the optimal moment to intervene 𝐵𝑡= 𝑓𝑤ℎ𝑒𝑛𝑈, 𝑂1:𝑡∈{0, 1} • Eval: accuracy, precision, recall Relevance: How to Assist  • Generate contextual appropriate content  𝐶𝑡= 𝑓ℎ𝑜𝑤𝑈, 𝑂1:𝑡∈

页面图：`slides/p044.png`（本地）｜飞书图文版 P044

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P045 — Results on When / How to Assist

> 讲义文字（节选）：45 Results on When / How to Assist

页面图：`slides/p045.png`（本地）｜飞书图文版 P045

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P046 — Case Study: Build Proactive Agent Coco

> 讲义文字（节选）：Case Study:  Build Proactive Agent Coco https://github.com/collaborative-agents/coco

页面图：`slides/p046.png`（本地）｜飞书图文版 P046

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P047 — Dual-Agent Architecture for Proactive Agent

> 讲义文字（节选）：Dual-Agent Architecture for Proactive Agent Always-on observer agent learning to trigger proactive support at  the right timing; execution agent triggered on demand Yijia Shao, Song Bian, Junxian Guo, Jindong Jiang, Zhen Dong, Huizi Mao, Diyi Yang, and Song Han.  "Deep Personalization: Continuous Co

页面图：`slides/p047.png`（本地）｜飞书图文版 P047

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P048 — 1: User reactions

> 讲义文字（节选）：1: User reactions  • Thumb up/down,  engage/dismiss • Modification in the actual  user prompt • User ask Coco directly User Needs Help (𝑁𝑡= 1) User Does Not Need Help (𝑁𝑡= 0) Agent Prompts (𝑃𝑡≠∅) Agent Does Not Prompt (𝑃𝑡= ∅) Correct Detection 𝑁𝑡= 1, 𝑃𝑡≠∅ False  Detection 𝑁𝑡= 0, 𝑃𝑡≠∅ Missed  Needed 

页面图：`slides/p048.png`（本地）｜飞书图文版 P048

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P049 — Two Learning Signals for Observer Agent

> 讲义文字（节选）：Two Learning Signals for Observer Agent 2: Analyze  workflows Evidence of needing  assistance based on  heuristics, such as  repeatedly performing  the same operation,  becoming stuck etc

页面图：`slides/p049.png`（本地）｜飞书图文版 P049

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P050 — Deep Personalization Improves Proactive Support

> 讲义文字（节选）：Deep Personalization Improves Proactive Support  Timing Appropriateness 1-week user study N = 10 Macro-averaged F1 proxy 2.59× 0.199 Before 0.515 After

页面图：`slides/p050.png`（本地）｜飞书图文版 P050

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P051 — Overview · Why proactive agents now (10 min)

> 讲义文字（节选）：Overview • Why proactive agents now (10 min) • Perceive: the always-on loop (5 min) • Model: learning the user (15 min) • Predict: the next action (10 min) • Act: when to help, and how to judge it (20 min) • Privacy and open questions (5 min) 51

页面图：`slides/p051.png`（本地）｜飞书图文版 P051

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P052 — Privacy vs. Proactive Agent

> 讲义文字（节选）：Privacy vs. Proactive Agent 52 “If I didn’t know and trust you, I would never install this thing”

页面图：`slides/p052.png`（本地）｜飞书图文版 P052

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P053 — Privacy vs. Proactive Agent: Issues

> 讲义文字（节选）：Privacy vs. Proactive Agent: Issues Contextual privacy Information flows that fit their context Always-on observation Screen, messages, calendar, location Bystander data Other people's messages and emails Sensitive inference Health, finances, etc..  Unprompted disclosure Wrong action, wrong audience

页面图：`slides/p053.png`（本地）｜飞书图文版 P053

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P054 — Privacy vs. Proactive Agent: Mitigations

> 讲义文字（节选）：Privacy vs. Proactive Agent: Mitigations Contextual privacy Always-on observation Bystander data Sensitive inference Unprompted disclosure Prompt injection 54 Contextual integrity check Minimal/on-device/local capture Third-party redaction Opt-in sensitive topics Confirm before sharing Untrusted-con

页面图：`slides/p054.png`（本地）｜飞书图文版 P054

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P055 — On-device/Local Compute for Proactive Agent

> 讲义文字（节选）：On-device/Local Compute for Proactive Agent 55 Qwen3.5-35B-A3B-FP8 on DGX Spark: TTFT 2.8s, latency 7.5s  Meets Coco's real-time interaction requirement ✓ Coco Deployment Naive Deployment Yijia Shao, Song Bian, Junxian Guo, Jindong Jiang, Zhen Dong, Huizi Mao, Diyi Yang, and Song Han.  "Deep Persona

页面图：`slides/p055.png`（本地）｜飞书图文版 P055

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P056 — Deeper into the Agentic System Stack

> 讲义文字（节选）：Deeper into the Agentic System Stack One local GPU can both run the observer and keep training it on your feedback https://nvlabs.github.io/deep-personalization/

页面图：`slides/p056.png`（本地）｜飞书图文版 P056

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P057 — Summary

> 讲义文字（节选）：Summary ✅Why proactive agents now ✅Perceive: the always-on loop: events, timers and screen observation ✅Model: a user model (GUM) turns observations into propositions  ✅Predict: next actions are learnable, and more so for habitual users ✅Act: when to help, and how to judge it: timing is the hard par

页面图：`slides/p057.png`（本地）｜飞书图文版 P057

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P058 — Open Questions for Proactive Agent

> 讲义文字（节选）：Open Questions for Proactive Agent When is the right time for proactively  interrupting? How do we know the help was useful? What should the agent keep, forget, or never use? How does it act safely? Are always-on agents affordable, and for whom?  Whose agent is it? A platform's agent may carry  cert

页面图：`slides/p058.png`（本地）｜飞书图文版 P058

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P059 — Congrats on finishing CS329Z : )

> 讲义文字（节选）：Congrats on finishing CS329Z : )

页面图：`slides/p059.png`（本地）｜飞书图文版 P059

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。
