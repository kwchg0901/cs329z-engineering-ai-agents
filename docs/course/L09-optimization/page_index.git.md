# L09 优化

> 课程：《Agent 工程进阶——Stanford CS329Z 中文改编》｜L09 · 全页底稿 · 页级索引
> Optimization

**导航**：[全页底稿总索引](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/01-page-index.md) ｜ 本讲 Git 目录：`docs/course/L09-optimization` ｜ 图文版（带页面图）不入库，只在本机 `page_index.md` 与飞书图文版里看

> **全页底稿（文字版）**：该讲 PDF 的每一页都在这里，按页号排列，供检索、引用和写批注。
> 源文件：`W05-lecture09.pdf`｜页数：125。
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
| P001 | Optimization |
| P002 | Guest Lecture next Monday! |
| P003 | Quick Poll: Which Prompt is best for PaLM 2-L-IT |
| P004 | Optimization enables us to specify |
| P005 | Learning Objectives |
| P006 | Lecture Overview |
| P007 | Conditions for Optimization |
| P008 | Three Pillars of AI Systems |
| P009 | Is (Context) Optimization Necessary? |
| P010 | When to Optimize |
| P011 | Benefits of Optimization |
| P012 | Context Optimization |
| P013 | Fewshot Optimization |
| P014 | Fewshot Prompting |
| P015 | Fantastically Ordered Prompts and Where to Find Them [Lu et al., 2022] · Try a bunch of prompt orderings on the trainse |
| P016 | Fantastically Ordered Prompts and Where to Find Them [Lu et al., 2022] · the ending is universally panned |
| P017 | Fantastically Ordered Prompts and Where to Find Them [Lu et al., 2022] · High Local Entropy |
| P018 | Fantastically Ordered Prompts and Where to Find Them [Lu et al., 2022] · Using the probing set and measuring entropy ap |
| P019 | Bootstrap Reasoning |
| P020 | Bootstrap Reasoning: STaR [Zelikman et al., 2022] |
| P021 | Bootstrap Reasoning: DSPy [Khattab et al., 2023] |
| P022 | Bootstrap Reasoning: DSPy [Khattab et al., 2023] |
| P023 | Reflective Optimization |
| P024 | Large Language Models as Optimizers [Yang et al., 2024] |
| P025 | Large Language Models as Optimizers [Yang et al., 2024] |
| P026 | MIPROv2 [Opsahl-Ong et al., 2024] |
| P027 | > Bootstrap Fewshot Generation · We run training examples several times to coll |
| P028 | > Bootstrap Fewshot Generation · def classify_iris(ptl_len, ptl_wid, sep_len, s |
| P029 | > Bootstrap Fewshot Generation · def classify_iris(ptl_len, ptl_wid, sep_len, s |
| P030 | > Bootstrap Fewshot Generation · def classify_iris(ptl_len, ptl_wid, sep_len, s |
| P031 | > Bootstrap Fewshot Generation · def classify_iris(ptl_len, ptl_wid, sep_len, s |
| P032 | > Bootstrap Fewshot Generation · def classify_iris(ptl_len, ptl_wid, sep_len, s |
| P033 | > Bootstrap Fewshot Generation · def classify_iris(ptl_len, ptl_wid, sep_len, s |
| P034 | > Bootstrap Fewshot Generation · petal_length: "1.4", |
| P035 | > Grounded Instruction Proposal with MIPROv2 · We collect several details about your task to  |
| P036 | > Grounded Instruction Proposal with MIPROv2 · 1. Program-Aware Grounding |
| P037 | > Grounded Instruction Proposal with MIPROv2 · 1. Program-Aware Grounding |
| P038 | > Grounded Instruction Proposal with MIPROv2 · 1. Program-Aware Grounding |
| P039 | > Grounded Instruction Proposal with MIPROv2 · 2. Data-Aware Grounding |
| P040 | > Grounded Instruction Proposal with MIPROv2 · 2. Data-Aware Grounding |
| P041 | > Grounded Instruction Proposal with MIPROv2 · def classify_iris(ptl_len, ptl_wid, sep_len, s |
| P042 | > Grounded Instruction Proposal with MIPROv2 · 3. Successful Bootstrapped Program Traces |
| P043 | > Grounded Instruction Proposal with MIPROv2 · 3. Successful Bootstrapped Program Traces |
| P044 | > Grounded Instruction Proposal with MIPROv2 · 4. Prompting Tips |
| P045 | > Grounded Instruction Proposal with MIPROv2 · </> Program Summary |
| P046 | > Grounded Instruction Proposal with MIPROv2 · Instructions |
| P047 | > Grounded Instruction Proposal with MIPROv2 · Instructions |
| P048 | > Optimizing the Combination of Instructions and Demonstrations in · MIPROv2 |
| P049 | > Optimizing the Combination of Instructions and Demonstrations in · MIPROv2 |
| P050 | > Optimizing the Combination of Instructions and Demonstrations in · MIPROv2 |
| P051 | > Optimizing the Combination of Instructions and Demonstrations in · MIPROv2 |
| P052 | > Optimizing the Combination of Instructions and Demonstrations in · MIPROv2 |
| P053 | def classify_iris(ptl_len, ptl_wid, sep_len, sep_wid): |
| P054 | > Optimizing the Combination of Instructions and Demonstrations in · MIPROv2 |
| P055 | def classify_iris(ptl_len, ptl_wid, sep_len, sep_wid): |
| P056 | Update beliefs based on mini batch results |
| P057 | Update beliefs based on mini batch results |
| P058 | Repeat num_batches times, doing a full evaluation every · few iterations |
| P059 | Repeat num_batches times, doing a full evaluation every · few iterations |
| P060 | Repeat num_batches times, doing a full evaluation every · few iterations |
| P061 | Repeat num_batches times, doing a full evaluation every · few iterations |
| P062 | Repeat num_batches times, doing a full evaluation every · few iterations |
| P063 | Example Optimized Module |
| P064 | Feedback Gradients (TextGrad) [Yuksekgonul et al., 2024] |
| P065 | Genetic Pareto Prompt Evolution (GEPA) [Agrawal et al., 2026] |
| P066 | GEPA Example: PAPILLON [Siyan et al., 2025] |
| P067 | GEPA Example |
| P068 | GEPA Results |
| P069 | Context Optimization Summary |
| P070 | Weight Optimization |
| P071 | Supervised Finetuning |
| P072 | Cross Entropy Loss |
| P073 | Recall: |
| P074 | SFT For Agents |
| P075 | Have a teacher |
| P076 | OpenThoughts-Agent [Raoof et al., 2026] · Stay tuned for the Agent Data lectures! |
| P077 | OpenThoughts-Agent [Raoof et al., 2026] · Finetuning on rollouts from a strong teacher h |
| P078 | FireAct [Chen et al., 2023] |
| P079 | FireAct [Chen et al., 2023] |
| P080 | Reinforcement Learning |
| P081 | RL For Agents |
| P082 | External reward |
| P083 | （图示页） |
| P084 | Generate an Output |
| P085 | 1. Four Models to keep in memory! |
| P086 | 1. Four Models to keep in memory! · 2. Two Models to train every step! |
| P087 | 1. Four Models to keep in memory! · 2. Two Models to train every step! |
| P088 | Generate a Group of |
| P089 | 1. Three Models to keep in memory! Also “Reward Model” · doesn’t have to be a model. |
| P090 | 1. Three Models to keep in memory! Also “Reward Model” · doesn’t have to be a model. |
| P091 | 1. Three Models to keep in memory! Also “Reward Model” · doesn’t have to be a model. |
| P092 | Advantage Calculation |
| P093 | Expectation over a prompt pulled from our dataset, and a |
| P094 | Real World Example |
| P095 | GRPO vs PPO for DeepSeekR1 |
| P096 | On-Policy Distillation |
| P097 | It’s handy to get chess coaching on a game you actually |
| P098 | SFT vs RL vs On Policy Distillation |
| P099 | SFT vs RL vs On Policy Distillation |
| P100 | On Policy Distillation Loss |
| P101 | On Policy Distillation Example |
| P102 | Real Model Example |
| P103 | On Policy Distillation Results |
| P104 | Weight Optimization Summary |
| P105 | Optimization with Agents |
| P106 | Self Improvement |
| P107 | Darwin Gödel Machine [Zhang et al., 2026] · Select parents to self-modify proportionally t |
| P108 | Darwin Gödel Machine [Zhang et al., 2026] |
| P109 | Darwin Gödel Machine [Zhang et al., 2026] · Both the self-improvement (parent modifies its |
| P110 | Meta-Harness |
| P111 | Meta-Harness |
| P112 | Auto Research (Optimize Anything) |
| P113 | Auto-Research |
| P114 | Auto-Research Prompt |
| P115 | Auto-Research |
| P116 | Optimization with Agents Summary |
| P117 | Which Strategy to Use |
| P118 | BetterTogether [Soylu et al., 2024] |
| P119 | GEPA [Agrawal et al., 2026] |
| P120 | OpenThoughts-Agent [Raoof et al., 2026] · Weight optimization is more data hungry, but c |
| P121 | Reasons to use context optimization |
| P122 | Reasons to use weight optimization |
| P123 | Summary |
| P124 | Summary |
| P125 | Guest Lecture next Monday! |

</details>

## 逐页

### P001 — Optimization

> 讲义文字（节选）：Optimization Diyi Yang, Michael Ryan, John Yang CS329Z: Engineering AI Agents

页面图：`slides/p001.png`（本地）｜飞书图文版 P001

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P002 — Guest Lecture next Monday!

> 讲义文字（节选）：CS329Z: Engineering AI Agents • Guest Lecture next Monday!  • Homework 2 releases next Monday.  • Homework 1 due next Friday, Midway report is the following week. Announcements

页面图：`slides/p002.png`（本地）｜飞书图文版 P002

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P003 — Quick Poll: Which Prompt is best for PaLM 2-L-IT

> 讲义文字（节选）：CS329Z: Engineering AI Agents Quick Poll: Which Prompt is best for PaLM 2-L-IT A B C [Math Problem]  Let’s think step by step. [Math Problem]  Take a deep breath and work on  this problem step-by-step. [Math Problem]  Let’s combine our numerical  command and clear thinking to quickly and  accurately

页面图：`slides/p003.png`（本地）｜飞书图文版 P003

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P004 — Optimization enables us to specify

> 讲义文字（节选）：CS329Z: Engineering AI Agents Optimization enables us to specify  intent through data and evals and  improve our system.  Today we will break down  common optimization algorithms  and when to use them.

页面图：`slides/p004.png`（本地）｜飞书图文版 P004

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P005 — Learning Objectives

> 讲义文字（节选）：CS329Z: Engineering AI Agents Learning Objectives • Identify when to use optimization for AI systems.  • Describe various common context/weight optimization algorithms.  • Differentiate times to use each optimization strategy.

页面图：`slides/p005.png`（本地）｜飞书图文版 P005

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P006 — Lecture Overview

> 讲义文字（节选）：CS329Z: Engineering AI Agents Lecture Overview • Conditions for Optimization (5 minutes)  • Context Optimization (25 minutes)  • Weight Optimization (25 minutes)  • Optimization with Agents (10 minutes)  • Which Strategy to Use (10 minutes)

页面图：`slides/p006.png`（本地）｜飞书图文版 P006

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P007 — Conditions for Optimization

> 讲义文字（节选）：CS329Z: Engineering AI Agents Conditions for Optimization Conditions Context/Prompt Weights Which to Use? Agents

页面图：`slides/p007.png`（本地）｜飞书图文版 P007

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P008 — Three Pillars of AI Systems

> 讲义文字（节选）：CS329Z: Engineering AI Agents Three Pillars of AI Systems Data • Training Data  • Rollouts  • Demonstrations  • Human Feedback  • … System or  Model • Language Model  • Compound AI  System /  Workflow  • Agentic System  • … Evaluation +  Metric • Pass Rate  • Exact Match  • LLM Judge  • Cost/Latency

页面图：`slides/p008.png`（本地）｜飞书图文版 P008

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P009 — Is (Context) Optimization Necessary?

> 讲义文字（节选）：CS329Z: Engineering AI Agents Is (Context) Optimization Necessary? • Do we really need to fiddle with prompts anymore?  • Aren’t models going to just get better with scale?  • Optimization is useful for LAST MILE adaptation.  • Once we know your exact setting we can adapt to it.  • Models offer a gr

页面图：`slides/p009.png`（本地）｜飞书图文版 P009

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P010 — When to Optimize

> 讲义文字（节选）：CS329Z: Engineering AI Agents When to Optimize • You have data and evals that suit your  particular domain.  • Examples and feedback can communicate  requirements that are difficult to express  completely in a prompt/system  • Sometimes proper evals convey intent better  and you can tune the system 

页面图：`slides/p010.png`（本地）｜飞书图文版 P010

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P011 — Benefits of Optimization

> 讲义文字（节选）：CS329Z: Engineering AI Agents Benefits of Optimization • Greater reliability: Reduce recurring errors and  improve consistency across tasks.  • Domain adaptation: Improve performance on  specialized tasks, workflows, and requirements.  • Lower cost and latency: Maintain quality with smaller  models,

页面图：`slides/p011.png`（本地）｜飞书图文版 P011

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P012 — Context Optimization

> 讲义文字（节选）：CS329Z: Engineering AI Agents Context Optimization Conditions Context/Prompt Weights Which to Use? Agents

页面图：`slides/p012.png`（本地）｜飞书图文版 P012

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P013 — Fewshot Optimization

> 讲义文字（节选）：CS329Z: Engineering AI Agents Fewshot Optimization

页面图：`slides/p013.png`（本地）｜飞书图文版 P013

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P014 — Fewshot Prompting

> 讲义文字（节选）：CS329Z: Engineering AI Agents Fewshot Prompting Image Credit: https://arxiv.org/pdf/2005.14165

页面图：`slides/p014.png`（本地）｜飞书图文版 P014

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P015 — Fantastically Ordered Prompts and Where to Find Them [Lu et al., 2022] · Try a bunch of prompt orderings on the trainse

> 讲义文字（节选）：CS329Z: Engineering AI Agents Fantastically Ordered Prompts and Where to Find Them [Lu et al., 2022] Image Credit: https://arxiv.org/pdf/2005.14165 Try a bunch of prompt orderings on the trainset and measure how this changes labels on  the probing set.  Interestingly we throw ignore the ground truth

页面图：`slides/p015.png`（本地）｜飞书图文版 P015

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P016 — Fantastically Ordered Prompts and Where to Find Them [Lu et al., 2022] · the ending is universally panned

> 讲义文字（节选）：CS329Z: Engineering AI Agents Fantastically Ordered Prompts and Where to Find Them [Lu et al., 2022] the ending is universally panned features multiple endings nice movie quite hard to sit through 0 0 1 1 High Global Entropy the ending is universally panned features multiple endings nice movie quite

页面图：`slides/p016.png`（本地）｜飞书图文版 P016

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P017 — Fantastically Ordered Prompts and Where to Find Them [Lu et al., 2022] · High Local Entropy

> 讲义文字（节选）：CS329Z: Engineering AI Agents Fantastically Ordered Prompts and Where to Find Them [Lu et al., 2022] High Local Entropy Low Local Entropy 0 1 the ending is universally panned the ending is universally panned 0 1 Average over probe set logprobs logprobs

页面图：`slides/p017.png`（本地）｜飞书图文版 P017

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P018 — Fantastically Ordered Prompts and Where to Find Them [Lu et al., 2022] · Using the probing set and measuring entropy ap

> 讲义文字（节选）：CS329Z: Engineering AI Agents Fantastically Ordered Prompts and Where to Find Them [Lu et al., 2022] Image Credit: https://arxiv.org/pdf/2005.14165 Using the probing set and measuring entropy approaches the oracle ordering accuracy  (trying every ordering to find the best on the devset)

页面图：`slides/p018.png`（本地）｜飞书图文版 P018

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P019 — Bootstrap Reasoning

> 讲义文字（节选）：CS329Z: Engineering AI Agents Bootstrap Reasoning Image Credit: https://arxiv.org/pdf/2201.11903 We know Chain of Thought Reasoning is important… but labeled examples  for few shot often do not come with reasoning.

页面图：`slides/p019.png`（本地）｜飞书图文版 P019

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P020 — Bootstrap Reasoning: STaR [Zelikman et al., 2022]

> 讲义文字（节选）：CS329Z: Engineering AI Agents Bootstrap Reasoning: STaR [Zelikman et al., 2022] Image Credit: https://arxiv.org/pdf/2203.14465 We can rejection sample our way to mining reasoning traces

页面图：`slides/p020.png`（本地）｜飞书图文版 P020

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P021 — Bootstrap Reasoning: DSPy [Khattab et al., 2023]

> 讲义文字（节选）：CS329Z: Engineering AI Agents Bootstrap Reasoning: DSPy [Khattab et al., 2023] We don’t even need to fine-tune; just rejection sample successful reasoning. Input Model Reasoning Output Metric Input Model Reasoning Output Metric Keep Discard Then try out  combinations on  the devset to  find best  pe

页面图：`slides/p021.png`（本地）｜飞书图文版 P021

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P022 — Bootstrap Reasoning: DSPy [Khattab et al., 2023]

> 讲义文字（节选）：CS329Z: Engineering AI Agents Bootstrap Reasoning: DSPy [Khattab et al., 2023] Image Credit: https://aclanthology.org/2024.emnlp-main.525.pdf Table Credit: https://arxiv.org/pdf/2310.03714 Bootstrapping Reasoning/Outputs and then  randomly searching on the trainset can be better  than providing huma

页面图：`slides/p022.png`（本地）｜飞书图文版 P022

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P023 — Reflective Optimization

> 讲义文字（节选）：CS329Z: Engineering AI Agents Reflective Optimization

页面图：`slides/p023.png`（本地）｜飞书图文版 P023

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P024 — Large Language Models as Optimizers [Yang et al., 2024]

> 讲义文字（节选）：CS329Z: Engineering AI Agents Large Language Models as Optimizers [Yang et al., 2024] Image Credit: https://arxiv.org/pdf/2309.03409 Allow the LLM to see past  instructions and how performant  they were, then ask the LLM to  write a new instruction.

页面图：`slides/p024.png`（本地）｜飞书图文版 P024

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P025 — Large Language Models as Optimizers [Yang et al., 2024]

> 讲义文字（节选）：CS329Z: Engineering AI Agents Large Language Models as Optimizers [Yang et al., 2024] Image Credit: https://arxiv.org/pdf/2309.03409 Identifies interesting strategies like “Take a deep breath…”

页面图：`slides/p025.png`（本地）｜飞书图文版 P025

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P026 — MIPROv2 [Opsahl-Ong et al., 2024]

> 讲义文字（节选）：CS329Z: Engineering AI Agents MIPROv2 [Opsahl-Ong et al., 2024] Image Credit: https://aclanthology.org/2024.emnlp-main.525.pdf 1. Bootstrap Demonstrations (Reasoning/Output if the program is CoT)  2. Propose Instructions based on Reflection  3. Search the Combinations of Instructions and Demonstrati

页面图：`slides/p026.png`（本地）｜飞书图文版 P026

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P027 — > Bootstrap Fewshot Generation · We run training examples several times to coll

> 讲义文字（节选）：> Bootstrap Fewshot Generation We run training examples several times to collect successful  traces of your program to use as few shot demonstrations.

页面图：`slides/p027.png`（本地）｜飞书图文版 P027

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P028 — > Bootstrap Fewshot Generation · def classify_iris(ptl_len, ptl_wid, sep_len, s

> 讲义文字（节选）：> Bootstrap Fewshot Generation def classify_iris(ptl_len, ptl_wid, sep_len, sep_wid):  return (                ) LM Program

页面图：`slides/p028.png`（本地）｜飞书图文版 P028

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P029 — > Bootstrap Fewshot Generation · def classify_iris(ptl_len, ptl_wid, sep_len, s

> 讲义文字（节选）：> Bootstrap Fewshot Generation def classify_iris(ptl_len, ptl_wid, sep_len, sep_wid):  return (                ) LM Program Training  Input

页面图：`slides/p029.png`（本地）｜飞书图文版 P029

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P030 — > Bootstrap Fewshot Generation · def classify_iris(ptl_len, ptl_wid, sep_len, s

> 讲义文字（节选）：> Bootstrap Fewshot Generation def classify_iris(ptl_len, ptl_wid, sep_len, sep_wid):  return (                ) LM Program Training  Input Metric

页面图：`slides/p030.png`（本地）｜飞书图文版 P030

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P031 — > Bootstrap Fewshot Generation · def classify_iris(ptl_len, ptl_wid, sep_len, s

> 讲义文字（节选）：> Bootstrap Fewshot Generation def classify_iris(ptl_len, ptl_wid, sep_len, sep_wid):  return (                ) LM Program Training  Input Metric

页面图：`slides/p031.png`（本地）｜飞书图文版 P031

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P032 — > Bootstrap Fewshot Generation · def classify_iris(ptl_len, ptl_wid, sep_len, s

> 讲义文字（节选）：> Bootstrap Fewshot Generation def classify_iris(ptl_len, ptl_wid, sep_len, sep_wid):  return (                ) LM Program Training  Input Species Prediction Rationale and Output If the output scores poorly on the metric we discard the trace Metric

页面图：`slides/p032.png`（本地）｜飞书图文版 P032

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P033 — > Bootstrap Fewshot Generation · def classify_iris(ptl_len, ptl_wid, sep_len, s

> 讲义文字（节选）：> Bootstrap Fewshot Generation def classify_iris(ptl_len, ptl_wid, sep_len, sep_wid):  return (                ) LM Program Training  Input Species Prediction Rationale and Output If the output scores highly on the metric we keep the trace Metric

页面图：`slides/p033.png`（本地）｜飞书图文版 P033

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P034 — > Bootstrap Fewshot Generation · petal_length: "1.4",

> 讲义文字（节选）：> Bootstrap Fewshot Generation petal_length: "1.4",  petal_width: "0.2",  sepal_length: "4.6",  sepal_width: "3.2",  rationale: “Let’s think step by step in order to predict  the iris species. We know that the petal length is 1.4 cm,  which is relatively short compared to the other species.  The pet

页面图：`slides/p034.png`（本地）｜飞书图文版 P034

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P035 — > Grounded Instruction Proposal with MIPROv2 · We collect several details about your task to 

> 讲义文字（节选）：> Grounded Instruction Proposal with MIPROv2 We collect several details about your task to inform the  prompt proposal LM.

页面图：`slides/p035.png`（本地）｜飞书图文版 P035

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P036 — > Grounded Instruction Proposal with MIPROv2 · 1. Program-Aware Grounding

> 讲义文字（节选）：> Grounded Instruction Proposal with MIPROv2 1. Program-Aware Grounding

页面图：`slides/p036.png`（本地）｜飞书图文版 P036

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P037 — > Grounded Instruction Proposal with MIPROv2 · 1. Program-Aware Grounding

> 讲义文字（节选）：> Grounded Instruction Proposal with MIPROv2 1. Program-Aware Grounding def classify_iris(ptl_len, ptl_wid, sep_len, sep_wid):  return (                )

页面图：`slides/p037.png`（本地）｜飞书图文版 P037

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P038 — > Grounded Instruction Proposal with MIPROv2 · 1. Program-Aware Grounding

> 讲义文字（节选）：> Grounded Instruction Proposal with MIPROv2 1. Program-Aware Grounding def classify_iris(ptl_len, ptl_wid, sep_len, sep_wid):  return (                ) The task the program is designed to solve is classifying iris flowers into  one of three species (setosa, versicolour, or virginica) based on the 

页面图：`slides/p038.png`（本地）｜飞书图文版 P038

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P039 — > Grounded Instruction Proposal with MIPROv2 · 2. Data-Aware Grounding

> 讲义文字（节选）：> Grounded Instruction Proposal with MIPROv2 2. Data-Aware Grounding Sepal Length Sepal Width (cm) Pedal Length (cm) Pedal Width (cm) Species 5.1 3.5 1.4 0.2 Iris-setosa 6.3 2.3 4.4 1.3 Iris-versicolor 5.4 3.7 1.5 0.2 Iris-setosa 6.9 3.1 5.1 2.3 Iris-virginica ...

页面图：`slides/p039.png`（本地）｜飞书图文版 P039

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P040 — > Grounded Instruction Proposal with MIPROv2 · 2. Data-Aware Grounding

> 讲义文字（节选）：> Grounded Instruction Proposal with MIPROv2 2. Data-Aware Grounding Sepal Length Sepal Width (cm) Pedal Length (cm) Pedal Width (cm) Species 5.1 3.5 1.4 0.2 Iris-setosa 6.3 2.3 4.4 1.3 Iris-versicolor ... The dataset appears to have three classes: setosa, versicolor, and  virginica. Each of the cla

页面图：`slides/p040.png`（本地）｜飞书图文版 P040

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P041 — > Grounded Instruction Proposal with MIPROv2 · def classify_iris(ptl_len, ptl_wid, sep_len, s

> 讲义文字（节选）：> Grounded Instruction Proposal with MIPROv2 def classify_iris(ptl_len, ptl_wid, sep_len, sep_wid):  return (                ) classify_iris(5.1, 3.5, 1.4, 0.2)  3. Successful Bootstrapped Program Traces “versicolor” classify_iris(5.1, 1.8, 5.9, 3.0)  “verginica”

页面图：`slides/p041.png`（本地）｜飞书图文版 P041

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P042 — > Grounded Instruction Proposal with MIPROv2 · 3. Successful Bootstrapped Program Traces

> 讲义文字（节选）：> Grounded Instruction Proposal with MIPROv2 3. Successful Bootstrapped Program Traces classify_iris(5.1, 1.8, 5.9, 3.0)  “verginica”

页面图：`slides/p042.png`（本地）｜飞书图文版 P042

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P043 — > Grounded Instruction Proposal with MIPROv2 · 3. Successful Bootstrapped Program Traces

> 讲义文字（节选）：> Grounded Instruction Proposal with MIPROv2 3. Successful Bootstrapped Program Traces classify_iris(5.1, 1.8, 5.9, 3.0)  “verginica” petal_length: 5.1   petal_width: 1.8  sepal_length: 5.9  sepal_width: 3.0  rationale: Let’s think step by step to produce the answer. We know that the  petal length o

页面图：`slides/p043.png`（本地）｜飞书图文版 P043

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P044 — > Grounded Instruction Proposal with MIPROv2 · 4. Prompting Tips

> 讲义文字（节选）：> Grounded Instruction Proposal with MIPROv2 4. Prompting Tips “Don’t be afraid to be creative” “The instruction should include a high stakes  scenario in which the LM must solve the task!” “Provide the LM with a persona that is relevant to  the task (ie. \"You are a …\")” “Keep the instruction clea

页面图：`slides/p044.png`（本地）｜飞书图文版 P044

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P045 — > Grounded Instruction Proposal with MIPROv2 · </> Program Summary

> 讲义文字（节选）：> Grounded Instruction Proposal with MIPROv2 </> Program Summary Tips Successful Traces Data Summary Instructions

页面图：`slides/p045.png`（本地）｜飞书图文版 P045

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P046 — > Grounded Instruction Proposal with MIPROv2 · Instructions

> 讲义文字（节选）：> Grounded Instruction Proposal with MIPROv2 Instructions

页面图：`slides/p046.png`（本地）｜飞书图文版 P046

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P047 — > Grounded Instruction Proposal with MIPROv2 · Instructions

> 讲义文字（节选）：> Grounded Instruction Proposal with MIPROv2 Instructions Using the provided petal length, petal width, sepal length, and sepal  width measurements in cm, predict the iris species accurately to save a  critically endangered species from extinction. Given the petal length, petal width, sepal length, 

页面图：`slides/p047.png`（本地）｜飞书图文版 P047

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P048 — > Optimizing the Combination of Instructions and Demonstrations in · MIPROv2

> 讲义文字（节选）：> Optimizing the Combination of Instructions and Demonstrations in  MIPROv2 Given our set of instructions and demonstrations from the first two  steps we iteratively sample combinations to update our belief that a  given instruction or demonstration is good using a bayesian surrogate  model.

页面图：`slides/p048.png`（本地）｜飞书图文版 P048

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P049 — > Optimizing the Combination of Instructions and Demonstrations in · MIPROv2

> 讲义文字（节选）：> Optimizing the Combination of Instructions and Demonstrations in  MIPROv2 Instruction 1 Demo Set 1 Instruction 2 Demo Set 2 Instruction 3 Demo Set 3 ...  ...  Instruction N Demo Set N Beliefs Sample parameters for our program based on beliefs

页面图：`slides/p049.png`（本地）｜飞书图文版 P049

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P050 — > Optimizing the Combination of Instructions and Demonstrations in · MIPROv2

> 讲义文字（节选）：> Optimizing the Combination of Instructions and Demonstrations in  MIPROv2 Instruction 1 Demo Set 1 Instruction 2 Demo Set 2 Instruction 3 Demo Set 3 ...  ...  Instruction N Demo Set N Beliefs Sample parameters for our program based on beliefs

页面图：`slides/p050.png`（本地）｜飞书图文版 P050

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P051 — > Optimizing the Combination of Instructions and Demonstrations in · MIPROv2

> 讲义文字（节选）：> Optimizing the Combination of Instructions and Demonstrations in  MIPROv2 Instruction 1 Demo Set 2

页面图：`slides/p051.png`（本地）｜飞书图文版 P051

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P052 — > Optimizing the Combination of Instructions and Demonstrations in · MIPROv2

> 讲义文字（节选）：> Optimizing the Combination of Instructions and Demonstrations in  MIPROv2 Instruction 1 Demo Set 2 def classify_iris(ptl_len, ptl_wid, sep_len, sep_wid):  return (                ) Slot parameters into the program

页面图：`slides/p052.png`（本地）｜飞书图文版 P052

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P053 — def classify_iris(ptl_len, ptl_wid, sep_len, sep_wid):

> 讲义文字（节选）：def classify_iris(ptl_len, ptl_wid, sep_len, sep_wid):  return (                ) > Optimizing the Combination of Instructions and Demonstrations in  MIPROv2 Instruction 1 Demo Set 2 ) Slot parameters into the program

页面图：`slides/p053.png`（本地）｜飞书图文版 P053

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P054 — > Optimizing the Combination of Instructions and Demonstrations in · MIPROv2

> 讲义文字（节选）：> Optimizing the Combination of Instructions and Demonstrations in  MIPROv2 Sample minibatch from training data *Every few iterations we also do a full evaluation

页面图：`slides/p054.png`（本地）｜飞书图文版 P054

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P055 — def classify_iris(ptl_len, ptl_wid, sep_len, sep_wid):

> 讲义文字（节选）：def classify_iris(ptl_len, ptl_wid, sep_len, sep_wid):  return (                ) LM Program Training  Input Metric Run the minibatch on the updated program > Optimizing the Combination of Instructions and Demonstrations in  MIPROv2

页面图：`slides/p055.png`（本地）｜飞书图文版 P055

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P056 — Update beliefs based on mini batch results

> 讲义文字（节选）：Update beliefs based on mini batch results Instruction 1 Demo Set 1 Instruction 2 Demo Set 2 Instruction 3 Demo Set 3 ...  ...  Instruction N Demo Set N Beliefs > Optimizing the Combination of Instructions and Demonstrations in  MIPROv2

页面图：`slides/p056.png`（本地）｜飞书图文版 P056

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P057 — Update beliefs based on mini batch results

> 讲义文字（节选）：Update beliefs based on mini batch results Instruction 1 Demo Set 1 Instruction 2 Demo Set 2 Instruction 3 Demo Set 3 ...  ...  Instruction N Demo Set N Beliefs > Optimizing the Combination of Instructions and Demonstrations in  MIPROv2

页面图：`slides/p057.png`（本地）｜飞书图文版 P057

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P058 — Repeat num_batches times, doing a full evaluation every · few iterations

> 讲义文字（节选）：Repeat num_batches times, doing a full evaluation every  few iterations Instruction 1 Demo Set 1 Instruction 2 Demo Set 2 Instruction 3 Demo Set 3 ...  ...  Instruction N Demo Set N Beliefs > Optimizing the Combination of Instructions and Demonstrations in  MIPROv2

页面图：`slides/p058.png`（本地）｜飞书图文版 P058

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P059 — Repeat num_batches times, doing a full evaluation every · few iterations

> 讲义文字（节选）：Repeat num_batches times, doing a full evaluation every  few iterations Instruction 1 Demo Set 1 Instruction 2 Demo Set 2 Instruction 3 Demo Set 3 ...  ...  Instruction N Demo Set N Beliefs > Optimizing the Combination of Instructions and Demonstrations in  MIPROv2

页面图：`slides/p059.png`（本地）｜飞书图文版 P059

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P060 — Repeat num_batches times, doing a full evaluation every · few iterations

> 讲义文字（节选）：Repeat num_batches times, doing a full evaluation every  few iterations Instruction 1 Demo Set 1 Instruction 2 Demo Set 2 Instruction 3 Demo Set 3 ...  ...  Instruction N Demo Set N Beliefs > Optimizing the Combination of Instructions and Demonstrations in  MIPROv2

页面图：`slides/p060.png`（本地）｜飞书图文版 P060

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P061 — Repeat num_batches times, doing a full evaluation every · few iterations

> 讲义文字（节选）：Repeat num_batches times, doing a full evaluation every  few iterations Instruction 1 Demo Set 1 Instruction 2 Demo Set 2 Instruction 3 Demo Set 3 ...  ...  Instruction N Demo Set N Beliefs > Optimizing the Combination of Instructions and Demonstrations in  MIPROv2

页面图：`slides/p061.png`（本地）｜飞书图文版 P061

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P062 — Repeat num_batches times, doing a full evaluation every · few iterations

> 讲义文字（节选）：Repeat num_batches times, doing a full evaluation every  few iterations Instruction 1 Demo Set 1 Instruction 2 Demo Set 3 ...  ...  Instruction N Demo Set N Beliefs Instruction 3 Demo Set 2 > Optimizing the Combination of Instructions and Demonstrations in  MIPROv2

页面图：`slides/p062.png`（本地）｜飞书图文版 P062

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P063 — Example Optimized Module

> 讲义文字（节选）：Example Optimized Module “Given the petal and sepal dimensions in cm, predict the iris species.” Given the critical situation in which a rare species of iris is on the brink  of extinction, predict the iris species based on the dimensions of the  petals and sepals in order to save it from extinction

页面图：`slides/p063.png`（本地）｜飞书图文版 P063

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P064 — Feedback Gradients (TextGrad) [Yuksekgonul et al., 2024]

> 讲义文字（节选）：CS329Z: Engineering AI Agents Feedback Gradients (TextGrad) [Yuksekgonul et al., 2024] Have an LLM reflect on what can be improved about an output and propagate that  feedback back through the prompts in the system. Image Credit: https://arxiv.org/pdf/2406.07496

页面图：`slides/p064.png`（本地）｜飞书图文版 P064

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P065 — Genetic Pareto Prompt Evolution (GEPA) [Agrawal et al., 2026]

> 讲义文字（节选）：CS329Z: Engineering AI Agents Genetic Pareto Prompt Evolution (GEPA) [Agrawal et al., 2026] Image Credit: https://arxiv.org/pdf/2507.19457

页面图：`slides/p065.png`（本地）｜飞书图文版 P065

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P066 — GEPA Example: PAPILLON [Siyan et al., 2025]

> 讲义文字（节选）：CS329Z: Engineering AI Agents GEPA Example: PAPILLON [Siyan et al., 2025] Image Credit: https://arxiv.org/pdf/2410.17127 Baseline Prompts from GEPA Paper (not the  baseline prompts from the PAPILLON paper) Given a private user query, create a privacy-preserving request for  a powerful external LLM. 

页面图：`slides/p066.png`（本地）｜飞书图文版 P066

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P067 — GEPA Example

> 讲义文字（节选）：CS329Z: Engineering AI Agents GEPA Example Image Credit: https://arxiv.org/pdf/2507.19457

页面图：`slides/p067.png`（本地）｜飞书图文版 P067

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P068 — GEPA Results

> 讲义文字（节选）：CS329Z: Engineering AI Agents GEPA Results Image Credit: https://arxiv.org/pdf/2507.19457 Reflective prompt evolution with GEPA outperforms baselines across tasks.

页面图：`slides/p068.png`（本地）｜飞书图文版 P068

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P069 — Context Optimization Summary

> 讲义文字（节选）：CS329Z: Engineering AI Agents Context Optimization Summary • Fewshot Optimization:  • Takeaway: Bootstrapping reasoning/output  and searching for useful few shot examples  is a strong pattern for prompt optimization. • Reflective Optimization:  • Takeaway: Running the task and reflecting on what to 

页面图：`slides/p069.png`（本地）｜飞书图文版 P069

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P070 — Weight Optimization

> 讲义文字（节选）：CS329Z: Engineering AI Agents Weight Optimization Conditions Context/Prompt Weights Which to Use? Agents

页面图：`slides/p070.png`（本地）｜飞书图文版 P070

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P071 — Supervised Finetuning

> 讲义文字（节选）：CS329Z: Engineering AI Agents Supervised Finetuning

页面图：`slides/p071.png`（本地）｜飞书图文版 P071

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P072 — Cross Entropy Loss

> 讲义文字（节选）：CS329Z: Engineering AI Agents Cross Entropy Loss For every token in  the vocabulary 1 when this is the  token in the data  0 when this is not the  token in the data log probability of that  token Recall:

页面图：`slides/p072.png`（本地）｜飞书图文版 P072

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P073 — Recall:

> 讲义文字（节选）：CS329Z: Engineering AI Agents Recall: Instruction Finetuning Image Credit: https://arxiv.org/pdf/2210.11416

页面图：`slides/p073.png`（本地）｜飞书图文版 P073

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P074 — SFT For Agents

> 讲义文字（节选）：CS329Z: Engineering AI Agents SFT For Agents • Rollout teacher on agentic tasks.  • Post-train student models on teacher  completed tasks.  • Focus on diversity of tasks and environments.  • Student learns task execution.

页面图：`slides/p074.png`（本地）｜飞书图文版 P074

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P075 — Have a teacher

> 讲义文字（节选）：CS329Z: Engineering AI Agents Have a teacher  model perform the  task and then train  on the outputs. Also possible to  verify the output of  the model  somehow and train  using rejection  sampling.

页面图：`slides/p075.png`（本地）｜飞书图文版 P075

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P076 — OpenThoughts-Agent [Raoof et al., 2026] · Stay tuned for the Agent Data lectures!

> 讲义文字（节选）：CS329Z: Engineering AI Agents OpenThoughts-Agent [Raoof et al., 2026] Image Credit: https://arxiv.org/pdf/2606.24855 Stay tuned for the Agent Data lectures!

页面图：`slides/p076.png`（本地）｜飞书图文版 P076

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P077 — OpenThoughts-Agent [Raoof et al., 2026] · Finetuning on rollouts from a strong teacher h

> 讲义文字（节选）：CS329Z: Engineering AI Agents OpenThoughts-Agent [Raoof et al., 2026] Image Credit: https://arxiv.org/pdf/2606.24855 Finetuning on rollouts from a strong teacher helps!

页面图：`slides/p077.png`（本地）｜飞书图文版 P077

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P078 — FireAct [Chen et al., 2023]

> 讲义文字（节选）：CS329Z: Engineering AI Agents FireAct [Chen et al., 2023] Image Credit: https://arxiv.org/pdf/2310.05915 Finetune LLama2 on GPT-4 rollouts with various agent reasoning design patterns At inference time allow the model to select how to reason.

页面图：`slides/p078.png`（本地）｜飞书图文版 P078

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P079 — FireAct [Chen et al., 2023]

> 讲义文字（节选）：CS329Z: Engineering AI Agents FireAct [Chen et al., 2023] Image Credit: https://arxiv.org/pdf/2310.05915 Finetuning LLama2-13B on GPT-4 rollouts makes it  a better agent than prompted GPT-3.5

页面图：`slides/p079.png`（本地）｜飞书图文版 P079

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P080 — Reinforcement Learning

> 讲义文字（节选）：CS329Z: Engineering AI Agents Reinforcement Learning

页面图：`slides/p080.png`（本地）｜飞书图文版 P080

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P081 — RL For Agents

> 讲义文字（节选）：CS329Z: Engineering AI Agents RL For Agents • Rollout student on agentic tasks.  • Reward the student for successfully  completing the task.  • Focus on varying environments and task  complexity.  • Verifiability is key.

页面图：`slides/p081.png`（本地）｜飞书图文版 P081

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P082 — External reward

> 讲义文字（节选）：CS329Z: Engineering AI Agents External reward  verifies if the task  was completed  successfully. Run several times  within a group and  several groups to a  batch.

页面图：`slides/p082.png`（本地）｜飞书图文版 P082

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P083 — （图示页）

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2402.03300

页面图：`slides/p083.png`（本地）｜飞书图文版 P083

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P084 — Generate an Output

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2402.03300 Generate an Output KL per Token One reward for  entire output Value per Token Per token reward Per token value Generalized  Advantage Estimate:  How useful is this  token compared to  other possible  tokens?

页面图：`slides/p084.png`（本地）｜飞书图文版 P084

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P085 — 1. Four Models to keep in memory!

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2402.03300 1. Four Models to keep in memory!

页面图：`slides/p085.png`（本地）｜飞书图文版 P085

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P086 — 1. Four Models to keep in memory! · 2. Two Models to train every step!

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2402.03300 1. Four Models to keep in memory! 1. Four Models to keep in memory! 2. Two Models to train every step!

页面图：`slides/p086.png`（本地）｜飞书图文版 P086

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P087 — 1. Four Models to keep in memory! · 2. Two Models to train every step!

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2402.03300 1. Four Models to keep in memory! 1. Four Models to keep in memory! 2. Two Models to train every step! 2. Two Models to train every step! 3. Several (expensive) per token steps!

页面图：`slides/p087.png`（本地）｜飞书图文版 P087

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P088 — Generate a Group of

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2402.03300 Generate a Group of  Outputs Per Output Rewards Token Level KL Group  Advantage

页面图：`slides/p088.png`（本地）｜飞书图文版 P088

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P089 — 1. Three Models to keep in memory! Also “Reward Model” · doesn’t have to be a model.

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2402.03300 1. Three Models to keep in memory!  Also “Reward Model”  doesn’t have to be a model.

页面图：`slides/p089.png`（本地）｜飞书图文版 P089

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P090 — 1. Three Models to keep in memory! Also “Reward Model” · doesn’t have to be a model.

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2402.03300 1. Three Models to keep in memory!  Also “Reward Model”  doesn’t have to be a model. 2. One Model to train every step!

页面图：`slides/p090.png`（本地）｜飞书图文版 P090

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P091 — 1. Three Models to keep in memory! Also “Reward Model” · doesn’t have to be a model.

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2402.03300 1. Three Models to keep in memory!  Also “Reward Model”  doesn’t have to be a model. 2. One Model to train every step! 3. Only KL is per token, everything else is sequence level! Token Level KL

页面图：`slides/p091.png`（本地）｜飞书图文版 P091

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P092 — Advantage Calculation

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2402.03300 Advantage Calculation Compute the z-score for each output reward!

页面图：`slides/p092.png`（本地）｜飞书图文版 P092

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P093 — Expectation over a prompt pulled from our dataset, and a

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://arxiv.org/pdf/2402.03300 Expectation over a prompt pulled from our dataset, and a  group of sampled outputs for that prompt. Avg over  group Avg over  tokens in  response How important is this  token based on our  new policy compared  to our old Ad

页面图：`slides/p093.png`（本地）｜飞书图文版 P093

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P094 — Real World Example

> 讲义文字（节选）：CS329Z: Engineering AI Agents Real World Example Image Credit: https://arxiv.org/pdf/2501.12948

页面图：`slides/p094.png`（本地）｜飞书图文版 P094

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P095 — GRPO vs PPO for DeepSeekR1

> 讲义文字（节选）：CS329Z: Engineering AI Agents GRPO vs PPO for DeepSeekR1 Image Credit: https://arxiv.org/pdf/2501.12948

页面图：`slides/p095.png`（本地）｜飞书图文版 P095

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P096 — On-Policy Distillation

> 讲义文字（节选）：CS329Z: Engineering AI Agents On-Policy Distillation

页面图：`slides/p096.png`（本地）｜飞书图文版 P096

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P097 — It’s handy to get chess coaching on a game you actually

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://thinkingmachines.ai/blog/on-policy-distillation/ It’s handy to get chess coaching on a game you actually  played rather than a game you just observed.

页面图：`slides/p097.png`（本地）｜飞书图文版 P097

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P098 — SFT vs RL vs On Policy Distillation

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://thinkingmachines.ai/blog/on-policy-distillation/ SFT vs RL vs On Policy Distillation RL SFT On Policy  Distillation

页面图：`slides/p098.png`（本地）｜飞书图文版 P098

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P099 — SFT vs RL vs On Policy Distillation

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://thinkingmachines.ai/blog/on-policy-distillation/ SFT vs RL vs On Policy Distillation

页面图：`slides/p099.png`（本地）｜飞书图文版 P099

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P100 — On Policy Distillation Loss

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://thinkingmachines.ai/blog/on-policy-distillation/ On Policy Distillation Loss Student logprobs  minus teacher  logprobs for each  token Expectation over  response sampled  from policy

页面图：`slides/p100.png`（本地）｜飞书图文版 P100

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P101 — On Policy Distillation Example

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://thinkingmachines.ai/blog/on-policy-distillation/ On Policy Distillation Example

页面图：`slides/p101.png`（本地）｜飞书图文版 P101

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P102 — Real Model Example

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://thinkingmachines.ai/blog/on-policy-distillation/ Real Model Example

页面图：`slides/p102.png`（本地）｜飞书图文版 P102

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P103 — On Policy Distillation Results

> 讲义文字（节选）：CS329Z: Engineering AI Agents Image Credit: https://thinkingmachines.ai/blog/on-policy-distillation/ On Policy Distillation Results On-policy distillation was more efficient and produced better models than RL.

页面图：`slides/p103.png`（本地）｜飞书图文版 P103

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P104 — Weight Optimization Summary

> 讲义文字（节选）：CS329Z: Engineering AI Agents Weight Optimization Summary

页面图：`slides/p104.png`（本地）｜飞书图文版 P104

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P105 — Optimization with Agents

> 讲义文字（节选）：CS329Z: Engineering AI Agents Optimization with Agents Conditions Context/Prompt Weights Which to Use? Agents

页面图：`slides/p105.png`（本地）｜飞书图文版 P105

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P106 — Self Improvement

> 讲义文字（节选）：CS329Z: Engineering AI Agents Self Improvement

页面图：`slides/p106.png`（本地）｜飞书图文版 P106

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P107 — Darwin Gödel Machine [Zhang et al., 2026] · Select parents to self-modify proportionally t

> 讲义文字（节选）：CS329Z: Engineering AI Agents Darwin Gödel Machine [Zhang et al., 2026] Image Credit: https://arxiv.org/pdf/2505.22954 Select parents to self-modify proportionally to performance and  inversely proportional  to the number of children.

页面图：`slides/p107.png`（本地）｜飞书图文版 P107

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P108 — Darwin Gödel Machine [Zhang et al., 2026]

> 讲义文字（节选）：CS329Z: Engineering AI Agents Darwin Gödel Machine [Zhang et al., 2026] Image Credit: https://arxiv.org/pdf/2505.22954

页面图：`slides/p108.png`（本地）｜飞书图文版 P108

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P109 — Darwin Gödel Machine [Zhang et al., 2026] · Both the self-improvement (parent modifies its

> 讲义文字（节选）：CS329Z: Engineering AI Agents Darwin Gödel Machine [Zhang et al., 2026] Image Credit: https://arxiv.org/pdf/2505.22954 Both the self-improvement (parent modifies itself rather than meta-agent) AND the  exploration (returning to prior parents instead of always building on latest) were critical.

页面图：`slides/p109.png`（本地）｜飞书图文版 P109

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P110 — Meta-Harness

> 讲义文字（节选）：CS329Z: Engineering AI Agents Meta-Harness Image Credit: https://arxiv.org/pdf/2603.28052 Allow a meta agent to see ALL prior experience and decide what to edit next.

页面图：`slides/p110.png`（本地）｜飞书图文版 P110

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P111 — Meta-Harness

> 讲义文字（节选）：CS329Z: Engineering AI Agents Meta-Harness Image Credit: https://arxiv.org/pdf/2603.28052 Over time the meta-agent can use the context to build better and better harnesses  for agents to solve domain-targeted problems.

页面图：`slides/p111.png`（本地）｜飞书图文版 P111

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P112 — Auto Research (Optimize Anything)

> 讲义文字（节选）：CS329Z: Engineering AI Agents Auto Research (Optimize Anything)

页面图：`slides/p112.png`（本地）｜飞书图文版 P112

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P113 — Auto-Research

> 讲义文字（节选）：CS329Z: Engineering AI Agents Auto-Research Image Credit: https://www.cerebras.ai/blog/how-to-stop- your-autoresearch-loop-from-cheating Give agent access to repository.  Let it brainstorm, write a change.  Run  experiments to see if the change was positive.  If metrics improve, build upon  it, othe

页面图：`slides/p113.png`（本地）｜飞书图文版 P113

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P114 — Auto-Research Prompt

> 讲义文字（节选）：CS329Z: Engineering AI Agents Auto-Research Prompt Image Credit: https://github.com/karpathy/autoresearch …

页面图：`slides/p114.png`（本地）｜飞书图文版 P114

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P115 — Auto-Research

> 讲义文字（节选）：CS329Z: Engineering AI Agents Auto-Research Image Credit: https://github.com/karpathy/autoresearch

页面图：`slides/p115.png`（本地）｜飞书图文版 P115

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P116 — Optimization with Agents Summary

> 讲义文字（节选）：CS329Z: Engineering AI Agents Optimization with Agents Summary • Agents are relatively capable optimizers.  • Set them up in an environment where they  can log results, ideate, and execute, and  they are pretty good at optimizing anything  that runs on software.  • The metric/evals becomes the most 

页面图：`slides/p116.png`（本地）｜飞书图文版 P116

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P117 — Which Strategy to Use

> 讲义文字（节选）：CS329Z: Engineering AI Agents Which Strategy to Use Conditions Context/Prompt Weights Which to Use? Agents

页面图：`slides/p117.png`（本地）｜飞书图文版 P117

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P118 — BetterTogether [Soylu et al., 2024]

> 讲义文字（节选）：CS329Z: Engineering AI Agents BetterTogether [Soylu et al., 2024] Image Credit: https://aclanthology.org/2024.emnlp-main.597.pdf Sometimes it is best to optimize the prompts, then the weights, then the prompts again.

页面图：`slides/p118.png`（本地）｜飞书图文版 P118

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P119 — GEPA [Agrawal et al., 2026]

> 讲义文字（节选）：CS329Z: Engineering AI Agents GEPA [Agrawal et al., 2026] Image Credit: https://arxiv.org/pdf/2507.19457 Prompt optimization is much more sample-efficient than RL.

页面图：`slides/p119.png`（本地）｜飞书图文版 P119

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P120 — OpenThoughts-Agent [Raoof et al., 2026] · Weight optimization is more data hungry, but c

> 讲义文字（节选）：CS329Z: Engineering AI Agents OpenThoughts-Agent [Raoof et al., 2026] Image Credit: https://arxiv.org/pdf/2606.24855 Weight optimization is more data hungry, but can effectively grow with thousands and  thousands of examples.

页面图：`slides/p120.png`（本地）｜飞书图文版 P120

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P121 — Reasons to use context optimization

> 讲义文字（节选）：CS329Z: Engineering AI Agents Reasons to use context optimization • Optimization for API Access models.  Some  strong models do not provide fine-tuning  access.  • Need to rerun optimization frequently and  quickly. Context optimization runs faster  and on simpler infrastructure than weight.  • Envi

页面图：`slides/p121.png`（本地）｜飞书图文版 P121

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P122 — Reasons to use weight optimization

> 讲义文字（节选）：CS329Z: Engineering AI Agents Reasons to use weight optimization • Context Optimization fails. Especially for small  models sometimes instruction following skills are  minimal.  • You have a capable teacher and want a cheaper  model.  Distilling directly into a student model is  often effective.  • 

页面图：`slides/p122.png`（本地）｜飞书图文版 P122

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P123 — Summary

> 讲义文字（节选）：CS329Z: Engineering AI Agents Summary SAS vs MAS Orchestration Communication Failure Modes Coordination

页面图：`slides/p123.png`（本地）｜飞书图文版 P123

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P124 — Summary

> 讲义文字（节选）：CS329Z: Engineering AI Agents Summary • Conditions for Optimization  • Context Optimization  • Weight Optimization  • Optimization with Agents  • Which Strategy to Use

页面图：`slides/p124.png`（本地）｜飞书图文版 P124

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P125 — Guest Lecture next Monday!

> 讲义文字（节选）：CS329Z: Engineering AI Agents Guest Lecture next Monday!

页面图：`slides/p125.png`（本地）｜飞书图文版 P125

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。
