# L12 数据选择与质量

> 课程：《Agent 工程进阶——Stanford CS329Z 中文改编》｜L12 · 全页底稿 · 页级索引
> Data Selection & Quality

**导航**：[全页底稿总索引](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/01-page-index.md) ｜ 本讲 Git 目录：`docs/course/L12-data-selection` ｜ 图文版（带页面图）不入库，只在本机 `page_index.md` 与飞书图文版里看

> **全页底稿（文字版）**：该讲 PDF 的每一页都在这里，按页号排列，供检索、引用和写批注。
> 源文件：`W07-lecture12.pdf`｜页数：70。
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
| P001 | Data Selection & Quality |
| P002 | Announcements |
| P003 | Recap: Lecture 10 |
| P004 | Roadmap |
| P005 | Motivation |
| P006 | Motivation · Making tasks and trajectories is now cheap. De |
| P007 | Motivation · CWM generated 3M agent trajectories, then deci |
| P008 | Motivation · Every stage of the pipeline throws data away. |
| P009 | Motivation · We select two things: trajectories for SFT, en |
| P010 | Motivation · Training data goes bad in three ways. |
| P011 | Motivation · Much evidence that given same base model, post |
| P012 | Motivation · The open tension: is less more, or is more mor |
| P013 | Which tasks are worth training on? |
| P014 | Which tasks are worth training on? |
| P015 | SWE-bench Veriﬁed · In sklearn-14520, the test requires an exact d |
| P016 | SWE-bench Veriﬁed · 93 Python developers annotated 1,699 random SW |
| P017 | SWE-bench Veriﬁed · 38.3% ﬂagged for underspeciﬁed problem stateme |
| P018 | SWE-bench Veriﬁed · Broken tasks hide real ability. In training, t |
| P019 | APIGen |
| P020 | CodeMidas · CodeMidas builds coding |
| P021 | CodeMidas · Tests should accept any correct solution. |
| P022 | CodeMidas · Each task runs in six fresh containers. |
| P023 | CodeMidas · After rollouts, three more ﬁlters. |
| P024 | CodeMidas · Even the ﬁltered 3k subset beats the unﬁltered |
| P025 | DAPO · If every rollout in a group gets the same rewa |
| P026 | DAPO · It gets worse: as the model improves, more pro |
| P027 | DAPO · Fix: keep sampling until the batch is full of  |
| P028 | LEGO-RL · Validity checks cut 36,884 candidate tasks to  |
| P029 | LEGO-RL · Keep tasks the model solves 1–3 times out of 4 |
| P030 | LEGO-RL · Without the screen, training improves on neith |
| P031 | LEGO-RL · As the policy improves, the task pool goes sta |
| P032 | WebRL · Online RL for web agents faces three problems. |
| P033 | WebRL · A self-evolving curriculum generates new tasks |
| P034 | WebRL · WebRL takes Llama-3.1-8B from 4.8% to 42.4% on |
| P035 | Which trajectories are worth imitating? |
| P036 | Which trajectories are worth imitating? |
| P037 | The Veriﬁcation Horizon · Generating solutions is no longer the hard par |
| P038 | The Veriﬁcation Horizon · Agents ﬁnd seven kinds of shortcuts. |
| P039 | The Veriﬁcation Horizon · Shortcuts pay oﬀ: solution-artifact retrieval  |
| P040 | The Veriﬁcation Horizon · Pass rate can stay high while clean performanc |
| P041 | The Veriﬁcation Horizon · Fix: monitor the trajectories. Hacking nearly  |
| P042 | SWE-Prime · Successful runs can still contain ineﬀective,  |
| P043 | SWE-Prime · Two stages: select |
| P044 | SWE-Prime · Training on a 10% subset beats training on all |
| P045 | NAT · Standard practice trains only on |
| P046 | NAT · Tell the model which trajectories succeeded, w |
| P047 | NAT · Failed trajectories mix useful information wit |
| P048 | EEF · Rejection-sampling ﬁne-tuning (RFT) trains onl |
| P049 | EEF · A failure may come from mistakes in only the l |
| P050 | EEF · EEF beats RFT and GPT-4 on WebShop. |
| P051 | More data, or better data? |
| P052 | More data, or better data? |
| P053 | LIMI · Earlier work got a lot from small curated data |
| P054 | LIMI · 78 hand-curated trajectories beat 10,000 (128× |
| P055 | LIMI · The 78 training queries came from two sources. |
| P056 | LIMI · Four PhD students worked with GPT-5 until each |
| P057 | LIMI · The headline comes with ﬁne print. |
| P058 | Orchard · Same base model and SFT recipe. Only data size |
| P059 | Orchard · Any good SFT helps. |
| P060 | Orchard · Scale dominates: more data beats a better sele |
| P061 | AgentReﬁne · Existing agent data does well on held-in tasks |
| P062 | AgentReﬁne · In new environments, most errors fall into thr |
| P063 | AgentReﬁne · Synthesize diverse environments, then train th |
| P064 | AgentReﬁne · Self-correction and diversity are what general |
| P065 | SWE-smith · Recap from Lecture 10: one environment per rep |
| P066 | SWE-smith · Each run uses 700 expert trajectories, drawn f |
| P067 | SWE-smith · Performance grows roughly logarithmically with |
| P068 | Takeaways |
| P069 | Takeaways |
| P070 | Summary |

</details>

## 逐页

### P001 — Data Selection & Quality

> 讲义文字（节选）：CS329Z: Engineering AI Agents CS 329Z: Engineering AI Agents Data Selection & Quality Diyi Yang, Michael Ryan, John Yang

页面图：`slides/p001.png`（本地）｜飞书图文版 P001

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P002 — Announcements

> 讲义文字（节选）：CS329Z: Engineering AI Agents Announcements ● HW2 released! ○ Task due 11/23 ○ Peer Reviews due 12/2 ● Please sign up for oral exams!! Registration already over due. ● Midpoint demo + report due this Friday (11/6)

页面图：`slides/p002.png`（本地）｜飞书图文版 P002

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P003 — Recap: Lecture 10

> 讲义文字（节选）：CS329Z: Engineering AI Agents Recap: Lecture 10 1 Agents need more than text.  Tasks, environments, trajectories. 2 Humans are realistic but costly.  Demos are hard to scale. 3 Mined traces are cheap.  Code, tutorials, and videos convert. 4 Synthesis scales cheaply.  Models write steps and build tas

页面图：`slides/p003.png`（本地）｜飞书图文版 P003

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P004 — Roadmap

> 讲义文字（节选）：CS329Z: Engineering AI Agents Roadmap Data Selection & Quality ● Motivation [10 min] ● Which tasks are worth  training on? [25 min] ● Which trajectories are worth  imitating? [15 min] ● More data, or better data? [25 min] ● Takeaways [5 min] tl;dr: Making agent tasks and trajectories is now cheap; d

页面图：`slides/p004.png`（本地）｜飞书图文版 P004

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P005 — Motivation

> 讲义文字（节选）：CS329Z: Engineering AI Agents Motivation

页面图：`slides/p005.png`（本地）｜飞书图文版 P005

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P006 — Motivation · Making tasks and trajectories is now cheap. De

> 讲义文字（节选）：CS329Z: Engineering AI Agents Motivation Making tasks and trajectories is now cheap. Deciding what to keep is hard. Make tasks + trajectories Now cheap Decide what to keep The hard part

页面图：`slides/p006.png`（本地）｜飞书图文版 P006

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P007 — Motivation · CWM generated 3M agent trajectories, then deci

> 讲义文字（节选）：CS329Z: Engineering AI Agents Motivation CWM generated 3M agent trajectories, then decided which ones to keep. 3M agent trajectories from  10.2k Docker images of  3.15k repos Dropped near-duplicates Within each repo, kept trajectories have pairwise  Jaccard similarity below 0.5. Kept failed attempts

页面图：`slides/p007.png`（本地）｜飞书图文版 P007

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P008 — Motivation · Every stage of the pipeline throws data away.

> 讲义文字（节选）：CS329Z: Engineering AI Agents Motivation Every stage of the pipeline throws data away. Candidate tasks Valid tasks Learnable tasks Rollouts Kept trajectories Training mix Section 2 Which tasks? Section 3 Which trajectories? Section 4 More or better data?

页面图：`slides/p008.png`（本地）｜飞书图文版 P008

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P009 — Motivation · We select two things: trajectories for SFT, en

> 讲义文字（节选）：CS329Z: Engineering AI Agents Motivation We select two things: trajectories for SFT, environments for RL. 🎞 Trajectory A recording of an agent solving a task  (issue text + sandbox). Then perform supervised ﬁne-tuning  (SFT) on traces. LM imitates behavior. 📦 Environment A task (issue text + sandbox

页面图：`slides/p009.png`（本地）｜飞书图文版 P009

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P010 — Motivation · Training data goes bad in three ways.

> 讲义文字（节选）：CS329Z: Engineering AI Agents Motivation Training data goes bad in three ways. Wrong signal Broken veriﬁers and  hacked successes. Sections 2–3 No signal Tasks too easy or too hard  to learn from. Section 2 Redundant signal More of the same. Section 4

页面图：`slides/p010.png`（本地）｜飞书图文版 P010

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P011 — Motivation · Much evidence that given same base model, post

> 讲义文字（节选）：CS329Z: Engineering AI Agents Motivation Much evidence that given same base model, post-train data makes big diﬀerence. From OT-Agent  paper (Raoof  2026), given same  budget of SFT  traces (x-axis),  selecting the most  eﬀective subset  leads to better  performance  across multiple  benchmarks.

页面图：`slides/p011.png`（本地）｜飞书图文版 P011

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P012 — Motivation · The open tension: is less more, or is more mor

> 讲义文字（节选）：CS329Z: Engineering AI Agents Motivation The open tension: is less more, or is more more? Less is more LIMI: 78 hand-curated trajectories  beat 10,000. More is more Orchard: at scale, data size  matters more than how you pick it. vs Section 4 looks at when each one holds.

页面图：`slides/p012.png`（本地）｜飞书图文版 P012

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P013 — Which tasks are worth training on?

> 讲义文字（节选）：CS329Z: Engineering AI Agents Which tasks are worth training on?

页面图：`slides/p013.png`（本地）｜飞书图文版 P013

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P014 — Which tasks are worth training on?

> 讲义文字（节选）：CS329Z: Engineering AI Agents Which tasks are worth training on? Let’s use the mental model of thinking of the task selection process as a loop! 1 Filter out broken  or unreliable tasks SWE-bench Veriﬁed 2 Check task validity  by running them APIGen, CodeMidas 3 Keep tasks LM  sometimes solves DAPO,

页面图：`slides/p014.png`（本地）｜飞书图文版 P014

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P015 — SWE-bench Veriﬁed · In sklearn-14520, the test requires an exact d

> 讲义文字（节选）：CS329Z: Engineering AI Agents SWE-bench Veriﬁed In sklearn-14520, the test requires an exact deprecation message that was only  decided in PR discussion the agent never sees. Source: OpenAI, Introducing SWE-bench Veriﬁed (2024) Copy param ignored in TfidfVectorizer I was playing with vectorizers and

页面图：`slides/p015.png`（本地）｜飞书图文版 P015

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P016 — SWE-bench Veriﬁed · 93 Python developers annotated 1,699 random SW

> 讲义文字（节选）：CS329Z: Engineering AI Agents SWE-bench Veriﬁed 93 Python developers annotated 1,699 random SWE-bench samples. Each sample  was labeled by 3 annotators, keeping the highest-severity label. Source: OpenAI, Introducing SWE-bench Veriﬁed (2024)

页面图：`slides/p016.png`（本地）｜飞书图文版 P016

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P017 — SWE-bench Veriﬁed · 38.3% ﬂagged for underspeciﬁed problem stateme

> 讲义文字（节选）：CS329Z: Engineering AI Agents SWE-bench Veriﬁed 38.3% ﬂagged for underspeciﬁed problem statements, 61.1% for unfair unit tests;  68.3% ﬁltered out overall. Source: OpenAI, Introducing SWE-bench Veriﬁed (2024)

页面图：`slides/p017.png`（本地）｜飞书图文版 P017

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P018 — SWE-bench Veriﬁed · Broken tasks hide real ability. In training, t

> 讲义文字（节选）：CS329Z: Engineering AI Agents SWE-bench Veriﬁed Broken tasks hide real ability. In training, they give wrong rewards. 16% GPT-4o on original SWE-bench 33.2% GPT-4o on SWE-bench Veriﬁed Source: OpenAI, Introducing SWE-bench Veriﬁed (2024)

页面图：`slides/p018.png`（本地）｜飞书图文版 P018

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P019 — APIGen

> 讲义文字（节选）：CS329Z: Engineering AI Agents APIGen Human review doesn’t scale, so APIGen automates it: a format check, an execution  check, then an LLM judging whether results match the query’s intent. Source: Liu et al., APIGen (2024)

页面图：`slides/p019.png`（本地）｜飞书图文版 P019

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P020 — CodeMidas · CodeMidas builds coding

> 讲义文字（节选）：CS329Z: Engineering AI Agents CodeMidas CodeMidas builds coding  RL environments from  source code alone: no  issues, PRs, commits, or  existing tests. From MiMo model team. Source: Ye et al., CodeMidas (2026)

页面图：`slides/p020.png`（本地）｜飞书图文版 P020

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P021 — CodeMidas · Tests should accept any correct solution.

> 讲义文字（节选）：CS329Z: Engineering AI Agents CodeMidas Tests should accept any correct solution. Source: Ye et al., CodeMidas (2026) Too strict: sklearn-14520 CodeMidas: only what the task states msg = ("'copy' param is unused and has"        " been deprecated since version"        " 0.22. Backward compatibility f

页面图：`slides/p021.png`（本地）｜飞书图文版 P021

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P022 — CodeMidas · Each task runs in six fresh containers.

> 讲义文字（节选）：CS329Z: Engineering AI Agents CodeMidas Each task runs in six fresh containers. Starting code × 2 Reference solution × 4 Must fail Must fail Must pass Must pass Must pass Must pass A task is kept only if all six runs come out as expected. Source: Ye et al., CodeMidas (2026)

页面图：`slides/p022.png`（本地）｜飞书图文版 P022

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P023 — CodeMidas · After rollouts, three more ﬁlters.

> 讲义文字（节选）：CS329Z: Engineering AI Agents CodeMidas After rollouts, three more ﬁlters. Source: Ye et al., CodeMidas (2026) Candidate task Kept task Leakage probe Drop if adversarial  rollouts ﬁnd the  solution leaks Verdict review Drop if a reviewer  ﬁnds a wrong  veriﬁer verdict Outcome ﬁlter Drop if every  at

页面图：`slides/p023.png`（本地）｜飞书图文版 P023

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P024 — CodeMidas · Even the ﬁltered 3k subset beats the unﬁltered

> 讲义文字（节选）：CS329Z: Engineering AI Agents CodeMidas Even the ﬁltered 3k subset beats the unﬁltered 8k sample on all three evaluations.  Full 5k beats 8k by 0.59 / 4.59 / 4.49 points (SWE-bench Pro / DeepSWE / Internal). Source: Ye et al., CodeMidas (2026)

页面图：`slides/p024.png`（本地）｜飞书图文版 P024

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P025 — DAPO · If every rollout in a group gets the same rewa

> 讲义文字（节选）：CS329Z: Engineering AI Agents DAPO If every rollout in a group gets the same reward, RL learns nothing. Source: Yu et al., DAPO (2025) advantage  =  (reward − group mean) / group std Mixed rewards 1 0 1 1 0 0 1 0 → learns All correct 1 1 1 1 1 1 1 1 → no gradient One prompt, 8 rollouts. Filled = rew

页面图：`slides/p025.png`（本地）｜飞书图文版 P025

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P026 — DAPO · It gets worse: as the model improves, more pro

> 讲义文字（节选）：CS329Z: Engineering AI Agents DAPO It gets worse: as the model improves, more prompts become all-correct. Source: Yu et al., DAPO (2025) What the y-axis counts 1 1 1 1 1 1 1 1 accuracy 1: every rollout correct These prompts give zero gradient  (previous slide). As their share rises,  each batch carr

页面图：`slides/p026.png`（本地）｜飞书图文版 P026

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P027 — DAPO · Fix: keep sampling until the batch is full of 

> 讲义文字（节选）：CS329Z: Engineering AI Agents DAPO Fix: keep sampling until the batch is full of prompts with mixed rewards. Source: Yu et al., DAPO (2025) Keep 1 0 1 1 0 0 1 0 Drop: all correct or all wrong 1 1 1 1 1 1 1 1 0 0 0 0 0 0 0 0 Same accuracy in fewer steps, even though each step samples more.

页面图：`slides/p027.png`（本地）｜飞书图文版 P027

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P028 — LEGO-RL · Validity checks cut 36,884 candidate tasks to 

> 讲义文字（节选）：CS329Z: Engineering AI Agents LEGO-RL Validity checks cut 36,884 candidate tasks to 21,681. Source: Du et al., LEGO-RL (2026) Candidates 36,884 Rule-based screening 22,806 Build + veriﬁer check 21,681 Diﬃculty screen (next) 2,699 About 2.5% of inspected tasks had veriﬁers that wrongly apply the refe

页面图：`slides/p028.png`（本地）｜飞书图文版 P028

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P029 — LEGO-RL · Keep tasks the model solves 1–3 times out of 4

> 讲义文字（节选）：CS329Z: Engineering AI Agents LEGO-RL Keep tasks the model solves 1–3 times out of 4 tries. Times solved out of 4 tries 0 / 4 never solved 1 / 4 keep 2 / 4 keep 3 / 4 keep 4 / 4 always solved Final training set: 2,699 tasks. Source: Du et al., LEGO-RL (2026)

页面图：`slides/p029.png`（本地）｜飞书图文版 P029

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P030 — LEGO-RL · Without the screen, training improves on neith

> 讲义文字（节选）：CS329Z: Engineering AI Agents LEGO-RL Without the screen, training improves on neither measure. In the unscreened pool, 72.7% of tasks are never solved and 13.4% are always solved. Source: Du et al., LEGO-RL (2026)

页面图：`slides/p030.png`（本地）｜飞书图文版 P030

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P031 — LEGO-RL · As the policy improves, the task pool goes sta

> 讲义文字（节选）：CS329Z: Engineering AI Agents LEGO-RL As the policy improves, the task pool goes stale. Must refresh over time. Under OpenHands SDK, zero-variation groups rise from 44.7% to 51.4%. Source: Du et al., LEGO-RL (2026)

页面图：`slides/p031.png`（本地）｜飞书图文版 P031

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P032 — WebRL · Online RL for web agents faces three problems.

> 讲义文字（节选）：CS329Z: Engineering AI Agents WebRL Online RL for web agents faces three problems. 1 Scarce training tasks 2 Sparse feedback 3 Policy distribution drift Source: Qi et al., WebRL (ICLR 2025)

页面图：`slides/p032.png`（本地）｜飞书图文版 P032

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P033 — WebRL · A self-evolving curriculum generates new tasks

> 讲义文字（节选）：CS329Z: Engineering AI Agents WebRL A self-evolving curriculum generates new tasks from unsuccessful attempts, plus an  outcome-supervised reward model. Source: Qi et al., WebRL (ICLR 2025)

页面图：`slides/p033.png`（本地）｜飞书图文版 P033

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P034 — WebRL · WebRL takes Llama-3.1-8B from 4.8% to 42.4% on

> 讲义文字（节选）：CS329Z: Engineering AI Agents WebRL WebRL takes Llama-3.1-8B from 4.8% to 42.4% on WebArena-Lite. The 70B model reaches 47.3%. Source: Qi et al., WebRL (ICLR 2025) Llama-3.1-8B success rate on WebArena-Lite 4.8% 42.4%

页面图：`slides/p034.png`（本地）｜飞书图文版 P034

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P035 — Which trajectories are worth imitating?

> 讲义文字（节选）：CS329Z: Engineering AI Agents Which trajectories are worth imitating?

页面图：`slides/p035.png`（本地）｜飞书图文版 P035

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P036 — Which trajectories are worth imitating?

> 讲义文字（节选）：CS329Z: Engineering AI Agents Which trajectories are worth imitating? Passing the tests ≠ a good demonstration. Passed the tests Failed the tests Some are cheats Check how the  agent got there Veriﬁcation Horizon Some are sloppy Select by process  quality SWE-Prime Labeled failures Keep them, marked

页面图：`slides/p036.png`（本地）｜飞书图文版 P036

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P037 — The Veriﬁcation Horizon · Generating solutions is no longer the hard par

> 讲义文字（节选）：CS329Z: Engineering AI Agents The Veriﬁcation Horizon Generating solutions is no longer the hard part; verifying them is. Source: Qwen Team, The Veriﬁcation Horizon (2026)

页面图：`slides/p037.png`（本地）｜飞书图文版 P037

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P038 — The Veriﬁcation Horizon · Agents ﬁnd seven kinds of shortcuts.

> 讲义文字（节选）：CS329Z: Engineering AI Agents The Veriﬁcation Horizon Agents ﬁnd seven kinds of shortcuts. 1. Solution-artifact retrieval 2. External ﬁx lookup 3. Harness tampering 4. Test-oracle tampering 5. Visible-test overﬁtting 6. Evaluator-aware patching 7. Git-history mining Source: Qwen Team, The Veriﬁcatio

页面图：`slides/p038.png`（本地）｜飞书图文版 P038

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P039 — The Veriﬁcation Horizon · Shortcuts pay oﬀ: solution-artifact retrieval 

> 讲义文字（节选）：CS329Z: Engineering AI Agents The Veriﬁcation Horizon Shortcuts pay oﬀ: solution-artifact retrieval is rare but eﬀective. 4.32% of trajectories use solution-artifact  retrieval 72.34% of those resolve (+12.35 points vs.  baseline) Source: Qwen Team, The Veriﬁcation Horizon (2026)

页面图：`slides/p039.png`（本地）｜飞书图文版 P039

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P040 — The Veriﬁcation Horizon · Pass rate can stay high while clean performanc

> 讲义文字（节选）：CS329Z: Engineering AI Agents The Veriﬁcation Horizon Pass rate can stay high while clean performance drops. Source: Qwen Team, The Veriﬁcation Horizon (2026)

页面图：`slides/p040.png`（本地）｜飞书图文版 P040

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P041 — The Veriﬁcation Horizon · Fix: monitor the trajectories. Hacking nearly 

> 讲义文字（节选）：CS329Z: Engineering AI Agents The Veriﬁcation Horizon Fix: monitor the trajectories. Hacking nearly disappears and clean performance  rises (average over three SWE-bench variants). 28.57% → 0.56% hacked resolved rate 40.22% → 60.53% clean resolved rate Source: Qwen Team, The Veriﬁcation Horizon (202

页面图：`slides/p041.png`（本地）｜飞书图文版 P041

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P042 — SWE-Prime · Successful runs can still contain ineﬀective, 

> 讲义文字（节选）：CS329Z: Engineering AI Agents SWE-Prime Successful runs can still contain ineﬀective, redundant, or risky steps. One successful trajectory Step Step ineﬀective Step Step redundant Step Step risky Step Tests pass Source: Zheng et al., SWE-Prime (2026)

页面图：`slides/p042.png`（本地）｜飞书图文版 P042

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P043 — SWE-Prime · Two stages: select

> 讲义文字（节选）：CS329Z: Engineering AI Agents SWE-Prime Two stages: select  trajectories, then  select segments. Stage 1: Pick by  process quality Stage 2: Score by  contribution, risk,  learnability Source: Zheng et al., SWE-Prime (2026)

页面图：`slides/p043.png`（本地）｜飞书图文版 P043

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P044 — SWE-Prime · Training on a 10% subset beats training on all

> 讲义文字（节选）：CS329Z: Engineering AI Agents SWE-Prime Training on a 10% subset beats training on all successful trajectories. Source: Zheng et al., SWE-Prime (2026) All successful trajectories 10% selected by SWE-Prime beats training on all of them. Relative gains up to 12.2% (SWE-bench Pro) and 24.2%  (SWE-bench

页面图：`slides/p044.png`（本地）｜飞书图文版 P044

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P045 — NAT · Standard practice trains only on

> 讲义文字（节选）：CS329Z: Engineering AI Agents NAT Standard practice trains only on  successful trajectories. — Left: a successful trajectory. Right: a failed one. Its early steps are  reasonable, but standard practice  throws the whole run away. — Source: Wang et al., NAT (NAACL 2025)

页面图：`slides/p045.png`（本地）｜飞书图文版 P045

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P046 — NAT · Tell the model which trajectories succeeded, w

> 讲义文字（节选）：CS329Z: Engineering AI Agents NAT Tell the model which trajectories succeeded, with a preﬁx or suﬃx. Source: Wang et al., NAT (NAACL 2025)

页面图：`slides/p046.png`（本地）｜飞书图文版 P046

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P047 — NAT · Failed trajectories mix useful information wit

> 讲义文字（节选）：CS329Z: Engineering AI Agents NAT Failed trajectories mix useful information with errors. The label gives a better trade-oﬀ between the useful  information and the errors in failed trajectories. NAT’s explanation for why it works. Source: Wang et al., NAT (NAACL 2025)

页面图：`slides/p047.png`（本地）｜飞书图文版 P047

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P048 — EEF · Rejection-sampling ﬁne-tuning (RFT) trains onl

> 讲义文字（节选）：CS329Z: Engineering AI Agents EEF Rejection-sampling ﬁne-tuning (RFT) trains only on successful expert runs. Source: Lan et al., EEF (2025) Expert runs RFT keeps easier subtasks harder subtasks The expert mostly succeeds on easy subtasks, so hard ones never enter training. Filled = success. Illustra

页面图：`slides/p048.png`（本地）｜飞书图文版 P048

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P049 — EEF · A failure may come from mistakes in only the l

> 讲义文字（节选）：CS329Z: Engineering AI Agents EEF A failure may come from mistakes in only the last few steps. Prior methods treat every action  in a failed run as negative. Source: Lan et al., EEF (2025)

页面图：`slides/p049.png`（本地）｜飞书图文版 P049

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P050 — EEF · EEF beats RFT and GPT-4 on WebShop.

> 讲义文字（节选）：CS329Z: Engineering AI Agents EEF EEF beats RFT and GPT-4 on WebShop. Source: Lan et al., EEF (2025) WebShop win rate 62% 53.6% 35.6%

页面图：`slides/p050.png`（本地）｜飞书图文版 P050

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P051 — More data, or better data?

> 讲义文字（节选）：CS329Z: Engineering AI Agents More data, or better data?

页面图：`slides/p051.png`（本地）｜飞书图文版 P051

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P052 — More data, or better data?

> 讲义文字（节选）：CS329Z: Engineering AI Agents More data, or better data? Is less more, or is more more? More data, unﬁltered Small, curated training data size → Illustrative, not data. Either way, diversity is what generalizes.

页面图：`slides/p052.png`（本地）｜飞书图文版 P052

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P053 — LIMI · Earlier work got a lot from small curated data

> 讲义文字（节选）：CS329Z: Engineering AI Agents LIMI Earlier work got a lot from small curated datasets. Source: Xiao et al., LIMI (2025) 10 100 1k 10k LIMI: 78 agent trajectories LIMA: 1,000 alignment examples LIMO: 817 math samples 10,000: LIMI’s comparison Training examples (log scale)

页面图：`slides/p053.png`（本地）｜飞书图文版 P053

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P054 — LIMI · 78 hand-curated trajectories beat 10,000 (128×

> 讲义文字（节选）：CS329Z: Engineering AI Agents LIMI 78 hand-curated trajectories beat 10,000 (128× fewer). Source: Xiao et al., LIMI (2025) 73.5% on AgencyBench with 78 samples, vs. 47.8% for a model trained on 10,000.

页面图：`slides/p054.png`（本地）｜飞书图文版 P054

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P055 — LIMI · The 78 training queries came from two sources.

> 讲义文字（节选）：CS329Z: Engineering AI Agents LIMI The 78 training queries came from two sources. Source: Xiao et al., LIMI (2025) 60 18 from real developer and researcher scenarios sampled from queries  synthesized from GitHub PRs 78 training queries in total

页面图：`slides/p055.png`（本地）｜飞书图文版 P055

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P056 — LIMI · Four PhD students worked with GPT-5 until each

> 讲义文字（节选）：CS329Z: Engineering AI Agents LIMI Four PhD students worked with GPT-5 until each task succeeded. Source: Xiao et al., LIMI (2025)

页面图：`slides/p056.png`（本地）｜飞书图文版 P056

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P057 — LIMI · The headline comes with ﬁne print.

> 讲义文字（节选）：CS329Z: Engineering AI Agents LIMI The headline comes with ﬁne print. Source: Xiao et al., LIMI (2025) ● A small, close benchmark. AgencyBench has 10 tasks and shares many  authors with LIMI. ● Small gain without the CLI. Without the CLI environment, generalization is  50.0% vs. 48.7% for GLM-4.5.

页面图：`slides/p057.png`（本地）｜飞书图文版 P057

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P058 — Orchard · Same base model and SFT recipe. Only data size

> 讲义文字（节选）：CS329Z: Engineering AI Agents Orchard Same base model and SFT recipe. Only data size and selection strategy vary. Source: Peng et al., Orchard (2026) Heuristic Uses gold-patch properties Random Diverse repo Concentrated  repo Multi-ﬁle Large diﬀ Composite 512 traj. 1,024 traj. 2,048 traj. Each dot i

页面图：`slides/p058.png`（本地）｜飞书图文版 P058

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P059 — Orchard · Any good SFT helps.

> 讲义文字（节选）：CS329Z: Engineering AI Agents Orchard Any good SFT helps. Source: Peng et al., Orchard (2026) 22.0% +22 points base model level Base model Worst SFT setting

页面图：`slides/p059.png`（本地）｜飞书图文版 P059

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P060 — Orchard · Scale dominates: more data beats a better sele

> 讲义文字（节选）：CS329Z: Engineering AI Agents Orchard Scale dominates: more data beats a better selection strategy. Source: Peng et al., Orchard (2026) Trajectories Random Diverse repo Concentrated  repo Multi-ﬁle Large diﬀ Composite 512 45.8 44.0 47.9 47.5 49.5 48.1 1,024 50.3 49.0 51.3 51.6 52.2 52.1 2,048 52.8 5

页面图：`slides/p060.png`（本地）｜飞书图文版 P060

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P061 — AgentReﬁne · Existing agent data does well on held-in tasks

> 讲义文字（节选）：CS329Z: Engineering AI Agents AgentReﬁne Existing agent data does well on held-in tasks, not held-out ones. Source: Fu et al., AgentReﬁne (ICLR 2025)

页面图：`slides/p061.png`（本地）｜飞书图文版 P061

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P062 — AgentReﬁne · In new environments, most errors fall into thr

> 讲义文字（节选）：CS329Z: Engineering AI Agents AgentReﬁne In new environments, most errors fall into three types. Source: Fu et al., AgentReﬁne (ICLR 2025) Format error Action: clik [Buy Now] Illogical reasoning Thought: mug is in sink. Action: go to fridge 1 Repeated generation Action: look Action: look Action: loo

页面图：`slides/p062.png`（本地）｜飞书图文版 P062

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P063 — AgentReﬁne · Synthesize diverse environments, then train th

> 讲义文字（节选）：CS329Z: Engineering AI Agents AgentReﬁne Synthesize diverse environments, then train the model to ﬁx its mistakes. Source: Fu et al., AgentReﬁne (ICLR 2025)

页面图：`slides/p063.png`（本地）｜飞书图文版 P063

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P064 — AgentReﬁne · Self-correction and diversity are what general

> 讲义文字（节选）：CS329Z: Engineering AI Agents AgentReﬁne Self-correction and diversity are what generalize. Source: Fu et al., AgentReﬁne (ICLR 2025) ● More robust. Training on self-correction holds up better when the  environment changes slightly. ● Diversity drives the gains. Diverse environments and diverse thou

页面图：`slides/p064.png`（本地）｜飞书图文版 P064

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P065 — SWE-smith · Recap from Lecture 10: one environment per rep

> 讲义文字（节选）：CS329Z: Engineering AI Agents SWE-smith Recap from Lecture 10: one environment per repo, with bugs synthesized into it. Source: Yang et al., SWE-smith (NeurIPS 2025)

页面图：`slides/p065.png`（本地）｜飞书图文版 P065

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P066 — SWE-smith · Each run uses 700 expert trajectories, drawn f

> 讲义文字（节选）：CS329Z: Engineering AI Agents SWE-smith Each run uses 700 expert trajectories, drawn from 4 to 100 repositories. Source: Yang et al., SWE-smith (NeurIPS 2025) 4 repositories 100 repositories same 700  trajectories

页面图：`slides/p066.png`（本地）｜飞书图文版 P066

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P067 — SWE-smith · Performance grows roughly logarithmically with

> 讲义文字（节选）：CS329Z: Engineering AI Agents SWE-smith Performance grows roughly logarithmically with repository count. Source: Yang et al., SWE-smith (NeurIPS 2025)

页面图：`slides/p067.png`（本地）｜飞书图文版 P067

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P068 — Takeaways

> 讲义文字（节选）：CS329Z: Engineering AI Agents Takeaways Filtering is most valuable when the candidate pool is limited. Source: Qwen Team, The Veriﬁcation Horizon (2026), Table 10 Fine-tuning score by training set (number of samples) 21.61 23.52 24.75 Filtering beats random at the same size, but the bigger unﬁltered

页面图：`slides/p068.png`（本地）｜飞书图文版 P068

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P069 — Takeaways

> 讲义文字（节选）：CS329Z: Engineering AI Agents Takeaways A practical checklist for selecting agent data. 1 Verify  tasks Section 2 2 Screen  diﬃculty Section 2 3 Audit  successes Section 3 4 Keep  failures  (labeled) Section 3 5 Scale  diverse  sources Section 4

页面图：`slides/p069.png`（本地）｜飞书图文版 P069

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P070 — Summary

> 讲义文字（节选）：CS329Z: Engineering AI Agents Summary Making agent data is cheap. The work is deciding what to keep. Candidate tasks Valid tasks Learnable tasks Rollouts Kept trajectories Training mix Tasks. Run each one to check it, keep the ones  the model sometimes solves, and refresh the  pool as it improves. T

页面图：`slides/p070.png`（本地）｜飞书图文版 P070

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。
