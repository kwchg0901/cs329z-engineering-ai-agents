# L04 工具使用与函数调用

> 课程：《Agent 工程进阶——Stanford CS329Z 中文改编》｜L04 · 全页底稿 · 页级索引
> Tool Use & Function Calling

**导航**：[全页底稿总索引](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/01-page-index.md) ｜ 本讲 Git 目录：`docs/course/L04-tool-use` ｜ 图文版（带页面图）不入库，只在本机 `page_index.md` 与飞书图文版里看

> **全页底稿（文字版）**：该讲 PDF 的每一页都在这里，按页号排列，供检索、引用和写批注。
> 源文件：`W03-lecture04.pdf`｜页数：68。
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
| P001 | Tool Use |
| P002 | Announcements |
| P003 | Lecture Overview · Wrap up RAG (5 mins) |
| P004 | Issues with RAG |
| P005 | Problem: How many documents can we use? |
| P006 | LM’s can’t pay attention to the entire context [Liu+ 2023] |
| P007 | Retriever performance |
| P008 | LLMs citation and hallucinations |
| P009 | Outputs are easy to read / appear useful to rater (1-5 scale) |
| P010 | LLMs citation and hallucinations |
| P011 | （图示页） |
| P012 | （图示页） |
| P013 | Issues with RAG |
| P014 | Lecture Overview · Wrap up RAG (5 mins) |
| P015 | LLMs Cannot Solving That? |
| P016 | LLMs Struggle as Task Complexity Increases |
| P017 | Why Tools? |
| P018 | What Are Tools? |
| P019 | Scenarios of Tool Use |
| P020 | Basic Tool Use Examples |
| P021 | Lecture Overview · Wrap up RAG (5 mins) |
| P022 | LLMs can teach themselves to use tools (Schick et al., 2023) |
| P023 | Toolformer: Candidate Tools |
| P024 | Toolformer: Method |
| P025 | Toolformer: (1) Sample API Calls |
| P026 | Toolformer: (2) Execute API Calls |
| P027 | Toolformer: (3) Filter API Calls |
| P028 | Toolformer: (3) Filter API Calls - Example |
| P029 | Example Text and Usefulness Scores |
| P030 | Toolformer Result on Diverse Tasks |
| P031 | GPT-2 Models with and without Toolformer |
| P032 | View Tools as “Words”? Toolken GPT [Hao et al., 2024] |
| P033 | ToolkenGPT Framework |
| P034 | Learning Toolken Embeddings |
| P035 | ToolkenGPT involving different numbers of tools |
| P036 | Lecture Overview · Wrap up RAG (5 mins) |
| P037 | ToolLLM: Enable LLMs to Use 16k+ APIs |
| P038 | ToolLLM: Enable LLMs to Use 16k+ APIs |
| P039 | Arising Issue in Tool Use and Hallucination |
| P040 | Gorilla: LLMs connected with massive APIs |
| P041 | Data: Scaling to Many Tools |
| P042 | Retrieval Aware Training |
| P043 | AST Sub-Tree Matching to measure hallucination |
| P044 | Improved accuracy with reduced hallucination |
| P045 | Learning to Use Tools: Summary |
| P046 | Lecture Overview · Wrap up RAG (5 mins) |
| P047 | Why Standard Interfaces? |
| P048 | Standard Interfaces: Three Generations |
| P049 | REST APIs: Tools Over HTTP |
| P050 | Function Calling: Tools as JSON Schemas |
| P051 | Model Context Protocol (MCP) |
| P052 | MCP Architecture: MCP Host, MCP Client, MCP Server |
| P053 | MCP: Tool Discovery (tools/list) |
| P054 | MCP: Tool Execution (tools/call) |
| P055 | Example: Course LMS API → MCP Tools |
| P056 | Example: Inbound vs. Outbound Auth |
| P057 | Lecture Overview · Wrap up RAG (5 mins) |
| P058 | BFCL: Berkeley Function-Calling Leaderboard (Patil et al., 2025) |
| P059 | Berkeley Function Calling Leaderboard |
| P060 | Example Function Calls |
| P061 | ToolBench / ToolLLM: 16k Real APIs (Qin et al., 2023) |
| P062 | ToolBench / ToolLLM: 16k Real APIs (Qin et al., 2023) |
| P063 | 𝜏-bench: Tool-Agent-User Interaction (Yao et al., 2024) |
| P064 | Pass^k to reward reliability and consistency |
| P065 | （图示页） |
| P066 | 𝜏-bench |
| P067 | Failure Modes in Tool Use |
| P068 | Lecture Summary |

</details>

## 逐页

### P001 — Tool Use

> 讲义文字（节选）：CS 329Z:Engineering AI Agents Tool Use  Diyi Yang

页面图：`slides/p001.png`（本地）｜飞书图文版 P001

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P002 — Announcements

> 讲义文字（节选）：Announcements  • Project proposal examples (see Canvas) • Compute credit • Big thanks to Google, Tinker, Laude • More to come  • Homework 1 out today • Proposal due on Oct 9 (Friday) 2

页面图：`slides/p002.png`（本地）｜飞书图文版 P002

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P003 — Lecture Overview · Wrap up RAG (5 mins)

> 讲义文字（节选）：Lecture Overview ●Wrap up RAG (5 mins)  ●Why tools? (5 mins) ●What are tools? (5 mins) ●Learning to call tools: Toolformer (15 mins) ●Scaling to many tools: Gorilla (10 mins) ●Standard interfaces: REST, function calling, MCP (15 mins) ●Evaluating tool use: BFCL, ToolBench, τ-bench (15 mins) Learning

页面图：`slides/p003.png`（本地）｜飞书图文版 P003

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P004 — Issues with RAG

> 讲义文字（节选）：Issues with RAG 4 Retrieval-side Recall ceiling Missing evidence limits agent Stale index Embeddings not update Permission leak Use content not allowed to access Reader-side Lost in the middle Position bias Distraction Similar but irrelevant content Evidence conflict Sources or knowledge conflicts L

页面图：`slides/p004.png`（本地）｜飞书图文版 P004

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P005 — Problem: How many documents can we use?

> 讲义文字（节选）：Problem: How many documents can we use? Why not get lots of documents and pass it to the LM?

页面图：`slides/p005.png`（本地）｜飞书图文版 P005

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P006 — LM’s can’t pay attention to the entire context [Liu+ 2023]

> 讲义文字（节选）：LM’s can’t pay attention to the entire context [Liu+ 2023] Best Closed-Book performance: GPT-3.5-Turbo, ~56% Best Oracle (only feed in relevant doc) performance: GPT-3.5-Turbo, ~88.5%

页面图：`slides/p006.png`（本地）｜飞书图文版 P006

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P007 — Retriever performance

> 讲义文字（节选）：• Retriever performance  (yellow) rises slowly to  90% recall • RAG performance (other  lines) saturates very  quickly, after 10-20  documents. In practice: LMs cannot use many documents

页面图：`slides/p007.png`（本地）｜飞书图文版 P007

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P008 — LLMs citation and hallucinations

> 讲义文字（节选）：LLMs citation and hallucinations 8 • Unique benefit of  RAG: citing the  source • These citations  themselves are  generated by LLMs • So the citations could  also be hallucinated ..     How often does that  happen?

页面图：`slides/p008.png`（本地）｜飞书图文版 P008

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P009 — Outputs are easy to read / appear useful to rater (1-5 scale)

> 讲义文字（节选）：9 Outputs are easy to read / appear useful to rater (1-5 scale) But precision and recall are both low.. • Unique benefit of  RAG: citing the  source • These citations  themselves are  generated by LLMs • So the citations could  also be hallucinated ..     How often does that  happen? LLMs citation a

页面图：`slides/p009.png`（本地）｜飞书图文版 P009

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P010 — LLMs citation and hallucinations

> 讲义文字（节选）：LLMs citation and hallucinations 10

页面图：`slides/p010.png`（本地）｜飞书图文版 P010

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P011 — （图示页）

> 讲义文字（节选）：11

页面图：`slides/p011.png`（本地）｜飞书图文版 P011

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P012 — （图示页）

> 讲义文字（节选）：12 https://github.com/gkamradt/needle-in-a-haystack

页面图：`slides/p012.png`（本地）｜飞书图文版 P012

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P013 — Issues with RAG

> 讲义文字（节选）：Issues with RAG 13 Retrieval-side Recall ceiling Missing evidence limits agent Stale index Embeddings not update Permission leak Use content not allowed to access Reader-side Lost in the middle Position bias Distraction Similar but irrelevant content Evidence conflict Sources or knowledge conflicts 

页面图：`slides/p013.png`（本地）｜飞书图文版 P013

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P014 — Lecture Overview · Wrap up RAG (5 mins)

> 讲义文字（节选）：Lecture Overview ●Wrap up RAG (5 mins)  ●Why tools? (5 mins) ●What are tools? (5 mins) ●Learning to call tools: Toolformer (15 mins) ●Scaling to many tools: Gorilla (10 mins) ●Standard interfaces: REST, function calling, MCP (15 mins) ●Evaluating tool use: BFCL, ToolBench, τ-bench (15 mins) 15

页面图：`slides/p014.png`（本地）｜飞书图文版 P014

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P015 — LLMs Cannot Solving That?

> 讲义文字（节选）：LLMs Cannot Solving That? 16 https://x.com/yuntiandeng/status/1836114401213989366

页面图：`slides/p015.png`（本地）｜飞书图文版 P015

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P016 — LLMs Struggle as Task Complexity Increases

> 讲义文字（节选）：LLMs Struggle as Task Complexity Increases 17 Zero-shot accuracy. Axes refer to problem sizes (number of digits in multiplication, number of  houses and attributes in puzzle, and sequence length in the DP task) (Dziri et al., 2023)

页面图：`slides/p016.png`（本地）｜飞书图文版 P016

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P017 — Why Tools?

> 讲义文字（节选）：Why Tools?  What LLMs can't compute 1. Arithmetic at scale 2. Multi-step logical deduction 3. Exact, verifiable operations What LLMs never saw in training 1. Long-tail facts 2. Post-cutoff events 3. Private and proprietary data What LLMs can't reach 1. Non-language interfaces (e.g., APIs, databases)

页面图：`slides/p017.png`（本地）｜飞书图文版 P017

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P018 — What Are Tools?

> 讲义文字（节选）：What Are Tools?  An LM-used tool is a function  interface to a computer  program that runs externally  to the LM, where the LM  generates the function calls  and input arguments in order  to use the tool 19 Wang, Zhiruo, Zhoujun Cheng, Hao Zhu, Daniel Fried, and Graham Neubig. "What are tools anyway

页面图：`slides/p018.png`（本地）｜飞书图文版 P018

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P019 — Scenarios of Tool Use

> 讲义文字（节选）：Scenarios of Tool Use 20

页面图：`slides/p019.png`（本地）｜飞书图文版 P019

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P020 — Basic Tool Use Examples

> 讲义文字（节选）：Basic Tool Use Examples 21 What is 17,423 × 892? It is calculate(17423 × 892) It is 15,541,316 call the tool return result calculator

页面图：`slides/p020.png`（本地）｜飞书图文版 P020

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P021 — Lecture Overview · Wrap up RAG (5 mins)

> 讲义文字（节选）：Lecture Overview ●Wrap up RAG (5 mins)  ●Why tools? (5 mins) ●What are tools? (5 mins) ●Learning to call tools: Toolformer (15 mins) ●Scaling to many tools: Gorilla (10 mins) ●Standard interfaces: REST, function calling, MCP (15 mins) ●Evaluating tool use: BFCL, ToolBench, τ-bench (15 mins) 22

页面图：`slides/p021.png`（本地）｜飞书图文版 P021

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P022 — LLMs can teach themselves to use tools (Schick et al., 2023)

> 讲义文字（节选）：LLMs can teach themselves to use tools (Schick et al., 2023) 23 ●Toolformer trains LMs to  decide which APIs to call, when  to call them, what arguments to  pass, and how to best  incorporate the results. ●Use self-supervised learning  with a handful of  demonstrations for each API.

页面图：`slides/p022.png`（本地）｜飞书图文版 P022

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P023 — Toolformer: Candidate Tools

> 讲义文字（节选）：Toolformer: Candidate Tools • Q&A system, calculator, search engine, translation system, calendar. 24 What other name is Pittsburgh known by? The Steel City War memorial Flodden […] was created in  memory of the Battle of  Flodden. 3435*235/9 89691.67 ∅ Thursday, March 10, 2019 Os Melhores Escolas e

页面图：`slides/p023.png`（本地）｜飞书图文版 P023

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P024 — Toolformer: Method

> 讲义文字（节选）：Toolformer: Method • Create a new dataset augmented with API calls • Finetune GPT-J (6B) using this new dataset 25

页面图：`slides/p024.png`（本地）｜飞书图文版 P024

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P025 — Toolformer: (1) Sample API Calls

> 讲义文字（节选）：Toolformer: (1) Sample API Calls 26 For an input 𝒙,  select positions 𝑖 where 𝑝𝑖> 𝜏𝑠, then sample API call  candidates 𝑐𝑖 1, 𝑐𝑖 2, … 𝑐𝑖 𝑚.  Your task is to add calls to a Question Answering API to a piece of text […] Input: Pittsburgh is known as the Steel City. Output: Pittsburgh is known as [QA("W

页面图：`slides/p025.png`（本地）｜飞书图文版 P025

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P026 — Toolformer: (2) Execute API Calls

> 讲义文字（节选）：Toolformer: (2) Execute API Calls 27 We then execute these API calls and filter out all calls which do not  reduce the loss 𝐿𝑖 over the next tokens.  What other name is Pittsburgh known by? ? The Steel city Pittsburgh is known as [QA("What other name is Pittsburgh known by?")  →the Steel City] the S

页面图：`slides/p026.png`（本地）｜飞书图文版 P026

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P027 — Toolformer: (3) Filter API Calls

> 讲义文字（节选）：Toolformer: (3) Filter API Calls 28 Weighted cross-entropy loss  Compare two differences of this loss: Keep API calls larger than a threshold 𝜏𝑓 Both API call and execution output  Doing no API call and doing an API call without output

页面图：`slides/p027.png`（本地）｜飞书图文版 P027

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P028 — Toolformer: (3) Filter API Calls - Example

> 讲义文字（节选）：Toolformer: (3) Filter API Calls - Example 29

页面图：`slides/p028.png`（本地）｜飞书图文版 P028

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P029 — Example Text and Usefulness Scores

> 讲义文字（节选）：Example Text and Usefulness Scores  30

页面图：`slides/p029.png`（本地）｜飞书图文版 P029

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P030 — Toolformer Result on Diverse Tasks

> 讲义文字（节选）：Toolformer Result on Diverse Tasks 31 18.3 25.3 7.7 4.0 11.0 33.3 31.0 37.7 27.0 11.0 24.7 39.3 14.7 1.0 4.0 Fact Completion Question Answering Math Temporal Multilingual GPT-J (6B) Toolformer (6B) GPT-3 (175B)

页面图：`slides/p030.png`（本地）｜飞书图文版 P030

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P031 — GPT-2 Models with and without Toolformer

> 讲义文字（节选）：GPT-2 Models with and without Toolformer 32

页面图：`slides/p031.png`（本地）｜飞书图文版 P031

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P032 — View Tools as “Words”? Toolken GPT [Hao et al., 2024]

> 讲义文字（节选）：View Tools as “Words”?  Toolken GPT [Hao et al., 2024] 33 ●Represent each tool as a token (“toolken”) and learns an embedding for it.   ●Once a toolken is triggered, LM will complete arguments for the tool to execute.

页面图：`slides/p032.png`（本地）｜飞书图文版 P032

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P033 — ToolkenGPT Framework

> 讲义文字（节选）：ToolkenGPT Framework • LLM predicts the next token (either a word or a toolken) 34 Toolken  predicted mode switch  Generation  pauses context moved  to a new prompt Tool-mode  prompt demos in  `[tool](args)` syntax Arguments  filled ICL does the  easy work Tool executes return value re- enters reasoni

页面图：`slides/p033.png`（本地）｜飞书图文版 P033

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P034 — Learning Toolken Embeddings

> 讲义文字（节选）：Learning Toolken Embeddings 35 “the area is 256 square feet” s the area is 2 5 6 square feet s′ the area is [square] [N/A] [N/A] square feet [square]: toolken, predicted at the first result token ℒ(Wτ) = Σ(s,s′)∈𝒟 Σi=1…N  − log P(t′i | t<i) · 𝟙[t′i ≠ N/A] loss only at toolken positions Training data

页面图：`slides/p034.png`（本地）｜飞书图文版 P034

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P035 — ToolkenGPT involving different numbers of tools

> 讲义文字（节选）：ToolkenGPT involving different numbers of tools  36

页面图：`slides/p035.png`（本地）｜飞书图文版 P035

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P036 — Lecture Overview · Wrap up RAG (5 mins)

> 讲义文字（节选）：Lecture Overview ●Wrap up RAG (5 mins)  ●Why tools? (5 mins) ●What are tools? (5 mins) ●Learning to call tools: Toolformer (15 mins) ●Scaling to many tools: Gorilla (10 mins) ●Standard interfaces: REST, function calling, MCP (15 mins) ●Evaluating tool use: BFCL, ToolBench, τ-bench (15 mins) 37

页面图：`slides/p036.png`（本地）｜飞书图文版 P036

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P037 — ToolLLM: Enable LLMs to Use 16k+ APIs

> 讲义文字（节选）：ToolLLM: Enable LLMs to Use 16k+ APIs 38 https://github.com/OpenBMB/ToolBench Fine-tune LLaMA to obtain an LLM ToolLLaMA, and equip it with a neural  API retriever to recommend appropriate APIs for each instruction

页面图：`slides/p037.png`（本地）｜飞书图文版 P037

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P038 — ToolLLM: Enable LLMs to Use 16k+ APIs

> 讲义文字（节选）：ToolLLM: Enable LLMs to Use 16k+ APIs 39 https://github.com/OpenBMB/ToolBench Fine-tune LLaMA to obtain an LLM ToolLLaMA, and equip it with a neural  API retriever to recommend appropriate APIs for each instruction

页面图：`slides/p038.png`（本地）｜飞书图文版 P038

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P039 — Arising Issue in Tool Use and Hallucination

> 讲义文字（节选）：Arising Issue in Tool Use and Hallucination  40

页面图：`slides/p039.png`（本地）｜飞书图文版 P039

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P040 — Gorilla: LLMs connected with massive APIs

> 讲义文字（节选）：Gorilla: LLMs connected with massive APIs  (Patil et al., 2023) 41

页面图：`slides/p040.png`（本地）｜飞书图文版 P040

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P041 — Data: Scaling to Many Tools

> 讲义文字（节选）：Data: Scaling to Many Tools • APIs: HuggingFace’s  “The Model Hub”, PyTorch Hub, and TensorFlow Hub  • 1645 API calls in json format {domain, framework, functionality, api_name, api_call,  api_arguments, environment_requirements, example_code, performance, description} • Use GPT-4 to generate synthe

页面图：`slides/p041.png`（本地）｜飞书图文版 P041

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P042 — Retrieval Aware Training

> 讲义文字（节选）：Retrieval Aware Training  • Fine-tune the model to use or ignore retrieval context • Introduce correct and incorrect retrieval during instruction fine-tuning • RAT ensures the model is robust to low-quality retrieval  43 Gorilla  Inference:  zero-shot  or retrieval

页面图：`slides/p042.png`（本地）｜飞书图文版 P042

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P043 — AST Sub-Tree Matching to measure hallucination

> 讲义文字（节选）：AST Sub-Tree Matching to measure hallucination 44

页面图：`slides/p043.png`（本地）｜飞书图文版 P043

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P044 — Improved accuracy with reduced hallucination

> 讲义文字（节选）：Improved accuracy with reduced hallucination  45

页面图：`slides/p044.png`（本地）｜飞书图文版 P044

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P045 — Learning to Use Tools: Summary

> 讲义文字（节选）：Learning to Use Tools: Summary Toolformer ToolkenGPT ToolLLM Gorilla Tool call is text one new token ReAct-style trace text, API call code What is  trained model (GPT-J 6B) embeddings  model (LLaMA 7B) model (LLaMA 7B) Labels self-supervised ground-truth or  synthetic calls ChatGPT traces  GPT-4 sel

页面图：`slides/p045.png`（本地）｜飞书图文版 P045

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P046 — Lecture Overview · Wrap up RAG (5 mins)

> 讲义文字（节选）：Lecture Overview ●Wrap up RAG (5 mins)  ●Why tools? (5 mins) ●What are tools? (5 mins) ●Learning to call tools: Toolformer (15 mins) ●Scaling to many tools: Gorilla (10 mins) ●Standard interfaces: REST, function calling, MCP (15 mins) ●Evaluating tool use: BFCL, ToolBench, τ-bench (15 mins) 47

页面图：`slides/p046.png`（本地）｜飞书图文版 P046

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P047 — Why Standard Interfaces?

> 讲义文字（节选）：Why Standard Interfaces? 48 Change the model to fit  the tools Toolformer, ToolkenGPT, Gorilla:  every new API means another training  Change how the tools  are described so any  model can use them REST, function calling, MCP: a schema  at runtime instead of fine-tune per API

页面图：`slides/p047.png`（本地）｜飞书图文版 P047

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P048 — Standard Interfaces: Three Generations

> 讲义文字（节选）：Standard Interfaces: Three Generations 49 Human-facing REST API o endpoints + docs o auth per service o LLM must read docs and hand- write requests o no machine-readable contract Model-facing Function Calling o JSON schema per tool o model emits name + args o harness validates and  dispatches o sche

页面图：`slides/p048.png`（本地）｜飞书图文版 P048

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P049 — REST APIs: Tools Over HTTP

> 讲义文字（节选）：REST APIs: Tools Over HTTP 50 GET  https://api.weather.com/v1/current?city=Stanford 200  {"temp_f": 74, "conditions": "sunny"} GET read   POST create   PUT update   DELETE remove Limitation:  the model must know the URL, parameter names and response shape

页面图：`slides/p049.png`（本地）｜飞书图文版 P049

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P050 — Function Calling: Tools as JSON Schemas

> 讲义文字（节选）：Function Calling: Tools as JSON Schemas 51 Tool Schema { "name": "get_weather",   "description": "Current weather",   "parameters": {     "type": "object",     "properties": {       "city": {"type": "string"} },     "required": ["city"] } } Model Output { "tool_call": {     "name": "get_weather",   

页面图：`slides/p050.png`（本地）｜飞书图文版 P050

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P051 — Model Context Protocol (MCP)

> 讲义文字（节选）：Model Context Protocol (MCP)

页面图：`slides/p051.png`（本地）｜飞书图文版 P051

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P052 — MCP Architecture: MCP Host, MCP Client, MCP Server

> 讲义文字（节选）：MCP Architecture: MCP Host, MCP Client, MCP Server

页面图：`slides/p052.png`（本地）｜飞书图文版 P052

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P053 — MCP: Tool Discovery (tools/list)

> 讲义文字（节选）：MCP: Tool Discovery (tools/list) 54 REQ UE ST { "jsonrpc": "2.0", "id": 2,   "method": "tools/list",   "params": { "_meta": { … } } } RES PONSE { "id": 2, "result": { "tools": [   { "name": "weather_current",     "title": "Weather Information",     "description": "Current weather for a  location",  

页面图：`slides/p053.png`（本地）｜飞书图文版 P053

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P054 — MCP: Tool Execution (tools/call)

> 讲义文字（节选）：MCP: Tool Execution (tools/call) 55 REQ UE ST { "jsonrpc": "2.0", "id": 3,   "method": "tools/call",   "params": {     "name": "weather_current",     "arguments": {       "location": "Stanford",       "units": "imperial" },     "_meta": { … } } } RES PONSE { "id": 3, "result": {     "content": [    

页面图：`slides/p054.png`（本地）｜飞书图文版 P054

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P055 — Example: Course LMS API → MCP Tools

> 讲义文字（节选）：Example: Course LMS API → MCP Tools 56 REST route MCP tool GET  /assignments list_assignments GET  /submissions get_submissions POST /grade post_grade from fastmcp import FastMCP import httpx   api = httpx.AsyncClient(     base_url="https://lms.stanford.edu/api/v1")   spec = (await api.get("/openapi

页面图：`slides/p055.png`（本地）｜飞书图文版 P055

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P056 — Example: Inbound vs. Outbound Auth

> 讲义文字（节选）：Example: Inbound vs. Outbound Auth 57 Agent inbound · AGENT_TOKEN Course MCP server outbound · LMS_TOKEN LMS REST API import os, httpx from fastmcp import FastMCP from fastmcp.server.auth.providers.jwt import StaticTokenVerifier   # outbound: server → LMS api = httpx.AsyncClient(     base_url="https

页面图：`slides/p056.png`（本地）｜飞书图文版 P056

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P057 — Lecture Overview · Wrap up RAG (5 mins)

> 讲义文字（节选）：Lecture Overview ●Wrap up RAG (5 mins)  ●Why tools? (5 mins) ●What are tools? (5 mins) ●Learning to call tools: Toolformer (15 mins) ●Scaling to many tools: Gorilla (10 mins) ●Standard interfaces: REST, function calling, MCP (15 mins) ●Evaluating tool use: BFCL, ToolBench, τ-bench (15 mins) 58

页面图：`slides/p057.png`（本地）｜飞书图文版 P057

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P058 — BFCL: Berkeley Function-Calling Leaderboard (Patil et al., 2025)

> 讲义文字（节选）：BFCL: Berkeley Function-Calling Leaderboard (Patil et al., 2025) 59 https://gorilla.cs.berkeley.edu/leaderboard.html   Leaderboard snapshot, Nov 2025

页面图：`slides/p058.png`（本地）｜飞书图文版 P058

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P059 — Berkeley Function Calling Leaderboard

> 讲义文字（节选）：Berkeley Function Calling Leaderboard • BFCL: a comprehensive evaluation framework of a LLM’s ability to  invoke functions (also known as tool calling) • Evaluation: • Abstract syntax tree (AST) based offline evaluation • Execution of the function for real-world evaluation • State based evaluation f

页面图：`slides/p059.png`（本地）｜飞书图文版 P059

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P060 — Example Function Calls

> 讲义文字（节选）：Example Function Calls  61 Multiple Functions USER What is 2 + 3? FUNCTIONS add(a, b) mult(a, b) AGENT add(a=2, b=3) Parallel Functions USER What is (2+3) and  (4+5)? FUNCTIONS add(a, b) AGENT add(a=2, b=3), add(a=4, b=5) Relevance Detection USER What is 2*3? FUNCTIONS add(a, b) AGENT Error: request

页面图：`slides/p060.png`（本地）｜飞书图文版 P060

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P061 — ToolBench / ToolLLM: 16k Real APIs (Qin et al., 2023)

> 讲义文字（节选）：ToolBench / ToolLLM: 16k Real APIs (Qin et al., 2023) • Crawl 6000+ real-world APIs from RapidAPI, and curate realistic  human instructions that involve them 62 https://github.com/OpenBMB/ToolBench

页面图：`slides/p061.png`（本地）｜飞书图文版 P061

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P062 — ToolBench / ToolLLM: 16k Real APIs (Qin et al., 2023)

> 讲义文字（节选）：ToolBench / ToolLLM: 16k Real APIs (Qin et al., 2023) 63

页面图：`slides/p062.png`（本地）｜飞书图文版 P062

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P063 — 𝜏-bench: Tool-Agent-User Interaction (Yao et al., 2024)

> 讲义文字（节选）：𝜏-bench: Tool-Agent-User Interaction (Yao et al., 2024)  64

页面图：`slides/p063.png`（本地）｜飞书图文版 P063

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P064 — Pass^k to reward reliability and consistency

> 讲义文字（节选）：Pass^k to reward reliability and consistency  65 P(all k sampled trials succeed),  given c of n succeed P(≥1 of k sampled trials succeeds),  given c of n succeed

页面图：`slides/p064.png`（本地）｜飞书图文版 P064

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P065 — （图示页）

> 讲义文字（节选）：68

页面图：`slides/p065.png`（本地）｜飞书图文版 P065

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P066 — 𝜏-bench

> 讲义文字（节选）：𝜏-bench  Has Evolved  69

页面图：`slides/p066.png`（本地）｜飞书图文版 P066

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P067 — Failure Modes in Tool Use

> 讲义文字（节选）：Failure Modes in Tool Use Single call Selection: wrong tool, or a tool  when none was needed Arguments: made-up fields,  wrong types or units Hallucinated tool: calls an API  that doesn't exist Multi-step chain Sequencing: skips a prerequisite  call, wrong order Recovery: retries the same  failing c

页面图：`slides/p067.png`（本地）｜飞书图文版 P067

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P068 — Lecture Summary

> 讲义文字（节选）：Lecture Summary ✅Why tools: what LLMs didn’t see in training, or can't reach ✅Toolformer: the LM teaches itself which APIs to call, when, and with what args ✅Gorilla: train on 1.6k API; AST matching measures hallucination ✅REST / function calling/ MCP: from hand-written requests to tools/list, tools

页面图：`slides/p068.png`（本地）｜飞书图文版 P068

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。
