# L12 数据选择与质量 · 全页底稿（70 页逐页讲稿）

> Data Selection & Quality
> 课程：《Agent 工程进阶——Stanford CS329Z 中文改编》｜L12 · 全页底稿 · 逐页讲稿
> 这是**全页底稿**，不是精讲章：每页一张讲义图、讲义原文，以及该页每次出现时的讲稿。
> 页前/页后只取相邻页面之间的空档，分别截断到 20s / 20s；ASR 原样保留，术语与数字需人工复核。
> 后续批注直接写在每页的“本页讲解”之后，不删原始对齐记录。

## 统计

<details>
<summary>展开统计指标</summary>

| 指标 | 值 |
| --- | --- |
| 讲义页数 | 70 |
| 命中页 / 未命中页 | 51 / 19 |
| 页面出现次数 | 67 |
| 剔除的低质量命中 | 6 |
| 无投影时段 | 45 段 / 46.7 分钟 |

</details>

## 页面索引

<details>
<summary>展开页标题索引表</summary>

| 页 | 标题 | 命中 | 首次出现 |
| --- | --- | --- | --- |
| P01 | Data Selection & Quality | 0 | — |
| P02 | Announcements | 0 | — |
| P03 | Recap: Lecture 10 | 2 | 00:30 |
| P04 | Roadmap | 3 | 02:32 |
| P05 | Motivation | 0 | — |
| P06 | Motivation · Making tasks and trajectories is now cheap. De | 1 | 05:26 |
| P07 | Motivation · CWM generated 3M agent trajectories, then deci | 1 | 06:06 |
| P08 | Motivation · Every stage of the pipeline throws data away. | 1 | 07:58 |
| P09 | Motivation · We select two things: trajectories for SFT, en | 1 | 10:26 |
| P10 | Motivation · Training data goes bad in three ways. | 1 | 11:50 |
| P11 | Motivation · Much evidence that given same base model, post | 1 | 12:52 |
| P12 | Motivation · The open tension: is less more, or is more mor | 2 | 13:06 |
| P13 | Which tasks are worth training on? | 1 | 74:52 |
| P14 | Which tasks are worth training on? | 1 | 14:34 |
| P15 | SWE-bench Veriﬁed · In sklearn-14520, the test requires an exact d | 1 | 15:00 |
| P16 | SWE-bench Veriﬁed · 93 Python developers annotated 1,699 random SW | 2 | 17:26 |
| P17 | SWE-bench Veriﬁed · 38.3% ﬂagged for underspeciﬁed problem stateme | 3 | 18:42 |
| P18 | SWE-bench Veriﬁed · Broken tasks hide real ability. In training, t | 1 | 21:16 |
| P19 | APIGen | 2 | 21:54 |
| P20 | CodeMidas · CodeMidas builds coding | 1 | 24:54 |
| P21 | CodeMidas · Tests should accept any correct solution. | 1 | 25:42 |
| P22 | CodeMidas · Each task runs in six fresh containers. | 1 | 27:26 |
| P23 | CodeMidas · After rollouts, three more ﬁlters. | 0 | — |
| P24 | CodeMidas · Even the ﬁltered 3k subset beats the unﬁltered | 2 | 29:18 |
| P25 | DAPO · If every rollout in a group gets the same rewa | 2 | 30:44 |
| P26 | DAPO · It gets worse: as the model improves, more pro | 2 | 32:26 |
| P27 | DAPO · Fix: keep sampling until the batch is full of  | 2 | 34:00 |
| P28 | LEGO-RL · Validity checks cut 36,884 candidate tasks to  | 1 | 36:42 |
| P29 | LEGO-RL · Keep tasks the model solves 1–3 times out of 4 | 0 | — |
| P30 | LEGO-RL · Without the screen, training improves on neith | 1 | 36:56 |
| P31 | LEGO-RL · As the policy improves, the task pool goes sta | 1 | 38:44 |
| P32 | WebRL · Online RL for web agents faces three problems. | 1 | 39:18 |
| P33 | WebRL · A self-evolving curriculum generates new tasks | 1 | 39:48 |
| P34 | WebRL · WebRL takes Llama-3.1-8B from 4.8% to 42.4% on | 2 | 41:02 |
| P35 | Which trajectories are worth imitating? | 1 | 49:06 |
| P36 | Which trajectories are worth imitating? | 0 | — |
| P37 | The Veriﬁcation Horizon · Generating solutions is no longer the hard par | 1 | 52:00 |
| P38 | The Veriﬁcation Horizon · Agents ﬁnd seven kinds of shortcuts. | 1 | 53:08 |
| P39 | The Veriﬁcation Horizon · Shortcuts pay oﬀ: solution-artifact retrieval  | 2 | 54:54 |
| P40 | The Veriﬁcation Horizon · Pass rate can stay high while clean performanc | 1 | 56:58 |
| P41 | The Veriﬁcation Horizon · Fix: monitor the trajectories. Hacking nearly  | 0 | — |
| P42 | SWE-Prime · Successful runs can still contain ineﬀective,  | 0 | — |
| P43 | SWE-Prime · Two stages: select | 1 | 59:26 |
| P44 | SWE-Prime · Training on a 10% subset beats training on all | 1 | 60:40 |
| P45 | NAT · Standard practice trains only on | 1 | 61:34 |
| P46 | NAT · Tell the model which trajectories succeeded, w | 2 | 62:00 |
| P47 | NAT · Failed trajectories mix useful information wit | 0 | — |
| P48 | EEF · Rejection-sampling ﬁne-tuning (RFT) trains onl | 1 | 63:46 |
| P49 | EEF · A failure may come from mistakes in only the l | 1 | 64:14 |
| P50 | EEF · EEF beats RFT and GPT-4 on WebShop. | 1 | 64:36 |
| P51 | More data, or better data? | 0 | — |
| P52 | More data, or better data? | 1 | 66:30 |
| P53 | LIMI · Earlier work got a lot from small curated data | 1 | 66:46 |
| P54 | LIMI · 78 hand-curated trajectories beat 10,000 (128× | 1 | 67:16 |
| P55 | LIMI · The 78 training queries came from two sources. | 0 | — |
| P56 | LIMI · Four PhD students worked with GPT-5 until each | 0 | — |
| P57 | LIMI · The headline comes with ﬁne print. | 1 | 69:04 |
| P58 | Orchard · Same base model and SFT recipe. Only data size | 2 | 69:46 |
| P59 | Orchard · Any good SFT helps. | 0 | — |
| P60 | Orchard · Scale dominates: more data beats a better sele | 1 | 71:14 |
| P61 | AgentReﬁne · Existing agent data does well on held-in tasks | 0 | — |
| P62 | AgentReﬁne · In new environments, most errors fall into thr | 0 | — |
| P63 | AgentReﬁne · Synthesize diverse environments, then train th | 0 | — |
| P64 | AgentReﬁne · Self-correction and diversity are what general | 0 | — |
| P65 | SWE-smith · Recap from Lecture 10: one environment per rep | 0 | — |
| P66 | SWE-smith · Each run uses 700 expert trajectories, drawn f | 1 | 71:58 |
| P67 | SWE-smith · Performance grows roughly logarithmically with | 1 | 72:08 |
| P68 | Takeaways | 0 | — |
| P69 | Takeaways | 1 | 73:04 |
| P70 | Summary | 1 | 73:16 |

</details>

## 逐页对照

### P01 — Data Selection & Quality

页面图：`slides/p001.png`（本地）｜飞书图文版 P001

> 讲义文字（节选）：CS329Z: Engineering AI Agents CS 329Z: Engineering AI Agents Data Selection & Quality Diyi Yang, Michael Ryan, John Yang

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents CS 329Z: Engineering AI Agents Data Selection & Quality Diyi Yang, Michael Ryan, John Yang

### P02 — Announcements

页面图：`slides/p002.png`（本地）｜飞书图文版 P002

> 讲义文字（节选）：CS329Z: Engineering AI Agents Announcements ● HW2 released! ○ Task due 11/23 ○ Peer Reviews due 12/2 ● Please sign up for oral exams!! Registration already over due. ● Midpoint demo + report due this Friday (11/6)

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Announcements ● HW2 released! ○ Task due 11/23 ○ Peer Reviews due 12/2 ● Please sign up for oral exams!! Registration already over due. ● Midpoint dem

### P03 — Recap: Lecture 10

页面图：`slides/p003.png`（本地）｜飞书图文版 P003

> 讲义文字（节选）：CS329Z: Engineering AI Agents Recap: Lecture 10 1 Agents need more than text.  Tasks, environments, trajectories. 2 Humans are realistic but costly.  Demos are hard to scale. 3 Mined traces are cheap.  Code, tutorials, and videos convert. 4 Synthesis scales cheaply.  Models write steps and build tas

**出现 1 · 00:30–00:48**（置信距离 2）

- **本页讲解**：[00:05] All right. So we're dialing up like another 80 minutes where we'll kind of talk about things, you know, that very much extended pertain to what we talked about last lecture. So just as a reminder with this back half, like Michael gave a lot of excellent, excellent material about how to actually build agents, the scaffold, the language model component, how to optimize them, memory, multi agent systems. [00:30] last time we took a bit of a pivot and we started talking about how to make the base model itself [00:36] better right so we're not talking about writing some sort of tool calling harness around the [00:41] language model or focused on the language model itself and we're going to be focused on the [00:46] language model for one more lecture. So as a reminder with respect to last time the format
- **页前语境**：（无）
- **页后语境**：[00:52] of the lecture involved us just kind of going through and looking at a lot of data creation [00:57] pipelines. So we kind of talked about this concept of trajectories and environments. [01:02] We know that trajectories kind of generally serve as demonstrations of how to do a task, [01:07] and then environments are sort of like playgrounds where the model is not imitating some particular

**出现 2 · 01:32–02:00**（置信距离 2）

- **本页讲解**：[01:30] that a lot today. And then with a lot of these different data strategies we looked at, we looked [01:36] at this concept of scaling up coding agent trajectories and scaling up web agent and [01:41] computer use trajectories. What happens when you can use humans to annotate? What happens when we [01:49] want to kind of replace human effort with language models and how do we calibrate that properly? [01:54] We'll talk about LM as a judge in a later lecture. [01:57] But anyway, this is just a quick reminder
- **页前语境**：[01:07] and then environments are sort of like playgrounds where the model is not imitating some particular [01:12] policy or a set of steps. Instead, it's simply given an open-ended goal. To a certain extent, [01:19] there's not that much supervision on the process, and it's more supervision and reward derived from [01:25] the outcome. So that's sort of the trajectory and environment dynamic. We're going to be revisiting
- **页后语境**：[02:01] because today we're gonna talk about data selection [02:04] and quality and efficiency. [02:07] So now from last lecture, you can imagine sort of [02:10] as a researcher, if you're kind of running [02:12] a language model training team, [02:14] you have a lot of data at your disposal, right? [02:17] But the story does not stop at sort of like, [02:20] hey, we have a bunch of web agent environments

### P04 — Roadmap

页面图：`slides/p004.png`（本地）｜飞书图文版 P004

> 讲义文字（节选）：CS329Z: Engineering AI Agents Roadmap Data Selection & Quality ● Motivation [10 min] ● Which tasks are worth  training on? [25 min] ● Which trajectories are worth  imitating? [15 min] ● More data, or better data? [25 min] ● Takeaways [5 min] tl;dr: Making agent tasks and trajectories is now cheap; d

**出现 1 · 02:32–03:32**（置信距离 7）

- **本页讲解**：[02:31] So we're gonna kind of tackle this like a couple ways. [02:35] So as with every lecture, [02:36] I'll kind of start with like a motivation section. [02:38] We'll just quickly like kind of talk about [02:41] why are we actually sort of taking a closer look [02:44] at the trajectories and the environments [02:46] that we wanna train on. [02:47] And then you can think of the next three bullet points [02:51] as almost just these like overarching research questions [02:55] that have kind of dominated data quality research [02:59] with respect to kind of post-training. [03:00] phases in the past year or two, right. So the first one is like, okay, given a pool of tasks …（另有 5 句）
- **页前语境**：[02:10] as a researcher, if you're kind of running [02:12] a language model training team, [02:14] you have a lot of data at your disposal, right? [02:17] But the story does not stop at sort of like, [02:20] hey, we have a bunch of web agent environments [02:23] and coding agent ones and computer use ones. [02:26] And we're just gonna like train on all of it [02:28] and you know, it should be the end of the story. [02:30] Quite the opposite.
- **页后语境**：[03:36] type of problem-solving technique that it operates on like, you know, in the wild, right? Like [03:42] depending on sort of the motivations and that section will highlight what has come up with [03:46] meaningful motivations and we're going to look at sort of how that influences the way we go about

**出现 2 · 03:54–04:06**（置信距离 6）

- **本页讲解**：[03:52] selecting tasks. The second part of this is in an equivalent, we talked about both environments, [03:59] we'll also take a look at trajectories, right? So this part is going to be a tiny bit. Just be aware [04:04] of it as you follow along in the lecture. Like sometimes we're going to be talking about a
- **页前语境**：[03:30] We're really good at a particular repository or maybe I want the model to not have a certain [03:36] type of problem-solving technique that it operates on like, you know, in the wild, right? Like [03:42] depending on sort of the motivations and that section will highlight what has come up with [03:46] meaningful motivations and we're going to look at sort of how that influences the way we go about
- **页后语境**：[04:08] setting where we have a pool of tasks and we do reinforcement learning on them. Sometimes we're [04:14] going to be talking about having a pool of trajectories and we're going to be doing fine [04:19] tuning on them, right? So as you kind of look at these papers, just make sure you mentally know [04:24] like, oh, in this paper, the objective was they want to sort of take a pool of tasks and run some RL

**出现 3 · 04:52–05:04**（置信距离 6）

- **本页讲解**：[04:49] confused, just just interrupt and we can talk about it. And then last but not least, there's [04:53] there's this question of like, you know, [04:55] shouldn't just more data be better? [04:57] Like if you train on more trajectories [04:59] and like more environments, [05:00] like that should just make the model better, right? [05:02] So I think generally the answer is yes to that,
- **页前语境**：[04:30] steps on it. And that's how we're doing selection. Or maybe for these trajectory things, they're [04:34] still picking the environment, but they're doing rollouts with like a strong teacher model and [04:39] then your SF team on it. So that sort of generally, it doesn't change the narrative of these [04:45] questions or their takeaways, but you know, just make sure you're able to kind of, if you're ever
- **页后语境**：[05:07] but I think it's a little bit more nuanced [05:09] than just quantity trumps quality. [05:10] What we'll look at, it's more that like quantity [05:14] without coming at the cost of quality [05:17] is sort of the way to think about these things. [05:19] Cool, okay, all right. [05:21] So let's tackle and dive into it [05:23] And yeah, I'll try to keep track of time and we'll go.

### P05 — Motivation

页面图：`slides/p005.png`（本地）｜飞书图文版 P005

> 讲义文字（节选）：CS329Z: Engineering AI Agents Motivation

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Motivation

### P06 — Motivation · Making tasks and trajectories is now cheap. De

页面图：`slides/p006.png`（本地）｜飞书图文版 P006

> 讲义文字（节选）：CS329Z: Engineering AI Agents Motivation Making tasks and trajectories is now cheap. Deciding what to keep is hard. Make tasks + trajectories Now cheap Decide what to keep The hard part

**出现 1 · 05:26–05:36**（置信距离 5）

- **本页讲解**：[05:23] And yeah, I'll try to keep track of time and we'll go. [05:26] So motivation, right? [05:28] So last time, you know, [05:29] we have a bunch of tasks and trajectories [05:31] and the goal here is like, what do we actually keep? [05:34] What do we retain and train the model on?
- **页前语境**：[05:02] So I think generally the answer is yes to that, [05:07] but I think it's a little bit more nuanced [05:09] than just quantity trumps quality. [05:10] What we'll look at, it's more that like quantity [05:14] without coming at the cost of quality [05:17] is sort of the way to think about these things. [05:19] Cool, okay, all right. [05:21] So let's tackle and dive into it
- **页后语境**：[05:37] So sort of a overriding example is you can imagine that, [05:40] you know, as we've mentioned, [05:42] this is a problem that like pretty much anybody [05:45] that's running at a post-training team [05:46] at a frontier lab will run into. [05:48] So there's this one paper that I really like [05:51] that if you wanted to kind of get a sense [05:54] of just like coding agents end to end

### P07 — Motivation · CWM generated 3M agent trajectories, then deci

页面图：`slides/p007.png`（本地）｜飞书图文版 P007

> 讲义文字（节选）：CS329Z: Engineering AI Agents Motivation CWM generated 3M agent trajectories, then decided which ones to keep. 3M agent trajectories from  10.2k Docker images of  3.15k repos Dropped near-duplicates Within each repo, kept trajectories have pairwise  Jaccard similarity below 0.5. Kept failed attempts

**出现 1 · 06:06–07:26**（置信距离 7）

- **本页讲解**：[06:03] What are things to be careful about during training? [06:06] There's a paper that the fair folks at Meta, [06:10] this is the code generation team, [06:12] led by folks like Yu Xiang and Gabriel Sinayev and all that. [06:18] And they published this paper called Code World Models, [06:21] like about a year ago. [06:22] And so this paper is like a very end-to-end investigation [06:25] of everything that goes into training a coding agent. [06:28] One of the primary problems that they tackle and highlight [06:31] is that just to sort of make the numbers concrete. [06:35] You have 3 million agent trajectories. [06:38] Underneath the hood, you have these 10,000 Docker images …（另有 16 句）
- **页前语境**：[05:45] that's running at a post-training team [05:46] at a frontier lab will run into. [05:48] So there's this one paper that I really like [05:51] that if you wanted to kind of get a sense [05:54] of just like coding agents end to end [05:57] from like take the base model, how do I create? [06:00] task instances and environments. [06:02] How do I filter them?
- **页后语境**：[07:28] that correspond to success on the task [07:30] or select trajectories that correspond [07:33] to success on the task, [07:34] you'll actually end up biasing the trajectory distribution [07:38] to whatever the teacher model can solve, right? [07:41] And by virtue of that, [07:42] you might miss actually some interesting failed trajectories [07:45] or just a problem distribution that by virtue of SFT

### P08 — Motivation · Every stage of the pipeline throws data away.

页面图：`slides/p008.png`（本地）｜飞书图文版 P008

> 讲义文字（节选）：CS329Z: Engineering AI Agents Motivation Every stage of the pipeline throws data away. Candidate tasks Valid tasks Learnable tasks Rollouts Kept trajectories Training mix Section 2 Which tasks? Section 3 Which trajectories? Section 4 More or better data?

**出现 1 · 07:58–08:32**（置信距离 4）

- **本页讲解**：[07:58] But just to set us up, [08:00] so with those kind of like three questions that we answered, [08:03] this is sort of maybe a general mental model [08:06] to think about how you get from sort of the top [08:09] of the funnel, like we've created all these tasks [08:11] and everything to like what you actually post train on. [08:14] As with a lot of things that we talk about in this class, [08:17] this is not the end all be all [08:18] like sort of exact, elite, correct mental model. [08:21] this is very much like an evolving research landscape. [08:24] So something we've put forth [08:25] that I think is like a helpful way to think about things, …（另有 2 句）
- **页前语境**：[07:34] you'll actually end up biasing the trajectory distribution [07:38] to whatever the teacher model can solve, right? [07:41] And by virtue of that, [07:42] you might miss actually some interesting failed trajectories [07:45] or just a problem distribution that by virtue of SFT [07:49] and you're just sort of not covering, right? [07:51] And so like there's some interesting things [07:53] or what we'll talk about, we'll look at papers [07:55] that sort of inspect this a little bit more deeply.
- **页后语境**：[08:34] In the first part of this lecture, [08:35] we're gonna talk about like, [08:37] we're gonna kind of revisit the things [08:39] that we tailed off in last lecture on, [08:43] which is like making sure a task is valid. [08:45] Is the verification actually reliable? [08:48] Is the verification actually aligned [08:49] with the problem statement? [08:51] Is a problem statement like too ambiguous

### P09 — Motivation · We select two things: trajectories for SFT, en

页面图：`slides/p009.png`（本地）｜飞书图文版 P009

> 讲义文字（节选）：CS329Z: Engineering AI Agents Motivation We select two things: trajectories for SFT, environments for RL. 🎞 Trajectory A recording of an agent solving a task  (issue text + sandbox). Then perform supervised ﬁne-tuning  (SFT) on traces. LM imitates behavior. 📦 Environment A task (issue text + sandbox

**出现 1 · 10:26–10:32**（置信距离 6）

- **本页讲解**：[10:26] feel like I've hammered it enough. This is just like a [10:28] recap from what we talked about last week. This looks familiar.
- **页前语境**：[10:06] and then post-training an RL on environment second, [10:10] if you're doing a language model end-to-end training run. [10:13] But we're going to talk about them in an inverted way [10:16] because we're going to talk about environments first. [10:19] And then the rollouts will come from running [10:21] a model on those tasks. [10:23] Cool, all right, I'm going to skip this slide because I
- **页后语境**：[10:33] And this is sort of how we're gonna like ground the lecture, [10:35] right? And then, so, when we talk about sort of that first [10:40] segment of like, where, or I guess like, again, we'll kind of [10:45] like, look at these, you know, like forms of this more [10:49] specifically, but another mental model for you to calibrate,

### P10 — Motivation · Training data goes bad in three ways.

页面图：`slides/p010.png`（本地）｜飞书图文版 P010

> 讲义文字（节选）：CS329Z: Engineering AI Agents Motivation Training data goes bad in three ways. Wrong signal Broken veriﬁers and  hacked successes. Sections 2–3 No signal Tasks too easy or too hard  to learn from. Section 2 Redundant signal More of the same. Section 4

**出现 1 · 11:50–12:18**（文本对齐）

- **本页讲解**：[11:50] to approach these kinds of problems, [11:52] like when other people use your model, right? [11:55] No signal, this is related to RL. [11:57] We'll talk about redundant signal. [12:00] We'll talk. [12:00] this more from like a trajectory standpoint which is like okay let's just say you've like picked a [12:05] hundred trajectories like you know and you select like the ones where the models solve the task [12:12] right this is where like if you actually look at the trajectories and you condition your sort
- **页前语境**：[11:30] we talked about, right? [11:32] You know, your sweet bench task, it can be very well formed. [11:34] The problem statement is super explicit. [11:37] The unit tests are great, but you forget [11:39] and you leave the future get history in the environment. [11:42] And all of a sudden the way the model is solving the task, [11:46] which is to fast forward and get history [11:47] is absolutely not aligned with like how you want the model
- **页后语境**：[12:18] of trajectory selection on model success you'll find that like oftentimes the problems and then [12:24] And then the way those problems are solved are very repeated. [12:29] Even for one of the papers we'll talk about later, [12:31] like with Sway-Smith, if you just [12:33] bias by trajectory success, Sway-Smith [12:37] is a data set that was created across 128 repositories.

### P11 — Motivation · Much evidence that given same base model, post

页面图：`slides/p011.png`（本地）｜飞书图文版 P011

> 讲义文字（节选）：CS329Z: Engineering AI Agents Motivation Much evidence that given same base model, post-train data makes big diﬀerence. From OT-Agent  paper (Raoof  2026), given same  budget of SFT  traces (x-axis),  selecting the most  eﬀective subset  leads to better  performance  across multiple  benchmarks.

**出现 1 · 12:52–13:06**（置信距离 1）

- **本页讲解**：[12:52] Cool? [12:52] Okay, and then last but not least, again, [12:55] a really great open thoughts paper. [12:56] We had this as at the end of last lecture. [12:59] So just to kind of bring it back a little bit [13:01] as a reminder that like, yes, [13:03] this stuff does make a difference. [13:05] Cool, okay, all right.
- **页前语境**：[12:31] like with Sway-Smith, if you just [12:33] bias by trajectory success, Sway-Smith [12:37] is a data set that was created across 128 repositories. [12:41] If you just bias by success, you'll actually only train [12:45] on 40 of those repositories. [12:47] So it's something very drastic, but you [12:49] want to train on all 128.
- **页后语境**：（无）

### P12 — Motivation · The open tension: is less more, or is more mor

页面图：`slides/p012.png`（本地）｜飞书图文版 P012

> 讲义文字（节选）：CS329Z: Engineering AI Agents Motivation The open tension: is less more, or is more more? Less is more LIMI: 78 hand-curated trajectories  beat 10,000. More is more Orchard: at scale, data size  matters more than how you pick it. vs Section 4 looks at when each one holds.

**出现 1 · 13:06–13:16**（置信距离 7）

- **本页讲解**：[13:05] Cool, okay, all right. [13:06] So we're like almost done with motivation. [13:09] Last but not least at the very end, [13:11] we'll kind of talk about this like [13:12] is more always better kind of thing. [13:14] So if folks have taken like the 336
- **页前语境**：（无）
- **页后语境**：[13:19] 336 or 224N or some of the language model NLP papers, [13:26] maybe one that's come up before [13:27] when you guys talked about instruction following [13:31] and fine tuning is the first popular use case [13:35] of SFT models on trajectories was for dialogue.

**出现 2 · 13:44–14:20**（置信距离 5）

- **本页讲解**：[13:43] which is like less is more. [13:45] And so this is like a paper from, I think like the UW folks [13:50] where they showed like, oh, you don't actually need [13:53] to sort of take the whole, you know, wild chat [13:55] or some open source dialogue data set [13:59] and train the model on all of them [14:01] to get the best form of instruction tuning. [14:03] If you're very careful with your data selection, [14:06] then you only need like a thousand trajectories [14:11] to compete with the performance of like training on 10,000. [14:15] So we'll kind of see this repeated [14:18] within the regime of agents. …（另有 1 句）
- **页前语境**：[13:26] maybe one that's come up before [13:27] when you guys talked about instruction following [13:31] and fine tuning is the first popular use case [13:35] of SFT models on trajectories was for dialogue. [13:39] And one of the papers that came out then [13:41] that was very popular was called Lima,
- **页后语境**：[14:23] if anybody has any. [14:25] Great, okay, all right, [14:26] so which tasks are worth training on, right? [14:28] So we're gonna, as usual with these lectures, [14:31] we're gonna go through like a series of papers [14:33] that kind of breaks it down one by one.

### P13 — Which tasks are worth training on?

页面图：`slides/p013.png`（本地）｜飞书图文版 P013

> 讲义文字（节选）：CS329Z: Engineering AI Agents Which tasks are worth training on?

**出现 1 · 74:52–74:58**（置信距离 8）

- **本页讲解**：（无）
- **页前语境**：[74:25] like you know environments will show up again but there we'll talk sort of like a lot more about [74:32] kind of like different kinds of aging capabilities like you know like what people have sort of [74:38] evaluated models on and you know you'll probably see how like data impacts you know those kinds [74:44] of evals properly and the two are pretty synergistic better evals inform better data [74:48] the model becomes more capable we need harder evals.
- **页后语境**：（无）

### P14 — Which tasks are worth training on?

页面图：`slides/p014.png`（本地）｜飞书图文版 P014

> 讲义文字（节选）：CS329Z: Engineering AI Agents Which tasks are worth training on? Let’s use the mental model of thinking of the task selection process as a loop! 1 Filter out broken  or unreliable tasks SWE-bench Veriﬁed 2 Check task validity  by running them APIGen, CodeMidas 3 Keep tasks LM  sometimes solves DAPO,

**出现 1 · 14:34–15:00**（置信距离 8）

- **本页讲解**：[14:33] that kind of breaks it down one by one. [14:34] And so this is like a high level overview. [14:37] We'll start with sweetbench verified. [14:39] We'll go into API gen, which is kind of more related [14:42] to web agents, code minus is code. [14:45] So underneath the hood, we're again, [14:47] gonna be doing this nice little dance [14:49] between sometimes we're talking about coding agents, [14:52] sometimes we're talking about web, talking about Kua. [14:55] So just make sure you're aware of what it is, [14:58] but then sort of the higher level takeaways are bigger than.
- **页前语境**：[14:20] Cool, okay, all right, I'll stop briefly for questions [14:23] if anybody has any. [14:25] Great, okay, all right, [14:26] so which tasks are worth training on, right? [14:28] So we're gonna, as usual with these lectures, [14:31] we're gonna go through like a series of papers
- **页后语境**：（无）

### P15 — SWE-bench Veriﬁed · In sklearn-14520, the test requires an exact d

页面图：`slides/p015.png`（本地）｜飞书图文版 P015

> 讲义文字（节选）：CS329Z: Engineering AI Agents SWE-bench Veriﬁed In sklearn-14520, the test requires an exact deprecation message that was only  decided in PR discussion the agent never sees. Source: OpenAI, Introducing SWE-bench Veriﬁed (2024) Copy param ignored in TfidfVectorizer I was playing with vectorizers and

**出现 1 · 15:00–15:38**（置信距离 5）

- **本页讲解**：[14:58] but then sort of the higher level takeaways are bigger than. [15:00] that, right? So starting with sweet bench verified, we talked [15:03] about this kind of so last time we kind of talked about more of [15:06] the reward hacking, which is more related to like, the [15:09] environments not being sort of properly sanitized of like [15:14] potential loopholes was sweet bench verified. So for context, [15:18] like sweet bench came out in like, September 2023. And then [15:25] once, you know, the cognition and Devon folks took a look at [15:28] it and it became more popular and adopted as a benchmark what the open AI folks did in May 2024 [15:37] was they took a bunch of like the preparedness team and this is like Madri, Alexander Madri
- **页前语境**：（无）
- **页后语境**：[15:42] from MIT, they took a quick look at all of the 2,294 suite bench tasks and they said like okay [15:49] we're our GPT 4.0 model with like suite agent as a harness is already pushing like 15, 16, 17 percent. [15:58] This looks great, but, you know, the Sweet Bench folks,

### P16 — SWE-bench Veriﬁed · 93 Python developers annotated 1,699 random SW

页面图：`slides/p016.png`（本地）｜飞书图文版 P016

> 讲义文字（节选）：CS329Z: Engineering AI Agents SWE-bench Veriﬁed 93 Python developers annotated 1,699 random SWE-bench samples. Each sample  was labeled by 3 annotators, keeping the highest-severity label. Source: OpenAI, Introducing SWE-bench Veriﬁed (2024)

**出现 1 · 17:26–17:58**（置信距离 5）

- **本页讲解**：[17:22] All right, so they did like a much larger survey and as with a lot of things and how they start, [17:28] they use a lot of human annotators. So 93 Python developers, they actually found some people who [17:35] were maintainers of the sweet bench repos. So of the 12 repos there. And they didn't annotate the [17:41] full 2,294 because, you know, people are expensive. But so they annotated like 1700 of them. And they [17:50] ask these questions and sorry again this is maybe a little bit hard to see but [17:54] I'll just say there's like two key ones are the tasks well specified so like
- **页前语境**：[17:03] it's going to then potentially generate an error message. [17:07] But if it's completely different [17:08] or if it even just kind of writes the same thing [17:11] but misses a period, this unit test is not gonna pass. [17:14] And that sort of in a very conceptual sense [17:17] is not a good verifier, right? [17:19] Does this make sense to people? [17:20] Cool, okay.
- **页后语境**：[17:58] basically human [18:00] take a look at this GitHub issue text and tell me is it clear of what's required or you know it's [18:06] kind of clear but maybe there's some things that like you know would be helpful context is a little [18:12] bit of this gray area like okay you could get away with this information but it's still probably [18:16] good to include there and then the most extreme case is just like I don't know what the heck this

**出现 2 · 18:28–18:42**（置信距离 6）

- **本页讲解**：[18:26] So that's one of the checks, the other one is sort of the valid evaluation criteria. So maybe a [18:32] little bit redundant, but this is sort of in concrete form talking about this kind of problem [18:37] statement verification alignment. And then they have the annotators each annotate three of the
- **页前语境**：[18:06] kind of clear but maybe there's some things that like you know would be helpful context is a little [18:12] bit of this gray area like okay you could get away with this information but it's still probably [18:16] good to include there and then the most extreme case is just like I don't know what the heck this [18:21] issue is talking about with respect to sort of the verification and the reference solution right
- **页后语境**：（无）

### P17 — SWE-bench Veriﬁed · 38.3% ﬂagged for underspeciﬁed problem stateme

页面图：`slides/p017.png`（本地）｜飞书图文版 P017

> 讲义文字（节选）：CS329Z: Engineering AI Agents SWE-bench Veriﬁed 38.3% ﬂagged for underspeciﬁed problem statements, 61.1% for unfair unit tests;  68.3% ﬁltered out overall. Source: OpenAI, Introducing SWE-bench Veriﬁed (2024)

**出现 1 · 18:42–19:44**（置信距离 4）

- **本页讲解**：[18:37] statement verification alignment. And then they have the annotators each annotate three of the [18:46] tasks each on for each question, they have some sort of combinatorial matching, do some agreement [18:51] scores, fleece, capital, whatever. The main takeaway is that then they answer each of these [18:56] questions right so is a problem statement under specified out of the 1700 that they annotated [19:04] as you can see the hope would be that like you know if it's a well-formed data set it's a hundred [19:08] percent here but it's not right so like about maybe like a quarter of the 1700 uh we're deemed [19:17] to be sort of like yeah this is fully specified a model could do this you have a lot more sort of [19:22] missing gaps and information. And then sort of you have some extreme cases. Same deal goes with the [19:28] do unit test filter out valid solutions. That's just making sure your verification is reliable. [19:33] Three basically implies that the verification that was derived from sort of something in the [19:38] wild might admit a solution that is totally just off, you know. So I think generally these
- **页前语境**：（无）
- **页后语境**：[19:46] takeaways are really good and sort of this message is great. I think another layer to this that's [19:53] worth thinking about is also just sort of like maybe observing the fact that like a lot of

**出现 2 · 19:56–20:04**（置信距离 4）

- **本页讲解**：[19:53] worth thinking about is also just sort of like maybe observing the fact that like a lot of [19:59] this quality annotation can be quite subjective, right? Like the way this score is derived is
- **页前语境**：[19:38] wild might admit a solution that is totally just off, you know. So I think generally these [19:46] takeaways are really good and sort of this message is great. I think another layer to this that's
- **页后语境**：[20:05] that out of the three annotators assigned that question for that one problem, the score is [20:11] is derived as sort of like a max like out of the three annotators if any one [20:16] of them like said for this task that the problem statement could be under [20:20] specified then it's a 2 so for that particular problem you could imagine the

**出现 3 · 19:59–20:25**（文本对齐）

- **本页讲解**：[19:53] worth thinking about is also just sort of like maybe observing the fact that like a lot of [19:59] this quality annotation can be quite subjective, right? Like the way this score is derived is [20:05] that out of the three annotators assigned that question for that one problem, the score is [20:11] is derived as sort of like a max like out of the three annotators if any one [20:16] of them like said for this task that the problem statement could be under [20:20] specified then it's a 2 so for that particular problem you could imagine the [20:25] annotations would look like 2 0 0 but it's still given 2 now in this case it
- **页前语境**：[19:38] wild might admit a solution that is totally just off, you know. So I think generally these [19:46] takeaways are really good and sort of this message is great. I think another layer to this that's
- **页后语境**：[20:29] kind of makes sense because you want your evals to be very rigorous you know [20:33] you want want to make sure like you're only getting the best tasks but you [20:37] know in a regime where maybe you want to also optimize for more task [20:40] collection you know something that this sort of subliminally communicates I [20:44] think is just sort of like the potential subjectivity of filtering for quality

### P18 — SWE-bench Veriﬁed · Broken tasks hide real ability. In training, t

页面图：`slides/p018.png`（本地）｜飞书图文版 P018

> 讲义文字（节选）：CS329Z: Engineering AI Agents SWE-bench Veriﬁed Broken tasks hide real ability. In training, they give wrong rewards. 16% GPT-4o on original SWE-bench 33.2% GPT-4o on SWE-bench Veriﬁed Source: OpenAI, Introducing SWE-bench Veriﬁed (2024)

**出现 1 · 21:16–21:38**（置信距离 7）

- **本页讲解**：[21:16] Let's move on to the next thing. [21:17] So basically, after they do this filtering, [21:21] 2,294 suite bench problems, [21:24] you filter out all of the bad ones. [21:26] Suite bench verified is a curated set of 500 tasks. [21:30] that's the one that everybody used for two to three years. [21:33] And for GPT-40, the performance went up. [21:36] So, you know, on ballot,
- **页前语境**：[20:54] about how to sort of like empirically validate that you know you're sort of [20:59] more subjective things like [21:00] For example, if you had a quality filter around code style [21:04] or something like that, that there's sort of like, [21:07] it's not that sort of the quality filter [21:09] has to be correct and universal, [21:10] but more that you can enforce it reliably, right? [21:13] Okay, cool. [21:14] We spent a lot of time on suite bench verified.
- **页后语境**：[21:39] I mean, I guess there's a little bit [21:40] of a marketing incentive here, [21:41] but I think we can trust the takeaway that like, you know, [21:45] it's because that like the task pool [21:47] is definitely much more reliable, right? [21:49] So a quick excerpt is now with this kind of, [21:52] you know, the diagrams are a little complicated, [21:53] we'll break it down,

### P19 — APIGen

页面图：`slides/p019.png`（本地）｜飞书图文版 P019

> 讲义文字（节选）：CS329Z: Engineering AI Agents APIGen Human review doesn’t scale, so APIGen automates it: a format check, an execution  check, then an LLM judging whether results match the query’s intent. Source: Liu et al., APIGen (2024)

**出现 1 · 21:54–22:38**（置信距离 5）

- **本页讲解**：[21:53] we'll break it down, [21:55] but immediately kind of the research community's reaction [21:58] to this was, OK, well, you use human annotators. [22:01] We don't have human annotators. [22:02] Let's see if models can do this, right? [22:04] So the setting here is that in 2024, [22:07] people are still kind of talking about function calling [22:09] and tool calling. [22:10] And I think it's just pretty, you know, [22:12] we don't have special names for it now. [22:14] It's just kind of called like an agent that [22:16] can do tool calling now. …（另有 8 句）
- **页前语境**：[21:36] So, you know, on ballot, [21:39] I mean, I guess there's a little bit [21:40] of a marketing incentive here, [21:41] but I think we can trust the takeaway that like, you know, [21:45] it's because that like the task pool [21:47] is definitely much more reliable, right? [21:49] So a quick excerpt is now with this kind of, [21:52] you know, the diagrams are a little complicated,
- **页后语境**：[22:40] Google Developer SDK, Capital One API, [22:44] like you have like a bunch of these, right? [22:46] And then using sort of like, you know, [22:48] you have a prompt library that's kind of like serving [22:51] as like a cache of seeds, you know, [22:54] where like given this seed and this API, [22:57] you know, use a language model to kind of come up

**出现 2 · 24:10–24:18**（置信距离 6）

- **本页讲解**：[24:09] And then semantic checker, [24:11] this is sort of tends to be with these papers [24:14] is kind of like more amorphous thing where they're, [24:16] this is kind of where the quality stuff is baked in.
- **页前语境**：[23:46] and the observations associated with those actions [23:50] are actually reproducible and deterministic. [23:53] So you want to kind of get rid of randomness. [23:55] You want to get rid of the possibility that like, you know, [23:58] the model's like learning this behavior, but because [24:00] because of the trajectory or the environment or both, [24:03] that like when the model actually attempts [24:05] to rerun those actions in the environment, [24:07] it's not seeing the same things, right?
- **页后语境**：[24:18] Is it targeting tasks that we care about? [24:22] Is sort of like the spread of trajectory is very diverse. [24:26] When with a language model, like for these tool calls, [24:30] are we actually getting interesting actions? [24:32] Are there a lot of sort of cascading errors in them, right? [24:35] And so, you know, there's more filtering here. [24:37] So TLDR for API Gen, now, you know,

### P20 — CodeMidas · CodeMidas builds coding

页面图：`slides/p020.png`（本地）｜飞书图文版 P020

> 讲义文字（节选）：CS329Z: Engineering AI Agents CodeMidas CodeMidas builds coding  RL environments from  source code alone: no  issues, PRs, commits, or  existing tests. From MiMo model team. Source: Ye et al., CodeMidas (2026)

**出现 1 · 24:54–25:26**（置信距离 4）

- **本页讲解**：[24:52] Code Midas does this for coding, [24:56] for coding agents and a lot of coding environments [24:59] and trajectories, in this class, [25:02] you'll see a lot of papers that kind of come [25:04] from organizations as opposed to kind of before [25:06] with like sort of more academic research groups. [25:09] The main thing being like these papers [25:11] eventually create a lot of environments [25:14] and they train really, really big models. [25:16] So this is from like the Xiaomi Mimo team, [25:18] one of the open source models in China. [25:22] And then as part of that contribution, …（另有 1 句）
- **页前语境**：[24:32] Are there a lot of sort of cascading errors in them, right? [24:35] And so, you know, there's more filtering here. [24:37] So TLDR for API Gen, now, you know, [24:42] we kind of know what quality checking means [24:44] and we're gonna sort of operationalize this, [24:46] like, you know, with language models [24:48] and with these pipelines. [24:49] No need for human reviewers, [24:50] we're just gonna codify everything.
- **页后语境**：[25:28] they talk more about what their automatic filtering pipeline [25:32] looks like. [25:33] So we just talked about web stuff. [25:36] Now we're going to talk about these more concrete filtering [25:39] steps for coding tasks. [25:41] So this is just to show you that the OpenAI side-by-side

### P21 — CodeMidas · Tests should accept any correct solution.

页面图：`slides/p021.png`（本地）｜飞书图文版 P021

> 讲义文字（节选）：CS329Z: Engineering AI Agents CodeMidas Tests should accept any correct solution. Source: Ye et al., CodeMidas (2026) Too strict: sklearn-14520 CodeMidas: only what the task states msg = ("'copy' param is unused and has"        " been deprecated since version"        " 0.22. Backward compatibility f

**出现 1 · 25:42–25:58**（置信距离 5）

- **本页讲解**：[25:41] So this is just to show you that the OpenAI side-by-side [25:46] filtering finding has made its way into Code Midas. [25:49] And now they have automatic ways to do this. [25:52] So automatic usually means you usually [25:55] have some sort of heuristic. [25:57] So oftentimes one thing that a lot of these pipelines did
- **页前语境**：[25:23] given this sort of large treasure chest of tasks, [25:28] they talk more about what their automatic filtering pipeline [25:32] looks like. [25:33] So we just talked about web stuff. [25:36] Now we're going to talk about these more concrete filtering [25:39] steps for coding tasks.
- **页后语境**：[26:01] was to look for exception handling in the tests [26:05] to see if sort of there are any hard coded messages. [26:08] And that's sort of an easy thing [26:10] that you would then sort of tweak the problem statement [26:12] a little bit to make sure it's explicit, [26:14] or you might filter out those kinds of tasks. [26:18] So that's one thing.

### P22 — CodeMidas · Each task runs in six fresh containers.

页面图：`slides/p022.png`（本地）｜飞书图文版 P022

> 讲义文字（节选）：CS329Z: Engineering AI Agents CodeMidas Each task runs in six fresh containers. Starting code × 2 Reference solution × 4 Must fail Must fail Must pass Must pass Must pass Must pass A task is kept only if all six runs come out as expected. Source: Ye et al., CodeMidas (2026)

**出现 1 · 27:26–27:40**（置信距离 2）

- **本页讲解**：[27:24] a lot of these flakiness issues. So you run the reference solution four times and you keep [27:29] the tests that pass reliably and this is very empirical. You know maybe you run it a fifth time [27:34] and something else flakes out but you know you just do it enough until you have reasonable [27:38] confidence. Another thing is you also want to make sure that the task is not arbitrarily easy
- **页前语境**：[27:05] So this isn't great. You can imagine for code, there's like a lot of reasons for this. [27:09] Maybe there's like some underlying sort of race condition that's happening. [27:13] Maybe it's just because of the way the output is captured, like in PyTest you can run things in [27:18] parallel. When you get into parallel regime, you know, that's sort of a breeding ground for
- **页后语境**：[27:45] right so depending on what this means with respect to the you know the the ask of the task [27:52] you can maybe take like the starter code or sort of like the initial environment run it against [27:58] your verification and see that like the starting state of the task doesn't pass. So conceptually

### P23 — CodeMidas · After rollouts, three more ﬁlters.

页面图：`slides/p023.png`（本地）｜飞书图文版 P023

> 讲义文字（节选）：CS329Z: Engineering AI Agents CodeMidas After rollouts, three more ﬁlters. Source: Ye et al., CodeMidas (2026) Candidate task Kept task Leakage probe Drop if adversarial  rollouts ﬁnd the  solution leaks Verdict review Drop if a reviewer  ﬁnds a wrong  veriﬁer verdict Outcome ﬁlter Drop if every  at

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents CodeMidas After rollouts, three more ﬁlters. Source: Ye et al., CodeMidas (2026) Candidate task Kept task Leakage probe Drop if adversarial  rollouts 

### P24 — CodeMidas · Even the ﬁltered 3k subset beats the unﬁltered

页面图：`slides/p024.png`（本地）｜飞书图文版 P024

> 讲义文字（节选）：CS329Z: Engineering AI Agents CodeMidas Even the ﬁltered 3k subset beats the unﬁltered 8k sample on all three evaluations.  Full 5k beats 8k by 0.59 / 4.59 / 4.49 points (SWE-bench Pro / DeepSWE / Internal). Source: Ye et al., CodeMidas (2026)

**出现 1 · 29:18–29:32**（置信距离 7）

- **本页讲解**：[29:16] Cool okay and then what they show here is obviously if you do all this excellent [29:21] excellent cleanup then you'll get better performance right and I think the main [29:26] thing that's worth paying attention to that is going to be a theme in the [29:29] papers that we look at next is that by carefully selecting your trajectories
- **页前语境**：[28:56] to make sure that you know they can just catch reward hacking as fast as possible. [29:00] The verdict stuff is related right like make sure the verification is good [29:04] and then sort of you have your outcome filter which is like the previous slide. [29:08] Once it passes those things this is satisfying their definition of what constitutes a valid task.
- **页后语境**：[29:35] slash environments and training on those your post trained model will [29:40] out-compete another checkpoint trained on way more tasks or way more [29:45] trajectories so a simpler interpretation is just on the x-axis in this case [29:50] this is the number of, I wanna say, tasks trained on, right?

**出现 2 · 29:58–30:16**（置信距离 7）

- **本页讲解**：[29:56] And then you have 1K, 3K, 5K. [30:00] And high quality means that, yeah, we filtered it, [30:03] we filtered out. [30:04] And then usually if it's like, [30:06] you had like 6K high quality task total [30:08] for these kind of scaling law things [30:11] with respect to number of trajectories [30:13] and environments trained on, [30:14] it would just do a random sample, all right? [30:16] So 1K, 3K, 5K, 5K, oh my goodness,
- **页前语境**：[29:35] slash environments and training on those your post trained model will [29:40] out-compete another checkpoint trained on way more tasks or way more [29:45] trajectories so a simpler interpretation is just on the x-axis in this case [29:50] this is the number of, I wanna say, tasks trained on, right?
- **页后语境**：[30:20] it's 3,000 tasks less than training sort of on all 8K [30:25] and you get better performance. [30:27] And they show this across a suite of benchmarks, [30:31] as you usually wanna do to show that things generalize. [30:35] Cool, okay, all right.

### P25 — DAPO · If every rollout in a group gets the same rewa

页面图：`slides/p025.png`（本地）｜飞书图文版 P025

> 讲义文字（节选）：CS329Z: Engineering AI Agents DAPO If every rollout in a group gets the same reward, RL learns nothing. Source: Yu et al., DAPO (2025) advantage  =  (reward − group mean) / group std Mixed rewards 1 0 1 1 0 0 1 0 → learns All correct 1 1 1 1 1 1 1 1 → no gradient One prompt, 8 rollouts. Filled = rew

**出现 1 · 30:44–31:08**（置信距离 6）

- **本页讲解**：[30:43] Now we're gonna talk about, okay, [30:45] just because it's valid, [30:47] what do we actually train on in the first place? [30:50] So this is getting into the regime of learnable. [30:53] So I think we've talked about this before, [30:55] but just as like a quick reminder, [30:57] we'll revisit at a very, very, very conceptual, [31:00] non-mathematical, non-formal level [31:03] of like how does RL training work, right? [31:06] So the simple way you can think of it is you have a task
- **页前语境**：[30:20] it's 3,000 tasks less than training sort of on all 8K [30:25] and you get better performance. [30:27] And they show this across a suite of benchmarks, [30:31] as you usually wanna do to show that things generalize. [30:35] Cool, okay, all right. [30:36] And then moving on a little bit. [30:38] So we talked a bit sort of about [30:40] what makes a task valid, right?
- **页后语境**：[31:10] and you do multiple rollouts of your model [31:18] and training on these tasks. [31:20] Now, what makes this task worthwhile [31:23] in terms of producing learning signal [31:25] is this phenomenon where the model solves more than one,

**出现 2 · 32:18–32:26**（置信距离 6）

- **本页讲解**：[32:17] So hopefully this is okay, like this is fairly important [32:20] to make sure you're up to speed with, [32:22] but let me know if you have questions. [32:24] But that's all this is illustrating.
- **页前语境**：[31:55] okay, basically, if I have this sort of uneven spread [32:00] of like, sometimes I succeed, and sometimes I fail, [32:03] then I can actually calculate [32:04] a meaningful gradient update for a minute [32:06] by biasing the model towards the trajectories [32:09] where it succeeded and biasing them away [32:12] from the trajectories or the rollouts [32:14] or the model failed or didn't achieve the outcome, right?
- **页后语境**：（无）

### P26 — DAPO · It gets worse: as the model improves, more pro

页面图：`slides/p026.png`（本地）｜飞书图文版 P026

> 讲义文字（节选）：CS329Z: Engineering AI Agents DAPO It gets worse: as the model improves, more prompts become all-correct. Source: Yu et al., DAPO (2025) What the y-axis counts 1 1 1 1 1 1 1 1 accuracy 1: every rollout correct These prompts give zero gradient  (previous slide). As their share rises,  each batch carr

**出现 1 · 32:26–32:40**（置信距离 4）

- **本页讲解**：[32:24] But that's all this is illustrating. [32:27] Now, what happens though is that, [32:29] assuming that this is the case, [32:31] the model is like a moving target, right? [32:33] It's not like, okay, I have 10,000 tasks [32:36] and I just sort of pick 1K and then I train on them. [32:40] It's possible that in your 10K of tasks
- **页前语境**：（无）
- **页后语境**：[32:43] where conceptually if you think like, [32:45] okay, I have sort of this histogram [32:47] where the leftmost of the distribution [32:49] represents tasks that are too easy. [32:51] And the rightmost represents tasks [32:53] that are too difficult for a model. [32:55] This distribution is fingers crossed [32:57] if you're doing it right, [32:58] gradually shifting like.

**出现 2 · 33:32–34:00**（置信距离 4）

- **本页讲解**：[33:31] So all this training diagram is just showing [33:34] is like a typical sort of like RL training loss [33:38] or empirical performance curve, whatever you wanna call it. [33:43] And all it's just saying is that early on [33:45] the distribution of tasks that you train here [33:47] it's probably gonna be way too easy for them [33:49] by this point, right? [33:50] The model goes from solving the task [33:52] one out of every eight rollouts [33:54] to seven or eight times out of every eight rollouts, right? [33:58] So how do you actually deal with that? [34:00] Pretty simple solution, as with a lot of things, right?
- **页前语境**：[33:10] As I pick an appropriate set of learnable tasks [33:13] that I train my model on, [33:14] the models get gonna get better and better and better. [33:17] It's gonna saturate those tasks once it's learned it. [33:20] And then tasks that were too difficult for the model [33:23] like a hundred steps ago or 10 steps ago [33:27] are now within reach. [33:30] So hopefully that makes sense, right?
- **页后语境**：（无）

### P27 — DAPO · Fix: keep sampling until the batch is full of 

页面图：`slides/p027.png`（本地）｜飞书图文版 P027

> 讲义文字（节选）：CS329Z: Engineering AI Agents DAPO Fix: keep sampling until the batch is full of prompts with mixed rewards. Source: Yu et al., DAPO (2025) Keep 1 0 1 1 0 0 1 0 Drop: all correct or all wrong 1 1 1 1 1 1 1 1 0 0 0 0 0 0 0 0 Same accuracy in fewer steps, even though each step samples more.

**出现 1 · 34:00–34:14**（置信距离 4）

- **本页讲解**：[34:00] Pretty simple solution, as with a lot of things, right? [34:02] So you basically just, [34:06] I guess like independent of the Doppler paper, [34:08] at a high level, you're going to recreate the tasks [34:11] every so, you know, end steps in your RL checkpoint, right? [34:14] I have a pool of 10,000.
- **页前语境**：（无）
- **页后语境**：[34:16] Let's just say like with the initial checkpoint, [34:19] I do rollouts on all 10,000, you know, [34:21] five rollouts each, and I find that 8,000 of them, [34:24] the model's getting zero on. [34:26] Great, okay. [34:27] and then out of the remaining 2,000, [34:29] let's just say 500, [34:30] the model's already getting eight out of eight on, right? [34:33] So that's good. [34:34] I'll take the 1,500 that I have remaining.

**出现 2 · 35:10–35:26**（置信距离 5）

- **本页讲解**：[35:08] So yeah, in Dapo, [35:11] they care more about just kind of investigating [35:14] this phenomenon with respect [35:16] to how they create more difficult tasks. [35:19] They keep the set of environments fixed [35:21] and they're more just sort of iterating on the prompt [35:23] to make it like more difficult, right? [35:25] So a simple way to think about it is you have a task
- **页前语境**：[34:48] And let's just see like, you know, [34:50] which ones the model can now solve. [34:52] And usually what you'll see is that [34:55] with your task distribution, [34:58] as long as you have sort of like a nice implicit, [35:00] like a curriculum in some sense, [35:03] then there will be new tasks [35:04] that you can throw into the training mix [35:06] that the model can learn from.
- **页后语境**：[35:29] that like makes a lot of information very explicit, [35:32] maybe even gives away some of the solution, [35:35] a simple way to make that same task, [35:37] remember the task components are the problem statement, [35:39] the environment and the verification, [35:41] an easy way to make that same task a bit more difficult [35:44] and elicit more training signal [35:46] is to rewrite the problem statement such that, you know,

### P28 — LEGO-RL · Validity checks cut 36,884 candidate tasks to 

页面图：`slides/p028.png`（本地）｜飞书图文版 P028

> 讲义文字（节选）：CS329Z: Engineering AI Agents LEGO-RL Validity checks cut 36,884 candidate tasks to 21,681. Source: Du et al., LEGO-RL (2026) Candidates 36,884 Rule-based screening 22,806 Build + veriﬁer check 21,681 Diﬃculty screen (next) 2,699 About 2.5% of inspected tasks had veriﬁers that wrongly apply the refe

**出现 1 · 36:42–36:52**（置信距离 5）

- **本页讲解**：[36:42] So this is like Lego RL is a paper where they basically apply this kind of difficult filtering [36:48] to suite tasks so similar to what we talked about they do four rollouts they keep the ones
- **页前语境**：[36:22] And then after it can tackle on sweet bench, now I want to change the task distribution [36:28] be even more difficult like terminal bench one things and then two things and then maybe [36:33] you have the model train on deep suite or whatever and so this curriculum in theory [36:37] is something that if you set it up right maybe you don't even need a person to intervene on.
- **页后语境**：[36:55] that are kind of in this Goldilocks regime and then they show that sort of like you know with

### P29 — LEGO-RL · Keep tasks the model solves 1–3 times out of 4

页面图：`slides/p029.png`（本地）｜飞书图文版 P029

> 讲义文字（节选）：CS329Z: Engineering AI Agents LEGO-RL Keep tasks the model solves 1–3 times out of 4 tries. Times solved out of 4 tries 0 / 4 never solved 1 / 4 keep 2 / 4 keep 3 / 4 keep 4 / 4 always solved Final training set: 2,699 tasks. Source: Du et al., LEGO-RL (2026)

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents LEGO-RL Keep tasks the model solves 1–3 times out of 4 tries. Times solved out of 4 tries 0 / 4 never solved 1 / 4 keep 2 / 4 keep 3 / 4 keep 4 / 4 al

### P30 — LEGO-RL · Without the screen, training improves on neith

页面图：`slides/p030.png`（本地）｜飞书图文版 P030

> 讲义文字（节选）：CS329Z: Engineering AI Agents LEGO-RL Without the screen, training improves on neither measure. In the unscreened pool, 72.7% of tasks are never solved and 13.4% are always solved. Source: Du et al., LEGO-RL (2026)

**出现 1 · 36:56–37:28**（置信距离 3）

- **本页讲解**：[36:55] that are kind of in this Goldilocks regime and then they show that sort of like you know with [37:01] each training step like I guess like training reward is training reward validation is kind [37:06] of the holdout that they show that their rewards climb a bit usually with their these RL curves [37:11] like it's not as like nice and beautiful and clean as like the loss curves during pre-training [37:17] these look kind of jagged but you know just if you're not convinced and just look at where the [37:21] the thing starts and it went from like 0.4 something to like 0.5 something, right? [37:28] Now, something that's kind of interesting on the curve on the right hand is to also
- **页前语境**：[36:48] to suite tasks so similar to what we talked about they do four rollouts they keep the ones
- **页后语境**：[37:32] just show that they do this ablation where they train the model on different subsets [37:39] of tasks depending on how many rollouts the model succeeded on, right? [37:45] So what they're trying to illustrate here is what is sort of what is the difference

### P31 — LEGO-RL · As the policy improves, the task pool goes sta

页面图：`slides/p031.png`（本地）｜飞书图文版 P031

> 讲义文字（节选）：CS329Z: Engineering AI Agents LEGO-RL As the policy improves, the task pool goes stale. Must refresh over time. Under OpenHands SDK, zero-variation groups rise from 44.7% to 51.4%. Source: Du et al., LEGO-RL (2026)

**出现 1 · 38:44–39:18**（置信距离 5）

- **本页讲解**：[38:44] as your policy improves, [38:46] like we kind of talked about that mental distribution [38:48] of like given a thousand tasks, which ones are too easy, [38:51] which ones are too hard, [38:53] it's gonna gradually shift from like [38:55] mostly being too hard, [38:56] a little by little by little [38:58] towards like most things are starting to get easier. [39:00] easier. So I mean that's in the ideal sense like as long as you've kind of [39:04] like properly harnessed or RL training then you know it should pan out this [39:09] way. And then the graph on the left and the right is just to show that they do [39:13] it with like two different harnesses and it like holds between those two …（另有 1 句）
- **页前语境**：[38:22] condition on sort of different assumptions there. [38:25] I think in this class, we won't make a blanket conclusion [38:28] because I think the verdict is still out for sort of, [38:30] is it better to train on tasks that are relatively harder, [38:34] relatively easier within that larger distribution? [38:38] Cool, okay, and then last but not least, [38:41] we're kind of hammering this home. [38:42] They also just kind of show like, yeah,
- **页后语境**：（无）

### P32 — WebRL · Online RL for web agents faces three problems.

页面图：`slides/p032.png`（本地）｜飞书图文版 P032

> 讲义文字（节选）：CS329Z: Engineering AI Agents WebRL Online RL for web agents faces three problems. 1 Scarce training tasks 2 Sparse feedback 3 Policy distribution drift Source: Qi et al., WebRL (ICLR 2025)

**出现 1 · 39:18–39:48**（置信距离 7）

- **本页讲解**：[39:17] harnesses. Cool okay all right and then web RL again is quite similar. We do [39:25] this again with web agents that the main thing like now that we're kind of in the [39:31] part of the sector where we're revisiting like oh the task distribution [39:34] is shifting we're gonna sort of calibrate the tasks for the model the [39:38] main thing that's different between these papers again is like the domain [39:41] actually matters in terms of sort of what the tasks look like and what does [39:45] it mean to actually shift the difficulty of these tasks right so all
- **页前语境**：（无）
- **页后语境**：（无）

### P33 — WebRL · A self-evolving curriculum generates new tasks

页面图：`slides/p033.png`（本地）｜飞书图文版 P033

> 讲义文字（节选）：CS329Z: Engineering AI Agents WebRL A self-evolving curriculum generates new tasks from unsuccessful attempts, plus an  outcome-supervised reward model. Source: Qi et al., WebRL (ICLR 2025)

**出现 1 · 39:48–40:24**（置信距离 2）

- **本页讲解**：[39:45] it mean to actually shift the difficulty of these tasks right so all [39:49] this is showing is that now they also have generally at a high level it's [39:53] It's this kind of very similar like self-evolving curriculum. [39:57] Self-evolving curriculum is just this fancy word for like we said. [40:00] If you have 10,000 tasks, you take a chunk of 1,000, you check in after a couple steps [40:08] of like, hey, are the ones that weren't solvable now potentially solvable some percentage of [40:14] the time? [40:15] And then you put those into the training basket, the set of tasks that you train [40:19] on as well. [40:20] That's all sort of self-evolving means here. [40:23] Something that kind of varies a little bit
- **页前语境**：（无）
- **页后语境**：[40:26] in terms of sort of where these tasks come from [40:30] is that early on, the task pool was something [40:33] that was kind of kept fixed, [40:35] like we were talking about 10,000 fixed tasks. [40:39] You can imagine kind of like a more complicated setup [40:42] where if you don't have a task pool

### P34 — WebRL · WebRL takes Llama-3.1-8B from 4.8% to 42.4% on

页面图：`slides/p034.png`（本地）｜飞书图文版 P034

> 讲义文字（节选）：CS329Z: Engineering AI Agents WebRL WebRL takes Llama-3.1-8B from 4.8% to 42.4% on WebArena-Lite. The 70B model reaches 47.3%. Source: Qi et al., WebRL (ICLR 2025) Llama-3.1-8B success rate on WebArena-Lite 4.8% 42.4%

**出现 1 · 41:02–41:32**（置信距离 4）

- **本页讲解**：[41:01] Cool, and then the big finding here is that [41:05] for web arena, like web arena in 2024 [41:08] was kind of the equivalent of like, I don't know, [41:11] terminal bench 4.0 or program bench or sweet sweep [41:16] were some of these really hard coding benchmarks today. [41:19] Like, you know, Webarino is really, really difficult. [41:22] They took a llama 3.1 AP model, [41:25] they put it through this self-evolving curriculum [41:27] and they get like a big gain in performance [41:30] on the benchmark. [41:30] So, and this is like typically the formula.
- **页前语境**：[40:42] where if you don't have a task pool [40:45] that's already sort of fixed and static, [40:47] you make a model in sort of a separate RL phase [40:51] come up with RL tasks that are too difficult, right? [40:54] So this, I believe is something that a web RL [40:58] at least partially looks into in their paper.
- **页后语境**：[41:32] Last time we talked about it from like, [41:35] hey, you know, like we make a bunch of trajectories, [41:37] we filter them, we train the model on them, [41:40] we get performance gains. [41:41] This time the narrative is pretty similar, [41:43] but it's more just like on top of that [41:45] we have this extra layer of we took a bunch of trajectories [41:48] or tasks, we filtered them, and we show that [41:50] on the downstream evaluation, the performance is better.

**出现 2 · 45:42–46:06**（置信距离 4）

- **本页讲解**：[45:40] So in the before Web RL, [45:43] what are they like basically doing RL [45:46] on like they have some data set, [45:49] which is like maybe they were learning [45:51] like train set or something like that. [45:54] And then the second example where they showed [45:56] huge improvement is they have like an LLM that like generates new tasks. Yeah. Exactly. Yeah. [46:05] I think I'll just use your oh so uh like I guess I've been uh uh recommend I should repeat the
- **页前语境**：[45:20] I think like, it's a really, really good question. [45:22] The TLDR to it is like, [45:24] maybe it just matters only as much as like, [45:27] you think it matters, you know, so it just, [45:28] And concretely that would refer to like whatever [45:31] the downstream objective is, yeah. [45:33] Cool, good question, yeah. [45:34] Any other ones? [45:36] Cool, yeah. [45:37] I'm in the previous slide where you talked about Web RL.
- **页后语境**：[46:11] question for the online folks. Yeah the question was just kind of like oh just confirming like for [46:15] this like is the way that it works is that like you had a checkpoint um you have sort of like [46:19] web arena and then like the tasks are kind of like sort of you know inspired to be web [46:25] arena-esque that the model is generating in this kind of big RL loop, right? So the confirmations,

### P35 — Which trajectories are worth imitating?

页面图：`slides/p035.png`（本地）｜飞书图文版 P035

> 讲义文字（节选）：CS329Z: Engineering AI Agents Which trajectories are worth imitating?

**出现 1 · 49:06–49:12**（置信距离 5）

- **本页讲解**：[49:05] Okay, so now we're gonna kind of like [49:08] do the Topsy-Turvy regime [49:09] and we're gonna sort of go back to SFT.
- **页前语境**：[48:45] and then like your train set, you know, [48:47] like I think everybody's like okay with this feeling [48:50] that like, yes, the train set should be like [48:52] in distribution, but I mean, in distribution, [48:55] if that starts to mean like, you know, [48:57] inspired by this test set task, make a train set task. [48:59] That's kind of where things get hairy. [49:00] That's a great point. [49:02] Thanks for making that. [49:04] Cool. [49:04] Okay, all right.
- **页后语境**：[49:13] As we're talking, I actually feel kind of okay [49:15] about this order because as we talked about last time, [49:18] one of the roles of SFT, [49:20] at least with respect to agentic data, [49:22] is that if you take a pre-trained model [49:25] that hasn't been trained on agentic tasks [49:28] or anything like that, it's very hard for a base model

### P36 — Which trajectories are worth imitating?

页面图：`slides/p036.png`（本地）｜飞书图文版 P036

> 讲义文字（节选）：CS329Z: Engineering AI Agents Which trajectories are worth imitating? Passing the tests ≠ a good demonstration. Passed the tests Failed the tests Some are cheats Check how the  agent got there Veriﬁcation Horizon Some are sloppy Select by process  quality SWE-Prime Labeled failures Keep them, marked

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Which trajectories are worth imitating? Passing the tests ≠ a good demonstration. Passed the tests Failed the tests Some are cheats Check how the  age

### P37 — The Veriﬁcation Horizon · Generating solutions is no longer the hard par

页面图：`slides/p037.png`（本地）｜飞书图文版 P037

> 讲义文字（节选）：CS329Z: Engineering AI Agents The Veriﬁcation Horizon Generating solutions is no longer the hard part; verifying them is. Source: Qwen Team, The Veriﬁcation Horizon (2026)

**出现 1 · 52:00–52:30**（置信距离 2）

- **本页讲解**：[52:00] Okay, cool. [52:01] So this is from like the Quen team [52:03] who has put like a lot of great papers out. [52:05] It's also an open source model [52:06] from a bunch of folks at Alibaba. [52:10] And so they're sort of whole premise [52:13] to sort of like have this like grander, [52:16] grander message beyond just like [52:18] we're making a better coding agent [52:20] is to show, is to say that like, okay, [52:22] like actually at this point, [52:23] it's not that your tasks are the problem …（另有 3 句）
- **页前语境**：[51:39] up to sort of when those papers were being published [51:42] that kind of suggests that like, [51:44] oh yeah, you should just train on trajectories [51:46] where ultimately the model received like, [51:49] or you should where like the outcome [51:51] for that particular trajectory was a success. [51:55] Said the other way, you should train on fail trajectories [51:58] where things fail as well.
- **页后语境**：[52:32] We just kind of need to like make verification [52:34] like better and better to make the underlying model [52:37] better and better. [52:38] And so they have a little diagram here [52:39] where the main thing that you can pay attention to [52:41] is like, this is a little bit, [52:44] it's an interesting diagram. [52:45] The X axis is like, hey, out of all of the [52:48] hundred task instances or like end task instances,

### P38 — The Veriﬁcation Horizon · Agents ﬁnd seven kinds of shortcuts.

页面图：`slides/p038.png`（本地）｜飞书图文版 P038

> 讲义文字（节选）：CS329Z: Engineering AI Agents The Veriﬁcation Horizon Agents ﬁnd seven kinds of shortcuts. 1. Solution-artifact retrieval 2. External ﬁx lookup 3. Harness tampering 4. Test-oracle tampering 5. Visible-test overﬁtting 6. Evaluator-aware patching 7. Git-history mining Source: Qwen Team, The Veriﬁcatio

**出现 1 · 53:08–53:34**（置信距离 1）

- **本页讲解**：[53:07] and in agreement with [53:09] is that there's these different kinds of shortcuts, right? [53:12] So before we kind of talked about verification, [53:15] I'm sorry, before we kind of talked about, [53:17] hey, Dapo and like you wanna make sure the task is valid [53:20] and then it's learnable. [53:21] Here we're taking a look at like, okay, [53:23] The problem statement and the verification are aligned. [53:27] The model is able to succeed at the task. [53:30] Now what we're inspecting is the model succeeding [53:32] at the task the right way. [53:34] So this is still again very in line
- **页前语境**：[52:48] hundred task instances or like end task instances, [52:52] like the percentage of them that are good [52:55] And ideally you wanna make your whole data set [52:58] like very, very high quality. [52:59] That's all that it's saying. [53:01] So the more interesting part [53:03] beyond sort of like the higher level things [53:05] which we're all pretty much on the same page on
- **页后语境**：[53:36] with like the reward hacking stuff [53:37] but they're just being a bit more concrete about it, right? [53:40] So we've kind of seen this in the previous lecture [53:43] with that kind of open AI blog posts [53:45] about why they don't use sweet bench verified anymore. [53:48] They had all those tabs [53:50] of like different kinds of reward hacks. [53:51] Here, they revisit these things like we talked about before.

### P39 — The Veriﬁcation Horizon · Shortcuts pay oﬀ: solution-artifact retrieval 

页面图：`slides/p039.png`（本地）｜飞书图文版 P039

> 讲义文字（节选）：CS329Z: Engineering AI Agents The Veriﬁcation Horizon Shortcuts pay oﬀ: solution-artifact retrieval is rare but eﬀective. 4.32% of trajectories use solution-artifact  retrieval 72.34% of those resolve (+12.35 points vs.  baseline) Source: Qwen Team, The Veriﬁcation Horizon (2026)

**出现 1 · 54:54–55:22**（置信距离 4）

- **本页讲解**：[54:52] So the more interesting thing I would say [54:54] is like how they go about dealing with this [54:57] and then the oblations with respect to like, [55:00] hey, if we kind of remove these bad types of tasks, [55:03] how much does performance go up? [55:06] And so I think the interesting thing here is [55:09] if you think about it, [55:10] it actually might potentially be a little bit [55:13] counterintuitive of that, like, okay, [55:15] if you remove a bunch of cheats, [55:17] then like why doesn't the model get worse at the task, [55:20] right? …（另有 1 句）
- **页前语境**：[54:31] or it just produces my own results.xml [54:35] that indicates that everything passes, right? [54:37] So this is sort of like verification tampering, [54:40] if you will, and then there's kind of other things [54:43] where it's like, hey, [54:44] you didn't actually clean up your environment. [54:46] The model can sort of like overfit on the test [54:50] that it's able to see and stuff like that.
- **页后语境**：[55:25] you want your evaluation to be clean of these issues as well. [55:30] So if you have an evaluation where you remove these cheats [55:33] and then the performance goes down, [55:34] it's generally just like a bad signal. [55:37] So the motivation of this paper is like, [55:39] hey, we assume these evals are sort of very clean, [55:42] very high quality task sets.

**出现 2 · 56:08–56:28**（置信距离 4）

- **本页讲解**：[56:07] So beyond sort of like the headline numbers on the left, [56:11] the main thing worth paying attention to [56:13] is the table on the right, [56:15] where we kind of talk about like, okay, [56:17] if you eliminate bad behaviors, [56:19] like all of those things we just covered, [56:21] you know, you'll see that like, you know, [56:23] the model performance is actually going down. [56:26] So anyway, TLDR to kind of synthesize all of this
- **页前语境**：[55:47] between the evaluation set tasks [55:49] in terms of what their environment [55:51] and sort of the task scenario looks like [55:53] is quite different from what we're producing. [55:55] And so we're gonna motivate this filtering out process [55:59] by sort of looking at this gap [56:00] and getting rid of the bad tasks [56:01] that constitute this gap of, you know, [56:03] like, you know, bad things [56:05] that you can do within this regime, right?
- **页后语境**：[56:30] in practice, it's just really important to pay attention [56:33] to these details of like making sure your eval set is clean [56:37] and then making sure your training tasks are clean [56:39] and then sort of the two kind of inform each other, [56:42] you know, so in this case, you know, [56:44] like the original models, like performance goes down [56:47] after you kind of remove these cheats.

### P40 — The Veriﬁcation Horizon · Pass rate can stay high while clean performanc

页面图：`slides/p040.png`（本地）｜飞书图文版 P040

> 讲义文字（节选）：CS329Z: Engineering AI Agents The Veriﬁcation Horizon Pass rate can stay high while clean performance drops. Source: Qwen Team, The Veriﬁcation Horizon (2026)

**出现 1 · 56:58–57:10**（置信距离 4）

- **本页讲解**：[56:59] And I'll skip over this side, but the. [57:00] just kind of do some nice training trends of like, [57:04] oh, we just show that this is the automated monitoring. [57:09] So I train for a certain number of RL steps
- **页前语境**：[56:37] and then making sure your training tasks are clean [56:39] and then sort of the two kind of inform each other, [56:42] you know, so in this case, you know, [56:44] like the original models, like performance goes down [56:47] after you kind of remove these cheats. [56:49] And so, you know, that probably suggests [56:51] that you should like make sure your evaluation [56:53] kind of respects the same cleanliness as well. [56:56] Cool, okay, all right.
- **页后语境**：[57:13] for these three benchmarks, and then this is the accuracy. [57:16] If I run a language model that's kind of observing the training [57:20] rollouts and I have a monitor that's kind of like flagging [57:24] and then correcting when reward hacking [57:26] or when these kind of like bad rollouts happen [57:29] and I filter them out properly,

### P41 — The Veriﬁcation Horizon · Fix: monitor the trajectories. Hacking nearly 

页面图：`slides/p041.png`（本地）｜飞书图文版 P041

> 讲义文字（节选）：CS329Z: Engineering AI Agents The Veriﬁcation Horizon Fix: monitor the trajectories. Hacking nearly disappears and clean performance  rises (average over three SWE-bench variants). 28.57% → 0.56% hacked resolved rate 40.22% → 60.53% clean resolved rate Source: Qwen Team, The Veriﬁcation Horizon (202

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents The Veriﬁcation Horizon Fix: monitor the trajectories. Hacking nearly disappears and clean performance  rises (average over three SWE-bench variants).

### P42 — SWE-Prime · Successful runs can still contain ineﬀective, 

页面图：`slides/p042.png`（本地）｜飞书图文版 P042

> 讲义文字（节选）：CS329Z: Engineering AI Agents SWE-Prime Successful runs can still contain ineﬀective, redundant, or risky steps. One successful trajectory Step Step ineﬀective Step Step redundant Step Step risky Step Tests pass Source: Zheng et al., SWE-Prime (2026)

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents SWE-Prime Successful runs can still contain ineﬀective, redundant, or risky steps. One successful trajectory Step Step ineﬀective Step Step redundant 

### P43 — SWE-Prime · Two stages: select

页面图：`slides/p043.png`（本地）｜飞书图文版 P043

> 讲义文字（节选）：CS329Z: Engineering AI Agents SWE-Prime Two stages: select  trajectories, then  select segments. Stage 1: Pick by  process quality Stage 2: Score by  contribution, risk,  learnability Source: Zheng et al., SWE-Prime (2026)

**出现 1 · 59:26–60:04**（置信距离 4）

- **本页讲解**：[59:26] So, sweet prime put very simply is on the top, [59:29] they do some filtering with respect to sort of like [59:32] the trajectory itself. [59:33] So these diagrams, we won't talk about every chunk, [59:37] but if you read the paper and then go look at the code, [59:40] you can kind of see like, okay, they do some level [59:42] of filtering of which trajectories [59:45] we want to generally do SFT on. [59:47] What they do in sort of like the bottom half of this [59:50] is, okay, I have these trajectories I want to train on, [59:53] but actually within these trajectories, [59:55] there's some actions that I think are higher, …（另有 4 句）
- **页前语境**：[59:06] there are even different portions of the trajectory [59:08] that I may or may not wanna train on, right? [59:10] So as we kind of talked about before with SFT, [59:14] the original sort of idea was that, [59:16] okay, it's next action prediction. [59:17] I predict the first action, the second action, [59:19] the third action. [59:21] Those actions are not necessarily [59:22] sort of all beneficial or all worth training on, right?
- **页后语境**：[60:06] on trajectories where maybe like, [60:09] even though the model succeeded [60:11] or the trajectory succeeded at the task [60:13] that those trajectories like repeatedly [60:15] have like formatting errors or something like that. [60:17] If you just kind of naively SFT on the trajectory [60:20] maybe your model's also going to pick up [60:22] on just making SFT errors

### P44 — SWE-Prime · Training on a 10% subset beats training on all

页面图：`slides/p044.png`（本地）｜飞书图文版 P044

> 讲义文字（节选）：CS329Z: Engineering AI Agents SWE-Prime Training on a 10% subset beats training on all successful trajectories. Source: Zheng et al., SWE-Prime (2026) All successful trajectories 10% selected by SWE-Prime beats training on all of them. Relative gains up to 12.2% (SWE-bench Pro) and 24.2%  (SWE-bench

**出现 1 · 60:40–60:54**（置信距离 7）

- **本页讲解**：[60:39] And so what they show here in practice [60:42] is that like you can train on way fewer trajectories [60:46] and even from those trajectories, way fewer actions, right? [60:50] So harkening back to that great question of like, [60:53] okay, like does this even matter?
- **页前语境**：[60:17] If you just kind of naively SFT on the trajectory [60:20] maybe your model's also going to pick up [60:22] on just making SFT errors [60:25] because it's imitating that behavior [60:26] and that's what it sees, right? [60:27] So beyond, instead of SFTing on the whole thing, [60:32] we're gonna take a look at the trajectories [60:33] and we're gonna decide to only mask out the actions [60:36] that we think are high quality and that we care about.
- **页后语境**：[60:54] Then from a compute standpoint, [60:56] You don't have to train on all 10,000 trajectories [60:59] or something you train on 1,000. [61:01] And for those 1,000, if there's like an average of like, [61:04] I don't know, 20 actions to predict [61:06] or something like that, [61:07] you don't have to do sort of like 20 inference passes. [61:09] You just only make the model predict the actions [61:12] that you care about. [61:13] And maybe that's only like 60% of the trajectory,

### P45 — NAT · Standard practice trains only on

页面图：`slides/p045.png`（本地）｜飞书图文版 P045

> 讲义文字（节选）：CS329Z: Engineering AI Agents NAT Standard practice trains only on  successful trajectories. — Left: a successful trajectory. Right: a failed one. Its early steps are  reasonable, but standard practice  throws the whole run away. — Source: Wang et al., NAT (NAACL 2025)

**出现 1 · 61:34–62:00**（置信距离 7）

- **本页讲解**：[61:33] So, you know, typically, I think in this case, [61:37] they use some sort of like, [61:42] this looks like some sort of like tool calling trajectory [61:46] or tool calling environment. [61:47] So on the left, given sort of the same prompt, [61:51] you know, the model sort of like does the good things [61:54] and then yay, you know, the trajectory succeeds [61:56] on the right and fails. [61:57] usually we'd kind of like throw out these trajectories,
- **页前语境**：[61:13] And maybe that's only like 60% of the trajectory, [61:15] something like that. [61:17] Cool, okay, all right. [61:19] So for the next two slides, [61:21] what we're gonna do is then these papers kind of, [61:23] they briefly challenged this notion of like, [61:26] let's just train on successful trajectories, right? [61:29] And this is kind of harkening back [61:31] to like the CodeWorld model paper.
- **页后语境**：（无）

### P46 — NAT · Tell the model which trajectories succeeded, w

页面图：`slides/p046.png`（本地）｜飞书图文版 P046

> 讲义文字（节选）：CS329Z: Engineering AI Agents NAT Tell the model which trajectories succeeded, with a preﬁx or suﬃx. Source: Wang et al., NAT (NAACL 2025)

**出现 1 · 62:00–62:28**（置信距离 3）

- **本页讲解**：[61:57] usually we'd kind of like throw out these trajectories, [62:00] but let's not do that because in this regime, [62:04] in this scenario, you might be motivated to be like, [62:07] okay, well, it's actually quite costly for me to spend money [62:10] on GPT-6 Astra or Claude Opus 5.5 [62:15] and I only have enough budget to create 100 trajectories [62:20] or something like that. [62:21] If I simply do quality filtering [62:23] and all of those checks that we did before, [62:25] I'm only left with 10 trajectories. [62:28] And that's kind of unfortunate because like, you know,
- **页前语境**：（无）
- **页后语境**：[62:30] that that's not a lot of data points, right? [62:32] So the motivation for this kind of work [62:35] is more from the angle of like, okay, [62:37] if I don't have a lot of demonstrations to begin with, [62:40] and this can either be from like a cost reason, [62:42] or maybe you're dealing with a regime of tasks [62:46] where the model's just really not good at them, right?

**出现 2 · 62:54–63:19**（文本对齐）

- **本页讲解**：[62:54] and only have a budget for a hundred, right? [62:56] So a simple intervention is to simply just. [63:00] just train on the negative trajectories as well, [63:03] but then tell the model upfront, [63:05] this is like something that you shouldn't do, right? [63:08] So the equivalent of this is if you kind of look at [63:12] like a lot of contrastive training objectives from before, [63:15] like clip and sort of image modeling and stuff like that, [63:19] you would have these contrastive pairs, right?
- **页前语境**：[62:32] So the motivation for this kind of work [62:35] is more from the angle of like, okay, [62:37] if I don't have a lot of demonstrations to begin with, [62:40] and this can either be from like a cost reason, [62:42] or maybe you're dealing with a regime of tasks [62:46] where the model's just really not good at them, right? [62:48] And I don't have budget to, you know, [62:50] do 1000 rollouts with 160
- **页后语境**：[63:21] Like do, do this, don't do this. [63:23] This is basically just like simply appending [63:26] that kind of message [63:27] to the beginning of a negative trajectory. [63:30] And you can mix it in with the positive trajectories as well. [63:33] And that's something that was pretty interesting [63:38] that folks did for at least a couple months.

### P47 — NAT · Failed trajectories mix useful information wit

页面图：`slides/p047.png`（本地）｜飞书图文版 P047

> 讲义文字（节选）：CS329Z: Engineering AI Agents NAT Failed trajectories mix useful information with errors. The label gives a better trade-oﬀ between the useful  information and the errors in failed trajectories. NAT’s explanation for why it works. Source: Wang et al., NAT (NAACL 2025)

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents NAT Failed trajectories mix useful information with errors. The label gives a better trade-oﬀ between the useful  information and the errors in failed

### P48 — EEF · Rejection-sampling ﬁne-tuning (RFT) trains onl

页面图：`slides/p048.png`（本地）｜飞书图文版 P048

> 讲义文字（节选）：CS329Z: Engineering AI Agents EEF Rejection-sampling ﬁne-tuning (RFT) trains only on successful expert runs. Source: Lan et al., EEF (2025) Expert runs RFT keeps easier subtasks harder subtasks The expert mostly succeeds on easy subtasks, so hard ones never enter training. Filled = success. Illustra

**出现 1 · 63:46–64:14**（置信距离 2）

- **本页讲解**：[63:45] but then, yeah, it's like they talk about in the paper [63:49] like why this works. [63:50] And then rejection sampling fine tuning, [63:54] which my impression is that this is much more [63:58] on how people do things now, [64:01] is that like they actually do kind of like, [64:04] this is like basically the opposite, right? [64:06] Like we don't train on the negative trajectories. [64:09] We just train on sort of the ones where, you know, [64:12] you succeeded on these. [64:13] So that was RFT.
- **页前语境**：[63:26] that kind of message [63:27] to the beginning of a negative trajectory. [63:30] And you can mix it in with the positive trajectories as well. [63:33] And that's something that was pretty interesting [63:38] that folks did for at least a couple months. [63:42] I'm not sure how much people use this now,
- **页后语境**：（无）

### P49 — EEF · A failure may come from mistakes in only the l

页面图：`slides/p049.png`（本地）｜飞书图文版 P049

> 讲义文字（节选）：CS329Z: Engineering AI Agents EEF A failure may come from mistakes in only the last few steps. Prior methods treat every action  in a failed run as negative. Source: Lan et al., EEF (2025)

**出现 1 · 64:14–64:36**（置信距离 3）

- **本页讲解**：[64:13] So that was RFT. [64:18] EF and NAT, I think they all just kind of generally talk [64:20] about this idea of like, given a negative trajectory, [64:23] you can sort of like prepend it with like the prefix [64:26] from earlier on saying, hey, model, don't follow this. [64:29] Or you can apply some set of corrections to it [64:32] to turn it into a good demonstration. [64:35] Cool.
- **页前语境**：（无）
- **页后语境**：（无）

### P50 — EEF · EEF beats RFT and GPT-4 on WebShop.

页面图：`slides/p050.png`（本地）｜飞书图文版 P050

> 讲义文字（节选）：CS329Z: Engineering AI Agents EEF EEF beats RFT and GPT-4 on WebShop. Source: Lan et al., EEF (2025) WebShop win rate 62% 53.6% 35.6%

**出现 1 · 64:36–65:00**（置信距离 4）

- **本页讲解**：[64:35] Cool. [64:36] Okay. [64:37] All right, and then they carry this out. [64:40] So yeah, with rejection fine tuning, [64:42] this is where we only keep the positive [64:45] and successful instances. [64:47] And for this one, you improve [64:49] over the original model by 20%. [64:51] But if you can recast the negative, [64:54] unsuccessful failure trajectories the right way, [64:58] then you can get even more gain out of it. [65:00] So I think like beyond that,
- **页前语境**：（无）
- **页后语境**：[65:02] there's maybe like two general explanations [65:05] for why this works. [65:06] I think one that people tap into is like, [65:09] oh, okay, well, you know, [65:10] like you kind of have this contrastive example. [65:13] Not only are you sort of like encouraging [65:15] the right kind of behaviors, [65:17] but you're also being very explicit [65:19] about like what the negative behaviors are

### P51 — More data, or better data?

页面图：`slides/p051.png`（本地）｜飞书图文版 P051

> 讲义文字（节选）：CS329Z: Engineering AI Agents More data, or better data?

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents More data, or better data?

### P52 — More data, or better data?

页面图：`slides/p052.png`（本地）｜飞书图文版 P052

> 讲义文字（节选）：CS329Z: Engineering AI Agents More data, or better data? Is less more, or is more more? More data, unﬁltered Small, curated training data size → Illustrative, not data. Either way, diversity is what generalizes.

**出现 1 · 66:30–66:46**（置信距离 3）

- **本页讲解**：[66:29] More data is always good. [66:31] better data is always good. [66:33] The best cases you have more better data, [66:36] but oftentimes in terms of compute reasons [66:38] or in terms of just sort of like, you know, [66:41] yeah, training budget reasons, [66:43] you might sort of have to optimize for one or the other, [66:46] right?
- **页前语境**：[66:07] Okay, all right, so now we're gonna kind of briefly, [66:11] and then sort of like, I guess for the end [66:13] with these remaining 10 minutes, [66:14] we're gonna talk about like challenging this notion of [66:17] like, okay, is it just like I create as many tasks [66:20] as possible and you know, train on all of them. [66:24] Usually this kind of like more data or better data, [66:27] I think fundamentally they're not conflicting.
- **页后语境**：（无）

### P53 — LIMI · Earlier work got a lot from small curated data

页面图：`slides/p053.png`（本地）｜飞书图文版 P053

> 讲义文字（节选）：CS329Z: Engineering AI Agents LIMI Earlier work got a lot from small curated datasets. Source: Xiao et al., LIMI (2025) 10 100 1k 10k LIMI: 78 agent trajectories LIMA: 1,000 alignment examples LIMO: 817 math samples 10,000: LIMI’s comparison Training examples (log scale)

**出现 1 · 66:46–67:16**（置信距离 2）

- **本页讲解**：[66:46] right? [66:47] So, okay, basically harkening back to kind of like [66:51] with instruction following, [66:53] which was kind of like the Lima paper. [66:55] And so from there they had like, you know, [66:58] oh, Wild Chat has like tens of thousands, [67:00] hundreds of thousands of dialogue examples. [67:03] I can pick 1,000 specific sort of a specific subset [67:08] where it achieves comparable performance. [67:11] Limmi does like a very similar thing, [67:14] but for agent use cases.
- **页前语境**：（无）
- **页后语境**：（无）

### P54 — LIMI · 78 hand-curated trajectories beat 10,000 (128×

页面图：`slides/p054.png`（本地）｜飞书图文版 P054

> 讲义文字（节选）：CS329Z: Engineering AI Agents LIMI 78 hand-curated trajectories beat 10,000 (128× fewer). Source: Xiao et al., LIMI (2025) 73.5% on AgencyBench with 78 samples, vs. 47.8% for a model trained on 10,000.

**出现 1 · 67:16–67:36**（置信距离 5）

- **本页讲解**：[67:16] So if I have like a diagram here, [67:19] they have performance that's kind of like [67:22] more sort of oriented around web. [67:24] But the interesting case here is that [67:27] they don't train a generalized model [67:30] where the model can do web agent tasks [67:33] and coding agent tasks. [67:35] This is more entering a regime where you just say like,
- **页前语境**：（无）
- **页后语境**：[67:37] hey, you know what? [67:38] Maybe I don't need like one model that can do everything. [67:42] Maybe I train like separate models [67:44] that are kind of like more specialized for one domain [67:47] more so than the other, right? [67:50] So in this case, what you might do is then like, [67:52] hey, I'm going to create a subset of trajectories [67:56] that are just optimized for coding, just optimized for web.

### P55 — LIMI · The 78 training queries came from two sources.

页面图：`slides/p055.png`（本地）｜飞书图文版 P055

> 讲义文字（节选）：CS329Z: Engineering AI Agents LIMI The 78 training queries came from two sources. Source: Xiao et al., LIMI (2025) 60 18 from real developer and researcher scenarios sampled from queries  synthesized from GitHub PRs 78 training queries in total

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents LIMI The 78 training queries came from two sources. Source: Xiao et al., LIMI (2025) 60 18 from real developer and researcher scenarios sampled from q

### P56 — LIMI · Four PhD students worked with GPT-5 until each

页面图：`slides/p056.png`（本地）｜飞书图文版 P056

> 讲义文字（节选）：CS329Z: Engineering AI Agents LIMI Four PhD students worked with GPT-5 until each task succeeded. Source: Xiao et al., LIMI (2025)

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents LIMI Four PhD students worked with GPT-5 until each task succeeded. Source: Xiao et al., LIMI (2025)

### P57 — LIMI · The headline comes with ﬁne print.

页面图：`slides/p057.png`（本地）｜飞书图文版 P057

> 讲义文字（节选）：CS329Z: Engineering AI Agents LIMI The headline comes with ﬁne print. Source: Xiao et al., LIMI (2025) ● A small, close benchmark. AgencyBench has 10 tasks and shares many  authors with LIMI. ● Small gain without the CLI. Without the CLI environment, generalization is  50.0% vs. 48.7% for GLM-4.5.

**出现 1 · 69:04–69:26**（置信距离 2）

- **本页讲解**：[69:03] And then there's some data distribution stuff here too. [69:05] So yeah, there's two big caveats here, right? [69:09] Like one is that like this benchmark [69:11] doesn't have like a lot of tasks and two, yeah. [69:14] There's just sort of, you know, [69:16] if you care about a model that then can also run [69:18] on like a lot of scaffolds and it can do this and that, [69:21] like, you know, the evaluation should sort of [69:23] reflect the level of comprehensiveness [69:26] that you care about.
- **页前语境**：[68:43] I can add a serving layer on top. [68:45] So this doesn't really talk about the filtering too much, [68:50] but it's more selling the idea [68:52] of like why you would even care about like, okay, [68:55] why are we kind of optimizing for a smaller subset [68:58] that's comparable to training? [69:00] on a larger subset as well, but cool.
- **页后语境**：[69:26] So with this case with LEMI, it's quite impressive, [69:29] but the main asterisks is sort of surrounding, [69:31] like does the evaluation actually sort of [69:35] speak to being like a general coding agent [69:37] or is there sort of more limited to like a specific subset [69:40] of like Python and, you know, [69:42] specific repos kind of tasks. [69:45] Cool, okay. [69:46] And then I'm gonna skip through Orchard

### P58 — Orchard · Same base model and SFT recipe. Only data size

页面图：`slides/p058.png`（本地）｜飞书图文版 P058

> 讲义文字（节选）：CS329Z: Engineering AI Agents Orchard Same base model and SFT recipe. Only data size and selection strategy vary. Source: Peng et al., Orchard (2026) Heuristic Uses gold-patch properties Random Diverse repo Concentrated  repo Multi-ﬁle Large diﬀ Composite 512 traj. 1,024 traj. 2,048 traj. Each dot i

**出现 1 · 69:46–70:10**（置信距离 1）

- **本页讲解**：[69:46] And then I'm gonna skip through Orchard [69:49] and some of these next two papers [69:52] because they kind of echo the same things [69:54] for the sake of time. [69:56] But basically all this is saying is that [69:58] from like a coding agent perspective, [70:01] you can think about filtering trajectories [70:04] or sort of choosing them [70:06] based on sort of like different qualities, right? [70:10] So are you optimizing for sort of like,
- **页前语境**：[69:26] that you care about. [69:26] So with this case with LEMI, it's quite impressive, [69:29] but the main asterisks is sort of surrounding, [69:31] like does the evaluation actually sort of [69:35] speak to being like a general coding agent [69:37] or is there sort of more limited to like a specific subset [69:40] of like Python and, you know, [69:42] specific repos kind of tasks. [69:45] Cool, okay.
- **页后语境**：[70:12] is it just like a random subset [70:14] or are you optimizing for your 2,048 trajectories [70:17] to cover like a lot of repositories [70:20] or is it like a small subset of repositories? [70:23] I think this kind of like less is more messaging [70:27] helps a lot when you wanna create a model [70:29] that's sort of very specialized, right?

**出现 2 · 70:46–70:58**（置信距离 2）

- **本页讲解**：[70:44] of like, okay, let me pick like, you know, [70:48] trajectories or tasks that are sort of very [70:51] within a machine learning regime [70:53] resembles PyTorch problems or PyTorch projects and looking at sort of like the PRs and the type
- **页前语境**：[70:23] I think this kind of like less is more messaging [70:27] helps a lot when you wanna create a model [70:29] that's sort of very specialized, right? [70:31] Like, let's just say you don't care about a model [70:33] that can take every GitHub issue and solve them. [70:36] You just want one model that's like extremely good [70:39] at PyTorch or something like that. [70:40] Then that would inform and motivate the setting very well
- **页后语境**：[71:00] of verification that comes in, I can inform like with respect to the verification and the reference [71:05] solution of those tasks like which ones do I train on based on sort of like those use cases. [71:13] Cool, okay and so head to head I think at the end of the day training on more data as long as

### P59 — Orchard · Any good SFT helps.

页面图：`slides/p059.png`（本地）｜飞书图文版 P059

> 讲义文字（节选）：CS329Z: Engineering AI Agents Orchard Any good SFT helps. Source: Peng et al., Orchard (2026) 22.0% +22 points base model level Base model Worst SFT setting

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Orchard Any good SFT helps. Source: Peng et al., Orchard (2026) 22.0% +22 points base model level Base model Worst SFT setting

### P60 — Orchard · Scale dominates: more data beats a better sele

页面图：`slides/p060.png`（本地）｜飞书图文版 P060

> 讲义文字（节选）：CS329Z: Engineering AI Agents Orchard Scale dominates: more data beats a better selection strategy. Source: Peng et al., Orchard (2026) Trajectories Random Diverse repo Concentrated  repo Multi-ﬁle Large diﬀ Composite 512 45.8 44.0 47.9 47.5 49.5 48.1 1,024 50.3 49.0 51.3 51.6 52.2 52.1 2,048 52.8 5

**出现 1 · 71:14–71:54**（置信距离 4）

- **本页讲解**：[71:13] Cool, okay and so head to head I think at the end of the day training on more data as long as [71:21] as sort of like the quality is not super polluted, [71:24] tends to be better. [71:26] With the paper here, they do kind of a ablation on like, [71:29] well, if you kind of filter for trajectories and tasks [71:33] that are kind of more leaning towards some qualities [71:36] and more hyper-optimized for those, [71:38] how does that affect your performance? [71:40] But generally, I think like, you know, [71:42] as long as you can ensure the validity, the reliability [71:45] and sort of like the fidelity of your tasks [71:49] with respect to what the model learns, …（另有 1 句）
- **页前语境**：[70:53] resembles PyTorch problems or PyTorch projects and looking at sort of like the PRs and the type [71:00] of verification that comes in, I can inform like with respect to the verification and the reference [71:05] solution of those tasks like which ones do I train on based on sort of like those use cases.
- **页后语境**：[71:54] Cool, agent refine will also kind of skip over [71:57] since there's like four minutes left.

### P61 — AgentReﬁne · Existing agent data does well on held-in tasks

页面图：`slides/p061.png`（本地）｜飞书图文版 P061

> 讲义文字（节选）：CS329Z: Engineering AI Agents AgentReﬁne Existing agent data does well on held-in tasks, not held-out ones. Source: Fu et al., AgentReﬁne (ICLR 2025)

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents AgentReﬁne Existing agent data does well on held-in tasks, not held-out ones. Source: Fu et al., AgentReﬁne (ICLR 2025)

### P62 — AgentReﬁne · In new environments, most errors fall into thr

页面图：`slides/p062.png`（本地）｜飞书图文版 P062

> 讲义文字（节选）：CS329Z: Engineering AI Agents AgentReﬁne In new environments, most errors fall into three types. Source: Fu et al., AgentReﬁne (ICLR 2025) Format error Action: clik [Buy Now] Illogical reasoning Thought: mug is in sink. Action: go to fridge 1 Repeated generation Action: look Action: look Action: loo

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents AgentReﬁne In new environments, most errors fall into three types. Source: Fu et al., AgentReﬁne (ICLR 2025) Format error Action: clik [Buy Now] Illog

### P63 — AgentReﬁne · Synthesize diverse environments, then train th

页面图：`slides/p063.png`（本地）｜飞书图文版 P063

> 讲义文字（节选）：CS329Z: Engineering AI Agents AgentReﬁne Synthesize diverse environments, then train the model to ﬁx its mistakes. Source: Fu et al., AgentReﬁne (ICLR 2025)

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents AgentReﬁne Synthesize diverse environments, then train the model to ﬁx its mistakes. Source: Fu et al., AgentReﬁne (ICLR 2025)

### P64 — AgentReﬁne · Self-correction and diversity are what general

页面图：`slides/p064.png`（本地）｜飞书图文版 P064

> 讲义文字（节选）：CS329Z: Engineering AI Agents AgentReﬁne Self-correction and diversity are what generalize. Source: Fu et al., AgentReﬁne (ICLR 2025) ● More robust. Training on self-correction holds up better when the  environment changes slightly. ● Diversity drives the gains. Diverse environments and diverse thou

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents AgentReﬁne Self-correction and diversity are what generalize. Source: Fu et al., AgentReﬁne (ICLR 2025) ● More robust. Training on self-correction hol

### P65 — SWE-smith · Recap from Lecture 10: one environment per rep

页面图：`slides/p065.png`（本地）｜飞书图文版 P065

> 讲义文字（节选）：CS329Z: Engineering AI Agents SWE-smith Recap from Lecture 10: one environment per repo, with bugs synthesized into it. Source: Yang et al., SWE-smith (NeurIPS 2025)

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents SWE-smith Recap from Lecture 10: one environment per repo, with bugs synthesized into it. Source: Yang et al., SWE-smith (NeurIPS 2025)

### P66 — SWE-smith · Each run uses 700 expert trajectories, drawn f

页面图：`slides/p066.png`（本地）｜飞书图文版 P066

> 讲义文字（节选）：CS329Z: Engineering AI Agents SWE-smith Each run uses 700 expert trajectories, drawn from 4 to 100 repositories. Source: Yang et al., SWE-smith (NeurIPS 2025) 4 repositories 100 repositories same 700  trajectories

**出现 1 · 71:58–72:08**（置信距离 3）

- **本页讲解**：[71:57] since there's like four minutes left. [72:00] I think. [72:00] with like Sway Smith, as we talked about last time, right? [72:03] We created a lot of tasks with different strategies. [72:06] This is just to kind of like drive home this idea of like,
- **页前语境**：[71:51] then usually sort of scale is good, yeah. [71:54] Cool, agent refine will also kind of skip over
- **页后语境**：（无）

### P67 — SWE-smith · Performance grows roughly logarithmically with

页面图：`slides/p067.png`（本地）｜飞书图文版 P067

> 讲义文字（节选）：CS329Z: Engineering AI Agents SWE-smith Performance grows roughly logarithmically with repository count. Source: Yang et al., SWE-smith (NeurIPS 2025)

**出现 1 · 72:08–72:28**（置信距离 5）

- **本页讲解**：[72:06] This is just to kind of like drive home this idea of like, [72:09] okay, you know, if I have like 50,000 tasks in this case, [72:14] if I wanted to create a model [72:16] that was just really, really good at SimPy, [72:19] I don't actually have to train on sort of like the same, [72:22] you know, same large swath of like 5,000 trajectories [72:26] that the original checkpoint was trained on.
- **页前语境**：（无）
- **页后语境**：[72:28] So I think the messaging that comes up here [72:31] is that like, if you have a fixed compute budget, [72:34] then it might be good to sort of like only train [72:38] on sort of a small subset of tasks [72:40] that are very high quality and that's where less is more. [72:43] Or if your use case is very specific [72:45] and you don't care about doing things [72:47] in like a super generalized way,

### P68 — Takeaways

页面图：`slides/p068.png`（本地）｜飞书图文版 P068

> 讲义文字（节选）：CS329Z: Engineering AI Agents Takeaways Filtering is most valuable when the candidate pool is limited. Source: Qwen Team, The Veriﬁcation Horizon (2026), Table 10 Fine-tuning score by training set (number of samples) 21.61 23.52 24.75 Filtering beats random at the same size, but the bigger unﬁltered

- 视频中**未稳定命中**该页，讲义文字（节选）：CS329Z: Engineering AI Agents Takeaways Filtering is most valuable when the candidate pool is limited. Source: Qwen Team, The Veriﬁcation Horizon (2026), Table 10 Fine-tuning score

### P69 — Takeaways

页面图：`slides/p069.png`（本地）｜飞书图文版 P069

> 讲义文字（节选）：CS329Z: Engineering AI Agents Takeaways A practical checklist for selecting agent data. 1 Verify  tasks Section 2 2 Screen  diﬃculty Section 2 3 Audit  successes Section 3 4 Keep  failures  (labeled) Section 3 5 Scale  diverse  sources Section 4

**出现 1 · 73:04–73:16**（置信距离 2）

- **本页讲解**：[73:03] Just very quickly, this is basically the data [73:08] chapter of our course. [73:10] Next time, we'll talk about evaluation. [73:12] But yeah, as we've talked about from that pyramid of things
- **页前语境**：[72:43] Or if your use case is very specific [72:45] and you don't care about doing things [72:47] in like a super generalized way, [72:49] then you kind of hyper-optimize your selection [72:51] to like whatever the specific downstream use cases. [73:00] All right, okay, so I guess like with the last four minutes,
- **页后语境**：（无）

### P70 — Summary

页面图：`slides/p070.png`（本地）｜飞书图文版 P070

> 讲义文字（节选）：CS329Z: Engineering AI Agents Summary Making agent data is cheap. The work is deciding what to keep. Candidate tasks Valid tasks Learnable tasks Rollouts Kept trajectories Training mix Tasks. Run each one to check it, keep the ones  the model sometimes solves, and refresh the  pool as it improves. T

**出现 1 · 73:16–74:16**（置信距离 5）

- **本页讲解**：[73:12] But yeah, as we've talked about from that pyramid of things [73:16] earlier, we start with a big pool of candidate tasks. [73:21] Two filtering criteria that are just generally [73:24] more independent of the model, to some extent, [73:27] is making sure that the tasks are valid, [73:30] that the problem statement verification are aligned, [73:33] that the verification is trustworthy, [73:35] that you've sanitized the environment [73:36] and there's no loopholes. [73:39] Once you get more into sort of the learnable regime [73:42] and sort of which trajectories do you pick [73:45] and then which tasks do you run RL on, …（另有 7 句）
- **页前语境**：（无）
- **页后语境**：[74:19] time we'll talk about evaluation. I think we'll see a lot of like similar things with respect to [74:25] like you know environments will show up again but there we'll talk sort of like a lot more about [74:32] kind of like different kinds of aging capabilities like you know like what people have sort of

## 无投影时段（讲者镜头 / 白板）

### 00:00–00:30（0.5 分钟）

[00:05] All right. So we're dialing up like another 80 minutes where we'll kind of talk about things, you know, that very much extended pertain to what we talked about last lecture. So just as a reminder with this back half, like Michael gave a lot of excellent, excellent material about how to actually build agents, the scaffold, the language model component, how to optimize them, memory, multi agent systems.

### 00:48–01:32（0.7 分钟）

[00:46] language model for one more lecture. So as a reminder with respect to last time the format [00:52] of the lecture involved us just kind of going through and looking at a lot of data creation [00:57] pipelines. So we kind of talked about this concept of trajectories and environments. [01:02] We know that trajectories kind of generally serve as demonstrations of how to do a task, [01:07] and then environments are sort of like playgrounds where the model is not imitating some particular [01:12] policy or a set of steps. Instead, it's simply given an open-ended goal. To a certain extent, [01:19] there's not that much supervision on the process, and it's more supervision and reward derived from [01:25] the outcome. So that's sort of the trajectory and environment dynamic. We're going to be revisiting [01:30] that a lot today. And then with a lot of these different data strategies we looked at, we looked

### 02:00–02:32（0.5 分钟）

[01:57] But anyway, this is just a quick reminder [02:01] because today we're gonna talk about data selection [02:04] and quality and efficiency. [02:07] So now from last lecture, you can imagine sort of [02:10] as a researcher, if you're kind of running [02:12] a language model training team, [02:14] you have a lot of data at your disposal, right? [02:17] But the story does not stop at sort of like, [02:20] hey, we have a bunch of web agent environments [02:23] and coding agent ones and computer use ones. [02:26] And we're just gonna like train on all of it [02:28] and you know, it should be the end of the story. [02:30] Quite the opposite. [02:31] So we're gonna kind of tackle this like a couple ways.

### 03:32–03:54（0.4 分钟）

[03:30] We're really good at a particular repository or maybe I want the model to not have a certain [03:36] type of problem-solving technique that it operates on like, you know, in the wild, right? Like [03:42] depending on sort of the motivations and that section will highlight what has come up with [03:46] meaningful motivations and we're going to look at sort of how that influences the way we go about [03:52] selecting tasks. The second part of this is in an equivalent, we talked about both environments,

### 04:06–04:52（0.8 分钟）

[04:04] of it as you follow along in the lecture. Like sometimes we're going to be talking about a [04:08] setting where we have a pool of tasks and we do reinforcement learning on them. Sometimes we're [04:14] going to be talking about having a pool of trajectories and we're going to be doing fine [04:19] tuning on them, right? So as you kind of look at these papers, just make sure you mentally know [04:24] like, oh, in this paper, the objective was they want to sort of take a pool of tasks and run some RL [04:30] steps on it. And that's how we're doing selection. Or maybe for these trajectory things, they're [04:34] still picking the environment, but they're doing rollouts with like a strong teacher model and [04:39] then your SF team on it. So that sort of generally, it doesn't change the narrative of these [04:45] questions or their takeaways, but you know, just make sure you're able to kind of, if you're ever [04:49] confused, just just interrupt and we can talk about it. And then last but not least, there's

### 05:04–05:26（0.4 分钟）

[05:02] So I think generally the answer is yes to that, [05:07] but I think it's a little bit more nuanced [05:09] than just quantity trumps quality. [05:10] What we'll look at, it's more that like quantity [05:14] without coming at the cost of quality [05:17] is sort of the way to think about these things. [05:19] Cool, okay, all right. [05:21] So let's tackle and dive into it [05:23] And yeah, I'll try to keep track of time and we'll go.

### 05:36–06:06（0.5 分钟）

[05:34] What do we retain and train the model on? [05:37] So sort of a overriding example is you can imagine that, [05:40] you know, as we've mentioned, [05:42] this is a problem that like pretty much anybody [05:45] that's running at a post-training team [05:46] at a frontier lab will run into. [05:48] So there's this one paper that I really like [05:51] that if you wanted to kind of get a sense [05:54] of just like coding agents end to end [05:57] from like take the base model, how do I create? [06:00] task instances and environments. [06:02] How do I filter them? [06:03] What are things to be careful about during training?

### 07:26–07:58（0.5 分钟）

[07:24] But what they find is that if you just select tasks [07:28] that correspond to success on the task [07:30] or select trajectories that correspond [07:33] to success on the task, [07:34] you'll actually end up biasing the trajectory distribution [07:38] to whatever the teacher model can solve, right? [07:41] And by virtue of that, [07:42] you might miss actually some interesting failed trajectories [07:45] or just a problem distribution that by virtue of SFT [07:49] and you're just sort of not covering, right? [07:51] And so like there's some interesting things [07:53] or what we'll talk about, we'll look at papers [07:55] that sort of inspect this a little bit more deeply. [07:58] But just to set us up,

### 08:32–10:26（1.9 分钟）

[08:31] So, yeah, we start with like a bunch of candidate tasks. [08:34] In the first part of this lecture, [08:35] we're gonna talk about like, [08:37] we're gonna kind of revisit the things [08:39] that we tailed off in last lecture on, [08:43] which is like making sure a task is valid. [08:45] Is the verification actually reliable? [08:48] Is the verification actually aligned [08:49] with the problem statement? [08:51] Is a problem statement like too ambiguous [08:53] or is it too specific? [08:54] Is it well calibrated? [08:55] There's this kind of like Goldilocks, [08:57] like, you know, Baby Bear, like right. [09:00] in the middle kind of vibe that you're looking for here. [09:03] And then from these valid tasks, [09:05] just because a task sort of like is correct [09:10] in terms of sort of its verification and its alignment [09:13] and blah, blah, blah, all of those sort of [09:14] more heuristic quality checks, …（另有 31 句）

### 10:32–11:50（1.3 分钟）

[10:28] recap from what we talked about last week. This looks familiar. [10:33] And this is sort of how we're gonna like ground the lecture, [10:35] right? And then, so, when we talk about sort of that first [10:40] segment of like, where, or I guess like, again, we'll kind of [10:45] like, look at these, you know, like forms of this more [10:49] specifically, but another mental model for you to calibrate, [10:52] like, when we go through each of these sections, what do we [10:55] mean by like bad data versus good data, right? So one thing is like, you know, in [11:00] sections two and three, when we kind of talk about what tasks and are they valid [11:04] and are they learnable, we want valid tasks that have good verifiers and we [11:10] want them to also be learnable in the sense that the model can actually [11:14] succeed on a proportion of the rollouts, but not all of them. And that the way [11:19] that they're succeeding and accomplishing that task is something [11:23] that's aligned with like how we want the model [11:26] to accomplish the task. [11:27] So AKA, this harkens back to the reward hacking stuff [11:30] we talked about, right? [11:32] You know, your sweet bench task, it can be very well formed. [11:34] The problem statement is super explicit. [11:37] The unit tests are great, but you forget …（另有 5 句）

### 12:18–12:52（0.6 分钟）

[12:12] right this is where like if you actually look at the trajectories and you condition your sort [12:18] of trajectory selection on model success you'll find that like oftentimes the problems and then [12:24] And then the way those problems are solved are very repeated. [12:29] Even for one of the papers we'll talk about later, [12:31] like with Sway-Smith, if you just [12:33] bias by trajectory success, Sway-Smith [12:37] is a data set that was created across 128 repositories. [12:41] If you just bias by success, you'll actually only train [12:45] on 40 of those repositories. [12:47] So it's something very drastic, but you [12:49] want to train on all 128. [12:52] Cool?

### 13:16–13:44（0.5 分钟）

[13:14] So if folks have taken like the 336 [13:19] 336 or 224N or some of the language model NLP papers, [13:26] maybe one that's come up before [13:27] when you guys talked about instruction following [13:31] and fine tuning is the first popular use case [13:35] of SFT models on trajectories was for dialogue. [13:39] And one of the papers that came out then [13:41] that was very popular was called Lima, [13:43] which is like less is more.

### 15:38–17:26（1.8 分钟）

[15:37] was they took a bunch of like the preparedness team and this is like Madri, Alexander Madri [15:42] from MIT, they took a quick look at all of the 2,294 suite bench tasks and they said like okay [15:49] we're our GPT 4.0 model with like suite agent as a harness is already pushing like 15, 16, 17 percent. [15:58] This looks great, but, you know, the Sweet Bench folks, [16:01] they just talked about task instruction. [16:03] How good, how reliable, how like, you know, [16:06] well formed are these tasks actually? [16:09] And so one example that is very indicative [16:12] of sort of this larger trend that they found [16:14] was this is a little bit tricky to read, [16:18] maybe if you're in the back, [16:19] but you don't need to actually look at the text. [16:21] The only thing you need to pay attention to [16:23] is that for this particular unit test, [16:25] And this is in the scikit-learn repository. [16:29] There is an error message that is being expected [16:34] for this particular error case, right? [16:36] So, you know, they're creating some TFIDF vectorizer object [16:41] and then they have some sort of junk documentation [16:44] like this and then, you know, they invoke some functions. …（另有 16 句）

### 17:58–18:28（0.5 分钟）

[17:54] I'll just say there's like two key ones are the tasks well specified so like [17:58] basically human [18:00] take a look at this GitHub issue text and tell me is it clear of what's required or you know it's [18:06] kind of clear but maybe there's some things that like you know would be helpful context is a little [18:12] bit of this gray area like okay you could get away with this information but it's still probably [18:16] good to include there and then the most extreme case is just like I don't know what the heck this [18:21] issue is talking about with respect to sort of the verification and the reference solution right [18:26] So that's one of the checks, the other one is sort of the valid evaluation criteria. So maybe a

### 20:25–21:16（0.9 分钟）

[20:25] annotations would look like 2 0 0 but it's still given 2 now in this case it [20:29] kind of makes sense because you want your evals to be very rigorous you know [20:33] you want want to make sure like you're only getting the best tasks but you [20:37] know in a regime where maybe you want to also optimize for more task [20:40] collection you know something that this sort of subliminally communicates I [20:44] think is just sort of like the potential subjectivity of filtering for quality [20:49] and so like you know when you do actually do task collection thinking [20:54] about how to sort of like empirically validate that you know you're sort of [20:59] more subjective things like [21:00] For example, if you had a quality filter around code style [21:04] or something like that, that there's sort of like, [21:07] it's not that sort of the quality filter [21:09] has to be correct and universal, [21:10] but more that you can enforce it reliably, right? [21:13] Okay, cool. [21:14] We spent a lot of time on suite bench verified. [21:16] Let's move on to the next thing.

### 22:38–24:10（1.5 分钟）

[22:37] okay, we take like an API or something, I don't know, [22:40] Google Developer SDK, Capital One API, [22:44] like you have like a bunch of these, right? [22:46] And then using sort of like, you know, [22:48] you have a prompt library that's kind of like serving [22:51] as like a cache of seeds, you know, [22:54] where like given this seed and this API, [22:57] you know, use a language model to kind of come up [22:59] with a query that can be good. [23:01] So this is kind of like starting to repeat the things [23:03] that we saw last time. [23:04] Now, the more important thing here [23:06] is now that you do the rollout, [23:09] then you start introducing these kind of like [23:12] verification pipelines, right? [23:14] So here what they did is like, all right, [23:16] we have this pool of trajectories. [23:18] What we're gonna do is we're gonna run it [23:20] through a format checker. [23:21] We're gonna make sure that like all of the tool calls …（另有 18 句）

### 24:18–24:54（0.6 分钟）

[24:16] this is kind of where the quality stuff is baked in. [24:18] Is it targeting tasks that we care about? [24:22] Is sort of like the spread of trajectory is very diverse. [24:26] When with a language model, like for these tool calls, [24:30] are we actually getting interesting actions? [24:32] Are there a lot of sort of cascading errors in them, right? [24:35] And so, you know, there's more filtering here. [24:37] So TLDR for API Gen, now, you know, [24:42] we kind of know what quality checking means [24:44] and we're gonna sort of operationalize this, [24:46] like, you know, with language models [24:48] and with these pipelines. [24:49] No need for human reviewers, [24:50] we're just gonna codify everything. [24:52] Code Midas does this for coding,

### 25:58–27:26（1.5 分钟）

[25:57] So oftentimes one thing that a lot of these pipelines did [26:01] was to look for exception handling in the tests [26:05] to see if sort of there are any hard coded messages. [26:08] And that's sort of an easy thing [26:10] that you would then sort of tweak the problem statement [26:12] a little bit to make sure it's explicit, [26:14] or you might filter out those kinds of tasks. [26:18] So that's one thing. [26:19] Code- introduces like a couple more things [26:21] that are also worth looking at. [26:23] So one thing that we touched upon [26:25] but didn't make explicit last time, [26:27] was this idea of like task reproducibility and reliability. [26:32] So what does this mean? [26:33] This means that like with coding tasks, [26:37] one thing that you might observe [26:38] is that there's actually a little bit of flakiness [26:40] in the testing behavior. [26:42] Flakiness meaning that I take the same reference solution, [26:45] I run it sort of like with the same set …（另有 11 句）

### 27:40–29:18（1.6 分钟）

[27:38] confidence. Another thing is you also want to make sure that the task is not arbitrarily easy [27:45] right so depending on what this means with respect to the you know the the ask of the task [27:52] you can maybe take like the starter code or sort of like the initial environment run it against [27:58] your verification and see that like the starting state of the task doesn't pass. So conceptually [28:03] this is all pretty simple stuff but you know in practice when you're combing environments at scale [28:08] these issues will pop up. And then last but not least there's a couple more of these filters [28:12] right so we did all of those sort of like more heuristic like reliability checks then this is [28:18] targeting things like around the environment right so leakage is another way to sort of easily [28:25] catch reward hacking as opposed to scrutinizing your environments is to simply have a model [28:31] observe the trajectories. I think this is something that like we've seen a year or two [28:36] ago that people started doing and I think as of recent if you're kind of paying attention more [28:41] to kind of like the open ai entropic blog posts even as of last week I think Eric Wallace and [28:47] some of those folks there released talked about how they had like a big monitoring system [28:51] of language models looking at trajectories that were being produced during training runs [28:56] to make sure that you know they can just catch reward hacking as fast as possible. [29:00] The verdict stuff is related right like make sure the verification is good [29:04] and then sort of you have your outcome filter which is like the previous slide. [29:08] Once it passes those things this is satisfying their definition of what constitutes a valid task. [29:16] Cool okay and then what they show here is obviously if you do all this excellent

### 29:32–29:58（0.4 分钟）

[29:29] papers that we look at next is that by carefully selecting your trajectories [29:35] slash environments and training on those your post trained model will [29:40] out-compete another checkpoint trained on way more tasks or way more [29:45] trajectories so a simpler interpretation is just on the x-axis in this case [29:50] this is the number of, I wanna say, tasks trained on, right? [29:56] And then you have 1K, 3K, 5K.

### 30:16–30:44（0.5 分钟）

[30:16] So 1K, 3K, 5K, 5K, oh my goodness, [30:20] it's 3,000 tasks less than training sort of on all 8K [30:25] and you get better performance. [30:27] And they show this across a suite of benchmarks, [30:31] as you usually wanna do to show that things generalize. [30:35] Cool, okay, all right. [30:36] And then moving on a little bit. [30:38] So we talked a bit sort of about [30:40] what makes a task valid, right? [30:43] Now we're gonna talk about, okay,

### 31:08–32:18（1.2 分钟）

[31:06] So the simple way you can think of it is you have a task [31:10] and you do multiple rollouts of your model [31:18] and training on these tasks. [31:20] Now, what makes this task worthwhile [31:23] in terms of producing learning signal [31:25] is this phenomenon where the model solves more than one, [31:30] but less than all of the task on every rollout. [31:34] Let me rephrase. [31:35] Basically on eight rollouts here, [31:38] you want tasks where the model succeeds at least once, [31:42] but no more than seven times. [31:45] And if you wanna get into it, [31:47] this is kind of related to the mathematics of like, [31:49] you know, GRPO and all that. [31:52] but for our purposes, you can just kind of think of it as like, [31:55] okay, basically, if I have this sort of uneven spread [32:00] of like, sometimes I succeed, and sometimes I fail, [32:03] then I can actually calculate [32:04] a meaningful gradient update for a minute [32:06] by biasing the model towards the trajectories …（另有 4 句）

### 32:40–33:32（0.9 分钟）

[32:40] It's possible that in your 10K of tasks [32:43] where conceptually if you think like, [32:45] okay, I have sort of this histogram [32:47] where the leftmost of the distribution [32:49] represents tasks that are too easy. [32:51] And the rightmost represents tasks [32:53] that are too difficult for a model. [32:55] This distribution is fingers crossed [32:57] if you're doing it right, [32:58] gradually shifting like. [33:00] more and more to the left. [33:02] I start with like, you know, from my task pool, [33:05] tasks that are probably majority too difficult [33:08] for my base model to solve. [33:10] As I pick an appropriate set of learnable tasks [33:13] that I train my model on, [33:14] the models get gonna get better and better and better. [33:17] It's gonna saturate those tasks once it's learned it. [33:20] And then tasks that were too difficult for the model [33:23] like a hundred steps ago or 10 steps ago …（另有 3 句）

### 34:14–35:10（0.9 分钟）

[34:14] I have a pool of 10,000. [34:16] Let's just say like with the initial checkpoint, [34:19] I do rollouts on all 10,000, you know, [34:21] five rollouts each, and I find that 8,000 of them, [34:24] the model's getting zero on. [34:26] Great, okay. [34:27] and then out of the remaining 2,000, [34:29] let's just say 500, [34:30] the model's already getting eight out of eight on, right? [34:33] So that's good. [34:34] I'll take the 1,500 that I have remaining. [34:37] I'll train the model on it for a number of RL steps. [34:40] Then I'll rerun that updated checkpoint [34:44] on the remaining 8,000 tasks [34:47] that we originally filtered out. [34:48] And let's just see like, you know, [34:50] which ones the model can now solve. [34:52] And usually what you'll see is that [34:55] with your task distribution, [34:58] as long as you have sort of like a nice implicit, …（另有 5 句）

### 35:26–36:42（1.3 分钟）

[35:25] So a simple way to think about it is you have a task [35:29] that like makes a lot of information very explicit, [35:32] maybe even gives away some of the solution, [35:35] a simple way to make that same task, [35:37] remember the task components are the problem statement, [35:39] the environment and the verification, [35:41] an easy way to make that same task a bit more difficult [35:44] and elicit more training signal [35:46] is to rewrite the problem statement such that, you know, [35:49] it gives away a bit less, you know, less information, [35:52] but it's still solvable. [35:54] Cool. [35:55] Okay. [35:56] So DAPO sort of conceptually explores this, [35:59] but certainly you can... [36:00] imagine that maybe what you want to do is to actually train on new tasks as opposed [36:06] to tweaking prompts. [36:08] You actually want the model to go from, hey, initially it's like solving function completion [36:14] problems and human eval, but now that it's mastered it, I want to graduate it to like [36:19] sweet bench problems or something like that. …（另有 5 句）

### 37:28–38:44（1.3 分钟）

[37:28] Now, something that's kind of interesting on the curve on the right hand is to also [37:32] just show that they do this ablation where they train the model on different subsets [37:39] of tasks depending on how many rollouts the model succeeded on, right? [37:45] So what they're trying to illustrate here is what is sort of what is the difference [37:50] in learning games if you train on tasks that the model doesn't quite solve four out of four times [37:57] but it's really close like two to three out of four times versus it only solves it one to two [38:04] times out of four times. So obviously the reward will start out a little bit lower. I think it's [38:10] like I think at least with this slide you can't really make a strong takeaway that like oh you [38:16] you get like more training gain. [38:18] I think, you know, different papers [38:20] will argue different things, [38:22] condition on sort of different assumptions there. [38:25] I think in this class, we won't make a blanket conclusion [38:28] because I think the verdict is still out for sort of, [38:30] is it better to train on tasks that are relatively harder, [38:34] relatively easier within that larger distribution? [38:38] Cool, okay, and then last but not least, [38:41] we're kind of hammering this home. [38:42] They also just kind of show like, yeah, [38:44] as your policy improves,

### 40:24–41:02（0.6 分钟）

[40:23] Something that kind of varies a little bit [40:26] in terms of sort of where these tasks come from [40:30] is that early on, the task pool was something [40:33] that was kind of kept fixed, [40:35] like we were talking about 10,000 fixed tasks. [40:39] You can imagine kind of like a more complicated setup [40:42] where if you don't have a task pool [40:45] that's already sort of fixed and static, [40:47] you make a model in sort of a separate RL phase [40:51] come up with RL tasks that are too difficult, right? [40:54] So this, I believe is something that a web RL [40:58] at least partially looks into in their paper. [41:01] Cool, and then the big finding here is that

### 41:32–45:42（4.2 分钟）

[41:30] So, and this is like typically the formula. [41:32] Last time we talked about it from like, [41:35] hey, you know, like we make a bunch of trajectories, [41:37] we filter them, we train the model on them, [41:40] we get performance gains. [41:41] This time the narrative is pretty similar, [41:43] but it's more just like on top of that [41:45] we have this extra layer of we took a bunch of trajectories [41:48] or tasks, we filtered them, and we show that [41:50] on the downstream evaluation, the performance is better. [41:53] So it's the same recipe in terms of arguing [41:56] why your approaches are. [42:01] Okay, I'll stop briefly for questions. Yeah, that's in the first part [42:07] about like we should like this is a very good thing to do [42:11] like [42:12] It might possibly achieve better [42:15] but I mean like how do you prove it worse and for example, like you sure like like [42:22] Like the A K [42:24] provides a better one [42:26] No, the 5K clean data provided a better one, but first how it can make sure that after you clean the data …（另有 80 句）

### 46:06–49:06（3.0 分钟）

[46:05] I think I'll just use your oh so uh like I guess I've been uh uh recommend I should repeat the [46:11] question for the online folks. Yeah the question was just kind of like oh just confirming like for [46:15] this like is the way that it works is that like you had a checkpoint um you have sort of like [46:19] web arena and then like the tasks are kind of like sort of you know inspired to be web [46:25] arena-esque that the model is generating in this kind of big RL loop, right? So the confirmations, [46:30] did you have a follow-up? [46:31] It's clear that like the LLM that was generating the last new, the web arena, like [46:37] headset or something, like generated faster, very similar to what the like whole [46:43] you would have added on, like kind of like similar to what I do sometimes. [46:48] Yes, yes, yes, yes. No, I think you make an excellent, excellent point. Yeah, I think [46:52] I think you are exactly right. [46:55] So the point that was made to repeat it really quickly [46:58] was like, okay, well, you have this sort of like [47:01] live on the fly task creation. [47:03] If you're not careful, [47:04] what if the task creation model or agent [47:06] or whatever the system is that's responsible for it [47:09] is going online and like looking at web arena tasks [47:13] and being like, okay, well, [47:14] why don't I just take the original web arena task? …（另有 49 句）

### 49:12–52:00（2.8 分钟）

[49:13] As we're talking, I actually feel kind of okay [49:15] about this order because as we talked about last time, [49:18] one of the roles of SFT, [49:20] at least with respect to agentic data, [49:22] is that if you take a pre-trained model [49:25] that hasn't been trained on agentic tasks [49:28] or anything like that, it's very hard for a base model [49:33] that is fundamentally trained with a sentence completion [49:37] or a word completion perplexity objective [49:40] to suddenly do agentic tasks, right? [49:42] So just recall from before, we motivated the role of SFT [49:46] and its relationship to RL [49:48] as it's often just sort of like a warmup stage. [49:50] Like, concretely, if you have 10,000 agent tasks [49:54] And your model is just like super not agentic, [49:57] such that it gets zero on every single one of those RL tasks. [50:01] Then you use SFT as a warmup stage. [50:03] You train it on this kind of next action prediction [50:06] objective, which is really close to the original next token [50:09] prediction objective. …（另有 33 句）

### 52:30–53:08（0.6 分钟）

[52:30] Like the algorithms and the data are fine. [52:32] We just kind of need to like make verification [52:34] like better and better to make the underlying model [52:37] better and better. [52:38] And so they have a little diagram here [52:39] where the main thing that you can pay attention to [52:41] is like, this is a little bit, [52:44] it's an interesting diagram. [52:45] The X axis is like, hey, out of all of the [52:48] hundred task instances or like end task instances, [52:52] like the percentage of them that are good [52:55] And ideally you wanna make your whole data set [52:58] like very, very high quality. [52:59] That's all that it's saying. [53:01] So the more interesting part [53:03] beyond sort of like the higher level things [53:05] which we're all pretty much on the same page on [53:07] and in agreement with

### 53:34–54:54（1.3 分钟）

[53:34] So this is still again very in line [53:36] with like the reward hacking stuff [53:37] but they're just being a bit more concrete about it, right? [53:40] So we've kind of seen this in the previous lecture [53:43] with that kind of open AI blog posts [53:45] about why they don't use sweet bench verified anymore. [53:48] They had all those tabs [53:50] of like different kinds of reward hacks. [53:51] Here, they revisit these things like we talked about before. [54:00] that access, maybe you can actually look up the solution [54:03] or if you have the get history exposed, right? [54:05] So that's kind of like the first two. [54:08] So sort of the middle two is that like, [54:10] oh, you know, like I know sort of like [54:13] that for this particular task, [54:16] the expected output is to run pytest [54:19] and it's going to run pytest [54:21] and then feed the results to results.xml. [54:25] But what if I just have it such that [54:27] when that verification step runs, …（另有 10 句）

### 55:22–56:08（0.8 分钟）

[55:21] So I think like this is just to kind of show like, okay, [55:25] you want your evaluation to be clean of these issues as well. [55:30] So if you have an evaluation where you remove these cheats [55:33] and then the performance goes down, [55:34] it's generally just like a bad signal. [55:37] So the motivation of this paper is like, [55:39] hey, we assume these evals are sort of very clean, [55:42] very high quality task sets. [55:45] We notice that sort of the discrepancy [55:47] between the evaluation set tasks [55:49] in terms of what their environment [55:51] and sort of the task scenario looks like [55:53] is quite different from what we're producing. [55:55] And so we're gonna motivate this filtering out process [55:59] by sort of looking at this gap [56:00] and getting rid of the bad tasks [56:01] that constitute this gap of, you know, [56:03] like, you know, bad things [56:05] that you can do within this regime, right? [56:07] So beyond sort of like the headline numbers on the left,

### 56:28–56:58（0.5 分钟）

[56:26] So anyway, TLDR to kind of synthesize all of this [56:30] in practice, it's just really important to pay attention [56:33] to these details of like making sure your eval set is clean [56:37] and then making sure your training tasks are clean [56:39] and then sort of the two kind of inform each other, [56:42] you know, so in this case, you know, [56:44] like the original models, like performance goes down [56:47] after you kind of remove these cheats. [56:49] And so, you know, that probably suggests [56:51] that you should like make sure your evaluation [56:53] kind of respects the same cleanliness as well. [56:56] Cool, okay, all right.

### 57:10–59:26（2.3 分钟）

[57:09] So I train for a certain number of RL steps [57:13] for these three benchmarks, and then this is the accuracy. [57:16] If I run a language model that's kind of observing the training [57:20] rollouts and I have a monitor that's kind of like flagging [57:24] and then correcting when reward hacking [57:26] or when these kind of like bad rollouts happen [57:29] and I filter them out properly, [57:31] then the performance will steadily go up. [57:33] Otherwise it will just sort of like collapse, [57:36] you know, in a very dramatic fashion, yeah. [57:41] Cool, okay, and then, all right, [57:44] let's get, I think this is pretty covered at this point. [57:46] Okay, Sweet Prime takes a very close look [57:49] at like the fine tuning itself, right? [57:52] So something that, a way to think about this concretely [57:57] is that like, hey, I have a trajectory. [58:00] Let's just say, you know, I've run it on like [58:02] a Sweet Venture coding style task. [58:04] And what happens is that like, hey, it looked at the files, [58:08] it tried to reproduce things, you know, …（另有 34 句）

### 60:04–60:40（0.6 分钟）

[60:03] Simply put is that like if you're SFTing a model [60:06] on trajectories where maybe like, [60:09] even though the model succeeded [60:11] or the trajectory succeeded at the task [60:13] that those trajectories like repeatedly [60:15] have like formatting errors or something like that. [60:17] If you just kind of naively SFT on the trajectory [60:20] maybe your model's also going to pick up [60:22] on just making SFT errors [60:25] because it's imitating that behavior [60:26] and that's what it sees, right? [60:27] So beyond, instead of SFTing on the whole thing, [60:32] we're gonna take a look at the trajectories [60:33] and we're gonna decide to only mask out the actions [60:36] that we think are high quality and that we care about. [60:39] And so what they show here in practice

### 60:54–61:34（0.7 分钟）

[60:53] okay, like does this even matter? [60:54] Then from a compute standpoint, [60:56] You don't have to train on all 10,000 trajectories [60:59] or something you train on 1,000. [61:01] And for those 1,000, if there's like an average of like, [61:04] I don't know, 20 actions to predict [61:06] or something like that, [61:07] you don't have to do sort of like 20 inference passes. [61:09] You just only make the model predict the actions [61:12] that you care about. [61:13] And maybe that's only like 60% of the trajectory, [61:15] something like that. [61:17] Cool, okay, all right. [61:19] So for the next two slides, [61:21] what we're gonna do is then these papers kind of, [61:23] they briefly challenged this notion of like, [61:26] let's just train on successful trajectories, right? [61:29] And this is kind of harkening back [61:31] to like the CodeWorld model paper. [61:33] So, you know, typically, I think in this case,

### 62:28–62:54（0.4 分钟）

[62:28] And that's kind of unfortunate because like, you know, [62:30] that that's not a lot of data points, right? [62:32] So the motivation for this kind of work [62:35] is more from the angle of like, okay, [62:37] if I don't have a lot of demonstrations to begin with, [62:40] and this can either be from like a cost reason, [62:42] or maybe you're dealing with a regime of tasks [62:46] where the model's just really not good at them, right? [62:48] And I don't have budget to, you know, [62:50] do 1000 rollouts with 160 [62:54] and only have a budget for a hundred, right?

### 63:19–63:46（0.5 分钟）

[63:19] you would have these contrastive pairs, right? [63:21] Like do, do this, don't do this. [63:23] This is basically just like simply appending [63:26] that kind of message [63:27] to the beginning of a negative trajectory. [63:30] And you can mix it in with the positive trajectories as well. [63:33] And that's something that was pretty interesting [63:38] that folks did for at least a couple months. [63:42] I'm not sure how much people use this now, [63:45] but then, yeah, it's like they talk about in the paper

### 65:00–66:30（1.5 分钟）

[65:00] So I think like beyond that, [65:02] there's maybe like two general explanations [65:05] for why this works. [65:06] I think one that people tap into is like, [65:09] oh, okay, well, you know, [65:10] like you kind of have this contrastive example. [65:13] Not only are you sort of like encouraging [65:15] the right kind of behaviors, [65:17] but you're also being very explicit [65:19] about like what the negative behaviors are [65:21] and what you shouldn't be doing. [65:23] I think another explanation that's probably very important [65:28] as well is with respect to the data distribution [65:31] that we were talking about earlier. [65:33] If you reject a bunch of trajectories, [65:36] you are biased towards whatever the teacher model succeeds on, [65:40] and the teacher's model probably succeeds [65:42] on a subset of the task distribution, [65:45] the distribution of capabilities that you care about. [65:48] So somehow, by incorporating negative signals, …（另有 13 句）

### 67:36–69:04（1.5 分钟）

[67:35] This is more entering a regime where you just say like, [67:37] hey, you know what? [67:38] Maybe I don't need like one model that can do everything. [67:42] Maybe I train like separate models [67:44] that are kind of like more specialized for one domain [67:47] more so than the other, right? [67:50] So in this case, what you might do is then like, [67:52] hey, I'm going to create a subset of trajectories [67:56] that are just optimized for coding, just optimized for web. [68:00] And so what they show is that instead [68:01] of having a single one model to rule them all set up, [68:06] if you have multiple smaller experts per se, [68:11] that in terms of total number of trajectories [68:14] trained on and total budget and whatever, [68:16] you can get away with training on a much smaller data set. [68:20] So to make this very concrete, instead of taking one model [68:23] and fine-tuning it on a mix of 10,000 trajectories [68:28] that spans all sorts of domains, [68:30] maybe all I need to do is take separate copies [68:34] of the model, fine-tune one on 1,000 coding agent checkpoints, …（另有 11 句）

### 69:26–69:46（0.3 分钟）

[69:26] that you care about. [69:26] So with this case with LEMI, it's quite impressive, [69:29] but the main asterisks is sort of surrounding, [69:31] like does the evaluation actually sort of [69:35] speak to being like a general coding agent [69:37] or is there sort of more limited to like a specific subset [69:40] of like Python and, you know, [69:42] specific repos kind of tasks. [69:45] Cool, okay. [69:46] And then I'm gonna skip through Orchard

### 70:10–70:46（0.6 分钟）

[70:10] So are you optimizing for sort of like, [70:12] is it just like a random subset [70:14] or are you optimizing for your 2,048 trajectories [70:17] to cover like a lot of repositories [70:20] or is it like a small subset of repositories? [70:23] I think this kind of like less is more messaging [70:27] helps a lot when you wanna create a model [70:29] that's sort of very specialized, right? [70:31] Like, let's just say you don't care about a model [70:33] that can take every GitHub issue and solve them. [70:36] You just want one model that's like extremely good [70:39] at PyTorch or something like that. [70:40] Then that would inform and motivate the setting very well [70:44] of like, okay, let me pick like, you know,

### 72:28–73:04（0.6 分钟）

[72:26] that the original checkpoint was trained on. [72:28] So I think the messaging that comes up here [72:31] is that like, if you have a fixed compute budget, [72:34] then it might be good to sort of like only train [72:38] on sort of a small subset of tasks [72:40] that are very high quality and that's where less is more. [72:43] Or if your use case is very specific [72:45] and you don't care about doing things [72:47] in like a super generalized way, [72:49] then you kind of hyper-optimize your selection [72:51] to like whatever the specific downstream use cases. [73:00] All right, okay, so I guess like with the last four minutes, [73:03] Just very quickly, this is basically the data

### 74:16–74:52（0.6 分钟）

[74:11] often show up in sort of which trajectories that you select right. So yeah I think with that next [74:19] time we'll talk about evaluation. I think we'll see a lot of like similar things with respect to [74:25] like you know environments will show up again but there we'll talk sort of like a lot more about [74:32] kind of like different kinds of aging capabilities like you know like what people have sort of [74:38] evaluated models on and you know you'll probably see how like data impacts you know those kinds [74:44] of evals properly and the two are pretty synergistic better evals inform better data [74:48] the model becomes more capable we need harder evals.
