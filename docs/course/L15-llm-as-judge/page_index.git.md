# L15 LLM-as-Judge 与评测基础设施

> 课程：《Agent 工程进阶——Stanford CS329Z 中文改编》｜L15 · 全页底稿 · 页级索引
> LLM-as-Judge & Evaluation Infrastructure

**导航**：[全页底稿总索引](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/01-page-index.md) ｜ 本讲 Git 目录：`docs/course/L15-llm-as-judge` ｜ 图文版（带页面图）不入库，只在本机 `page_index.md` 与飞书图文版里看

> **全页底稿（文字版）**：该讲 PDF 的每一页都在这里，按页号排列，供检索、引用和写批注。
> 源文件：`W08-lecture15.pdf`｜页数：88。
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
| P001 | LLM-as-Judge & Evaluation Infrastructure |
| P002 | Roadmap |
| P003 | Motivation |
| P004 | Motivation · Recall from last lecture, the 3 components of  |
| P005 | Motivation · Recall from last lecture, the 3 components of  |
| P006 | Motivation · What diﬀerent kinds of veriﬁcation techniques  |
| P007 | Motivation · But many agent tasks don’t have deterministic, |
| P008 | Motivation · A miscalibrated grader may also artiﬁcially de |
| P009 | Motivation · Agents are non-deterministic. Across multiple  |
| P010 | Motivation · Let’s say you run a task 5 times, and get: ❌ ✅ |
| P011 | Motivation · Each section of today’s lecture addresses seve |
| P012 | Grader Types |
| P013 | Grader Types |
| P014 | Code Based Graders · Deterministic checks encoded as runnable scrip |
| P015 | Code Based Graders · Diﬀerent tasks’ unit tests check diﬀerent comp |
| P016 | Code Based Graders · But code-oriented grading is not perfect! They |
| P017 | Human Graders · People judge the work directly, can be eﬀectiv |
| P018 | Human Graders · Diﬀerent evaluations, depending on their topic |
| P019 | Human Graders · Human voting is a gold standard (high ﬁdelity  |
| P020 | LM-as-a-Judge Graders · Use an LM as a stand in for a human grader! Pr |
| P021 | LM-as-a-Judge Graders · Benchmarks diﬀer in how much judgment they ask |
| P022 | LM-as-a-Judge Graders · Scales like code, judges like human, but inher |
| P023 | Summary |
| P024 | LM-as-a-Judge |
| P025 | LM-as-a-Judge |
| P026 | [Phase 1] NLP Metrics |
| P027 | G-Eval · Motivation: Can an LLM evaluate open-ended tex |
| P028 | G-Eval · Method: Give GPT-4 the criteria (e.g., “cohere |
| P029 | G-Eval · Findings: 0.514 Spearman with humans on summar |
| P030 | GPTScore · Motivation: Can a generative LM score any aspe |
| P031 | GPTScore · Method: Prompt LM with instruction describing  |
| P032 | GPTScore · Findings: Tested 19 LMs (80M–175B) on 4 tasks, |
| P033 | Can LLMs Replace Human Evaluation? · Motivation: Human evaluation is hard to reprod |
| P034 | Can LLMs Replace Human Evaluation? · Method: Give LLMs the identical instructions,  |
| P035 | Can LLMs Replace Human Evaluation? · Findings: LLMs rank texts the way experts do,  |
| P036 | [Phase 2] Human Preferences |
| P037 | [Phase 2] Human Preferences · Phase 1 asked whether LMs can replace text met |
| P038 | A Brief Primer |
| P039 | Learning to summarize from human feedback · Motivation: ROUGE and reference summaries are  |
| P040 | Learning to summarize from human feedback · Method: Collect |
| P041 | Learning to summarize from human feedback · Findings: Summaries beat human references + la |
| P042 | InstructGPT · Motivation: Generalizes the “Learning to Summa |
| P043 | InstructGPT · Method: The 3 steps |
| P044 | InstructGPT · Findings: Labelers preferred outputs from the  |
| P045 | MT-Bench + Chatbot Arena · Motivation: Can an LM stand in for human prefe |
| P046 | MT-Bench + Chatbot Arena · Method: |
| P047 | MT-Bench + Chatbot Arena · Findings: GPT-4 agrees with humans over 80% of |
| P048 | MT-Bench + Chatbot Arena · Findings: GPT-4 agrees with humans over 80% of |
| P049 | Prometheus · Motivation: Can you train an OSS model to judg |
| P050 | Prometheus · Method: Fine-tune Llama-2-Chat-13B on the Feed |
| P051 | Prometheus · Findings: 0.897 Pearson with humans on |
| P052 | Brieﬂy, what do rubrics look like? [Pointwise vs. Pairwise] |
| P053 | [Phase 2] Human Preferences · Can an LM judge which output people would pref |
| P054 | [Phase 3] Human Actions |
| P055 | [Phase 3] Human Actions · Phase 2 is very single-turn / dialogue centric |
| P056 | WebVoyager · Motivation: Live websites don’t have an answer |
| P057 | WebVoyager · Method: Save screenshots of agent's navigation |
| P058 | WebVoyager · Findings: WebVoyager reaches 59.1% success on  |
| P059 | WebVoyager · Findings: The GPT-4V judge agrees with humans  |
| P060 | Autonomous Evaluation of Digital Agents · Motivation: Web and device agents only get gra |
| P061 | Autonomous Evaluation of Digital Agents · Method: Vision-language evaluators read the in |
| P062 | Autonomous Evaluation |
| P063 | Autonomous Evaluation of Digital Agents · Findings: 74.4 to 92.9% agreement with oracle  |
| P064 | Agent-as-a-Judge · Motivation: Agents produce workspaces, not jus |
| P065 | Agent-as-a-Judge · Method: DevAI: 55 AI-dev tasks with 365 hierar |
| P066 | Agent-as-a-Judge · Findings: ~90% agreement with human experts vs |
| P067 | [Phase 3] Human Actions · Phase 3: can an LM judge an agent’s actions an |
| P068 | [Phase 3] Human Actions · Phase 3: can an LM judge an agent’s actions an |
| P069 | Biases + Validating Judgment |
| P070 | Biases + Validating Judgment · LM judges may have arbitrary biases. Let’s tak |
| P071 | LLMs Are Not Fair Evaluators · Motivation: When a judge compares 2 answers, d |
| P072 | LLMs Are Not Fair Evaluators · Method: DevAI: 55 AI-dev tasks with 365 hierar |
| P073 | LLMs Are Not Fair Evaluators · Method: DevAI: 55 AI-dev tasks with 365 hierar |
| P074 | LLMs Are Not Fair Evaluators · Findings: ~90% agreement with human experts vs |
| P075 | Length-Controlled AlpacaEval · Motivation: LLM judges favor longer answers, a |
| P076 | Length-Controlled AlpacaEval · Method: Fit regression that predicts judge’s p |
| P077 | Length-Controlled AlpacaEval · Findings: Much harder to game with verbosity,  |
| P078 | Length-Controlled AlpacaEval · Findings: Much harder to game with verbosity,  |
| P079 | AutoMetrics · Motivation: Real user feedback is the gold sta |
| P080 | AutoMetrics · Method: Get candidates from 48 existing metric |
| P081 | AutoMetrics · Findings: +33.4% Kendall correlation with huma |
| P082 | Biases + Validating Judgment · LM judges may be biased by the order of answer |
| P083 | Handling Nondeterminism |
| P084 | Handling Nondeterminism |
| P085 | pass@k |
| P086 | pass^k |
| P087 | Why not just report the average? |
| P088 | Which one should you use? |

</details>

## 逐页

### P001 — LLM-as-Judge & Evaluation Infrastructure

> 讲义文字（节选）：CS329Z: Engineering AI Agents CS 329Z:Engineering AI Agents LLM-as-Judge & Evaluation Infrastructure Diyi Yang, Michael Ryan, John Yang

页面图：`slides/p001.png`（本地）｜飞书图文版 P001

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P002 — Roadmap

> 讲义文字（节选）：CS329Z: Engineering AI Agents Roadmap LLM-as-Judge & Evaluation Infrastructure tl;dr: Last lecture we discussed the high level concepts and best practices around  agent benchmarks. This lecture we’ll zoom in on the nitty gritty of veriﬁcation:  general approaches, their mechanics, and how to ensure 

页面图：`slides/p002.png`（本地）｜飞书图文版 P002

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P003 — Motivation

> 讲义文字（节选）：CS329Z: Engineering AI Agents Motivation

页面图：`slides/p003.png`（本地）｜飞书图文版 P003

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P004 — Motivation · Recall from last lecture, the 3 components of 

> 讲义文字（节选）：CS329Z: Engineering AI Agents Motivation Recall from last lecture, the 3 components of a benchmark’s task formulation

页面图：`slides/p004.png`（本地）｜飞书图文版 P004

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P005 — Motivation · Recall from last lecture, the 3 components of 

> 讲义文字（节选）：CS329Z: Engineering AI Agents Motivation Recall from last lecture, the 3 components of a benchmark’s task formulation

页面图：`slides/p005.png`（本地）｜飞书图文版 P005

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P006 — Motivation · What diﬀerent kinds of veriﬁcation techniques 

> 讲义文字（节选）：CS329Z: Engineering AI Agents Motivation What diﬀerent kinds of veriﬁcation techniques are there? One popular technique is  to encode expected behavior as deterministic checks in the form of unit tests. Find a Fact BrowseComp Fix a Bug SWE-bench Place an Order Tau-bench answer == gold pytest all pas

页面图：`slides/p006.png`（本地）｜飞书图文版 P006

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P007 — Motivation · But many agent tasks don’t have deterministic,

> 讲义文字（节选）：CS329Z: Engineering AI Agents Motivation But many agent tasks don’t have deterministic, singular solutions. Deterministic, Code Abstract, Judgment Find a Fact BrowseComp Fix a Bug SWE-bench Write a Paper Better Code  Readability Make a great  TV Show Unit tests might not cover… ● 2+ valid answers, b

页面图：`slides/p007.png`（本地）｜飞书图文版 P007

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P008 — Motivation · A miscalibrated grader may also artiﬁcially de

> 讲义文字（节选）：CS329Z: Engineering AI Agents Motivation A miscalibrated grader may also artiﬁcially deﬂate or inﬂate benchmark scores. True Positive False Negative: On τ²-bench,  Claude Opus 4.5 found a  better solution that grader did  not account for. [A\ Blog] False Positive: In SWE-bench,  some patches pass F2

页面图：`slides/p008.png`（本地）｜飞书图文版 P008

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P009 — Motivation · Agents are non-deterministic. Across multiple 

> 讲义文字（节选）：CS329Z: Engineering AI Agents Motivation Agents are non-deterministic. Across multiple attempts on the same task, some  attempts may fail while others will succeed, how do we account for this variance? Let’s say you run 5 rollouts / trials of an agent on a task, and get: ❌ ✅ ❌ ❌ ✅ How do you report 

页面图：`slides/p009.png`（本地）｜飞书图文版 P009

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P010 — Motivation · Let’s say you run a task 5 times, and get: ❌ ✅

> 讲义文字（节选）：CS329Z: Engineering AI Agents Motivation Let’s say you run a task 5 times, and get: ❌ ✅ ❌ ❌ ✅ How do you report this outcome? ● Average (40%): Communicates expected success rate per try. ⇒ Hides: So is each attempt a coin ﬂip? Or tasks are always all pass/fail? ● At least once (Yes): Says whether ag

页面图：`slides/p010.png`（本地）｜飞书图文版 P010

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P011 — Motivation · Each section of today’s lecture addresses seve

> 讲义文字（节选）：CS329Z: Engineering AI Agents Motivation Each section of today’s lecture addresses several key questions centered around  how to set up reliable, fair veriﬁers for a benchmark / task: ● Grader Types: What kinds of graders exist? When do I use each? ● LM-as-a-Judge: When would I need LM-as-a-judge? H

页面图：`slides/p011.png`（本地）｜飞书图文版 P011

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P012 — Grader Types

> 讲义文字（节选）：CS329Z: Engineering AI Agents Grader Types

页面图：`slides/p012.png`（本地）｜飞书图文版 P012

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P013 — Grader Types

> 讲义文字（节选）：CS329Z: Engineering AI Agents Grader Types Depending on the task, diﬀerent graders are more or less eﬀective at analyzing  task artifacts meaningfully across a range of cost considerations. Cost Speed Reliable Flexibility Scale Nuance Code Cheap Fast Yes Low High Low Human Expensive Slow Partly High

页面图：`slides/p013.png`（本地）｜飞书图文版 P013

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P014 — Code Based Graders · Deterministic checks encoded as runnable scrip

> 讲义文字（节选）：CS329Z: Engineering AI Agents Code Based Graders Deterministic checks encoded as runnable scripts that operate on env. or transcript. Common Checks ● String / regex match ● Unit tests (F2P, P2P) ● Environment state checks ● Static analysis ● Tool-call checks (was X called?)

页面图：`slides/p014.png`（本地）｜飞书图文版 P014

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P015 — Code Based Graders · Diﬀerent tasks’ unit tests check diﬀerent comp

> 讲义文字（节选）：CS329Z: Engineering AI Agents Code Based Graders Diﬀerent tasks’ unit tests check diﬀerent components of a rollout on a task. Checks Codebase Checks Environment SWE-bench Checks repo’s  own F2P + P2P  tests Terminal-Bench Checks  task-speciﬁc tests  run in the  container OSWorld Checks per-task  scr

页面图：`slides/p015.png`（本地）｜飞书图文版 P015

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P016 — Code Based Graders · But code-oriented grading is not perfect! They

> 讲义文字（节选）：CS329Z: Engineering AI Agents Code Based Graders But code-oriented grading is not perfect! They capture exactly what they capture,  and nothing more. Prescriptive If a function or class is  checked, the solution  must have that function  or class. Static Tests don’t evolve over  time. Once they’re  

页面图：`slides/p016.png`（本地）｜飞书图文版 P016

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P017 — Human Graders · People judge the work directly, can be eﬀectiv

> 讲义文字（节选）：CS329Z: Engineering AI Agents Human Graders People judge the work directly, can be eﬀective for more open-ended work. Common Setups ● Expert review (domain  specialists) ● Crowd votes (many  non-experts) ● Pairwise preference: A vs. B  ● Live use: real users work with  the agent, then rate it

页面图：`slides/p017.png`（本地）｜飞书图文版 P017

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P018 — Human Graders · Diﬀerent evaluations, depending on their topic

> 讲义文字（节选）：CS329Z: Engineering AI Agents Human Graders Diﬀerent evaluations, depending on their topic, will consult diﬀerent demographics. Chatbot Arena Who: anonymous crowd How: vote between two  anonymous models’ replies Score: votes aggregated  into Elo ratings GDPval Who: occupational experts  across 44 oc

页面图：`slides/p018.png`（本地）｜飞书图文版 P018

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P019 — Human Graders · Human voting is a gold standard (high ﬁdelity 

> 讲义文字（节选）：CS329Z: Engineering AI Agents Human Graders Human voting is a gold standard (high ﬁdelity to reality), but collection takes time. Expensive Every new model needs  a new round of raters.  Days or weeks per  evaluation Disagreement Two raters can reach  diﬀerent verdicts. Report inter-annotator  agree

页面图：`slides/p019.png`（本地）｜飞书图文版 P019

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P020 — LM-as-a-Judge Graders · Use an LM as a stand in for a human grader! Pr

> 讲义文字（节选）：CS329Z: Engineering AI Agents LM-as-a-Judge Graders Use an LM as a stand in for a human grader! Prompt the LM with a rubric. Common Checks ● Reference-based: Does it  match the gold answer? ● Rubric scoring: Rate 1-10 ● Pairwise: Which is better?  ● Assertions: is this statement  about the output tr

页面图：`slides/p020.png`（本地）｜飞书图文版 P020

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P021 — LM-as-a-Judge Graders · Benchmarks diﬀer in how much judgment they ask

> 讲义文字（节选）：CS329Z: Engineering AI Agents LM-as-a-Judge Graders Benchmarks diﬀer in how much judgment they ask of the model. Speciﬁc: Does it match? Open-ended Preferences BrowseComp / HLE Judge sees Response + gold answer Decides Is the ﬁnal answer  equivalent? MT-bench Judge sees Multi-turn conversation Decid

页面图：`slides/p021.png`（本地）｜飞书图文版 P021

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P022 — LM-as-a-Judge Graders · Scales like code, judges like human, but inher

> 讲义文字（节选）：CS329Z: Engineering AI Agents LM-as-a-Judge Graders Scales like code, judges like human, but inherits problems of both. Non-deterministic The same input can get  diﬀerent verdicts. Run multiple judges or  samples Biased Favors certain positions,  longer answers, its own  style. How to deal with bias

页面图：`slides/p022.png`（本地）｜飞书图文版 P022

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P023 — Summary

> 讲义文字（节选）：CS329Z: Engineering AI Agents Summary Evals sometimes use combinations of graders: deterministic, code-based unit tests  where possible; LM where necessary; humans judiciously. Multiple ways you can aggregate eval results  together: ● All must pass: tests pass and the LM  rubric says the code is cle

页面图：`slides/p023.png`（本地）｜飞书图文版 P023

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P024 — LM-as-a-Judge

> 讲义文字（节选）：CS329Z: Engineering AI Agents LM-as-a-Judge

页面图：`slides/p024.png`（本地）｜飞书图文版 P024

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P025 — LM-as-a-Judge

> 讲义文字（节选）：CS329Z: Engineering AI Agents LM-as-a-Judge Let’s review the emergence and development of LM-as-a-judge grading. ● [Phase 1] NLP Metrics: Can LMs supplant metrics for traditional NLP tasks (e.g.,  dialogue generation, text summarization) ● [Phase 2] Human Preferences: Can LMs decide which completion

页面图：`slides/p025.png`（本地）｜飞书图文版 P025

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P026 — [Phase 1] NLP Metrics

> 讲义文字（节选）：CS329Z: Engineering AI Agents [Phase 1] NLP Metrics

页面图：`slides/p026.png`（本地）｜飞书图文版 P026

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P027 — G-Eval · Motivation: Can an LLM evaluate open-ended tex

> 讲义文字（节选）：CS329Z: Engineering AI Agents G-Eval Motivation: Can an LLM evaluate open-ended text better than n-gram overlap? Text Summarization Dialogue Generation Liu et al., “G-Eval: NLG Evaluation using GPT-4 with Better Human Alignment,” EMNLP 2023

页面图：`slides/p027.png`（本地）｜飞书图文版 P027

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P028 — G-Eval · Method: Give GPT-4 the criteria (e.g., “cohere

> 讲义文字（节选）：CS329Z: Engineering AI Agents G-Eval Method: Give GPT-4 the criteria (e.g., “coherence”), have it ﬁrst write out how it will  judge, then ask for a 1–5 score. Score = average over likelihood of 1, 2, 3, 4, 5. Given news article + AI  summary, GPT-4 assigns 1 - 5  score for factual consistency.

页面图：`slides/p028.png`（本地）｜飞书图文版 P028

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P029 — G-Eval · Findings: 0.514 Spearman with humans on summar

> 讲义文字（节选）：CS329Z: Engineering AI Agents G-Eval Findings: 0.514 Spearman with humans on summarization, beating prior metrics by  a large margin. Early warning: it may favor LLM-written text.

页面图：`slides/p029.png`（本地）｜飞书图文版 P029

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P030 — GPTScore · Motivation: Can a generative LM score any aspe

> 讲义文字（节选）：CS329Z: Engineering AI Agents GPTScore Motivation: Can a generative LM score any aspect of text, given only an NL  description of that aspect? Fu et al., “GPTScore: Evaluate as You Desire,” NAACL 2024 (arXiv Feb 2023)

页面图：`slides/p030.png`（本地）｜飞书图文版 P030

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P031 — GPTScore · Method: Prompt LM with instruction describing 

> 讲义文字（节选）：CS329Z: Engineering AI Agents GPTScore Method: Prompt LM with instruction describing the aspect (e.g., “write a summary  of…”), then score candidate text by how probable the LM ﬁnds it as a continuation.

页面图：`slides/p031.png`（本地）｜飞书图文版 P031

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P032 — GPTScore · Findings: Tested 19 LMs (80M–175B) on 4 tasks,

> 讲义文字（节选）：CS329Z: Engineering AI Agents GPTScore Findings: Tested 19 LMs (80M–175B) on 4 tasks, 22 aspects, 37 datasets: describing  the task + aspect in the instruction makes scores more reliable.

页面图：`slides/p032.png`（本地）｜飞书图文版 P032

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P033 — Can LLMs Replace Human Evaluation? · Motivation: Human evaluation is hard to reprod

> 讲义文字（节选）：CS329Z: Engineering AI Agents Can LLMs Replace Human Evaluation? Motivation: Human evaluation is hard to reproduce and unstable. Can an LLM ﬁll  out the exact questionnaire human raters get? Chiang & Lee, “Can Large Language Models Be an Alternative to Human Evaluations?” ACL 2023

页面图：`slides/p033.png`（本地）｜飞书图文版 P033

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P034 — Can LLMs Replace Human Evaluation? · Method: Give LLMs the identical instructions, 

> 讲义文字（节选）：CS329Z: Engineering AI Agents Can LLMs Replace Human Evaluation? Method: Give LLMs the identical instructions, samples, and questions used with  expert raters (English teachers), on story generation and adversarial attacks.

页面图：`slides/p034.png`（本地）｜飞书图文版 P034

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P035 — Can LLMs Replace Human Evaluation? · Findings: LLMs rank texts the way experts do, 

> 讲义文字（节选）：CS329Z: Engineering AI Agents Can LLMs Replace Human Evaluation? Findings: LLMs rank texts the way experts do, and are stable across instruction  wording and sampling. But they are more lenient than experts on unnatural text.

页面图：`slides/p035.png`（本地）｜飞书图文版 P035

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P036 — [Phase 2] Human Preferences

> 讲义文字（节选）：CS329Z: Engineering AI Agents [Phase 2] Human Preferences

页面图：`slides/p036.png`（本地）｜飞书图文版 P036

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P037 — [Phase 2] Human Preferences · Phase 1 asked whether LMs can replace text met

> 讲义文字（节选）：CS329Z: Engineering AI Agents [Phase 2] Human Preferences Phase 1 asked whether LMs can replace text metrics. Phase 2 asks: can an LM  judge which output people would prefer? 1. Can we learn a judge from human preferences? 2. Can a prompted LM stand in for human raters? 3. How do we make these judge

页面图：`slides/p037.png`（本地）｜飞书图文版 P037

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P038 — A Brief Primer

> 讲义文字（节选）：CS329Z: Engineering AI Agents A Brief Primer There has been a long history of developing neural methods that mimic humans. Christiano, Paul F., et al. "Deep reinforcement learning from human preferences." NeurIPS 2017.

页面图：`slides/p038.png`（本地）｜飞书图文版 P038

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P039 — Learning to summarize from human feedback · Motivation: ROUGE and reference summaries are 

> 讲义文字（节选）：CS329Z: Engineering AI Agents Learning to summarize from human feedback Motivation: ROUGE and reference summaries are rough proxies for quality. Can we  train a model to predict what humans prefer, and optimize for that instead? Stiennon et al., “Learning to summarize from human feedback,” NeurIPS 2

页面图：`slides/p039.png`（本地）｜飞书图文版 P039

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P040 — Learning to summarize from human feedback · Method: Collect

> 讲义文字（节选）：CS329Z: Engineering AI Agents Learning to summarize from human feedback Method: Collect  human comparisons  between summaries,  train a reward model  to predict the  preferred one, then  use it as the reward  to ﬁne-tune a  summarizer with RL.

页面图：`slides/p040.png`（本地）｜飞书图文版 P040

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P041 — Learning to summarize from human feedback · Findings: Summaries beat human references + la

> 讲义文字（节选）：CS329Z: Engineering AI Agents Learning to summarize from human feedback Findings: Summaries beat human references + larger supervised models; reward  model predicts human preferences better than ROUGE and transfers to news.

页面图：`slides/p041.png`（本地）｜飞书图文版 P041

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P042 — InstructGPT · Motivation: Generalizes the “Learning to Summa

> 讲义文字（节选）：CS329Z: Engineering AI Agents InstructGPT Motivation: Generalizes the “Learning to Summarize…” strategy to beyond  summarization.  Ouyang, Long, et al. "Training language models to follow instructions with human feedback." NeurIPS 2022

页面图：`slides/p042.png`（本地）｜飞书图文版 P042

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P043 — InstructGPT · Method: The 3 steps

> 讲义文字（节选）：CS329Z: Engineering AI Agents InstructGPT Method: The 3 steps  introduced in “Learning  to Summarize” works in  general!

页面图：`slides/p043.png`（本地）｜飞书图文版 P043

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P044 — InstructGPT · Findings: Labelers preferred outputs from the 

> 讲义文字（节选）：CS329Z: Engineering AI Agents InstructGPT Findings: Labelers preferred outputs from the 1.3B InstructGPT over the 175B  GPT-3, a model 100× larger. Also more truthful, less toxic, with minimal regressions.

页面图：`slides/p044.png`（本地）｜飞书图文版 P044

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P045 — MT-Bench + Chatbot Arena · Motivation: Can an LM stand in for human prefe

> 讲义文字（节选）：CS329Z: Engineering AI Agents MT-Bench + Chatbot Arena Motivation: Can an LM stand in for human preference when grading chatbots? Zheng et al., “Judging LLM-as-a-Judge with MT-Bench and Chatbot Arena,” NeurIPS 2023

页面图：`slides/p045.png`（本地）｜飞书图文版 P045

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P046 — MT-Bench + Chatbot Arena · Method:

> 讲义文字（节选）：CS329Z: Engineering AI Agents MT-Bench + Chatbot Arena Method: ● Collect human preferences (80  multi-turn MT-Bench questions +  Chatbot Arena votes) ● Then test 3 judge formats:

页面图：`slides/p046.png`（本地）｜飞书图文版 P046

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P047 — MT-Bench + Chatbot Arena · Findings: GPT-4 agrees with humans over 80% of

> 讲义文字（节选）：CS329Z: Engineering AI Agents MT-Bench + Chatbot Arena Findings: GPT-4 agrees with humans over 80% of the time, the same rate humans  agree with each other. But it shows position, verbosity, self-enhancement biases.

页面图：`slides/p047.png`（本地）｜飞书图文版 P047

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P048 — MT-Bench + Chatbot Arena · Findings: GPT-4 agrees with humans over 80% of

> 讲义文字（节选）：CS329Z: Engineering AI Agents MT-Bench + Chatbot Arena Findings: GPT-4 agrees with humans over 80% of the time, the same rate humans  agree with each other. But it shows position, verbosity, self-enhancement biases.

页面图：`slides/p048.png`（本地）｜飞书图文版 P048

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P049 — Prometheus · Motivation: Can you train an OSS model to judg

> 讲义文字（节选）：CS329Z: Engineering AI Agents Prometheus Motivation: Can you train an OSS model to judge with rubrics? (instead of GPT-4) Kim et al., “Prometheus: Inducing Fine-grained Evaluation Capability in Language Models,” ICLR 2024

页面图：`slides/p049.png`（本地）｜飞书图文版 P049

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P050 — Prometheus · Method: Fine-tune Llama-2-Chat-13B on the Feed

> 讲义文字（节选）：CS329Z: Engineering AI Agents Prometheus Method: Fine-tune Llama-2-Chat-13B on the Feedback Collection (1K rubrics, 20K  instructions, 100K GPT-4 feedback); input includes a rubric and a reference answer.

页面图：`slides/p050.png`（本地）｜飞书图文版 P050

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P051 — Prometheus · Findings: 0.897 Pearson with humans on

> 讲义文字（节选）：CS329Z: Engineering AI Agents Prometheus Findings: 0.897 Pearson with humans on  45 custom rubrics, on par with GPT-4  (0.882) and far above GPT-3.5 (0.392).

页面图：`slides/p051.png`（本地）｜飞书图文版 P051

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P052 — Brieﬂy, what do rubrics look like? [Pointwise vs. Pairwise]

> 讲义文字（节选）：CS329Z: Engineering AI Agents Brieﬂy, what do rubrics look like? [Pointwise vs. Pairwise] Two ways to ask a judge: “how good is this?” or “which is better?” Prompt: Explain why the sky is blue to a 10-year-old. Response A: “Sunlight hits air molecules,  and shorter wavelengths undergo stronger  Rayl

页面图：`slides/p052.png`（本地）｜飞书图文版 P052

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P053 — [Phase 2] Human Preferences · Can an LM judge which output people would pref

> 讲义文字（节选）：CS329Z: Engineering AI Agents [Phase 2] Human Preferences Can an LM judge which output people would prefer? 1. Can we learn a judge from human preferences? Learning from summarizing, InstructGPT 2. Can a prompted LM stand in for human raters? MT-bench & ChatbotArena 3. How do we make these judges be

页面图：`slides/p053.png`（本地）｜飞书图文版 P053

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P054 — [Phase 3] Human Actions

> 讲义文字（节选）：CS329Z: Engineering AI Agents [Phase 3] Human Actions

页面图：`slides/p054.png`（本地）｜飞书图文版 P054

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P055 — [Phase 3] Human Actions · Phase 2 is very single-turn / dialogue centric

> 讲义文字（节选）：CS329Z: Engineering AI Agents [Phase 3] Human Actions Phase 2 is very single-turn / dialogue centric. Phase 3 asks: can an LM judge an  agent’s actions and their eﬀects, not just its words? ● Can an LM tell whether an agent’s trajectory succeeded? ● Can the judge act like an agent, inspecting the en

页面图：`slides/p055.png`（本地）｜飞书图文版 P055

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P056 — WebVoyager · Motivation: Live websites don’t have an answer

> 讲义文字（节选）：CS329Z: Engineering AI Agents WebVoyager Motivation: Live websites don’t have an answer key or database to check. Can a  VLM look at what an agent did and judge whether it succeeded? He et al., “WebVoyager: Building an End-to-End Web Agent with Large Multimodal Models,” ACL 2024

页面图：`slides/p056.png`（本地）｜飞书图文版 P056

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P057 — WebVoyager · Method: Save screenshots of agent's navigation

> 讲义文字（节选）：CS329Z: Engineering AI Agents WebVoyager Method: Save screenshots of agent's navigation, then have GPT-4V judge the  trajectory and ﬁnal answer; humans grade the same tasks to check the judge.

页面图：`slides/p057.png`（本地）｜飞书图文版 P057

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P058 — WebVoyager · Findings: WebVoyager reaches 59.1% success on 

> 讲义文字（节选）：CS329Z: Engineering AI Agents WebVoyager Findings: WebVoyager reaches 59.1% success on live websites (vs. 40.1% text-only),  and the GPT-4V judge’s scores track human labels closely overall (57.1%), though  individual sites can diﬀer by 10+ points.

页面图：`slides/p058.png`（本地）｜飞书图文版 P058

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P059 — WebVoyager · Findings: The GPT-4V judge agrees with humans 

> 讲义文字（节选）：CS329Z: Engineering AI Agents WebVoyager Findings: The GPT-4V judge agrees with humans 85.3% of the time (κ = 0.70),  making live-website evaluation scalable.

页面图：`slides/p059.png`（本地）｜飞书图文版 P059

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P060 — Autonomous Evaluation of Digital Agents · Motivation: Web and device agents only get gra

> 讲义文字（节选）：CS329Z: Engineering AI Agents Autonomous Evaluation of Digital Agents Motivation: Web and device agents only get graded by hand-written benchmark  checks. Can a model judge a trajectory, and use that to improve the agent? Pan et al., “Autonomous Evaluation and Refinement of Digital Agents,” COLM 202

页面图：`slides/p060.png`（本地）｜飞书图文版 P060

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P061 — Autonomous Evaluation of Digital Agents · Method: Vision-language evaluators read the in

> 讲义文字（节选）：CS329Z: Engineering AI Agents Autonomous Evaluation of Digital Agents Method: Vision-language evaluators read the instruction plus screenshots of the  agent’s trajectory and output success or failure.

页面图：`slides/p061.png`（本地）｜飞书图文版 P061

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P062 — Autonomous Evaluation

> 讲义文字（节选）：CS329Z: Engineering AI Agents Autonomous Evaluation Method: Vision-language evaluators read the  instruction plus screenshots of the agent’s  trajectory and output success or failure.

页面图：`slides/p062.png`（本地）｜飞书图文版 P062

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P063 — Autonomous Evaluation of Digital Agents · Findings: 74.4 to 92.9% agreement with oracle 

> 讲义文字（节选）：CS329Z: Engineering AI Agents Autonomous Evaluation of Digital Agents Findings: 74.4 to 92.9% agreement with oracle metrics. Used as a reward, they  improve a WebArena agent by 29% (relative) and an iOS agent by ~75%.

页面图：`slides/p063.png`（本地）｜飞书图文版 P063

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P064 — Agent-as-a-Judge · Motivation: Agents produce workspaces, not jus

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agent-as-a-Judge Motivation: Agents produce workspaces, not just answers. Can judge be an agent? Zhuge et al., “Agent-as-a-Judge: Evaluate Agents with Agents,” ICML 2025

页面图：`slides/p064.png`（本地）｜飞书图文版 P064

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P065 — Agent-as-a-Judge · Method: DevAI: 55 AI-dev tasks with 365 hierar

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agent-as-a-Judge Method: DevAI: 55 AI-dev tasks with 365 hierarchical requirements. Judge agent  explores workspace (locate, read, search, check the trajectory) to verify.

页面图：`slides/p065.png`（本地）｜飞书图文版 P065

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P066 — Agent-as-a-Judge · Findings: ~90% agreement with human experts vs

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agent-as-a-Judge Findings: ~90% agreement with human experts vs. ~70% for LLM-as-a-Judge, at  ~97% less time and cost than a panel of three experts.

页面图：`slides/p066.png`（本地）｜飞书图文版 P066

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P067 — [Phase 3] Human Actions · Phase 3: can an LM judge an agent’s actions an

> 讲义文字（节选）：CS329Z: Engineering AI Agents [Phase 3] Human Actions Phase 3: can an LM judge an agent’s actions and their eﬀects, not just its words? ● Can an LM tell whether an agent’s trajectory succeeded? WebVoyager: VLMs reading screenshots agree with humans 85% of the time,  and with oracle checks 74–93%. ● 

页面图：`slides/p067.png`（本地）｜飞书图文版 P067

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P068 — [Phase 3] Human Actions · Phase 3: can an LM judge an agent’s actions an

> 讲义文字（节选）：CS329Z: Engineering AI Agents [Phase 3] Human Actions Phase 3: can an LM judge an agent’s actions and their eﬀects, not just its words? ● How reliable are these judges compared with human experts? Good enough to train with (Pan: +29% on WebArena), but oﬀ by 10+ points on  some slices (WebVoyager’s p

页面图：`slides/p068.png`（本地）｜飞书图文版 P068

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P069 — Biases + Validating Judgment

> 讲义文字（节选）：CS329Z: Engineering AI Agents Biases + Validating Judgment

页面图：`slides/p069.png`（本地）｜飞书图文版 P069

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P070 — Biases + Validating Judgment · LM judges may have arbitrary biases. Let’s tak

> 讲义文字（节选）：CS329Z: Engineering AI Agents Biases + Validating Judgment LM judges may have arbitrary biases. Let’s take a look at some of them + how  we’ve dealt with them. ● LM judges may be biased by the order of answers. ● LM judges may be biased by the length of answers. ● How do we build a judge that matche

页面图：`slides/p070.png`（本地）｜飞书图文版 P070

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P071 — LLMs Are Not Fair Evaluators · Motivation: When a judge compares 2 answers, d

> 讲义文字（节选）：CS329Z: Engineering AI Agents LLMs Are Not Fair Evaluators Motivation: When a judge compares 2 answers, does it matter which is shown ﬁrst? Wang et al., “Large Language Models are not Fair Evaluators,” ACL 2024 (arXiv May 2023)

页面图：`slides/p071.png`（本地）｜飞书图文版 P071

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P072 — LLMs Are Not Fair Evaluators · Method: DevAI: 55 AI-dev tasks with 365 hierar

> 讲义文字（节选）：CS329Z: Engineering AI Agents LLMs Are Not Fair Evaluators Method: DevAI: 55 AI-dev tasks with 365 hierarchical requirements. Judge agent  explores workspace (locate, read, search, check the trajectory) to verify.

页面图：`slides/p072.png`（本地）｜飞书图文版 P072

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P073 — LLMs Are Not Fair Evaluators · Method: DevAI: 55 AI-dev tasks with 365 hierar

> 讲义文字（节选）：CS329Z: Engineering AI Agents LLMs Are Not Fair Evaluators Method: DevAI: 55 AI-dev tasks with 365 hierarchical requirements. Judge agent  explores workspace (locate, read, search, check the trajectory) to verify.

页面图：`slides/p073.png`（本地）｜飞书图文版 P073

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P074 — LLMs Are Not Fair Evaluators · Findings: ~90% agreement with human experts vs

> 讲义文字（节选）：CS329Z: Engineering AI Agents LLMs Are Not Fair Evaluators Findings: ~90% agreement with human experts vs. ~70% for LLM-as-a-Judge, at  ~97% less time and cost than a panel of three experts.

页面图：`slides/p074.png`（本地）｜飞书图文版 P074

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P075 — Length-Controlled AlpacaEval · Motivation: LLM judges favor longer answers, a

> 讲义文字（节选）：CS329Z: Engineering AI Agents Length-Controlled AlpacaEval Motivation: LLM judges favor longer answers, and models learned to exploit it. Can  we remove a known bias after the fact? Dubois et al., “Length-Controlled AlpacaEval: A Simple Way to Debias Automatic Evaluators,” COLM 2024

页面图：`slides/p075.png`（本地）｜飞书图文版 P075

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P076 — Length-Controlled AlpacaEval · Method: Fit regression that predicts judge’s p

> 讲义文字（节选）：CS329Z: Engineering AI Agents Length-Controlled AlpacaEval Method: Fit regression that predicts judge’s preference from LM, the instruction,  and the length diﬀerence; then ask what it would prefer if lengths were equal.

页面图：`slides/p076.png`（本地）｜飞书图文版 P076

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P077 — Length-Controlled AlpacaEval · Findings: Much harder to game with verbosity, 

> 讲义文字（节选）：CS329Z: Engineering AI Agents Length-Controlled AlpacaEval Findings: Much harder to game with verbosity, and Spearman correlation with  Chatbot Arena rises from 0.94 to 0.98.

页面图：`slides/p077.png`（本地）｜飞书图文版 P077

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P078 — Length-Controlled AlpacaEval · Findings: Much harder to game with verbosity, 

> 讲义文字（节选）：CS329Z: Engineering AI Agents Length-Controlled AlpacaEval Findings: Much harder to game with verbosity, and Spearman correlation with  Chatbot Arena rises from 0.94 to 0.98.

页面图：`slides/p078.png`（本地）｜飞书图文版 P078

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P079 — AutoMetrics · Motivation: Real user feedback is the gold sta

> 讲义文字（节选）：CS329Z: Engineering AI Agents AutoMetrics Motivation: Real user feedback is the gold standard, but it’s scarce for new tasks.  Can a handful of human labels produce a judge that matches their judgment? Ryan et al., “AutoMetrics: Approximate Human Judgments with Automatically Generated Evaluators,” I

页面图：`slides/p079.png`（本地）｜飞书图文版 P079

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P080 — AutoMetrics · Method: Get candidates from 48 existing metric

> 讲义文字（节选）：CS329Z: Engineering AI Agents AutoMetrics Method: Get candidates from 48 existing metrics (MetricBank) plus auto-generated  LLM-judge criteria. Fit a regression to the human labels to pick and weight them.

页面图：`slides/p080.png`（本地）｜飞书图文版 P080

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P081 — AutoMetrics · Findings: +33.4% Kendall correlation with huma

> 讲义文字（节选）：CS329Z: Engineering AI Agents AutoMetrics Findings: +33.4% Kendall correlation with human ratings than LLM-as-a-Judge, from  fewer than 100 labels; also works as a proxy reward as well as a veriﬁable one.

页面图：`slides/p081.png`（本地）｜飞书图文版 P081

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P082 — Biases + Validating Judgment · LM judges may be biased by the order of answer

> 讲义文字（节选）：CS329Z: Engineering AI Agents Biases + Validating Judgment ● LM judges may be biased by the order of answers. Position, length, self-preference: errors that always lean the same way, so more  examples don’t cancel them out. ● LM judges may be biased by the length of answers. Wang et al. 2023 (positi

页面图：`slides/p082.png`（本地）｜飞书图文版 P082

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P083 — Handling Nondeterminism

> 讲义文字（节选）：CS329Z: Engineering AI Agents Handling Nondeterminism

页面图：`slides/p083.png`（本地）｜飞书图文版 P083

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P084 — Handling Nondeterminism

> 讲义文字（节选）：CS329Z: Engineering AI Agents Handling Nondeterminism Recall: Let’s say you run a task 5 times, and get: ❌ ✅ ❌ ❌ ✅ How do you report this outcome? ● Average (40%): Communicates expected success rate per try. ⇒ Hides: So is each attempt a coin ﬂip? Or tasks are always all pass/fail? ● At least once (

页面图：`slides/p084.png`（本地）｜飞书图文版 P084

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P085 — pass@k

> 讲义文字（节选）：CS329Z: Engineering AI Agents pass@k Introduced in HumanEval (Chen et al 2023), pass@k = “probability that at least one  of k independent solution attempts will succeed”.

页面图：`slides/p085.png`（本地）｜飞书图文版 P085

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P086 — pass^k

> 讲义文字（节选）：CS329Z: Engineering AI Agents pass^k Introduced in tau-bench (Yao et al 2024), pass@k = “of all the ways to pick k of n  trials, what fraction of these combinations are all passes?”.

页面图：`slides/p086.png`（本地）｜飞书图文版 P086

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P087 — Why not just report the average?

> 讲义文字（节选）：CS329Z: Engineering AI Agents Why not just report the average? Two agents can share the same average and behave completely diﬀerently. Average pass@2 pass^2 A 50% 83% 17% B 50% 50% 50% A: retrying helps a lot, but you  can’t count on any single run. B: retrying doesn’t help, but what  it solves, it 

页面图：`slides/p087.png`（本地）｜飞书图文版 P087

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P088 — Which one should you use?

> 讲义文字（节选）：CS329Z: Engineering AI Agents Which one should you use? It really depends on how your agent is being used. pass@k You can retry, and a check picks  the winner. ● Coding with tests: sample k  patches, keep one that passes ● Research or Search: any  correct ﬁnd is enough pass^k Every attempt reaches a

页面图：`slides/p088.png`（本地）｜飞书图文版 P088

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。
