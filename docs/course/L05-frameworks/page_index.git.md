# L05 框架与编排

> 课程：《Agent 工程进阶——Stanford CS329Z 中文改编》｜L05 · 全页底稿 · 页级索引
> Frameworks & Orchestration

**导航**：[全页底稿总索引](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/01-page-index.md) ｜ 本讲 Git 目录：`docs/course/L05-frameworks` ｜ 图文版（带页面图）不入库，只在本机 `page_index.md` 与飞书图文版里看

> **全页底稿（文字版）**：该讲 PDF 的每一页都在这里，按页号排列，供检索、引用和写批注。
> 源文件：`W03-lecture05.pdf`｜页数：132。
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
| P001 | Frameworks & Orchestration |
| P002 | Announcements |
| P003 | Quick Poll |
| P004 | Abstractions in Frameworks |
| P005 | Frameworks abstract away some of the |
| P006 | Learning Objectives |
| P007 | Lecture Overview |
| P008 | Want to follow along with code today? |
| P009 | What does it mean to “Engineer” |
| P010 | Three Pillars of AI Systems · Data |
| P011 | Three Pillars of AI Systems · Data |
| P012 | Three Pillars of AI Systems · Data |
| P013 | This Course |
| P014 | Framework Landscape · Model |
| P015 | Framework Landscape · Model |
| P016 | Framework Landscape · Model |
| P017 | Are these frameworks actually used? |
| P018 | Recap · Engineering AI Systems requires three core com |
| P019 | Frameworks for Workflows and |
| P020 | Framework Landscape · Model |
| P021 | （图示页） |
| P022 | Signatures |
| P023 | Live Programming Demo |
| P024 | This is a backup slide in case we cannot do the live demo. · Signatures |
| P025 | This is a backup slide in case we cannot do the live demo. · Signatures |
| P026 | This is a backup slide in case we cannot do the live demo. · Signatures |
| P027 | This is a backup slide in case we cannot do the live demo. · Signatures |
| P028 | This is a backup slide in case we cannot do the live demo. · Signatures |
| P029 | This is a backup slide in case we cannot do the live demo. · Modules |
| P030 | This is a backup slide in case we cannot do the live demo. · Modules |
| P031 | This is a backup slide in case we cannot do the live demo. · Modules |
| P032 | This is a backup slide in case we cannot do the live demo. · Modules |
| P033 | This is a backup slide in case we cannot do the live demo. · Modules |
| P034 | This is a backup slide in case we cannot do the live demo. · Modules |
| P035 | This is a backup slide in case we cannot do the live demo. · Optimizers |
| P036 | This is a backup slide in case we cannot do the live demo. · Optimizers |
| P037 | This is a backup slide in case we cannot do the live demo. · Optimizers: The Data |
| P038 | This is a backup slide in case we cannot do the live demo. · Optimizers: The Data |
| P039 | This is a backup slide in case we cannot do the live demo. · Optimizers: The Metric |
| P040 | This is a backup slide in case we cannot do the live demo. · Optimizers |
| P041 | This is a backup slide in case we cannot do the live demo. · Optimizers |
| P042 | This is a backup slide in case we cannot do the live demo. · Optimizers |
| P043 | This is a backup slide in case we cannot do the live demo. · Optimizers |
| P044 | This is a backup slide in case we cannot do the live demo. · Optimizers |
| P045 | This is a backup slide in case we cannot do the live demo. · Agents |
| P046 | This is a backup slide in case we cannot do the live demo. · Agents |
| P047 | This is a backup slide in case we cannot do the live demo. · Agents |
| P048 | This is a backup slide in case we cannot do the live demo. · Agents |
| P049 | React |
| P050 | RLM |
| P051 | DSPy Summary |
| P052 | （图示页） |
| P053 | Outline of a LangGraph Workflow · The State is a shared workspace for the graph. |
| P054 | Outline of a LangGraph Workflow · The State is a shared workspace for the graph. |
| P055 | Outline of a LangGraph Workflow · The State is a shared workspace for the graph. |
| P056 | Outline of a LangGraph Workflow · The State is a shared workspace for the graph. |
| P057 | Outline of a LangGraph Workflow · The State is a shared workspace for the graph. |
| P058 | Outline of a LangGraph Agent |
| P059 | Live Programming Demo |
| P060 | This is a backup slide in case we cannot do the live demo. · Building the Graph |
| P061 | This is a backup slide in case we cannot do the live demo. · Structured I/O |
| P062 | State |
| P063 | Node |
| P064 | Graph · This is a backup slide in case we cannot do th |
| P065 | Graph · This is a backup slide in case we cannot do th |
| P066 | Conditional Edges and Workflows |
| P067 | State |
| P068 | Nodes |
| P069 | Conditional Edge |
| P070 | Graph · This is a backup slide in case we cannot do th |
| P071 | Graph · This is a backup slide in case we cannot do th |
| P072 | Graph · This is a backup slide in case we cannot do th |
| P073 | This is a backup slide in case we cannot do the live demo. · Agents |
| P074 | Agents |
| P075 | Agents |
| P076 | LangGraph Summary |
| P077 | Recap · … |
| P078 | Open Source Agent Harnesses |
| P079 | Framework Landscape · Model |
| P080 | What is an Agent Harness? |
| P081 | What differentiates Agent Harnesses? |
| P082 | Mini SWE-Agent |
| P083 | Open Hands |
| P084 | Pi Agent |
| P085 | Open Claw |
| P086 | The Harness can make a big difference |
| P087 | Meta-Harness |
| P088 | Meta-Harness |
| P089 | Bringing it together |
| P090 | Orchestration and Telemetry |
| P091 | Framework Landscape · Model |
| P092 | Why is orchestration/telemetry needed? |
| P093 | Why is orchestration/telemetry needed? |
| P094 | （图示页） |
| P095 | Temporal Execution Model · Your Code (Client) |
| P096 | Temporal Execution Model · Your Code (Client) |
| P097 | Temporal Execution Model · Your Code (Client) |
| P098 | Temporal Execution Model · Your Code (Client) |
| P099 | Live Programming Demo |
| P100 | This is a backup slide in case we cannot do the live demo. · Durable Workflows |
| P101 | Making a Durable Workflow: Activities |
| P102 | Making a Durable Workflow: Workflow |
| P103 | Making a Durable Workflow: Worker |
| P104 | Making a Durable Workflow: Run it |
| P105 | Making a Durable Workflow |
| P106 | Making a Durable Workflow |
| P107 | This is a backup slide in case we cannot do the live demo. · Retries |
| P108 | Retrying Flaky Activities · This is a backup slide in case we cannot do th |
| P109 | Retrying Flaky Activities · This is a backup slide in case we cannot do th |
| P110 | Retrying Flaky Activities · This is a backup slide in case we cannot do th |
| P111 | Retrying Flaky Activities · This is a backup slide in case we cannot do th |
| P112 | This is a backup slide in case we cannot do the live demo. · Server Based Orchestration |
| P113 | Server Based Timing · This is a backup slide in case we cannot do th |
| P114 | Server Based Timing · This is a backup slide in case we cannot do th |
| P115 | Server Based Timing · This is a backup slide in case we cannot do th |
| P116 | Server Based Timing · This is a backup slide in case we cannot do th |
| P117 | Server Based Timing · This is a backup slide in case we cannot do th |
| P118 | Additional Observability Frameworks |
| P119 | MLFlow |
| P120 | LangSmith |
| P121 | LangFuse |
| P122 | Recap · Orchestration keeps agents reliable |
| P123 | Best Practices and Challenges |
| P124 | Keep it Simple |
| P125 | Make Failures Observable and Recoverable |
| P126 | Example: Shepherd |
| P127 | Run Evaluations |
| P128 | Run Evaluations |
| P129 | Challenges / Limitations |
| P130 | Recap · Engineer Agents by Building -> Running -> Eval |
| P131 | Summary |
| P132 | Summary |

</details>

## 逐页

### P001 — Frameworks & Orchestration

> 讲义文字（节选）：Frameworks & Orchestration Diyi Yang, Michael Ryan, John Yang CS329Z: Engineering AI Agents

页面图：`slides/p001.png`（本地）｜飞书图文版 P001

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P002 — Announcements

> 讲义文字（节选）：CS329Z: Engineering AI Agents Announcements • Project Proposal is due Friday 10/9 at 11:59pm on Gradescope!  • Submit as a group, please do not submit the same proposal individually!  • Apply for Google Credits by this Friday!  Enrolled students should have received  an email from John.  • You shoul

页面图：`slides/p002.png`（本地）｜飞书图文版 P002

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P003 — Quick Poll

> 讲义文字（节选）：CS329Z: Engineering AI Agents Quick Poll Who in this room has used  ?

页面图：`slides/p003.png`（本地）｜飞书图文版 P003

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P004 — Abstractions in Frameworks

> 讲义文字（节选）：CS329Z: Engineering AI Agents Abstractions in Frameworks Writing Backprop by hand Writing Backprop with PyTorch

页面图：`slides/p004.png`（本地）｜飞书图文版 P004

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P005 — Frameworks abstract away some of the

> 讲义文字（节选）：CS329Z: Engineering AI Agents Frameworks abstract away some of the  underlying system details.  In the rest of the course you must  implement/understand the system details.  The goal for today is to learn the  abstractions.

页面图：`slides/p005.png`（本地）｜飞书图文版 P005

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P006 — Learning Objectives

> 讲义文字（节选）：CS329Z: Engineering AI Agents Learning Objectives • Identify common frameworks used in agentic system engineering.  • Relate the abstractions introduced by these frameworks back to the  underlying system designs we have discussed in the course.  • Assess the usefulness of different tools for agent o

页面图：`slides/p006.png`（本地）｜飞书图文版 P006

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P007 — Lecture Overview

> 讲义文字（节选）：CS329Z: Engineering AI Agents Lecture Overview • What does it mean to “Engineer” Agents? (10 mins)  • Frameworks for Workflows and Programs (25 mins)  • Open Source Agent Harnesses (15 mins)  • Orchestration and Telemetry (15 mins)  • Best Practices and Challenges (15 mins)

页面图：`slides/p007.png`（本地）｜飞书图文版 P007

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P008 — Want to follow along with code today?

> 讲义文字（节选）：CS329Z: Engineering AI Agents Want to follow along with code today? This lecture notebook will use about $1 or less of OpenRouter credits.

页面图：`slides/p008.png`（本地）｜飞书图文版 P008

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P009 — What does it mean to “Engineer”

> 讲义文字（节选）：CS329Z: Engineering AI Agents What does it mean to “Engineer”  Agents? “Engineer” Agents? Workflows Agent Harnesses Orchestration Best Practices

页面图：`slides/p009.png`（本地）｜飞书图文版 P009

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P010 — Three Pillars of AI Systems · Data

> 讲义文字（节选）：CS329Z: Engineering AI Agents Three Pillars of AI Systems Data • Training Data  • Rollouts  • Demonstrations  • Human Feedback  • … System or  Model • Language Model  • Compound AI  System /  Workflow  • Agentic System  • … Evaluation +  Metric • Pass Rate  • Exact Match  • LLM Judge  • Cost/Latency

页面图：`slides/p010.png`（本地）｜飞书图文版 P010

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P011 — Three Pillars of AI Systems · Data

> 讲义文字（节选）：CS329Z: Engineering AI Agents Three Pillars of AI Systems Data • Training Data  • Rollouts  • Demonstrations  • Human Feedback  • … System or  Model • Language Model  • Compound AI  System /  Workflow  • Agentic System  • … Evaluation +  Metric • Pass Rate  • Exact Match  • LLM Judge  • Cost/Latency

页面图：`slides/p011.png`（本地）｜飞书图文版 P011

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P012 — Three Pillars of AI Systems · Data

> 讲义文字（节选）：CS329Z: Engineering AI Agents Three Pillars of AI Systems Data • Training Data  • Rollouts  • Demonstrations  • Human Feedback  • … System or  Model • Language Model  • Compound AI  System /  Workflow  • Agentic System  • … Evaluation +  Metric • Pass Rate  • Exact Match  • LLM Judge  • Cost/Latency

页面图：`slides/p012.png`（本地）｜飞书图文版 P012

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P013 — This Course

> 讲义文字（节选）：CS329Z: Engineering AI Agents This Course Introduction — What Are Agentic Systems? LLMs for Builders Retrieval-Augmented Generation (RAG) Tool Use & Function Calling Frameworks & Orchestration Agent Design Patterns & Scaffolds Agent Memory Architectures Multi-Agent Systems Optimization What Data Do 

页面图：`slides/p013.png`（本地）｜飞书图文版 P013

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P014 — Framework Landscape · Model

> 讲义文字（节选）：CS329Z: Engineering AI Agents Framework Landscape Model Workflow or  Compound AI System Agent Small part of  a larger  system Logic and  Orchestration  Lies in the  Program Control flow  is role of the  AI Model … Spectrum of Control Flow (Agency) OpenAI API Anthropic API … …

页面图：`slides/p014.png`（本地）｜飞书图文版 P014

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P015 — Framework Landscape · Model

> 讲义文字（节选）：CS329Z: Engineering AI Agents Framework Landscape Model Workflow or  Compound AI System Agent Small part of  a larger  system Logic and  Orchestration  Lies in the  Program Control flow  is role of the  AI Model OpenAI API Anthropic API … … … Reliability:  … Observability:  … , , ,

页面图：`slides/p015.png`（本地）｜飞书图文版 P015

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P016 — Framework Landscape · Model

> 讲义文字（节选）：CS329Z: Engineering AI Agents Framework Landscape Model Workflow or  Compound AI System Agent Small part of  a larger  system Logic and  Orchestration  Lies in the  Program Control flow  is role of the  AI Model OpenAI API Anthropic API … … … Reliability:  … Observability:  … , , , Part 1 Part 2 Par

页面图：`slides/p016.png`（本地）｜飞书图文版 P016

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P017 — Are these frameworks actually used?

> 讲义文字（节选）：CS329Z: Engineering AI Agents Are these frameworks actually used?

页面图：`slides/p017.png`（本地）｜飞书图文版 P017

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P018 — Recap · Engineering AI Systems requires three core com

> 讲义文字（节选）：CS329Z: Engineering AI Agents Recap • Engineering AI Systems requires three core components: Data, System, Evals.  • Agency spectrum for ai systems ranges from models ➡ workflows ➡ agents.  • There are frameworks for each level of the spectrum.  • Some frameworks are dedicated to improving the relia

页面图：`slides/p018.png`（本地）｜飞书图文版 P018

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P019 — Frameworks for Workflows and

> 讲义文字（节选）：CS329Z: Engineering AI Agents Frameworks for Workflows and  Programs “Engineer” Agents? Workflows Agent Harnesses Orchestration Best Practices

页面图：`slides/p019.png`（本地）｜飞书图文版 P019

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P020 — Framework Landscape · Model

> 讲义文字（节选）：CS329Z: Engineering AI Agents Framework Landscape Model Workflow or  Compound AI System Agent Small part of  a larger  system Logic and  Orchestration  Lies in the  Program Control flow  is role of the  AI Model OpenAI API Anthropic API … … … Reliability:  … Observability:  … , , ,

页面图：`slides/p020.png`（本地）｜飞书图文版 P020

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P021 — （图示页）

> 讲义文字（节选）：CS329Z: Engineering AI Agents

页面图：`slides/p021.png`（本地）｜飞书图文版 P021

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P022 — Signatures

> 讲义文字（节选）：CS329Z: Engineering AI Agents Signatures Modules Optimizers Strictly define Inputs/Outputs to the Language Model. (What) (How) Compose signatures and program logic into callable functions. Improve the prompts or weights of the program to maximize metrics.

页面图：`slides/p022.png`（本地）｜飞书图文版 P022

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P023 — Live Programming Demo

> 讲义文字（节选）：CS329Z: Engineering AI Agents Live Programming Demo

页面图：`slides/p023.png`（本地）｜飞书图文版 P023

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P024 — This is a backup slide in case we cannot do the live demo. · Signatures

> 讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Signatures

页面图：`slides/p024.png`（本地）｜飞书图文版 P024

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P025 — This is a backup slide in case we cannot do the live demo. · Signatures

> 讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Signatures

页面图：`slides/p025.png`（本地）｜飞书图文版 P025

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P026 — This is a backup slide in case we cannot do the live demo. · Signatures

> 讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Signatures Not good that these are not following same format…

页面图：`slides/p026.png`（本地）｜飞书图文版 P026

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P027 — This is a backup slide in case we cannot do the live demo. · Signatures

> 讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Signatures

页面图：`slides/p027.png`（本地）｜飞书图文版 P027

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P028 — This is a backup slide in case we cannot do the live demo. · Signatures

> 讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Signatures

页面图：`slides/p028.png`（本地）｜飞书图文版 P028

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P029 — This is a backup slide in case we cannot do the live demo. · Modules

> 讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Modules

页面图：`slides/p029.png`（本地）｜飞书图文版 P029

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P030 — This is a backup slide in case we cannot do the live demo. · Modules

> 讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Modules

页面图：`slides/p030.png`（本地）｜飞书图文版 P030

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P031 — This is a backup slide in case we cannot do the live demo. · Modules

> 讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Modules

页面图：`slides/p031.png`（本地）｜飞书图文版 P031

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P032 — This is a backup slide in case we cannot do the live demo. · Modules

> 讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Modules

页面图：`slides/p032.png`（本地）｜飞书图文版 P032

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P033 — This is a backup slide in case we cannot do the live demo. · Modules

> 讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Modules

页面图：`slides/p033.png`（本地）｜飞书图文版 P033

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P034 — This is a backup slide in case we cannot do the live demo. · Modules

> 讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Modules

页面图：`slides/p034.png`（本地）｜飞书图文版 P034

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P035 — This is a backup slide in case we cannot do the live demo. · Optimizers

> 讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Optimizers

页面图：`slides/p035.png`（本地）｜飞书图文版 P035

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P036 — This is a backup slide in case we cannot do the live demo. · Optimizers

> 讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Optimizers Data • Training Data  • Rollouts  • Demonstrations  • Human Feedback  • … System or  Model • Language Model  • Compound AI  System /  Workflow  • Agentic System  • … Evaluation +  Metric • Pass Rate  

页面图：`slides/p036.png`（本地）｜飞书图文版 P036

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P037 — This is a backup slide in case we cannot do the live demo. · Optimizers: The Data

> 讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Optimizers: The Data

页面图：`slides/p037.png`（本地）｜飞书图文版 P037

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P038 — This is a backup slide in case we cannot do the live demo. · Optimizers: The Data

> 讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Optimizers: The Data

页面图：`slides/p038.png`（本地）｜飞书图文版 P038

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P039 — This is a backup slide in case we cannot do the live demo. · Optimizers: The Metric

> 讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Optimizers: The Metric

页面图：`slides/p039.png`（本地）｜飞书图文版 P039

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P040 — This is a backup slide in case we cannot do the live demo. · Optimizers

> 讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Optimizers

页面图：`slides/p040.png`（本地）｜飞书图文版 P040

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P041 — This is a backup slide in case we cannot do the live demo. · Optimizers

> 讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Optimizers

页面图：`slides/p041.png`（本地）｜飞书图文版 P041

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P042 — This is a backup slide in case we cannot do the live demo. · Optimizers

> 讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Optimizers

页面图：`slides/p042.png`（本地）｜飞书图文版 P042

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P043 — This is a backup slide in case we cannot do the live demo. · Optimizers

> 讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Optimizers

页面图：`slides/p043.png`（本地）｜飞书图文版 P043

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P044 — This is a backup slide in case we cannot do the live demo. · Optimizers

> 讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Optimizers

页面图：`slides/p044.png`（本地）｜飞书图文版 P044

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P045 — This is a backup slide in case we cannot do the live demo. · Agents

> 讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Agents

页面图：`slides/p045.png`（本地）｜飞书图文版 P045

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P046 — This is a backup slide in case we cannot do the live demo. · Agents

> 讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Agents

页面图：`slides/p046.png`（本地）｜飞书图文版 P046

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P047 — This is a backup slide in case we cannot do the live demo. · Agents

> 讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Agents

页面图：`slides/p047.png`（本地）｜飞书图文版 P047

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P048 — This is a backup slide in case we cannot do the live demo. · Agents

> 讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Agents

页面图：`slides/p048.png`（本地）｜飞书图文版 P048

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P049 — React

> 讲义文字（节选）：CS329Z: Engineering AI Agents React Image Credit: https://arxiv.org/pdf/2210.03629

页面图：`slides/p049.png`（本地）｜飞书图文版 P049

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P050 — RLM

> 讲义文字（节选）：CS329Z: Engineering AI Agents RLM Image Credit: https://arxiv.org/pdf/2210.03629

页面图：`slides/p050.png`（本地）｜飞书图文版 P050

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P051 — DSPy Summary

> 讲义文字（节选）：CS329Z: Engineering AI Agents DSPy Summary • Signatures define input/output contracts  • Modules compose and specify how the signature contract should be fulfilled  • dspy.Predict, dspy.ChainOfThought, dspy.BestOfN, …  • Optimizers can improve the prompts/weights of a program given data and a  metri

页面图：`slides/p051.png`（本地）｜飞书图文版 P051

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P052 — （图示页）

> 讲义文字（节选）：CS329Z: Engineering AI Agents

页面图：`slides/p052.png`（本地）｜飞书图文版 P052

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P053 — Outline of a LangGraph Workflow · The State is a shared workspace for the graph.

> 讲义文字（节选）：CS329Z: Engineering AI Agents Outline of a LangGraph Workflow The State is a shared workspace for the graph.  You  can think of it as an object that the graph will modify.

页面图：`slides/p053.png`（本地）｜飞书图文版 P053

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P054 — Outline of a LangGraph Workflow · The State is a shared workspace for the graph.

> 讲义文字（节选）：CS329Z: Engineering AI Agents Outline of a LangGraph Workflow The State is a shared workspace for the graph.  You  can think of it as an object that the graph will modify. Start End Every Graph needs a Start and End Node

页面图：`slides/p054.png`（本地）｜飞书图文版 P054

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P055 — Outline of a LangGraph Workflow · The State is a shared workspace for the graph.

> 讲义文字（节选）：CS329Z: Engineering AI Agents Outline of a LangGraph Workflow The State is a shared workspace for the graph.  You  can think of it as an object that the graph will modify. Start End Nodes are functions that read and write to/from the shared state

页面图：`slides/p055.png`（本地）｜飞书图文版 P055

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P056 — Outline of a LangGraph Workflow · The State is a shared workspace for the graph.

> 讲义文字（节选）：CS329Z: Engineering AI Agents Outline of a LangGraph Workflow The State is a shared workspace for the graph.  You  can think of it as an object that the graph will modify. Start End Edges Define Control Flow Some Edges are Conditional

页面图：`slides/p056.png`（本地）｜飞书图文版 P056

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P057 — Outline of a LangGraph Workflow · The State is a shared workspace for the graph.

> 讲义文字（节选）：CS329Z: Engineering AI Agents Outline of a LangGraph Workflow The State is a shared workspace for the graph.  You  can think of it as an object that the graph will modify. Start End

页面图：`slides/p057.png`（本地）｜飞书图文版 P057

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P058 — Outline of a LangGraph Agent

> 讲义文字（节选）：CS329Z: Engineering AI Agents Outline of a LangGraph Agent The State (can be message history) Start Tools LLM End

页面图：`slides/p058.png`（本地）｜飞书图文版 P058

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P059 — Live Programming Demo

> 讲义文字（节选）：CS329Z: Engineering AI Agents Live Programming Demo

页面图：`slides/p059.png`（本地）｜飞书图文版 P059

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P060 — This is a backup slide in case we cannot do the live demo. · Building the Graph

> 讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Building the Graph

页面图：`slides/p060.png`（本地）｜飞书图文版 P060

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P061 — This is a backup slide in case we cannot do the live demo. · Structured I/O

> 讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Structured I/O

页面图：`slides/p061.png`（本地）｜飞书图文版 P061

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P062 — State

> 讲义文字（节选）：CS329Z: Engineering AI Agents State This is a backup slide in case we cannot do the live demo.

页面图：`slides/p062.png`（本地）｜飞书图文版 P062

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P063 — Node

> 讲义文字（节选）：CS329Z: Engineering AI Agents Node This is a backup slide in case we cannot do the live demo.

页面图：`slides/p063.png`（本地）｜飞书图文版 P063

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P064 — Graph · This is a backup slide in case we cannot do th

> 讲义文字（节选）：CS329Z: Engineering AI Agents Graph This is a backup slide in case we cannot do the live demo.

页面图：`slides/p064.png`（本地）｜飞书图文版 P064

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P065 — Graph · This is a backup slide in case we cannot do th

> 讲义文字（节选）：CS329Z: Engineering AI Agents Graph This is a backup slide in case we cannot do the live demo.

页面图：`slides/p065.png`（本地）｜飞书图文版 P065

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P066 — Conditional Edges and Workflows

> 讲义文字（节选）：CS329Z: Engineering AI Agents Conditional Edges and Workflows This is a backup slide in case we cannot do the live demo.

页面图：`slides/p066.png`（本地）｜飞书图文版 P066

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P067 — State

> 讲义文字（节选）：CS329Z: Engineering AI Agents State This is a backup slide in case we cannot do the live demo.

页面图：`slides/p067.png`（本地）｜飞书图文版 P067

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P068 — Nodes

> 讲义文字（节选）：CS329Z: Engineering AI Agents Nodes This is a backup slide in case we cannot do the live demo.

页面图：`slides/p068.png`（本地）｜飞书图文版 P068

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P069 — Conditional Edge

> 讲义文字（节选）：CS329Z: Engineering AI Agents Conditional Edge This is a backup slide in case we cannot do the live demo.

页面图：`slides/p069.png`（本地）｜飞书图文版 P069

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P070 — Graph · This is a backup slide in case we cannot do th

> 讲义文字（节选）：CS329Z: Engineering AI Agents Graph This is a backup slide in case we cannot do the live demo.

页面图：`slides/p070.png`（本地）｜飞书图文版 P070

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P071 — Graph · This is a backup slide in case we cannot do th

> 讲义文字（节选）：CS329Z: Engineering AI Agents Graph This is a backup slide in case we cannot do the live demo.

页面图：`slides/p071.png`（本地）｜飞书图文版 P071

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P072 — Graph · This is a backup slide in case we cannot do th

> 讲义文字（节选）：CS329Z: Engineering AI Agents Graph This is a backup slide in case we cannot do the live demo.

页面图：`slides/p072.png`（本地）｜飞书图文版 P072

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P073 — This is a backup slide in case we cannot do the live demo. · Agents

> 讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Agents

页面图：`slides/p073.png`（本地）｜飞书图文版 P073

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P074 — Agents

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agents This is a backup slide in case we cannot do the live demo.

页面图：`slides/p074.png`（本地）｜飞书图文版 P074

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P075 — Agents

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agents This is a backup slide in case we cannot do the live demo.

页面图：`slides/p075.png`（本地）｜飞书图文版 P075

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P076 — LangGraph Summary

> 讲义文字（节选）：CS329Z: Engineering AI Agents LangGraph Summary • LangGraph operates on shared state over a Graph  • Nodes read and write to the state  • Edges define the control flow between the nodes  • Some edges can be conditional (to enable branching workflows)  • LangGraph has built-in tooling to create agent

页面图：`slides/p076.png`（本地）｜飞书图文版 P076

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P077 — Recap · …

> 讲义文字（节选）：CS329Z: Engineering AI Agents Recap … • Workflows compose model calls, tools, and  program logic into a larger AI system.  • Frameworks expose different abstractions:  DSPy uses signatures and modules;  LangGraph uses state, nodes, and edges.  • We design the control flow and choose  where the model

页面图：`slides/p077.png`（本地）｜飞书图文版 P077

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P078 — Open Source Agent Harnesses

> 讲义文字（节选）：CS329Z: Engineering AI Agents Open Source Agent Harnesses “Engineer” Agents? Workflows Agent Harnesses Orchestration Best Practices

页面图：`slides/p078.png`（本地）｜飞书图文版 P078

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P079 — Framework Landscape · Model

> 讲义文字（节选）：CS329Z: Engineering AI Agents Framework Landscape Model Workflow or  Compound AI System Agent Small part of  a larger  system Logic and  Orchestration  Lies in the  Program Control flow  is role of the  AI Model OpenAI API Anthropic API … … … Reliability:  … Observability:  … , , ,

页面图：`slides/p079.png`（本地）｜飞书图文版 P079

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P080 — What is an Agent Harness?

> 讲义文字（节选）：CS329Z: Engineering AI Agents What is an Agent Harness? Image Credit: CS329Z Lecture 1  Introduction — What Are Agentic Systems?

页面图：`slides/p080.png`（本地）｜飞书图文版 P080

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P081 — What differentiates Agent Harnesses?

> 讲义文字（节选）：CS329Z: Engineering AI Agents What differentiates Agent Harnesses? • Building an agent involves design choices: tools, memory, context  management, and execution.  • Different harnesses make different tradeoffs to suit their tasks and operating  environments.  • A good harness balances task success,

页面图：`slides/p081.png`（本地）｜飞书图文版 P081

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P082 — Mini SWE-Agent

> 讲义文字（节选）：CS329Z: Engineering AI Agents Mini SWE-Agent • Does not have any tools other than bash  • Has a completely linear history — every step of the agent just appends to the  messages and that's it.  • Executes actions with subprocess.run — every action is completely  independent (as opposed to keeping a 

页面图：`slides/p082.png`（本地）｜飞书图文版 P082

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P083 — Open Hands

> 讲义文字（节选）：CS329Z: Engineering AI Agents Open Hands • Stores every step as an event — one JSON file per event on disk, and the  messages sent to the model are rebuilt from them each step.  • Keeps a persistent terminal — a tmux session, so cd, environment variables and  virtualenvs carry over between commands 

页面图：`slides/p083.png`（本地）｜飞书图文版 P083

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P084 — Pi Agent

> 讲义文字（节选）：CS329Z: Engineering AI Agents Pi Agent • Has only four tools — read, write, edit, and bash, with a system prompt under  1,000 tokens.  • No permission system — it runs with whatever permissions you launched with.  • Stores history as a tree, not a list — you can go back to an earlier message and  br

页面图：`slides/p084.png`（本地）｜飞书图文版 P084

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P085 — Open Claw

> 讲义文字（节选）：CS329Z: Engineering AI Agents Open Claw • Wakes itself up every 30 minutes — a heartbeat turn runs on a schedule, and  the agent replies NO_REPLY to stay silent.  • Runs as one long-lived Gateway — a single process owns all the chat channels.  • Builds its identity from Markdown files — AGENTS.md, S

页面图：`slides/p085.png`（本地）｜飞书图文版 P085

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P086 — The Harness can make a big difference

> 讲义文字（节选）：CS329Z: Engineering AI Agents The Harness can make a big difference Image Credit: https://arena.ai/blog/coding-agents-harness-tax

页面图：`slides/p086.png`（本地）｜飞书图文版 P086

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P087 — Meta-Harness

> 讲义文字（节选）：CS329Z: Engineering AI Agents Meta-Harness Image Credit: https://arxiv.org/pdf/2603.28052

页面图：`slides/p087.png`（本地）｜飞书图文版 P087

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P088 — Meta-Harness

> 讲义文字（节选）：CS329Z: Engineering AI Agents Meta-Harness Image Credit: https://arxiv.org/pdf/2603.28052

页面图：`slides/p088.png`（本地）｜飞书图文版 P088

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P089 — Bringing it together

> 讲义文字（节选）：CS329Z: Engineering AI Agents Bringing it together • There is no one way to build an agent.  • In this course you will be experimenting with all of these design decisions.  • Perhaps you can build the next popular agent harness :D

页面图：`slides/p089.png`（本地）｜飞书图文版 P089

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P090 — Orchestration and Telemetry

> 讲义文字（节选）：CS329Z: Engineering AI Agents Orchestration and Telemetry “Engineer” Agents? Workflows Agent Harnesses Orchestration Best Practices

页面图：`slides/p090.png`（本地）｜飞书图文版 P090

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P091 — Framework Landscape · Model

> 讲义文字（节选）：CS329Z: Engineering AI Agents Framework Landscape Model Workflow or  Compound AI System Agent Small part of  a larger  system Logic and  Orchestration  Lies in the  Program Control flow  is role of the  AI Model OpenAI API Anthropic API … … … Reliability:  … Observability:  … , , ,

页面图：`slides/p091.png`（本地）｜飞书图文版 P091

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P092 — Why is orchestration/telemetry needed?

> 讲义文字（节选）：CS329Z: Engineering AI Agents Why is orchestration/telemetry needed? Image Credit: https://metr.org/time-horizons/

页面图：`slides/p092.png`（本地）｜飞书图文版 P092

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P093 — Why is orchestration/telemetry needed?

> 讲义文字（节选）：CS329Z: Engineering AI Agents Why is orchestration/telemetry needed? • Agents run for long periods of time (although previous slides was “human- time”), and the infra supporting them must be reliable.  • It is useful to have logs and observability tools for debugging.  • These are hard taught lesson

页面图：`slides/p093.png`（本地）｜飞书图文版 P093

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P094 — （图示页）

> 讲义文字（节选）：CS329Z: Engineering AI Agents

页面图：`slides/p094.png`（本地）｜飞书图文版 P094

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P095 — Temporal Execution Model · Your Code (Client)

> 讲义文字（节选）：CS329Z: Engineering AI Agents Temporal Execution Model Your Code (Client) Activities are functional units that can fail.

页面图：`slides/p095.png`（本地）｜飞书图文版 P095

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P096 — Temporal Execution Model · Your Code (Client)

> 讲义文字（节选）：CS329Z: Engineering AI Agents Temporal Execution Model Your Code (Client) Activities are functional units that can fail. Workflows link activities together.

页面图：`slides/p096.png`（本地）｜飞书图文版 P096

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P097 — Temporal Execution Model · Your Code (Client)

> 讲义文字（节选）：CS329Z: Engineering AI Agents Temporal Execution Model Your Code (Client) Server Activities are functional units that can fail. Workflows link activities together. Activity  Workers Workflow  Workers Workers

页面图：`slides/p097.png`（本地）｜飞书图文版 P097

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P098 — Temporal Execution Model · Your Code (Client)

> 讲义文字（节选）：CS329Z: Engineering AI Agents Temporal Execution Model Your Code (Client) Server Activities are functional units that can fail. Workflows link activities together. Execution  History &  State Storage Activity Queue Workflow Queue Task Queue Activity  Workers Workflow  Workers Workers

页面图：`slides/p098.png`（本地）｜飞书图文版 P098

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P099 — Live Programming Demo

> 讲义文字（节选）：CS329Z: Engineering AI Agents Live Programming Demo

页面图：`slides/p099.png`（本地）｜飞书图文版 P099

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P100 — This is a backup slide in case we cannot do the live demo. · Durable Workflows

> 讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Durable Workflows

页面图：`slides/p100.png`（本地）｜飞书图文版 P100

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P101 — Making a Durable Workflow: Activities

> 讲义文字（节选）：CS329Z: Engineering AI Agents Making a Durable Workflow: Activities This is a backup slide in case we cannot do the live demo.

页面图：`slides/p101.png`（本地）｜飞书图文版 P101

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P102 — Making a Durable Workflow: Workflow

> 讲义文字（节选）：CS329Z: Engineering AI Agents Making a Durable Workflow: Workflow This is a backup slide in case we cannot do the live demo.

页面图：`slides/p102.png`（本地）｜飞书图文版 P102

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P103 — Making a Durable Workflow: Worker

> 讲义文字（节选）：CS329Z: Engineering AI Agents Making a Durable Workflow: Worker This is a backup slide in case we cannot do the live demo.

页面图：`slides/p103.png`（本地）｜飞书图文版 P103

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P104 — Making a Durable Workflow: Run it

> 讲义文字（节选）：CS329Z: Engineering AI Agents Making a Durable Workflow: Run it This is a backup slide in case we cannot do the live demo.

页面图：`slides/p104.png`（本地）｜飞书图文版 P104

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P105 — Making a Durable Workflow

> 讲义文字（节选）：CS329Z: Engineering AI Agents Making a Durable Workflow This is a backup slide in case we cannot do the live demo.

页面图：`slides/p105.png`（本地）｜飞书图文版 P105

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P106 — Making a Durable Workflow

> 讲义文字（节选）：CS329Z: Engineering AI Agents Making a Durable Workflow This is a backup slide in case we cannot do the live demo.

页面图：`slides/p106.png`（本地）｜飞书图文版 P106

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P107 — This is a backup slide in case we cannot do the live demo. · Retries

> 讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Retries

页面图：`slides/p107.png`（本地）｜飞书图文版 P107

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P108 — Retrying Flaky Activities · This is a backup slide in case we cannot do th

> 讲义文字（节选）：CS329Z: Engineering AI Agents Retrying Flaky Activities This is a backup slide in case we cannot do the live demo.

页面图：`slides/p108.png`（本地）｜飞书图文版 P108

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P109 — Retrying Flaky Activities · This is a backup slide in case we cannot do th

> 讲义文字（节选）：CS329Z: Engineering AI Agents Retrying Flaky Activities This is a backup slide in case we cannot do the live demo.

页面图：`slides/p109.png`（本地）｜飞书图文版 P109

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P110 — Retrying Flaky Activities · This is a backup slide in case we cannot do th

> 讲义文字（节选）：CS329Z: Engineering AI Agents Retrying Flaky Activities This is a backup slide in case we cannot do the live demo.

页面图：`slides/p110.png`（本地）｜飞书图文版 P110

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P111 — Retrying Flaky Activities · This is a backup slide in case we cannot do th

> 讲义文字（节选）：CS329Z: Engineering AI Agents Retrying Flaky Activities This is a backup slide in case we cannot do the live demo.

页面图：`slides/p111.png`（本地）｜飞书图文版 P111

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P112 — This is a backup slide in case we cannot do the live demo. · Server Based Orchestration

> 讲义文字（节选）：CS329Z: Engineering AI Agents This is a backup slide in case we cannot do the live demo. Server Based Orchestration

页面图：`slides/p112.png`（本地）｜飞书图文版 P112

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P113 — Server Based Timing · This is a backup slide in case we cannot do th

> 讲义文字（节选）：CS329Z: Engineering AI Agents Server Based Timing This is a backup slide in case we cannot do the live demo.

页面图：`slides/p113.png`（本地）｜飞书图文版 P113

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P114 — Server Based Timing · This is a backup slide in case we cannot do th

> 讲义文字（节选）：CS329Z: Engineering AI Agents Server Based Timing This is a backup slide in case we cannot do the live demo.

页面图：`slides/p114.png`（本地）｜飞书图文版 P114

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P115 — Server Based Timing · This is a backup slide in case we cannot do th

> 讲义文字（节选）：CS329Z: Engineering AI Agents Server Based Timing This is a backup slide in case we cannot do the live demo.

页面图：`slides/p115.png`（本地）｜飞书图文版 P115

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P116 — Server Based Timing · This is a backup slide in case we cannot do th

> 讲义文字（节选）：CS329Z: Engineering AI Agents Server Based Timing This is a backup slide in case we cannot do the live demo.

页面图：`slides/p116.png`（本地）｜飞书图文版 P116

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P117 — Server Based Timing · This is a backup slide in case we cannot do th

> 讲义文字（节选）：CS329Z: Engineering AI Agents Server Based Timing This is a backup slide in case we cannot do the live demo.

页面图：`slides/p117.png`（本地）｜飞书图文版 P117

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P118 — Additional Observability Frameworks

> 讲义文字（节选）：CS329Z: Engineering AI Agents Additional Observability Frameworks

页面图：`slides/p118.png`（本地）｜飞书图文版 P118

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P119 — MLFlow

> 讲义文字（节选）：CS329Z: Engineering AI Agents MLFlow Image Credit: https://notebooks.databricks.com/devrel/mlflow/2024-11-27-dspy.html

页面图：`slides/p119.png`（本地）｜飞书图文版 P119

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P120 — LangSmith

> 讲义文字（节选）：CS329Z: Engineering AI Agents LangSmith Image Credit: https://www.langchain.com/blog/announcing-langsmith

页面图：`slides/p120.png`（本地）｜飞书图文版 P120

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P121 — LangFuse

> 讲义文字（节选）：CS329Z: Engineering AI Agents LangFuse Image Credit: https://langfuse.com/

页面图：`slides/p121.png`（本地）｜飞书图文版 P121

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P122 — Recap · Orchestration keeps agents reliable

> 讲义文字（节选）：CS329Z: Engineering AI Agents Recap • Orchestration keeps agents reliable  • Observability enables debugging and monitoring  • Pulling best practices and tools from software engineering will carry over into  agent engineering as well.  • Setting up evals, monitoring, durable execution, etc. is what 

页面图：`slides/p122.png`（本地）｜飞书图文版 P122

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P123 — Best Practices and Challenges

> 讲义文字（节选）：CS329Z: Engineering AI Agents Best Practices and Challenges “Engineer” Agents? Workflows Agent Harnesses Orchestration Best Practices

页面图：`slides/p123.png`（本地）｜飞书图文版 P123

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P124 — Keep it Simple

> 讲义文字（节选）：CS329Z: Engineering AI Agents Keep it Simple Model Workflow or  Compound AI System Agent Small part of  a larger  system Logic and  Orchestration  Lies in the  Program Control flow  is role of the  AI Model • You might not always need to build an agent.  Sometimes a workflow is right for  the task. 

页面图：`slides/p124.png`（本地）｜飞书图文版 P124

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P125 — Make Failures Observable and Recoverable

> 讲义文字（节选）：CS329Z: Engineering AI Agents Make Failures Observable and Recoverable … • Trace model calls, tool calls, state changes,  and errors.  • Set timeouts, retry limits, and execution  budgets.  • Log outputs and diagnose failures.  • Monitor the state of your system. You can raise the error to the agent

页面图：`slides/p125.png`（本地）｜飞书图文版 P125

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P126 — Example: Shepherd

> 讲义文字（节选）：CS329Z: Engineering AI Agents Example: Shepherd Image Credit: https://arxiv.org/pdf/2605.10913

页面图：`slides/p126.png`（本地）｜飞书图文版 P126

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P127 — Run Evaluations

> 讲义文字（节选）：CS329Z: Engineering AI Agents Run Evaluations • The best way to make design decisions is to ground  them in evals.  • Evaluations enable optimization  • Building a proper eval is one of the most important  steps when making an AI system.   • Choose your metrics wisely (accuracy, cost, latency,  etc.

页面图：`slides/p127.png`（本地）｜飞书图文版 P127

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P128 — Run Evaluations

> 讲义文字（节选）：CS329Z: Engineering AI Agents Run Evaluations Your Custom  Domain Eval! … Unless you are building a general coding agent harness or  testing a general agent system improvement, the standard  coding benchmarks are NOT what you should climb on.

页面图：`slides/p128.png`（本地）｜飞书图文版 P128

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P129 — Challenges / Limitations

> 讲义文字（节选）：CS329Z: Engineering AI Agents Challenges / Limitations Image Credit: https://hamel.dev/blog/posts/prompt/ • Abstractions lift you further from the  underlying system details, so ensure you  know what is going on under the hood.  • When building a complex AI system it can be  challenging to identify 

页面图：`slides/p129.png`（本地）｜飞书图文版 P129

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P130 — Recap · Engineer Agents by Building -> Running -> Eval

> 讲义文字（节选）：CS329Z: Engineering AI Agents Recap • Engineer Agents by Building -> Running -> Evaluating -> Improving.  The  engineering process is a cycle!  • Start simple and justify added complexity.  • Design for failure and recovery.  • Use evidence and evaluation to assess quality, cost, and latency.  • Ful

页面图：`slides/p130.png`（本地）｜飞书图文版 P130

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P131 — Summary

> 讲义文字（节选）：CS329Z: Engineering AI Agents Summary “Engineer” Agents? Workflows Agent Harnesses Orchestration Best Practices

页面图：`slides/p131.png`（本地）｜飞书图文版 P131

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P132 — Summary

> 讲义文字（节选）：CS329Z: Engineering AI Agents Summary • What does it mean to “Engineer” Agents?  • Frameworks for Workflows and Programs (DSPy, LangGraph)  • Open Source Agent Harnesses  • Orchestration and Telemetry (Temporal)  • Best Practices and Challenges

页面图：`slides/p132.png`（本地）｜飞书图文版 P132

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。
