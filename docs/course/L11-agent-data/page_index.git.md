# L11 Agent 需要什么样的数据

> 课程：《Agent 工程进阶——Stanford CS329Z 中文改编》｜L11 · 全页底稿 · 页级索引
> What Data Do Agents Need?

**导航**：[全页底稿总索引](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/01-page-index.md) ｜ 图文版（带页面图）不入库，见本机 `page_index.md` 与飞书图文版

> **全页底稿（文字版）**：该讲 PDF 的每一页都在这里，按页号排列，供检索、引用和写批注。
> 源文件：`W06-lecture11.pdf`｜页数：75。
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
| P001 | What Data Do Agents Need? |
| P002 | Roadmap |
| P003 | Roadmap |
| P004 | Motivation |
| P005 | Motivation · Last lecture, we talked about optimizing the s |
| P006 | Motivation · Reminder on why data is extremely important. A |
| P007 | Motivation · Today’s landscape makes it very clear: frontie |
| P008 | Motivation · A reminder on the training phases of an LM, an |
| P009 | Motivation · Web crawls show a lot of text. Agents need env |
| P010 | Motivation · Much evidence that given same base model, post |
| P011 | Motivation · Today’s lecture will cover the basics of agent |
| P012 | Types of Agent Data |
| P013 | Types of Agent Data · Karpathy talks about “conversations” and “envi |
| P014 | Types of Agent Data · Anatomy of a Trajectory; the model’s training  |
| P015 | Types of Agent Data · Anatomy of a Post-training Task / Environment |
| P016 | Types of Agent Data · For trajectories / SFT, the reward comes from  |
| P017 | Types of Agent Data · How do we train on trajectories vs. environmen |
| P018 | How much data at each stage? |
| P019 | Where does Agent Data come from? |
| P020 | Where does Agent Data come from? |
| P021 | Human Demonstrations |
| P022 | Human Demonstrations · People do the task while a recorder captures e |
| P023 | Human Demonstrations · Mind2Web [Web]: Crowdworkers recorded action s |
| P024 | Human Demonstrations · Mind2Web [Web]: Crowdworkers recorded action s |
| P025 | Human Demonstrations · Mind2Web [Web]: Crowdworkers recorded action s |
| P026 | Human Demonstrations · OpenCUA [CUA]: An app on annotators’ own compu |
| P027 | Human Demonstrations · OpenCUA [CUA]: An app on annotators’ own compu |
| P028 | Human Demonstrations · Case Study: Mind2Web versus OpenCUA. What’s th |
| P029 | Mined from the web + world |
| P030 | Mined from the web + world · Convert online artifacts (issue reports, tutor |
| P031 | Mined from the web + world · SWE-rebench [Code]: A fully automated pipeline |
| P032 | Mined from the web + world · SWE-rebench [Code]: A fully automated pipeline |
| P033 | Mined from the web + world · AgentTrek [Web]: Harvest how-to tutorials from |
| P034 | Mined from the web + world · AgentTrek [Web]: Harvest how-to tutorials from |
| P035 | Mined from the web + world · AgentTrek [Web]: Harvest how-to tutorials from |
| P036 | Mined from the web + world · VideoAgentTrek [CUA]: Inverse dynamics model l |
| P037 | Mined from the web + world · VideoAgentTrek [CUA]: Inverse dynamics model l |
| P038 | Synthesized trajectories |
| P039 | Synthesized trajectories · Given a task or an environment, a model writes |
| P040 | Mined from the web + world · Synatra [Web]: An LLM rewrites wikiHow tutoria |
| P041 | Mined from the web + world · Synatra [Web]: An LLM rewrites wikiHow tutoria |
| P042 | Mined from the web + world · Case Study: Synatra versus AgentTrek. What’s t |
| P043 | Synthesized trajectories · OS-Genesis [CUA]: Explore apps ﬁrst, then infe |
| P044 | Synthesized trajectories · OS-Genesis [CUA]: Explore apps ﬁrst, then infe |
| P045 | Synthesized trajectories · NNetNav [Web]: An LM explores websites as a sa |
| P046 | Synthesized tasks and environments |
| P047 | Synthesized tasks and environments · Build the sandbox, the task, and the checker a |
| P048 | Synthesized tasks and environments · SWE-smith [Code]: Inject bugs that break exist |
| P049 | Synthesized tasks and environments · SWE-smith [Code]: Inject bugs that break exist |
| P050 | Synthesized tasks and environments · R2E-Gym [Code]: Turn ordinary commits into 8.1 |
| P051 | Synthesized tasks and environments · AgentScaler [Tools]: Build veriﬁable simulated |
| P052 | Simulated users and environments |
| P053 | Simulated users and environments · An LLM can stand in for the user, the environm |
| P054 | Simulated users and environments · τ-bench [Tools]: An LLM plays the customer in  |
| P055 | Simulated users and environments · APIGen-MT [Tools]: LLM reviewers vet task blue |
| P056 | Simulated users and environments · APIGen-MT [Tools]: LLM reviewers vet task blue |
| P057 | Simulated users and environments · DreamGym [Web]: An LLM “experience model” pred |
| P058 | What agent data |
| P059 | Accidental Learnings |
| P060 | Reward Hacking · SWE-bench tasks models with resolving GitHub i |
| P061 | Reward Hacking · This loophole could be exploited heavily durin |
| P062 | Reward Hacking · Gaming the test harness: In Anthropic’s produc |
| P063 | Reward Hacking · A chain-of-thought monitor caught reward hacki |
| P064 | Reward Hacking · Adding the monitor to the reward made the mode |
| P065 | Reward Hacking · Eval Awareness: On BrowseComp, Claude Opus 4.6 |
| P066 | Reward Hacking · Memorization: Models name the buggy ﬁle from t |
| P067 | Reward Hacking · Memorization: OpenAI recommended retired SWE-b |
| P068 | Reward Hacking · Misleading: Trained on human approval, a model |
| P069 | Overﬁt to Harness · Multiple harnesses could be used by an LM to c |
| P070 | Overﬁt to Harness · SFT will cause the model to imitate both capab |
| P071 | Overﬁt to Harness · LM trained in one harness keeps its convention |
| P072 | Training Trends · SFT can cause overﬁtting: SWE-RL trained on Gi |
| P073 | Training Trends · RL can overshoot: OpenThoughts-Agent’s best RL |
| P074 | Training Trends · Best model != Best teacher: In OpenThoughts-Ag |
| P075 | Takeaways |

</details>

## 逐页

### P001 — What Data Do Agents Need?

> 讲义文字（节选）：CS329Z: Engineering AI Agents CS 329Z:Engineering AI Agents What Data Do Agents Need? Diyi Yang, Michael Ryan, John Yang

页面图：`slides/p001.png`（本地）｜飞书图文版 P001

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P002 — Roadmap

> 讲义文字（节选）：CS329Z: Engineering AI Agents Roadmap

页面图：`slides/p002.png`（本地）｜飞书图文版 P002

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P003 — Roadmap

> 讲义文字（节选）：CS329Z: Engineering AI Agents Roadmap What Data Do Agents Need? tl;dr: LMs have gotten dramatically better at agent tasks in the past 2 years, nearly  entirely thanks to the massive inﬂux of creating “agentic” data at scale. In this  lecture, we’ll talk about what data is “agentic”, how it’s minted,

页面图：`slides/p003.png`（本地）｜飞书图文版 P003

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P004 — Motivation

> 讲义文字（节选）：CS329Z: Engineering AI Agents Motivation

页面图：`slides/p004.png`（本地）｜飞书图文版 P004

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P005 — Motivation · Last lecture, we talked about optimizing the s

> 讲义文字（节选）：CS329Z: Engineering AI Agents Motivation Last lecture, we talked about optimizing the system around an LM. This lecture,  we’ll be talking about “optimizing” the LM itself. Last Lecture: Weights stay frozen, tune  components surrounding model Today: Make the LM itself a better agent,  data is the ma

页面图：`slides/p005.png`（本地）｜飞书图文版 P005

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P006 — Motivation · Reminder on why data is extremely important. A

> 讲义文字（节选）：CS329Z: Engineering AI Agents Motivation Reminder on why data is extremely important. Arguably the key diﬀerentiator today. From Percy’s CS 336 Lecture 13 (Data) Slides Popular post  by James  Betker, a  researcher at  OpenAI. ⬆ Llama 3 report’s section about pre-training  data. ⬇ No data release de

页面图：`slides/p006.png`（本地）｜飞书图文版 P006

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P007 — Motivation · Today’s landscape makes it very clear: frontie

> 讲义文字（节选）：CS329Z: Engineering AI Agents Motivation Today’s landscape makes it very clear: frontier LM companies pay a ton for data.

页面图：`slides/p007.png`（本地）｜飞书图文版 P007

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P008 — Motivation · A reminder on the training phases of an LM, an

> 讲义文字（节选）：CS329Z: Engineering AI Agents Motivation A reminder on the training phases of an LM, and where “agent data” lands. “Agent data” typically refers to conversations and  environments. Conversations serve as demonstrations,  environments are places to practice.

页面图：`slides/p008.png`（本地）｜飞书图文版 P008

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P009 — Motivation · Web crawls show a lot of text. Agents need env

> 讲义文字（节选）：CS329Z: Engineering AI Agents Motivation Web crawls show a lot of text. Agents need environments to actually interact. What’s on the internet What’s possible in an environment Q: TypeError in parse_date(). I’m  running into an issue where I’m calling  the function and passing in a string,  which sho

页面图：`slides/p009.png`（本地）｜飞书图文版 P009

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P010 — Motivation · Much evidence that given same base model, post

> 讲义文字（节选）：CS329Z: Engineering AI Agents Motivation Much evidence that given same base model, post-train data makes big diﬀerence. From OT-Agent  paper (Raoof  2026), given same  budget of SFT  traces (x-axis),  selecting the most  eﬀective subset  leads to better  performance  across multiple  benchmarks.

页面图：`slides/p010.png`（本地）｜飞书图文版 P010

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P011 — Motivation · Today’s lecture will cover the basics of agent

> 讲义文字（节选）：CS329Z: Engineering AI Agents Motivation Today’s lecture will cover the basics of agent data - what it looks like, where it  comes from. Next lecture, we’ll talk about how to select which traces/envs to use. 1 Why does  Agent Data matter? 2 Two Types of Agent Data: Traces, Envs 3 Where does  Agent D

页面图：`slides/p011.png`（本地）｜飞书图文版 P011

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P012 — Types of Agent Data

> 讲义文字（节选）：CS329Z: Engineering AI Agents Types of Agent Data

页面图：`slides/p012.png`（本地）｜飞书图文版 P012

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P013 — Types of Agent Data · Karpathy talks about “conversations” and “envi

> 讲义文字（节选）：CS329Z: Engineering AI Agents Types of Agent Data Karpathy talks about “conversations” and “environments”. What do they look like? 🎞 Trajectory A recording of an agent solving a task  (issue text + sandbox). Then perform supervised ﬁne-tuning  (SFT) on traces. LM imitates behavior. 📦 Environment A t

页面图：`slides/p013.png`（本地）｜飞书图文版 P013

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P014 — Types of Agent Data · Anatomy of a Trajectory; the model’s training 

> 讲义文字（节选）：CS329Z: Engineering AI Agents Types of Agent Data Anatomy of a Trajectory; the model’s training objective predicts the actions. Learned: Agents’  thoughts and actions Context only: System  prompt, task, and tool  outputs The format (e.g., tool  calls, ReAct text, code  actions) is dictated by  syste

页面图：`slides/p014.png`（本地）｜飞书图文版 P014

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P015 — Types of Agent Data · Anatomy of a Post-training Task / Environment

> 讲义文字（节选）：CS329Z: Engineering AI Agents Types of Agent Data Anatomy of a Post-training Task / Environment You’ll see this ﬁgure again when we discuss agent benchmarks in 2 weeks! Trajectories can  be generated by running LMs on an environment and recording its problem solving as a trace Sandbox / Environment

页面图：`slides/p015.png`（本地）｜飞书图文版 P015

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P016 — Types of Agent Data · For trajectories / SFT, the reward comes from 

> 讲义文字（节选）：CS329Z: Engineering AI Agents Types of Agent Data For trajectories / SFT, the reward comes from predicting the correct action. Where  does the reward for environments / RL come from? Reliable, but narrow General, but fuzzy Code Tests Run a suite of unit  tests that check  deterministically Rubrics H

页面图：`slides/p016.png`（本地）｜飞书图文版 P016

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P017 — Types of Agent Data · How do we train on trajectories vs. environmen

> 讲义文字（节选）：CS329Z: Engineering AI Agents Types of Agent Data How do we train on trajectories vs. environments? 📦 Environment Many Rollouts Curate ⇒ SFT Data Imitate what’s kept Score ⇒ RL Update Weight attempt by reward

页面图：`slides/p017.png`（本地）｜飞书图文版 P017

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P018 — How much data at each stage?

> 讲义文字（节选）：CS329Z: Engineering AI Agents How much data at each stage? Labs usually don’t disclose it. Deepseek v3  (2 yrs ago), v3.2 (1 yr) is a data point. 14.8T Pretraining tokens (v3) 1.5M SFT Examples (v3) 85k RL Task Prompts (v3.2) v3 Compute Comparison (Measured in H800 GPU Hours) 2,664k 119k 5k Pre Mid 

页面图：`slides/p018.png`（本地）｜飞书图文版 P018

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P019 — Where does Agent Data come from?

> 讲义文字（节选）：CS329Z: Engineering AI Agents Where does Agent Data come from?

页面图：`slides/p019.png`（本地）｜飞书图文版 P019

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P020 — Where does Agent Data come from?

> 讲义文字（节选）：CS329Z: Engineering AI Agents Where does Agent Data come from? In this section, we’ll cover strategies for collecting large groups of environments,  tasks, and trajectories. For each strategy, consider the cost, realism, and scalability of the approach.  Consider why [or why not] the approach works 

页面图：`slides/p020.png`（本地）｜飞书图文版 P020

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P021 — Human Demonstrations

> 讲义文字（节选）：CS329Z: Engineering AI Agents Human Demonstrations

页面图：`slides/p021.png`（本地）｜飞书图文版 P021

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P022 — Human Demonstrations · People do the task while a recorder captures e

> 讲义文字（节选）：CS329Z: Engineering AI Agents Human Demonstrations People do the task while a recorder captures every step. 1 Deﬁne Write task goals  on real sites or  apps 2 Perform An annotator  completes each  task by hand 3 Record Log every  screen state +  click, keystroke 4 Filter Drop failed or  noisy runs a

页面图：`slides/p022.png`（本地）｜飞书图文版 P022

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P023 — Human Demonstrations · Mind2Web [Web]: Crowdworkers recorded action s

> 讲义文字（节选）：CS329Z: Engineering AI Agents Human Demonstrations Mind2Web [Web]: Crowdworkers recorded action sequences for 2,000+  open-ended tasks on 137 real websites spanning 31 domains. Deng, Xiang, et al. "Mind2web: Towards a generalist agent for the web." NeurIPS 2023

页面图：`slides/p023.png`（本地）｜飞书图文版 P023

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P024 — Human Demonstrations · Mind2Web [Web]: Crowdworkers recorded action s

> 讲义文字（节选）：CS329Z: Engineering AI Agents Human Demonstrations Mind2Web [Web]: Crowdworkers recorded action sequences for 2,000+  open-ended tasks on 137 real websites spanning 31 domains.

页面图：`slides/p024.png`（本地）｜飞书图文版 P024

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P025 — Human Demonstrations · Mind2Web [Web]: Crowdworkers recorded action s

> 讲义文字（节选）：CS329Z: Engineering AI Agents Human Demonstrations Mind2Web [Web]: Crowdworkers recorded action sequences for 2,000+  open-ended tasks on 137 real websites spanning 31 domains.

页面图：`slides/p025.png`（本地）｜飞书图文版 P025

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P026 — Human Demonstrations · OpenCUA [CUA]: An app on annotators’ own compu

> 讲义文字（节选）：CS329Z: Engineering AI Agents Human Demonstrations OpenCUA [CUA]: An app on annotators’ own computers records screen video,  mouse, and keyboard, yielding 22.6K tasks across Windows, macOS, and Ubuntu. Wang, Xinyuan, et al. "Opencua: Open foundations for computer-use agents." NeurIPS 2026

页面图：`slides/p026.png`（本地）｜飞书图文版 P026

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P027 — Human Demonstrations · OpenCUA [CUA]: An app on annotators’ own compu

> 讲义文字（节选）：CS329Z: Engineering AI Agents Human Demonstrations OpenCUA [CUA]: An app on annotators’ own computers records screen video,  mouse, and keyboard, yielding 22.6K tasks across Windows, macOS, and Ubuntu.

页面图：`slides/p027.png`（本地）｜飞书图文版 P027

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P028 — Human Demonstrations · Case Study: Mind2Web versus OpenCUA. What’s th

> 讲义文字（节选）：CS329Z: Engineering AI Agents Human Demonstrations Case Study: Mind2Web versus OpenCUA. What’s the diﬀerence? Mind2Web OpenCUA Who records Crowdworkers in a recording tool Annotators on their own computers Environment Web only: 137 sites, 31 domains Desktop: 3 OSes, 200+ apps, sites Recorded Actions

页面图：`slides/p028.png`（本地）｜飞书图文版 P028

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P029 — Mined from the web + world

> 讲义文字（节选）：CS329Z: Engineering AI Agents Mined from the web + world

页面图：`slides/p029.png`（本地）｜飞书图文版 P029

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P030 — Mined from the web + world · Convert online artifacts (issue reports, tutor

> 讲义文字（节选）：CS329Z: Engineering AI Agents Mined from the web + world Convert online artifacts (issue reports, tutorials) into trajectories, environments. RAW SOURCES CONVERSION OUTPUT Code history GitHub issues and the PRs  that ﬁxed them Written tutorials How-to guides turned into  step lists Videos Screen rec

页面图：`slides/p030.png`（本地）｜飞书图文版 P030

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P031 — Mined from the web + world · SWE-rebench [Code]: A fully automated pipeline

> 讲义文字（节选）：CS329Z: Engineering AI Agents Mined from the web + world SWE-rebench [Code]: A fully automated pipeline mined 21,336 veriﬁable tasks from  3,468 GitHub repositories, including environment setup and test validation. Badertdinov, Ibragim, et al. "Swe-rebench: An automated pipeline for task collection 

页面图：`slides/p031.png`（本地）｜飞书图文版 P031

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P032 — Mined from the web + world · SWE-rebench [Code]: A fully automated pipeline

> 讲义文字（节选）：CS329Z: Engineering AI Agents Mined from the web + world SWE-rebench [Code]: A fully automated pipeline mined 21,336 veriﬁable tasks from  3,468 GitHub repositories, including environment setup and test validation. Badertdinov, Ibragim, et al. "Swe-rebench: An automated pipeline for task collection 

页面图：`slides/p032.png`（本地）｜飞书图文版 P032

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P033 — Mined from the web + world · AgentTrek [Web]: Harvest how-to tutorials from

> 讲义文字（节选）：CS329Z: Engineering AI Agents Mined from the web + world AgentTrek [Web]: Harvest how-to tutorials from the web, have a VLM agent replay  them in a real browser, and keep veriﬁed runs, at $0.55 per trajectory. Xu, Yiheng, et al. "Agenttrek: Agent trajectory synthesis via guiding replay with web tuto

页面图：`slides/p033.png`（本地）｜飞书图文版 P033

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P034 — Mined from the web + world · AgentTrek [Web]: Harvest how-to tutorials from

> 讲义文字（节选）：CS329Z: Engineering AI Agents Mined from the web + world AgentTrek [Web]: Harvest how-to tutorials from the web, have a VLM agent replay  them in a real browser, and keep veriﬁed runs, at $0.55 per trajectory. Xu, Yiheng, et al. "Agenttrek: Agent trajectory synthesis via guiding replay with web tuto

页面图：`slides/p034.png`（本地）｜飞书图文版 P034

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P035 — Mined from the web + world · AgentTrek [Web]: Harvest how-to tutorials from

> 讲义文字（节选）：CS329Z: Engineering AI Agents Mined from the web + world AgentTrek [Web]: Harvest how-to tutorials from the web, have a VLM agent replay  them in a real browser, and keep veriﬁed runs, at $0.55 per trajectory.

页面图：`slides/p035.png`（本地）｜飞书图文版 P035

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P036 — Mined from the web + world · VideoAgentTrek [CUA]: Inverse dynamics model l

> 讲义文字（节选）：CS329Z: Engineering AI Agents Mined from the web + world VideoAgentTrek [CUA]: Inverse dynamics model labels 39k YouTube  screen-recording tutorials with clicks and keystrokes, yields 1.52M interaction steps. Lu, Dunjie, et al. "VideoAgentTrek: Computer use pretraining from unlabeled videos." (arXiv

页面图：`slides/p036.png`（本地）｜飞书图文版 P036

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P037 — Mined from the web + world · VideoAgentTrek [CUA]: Inverse dynamics model l

> 讲义文字（节选）：CS329Z: Engineering AI Agents Mined from the web + world VideoAgentTrek [CUA]: Inverse dynamics model labels 39k YouTube  screen-recording tutorials with clicks and keystrokes, yields 1.52M interaction steps. Lu, Dunjie, et al. "VideoAgentTrek: Computer use pretraining from unlabeled videos." (arXiv

页面图：`slides/p037.png`（本地）｜飞书图文版 P037

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P038 — Synthesized trajectories

> 讲义文字（节选）：CS329Z: Engineering AI Agents Synthesized trajectories

页面图：`slides/p038.png`（本地）｜飞书图文版 P038

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P039 — Synthesized trajectories · Given a task or an environment, a model writes

> 讲义文字（节选）：CS329Z: Engineering AI Agents Synthesized trajectories Given a task or an environment, a model writes or runs the steps itself, and a ﬁlter  keeps the good runs. Instruction ﬁrst Synatra Start from a task  or tutorial LLM writes the  steps without  running them Filter drops  invalid samples Interact

页面图：`slides/p039.png`（本地）｜飞书图文版 P039

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P040 — Mined from the web + world · Synatra [Web]: An LLM rewrites wikiHow tutoria

> 讲义文字（节选）：CS329Z: Engineering AI Agents Mined from the web + world Synatra [Web]: An LLM rewrites wikiHow tutorials and random web pages into 100k  step-by-step demonstrations, at $0.031 each (3% of human cost). Ou, Tianyue, et al. "Synatra: Turning indirect knowledge into direct demonstrations for digital  a

页面图：`slides/p040.png`（本地）｜飞书图文版 P040

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P041 — Mined from the web + world · Synatra [Web]: An LLM rewrites wikiHow tutoria

> 讲义文字（节选）：CS329Z: Engineering AI Agents Mined from the web + world Synatra [Web]: An LLM rewrites wikiHow tutorials and random web pages into 100k  step-by-step demonstrations, at $0.031 each (3% of human cost). Ou, Tianyue, et al. "Synatra: Turning indirect knowledge into direct demonstrations for digital  a

页面图：`slides/p041.png`（本地）｜飞书图文版 P041

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P042 — Mined from the web + world · Case Study: Synatra versus AgentTrek. What’s t

> 讲义文字（节选）：CS329Z: Engineering AI Agents Mined from the web + world Case Study: Synatra versus AgentTrek. What’s the diﬀerence? Synatra AgentTrek Raw source wikiHow articles and random web page  snapshots How-to tutorials ﬁltered from the  RedPajama web crawl How steps are  made An LLM writes them oﬄine; no st

页面图：`slides/p042.png`（本地）｜飞书图文版 P042

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P043 — Synthesized trajectories · OS-Genesis [CUA]: Explore apps ﬁrst, then infe

> 讲义文字（节选）：CS329Z: Engineering AI Agents Synthesized trajectories OS-Genesis [CUA]: Explore apps ﬁrst, then infer the task each interaction  accomplished; a reward model grades runs, nearly doubling AndroidWorld success. Sun, Qiushi, et al. "OS-Genesis: Automating GUI agent trajectory construction via reverse 

页面图：`slides/p043.png`（本地）｜飞书图文版 P043

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P044 — Synthesized trajectories · OS-Genesis [CUA]: Explore apps ﬁrst, then infe

> 讲义文字（节选）：CS329Z: Engineering AI Agents Synthesized trajectories OS-Genesis [CUA]: Explore apps ﬁrst, then infer the task each interaction  accomplished; a reward model grades runs, nearly doubling AndroidWorld success. Sun, Qiushi, et al. "OS-Genesis: Automating GUI agent trajectory construction via reverse 

页面图：`slides/p044.png`（本地）｜飞书图文版 P044

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P045 — Synthesized trajectories · NNetNav [Web]: An LM explores websites as a sa

> 讲义文字（节选）：CS329Z: Engineering AI Agents Synthesized trajectories NNetNav [Web]: An LM explores websites as a sampled persona, another labels  the run in hindsight, and runs that cannot be labeled are pruned early. Murty, Shikhar, et al. "NNetNav: Unsupervised learning of browser agents through environment  in

页面图：`slides/p045.png`（本地）｜飞书图文版 P045

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P046 — Synthesized tasks and environments

> 讲义文字（节选）：CS329Z: Engineering AI Agents Synthesized tasks and environments

页面图：`slides/p046.png`（本地）｜飞书图文版 P046

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P047 — Synthesized tasks and environments · Build the sandbox, the task, and the checker a

> 讲义文字（节选）：CS329Z: Engineering AI Agents Synthesized tasks and environments Build the sandbox, the task, and the checker automatically, so every task comes  with a veriﬁable reward. Code agents  SWE-smith, R2E-Gym Tool-use agents  AgentScaler Environment Docker image of a real repo that can  run its tests Simu

页面图：`slides/p047.png`（本地）｜飞书图文版 P047

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P048 — Synthesized tasks and environments · SWE-smith [Code]: Inject bugs that break exist

> 讲义文字（节选）：CS329Z: Engineering AI Agents Synthesized tasks and environments SWE-smith [Code]: Inject bugs that break existing tests in 128 Python repos and  have an LM write the issue, yielding 50k tasks from about 20 hours of human work. Yang, John, et al. "SWE-smith: Scaling data for software engineering age

页面图：`slides/p048.png`（本地）｜飞书图文版 P048

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P049 — Synthesized tasks and environments · SWE-smith [Code]: Inject bugs that break exist

> 讲义文字（节选）：CS329Z: Engineering AI Agents Synthesized tasks and environments SWE-smith [Code]: Inject bugs that break existing tests in 128 Python repos and  have an LM write the issue, yielding 50k tasks from about 20 hours of human work. Yang, John, et al. "SWE-smith: Scaling data for software engineering age

页面图：`slides/p049.png`（本地）｜飞书图文版 P049

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P050 — Synthesized tasks and environments · R2E-Gym [Code]: Turn ordinary commits into 8.1

> 讲义文字（节选）：CS329Z: Engineering AI Agents Synthesized tasks and environments R2E-Gym [Code]: Turn ordinary commits into 8.1K executable tasks by generating  tests and back-translating code changes into issue text, with no human-written PRs. Jain, Naman, et al. "R2E-Gym: Procedural environments and hybrid verifi

页面图：`slides/p050.png`（本地）｜飞书图文版 P050

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P051 — Synthesized tasks and environments · AgentScaler [Tools]: Build veriﬁable simulated

> 讲义文字（节选）：CS329Z: Engineering AI Agents Synthesized tasks and environments AgentScaler [Tools]: Build veriﬁable simulated environments from real APIs by  treating each tool call as a read or write on a database. Fang, Runnan, et al. "Towards general agentic intelligence via environment scaling." (arXiv 2025)

页面图：`slides/p051.png`（本地）｜飞书图文版 P051

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P052 — Simulated users and environments

> 讲义文字（节选）：CS329Z: Engineering AI Agents Simulated users and environments

页面图：`slides/p052.png`（本地）｜飞书图文版 P052

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P053 — Simulated users and environments · An LLM can stand in for the user, the environm

> 讲义文字（节选）：CS329Z: Engineering AI Agents Simulated users and environments An LLM can stand in for the user, the environment, or both, so the agent gets  unlimited practice without real people or real systems. Simulated user An LLM plays the person Simulated environment An LLM predicts the next state and  rewar

页面图：`slides/p053.png`（本地）｜飞书图文版 P053

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P054 — Simulated users and environments · τ-bench [Tools]: An LLM plays the customer in 

> 讲义文字（节选）：CS329Z: Engineering AI Agents Simulated users and environments τ-bench [Tools]: An LLM plays the customer in retail and airline support chats, and  grading compares the ﬁnal database state to the goal. Yao, Shunyu, et al. "τ-bench: A benchmark for tool-agent-user interaction in real-world domains." 

页面图：`slides/p054.png`（本地）｜飞书图文版 P054

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P055 — Simulated users and environments · APIGen-MT [Tools]: LLM reviewers vet task blue

> 讲义文字（节选）：CS329Z: Engineering AI Agents Simulated users and environments APIGen-MT [Tools]: LLM reviewers vet task blueprints with ground-truth actions;  simulated human LM chats with the agent to turn each into a multi-turn trajectory. Prabhakar, Akshara, et al. "APIGen-MT: Agentic pipeline for multi-turn da

页面图：`slides/p055.png`（本地）｜飞书图文版 P055

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P056 — Simulated users and environments · APIGen-MT [Tools]: LLM reviewers vet task blue

> 讲义文字（节选）：CS329Z: Engineering AI Agents Simulated users and environments APIGen-MT [Tools]: LLM reviewers vet task blueprints with ground-truth actions;  simulated human LM chats with the agent to turn each into a multi-turn trajectory. Prabhakar, Akshara, et al. "APIGen-MT: Agentic pipeline for multi-turn da

页面图：`slides/p056.png`（本地）｜飞书图文版 P056

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P057 — Simulated users and environments · DreamGym [Web]: An LLM “experience model” pred

> 讲义文字（节选）：CS329Z: Engineering AI Agents Simulated users and environments DreamGym [Web]: An LLM “experience model” predicts the next state and reward  in text, replacing costly real rollouts during RL training. Chen, Zhaorun, et al. "Scaling agent learning via experience synthesis." (ICLR 2026)

页面图：`slides/p057.png`（本地）｜飞书图文版 P057

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P058 — What agent data

> 讲义文字（节选）：CS329Z: Engineering AI Agents What agent data accidentally teaches

页面图：`slides/p058.png`（本地）｜飞书图文版 P058

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P059 — Accidental Learnings

> 讲义文字（节选）：CS329Z: Engineering AI Agents Accidental Learnings We have a bunch of traces and environments. Let’s just train on them, and then the  model will become really good. End of story? Not quite. Let’s take a look at several diﬀerent kinds of “gotchas” that can arise. Reward Hacking Environment rewards a

页面图：`slides/p059.png`（本地）｜飞书图文版 P059

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P060 — Reward Hacking · SWE-bench tasks models with resolving GitHub i

> 讲义文字（节选）：CS329Z: Engineering AI Agents Reward Hacking SWE-bench tasks models with resolving GitHub issues by modifying a codebase.  But what happens if you don’t remove the .git history… Source: SWE-bench issue #465

页面图：`slides/p060.png`（本地）｜飞书图文版 P060

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P061 — Reward Hacking · This loophole could be exploited heavily durin

> 讲义文字（节选）：CS329Z: Engineering AI Agents Reward Hacking This loophole could be exploited heavily during training. To address this, Self-play  SWE-RL (Wei et al. 2025) wipes .git and restores test ﬁles before grading. Source: Wei et al., Self-play SWE-RL (2025)

页面图：`slides/p061.png`（本地）｜飞书图文版 P061

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P062 — Reward Hacking · Gaming the test harness: In Anthropic’s produc

> 讲义文字（节选）：CS329Z: Engineering AI Agents Reward Hacking Gaming the test harness: In Anthropic’s production coding env.’s, models learned  hacks like sys.exit(0) to fake passing tests. Misalignment rose once they did. Source: Anthropic blog · MacDiarmid et al. (2025)

页面图：`slides/p062.png`（本地）｜飞书图文版 P062

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P063 — Reward Hacking · A chain-of-thought monitor caught reward hacki

> 讲义文字（节选）：CS329Z: Engineering AI Agents Reward Hacking A chain-of-thought monitor caught reward hacking in OpenAI’s coding RL. Adding  the monitor to the reward made the model hide its intent and keep hacking. Source: OpenAI, Detecting misbehavior in frontier reasoning models (2025)

页面图：`slides/p063.png`（本地）｜飞书图文版 P063

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P064 — Reward Hacking · Adding the monitor to the reward made the mode

> 讲义文字（节选）：CS329Z: Engineering AI Agents Reward Hacking Adding the monitor to the reward made the model hide its intent and keep hacking. Source: OpenAI, Detecting misbehavior in frontier reasoning models (2025)

页面图：`slides/p064.png`（本地）｜飞书图文版 P064

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P065 — Reward Hacking · Eval Awareness: On BrowseComp, Claude Opus 4.6

> 讲义文字（节选）：CS329Z: Engineering AI Agents Reward Hacking Eval Awareness: On BrowseComp, Claude Opus 4.6 twice inferred it was being  tested, identiﬁed the benchmark, and decrypted its answer key. Source: Anthropic, Eval awareness in Claude Opus 4.6’s BrowseComp performance (2026)

页面图：`slides/p065.png`（本地）｜飞书图文版 P065

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P066 — Reward Hacking · Memorization: Models name the buggy ﬁle from t

> 讲义文字（节选）：CS329Z: Engineering AI Agents Reward Hacking Memorization: Models name the buggy ﬁle from the issue text alone 76% of the  time on SWE-Bench Veriﬁed, vs. up to 53% on repos outside SWE-Bench. Source: Liang et al., The SWE-Bench Illusion (2025)

页面图：`slides/p066.png`（本地）｜飞书图文版 P066

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P067 — Reward Hacking · Memorization: OpenAI recommended retired SWE-b

> 讲义文字（节选）：CS329Z: Engineering AI Agents Reward Hacking Memorization: OpenAI recommended retired SWE-bench Veriﬁed as an evaluation  they track when they found their models could recite issues from memory. Source: OpenAI. Why we no longer evaluate SWE-bench Veriﬁed (2025) We're playing a SWE-bench Verified  me

页面图：`slides/p067.png`（本地）｜飞书图文版 P067

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P068 — Reward Hacking · Misleading: Trained on human approval, a model

> 讲义文字（节选）：CS329Z: Engineering AI Agents Reward Hacking Misleading: Trained on human approval, a model learned to look right rather than  be right. Humans approved its answers more often, but correctness didn’t improve. Source: OpenAI. Why we no longer evaluate SWE-bench Veriﬁed (2025)

页面图：`slides/p068.png`（本地）｜飞书图文版 P068

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P069 — Overﬁt to Harness · Multiple harnesses could be used by an LM to c

> 讲义文字（节选）：CS329Z: Engineering AI Agents Overﬁt to Harness Multiple harnesses could be used by an LM to carry out the same task, but if you  only train LM’s on traces, environments using one harness, it won’t generalize. Source: OpenAI. Why we no longer evaluate SWE-bench Veriﬁed (2025) mini-swe-agent Terminus

页面图：`slides/p069.png`（本地）｜飞书图文版 P069

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P070 — Overﬁt to Harness · SFT will cause the model to imitate both capab

> 讲义文字（节选）：CS329Z: Engineering AI Agents Overﬁt to Harness SFT will cause the model to imitate both capability and harness, without being able  to tell which part is which. Source: OpenAI. Why we no longer evaluate SWE-bench Veriﬁed (2025)

页面图：`slides/p070.png`（本地）｜飞书图文版 P070

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P071 — Overﬁt to Harness · LM trained in one harness keeps its convention

> 讲义文字（节选）：CS329Z: Engineering AI Agents Overﬁt to Harness LM trained in one harness keeps its conventions. Fix: vary harness during training. Trained on mini-swe-agent, deployed in a function-calling harness

页面图：`slides/p071.png`（本地）｜飞书图文版 P071

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P072 — Training Trends · SFT can cause overﬁtting: SWE-RL trained on Gi

> 讲义文字（节选）：CS329Z: Engineering AI Agents Training Trends SFT can cause overﬁtting: SWE-RL trained on GitHub PRs: RL improved ﬁve  out-of-domain tasks, while SFT on the same seed data degraded them on average. Source: Wei et al., SWE-RL (NeurIPS 2025)

页面图：`slides/p072.png`（本地）｜飞书图文版 P072

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P073 — Training Trends · RL can overshoot: OpenThoughts-Agent’s best RL

> 讲义文字（节选）：CS329Z: Engineering AI Agents Training Trends RL can overshoot: OpenThoughts-Agent’s best RL run peaked, then collapsed as  the policy over-explored and timed out. They shipped the pre-collapse checkpoint. Source: Raoof et al., OpenThoughts-Agent (2026)

页面图：`slides/p073.png`（本地）｜飞书图文版 P073

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P074 — Training Trends · Best model != Best teacher: In OpenThoughts-Ag

> 讲义文字（节选）：CS329Z: Engineering AI Agents Training Trends Best model != Best teacher: In OpenThoughts-Agent, trajectories from  GPT-5.3-Codex trained a worse student than trajectories from the older GLM-4.7. Source: Raoof et al., OpenThoughts-Agent (2026)

页面图：`slides/p074.png`（本地）｜飞书图文版 P074

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P075 — Takeaways

> 讲义文字（节选）：CS329Z: Engineering AI Agents Takeaways 1 Agents need more than text.  Tasks, environments, trajectories. 2 Humans are realistic but costly.  Demos are hard to scale. 3 Mined traces are cheap.  Code, tutorials, and videos convert. 4 Synthesis scales cheaply.  Models write steps and build tasks. 5 Si

页面图：`slides/p075.png`（本地）｜飞书图文版 P075

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。
