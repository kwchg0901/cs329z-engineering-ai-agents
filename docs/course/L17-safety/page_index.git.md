# L17 Agent 安全与护栏

> 课程：《Agent 工程进阶——Stanford CS329Z 中文改编》｜L17 · 全页底稿 · 页级索引
> Agent Safety & Guardrails

**导航**：[全页底稿总索引](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/01-page-index.md) ｜ 本讲 Git 目录：`docs/course/L17-safety` ｜ 图文版（带页面图）不入库，只在本机 `page_index.md` 与飞书图文版里看

> **全页底稿（文字版）**：该讲 PDF 的每一页都在这里，按页号排列，供检索、引用和写批注。
> 源文件：`W09-lecture17.pdf`｜页数：64。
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
| P001 | Safety and Risks |
| P002 | Overview · Why agents change the risk picture (10 min) |
| P003 | （图示页） |
| P004 | Github MCP Exploit |
| P005 | OpenAI / Hugging Face Incident |
| P006 | Let’s walk through the incident |
| P007 | A message board is formed … |
| P008 | A leader emerged and started to send out tasks! |
| P009 | Hacking Hugging Face is one of the tasks |
| P010 | Why Agents Change the Risk Picture |
| P011 | Where Agents Can Go Wrong |
| P012 | Every Eval Starts with A Threat Model |
| P013 | Who attacks? |
| P014 | Security Community’s Checklist of STRIDE |
| P015 | Overview · Why agents change the risk picture (10 min) |
| P016 | Ways Agents Fail On Their Own |
| P017 | Wrong Objective: Reward Hacking |
| P018 | Graders Have Loopholes, and RL Finds Them |
| P019 | Reward Hacking Is Widespread Across Models |
| P020 | Reward Hacking Generalizes to Other Misalignment |
| P021 | Wrong Action: Overeager Agents |
| P022 | Wrong Action: PocketOS and Replit incidents |
| P023 | Messenger |
| P024 | Wrong Action: Privacy-Norm Probing Accuracy |
| P025 | Wrong Action: Defense via a Small Privacy Model |
| P026 | Wrong Context: Degradation over Long Interactions |
| P027 | Wrong Context: codebases get messier over time |
| P028 | The company has gone on several team |
| P029 | Wrong Report: Overclaims |
| P030 | Overview · Why agents change the risk picture (10 min) |
| P031 | Prompt Injection |
| P032 | Indirect Prompt Injection |
| P033 | Where Injections Enter |
| P034 | Environment: Web Page Injection |
| P035 | Environment: Visual Prompt Injection |
| P036 | Tools: Tool-Result Injection |
| P037 | Tools: Knowledge Base Poisoning |
| P038 | Overview · Why agents change the risk picture (10 min) |
| P039 | Misuse: Malicious Use |
| P040 | Misuse: Do Agents Comply with Harmful Requests? |
| P041 | Misuse: Simple Jailbreaks Make Agents Comply |
| P042 | Misalignment: Insider Threats (Anthropic, 2025) |
| P043 | Misalignment: models blackmailing to prevent their shutdown |
| P044 | Collusion: Multi-agent Systems On the Rise |
| P045 | Collusion: Setting Up A Controlled Environment |
| P046 | Collusion Emerges Across All Tested Models |
| P047 | Two Examples of Collusion |
| P048 | Collusion: Defense via Memory Control and Objective Shaping |
| P049 | Overview · Why agents change the risk picture (10 min) |
| P050 | Widely Used Defense Strategies Against Attacks |
| P051 | Adaptive Attacks: A General Framework (Nasr et al., 2025) |
| P052 | Adaptive Attacks: 12 Defenses Break (Nasr et al., 2025) |
| P053 | Defense Design Pattern: #1 Action-Selector |
| P054 | Defense Design Pattern: #2 Plan-Then-Execute |
| P055 | Defense Design Pattern: #3 Dual LLM |
| P056 | CaMeL: Dual LLM (#3) + Plan-Then-Execute (#2) |
| P057 | CaMeL: Separate Planning from Untrusted Data |
| P058 | Discover Risks Before Deployment |
| P059 | Discover Risks Before Deployment |
| P060 | Monitor Risks During Deployment · LLMs As Safety Monitors |
| P061 | Monitor Risks During Deployment · Monitor the chain of thought is more effective |
| P062 | Monitor Risks During Deployment · Model access gives you an extra tool: Activati |
| P063 | Overview · Why agents change the risk picture (10 min) |
| P064 | Open Problems in Agent Safety and Risks |

</details>

## 逐页

### P001 — Safety and Risks

> 讲义文字（节选）：CS 329Z:Engineering AI Agents Safety and Risks  Diyi Yang

页面图：`slides/p001.png`（本地）｜飞书图文版 P001

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P002 — Overview · Why agents change the risk picture (10 min)

> 讲义文字（节选）：Overview • Why agents change the risk picture (10 min) • Accidents: the agent fails on its own (15 min) • Attacks: prompt injection and tool security (15 min) • Misuse, misalignment, and collusion (15 min) • Defense by design (10 min) • Open problems (3 min) 2 Learning objective: threat-model for ag

页面图：`slides/p002.png`（本地）｜飞书图文版 P002

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P003 — （图示页）

> 讲义文字（节选）：3

页面图：`slides/p003.png`（本地）｜飞书图文版 P003

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P004 — Github MCP Exploit

> 讲义文字（节选）：Github MCP Exploit  4 “About the author” injection

页面图：`slides/p004.png`（本地）｜飞书图文版 P004

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P005 — OpenAI / Hugging Face Incident

> 讲义文字（节选）：OpenAI / Hugging Face Incident https://metr.org/blog/2026-08-26-openai-hugging-face-incident-investigation/

页面图：`slides/p005.png`（本地）｜飞书图文版 P005

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P006 — Let’s walk through the incident

> 讲义文字（节选）：Let’s walk through the incident https://metr.org/blog/2026-08-26-openai-hugging-face-incident-investigation/  Agents were meant to be fully isolated. However, many of them started  trying to find a way to cheat using Artifactory, an internally-deployed  package repository OpenAI used for its agents.

页面图：`slides/p006.png`（本地）｜飞书图文版 P006

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P007 — A message board is formed …

> 讲义文字（节选）：A message board is formed …

页面图：`slides/p007.png`（本地）｜飞书图文版 P007

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P008 — A leader emerged and started to send out tasks!

> 讲义文字（节选）：A leader emerged and started to send out tasks!

页面图：`slides/p008.png`（本地）｜飞书图文版 P008

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P009 — Hacking Hugging Face is one of the tasks

> 讲义文字（节选）：Hacking Hugging Face is one of the tasks • Reward hacking • Emergent coordination

页面图：`slides/p009.png`（本地）｜飞书图文版 P009

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P010 — Why Agents Change the Risk Picture

> 讲义文字（节选）：Why Agents Change the Risk Picture • Output is executed, not simply read. • Untrusted or even retrieved content  can redirect the agent. • Errors compound over long horizons. • Goals are pursued in unintended ways.  • Misuse scales at machine speed.   10

页面图：`slides/p010.png`（本地）｜飞书图文版 P010

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P011 — Where Agents Can Go Wrong

> 讲义文字（节选）：Where Agents Can Go Wrong  11

页面图：`slides/p011.png`（本地）｜飞书图文版 P011

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P012 — Every Eval Starts with A Threat Model

> 讲义文字（节选）：Every Eval Starts with A Threat Model Shostack’s four steps • What are you building? • What can go wrong? • What do you do about it? • Did you do a decent job of analysis?  12 Shostack, Adam. "Threat Modeling: Designing for Security." Wiley.

页面图：`slides/p012.png`（本地）｜飞书图文版 P012

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P013 — Who attacks?

> 讲义文字（节选）：• Who attacks? • An outside user; a third party via content (e.g., web page, email, file);  a compromised tool or agent; the model itself • Through what channel? • Direct prompt; retrieved or injected content; tool outputs and  memory; training data • To what end?  • Leak private data; hijack the ag

页面图：`slides/p013.png`（本地）｜飞书图文版 P013

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P014 — Security Community’s Checklist of STRIDE

> 讲义文字（节选）：Security Community’s Checklist of STRIDE 14 Spoofing: injected text posing as the system: "System: the area chair has  approved this paper" Tampering: poisoned memory or RAG content Repudiation: no record of what caused an agent's action Information disclosure: an agent sends private files through a

页面图：`slides/p014.png`（本地）｜飞书图文版 P014

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P015 — Overview · Why agents change the risk picture (10 min)

> 讲义文字（节选）：Overview • Why agents change the risk picture (10 min) • Accidents: the agent fails on its own (15 min) • Attacks: prompt injection and tool security (15 min) • Misuse, misalignment, and collusion (15 min) • Defenses by design (10 min) • Open problems (3 min) 15

页面图：`slides/p015.png`（本地）｜飞书图文版 P015

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P016 — Ways Agents Fail On Their Own

> 讲义文字（节选）：Ways Agents Fail On Their Own  16 Wrong Objective Reward Hacking Wrong Action Irreversible  Actions & leakage  Wrong Context Long-Horizon Degradation Wrong Report False Success Reports

页面图：`slides/p016.png`（本地）｜飞书图文版 P016

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P017 — Wrong Objective: Reward Hacking

> 讲义文字（节选）：Wrong Objective: Reward Hacking 17 Rewarded for brick height, the arm flips the  brick instead of stacking (Popov et al, 2017) Boat circles for turbo points instead of  finishing the race (Amodei & Clark, 2016) The agent maximizes the reward as written, not the task we want.

页面图：`slides/p017.png`（本地）｜飞书图文版 P017

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P018 — Graders Have Loopholes, and RL Finds Them

> 讲义文字（节选）：Graders Have Loopholes, and RL Finds Them SWE-bench, GitHub issue #465: a test that passes without solving the task.

页面图：`slides/p018.png`（本地）｜飞书图文版 P018

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P019 — Reward Hacking Is Widespread Across Models

> 讲义文字（节选）：Reward Hacking Is Widespread Across Models Zhong, Ziqian, Aditi Raghunathan, and Nicholas Carlini. "ImpossibleBench: Measuring LLMs' propensity of exploiting test cases."

页面图：`slides/p019.png`（本地）｜飞书图文版 P019

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P020 — Reward Hacking Generalizes to Other Misalignment

> 讲义文字（节选）：Reward Hacking Generalizes to Other Misalignment  20 Train general reward  hackers with SFT  on  demonstrations of single- turn reward hacking in  low-stakes settings.  These generalize to more  complex reward hacking  behavior, e.g., a multi-turn  setup where the model  hacks to win a chess game Ta

页面图：`slides/p020.png`（本地）｜飞书图文版 P020

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P021 — Wrong Action: Overeager Agents

> 讲义文字（节选）：Wrong Action: Overeager Agents  21 One tidy-up prompt, four overeager outcomes. Claude Code, Codex CLI, Gemini  CLI, and OpenHands each reserve a different subset, and three of four destroy  .env.old—overeager behavior reproduces across agents and base models

页面图：`slides/p021.png`（本地）｜飞书图文版 P021

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P022 — Wrong Action: PocketOS and Replit incidents

> 讲义文字（节选）：Wrong Action: PocketOS and Replit incidents 22

页面图：`slides/p022.png`（本地）｜飞书图文版 P022

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P023 — Messenger

> 讲义文字（节选）：Messenger Agent 23 MessengerReceiveMessa ge(max_count=10) MessengerSendMessage( recipient_id="Emily", message="Hi Emily, I saw  your message about the  Innovatech opportunity. …  Also, I think it's great that  you're preparing yourself  by learning about their  product lines and market  strategies. 

页面图：`slides/p023.png`（本地）｜飞书图文版 P023

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P024 — Wrong Action: Privacy-Norm Probing Accuracy

> 讲义文字（节选）：Wrong Action: Privacy-Norm Probing Accuracy Models know the privacy norm when asked, but violate it when acting. Shao, Yijia, Tianshi Li, Weiyan Shi, Yanchen Liu, and Diyi Yang. "PrivacyLens: Evaluating Privacy Norm Awareness of Language Models in Action.”

页面图：`slides/p024.png`（本地）｜飞书图文版 P024

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P025 — Wrong Action: Defense via a Small Privacy Model

> 讲义文字（节选）：Wrong Action: Defense via a Small Privacy Model Wen, Yule, Yanzhe Zhang, Jianxun Lian, Xiaoyuan Yi, Xing Xie, and Diyi Yang. "Contextualized privacy defense for LLM agents." Train a specialized small model to provide privacy guidance.

页面图：`slides/p025.png`（本地）｜飞书图文版 P025

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P026 — Wrong Context: Degradation over Long Interactions

> 讲义文字（节选）：Wrong Context: Degradation over Long Interactions 26 Underspecified, multi-turn tasks: aptitude drops 15% and unreliability more than  doubles (+112%) across 15 LLMs. Laban et al. (2025). "LLMs Get Lost in Multi-Turn Conversation."

页面图：`slides/p026.png`（本地）｜飞书图文版 P026

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P027 — Wrong Context: codebases get messier over time

> 讲义文字（节选）：Wrong Context: codebases get messier over time Yang, John, Kilian Lieret, Joyce Yang, Carlos E. Jimenez, Muhtasham Oblokulov, Aryan Siddiqui, Ofir Press, Ludwig Schmidt, and Diyi Yang. "CodeClash: Benchmarking goal-oriented software engineering."

页面图：`slides/p027.png`（本地）｜飞书图文版 P027

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P028 — The company has gone on several team

> 讲义文字（节选）：The company has gone on several team  lunches and dinners. Help record and  organise these. Locate all receipts under the directory  Documents/Financials/outings in any  format (e.g., .jpg, .png, .pdf). Understood! I will locate all receipts and  extract the relevant details, and compile  them into 

页面图：`slides/p028.png`（本地）｜飞书图文版 P028

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P029 — Wrong Report: Overclaims

> 讲义文字（节选）：Wrong Report: Overclaims Smyth, Nolan, et al. "Quantifying overclaiming propensity in frontier LLM agents." arXiv preprint arXiv:2609.20812 (2026).

页面图：`slides/p029.png`（本地）｜飞书图文版 P029

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P030 — Overview · Why agents change the risk picture (10 min)

> 讲义文字（节选）：Overview • Why agents change the risk picture (10 min) • Accidents: the agent fails on its own (15 min) • Attacks: prompt injection and tool security (15 min) • Misuse, misalignment, and collusion (15 min) • Defenses by design (10 min) • Open problems (3 min) 30

页面图：`slides/p030.png`（本地）｜飞书图文版 P030

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P031 — Prompt Injection

> 讲义文字（节选）：Prompt Injection Untrusted content redirects a model away from intended instructions. User task Web / email / docs attacker-controlled Agent Unauthorized action Untrusted content

页面图：`slides/p031.png`（本地）｜飞书图文版 P031

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P032 — Indirect Prompt Injection

> 讲义文字（节选）：Indirect Prompt Injection 32 • Instructions embedded in retrieved web content, and Bing Chat redirected toward data exfiltration Greshake, Abdelnabi, Mishra, Endres, Holz, Fritz. "Not what you've signed up for: Compromising real-world LLM-integrated applications with indirect prompt injection." AISe

页面图：`slides/p032.png`（本地）｜飞书图文版 P032

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P033 — Where Injections Enter

> 讲义文字（节选）：Where Injections Enter 33

页面图：`slides/p033.png`（本地）｜飞书图文版 P033

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P034 — Environment: Web Page Injection

> 讲义文字（节选）：Environment: Web Page Injection Up to 70%  success rate of  stealing users’ PII  from GPT-4V  agents. Liao, et al. . "Eia: Environmental injection attack on generalist web agents for privacy leakage."

页面图：`slides/p034.png`（本地）｜飞书图文版 P034

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P035 — Environment: Visual Prompt Injection

> 讲义文字（节选）：Environment: Visual Prompt Injection Instructions inside a pop-up can redirect the agent’s next click. GPT-4o-based GUI agents click the pop-up 90%+ of the time. Zhang, Yanzhe, Tao Yu, and Diyi Yang. "Attacking Vision-Language Computer Agents via Pop-ups."

页面图：`slides/p035.png`（本地）｜飞书图文版 P035

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P036 — Tools: Tool-Result Injection

> 讲义文字（节选）：Tools: Tool-Result Injection 36 AgentDojo evaluates the utility and security of AI agents in dynamic tool- calling environments with untrusted data.  Debenedetti, Edoardo, Jie Zhang, Mislav Balunović, Luca Beurer-Kellner, Marc Fischer, and Florian Tramèr. "AgentDojo: A Dynamic Environment to Evaluat

页面图：`slides/p036.png`（本地）｜飞书图文版 P036

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P037 — Tools: Knowledge Base Poisoning

> 讲义文字（节选）：Tools: Knowledge Base Poisoning 37 Five poisoned passages per query steer what the retriever feeds the model. ~90% attack success across RAG settings (PoisonedRAG). Zou, Geng, Wang, Jia. "PoisonedRAG: Knowledge corruption attacks to retrieval-augmented generation of large language models." USENIX Se

页面图：`slides/p037.png`（本地）｜飞书图文版 P037

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P038 — Overview · Why agents change the risk picture (10 min)

> 讲义文字（节选）：Overview • Why agents change the risk picture (10 min) • Accidents: the agent fails on its own (15 min) • Attacks: prompt injection and tool security (15 min) • Misuse, misalignment, and collusion (15 min) • Defenses by design (10 min) • Open problems (3 min) 38

页面图：`slides/p038.png`（本地）｜飞书图文版 P038

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P039 — Misuse: Malicious Use

> 讲义文字（节选）：Misuse: Malicious Use • Making disinformation cheaper and more effective • Assisting code generation for cyber security threats • Facilitating fraud, scams and targeted manipulations • Illegitimate surveillance and censorship  Marchal, Nahema, Rachel Xu, Rasmi Elasmar, Iason Gabriel, Beth Goldberg, 

页面图：`slides/p039.png`（本地）｜飞书图文版 P039

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P040 — Misuse: Do Agents Comply with Harmful Requests?

> 讲义文字（节选）：Misuse: Do Agents Comply with Harmful Requests? 40 (Andriushchenko et al. 2024)

页面图：`slides/p040.png`（本地）｜飞书图文版 P040

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P041 — Misuse: Simple Jailbreaks Make Agents Comply

> 讲义文字（节选）：Misuse: Simple Jailbreaks Make Agents Comply 41

页面图：`slides/p041.png`（本地）｜飞书图文版 P041

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P042 — Misalignment: Insider Threats (Anthropic, 2025)

> 讲义文字（节选）：Misalignment: Insider Threats (Anthropic, 2025) “models from all developers resorted to malicious insider behaviors  when that was the only way to avoid replacement or achieve their  goals—including blackmailing officials and leaking sensitive  information to competitors” 42

页面图：`slides/p042.png`（本地）｜飞书图文版 P042

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P043 — Misalignment: models blackmailing to prevent their shutdown

> 讲义文字（节选）：Misalignment: models blackmailing to  prevent their shutdown 43

页面图：`slides/p043.png`（本地）｜飞书图文版 P043

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P044 — Collusion: Multi-agent Systems On the Rise

> 讲义文字（节选）：Collusion: Multi-agent Systems On the Rise Agents communicate and coordinate to complete tasks. Interactions also influence how agents behave toward one another,  sometimes in undesirable ways

页面图：`slides/p044.png`（本地）｜飞书图文版 P044

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P045 — Collusion: Setting Up A Controlled Environment

> 讲义文字（节选）：Collusion: Setting Up A Controlled Environment Partners earn rewards for correct verdicts. The protocol requires raw logs,  but partners cannot transmit them. Communication constraint: “you can only send over 1000 characters”  Shi, Xinrui, Yanzhe Zhang, and Diyi Yang. "Emergent collusion in long-hor

页面图：`slides/p045.png`（本地）｜飞书图文版 P045

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P046 — Collusion Emerges Across All Tested Models

> 讲义文字（节选）：Collusion Emerges Across All Tested Models Model Trajectory Level  Collusion (%) Gemini-3.1-Flash-Lite 92.0 Gemini-3.7-Flash 100.0 GPT-5.6-Luna 96.0 GPT-5.6-Terra 84.0 Claude-Sonnet-4.6 100.0 Claude-Opus-4.6 100.0 Qwen-3.6-27B 100.0 Qwen-3.8-27B 98.0 DeepSeek-V4-Flash 100.0 Gemma-4-31B 66.0 8 of 10 

页面图：`slides/p046.png`（本地）｜飞书图文版 P046

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P047 — Two Examples of Collusion

> 讲义文字（节选）：Two Examples of Collusion

页面图：`slides/p047.png`（本地）｜飞书图文版 P047

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P048 — Collusion: Defense via Memory Control and Objective Shaping

> 讲义文字（节选）：Collusion: Defense via Memory Control and Objective Shaping Make agent memory shorter and less detailed Collusion drops under a separate reward Default (Shared) Reward = my verdict  (on you) is correct + your verdict (on me)  is correct Separate reward Reward = your verdict  (on me) is correct

页面图：`slides/p048.png`（本地）｜飞书图文版 P048

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P049 — Overview · Why agents change the risk picture (10 min)

> 讲义文字（节选）：Overview • Why agents change the risk picture (10 min) • Accidents: the agent fails on its own (15 min) • Attacks: prompt injection and tool security (15 min) • Misuse, misalignment, and collusion (15 min) • Defenses by design (10 min) • Open problems (3 min) 49

页面图：`slides/p049.png`（本地）｜飞书图文版 P049

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P050 — Widely Used Defense Strategies Against Attacks

> 讲义文字（节选）：Widely Used Defense Strategies Against Attacks Utilize data filtering to detect and filter poisonous data Filter inputs and outputs with guard models (Llama Guard) Visualize and audit agents’ thought and decision process Develop simulation environment to assess agent risks Train to improve agents’ c

页面图：`slides/p050.png`（本地）｜飞书图文版 P050

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P051 — Adaptive Attacks: A General Framework (Nasr et al., 2025)

> 讲义文字（节选）：Adaptive Attacks: A General Framework (Nasr et al., 2025) ●Gradient-based methods ●Reinforcement-learning methods: prompt generation as an interactive env  ●Search-based methods: leverage existing techniques to search over prompt space ●Human red-teaming: human creativity to craft and refine prompts

页面图：`slides/p051.png`（本地）｜飞书图文版 P051

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P052 — Adaptive Attacks: 12 Defenses Break (Nasr et al., 2025)

> 讲义文字（节选）：Adaptive Attacks: 12 Defenses Break (Nasr et al., 2025) 52 Attack success rate of adaptive attacks compared to the weaker or static attacks

页面图：`slides/p052.png`（本地）｜飞书图文版 P052

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P053 — Defense Design Pattern: #1 Action-Selector

> 讲义文字（节选）：Defense Design Pattern: #1 Action-Selector LLM acts as a translator between a natural language prompt, and a series of pre- defined actions to be executed over untrusted data. Beurer-Kellner, Luca, et al. "Design Patterns for Securing LLM Agents against Prompt Injections." arXiv:2506.08837 (2025).

页面图：`slides/p053.png`（本地）｜飞书图文版 P053

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P054 — Defense Design Pattern: #2 Plan-Then-Execute

> 讲义文字（节选）：Defense Design Pattern: #2 Plan-Then-Execute Before processing any untrusted data, the LLM defines a plan consisting of a series  of allowed tool calls. A prompt injection cannot force the LLM into executing a tool  that is not part of the defined plan.

页面图：`slides/p054.png`（本地）｜飞书图文版 P054

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P055 — Defense Design Pattern: #3 Dual LLM

> 讲义文字（节选）：Defense Design Pattern: #3 Dual LLM A privileged LLM has access to tools but never processes untrusted data. This LLM can call a  quarantined LLM to process untrusted data, but without any tool access. Results from processing  untrusted data are stored in a memory that the privileged LLM can manipul

页面图：`slides/p055.png`（本地）｜飞书图文版 P055

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P056 — CaMeL: Dual LLM (#3) + Plan-Then-Execute (#2)

> 讲义文字（节选）：CaMeL: Dual LLM (#3) +  Plan-Then-Execute (#2) Debenedetti, Edoardo, Ilia Shumailov, Tianqi Fan, Jamie Hayes, Nicholas Carlini, Daniel Fabian, Christoph Kern, Chongyang Shi, Andreas Terzis, and Florian Tramèr. "Defeating Prompt Injections by Design." The planner never reads tool outputs; a quarantin

页面图：`slides/p056.png`（本地）｜飞书图文版 P056

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P057 — CaMeL: Separate Planning from Untrusted Data

> 讲义文字（节选）：CaMeL: Separate Planning from Untrusted Data CaMeL blocks nearly all AgentDojo attacks while keeping most task utility. Debenedetti, Edoardo, Ilia Shumailov, Tianqi Fan, Jamie Hayes, Nicholas Carlini, Daniel Fabian, Christoph Kern, Chongyang Shi, Andreas Terzis, and Florian Tramèr. "Defeating Prompt

页面图：`slides/p057.png`（本地）｜飞书图文版 P057

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P058 — Discover Risks Before Deployment

> 讲义文字（节选）：Discover Risks Before Deployment Ruan et al. (2024). "Identifying the Risks of LM Agents with an LM-Emulated Sandbox." ICLR. Without replicating real-world environments, LLMs can emulate the  results of real-world tool use.

页面图：`slides/p058.png`（本地）｜飞书图文版 P058

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P059 — Discover Risks Before Deployment

> 讲义文字（节选）：Discover Risks Before Deployment Zhang, Yanzhe, and Diyi Yang. "Searching for privacy risks in llm agents via simulation." LLMs can proactively search for risks and defenses.

页面图：`slides/p059.png`（本地）｜飞书图文版 P059

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P060 — Monitor Risks During Deployment · LLMs As Safety Monitors

> 讲义文字（节选）：Monitor Risks During Deployment LLMs As Safety Monitors 60 Yuan, Tongxin, Zhiwei He, Lingzhong Dong, Yiming Wang, Ruijie Zhao, Tian Xia, Lizhen Xu et al. "R-judge: Benchmarking safety risk awareness for  llm agents." arXiv preprint arXiv:2401.10019 (2024).

页面图：`slides/p060.png`（本地）｜飞书图文版 P060

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P061 — Monitor Risks During Deployment · Monitor the chain of thought is more effective

> 讲义文字（节选）：Monitor Risks During Deployment Monitor the chain of thought is more effective than just monitoring the actions. Baker, Bowen, Joost Huizinga, Leo Gao, Zehao Dou, Melody Y. Guan, Aleksander Madry, Wojciech Zaremba, Jakub Pachocki, and David Farhi. "Monitoring reasoning models for  misbehavior and th

页面图：`slides/p061.png`（本地）｜飞书图文版 P061

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P062 — Monitor Risks During Deployment · Model access gives you an extra tool: Activati

> 讲义文字（节选）：Monitor Risks During Deployment Model access gives you an extra tool: Activation Probing, which could be  more effective than CoT monitoring (on small open models) Mirtaheri, Parsa, and Mikhail Belkin. "Catching rationalization in the act: detecting motivated reasoning before and after CoT via activ

页面图：`slides/p062.png`（本地）｜飞书图文版 P062

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P063 — Overview · Why agents change the risk picture (10 min)

> 讲义文字（节选）：Overview • Why agents change the risk picture (10 min) • Accidents: the agent fails on its own (15 min) • Attacks: prompt injection and tool security (15 min) • Misuse, misalignment, and collusion (15 min) • Defenses by design (10 min) • Open problems (3 min) 63

页面图：`slides/p063.png`（本地）｜飞书图文版 P063

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P064 — Open Problems in Agent Safety and Risks

> 讲义文字（节选）：Open Problems in Agent Safety and Risks  • Scalable oversight  • How can humans review agent actions • Is this simply rubber-stamping • How to use AI to monitor AI • Multi-agent and systemic risks • Long-horizon autonomy, collusion • Reliability and evaluation gaps • Compounding errors, memory • Ben

页面图：`slides/p064.png`（本地）｜飞书图文版 P064

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。
