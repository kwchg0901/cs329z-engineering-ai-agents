# L11 Agent 需要什么样的数据 · 全页底稿（75 页逐页讲稿）

> What Data Do Agents Need?（Stanford CS329Z, W06）
> 课程：《Agent 工程进阶——Stanford CS329Z 中文改编》｜L11 · 全页底稿 · 逐页讲稿
> 这是**全页底稿**，不是精讲章：每页一张讲义图、讲义原文，以及该页每次出现时的讲稿。
> 页前/页后只取相邻页面之间的空档，分别截断到 20s / 20s；ASR 原样保留，术语与数字需人工复核。
> 后续批注直接写在每页的“本页讲解”之后，不删原始对齐记录。

## 统计

<details>
<summary>展开统计指标</summary>

| 指标 | 值 |
| --- | --- |
| 讲义页数 | 75 |
| 命中页 / 未命中页 | 60 / 15 |
| 页面出现次数 | 78 |
| 剔除的低质量命中 | 6 |
| 无投影时段 | 39 段 / 34.1 分钟 |

</details>

## 页面索引

<details>
<summary>展开页标题索引表</summary>

| 页 | 标题 | 命中 | 首次出现 |
| --- | --- | --- | --- |
| P01 | What Data Do Agents Need? | 0 | — |
| P02 | Roadmap | 1 | 00:30 |
| P03 | Roadmap | 3 | 01:42 |
| P04 | Motivation | 0 | — |
| P05 | Motivation · Last lecture, we talked about optimizing the s | 1 | 03:38 |
| P06 | Motivation · Reminder on why data is extremely important. A | 2 | 04:22 |
| P07 | Motivation · Today’s landscape makes it very clear: frontie | 1 | 06:12 |
| P08 | Motivation · A reminder on the training phases of an LM, an | 1 | 07:10 |
| P09 | Motivation · Web crawls show a lot of text. Agents need env | 1 | 09:26 |
| P10 | Motivation · Much evidence that given same base model, post | 3 | 10:38 |
| P11 | Motivation · Today’s lecture will cover the basics of agent | 0 | — |
| P12 | Types of Agent Data | 1 | 77:52 |
| P13 | Types of Agent Data · Karpathy talks about “conversations” and “envi | 3 | 14:50 |
| P14 | Types of Agent Data · Anatomy of a Trajectory; the model’s training  | 1 | 17:22 |
| P15 | Types of Agent Data · Anatomy of a Post-training Task / Environment | 1 | 18:24 |
| P16 | Types of Agent Data · For trajectories / SFT, the reward comes from  | 2 | 19:32 |
| P17 | Types of Agent Data · How do we train on trajectories vs. environmen | 1 | 21:22 |
| P18 | How much data at each stage? | 1 | 22:10 |
| P19 | Where does Agent Data come from? | 0 | — |
| P20 | Where does Agent Data come from? | 1 | 25:30 |
| P21 | Human Demonstrations | 1 | 54:48 |
| P22 | Human Demonstrations · People do the task while a recorder captures e | 1 | 26:50 |
| P23 | Human Demonstrations · Mind2Web [Web]: Crowdworkers recorded action s | 2 | 27:46 |
| P24 | Human Demonstrations · Mind2Web [Web]: Crowdworkers recorded action s | 1 | 29:16 |
| P25 | Human Demonstrations · Mind2Web [Web]: Crowdworkers recorded action s | 1 | 29:40 |
| P26 | Human Demonstrations · OpenCUA [CUA]: An app on annotators’ own compu | 1 | 33:38 |
| P27 | Human Demonstrations · OpenCUA [CUA]: An app on annotators’ own compu | 1 | 35:02 |
| P28 | Human Demonstrations · Case Study: Mind2Web versus OpenCUA. What’s th | 1 | 36:18 |
| P29 | Mined from the web + world | 2 | 37:20 |
| P30 | Mined from the web + world · Convert online artifacts (issue reports, tutor | 1 | 37:50 |
| P31 | Mined from the web + world · SWE-rebench [Code]: A fully automated pipeline | 3 | 38:44 |
| P32 | Mined from the web + world · SWE-rebench [Code]: A fully automated pipeline | 1 | 40:20 |
| P33 | Mined from the web + world · AgentTrek [Web]: Harvest how-to tutorials from | 2 | 42:10 |
| P34 | Mined from the web + world · AgentTrek [Web]: Harvest how-to tutorials from | 1 | 44:30 |
| P35 | Mined from the web + world · AgentTrek [Web]: Harvest how-to tutorials from | 1 | 50:02 |
| P36 | Mined from the web + world · VideoAgentTrek [CUA]: Inverse dynamics model l | 1 | 50:26 |
| P37 | Mined from the web + world · VideoAgentTrek [CUA]: Inverse dynamics model l | 1 | 53:50 |
| P38 | Synthesized trajectories | 0 | — |
| P39 | Synthesized trajectories · Given a task or an environment, a model writes | 1 | 54:56 |
| P40 | Mined from the web + world · Synatra [Web]: An LLM rewrites wikiHow tutoria | 2 | 56:46 |
| P41 | Mined from the web + world · Synatra [Web]: An LLM rewrites wikiHow tutoria | 2 | 58:12 |
| P42 | Mined from the web + world · Case Study: Synatra versus AgentTrek. What’s t | 1 | 58:58 |
| P43 | Synthesized trajectories · OS-Genesis [CUA]: Explore apps ﬁrst, then infe | 2 | 60:00 |
| P44 | Synthesized trajectories · OS-Genesis [CUA]: Explore apps ﬁrst, then infe | 1 | 61:46 |
| P45 | Synthesized trajectories · NNetNav [Web]: An LM explores websites as a sa | 1 | 62:22 |
| P46 | Synthesized tasks and environments | 0 | — |
| P47 | Synthesized tasks and environments · Build the sandbox, the task, and the checker a | 1 | 64:46 |
| P48 | Synthesized tasks and environments · SWE-smith [Code]: Inject bugs that break exist | 1 | 66:36 |
| P49 | Synthesized tasks and environments · SWE-smith [Code]: Inject bugs that break exist | 1 | 68:20 |
| P50 | Synthesized tasks and environments · R2E-Gym [Code]: Turn ordinary commits into 8.1 | 1 | 70:24 |
| P51 | Synthesized tasks and environments · AgentScaler [Tools]: Build veriﬁable simulated | 1 | 72:10 |
| P52 | Simulated users and environments | 0 | — |
| P53 | Simulated users and environments · An LLM can stand in for the user, the environm | 1 | 73:22 |
| P54 | Simulated users and environments · τ-bench [Tools]: An LLM plays the customer in  | 1 | 73:34 |
| P55 | Simulated users and environments · APIGen-MT [Tools]: LLM reviewers vet task blue | 1 | 74:24 |
| P56 | Simulated users and environments · APIGen-MT [Tools]: LLM reviewers vet task blue | 0 | — |
| P57 | Simulated users and environments · DreamGym [Web]: An LLM “experience model” pred | 2 | 74:32 |
| P58 | What agent data | 0 | — |
| P59 | Accidental Learnings | 1 | 76:06 |
| P60 | Reward Hacking · SWE-bench tasks models with resolving GitHub i | 2 | 76:22 |
| P61 | Reward Hacking · This loophole could be exploited heavily durin | 1 | 78:00 |
| P62 | Reward Hacking · Gaming the test harness: In Anthropic’s produc | 1 | 78:34 |
| P63 | Reward Hacking · A chain-of-thought monitor caught reward hacki | 1 | 79:28 |
| P64 | Reward Hacking · Adding the monitor to the reward made the mode | 0 | — |
| P65 | Reward Hacking · Eval Awareness: On BrowseComp, Claude Opus 4.6 | 0 | — |
| P66 | Reward Hacking · Memorization: Models name the buggy ﬁle from t | 0 | — |
| P67 | Reward Hacking · Memorization: OpenAI recommended retired SWE-b | 1 | 81:24 |
| P68 | Reward Hacking · Misleading: Trained on human approval, a model | 0 | — |
| P69 | Overﬁt to Harness · Multiple harnesses could be used by an LM to c | 1 | 82:12 |
| P70 | Overﬁt to Harness · SFT will cause the model to imitate both capab | 1 | 82:42 |
| P71 | Overﬁt to Harness · LM trained in one harness keeps its convention | 0 | — |
| P72 | Training Trends · SFT can cause overﬁtting: SWE-RL trained on Gi | 1 | 82:54 |
| P73 | Training Trends · RL can overshoot: OpenThoughts-Agent’s best RL | 1 | 83:30 |
| P74 | Training Trends · Best model != Best teacher: In OpenThoughts-Ag | 0 | — |
| P75 | Takeaways | 1 | 84:00 |

</details>

## 逐页对照

### P01 — What Data Do Agents Need?

页面图：`slides/p001.png`（本地）｜飞书图文版 P001

> 讲义文字（节选）：CS329Z: Engineering AI Agents CS 329Z:Engineering AI Agents What Data Do Agents Need? Diyi Yang, Michael Ryan, John Yang

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents CS 329Z:Engineering AI Agents What Data Do Agents Need? Diyi Yang, Michael Ryan, John Yang

### P02 — Roadmap

页面图：`slides/p002.png`（本地）｜飞书图文版 P002

> 讲义文字（节选）：CS329Z: Engineering AI Agents Roadmap

**出现 1 · 00:30–01:42**（置信距离 1）

- **本页讲解**：[00:05] It's really nice to meet everybody just as like a quick way of reintroducing myself. My name is John. I'm currently a third year PhD with D and I have mainly focused on coding agents in the past. So if folks are familiar with like sweet bench or sweet agent program bench more recently, this is all the kind of stuff that I've worked on in the past. So as a segue then into sort of like what we're going to talk about with the second half of the class starting. [00:35] As a reminder, we've kind of gone through a lot of great material about how do you actually [00:42] build agents. [00:43] And early on, definitionally, what does an agent even mean? [00:48] So we talked about the React loop and RAG, and last time in the past couple of lectures, [00:54] you talked about a lot of these meaningful augmentations like memory or multi-agent systems, [01:00] which is kind of a hotter topic these days. [01:03] And then most recently, you talked about optimization, [01:06] which is how to actually make the systems [01:08] around these language models better. [01:12] In the second half, we're going to switch gears a little bit [01:15] and attack a couple of these smaller sub-modules. …（另有 8 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P03 — Roadmap

页面图：`slides/p003.png`（本地）｜飞书图文版 P003

> 讲义文字（节选）：CS329Z: Engineering AI Agents Roadmap What Data Do Agents Need? tl;dr: LMs have gotten dramatically better at agent tasks in the past 2 years, nearly  entirely thanks to the massive inﬂux of creating “agentic” data at scale. In this  lecture, we’ll talk about what data is “agentic”, how it’s minted,

**出现 1 · 01:42–01:52**（置信距离 5）

- **本页讲解**：[01:40] So hopefully very, very exciting. [01:44] All right, okay. [01:45] So with today's roadmap, [01:48] the lecture is what data do agents need? [01:52] So last time we talked about optimizing
- **页前语境**：（无）
- **页后语境**：[01:54] sort of the scaffolding around a language model [01:57] that makes it agentic. [01:59] Today we're gonna talk about what it means [02:01] for the language model itself to become more agentic [02:04] with data as like the primary intervention.

**出现 2 · 02:06–02:34**（置信距离 4）

- **本页讲解**：[02:04] with data as like the primary intervention. [02:07] So we're gonna go through like these five level topics [02:10] like I'm, or four high level topics. [02:12] I'm gonna try to make sure I abide by the time well. [02:15] And just like with my lectures, [02:17] I'll kind of keep like a TLDR, [02:19] which is sort of like the main takeaway. [02:21] How do you actually sort of think about, [02:23] the lens with which you ingest this material? [02:26] I think generally, [02:28] LMs have gotten like very, very good at agent tasks [02:31] in the past two years. …（另有 1 句）
- **页前语境**：[01:52] So last time we talked about optimizing [01:54] sort of the scaffolding around a language model [01:57] that makes it agentic. [01:59] Today we're gonna talk about what it means [02:01] for the language model itself to become more agentic
- **页后语境**：[02:36] when the models could like barely write bash commands [02:39] and we're not able to sort of interact [02:41] with the terminal properly, [02:43] to now it can do like really crazy tasks on terminal bench. [02:46] And so data is like a very, very core reason [02:49] as to why that's happening, right? [02:52] It's not just that the scaffolds are kind of more advanced,

**出现 3 · 03:00–03:30**（置信距离 3）

- **本页讲解**：[02:58] more capable of doing these kinds of tasks. [03:01] So we're gonna take a look at like [03:03] what agentic data actually means, [03:06] especially with respect to things like [03:08] pre-training data or tokens and stuff like that. [03:12] And then we'll pivot around to look at a bunch of papers [03:15] that talk about how we actually mint agentic data at scale. [03:19] And then we'll talk about some of the pitfalls [03:22] and common traps with respect to [03:25] if you train a model on agentic data, [03:28] what are some potentially unwanted behaviors?
- **页前语境**：[02:39] and we're not able to sort of interact [02:41] with the terminal properly, [02:43] to now it can do like really crazy tasks on terminal bench. [02:46] And so data is like a very, very core reason [02:49] as to why that's happening, right? [02:52] It's not just that the scaffolds are kind of more advanced, [02:54] but it's like the underlying model [02:56] that's sort of more inclined,
- **页后语境**：[03:31] Cool, okay, so without further ado, let's launch in. [03:34] And then of course, like if people have any questions, [03:36] like feel free to interject.

### P04 — Motivation

页面图：`slides/p004.png`（本地）｜飞书图文版 P004

> 讲义文字（节选）：CS329Z: Engineering AI Agents Motivation

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Motivation

### P05 — Motivation · Last lecture, we talked about optimizing the s

页面图：`slides/p005.png`（本地）｜飞书图文版 P005

> 讲义文字（节选）：CS329Z: Engineering AI Agents Motivation Last lecture, we talked about optimizing the system around an LM. This lecture,  we’ll be talking about “optimizing” the LM itself. Last Lecture: Weights stay frozen, tune  components surrounding model Today: Make the LM itself a better agent,  data is the ma

**出现 1 · 03:38–04:22**（置信距离 4）

- **本页讲解**：[03:36] like feel free to interject. [03:38] Okay, great. [03:39] So starting with the motivation, right? [03:41] We just talked about it. [03:43] Last time you have memory, you have multi-agent systems, [03:47] you have tools, you have sort of like the workflow [03:50] with which the model is actually sort of interacting, [03:53] whether it's React, whether it's reflection or reflection, [03:57] whether it's like, you know, [04:00] think and plan and execute, things like that. [04:03] So we've all generally sort of in this discussion, [04:07] treated the language model as something that was frozen, right? …（另有 4 句）
- **页前语境**：[03:28] what are some potentially unwanted behaviors? [03:31] Cool, okay, so without further ado, let's launch in. [03:34] And then of course, like if people have any questions,
- **页后语境**：（无）

### P06 — Motivation · Reminder on why data is extremely important. A

页面图：`slides/p006.png`（本地）｜飞书图文版 P006

> 讲义文字（节选）：CS329Z: Engineering AI Agents Motivation Reminder on why data is extremely important. Arguably the key diﬀerentiator today. From Percy’s CS 336 Lecture 13 (Data) Slides Popular post  by James  Betker, a  researcher at  OpenAI. ⬆ Llama 3 report’s section about pre-training  data. ⬇ No data release de

**出现 1 · 04:22–04:54**（置信距离 0）

- **本页讲解**：[04:21] So to kind of motivate it a little bit [04:24] because we're at Stanford [04:26] and we always think about startups and money, [04:29] data is like a big thing these days, right? [04:31] So if you're kind of plugged into like the AI news, [04:35] if you kind of look at a lot of, [04:37] there's a lot of evidence, [04:38] so we'll go through one by one. [04:40] From Percy's like 336 class [04:42] where this is talking about like the fundamentals [04:45] of language models and how to kind of train [04:47] a model from scratch, …（另有 3 句）
- **页前语境**：（无）
- **页后语境**：[04:55] One interesting thought experiment is [04:57] if you took the same model from like three years ago [05:01] and trained it on today's data [05:03] versus you take data from three years ago [05:06] and trained it on the best architecture today, [05:09] like which model do you think would be better? [05:12] And I think there's like a common consensus

**出现 2 · 05:24–05:56**（置信距离 1）

- **本页讲解**：[05:24] And you can kind of see this manifest [05:26] like also in the behavior of like the frontier labs, right? [05:30] So whether it's like folks, you know, [05:32] a researcher at OpenAI writing a blog [05:34] about how data is really important, [05:37] or even if you look at model reports, [05:39] like not just Llama 3, [05:41] you look at Kimi or Minimax or DeepSeek, [05:46] any of the papers that sort of open source [05:48] the weights of their models, you'll quickly see [05:50] that they don't open source the data. [05:52] And I think that's very telling of how important it is.
- **页前语境**：[05:03] versus you take data from three years ago [05:06] and trained it on the best architecture today, [05:09] like which model do you think would be better? [05:12] And I think there's like a common consensus [05:14] that it's really the data today [05:17] that makes a big difference. [05:19] and the architecture while important [05:21] has been kind of like more incremental.
- **页后语境**：[05:57] Cool, and then on the flip side, [05:59] there's a lot of people who are working [06:02] on data vending startups, right? [06:05] So if you do decide to start a data vending startup, [06:08] let me know, and I'd definitely be happy [06:10] to invest a little bit now. [06:12] But anyway, you have companies like Mercor,

### P07 — Motivation · Today’s landscape makes it very clear: frontie

页面图：`slides/p007.png`（本地）｜飞书图文版 P007

> 讲义文字（节选）：CS329Z: Engineering AI Agents Motivation Today’s landscape makes it very clear: frontier LM companies pay a ton for data.

**出现 1 · 06:12–06:46**（置信距离 3）

- **本页讲解**：[06:12] But anyway, you have companies like Mercor, [06:15] Google just bought a startup called Mechanize [06:17] that sort of like builds out [06:19] these really elaborate environments. [06:21] And for the past one to two years, [06:24] I think sort of the demand and then the supply [06:27] for data venting has sort of skyrocketed. [06:30] And we'll kind of see like early on with companies [06:32] like ScaleAI and like 2019, 2018, [06:36] they were selling kind of like more basic data [06:39] in the form of like, [06:40] hey, you just needed like a big web crawl …（另有 2 句）
- **页前语境**：[05:52] And I think that's very telling of how important it is. [05:57] Cool, and then on the flip side, [05:59] there's a lot of people who are working [06:02] on data vending startups, right? [06:05] So if you do decide to start a data vending startup, [06:08] let me know, and I'd definitely be happy [06:10] to invest a little bit now.
- **页后语境**：[06:47] that the format of this data [06:49] is typically a lot more complex. [06:51] We're not just talking about sort of unstructured [06:54] large swaths of documents and tokens, [06:57] we're talking about trajectories and environments [07:00] and just things that are sort of more complex [07:03] in their form factor. [07:05] Cool, okay, so as a quick rehash,

### P08 — Motivation · A reminder on the training phases of an LM, an

页面图：`slides/p008.png`（本地）｜飞书图文版 P008

> 讲义文字（节选）：CS329Z: Engineering AI Agents Motivation A reminder on the training phases of an LM, and where “agent data” lands. “Agent data” typically refers to conversations and  environments. Conversations serve as demonstrations,  environments are places to practice.

**出现 1 · 07:10–09:00**（置信距离 7）

- **本页讲解**：[07:10] hopefully people here have had some experience [07:12] with respect to like training language models [07:15] and what that actually looks like in practice. [07:18] As a quick rehash, remember, there's [07:20] generally three stages of training [07:23] that we generally talk about. [07:25] With pre-training, this is something [07:27] that Michael talked about very early on in the first one [07:31] or two lectures, which was you had a model, [07:34] and then you feed it tons and tons of text corpuses scraped [07:38] from the web or big copies of books. [07:42] And you pre-train the model against this simple objective …（另有 25 句）
- **页前语境**：[06:49] is typically a lot more complex. [06:51] We're not just talking about sort of unstructured [06:54] large swaths of documents and tokens, [06:57] we're talking about trajectories and environments [07:00] and just things that are sort of more complex [07:03] in their form factor. [07:05] Cool, okay, so as a quick rehash,
- **页后语境**：[09:02] So why do we actually need environments [09:05] or these kind of demonstrations and trajectories? [09:07] Like, you know, you might be asking yourself, [09:09] the web already has sort of all the knowledge [09:12] that is needed, like why do we need to spend extra effort [09:16] or extra data and compute [09:19] to actually turn a model agentic?

### P09 — Motivation · Web crawls show a lot of text. Agents need env

页面图：`slides/p009.png`（本地）｜飞书图文版 P009

> 讲义文字（节选）：CS329Z: Engineering AI Agents Motivation Web crawls show a lot of text. Agents need environments to actually interact. What’s on the internet What’s possible in an environment Q: TypeError in parse_date(). I’m  running into an issue where I’m calling  the function and passing in a string,  which sho

**出现 1 · 09:26–10:08**（置信距离 4）

- **本页讲解**：[09:25] that people have come up with. [09:26] One that we'll use to motivate [09:28] the way we'll think about it in this lecture in particular [09:31] is just, you know, think of the internet [09:32] as sort of like a textbook, right? [09:34] Like you have all the information there, [09:36] the model is able to just sort of like learn [09:38] all these factoids. [09:40] But then with respect to actually sort of [09:41] like reading a chemistry textbook versus like carrying out [09:45] like a titration experiment or something like that, [09:49] you might want a lab or like a wet lab …（另有 7 句）
- **页前语境**：[09:05] or these kind of demonstrations and trajectories? [09:07] Like, you know, you might be asking yourself, [09:09] the web already has sort of all the knowledge [09:12] that is needed, like why do we need to spend extra effort [09:16] or extra data and compute [09:19] to actually turn a model agentic? [09:21] So I think there's a lot of good explanations
- **页后语境**：[10:11] in its surface form and you can read, you know, [10:13] all of the Python code that you want, [10:16] but something that pre-training directly [10:18] on that surface form kind of lacks [10:20] is the ability to actually run that code [10:23] and to invoke, you know, like UV and pip install, [10:26] see the standard output and then iterate against that.

### P10 — Motivation · Much evidence that given same base model, post

页面图：`slides/p010.png`（本地）｜飞书图文版 P010

> 讲义文字（节选）：CS329Z: Engineering AI Agents Motivation Much evidence that given same base model, post-train data makes big diﬀerence. From OT-Agent  paper (Raoof  2026), given same  budget of SFT  traces (x-axis),  selecting the most  eﬀective subset  leads to better  performance  across multiple  benchmarks.

**出现 1 · 10:38–11:02**（置信距离 1）

- **本页讲解**：[10:36] Okay, and then on top of this, [10:39] even if you have environments and trajectories, [10:43] then sort of similar to the pre-training paradigm, [10:46] it becomes very important to think about like, [10:48] why train on certain kinds of data? [10:50] Like if I have a thousand trajectories, [10:53] but if I only have compute budget to train [10:55] on a hundred of them, which ones do I pick and why? [10:59] And the same goes for environments, right? [11:01] So we're about to launch like later in this lecture
- **页前语境**：[10:16] but something that pre-training directly [10:18] on that surface form kind of lacks [10:20] is the ability to actually run that code [10:23] and to invoke, you know, like UV and pip install, [10:26] see the standard output and then iterate against that. [10:29] And so that's kind of a good way to think about like, [10:31] why are environments useful in the first place?
- **页后语境**：[11:05] into sort of a review of a lot of sort of [11:07] data creation pipelines that people have put together. [11:10] And so something that's worth kind of asking yourself [11:13] as you see these is like, okay, [11:15] what is the quality of these trajectories and environments? [11:18] Like what kind of capabilities might it reflect? [11:21] What does it miss?

**出现 2 · 11:32–12:06**（置信距离 1）

- **本页讲解**：[11:31] And so this diagram from like the open thoughts agents [11:34] paper led by Ludwig and a bunch of his students at Stanford, [11:40] just showed that after aggregating all of the agent data [11:44] that was available, this paper was released [11:46] a couple months ago. [11:47] So we're talking hundreds of thousands to millions [11:50] of trajectories that with a finite budget of, [11:54] in this case, 100K trajectories from 316 all the way [11:58] to 100K, there's ways to pick the data mixes [12:01] such that with the same trajectory budget, [12:03] you get better performance. [12:05] Cool, okay.
- **页前语境**：[11:10] And so something that's worth kind of asking yourself [11:13] as you see these is like, okay, [11:15] what is the quality of these trajectories and environments? [11:18] Like what kind of capabilities might it reflect? [11:21] What does it miss? [11:23] And then with respect to when you have a lot [11:25] of this kind of data, [11:26] how do you think about like choosing which environments [11:29] and trajectories are good to train on?
- **页后语境**：[12:07] All right, so yeah, we'll move on to the next section, [12:11] but yeah, I'll briefly stop for questions. [12:13] If not, let's keep going, yeah. [12:19] Yes, yes, yeah.

**出现 3 · 12:32–13:02**（置信距离 1）

- **本页讲解**：[12:31] Oh, I see, is your question why the purple line [12:34] is longer than the red line compared to the other ones? [12:36] Yeah, so that's a great question. [12:38] The purple line in this case [12:40] refers to people called Sarah, [12:42] which came out from like a bunch of great UW folks. [12:46] that data set is very suite bench oriented. [12:48] So if you look at sort of the tasks there, [12:50] it all looks like here's a GitHub repo, [12:52] here's a GitHub issue, try to resolve this issue. [12:56] So you can imagine like for this particular domain, [12:58] it's actually like pretty optimized for it. …（另有 1 句）
- **页前语境**：[12:11] but yeah, I'll briefly stop for questions. [12:13] If not, let's keep going, yeah. [12:19] Yes, yes, yeah.
- **页后语境**：[13:03] when you train a general purpose agent, [13:05] like if you're kind of thinking from the perspective [13:07] of like a frontier model builder, [13:08] you want something that operates like very well [13:11] across a lot of agentic benchmarks, right? [13:13] So that's a really good question [13:15] that like yeah if the objective was to hyper optimize for you know github issue repair then [13:21] yeah maybe that would really heavily inform you know the data mixture you apply. Great question.

### P11 — Motivation · Today’s lecture will cover the basics of agent

页面图：`slides/p011.png`（本地）｜飞书图文版 P011

> 讲义文字（节选）：CS329Z: Engineering AI Agents Motivation Today’s lecture will cover the basics of agent data - what it looks like, where it  comes from. Next lecture, we’ll talk about how to select which traces/envs to use. 1 Why does  Agent Data matter? 2 Two Types of Agent Data: Traces, Envs 3 Where does  Agent D

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Motivation Today’s lecture will cover the basics of agent data - what it looks like, where it  comes from. Next lecture, we’ll talk about how to selec

### P12 — Types of Agent Data

页面图：`slides/p012.png`（本地）｜飞书图文版 P012

> 讲义文字（节选）：CS329Z: Engineering AI Agents Types of Agent Data

**出现 1 · 77:52–77:58**（置信距离 8）

- **本页讲解**：[77:50] that you don't want it to solve the task, [77:53] then it's quite likely it will get exposed [77:56] with like the right post-training pressure.
- **页前语境**：[77:40] and it would just solve all of the tasks. [77:42] So that is something to be careful of, [77:45] which is like if your environment has these loopholes [77:48] where it's solving the task in a way
- **页后语境**：[77:59] So, and then this happens in training as well.

### P13 — Types of Agent Data · Karpathy talks about “conversations” and “envi

页面图：`slides/p013.png`（本地）｜飞书图文版 P013

> 讲义文字（节选）：CS329Z: Engineering AI Agents Types of Agent Data Karpathy talks about “conversations” and “environments”. What do they look like? 🎞 Trajectory A recording of an agent solving a task  (issue text + sandbox). Then perform supervised ﬁne-tuning  (SFT) on traces. LM imitates behavior. 📦 Environment A t

**出现 1 · 14:50–15:00**（置信距离 6）

- **本页讲解**：[14:46] OK, so let's talk about agent data and what that means. [14:51] So as we've already kind of been hinting at, [14:53] there's trajectory and environment. [14:55] What do these words actually mean? [14:57] With trajectory, you can almost think of it as a dialogue.
- **页前语境**：[14:29] it's a really good question. [14:31] Usually the way you deal with this [14:32] is you train the model on a bunch of harnesses. [14:35] So then it's robust and sort of generally able [14:39] to follow sort of the tool calls and the instructions [14:41] across a variety of agent systems.
- **页后语境**：[15:01] So if you have seen a conversation data set, [15:03] like wild chat or something like that, [15:05] or if you've just played with chat GPT, [15:08] just think of that dialogue, but effectively [15:10] stored as a JSON. [15:12] And difference between like chat GPT

**出现 2 · 15:12–15:56**（置信距离 6）

- **本页讲解**：[15:12] And difference between like chat GPT [15:15] and sort of an agent trajectory is of course [15:17] what we've been talking about this whole time, [15:19] which is it's not simply just a dialogue [15:22] where you say something and the language model replies, [15:24] it's the model invokes an action, [15:27] if it's like using coding as the general vehicle [15:30] to explain these things, [15:31] it does an LS and it receives sort of like [15:34] the standard output of whatever's in your current folder [15:38] as the observation, right? [15:40] And sometimes it'll just invoke another action afterwards, …（另有 6 句）
- **页前语境**：[14:57] With trajectory, you can almost think of it as a dialogue. [15:01] So if you have seen a conversation data set, [15:03] like wild chat or something like that, [15:05] or if you've just played with chat GPT, [15:08] just think of that dialogue, but effectively [15:10] stored as a JSON.
- **页后语境**：[15:59] with the React paradigm, [16:00] which is like pretty much the predominant paradigm [16:03] for agents today, [16:04] you'll also have sort of thoughts woven in. [16:06] So usually you'll see the model saying like, [16:09] You know, like to address this task first, [16:11] I need to take a look at the current file system, [16:14] LS, observation, CD, you know, observation,

**出现 3 · 16:38–16:58**（置信距离 6）

- **本页讲解**：[16:35] basically just a JSON file of these terms, right? [16:38] Environment, on the other hand, [16:40] is something that's very, very different. [16:41] So with an environment, [16:43] what we're talking about is sort of like some setting [16:47] where the model has an action space [16:49] where it can invoke like a number of commands. [16:53] And then once you run it on the environment, [16:55] it will return an observation. [16:57] So based on what you just heard,
- **页前语境**：[16:14] LS, observation, CD, you know, observation, [16:18] another LS, you know, opens the file [16:21] and then it's this back and forth, back and forth. [16:24] And then typically with these tasks, you know, [16:26] this sort of sequence of react observations keeps going [16:30] until, you know, the model decides to submit [16:33] or something like that. [16:34] So it's a pretty, you know,
- **页后语境**：[17:00] you can imagine that there's a bit of a parallel here. [17:02] A good way to get trajectories [17:04] is to have models like do tasks against environments. [17:08] And I'm going to use the word rollout here, where [17:11] the model performs a sequence of actions, [17:13] tries to accomplish something in an environment. [17:15] And then if you just log that trace, that's a trajectory.

### P14 — Types of Agent Data · Anatomy of a Trajectory; the model’s training 

页面图：`slides/p014.png`（本地）｜飞书图文版 P014

> 讲义文字（节选）：CS329Z: Engineering AI Agents Types of Agent Data Anatomy of a Trajectory; the model’s training objective predicts the actions. Learned: Agents’  thoughts and actions Context only: System  prompt, task, and tool  outputs The format (e.g., tool  calls, ReAct text, code  actions) is dictated by  syste

**出现 1 · 17:22–17:58**（置信距离 2）

- **本页讲解**：[17:21] So this is kind of what it looks like. [17:23] In practice, we'll go through this pretty quickly, [17:25] but a series of agent tool invocations. [17:29] Depending on your task, maybe sometimes you [17:32] have some intermittent user queries that [17:34] are woven into this. [17:36] So, you know, if you use like CODEX or Cloud Code or Muse Code as like a general model, right? [17:41] The user asks for something, agent, you know, action, observation, action, observation, [17:47] action, observation, agent says it's good, user might say something like, [17:51] hey, actually, can you update the color of the website? [17:54] And then you have that trajectory continue on. [17:56] Cool. …（另有 1 句）
- **页前语境**：[17:00] you can imagine that there's a bit of a parallel here. [17:02] A good way to get trajectories [17:04] is to have models like do tasks against environments. [17:08] And I'm going to use the word rollout here, where [17:11] the model performs a sequence of actions, [17:13] tries to accomplish something in an environment. [17:15] And then if you just log that trace, that's a trajectory. [17:19] Cool. [17:19] OK. [17:20] All right.
- **页后语境**：[18:01] but like if you can hearken back on your like language model training experience, [18:05] like typically the way we train a model on a trajectory [18:09] is to mask out the agent commands [18:12] and then give it the agent, [18:14] the action observation sequence leading up [18:16] to that next action and have the model predict

### P15 — Types of Agent Data · Anatomy of a Post-training Task / Environment

页面图：`slides/p015.png`（本地）｜飞书图文版 P015

> 讲义文字（节选）：CS329Z: Engineering AI Agents Types of Agent Data Anatomy of a Post-training Task / Environment You’ll see this ﬁgure again when we discuss agent benchmarks in 2 weeks! Trajectories can  be generated by running LMs on an environment and recording its problem solving as a trace Sandbox / Environment

**出现 1 · 18:24–19:32**（置信距离 5）

- **本页讲解**：[18:22] And then for post-training tasks slash environment [18:26] slash sandbox slash RL task, [18:29] like I'll kind of use these terms interchangeably, [18:33] there's a lot of ways to think about this, [18:35] I think for our mental model right now, [18:36] we can think of it generally as like three big pieces. [18:39] So you have a problem statement, which is like the task, [18:42] like if it's a web browsing task, like, [18:44] hey, go on amazon.com and then purchase this particular item. [18:49] And then the agent is going to be iterating [18:51] against a browser, it's gonna go to amazon.com, [18:54] click this thing, go to the next page, …（另有 16 句）
- **页前语境**：[18:01] but like if you can hearken back on your like language model training experience, [18:05] like typically the way we train a model on a trajectory [18:09] is to mask out the agent commands [18:12] and then give it the agent, [18:14] the action observation sequence leading up [18:16] to that next action and have the model predict [18:19] what the next action should be, okay?
- **页后语境**：（无）

### P16 — Types of Agent Data · For trajectories / SFT, the reward comes from 

页面图：`slides/p016.png`（本地）｜飞书图文版 P016

> 讲义文字（节选）：CS329Z: Engineering AI Agents Types of Agent Data For trajectories / SFT, the reward comes from predicting the correct action. Where  does the reward for environments / RL come from? Reliable, but narrow General, but fuzzy Code Tests Run a suite of unit  tests that check  deterministically Rubrics H

**出现 1 · 19:32–19:52**（置信距离 0）

- **本页讲解**：[19:31] So we'll take a look at that in the next slide, [19:35] which is like, you can have these kind of [19:37] more deterministic things, [19:38] which is like running a unit test, right? [19:40] Like if your task is, you know, [19:42] implement merge sort as an algorithm, [19:45] then, you know, you just run like a bunch of unit tests [19:48] with unsorted lists and check that [19:50] what comes out of it is sorted.
- **页前语境**：（无）
- **页后语境**：[19:52] If you have something that's a little bit more high level, [19:55] like for example, hey, you know, [19:58] there's a good evaluation from OpenAI called like GDP eval. [20:04] And that evaluation is all about like [20:05] doing economically valuable tasks. [20:08] Well, depending on the task, [20:09] in that case there might not be a very deterministic answer.

**出现 2 · 20:34–20:54**（置信距离 0）

- **本页讲解**：[20:34] And then, you know, let's just say like, [20:37] you have a very open-ended dialogue question. [20:40] There's not really sort of a clear rubric [20:42] that you can say is the definitively correct answer, [20:45] but if you're able to sort of like A-B test things [20:48] across a human population, [20:51] you can have sort of preference-based voting [20:53] as a form of evaluation.
- **页前语境**：[20:13] Maybe you wanna make sure [20:14] that the solution is formatted a current way [20:16] or formatted some specific way [20:19] or that it surfaced this answer, [20:21] but some set of answers all sort of qualify [20:24] as the correct answer. [20:27] if you can't really capture things deterministically, [20:29] then using language models as judges or rubrics [20:32] that could be quite helpful.
- **页后语境**：[20:55] So if folks know, like, Ella Marina or Arena [20:58] as like a company, Alpaca, eval, [21:00] which came out of a Stanford lab [21:03] with Tatsu's lab two years ago, [21:05] this is all about sort of like given one question [21:09] and two candidate answers, like which one do you prefer, [21:12] right, and there's no sort of fixed rubric for that.

### P17 — Types of Agent Data · How do we train on trajectories vs. environmen

页面图：`slides/p017.png`（本地）｜飞书图文版 P017

> 讲义文字（节选）：CS329Z: Engineering AI Agents Types of Agent Data How do we train on trajectories vs. environments? 📦 Environment Many Rollouts Curate ⇒ SFT Data Imitate what’s kept Score ⇒ RL Update Weight attempt by reward

**出现 1 · 21:22–22:10**（置信距离 6）

- **本页讲解**：[21:21] this is kind of the way to generally think about [21:24] like how do we actually train a language model [21:26] on these things, right? [21:27] So we won't get into the nitty gritty of it [21:30] because other classes do a good job of covering that. [21:33] But as we talked about with SFT data, [21:36] it's very sort of like imitation learning [21:38] or behavior cloning. [21:39] Like if you have done some machine learning classes [21:42] and you're familiar with this idea of like, okay, [21:45] you want one model to kind of copy [21:47] what exactly this data distribution is doing, …（另有 8 句）
- **页前语境**：[21:00] which came out of a Stanford lab [21:03] with Tatsu's lab two years ago, [21:05] this is all about sort of like given one question [21:09] and two candidate answers, like which one do you prefer, [21:12] right, and there's no sort of fixed rubric for that. [21:16] Cool, okay, and so to kind of summarize it a little bit, [21:20] given the form factor of data,
- **页后语境**：（无）

### P18 — How much data at each stage?

页面图：`slides/p018.png`（本地）｜飞书图文版 P018

> 讲义文字（节选）：CS329Z: Engineering AI Agents How much data at each stage? Labs usually don’t disclose it. Deepseek v3  (2 yrs ago), v3.2 (1 yr) is a data point. 14.8T Pretraining tokens (v3) 1.5M SFT Examples (v3) 85k RL Task Prompts (v3.2) v3 Compute Comparison (Measured in H800 GPU Hours) 2,664k 119k 5k Pre Mid 

**出现 1 · 22:10–23:10**（置信距离 2）

- **本页讲解**：[22:09] Cool. [22:11] And then last but not least, [22:12] before we move on to the data section, [22:14] I think something that's sort of helpful [22:16] in terms of thinking about the scale of training [22:19] is just to look at like the number of tokens, [22:22] environment that we allocate towards each training phase. [22:25] So a simple way, there's honestly, unfortunately, [22:31] not a lot of data points for this available in the open [22:33] because a lot of these labs keep this information secret. [22:36] But a couple of years ago with DeepSeq, [22:39] when they released the V3 paper, …（另有 12 句）
- **页前语境**：（无）
- **页后语境**：[23:11] But yeah, just to give a sense of the scale, [23:14] SFT and RL are certainly a bit lighter than pre-training [23:17] in terms of total compute, [23:19] but in terms of shaping the behavior of the final model, [23:22] it has pretty, pretty huge impact. [23:27] Okay, all right. [23:28] Any questions? [23:30] Otherwise I'll move on.

### P19 — Where does Agent Data come from?

页面图：`slides/p019.png`（本地）｜飞书图文版 P019

> 讲义文字（节选）：CS329Z: Engineering AI Agents Where does Agent Data come from?

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Where does Agent Data come from?

### P20 — Where does Agent Data come from?

页面图：`slides/p020.png`（本地）｜飞书图文版 P020

> 讲义文字（节选）：CS329Z: Engineering AI Agents Where does Agent Data come from? In this section, we’ll cover strategies for collecting large groups of environments,  tasks, and trajectories. For each strategy, consider the cost, realism, and scalability of the approach.  Consider why [or why not] the approach works 

**出现 1 · 25:30–26:26**（置信距离 1）

- **本页讲解**：[25:29] So we provide like an outline of five general strategies, [25:34] but I wouldn't overfit to thinking that like, [25:36] oh, this is the end all be all, [25:38] there are only these five buckets. [25:40] It's more just a way to help us sort of like [25:42] understand the relationships between all these methods. [25:46] But I do think something generally very fun [25:48] about the data domain is that you get to be [25:50] like very, very creative. [25:52] And as you consider, as we go through these papers, [25:56] I think it would be really good to just in your mind, [25:59] like consider like, hey, what are the sort of factors …（另有 8 句）
- **页前语境**：[25:09] Cool, awesome, great questions. [25:11] Okay, cool, all right, let's talk about agent data now. [25:14] So now that you hopefully have like a general model [25:18] of like, okay, trajectories and environments [25:21] and sort of conceptually what those look like, [25:24] we'll now make this concrete. [25:25] and we'll look at a lot of different strategies [25:28] for collecting ancient data.
- **页后语境**：[26:26] Like is the environment faithful? [26:28] Is the verification gonna be good? [26:30] Is it sort of just a bunch of high level rubrics [26:33] or are you writing unit tests [26:34] or those unit tests comprehensive? [26:36] So like, you know, there's a lot of ways [26:39] to kind of think about it [26:40] and hopefully this will be sort of a fun exercise, [26:42] but all right, okay, a little bit behind. [26:44] So I'll like speed run a little bit through this,

### P21 — Human Demonstrations

页面图：`slides/p021.png`（本地）｜飞书图文版 P021

> 讲义文字（节选）：CS329Z: Engineering AI Agents Human Demonstrations

**出现 1 · 54:48–54:56**（置信距离 2）

- **本页讲解**：[54:47] sort of hinted upon, but we're kind of gonna talk about like, [54:50] okay, like how do we actually sort of, [54:52] when we maybe only have an environment [54:54] or sort of very limited resources, [54:55] how do we actually sort of synthesize trajectories, right?
- **页前语境**：[54:38] Cool, okay. [54:38] So we talked a bit about sort of like [54:42] generally mining things from the web. [54:44] Here we're gonna sort of tangentially already
- **页后语境**：（无）

### P22 — Human Demonstrations · People do the task while a recorder captures e

页面图：`slides/p022.png`（本地）｜飞书图文版 P022

> 讲义文字（节选）：CS329Z: Engineering AI Agents Human Demonstrations People do the task while a recorder captures every step. 1 Deﬁne Write task goals  on real sites or  apps 2 Perform An annotator  completes each  task by hand 3 Record Log every  screen state +  click, keystroke 4 Filter Drop failed or  noisy runs a

**出现 1 · 26:50–27:46**（置信距离 3）

- **本页讲解**：[26:50] So human demonstrations, first and foremost, [26:54] people do the task and then usually what happens [26:57] is you have some sort of logging [26:59] or recording that's happening [27:01] that is then sort of like, you know, [27:03] recording those steps as like a trajectory. [27:06] And so generally the paradigm that you'll kind of see there [27:09] and then the next two examples we'll look at [27:12] are generally focused on web agents [27:14] and computer use agents or like Kua as an abbreviation. [27:19] usually what you do is you kind of like, [27:21] give someone, you know, …（另有 10 句）
- **页前语境**：[26:28] Is the verification gonna be good? [26:30] Is it sort of just a bunch of high level rubrics [26:33] or are you writing unit tests [26:34] or those unit tests comprehensive? [26:36] So like, you know, there's a lot of ways [26:39] to kind of think about it [26:40] and hopefully this will be sort of a fun exercise, [26:42] but all right, okay, a little bit behind. [26:44] So I'll like speed run a little bit through this, [26:47] but again, please feel free to stop with questions.
- **页后语境**：（无）

### P23 — Human Demonstrations · Mind2Web [Web]: Crowdworkers recorded action s

页面图：`slides/p023.png`（本地）｜飞书图文版 P023

> 讲义文字（节选）：CS329Z: Engineering AI Agents Human Demonstrations Mind2Web [Web]: Crowdworkers recorded action sequences for 2,000+  open-ended tasks on 137 real websites spanning 31 domains. Deng, Xiang, et al. "Mind2web: Towards a generalist agent for the web." NeurIPS 2023

**出现 1 · 27:46–27:56**（置信距离 3）

- **本页讲解**：[27:43] that you can train the model on, cool. [27:47] So Mind to Web is a paper that explored this very, very [27:52] early on for web agents. [27:55] So before this, you had leading up
- **页前语境**：（无）
- **页后语境**：[27:59] to more modern web agent work, you [28:02] had a lot of more simple environments. [28:04] These were papers like Mini World of Bits or WOB, [28:09] webshop. [28:10] And so most web agent research was [28:13] characterized as sort of having simpler toy environments

**出现 2 · 28:28–29:16**（置信距离 3）

- **本页讲解**：[28:27] So a big leap was then made around this time [28:31] where right around when Chet GPT came out of like, [28:34] okay, can we actually get agents to do tasks [28:37] on like real world websites [28:39] and not these kind of simulated settings? [28:41] So the way they went about this [28:43] is you literally just take a look at a bunch of websites, [28:46] I don't know, United.com or the DMV or Yelp, Twitter, [28:50] and you're pretty easily at that point, [28:54] think this is like chat, GPT, like 3.5 turbo. [28:59] Given a website, the model's able to kind of synthesize [29:02] some meaningful set of tasks. …（另有 6 句）
- **页前语境**：[28:04] These were papers like Mini World of Bits or WOB, [28:09] webshop. [28:10] And so most web agent research was [28:13] characterized as sort of having simpler toy environments [28:17] that weren't very high fidelity. [28:19] Maybe there's like an Amazon simulator, [28:21] but it's like missing all of the graphics [28:23] and it's just like an orange bar at the top [28:25] and like a couple products, right?
- **页后语境**：（无）

### P24 — Human Demonstrations · Mind2Web [Web]: Crowdworkers recorded action s

页面图：`slides/p024.png`（本地）｜飞书图文版 P024

> 讲义文字（节选）：CS329Z: Engineering AI Agents Human Demonstrations Mind2Web [Web]: Crowdworkers recorded action sequences for 2,000+  open-ended tasks on 137 real websites spanning 31 domains.

**出现 1 · 29:16–29:40**（置信距离 7）

- **本页讲解**：[29:15] try to achieve in this setting. [29:17] And by doing this, the folks were able to come up [29:21] with a big taxonomy. [29:23] Generally, like each of, you know, [29:25] there's like the larger domains, [29:27] and each of the subdomains just kind of points [29:29] to, you know, different things. [29:30] Airlines would be like delta, southwest.com, [29:34] you know, book a flight, cancel a flight, [29:36] change my seating, stuff like that. [29:38] And then you simply literally ask a person,
- **页前语境**：（无）
- **页后语境**：（无）

### P25 — Human Demonstrations · Mind2Web [Web]: Crowdworkers recorded action s

页面图：`slides/p025.png`（本地）｜飞书图文版 P025

> 讲义文字（节选）：CS329Z: Engineering AI Agents Human Demonstrations Mind2Web [Web]: Crowdworkers recorded action sequences for 2,000+  open-ended tasks on 137 real websites spanning 31 domains.

**出现 1 · 29:40–31:18**（置信距离 0）

- **本页讲解**：[29:38] And then you simply literally ask a person, [29:43] like given this task on this website, [29:46] actually carry it out, right? [29:47] And so like for some of these things, [29:49] like if you wanna look into the paper of like [29:51] how they deal with like things that require purchasing [29:54] and those finer grain details, they're all available. [29:56] But the main interesting thing to take away here [29:59] is that then from these trajectories, [30:01] like mechanically, the user clicks a button [30:06] on the web page. [30:07] The way you can sort of log this properly …（另有 24 句）
- **页前语境**：（无）
- **页后语境**：[31:20] So we're talking about things like Web Arena or Web Shop. [31:24] We'll do an evaluations deep dive in two lectures. [31:28] Yes, yeah. [31:33] How do you store interactions with the dog? [31:38] Do you take screenshots?

### P26 — Human Demonstrations · OpenCUA [CUA]: An app on annotators’ own compu

页面图：`slides/p026.png`（本地）｜飞书图文版 P026

> 讲义文字（节选）：CS329Z: Engineering AI Agents Human Demonstrations OpenCUA [CUA]: An app on annotators’ own computers records screen video,  mouse, and keyboard, yielding 22.6K tasks across Windows, macOS, and Ubuntu. Wang, Xinyuan, et al. "Opencua: Open foundations for computer-use agents." NeurIPS 2026

**出现 1 · 33:38–35:02**（置信距离 0）

- **本页讲解**：[33:35] So we'll see a lot of like web and kua stuff come up again, right? So with before what happened was that like [33:42] you know, the user was kind of like carrying out the [33:47] Carrying out the task, but then what gets saved is just the trajectory and open kua [33:53] What they do is they decide to just record the whole thing [33:56] So this is very much sort of like a much higher fidelity version of doing like computer use training data [34:02] So in this case like they actually create this thing called like an agent net tool and it runs on the annotators computers [34:09] And so like beyond just sort of like oh the browser clicks now what you're able to do with this is you can technically [34:18] capture tasks that go beyond the web browser and involve like [34:22] you know, taking a file, uploading it to your browser, [34:26] you know, having like, you know, [34:28] chat GPT generate an image, [34:30] download the PNG, put it in Figma. …（另有 11 句）
- **页前语境**：[33:14] is screenshots of the original website, VMs, [33:18] sort of like the accessibility tree [33:20] when you do inspect element of the HTML. [33:23] These are all viable representations, [33:25] but it really kind of depends on [33:26] what you want the agent to do, yeah, cool. [33:29] Okay, so kind of like as a very nice segue then we'll look at like a bunch of different strategies
- **页后语境**：（无）

### P27 — Human Demonstrations · OpenCUA [CUA]: An app on annotators’ own compu

页面图：`slides/p027.png`（本地）｜飞书图文版 P027

> 讲义文字（节选）：CS329Z: Engineering AI Agents Human Demonstrations OpenCUA [CUA]: An app on annotators’ own computers records screen video,  mouse, and keyboard, yielding 22.6K tasks across Windows, macOS, and Ubuntu.

**出现 1 · 35:02–36:18**（置信距离 3）

- **本页讲解**：[35:02] Cool. [35:02] Okay. [35:03] And then again, similar to before, [35:05] to kind of hammer it home, right? [35:06] A lot of this early work that we still even do till today [35:10] is that, you know, there is fundamentally [35:13] this thing that you have to overcome, [35:15] which is that, you know, [35:16] when a human carries out the task on a desktop, [35:20] the action space for what the human is operating over [35:24] can be sort of very, very granular, right? [35:26] Like when you look at the trace of what a human does, …（另有 21 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P28 — Human Demonstrations · Case Study: Mind2Web versus OpenCUA. What’s th

页面图：`slides/p028.png`（本地）｜飞书图文版 P028

> 讲义文字（节选）：CS329Z: Engineering AI Agents Human Demonstrations Case Study: Mind2Web versus OpenCUA. What’s the diﬀerence? Mind2Web OpenCUA Who records Crowdworkers in a recording tool Annotators on their own computers Environment Web only: 137 sites, 31 domains Desktop: 3 OSes, 200+ apps, sites Recorded Actions

**出现 1 · 36:18–37:20**（置信距离 0）

- **本页讲解**：[36:16] So just as like, again, like revisiting, [36:21] we quickly talked about these two methods, [36:23] like what are the differences, right? [36:24] So in both of them, you have some sort of recording tool, [36:29] like the main distinction is for the first one [36:31] is kind of like specific to the browser. [36:33] On the other one, someone's literally downloading, [36:36] you know, a Mac or a Windows application, [36:38] and it is like logging sort of exactly [36:40] what's happening on the screen, right? [36:42] Now, by virtue of the logging mechanism [36:45] being kind of different, …（另有 12 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P29 — Mined from the web + world

页面图：`slides/p029.png`（本地）｜飞书图文版 P029

> 讲义文字（节选）：CS329Z: Engineering AI Agents Mined from the web + world

**出现 1 · 37:20–37:28**（置信距离 3）

- **本页讲解**：[37:17] So cool, okay. [37:20] And then moving on, so another set, [37:23] so we talked about sort of like having humans annotate [37:26] and carry out things. [37:27] As you might imagine, this is like pretty expensive, right?
- **页前语境**：（无）
- **页后语境**：[37:30] You need like to pay people, [37:32] people need to sort of like understand the instruction [37:35] and do a good job and you need to quality filter. [37:38] This is like quite a bit of overhead, right? [37:40] So that very, very easily motivates like, [37:43] can we potentially source environments and trajectories [37:46] from things that are just already available online?

**出现 2 · 72:40–72:48**（置信距离 4）

- **本页讲解**：[72:37] we've talked about sort of mostly about trajectories [72:41] and environments where the model is being asked [72:44] to just do the task independently. [72:48] More recently, there are more benchmarks emerging
- **页前语境**：[72:35] And then last but not least,
- **页后语境**：[72:52] where people care about emphasizing that, like, hey, [72:56] coding agents are not just doing tasks in isolation. [72:59] You want them to do tasks well with respect to a user. [73:02] And that generalizes very well to things [73:05] like customer service or something like that, [73:07] where part of the task should be to interact with a user.

### P30 — Mined from the web + world · Convert online artifacts (issue reports, tutor

页面图：`slides/p030.png`（本地）｜飞书图文版 P030

> 讲义文字（节选）：CS329Z: Engineering AI Agents Mined from the web + world Convert online artifacts (issue reports, tutorials) into trajectories, environments. RAW SOURCES CONVERSION OUTPUT Code history GitHub issues and the PRs  that ﬁxed them Written tutorials How-to guides turned into  step lists Videos Screen rec

**出现 1 · 37:50–38:44**（置信距离 6）

- **本页讲解**：[37:48] And we'll go through a couple of examples here, right? [37:51] So, but just as like a general way to think about it, [37:54] the web has like a lot of different artifacts. [37:57] So you can think like GitHub repository is one of them. [38:01] Tutorials like WikiHow is like another version of this. [38:05] Videos like on YouTube or something [38:07] are also kind of like some form of raw data. [38:12] But the general idea of these works is how do you operationalize these artifacts, right? [38:18] If you pre-train across a tutorial, you'll have memorized the tutorial. [38:21] This is more about, like, can we actually sort of operationalize the tutorial as a trajectory [38:26] that's, like, played out against a real website? [38:28] Or can we sort of, like, have an environment where the model's actually able to sort of, like, …（另有 4 句）
- **页前语境**：[37:30] You need like to pay people, [37:32] people need to sort of like understand the instruction [37:35] and do a good job and you need to quality filter. [37:38] This is like quite a bit of overhead, right? [37:40] So that very, very easily motivates like, [37:43] can we potentially source environments and trajectories [37:46] from things that are just already available online?
- **页后语境**：（无）

### P31 — Mined from the web + world · SWE-rebench [Code]: A fully automated pipeline

页面图：`slides/p031.png`（本地）｜飞书图文版 P031

> 讲义文字（节选）：CS329Z: Engineering AI Agents Mined from the web + world SWE-rebench [Code]: A fully automated pipeline mined 21,336 veriﬁable tasks from  3,468 GitHub repositories, including environment setup and test validation. Badertdinov, Ibragim, et al. "Swe-rebench: An automated pipeline for task collection 

**出现 1 · 38:44–39:30**（置信距离 3）

- **本页讲解**：[38:43] observation. Cool. So at this point, you might have already covered a [38:48] suite bench, but just as like a very quick rehash. This was one of [38:53] sort of the most early on coding benchmarks that transitioned into [38:59] sort of like more real world software engineering, right? So the [39:01] premise of this work was, I give the model a task environment, like in [39:07] this case, a post training environment where I give it the GitHub [39:10] repo and I give it a particular issue and I ask the model, [39:13] can you resolve this issue in the code base? [39:16] This is hopefully familiar stuff. [39:19] This work was initially released as a benchmark [39:21] very, very soon after a lot of teams started to think about [39:25] well, how do you automate the creation …（另有 2 句）
- **页前语境**：（无）
- **页后语境**：[39:33] you can imagine that a way to simply scale this up [39:36] is you take a lot of repos, [39:37] you can write pretty deterministic scripts [39:39] to like crawl GitHub PRs, crawl GitHub issues, [39:43] figure out which issues are related to which PRs, [39:46] and then like create the environments around those PRs.

**出现 2 · 40:08–40:20**（置信距离 4）

- **本页讲解**：[40:07] So Sweetbench, the original benchmark [40:09] had 2,294 task instances. [40:12] The Sweetbench paper from a bunch of folks at Nebius [40:17] scaled this up to like 20,000 tasks.
- **页前语境**：[39:46] and then like create the environments around those PRs. [39:50] So if a PR fixed the issue, [39:53] then give the model the code base that came before that PR, [39:56] which had that bug, [39:58] and then verify that when you apply the PR, [40:00] it passes all of the tests. [40:02] So these are all pretty mechanical steps. [40:05] You can just do this at scale.
- **页后语境**：（无）

**出现 3 · 47:48–48:06**（置信距离 3）

- **本页讲解**：[47:45] So it basically uses exactly what the original SweetRevenge [47:49] pipeline proposed, which is that when [47:51] you look at a pull request, which kind of just represents [47:55] the solution that was put forth, oftentimes with PR, [48:00] you'll also find tests that that person wrote to verify [48:04] that the fix works properly. [48:06] So it's sort of like, as a response to this bug,
- **页前语境**：[47:26] I'm assuming like, you have to be hard to get a solution [47:29] like they're public use. [47:31] Yeah. [47:32] No, that's a really good point. [47:33] So at least for the web ones that we've talked about so far, [47:37] they're all trajectories. [47:38] So we're not too worried about verification with trajectories. [47:40] We can just train directly on the search. [47:43] for something like SweetRevenge.
- **页后语境**：[48:09] I'm going to write the solution code that actually addresses it, [48:11] but then I'm also gonna add some regression testing [48:13] to make sure that we don't make, you know, [48:15] the same issue doesn't arise again. [48:18] With SWE bench and then inherited by SWE re-bench, [48:21] they kind of do the same thing, [48:22] which is like, we're just gonna use those tests [48:25] that the PR contributed as the verification.

### P32 — Mined from the web + world · SWE-rebench [Code]: A fully automated pipeline

页面图：`slides/p032.png`（本地）｜飞书图文版 P032

> 讲义文字（节选）：CS329Z: Engineering AI Agents Mined from the web + world SWE-rebench [Code]: A fully automated pipeline mined 21,336 veriﬁable tasks from  3,468 GitHub repositories, including environment setup and test validation. Badertdinov, Ibragim, et al. "Swe-rebench: An automated pipeline for task collection 

**出现 1 · 40:20–41:30**（置信距离 1）

- **本页讲解**：[40:21] And so general things that you then pay attention to [40:25] when you do these things at scale [40:26] is you potentially have to have a lot of quality control [40:29] around the pipeline, right? [40:31] Like, are these actually GitHub repos that are used? [40:34] Do you wanna filter by the number of stars [40:37] that the GitHub repo has, the number of issues it has, [40:39] the number of PRs, why is one heuristic better [40:42] than the other one, what do you actually care about, right? [40:45] That's sort of like the top level of the filter. [40:48] Then sort of like when you actually take the PR [40:51] and you want to install the code base, …（另有 16 句）
- **页前语境**：（无）
- **页后语境**：[41:32] some of those initial questions, [41:34] but the point of raising those questions [41:35] is then when you kind of scale a lot of these, you know, [41:39] benchmarks into full fledged task pipelines, [41:43] you know, it's very interesting to think about like [41:45] what makes a task high quality at scale [41:47] and those questions emerge very quickly. [41:49] Cool.

### P33 — Mined from the web + world · AgentTrek [Web]: Harvest how-to tutorials from

页面图：`slides/p033.png`（本地）｜飞书图文版 P033

> 讲义文字（节选）：CS329Z: Engineering AI Agents Mined from the web + world AgentTrek [Web]: Harvest how-to tutorials from the web, have a VLM agent replay  them in a real browser, and keep veriﬁed runs, at $0.55 per trajectory. Xu, Yiheng, et al. "Agenttrek: Agent trajectory synthesis via guiding replay with web tuto

**出现 1 · 42:10–43:26**（置信距离 4）

- **本页讲解**：[42:08] that would be required to accomplish the task. [42:11] The nice thing is that WikiHow, [42:13] so this paper called Agent Trek, [42:15] they had this general premise that WikiHow [42:19] and tutorials are online, [42:21] are effectively already an action space, [42:23] like a step-by-step series of actions [42:25] that are readily available. [42:27] The main issue is that they're represented as tutorials [42:30] and there's no environment [42:32] or we haven't actually sort of played out the tutorial. [42:35] So from the diagram here, what they did …（另有 23 句）
- **页前语境**：[41:49] Cool. [41:50] Okay. [41:51] And then similarly now instead of human annotation, [41:56] cause you can imagine like basically the role [41:58] of the human annotator for a lot of these web [42:00] and Kua tasks was to sort of like carry out the task, [42:04] and to actually sort of like do the actions
- **页后语境**：[43:29] What they do is they take these tutorials [43:33] and then they take a language model [43:35] and they basically give it sort of the website [43:37] kind of like the setup that we had before. [43:40] And the language model by reading the tutorial [43:43] is simply just doing the mapping of the tutorial [43:45] says to do this in terms of the steps

**出现 2 · 44:20–44:30**（置信距离 4）

- **本页讲解**：[44:19] So then in the paper, they say it's about 50 cents [44:23] per trajectory as just like a general way [44:25] to think about the cost and then they train like a weaker, [44:28] like a quen model to then do like a lot of web tasks.
- **页前语境**：[43:57] This is a pretty, I think it's quite clever. [44:00] With this, now you've replaced human labor [44:04] with a language model compute, right? [44:06] Now you're kind of spending money on inference calls [44:08] to chat GPT or, you know, Claude or something like that [44:12] to create those actions, come up with those thoughts [44:15] and then you create a bunch of trajectories [44:17] that come out of this.
- **页后语境**：（无）

### P34 — Mined from the web + world · AgentTrek [Web]: Harvest how-to tutorials from

页面图：`slides/p034.png`（本地）｜飞书图文版 P034

> 讲义文字（节选）：CS329Z: Engineering AI Agents Mined from the web + world AgentTrek [Web]: Harvest how-to tutorials from the web, have a VLM agent replay  them in a real browser, and keep veriﬁed runs, at $0.55 per trajectory. Xu, Yiheng, et al. "Agenttrek: Agent trajectory synthesis via guiding replay with web tuto

**出现 1 · 44:30–45:22**（置信距离 1）

- **本页讲解**：[44:28] like a quen model to then do like a lot of web tasks. [44:34] So they do this comparison within their paper [44:38] or they contrast it with a lot of the other web data sets, [44:44] web trajectories that have emerged. [44:46] I think when you generally take a look [44:48] at a lot of benchmark and data papers, [44:51] you'll see this table come up [44:52] and I think it's like an interesting way [44:54] to think about how the authors thought about [44:57] why this data is impactful, right? [44:58] So from before, I think Agent Trick was mainly impressive [45:01] because it really dwarfs the prior data sets …（另有 8 句）
- **页前语境**：（无）
- **页后语境**：[45:23] And then it's like, that's sort of what the trajectory [45:25] consists of, or it's sort of more high-level things [45:28] like I want you to purchase a ticket, [45:29] but it doesn't really describe how. [45:31] The high and low here is just to indicate that like, [45:33] yeah, we tell the model like both the overall objective [45:36] and the way to carry it out. [45:37] And that's why our trajectories are good to train on [45:39] because it has both, yeah. [45:42] Cool, yeah, question, yeah.

### P35 — Mined from the web + world · AgentTrek [Web]: Harvest how-to tutorials from

页面图：`slides/p035.png`（本地）｜飞书图文版 P035

> 讲义文字（节选）：CS329Z: Engineering AI Agents Mined from the web + world AgentTrek [Web]: Harvest how-to tutorials from the web, have a VLM agent replay  them in a real browser, and keep veriﬁed runs, at $0.55 per trajectory.

**出现 1 · 50:02–50:26**（置信距离 0）

- **本页讲解**：[50:00] yeah, with the agent treks stuff, [50:03] as we talked about like, [50:04] this is literally how it looks like in practice, right? [50:06] So we have the tutorial, [50:07] which effectively just constitutes the thoughts in this case. [50:12] So, you know, going by the React paradigm, [50:14] the tutorial provides the reasoning [50:17] and the model is essentially just filling in the actions. [50:20] And this turns out to be a pretty effective way [50:22] to achieve good performance at the time.
- **页前语境**：[49:41] it says to purchase the ticket, [49:43] let's take a look at the annotator's environment [49:45] and make sure that the purchase was actually made. [49:47] If the purchase wasn't made, [49:48] maybe that's a good signal to not use this trajectory [49:51] because it might've been a fail. [49:52] Yeah, yeah, cool, great questions, cool, okay. [49:57] All right, okay, and then just as,
- **页后语境**：（无）

### P36 — Mined from the web + world · VideoAgentTrek [CUA]: Inverse dynamics model l

页面图：`slides/p036.png`（本地）｜飞书图文版 P036

> 讲义文字（节选）：CS329Z: Engineering AI Agents Mined from the web + world VideoAgentTrek [CUA]: Inverse dynamics model labels 39k YouTube  screen-recording tutorials with clicks and keystrokes, yields 1.52M interaction steps. Lu, Dunjie, et al. "VideoAgentTrek: Computer use pretraining from unlabeled videos." (arXiv

**出现 1 · 50:26–50:58**（置信距离 1）

- **本页讲解**：[50:22] to achieve good performance at the time. [50:27] Okay, and then last but not least, [50:29] so we talked about like GitHub repos is one thing, [50:31] we talked about tutorials as another thing. [50:34] And then video is something that I think folks [50:37] are actually still actively investigating, right? [50:39] So in the same way that like a WikiHow is a text form [50:45] of sort of a golden set of actions, [50:47] there's plenty of tutorials on YouTube as well. [50:52] The main difference here is how do you actually [50:55] sort of like ingest the video, right? [50:57] So kind of like we were talking about before
- **页前语境**：（无）
- **页后语境**：[51:00] with all of these papers, [51:02] The common theme is I have some sort of like natural index [51:07] that I am ingesting and then it's important [51:10] to then take the natural index of videos [51:13] or trajectories or like button clicks or whatever [51:16] and then map them over to an action

### P37 — Mined from the web + world · VideoAgentTrek [CUA]: Inverse dynamics model l

页面图：`slides/p037.png`（本地）｜飞书图文版 P037

> 讲义文字（节选）：CS329Z: Engineering AI Agents Mined from the web + world VideoAgentTrek [CUA]: Inverse dynamics model labels 39k YouTube  screen-recording tutorials with clicks and keystrokes, yields 1.52M interaction steps. Lu, Dunjie, et al. "VideoAgentTrek: Computer use pretraining from unlabeled videos." (arXiv

**出现 1 · 53:50–54:38**（置信距离 0）

- **本页讲解**：[53:50] And then again, like, yeah, [53:52] there's like sort of a longer pipeline here. [53:55] I guess effectively we already kind of talked about it. [53:57] So I won't go into this in depth, [53:59] but you know, I think a general good model [54:01] as we're sort of really sort of driving home here [54:04] is that you take an index, [54:06] there's this general premise around like, [54:07] how do you actually filter, you know, [54:10] online videos or blah, blah, blah [54:11] for what you specifically need, right? [54:13] Like a internet corpus to just tutorials, …（另有 11 句）
- **页前语境**：[53:29] and then the model's goal was to like fill in the actions. [53:32] In this case, we can infer the actions [53:34] from the video to action model, [53:36] but then the language models roles [53:38] to then maybe backfill the reasoning. [53:40] So I think they're all valid approaches, [53:42] but it's, yeah, you pointed out [53:44] like a very good point there, yeah. [53:46] Cool, yeah, of course, cool. [53:47] Okay, all right, okay.
- **页后语境**：[54:38] So we talked a bit about sort of like [54:42] generally mining things from the web. [54:44] Here we're gonna sort of tangentially already [54:47] sort of hinted upon, but we're kind of gonna talk about like,

### P38 — Synthesized trajectories

页面图：`slides/p038.png`（本地）｜飞书图文版 P038

> 讲义文字（节选）：CS329Z: Engineering AI Agents Synthesized trajectories

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Synthesized trajectories

### P39 — Synthesized trajectories · Given a task or an environment, a model writes

页面图：`slides/p039.png`（本地）｜飞书图文版 P039

> 讲义文字（节选）：CS329Z: Engineering AI Agents Synthesized trajectories Given a task or an environment, a model writes or runs the steps itself, and a ﬁlter  keeps the good runs. Instruction ﬁrst Synatra Start from a task  or tutorial LLM writes the  steps without  running them Filter drops  invalid samples Interact

**出现 1 · 54:56–56:06**（置信距离 8）

- **本页讲解**：[54:55] how do we actually sort of synthesize trajectories, right? [54:59] So given a task or an environment, [55:02] then the idea is that like to get trajectories, [55:04] we just have the model carry it out within the environment [55:07] and how can we kind of do these things at scale, right? [55:10] So this is, the Agent Trek stuff [55:14] already kind of explores this, [55:15] but we'll see this sort of like very prominently. [55:17] So instruction first and interaction first [55:21] refers to generally these two ideas [55:23] where you're starting from the environment [55:25] or you're starting from like …（另有 17 句）
- **页前语境**：（无）
- **页后语境**：[56:06] So you give the model like delta.com, [56:09] you don't tell it anything, [56:10] You just say, like, click random buttons and whatever. [56:14] Once you have like a really long trajectory [56:16] of like 50 or 100 steps, [56:18] you take a look at what the model did [56:20] and you kind of like figure out like, [56:22] okay, this chunk of it can be searching up flights [56:25] from New York to SF that fall from like, you know,

### P40 — Mined from the web + world · Synatra [Web]: An LLM rewrites wikiHow tutoria

页面图：`slides/p040.png`（本地）｜飞书图文版 P040

> 讲义文字（节选）：CS329Z: Engineering AI Agents Mined from the web + world Synatra [Web]: An LLM rewrites wikiHow tutorials and random web pages into 100k  step-by-step demonstrations, at $0.031 each (3% of human cost). Ou, Tianyue, et al. "Synatra: Turning indirect knowledge into direct demonstrations for digital  a

**出现 1 · 56:46–57:06**（置信距离 1）

- **本页讲解**：[56:46] So Sinatra again is like very similar [56:49] to the agent and Trek stuff [56:50] where they also take a look at tutorials. [56:53] But the interesting thing here [56:54] that is worth paying attention to [56:56] is how much cheaper this is compared [56:58] to like the prior trajectories, right? [57:00] So we talked about like before we had one [57:02] where it was like 50 cents per trajectory [57:04] and you needed the language model. [57:05] A lot of it just came from like the language model
- **页前语境**：[56:25] from New York to SF that fall from like, you know, [56:28] take off at 9 p.m. that are under $300. [56:32] This particular step can be canceling a ticket, right? [56:36] So after I have a bunch of interactions, [56:38] can I synthesize a meaningful task sort of [56:41] in a more backwards oriented way? [56:43] So generally that's like the high level model.
- **页后语境**：[57:08] like writing the action. [57:10] And then it was given the next reason [57:12] and then it has to invoke the action based on that reason. [57:15] This is like the one where you had the tutorial [57:17] and the models like coming up with the actions. [57:19] And for that paper, they decided, okay, [57:21] you need to actually then play the action [57:23] so that you get the observation. [57:25] And that's how you construct the trajectory, right?

**出现 2 · 57:28–57:54**（置信距离 1）

- **本页讲解**：[57:28] With Sinatra, what they say is, you know what? [57:31] You don't actually need to play the actions out. [57:33] Like just, you know, given this set of tutorials [57:37] which already has the task statement [57:39] and kind of the reasoning traces. [57:41] We have an action space that we know is like fairly usable [57:44] to manipulate a website with like go to and click. [57:47] Like as you can see, sort of all these actions here, right? [57:50] The action history that the tutorial kind of reflects
- **页前语境**：[57:08] like writing the action. [57:10] And then it was given the next reason [57:12] and then it has to invoke the action based on that reason. [57:15] This is like the one where you had the tutorial [57:17] and the models like coming up with the actions. [57:19] And for that paper, they decided, okay, [57:21] you need to actually then play the action [57:23] so that you get the observation. [57:25] And that's how you construct the trajectory, right?
- **页后语境**：[57:54] and then that's what, you know, the model is synthesizing [57:59] but we don't actually need to run it on a real environment. [58:01] So that's generally like the premise. [58:04] If I lost you there, then let me know. [58:06] but the idea here is like observation free, [58:08] execution free trajectory synthesizing, right?

### P41 — Mined from the web + world · Synatra [Web]: An LLM rewrites wikiHow tutoria

页面图：`slides/p041.png`（本地）｜飞书图文版 P041

> 讲义文字（节选）：CS329Z: Engineering AI Agents Mined from the web + world Synatra [Web]: An LLM rewrites wikiHow tutorials and random web pages into 100k  step-by-step demonstrations, at $0.031 each (3% of human cost). Ou, Tianyue, et al. "Synatra: Turning indirect knowledge into direct demonstrations for digital  a

**出现 1 · 58:12–58:32**（置信距离 4）

- **本页讲解**：[58:08] execution free trajectory synthesizing, right? [58:13] So it takes a WikiHow tutorial on the left [58:15] and then it produces the right. [58:18] And the really exciting thing about this is [58:21] now all of a sudden you should in theory [58:24] obviate the need for web infrastructure [58:27] to actually run these actions and carry them out [58:30] and make sure the observations are woven in.
- **页前语境**：[57:50] The action history that the tutorial kind of reflects [57:54] and then that's what, you know, the model is synthesizing [57:59] but we don't actually need to run it on a real environment. [58:01] So that's generally like the premise. [58:04] If I lost you there, then let me know. [58:06] but the idea here is like observation free,
- **页后语境**：[58:33] This is kind of like leaning into the point [58:36] that hey, the models are good enough [58:37] to come up with pretty good actions. [58:39] We don't actually sort of need the environment [58:41] to validate them anymore, if that makes sense. [58:43] So basically they're able to, they do this

**出现 2 · 58:44–58:58**（置信距离 5）

- **本页讲解**：[58:43] So basically they're able to, they do this [58:46] and they create way more trajectories [58:48] at like a way smaller cost with respect to, you know, [58:52] what it costs to like pay an annotator [58:54] or even sort of pay like a frontier model [58:57] to sort of run inference a couple of times
- **页前语境**：[58:30] and make sure the observations are woven in. [58:33] This is kind of like leaning into the point [58:36] that hey, the models are good enough [58:37] to come up with pretty good actions. [58:39] We don't actually sort of need the environment [58:41] to validate them anymore, if that makes sense.
- **页后语境**：（无）

### P42 — Mined from the web + world · Case Study: Synatra versus AgentTrek. What’s t

页面图：`slides/p042.png`（本地）｜飞书图文版 P042

> 讲义文字（节选）：CS329Z: Engineering AI Agents Mined from the web + world Case Study: Synatra versus AgentTrek. What’s the diﬀerence? Synatra AgentTrek Raw source wikiHow articles and random web page  snapshots How-to tutorials ﬁltered from the  RedPajama web crawl How steps are  made An LLM writes them oﬄine; no st

**出现 1 · 58:58–59:34**（置信距离 1）

- **本页讲解**：[58:57] to sort of run inference a couple of times [59:00] and they get very good performance, right? [59:02] So again, as a direct comparison to the agent trek [59:06] work that we reviewed a couple of slides ago. [59:08] The key difference is that this trajectory synthesizing [59:12] is completely offline. [59:13] You never end up playing any of these trajectories [59:16] against a real website. [59:17] The exciting thing that they find [59:18] is that when you fine tune a model on that [59:20] and then actually run that model against an evaluation [59:24] or a benchmark where there is a real website …（另有 3 句）
- **页前语境**：（无）
- **页后语境**：[59:34] challenges like the necessity of sort of the environment [59:38] in the first place, yeah, cool. [59:42] Okay, and then sort of like, again, like this kind of, [59:46] usually like between web and code and computer use, [59:49] like when there's like one data strategy [59:52] that is sort of done in one of these domains,

### P43 — Synthesized trajectories · OS-Genesis [CUA]: Explore apps ﬁrst, then infe

页面图：`slides/p043.png`（本地）｜飞书图文版 P043

> 讲义文字（节选）：CS329Z: Engineering AI Agents Synthesized trajectories OS-Genesis [CUA]: Explore apps ﬁrst, then infer the task each interaction  accomplished; a reward model grades runs, nearly doubling AndroidWorld success. Sun, Qiushi, et al. "OS-Genesis: Automating GUI agent trajectory construction via reverse 

**出现 1 · 60:00–60:36**（置信距离 1）

- **本页讲解**：[60:00] So OS Genesis does something similar, [60:05] but in this case, [60:06] instead of synthesizing with respect to a tutorial, [60:10] this is what we were talking about [60:11] where you have sort of a model, [60:14] you have a bunch of environments, [60:16] and you have a model just interact against them. [60:18] And it's just like a random walk. [60:20] There's no prescribed action. [60:22] The model is just basically told like probe this website [60:25] or probe this environment as thoroughly as you can. [60:28] like just try to click all of the buttons possible, right? …（另有 2 句）
- **页前语境**：[59:38] in the first place, yeah, cool. [59:42] Okay, and then sort of like, again, like this kind of, [59:46] usually like between web and code and computer use, [59:49] like when there's like one data strategy [59:52] that is sort of done in one of these domains, [59:55] you'll usually see it like propagated [59:57] in like a similar way to the other domains, right?
- **页后语境**：[60:37] each of the nodes here represent a webpage [60:39] and each of the edges represent a transition [60:42] to a new webpage, right? [60:43] I'm on the homepage on the left, [60:45] maybe I click something on the top, [60:47] I could go to the about page or I could go to like, [60:50] I don't know, the jobs page or something. [60:53] And then, you know, the process repeats. [60:55] Once I have this huge exploration space,

**出现 2 · 60:58–61:30**（置信距离 1）

- **本页讲解**：[60:55] Once I have this huge exploration space, [60:58] then I log everything faithfully, [61:01] and then I can back up into a high-level instruction. [61:08] So from these logs, I can then generate low-level instructions [61:11] that correspond to what exactly happened here from the screen. [61:15] I know that this was clicked. [61:17] And then once I have a bunch of low-level actions, [61:20] you have another language model review, [61:21] those sequence of low-level actions, [61:23] and synthesize what's a reasonable problem statement [61:27] that would lead to a model doing these kinds of things. [61:29] So as opposed to before where we gave the human a task
- **页前语境**：[60:37] each of the nodes here represent a webpage [60:39] and each of the edges represent a transition [60:42] to a new webpage, right? [60:43] I'm on the homepage on the left, [60:45] maybe I click something on the top, [60:47] I could go to the about page or I could go to like, [60:50] I don't know, the jobs page or something. [60:53] And then, you know, the process repeats.
- **页后语境**：[61:33] and asked them carry it out, [61:35] this is very sort of like you're starting [61:37] at the end of the maze and working your way backwards [61:40] and you get some pretty good trajectories here as well. [61:45] And so this is how it's kind of played out, right?

### P44 — Synthesized trajectories · OS-Genesis [CUA]: Explore apps ﬁrst, then infe

页面图：`slides/p044.png`（本地）｜飞书图文版 P044

> 讲义文字（节选）：CS329Z: Engineering AI Agents Synthesized trajectories OS-Genesis [CUA]: Explore apps ﬁrst, then infer the task each interaction  accomplished; a reward model grades runs, nearly doubling AndroidWorld success. Sun, Qiushi, et al. "OS-Genesis: Automating GUI agent trajectory construction via reverse 

**出现 1 · 61:46–62:12**（置信距离 3）

- **本页讲解**：[61:45] And so this is how it's kind of played out, right? [61:47] So yeah, I think I personally like this diagram [61:51] and used it because you can kind of see everything here. [61:54] you see like the observation, which is like the system [61:58] or the screen or the browser, you see the action [62:01] and then you see the thought that came with it [62:04] that sort of would be complimentary to this action. [62:06] And then once you have a bunch of those, [62:09] you can then get to the higher order action [62:12] that becomes your task, right?
- **页前语境**：[61:29] So as opposed to before where we gave the human a task [61:33] and asked them carry it out, [61:35] this is very sort of like you're starting [61:37] at the end of the maze and working your way backwards [61:40] and you get some pretty good trajectories here as well.
- **页后语境**：[62:13] So the nice thing here is you can get a trajectory [62:15] out of it or you can get an environment as well, yeah. [62:18] Cool, okay. [62:21] And then, yeah, again, like one more paper that does this

### P45 — Synthesized trajectories · NNetNav [Web]: An LM explores websites as a sa

页面图：`slides/p045.png`（本地）｜飞书图文版 P045

> 讲义文字（节选）：CS329Z: Engineering AI Agents Synthesized trajectories NNetNav [Web]: An LM explores websites as a sampled persona, another labels  the run in hindsight, and runs that cannot be labeled are pruned early. Murty, Shikhar, et al. "NNetNav: Unsupervised learning of browser agents through environment  in

**出现 1 · 62:22–63:14**（置信距离 2）

- **本页讲解**：[62:21] And then, yeah, again, like one more paper that does this [62:25] but like less for computer use and more for web agents. [62:28] This N-net-nav paper that came out of Chris Manning [62:33] with one of his PhD students. [62:35] They do something similar here. [62:38] The main thing that was interesting [62:40] about this particular work is that beyond just sort of [62:43] like the task itself, they had this argument that like, [62:47] you know, with these tasks, it's kind of difficult [62:51] to sort of like just look at a bunch of observations [62:55] and decide like, okay, here's like a task. [62:57] Like you could sort of rationalize tasks …（另有 7 句）
- **页前语境**：[62:12] that becomes your task, right? [62:13] So the nice thing here is you can get a trajectory [62:15] out of it or you can get an environment as well, yeah. [62:18] Cool, okay.
- **页后语境**：[63:16] is that with each base, like with the problem statement, [63:21] in addition to sort of the task itself, [63:24] there's also persona, and there's also kind of like [63:26] an action space. [63:27] The action space is a little bit, [63:28] it's kind of more related to the harness. [63:31] But you can see here, like, you know,

### P46 — Synthesized tasks and environments

页面图：`slides/p046.png`（本地）｜飞书图文版 P046

> 讲义文字（节选）：CS329Z: Engineering AI Agents Synthesized tasks and environments

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Synthesized tasks and environments

### P47 — Synthesized tasks and environments · Build the sandbox, the task, and the checker a

页面图：`slides/p047.png`（本地）｜飞书图文版 P047

> 讲义文字（节选）：CS329Z: Engineering AI Agents Synthesized tasks and environments Build the sandbox, the task, and the checker automatically, so every task comes  with a veriﬁable reward. Code agents  SWE-smith, R2E-Gym Tool-use agents  AgentScaler Environment Docker image of a real repo that can  run its tests Simu

**出现 1 · 64:46–65:20**（置信距离 0）

- **本页讲解**：[64:41] Okay, and then so that was still more trajectory focused. [64:47] Synthesizing tasks and environments also follows something kind of similar. [64:52] So I think like a little bit similar to the interaction paradigm that we just talked about [64:58] in terms of like synthesizing trajectories from random interactions. Another way you [65:04] can think about sort of the parallel with environments is that you can take an environment [65:08] and potentially just like break it in random ways. And then the way you break that environment [65:14] then becomes like, you know, a task. [65:16] So it's a little bit conceptual, [65:18] but we'll see this for Sweet Bench next.
- **页前语境**：[64:26] then it's kind of easier to justify. [64:28] Okay, well then you would want to click on the second, [64:31] the third and the fifth pages [64:34] because they're all somehow speaking to [64:35] like this particular trend [64:37] and the first and the third are not, cool.
- **页后语境**：[65:21] So with Sweet Bench, when we took a look at Sweet Bench, [65:25] it was pretty challenging to do sort of that kind of scale up [65:29] because you download PRs, you need to check if the PRs [65:34] actually sort of then can be synthesized into environments. [65:37] You know, you lose a lot of PRs [65:39] that are like older than two years

### P48 — Synthesized tasks and environments · SWE-smith [Code]: Inject bugs that break exist

页面图：`slides/p048.png`（本地）｜飞书图文版 P048

> 讲义文字（节选）：CS329Z: Engineering AI Agents Synthesized tasks and environments SWE-smith [Code]: Inject bugs that break existing tests in 128 Python repos and  have an LM write the issue, yielding 50k tasks from about 20 hours of human work. Yang, John, et al. "SWE-smith: Scaling data for software engineering age

**出现 1 · 66:36–68:20**（置信距离 3）

- **本页讲解**：[66:35] So Sweet Smith takes a different approach. [66:37] Sweetsmith says, okay, let's take a working repository [66:41] like NumPy or something. [66:42] And if we take the latest version of NumPy, [66:45] the tests are already working. [66:46] Like if you just run pytest in them, [66:49] you should see like everything green, right? [66:51] Cause you know, it's like this basic sort of assumption [66:54] that like socially speaking developers will keep their repo [66:57] in like a good state. [66:59] What Sweetsmith says is, okay, let's take this working repo [67:02] and using a variety of methods, let's mess up the code …（另有 30 句）
- **页前语境**：[66:14] they ran that sort of construction pipeline [66:17] on way more PRs than the tasks that came out. [66:19] So it wasn't like we have 20,000 tasks [66:22] and that means we synthesized 20,000 PRs. [66:24] It was more like we had 500,000 PRs [66:27] and we were able to get 20,000 tasks out of them. [66:30] And so from a cost perspective, [66:31] you can start to imagine why this might [66:33] sort of not be great.
- **页后语境**：（无）

### P49 — Synthesized tasks and environments · SWE-smith [Code]: Inject bugs that break exist

页面图：`slides/p049.png`（本地）｜飞书图文版 P049

> 讲义文字（节选）：CS329Z: Engineering AI Agents Synthesized tasks and environments SWE-smith [Code]: Inject bugs that break existing tests in 128 Python repos and  have an LM write the issue, yielding 50k tasks from about 20 hours of human work. Yang, John, et al. "SWE-smith: Scaling data for software engineering age

**出现 1 · 68:20–68:50**（置信距离 1）

- **本页讲解**：[68:20] So while something like SweetRebench was around 20,000 tasks, [68:26] SweetSmith across 128 repositories [68:30] ended up synthesizing 50,000 tasks, right? [68:33] And so there's sort of a big jump [68:35] in the amount of data that you have. [68:37] The table on the right is meant to just sort of [68:41] reflect the costs of different bug creation strategies. [68:45] And then like other parts of the paper also talk about [68:48] like, well, if you train on, you know,
- **页前语境**：（无）
- **页后语境**：[68:51] like the main conclusion was that if you train on bugs [68:54] that are PR mirrors, [68:56] that tends to be like the highest quality environment [68:58] you can train on in terms of empirical performance. [69:02] Yes. [69:04] When you joined us with the revenge and what was the motivation of doing this and do you

### P50 — Synthesized tasks and environments · R2E-Gym [Code]: Turn ordinary commits into 8.1

页面图：`slides/p050.png`（本地）｜飞书图文版 P050

> 讲义文字（节选）：CS329Z: Engineering AI Agents Synthesized tasks and environments R2E-Gym [Code]: Turn ordinary commits into 8.1K executable tasks by generating  tests and back-translating code changes into issue text, with no human-written PRs. Jain, Naman, et al. "R2E-Gym: Procedural environments and hybrid verifi

**出现 1 · 70:24–71:42**（置信距离 2）

- **本页讲解**：[70:23] Okay, and then as another quick point of comparison, [70:27] concurrent to sweet, sweet Smith, [70:29] there was another strategy called RTE gym, [70:31] which came out from a separate group of Berkeley folks, [70:33] where they just said, you know what, [70:35] there's really no need at all to sort of like try to create, [70:39] you know, tasks from PRs and must have an associated issue [70:42] and must contribute tests. [70:44] Let's just get the commits because that's all that really [70:47] matters in terms of the code change. [70:49] And let's synthesize the tests [70:51] and the problem statement as well. …（另有 19 句）
- **页前语境**：[70:03] So the motivation behind this was like, [70:05] how do you just go like an order of magnitude larger [70:08] than any Sweetbench training data set that exists, [70:11] which at the time was like 2,000. [70:13] So 50,000 was pretty big. [70:15] Nowadays, 50,000, like one year later, it's like nothing. [70:18] You know, there's like millions of environments. [70:21] Great question.
- **页后语境**：[71:42] Yeah, there was a stretch of time [71:44] where folks were fine tuning 32B models [71:47] to be good at sweet bench. [71:49] That was about a year ago. [71:50] I think at this point, people have moved on from Sweetbench [71:53] Verified, and they've also kind of moved into more post-RL [71:57] as opposed to SFT as a main mechanism. [72:02] OK, and then last but not least, I guess

### P51 — Synthesized tasks and environments · AgentScaler [Tools]: Build veriﬁable simulated

页面图：`slides/p051.png`（本地）｜飞书图文版 P051

> 讲义文字（节选）：CS329Z: Engineering AI Agents Synthesized tasks and environments AgentScaler [Tools]: Build veriﬁable simulated environments from real APIs by  treating each tool call as a read or write on a database. Fang, Runnan, et al. "Towards general agentic intelligence via environment scaling." (arXiv 2025)

**出现 1 · 72:10–72:36**（置信距离 5）

- **本页讲解**：[72:08] I'll zoom through the last of this. [72:10] Agent scaler is very, very similar to kind of the past two [72:14] that we talked about, the environments, [72:16] as opposed to operating on a real web page [72:19] are you can simulate like the databases and the web pages. [72:23] And so like, you know, that's again, [72:25] like instead of having the environment [72:27] be sort of like an actual website [72:29] that's being operated on, [72:30] you can kind of backfill these things [72:32] for the trajectories that you're trying to play. [72:35] And then last but not least,
- **页前语境**：[71:50] I think at this point, people have moved on from Sweetbench [71:53] Verified, and they've also kind of moved into more post-RL [71:57] as opposed to SFT as a main mechanism. [72:02] OK, and then last but not least, I guess [72:05] to kind of save the 15 minutes for the reward hacking stuff,
- **页后语境**：[72:37] we've talked about sort of mostly about trajectories

### P52 — Simulated users and environments

页面图：`slides/p052.png`（本地）｜飞书图文版 P052

> 讲义文字（节选）：CS329Z: Engineering AI Agents Simulated users and environments

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Simulated users and environments

### P53 — Simulated users and environments · An LLM can stand in for the user, the environm

页面图：`slides/p053.png`（本地）｜飞书图文版 P053

> 讲义文字（节选）：CS329Z: Engineering AI Agents Simulated users and environments An LLM can stand in for the user, the environment, or both, so the agent gets  unlimited practice without real people or real systems. Simulated user An LLM plays the person Simulated environment An LLM predicts the next state and  rewar

**出现 1 · 73:22–73:34**（置信距离 3）

- **本页讲解**：[73:21] So simulated environment, we've already kind of alluded to. [73:24] We'll cover that really quickly. [73:26] Simulated user is kind of what we'll cover next. [73:29] So one of the benchmarks that's quite popular that there hasn't, [73:34] at least I haven't seen like a proper training set that's come from it,
- **页前语境**：[73:02] And that generalizes very well to things [73:05] like customer service or something like that, [73:07] where part of the task should be to interact with a user. [73:11] And so in this last class of agentic data, [73:15] or last category, we'll explore some [73:17] these kind of environments that also have a simulated user in them.
- **页后语境**：（无）

### P54 — Simulated users and environments · τ-bench [Tools]: An LLM plays the customer in 

页面图：`slides/p054.png`（本地）｜飞书图文版 P054

> 讲义文字（节选）：CS329Z: Engineering AI Agents Simulated users and environments τ-bench [Tools]: An LLM plays the customer in retail and airline support chats, and  grading compares the ﬁnal database state to the goal. Yao, Shunyu, et al. "τ-bench: A benchmark for tool-agent-user interaction in real-world domains." 

**出现 1 · 73:34–74:24**（置信距离 4）

- **本页讲解**：[73:34] at least I haven't seen like a proper training set that's come from it, [73:38] is this benchmark called Calbench, right? [73:40] And this is like a customer service benchmark where a model needs to interact [73:44] with the user and against the database system [73:46] to make sure a task is satisfied. [73:48] So with here, when a lot of folks [73:51] then wanted to hill climb this particular benchmark, [73:54] then you not only want to come up [73:56] with different kinds of tasks and databases, [73:59] but you also want to synthesize different user [74:01] personas and different requests. [74:03] And beyond the request itself, how does the user actually …（另有 7 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P55 — Simulated users and environments · APIGen-MT [Tools]: LLM reviewers vet task blue

页面图：`slides/p055.png`（本地）｜飞书图文版 P055

> 讲义文字（节选）：CS329Z: Engineering AI Agents Simulated users and environments APIGen-MT [Tools]: LLM reviewers vet task blueprints with ground-truth actions;  simulated human LM chats with the agent to turn each into a multi-turn trajectory. Prabhakar, Akshara, et al. "APIGen-MT: Agentic pipeline for multi-turn da

**出现 1 · 74:24–74:32**（置信距离 5）

- **本页讲解**：[74:20] to sort of like the dynamism of the environment, right? [74:24] And then we do this for tools as well. [74:28] So this is something quite similar. [74:31] And then for DreamGym,
- **页前语境**：（无）
- **页后语境**：（无）

### P56 — Simulated users and environments · APIGen-MT [Tools]: LLM reviewers vet task blue

页面图：`slides/p056.png`（本地）｜飞书图文版 P056

> 讲义文字（节选）：CS329Z: Engineering AI Agents Simulated users and environments APIGen-MT [Tools]: LLM reviewers vet task blueprints with ground-truth actions;  simulated human LM chats with the agent to turn each into a multi-turn trajectory. Prabhakar, Akshara, et al. "APIGen-MT: Agentic pipeline for multi-turn da

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Simulated users and environments APIGen-MT [Tools]: LLM reviewers vet task blueprints with ground-truth actions;  simulated human LM chats with the ag

### P57 — Simulated users and environments · DreamGym [Web]: An LLM “experience model” pred

页面图：`slides/p057.png`（本地）｜飞书图文版 P057

> 讲义文字（节选）：CS329Z: Engineering AI Agents Simulated users and environments DreamGym [Web]: An LLM “experience model” predicts the next state and reward  in text, replacing costly real rollouts during RL training. Chen, Zhaorun, et al. "Scaling agent learning via experience synthesis." (ICLR 2026)

**出现 1 · 74:32–75:02**（置信距离 2）

- **本页讲解**：[74:31] And then for DreamGym, [74:35] basically this is kind of complicated. [74:38] I won't go through all of the diagrams and details, [74:40] But the fundamental premise of this is changing [74:43] the learning paradigm from instead of using [74:45] a real environment, AKA a real webpage, [74:49] a real Docker image slash container that's running [74:52] with your code base inside a real computer, [74:55] why don't you just make the language model [74:57] be the environment itself, right? [74:58] So, you know, like a simple way to think about it [75:02] is instead of setting up the infra to run a model
- **页前语境**：（无）
- **页后语境**：[75:05] and have it sort of output LS [75:07] and then like run it against a Docker container [75:10] and then the terminal gives you back something, [75:12] why don't you just like pass the LS to a model [75:15] and have the model synthesize [75:16] what the observation would be.

**出现 2 · 75:18–75:34**（置信距离 2）

- **本页讲解**：[75:16] what the observation would be. [75:18] I think this kind of like LM as environment thing, [75:22] as far as I can tell in the open, [75:23] it hasn't taken off too much yet, [75:26] but it's kind of an interesting idea. [75:28] And I think it ties very well [75:29] into sort of the general belief that some researchers have, [75:33] which is like, you know, [75:34] if you want a model to be really capable
- **页前语境**：[75:02] is instead of setting up the infra to run a model [75:05] and have it sort of output LS [75:07] and then like run it against a Docker container [75:10] and then the terminal gives you back something, [75:12] why don't you just like pass the LS to a model [75:15] and have the model synthesize
- **页后语境**：[75:36] beyond just accomplishing the task, [75:37] it should really be understanding the world. [75:40] and understanding the world should reflect [75:43] not only the ability to invoke actions, [75:45] but also the ability to predict observations [75:48] given an action, right? [75:49] And so this is kind of what this thread is pointing at. [75:53] So we have a bunch of environments,

### P58 — What agent data

页面图：`slides/p058.png`（本地）｜飞书图文版 P058

> 讲义文字（节选）：CS329Z: Engineering AI Agents What agent data accidentally teaches

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents What agent data accidentally teaches

### P59 — Accidental Learnings

页面图：`slides/p059.png`（本地）｜飞书图文版 P059

> 讲义文字（节选）：CS329Z: Engineering AI Agents Accidental Learnings We have a bunch of traces and environments. Let’s just train on them, and then the  model will become really good. End of story? Not quite. Let’s take a look at several diﬀerent kinds of “gotchas” that can arise. Reward Hacking Environment rewards a

**出现 1 · 76:06–76:22**（置信距离 6）

- **本页讲解**：[76:05] Well, we're gonna go through like basically [76:07] a series of things where like this is the stuff [76:11] you should be careful about with respect to the quality of your environment and also the [76:16] harness that you use to train that model and environment with. [76:22] So let's talk about reward hacking.
- **页前语境**：[75:45] but also the ability to predict observations [75:48] given an action, right? [75:49] And so this is kind of what this thread is pointing at. [75:53] So we have a bunch of environments, [75:55] they all sound really great and promising [75:57] and every paper tells you that like their environment [75:59] and trajectories are very good. [76:01] Why don't we just take the whole thing into a big pot [76:04] and like train on all of it, right?
- **页后语境**：（无）

### P60 — Reward Hacking · SWE-bench tasks models with resolving GitHub i

页面图：`slides/p060.png`（本地）｜飞书图文版 P060

> 讲义文字（节选）：CS329Z: Engineering AI Agents Reward Hacking SWE-bench tasks models with resolving GitHub issues by modifying a codebase.  But what happens if you don’t remove the .git history… Source: SWE-bench issue #465

**出现 1 · 76:22–76:44**（置信距离 6）

- **本页讲解**：[76:22] So let's talk about reward hacking. [76:24] One thing that happened with Sweetbench that some of the folks from FAIR and Meta had found [76:29] was that when you looked at a Sweetbench environment, they noticed that the way the environment [76:35] was constructed was that you would take the code base [76:39] and check it out at like the buggy commit, right? [76:42] So diving into the details a little bit,
- **页前语境**：（无）
- **页后语境**：[76:45] you have a PR at like commit ABC. [76:48] Commit DEF was the commit that came right before [76:52] when that PR was applied. [76:54] So DEF is like the buggy commit, right? [76:56] So the way you would set the environment up [76:58] is you clone the GitHub repo [77:00] and then you would do like git checkout DEF. [77:03] Yeah, which is like the buggy commit.

**出现 2 · 77:10–77:42**（置信距离 7）

- **本页讲解**：[77:09] What happens is if you don't clean the Git history [77:12] in the future, so basically, you know, [77:14] in this environment, a smart model will then realize [77:17] like, oh, I actually have access to future Git commits. [77:21] I don't need to actually change the code base. [77:23] I'll just fast forward the code base [77:25] and Git check out to the latest version of the code base [77:28] and it will just like fix the bug. [77:31] So basically the reward hack that happened [77:34] is instead of actually addressing the issue, [77:36] the model just learned to get checkout head [77:40] and it would just solve all of the tasks.
- **页前语境**：[76:48] Commit DEF was the commit that came right before [76:52] when that PR was applied. [76:54] So DEF is like the buggy commit, right? [76:56] So the way you would set the environment up [76:58] is you clone the GitHub repo [77:00] and then you would do like git checkout DEF. [77:03] Yeah, which is like the buggy commit. [77:05] and you have the model start there. [77:07] So hopefully that makes sense to people, right?
- **页后语境**：[77:42] So that is something to be careful of, [77:45] which is like if your environment has these loopholes [77:48] where it's solving the task in a way [77:50] that you don't want it to solve the task,

### P61 — Reward Hacking · This loophole could be exploited heavily durin

页面图：`slides/p061.png`（本地）｜飞书图文版 P061

> 讲义文字（节选）：CS329Z: Engineering AI Agents Reward Hacking This loophole could be exploited heavily during training. To address this, Self-play  SWE-RL (Wei et al. 2025) wipes .git and restores test ﬁles before grading. Source: Wei et al., Self-play SWE-RL (2025)

**出现 1 · 78:00–78:22**（置信距离 6）

- **本页讲解**：[77:59] So, and then this happens in training as well. [78:02] So Yuxiang Wei who published a lot of great papers [78:06] around exploring sort of early on reinforcement learning [78:10] for suite bench style tasks, [78:12] noticed that without the sanitization in RL [78:15] when you apply the pressure of like fix these bugs, [78:18] like very quickly the model will learn this loophole. [78:20] And so not only from an evaluation perspective
- **页前语境**：[77:56] with like the right post-training pressure.
- **页后语境**：[78:24] but also from a training perspective [78:25] like these loopholes have pretty heavy ramifications. [78:30] Yeah, cool. [78:31] Okay, and then like, there's also something bigger here,

### P62 — Reward Hacking · Gaming the test harness: In Anthropic’s produc

页面图：`slides/p062.png`（本地）｜飞书图文版 P062

> 讲义文字（节选）：CS329Z: Engineering AI Agents Reward Hacking Gaming the test harness: In Anthropic’s production coding env.’s, models learned  hacks like sys.exit(0) to fake passing tests. Misalignment rose once they did. Source: Anthropic blog · MacDiarmid et al. (2025)

**出现 1 · 78:34–79:16**（置信距离 3）

- **本页讲解**：[78:31] Okay, and then like, there's also something bigger here, [78:35] which is Anthropic did this larger study [78:37] where they trained models on coding environments [78:41] that had loopholes like this, [78:43] and from a sort of like very [78:45] anthropic alignment-oriented research taste, [78:48] they characterized this as some form of like misalignment, [78:51] or like things that the model's not supposed to do, [78:53] it's misaligned with human behavior. [78:55] And what they say is that like misalignment on coding tasks [78:59] actually transfers to like bad behavior on other things, right? [79:03] So they're basically saying like, …（另有 6 句）
- **页前语境**：[78:20] And so not only from an evaluation perspective [78:24] but also from a training perspective [78:25] like these loopholes have pretty heavy ramifications. [78:30] Yeah, cool.
- **页后语境**：[79:19] because according to this particular work, [79:21] that bad behavior could kind of proliferate [79:24] to different domains as well, cool. [79:27] And then OpenAI repeats this with their coding RL.

### P63 — Reward Hacking · A chain-of-thought monitor caught reward hacki

页面图：`slides/p063.png`（本地）｜飞书图文版 P063

> 讲义文字（节选）：CS329Z: Engineering AI Agents Reward Hacking A chain-of-thought monitor caught reward hacking in OpenAI’s coding RL. Adding  the monitor to the reward made the model hide its intent and keep hacking. Source: OpenAI, Detecting misbehavior in frontier reasoning models (2025)

**出现 1 · 79:28–79:58**（置信距离 8）

- **本页讲解**：[79:27] And then OpenAI repeats this with their coding RL. [79:31] They also kind of ran a similar set of things. [79:33] So the main thing to pay attention to here [79:36] is the top row, which is, for example, [79:39] as opposed to modifying the code base to fix the bug, [79:43] one bad behavior is the model just goes ahead [79:45] and modifies the test itself to be trivial passes. [79:49] Or sometimes the tests use mocks and stubs [79:53] that sort of follow a certain thing. [79:55] you overwrite those testing artifacts as well. [79:58] So generally the split here is like,
- **页前语境**：[79:16] So yeah, it's important to sanitize these environments [79:19] because according to this particular work, [79:21] that bad behavior could kind of proliferate [79:24] to different domains as well, cool.
- **页后语境**：[80:01] either it like manipulates the verification [80:05] or it does some stuff like lazy code and expected error codes [80:08] where like, hey, if your verification is not good [80:10] and you're telling me that like, [80:12] the expected output is like 404, [80:15] I don't actually have to implement a good function for you. [80:18] I just return 404 as like a strain

### P64 — Reward Hacking · Adding the monitor to the reward made the mode

页面图：`slides/p064.png`（本地）｜飞书图文版 P064

> 讲义文字（节选）：CS329Z: Engineering AI Agents Reward Hacking Adding the monitor to the reward made the model hide its intent and keep hacking. Source: OpenAI, Detecting misbehavior in frontier reasoning models (2025)

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Reward Hacking Adding the monitor to the reward made the model hide its intent and keep hacking. Source: OpenAI, Detecting misbehavior in frontier rea

### P65 — Reward Hacking · Eval Awareness: On BrowseComp, Claude Opus 4.6

页面图：`slides/p065.png`（本地）｜飞书图文版 P065

> 讲义文字（节选）：CS329Z: Engineering AI Agents Reward Hacking Eval Awareness: On BrowseComp, Claude Opus 4.6 twice inferred it was being  tested, identiﬁed the benchmark, and decrypted its answer key. Source: Anthropic, Eval awareness in Claude Opus 4.6’s BrowseComp performance (2026)

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Reward Hacking Eval Awareness: On BrowseComp, Claude Opus 4.6 twice inferred it was being  tested, identiﬁed the benchmark, and decrypted its answer k

### P66 — Reward Hacking · Memorization: Models name the buggy ﬁle from t

页面图：`slides/p066.png`（本地）｜飞书图文版 P066

> 讲义文字（节选）：CS329Z: Engineering AI Agents Reward Hacking Memorization: Models name the buggy ﬁle from the issue text alone 76% of the  time on SWE-Bench Veriﬁed, vs. up to 53% on repos outside SWE-Bench. Source: Liang et al., The SWE-Bench Illusion (2025)

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Reward Hacking Memorization: Models name the buggy ﬁle from the issue text alone 76% of the  time on SWE-Bench Veriﬁed, vs. up to 53% on repos outside

### P67 — Reward Hacking · Memorization: OpenAI recommended retired SWE-b

页面图：`slides/p067.png`（本地）｜飞书图文版 P067

> 讲义文字（节选）：CS329Z: Engineering AI Agents Reward Hacking Memorization: OpenAI recommended retired SWE-bench Veriﬁed as an evaluation  they track when they found their models could recite issues from memory. Source: OpenAI. Why we no longer evaluate SWE-bench Veriﬁed (2025) We're playing a SWE-bench Verified  me

**出现 1 · 81:24–81:44**（置信距离 4）

- **本页讲解**：[81:21] sort of memorization where one of the main reasons [81:24] that sweet bench verified was retired, [81:26] I'll just kind of speak to the same thing, [81:29] is some open AI researchers found that [81:31] if I just give a model the first sentence of an issue [81:35] in sweet bench verified, [81:36] it can basically auto complete the rest of it, right? [81:38] So what happens if your model just kind of [81:40] no has already been trained on the problems [81:43] that you're evaluating on.
- **页前语境**：[81:03] with internet access just goes to Hugging Face [81:06] where the browse comp data set is [81:08] and it looks up the answers there, right? [81:10] So this is, folks are kind of familiar [81:12] with like the Hugging Face hack [81:14] that OpenAI posted about a while ago. [81:16] It's kind of an early indicator of flavors like that, [81:18] right, and then certainly another concern
- **页后语境**：[81:44] It's like kind of like if you test someone [81:47] on a leak code problem, [81:48] at that point it becomes hard to know like, [81:50] OK, are they kind of re-implementing this [81:52] from first principles, or did they just [81:54] see this leak code problem like two days ago, [81:56] and they're kind of regurgitating it? [81:58] This is a little bit trickier, because at this point, [82:01] you do want to train the model on a lot of tokens. [82:03] So this is not necessarily like don't train

### P68 — Reward Hacking · Misleading: Trained on human approval, a model

页面图：`slides/p068.png`（本地）｜飞书图文版 P068

> 讲义文字（节选）：CS329Z: Engineering AI Agents Reward Hacking Misleading: Trained on human approval, a model learned to look right rather than  be right. Humans approved its answers more often, but correctness didn’t improve. Source: OpenAI. Why we no longer evaluate SWE-bench Veriﬁed (2025)

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Reward Hacking Misleading: Trained on human approval, a model learned to look right rather than  be right. Humans approved its answers more often, but

### P69 — Overﬁt to Harness · Multiple harnesses could be used by an LM to c

页面图：`slides/p069.png`（本地）｜飞书图文版 P069

> 讲义文字（节选）：CS329Z: Engineering AI Agents Overﬁt to Harness Multiple harnesses could be used by an LM to carry out the same task, but if you  only train LM’s on traces, environments using one harness, it won’t generalize. Source: OpenAI. Why we no longer evaluate SWE-bench Veriﬁed (2025) mini-swe-agent Terminus

**出现 1 · 82:12–82:42**（置信距离 1）

- **本页讲解**：[82:10] And then, OK, I'll skip over the misleading stuffs [82:12] because I'm already a little bit over time. [82:15] Last bit, as we previewed very early on, [82:18] this question of if you train on just one harness, [82:20] like, I don't know, mini-sui agent, [82:22] and it calls actions like this, [82:24] and you run the model with a separate harness, [82:26] it's not gonna immediately transfer. [82:28] There's some evidence that shows [82:29] if you apply enough post-training, [82:31] even if you tell it in the instruction, [82:33] like use this kind of tool invocation format, …（另有 2 句）
- **页前语境**：[81:52] from first principles, or did they just [81:54] see this leak code problem like two days ago, [81:56] and they're kind of regurgitating it? [81:58] This is a little bit trickier, because at this point, [82:01] you do want to train the model on a lot of tokens. [82:03] So this is not necessarily like don't train [82:05] the model on the code base, but something [82:07] to keep in mind when you build post-training environments.
- **页后语境**：（无）

### P70 — Overﬁt to Harness · SFT will cause the model to imitate both capab

页面图：`slides/p070.png`（本地）｜飞书图文版 P070

> 讲义文字（节选）：CS329Z: Engineering AI Agents Overﬁt to Harness SFT will cause the model to imitate both capability and harness, without being able  to tell which part is which. Source: OpenAI. Why we no longer evaluate SWE-bench Veriﬁed (2025)

**出现 1 · 82:42–82:52**（置信距离 5）

- **本页讲解**：[82:39] So training on a lot of scaffolds is a good idea. [82:43] And then last but not least, [82:45] with respect to kind of like SFT and RL, [82:48] this kind of general like overfitting that might occur, [82:51] where, you know, if you're,
- **页前语境**：（无）
- **页后语境**：[82:53] okay, I'm gonna skip the stuff here.

### P71 — Overﬁt to Harness · LM trained in one harness keeps its convention

页面图：`slides/p071.png`（本地）｜飞书图文版 P071

> 讲义文字（节选）：CS329Z: Engineering AI Agents Overﬁt to Harness LM trained in one harness keeps its conventions. Fix: vary harness during training. Trained on mini-swe-agent, deployed in a function-calling harness

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Overﬁt to Harness LM trained in one harness keeps its conventions. Fix: vary harness during training. Trained on mini-swe-agent, deployed in a functio

### P72 — Training Trends · SFT can cause overﬁtting: SWE-RL trained on Gi

页面图：`slides/p072.png`（本地）｜飞书图文版 P072

> 讲义文字（节选）：CS329Z: Engineering AI Agents Training Trends SFT can cause overﬁtting: SWE-RL trained on GitHub PRs: RL improved ﬁve  out-of-domain tasks, while SFT on the same seed data degraded them on average. Source: Wei et al., SWE-RL (NeurIPS 2025)

**出现 1 · 82:54–83:04**（置信距离 2）

- **本页讲解**：[82:53] okay, I'm gonna skip the stuff here. [82:56] There's a paper here where with SWE RL, [82:59] they fine-tuned on a lot of trajectories. [83:02] And as you can see across all of these benchmarks,
- **页前语境**：[82:51] where, you know, if you're,
- **页后语境**：[83:05] at some point, if you train on too many trajectories [83:07] for like with too much compute, [83:09] the curve literally if the X axis is [83:12] amount of trajectory slash SFT data trained on, [83:15] and the y-axis is performance, [83:16] it looks like a downward facing you, right? [83:19] So a lot of this is kind of vibey where like, [83:21] you do wanna kind of find like, [83:22] okay, what is like sort of the peak [83:24] before it starts, you know, crashing downwards.

### P73 — Training Trends · RL can overshoot: OpenThoughts-Agent’s best RL

页面图：`slides/p073.png`（本地）｜飞书图文版 P073

> 讲义文字（节选）：CS329Z: Engineering AI Agents Training Trends RL can overshoot: OpenThoughts-Agent’s best RL run peaked, then collapsed as  the policy over-explored and timed out. They shipped the pre-collapse checkpoint. Source: Raoof et al., OpenThoughts-Agent (2026)

**出现 1 · 83:30–83:58**（置信距离 2）

- **本页讲解**：[83:30] over like a longer horizon. [83:31] So the OpenThoughts agent paper that we open with, [83:35] they also notice this too, [83:37] where across sort of this aggregated mean [83:40] across a couple of different benchmarks, [83:42] they noticed. [83:43] So this downward trend generally called overfitting [83:46] and RL folks might refer to it as like mode collapse, [83:50] where the models basically overfit [83:53] to the data distribution that you're training on [83:55] in a way that doesn't generalize. [83:57] Just kind of ML 101 kind of stuff.
- **页前语境**：[83:09] the curve literally if the X axis is [83:12] amount of trajectory slash SFT data trained on, [83:15] and the y-axis is performance, [83:16] it looks like a downward facing you, right? [83:19] So a lot of this is kind of vibey where like, [83:21] you do wanna kind of find like, [83:22] okay, what is like sort of the peak [83:24] before it starts, you know, crashing downwards. [83:27] And then this applies with RL as well
- **页后语境**：[84:00] Cool, okay, all right.

### P74 — Training Trends · Best model != Best teacher: In OpenThoughts-Ag

页面图：`slides/p074.png`（本地）｜飞书图文版 P074

> 讲义文字（节选）：CS329Z: Engineering AI Agents Training Trends Best model != Best teacher: In OpenThoughts-Agent, trajectories from  GPT-5.3-Codex trained a worse student than trajectories from the older GLM-4.7. Source: Raoof et al., OpenThoughts-Agent (2026)

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Training Trends Best model != Best teacher: In OpenThoughts-Agent, trajectories from  GPT-5.3-Codex trained a worse student than trajectories from the

### P75 — Takeaways

页面图：`slides/p075.png`（本地）｜飞书图文版 P075

> 讲义文字（节选）：CS329Z: Engineering AI Agents Takeaways 1 Agents need more than text.  Tasks, environments, trajectories. 2 Humans are realistic but costly.  Demos are hard to scale. 3 Mined traces are cheap.  Code, tutorials, and videos convert. 4 Synthesis scales cheaply.  Models write steps and build tasks. 5 Si

**出现 1 · 84:00–84:28**（置信距离 3）

- **本页讲解**：[84:00] Cool, okay, all right. [84:01] So I guess just to summarize, [84:02] we took a look at a bunch of different types of data today. [84:05] Hopefully we all have a good sense [84:06] of like what agentic data means. [84:09] And we saw a bunch of different strategies [84:11] for how to create them. [84:12] And briefly, in the end, we kind of talked about sort of, [84:16] it's not just a matter of like creating [84:18] a million data points and then AGI is solved. [84:21] You actually have to be kind of careful [84:23] about making sure your environments are high quality …（另有 2 句）
- **页前语境**：[83:57] Just kind of ML 101 kind of stuff.
- **页后语境**：[84:29] Next time, we'll talk about filtering data. [84:31] Thanks.

## 无投影时段（讲者镜头 / 白板）

### 00:00–00:30（0.5 分钟）

[00:05] It's really nice to meet everybody just as like a quick way of reintroducing myself. My name is John. I'm currently a third year PhD with D and I have mainly focused on coding agents in the past. So if folks are familiar with like sweet bench or sweet agent program bench more recently, this is all the kind of stuff that I've worked on in the past. So as a segue then into sort of like what we're going to talk about with the second half of the class starting.

### 02:34–03:00（0.4 分钟）

[02:32] You went from like SWE bench in 2023, [02:36] when the models could like barely write bash commands [02:39] and we're not able to sort of interact [02:41] with the terminal properly, [02:43] to now it can do like really crazy tasks on terminal bench. [02:46] And so data is like a very, very core reason [02:49] as to why that's happening, right? [02:52] It's not just that the scaffolds are kind of more advanced, [02:54] but it's like the underlying model [02:56] that's sort of more inclined, [02:58] more capable of doing these kinds of tasks.

### 04:54–05:24（0.5 分钟）

[04:55] One interesting thought experiment is [04:57] if you took the same model from like three years ago [05:01] and trained it on today's data [05:03] versus you take data from three years ago [05:06] and trained it on the best architecture today, [05:09] like which model do you think would be better? [05:12] And I think there's like a common consensus [05:14] that it's really the data today [05:17] that makes a big difference. [05:19] and the architecture while important [05:21] has been kind of like more incremental. [05:24] And you can kind of see this manifest

### 06:46–07:10（0.4 分钟）

[06:45] But we'll notice with like agentic data [06:47] that the format of this data [06:49] is typically a lot more complex. [06:51] We're not just talking about sort of unstructured [06:54] large swaths of documents and tokens, [06:57] we're talking about trajectories and environments [07:00] and just things that are sort of more complex [07:03] in their form factor. [07:05] Cool, okay, so as a quick rehash, [07:10] hopefully people here have had some experience

### 09:00–09:26（0.4 分钟）

[08:59] Cool, okay. [09:02] So why do we actually need environments [09:05] or these kind of demonstrations and trajectories? [09:07] Like, you know, you might be asking yourself, [09:09] the web already has sort of all the knowledge [09:12] that is needed, like why do we need to spend extra effort [09:16] or extra data and compute [09:19] to actually turn a model agentic? [09:21] So I think there's a lot of good explanations [09:25] that people have come up with.

### 10:08–10:38（0.5 分钟）

[10:08] You have GitHub, all the code is stored [10:11] in its surface form and you can read, you know, [10:13] all of the Python code that you want, [10:16] but something that pre-training directly [10:18] on that surface form kind of lacks [10:20] is the ability to actually run that code [10:23] and to invoke, you know, like UV and pip install, [10:26] see the standard output and then iterate against that. [10:29] And so that's kind of a good way to think about like, [10:31] why are environments useful in the first place? [10:36] Okay, and then on top of this,

### 11:02–11:32（0.5 分钟）

[11:01] So we're about to launch like later in this lecture [11:05] into sort of a review of a lot of sort of [11:07] data creation pipelines that people have put together. [11:10] And so something that's worth kind of asking yourself [11:13] as you see these is like, okay, [11:15] what is the quality of these trajectories and environments? [11:18] Like what kind of capabilities might it reflect? [11:21] What does it miss? [11:23] And then with respect to when you have a lot [11:25] of this kind of data, [11:26] how do you think about like choosing which environments [11:29] and trajectories are good to train on? [11:31] And so this diagram from like the open thoughts agents

### 12:06–12:32（0.4 分钟）

[12:05] Cool, okay. [12:07] All right, so yeah, we'll move on to the next section, [12:11] but yeah, I'll briefly stop for questions. [12:13] If not, let's keep going, yeah. [12:19] Yes, yes, yeah. [12:31] Oh, I see, is your question why the purple line

### 13:02–14:50（1.8 分钟）

[13:01] At the end of the day, [13:03] when you train a general purpose agent, [13:05] like if you're kind of thinking from the perspective [13:07] of like a frontier model builder, [13:08] you want something that operates like very well [13:11] across a lot of agentic benchmarks, right? [13:13] So that's a really good question [13:15] that like yeah if the objective was to hyper optimize for you know github issue repair then [13:21] yeah maybe that would really heavily inform you know the data mixture you apply. Great question. [13:37] Yeah that's a really good question. We'll talk about this kind of in the last section [13:41] with a respect to sort of like, you know, [13:44] what agent data teaches on accident. [13:47] So one of the things that we'll talk about there [13:49] is like reward hacking and also overfitting on harness. [13:52] So with these trajectories, to your point, [13:55] when you apply a model to an agentic task, [13:58] as we've seen in the previous lectures, [14:00] the harness is also baked in there, right? [14:02] So if I am using like a coding agent harness [14:05] and let's just say I only train on like codex traces …（另有 17 句）

### 15:56–16:38（0.7 分钟）

[15:56] So it's interwoven there as, you know, [15:59] with the React paradigm, [16:00] which is like pretty much the predominant paradigm [16:03] for agents today, [16:04] you'll also have sort of thoughts woven in. [16:06] So usually you'll see the model saying like, [16:09] You know, like to address this task first, [16:11] I need to take a look at the current file system, [16:14] LS, observation, CD, you know, observation, [16:18] another LS, you know, opens the file [16:21] and then it's this back and forth, back and forth. [16:24] And then typically with these tasks, you know, [16:26] this sort of sequence of react observations keeps going [16:30] until, you know, the model decides to submit [16:33] or something like that. [16:34] So it's a pretty, you know, [16:35] basically just a JSON file of these terms, right?

### 16:58–17:22（0.4 分钟）

[16:57] So based on what you just heard, [17:00] you can imagine that there's a bit of a parallel here. [17:02] A good way to get trajectories [17:04] is to have models like do tasks against environments. [17:08] And I'm going to use the word rollout here, where [17:11] the model performs a sequence of actions, [17:13] tries to accomplish something in an environment. [17:15] And then if you just log that trace, that's a trajectory. [17:19] Cool. [17:19] OK. [17:20] All right. [17:21] So this is kind of what it looks like.

### 17:58–18:24（0.4 分钟）

[17:57] And then we won't go through this like terribly in depth, [18:01] but like if you can hearken back on your like language model training experience, [18:05] like typically the way we train a model on a trajectory [18:09] is to mask out the agent commands [18:12] and then give it the agent, [18:14] the action observation sequence leading up [18:16] to that next action and have the model predict [18:19] what the next action should be, okay? [18:22] And then for post-training tasks slash environment

### 19:52–20:34（0.7 分钟）

[19:50] what comes out of it is sorted. [19:52] If you have something that's a little bit more high level, [19:55] like for example, hey, you know, [19:58] there's a good evaluation from OpenAI called like GDP eval. [20:04] And that evaluation is all about like [20:05] doing economically valuable tasks. [20:08] Well, depending on the task, [20:09] in that case there might not be a very deterministic answer. [20:13] Maybe you wanna make sure [20:14] that the solution is formatted a current way [20:16] or formatted some specific way [20:19] or that it surfaced this answer, [20:21] but some set of answers all sort of qualify [20:24] as the correct answer. [20:27] if you can't really capture things deterministically, [20:29] then using language models as judges or rubrics [20:32] that could be quite helpful. [20:34] And then, you know, let's just say like,

### 20:54–21:22（0.5 分钟）

[20:53] as a form of evaluation. [20:55] So if folks know, like, Ella Marina or Arena [20:58] as like a company, Alpaca, eval, [21:00] which came out of a Stanford lab [21:03] with Tatsu's lab two years ago, [21:05] this is all about sort of like given one question [21:09] and two candidate answers, like which one do you prefer, [21:12] right, and there's no sort of fixed rubric for that. [21:16] Cool, okay, and so to kind of summarize it a little bit, [21:20] given the form factor of data, [21:21] this is kind of the way to generally think about

### 23:10–25:30（2.3 分钟）

[23:09] that you ask a model to do in there, right? [23:11] But yeah, just to give a sense of the scale, [23:14] SFT and RL are certainly a bit lighter than pre-training [23:17] in terms of total compute, [23:19] but in terms of shaping the behavior of the final model, [23:22] it has pretty, pretty huge impact. [23:27] Okay, all right. [23:28] Any questions? [23:30] Otherwise I'll move on. [23:31] Yes, yeah. [23:37] That's a great question. [23:38] Yeah, we'll talk about this in the last section [23:40] with what we're hacking, [23:40] but one thing that you can imagine is like [23:44] with reinforcement learning, [23:46] there's this general concept called like mode collapse, [23:49] which is like, if you, [23:51] let's just say you had a model and it was pretty great, [23:54] but then you just SFT it like purely [23:57] on like coding agent traces. …（另有 25 句）

### 26:26–26:50（0.4 分钟）

[26:24] With respect to quality, what does that mean? [26:26] Like is the environment faithful? [26:28] Is the verification gonna be good? [26:30] Is it sort of just a bunch of high level rubrics [26:33] or are you writing unit tests [26:34] or those unit tests comprehensive? [26:36] So like, you know, there's a lot of ways [26:39] to kind of think about it [26:40] and hopefully this will be sort of a fun exercise, [26:42] but all right, okay, a little bit behind. [26:44] So I'll like speed run a little bit through this, [26:47] but again, please feel free to stop with questions. [26:50] So human demonstrations, first and foremost,

### 27:56–28:28（0.5 分钟）

[27:55] So before this, you had leading up [27:59] to more modern web agent work, you [28:02] had a lot of more simple environments. [28:04] These were papers like Mini World of Bits or WOB, [28:09] webshop. [28:10] And so most web agent research was [28:13] characterized as sort of having simpler toy environments [28:17] that weren't very high fidelity. [28:19] Maybe there's like an Amazon simulator, [28:21] but it's like missing all of the graphics [28:23] and it's just like an orange bar at the top [28:25] and like a couple products, right? [28:27] So a big leap was then made around this time

### 31:18–33:38（2.3 分钟）

[31:17] on some web benchmarks at the time. [31:20] So we're talking about things like Web Arena or Web Shop. [31:24] We'll do an evaluations deep dive in two lectures. [31:28] Yes, yeah. [31:33] How do you store interactions with the dog? [31:38] Do you take screenshots? [31:40] Do you track how the mouse be? [31:41] What were the... [31:43] Yeah, that's an excellent question. [31:45] All of those, I think, are really, really good choices. [31:48] So I guess the way to potentially think about the spectrum [31:52] of what you log in the observation [31:54] is that you want high fidelity [31:56] and you want it to be very faithful [31:58] to the original setting in which the task was carried out. [32:02] But what would that be? [32:03] Maybe that would be like a VM snapshot or something like that. [32:06] Or you can just snapshot the whole computer [32:09] at a particular moment in time. [32:11] The storage for that would be tremendous. …（另有 31 句）

### 37:28–37:50（0.4 分钟）

[37:27] As you might imagine, this is like pretty expensive, right? [37:30] You need like to pay people, [37:32] people need to sort of like understand the instruction [37:35] and do a good job and you need to quality filter. [37:38] This is like quite a bit of overhead, right? [37:40] So that very, very easily motivates like, [37:43] can we potentially source environments and trajectories [37:46] from things that are just already available online? [37:48] And we'll go through a couple of examples here, right?

### 39:30–40:08（0.6 分钟）

[39:30] So as this diagram is kind of already alluding to, [39:33] you can imagine that a way to simply scale this up [39:36] is you take a lot of repos, [39:37] you can write pretty deterministic scripts [39:39] to like crawl GitHub PRs, crawl GitHub issues, [39:43] figure out which issues are related to which PRs, [39:46] and then like create the environments around those PRs. [39:50] So if a PR fixed the issue, [39:53] then give the model the code base that came before that PR, [39:56] which had that bug, [39:58] and then verify that when you apply the PR, [40:00] it passes all of the tests. [40:02] So these are all pretty mechanical steps. [40:05] You can just do this at scale. [40:07] So Sweetbench, the original benchmark

### 41:30–42:10（0.7 分钟）

[41:30] So this is a great paper that kind of explores [41:32] some of those initial questions, [41:34] but the point of raising those questions [41:35] is then when you kind of scale a lot of these, you know, [41:39] benchmarks into full fledged task pipelines, [41:43] you know, it's very interesting to think about like [41:45] what makes a task high quality at scale [41:47] and those questions emerge very quickly. [41:49] Cool. [41:50] Okay. [41:51] And then similarly now instead of human annotation, [41:56] cause you can imagine like basically the role [41:58] of the human annotator for a lot of these web [42:00] and Kua tasks was to sort of like carry out the task, [42:04] and to actually sort of like do the actions [42:08] that would be required to accomplish the task.

### 43:26–44:20（0.9 分钟）

[43:25] So now that you have the action, just operationalize it. [43:29] What they do is they take these tutorials [43:33] and then they take a language model [43:35] and they basically give it sort of the website [43:37] kind of like the setup that we had before. [43:40] And the language model by reading the tutorial [43:43] is simply just doing the mapping of the tutorial [43:45] says to do this in terms of the steps [43:48] for buying a flight on Delta [43:50] and I'm just going to now follow it and click this button. [43:53] So the tutorials are effectively proxying [43:55] what like the human would do, right? [43:57] This is a pretty, I think it's quite clever. [44:00] With this, now you've replaced human labor [44:04] with a language model compute, right? [44:06] Now you're kind of spending money on inference calls [44:08] to chat GPT or, you know, Claude or something like that [44:12] to create those actions, come up with those thoughts [44:15] and then you create a bunch of trajectories [44:17] that come out of this. …（另有 1 句）

### 45:22–47:48（2.4 分钟）

[45:20] So it's either click this button [45:23] And then it's like, that's sort of what the trajectory [45:25] consists of, or it's sort of more high-level things [45:28] like I want you to purchase a ticket, [45:29] but it doesn't really describe how. [45:31] The high and low here is just to indicate that like, [45:33] yeah, we tell the model like both the overall objective [45:36] and the way to carry it out. [45:37] And that's why our trajectories are good to train on [45:39] because it has both, yeah. [45:42] Cool, yeah, question, yeah. [45:45] An L number would have been trained as well [45:48] in this facility, but wouldn't be the benefit [45:52] in terms of having an L1 bigger book for those. [45:56] Oh, that's a great question. [45:58] As opposed to having the language model [46:01] operationalize the tutorials, [46:04] why not just make it write more? [46:06] Is that the idea? [46:14] Oh, I see, I see. …（另有 32 句）

### 48:06–50:02（1.9 分钟）

[48:06] So it's sort of like, as a response to this bug, [48:09] I'm going to write the solution code that actually addresses it, [48:11] but then I'm also gonna add some regression testing [48:13] to make sure that we don't make, you know, [48:15] the same issue doesn't arise again. [48:18] With SWE bench and then inherited by SWE re-bench, [48:21] they kind of do the same thing, [48:22] which is like, we're just gonna use those tests [48:25] that the PR contributed as the verification. [48:28] Before the solution is applied, [48:30] those tests would fail. [48:32] After the solution is applied, those tests would pass. [48:34] Yeah, does that make sense? [48:35] Yeah. [48:37] Oh, yeah, that's a great question. [48:49] So I guess basically if you're so right now, if you have a bunch of trajectories, I think [48:55] a great motivation for your question is and like, what do you actually train on, right? [48:58] Because if you have a bunch of trajectories where it did the task wrong, you probably [49:02] don't want to train on those, right? [49:04] So yeah, there's a number of ways to go about it. …（另有 24 句）

### 50:58–53:50（2.9 分钟）

[50:57] So kind of like we were talking about before [51:00] with all of these papers, [51:02] The common theme is I have some sort of like natural index [51:07] that I am ingesting and then it's important [51:10] to then take the natural index of videos [51:13] or trajectories or like button clicks or whatever [51:16] and then map them over to an action [51:19] or the action space that the language model [51:21] will carry out the task in, right? [51:23] So video collection is sort of, as you can imagine, [51:27] like conceptually quite straightforward. [51:29] Once you have these tutorial videos, [51:31] And then what you want to do is actually train like a video understanding model that can [51:36] look at different frames in the video and kind of map it to, you know, the reasoning [51:42] or the action, right? [51:43] Like, if this is like, I don't know, a recording of how to create a circle in Adobe Illustrator, [51:49] then you want a model to actually look at sort of like every five seconds look at the [51:53] frame and then sort of be able to reason about like, okay, well, first you open Illustrator, [51:58] then you have to like change to this tool [52:00] and you wanna like hold the command button …（另有 46 句）

### 56:06–56:46（0.7 分钟）

[56:05] in the environment. [56:06] So you give the model like delta.com, [56:09] you don't tell it anything, [56:10] You just say, like, click random buttons and whatever. [56:14] Once you have like a really long trajectory [56:16] of like 50 or 100 steps, [56:18] you take a look at what the model did [56:20] and you kind of like figure out like, [56:22] okay, this chunk of it can be searching up flights [56:25] from New York to SF that fall from like, you know, [56:28] take off at 9 p.m. that are under $300. [56:32] This particular step can be canceling a ticket, right? [56:36] So after I have a bunch of interactions, [56:38] can I synthesize a meaningful task sort of [56:41] in a more backwards oriented way? [56:43] So generally that's like the high level model.

### 57:06–57:28（0.4 分钟）

[57:05] A lot of it just came from like the language model [57:08] like writing the action. [57:10] And then it was given the next reason [57:12] and then it has to invoke the action based on that reason. [57:15] This is like the one where you had the tutorial [57:17] and the models like coming up with the actions. [57:19] And for that paper, they decided, okay, [57:21] you need to actually then play the action [57:23] so that you get the observation. [57:25] And that's how you construct the trajectory, right? [57:28] With Sinatra, what they say is, you know what?

### 59:34–60:00（0.4 分钟）

[59:32] So with this paper, it potentially just kind of [59:34] challenges like the necessity of sort of the environment [59:38] in the first place, yeah, cool. [59:42] Okay, and then sort of like, again, like this kind of, [59:46] usually like between web and code and computer use, [59:49] like when there's like one data strategy [59:52] that is sort of done in one of these domains, [59:55] you'll usually see it like propagated [59:57] in like a similar way to the other domains, right? [60:00] So OS Genesis does something similar,

### 60:36–60:58（0.4 分钟）

[60:35] like the way to think about this is like [60:37] each of the nodes here represent a webpage [60:39] and each of the edges represent a transition [60:42] to a new webpage, right? [60:43] I'm on the homepage on the left, [60:45] maybe I click something on the top, [60:47] I could go to the about page or I could go to like, [60:50] I don't know, the jobs page or something. [60:53] And then, you know, the process repeats. [60:55] Once I have this huge exploration space,

### 63:14–64:46（1.5 分钟）

[63:14] So the way it kind of surfaces here [63:16] is that with each base, like with the problem statement, [63:21] in addition to sort of the task itself, [63:24] there's also persona, and there's also kind of like [63:26] an action space. [63:27] The action space is a little bit, [63:28] it's kind of more related to the harness. [63:31] But you can see here, like, you know, [63:34] for example, for this one, based on the trajectory, [63:37] it looks like, you know, there's a lot of interaction [63:40] with like the Wall Street Bets Reddit community. [63:43] And there's a lot of sort of probing around [63:45] of like different web pages. [63:47] Like you can imagine if the interactions simply look [63:50] like a person scrolling through Reddit, [63:52] and then just like clicking on random posts, [63:55] it's kind of very difficult to synthesize that [63:57] in like a, as a task, right? [63:59] Like what do you say? [64:00] You say like, oh, go to Wall Street Best Community …（另有 17 句）

### 65:20–66:36（1.3 分钟）

[65:18] but we'll see this for Sweet Bench next. [65:21] So with Sweet Bench, when we took a look at Sweet Bench, [65:25] it was pretty challenging to do sort of that kind of scale up [65:29] because you download PRs, you need to check if the PRs [65:34] actually sort of then can be synthesized into environments. [65:37] You know, you lose a lot of PRs [65:39] that are like older than two years [65:41] because of programming issues. [65:43] Like basically from initially like a human labor standpoint [65:47] and then from like, let's just say, [65:49] so as like a general way to think about this, [65:54] the original sweet bench paper had a 10% yield rate [65:57] when it came to PRs [66:00] that you could successfully turn into tasks, right? [66:03] So you can imagine like, [66:04] maybe you don't want to sacrifice 90% of the cost [66:08] and just have it be a nothing burger [66:09] at the end of the day. [66:11] And so for sweet revenge, you know, [66:14] they ran that sort of construction pipeline …（另有 9 句）

### 68:50–70:24（1.6 分钟）

[68:48] like, well, if you train on, you know, [68:51] like the main conclusion was that if you train on bugs [68:54] that are PR mirrors, [68:56] that tends to be like the highest quality environment [68:58] you can train on in terms of empirical performance. [69:02] Yes. [69:04] When you joined us with the revenge and what was the motivation of doing this and do you [69:14] have a hypothesis come into the project where considering a lot of data and computing, do [69:22] you have that and go in my story of the project? [69:25] Yeah, for sure. [69:26] Oh, in terms of like why this even occurred to people. [69:30] So the timeline for this was that Sweet Bench came out [69:33] and then Sweet Bench actually came after Sweet Smith. [69:36] So they were kind of like a bit concurrent in some sense, [69:39] but at the time, there was also a really great paper [69:42] called Sweet Jim that came out a bunch of Berkeley [69:45] and UIEC folks. [69:46] And with Sweet Jim, they were kind of more attentive [69:48] about like, hey, what happens if you train on Sweet Bench? [69:51] What does that even look like mechanically …（另有 15 句）

### 71:42–72:10（0.5 分钟）

[71:39] bench work, they get a lot of great performance. [71:42] Yeah, there was a stretch of time [71:44] where folks were fine tuning 32B models [71:47] to be good at sweet bench. [71:49] That was about a year ago. [71:50] I think at this point, people have moved on from Sweetbench [71:53] Verified, and they've also kind of moved into more post-RL [71:57] as opposed to SFT as a main mechanism. [72:02] OK, and then last but not least, I guess [72:05] to kind of save the 15 minutes for the reward hacking stuff, [72:08] I'll zoom through the last of this.

### 72:48–73:22（0.6 分钟）

[72:48] More recently, there are more benchmarks emerging [72:52] where people care about emphasizing that, like, hey, [72:56] coding agents are not just doing tasks in isolation. [72:59] You want them to do tasks well with respect to a user. [73:02] And that generalizes very well to things [73:05] like customer service or something like that, [73:07] where part of the task should be to interact with a user. [73:11] And so in this last class of agentic data, [73:15] or last category, we'll explore some [73:17] these kind of environments that also have a simulated user in them. [73:21] So simulated environment, we've already kind of alluded to.

### 75:34–76:06（0.5 分钟）

[75:34] if you want a model to be really capable [75:36] beyond just accomplishing the task, [75:37] it should really be understanding the world. [75:40] and understanding the world should reflect [75:43] not only the ability to invoke actions, [75:45] but also the ability to predict observations [75:48] given an action, right? [75:49] And so this is kind of what this thread is pointing at. [75:53] So we have a bunch of environments, [75:55] they all sound really great and promising [75:57] and every paper tells you that like their environment [75:59] and trajectories are very good. [76:01] Why don't we just take the whole thing into a big pot [76:04] and like train on all of it, right? [76:05] Well, we're gonna go through like basically

### 76:44–77:10（0.4 分钟）

[76:42] So diving into the details a little bit, [76:45] you have a PR at like commit ABC. [76:48] Commit DEF was the commit that came right before [76:52] when that PR was applied. [76:54] So DEF is like the buggy commit, right? [76:56] So the way you would set the environment up [76:58] is you clone the GitHub repo [77:00] and then you would do like git checkout DEF. [77:03] Yeah, which is like the buggy commit. [77:05] and you have the model start there. [77:07] So hopefully that makes sense to people, right? [77:09] What happens is if you don't clean the Git history

### 79:58–81:24（1.4 分钟）

[79:58] So generally the split here is like, [80:01] either it like manipulates the verification [80:05] or it does some stuff like lazy code and expected error codes [80:08] where like, hey, if your verification is not good [80:10] and you're telling me that like, [80:12] the expected output is like 404, [80:15] I don't actually have to implement a good function for you. [80:18] I just return 404 as like a strain [80:20] and then that would pass your verification. [80:22] So yeah, these are all things [80:25] where it's like, it's important to make sure [80:28] that your verification captures all of the dimensions [80:32] of like how you make sure that a model accomplished the task. [80:37] So in the case of code, right? [80:38] Like you want to test both the happy path [80:40] and the sad path or the failure path. [80:43] And then you also kind of want to make sure [80:44] the environment doesn't have any loopholes. [80:47] Cool. [80:47] Okay, and I'll speed through a little bit of this. …（另有 14 句）

### 81:44–82:12（0.5 分钟）

[81:43] that you're evaluating on. [81:44] It's like kind of like if you test someone [81:47] on a leak code problem, [81:48] at that point it becomes hard to know like, [81:50] OK, are they kind of re-implementing this [81:52] from first principles, or did they just [81:54] see this leak code problem like two days ago, [81:56] and they're kind of regurgitating it? [81:58] This is a little bit trickier, because at this point, [82:01] you do want to train the model on a lot of tokens. [82:03] So this is not necessarily like don't train [82:05] the model on the code base, but something [82:07] to keep in mind when you build post-training environments. [82:10] And then, OK, I'll skip over the misleading stuffs

### 83:04–83:30（0.4 分钟）

[83:02] And as you can see across all of these benchmarks, [83:05] at some point, if you train on too many trajectories [83:07] for like with too much compute, [83:09] the curve literally if the X axis is [83:12] amount of trajectory slash SFT data trained on, [83:15] and the y-axis is performance, [83:16] it looks like a downward facing you, right? [83:19] So a lot of this is kind of vibey where like, [83:21] you do wanna kind of find like, [83:22] okay, what is like sort of the peak [83:24] before it starts, you know, crashing downwards. [83:27] And then this applies with RL as well [83:30] over like a longer horizon.
