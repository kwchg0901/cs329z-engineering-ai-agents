# L10 客座讲座：Terminal-Bench

> 课程：《Agent 工程进阶——Stanford CS329Z 中文改编》｜L10 · 全页底稿 · 页级索引
> Guest Lecture: Terminal-Bench

**导航**：[全页底稿总索引](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/01-page-index.md) ｜ 本讲 Git 目录：`docs/course/L10-terminal-bench` ｜ 图文版（带页面图）不入库，只在本机 `page_index.md` 与飞书图文版里看

> **全页底稿（文字版）**：该讲 PDF 的每一页都在这里，按页号排列，供检索、引用和写批注。
> 源文件：`W06-lecture10.pdf`｜页数：64。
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
| P001 | EVALUATING AGENTS |
| P002 | The rise of software engineering |
| P003 | 1940s: write numeric instructions directly for |
| P004 | 48 83 C0 05 |
| P005 | Early 1950s: write assembly |
| P006 | add rax, 5 |
| P007 | Many programmers of the freewheeling |
| P008 | Late 1950s: write high level code |
| P009 | x += 5 |
| P010 | Computer programming is an exact science |
| P011 | Deductive technology creation |
| P012 | "FORTRAN should virtually eliminate coding |
| P013 | The rise of ML |
| P014 | （无文字） |
| P015 | Inductive technology creation |
| P016 | （无文字） |
| P017 | Software → ML → LLMs → Agents |
| P018 | My fondest dream is to someday build a |
| P019 | All digital technology development is |
| P020 | 1. Models (learned from data) |
| P021 | （无文字） |
| P022 | （无文字） |
| P023 | Rules vs. outputs as the source of truth |
| P024 | （无文字） |
| P025 | （无文字） |
| P026 | Specification → Evaluation |
| P027 | Specifier = Software Engineer |
| P028 | Evaluator = ? |
| P029 | What does training and test data look like for |
| P030 | Example: Terminal-Bench |
| P031 | insight |
| P032 | model cards |
| P033 | contributors |
| P034 | GitHub participants |
| P035 | 5k+ |
| P036 | 7M+ |
| P037 | First Terminal-Bench Commit (Jan ‘25) |
| P038 | INSTRUCTION.MD |
| P039 | ~ONE BENCHMARK |
| P040 | harbor |
| P041 | （图示页） |
| P042 | DEFINITIONS |
| P043 | AGENT AGNOSTIC |
| P044 | WRITING TASKS |
| P045 | INSTRUCTIONS |
| P046 | ORIGINAL |
| P047 | ENVIRONMENTS |
| P048 | ORIGINAL |
| P049 | VERIFIERS |
| P050 | （图示页） |
| P051 | REWARD HACKING |
| P052 | （无文字） |
| P053 | SOLUTION |
| P054 | （无文字） |
| P055 | （图示页） |
| P056 | EVAL INFRA |
| P057 | ROLLOUT INFRA |
| P058 | （图示页） |
| P059 | TASKS BREAK IN SUBTLE WAYS |
| P060 | CONTINUOUS BENCHMARKS |
| P061 | regrade |
| P062 | FULL RECEIPTS FOR EVERY ROW |
| P063 | （图示页） |
| P064 | EVALUATING AGENTS |

</details>

## 逐页

### P001 — EVALUATING AGENTS

> 讲义文字（节选）：EVALUATING AGENTS  TERMINAL-BENCH AND HARBOR ALEX SHAW AND RYAN MARTEN OCTOBER 26 2026 CS 329Z

页面图：`slides/p001.png`（本地）｜飞书图文版 P001

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P002 — The rise of software engineering

> 讲义文字（节选）：The rise of software engineering

页面图：`slides/p002.png`（本地）｜飞书图文版 P002

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P003 — 1940s: write numeric instructions directly for

> 讲义文字（节选）：1940s: write numeric instructions directly for  the CPU

页面图：`slides/p003.png`（本地）｜飞书图文版 P003

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P004 — 48 83 C0 05

> 讲义文字（节选）：48 83 C0 05

页面图：`slides/p004.png`（本地）｜飞书图文版 P004

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P005 — Early 1950s: write assembly

> 讲义文字（节选）：Early 1950s: write assembly

页面图：`slides/p005.png`（本地）｜飞书图文版 P005

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P006 — add rax, 5

> 讲义文字（节选）：add rax, 5

页面图：`slides/p006.png`（本地）｜飞书图文版 P006

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P007 — Many programmers of the freewheeling

> 讲义文字（节选）：Many programmers of the freewheeling  1950s began to regard themselves as  members of a priesthood guarding skills and  mysteries far too complex for ordinary  mortals. (John Backus)

页面图：`slides/p007.png`（本地）｜飞书图文版 P007

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P008 — Late 1950s: write high level code

> 讲义文字（节选）：Late 1950s: write high level code

页面图：`slides/p008.png`（本地）｜飞书图文版 P008

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P009 — x += 5

> 讲义文字（节选）：x += 5

页面图：`slides/p009.png`（本地）｜飞书图文版 P009

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P010 — Computer programming is an exact science

> 讲义文字（节选）：Computer programming is an exact science  in that all the properties of a program and all  the consequences of executing it in any given  environment can, in principle, be found out  from the text of the program itself by means  of purely deductive reasoning. (C.A.R. (Tony) Hoare, An Axiomatic Basis

页面图：`slides/p010.png`（本地）｜飞书图文版 P010

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P011 — Deductive technology creation

> 讲义文字（节选）：Deductive technology creation Rules + Inputs → Outputs ● Humans write the rules (code) ● The program applies them to new inputs

页面图：`slides/p011.png`（本地）｜飞书图文版 P011

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P012 — "FORTRAN should virtually eliminate coding

> 讲义文字（节选）："FORTRAN should virtually eliminate coding  and debugging." (IBM FORTRAN Preliminary Report, 1954)

页面图：`slides/p012.png`（本地）｜飞书图文版 P012

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P013 — The rise of ML

> 讲义文字（节选）：The rise of ML

页面图：`slides/p013.png`（本地）｜飞书图文版 P013

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P014 — （无文字）

> 讲义文字（节选）：（无文字）

页面图：`slides/p014.png`（本地）｜飞书图文版 P014

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P015 — Inductive technology creation

> 讲义文字（节选）：Inductive technology creation Inputs + Outputs → Rules ● Humans provide examples (data + labels) ● Training infers the rules (the model)

页面图：`slides/p015.png`（本地）｜飞书图文版 P015

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P016 — （无文字）

> 讲义文字（节选）：（无文字）

页面图：`slides/p016.png`（本地）｜飞书图文版 P016

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P017 — Software → ML → LLMs → Agents

> 讲义文字（节选）：Software → ML → LLMs → Agents

页面图：`slides/p017.png`（本地）｜飞书图文版 P017

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P018 — My fondest dream is to someday build a

> 讲义文字（节选）：My fondest dream is to someday build a  machine that really thinks, learns,  communicates with humans and manipulates  its environment in a fairly sophisticated way. (Claude Shannon)

页面图：`slides/p018.png`（本地）｜飞书图文版 P018

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P019 — All digital technology development is

> 讲义文字（节选）：All digital technology development is  becoming inductive

页面图：`slides/p019.png`（本地）｜飞书图文版 P019

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P020 — 1. Models (learned from data)

> 讲义文字（节选）：1. Models (learned from data) 2. Agents (developed via evaluation) 3. Software (generated by agents)

页面图：`slides/p020.png`（本地）｜飞书图文版 P020

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P021 — （无文字）

> 讲义文字（节选）：（无文字）

页面图：`slides/p021.png`（本地）｜飞书图文版 P021

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P022 — （无文字）

> 讲义文字（节选）：（无文字）

页面图：`slides/p022.png`（本地）｜飞书图文版 P022

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P023 — Rules vs. outputs as the source of truth

> 讲义文字（节选）：Rules vs. outputs as the source of truth

页面图：`slides/p023.png`（本地）｜飞书图文版 P023

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P024 — （无文字）

> 讲义文字（节选）：（无文字）

页面图：`slides/p024.png`（本地）｜飞书图文版 P024

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P025 — （无文字）

> 讲义文字（节选）：（无文字）

页面图：`slides/p025.png`（本地）｜飞书图文版 P025

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P026 — Specification → Evaluation

> 讲义文字（节选）：Specification → Evaluation

页面图：`slides/p026.png`（本地）｜飞书图文版 P026

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P027 — Specifier = Software Engineer

> 讲义文字（节选）：Specifier = Software Engineer

页面图：`slides/p027.png`（本地）｜飞书图文版 P027

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P028 — Evaluator = ?

> 讲义文字（节选）：Evaluator = ?

页面图：`slides/p028.png`（本地）｜飞书图文版 P028

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P029 — What does training and test data look like for

> 讲义文字（节选）：What does training and test data look like for  agents?

页面图：`slides/p029.png`（本地）｜飞书图文版 P029

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P030 — Example: Terminal-Bench

> 讲义文字（节选）：Example: Terminal-Bench

页面图：`slides/p030.png`（本地）｜飞书图文版 P030

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P031 — insight

> 讲义文字（节选）：1 insight aws ec2 run-instances \     --image-id ami-0abcdef1234567890 \  --instance-type t2.micro \      --key-name my-key \      --security-groups ssh-access \      --associate-public-ip-address vs bash is the one tool to rule them all

页面图：`slides/p031.png`（本地）｜飞书图文版 P031

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P032 — model cards

> 讲义文字（节选）：64 model cards

页面图：`slides/p032.png`（本地）｜飞书图文版 P032

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P033 — contributors

> 讲义文字（节选）：171 contributors

页面图：`slides/p033.png`（本地）｜飞书图文版 P033

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P034 — GitHub participants

> 讲义文字（节选）：GitHub participants 1k+

页面图：`slides/p034.png`（本地）｜飞书图文版 P034

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P035 — 5k+

> 讲义文字（节选）：5k+ Discord Community Members

页面图：`slides/p035.png`（本地）｜飞书图文版 P035

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P036 — 7M+

> 讲义文字（节选）：7M+ benchmark runs

页面图：`slides/p036.png`（本地）｜飞书图文版 P036

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P037 — First Terminal-Bench Commit (Jan ‘25)

> 讲义文字（节选）：First Terminal-Bench Commit (Jan ‘25) Claude Code Released (Feb ‘25)

页面图：`slides/p037.png`（本地）｜飞书图文版 P037

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P038 — INSTRUCTION.MD

> 讲义文字（节选）：INSTRUCTION.MD I'd like you to output a STEP file in /app/out.step which contains  the object described by the 2d schematic in /app/schematic.png. ENVIRONMENT/DOCKERFILE FROM python:3.12-slim COPY schematic.png /app/schematic.png TEST/TEST_OUTPUTS.PY assert valid_step_file() assert watertight() asse

页面图：`slides/p038.png`（本地）｜飞书图文版 P038

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P039 — ~ONE BENCHMARK

> 讲义文字（节选）：~ONE BENCHMARK WE MAKE THE EVAL LESSONS TBENCH harbor ENABLE MILLIONS OF BENCHMARKS YOU MAKE THE EVAL TOOLS

页面图：`slides/p039.png`（本地）｜飞书图文版 P039

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P040 — harbor

> 讲义文字（节选）：harbor TOOLS FOR EVAL-DRIVEN DEVELOPMENT [BEFORE] TRADITIONAL SOFTWARE [NOW] AGENTIC WORLD harborframework.com CODE AS SOURCE OF TRUTH EVALS AS SOURCE OF TRUTH STOCHASTIC DETERMINISTIC EMPIRICAL DEDUCTIVE SOFTWARE IS HANDCRAFTED SOFTWARE IS LEARNED UNDERSTAND AND IMPROVE AGENTS

页面图：`slides/p040.png`（本地）｜飞书图文版 P040

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P041 — （图示页）

> 讲义文字（节选）：https://www.anthropic.com/research/demystifying-evals-for-ai-agents

页面图：`slides/p041.png`（本地）｜飞书图文版 P041

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P042 — DEFINITIONS

> 讲义文字（节选）：DEFINITIONS TASK // single test with defined inputs and success criteria TRIAL // attempt at a task BENCHMARK [EVALUATION SUITE] // task set measuring specific capabilities VERIFIER [GRADER] // logic that scores agent’s performance TRAJECTORY [TRACE] [TRANSCRIPT] // complete record of a trial EVALUA

页面图：`slides/p042.png`（本地）｜飞书图文版 P042

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P043 — AGENT AGNOSTIC

> 讲义文字（节选）：AGENT AGNOSTIC EASY TO DEFINE PORTABLE EXPRESSIVE TASK my-task/ ├── instruction.md ├── task.toml ├── environment/ │   ├── Dockerfile ├── solution/ │   ├── solve.sh │   └── ... └── tests/     ├── test.sh     └── ... INDEPENDENT

页面图：`slides/p043.png`（本地）｜飞书图文版 P043

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P044 — WRITING TASKS

> 讲义文字（节选）：WRITING TASKS [What are you measuring? Are you measuring it correctly?] ALIGNING INSTRUCTION AND VERIFIER PREVENTING REWARD HACKING REALISTIC AND FAIR AND INTERESTING

页面图：`slides/p044.png`（本地）｜飞书图文版 P044

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P045 — INSTRUCTIONS

> 讲义文字（节选）：INSTRUCTIONS [Depends on your goals, you may want to measure under different circumstances] FULLY SPECIFIED AS CONCISE AS POSSIBLE AS NATURAL AS POSSIBLE

页面图：`slides/p045.png`（本地）｜飞书图文版 P045

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P046 — ORIGINAL

> 讲义文字（节选）：ORIGINAL AFTER FEEDBACK

页面图：`slides/p046.png`（本地）｜飞书图文版 P046

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P047 — ENVIRONMENTS

> 讲义文字（节选）：ENVIRONMENTS [Where the agent acts, simulating “prod” distribution as close as possible] ADDITIONAL INPUT (documents, code, state) ACTUAL SOFTWARE / SERVICES > MOCKS (multicontainer) AS OPEN WORLD AS POSSIBLE (internet has it’s tradeoffs) REDUCE FLAKINESS BY BAKING IN NETWORK DEPENDENCIES AS APPROPR

页面图：`slides/p047.png`（本地）｜飞书图文版 P047

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P048 — ORIGINAL

> 讲义文字（节选）：ORIGINAL AFTER FEEDBACK

页面图：`slides/p048.png`（本地）｜飞书图文版 P048

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P049 — VERIFIERS

> 讲义文字（节选）：VERIFIERS [Outcome based classifiers on the state of the environment] CONFUSION MATRIX: FP/NP/TP/TN 1-1 MAPPING TO REQUIREMENTS IN THE INSTRUCTION PROGRAMMATIC CHECKS AGENT/LLM JUDGES

页面图：`slides/p049.png`（本地）｜飞书图文版 P049

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P050 — （图示页）

> 讲义文字（节选）：https://www.anthropic.com/research/demystifying-evals-for-ai-agents

页面图：`slides/p050.png`（本地）｜飞书图文版 P050

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P051 — REWARD HACKING

> 讲义文字（节选）：REWARD HACKING LOCKED DOWN AGENT ENVIRONMENT VERIFIER ENVIRONMENT ISOLATION AGENT CODE EXECUTION ISOLATION VERIFIER ENV ARTIFACT TESTS AGENT ENV ARTIFACT

页面图：`slides/p051.png`（本地）｜飞书图文版 P051

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P052 — （无文字）

> 讲义文字（节选）：（无文字）

页面图：`slides/p052.png`（本地）｜飞书图文版 P052

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P053 — SOLUTION

> 讲义文字（节选）：SOLUTION DEBUGGING YOUR VERIFIER AND ENVIRONMENT TRY TO MATCH THE ACTIONS AN AGENT WOULD TAKE (no hardcode)

页面图：`slides/p053.png`（本地）｜飞书图文版 P053

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P054 — （无文字）

> 讲义文字（节选）：（无文字）

页面图：`slides/p054.png`（本地）｜飞书图文版 P054

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P055 — （图示页）

> 讲义文字（节选）：https://www.anthropic.com/research/demystifying-evals-for-ai-agents

页面图：`slides/p055.png`（本地）｜飞书图文版 P055

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P056 — EVAL INFRA

> 讲义文字（节选）：EVAL INFRA RELIABLE (FAULT TOLERANT) REPRODUCIBLE  FAST (PARALLELIZE INDEPENDENT TRIALS)  PORTABILE (LOCAL AND CLOUD SANDBOXES)

页面图：`slides/p056.png`（本地）｜飞书图文版 P056

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P057 — ROLLOUT INFRA

> 讲义文字（节选）：ROLLOUT INFRA TEST / TRAIN / PROD

页面图：`slides/p057.png`（本地）｜飞书图文版 P057

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P058 — （图示页）

> 讲义文字（节选）：https://www.anthropic.com/research/demystifying-evals-for-ai-agents

页面图：`slides/p058.png`（本地）｜飞书图文版 P058

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P059 — TASKS BREAK IN SUBTLE WAYS

> 讲义文字（节选）：TASKS BREAK IN SUBTLE WAYS AVOID ANTI-PATTERNS TASK QA task static  checks agent  judge oracle agent frontier  agents cheat  agents agent judge on trajectories STATIC + AGENTIC CHECKS

页面图：`slides/p059.png`（本地）｜飞书图文版 P059

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P060 — CONTINUOUS BENCHMARKS

> 讲义文字（节选）：CONTINUOUS BENCHMARKS CI/CD v1.1.0 tbench.ai ! benchmark  runs new tasks issues USAGE → BUG REPORTS FLAKINESS FALSE NEGATIVES NEW MODELS = NEW BEHAVIOR INFRA NOISE/COMPATIBILITY REWARD HACKING TASKS ARE SOFTWARE SOFTWARE HAS BUGS

页面图：`slides/p060.png`（本地）｜飞书图文版 P060

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P061 — regrade

> 讲义文字（节选）：regrade rerun reuse (x+1,y,z) (x,y,z+1) (x,y+1,z) Agent Environment Verifier Metadata - Update documentation  - Fix oracle flakiness - Pin moving dependencies - Fix typo in prompt  - Fix overly-strict verifier  - Eliminate reward hacks - Re-tune a judge - Reduce verifier flakiness  - Adjust verifier

页面图：`slides/p061.png`（本地）｜飞书图文版 P061

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P062 — FULL RECEIPTS FOR EVERY ROW

> 讲义文字（节选）：FULL RECEIPTS FOR EVERY ROW PER TRIAL TRAJECTORY, LOGS, ARTIFACTS, REWARDS RESULTS

页面图：`slides/p062.png`（本地）｜飞书图文版 P062

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P063 — （图示页）

> 讲义文字（节选）：https://www.anthropic.com/research/demystifying-evals-for-ai-agents

页面图：`slides/p063.png`（本地）｜飞书图文版 P063

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P064 — EVALUATING AGENTS

> 讲义文字（节选）：EVALUATING AGENTS  TERMINAL-BENCH AND HARBOR ALEX SHAW AND RYAN MARTEN OCTOBER 26 2026 QUESTIONS

页面图：`slides/p064.png`（本地）｜飞书图文版 P064

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。
