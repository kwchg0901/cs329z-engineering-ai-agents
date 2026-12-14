# L19 主动式 Agent · 全页底稿（59 页逐页讲稿）

> 这是**全页底稿**，不是精讲章：每页一张讲义图、讲义原文，以及该页每次出现时的讲稿。
> 页前/页后只取相邻页面之间的空档，分别截断到 20s / 20s；ASR 原样保留，术语与数字需人工复核。
> 后续批注直接写在每页的“本页讲解”之后，不删原始对齐记录。

## 统计

<details>
<summary>展开统计指标</summary>

| 指标 | 值 |
| --- | --- |
| 讲义页数 | 59 |
| 命中页 / 未命中页 | 54 / 5 |
| 页面出现次数 | 69 |
| 剔除的低质量命中 | 3 |
| 无投影时段 | 27 段 / 20.9 分钟 |

> 注：P01 封面页与 P02 Announcements 未进入录像画面（录制起点已在 P03 之后）；P14 与 P39 是同一张议程页的两次投影，仅命中一次。

</details>

## 页面索引

<details>
<summary>展开页标题索引表</summary>

| 页 | 标题 | 命中 | 首次出现 |
| --- | --- | --- | --- |
| P01 | Proactive Agents | 0 | — |
| P02 | Announcements | 0 | — |
| P03 | Overview · Why proactive agents now (10 min) | 1 | [00:30](https://youtu.be/qGPH0rxoBwE?t=30) |
| P04 | Personal & Proactive Agent | 1 | [00:54](https://youtu.be/qGPH0rxoBwE?t=54) |
| P05 | Why Proactive Agents Now | 1 | [01:38](https://youtu.be/qGPH0rxoBwE?t=98) |
| P06 | Reactive vs. Proactive Agent | 1 | [02:36](https://youtu.be/qGPH0rxoBwE?t=156) |
| P07 | Comparison btw Reactive vs. Proactive Agents | 1 | [03:30](https://youtu.be/qGPH0rxoBwE?t=210) |
| P08 | Benefits of Proactive Agents | 2 | [04:06](https://youtu.be/qGPH0rxoBwE?t=246) |
| P09 | 1970s: User Models | 1 | [05:48](https://youtu.be/qGPH0rxoBwE?t=348) |
| P10 | 1980s: GOMS and KLM | 1 | [06:10](https://youtu.be/qGPH0rxoBwE?t=370) |
| P11 | 1990s: Interface Agents | 1 | [06:46](https://youtu.be/qGPH0rxoBwE?t=406) |
| P12 | 1990s: Mixed-Initiative Systems (Horvitz, 1999) | 1 | [07:24](https://youtu.be/qGPH0rxoBwE?t=444) |
| P13 | 1990s: Mixed-Initiative Systems (Horvitz, 1999) | 2 | [08:28](https://youtu.be/qGPH0rxoBwE?t=508) |
| P14 | Overview · Why proactive agents now (10 min) | 0 | — |
| P15 | Proactive Agents | 1 | [10:08](https://youtu.be/qGPH0rxoBwE?t=608) |
| P16 | Key Components of Proactive Agents | 2 | [11:44](https://youtu.be/qGPH0rxoBwE?t=704) |
| P17 | OpenClaw: Mac Mini and Cloud API | 2 | [12:58](https://youtu.be/qGPH0rxoBwE?t=778) |
| P18 | OpenClaw: Agents and Templates | 1 | [14:50](https://youtu.be/qGPH0rxoBwE?t=890) |
| P19 | Always-On Agent (Anthropic 2026) | 1 | [15:44](https://youtu.be/qGPH0rxoBwE?t=944) |
| P20 | How these Components Fit Together | 1 | [17:02](https://youtu.be/qGPH0rxoBwE?t=1022) |
| P21 | Overview · Why proactive agents now (10 min) | 2 | [18:02](https://youtu.be/qGPH0rxoBwE?t=1082) |
| P22 | Always-On Agents: Three Designs | 1 | [18:12](https://youtu.be/qGPH0rxoBwE?t=1092) |
| P23 | （无文字） | 0 | — |
| P24 | @diyi, where is your | 2 | [19:54](https://youtu.be/qGPH0rxoBwE?t=1194) |
| P25 | Each Step in GUM Parameterized by LLMs | 1 | [22:06](https://youtu.be/qGPH0rxoBwE?t=1326) |
| P26 | GUMBO: Proactive and Private Assistant on top of GUM | 1 | [22:34](https://youtu.be/qGPH0rxoBwE?t=1354) |
| P27 | GUMBO: When to Suggest | 2 | [23:50](https://youtu.be/qGPH0rxoBwE?t=1430) |
| P28 | （无文字） | 1 | [25:42](https://youtu.be/qGPH0rxoBwE?t=1542) |
| P29 | Evaluating GUMBO | 1 | [27:08](https://youtu.be/qGPH0rxoBwE?t=1628) |
| P30 | Overview · Why proactive agents now (10 min) | 1 | [30:12](https://youtu.be/qGPH0rxoBwE?t=1812) |
| P31 | （无文字） | 1 | [31:02](https://youtu.be/qGPH0rxoBwE?t=1862) |
| P32 | Next Action Prediction (NAP) | 2 | [31:40](https://youtu.be/qGPH0rxoBwE?t=1900) |
| P33 | Formulate Next Action Prediction (NAP) | 1 | [32:38](https://youtu.be/qGPH0rxoBwE?t=1958) |
| P34 | NAPsack: Labeling Interaction Data at Scale | 3 | [33:30](https://youtu.be/qGPH0rxoBwE?t=2010) |
| P35 | LongNAP: Long-context Next Action Prediction | 2 | [34:22](https://youtu.be/qGPH0rxoBwE?t=2062) |
| P36 | 𝓏retrieve ~ 𝑝𝜃⋅\|ℇ𝑡−𝑘:𝑡 | 1 | [36:08](https://youtu.be/qGPH0rxoBwE?t=2168) |
| P37 | Some users are more predictable than others | 1 | [37:22](https://youtu.be/qGPH0rxoBwE?t=2242) |
| P38 | LongNAP is likely to | 1 | [38:06](https://youtu.be/qGPH0rxoBwE?t=2286) |
| P39 | Overview · Why proactive agents now (10 min) | 0 | — |
| P40 | Evaluating Proactivity | 1 | [44:16](https://youtu.be/qGPH0rxoBwE?t=2656) |
| P41 | Scoring Proactive Agent (Lu et al., 2024) | 1 | [46:36](https://youtu.be/qGPH0rxoBwE?t=2796) |
| P42 | Synthetic Data to Train Proactive Agent | 2 | [47:23](https://youtu.be/qGPH0rxoBwE?t=2843) |
| P43 | Performance on the Constructed ProactiveBench | 1 | [48:24](https://youtu.be/qGPH0rxoBwE?t=2904) |
| P44 | Scoring both Timing vs. Content (Tang et al., 2026) | 1 | [49:18](https://youtu.be/qGPH0rxoBwE?t=2958) |
| P45 | Results on When / How to Assist | 1 | [50:00](https://youtu.be/qGPH0rxoBwE?t=3000) |
| P46 | Case Study: Build Proactive Agent Coco | 1 | [50:52](https://youtu.be/qGPH0rxoBwE?t=3052) |
| P47 | Dual-Agent Architecture for Proactive Agent | 1 | [51:18](https://youtu.be/qGPH0rxoBwE?t=3078) |
| P48 | 1: User reactions | 1 | [52:16](https://youtu.be/qGPH0rxoBwE?t=3136) |
| P49 | Two Learning Signals for Observer Agent | 1 | [52:38](https://youtu.be/qGPH0rxoBwE?t=3158) |
| P50 | Deep Personalization Improves Proactive Support | 1 | [53:00](https://youtu.be/qGPH0rxoBwE?t=3180) |
| P51 | Overview · Why proactive agents now (10 min) | 1 | [53:52](https://youtu.be/qGPH0rxoBwE?t=3232) |
| P52 | Privacy vs. Proactive Agent | 1 | [54:24](https://youtu.be/qGPH0rxoBwE?t=3264) |
| P53 | Privacy vs. Proactive Agent: Issues | 1 | [55:18](https://youtu.be/qGPH0rxoBwE?t=3318) |
| P54 | Privacy vs. Proactive Agent: Mitigations | 2 | [57:26](https://youtu.be/qGPH0rxoBwE?t=3446) |
| P55 | On-device/Local Compute for Proactive Agent | 1 | [58:50](https://youtu.be/qGPH0rxoBwE?t=3530) |
| P56 | Deeper into the Agentic System Stack | 1 | [59:22](https://youtu.be/qGPH0rxoBwE?t=3562) |
| P57 | Summary | 1 | [60:10](https://youtu.be/qGPH0rxoBwE?t=3610) |
| P58 | Open Questions for Proactive Agent | 3 | [60:36](https://youtu.be/qGPH0rxoBwE?t=3636) |
| P59 | Congrats on finishing CS329Z : ) | 1 | [61:50](https://youtu.be/qGPH0rxoBwE?t=3710) |

</details>

## 逐页对照

### P01 — Proactive Agents

页面图：`slides/p001.png`（本地）｜飞书图文版 P001

> 讲义文字（节选）：CS 329Z:Engineering AI Agents Proactive Agents Diyi Yang

- 视频中**未稳定命中**该页，讲义文字（节选）：CS 329Z:Engineering AI Agents Proactive Agents Diyi Yang

### P02 — Announcements

页面图：`slides/p002.png`（本地）｜飞书图文版 P002

> 讲义文字（节选）：Announcements Final Presentation • 3:30-6:30pm, Dec 9th  • <=7 mins presentation & 3 mins QA  “Leaving the Lab” by Braden Hancock  • Today 2:35-2:50pm  2

- 视频中**未稳定命中**该页，讲义文字（节选）：Announcements Final Presentation • 3:30-6:30pm, Dec 9th  • <=7 mins presentation & 3 mins QA  “Leaving the Lab” by Braden Hancock  • Today 2:35-2:50pm  2

### P03 — Overview · Why proactive agents now (10 min)

页面图：`slides/p003.png`（本地）｜飞书图文版 P003

> 讲义文字（节选）：Overview • Why proactive agents now (10 min) • Perceive: the always-on loop (5 min) • Model: learning the user (15 min) • Predict: the next action (10 min) • Act: when to help, and how to judge it (20 min) • Privacy and open questions (5 min) 3 Learning objective: Explain how a proactive agent uses 

**出现 1 · [00:30](https://youtu.be/qGPH0rxoBwE?t=30)–00:54**（置信距离 4）

- **本页讲解**：[00:29] So we'll start with proactive agent, [00:33] and I want to tell you why they are getting [00:35] very important these days. [00:37] And then we will follow the systems [00:39] from what it perceives to what it learns about the user [00:44] and to what it predicts and what it takes actions. [00:49] We will end up with some kind of privacy and open questions.
- **页前语境**：[00:05] Okay, so this class we are going to look at a proactive agents agents that can start helping you before you even ask them. [00:15] Let's say if I have a talk tomorrow and I'm still working on the slides. So what would an agent do or need to know before it can actually offer help. [00:25] I think that's the topic we are going to look at today.
- **页后语境**：（无）

### P04 — Personal & Proactive Agent

页面图：`slides/p004.png`（本地）｜飞书图文版 P004

> 讲义文字（节选）：Personal & Proactive Agent  4 OpenClaw (open source), Jan 2026 Computer (Perplexity), Feb 2026 Gemini Spark (Google), May 2026 Siri AI (Apple), Jun 2026 Grok Bot (xAI), Aug 2026 Muse (Meta), Sep 2026 dots (OpenAI), Sep 2026 Claude Duet (Anthropic), Oct 2026

**出现 1 · [00:54](https://youtu.be/qGPH0rxoBwE?t=54)–01:16**（置信距离 4）

- **本页讲解**：[00:49] We will end up with some kind of privacy and open questions. [00:55] So here are some of the names you probably [00:57] have seen this year in 2026, from the very earlier days [01:02] of open cloud, which is an open source system. [01:06] And then the other examples are more [01:08] from companies and teams building assistance [01:11] into different products, such as mues, dots, et cetera.
- **页前语境**：（无）
- **页后语境**：[01:16] As we go through the lecture, you can simply, [01:20] just ask questions for each of them [01:22] in terms of what it came to notice, observe, [01:26] or do on its own. [01:27] And then before you even give it a task, [01:30] some of them may be more proactive, [01:32] some of them may be more reactive. [01:34] We will talk about the difference in a minute.

### P05 — Why Proactive Agents Now

页面图：`slides/p005.png`（本地）｜飞书图文版 P005

> 讲义文字（节选）：Why Proactive Agents Now • Models are getting better at understanding user intent • Long-horizon tasks become possible • Running a model in the background gets cheaper • Agents can reach email, calendar, and files through tools & MCPs • Memory carries context across sessions 5

**出现 1 · [01:38](https://youtu.be/qGPH0rxoBwE?t=98)–02:28**（置信距离 3）

- **本页讲解**：[01:34] We will talk about the difference in a minute. [01:38] So why people start to talk about a proactive agent [01:42] right now? [01:43] Why is it getting more popular and more possible? [01:47] Well, as we mentioned throughout the course, [01:50] Modals are getting better at understanding user intent, [01:54] user behaviors. [01:55] Long horizon tasks are becoming very, very possible. [01:59] It's also getting cheaper, much cheaper, [02:01] compared to a few years ago to run those models [02:04] in the backend. [02:06] You can also have two use MCPs, where you can actually …（另有 6 句）
- **页前语境**：[01:16] As we go through the lecture, you can simply, [01:20] just ask questions for each of them [01:22] in terms of what it came to notice, observe, [01:26] or do on its own. [01:27] And then before you even give it a task, [01:30] some of them may be more proactive, [01:32] some of them may be more reactive.
- **页后语境**：[02:32] want to give you some distinction in terms of what I [02:35] mean by that. So reactive agent is talking about that type of AI

### P06 — Reactive vs. Proactive Agent

页面图：`slides/p006.png`（本地）｜飞书图文版 P006

> 讲义文字（节选）：Reactive vs. Proactive Agent Reactive Agent: Wait for an explicit instruction The user must specify everything Limited model of you Proactive Agent: Anticipate what you need; act before you ask Fill in unstated goals, contexts, preferences  Evolving model of you

**出现 1 · [02:36](https://youtu.be/qGPH0rxoBwE?t=156)–03:22**（置信距离 5）

- **本页讲解**：[02:35] mean by that. So reactive agent is talking about that type of AI [02:42] basically wait for explicit instruction. Users need to [02:46] to specify everything, you need to tell them a command [02:49] with appropriate contacts. [02:52] And then the system basically carries [02:54] what we call a limited model of you. [02:58] In the proactive fashion, [03:00] proactive AI anticipates what you need [03:03] and then take actions before you ask. [03:05] It can pre-fill or fill in the goal, [03:08] the contacts, the preference [03:10] that you probably never explicitly stated. …（另有 3 句）
- **页前语境**：[02:28] I was using this word reactive versus proactive here. And I [02:32] want to give you some distinction in terms of what I
- **页后语境**：[03:25] have a good model of you and knows [03:28] when to chime in to help.

### P07 — Comparison btw Reactive vs. Proactive Agents

页面图：`slides/p007.png`（本地）｜飞书图文版 P007

> 讲义文字（节选）：Comparison btw Reactive vs. Proactive Agents (Lu et al., 2024)

**出现 1 · [03:30](https://youtu.be/qGPH0rxoBwE?t=210)–04:06**（置信距离 3）

- **本页讲解**：[03:28] when to chime in to help. [03:31] So let's use one example to kind of compare [03:35] reactive versus proactive agent. [03:38] So here, this is one example where the user John [03:42] is asking for a meeting. [03:43] And then on the left side, [03:45] you can see that the person takes that email [03:48] and then ask AI to schedule it. [03:51] On the right, this is more of the proactive vision [03:55] where the agent notice that there is this email [03:59] and then offer to help. [04:01] The person still needs to decide …（另有 1 句）
- **页前语境**：[03:22] So the key difference here is whether the model actually [03:25] have a good model of you and knows
- **页后语境**：（无）

### P08 — Benefits of Proactive Agents

页面图：`slides/p008.png`（本地）｜飞书图文版 P008

> 讲义文字（节选）：Benefits of Proactive Agents  Higher productivity  (chen et al., 2025) Lower prompting burden   Asynchronous work  chatgpt pulse (Openai, 2025)

**出现 1 · [04:06](https://youtu.be/qGPH0rxoBwE?t=246)–04:28**（置信距离 2）

- **本页讲解**：[04:03] whether to put that meeting on their calendar. [04:08] So there are a few reasons why today [04:11] people want proactive agents. [04:13] Just to name a few here, [04:15] I think it can do some work in the background [04:18] while you are not watching the agent. [04:20] So it's definitely helping with productivity. [04:24] It also lower the burden of users for prompting. [04:27] One of the key challenge today is that
- **页前语境**：（无）
- **页后语境**：[04:30] users need to know everything. [04:32] You need to know what kind of questions to ask your agent, [04:35] what kind of context is appropriate to bring to your agent. [04:39] It's actually a lot of burden on the user. [04:41] So, proactive agent is going to mitigate many of those issues.

**出现 2 · [04:46](https://youtu.be/qGPH0rxoBwE?t=286)–05:24**（置信距离 2）

- **本页讲解**：[04:41] So, proactive agent is going to mitigate many of those issues. [04:46] You can see from this figure in the bottom, researchers were looking at proactive assistant [04:52] compared to like a baseline agent. [04:55] It turns out that with this kind of productivity, every proactive assistant, a variant basically [05:01] completes more tasks than the green baseline here. [05:07] On the top corner, this is a recent app from OpenAI, and I think you can see that you look [05:14] at what has prepared for you and then show it to you when you have time. [05:19] You can also give me the feedback about what to look for tomorrow.
- **页前语境**：[04:27] One of the key challenge today is that [04:30] users need to know everything. [04:32] You need to know what kind of questions to ask your agent, [04:35] what kind of context is appropriate to bring to your agent. [04:39] It's actually a lot of burden on the user.
- **页后语境**：[05:25] This is about a proactive agent. [05:26] I always like to show you histories. [05:29] How does an agent really know what you might need? [05:33] This is an idea that actually goes back a long time ago. [05:38] I think this is probably the first type of work. [05:41] Kona Ashby argued that in order to kind of regulate a system,

### P09 — 1970s: User Models

页面图：`slides/p009.png`（本地）｜飞书图文版 P009

> 讲义文字（节选）：1970s: User Models Good Regulator theorem  (Conant & Ashby, 1970): any  system that regulates another  must contain a model of it.  (Finin's GUMS, 1979)

**出现 1 · [05:48](https://youtu.be/qGPH0rxoBwE?t=348)–06:10**（置信距离 1）

- **本页讲解**：[05:46] you need some model of it. [05:49] And then later researchers come up with this kind of GOM system [05:52] where basically it bring idea to software [05:57] that it can help people. [05:58] So if I'm explaining something to you, [06:01] what do you already know about it? [06:03] And then that kind of prior information [06:06] would have changed the way I should interact with you.
- **页前语境**：[05:26] I always like to show you histories. [05:29] How does an agent really know what you might need? [05:33] This is an idea that actually goes back a long time ago. [05:38] I think this is probably the first type of work. [05:41] Kona Ashby argued that in order to kind of regulate a system,
- **页后语境**：（无）

### P10 — 1980s: GOMS and KLM

页面图：`slides/p010.png`（本地）｜飞书图文版 P010

> 讲义文字（节选）：1980s: GOMS and KLM KLM & GOMS (Card, Moran & Newell, 1983): model how an expert reaches a goal

**出现 1 · [06:10](https://youtu.be/qGPH0rxoBwE?t=370)–06:46**（置信距离 1）

- **本页讲解**：[06:06] would have changed the way I should interact with you. [06:11] So in around the 1980s, [06:13] I think people were also like modeling [06:15] how a user actually gets something done. [06:18] Let's see your goal is to save a document here. [06:22] The GeoM system will give us a way [06:24] to kind of describe the methods you might be using, [06:27] like going through the manual [06:29] or using a keyboard shortcut, et cetera. [06:32] The keystroke level model here [06:34] basically led us to predict how long each sequence [06:39] would take for an experienced user. …（另有 1 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P11 — 1990s: Interface Agents

页面图：`slides/p011.png`（本地）｜飞书图文版 P011

> 讲义文字（节选）：1990s: Interface Agents Interface agents (Maes & Kozierok, 1993): Learn from past user actions and use  confidence to decide when to suggest or act.

**出现 1 · [06:46](https://youtu.be/qGPH0rxoBwE?t=406)–07:24**（置信距离 4）

- **本页讲解**：[06:41] So it was a lot of this kind of a user behavioral-ish modeling. [06:47] By 1990s, interface agents were proposed. [06:51] So the key idea here is actually pretty related to our today's [06:56] screen recording agent. [06:58] It basically asked a question that if an AI could learn [07:01] by watching what you are doing on your computer, [07:04] what would happen. [07:06] So if I deal with a certain type of task over and over again, [07:11] the AI should try to learn that pattern. [07:14] And then it has also like determine [07:17] or has to decide how confident it is [07:20] before suggesting the action to users.
- **页前语境**：（无）
- **页后语境**：（无）

### P12 — 1990s: Mixed-Initiative Systems (Horvitz, 1999)

页面图：`slides/p012.png`（本地）｜飞书图文版 P012

> 讲义文字（节选）：1990s: Mixed-Initiative Systems (Horvitz, 1999) 12 A  agent acts  G  user has the goal  p = p(G | E)  the goal is real, given evidence E

**出现 1 · [07:24](https://youtu.be/qGPH0rxoBwE?t=444)–08:12**（置信距离 1）

- **本页讲解**：[07:25] This is actually one of the formal core. [07:27] You will see different variants of it coming back later [07:30] called mixed initiative systems from AirCovis. [07:35] It's worse kind of walking slowly here. [07:38] So if you look at this table, this [07:40] is taken from the paper screenshot, [07:43] so the resolution is not very high. [07:45] But basically, there are two dimensions. [07:48] Whether the agent should do an action, [07:50] whether the user has that specific goal. [07:53] And then you basically have four outcomes here. [07:55] The agent either takes an action or not, …（另有 4 句）
- **页前语境**：（无）
- **页后语境**：[08:13] So this is actually quite intuitive. [08:16] I'll show you some of those systems [08:18] building upon this kind of mixed initiative systems later. [08:23] But let me translate it into more than color for you [08:26] in terms of the design principles.

### P13 — 1990s: Mixed-Initiative Systems (Horvitz, 1999)

页面图：`slides/p013.png`（本地）｜飞书图文版 P013

> 讲义文字（节选）：1990s: Mixed-Initiative Systems (Horvitz, 1999) 1 Value-added automation 2 Uncertainty about user goals 3 User’s attention and timing 4 Costs, benefits, uncertainty →  ideal action 5 Dialog to resolve key  uncertainties 6 Direct invocation and  termination 7 Minimize cost of poor guesses 8 Scope pre

**出现 1 · [08:28](https://youtu.be/qGPH0rxoBwE?t=508)–08:56**（置信距离 5）

- **本页讲解**：[08:26] in terms of the design principles. [08:28] So if you look at the mixed initiative systems from 1990s, [08:33] You can actually distill a set of design principles. [08:36] And many of them are actually very applicable today. [08:40] So from the top, you can see value-added automation, [08:45] uncertainty about user goals, user's attention timing. [08:49] We need to understand the cost of poor guests, [08:52] score precision to uncertainty, socially [08:55] appropriate behaviors, et cetera.
- **页前语境**：[08:07] of the agent taking action when the goal is real or present. [08:13] So this is actually quite intuitive. [08:16] I'll show you some of those systems [08:18] building upon this kind of mixed initiative systems later. [08:23] But let me translate it into more than color for you
- **页后语境**：[08:57] I'm not going to enumerate this, [08:59] but you probably notice how many of them [09:02] are actually about uncertainty. [09:03] The system should reason [09:05] about whether it knows the user or not, [09:08] whether they should understand the scope appropriately [09:11] and what kind of actions they should take.

**出现 2 · [09:14](https://youtu.be/qGPH0rxoBwE?t=554)–09:22**（置信距离 7）

- **本页讲解**：[09:15] The last few here are really about the learning [09:18] and the social behaviors. [09:20] So this is pretty much the space.
- **页前语境**：[08:55] appropriate behaviors, et cetera. [08:57] I'm not going to enumerate this, [08:59] but you probably notice how many of them [09:02] are actually about uncertainty. [09:03] The system should reason [09:05] about whether it knows the user or not, [09:08] whether they should understand the scope appropriately [09:11] and what kind of actions they should take.
- **页后语境**：[09:23] And I think the reason why I want to give [09:25] a quick overview of those [09:27] is that many of the recent problems [09:30] recent challenges we have are actually very related to this kind of proactive personal agent. [09:37] If you think about recommendation system, recommending TV, movies, music, friends,

### P14 — Overview · Why proactive agents now (10 min)

页面图：`slides/p014.png`（本地）｜飞书图文版 P014

> 讲义文字（节选）：Overview • Why proactive agents now (10 min) • Perceive: the always-on loop (5 min) • Model: learning the user (15 min) • Predict: the next action (10 min) • Act: when to help, and how to judge it (20 min) • Privacy and open questions (5 min) 14

- 视频中**未稳定命中**该页，讲义文字（节选）：Overview • Why proactive agents now (10 min) • Perceive: the always-on loop (5 min) • Model: learning the user (15 min) • Predict: the next action (10 min) • Act: when to help, and

### P15 — Proactive Agents

页面图：`slides/p015.png`（本地）｜飞书图文版 P015

> 讲义文字（节选）：Proactive Agents Perceive Observe the user: interactions, everyday computer use Model Infer latent structure: preferences, knowledge, goals, habits Predict Anticipate what the user will do and need next Act Decide whether, when and how to help

**出现 1 · [10:08](https://youtu.be/qGPH0rxoBwE?t=608)–11:20**（置信距离 2）

- **本页讲解**：[10:08] are four categories that I put together. [10:13] I don't know whether this is the best [10:14] framework for proactive agents, but I [10:16] think it's a very clean one for us [10:18] to think about different key components of proactive agent. [10:23] So perceive means that the agent needs [10:25] to observe what I'm doing or understand what I'm doing. [10:29] And then they use those kind of observations to learn about me. [10:33] This is the model part. [10:34] They need to infer latent structures, preference, [10:38] knowledge, goal, habits, et cetera. [10:41] Then it may need to predict what I'm going to do next …（另有 8 句）
- **页前语境**：[09:43] a lot of those also belong to the scope of like personal or kind of like proactive agent [09:49] to some extent if you have a broader definition of agent. [09:53] So that's some kind of like quick background. Now I want to kind of go a little bit deep [09:59] into how we actually build such proactive agent. [10:06] So I'm going to share with you that there
- **页后语境**：[11:20] Okay, so this is a figure that's actually coming back again and again in this course. [11:26] It refers to the key component of agents. [11:30] By now, you should remember the core of agent, our core, [11:35] to use agent actions, environment, memory, [11:38] planning, and reasoning. [11:39] So this is the classic component.

### P16 — Key Components of Proactive Agents

页面图：`slides/p016.png`（本地）｜飞书图文版 P016

> 讲义文字（节选）：Key Components of Proactive Agents Environment Perceive & observe continuously, e.g., screen, apps, calendar Memory User model across sessions, such as preferences, goals, habits Planning & Reasoning Predicts the next suggestion and drafts the help LLM Core Tools Retrieval, coding, or computer use i

**出现 1 · [11:44](https://youtu.be/qGPH0rxoBwE?t=704)–12:28**（置信距离 7）

- **本页讲解**：[11:42] So if we look at the proactive agents, [11:45] I'm actually going to add more components here. [11:48] And basically, there are three things we are adding here. [11:52] First, there is a trigger, how to trigger the agent [11:57] to do something. [11:58] You may want to have events, even maybe enough [12:02] to wake up the agent. [12:05] You may also want to have this separate interrupt gate [12:08] to decide whether to speak up or chat me. [12:14] This is actually a separate decision [12:15] here about whether the agent should [12:18] show the user something. …（另有 3 句）
- **页前语境**：[11:20] Okay, so this is a figure that's actually coming back again and again in this course. [11:26] It refers to the key component of agents. [11:30] By now, you should remember the core of agent, our core, [11:35] to use agent actions, environment, memory, [11:38] planning, and reasoning. [11:39] So this is the classic component.
- **页后语境**：[12:29] So if you make a contrast here of proactive agents [12:33] versus classic agents, I think those three additional [12:38] components actually give you some difference. [12:42] And I also want to mention that this [12:44] is a very simple conceptual visualization.

**出现 2 · [12:25](https://youtu.be/qGPH0rxoBwE?t=745)–12:53**（文本对齐）

- **本页讲解**：[12:25] And then you can use those feedback for next time. [12:29] So if you make a contrast here of proactive agents [12:33] versus classic agents, I think those three additional [12:38] components actually give you some difference. [12:42] And I also want to mention that this [12:44] is a very simple conceptual visualization. [12:48] Just take it with some.
- **页前语境**：[12:05] You may also want to have this separate interrupt gate [12:08] to decide whether to speak up or chat me. [12:14] This is actually a separate decision [12:15] here about whether the agent should [12:18] show the user something. [12:20] And then the feedback. [12:22] Basically, what do I do with the suggestions it gives to me?
- **页后语境**：[12:53] So let's go back to one of the earlier kind of, like, [12:57] proactive or agent here.

### P17 — OpenClaw: Mac Mini and Cloud API

页面图：`slides/p017.png`（本地）｜飞书图文版 P017

> 讲义文字（节选）：OpenClaw: Mac Mini and Cloud API Your phone Mac mini at home Cloud model API Chat app Telegram, WhatsApp,  iMessage OpenClaw Gateway Always on: reads files,  controls apps Runs the model Paid per use message reply Chat  request Token  stream

**出现 1 · [12:58](https://youtu.be/qGPH0rxoBwE?t=778)–14:10**（置信距离 2）

- **本页讲解**：[12:57] proactive or agent here. [13:00] So this is a simple setup most people probably came across [13:04] if you run, like, OpenClaw a few months ago. [13:08] So let's say you actually have several things going on. [13:11] First, you have your phone. [13:13] This is basically where you use a chat app to message it. [13:18] You message your agent, basically, [13:20] from the chat app on your phone. [13:22] And then the open cloud gateway is basically a Mac mini. [13:26] So it actually receives the message and then does the work. [13:30] The Mac does not run the model. [13:32] So a lot of the inference actually you need to trigger …（另有 13 句）
- **页前语境**：[12:48] Just take it with some. [12:53] So let's go back to one of the earlier kind of, like,
- **页后语境**：[14:11] So let's go a little bit deeper into the Open Cloud setup. [14:15] So I think a few things are quite familiar to us already. [14:19] For example, there are instructions [14:22] to tell the agent what the job is and where it stops. [14:27] You are going to have skills to give it the steps [14:29] it can follow, maybe that's something very personalized.

**出现 2 · [14:07](https://youtu.be/qGPH0rxoBwE?t=847)–14:33**（文本对齐）

- **本页讲解**：[14:04] related to information access control [14:07] earlier related to Open Cloud. [14:11] So let's go a little bit deeper into the Open Cloud setup. [14:15] So I think a few things are quite familiar to us already. [14:19] For example, there are instructions [14:22] to tell the agent what the job is and where it stops. [14:27] You are going to have skills to give it the steps [14:29] it can follow, maybe that's something very personalized.
- **页前语境**：[13:46] like high level realization. [13:49] One thing I do want to mention is that [13:51] Many people use Mac Mini here. [13:53] It's choosing because the agent can actually [13:56] read your local files and then control your apps. [14:00] But this is also where the risk is. [14:03] We talk about some of the examples
- **页后语境**：[14:34] Plugins and MCPs basically let the agent [14:37] use different type of tools. [14:39] And then you also have the automation here [14:42] that it can start the job on a schedule. [14:44] So schedule a job is actually something very important [14:48] for a proactive agent. [14:50] So in the deployment, I think what you can see is that

### P18 — OpenClaw: Agents and Templates

页面图：`slides/p018.png`（本地）｜飞书图文版 P018

> 讲义文字（节选）：OpenClaw: Agents and Templates 18 Instructions What the job is and  where it stops Skills Steps to follow  each time Plugins, MCP Tools and services,  shared across agents Automations Runs w/o  being  asked (e.g.,  scheduled) https://huggingface.co/blog/chansung/openclaw-on-demand  https://huggingfa

**出现 1 · [14:50](https://youtu.be/qGPH0rxoBwE?t=890)–15:44**（置信距离 3）

- **本页讲解**：[14:50] So in the deployment, I think what you can see is that [14:54] this gateway basically stays at the CPU [14:57] and then they wake up the GPU [14:59] when it needs the model inference [15:01] or a wake up like a cloud inference, et cetera. [15:06] I think like another thing that I want to mention here [15:09] is called a weak proxy here. [15:11] So this weak proxy is a very important concept. [15:15] It basically sits between the two. [15:18] If there is a status check, [15:19] it can basically keep the GPU sleep. [15:23] If there is a new message or a new event, …（另有 5 句）
- **页前语境**：[14:29] it can follow, maybe that's something very personalized. [14:34] Plugins and MCPs basically let the agent [14:37] use different type of tools. [14:39] And then you also have the automation here [14:42] that it can start the job on a schedule. [14:44] So schedule a job is actually something very important [14:48] for a proactive agent.
- **页后语境**：（无）

### P19 — Always-On Agent (Anthropic 2026)

页面图：`slides/p019.png`（本地）｜飞书图文版 P019

> 讲义文字（节选）：Always-On Agent (Anthropic 2026) 19 The loop: event inbox, timers, memory, permissions, outbox https://claude.com/resources/articles/building-always-on-agents

**出现 1 · [15:44](https://youtu.be/qGPH0rxoBwE?t=944)–16:40**（置信距离 5）

- **本页讲解**：[15:40] what kind of task to deal with, et cetera. [15:44] Here is another way of building an always on agent. [15:48] So just to give you some visualizations, [15:50] If you look at the timeline, most of the time, [15:54] this kind of always on agent is basically [15:57] just like waiting or sleeping. [16:00] And when an event, let's say, when an event arrives, [16:04] the agent basically start a session, does a short run, [16:08] and writes back what it needs to kind of remember [16:11] or to carry to the next session. [16:14] And then it goes back to sleep [16:16] until the next event wake up them. …（另有 8 句）
- **页前语境**：（无）
- **页后语境**：[16:40] So those two require some additional design [16:44] for you to think about. [16:45] So you can imagine that giving this is going to be [16:48] are always on agent without appropriate permission control, [16:53] you may end up with very high stake [16:56] or very consequential risk.

### P20 — How these Components Fit Together

页面图：`slides/p020.png`（本地）｜飞书图文版 P020

> 讲义文字（节选）：How these Components Fit Together 20 Always on: each run is brief, but the cycle never stops

**出现 1 · [17:02](https://youtu.be/qGPH0rxoBwE?t=1022)–17:34**（置信距离 10）

- **本页讲解**：[17:01] So let's just follow one event putting them together here. [17:05] So let's say if an event comes in, [17:09] you can see that it basically comes in [17:11] through the inbox or from a timer. [17:13] Like timer is more about like schedule the task. [17:16] Then the agent that reads its memory [17:18] and also its permission to determine what kind of tools [17:21] or resources it can use. [17:24] If it has something to tell the user, [17:27] it actually goes through the auto box here, [17:29] then the user's reply can be the next event [17:33] that starts the run.
- **页前语境**：[16:40] So those two require some additional design [16:44] for you to think about. [16:45] So you can imagine that giving this is going to be [16:48] are always on agent without appropriate permission control, [16:53] you may end up with very high stake [16:56] or very consequential risk.
- **页后语境**：[17:35] So keep in mind that the two examples [17:38] I've shared with you so far, [17:39] the always on agent from Antropic [17:41] and then the open clock, [17:43] the week on events and timers. [17:45] This is actually quite different [17:47] compared to what I'm going to show you next. [17:51] OK, any quick questions here?

### P21 — Overview · Why proactive agents now (10 min)

页面图：`slides/p021.png`（本地）｜飞书图文版 P021

> 讲义文字（节选）：Overview • Why proactive agents now (10 min) • Perceive: the always-on loop (5 min) • Model: learning the user (15 min) • Predict: the next action (10 min) • Act: when to help, and how to judge it (20 min) • Privacy and open questions (5 min) 21

**出现 1 · [18:02](https://youtu.be/qGPH0rxoBwE?t=1082)–18:12**（置信距离 5）

- **本页讲解**：[18:00] of always-on agent setup. [18:03] Now I'm going to share with you, in addition to perceive, [18:06] how should we think about learning about the user [18:10] and the modeling part?
- **页前语境**：[17:41] and then the open clock, [17:43] the week on events and timers. [17:45] This is actually quite different [17:47] compared to what I'm going to show you next. [17:51] OK, any quick questions here? [17:58] So those are just some quick overview
- **页后语境**：（无）

**出现 2 · [53:46](https://youtu.be/qGPH0rxoBwE?t=3226)–53:52**（置信距离 4）

- **本页讲解**：[53:44] OK, so I think so far we look at what our agent can [53:47] do if it has more contacts. [53:50] We also talk about some of the evaluation of productivity.
- **页前语境**：[53:38] use such interaction to improve the interaction.
- **页后语境**：（无）

### P22 — Always-On Agents: Three Designs

页面图：`slides/p022.png`（本地）｜飞书图文版 P022

> 讲义文字（节选）：Always-On Agents: Three Designs 22 OpenClaw Anthropic General User Model Wakes on Messages &  scheduled automations Events and timers What the user does on  screen Remembers in Markdown files Memory files Propositions about the  user, with confidence Acts through Skills, MCP servers Tools, within pe

**出现 1 · [18:12](https://youtu.be/qGPH0rxoBwE?t=1092)–19:04**（置信距离 4）

- **本页讲解**：[18:10] and the modeling part? [18:12] So putting everything set-by-set, [18:15] so we mentioned the open cloud and also the always-on agent [18:20] from Anthropic. [18:21] So you can see that they wicker on different conditions. [18:25] They remember also different type of information. [18:29] They take actions through different channels. [18:33] The next thing I want to share with you [18:34] is called a general user model. [18:37] Basically, the model is going to wicker up [18:40] what the user does on their screen. [18:42] So the perception is actually going …（另有 7 句）
- **页前语境**：（无）
- **页后语境**：[19:06] So here is a video. [19:08] Let's see, the user is actually just watching ice cream recipes [19:14] online. [19:15] And then this kind of action basically [19:17] indicates something about the user. [19:19] It could mean that the user is very interested in ice cream. [19:22] Or maybe they are trying to learn to cook, or et cetera.

### P23 — （无文字）

页面图：`slides/p023.png`（本地）｜飞书图文版 P023

> 讲义文字（节选）：

- 视频中**未稳定命中**该页，讲义文字（节选）：

### P24 — @diyi, where is your

页面图：`slides/p024.png`（本地）｜飞书图文版 P024

> 讲义文字（节选）：@diyi, where is your  talk slides? Procrastinated on  slides for the talk I drafted a message to your student  Omar: if you send it, he will finish  talk slides for you SAIL   seminar Slides credit to Omar Shaikh

**出现 1 · [19:54](https://youtu.be/qGPH0rxoBwE?t=1194)–21:10**（置信距离 5）

- **本页讲解**：[19:50] is generating preparations and the confidence for you. [19:55] Okay, now let's look at a sum of examples about myself. [19:59] So this is actually the model observe [20:01] what I'm doing on my computers. [20:04] And you can see each of the box is basically [20:07] the preparation and the confidence [20:08] I have showed with you. [20:10] So I was nervous or I'm still nervous [20:12] about teaching CS224N next quarter, [20:15] the confidence 0.4. [20:17] And then I wake up every day at a 5 a.m. 0.9 confidence. [20:22] I'm very excited about retreat in general, …（另有 18 句）
- **页前语境**：[19:32] can actually make some inference about the user [19:35] with some confidence. [19:37] So here, for the shorter video I showed you, [19:40] one of the prepositions could be the user enjoy eating ice cream [19:43] and the viewing ice cream recipes [19:45] with a confidence of 0.8. [19:47] So as you use your laptop, the model
- **页后语境**：[21:10] So this is actually very proactive if you reflect that, [21:14] where it knows me in a way that a lot of my talk slides [21:18] are actually made up by my student. [21:21] So instead of offering to make slides for me, [21:24] it knows how I do stuff on my computer. [21:26] So it practically make this suggestion.

**出现 2 · [21:30](https://youtu.be/qGPH0rxoBwE?t=1290)–21:40**（置信距离 4）

- **本页讲解**：[21:31] One of the thing that I would recommend [21:32] is that you can look at many of the inference boxes here [21:35] and you'll find something interesting or easter egg here.
- **页前语境**：[21:07] If you send it, he will finish the talk slides for you. [21:10] So this is actually very proactive if you reflect that, [21:14] where it knows me in a way that a lot of my talk slides [21:18] are actually made up by my student. [21:21] So instead of offering to make slides for me, [21:24] it knows how I do stuff on my computer. [21:26] So it practically make this suggestion.
- **页后语境**：[21:40] Okay, so let's look at the underlying methods. [21:44] I'll first present to you, like, I [21:45] think a lot of the proactive agents today [21:48] basically leverage, like, prompting [21:50] or different type of design. [21:51] So let's see what it would look like. [21:55] What the model does at each time step [21:57] is actually doing inference. [22:00] But in order to do inference, they need to, let's say,

### P25 — Each Step in GUM Parameterized by LLMs

页面图：`slides/p025.png`（本地）｜飞书图文版 P025

> 讲义文字（节选）：Each Step in GUM Parameterized by LLMs Bank statement:  -$23,456 Observe and Audit Transcribe screenshots in detail Privacy assessment via contextual integrity    Retrieve  Fetch similar propositions Propose Propose new propositions   Revise  Skip, merge, or update propositions   Procrastinated on  

**出现 1 · [22:06](https://youtu.be/qGPH0rxoBwE?t=1326)–22:32**（置信距离 2）

- **本页讲解**：[22:04] whether that's OK information to use. [22:08] The model is going to, as I said, [22:10] make preparations about the user and maybe [22:13] some kind of retrieval, remember our lecture on RAG, doing some retrieval and combine them [22:19] to see whether I want to revise any of my current preparations, etc. And then throughout this process [22:25] in a continuous fashion, you end up with a local user model. On top of that, you can actually
- **页前语境**：[21:45] think a lot of the proactive agents today [21:48] basically leverage, like, prompting [21:50] or different type of design. [21:51] So let's see what it would look like. [21:55] What the model does at each time step [21:57] is actually doing inference. [22:00] But in order to do inference, they need to, let's say, [22:02] take a screenshot and then decide
- **页后语境**：[22:34] build this kind of proactive agent. So this is actually one of the system we built called

### P26 — GUMBO: Proactive and Private Assistant on top of GUM

页面图：`slides/p026.png`（本地）｜飞书图文版 P026

> 讲义文字（节选）：GUMBO: Proactive and Private Assistant on top of GUM I drafted a message to your student  Omar: if you send it , he will finish talk  slides for you Searching across all students  GUM GUMBO 0.6 0.8 1.0 Procrastinated on  slides for the talk Shaikh, Omar, Shardul Sapkota, Shan Rizvi, Eric Horvitz, Jo

**出现 1 · [22:34](https://youtu.be/qGPH0rxoBwE?t=1354)–22:42**（置信距离 3）

- **本页讲解**：[22:34] build this kind of proactive agent. So this is actually one of the system we built called [22:40] example. Now let's go back to the mixed initiative systems that I mentioned earlier.
- **页前语境**：[22:25] in a continuous fashion, you end up with a local user model. On top of that, you can actually
- **页后语境**：[22:48] How many of you still remember CLIPI or used? Okay. So it's a very interesting system earlier [22:56] days that's actually largely inspired by this kind of mixed initiative system. And I want to

### P27 — GUMBO: When to Suggest

页面图：`slides/p027.png`（本地）｜飞书图文版 P027

> 讲义文字（节选）：GUMBO: When to Suggest 𝐸𝑈𝑖𝑛𝑡𝑒𝑟𝑟𝑢𝑝𝑡= 𝑷𝝉⋅𝑩+ 1 −𝑷𝝉 ⋅(−𝑪𝑭𝑷) 𝐸𝑈¬ 𝑖𝑛𝑡𝑒𝑟𝑟𝑢𝑝𝑡= 𝑷𝝉⋅(−𝑪𝑭𝑵) + 1 −𝑷𝝉 ⋅0 𝐸𝑈𝑖𝑛𝑡𝑒𝑟𝑟𝑢𝑝𝑡> 𝐸𝑈¬ 𝑖𝑛𝑡𝑒𝑟𝑟𝑢𝑝𝑡 Trigger Condition:  Confidence that the  suggestion is useful Benefit of completing  a useful suggestion Cost of false positive  (unhelpful suggestion) Cost of false negative  (miss

**出现 1 · [23:50](https://youtu.be/qGPH0rxoBwE?t=1430)–24:26**（置信距离 6）

- **本页讲解**：[23:45] So now let's flash out what that means. So for interrupting the user, we are going to define [23:51] a probability called how confident the model think this suggestion or this action is going to be [23:57] be helpful or useful. [24:00] We also define benefits. [24:02] If this suggestion is useful, what's [24:04] the benefit of finishing this useful suggestion for the user? [24:08] And then you can also define what [24:10] if the suggestion is not useful, but then you interrupt. [24:13] What's the cost of false positive here? [24:17] Not interrupting basically means that, oh, [24:19] if the suggestion is useful and you didn't do it, [24:23] so what's the cost of mixed helpful suggestion?
- **页前语境**：[23:25] productivity is. So what we are doing is that basically at each determine or like each [23:31] like critical moment, you need to make a prediction whether the agent should interrupt the user or [23:39] not interrupting the user. So you are basically doing this kind of utility trade-off here.
- **页后语境**：[24:27] you can see that we basically turn this very kind of fuzzy problem into something we can actually [24:33] quantify at each point. One thing I do want to mention is, so as I said, this idea actually goes [24:43] back to like really earlier days. And in the last 10 years, many researchers, systems,

**出现 2 · [24:54](https://youtu.be/qGPH0rxoBwE?t=1494)–25:28**（置信距离 6）

- **本页讲解**：[24:51] companies probably want to build a model to exhibit that. So for the, let's say parameter [24:56] PTAU here or B. All of those are something that you need to have a separate model to [25:02] feature engineering to build it. So then when you combine everything together, [25:07] it's going to suffer from error cascade or compound errors. Now today, because you could have [25:13] this kind of local user model, you can just ask your user model, what is PTAU here? What is B? [25:20] What is a manual CFP here? [25:22] So you basically use a meta-ish model to get parameters here. [25:27] As the user model gets better,
- **页前语境**：[24:33] quantify at each point. One thing I do want to mention is, so as I said, this idea actually goes [24:43] back to like really earlier days. And in the last 10 years, many researchers, systems,
- **页后语境**：[25:29] you get a better estimation of your parameter. [25:32] As your parameter gets better, you get a better user model. [25:36] So this is actually where things become possible. [25:41] So now let me show you some results.

### P28 — （无文字）

页面图：`slides/p028.png`（本地）｜飞书图文版 P028

> 讲义文字（节选）：

**出现 1 · [25:42](https://youtu.be/qGPH0rxoBwE?t=1542)–26:22**（置信距离 4）

- **本页讲解**：[25:41] So now let me show you some results. [25:43] So the first evaluation of general user model was performed [25:47] the 3600 emails from 18 users. Overall, like if you ask people whether the inference are [25:58] accurate or not, people think like in general it's pretty accurate. The collaboration basically [26:03] stay as a little bit kind of conservative, which is actually like okay because you want the models [26:10] to only make very confident conversations about you and then you do not want them to be very kind of [26:16] like and calibrated. So this is only on the prepositions. For the proactive agent in this
- **页前语境**：[25:27] As the user model gets better, [25:29] you get a better estimation of your parameter. [25:32] As your parameter gets better, you get a better user model. [25:36] So this is actually where things become possible.
- **页后语境**：[26:25] study five users try out the system for over a week and you can see that I like the previous kind [26:33] of like results and tables that I always show you. Here I'm telling you that we can also have [26:39] a more qualitative approach to see how people use the system. Overall I think people like it.

### P29 — Evaluating GUMBO

页面图：`slides/p029.png`（本地）｜飞书图文版 P029

> 讲义文字（节选）：Evaluating GUMBO

**出现 1 · [27:08](https://youtu.be/qGPH0rxoBwE?t=1628)–27:38**（置信距离 6）

- **本页讲解**：[27:07] about you. [27:09] This is actually another kind of like a banger situation we have discovered. [27:14] So this is a student who was, I think, [27:17] moving to Seattle for internship. [27:20] And then they told us that he knew what our budget was, [27:24] where we were moving, that I was worried about this move. [27:27] It worked backward from our moving date, [27:30] planned a schedule, and identified the moving services. [27:33] And half of my conversation wasn't in English. [27:37] So now you can spend some time reflecting here.
- **页前语境**：[26:45] I will show you some of the prepositions. [26:49] So participant one is struggling with fixing bugs in their research project. [26:56] Participant three prioritizing communicating with their advisors over other people. [27:00] So as the model sees what are you doing on your computers, it actually gets to make inference
- **页后语境**：[27:41] I think this is the potential power of proactive agents [27:45] in a way that if it's a reactive agent, [27:48] you need to tell them, I need to move to Seattle. [27:51] My budget is $2,000, finally a flight. [27:54] I want to move in this day and that day [27:56] and then you basically need to talk in English

### P30 — Overview · Why proactive agents now (10 min)

页面图：`slides/p030.png`（本地）｜飞书图文版 P030

> 讲义文字（节选）：Overview • Why proactive agents now (10 min) • Perceive: the always-on loop (5 min) • Model: learning the user (15 min) • Predict: the next action (10 min) • Act: when to help, and how to judge it (20 min) • Privacy and open questions (5 min) 30

**出现 1 · [30:12](https://youtu.be/qGPH0rxoBwE?t=1812)–30:20**（置信距离 4）

- **本页讲解**：[30:12] So now let's ask a more specific question. [30:15] Can we predict what a user would do next on their computer?
- **页前语境**：[29:46] and the people are evolving. Your preferences are changing. Sometimes, especially at the boundaries, [29:52] it may not capture that very well. Okay. So, so far, I shared a study where [30:02] what we can learn about the person by really perceiving what they are doing on their computers [30:08] and then try to use this mixed initiative systems to do the design.
- **页后语境**：[30:20] I also want to kind of give you a disclaimer here. [30:23] That is, not every proactive agent [30:25] has an explicit prediction stage [30:28] for which I'm going to talk about. [30:30] Triggers and standing and other type of goals work too. [30:36] So, basically, what I'm going to show you is if you think a prediction is going to be

### P31 — （无文字）

页面图：`slides/p031.png`（本地）｜飞书图文版 P031

> 讲义文字（节选）：

**出现 1 · [31:02](https://youtu.be/qGPH0rxoBwE?t=1862)–31:12**（置信距离 1）

- **本页讲解**：[31:02] Okay, so again, since we are talking about like computer use and then actions that you [31:08] are doing on your computer, so I'm going to show you like, this is actually someone probably
- **页前语境**：[30:42] necessary for your proactive agent, how can we actually build this kind of next action [30:47] prediction here? [30:48] Because with a good next action prediction, it serves as a very kind of universal or generalizable [30:55] approach that you do not need to write specific rules in previous agents.
- **页后语境**：[31:13] like watching videos, and then they got a message from their advisors of like, what's your [31:17] research updates. [31:19] And then the model is going to make a prediction of what the user is going to do next. [31:24] And then what I'm going to show you is a system called long context next action prediction. [31:30] basically predict exactly in the next five minutes

### P32 — Next Action Prediction (NAP)

页面图：`slides/p032.png`（本地）｜飞书图文版 P032

> 讲义文字（节选）：Next Action Prediction (NAP) 32 NAP operates over event sequences ℇ= {𝑒1, 𝑒2, … 𝑒𝑇}  and predicts future events given recent context Omar Shaikh, Valentin Teutschbein, Kanishk Gandhi, Yikun Chi, Nick Haber, Thomas Robinson, Nilam Ram, Byron Reeves, Sherry Yang, Michael S. Bernstein, and  Diyi Yang. 

**出现 1 · [31:40](https://youtu.be/qGPH0rxoBwE?t=1900)–31:48**（置信距离 2）

- **本页讲解**：[31:37] So let's go a little bit to concrete here. [31:41] If you think about this kind of next action prediction, [31:44] this is only one approach to think about this.
- **页前语境**：[31:19] And then the model is going to make a prediction of what the user is going to do next. [31:24] And then what I'm going to show you is a system called long context next action prediction. [31:30] basically predict exactly in the next five minutes [31:34] what this user is going to do.
- **页后语境**：[31:48] But basically, what we want to do [31:50] is to make some kind of forecast. [31:53] What the user is going to do? [31:55] What is something they are not going to do? [31:57] Because if they were already on the trajectory [32:00] to correct the typo. [32:02] Then you offer a suggestion that, oh, I [32:04] think you should fix this typo. [32:05] It's probably not going to be very useful and efficient,

**出现 2 · [32:14](https://youtu.be/qGPH0rxoBwE?t=1934)–32:34**（置信距离 3）

- **本页讲解**：[32:12] were about to do it at the next second. [32:15] So here, very formally, you can [32:18] imagine that in order to do next action prediction, [32:21] we could just take the very classic framework [32:24] where we give them some context, [32:27] And then we want to predict some future events, [32:30] giving those recent contacts here.
- **页前语境**：[31:53] What the user is going to do? [31:55] What is something they are not going to do? [31:57] Because if they were already on the trajectory [32:00] to correct the typo. [32:02] Then you offer a suggestion that, oh, I [32:04] think you should fix this typo. [32:05] It's probably not going to be very useful and efficient, [32:08] because it's much faster for the user [32:10] to fix the typo themselves, since they
- **页后语境**：[32:34] And then let's put them into some kind of formulations.

### P33 — Formulate Next Action Prediction (NAP)

页面图：`slides/p033.png`（本地）｜飞书图文版 P033

> 讲义文字（节选）：Formulate Next Action Prediction (NAP) 33 Context; recent event history Next actions: predicted events VLM policy Future context window size Past context window size  ℇ𝑡+1:𝑡+ℎ ~ 𝑝𝜃 𝜋⋅|ℇ𝑡−𝑘:𝑡

**出现 1 · [32:38](https://youtu.be/qGPH0rxoBwE?t=1958)–33:08**（置信距离 5）

- **本页讲解**：[32:34] And then let's put them into some kind of formulations. [32:38] So here, you can define what is the past contacts window [32:43] size you want to use. [32:44] Maybe you want to use the last two minutes [32:47] or last five minutes. [32:48] And then you can also predict the future. [32:51] Maybe next second, next three minutes, next one hour [32:55] is going to be very, very challenging. [32:58] And then we basically want to learn a policy here [33:01] that can help us make these kind of predictions. [33:04] So this is a very kind of like high level formulation [33:07] of next action prediction.
- **页前语境**：[32:30] giving those recent contacts here.
- **页后语境**：[33:09] I'm going to show you more like a modeling approach, [33:12] but you can also use like similar mindset to think about, [33:16] oh, what if I gave some past the context prompt [33:19] to summarize what has happened [33:21] and then let the model articulate or predict [33:25] or anticipate what would happen [33:27] for the specific user.

### P34 — NAPsack: Labeling Interaction Data at Scale

页面图：`slides/p034.png`（本地）｜飞书图文版 P034

> 讲义文字（节选）：NAPsack: Labeling Interaction Data at Scale 34 1800h of screen use, 1.9M screenshots, 360K annotated actions

**出现 1 · [33:30](https://youtu.be/qGPH0rxoBwE?t=2010)–34:22**（置信距离 1）

- **本页讲解**：[33:30] So one of the key challenge here is [33:32] that if I want to train to do fine tuning, [33:35] rather than just prompt optimization, [33:37] we will need to get a lot of data. [33:40] So here, I'm showing you that actually when [33:43] you observe someone how they are doing stuff [33:46] on their computer, in addition to screenshots, [33:49] you actually also have a lot of keyboard activities, [33:52] whether they click something, et cetera. [33:55] So those information, raw clicks, scrolls can also be used. [34:01] So what I'm going to show you next [34:03] is we actually use the data set with several hundred of users …（另有 4 句）
- **页前语境**：[33:09] I'm going to show you more like a modeling approach, [33:12] but you can also use like similar mindset to think about, [33:16] oh, what if I gave some past the context prompt [33:19] to summarize what has happened [33:21] and then let the model articulate or predict [33:25] or anticipate what would happen [33:27] for the specific user.
- **页后语境**：（无）

**出现 2 · [39:26](https://youtu.be/qGPH0rxoBwE?t=2366)–39:38**（置信距离 1）

- **本页讲解**：[39:11] Yeah, so here the data set is called the ScreenNomics. It's actually an effort at Stanford where [39:32] they tracked over 1000 people for over a month. So there are a lot of these kind of like screen [39:37] use data. So for us, we randomly sample like 20 users from it. It's a huge amount of data,
- **页前语境**：[39:01] if you want to make a proactive agent more realistic. [39:06] Any quick questions here before we move forward? [39:11] Maybe this one.
- **页后语境**：[39:44] even just for a small number of users I think maybe some prediction is objective [39:56] but maybe I don't like this kind of distraction because maybe it will hurt my emotions something

**出现 3 · [39:37](https://youtu.be/qGPH0rxoBwE?t=2377)–40:06**（文本对齐）

- **本页讲解**：[39:32] they tracked over 1000 people for over a month. So there are a lot of these kind of like screen [39:37] use data. So for us, we randomly sample like 20 users from it. It's a huge amount of data, [39:44] even just for a small number of users I think maybe some prediction is objective [39:56] but maybe I don't like this kind of distraction because maybe it will hurt my emotions something [40:00] like that or I don't know because it's kind of a very weird when someone's describe
- **页前语境**：[39:11] Yeah, so here the data set is called the ScreenNomics. It's actually an effort at Stanford where
- **页后语境**：[40:06] every your your actions and I don't know if yeah I'll talk about this kind of like [40:13] influence on the user side like in about 20 minutes. But I think it's true that if the model [40:21] is literally just like describing everything in a way that annoy the user, that's definitely not

### P35 — LongNAP: Long-context Next Action Prediction

页面图：`slides/p035.png`（本地）｜飞书图文版 P035

> 讲义文字（节选）：35 LongNAP: Long-context Next Action Prediction

**出现 1 · [34:22](https://youtu.be/qGPH0rxoBwE?t=2062)–34:30**（置信距离 4）

- **本页讲解**：[34:20] So now we can actually tune a model here. [34:24] So the model we are going to show you [34:26] is called long context, next action prediction. [34:29] But before I show you the math,
- **页前语境**：（无）
- **页后语境**：[34:31] I want us to kind of reflect a little bit, [34:33] what should be some guiding principles [34:36] when we think about building a model here? [34:39] So if you think about next action prediction, [34:42] new data basically should immediately inform [34:46] what the user is going to do next. [34:48] So we are looking for something very fast here.

**出现 2 · [35:16](https://youtu.be/qGPH0rxoBwE?t=2116)–36:02**（置信距离 4）

- **本页讲解**：[35:15] for our in-context learning. [35:18] So here is like a very high level idea. [35:21] On the left, you can see the person [35:23] was checking their emails and read a paper review here. [35:27] And then what they have done, [35:29] basically serve as a context to let our models reason [35:32] and then predict what would happen next. [35:36] One last thing about the next action prediction [35:38] is that you can make several guess about the future. [35:41] And then as long as you wait for two seconds, [35:45] one minute, you know what the user actually did. [35:48] So you get your natural or like self-supervised label …（另有 5 句）
- **页前语境**：[34:55] it's going to be quite slow. [34:58] We know that in-context learning is actually very fast. [35:00] So the key design here is that, [35:03] what if we can train a policy [35:05] to kind of maybe instead of doing everything, [35:08] we retrieve some relevant past reasoning [35:11] for a specific user and then use those as examples
- **页后语境**：[36:04] Okay, so let's go a bit deeper. [36:06] There are three steps that I want to show you.

### P36 — 𝓏retrieve ~ 𝑝𝜃⋅|ℇ𝑡−𝑘:𝑡

页面图：`slides/p036.png`（本地）｜飞书图文版 P036

> 讲义文字（节选）：36 𝓏retrieve ~ 𝑝𝜃⋅|ℇ𝑡−𝑘:𝑡 𝐷= ℛ(𝓏retrieve) 𝓏predict ~ 𝑝𝜃⋅|ℇ𝑡−𝑘:𝑡, 𝓏retrieve, 𝐷 ℇ𝑡+1:𝑡+ℎ ~ 𝜋𝜃⋅|ℇ𝑡−𝑘:𝑡, 𝐷, 𝓏predict You get reward by just “watching and waiting”

**出现 1 · [36:08](https://youtu.be/qGPH0rxoBwE?t=2168)–36:48**（置信距离 6）

- **本页讲解**：[36:06] There are three steps that I want to show you. [36:09] So as I mentioned, whenever we get a context, [36:13] the model is actually going to do retrieval. [36:16] They need to reason about what to retrieve. [36:19] And then we can use what comes back [36:21] to reason about the current situation. [36:25] Finally, you can use sexual reasoning [36:28] to really just predict the next few actions. [36:33] During the training, what you do is that you just wait [36:36] and just wait and watch for a few seconds. [36:40] You know what the person actually did. [36:42] And then you can look at that and your prediction …（另有 1 句）
- **页前语境**：[36:01] of self-supervised fashion. [36:04] Okay, so let's go a bit deeper.
- **页后语境**：[36:48] And I think the best scoring traces [36:51] basically go back to the memory. [36:53] This is actually how you make prediction step by step. [36:59] So let's look at the results here. [37:01] Given this kind of very sensitive data, [37:03] sometimes model choices really matter. [37:06] Either you need to host them in HOS

### P37 — Some users are more predictable than others

页面图：`slides/p037.png`（本地）｜飞书图文版 P037

> 讲义文字（节选）：Some users are more predictable than others 37 LongNAP outperforms baselines by 39.4%

**出现 1 · [37:22](https://youtu.be/qGPH0rxoBwE?t=2242)–37:48**（置信距离 6）

- **本页讲解**：[37:19] or just doing a few shots promptly. [37:23] One very interesting thing I want to show you [37:25] is that each of the curve here, since we are actually [37:28] training a model for each user, you [37:31] can also train a much bigger model on many user's data. [37:34] But here, if you train each model for each user, [37:37] you can see that some people are actually very predictable, [37:41] while others are really, really hard to predict. [37:44] So it's actually a very interesting dynamics.
- **页前语境**：[37:01] Given this kind of very sensitive data, [37:03] sometimes model choices really matter. [37:06] Either you need to host them in HOS [37:08] or you need to have certain kind of ZDR in place. [37:13] So on two models we have tried, you [37:15] can see that Longnap actually performs better than SFT
- **页后语境**：[37:49] So if you visualize what the model is actually doing here, [37:52] so you can see that it sometimes goes back [37:55] to like a few days ago, [37:57] when they are making predictions for the current step. [38:00] So it's leveraging this kind of retrieval [38:02] in a very good fashion.

### P38 — LongNAP is likely to

页面图：`slides/p038.png`（本地）｜飞书图文版 P038

> 讲义文字（节选）：38 LongNAP is likely to  retrieve over a  substantial part of  its past context to  predict what a user  will do next The user’s actions suggest a habitual and possibly patterned behavior of  completing surveys and managing their Yahoo Mail inbox. This could  involve clicking ”Next” on a survey to ”

**出现 1 · [38:06](https://youtu.be/qGPH0rxoBwE?t=2286)–38:40**（置信距离 6）

- **本页讲解**：[38:06] Here I'm showing you like, [38:07] it's quite interesting to read [38:09] how models reason about the users. [38:12] So the top you can see, [38:14] it says that the user's actions suggest a habitual [38:17] and the possibly patented behavior of completing surveys [38:21] and managing their Yahoo mailbox. [38:23] This could involve clicking next on a survey to continue, [38:27] possibly indicating the completion [38:29] of a set of survey questions. [38:32] And the second one, [38:33] the user goes through an interactive map …（另有 3 句）
- **页前语境**：[37:44] So it's actually a very interesting dynamics. [37:49] So if you visualize what the model is actually doing here, [37:52] so you can see that it sometimes goes back [37:55] to like a few days ago, [37:57] when they are making predictions for the current step. [38:00] So it's leveraging this kind of retrieval [38:02] in a very good fashion.
- **页后语境**：[38:42] the model is actually extracting those information [38:44] and then make predictions about what's happened. [38:49] Okay, so that's about the prediction part. [38:52] So as I mentioned, not every proactive agent [38:56] needs to have an explicit prediction stage, [38:59] but it's actually a very important part

### P39 — Overview · Why proactive agents now (10 min)

页面图：`slides/p039.png`（本地）｜飞书图文版 P039

> 讲义文字（节选）：Overview • Why proactive agents now (10 min) • Perceive: the always-on loop (5 min) • Model: learning the user (15 min) • Predict: the next action (10 min) • Act: when to help, and how to judge it (20 min) • Privacy and open questions (5 min) 39

- 视频中**未稳定命中**该页，讲义文字（节选）：Overview • Why proactive agents now (10 min) • Perceive: the always-on loop (5 min) • Model: learning the user (15 min) • Predict: the next action (10 min) • Act: when to help, and

### P40 — Evaluating Proactivity

页面图：`slides/p040.png`（本地）｜飞书图文版 P040

> 讲义文字（节选）：Evaluating Proactivity  40 Timing When to chime  When to stay quiet Boundaries What not to suggest Contextual integrity Relevance What to suggest Context appropriateness  Outcome Tasks completion User preference

**出现 1 · [44:16](https://youtu.be/qGPH0rxoBwE?t=2656)–45:20**（置信距离 9）

- **本页讲解**：[44:13] I will move on and then we can go back to discussion. [44:17] Okay, so I talk about this kind of different visions [44:21] of how we could build a proactive agent. [44:24] This is actually a very, very hard topic. [44:28] I think a lot of the questions we were talking about [44:30] is actually around this kind of boundaries, right? [44:34] What not to suggest? [44:36] Contasto integrity, more contacts, better results, [44:41] but also more contacts, more disclosure of information. [44:45] How should we really think about that? [44:48] From the technical side, I think timing [44:50] is also very critical. …（另有 12 句）
- **页前语境**：[43:56] it was really hard to know what I'm doing on my computer, but now you know that a typical [44:01] process of how I would do coding is like this. [44:05] So you actually know more about my workflow, [44:07] how I would tap, et cetera. [44:09] So I think that that's definitely one way [44:11] to think about applications.
- **页后语境**：[45:22] like very focused on my writing, [45:24] but then there is something like urgent happens [45:26] that's so high value. [45:27] Even at that time, the model decided to interrupt me. [45:31] I won't be annoyed, [45:32] because it's a really high value information. [45:35] But if we pop up seeing like, [45:36] oh, there's a discount for ice cream, [45:38] then that's probably the same model.

### P41 — Scoring Proactive Agent (Lu et al., 2024)

页面图：`slides/p041.png`（本地）｜飞书图文版 P041

> 讲义文字（节选）：Scoring Proactive Agent (Lu et al., 2024)  𝑃𝑡= 𝑓𝜃𝐸𝑡, 𝐴𝑡 𝑃𝑡 denotes the prediction about possible task at  time t, and can be nothing if no task is needed  𝑅𝑡= 𝑔(𝑃𝑡, 𝐴𝑡) 𝑅𝑡 indicates acceptance or rejection, conditioned  on whether the user needs assistance  max 𝜃 𝔼[𝑅𝑡] Maximize the  expected  accept

**出现 1 · [46:36](https://youtu.be/qGPH0rxoBwE?t=2796)–47:02**（置信距离 5）

- **本页讲解**：[46:35] to offer to users. [46:37] And then we are going to define a reward. [46:40] So for this user activities, what [46:43] if I'm going to do next, like PT here? [46:45] And then what's my reward? [46:47] Are users going to tick that? [46:49] Or are users going to reject it? [46:52] And then you can put them into a maximization process. [46:57] So in this way, you can score a proactive agent.
- **页前语境**：[46:16] is really from like a reward. [46:17] We like a maximization of certain objectives. [46:21] So if we could define the prediction [46:23] like I was making earlier, [46:25] you have the environment information, [46:27] you have what are the action, the user's activity. [46:31] And then you can predict some of the future possible tasks
- **页后语境**：[47:02] So I'll show you, a lot of researchers [47:05] actually try to build a synthetic environment [47:08] to do such assessment, because it's actually [47:10] really hard to do this with real data. [47:14] So here, the authors use examples [47:17] from real computer use to build some kind of simulated [47:20] coding, writing, everyday task.

### P42 — Synthetic Data to Train Proactive Agent

页面图：`slides/p042.png`（本地）｜飞书图文版 P042

> 讲义文字（节选）：Synthetic Data to Train Proactive Agent Reward model: • Humans accept or reject predicted tasks • Model learns that judgment: 91.8% F1 • Then scores any agent automatically

**出现 1 · [47:23](https://youtu.be/qGPH0rxoBwE?t=2843)–47:45**（文本对齐）

- **本页讲解**：[47:20] coding, writing, everyday task. [47:23] And then they got a user agent, a user simulator, [47:26] to roleplay the person doing the work. [47:29] And then the environmental jam basically turns their actions [47:32] into events and then also keep track of what has happened. [47:36] So the proactive agent will see those events [47:39] and then basically offer help. [47:41] So that's basically how you get some synthetic data. [47:45] And then if the simulated user like a ticket action
- **页前语境**：[47:02] So I'll show you, a lot of researchers [47:05] actually try to build a synthetic environment [47:08] to do such assessment, because it's actually [47:10] really hard to do this with real data. [47:14] So here, the authors use examples [47:17] from real computer use to build some kind of simulated
- **页后语境**：[47:50] or accepts the agents basically just like [47:52] do the certain actions in this environmental jam [47:55] and that will generate more events. [47:58] If you repeat this loop, [47:59] you'll get a lot of training data points. [48:02] So here, they got around like 6,000 training events.

**出现 2 · [47:44](https://youtu.be/qGPH0rxoBwE?t=2864)–48:24**（置信距离 6）

- **本页讲解**：[47:41] So that's basically how you get some synthetic data. [47:45] And then if the simulated user like a ticket action [47:50] or accepts the agents basically just like [47:52] do the certain actions in this environmental jam [47:55] and that will generate more events. [47:58] If you repeat this loop, [47:59] you'll get a lot of training data points. [48:02] So here, they got around like 6,000 training events. [48:07] So then they used a reward model here. [48:10] Basically, they first get human annotators to judge [48:13] whether they would accept the proposed help or not. [48:17] And then their reward model learned …（另有 2 句）
- **页前语境**：[47:23] And then they got a user agent, a user simulator, [47:26] to roleplay the person doing the work. [47:29] And then the environmental jam basically turns their actions [47:32] into events and then also keep track of what has happened. [47:36] So the proactive agent will see those events [47:39] and then basically offer help.
- **页后语境**：（无）

### P43 — Performance on the Constructed ProactiveBench

页面图：`slides/p043.png`（本地）｜飞书图文版 P043

> 讲义文字（节选）：Performance on the Constructed ProactiveBench

**出现 1 · [48:24](https://youtu.be/qGPH0rxoBwE?t=2904)–49:08**（置信距离 4）

- **本页讲解**：[48:26] So I think the key question is that, [48:28] does training on those synthetic data help? [48:31] I think here both open models actually improve. [48:35] So if you look at some of the F1 score here [48:39] from 60 to 67. [48:44] I also want to let you pay attention to this column. [48:46] This is the false alarm. [48:49] So you can see that for queen here, [48:51] it drops from 56 to about 50. [48:55] It looks impressive, but that's basically [48:58] like half of the time what the model offered [49:02] are actually rejected. …（另有 3 句）
- **页前语境**：（无）
- **页后语境**：[49:11] and offering the right support [49:12] is actually not easy at all. [49:16] So I just mentioned about like scoring the time.

### P44 — Scoring both Timing vs. Content (Tang et al., 2026)

页面图：`slides/p044.png`（本地）｜飞书图文版 P044

> 讲义文字（节选）：Scoring both Timing vs. Content (Tang et al., 2026) Timing: When to Assist  • Screen-record user activities and determines the optimal moment to intervene 𝐵𝑡= 𝑓𝑤ℎ𝑒𝑛𝑈, 𝑂1:𝑡∈{0, 1} • Eval: accuracy, precision, recall Relevance: How to Assist  • Generate contextual appropriate content  𝐶𝑡= 𝑓ℎ𝑜𝑤𝑈, 𝑂1:𝑡∈

**出现 1 · [49:18](https://youtu.be/qGPH0rxoBwE?t=2958)–49:50**（置信距离 2）

- **本页讲解**：[49:16] So I just mentioned about like scoring the time. [49:19] You can actually score both the time and the content here. [49:23] So on timing wise, you can ask like when to assist. [49:26] is the current time step good. [49:30] You can frame this as a classification task [49:32] for each time point [49:33] and then quantify accuracy, precision, or recall. [49:38] From a relevance perspective, [49:40] you can see like how to help. [49:42] Then we are going to generate a contest [49:44] to a proper content [49:46] and then evaluate like the intentional accuracy, …（另有 1 句）
- **页前语境**：[49:07] It means that still like trimming in the right time [49:11] and offering the right support [49:12] is actually not easy at all.
- **页后语境**：[49:51] So this basically turn this task into something [49:54] we can actually quantify. [49:55] So again, like if you look at the results since seems to be like a pretty standard many numbers. One thing I do want to let you do contrast is that if you look at the one to assist those numbers are relative higher 1670 ish.

### P45 — Results on When / How to Assist

页面图：`slides/p045.png`（本地）｜飞书图文版 P045

> 讲义文字（节选）：45 Results on When / How to Assist

**出现 1 · [50:00](https://youtu.be/qGPH0rxoBwE?t=3000)–50:34**（置信距离 4）

- **本页讲解**：[49:55] So again, like if you look at the results since seems to be like a pretty standard many numbers. One thing I do want to let you do contrast is that if you look at the one to assist those numbers are relative higher 1670 ish. [50:15] If you look at how to assist, this is actually relative lore. [50:20] I think the best performance is only like 38%. [50:24] So it's really hard here. [50:27] In this particular setup, they use when someone opened the AI tool as a ground truth. [50:34] But then you can imagine that it's actually really hard to tell whether the person would have welcomed a suggestion two minutes earlier,
- **页前语境**：[49:49] the semantic similarity, et cetera. [49:51] So this basically turn this task into something [49:54] we can actually quantify.
- **页后语境**：[50:42] three minutes earlier, or one minute later, it's really hard to draw such boundary. [50:50] So last, I want to show you a case study. This is actually another system. It's a more

### P46 — Case Study: Build Proactive Agent Coco

页面图：`slides/p046.png`（本地）｜飞书图文版 P046

> 讲义文字（节选）：Case Study:  Build Proactive Agent Coco https://github.com/collaborative-agents/coco

**出现 1 · [50:52](https://youtu.be/qGPH0rxoBwE?t=3052)–51:18**（置信距离 4）

- **本页讲解**：[50:50] So last, I want to show you a case study. This is actually another system. It's a more [50:56] proactive agent by putting everything together here. So this is a system called a coco. It [51:02] basically follows like what you are doing on your computer, like for everything that I have shared [51:07] with you across apps over time, maybe for a few days. And then it also needs to decide [51:13] like one static context is enough for it to offer help.
- **页前语境**：[50:34] But then you can imagine that it's actually really hard to tell whether the person would have welcomed a suggestion two minutes earlier, [50:42] three minutes earlier, or one minute later, it's really hard to draw such boundary.
- **页后语境**：（无）

### P47 — Dual-Agent Architecture for Proactive Agent

页面图：`slides/p047.png`（本地）｜飞书图文版 P047

> 讲义文字（节选）：Dual-Agent Architecture for Proactive Agent Always-on observer agent learning to trigger proactive support at  the right timing; execution agent triggered on demand Yijia Shao, Song Bian, Junxian Guo, Jindong Jiang, Zhen Dong, Huizi Mao, Diyi Yang, and Song Han.  "Deep Personalization: Continuous Co

**出现 1 · [51:18](https://youtu.be/qGPH0rxoBwE?t=3078)–52:16**（置信距离 2）

- **本页讲解**：[51:19] The interesting thing I do want to mention [51:22] for such a design is that there is this very interesting [51:25] like a dual agent architecture. [51:27] So you're basically going to divide the space into two. [51:31] First is that you are going to have an observer agent. [51:34] This is an always on agent on your local computer. [51:38] It learns to trigger proactive support. [51:41] It learns to observe what has happened. [51:44] It learns to have the user model, et cetera. [51:47] So this is the observer side. [51:49] Stays on a local agent. [51:52] The execution agent will be triggered on demand. …（另有 8 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P48 — 1: User reactions

页面图：`slides/p048.png`（本地）｜飞书图文版 P048

> 讲义文字（节选）：1: User reactions  • Thumb up/down,  engage/dismiss • Modification in the actual  user prompt • User ask Coco directly User Needs Help (𝑁𝑡= 1) User Does Not Need Help (𝑁𝑡= 0) Agent Prompts (𝑃𝑡≠∅) Agent Does Not Prompt (𝑃𝑡= ∅) Correct Detection 𝑁𝑡= 1, 𝑃𝑡≠∅ False  Detection 𝑁𝑡= 0, 𝑃𝑡≠∅ Missed  Needed 

**出现 1 · [52:16](https://youtu.be/qGPH0rxoBwE?t=3136)–52:38**（置信距离 3）

- **本页讲解**：[52:16] There are two learning signals that you can quickly [52:19] leverage in this process. [52:21] First, there are user reactions, whether users like it, [52:25] not like it, whether they ignore it. [52:28] Sometimes people also make edits [52:31] on top of the suggestions. [52:32] So you can also use such added a difference [52:35] to learn about the user.
- **页前语境**：（无）
- **页后语境**：（无）

### P49 — Two Learning Signals for Observer Agent

页面图：`slides/p049.png`（本地）｜飞书图文版 P049

> 讲义文字（节选）：Two Learning Signals for Observer Agent 2: Analyze  workflows Evidence of needing  assistance based on  heuristics, such as  repeatedly performing  the same operation,  becoming stuck etc

**出现 1 · [52:38](https://youtu.be/qGPH0rxoBwE?t=3158)–53:00**（置信距离 3）

- **本页讲解**：[52:35] to learn about the user. [52:39] The other thing is that you can actually [52:41] analyze the user's workflow. [52:43] As users do their task, you can see that, oh, this [52:46] is when they are super focused. [52:48] So they do not want any kind of chamois. [52:52] Here is when they are pretty stuck. [52:54] They may need some help. [52:56] So the model actually analyze the workflow and then [52:59] offer help.
- **页前语境**：（无）
- **页后语境**：（无）

### P50 — Deep Personalization Improves Proactive Support

页面图：`slides/p050.png`（本地）｜飞书图文版 P050

> 讲义文字（节选）：Deep Personalization Improves Proactive Support  Timing Appropriateness 1-week user study N = 10 Macro-averaged F1 proxy 2.59× 0.199 Before 0.515 After

**出现 1 · [53:00](https://youtu.be/qGPH0rxoBwE?t=3180)–53:42**（置信距离 7）

- **本页讲解**：[52:59] offer help. [53:01] So 10 people use the Cocoa for a week. [53:04] And then on this particular study's proxy [53:07] for what is good timing, you can [53:09] see that the F1 score jumped from 0.2 to 0.5, [53:13] which is actually a pretty big improvement. [53:17] So the left side is actually a visualization. [53:19] So CoCo just look at you, what are you [53:23] are doing on your computer. [53:24] And sometimes you are maybe working on a document. [53:28] They are going to decide whether they want to help you. [53:31] Depends on how you interact with it. …（另有 2 句）
- **页前语境**：（无）
- **页后语境**：[53:44] OK, so I think so far we look at what our agent can

### P51 — Overview · Why proactive agents now (10 min)

页面图：`slides/p051.png`（本地）｜飞书图文版 P051

> 讲义文字（节选）：Overview • Why proactive agents now (10 min) • Perceive: the always-on loop (5 min) • Model: learning the user (15 min) • Predict: the next action (10 min) • Act: when to help, and how to judge it (20 min) • Privacy and open questions (5 min) 51

**出现 1 · [53:52](https://youtu.be/qGPH0rxoBwE?t=3232)–54:00**（置信距离 5）

- **本页讲解**：[53:50] We also talk about some of the evaluation of productivity. [53:54] The next part, I'm going to go back to many of the questions [53:57] people have to see what we are comfortable lighting the sea
- **页前语境**：（无）
- **页后语境**：[54:03] and what we are comfortable of lighting the use, [54:06] So more from this kind of user interaction aspect. [54:11] Okay, so I want to share you a quote. [54:14] One of the users said, [54:15] if I didn't know and trust you, [54:17] I would have never installed this thing. [54:19] So this actually happened to one of the studies

### P52 — Privacy vs. Proactive Agent

页面图：`slides/p052.png`（本地）｜飞书图文版 P052

> 讲义文字（节选）：Privacy vs. Proactive Agent 52 “If I didn’t know and trust you, I would never install this thing”

**出现 1 · [54:24](https://youtu.be/qGPH0rxoBwE?t=3264)–54:48**（置信距离 4）

- **本页讲解**：[54:25] And I think like there is always this kind [54:27] of very interesting like paradox. [54:29] You give model more information, [54:31] it knows more about you, [54:33] it become more useful for you. [54:36] But then in the process, there's also a lot of exposure [54:39] of your personal data. [54:40] There actually has been some kind of frameworks [54:43] we can think about. [54:44] So one of the framework is called a privacy [54:47] as a contextual integrity.
- **页前语境**：[54:03] and what we are comfortable of lighting the use, [54:06] So more from this kind of user interaction aspect. [54:11] Okay, so I want to share you a quote. [54:14] One of the users said, [54:15] if I didn't know and trust you, [54:17] I would have never installed this thing. [54:19] So this actually happened to one of the studies [54:22] that I mentioned to you.
- **页后语境**：[54:49] Some information are okay to use for some audience. [54:53] Certain kind of information is just never okay to use. [54:57] So information flow is actually very contextualized. [55:00] So you can use such kind of contextualized privacy [55:04] to do audit, to not observe something, [55:08] to not use certain kind of information,

### P53 — Privacy vs. Proactive Agent: Issues

页面图：`slides/p053.png`（本地）｜飞书图文版 P053

> 讲义文字（节选）：Privacy vs. Proactive Agent: Issues Contextual privacy Information flows that fit their context Always-on observation Screen, messages, calendar, location Bystander data Other people's messages and emails Sensitive inference Health, finances, etc..  Unprompted disclosure Wrong action, wrong audience

**出现 1 · [55:18](https://youtu.be/qGPH0rxoBwE?t=3318)–57:02**（置信距离 1）

- **本页讲解**：[55:19] So this is actually an example happened a few days ago on X. [55:24] As you can see, this is news, [55:26] a personal agent was trying to suggest something [55:29] for a user, and it turns out [55:33] But this is definitely not a great suggestion. [55:35] And they actually lead to a lot of debate and discussions [55:38] online, which you can check out. [55:43] So whenever people think about a proactive agent, [55:46] I think there are a lot of issues, contextual privacy. [55:52] Information flows. [55:53] Some information may be OK for my parents to know, [55:56] but not OK for my classmates to know. …（另有 21 句）
- **页前语境**：[54:57] So information flow is actually very contextualized. [55:00] So you can use such kind of contextualized privacy [55:04] to do audit, to not observe something, [55:08] to not use certain kind of information, [55:10] to not output a certain type of evidence. [55:14] So this needs to be something very contextualized.
- **页后语境**：[57:02] So a lot of issues, but just like many other AI technology [57:07] and the advances we have, we need to look at this from, [57:11] like how can we actually use them [57:14] by taking care of their strengths [57:16] and also limitations to develop better mitigations [57:20] so we can enjoy this kind of technology in some ways.

### P54 — Privacy vs. Proactive Agent: Mitigations

页面图：`slides/p054.png`（本地）｜飞书图文版 P054

> 讲义文字（节选）：Privacy vs. Proactive Agent: Mitigations Contextual privacy Always-on observation Bystander data Sensitive inference Unprompted disclosure Prompt injection 54 Contextual integrity check Minimal/on-device/local capture Third-party redaction Opt-in sensitive topics Confirm before sharing Untrusted-con

**出现 1 · [57:26](https://youtu.be/qGPH0rxoBwE?t=3446)–58:50**（置信距离 2）

- **本页讲解**：[57:26] So I'll briefly share with you [57:28] some kind of different aspects here. [57:30] So I talk about privacy is really hard. [57:34] It's contextualized. [57:35] But you can also do this kind of contextual integrity check [57:39] to alter the information flow. [57:41] If you worry about this kind of always observation, [57:45] you can have very minimal information capture. [57:48] You can use on-device local capture [57:50] where the data and information only belongs to you. [57:55] If you worry about the bystander data, [57:58] there has been a lot of third-party kind of data …（另有 17 句）
- **页前语境**：[57:02] So a lot of issues, but just like many other AI technology [57:07] and the advances we have, we need to look at this from, [57:11] like how can we actually use them [57:14] by taking care of their strengths [57:16] and also limitations to develop better mitigations [57:20] so we can enjoy this kind of technology in some ways.
- **页后语境**：（无）

**出现 2 · [60:04](https://youtu.be/qGPH0rxoBwE?t=3604)–60:10**（置信距离 2）

- **本页讲解**：[60:05] like on device versus always observation. [60:10] So just to kind of recap,
- **页前语境**：[59:57] So this kind of separation is actually a very good way [60:00] to think about how to balance this kind of,
- **页后语境**：（无）

### P55 — On-device/Local Compute for Proactive Agent

页面图：`slides/p055.png`（本地）｜飞书图文版 P055

> 讲义文字（节选）：On-device/Local Compute for Proactive Agent 55 Qwen3.5-35B-A3B-FP8 on DGX Spark: TTFT 2.8s, latency 7.5s  Meets Coco's real-time interaction requirement ✓ Coco Deployment Naive Deployment Yijia Shao, Song Bian, Junxian Guo, Jindong Jiang, Zhen Dong, Huizi Mao, Diyi Yang, and Song Han.  "Deep Persona

**出现 1 · [58:50](https://youtu.be/qGPH0rxoBwE?t=3530)–59:22**（置信距离 1）

- **本页讲解**：[58:46] We already look at this from an on-device perspective. [58:50] So the Cocoa system I mentioned [58:52] actually is run on DGX Spark. [58:55] And then basically you can really set it up [58:57] on this kind of like on-device local computer fashion [59:01] to enable this deep personalization. [59:03] Only the observer agent is local [59:05] and then very powerful execution agents [59:08] that you can still use like external APIs [59:10] or other type of models. [59:12] So here you can see that the first token [59:15] actually comes sooner and then the model can reuse …（另有 1 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P56 — Deeper into the Agentic System Stack

页面图：`slides/p056.png`（本地）｜飞书图文版 P056

> 讲义文字（节选）：Deeper into the Agentic System Stack One local GPU can both run the observer and keep training it on your feedback https://nvlabs.github.io/deep-personalization/

**出现 1 · [59:22](https://youtu.be/qGPH0rxoBwE?t=3562)–59:58**（置信距离 3）

- **本页讲解**：[59:23] To kind of like going a little bit deeper [59:25] into the agentic system stack here. [59:28] So this kind of like a separation that I mentioned, [59:31] like a local on-device observer [59:33] and then external execution agents, [59:36] you can actually set it up in a very efficient way. [59:40] I think both definitely need a GPU, [59:42] but then you can see that the execution manager [59:45] can actually switching between the two. [59:47] And then during inference, [59:48] the memory manager can actually move training states [59:51] to kind of like host the memory …（另有 2 句）
- **页前语境**：（无）
- **页后语境**：[60:00] to think about how to balance this kind of,

### P57 — Summary

页面图：`slides/p057.png`（本地）｜飞书图文版 P057

> 讲义文字（节选）：Summary ✅Why proactive agents now ✅Perceive: the always-on loop: events, timers and screen observation ✅Model: a user model (GUM) turns observations into propositions  ✅Predict: next actions are learnable, and more so for habitual users ✅Act: when to help, and how to judge it: timing is the hard par

**出现 1 · [60:10](https://youtu.be/qGPH0rxoBwE?t=3610)–60:36**（置信距离 7）

- **本页讲解**：[60:10] So just to kind of recap, [60:12] I think we basically talk about the proactive agent. [60:16] This is a new topic, very exciting to some extent, [60:21] and also suffer from a lot of other issues. [60:24] I think this is also the right way to kind of like [60:27] think about what we can do with it. [60:29] And a really good way to connect a lot of the topics [60:33] we have covered in this course.
- **页前语境**：（无）
- **页后语境**：（无）

### P58 — Open Questions for Proactive Agent

页面图：`slides/p058.png`（本地）｜飞书图文版 P058

> 讲义文字（节选）：Open Questions for Proactive Agent When is the right time for proactively  interrupting? How do we know the help was useful? What should the agent keep, forget, or never use? How does it act safely? Are always-on agents affordable, and for whom?  Whose agent is it? A platform's agent may carry  cert

**出现 1 · [60:36](https://youtu.be/qGPH0rxoBwE?t=3636)–60:50**（置信距离 14）

- **本页讲解**：[60:33] we have covered in this course. [60:36] And I want to end with some kind of open questions here. [60:43] What is the right time for proactively interrupting? [60:46] How do we know whether the help is useful?
- **页前语境**：（无）
- **页后语境**：[60:51] What should the agent keep, forget, or never use? [60:55] how does it take action safely for us? [60:59] It is always on really affordable and for whom? [61:03] We didn't go deep into like the memory, the battery, [61:07] a lot of the hardware topics today. [61:10] But then if you think about this,

**出现 2 · [60:46](https://youtu.be/qGPH0rxoBwE?t=3646)–61:11**（文本对齐）

- **本页讲解**：[60:43] What is the right time for proactively interrupting? [60:46] How do we know whether the help is useful? [60:51] What should the agent keep, forget, or never use? [60:55] how does it take action safely for us? [60:59] It is always on really affordable and for whom? [61:03] We didn't go deep into like the memory, the battery, [61:07] a lot of the hardware topics today. [61:10] But then if you think about this,
- **页前语境**：[60:33] we have covered in this course. [60:36] And I want to end with some kind of open questions here.
- **页后语境**：[61:11] if in the future we are going to have [61:13] this kind of proactive personal agent, [61:16] is this really affordable [61:18] and how can we make it more affordable?

**出现 3 · [61:20](https://youtu.be/qGPH0rxoBwE?t=3680)–61:50**（置信距离 12）

- **本页讲解**：[61:18] and how can we make it more affordable? [61:22] Whose agenda is it? [61:24] a platform's agent may carry certain incentives [61:27] like engagement or purchase. [61:29] So when we use different type of agents [61:32] or when we build different type of agents, [61:34] those are all the design questions. [61:37] Okay, the bystander effect is that [61:40] if you think about like other people in your chats, [61:43] calendars, screen use, they are also observed. [61:46] So there needs to be some way for us to think about this. [61:50] Okay, so I think that basically bring us
- **页前语境**：[61:10] But then if you think about this, [61:11] if in the future we are going to have [61:13] this kind of proactive personal agent, [61:16] is this really affordable
- **页后语境**：（无）

### P59 — Congrats on finishing CS329Z : )

页面图：`slides/p059.png`（本地）｜飞书图文版 P059

> 讲义文字（节选）：Congrats on finishing CS329Z : )

**出现 1 · [61:50](https://youtu.be/qGPH0rxoBwE?t=3710)–61:58**（置信距离 2）

- **本页讲解**：[61:50] Okay, so I think that basically bring us [61:53] to the end of today's lecture, [61:55] and also to the end of CS329Z.
- **页前语境**：（无）
- **页后语境**：[61:58] I want to see congrats on finishing, [62:00] and then thank you for being part of the class.

## 无投影时段（讲者镜头 / 白板）

### [00:00](https://youtu.be/qGPH0rxoBwE?t=0)–00:30（0.5 分钟）

[00:05] Okay, so this class we are going to look at a proactive agents agents that can start helping you before you even ask them. [00:15] Let's say if I have a talk tomorrow and I'm still working on the slides. So what would an agent do or need to know before it can actually offer help. [00:25] I think that's the topic we are going to look at today. [00:29] So we'll start with proactive agent,

### [01:16](https://youtu.be/qGPH0rxoBwE?t=76)–01:38（0.4 分钟）

[01:11] into different products, such as mues, dots, et cetera. [01:16] As we go through the lecture, you can simply, [01:20] just ask questions for each of them [01:22] in terms of what it came to notice, observe, [01:26] or do on its own. [01:27] And then before you even give it a task, [01:30] some of them may be more proactive, [01:32] some of them may be more reactive. [01:34] We will talk about the difference in a minute.

### [05:24](https://youtu.be/qGPH0rxoBwE?t=324)–05:48（0.4 分钟）

[05:19] You can also give me the feedback about what to look for tomorrow. [05:25] This is about a proactive agent. [05:26] I always like to show you histories. [05:29] How does an agent really know what you might need? [05:33] This is an idea that actually goes back a long time ago. [05:38] I think this is probably the first type of work. [05:41] Kona Ashby argued that in order to kind of regulate a system, [05:46] you need some model of it.

### [09:22](https://youtu.be/qGPH0rxoBwE?t=562)–10:08（0.8 分钟）

[09:20] So this is pretty much the space. [09:23] And I think the reason why I want to give [09:25] a quick overview of those [09:27] is that many of the recent problems [09:30] recent challenges we have are actually very related to this kind of proactive personal agent. [09:37] If you think about recommendation system, recommending TV, movies, music, friends, [09:43] a lot of those also belong to the scope of like personal or kind of like proactive agent [09:49] to some extent if you have a broader definition of agent. [09:53] So that's some kind of like quick background. Now I want to kind of go a little bit deep [09:59] into how we actually build such proactive agent. [10:06] So I'm going to share with you that there [10:08] are four categories that I put together.

### [11:20](https://youtu.be/qGPH0rxoBwE?t=680)–11:44（0.4 分钟）

[11:14] But I like to use this kind of four steps to go through how I view proactive agent. [11:20] Okay, so this is a figure that's actually coming back again and again in this course. [11:26] It refers to the key component of agents. [11:30] By now, you should remember the core of agent, our core, [11:35] to use agent actions, environment, memory, [11:38] planning, and reasoning. [11:39] So this is the classic component. [11:42] So if we look at the proactive agents,

### [16:40](https://youtu.be/qGPH0rxoBwE?t=1000)–17:02（0.4 分钟）

[16:38] and also how it's work get back to you. [16:40] So those two require some additional design [16:44] for you to think about. [16:45] So you can imagine that giving this is going to be [16:48] are always on agent without appropriate permission control, [16:53] you may end up with very high stake [16:56] or very consequential risk. [17:01] So let's just follow one event putting them together here.

### [17:34](https://youtu.be/qGPH0rxoBwE?t=1054)–18:02（0.5 分钟）

[17:33] that starts the run. [17:35] So keep in mind that the two examples [17:38] I've shared with you so far, [17:39] the always on agent from Antropic [17:41] and then the open clock, [17:43] the week on events and timers. [17:45] This is actually quite different [17:47] compared to what I'm going to show you next. [17:51] OK, any quick questions here? [17:58] So those are just some quick overview [18:00] of always-on agent setup.

### [19:04](https://youtu.be/qGPH0rxoBwE?t=1144)–19:54（0.8 分钟）

[19:03] So let's take a look. [19:06] So here is a video. [19:08] Let's see, the user is actually just watching ice cream recipes [19:14] online. [19:15] And then this kind of action basically [19:17] indicates something about the user. [19:19] It could mean that the user is very interested in ice cream. [19:22] Or maybe they are trying to learn to cook, or et cetera. [19:26] Or maybe they are just like a browsing something random. [19:29] With just this on the screen, you [19:32] can actually make some inference about the user [19:35] with some confidence. [19:37] So here, for the shorter video I showed you, [19:40] one of the prepositions could be the user enjoy eating ice cream [19:43] and the viewing ice cream recipes [19:45] with a confidence of 0.8. [19:47] So as you use your laptop, the model [19:50] is generating preparations and the confidence for you.

### [21:10](https://youtu.be/qGPH0rxoBwE?t=1270)–21:30（0.3 分钟）

[21:07] If you send it, he will finish the talk slides for you. [21:10] So this is actually very proactive if you reflect that, [21:14] where it knows me in a way that a lot of my talk slides [21:18] are actually made up by my student. [21:21] So instead of offering to make slides for me, [21:24] it knows how I do stuff on my computer. [21:26] So it practically make this suggestion.

### [21:40](https://youtu.be/qGPH0rxoBwE?t=1300)–22:06（0.4 分钟）

[21:35] and you'll find something interesting or easter egg here. [21:40] Okay, so let's look at the underlying methods. [21:44] I'll first present to you, like, I [21:45] think a lot of the proactive agents today [21:48] basically leverage, like, prompting [21:50] or different type of design. [21:51] So let's see what it would look like. [21:55] What the model does at each time step [21:57] is actually doing inference. [22:00] But in order to do inference, they need to, let's say, [22:02] take a screenshot and then decide [22:04] whether that's OK information to use.

### [22:42](https://youtu.be/qGPH0rxoBwE?t=1362)–23:50（1.1 分钟）

[22:40] example. Now let's go back to the mixed initiative systems that I mentioned earlier. [22:48] How many of you still remember CLIPI or used? Okay. So it's a very interesting system earlier [22:56] days that's actually largely inspired by this kind of mixed initiative system. And I want to [23:02] see that it's actually pretty ahead of its time. So I want to kind of show you some of the [23:07] equations to see how could we actually use the same idea to build a proactive agent. [23:14] Okay, so one of the very important design is when the agent should interrupt the user to [23:21] offer the suggestion, right? So this is going to be a key design, because this is where the [23:25] productivity is. So what we are doing is that basically at each determine or like each [23:31] like critical moment, you need to make a prediction whether the agent should interrupt the user or [23:39] not interrupting the user. So you are basically doing this kind of utility trade-off here. [23:45] So now let's flash out what that means. So for interrupting the user, we are going to define

### [24:26](https://youtu.be/qGPH0rxoBwE?t=1466)–24:54（0.5 分钟）

[24:23] so what's the cost of mixed helpful suggestion? [24:27] you can see that we basically turn this very kind of fuzzy problem into something we can actually [24:33] quantify at each point. One thing I do want to mention is, so as I said, this idea actually goes [24:43] back to like really earlier days. And in the last 10 years, many researchers, systems, [24:51] companies probably want to build a model to exhibit that. So for the, let's say parameter

### [26:22](https://youtu.be/qGPH0rxoBwE?t=1582)–27:08（0.8 分钟）

[26:16] like and calibrated. So this is only on the prepositions. For the proactive agent in this [26:25] study five users try out the system for over a week and you can see that I like the previous kind [26:33] of like results and tables that I always show you. Here I'm telling you that we can also have [26:39] a more qualitative approach to see how people use the system. Overall I think people like it. [26:45] I will show you some of the prepositions. [26:49] So participant one is struggling with fixing bugs in their research project. [26:56] Participant three prioritizing communicating with their advisors over other people. [27:00] So as the model sees what are you doing on your computers, it actually gets to make inference [27:07] about you.

### [27:38](https://youtu.be/qGPH0rxoBwE?t=1658)–30:12（2.6 分钟）

[27:37] So now you can spend some time reflecting here. [27:41] I think this is the potential power of proactive agents [27:45] in a way that if it's a reactive agent, [27:48] you need to tell them, I need to move to Seattle. [27:51] My budget is $2,000, finally a flight. [27:54] I want to move in this day and that day [27:56] and then you basically need to talk in English [27:59] and then send it to AI, let's say. [28:01] So there are a lot of burdens a user needs to know. [28:04] And many of us probably do not have a super clear idea [28:08] of what I need to prepare, [28:10] but not if the model can actually figure it out in the background and then offer it as a suggestion. [28:16] That's actually going to be probably like a magical moment. [28:20] Okay, I will stop here. Any questions? [28:25] Like the GWM has a seamless you like the engine memory because the conversation may on the stage [28:32] or have complete and you have to deal with some kind of maybe you do have the [28:36] more bad influence because yeah it can probably help. [28:39] Yeah, great question. [28:42] So the question is that when the model made prepositions about you, this is going back [28:47] to the same classic challenge for memory where information may be out of date or information …（另有 20 句）

### [30:20](https://youtu.be/qGPH0rxoBwE?t=1820)–31:02（0.7 分钟）

[30:20] I also want to kind of give you a disclaimer here. [30:23] That is, not every proactive agent [30:25] has an explicit prediction stage [30:28] for which I'm going to talk about. [30:30] Triggers and standing and other type of goals work too. [30:36] So, basically, what I'm going to show you is if you think a prediction is going to be [30:42] necessary for your proactive agent, how can we actually build this kind of next action [30:47] prediction here? [30:48] Because with a good next action prediction, it serves as a very kind of universal or generalizable [30:55] approach that you do not need to write specific rules in previous agents. [31:02] Okay, so again, since we are talking about like computer use and then actions that you

### [31:12](https://youtu.be/qGPH0rxoBwE?t=1872)–31:40（0.5 分钟）

[31:08] are doing on your computer, so I'm going to show you like, this is actually someone probably [31:13] like watching videos, and then they got a message from their advisors of like, what's your [31:17] research updates. [31:19] And then the model is going to make a prediction of what the user is going to do next. [31:24] And then what I'm going to show you is a system called long context next action prediction. [31:30] basically predict exactly in the next five minutes [31:34] what this user is going to do. [31:37] So let's go a little bit to concrete here.

### [31:48](https://youtu.be/qGPH0rxoBwE?t=1908)–32:14（0.4 分钟）

[31:44] this is only one approach to think about this. [31:48] But basically, what we want to do [31:50] is to make some kind of forecast. [31:53] What the user is going to do? [31:55] What is something they are not going to do? [31:57] Because if they were already on the trajectory [32:00] to correct the typo. [32:02] Then you offer a suggestion that, oh, I [32:04] think you should fix this typo. [32:05] It's probably not going to be very useful and efficient, [32:08] because it's much faster for the user [32:10] to fix the typo themselves, since they [32:12] were about to do it at the next second.

### [33:08](https://youtu.be/qGPH0rxoBwE?t=1988)–33:30（0.4 分钟）

[33:07] of next action prediction. [33:09] I'm going to show you more like a modeling approach, [33:12] but you can also use like similar mindset to think about, [33:16] oh, what if I gave some past the context prompt [33:19] to summarize what has happened [33:21] and then let the model articulate or predict [33:25] or anticipate what would happen [33:27] for the specific user. [33:30] So one of the key challenge here is

### [34:30](https://youtu.be/qGPH0rxoBwE?t=2070)–35:16（0.8 分钟）

[34:29] But before I show you the math, [34:31] I want us to kind of reflect a little bit, [34:33] what should be some guiding principles [34:36] when we think about building a model here? [34:39] So if you think about next action prediction, [34:42] new data basically should immediately inform [34:46] what the user is going to do next. [34:48] So we are looking for something very fast here. [34:52] If you just do like wait-based or latent learning, [34:55] it's going to be quite slow. [34:58] We know that in-context learning is actually very fast. [35:00] So the key design here is that, [35:03] what if we can train a policy [35:05] to kind of maybe instead of doing everything, [35:08] we retrieve some relevant past reasoning [35:11] for a specific user and then use those as examples [35:15] for our in-context learning.

### [36:48](https://youtu.be/qGPH0rxoBwE?t=2208)–37:22（0.6 分钟）

[36:45] to use that as a reward to score the prediction. [36:48] And I think the best scoring traces [36:51] basically go back to the memory. [36:53] This is actually how you make prediction step by step. [36:59] So let's look at the results here. [37:01] Given this kind of very sensitive data, [37:03] sometimes model choices really matter. [37:06] Either you need to host them in HOS [37:08] or you need to have certain kind of ZDR in place. [37:13] So on two models we have tried, you [37:15] can see that Longnap actually performs better than SFT [37:19] or just doing a few shots promptly.

### [38:40](https://youtu.be/qGPH0rxoBwE?t=2320)–39:26（0.8 分钟）

[38:40] So as users do stuff, [38:42] the model is actually extracting those information [38:44] and then make predictions about what's happened. [38:49] Okay, so that's about the prediction part. [38:52] So as I mentioned, not every proactive agent [38:56] needs to have an explicit prediction stage, [38:59] but it's actually a very important part [39:01] if you want to make a proactive agent more realistic. [39:06] Any quick questions here before we move forward? [39:11] Maybe this one. [39:11] Yeah, so here the data set is called the ScreenNomics. It's actually an effort at Stanford where

### [40:06](https://youtu.be/qGPH0rxoBwE?t=2406)–44:16（4.2 分钟）

[40:00] like that or I don't know because it's kind of a very weird when someone's describe [40:06] every your your actions and I don't know if yeah I'll talk about this kind of like [40:13] influence on the user side like in about 20 minutes. But I think it's true that if the model [40:21] is literally just like describing everything in a way that annoy the user, that's definitely not [40:28] what the system builders want. So I always see there are two things. First is that this is [40:34] literally going on in the back end of the model. So the vision is that you are going to have a local [40:40] I'll talk about the local compute and on-device agent [40:43] later. [40:43] So people want agents to help them to do a lot of stuff. [40:47] But then the key bottleneck today [40:49] is that the agent does not know you that well. [40:51] It may only just look at your coding agent sessions. [40:55] There's no way they know what kind of asker you like. [40:58] So by giving more contacts, you gain more utility. [41:04] By gaining more utility, you also [41:06] get more data exposed to some extent. [41:10] So it's really around utility and privacy trade-off [41:14] to some extent. [41:15] So this is one thing. [41:16] Secondly is that, just like a qualitative example I have, …（另有 42 句）

### [45:20](https://youtu.be/qGPH0rxoBwE?t=2720)–46:36（1.3 分钟）

[45:19] Like think about the extreme where I'm already [45:22] like very focused on my writing, [45:24] but then there is something like urgent happens [45:26] that's so high value. [45:27] Even at that time, the model decided to interrupt me. [45:31] I won't be annoyed, [45:32] because it's a really high value information. [45:35] But if we pop up seeing like, [45:36] oh, there's a discount for ice cream, [45:38] then that's probably the same model. [45:40] This is probably the lecture [45:41] with the most ice cream nation in history. [45:45] So yeah, like you can imagine [45:48] that it's really about this kind of trade off. [45:50] That's the thing that I want to share with you. [45:51] Like it feels like many of those problems, [45:54] there isn't a magic threshold [45:57] like here is good, there is bad, [46:01] we will have a lot of design choices to make in the process. [46:05] Okay, I'll show you a few kind of research methodologies …（另有 11 句）

### [47:02](https://youtu.be/qGPH0rxoBwE?t=2822)–47:23（0.3 分钟）

[46:57] So in this way, you can score a proactive agent. [47:02] So I'll show you, a lot of researchers [47:05] actually try to build a synthetic environment [47:08] to do such assessment, because it's actually [47:10] really hard to do this with real data. [47:14] So here, the authors use examples [47:17] from real computer use to build some kind of simulated [47:20] coding, writing, everyday task.

### [54:00](https://youtu.be/qGPH0rxoBwE?t=3240)–54:24（0.4 分钟）

[53:57] people have to see what we are comfortable lighting the sea [54:03] and what we are comfortable of lighting the use, [54:06] So more from this kind of user interaction aspect. [54:11] Okay, so I want to share you a quote. [54:14] One of the users said, [54:15] if I didn't know and trust you, [54:17] I would have never installed this thing. [54:19] So this actually happened to one of the studies [54:22] that I mentioned to you.

### [54:48](https://youtu.be/qGPH0rxoBwE?t=3288)–55:18（0.5 分钟）

[54:47] as a contextual integrity. [54:49] Some information are okay to use for some audience. [54:53] Certain kind of information is just never okay to use. [54:57] So information flow is actually very contextualized. [55:00] So you can use such kind of contextualized privacy [55:04] to do audit, to not observe something, [55:08] to not use certain kind of information, [55:10] to not output a certain type of evidence. [55:14] So this needs to be something very contextualized.

### [57:02](https://youtu.be/qGPH0rxoBwE?t=3422)–57:26（0.4 分钟）

[57:00] or wrong recipient here. [57:02] So a lot of issues, but just like many other AI technology [57:07] and the advances we have, we need to look at this from, [57:11] like how can we actually use them [57:14] by taking care of their strengths [57:16] and also limitations to develop better mitigations [57:20] so we can enjoy this kind of technology in some ways.
