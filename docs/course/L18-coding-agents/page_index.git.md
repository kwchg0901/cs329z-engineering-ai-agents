# L18 编码与软件 Agent

> 课程：《Agent 工程进阶——Stanford CS329Z 中文改编》｜L18 · 全页底稿 · 页级索引
> Coding & Software Agents

**导航**：[全页底稿总索引](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/01-page-index.md) ｜ 本讲 Git 目录：`docs/course/L18-coding-agents` ｜ 图文版（带页面图）不入库，只在本机 `page_index.md` 与飞书图文版里看

> **全页底稿（文字版）**：该讲 PDF 的每一页都在这里，按页号排列，供检索、引用和写批注。
> 源文件：`W11-lecture18.pdf`｜页数：84。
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
| P001 | Coding & Software Agents |
| P002 | Roadmap |
| P003 | What’s a Coding Agent? |
| P004 | What’s a Coding Agent? · Coding agent billboards everywhere! OpenHands, |
| P005 | What’s a Coding Agent? · Recall, ReAct (Yao et al., 2023), one of the m |
| P006 | What’s a Coding Agent? · ReAct introduces a prompting paradigm that ada |
| P007 | What’s a Coding Agent? · We formally deﬁne “coding agent” as a speciﬁc  |
| P008 | What’s a Coding Agent? · We evaluate coding agents on tasks that can be |
| P009 | What’s a Coding Agent? · An agent writes code, then receives the standa |
| P010 | What’s a Coding Agent? · An agent writes code, then receives the standa |
| P011 | What’s a Coding Agent? · An agent writes code, then receives the standa |
| P012 | Machines that Code: A Brief History |
| P013 | Machines that Code · Programming systems evolved from symbolic synt |
| P014 | Machines that Code · [1950s] Compilers are often regarded as the ﬁr |
| P015 | Machines that Code · [1960s] Program Synthesis, a subﬁeld of Progra |
| P016 | Machines that Code · Inductive Synthesis introduced the notion of “ |
| P017 | Machines that Code · Inductive Synthesis introduced the notion of “ |
| P018 | Machines that Code · Inductive Synthesis introduced the notion of “ |
| P019 | Machines that Code · [1980s] Deductive Synthesis takes a formal spe |
| P020 | Machines that Code · [2010s] Researchers started looking at natural |
| P021 | Machines that Code · More methods start becoming neural. We trained |
| P022 | Machines that Code · By 2020s, several works had emerged adapting c |
| P023 | Machines that Code · By 2020s, several works had emerged adapting c |
| P024 | Machines that Code · By 2020s, several works had emerged adapting c |
| P025 | Machines that Code · By 2020s, several works had emerged adapting c |
| P026 | LMs that Code: Evaluation Pt. 1 |
| P027 | Evaluation Pt. 1 |
| P028 | Observation 1: Code similarity doesn’t really matter… |
| P029 | (1) Code similarity doesn’t really matter… · You can write code that looks very diﬀerent, b |
| P030 | (1) Code similarity doesn’t really matter… · HumanEval introduces execution-based evaluatio |
| P031 | (1) Code similarity doesn’t really matter… · In place of code similarity, HumanEval problem |
| P032 | (1) Code similarity doesn’t really matter… · HumanEval problems are easy to medium diﬃculty |
| P033 | (1) Code similarity doesn’t really matter… · Given the same task, coding agents don’t consi |
| P034 | Observation 2: Coding is interactive. |
| P035 | (2) Coding is interactive. |
| P036 | (2) Coding is interactive. |
| P037 | Humans write code in a fundamentally interactive manner and rely on constant |
| P038 | Instead of asking for a direct generation of the answer, let’s apply the ReAct |
| P039 | Instead of asking for a direct generation of the answer, let’s apply the ReAct |
| P040 | Models unilaterally perform better on all tasks when given an opportunity to write |
| P041 | Models unilaterally perform better on all tasks when given an opportunity to write |
| P042 | Observation 3: Existing problems don’t really reﬂect |
| P043 | … ok technically HumanEval reﬂects the interview stage of real world coding. |
| P044 | So what does real software work look like? Let’s look at a codebase: |
| P045 | So what does real software work look like? A case study of OSS development: |
| P046 | Could we try converting these issue-PR pairs into a coding task? · (3) Real coding tasks are way harder |
| P047 | Could we try converting these issue-PR pairs into a coding task? · (3) Real coding tasks are way harder |
| P048 | Could we try converting these issue-PR pairs into a coding task? · (3) Real coding tasks are way harder |
| P049 | Models really struggle at this task. |
| P050 | Evaluation Pt. 1 Summary |
| P051 | LMs that Code: Agents |
| P052 | Agents · Where we started (2020) |
| P053 | Agents · SWE-bench’s initial baselines were a RAG based |
| P054 | Agents · Why can’t we just plug GPT-4 into the terminal |
| P055 | Agents · LMs diﬀer from humans and software users |
| P056 | Agents · Introducing SWE-agent: Let’s take the ReAct-ba |
| P057 | Agents · “Agent Computer Interface”, “Harness”, “Scaﬀol |
| P058 | Agents · Why didn’t vanilla InterCode (models give bash |
| P059 | Agents · Why didn’t vanilla InterCode (models give bash |
| P060 | Agents · LMs (Claude 3 Opus, GPT 4-Turbo) |
| P061 | Agents · Performance improvements echo the boosts that  |
| P062 | Agents · You can ablate the eﬀects of diﬀerence harness |
| P063 | Agents · Analyzing agent trajectories surfaces interest |
| P064 | Agents · [2024 - now] An explosion of scaﬀold innovatio |
| P065 | In 2024 - early 2025, researchers continue to pursue both |
| P066 | Agents · AutoCodeRover (Zhang et al. 2024), remains a m |
| P067 | Agents · OpenHands (Wang et al. 2024) is SWE-agent-esqu |
| P068 | Agents · Agentless (Xia et al. 2024): Where SWE-agent l |
| P069 | Agents · SWE-search (Antoniades et al. 2024): Where SWE |
| P070 | Agents · mini-SWE-agent (Lieret et al. 2025): Where SWE |
| P071 | Agents · live-SWE-agent (Xia et al. 2025), built on top |
| P072 | Agents · [2024 - now] SWE-bench gains correlated with i |
| P073 | Agents · Where we started (2024) |
| P074 | LMs that Code: Evaluation Pt. 2 |
| P075 | Evaluation Pt. 2 · Evaluations and model capabilities have become |
| P076 | Evaluation Pt. 2 |
| P077 | Evaluation Pt. 2 · SWE-bench follow ups expanded language, reposi |
| P078 | Evaluation Pt. 2 · Can we go beyond just editing GitHub repositor |
| P079 | Evaluation Pt. 2 · MLE-bench, PaperBench, and PostTrainBench repr |
| P080 | Evaluation Pt. 2 · Commit0, NL2Repo, and ProgramBench test writin |
| P081 | Evaluation Pt. 2 · CyBench, CyberGym focuses on cybersecurity tas |
| P082 | Evaluation Pt. 2 · SWE-sweep, SWEeper-bench puts the burden of ﬁn |
| P083 | Summary |
| P084 | Summary |

</details>

## 逐页

### P001 — Coding & Software Agents

> 讲义文字（节选）：CS329Z: Engineering AI Agents CS 329Z:Engineering AI Agents Coding & Software Agents Diyi Yang, Michael Ryan, John Yang

页面图：`slides/p001.png`（本地）｜飞书图文版 P001

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P002 — Roadmap

> 讲义文字（节选）：CS329Z: Engineering AI Agents Roadmap Coding & Software Agents ● What’s a coding/SWE-agent? (5 min) ● Machines that Code: A Brief History (10 min) ● LMs that Code: Evaluation Pt. 1 (30 min) ● LMs that Code: Agents (30 min) ● LMs that Code: Evaluation Pt. 2 (5 min) tl;dr: This lecture formalizes what

页面图：`slides/p002.png`（本地）｜飞书图文版 P002

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P003 — What’s a Coding Agent?

> 讲义文字（节选）：CS329Z: Engineering AI Agents What’s a Coding Agent?

页面图：`slides/p003.png`（本地）｜飞书图文版 P003

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P004 — What’s a Coding Agent? · Coding agent billboards everywhere! OpenHands,

> 讲义文字（节选）：CS329Z: Engineering AI Agents What’s a Coding Agent? Coding agent billboards everywhere! OpenHands, Claude Code, Codex, Cursor,  Devin, Factory, Muse Code, Antigravity, GitHub Copilot, xAI Grok Code 󰷺

页面图：`slides/p004.png`（本地）｜飞书图文版 P004

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P005 — What’s a Coding Agent? · Recall, ReAct (Yao et al., 2023), one of the m

> 讲义文字（节选）：CS329Z: Engineering AI Agents What’s a Coding Agent? Recall, ReAct (Yao et al., 2023), one of the most prominent agent design patterns  we discussed several lectures back.

页面图：`slides/p005.png`（本地）｜飞书图文版 P005

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P006 — What’s a Coding Agent? · ReAct introduces a prompting paradigm that ada

> 讲义文字（节选）：CS329Z: Engineering AI Agents What’s a Coding Agent? ReAct introduces a prompting paradigm that adapts LMs to be useful for interacting  with an environment via an action-observation loop. CoALA [Sumers et al., 2023]

页面图：`slides/p006.png`（本地）｜飞书图文版 P006

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P007 — What’s a Coding Agent? · We formally deﬁne “coding agent” as a speciﬁc 

> 讲义文字（节选）：CS329Z: Engineering AI Agents What’s a Coding Agent? We formally deﬁne “coding agent” as a speciﬁc instantiation of a ReAct set up,  where the environment is a terminal, and the action space is bash code.  [Yang et al., 2024]

页面图：`slides/p007.png`（本地）｜飞书图文版 P007

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P008 — What’s a Coding Agent? · We evaluate coding agents on tasks that can be

> 讲义文字（节选）：CS329Z: Engineering AI Agents What’s a Coding Agent? We evaluate coding agents on tasks that can be performed in the terminal, like  ﬁxing a GitHub issue or writing a codebase from scratch (vibecoding). [Jimenez et al., 2023]

页面图：`slides/p008.png`（本地）｜飞书图文版 P008

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P009 — What’s a Coding Agent? · An agent writes code, then receives the standa

> 讲义文字（节选）：CS329Z: Engineering AI Agents What’s a Coding Agent? An agent writes code, then receives the standard output from executing the code  via the CLI. The code could also change the environment state. Then repeat! ProgramBench [Yang 2026]

页面图：`slides/p009.png`（本地）｜飞书图文版 P009

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P010 — What’s a Coding Agent? · An agent writes code, then receives the standa

> 讲义文字（节选）：CS329Z: Engineering AI Agents What’s a Coding Agent? An agent writes code, then receives the standard output from executing the code  via the CLI. The code could also change the environment state. Then repeat! ProgramBench [Yang 2026]

页面图：`slides/p010.png`（本地）｜飞书图文版 P010

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P011 — What’s a Coding Agent? · An agent writes code, then receives the standa

> 讲义文字（节选）：CS329Z: Engineering AI Agents What’s a Coding Agent? An agent writes code, then receives the standard output from executing the code  via the CLI. The code could also change the environment state. Then repeat! ProgramBench [Yang 2026]

页面图：`slides/p011.png`（本地）｜飞书图文版 P011

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P012 — Machines that Code: A Brief History

> 讲义文字（节选）：CS329Z: Engineering AI Agents Machines that Code: A Brief History or, “AI coding before it was called AI coding”

页面图：`slides/p012.png`（本地）｜飞书图文版 P012

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P013 — Machines that Code · Programming systems evolved from symbolic synt

> 讲义文字（节选）：CS329Z: Engineering AI Agents Machines that Code Programming systems evolved from symbolic synthesis to neural code generation.

页面图：`slides/p013.png`（本地）｜飞书图文版 P013

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P014 — Machines that Code · [1950s] Compilers are often regarded as the ﬁr

> 讲义文字（节选）：CS329Z: Engineering AI Agents Machines that Code [1950s] Compilers are often regarded as the ﬁrst machines that can code. Provide a  program written in a high level language and the machine writes assembly for it. “Automatic Programming” Fortran to Assembly

页面图：`slides/p014.png`（本地）｜飞书图文版 P014

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P015 — Machines that Code · [1960s] Program Synthesis, a subﬁeld of Progra

> 讲义文字（节选）：CS329Z: Engineering AI Agents Machines that Code [1960s] Program Synthesis, a subﬁeld of Programming Languages, represented the  ﬁrst eﬀorts towards automatically generating a program from a speciﬁcation.

页面图：`slides/p015.png`（本地）｜飞书图文版 P015

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P016 — Machines that Code · Inductive Synthesis introduced the notion of “

> 讲义文字（节选）：CS329Z: Engineering AI Agents Machines that Code Inductive Synthesis introduced the notion of “programming from examples”. Given  a bunch of input/output pairs, produce a program (modeled as a search space).

页面图：`slides/p016.png`（本地）｜飞书图文版 P016

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P017 — Machines that Code · Inductive Synthesis introduced the notion of “

> 讲义文字（节选）：CS329Z: Engineering AI Agents Machines that Code Inductive Synthesis introduced the notion of “programming from examples”. Given  a bunch of input/output pairs, produce a program (modeled as a search space).

页面图：`slides/p017.png`（本地）｜飞书图文版 P017

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P018 — Machines that Code · Inductive Synthesis introduced the notion of “

> 讲义文字（节选）：CS329Z: Engineering AI Agents Machines that Code Inductive Synthesis introduced the notion of “programming from examples”. Given  a bunch of input/output pairs, produce a program (modeled as a search space).

页面图：`slides/p018.png`（本地）｜飞书图文版 P018

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P019 — Machines that Code · [1980s] Deductive Synthesis takes a formal spe

> 讲义文字（节选）：CS329Z: Engineering AI Agents Machines that Code [1980s] Deductive Synthesis takes a formal speciﬁcation (e.g., constraints,  invariants). The program then derived step by step, via proofs or  correctness-preserving rewrites, so it’s correct by construction.

页面图：`slides/p019.png`（本地）｜飞书图文版 P019

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P020 — Machines that Code · [2010s] Researchers started looking at natural

> 讲义文字（节选）：CS329Z: Engineering AI Agents Machines that Code [2010s] Researchers started looking at natural language as a speciﬁcation format.  Papers talked about how programming and natural languages aren’t so diﬀerent.

页面图：`slides/p020.png`（本地）｜飞书图文版 P020

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P021 — Machines that Code · More methods start becoming neural. We trained

> 讲义文字（节选）：CS329Z: Engineering AI Agents Machines that Code More methods start becoming neural. We trained models to both behave like  programs (“program induction”) and write programs (“program synthesis”).

页面图：`slides/p021.png`（本地）｜飞书图文版 P021

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P022 — Machines that Code · By 2020s, several works had emerged adapting c

> 讲义文字（节选）：CS329Z: Engineering AI Agents Machines that Code By 2020s, several works had emerged adapting components of early Language  Models (BERT, ELMo), such as training and evaluation, to coding. code2vec (Alon et al. 2018)

页面图：`slides/p022.png`（本地）｜飞书图文版 P022

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P023 — Machines that Code · By 2020s, several works had emerged adapting c

> 讲义文字（节选）：CS329Z: Engineering AI Agents Machines that Code By 2020s, several works had emerged adapting components of early Language  Models (BERT, ELMo), such as training and evaluation, to coding. NL2Bash (Lin et al. 2018)

页面图：`slides/p023.png`（本地）｜飞书图文版 P023

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P024 — Machines that Code · By 2020s, several works had emerged adapting c

> 讲义文字（节选）：CS329Z: Engineering AI Agents Machines that Code By 2020s, several works had emerged adapting components of early Language  Models (BERT, ELMo), such as training and evaluation, to coding. CodeBERT (Feng et al. 2020)

页面图：`slides/p024.png`（本地）｜飞书图文版 P024

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P025 — Machines that Code · By 2020s, several works had emerged adapting c

> 讲义文字（节选）：CS329Z: Engineering AI Agents Machines that Code By 2020s, several works had emerged adapting components of early Language  Models (BERT, ELMo), such as training and evaluation, to coding. CodeBLEU (Ren et al. 2020)

页面图：`slides/p025.png`（本地）｜飞书图文版 P025

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P026 — LMs that Code: Evaluation Pt. 1

> 讲义文字（节选）：CS329Z: Engineering AI Agents LMs that Code: Evaluation Pt. 1

页面图：`slides/p026.png`（本地）｜飞书图文版 P026

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P027 — Evaluation Pt. 1

> 讲义文字（节选）：CS329Z: Engineering AI Agents Evaluation Pt. 1 At this point… ● We have neural methods that can model and generate programs. ○ Code2Vec, CodeBERT: Convert code, queries to embeddings. ○ CodeXGlue, CodeT5, PLBart: Natural Language to coding. ● For generative approaches, we generally evaluate them by 

页面图：`slides/p027.png`（本地）｜飞书图文版 P027

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P028 — Observation 1: Code similarity doesn’t really matter…

> 讲义文字（节选）：CS329Z: Engineering AI Agents Observation 1: Code similarity doesn’t really matter…

页面图：`slides/p028.png`（本地）｜飞书图文版 P028

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P029 — (1) Code similarity doesn’t really matter… · You can write code that looks very diﬀerent, b

> 讲义文字（节选）：CS329Z: Engineering AI Agents (1) Code similarity doesn’t really matter… You can write code that looks very diﬀerent, but achieves the same purpose.

页面图：`slides/p029.png`（本地）｜飞书图文版 P029

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P030 — (1) Code similarity doesn’t really matter… · HumanEval introduces execution-based evaluatio

> 讲义文字（节选）：CS329Z: Engineering AI Agents (1) Code similarity doesn’t really matter… HumanEval introduces execution-based evaluation of Language Models that code.

页面图：`slides/p030.png`（本地）｜飞书图文版 P030

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P031 — (1) Code similarity doesn’t really matter… · In place of code similarity, HumanEval problem

> 讲义文字（节选）：CS329Z: Engineering AI Agents (1) Code similarity doesn’t really matter… In place of code similarity, HumanEval problems are veriﬁed with unit tests. In this work, we focus on the task of generating standalone Python functions from docstrings,  and evaluate the correctness of code samples automatica

页面图：`slides/p031.png`（本地）｜飞书图文版 P031

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P032 — (1) Code similarity doesn’t really matter… · HumanEval problems are easy to medium diﬃculty

> 讲义文字（节选）：CS329Z: Engineering AI Agents (1) Code similarity doesn’t really matter… HumanEval problems are easy to medium diﬃculty technical interview questions.

页面图：`slides/p032.png`（本地）｜飞书图文版 P032

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P033 — (1) Code similarity doesn’t really matter… · Given the same task, coding agents don’t consi

> 讲义文字（节选）：CS329Z: Engineering AI Agents (1) Code similarity doesn’t really matter… Given the same task, coding agents don’t consistently write the same solution.

页面图：`slides/p033.png`（本地）｜飞书图文版 P033

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P034 — Observation 2: Coding is interactive.

> 讲义文字（节选）：CS329Z: Engineering AI Agents Observation 2: Coding is interactive. Humans tackle code as a write → execute → revise loop. We should similarly evaluate LMs in a multi-turn loop w/  execution feedback.

页面图：`slides/p034.png`（本地）｜飞书图文版 P034

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P035 — (2) Coding is interactive.

> 讲义文字（节选）：CS329Z: Engineering AI Agents (2) Coding is interactive. HumanEval, APPS, MBPP all evaluate models on function-completion style tasks. APPS (Hendrycks et al. 2021)

页面图：`slides/p035.png`（本地）｜飞书图文版 P035

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P036 — (2) Coding is interactive.

> 讲义文字（节选）：CS329Z: Engineering AI Agents (2) Coding is interactive. Instead of asking for a direct generation of the answer, let’s apply the ReAct  paradigm and give LM’s a terminal environment to reﬁne their answers.

页面图：`slides/p036.png`（本地）｜飞书图文版 P036

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P037 — Humans write code in a fundamentally interactive manner and rely on constant

> 讲义文字（节选）：CS329Z: Engineering AI Agents Humans write code in a fundamentally interactive manner and rely on constant execution feedback to correct errors, resolve ambiguities, and decompose tasks.  While LLMs have recently exhibited promising coding capabilities, current coding  benchmarks mostly consider a s

页面图：`slides/p037.png`（本地）｜飞书图文版 P037

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P038 — Instead of asking for a direct generation of the answer, let’s apply the ReAct

> 讲义文字（节选）：CS329Z: Engineering AI Agents Instead of asking for a direct generation of the answer, let’s apply the ReAct  paradigm and give LM’s a terminal environment to reﬁne their answers. (2) Coding is interactive.

页面图：`slides/p038.png`（本地）｜飞书图文版 P038

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P039 — Instead of asking for a direct generation of the answer, let’s apply the ReAct

> 讲义文字（节选）：CS329Z: Engineering AI Agents Instead of asking for a direct generation of the answer, let’s apply the ReAct  paradigm and give LM’s a terminal environment to reﬁne their answers. (2) Coding is interactive.

页面图：`slides/p039.png`（本地）｜飞书图文版 P039

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P040 — Models unilaterally perform better on all tasks when given an opportunity to write

> 讲义文字（节选）：CS329Z: Engineering AI Agents Models unilaterally perform better on all tasks when given an opportunity to write  and debug their answers via the terminal. (2) Coding is interactive.

页面图：`slides/p040.png`（本地）｜飞书图文版 P040

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P041 — Models unilaterally perform better on all tasks when given an opportunity to write

> 讲义文字（节选）：CS329Z: Engineering AI Agents Models unilaterally perform better on all tasks when given an opportunity to write  and debug their answers via the terminal. (2) Coding is interactive.

页面图：`slides/p041.png`（本地）｜飞书图文版 P041

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P042 — Observation 3: Existing problems don’t really reﬂect

> 讲义文字（节选）：CS329Z: Engineering AI Agents Observation 3: Existing problems don’t really reﬂect  meaningful, real-world SWE.

页面图：`slides/p042.png`（本地）｜飞书图文版 P042

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P043 — … ok technically HumanEval reﬂects the interview stage of real world coding.

> 讲义文字（节选）：CS329Z: Engineering AI Agents … ok technically HumanEval reﬂects the interview stage of real world coding. (3) Real coding tasks are way harder

页面图：`slides/p043.png`（本地）｜飞书图文版 P043

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P044 — So what does real software work look like? Let’s look at a codebase:

> 讲义文字（节选）：CS329Z: Engineering AI Agents So what does real software work look like? Let’s look at a codebase: (3) Real coding tasks are way harder ● Large API of features ● Complex dependency graph ● Extensive documentation ● Many maintainers, many more users What are the challenges? ● Loooooong Context ● Iden

页面图：`slides/p044.png`（本地）｜飞书图文版 P044

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P045 — So what does real software work look like? A case study of OSS development:

> 讲义文字（节选）：CS329Z: Engineering AI Agents So what does real software work look like? A case study of OSS development: (3) Real coding tasks are way harder

页面图：`slides/p045.png`（本地）｜飞书图文版 P045

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P046 — Could we try converting these issue-PR pairs into a coding task? · (3) Real coding tasks are way harder

> 讲义文字（节选）：CS329Z: Engineering AI Agents Could we try converting these issue-PR pairs into a coding task? (3) Real coding tasks are way harder [Jimenez et al., 2023]

页面图：`slides/p046.png`（本地）｜飞书图文版 P046

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P047 — Could we try converting these issue-PR pairs into a coding task? · (3) Real coding tasks are way harder

> 讲义文字（节选）：CS329Z: Engineering AI Agents Could we try converting these issue-PR pairs into a coding task? (3) Real coding tasks are way harder

页面图：`slides/p047.png`（本地）｜飞书图文版 P047

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P048 — Could we try converting these issue-PR pairs into a coding task? · (3) Real coding tasks are way harder

> 讲义文字（节选）：CS329Z: Engineering AI Agents Could we try converting these issue-PR pairs into a coding task? (3) Real coding tasks are way harder

页面图：`slides/p048.png`（本地）｜飞书图文版 P048

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P049 — Models really struggle at this task.

> 讲义文字（节选）：CS329Z: Engineering AI Agents Models really struggle at this task. (3) Real coding tasks are way harder

页面图：`slides/p049.png`（本地）｜飞书图文版 P049

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P050 — Evaluation Pt. 1 Summary

> 讲义文字（节选）：CS329Z: Engineering AI Agents Evaluation Pt. 1 Summary Where we started (2020) ● Models directly generate a program from a natural language prompt. ● We evaluate them on the semantic similarity between outputs and references. Where we got to (2024) ● Models write and develop their solutions inside a

页面图：`slides/p050.png`（本地）｜飞书图文版 P050

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P051 — LMs that Code: Agents

> 讲义文字（节选）：CS329Z: Engineering AI Agents LMs that Code: Agents

页面图：`slides/p051.png`（本地）｜飞书图文版 P051

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P052 — Agents · Where we started (2020)

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agents Where we started (2020) ● Models directly generate a program from a natural language prompt. ● We evaluate them on the semantic similarity between outputs and references. Where we got to (2024) ● Models write and develop their solutions inside a terminal environm

页面图：`slides/p052.png`（本地）｜飞书图文版 P052

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P053 — Agents · SWE-bench’s initial baselines were a RAG based

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agents SWE-bench’s initial baselines were a RAG based system. Given an issue, use a  spare retriever to identify relevant ﬁles, then have the model modify selected ﬁles. CodeLlama-Python 7/13b Llama 2 ﬁne-tuned on Code  and Python SWE-bench-train ●37 repositories ●19000

页面图：`slides/p053.png`（本地）｜飞书图文版 P053

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P054 — Agents · Why can’t we just plug GPT-4 into the terminal

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agents Why can’t we just plug GPT-4 into the terminal? Simplest approach: 1. LM provides bash actions 2. Standard output given back to LM. But LMs struggle to make sense of raw  terminal output. Humans rely tools like bash, VSCode,  and vim to build software But, LMs ca

页面图：`slides/p054.png`（本地）｜飞书图文版 P054

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P055 — Agents · LMs diﬀer from humans and software users

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agents LMs diﬀer from humans and software users ● Take discrete steps in the environment ● Sensitive to noisy input ● Can’t rely on GUIs / visual information ● BUT, they could beneﬁt from many of the  features that humans do

页面图：`slides/p055.png`（本地）｜飞书图文版 P055

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P056 — Agents · Introducing SWE-agent: Let’s take the ReAct-ba

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agents Introducing SWE-agent: Let’s take the ReAct-based loop for coding introduced by  InterCode, and apply it to SWE-bench! [Yang et al., 2024]

页面图：`slides/p056.png`（本地）｜飞书图文版 P056

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P057 — Agents · “Agent Computer Interface”, “Harness”, “Scaﬀol

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agents “Agent Computer Interface”, “Harness”, “Scaﬀold”, “Agent” ⇐ These terms refer to  same thing, an interface facilitating how LMs interact with a terminal environment. [Yang et al., 2024]

页面图：`slides/p057.png`（本地）｜飞书图文版 P057

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P058 — Agents · Why didn’t vanilla InterCode (models give bash

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agents Why didn’t vanilla InterCode (models give bash ⇒ get standard output) just work?

页面图：`slides/p058.png`（本地）｜飞书图文版 P058

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P059 — Agents · Why didn’t vanilla InterCode (models give bash

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agents Why didn’t vanilla InterCode (models give bash ⇒ get standard output) just work?

页面图：`slides/p059.png`（本地）｜飞书图文版 P059

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P060 — Agents · LMs (Claude 3 Opus, GPT 4-Turbo)

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agents LMs (Claude 3 Opus, GPT 4-Turbo)  often exhibit “cascading” failures. Early investigations around context  management as an intervention to  prevent such error modes. Removing errant actions from the  history seemed to help model  performance.

页面图：`slides/p060.png`（本地）｜飞书图文版 P060

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P061 — Agents · Performance improvements echo the boosts that 

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agents Performance improvements echo the boosts that InterCode surfaced for models.

页面图：`slides/p061.png`（本地）｜飞书图文版 P061

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P062 — Agents · You can ablate the eﬀects of diﬀerence harness

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agents You can ablate the eﬀects of diﬀerence harness design choices.

页面图：`slides/p062.png`（本地）｜飞书图文版 P062

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P063 — Agents · Analyzing agent trajectories surfaces interest

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agents Analyzing agent trajectories surfaces interesting ﬁndings about model behavior.

页面图：`slides/p063.png`（本地）｜飞书图文版 P063

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P064 — Agents · [2024 - now] An explosion of scaﬀold innovatio

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agents [2024 - now] An explosion of scaﬀold innovations soon followed. Scaﬀolds showed  better performance, more cost eﬃcient, more advanced tools. LLMStats

页面图：`slides/p064.png`（本地）｜飞书图文版 P064

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P065 — In 2024 - early 2025, researchers continue to pursue both

> 讲义文字（节选）：CS329Z: Engineering AI Agents In 2024 - early 2025, researchers continue to pursue both  agent-based and workﬂow-based systems. By mid 2025, essentially all AI coding systems are agent based.

页面图：`slides/p065.png`（本地）｜飞书图文版 P065

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P066 — Agents · AutoCodeRover (Zhang et al. 2024), remains a m

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agents AutoCodeRover (Zhang et al. 2024), remains a more RAG oriented approach, but  heavily constrains the search

页面图：`slides/p066.png`（本地）｜飞书图文版 P066

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P067 — Agents · OpenHands (Wang et al. 2024) is SWE-agent-esqu

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agents OpenHands (Wang et al. 2024) is SWE-agent-esque, with a thorough study of a  broader toolkit + more expansive evaluation. Coding agents = general agents?

页面图：`slides/p067.png`（本地）｜飞书图文版 P067

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P068 — Agents · Agentless (Xia et al. 2024): Where SWE-agent l

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agents Agentless (Xia et al. 2024): Where SWE-agent lets the model decide every step,  Agentless removes the decisions entirely (localize → repair → validate) and stays  competitive at a fraction of the cost.

页面图：`slides/p068.png`（本地）｜飞书图文版 P068

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P069 — Agents · SWE-search (Antoniades et al. 2024): Where SWE

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agents SWE-search (Antoniades et al. 2024): Where SWE-agent commits to a single  trajectory, SWE-Search explores many with tree search and backtracks from dead  ends, spending more compute at test time for better results.

页面图：`slides/p069.png`（本地）｜飞书图文版 P069

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P070 — Agents · mini-SWE-agent (Lieret et al. 2025): Where SWE

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agents mini-SWE-agent (Lieret et al. 2025): Where SWE-agent argued that LMs need a  custom interface, mini-SWE-agent shows that once models are strong enough,  about 100 lines of bash-only scaﬀold is enough. Back to InterCode!

页面图：`slides/p070.png`（本地）｜飞书图文版 P070

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P071 — Agents · live-SWE-agent (Xia et al. 2025), built on top

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agents live-SWE-agent (Xia et al. 2025), built on top of mini-SWE-agent, shows that models  can even start synthesizing their own tools on the ﬂy.

页面图：`slides/p071.png`（本地）｜飞书图文版 P071

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P072 — Agents · [2024 - now] SWE-bench gains correlated with i

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agents [2024 - now] SWE-bench gains correlated with improved model capabilities.  Companies emerged focusing on building strong scaﬀolds for agent capabilities

页面图：`slides/p072.png`（本地）｜飞书图文版 P072

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P073 — Agents · Where we started (2024)

> 讲义文字（节选）：CS329Z: Engineering AI Agents Agents Where we started (2024) ● Agent systems were still fairly workﬂow-oriented (RAG) Where we got to (2025) ● Agentic systems are heavily ReAct oriented - the LM is in the driver seat ● As models become more capable, they need less babysitting (prompts, tools) A co-e

页面图：`slides/p073.png`（本地）｜飞书图文版 P073

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P074 — LMs that Code: Evaluation Pt. 2

> 讲义文字（节选）：CS329Z: Engineering AI Agents LMs that Code: Evaluation Pt. 2

页面图：`slides/p074.png`（本地）｜飞书图文版 P074

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P075 — Evaluation Pt. 2 · Evaluations and model capabilities have become

> 讲义文字（节选）：CS329Z: Engineering AI Agents Evaluation Pt. 2 Evaluations and model capabilities have become symbiotic: 1. Evaluations identify realistic, diﬃcult tasks that existing models struggle with. 2. Create tasks with environments resembling these evaluations at scale. 3. Post-train LMs on these tasks. 4. 

页面图：`slides/p075.png`（本地）｜飞书图文版 P075

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P076 — Evaluation Pt. 2

> 讲义文字（节选）：CS329Z: Engineering AI Agents Evaluation Pt. 2

页面图：`slides/p076.png`（本地）｜飞书图文版 P076

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P077 — Evaluation Pt. 2 · SWE-bench follow ups expanded language, reposi

> 讲义文字（节选）：CS329Z: Engineering AI Agents Evaluation Pt. 2 SWE-bench follow ups expanded language, repository, functionality coverage.

页面图：`slides/p077.png`（本地）｜飞书图文版 P077

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P078 — Evaluation Pt. 2 · Can we go beyond just editing GitHub repositor

> 讲义文字（节选）：CS329Z: Engineering AI Agents Evaluation Pt. 2 Can we go beyond just editing GitHub repositories? Terminal-bench introduces  task potpourri style evaluations: sets of 70-100 hand-curated + reviewed tasks.

页面图：`slides/p078.png`（本地）｜飞书图文版 P078

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P079 — Evaluation Pt. 2 · MLE-bench, PaperBench, and PostTrainBench repr

> 讲义文字（节选）：CS329Z: Engineering AI Agents Evaluation Pt. 2 MLE-bench, PaperBench, and PostTrainBench represent another direction of  benchmarks that have examined models’ ability to train models. [Chan et al. 2024]; [Starace et al. 2025]; [Rank et al. 2026]

页面图：`slides/p079.png`（本地）｜飞书图文版 P079

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P080 — Evaluation Pt. 2 · Commit0, NL2Repo, and ProgramBench test writin

> 讲义文字（节选）：CS329Z: Engineering AI Agents Evaluation Pt. 2 Commit0, NL2Repo, and ProgramBench test writing a codebase from scratch. [Zhao et al., 2024] ^ [Yang et  al., 2026] ⇐ [Ding et  al., 2025]

页面图：`slides/p080.png`（本地）｜飞书图文版 P080

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P081 — Evaluation Pt. 2 · CyBench, CyberGym focuses on cybersecurity tas

> 讲义文字（节选）：CS329Z: Engineering AI Agents Evaluation Pt. 2 CyBench, CyberGym focuses on cybersecurity tasks, such as capture-the-ﬂag. [Zhang et al., 2025] [Wang et al., 2025]

页面图：`slides/p081.png`（本地）｜飞书图文版 P081

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P082 — Evaluation Pt. 2 · SWE-sweep, SWEeper-bench puts the burden of ﬁn

> 讲义文字（节选）：CS329Z: Engineering AI Agents Evaluation Pt. 2 SWE-sweep, SWEeper-bench puts the burden of ﬁnding bugs to ﬁx on the model.

页面图：`slides/p082.png`（本地）｜飞书图文版 P082

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P083 — Summary

> 讲义文字（节选）：CS329Z: Engineering AI Agents Summary

页面图：`slides/p083.png`（本地）｜飞书图文版 P083

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P084 — Summary

> 讲义文字（节选）：CS329Z: Engineering AI Agents Summary ● Early automatic programming systems were symbolic. ● Early neural approaches were inspired heavily by mid 2010s LM research. ● HumanEval introduced execution as a core evaluation principle. ● Intercode, SWE-bench series, SWE-agent introduced agentic coding. ● 

页面图：`slides/p084.png`（本地）｜飞书图文版 P084

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。
