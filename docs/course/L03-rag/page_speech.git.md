# L03 检索增强生成（RAG） · 全页底稿（63 页逐页讲稿）

> Retrieval-Augmented Generation (RAG)
> 课程：《Agent 工程进阶——Stanford CS329Z 中文改编》｜L03 · 全页底稿 · 逐页讲稿
> 这是**全页底稿**，不是精讲章：每页一张讲义图、讲义原文，以及该页每次出现时的讲稿。
> 页前/页后只取相邻页面之间的空档，分别截断到 20s / 20s；ASR 原样保留，术语与数字需人工复核。
> 后续批注直接写在每页的“本页讲解”之后，不删原始对齐记录。

## 统计

<details>
<summary>展开统计指标</summary>

| 指标 | 值 |
| --- | --- |
| 讲义页数 | 63 |
| 命中页 / 未命中页 | 56 / 7 |
| 页面出现次数 | 73 |
| 剔除的低质量命中 | 3 |
| 无投影时段 | 29 段 / 22.0 分钟 |

</details>

## 页面索引

<details>
<summary>展开页标题索引表</summary>

| 页 | 标题 | 命中 | 首次出现 |
| --- | --- | --- | --- |
| P01 | RAG + Agents | 0 | — |
| P02 | Announcements | 0 | — |
| P03 | Lecture Overview · Project (5 mins) | 1 | 00:12 |
| P04 | Pick A Topic that You’re Excited About | 1 | 00:20 |
| P05 | Pick A Topic that You’re Excited About | 1 | 00:54 |
| P06 | Example Topics for CS329Z Course Projects | 2 | 02:58 |
| P07 | Project Team and Key Considerations | 0 | — |
| P08 | Recommendations for Successful Projects | 1 | 04:50 |
| P09 | Lecture Overview · Project (5 mins) | 1 | 05:58 |
| P10 | Why Retrieval? | 1 | 06:54 |
| P11 | Using Retrieval to Overcome LMs’ Shortcomings | 1 | 08:02 |
| P12 | Retrieval Often Used in Open-Domain QA | 1 | 08:48 |
| P13 | Retriever-Reader Framework | 2 | 09:52 |
| P14 | Retrieval Augmented Generation (RAG) | 1 | 11:18 |
| P15 | Lecture Overview · Why RAG (5 mins) | 2 | 12:52 |
| P16 | Deep Dive into RAG | 1 | 13:08 |
| P17 | Deep Dive into RAG | 1 | 14:34 |
| P18 | Retriever: DPR | 1 | 15:14 |
| P19 | Generator: BART | 1 | 16:34 |
| P20 | RAG Performance on Open-Domain QA | 3 | 17:28 |
| P21 | Different Variants of RAG | 1 | 18:42 |
| P22 | Lecture Overview · Why RAG (5 mins) | 0 | — |
| P23 | What Makes A Good Retriever? Embeddings | 3 | 23:54 |
| P24 | Chunking: Basic Unit in Retrieval | 2 | 26:49 |
| P25 | Chunking: Same Text, Three Splits | 1 | 28:52 |
| P26 | Why Contextual Retrieval | 2 | 29:43 |
| P27 | Contextual Retrieval | 1 | 30:54 |
| P28 | Contextual Retrieval | 1 | 32:32 |
| P29 | Contextual Embeddings Reduced Retrieval Failure Rate | 1 | 33:12 |
| P30 | Late Chunking | 1 | 34:28 |
| P31 | Retrieval Results with Long Late Chunking for Different Chunk Sizes | 1 | 35:52 |
| P32 | Hierarchical/Tree-Structured Indexing: RAPTOR | 1 | 36:40 |
| P33 | Cinderella queries: Q1 “central theme of the story?” and Q2 “how did she find a happy endi | 1 | 37:54 |
| P34 | GraphRAG: query-focused over LLM-built graph | 2 | 38:48 |
| P35 | GraphRAG: More Variants (Han et al., 2025) | 1 | 39:52 |
| P36 | Vector Search | 1 | 45:50 |
| P37 | HNSW | 1 | 46:40 |
| P38 | HNSW | 1 | 47:58 |
| P39 | Lecture Overview · Why RAG (5 mins) | 1 | 48:46 |
| P40 | Different Types of Retrievers | 1 | 49:00 |
| P41 | BM25: the most widely used (even today) | 3 | 49:26 |
| P42 | IDF Comparison and Term Frequency Saturation | 2 | 51:18 |
| P43 | DPR: dense passage retrieval (Karpukhin et al., 2020) | 1 | 53:20 |
| P44 | DPR: dense passage retrieval (Karpukhin et al., 2020) | 2 | 54:14 |
| P45 | Scoring a Retriever: Hit@k, Failed@k, nDCG@k | 2 | 56:22 |
| P46 | Scoring a Retriever: MRR@k, Recall@k | 1 | 58:14 |
| P47 | DPR beats BM25 on 4 of 5 datasets (Karpukhin et al., 2020) | 1 | 58:36 |
| P48 | 1,000 QA pairs are enough to beat BM25 | 1 | 60:02 |
| P49 | Hybrid Search and Reciprocal Rank Fusion | 1 | 60:48 |
| P50 | Cross-Encoders and Reranking | 1 | 62:38 |
| P51 | Late Interaction: Score Tokens, Not Documents | 3 | 63:16 |
| P52 | General Architecture of ColBERT | 1 | 66:32 |
| P53 | ColBERT vs. Other Approaches | 1 | 67:06 |
| P54 | Fast vs Slow Retrievers | 1 | 67:28 |
| P55 | Lecture Overview · Why RAG (5 mins) | 0 | — |
| P56 | Agentic RAG: Retrieval inside the Loop | 1 | 68:56 |
| P57 | Self-RAG: Self-reflective RAG (Asai et al., 2024) | 1 | 69:26 |
| P58 | CRAG: a critic grades the retrieval (Yan et al., 2024) | 1 | 70:50 |
| P59 | Search-R1: learn the search policy with RL (Jin et al., 2025) · Search-R1 optimizes LLM reasoning trajectories | 1 | 72:00 |
| P60 | Search-R1: learn the search policy with RL (Jin et al., 2025) | 1 | 73:04 |
| P61 | Search-R1: learn the search policy with RL (Jin et al., 2025) | 0 | — |
| P62 | Lecture Overview · Why RAG (5 mins) | 1 | 74:40 |
| P63 | Issues with RAG | 0 | — |

</details>

## 逐页对照

### P01 — RAG + Agents

页面图：`slides/p001.png`（本地）｜飞书图文版 P001

> 讲义文字（节选）：CS 329Z:Engineering AI Agents RAG + Agents Diyi Yang

- 视频中**未稳定命中**该页，讲义文字（节选）：CS 329Z:Engineering AI Agents RAG + Agents Diyi Yang

### P02 — Announcements

页面图：`slides/p002.png`（本地）｜飞书图文版 P002

> 讲义文字（节选）：Announcements • Waitlist and Audit • Compute (see Canvas/email) • Office hours (hybrid: half Zoom; half in-person) • Homework 1 will be released on Oct 5 • Project proposal due on Oct 9 2

- 视频中**未稳定命中**该页，讲义文字（节选）：Announcements • Waitlist and Audit • Compute (see Canvas/email) • Office hours (hybrid: half Zoom; half in-person) • Homework 1 will be released on Oct 5 • Project proposal due on 

### P03 — Lecture Overview · Project (5 mins)

页面图：`slides/p003.png`（本地）｜飞书图文版 P003

> 讲义文字（节选）：Lecture Overview ●Project (5 mins) ●Why RAG (5 mins) ●The RAG pipeline (10 mins) ●Indexing: chunking, contextual retrieval (15 mins) ●Retrieval: BM25, DPR, ColBERT (20 mins) ●Agentic RAG: Self-RAG, Search-R1 (10 mins) ●Failure modes (15 mins) 3

**出现 1 · 00:12–00:20**（置信距离 4）

- **本页讲解**：[00:12] So I will start this lecture by giving you a quick overview of the projects, [00:17] since we already got a lot of questions.
- **页前语境**：[00:05] Okay. Uh, welcome to, uh, [00:07] lecture three. Uh, today we are going to cover RAG and the agents.
- **页后语境**：（无）

### P04 — Pick A Topic that You’re Excited About

页面图：`slides/p004.png`（本地）｜飞书图文版 P004

> 讲义文字（节选）：Pick A Topic that You’re Excited About • What task does your agent do? • What research question drives it? • What data or APIs does it need? • Which frameworks will you use? • How will you evaluate it? 4

**出现 1 · 00:20–00:54**（置信距离 4）

- **本页讲解**：[00:17] since we already got a lot of questions. [00:21] Um, overall, I think, uh, [00:23] the general rule of thumb before projects is that we really hope that you can pick [00:27] a topic that you are very, very excited yourself. [00:31] Um, so think about questions such as, [00:34] what task does your agent do? [00:36] What research questions drive it? [00:40] What kind of data or API we have to support it? [00:44] And which agentic frameworks you are going to use? [00:47] And more importantly, how would you evaluate that? [00:50] So those are some kind of guiding principles.
- **页前语境**：（无）
- **页后语境**：（无）

### P05 — Pick A Topic that You’re Excited About

页面图：`slides/p005.png`（本地）｜飞书图文版 P005

> 讲义文字（节选）：Pick A Topic that You’re Excited About • Goal: design, build, and evaluate an agentic system of your own  • Focus: building agents (retrieval, tool use, memory, multi-agent systems,  optimization), the data agents need, or evaluating and making agents safe. • Rigorous evaluation: • A demo that works

**出现 1 · 00:54–02:30**（置信距离 3）

- **本页讲解**：[00:50] So those are some kind of guiding principles. [00:54] And then related to this, [00:57] just to go a little bit deeper here, [00:59] the goal of this course or the goal of [01:02] The course project is to help you, [01:05] to enable you to design, build, [01:07] and evaluate agent systems of your own. [01:10] And the focus here, [01:12] we encourage you to think about the building agents, [01:15] your retrieval, tool use, memory, multi-agent systems, [01:19] different optimization, the hardness, [01:22] the data agents use, …（另有 26 句）
- **页前语境**：（无）
- **页后语境**：[02:34] To give you some kind of sample or example topics, [02:38] so if you read this long list, there [02:40] are a lot of exciting topics you can look at, [02:43] such as evaluating agents, cost, latency, safety, [02:48] beyond the task success. [02:50] You can think about how to adapt agents

### P06 — Example Topics for CS329Z Course Projects

页面图：`slides/p006.png`（本地）｜飞书图文版 P006

> 讲义文字（节选）：Example Topics for CS329Z Course Projects Research topics Evaluating agents on cost, latency, and safety Adapting to new tools, APIs, or UIs Robustness to prompt injection and tool errors Why agents misuse tools Learning tool use from little data Interpreting agent behaviors Long-tail and long-horiz

**出现 1 · 02:58–03:44**（文本对齐）

- **本页讲解**：[02:52] to new environments, new tools, new APIs, new UIs, [02:58] robustness of agents to prompt engi- [03:00] action, adversary attack, why agents misuse tools, [03:06] learning to use, learning a lot of capabilities for agents [03:09] from limited data, interpreting agent behaviors, long tail, [03:15] long horizon, edge cases related to agents, human agent [03:19] or agent-agent teaming, how can we [03:22] get a group of agents to work well with each other [03:25] and get agents and human workers to work together. [03:28] multi-agent systems around memory, planning, [03:32] oversight, reward hacking. [03:34] We'll have some lectures about safety later this quarter. …（另有 3 句）
- **页前语境**：[02:34] To give you some kind of sample or example topics, [02:38] so if you read this long list, there [02:40] are a lot of exciting topics you can look at, [02:43] such as evaluating agents, cost, latency, safety, [02:48] beyond the task success. [02:50] You can think about how to adapt agents
- **页后语境**：[03:47] we really hope that students could build agents [03:50] to make your life at Stanford much easier. [03:53] So you can think about building agents [03:56] that could read syllabus [03:58] and then put the deadlines to your calendar automatically. [04:01] You can think about course schedule optimizer [04:03] for next quarter.

**出现 2 · 03:42–04:30**（置信距离 6）

- **本页讲解**：[03:41] we do offer some kind of example ideas. [03:44] In the very beginning of designing this course, [03:47] we really hope that students could build agents [03:50] to make your life at Stanford much easier. [03:53] So you can think about building agents [03:56] that could read syllabus [03:58] and then put the deadlines to your calendar automatically. [04:01] You can think about course schedule optimizer [04:03] for next quarter. [04:05] You can think about research paper discovery [04:07] and the summarization agent, [04:09] campus event aggregator and the recommendation system. …（另有 6 句）
- **页前语境**：[03:22] get a group of agents to work well with each other [03:25] and get agents and human workers to work together. [03:28] multi-agent systems around memory, planning, [03:32] oversight, reward hacking. [03:34] We'll have some lectures about safety later this quarter. [03:40] If you read the website,
- **页后语境**：[04:33] but actually turn out to be very important [04:35] is you should always consider the availability of data, [04:39] agentic frameworks, computation, compute, and evaluation. [04:45] Missing any of them may lead your project [04:48] to be not as successful.

### P07 — Project Team and Key Considerations

页面图：`slides/p007.png`（本地）｜飞书图文版 P007

> 讲义文字（节选）：Project Team and Key Considerations  • Recommend 1-3 people  • Clearly divide the work among team members • Reach out to us if you need anything • Feel free to talk to your neighbors or use Ed Discussion • Consider the availability of data, agentic frameworks, computation,  and evaluation • Example 

- 视频中**未稳定命中**该页，讲义文字（节选）：Project Team and Key Considerations  • Recommend 1-3 people  • Clearly divide the work among team members • Reach out to us if you need anything • Feel free to talk to your neighbo

### P08 — Recommendations for Successful Projects

页面图：`slides/p008.png`（本地）｜飞书图文版 P008

> 讲义文字（节选）：Recommendations for Successful Projects • Start early and work on it every week rather than rushing at the end • Get your data first!  • Have a clear, well-defined research question (creative ones ++) • Results should teach us something • Present and visualize results well  • Come to office hours an

**出现 1 · 04:50–05:46**（置信距离 2）

- **本页讲解**：[04:51] Some final recommendations here. [04:53] So start earlier and work on it every week [04:57] rather than just like a ration in the final week. [05:00] Get your data first. [05:02] Make sure what kind of agentic application [05:04] you want to focus on, where you should get the data. [05:08] We recommend that you have a very clear, [05:10] well-defined research question. [05:12] Novel, creative questions are highly recommended. [05:17] You probably see that there is one sentence [05:20] that I voted here, is results should teach us something. [05:25] So I think you should use this as a guiding principle. …（另有 6 句）
- **页前语境**：[04:30] One manual recommendation here, [04:33] but actually turn out to be very important [04:35] is you should always consider the availability of data, [04:39] agentic frameworks, computation, compute, and evaluation. [04:45] Missing any of them may lead your project [04:48] to be not as successful.
- **页后语境**：[05:53] Okay, seems the content is very clear. [05:55] Now I'm going to move to the content today.

### P09 — Lecture Overview · Project (5 mins)

页面图：`slides/p009.png`（本地）｜飞书图文版 P009

> 讲义文字（节选）：Lecture Overview ●Project (5 mins) ●Why RAG (5 mins) ●The RAG pipeline (10 mins) ●Indexing: chunking, contextual retrieval (15 mins) ●Retrieval: BM25, DPR, ColBERT (20 mins) ●Agentic RAG: Self-RAG, Search-R1 (10 mins) ●Failure modes (15 mins) Learning Objective: learn how the RAG pipeline is built a

**出现 1 · 05:58–06:36**（置信距离 3）

- **本页讲解**：[05:55] Now I'm going to move to the content today. [05:59] We are going to focus. [06:00] some reg. I will first start with a motivation for reg, and [06:05] then we will go deep into the reg pipeline. We will talk about [06:09] some very detailed building components such as how you do [06:13] indexing, how to do retrieval, and agentic reg, as well as some [06:19] failure mode here. Let's get started. The learning [06:23] objective, as I wrote here, is by the end of this class, you [06:28] you should know how the pipeline is built, [06:31] where it breaks, what to index, and how to index, [06:35] and how to search it.
- **页前语境**：[05:45] Okay, any quick questions about projects? [05:53] Okay, seems the content is very clear.
- **页后语境**：[06:37] This lecture is related to your homework one. [06:41] Let's start with one example here [06:43] that many of you probably recognize. [06:47] If you ask LM, when office hours are least crowded, [06:53] and I think you'll get something like this,

### P10 — Why Retrieval?

页面图：`slides/p010.png`（本地）｜飞书图文版 P010

> 讲义文字（节选）：Why Retrieval?  “Which office hour this week is least crowded?” 10 LLMs Alone “Try the Wednesday  afternoon session -   midweek hours are  usually quietest.” LLMs + Retrieval  Retrieved: “Queue log, last 3 weeks —  Tue 4pm: 14 waiting avg; Thu 9am: 3.” “Thursday 9am — about 3  students ahead of you.

**出现 1 · 06:54–07:32**（置信距离 8）

- **本页讲解**：[06:53] and I think you'll get something like this, [06:55] where it tells you that try the Wednesday afternoon sessions, [06:59] Midweek office hours are usually quiet. [07:05] And they look fine. [07:07] It's a guess from the prior knowledge. [07:09] There's nothing behind it. [07:11] Now, if you give the same model with the Q-log [07:15] that we have recorded in terms of how many people show up [07:18] to office hours, it actually reads that Tuesday at 4 PM [07:23] had 14 people waiting, and Thursday at 9 only had three. [07:27] So it tells you that you should go to Thursday morning [07:30] office hour with those numbers.
- **页前语境**：[06:35] and how to search it. [06:37] This lecture is related to your homework one. [06:41] Let's start with one example here [06:43] that many of you probably recognize. [06:47] If you ask LM, when office hours are least crowded,
- **页后语境**：[07:32] The differences here is not about the fluency. [07:35] I think both answers are fluent here. [07:38] The difference is actually about the evidence. [07:41] The second response here, [07:43] it actually tell you the actual data [07:46] together with the mode response. [07:48] So the answer is something that you can actually check.

### P11 — Using Retrieval to Overcome LMs’ Shortcomings

页面图：`slides/p011.png`（本地）｜飞书图文版 P011

> 讲义文字（节选）：Using Retrieval to Overcome LMs’ Shortcomings • Instead of asking the LM to memorize everything, can we provide the  LM with relevant and useful content just-in-time? • Retrieval is a common mechanism for identifying such relevant  information. • Dynamic: it’s easy to update / add documents to your 

**出现 1 · 08:02–08:40**（置信距离 3）

- **本页讲解**：[08:01] In standard, we want them to think [08:03] about finding the relevant information just in time [08:07] at the moment where the model needed. [08:10] And retrieval is actually a mechanism [08:13] that achieve such goal here. [08:16] Two things I want you to remember. [08:18] First is that this is a dynamic process, [08:22] which means that when the facts change, [08:24] you updated the index, not the weights. [08:28] And then it's also very interpretable [08:31] because the model can point out [08:33] like where the document they fetch the information. …（另有 2 句）
- **页前语境**：[07:41] The second response here, [07:43] it actually tell you the actual data [07:46] together with the mode response. [07:48] So the answer is something that you can actually check. [07:53] So the idea behind the reg [07:54] or the design principle behind the reg [07:56] is that we do not want the models to memorize every symbol.
- **页后语境**：[08:42] we can actually go there and verify the answer. [08:47] So I want to start with a very classical setup.

### P12 — Retrieval Often Used in Open-Domain QA

页面图：`slides/p012.png`（本地）｜飞书图文版 P012

> 讲义文字（节选）：Retrieval Often Used in Open-Domain QA Document Reader Document  Retriever 833,500 https://github.com/facebookresearch/DrQA Chen et al., 2017. Reading Wikipedia to Answer Open-domain Questions How many of Warsaw's inhabitants spoke Polish in 1933?

**出现 1 · 08:48–09:28**（置信距离 8）

- **本页讲解**：[08:47] So I want to start with a very classical setup. [08:51] This is actually earlier days, [08:53] people are working on open domain question answering. [08:57] And there are two stage that's very similar to the RAG. [09:00] we are talking about today. [09:02] If you have a question coming in here, [09:05] there is going to be a documentary retriever [09:07] that runs over all possible Wikipedia pages [09:11] and then fetch a handful of articles. [09:15] And then the documentary reader takes those articles [09:18] and extracts the answer. [09:21] So here you can see the particular number here. …（另有 2 句）
- **页前语境**：[08:39] and it means that a human, if we want, [08:42] we can actually go there and verify the answer.
- **页后语境**：[09:34] does a very fine-grained processing on those few candidates. [09:39] You need to have both in order to get the task down here. [09:45] So if you go a little bit deep into the retriever reader framework, so let's just try to formulate

### P13 — Retriever-Reader Framework

页面图：`slides/p013.png`（本地）｜飞书图文版 P013

> 讲义文字（节选）：Retriever-Reader Framework  Input: a large collection of documents 𝒟= 𝐷1, 𝐷2, … , 𝐷𝑁 and 𝑄 Output: an answer string 𝐴 A reading comprehension problem! K is pre-defined (e.g., 100) Retriever: 𝑓(𝒟, 𝑄) ⟶𝑃1, … , 𝑃𝐾 Reader:    𝑔(𝑄, {𝑃1, … , 𝑃𝐾}) ⟶𝐴 Retriever = A standard TF-IDF information-retrieval spar

**出现 1 · 09:52–10:19**（文本对齐）

- **本页讲解**：[09:52] You have a large collection of documents, D here, this could be D1, D2, Dn here. [09:59] is in general very big, it could be millions of documents. And you do have a question. We [10:05] want the model to output an answer here. So if you use this formulation, what the retriever [10:12] does is that they actually try to retrieve key top ranked passages here. Key usually is
- **页前语境**：[09:27] The retriever basically narrow down millions of articles into a few, and then the reader [09:34] does a very fine-grained processing on those few candidates. [09:39] You need to have both in order to get the task down here. [09:45] So if you go a little bit deep into the retriever reader framework, so let's just try to formulate [09:51] them a little bit.
- **页后语境**：[10:19] very small, like 100, 50, or 10. And then your reader is going to read those top passages [10:26] is here, and then return you a specific answer.

**出现 2 · 10:30–11:08**（置信距离 1）

- **本页讲解**：[10:26] is here, and then return you a specific answer. [10:32] Very earlier days, the way how we implement a retriever [10:35] is actually a very standard TF-IDF processing. [10:40] This is through a fixed module. [10:43] And then the reader is actually where [10:45] a lot of the earlier neural network efforts were about. [10:49] So you can have your reader as a neural reading comprehension [10:52] model. [10:53] This could be trained on squad, which [10:56] refers to Stanford question answering data set [10:58] or other type of like question answering data sets. [11:02] Today, you can also use a zero-shot LIMs, …（另有 1 句）
- **页前语境**：[10:12] does is that they actually try to retrieve key top ranked passages here. Key usually is [10:19] very small, like 100, 50, or 10. And then your reader is going to read those top passages
- **页后语境**：[11:10] So this is the very classic retriever reader framework. [11:14] And now this comes to our main focus today

### P14 — Retrieval Augmented Generation (RAG)

页面图：`slides/p014.png`（本地）｜飞书图文版 P014

> 讲义文字（节选）：Retrieval Augmented Generation (RAG) See also works like REALM, DPR, etc.. [Lewis et al., 2021]

**出现 1 · 11:18–12:28**（置信距离 5）

- **本页讲解**：[11:14] And now this comes to our main focus today [11:19] called the retrieval augmented generation RAG here. [11:23] Let's just walk through this figure from left to right [11:25] before I unpack many of the components here. [11:29] So let's say we have a specific query x. [11:32] The query x actually goes into what we call [11:36] a query encoder, qx here. [11:39] The vector actually runs against the document index [11:43] with algorithms such as maximum inner product search, M-I-P-S. [11:48] This is the non-parametric process. [11:52] And then you got those like top key documents. [11:54] The top key documents will then go through this kind of generator p theta here. …（另有 10 句）
- **页前语境**：[11:05] chat GPT to do this kind of reader function. [11:10] So this is the very classic retriever reader framework.
- **页后语境**：[12:28] This is also the same model behind many different tasks. [12:34] So if you are curious about the question answering, [12:37] fact verification, even generating [12:39] like Jeopardy-ish questions, [12:41] I think this is a framework to use. [12:44] A lot of follow-up work was also built [12:47] on top of ideas of RAC.

### P15 — Lecture Overview · Why RAG (5 mins)

页面图：`slides/p015.png`（本地）｜飞书图文版 P015

> 讲义文字（节选）：Lecture Overview ●Why RAG (5 mins) ●The RAG pipeline (10 mins) ●Indexing: chunking, contextual retrieval (15 mins) ●Retrieval: BM25, DPR, ColBERT (20 mins) ●Agentic RAG: Self-RAG, Search-R1 (10 mins) ●Failure modes (15 mins) 15

**出现 1 · 12:52–13:08**（置信距离 5）

- **本页讲解**：[12:50] So this is a very quick intro to RAC. [12:55] Having known that why we need a RAC, [12:57] I'm not going to go through the detailed process. [13:01] What did the retriever does? [13:02] What did the generator does? [13:04] And then how are we going to train [13:05] those two components together?
- **页前语境**：[12:28] This is also the same model behind many different tasks. [12:34] So if you are curious about the question answering, [12:37] fact verification, even generating [12:39] like Jeopardy-ish questions, [12:41] I think this is a framework to use. [12:44] A lot of follow-up work was also built [12:47] on top of ideas of RAC.
- **页后语境**：（无）

**出现 2 · 23:34–23:54**（置信距离 3）

- **本页讲解**：[23:34] Now I want to go like one layer deeper. [23:37] This is actually a technique called indexing. [23:40] Basically, when you want to do retrieval, [23:42] you need to have the unit where you can, [23:44] like providing beddings for the unit. [23:46] And then how do we make sure that each trunk here [23:50] carries enough contacts to be found? [23:53] Um, so going back to what makes a good retriever.
- **页前语境**：[23:13] Uh, so I use BERT as one example here, [23:16] but, uh, we all know that the field has changed dramatically. [23:19] BERT is not as viewed as very historical. [23:22] Uh, so we are going to move to more, [23:24] more than matters just in a few slides. [23:27] Okay, I'm going to continue. [23:30] So I always love the questions.
- **页后语境**：（无）

### P16 — Deep Dive into RAG

页面图：`slides/p016.png`（本地）｜飞书图文版 P016

> 讲义文字（节选）：Deep Dive into RAG ● A retriever 𝑝(𝑧|𝑥) that returns the top-K passages for a query 𝑥 ● A generator 𝑝(𝑦|𝑥, 𝑧) that writes the answer one token at a time,  given the query 𝑥 and a retrieved passage 𝑧 16 Weight each passage's answer by how  likely the retriever rates that passage RAG-Sequence: pick on

**出现 1 · 13:08–14:34**（置信距离 2）

- **本页讲解**：[13:05] those two components together? [13:08] So right, you can think about them as two components. [13:13] As I mentioned, there is this retriever. [13:16] So basically, you have your context x, [13:19] and then you want to return the top k documents [13:23] for a specific query x. [13:26] the generator is going to write an answer, [13:29] one token at a time, giving the query x [13:32] and then what you have retrieved so far, [13:34] that's relevant to the current query. [13:37] So the high-level idea here can be really decomposed [13:40] as for my query x, what is the answer? …（另有 19 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P17 — Deep Dive into RAG

页面图：`slides/p017.png`（本地）｜飞书图文版 P017

> 讲义文字（节选）：Deep Dive into RAG ● A retriever 𝑝(𝑧|𝑥) that returns the top-K passages for a query 𝑥 ● A generator 𝑝(𝑦|𝑥, 𝑧) that writes the answer one token at a time,  given the query 𝑥 and a retrieved passage 𝑧 ● Jointly train the retriever and generator to minimize the negative  marginal log-likelihood σ𝑗−log 

**出现 1 · 14:34–14:56**（置信距离 5）

- **本页讲解**：[14:32] Let's go a little bit deeper here. [14:35] So once you have this kind of retriever and a generator, [14:38] we need to train this architecture. [14:41] This is actually done in a joint training fashion, [14:44] where we jointly train the retriever and generator [14:47] to really just minimize the negative likelihood here. [14:51] this is should be very familiar to many of you basically you have a ground truth
- **页前语境**：（无）
- **页后语境**：[14:57] answer and then you have a generator answer we are going to see whether [15:00] they match. That's the key idea here. Now let's go a little bit deeper into how [15:08] Retriever is learned and how to even represent the Retriever and the [15:13] generator. So in the classic RAG fashion, the Retriever is dense passage

### P18 — Retriever: DPR

页面图：`slides/p018.png`（本地）｜飞书图文版 P018

> 讲义文字（节选）：Retriever: DPR  ● A retriever 𝑝(𝑧|𝑥) that returns the top-K passages for a query 𝑥 18 𝑝(𝑧|𝑥) ∝exp(𝐝(𝑧)⊤𝐪(𝑥)) 𝐝(𝑧) = BERT𝑑(𝑧), 𝐪(𝑥) = BERT𝑞(𝑥) • top-𝑘(𝑝(· |𝑥)): the k highest-scoring passages, solved using   Maximum Inner Product Search (MIPS)

**出现 1 · 15:14–16:34**（置信距离 5）

- **本页讲解**：[15:13] generator. So in the classic RAG fashion, the Retriever is dense passage [15:20] Retriever here, DPR. We basically are going to use two BERT encoders here. [15:27] BERT was used frequently in earlier days, so basically what it does is that we are going [15:34] to pass the passage and the question to different BERT encoder here, so we get a query encoder. [15:43] We also get a document encoder, and then we look at the inner product of those two vectors. [15:51] This is basically the score we are going to use to rank documents. [15:57] Those passage vectors, they can be computed at once and then stored in index. [16:03] So this often is like in offline. [16:06] So at a query time, we only like encode the question and then run this MIPS search to [16:13] get the top key. [16:15] So basically, the document part is what we can actually process offline. [16:20] Then this exponential basically just like turns the score into a distribution over different …（另有 2 句）
- **页前语境**：[14:51] this is should be very familiar to many of you basically you have a ground truth [14:57] answer and then you have a generator answer we are going to see whether [15:00] they match. That's the key idea here. Now let's go a little bit deeper into how [15:08] Retriever is learned and how to even represent the Retriever and the
- **页后语境**：（无）

### P19 — Generator: BART

页面图：`slides/p019.png`（本地）｜飞书图文版 P019

> 讲义文字（节选）：Generator: BART  ● A generator 𝑝(𝑦|𝑥, 𝑧) that writes the answer one token at a time,  given the query 𝑥 and a retrieved passage 𝑧 ● The generator can be modeled using any encoder-decoder  ● 𝑥 and 𝑧 are concatenated when generating from BART  19

**出现 1 · 16:34–17:04**（置信距离 2）

- **本页讲解**：[16:28] And then that's what the sum on the RAG slides is about. [16:34] The generator part, again, this is a design choice. [16:37] You can actually try different types of setups. [16:40] I'm going to use BART, which is an earlier encoder-decoder architecture as an illustration [16:46] here. [16:47] But you can use any kind of sequence-to-sequence model here. [16:51] The input is very simple. [16:53] We basically concatenate the question [16:55] and then retrieve the passage. [16:57] And then we feed them into the encoder. [17:00] And then we let the decoder write the answer, [17:02] one token at each time.
- **页前语境**：（无）
- **页后语境**：[17:05] There is no like special architecture for retrieval. [17:09] And then the retrieve the passage [17:10] is just an actual text in the context. [17:15] And this is also why RAG can easily transfer [17:18] to modern LMs where we do the same thing [17:21] just with a prompt.

### P20 — RAG Performance on Open-Domain QA

页面图：`slides/p020.png`（本地）｜飞书图文版 P020

> 讲义文字（节选）：RAG Performance on Open-Domain QA  20 RAG on Natural Questions (NQ), TriviaQA  (TQA), WebQuestions (WQ) and  CuratedTrec (CT), using Exact Match score Human assessments for the  Jeopardy question  generation task

**出现 1 · 17:28–17:53**（文本对齐）

- **本页讲解**：[17:28] Again, this is a little bit more earlier days. [17:31] Today, I think a model performance [17:33] on those data sets are much higher. [17:36] There were like two or four data sets [17:40] that we use frequently. [17:42] Natural questions is from Google, [17:44] Trivial QA, web questions, and curated track here. [17:48] You can see that compared to just simple DPR [17:53] for the earlier algorithm,
- **页前语境**：[17:05] There is no like special architecture for retrieval. [17:09] And then the retrieve the passage [17:10] is just an actual text in the context. [17:15] And this is also why RAG can easily transfer [17:18] to modern LMs where we do the same thing [17:21] just with a prompt. [17:25] So let's look at some of the reg performance.
- **页后语境**：[17:55] right-based fashion actually lead to a lot of boost here.

**出现 2 · 18:00–18:20**（置信距离 2）

- **本页讲解**：[18:00] When you also give the output to humans, [18:03] to let humans read for the answers from RAG [18:07] versus from earlier part or other systems, [18:10] which one's better? [18:11] And you can see that from a factuality [18:15] or specificity perspective, [18:17] RAG is really the better most of the time.
- **页前语境**：[17:53] for the earlier algorithm, [17:55] right-based fashion actually lead to a lot of boost here.
- **页后语境**：[18:21] So I think it basically point out [18:24] the key contribution of RAG that is, [18:27] it literally does better grounding [18:29] compared to a lot of the systems we have. [18:32] Because the retrieved content is really doing the work for us. [18:38] So what I just went through is a very classic first RAG paper.

**出现 3 · 20:36–20:56**（置信距离 0）

- **本页讲解**：[20:33] Yeah, great question. Um, the question is, [20:37] in addition to performance comparison, [20:39] do we have any benchmarking of speed and the memory and even cost? [20:43] Um, so, uh, in later- in this, uh, [20:47] lecture I will mention some of the different components in terms of [20:50] latency and others when we compare those matters. I do think that this is a very key [20:56] difference. This is why when I was talking about like for the document in
- **页前语境**：[20:12] I think you can do a lot of design choices on top of those different components. [20:17] Before we move to the specific index, any quick question here? [20:22] For this slide, are you sure that we're performing better than the other models? [20:27] When something like that is sort of proposed for the first time, [20:30] do we also think of how much faster or slower it is? [20:32] Do we get that result?
- **页后语境**：[21:00] This is something we can actually process offline. [21:04] When we have more kind of encoders [21:06] that I'm going to talk about, [21:07] you will see that some of them [21:08] you can actually pre-compute them. [21:10] Some of the other BERT encoders, [21:13] you really cannot pre-compute them [21:15] because you need to put the context and document

### P21 — Different Variants of RAG

页面图：`slides/p021.png`（本地）｜飞书图文版 P021

> 讲义文字（节选）：Different Variants of RAG 22 (Gao et al, 2024)

**出现 1 · 18:42–20:10**（置信距离 4）

- **本页讲解**：[18:38] So what I just went through is a very classic first RAG paper. [18:43] And RAG actually has evolved significantly [18:47] in the last few years. [18:49] The very left side is the naive RAG fashion, [18:52] where you can see user query documents. [18:55] We do index. [18:56] We do retrieval. [18:58] And then we can query the model to answer it. [19:01] You can also add some kind of components [19:04] there to make RAG more sophisticated and more [19:07] powerful. [19:09] In the middle column, you can see that pre-retrieval, …（另有 19 句）
- **页前语境**：[18:21] So I think it basically point out [18:24] the key contribution of RAG that is, [18:27] it literally does better grounding [18:29] compared to a lot of the systems we have. [18:32] Because the retrieved content is really doing the work for us.
- **页后语境**：[20:12] I think you can do a lot of design choices on top of those different components. [20:17] Before we move to the specific index, any quick question here? [20:22] For this slide, are you sure that we're performing better than the other models? [20:27] When something like that is sort of proposed for the first time, [20:30] do we also think of how much faster or slower it is?

### P22 — Lecture Overview · Why RAG (5 mins)

页面图：`slides/p022.png`（本地）｜飞书图文版 P022

> 讲义文字（节选）：Lecture Overview ●Why RAG (5 mins) ●The RAG pipeline (10 mins) ●Indexing: chunking, contextual retrieval (15 mins) ●Retrieval: BM25, DPR, ColBERT (20 mins) ●Agentic RAG: Self-RAG, Search-R1 (10 mins) ●Failure modes (15 mins) 23

- 视频中**未稳定命中**该页，讲义文字（节选）：Lecture Overview ●Why RAG (5 mins) ●The RAG pipeline (10 mins) ●Indexing: chunking, contextual retrieval (15 mins) ●Retrieval: BM25, DPR, ColBERT (20 mins) ●Agentic RAG: Self-RAG, 

### P23 — What Makes A Good Retriever? Embeddings

页面图：`slides/p023.png`（本地）｜飞书图文版 P023

> 讲义文字（节选）：What Makes A Good Retriever? Embeddings Type Examples One vector covers Static word word2vec, GloVe a word type Contextual BERT, RoBERTa a token in context Passage Sentence-BERT, DPR, E5 a chunk Multimodal CLIP text or image, shared space Graph node2vec, GNN encoders a node or relation Retrieval nee

**出现 1 · 23:54–24:26**（置信距离 7）

- **本页讲解**：[23:53] Um, so going back to what makes a good retriever. [23:58] Uh, so still embedding is- [24:00] very popular. If you think about a static word, examples such as Word2Vec or GloVe, [24:07] which we covered at CS224M, here you are going to get embedding for each word, [24:13] for each token. You can also get a contextual embedding, such as you import. [24:19] You can also use different architecture here. Basically this token representation [24:24] is going to take care of the contacts. So if you have a word like a bank, in
- **页前语境**：（无）
- **页后语境**：[24:29] In this contextual fashion, [24:32] you are going to encode the financial connotation [24:36] versus bank on its own may have different meanings.

**出现 2 · 24:40–25:46**（置信距离 7）

- **本页讲解**：[24:36] versus bank on its own may have different meanings. [24:41] You can also use the passage as a unit here. [24:44] You can do sentence bert. [24:46] You can do DPR that I mentioned earlier. [24:48] You can also try different architecture here. [24:51] Then the unit here is not a word. [24:54] It's not a token. [24:55] It's actually like a segment of text. [24:59] You can also have multimodal information here, [25:02] for example, clip. [25:04] This actually provides both encodings [25:06] for text and image tokens. …（另有 12 句）
- **页前语境**：[24:24] is going to take care of the contacts. So if you have a word like a bank, in [24:29] In this contextual fashion, [24:32] you are going to encode the financial connotation
- **页后语境**：[25:49] or a lot of the design principles behind the reg [25:52] are still powerful is because they do apply [25:55] to a lot of like task, [25:57] as we will see in the next 10 minutes.

**出现 3 · 26:00–26:24**（置信距离 7）

- **本页讲解**：[25:57] as we will see in the next 10 minutes. [26:01] One thing that I do want to mention here is that [26:04] in order to make the retrieval good, [26:07] in addition to have a good embedding representation per chunk, [26:11] you also need a similarity metric. [26:14] In general, people just use cosine or like inner product here [26:19] and the simple approach actually work very well. [26:24] So now let's think about the chunking process here.
- **页前语境**：[25:46] This page is just to show you that the reason why reg, [25:49] or a lot of the design principles behind the reg [25:52] are still powerful is because they do apply [25:55] to a lot of like task,
- **页后语境**：[26:27] This is a basic unit in retrieval, [26:29] and you can imagine if I have a really, really long document, [26:33] how can I segment them into different pieces? [26:37] The first approach is very simple. [26:39] Let's just do a fixed size segmentation. [26:42] You can just segment based on size.

### P24 — Chunking: Basic Unit in Retrieval

页面图：`slides/p024.png`（本地）｜飞书图文版 P024

> 讲义文字（节选）：Chunking: Basic Unit in Retrieval  Fixed-size chunking:  ●Segment based on size (e.g., 100–500 tokens) ○Too small: the vector has no context ○Too large: one vector averages many topics ●Overlap: 10–20%; no sentence lost at chunk boundary  Semantic chunking: segment via logical boundaries (e.g., sent

**出现 1 · 26:49–27:17**（文本对齐）

- **本页讲解**：[26:44] I'm going to have 100 to 500 tokens per segment. [26:49] If the segment is very small, [26:51] then the vector does not have enough contacts. [26:54] if the segment is very large, [26:57] then a vector may carry our average. [27:00] many, many topics, that's also not good. [27:02] So we want something in the middle, [27:05] and that in the middle needs to be well-configured. [27:08] You may also want to think about that, [27:10] okay, if I have this segment and that segment, [27:14] how should I preserve information shared between them? [27:17] This is a technique called overlap.
- **页前语境**：[26:27] This is a basic unit in retrieval, [26:29] and you can imagine if I have a really, really long document, [26:33] how can I segment them into different pieces? [26:37] The first approach is very simple. [26:39] Let's just do a fixed size segmentation. [26:42] You can just segment based on size.
- **页后语境**：[27:19] In general, we are going to have 10 to 20% [27:22] of the tokens kind of overlap. [27:25] So those two intervals will have [27:27] some overlap with each other. [27:29] In this way, we can actually preserve some of the context [27:33] or sentence boundary information.

**出现 2 · 27:36–28:18**（置信距离 2）

- **本页讲解**：[27:33] or sentence boundary information. [27:37] Beyond that, you can also do some kind [27:39] of semantic segmentation, where you can just be like, [27:42] I'm going to just use this one sentence as one unit, [27:45] or this one paragraph as one unit. [27:48] Those are different design choices. [27:51] Beyond that, you can also do something [27:53] even more sophisticated. [27:55] For example, people do this context-enriched trunking, [27:59] where each segment actually carry additional metadata [28:03] or summaries from this particular segment. [28:08] Today, you can also get our arms to help. …（另有 2 句）
- **页前语境**：[27:17] This is a technique called overlap. [27:19] In general, we are going to have 10 to 20% [27:22] of the tokens kind of overlap. [27:25] So those two intervals will have [27:27] some overlap with each other. [27:29] In this way, we can actually preserve some of the context
- **页后语境**：[28:18] So in this way, you get something [28:19] that's very, very semantically meaningful. [28:24] Let me show you one example here [28:26] just to see how that really works. [28:28] Let's see you are curious about the grading and data line. [28:33] And then on my screen, this is an example. [28:36] Grading the project milestone is due week six.

### P25 — Chunking: Same Text, Three Splits

页面图：`slides/p025.png`（本地）｜飞书图文版 P025

> 讲义文字（节选）：Chunking: Same Text, Three Splits 26 Grading. The project milestone is due Week 6, Thursday 11:59pm. Late days may not be  applied to the milestone. The final report is due Week 10. Fixed-size chunking (50 tokens) … The project milestone is  due Week 6, Thursday 11:59pm. Late days may not be  applie

**出现 1 · 28:52–29:14**（置信距离 2）

- **本页讲解**：[28:51] of the original document. [28:53] If you do fixed size with overlap, [28:57] you will see that some of those information [28:59] actually overlap with each other. [29:01] This is a low level representation behind the scene. [29:05] And then if you want to do like semantic segmentation, [29:09] just based on headings of our website, [29:11] then you get an entire block here. [29:14] So this example is just to illustrate
- **页前语境**：[28:28] Let's see you are curious about the grading and data line. [28:33] And then on my screen, this is an example. [28:36] Grading the project milestone is due week six. [28:39] This is actually raw information. [28:40] Check our website for correct information. [28:44] So if you are going to only do fixed size trunking, [28:46] this is actually what you have. [28:48] You will just have this kind of different segments
- **页后语境**：[29:17] that different segmentation technique actually matters [29:20] when it comes to this very low level representation [29:23] for your retrieval unit. [29:27] If you are paying attention to the field, [29:30] Actually, one of the widely used techniques today [29:33] is called a contextual retrieval.

### P26 — Why Contextual Retrieval

页面图：`slides/p026.png`（本地）｜飞书图文版 P026

> 讲义文字（节选）：Why Contextual Retrieval  27 Chunk  “The company’s revenue grew by 3%  over the previous quarter.” Contextualized Chunk  “From ACME Corp’s Q2 2023 SEC  filing; Q1 2023 revenue was $314M.  The company’s revenue grew by 3%  over the previous quarter.” Query: “What was the revenue growth for ACME Corp 

**出现 1 · 29:43–30:10**（文本对齐）

- **本页讲解**：[29:43] And this is actually the perfect segment [29:45] we are going to find from the coppers. [29:48] But if you read this result, [29:51] this is actually not very intuitive [29:54] because which company is this the company here? [29:58] which quarter are we talking about? [30:00] This segment does not really carry much information. [30:05] Our query actually asked for this specific company, [30:08] specific culture, specific year,
- **页前语境**：[29:23] for your retrieval unit. [29:27] If you are paying attention to the field, [29:30] Actually, one of the widely used techniques today [29:33] is called a contextual retrieval. [29:36] So if you read this query, [29:37] what was the revenue growth for ACME cop in Q2, 2023?
- **页后语境**：[30:10] and all of those information are just not there [30:13] in my retrieve the content here. [30:16] So how about we can actually have a mechanism

**出现 2 · 30:18–30:44**（置信距离 8）

- **本页讲解**：[30:16] So how about we can actually have a mechanism [30:18] to put those words back? [30:20] So on the right, what if the retrieve the segment for me [30:24] is actually those words highlighted in yellow here, [30:28] and then followed by the original segment of content. [30:32] If we can have this, [30:33] now we have both the company [30:36] and the timing information in the text, [30:39] and then my vector index or my keyword index [30:43] can now just match with each other.
- **页前语境**：[30:08] specific culture, specific year, [30:10] and all of those information are just not there [30:13] in my retrieve the content here.
- **页后语境**：[30:45] So if we could have this, that's amazing. [30:47] How can we achieve that? [30:52] This is a technique proposed by Anthropic.

### P27 — Contextual Retrieval

页面图：`slides/p027.png`（本地）｜飞书图文版 P027

> 讲义文字（节选）：Contextual Retrieval   28 https://www.anthropic.com/engineering/contextual-retrieval Hybrid retrieval: embeddings  catch meaning, TF- IDF/BM25 catches exact  terms; results are merged

**出现 1 · 30:54–32:02**（置信距离 3）

- **本页讲解**：[30:52] This is a technique proposed by Anthropic. [30:55] So basically, for each segment, [30:57] we are going to run a prompt over the whole document [31:01] and get back around five zero to 100 tokens of the contacts [31:06] and then prepend it to the segment themselves. [31:11] And then we can index this contextualized segment twice. [31:16] First time we'll just run them through embedding model [31:19] where we can gather their vector representation. [31:23] The other is that we are going to put it into a BM25 here [31:27] to get their sparse index. [31:30] Probably you'll notice that we actually did it twice. [31:33] Why do we need both of them? …（另有 9 句）
- **页前语境**：[30:43] can now just match with each other. [30:45] So if we could have this, that's amazing. [30:47] How can we achieve that?
- **页后语境**：[32:03] One thing I do want to mention, as you can imagine, [32:06] that is, if you are going to give a prompt [32:09] and then to add this additional contacts, [32:12] then you basically need to pay a cost per search, per segment. [32:18] And then this is actually something quite expensive [32:21] just to think about.

### P28 — Contextual Retrieval

页面图：`slides/p028.png`（本地）｜飞书图文版 P028

> 讲义文字（节选）：Contextual Retrieval   29 https://www.anthropic.com/engineering/contextual-retrieval {{WHOLE_DOCUMENT}}  Here is the chunk we want to situate  within the whole document  {{CHUNK_CONTENT}}  Please give a short succinct context to  situate this chunk within the overall  document for the purposes of im

**出现 1 · 32:32–32:56**（置信距离 3）

- **本页讲解**：[32:31] Well, you write a prompt, [32:33] and this is actually what it'll look like. [32:35] You basically tell the model that here is the trunk [32:39] we want to situate within the whole document. [32:42] Please give a short, sufficient context [32:46] to situate this trunk with the overall document. [32:49] So you basically write a prompt, [32:51] and then the LM actually scan the entire documents, [32:54] give you a summary of the context.
- **页前语境**：[32:09] and then to add this additional contacts, [32:12] then you basically need to pay a cost per search, per segment. [32:18] And then this is actually something quite expensive [32:21] just to think about. [32:24] Now comes to the exciting moment. [32:27] how do you really achieve this kind of context?
- **页后语境**：[32:57] Not so sophisticated is here and I think [33:00] like now you really leverage the overall contacts and then you also have the specific segment, [33:06] you combine both of them, now we are good. Compared to a lot of the classic approach,

### P29 — Contextual Embeddings Reduced Retrieval Failure Rate

页面图：`slides/p029.png`（本地）｜飞书图文版 P029

> 讲义文字（节选）：Contextual Embeddings Reduced Retrieval Failure Rate 30

**出现 1 · 33:12–34:14**（置信距离 3）

- **本页讲解**：[33:06] you combine both of them, now we are good. Compared to a lot of the classic approach, [33:15] researchers show that contextual embeddings actually reduce retrieve failure rate. [33:23] So this metric I'm going to mention it in a few slides later, but they quantify this [33:29] field retrieval at 20. That is, if you look at the top 20 results, how many of them fail? [33:38] And then you can see that compared to embedding, contextual embedding actually drop the error rate [33:45] from 5.7 to 3.7. And then this is a combination, the hybrid approach, it also drops from 5 to 2.9. [33:55] So it's actually pretty, um, like, uh, useful. [33:59] And, uh, also, [34:01] I think that you already noticed that, uh, [34:03] having both embedding, [34:05] like UE's, uh, embeddings and also BM25, [34:09] the combination of them actually give us much better performance. …（另有 1 句）
- **页前语境**：[32:54] give you a summary of the context. [32:57] Not so sophisticated is here and I think [33:00] like now you really leverage the overall contacts and then you also have the specific segment,
- **页后语境**：[34:15] more kind of like a modern approach of doing, uh, retrieval. [34:19] Uh, the last thing that I- or maybe not the last. [34:22] One of the last thing I'm going to mention here [34:25] is this technique called late trunking here.

### P30 — Late Chunking

页面图：`slides/p030.png`（本地）｜飞书图文版 P030

> 讲义文字（节选）：Late Chunking  • Late chunking: embed the  whole document with a long- context encoder; then mean- pool the token vectors within  each chunk’s span • Compared to Contextual  Retrieval: no LLM call and no  added tokens per chunk; the  context is carried in the vector 31 (Günther et al., 2024)

**出现 1 · 34:28–35:32**（置信距离 1）

- **本页讲解**：[34:25] is this technique called late trunking here. [34:29] So let's just look at the picture. [34:31] The naive segmentation I talked so far [34:34] is that you have a long document, [34:36] and then we segment them into different components. [34:39] And then for each component, we are [34:41] going to get their embeddings, and that's [34:44] going to be the unit we used for retrieval. [34:46] So late trunking was asking, well, [34:49] if you do this segmentation, you really [34:52] lose the idea of the entire document, right? [34:55] because if you tick each of them separately, …（另有 13 句）
- **页前语境**：[34:12] So this is about, uh, [34:15] more kind of like a modern approach of doing, uh, retrieval. [34:19] Uh, the last thing that I- or maybe not the last. [34:22] One of the last thing I'm going to mention here
- **页后语境**：[35:33] So this is why you get like a richer information [35:35] from this kind of segmentation. [35:39] Just to quickly show you, [35:41] I think if you look at the naive versus late trunking here, [35:45] you definitely see much better performance [35:48] from this kind of document level enrichment.

### P31 — Retrieval Results with Long Late Chunking for Different Chunk Sizes

页面图：`slides/p031.png`（本地）｜飞书图文版 P031

> 讲义文字（节选）：Retrieval Results with Long Late Chunking for Different Chunk Sizes 32

**出现 1 · 35:52–36:06**（置信距离 0）

- **本页讲解**：[35:48] from this kind of document level enrichment. [35:52] One thing that I'm going to point out [35:55] is if you notice this trend here. [35:59] So the... [36:00] improvement from lead trunking is actually the largest when your trunk size is small.
- **页前语境**：[35:33] So this is why you get like a richer information [35:35] from this kind of segmentation. [35:39] Just to quickly show you, [35:41] I think if you look at the naive versus late trunking here, [35:45] you definitely see much better performance
- **页后语境**：[36:07] This makes sense, right? [36:09] Because if the size, the segmented size is already very big, then this kind of lead trunking [36:15] is not going to add a lot of information. [36:17] If the size is very small, then this kind of embedding from the document is going to [36:22] bring in a lot, a lot of value. [36:24] So this is something to kind of think about from a practical perspective.

### P32 — Hierarchical/Tree-Structured Indexing: RAPTOR

页面图：`slides/p032.png`（本地）｜飞书图文版 P032

> 讲义文字（节选）：Hierarchical/Tree-Structured Indexing: RAPTOR 33 • For questions whose answer is spread across a document, single chunk representation can’t help  • Build a tree, bottom up: embed chunks → cluster them → summarize each cluster with an LLM  → embed the summaries → repeat • Retrieve across levels: a d

**出现 1 · 36:40–37:54**（置信距离 2）

- **本页讲解**：[36:39] Uh, well, we all learned data structures, uh, algorithms. [36:44] So, so far it's like a very sequential, [36:46] we just cut them into smaller pieces. [36:49] What if we can actually make them more hierarchical, tree-based? [36:53] We can leverage very nice, uh, [36:55] properties of, of structures. [36:58] So this is actually a research from Stanford called, uh, [37:01] Basically, what we are going to do is that for questions whose answer is kind of spread [37:09] across the document, a single segment may not be very helpful. [37:15] So how about we actually take a hierarchical approach here. [37:18] We can build a tree, bottom app. [37:21] First we'll embed each segment, and then we can class them. …（另有 4 句）
- **页前语境**：[36:17] If the size is very small, then this kind of embedding from the document is going to [36:22] bring in a lot, a lot of value. [36:24] So this is something to kind of think about from a practical perspective. [36:28] Okay, now let's go a step further. [36:32] Uh, this is actually a very interesting topic, [36:35] uh, even just for a very specific component to call the indexing.
- **页后语境**：（无）

### P33 — Cinderella queries: Q1 “central theme of the story?” and Q2 “how did she find a happy endi

页面图：`slides/p033.png`（本地）｜飞书图文版 P033

> 讲义文字（节选）：Cinderella queries: Q1 “central theme of the story?” and Q2 “how did she find a happy ending?” Highlighted = RAPTOR’s selection; arrows = DPR’s leaves.  RAPTOR’s context usually already contains DPR’s, directly or inside a summary. Hierarchical/Tree-Structured Indexing: RAPTOR

**出现 1 · 37:54–38:38**（置信距离 2）

- **本页讲解**：[37:47] a summary node that's like one layer up. If you read a specific example here, let's see [37:57] For Cinderella, we have two questions. [38:00] What is the central theme of the story [38:02] and how did she find a happy ending? [38:05] Okay, so if you read this kind of like arrows here, DPR, [38:09] you can see that it only retrieved [38:11] those specific leaf node here. [38:14] But then in the peptor example, [38:16] it actually, the boxes we highlighted, [38:19] it actually find those kind of higher level box [38:22] to represent the information. [38:24] Especially for the second question, …（另有 4 句）
- **页前语境**：（无）
- **页后语境**：[38:39] If you follow this kind of data structure, [38:42] we now talk about sequence, we talk about tree, [38:45] let's go a step further into graph.

### P34 — GraphRAG: query-focused over LLM-built graph

页面图：`slides/p034.png`（本地）｜飞书图文版 P034

> 讲义文字（节选）：GraphRAG: query-focused over LLM-built graph (Edge et al., 2024) Graph communities detected

**出现 1 · 38:48–39:52**（置信距离 4）

- **本页讲解**：[38:45] let's go a step further into graph. [38:49] So you can also think about how to really make sure [38:52] that we really leverage this kind of high level information. [38:57] since some questions are not about one specific. [39:00] a paragraph or even not one document, they need to be synthesized across many documents. [39:09] No specific trunk or segment will give you that answer. So then what if we can actually build a [39:15] knowledge graph first? At indexing time, we just segment the documents, ask LIMs to get all the [39:22] entities and then the relationship between them, we can then connect them into a graph. So now [39:28] how you can actually do like graph clusterings, [39:31] like different community detection algorithm here. [39:34] At query time, we do not search segments. [39:38] We are going to ask each community, …（另有 3 句）
- **页前语境**：[38:32] So that requires multiple layer of semantic processing. [38:39] If you follow this kind of data structure, [38:42] we now talk about sequence, we talk about tree,
- **页后语境**：（无）

**出现 2 · 41:38–41:56**（置信距离 4）

- **本页讲解**：[41:33] It's more from a community perspective. This is why you want to actually maybe segment them based [41:39] on some kind of themes, topics, and then do this kind of question answering with that. [41:45] So, as we go more and more sophisticated, it's actually designed to answer more higher-level [41:53] questions rather than exact answer match. [41:56] However, you can imagine, going back to some of the earlier question.
- **页前语境**：[41:15] so that we can get something higher level. A graph means that maybe it's not even within [41:21] the same document. You probably need like 10 documents to figure out how the public perceive [41:27] a specific topic. For questions like that, you want to really look over many different documents.
- **页后语境**：[42:00] different trunking algorithm also carry with cost. [42:04] This is why, like today, [42:06] if you think about the commercial or a lot of the large-scale QA systems, [42:11] they still prefer some of the earlier technique that I mentioned, [42:15] since it's very fast. [42:16] It covers majority of the questions we have. Yes.

### P35 — GraphRAG: More Variants (Han et al., 2025)

页面图：`slides/p035.png`（本地）｜飞书图文版 P035

> 讲义文字（节选）：GraphRAG: More Variants (Han et al., 2025) 36

**出现 1 · 39:52–40:24**（置信距离 5）

- **本页讲解**：[39:52] To kind of summarize, this is the last page here. [39:57] In terms of graph reg, [39:58] I think the reason why this is powerful [40:01] is because you can really index across rich modalities. [40:06] Not only text, image, you can even apply the two [40:11] like biology structures, molecules, social network, [40:14] citation network, knowledge graph. [40:17] So this is why the design principle behind the rag [40:21] can be really, really generalizable.
- **页前语境**：（无）
- **页后语境**：[40:24] Okay, I think that there was a question. [40:27] Yeah. [40:28] So with these more complex structures where we're not actually comparing against every chunk, [40:34] is it harder to answer some questions that are really specific, [40:38] because it's not actually looking at the level that actually is a code of information, [40:42] is that what you're saying? [40:43] Yeah, so the question is about why we need this very sophisticated segmentation approach.

### P36 — Vector Search

页面图：`slides/p036.png`（本地）｜飞书图文版 P036

> 讲义文字（节选）：Vector Search • The task: given a query vector, return the top-k of N chunk vectors • Exact search: brute-force scan, 𝑂(𝑁⋅𝑑) per query • Approximate nearest neighbor (ANN): trade a little recall for a lot of speed ○Inverted File Index (IVF): cluster the index, probe only the nearest centroids ○Produ

**出现 1 · 45:50–46:40**（置信距离 6）

- **本页讲解**：[45:51] Again, like you can actually use [45:53] approximate algorithm here. [45:55] People use approximate nearest neighbor [45:58] like ANN here, you treat a little bit of recall [46:01] with a lot of speed. [46:03] So we do not need to search everything. [46:05] We only need to search for a small region. [46:09] Different techniques have been proposed, [46:12] such as FVF here, you basically cluster the index [46:16] and you only do search probe [46:19] in a nearness neighbor region. [46:22] You can also do quantization here. …（另有 6 句）
- **页前语境**：[45:29] you can definitely do an exact search. [45:31] This is going to be a very brute force process [45:34] where if you have earned documents and then D dimension, [45:38] your complexity is like O and D here. [45:41] N is in general like, I don't know, [45:44] like millions of records. [45:45] So it's going to be very, very expensive [45:48] if you do exact search.
- **页后语境**：（无）

### P37 — HNSW

页面图：`slides/p037.png`（本地）｜飞书图文版 P037

> 讲义文字（节选）：HNSW  (Hierarchical Navigable Small World )  • Layers: all vectors at the  bottom, thinner samples above • Search: start at the top, greedy  hop toward the query, drop a  layer when stuck • Fast: ~log N hops, high recall

**出现 1 · 46:40–47:46**（置信距离 2）

- **本页讲解**：[46:39] Hierarchical Navigable Small World. [46:43] This is actually one of the widely used approach. [46:46] I will share the high level idea here, [46:48] but happy to talk about the details. [46:51] So what this does is that since it's really hard [46:54] to do exact search. [46:56] What if we kind of arranged information [46:59] at different layers? [47:01] So different layers, first all vectors we have [47:05] will be in layer zero, so they are all at the bottom. [47:09] As you move a little bit higher level, [47:12] you have fewer and fewer samples. …（另有 11 句）
- **页前语境**：（无）
- **页后语境**：[47:47] If you are curious, like, okay, [47:48] how is this actually constructed? [47:50] I recommend that you read the algorithm yourself. [47:54] It's actually a very interesting random algorithm here.

### P38 — HNSW

页面图：`slides/p038.png`（本地）｜飞书图文版 P038

> 讲义文字（节选）：HNSW  How the graph is built (backup) • Insert one vector at a time • Pick its top layer at random: most  nodes stay in layer 0, few reach the top • Link it at each layer: M nearest  neighbors, plus a heuristic link across to  another cluster so the greedy walk  cannot get trapped

**出现 1 · 47:58–48:26**（置信距离 3）

- **本页讲解**：[47:54] It's actually a very interesting random algorithm here. [47:58] You basically insert a vector. [48:00] at each time and then you pick its top layer at random. Most of node will stay at the layer 0 [48:07] and then few nodes will reach the top and then you basically link it at each layer. [48:13] The nearest neighbors and then the heuristic link across to another cluster so that the [48:19] grid you walk across those different layers can happen and then you do not trap a specific node [48:25] in a specific layer. So you can basically construct a layered representation. And then when you do the
- **页前语境**：[47:45] This is the HNSW. [47:47] If you are curious, like, okay, [47:48] how is this actually constructed? [47:50] I recommend that you read the algorithm yourself.
- **页后语境**：[48:30] search, you go from the top layer to middle layer to the bottom layer. Okay, so this actually concludes [48:39] our indexing. This is again, a very kind of like specific component behind the rack. [48:46] Yeah, and then I'm not going to go towards retrieval. This is actually a component that

### P39 — Lecture Overview · Why RAG (5 mins)

页面图：`slides/p039.png`（本地）｜飞书图文版 P039

> 讲义文字（节选）：Lecture Overview ●Why RAG (5 mins) ●The RAG pipeline (10 mins) ●Indexing: chunking, contextual retrieval (15 mins) ●Retrieval: BM25, DPR, ColBERT (20 mins) ●Agentic RAG: Self-RAG, Search-R1 (10 mins) ●Failure modes (15 mins) 40

**出现 1 · 48:46–49:00**（置信距离 4）

- **本页讲解**：[48:46] Yeah, and then I'm not going to go towards retrieval. This is actually a component that [48:52] answers a lot of the questions about why we need a DPR, do we still need a bird, what are some kind [48:58] of other choices here. So first, let's talk about different type of retrievers. I already mentioned
- **页前语境**：[48:25] in a specific layer. So you can basically construct a layered representation. And then when you do the [48:30] search, you go from the top layer to middle layer to the bottom layer. Okay, so this actually concludes [48:39] our indexing. This is again, a very kind of like specific component behind the rack.
- **页后语境**：（无）

### P40 — Different Types of Retrievers

页面图：`slides/p040.png`（本地）｜飞书图文版 P040

> 讲义文字（节选）：Different Types of Retrievers How should we retrieve relevant passages for our retrieval system? ● Word-overlap (BM25)  ● Vector retrieval (DPR, Sentence vectors) ● Other, neural systems (ColBERT)

**出现 1 · 49:00–49:26**（置信距离 4）

- **本页讲解**：[48:58] of other choices here. So first, let's talk about different type of retrievers. I already mentioned [49:06] those terms, you already see DPR, you can do sentence vectors, you can also do word overlap, [49:13] BM25, you can use neural systems, you can use LMs, those are just like a different type of [49:20] of retrievers we can have. [49:22] So let's look at the BM25.
- **页前语境**：（无）
- **页后语境**：（无）

### P41 — BM25: the most widely used (even today)

页面图：`slides/p041.png`（本地）｜飞书图文版 P041

> 讲义文字（节选）：BM25:  the most widely used (even today) score(𝐷, 𝑄) = ෍ 𝑖=1 𝑛 IDF(𝑞𝑖) · 𝑓(𝑞𝑖, 𝐷) · 𝑘1 + 1 𝑓(𝑞𝑖, 𝐷) + 𝑘1 · 1 − 𝑏 + 𝑏 · |𝐷| avgdl IDF(𝑞𝑖) = ln 𝑁 − 𝑛(𝑞𝑖) + 0.5 𝑛(𝑞𝑖) + 0.5 How often 𝑞𝑖 occurs in 𝐷 Doc length vs. the average Docs in the collection Docs that contain 𝑞𝑖 How rare 𝑞𝑖 is

**出现 1 · 49:26–50:38**（置信距离 4）

- **本页讲解**：[49:22] So let's look at the BM25. [49:26] This is, again, the most widely used approach. [49:30] Very, very classic. [49:31] It's from 1990s. [49:33] And it's still the baseline that every retriever paper [49:36] reports today. [49:39] I'm going to show you the results. [49:41] This is literally a TF-IDF-ish setup. [49:45] So NASA is very sophisticated here. [49:48] We are just going to go through this one by one. [49:52] So if you read this kind of score, BM25 score here, [49:56] it's literally two components. …（另有 10 句）
- **页前语境**：（无）
- **页后语境**：[50:40] choices here. [50:42] there are different variants of this. [50:45] The good thing about BM25 is that there is no training, [50:48] no vector, and it's very hard to beat [50:51] exact term representation. [50:56] So, I want to provide you some kind of intuitions

**出现 2 · 50:56–51:18**（置信距离 4）

- **本页讲解**：[50:56] So, I want to provide you some kind of intuitions [50:59] because if you look. [51:00] at this, it definitely feels like, okay, this is so complicated. How did they come up with [51:06] key one here? What exactly is doing with this kind of IDF? So instead of walk you through with the [51:13] terms, let's look at some intuitions behind this. So IDF, let's just take them as a whole.
- **页前语境**：[50:38] I'm now going to go deep into those different parameter [50:40] choices here. [50:42] there are different variants of this. [50:45] The good thing about BM25 is that there is no training, [50:48] no vector, and it's very hard to beat [50:51] exact term representation.
- **页后语境**：（无）

**出现 3 · 52:08–52:16**（置信距离 5）

- **本页讲解**：[52:05] The term frequency, in the earlier thing, [52:08] you'll see this big box here refers to term frequency. [52:13] It has some kind of normalization with key one here. [52:16] So let's just look at what a key one is doing.
- **页前语境**：（无）
- **页后语境**：（无）

### P42 — IDF Comparison and Term Frequency Saturation

页面图：`slides/p042.png`（本地）｜飞书图文版 P042

> 讲义文字（节选）：IDF Comparison and Term Frequency Saturation Figure credit to https://mbrenndoerfer.com/writing/bm25-search-algorithm-elasticsearch-implementation

**出现 1 · 51:18–52:08**（置信距离 6）

- **本页讲解**：[51:13] terms, let's look at some intuitions behind this. So IDF, let's just take them as a whole. [51:20] If you read the left side, so the x axis is a document frequency. That is how often a term [51:27] occurs in document. And then the y-axis will plot the IDF score. So, as you can see, BM25 here, [51:38] this line, it definitely has two shapes. So, when it is like less than 50% of the document, [51:48] the term has a positive value. When a term occurs more than half of the documents, [51:54] it actually receive an active value. [51:56] So this is actually what we want. [51:58] We want to find a sense that's very unique to the query. [52:01] So this is an intuition behind the IDF score here. [52:05] The term frequency, in the earlier thing,
- **页前语境**：（无）
- **页后语境**：（无）

**出现 2 · 52:16–53:08**（置信距离 8）

- **本页讲解**：[52:16] So let's just look at what a key one is doing. [52:19] If key one is very small, [52:20] like 0.5 here, so that's the bottom line. [52:23] versus key one is five, which is the top line. [52:28] This literally tells us about the term frequency saturation. [52:33] You can see that each term actually starts at one here [52:37] for a single mention. [52:38] And then a higher key one will give more credits [52:42] for repeats before it flattens. [52:45] Small key one here is nearly like a binary. [52:49] So the word is there or it is not. [52:51] So if you look at this, …（另有 5 句）
- **页前语境**：（无）
- **页后语境**：[53:09] Okay, so this is just a very classic, [53:12] as I mentioned, like a very fast approach [53:14] to process information. [53:17] Now, if we go to this kind of DPR stage,

### P43 — DPR: dense passage retrieval (Karpukhin et al., 2020)

页面图：`slides/p043.png`（本地）｜飞书图文版 P043

> 讲义文字（节选）：DPR: dense passage retrieval (Karpukhin et al., 2020)  44

**出现 1 · 53:20–54:14**（置信距离 5）

- **本页讲解**：[53:17] Now, if we go to this kind of DPR stage, [53:20] this passage retrieval here. In the offline, what we do is that for different passages, [53:26] we pass them through an encoder. This could be BERT or Robert or other type of architecture here. [53:34] You get different vectors. You store them into your vector index. During the online fashion, [53:41] whenever we get a query, we pass it to a query encoder. And then we can do the dot product. [53:47] And then you do the top key here. [53:49] So this is a neural approach. [53:51] And then one thing I do want to mention [53:54] is that the passage encoder and the query encoder, [53:57] they are two separate birds here. [54:00] A quiz you need to answer yourself is which side is expensive? [54:05] Is it this one or is this one? …（另有 3 句）
- **页前语境**：[53:05] from being dominating in the output. [53:09] Okay, so this is just a very classic, [53:12] as I mentioned, like a very fast approach [53:14] to process information.
- **页后语境**：（无）

### P44 — DPR: dense passage retrieval (Karpukhin et al., 2020)

页面图：`slides/p044.png`（本地）｜飞书图文版 P044

> 讲义文字（节选）：DPR: dense passage retrieval (Karpukhin et al., 2020)  45

**出现 1 · 54:14–54:52**（置信距离 5）

- **本页讲解**：[54:12] One minor thing that I do want to mention [54:14] is that if you want to go deep, [54:17] you can also see how we train DPR here. [54:21] So what do we do is that once you get the representation [54:24] from the question encoder, the passage encoder, [54:27] we do an inner product similarity here. [54:31] and then you can just pass them into a normalization here. [54:35] So the loss function here is what we call a contrastive loss [54:39] that is the negative log softmax [54:41] of the positive retrievals against the negatives. [54:45] So that's referred as the P plus here versus P manners. [54:51] So think about the idea.
- **页前语境**：（无）
- **页后语境**：[54:53] The idea is that we want to promote those correct search [54:58] to be closer and then we want to panelize [55:02] those incorrect or less relevant search. [55:06] So one of the key design question here is, [55:09] where do the negative come from? [55:11] I think you can use the other passages in the same batch,

**出现 2 · 55:38–55:58**（置信距离 4）

- **本页讲解**：[55:36] to go beyond just like word overlap. [55:40] So you can see that the right line here, [55:42] this shows how the gradient updates both encoders. [55:46] So this is the architecture behind the DPR. [55:50] I'm going to show you more equations, [55:52] but they literally means how we do the evaluation. [55:56] Since some people may get confused
- **页前语境**：[55:17] which this is what we call an in-batch negative. [55:21] Or you can use BM25 hard negatives, [55:24] that is the passage that match the question's words, [55:28] but do not contain the answer. [55:30] to give it a really hard negative here. [55:33] And those hard negatives are what teach the model
- **页后语境**：[55:59] as we have so many, many different metrics [56:02] whenever it comes to RAG. [56:05] Let's start with a very simple one, hit add key. [56:08] Again, as the name mentions, [56:11] it basically means that if I look at the top key positions, [56:15] is that content relevant or not? [56:18] So you basically use this kind of index function

### P45 — Scoring a Retriever: Hit@k, Failed@k, nDCG@k

页面图：`slides/p045.png`（本地）｜飞书图文版 P045

> 讲义文字（节选）：Scoring a Retriever: Hit@k, Failed@k, nDCG@k Hit@𝑘= 1 𝑄෍ 𝑞∈𝑄 𝟙𝑅𝑞∩Top𝑘𝑞≠∅ Failed@𝑘= 1 𝑄෍ 𝑞∈𝑄 𝟙𝑅𝑞∩Top𝑘𝑞= ∅= 1 −Hit@𝑘 nDCG@𝑘= 1 𝑄෍ 𝑞∈𝑄 DCG𝑞@𝑘 IDCG𝑞@𝑘 DCG𝑞@𝑘= ෍ 𝑖=1 𝑘 rel𝑞,𝑖 log2 𝑖+ 1 1 if any relevant passage is in the top k, else 0 Position in the top k does not matter Queries with no relevant passage

**出现 1 · 56:22–56:49**（文本对齐）

- **本页讲解**：[56:22] and then look at whether the passage is relevant or not, [56:27] and then you do a normalization. [56:28] So this is very straightforward, hate at a k. [56:33] Failed at a k, again, same. [56:36] You just look at, is this relevant or is this not? [56:40] This is the metric we mentioned earlier for contest retrieval. [56:44] And it basically complements hate at a k here.
- **页前语境**：[56:02] whenever it comes to RAG. [56:05] Let's start with a very simple one, hit add key. [56:08] Again, as the name mentions, [56:11] it basically means that if I look at the top key positions, [56:15] is that content relevant or not? [56:18] So you basically use this kind of index function
- **页后语境**：[56:49] Much more common metric, but look a little bit scary. [56:55] But let's unpack them. [56:57] So this is called the NDCG. [57:00] k. And then in order to understand this, let's look at the DCG here. It basically means that for the [57:08] for the current list, if I look at the top key passages, this is their relevance. And then you

**出现 2 · 56:48–57:44**（置信距离 4）

- **本页讲解**：[56:44] And it basically complements hate at a k here. [56:49] Much more common metric, but look a little bit scary. [56:55] But let's unpack them. [56:57] So this is called the NDCG. [57:00] k. And then in order to understand this, let's look at the DCG here. It basically means that for the [57:08] for the current list, if I look at the top key passages, this is their relevance. And then you [57:15] you basically like discount them by their rank position. So you basically get like how relevant [57:21] they are with regarding to their ranking. So this gives you a more accurate description of [57:26] of the relevance. [57:29] And then since you have ground truths, [57:31] the IDCG here refers to, [57:33] if you look at your ground truths retrieval …（另有 4 句）
- **页前语境**：[56:27] and then you do a normalization. [56:28] So this is very straightforward, hate at a k. [56:33] Failed at a k, again, same. [56:36] You just look at, is this relevant or is this not? [56:40] This is the metric we mentioned earlier for contest retrieval.
- **页后语境**：[57:45] So again, NASA is like really new. [57:48] We are just trying to walk through the metrics here. [57:52] Okay, I have two more metrics before we finish. [57:54] So the next one is called MR here. [57:59] This is also a widely used metric. [58:03] So you literally just going to look at the rank

### P46 — Scoring a Retriever: MRR@k, Recall@k

页面图：`slides/p046.png`（本地）｜飞书图文版 P046

> 讲义文字（节选）：Scoring a Retriever: MRR@k, Recall@k MRR@𝑘 = 1 𝑄෍ 𝑞∈𝑄 1 rank𝑞 Recall@𝑘 = 1 𝑄෍ 𝑞∈𝑄 𝑅𝑞 ∩ Top𝑘(𝑞) 𝑅𝑞 Rank of the first relevant passage Counts as 0 if not in the top k Relevant passages found in the top k All relevant passages for the query Average over all queries

**出现 1 · 58:14–58:36**（置信距离 5）

- **本页讲解**：[58:15] Recall the key is also intuitive. [58:18] Like if you look at the top retrieve the content, [58:23] did we find those in the top K? [58:25] and then across all the relevant passage [58:28] we have for that query. [58:30] So this is a lot of the metrics. [58:32] You may encounter some of those in your implementation.
- **页前语境**：[57:52] Okay, I have two more metrics before we finish. [57:54] So the next one is called MR here. [57:59] This is also a widely used metric. [58:03] So you literally just going to look at the rank [58:06] of the specific first relevant query, [58:09] and then where is the rank? [58:11] And then you do the average across all queries.
- **页后语境**：（无）

### P47 — DPR beats BM25 on 4 of 5 datasets (Karpukhin et al., 2020)

页面图：`slides/p047.png`（本地）｜飞书图文版 P047

> 讲义文字（节选）：DPR beats BM25 on 4 of 5 datasets (Karpukhin et al., 2020)  Training: contrastive loss with in-batch negatives + BM25 hard negatives 48 Top-20 & Top-100 retrieval accuracy on test sets. Single and Multi denote that our Dense Passage  Retriever (DPR) was trained using individual or combined training 

**出现 1 · 58:36–59:30**（置信距离 0）

- **本页讲解**：[58:32] You may encounter some of those in your implementation. [58:37] With those contacts, now let's look at the results. [58:40] So DPR is also a very powerful technique. [58:45] When researchers compare it with BM25, [58:48] you can see that it actually outperforms [58:51] four out of five data sets. [58:54] Uh, this is the match, I think, uh, um, yes. [58:59] So here, um, the contrastive loss is actually trained with two parts. [59:03] The in-batch negative, as I mentioned, [59:06] as well as BM25 harden actives. [59:09] So this is a trained DPR, [59:10] and you can see the results, uh, …（另有 4 句）
- **页前语境**：（无）
- **页后语境**：[59:30] Two more interesting things that I want to highlight. [59:34] So on this figure, you can see that the top key accuracy, how it kind of like evolve over [59:41] different training sites here, it turns out that only 1000 annotated pairs, you can actually train [59:49] a DPR much better than BM25 here. And then again like more training examples help. So you see this

### P48 — 1,000 QA pairs are enough to beat BM25

页面图：`slides/p048.png`（本地）｜飞书图文版 P048

> 讲义文字（节选）：1,000 QA pairs are enough to beat BM25 No extra pretraining: DPR  also beats ORQA and  REALM end to end

**出现 1 · 60:02–60:16**（置信距离 3）

- **本页讲解**：[60:01] With no extra training, DPR with like 1000 or like 2000 QA pairs actually beats like [60:10] RAM, which is an earlier system from Google that trains the entire pipeline end to end. [60:16] So this is indeed a very, very powerful technique.
- **页前语境**：[59:41] different training sites here, it turns out that only 1000 annotated pairs, you can actually train [59:49] a DPR much better than BM25 here. And then again like more training examples help. So you see this [59:57] kind of higher line here.
- **页后语境**：[60:22] So last thing that I want to mention here related to this kind of retrieval, the two [60:28] approach that I mentioned to you so far, BM25, they cannot handle semantic paraphrase-ish

### P49 — Hybrid Search and Reciprocal Rank Fusion

页面图：`slides/p049.png`（本地）｜飞书图文版 P049

> 讲义文字（节选）：Hybrid Search and Reciprocal Rank Fusion  • The two approaches fail differently: BM25 misses paraphrase, dense  retrieval misses rare literals (e.g., error codes, product IDs) • Hybrid search: run both retrievers, then fuse the two ranked lists • Reciprocal rank fusion: merge positions instead of ra

**出现 1 · 60:48–61:30**（置信距离 4）

- **本页讲解**：[60:44] numbers, product IDs, etc. So the reality is that we want to take the best of both worlds. [60:52] So what if we can do a hybrid search, we can run both retrievers and then fuse them [60:59] through their rank list. [61:01] And then one, uh, technique that you will come across is called, uh, [61:06] reciprocal rank fusion, uh, [61:08] it give you approach to merge positions instead of raw scores. [61:13] Because the score of ranking actually cannot be combined easily. [61:17] So we are going to think about how to merge positions here. [61:22] Um, so again, this approach, [61:25] no per-coppers tuning and it works with any number of retrievers.
- **页前语境**：[60:22] So last thing that I want to mention here related to this kind of retrieval, the two [60:28] approach that I mentioned to you so far, BM25, they cannot handle semantic paraphrase-ish [60:36] scenarios. And then DPR, they will miss their exact match, such as specific code,
- **页后语境**：[61:30] I'll stop here in case there are any questions. [61:33] In this slide, you showed where you're doing a document between [61:38] the query vector and the position vectors to retrieve the top key passagings. [61:43] What is the result of the index of those passagings? [61:47] Yeah. So purely you look at the index of those passagings,

### P50 — Cross-Encoders and Reranking

页面图：`slides/p050.png`（本地）｜飞书图文版 P050

> 讲义文字（节选）：Cross-Encoders and Reranking • Bi-encoder (retrieval): query and passage encoded separately • Cross-encoder (reranking): query and passage go through the model  together, full attention across both  51 (Humeau et al., 2020)

**出现 1 · 62:38–63:16**（置信距离 4）

- **本页讲解**：[62:38] So, I wouldn't really divide a lot of the representation process into two parts. [62:45] First you can have what we call a bi-encoder. [62:48] Your query and passage, they are encoded separately. [62:53] You can also think about, what if we could have a cross encoder, that is, instead of [62:59] this like two separate. [63:00] encoders for my query for my passage, I'm going to do this cross encoder. The query and passage [63:07] go through the model together, and we do full attention across both. And then we use the [63:12] results to do some further processing. Similarly to late trunking, we also have late interaction
- **页前语境**：[62:16] So you can use them to understand tables and the results. [62:20] Okay, if there is no more question, [62:23] I'm going to go a little bit deeper here in terms of encoder. [62:28] So, this lecture literally contents everything you need to know about the retrieval. [62:33] So, that really contents like many, many different components.
- **页后语境**：（无）

### P51 — Late Interaction: Score Tokens, Not Documents

页面图：`slides/p051.png`（本地）｜飞书图文版 P051

> 讲义文字（节选）：Late Interaction: Score Tokens, Not Documents 52 Late interaction: keep one vector per token, encode query and passage  independently, and interact only at scoring time; scoring is MaxSim 𝑆q,d = ෍ 𝑖∈q max 𝑗 𝐪𝑖⋅𝐝𝑗

**出现 1 · 63:16–64:22**（置信距离 3）

- **本页讲解**：[63:12] results to do some further processing. Similarly to late trunking, we also have late interaction [63:21] here. And this page is actually very important. So I want to decompose it a little bit. So [63:26] So the very left side, this is you have a query, [63:30] you have a document, you do information processing of them [63:34] separately, and then you look at their inner product. [63:38] Now think about what may go wrong in the process. [63:41] Second is that I'm going to maintain a big matrix here, [63:45] query and document, and then I process everything together. [63:50] Third is that what if I just concatenate the query [63:54] document together, pass it through a transformer or any network and do it together. The last one is [64:02] I pass the query through a network. I pass the document through a network and then I do some [64:08] kind of inner product there in an interesting way and then I got an output. So now think about …（另有 1 句）
- **页前语境**：（无）
- **页后语境**：[64:29] There is a loss, a continuing loss of resource, [64:32] but it doesn't care about the position in the sequence. [64:37] As far as I'm concerned, it can be more, [64:41] it's more complex, it takes more time for each card.

**出现 2 · 65:00–65:16**（置信距离 3）

- **本页讲解**：[64:58] So just to repeat, so the left side is actually very fast. [65:03] Actually the most complicated one is probably B and C here, [65:07] especially for C, since you need to put the document [65:10] and the query together in the same metrics. [65:12] And then D is actually somewhere in the middle. [65:16] One thing you do need to remember is that documents,
- **页前语境**：[64:37] As far as I'm concerned, it can be more, [64:41] it's more complex, it takes more time for each card. [64:48] It can be especially important for potential care [64:52] about the particular conditions [64:54] and also that you have to see which one. [64:56] Yeah, that's a beautiful answer.
- **页后语境**：[65:19] we have a lot of documents. [65:20] So documents and representations in general, [65:23] if we can process them offline, we prefer that. [65:26] So you also need to think about decoupling [65:28] them. So the fashion we have in C, you really cannot like pre-compute many of them in advance,

**出现 3 · 65:28–66:32**（置信距离 2）

- **本页讲解**：[65:28] them. So the fashion we have in C, you really cannot like pre-compute many of them in advance, [65:35] right? Versus D and A, you can actually easily just like get this blue part pre-processed, [65:43] and then later you just do a query at inference time and then their product calculation there. [65:49] So this is actually the key difference here. The later interaction I'm going to mention for this [65:56] cobalt here refers to that we are going to keep one vector [66:00] per token, and we'll encode the query [66:03] and the passage still independently. [66:06] But then we do an interaction only at the scoring time. [66:10] And then this is actually what we call a max same here. [66:14] For each token in the query, [66:17] we are going to find the token in the document [66:20] that match this token the most, …（另有 4 句）
- **页前语境**：[65:16] One thing you do need to remember is that documents, [65:19] we have a lot of documents. [65:20] So documents and representations in general, [65:23] if we can process them offline, we prefer that. [65:26] So you also need to think about decoupling
- **页后语境**：（无）

### P52 — General Architecture of ColBERT

页面图：`slides/p052.png`（本地）｜飞书图文版 P052

> 讲义文字（节选）：General Architecture of ColBERT  Khattab, Omar, and Matei Zaharia. "Colbert: Efficient and effective passage search via contextualized late interaction over bert." SIGIR 2020.

**出现 1 · 66:32–66:56**（置信距离 1）

- **本页讲解**：[66:32] Just to zoom in a little bit, so you [66:35] have both the query encoder, document encoder. [66:38] The document encoder is something [66:40] we can process offline. [66:42] And then each time we are going to take each specific token, [66:45] find out which token match them first best [66:49] from the document encoder, and then [66:50] do this for every single token there in the query.
- **页前语境**：（无）
- **页后语境**：[66:56] So again, this is a lot of content to remember, [67:02] but the high-level idea is that [67:04] COBERT actually works pretty well.

### P53 — ColBERT vs. Other Approaches

页面图：`slides/p053.png`（本地）｜飞书图文版 P053

> 讲义文字（节选）：ColBERT vs. Other Approaches

**出现 1 · 67:06–67:28**（置信距离 3）

- **本页讲解**：[67:04] COBERT actually works pretty well. [67:07] If you can see that compared to a lot of the approach [67:10] we mentioned earlier, [67:12] it's definitely give you much higher number [67:15] compared to BM25 and a lot of the baselines. [67:19] On this page, you can also see latency, [67:22] get a mention here, and the different type of record. [67:25] Um, to summarize this part, um,
- **页前语境**：[66:50] do this for every single token there in the query. [66:56] So again, this is a lot of content to remember, [67:02] but the high-level idea is that
- **页后语境**：（无）

### P54 — Fast vs Slow Retrievers

页面图：`slides/p054.png`（本地）｜飞书图文版 P054

> 讲义文字（节选）：Fast vs Slow Retrievers Retriever Precomputed  offline Query latency Wins on Breaks on BM25 (sparse) Inverted index 62 ms  fast Exact terms: IDs,  names, error codes Paraphrase,  synonyms DPR (bi-encoder) One vector per  passage Tens of ms  fast Semantic match at  corpus scale Rare literals; needs  

**出现 1 · 67:28–68:16**（置信距离 2）

- **本页讲解**：[67:25] Um, to summarize this part, um, [67:29] so there are different choices. [67:32] Uh, when you build a reg, [67:34] especially if your application domain is very diverse, [67:37] you work with graph data, [67:39] you work with image data, [67:40] you work with different documents. [67:43] A document on social media is going to be [67:46] very different than a financial document that [67:48] contains a lot of specific entities. [67:51] Um, so if you look at this, [67:53] we need to think about their pre-compute, …（另有 7 句）
- **页前语境**：（无）
- **页后语境**：[68:22] Um, if not, we are going to finish, um, with the agentic reg. [68:27] Um, so, so far, if you look at the reg that I mentioned, [68:31] it's a lot of kind of, uh, probability, uh, models, encoding, index, et cetera.

### P55 — Lecture Overview · Why RAG (5 mins)

页面图：`slides/p055.png`（本地）｜飞书图文版 P055

> 讲义文字（节选）：Lecture Overview ●Why RAG (5 mins) ●The RAG pipeline (10 mins) ●Indexing: chunking, contextual retrieval (15 mins) ●Retrieval: BM25, DPR, ColBERT (20 mins) ●Agentic RAG: Self-RAG, Search-R1 (10 mins) ●Failure modes (15 mins) 56

- 视频中**未稳定命中**该页，讲义文字（节选）：Lecture Overview ●Why RAG (5 mins) ●The RAG pipeline (10 mins) ●Indexing: chunking, contextual retrieval (15 mins) ●Retrieval: BM25, DPR, ColBERT (20 mins) ●Agentic RAG: Self-RAG, 

### P56 — Agentic RAG: Retrieval inside the Loop

页面图：`slides/p056.png`（本地）｜飞书图文版 P056

> 讲义文字（节选）：Agentic RAG: Retrieval inside the Loop Everything so far answers one question well. None of it decides  whether to retrieve, what to ask, or when to stop. • Retrieval should be an action the agent takes • Three decisions: (1) retrieve or answer directly; (2) what query to  issue; (3) whether the res

**出现 1 · 68:56–69:16**（置信距离 3）

- **本页讲解**：[68:56] What if we could actually make a retrieval and... [69:00] action that the agent takes. So there will be three decisions they need to make. [69:05] Retrieve or answer directly. Do I need actual information or not? What a query to issue if [69:11] I need to search additional information? Whether the result is good enough that I should stop.
- **页前语境**：[68:31] it's a lot of kind of, uh, probability, uh, models, encoding, index, et cetera. [68:38] But we have AI and agents right now. [68:41] So, um, everything so far feels like they are not really have the initiative to do something. [68:48] Because the system cannot decide whether to retrieve, what to ask, and when to stop.
- **页后语境**：[69:16] So this is more from an agentic perspective to leverage RAC. And I'll share some of the [69:23] widely used agentic RAC system here. The first one is called self-RAC. So how about

### P57 — Self-RAG: Self-reflective RAG (Asai et al., 2024)

页面图：`slides/p057.png`（本地）｜飞书图文版 P057

> 讲义文字（节选）：Self-RAG: Self-reflective RAG (Asai et al., 2024) 58 SELF-RAG learns to  retrieve, critique, and  generate text  passages to enhance overall  generation quality,  factuality, and  verifiability.

**出现 1 · 69:26–70:50**（置信距离 3）

- **本页讲解**：[69:23] widely used agentic RAC system here. The first one is called self-RAC. So how about [69:30] we teach one model to retrieve critique and then generate here, you can just give them [69:37] some special reflection tokens along with the text. So if you look at this specific example, [69:43] how did the US states gather names? Step one, we are going to retrieve on-demand. [69:50] The model starts writing and emits a retrieval token here when it decides that it needs evidence [69:58] to answer your question. Step two here, it actually generates a segment for each retrieve the passage [70:07] in parallel. In step three, it actually critique each response or each segment. And is the passage [70:15] relevant? Is the segment supported? You ask a lot of questions here. It then rank the segments [70:22] and keeps the best. So, decisions one and three are actually trained here into a generator itself. [70:30] The cost is the training pipeline with the critique labeled data. So, these are the parts [70:35] we need to have it ready. So, through this process, you basically combine this kind of [70:42] RAG design principle with a lot of the self-critique, self-reflect natures of agentic systems. …（另有 1 句）
- **页前语境**：[69:11] I need to search additional information? Whether the result is good enough that I should stop. [69:16] So this is more from an agentic perspective to leverage RAC. And I'll share some of the
- **页后语境**：（无）

### P58 — CRAG: a critic grades the retrieval (Yan et al., 2024)

页面图：`slides/p058.png`（本地）｜飞书图文版 P058

> 讲义文字（节选）：CRAG: a critic grades the retrieval (Yan et al., 2024) 59 To evaluate the relevance  of the retrieved docs to  the input, and estimate a  confidence based on  which different  knowledge retrieval  actions can be triggered.

**出现 1 · 70:50–71:38**（置信距离 4）

- **本页讲解**：[70:49] Creg actually push it further or take a very different approach, how about we do not touch [70:59] the generator and we put an evaluator between the retriever and the generator. [71:05] This evaluator is going to grade the retrieved documents and give us a score, a confidence [71:11] score which map to an action. [71:14] Correct? [71:15] If the score says this is correct, then we'll keep them. [71:18] We can still refine them, spin them into different parts. [71:23] If it tells us that this is incorrect, [71:25] then we need to throw them away, rewrite the query, [71:28] and search the web again. [71:30] So there is more like a judge there. [71:32] If the query is very ambiguous here, …（另有 2 句）
- **页前语境**：（无）
- **页后语境**：[71:39] like a plug plate on any kind of rack stack we can implement. [71:45] It answers like a decision three with a separate, [71:50] very lightweight model, [71:52] and it does not need to touch the generator at all. [71:57] So with more and more like kind of reasoning,

### P59 — Search-R1: learn the search policy with RL (Jin et al., 2025) · Search-R1 optimizes LLM reasoning trajectories

页面图：`slides/p059.png`（本地）｜飞书图文版 P059

> 讲义文字（节选）：Search-R1: learn the search policy with RL (Jin et al., 2025) 60 Search-R1 optimizes LLM reasoning trajectories with multi-turn search interactions

**出现 1 · 72:00–73:04**（置信距离 5）

- **本页讲解**：[72:00] People are also looking at, can we use R1-ish thinking to improve the search process? [72:09] So this is a recent work called Search R1. [72:11] Instead of hand designing the loop, how about we learned with RL? [72:18] So this is actually a real trajectory from a search process. [72:22] The question is, who is older here? [72:25] And the model thinks, search, read what comes back. [72:30] And then think again, search again, and eventually answer your question. [72:35] It actually searched three times and refined the query each time. [72:39] And then no one needs to write this plan on how the agents should work. [72:44] So remember the difference between workflow and agents here. [72:49] So one thing to point out here is that a lot of the passage we are going to retrieve may [72:55] get trunked here. …（另有 2 句）
- **页前语境**：[71:39] like a plug plate on any kind of rack stack we can implement. [71:45] It answers like a decision three with a separate, [71:50] very lightweight model, [71:52] and it does not need to touch the generator at all. [71:57] So with more and more like kind of reasoning,
- **页后语境**：（无）

### P60 — Search-R1: learn the search policy with RL (Jin et al., 2025)

页面图：`slides/p060.png`（本地）｜飞书图文版 P060

> 讲义文字（节选）：61 Search-R1: learn the search policy with RL (Jin et al., 2025)

**出现 1 · 73:04–74:10**（置信距离 5）

- **本页讲解**：[73:00] reflect the detailed process. [73:05] So how do we train it? [73:07] We are not going to go deep into PPO and the JRPO here. [73:11] We will have some lectures later this course. [73:15] But I only want you to look at the architecture [73:18] and pay attention to the search module. [73:20] So the entire process here is very [73:23] similar to a classic PPO or JRPO. [73:27] Then we only add those two additional components here. [73:30] So whenever you are going to get a policy, [73:34] we will do search first. [73:36] So that's the only component we added there. …（另有 11 句）
- **页前语境**：（无）
- **页后语境**：[74:12] Researchers show that compared to R1, SFT, REG, Search O1, [74:19] Search R1 actually have much better performance [74:22] in the process. [74:25] So this is actually what we have for the agentic reg. [74:28] So reg as a design principle, you can actually

### P61 — Search-R1: learn the search policy with RL (Jin et al., 2025)

页面图：`slides/p061.png`（本地）｜飞书图文版 P061

> 讲义文字（节选）：62 Search-R1: learn the search policy with RL (Jin et al., 2025)

- 视频中**未稳定命中**该页，讲义文字（节选）：62 Search-R1: learn the search policy with RL (Jin et al., 2025)

### P62 — Lecture Overview · Why RAG (5 mins)

页面图：`slides/p062.png`（本地）｜飞书图文版 P062

> 讲义文字（节选）：Lecture Overview ●Why RAG (5 mins) ●The RAG pipeline (10 mins) ●Indexing: chunking, contextual retrieval (15 mins) ●Retrieval: BM25, DPR, ColBERT (20 mins) ●Agentic RAG: Self-RAG, Search-R1 (10 mins) ●Failure modes (15 mins) 63

**出现 1 · 74:40–74:46**（置信距离 3）

- **本页讲解**：[74:36] we can still use similar principle here. [74:41] The last two minutes, I'm going to show you [74:43] some kind of failure mode here.
- **页前语境**：[74:19] Search R1 actually have much better performance [74:22] in the process. [74:25] So this is actually what we have for the agentic reg. [74:28] So reg as a design principle, you can actually [74:31] use it in many, many settings. [74:34] This is why when agentic systems come out,
- **页后语境**：[74:46] This actually goes back to some of the questions [74:48] asked earlier. [74:50] Reg is powerful. [74:51] Some people will see that reg is out of date today. [74:55] others will see that it's really hard to anticipate [74:58] what may go wrong with RAC. [75:00] So. [75:00] So here, we break them into three parts. [75:03] The retrieval part, how ragged would it fail?

### P63 — Issues with RAG

页面图：`slides/p063.png`（本地）｜飞书图文版 P063

> 讲义文字（节选）：Issues with RAG 64 Retrieval-side Recall ceiling Missing evidence limits agent Stale index Embeddings not update Permission leak Use content not allowed to access Reader-side Lost in the middle Position bias Distraction Similar but irrelevant content Evidence conflict Sources or knowledge conflicts 

- 视频中**未稳定命中**该页，讲义文字（节选）：Issues with RAG 64 Retrieval-side Recall ceiling Missing evidence limits agent Stale index Embeddings not update Permission leak Use content not allowed to access Reader-side Lost 

## 无投影时段（讲者镜头 / 白板）

### 02:30–02:58（0.5 分钟）

[02:29] So those are some dimensions to think about. [02:34] To give you some kind of sample or example topics, [02:38] so if you read this long list, there [02:40] are a lot of exciting topics you can look at, [02:43] such as evaluating agents, cost, latency, safety, [02:48] beyond the task success. [02:50] You can think about how to adapt agents [02:52] to new environments, new tools, new APIs, new UIs,

### 04:30–04:50（0.3 分钟）

[04:30] One manual recommendation here, [04:33] but actually turn out to be very important [04:35] is you should always consider the availability of data, [04:39] agentic frameworks, computation, compute, and evaluation. [04:45] Missing any of them may lead your project [04:48] to be not as successful.

### 07:32–08:02（0.5 分钟）

[07:30] office hour with those numbers. [07:32] The differences here is not about the fluency. [07:35] I think both answers are fluent here. [07:38] The difference is actually about the evidence. [07:41] The second response here, [07:43] it actually tell you the actual data [07:46] together with the mode response. [07:48] So the answer is something that you can actually check. [07:53] So the idea behind the reg [07:54] or the design principle behind the reg [07:56] is that we do not want the models to memorize every symbol. [08:01] In standard, we want them to think

### 09:28–09:52（0.4 分钟）

[09:27] The retriever basically narrow down millions of articles into a few, and then the reader [09:34] does a very fine-grained processing on those few candidates. [09:39] You need to have both in order to get the task down here. [09:45] So if you go a little bit deep into the retriever reader framework, so let's just try to formulate [09:51] them a little bit. [09:52] You have a large collection of documents, D here, this could be D1, D2, Dn here.

### 12:28–12:52（0.4 分钟）

[12:26] We are not going to learn them like all the time. [12:28] This is also the same model behind many different tasks. [12:34] So if you are curious about the question answering, [12:37] fact verification, even generating [12:39] like Jeopardy-ish questions, [12:41] I think this is a framework to use. [12:44] A lot of follow-up work was also built [12:47] on top of ideas of RAC. [12:50] So this is a very quick intro to RAC.

### 17:04–17:28（0.4 分钟）

[17:02] one token at each time. [17:05] There is no like special architecture for retrieval. [17:09] And then the retrieve the passage [17:10] is just an actual text in the context. [17:15] And this is also why RAG can easily transfer [17:18] to modern LMs where we do the same thing [17:21] just with a prompt. [17:25] So let's look at some of the reg performance. [17:28] Again, this is a little bit more earlier days.

### 18:20–18:42（0.4 分钟）

[18:17] RAG is really the better most of the time. [18:21] So I think it basically point out [18:24] the key contribution of RAG that is, [18:27] it literally does better grounding [18:29] compared to a lot of the systems we have. [18:32] Because the retrieved content is really doing the work for us. [18:38] So what I just went through is a very classic first RAG paper.

### 20:10–20:36（0.4 分钟）

[20:09] Um, so this is just what we have today. [20:12] I think you can do a lot of design choices on top of those different components. [20:17] Before we move to the specific index, any quick question here? [20:22] For this slide, are you sure that we're performing better than the other models? [20:27] When something like that is sort of proposed for the first time, [20:30] do we also think of how much faster or slower it is? [20:32] Do we get that result? [20:33] Yeah, great question. Um, the question is,

### 20:56–23:34（2.6 分钟）

[20:56] difference. This is why when I was talking about like for the document in [21:00] This is something we can actually process offline. [21:04] When we have more kind of encoders [21:06] that I'm going to talk about, [21:07] you will see that some of them [21:08] you can actually pre-compute them. [21:10] Some of the other BERT encoders, [21:13] you really cannot pre-compute them [21:15] because you need to put the context and document [21:17] in the same matrix and then do a tension mechanism. [21:21] So this is going to be a big consideration as we move along. [21:27] using API models, or like, say, tag into your work front-tier [21:34] models, is RAG already implemented within them, [21:39] or do we need to add on more extra RAG instructions [21:46] within the agent? [21:47] Yeah, the question is, for modern models, [21:50] are we going to still do RAG explicitly, [21:53] or is it already built-in with them? [21:57] So the answer is RAG as a principle. [22:01] It can always work even for frontier models. …（另有 35 句）

### 26:24–26:49（0.4 分钟）

[26:24] So now let's think about the chunking process here. [26:27] This is a basic unit in retrieval, [26:29] and you can imagine if I have a really, really long document, [26:33] how can I segment them into different pieces? [26:37] The first approach is very simple. [26:39] Let's just do a fixed size segmentation. [26:42] You can just segment based on size. [26:44] I'm going to have 100 to 500 tokens per segment.

### 28:18–28:52（0.6 分钟）

[28:14] You can use our arms to detect natural kind of break points. [28:18] So in this way, you get something [28:19] that's very, very semantically meaningful. [28:24] Let me show you one example here [28:26] just to see how that really works. [28:28] Let's see you are curious about the grading and data line. [28:33] And then on my screen, this is an example. [28:36] Grading the project milestone is due week six. [28:39] This is actually raw information. [28:40] Check our website for correct information. [28:44] So if you are going to only do fixed size trunking, [28:46] this is actually what you have. [28:48] You will just have this kind of different segments [28:51] of the original document.

### 29:14–29:43（0.5 分钟）

[29:14] So this example is just to illustrate [29:17] that different segmentation technique actually matters [29:20] when it comes to this very low level representation [29:23] for your retrieval unit. [29:27] If you are paying attention to the field, [29:30] Actually, one of the widely used techniques today [29:33] is called a contextual retrieval. [29:36] So if you read this query, [29:37] what was the revenue growth for ACME cop in Q2, 2023? [29:43] And this is actually the perfect segment

### 32:02–32:32（0.5 分钟）

[31:59] and then merge them. [32:03] One thing I do want to mention, as you can imagine, [32:06] that is, if you are going to give a prompt [32:09] and then to add this additional contacts, [32:12] then you basically need to pay a cost per search, per segment. [32:18] And then this is actually something quite expensive [32:21] just to think about. [32:24] Now comes to the exciting moment. [32:27] how do you really achieve this kind of context? [32:31] Well, you write a prompt,

### 35:32–35:52（0.3 分钟）

[35:33] So this is why you get like a richer information [35:35] from this kind of segmentation. [35:39] Just to quickly show you, [35:41] I think if you look at the naive versus late trunking here, [35:45] you definitely see much better performance [35:48] from this kind of document level enrichment.

### 36:06–36:40（0.6 分钟）

[36:00] improvement from lead trunking is actually the largest when your trunk size is small. [36:07] This makes sense, right? [36:09] Because if the size, the segmented size is already very big, then this kind of lead trunking [36:15] is not going to add a lot of information. [36:17] If the size is very small, then this kind of embedding from the document is going to [36:22] bring in a lot, a lot of value. [36:24] So this is something to kind of think about from a practical perspective. [36:28] Okay, now let's go a step further. [36:32] Uh, this is actually a very interesting topic, [36:35] uh, even just for a very specific component to call the indexing. [36:39] Uh, well, we all learned data structures, uh, algorithms.

### 40:24–41:38（1.2 分钟）

[40:21] can be really, really generalizable. [40:24] Okay, I think that there was a question. [40:27] Yeah. [40:28] So with these more complex structures where we're not actually comparing against every chunk, [40:34] is it harder to answer some questions that are really specific, [40:38] because it's not actually looking at the level that actually is a code of information, [40:42] is that what you're saying? [40:43] Yeah, so the question is about why we need this very sophisticated segmentation approach. [40:50] The reason is that if you think about the very earlier kind of chunky segmentation, [40:56] they are very kind of localized. They do not take care of the broader document information. [41:02] This is why we want a contextual retrieval. And then sometimes you may also need to know multiple [41:10] segments in order to derive the answer. This is why we need to put them into a tree structure [41:15] so that we can get something higher level. A graph means that maybe it's not even within [41:21] the same document. You probably need like 10 documents to figure out how the public perceive [41:27] a specific topic. For questions like that, you want to really look over many different documents. [41:33] It's more from a community perspective. This is why you want to actually maybe segment them based

### 41:56–45:50（3.9 分钟）

[41:56] However, you can imagine, going back to some of the earlier question. [42:00] different trunking algorithm also carry with cost. [42:04] This is why, like today, [42:06] if you think about the commercial or a lot of the large-scale QA systems, [42:11] they still prefer some of the earlier technique that I mentioned, [42:15] since it's very fast. [42:16] It covers majority of the questions we have. Yes. [42:21] In the query time, how do you choose which communities we need to take into the costume? [42:26] Or are all of the parameters of the question? [42:29] Yeah. So, um, this is again, uh, [42:32] think about it from, uh, the question is how do we choose which community to focus? [42:36] Uh, again, this is going to be a design choice. [42:39] Uh, you can define like a relevant score here. [42:42] If my question is, uh, [42:44] which sport should I look at this weekend? [42:47] Uh, which game should I look at? [42:48] And then you may want to fetch those clusters that talk about the sports, [42:53] talk about games, et cetera. [42:55] So you can define some kind of relevancy, um, [42:58] exclamation and they use that and then instead of only look at one cluster output, …（另有 50 句）

### 48:26–48:46（0.3 分钟）

[48:25] in a specific layer. So you can basically construct a layered representation. And then when you do the [48:30] search, you go from the top layer to middle layer to the bottom layer. Okay, so this actually concludes [48:39] our indexing. This is again, a very kind of like specific component behind the rack. [48:46] Yeah, and then I'm not going to go towards retrieval. This is actually a component that

### 54:52–55:38（0.8 分钟）

[54:51] So think about the idea. [54:53] The idea is that we want to promote those correct search [54:58] to be closer and then we want to panelize [55:02] those incorrect or less relevant search. [55:06] So one of the key design question here is, [55:09] where do the negative come from? [55:11] I think you can use the other passages in the same batch, [55:15] since you do batch processing, [55:17] which this is what we call an in-batch negative. [55:21] Or you can use BM25 hard negatives, [55:24] that is the passage that match the question's words, [55:28] but do not contain the answer. [55:30] to give it a really hard negative here. [55:33] And those hard negatives are what teach the model [55:36] to go beyond just like word overlap.

### 55:58–56:22（0.4 分钟）

[55:56] Since some people may get confused [55:59] as we have so many, many different metrics [56:02] whenever it comes to RAG. [56:05] Let's start with a very simple one, hit add key. [56:08] Again, as the name mentions, [56:11] it basically means that if I look at the top key positions, [56:15] is that content relevant or not? [56:18] So you basically use this kind of index function [56:22] and then look at whether the passage is relevant or not,

### 57:44–58:14（0.5 分钟）

[57:42] to refer to the outcome. [57:45] So again, NASA is like really new. [57:48] We are just trying to walk through the metrics here. [57:52] Okay, I have two more metrics before we finish. [57:54] So the next one is called MR here. [57:59] This is also a widely used metric. [58:03] So you literally just going to look at the rank [58:06] of the specific first relevant query, [58:09] and then where is the rank? [58:11] And then you do the average across all queries.

### 59:30–60:02（0.5 分钟）

[59:30] Two more interesting things that I want to highlight. [59:34] So on this figure, you can see that the top key accuracy, how it kind of like evolve over [59:41] different training sites here, it turns out that only 1000 annotated pairs, you can actually train [59:49] a DPR much better than BM25 here. And then again like more training examples help. So you see this [59:57] kind of higher line here. [60:01] With no extra training, DPR with like 1000 or like 2000 QA pairs actually beats like

### 60:16–60:48（0.5 分钟）

[60:16] So this is indeed a very, very powerful technique. [60:22] So last thing that I want to mention here related to this kind of retrieval, the two [60:28] approach that I mentioned to you so far, BM25, they cannot handle semantic paraphrase-ish [60:36] scenarios. And then DPR, they will miss their exact match, such as specific code, [60:44] numbers, product IDs, etc. So the reality is that we want to take the best of both worlds.

### 61:30–62:38（1.1 分钟）

[61:25] no per-coppers tuning and it works with any number of retrievers. [61:30] I'll stop here in case there are any questions. [61:33] In this slide, you showed where you're doing a document between [61:38] the query vector and the position vectors to retrieve the top key passagings. [61:43] What is the result of the index of those passagings? [61:47] Yeah. So purely you look at the index of those passagings, [61:51] but like use the index to gather their actual embeddings, right? [61:55] A lot of the embeddings for each segment's passage are already processed offline. [62:00] So you use the index to get their embeddings and then do the inner product there. [62:08] Any other questions here? [62:10] I think those are a lot of the metrics, [62:12] but they literally are more from an illustrative perspective. [62:16] So you can use them to understand tables and the results. [62:20] Okay, if there is no more question, [62:23] I'm going to go a little bit deeper here in terms of encoder. [62:28] So, this lecture literally contents everything you need to know about the retrieval. [62:33] So, that really contents like many, many different components. [62:38] So, I wouldn't really divide a lot of the representation process into two parts.

### 64:22–65:00（0.6 分钟）

[64:17] what are the pros and cons of each setup. Anyone want to give it a try? Yes. [64:29] There is a loss, a continuing loss of resource, [64:32] but it doesn't care about the position in the sequence. [64:37] As far as I'm concerned, it can be more, [64:41] it's more complex, it takes more time for each card. [64:48] It can be especially important for potential care [64:52] about the particular conditions [64:54] and also that you have to see which one. [64:56] Yeah, that's a beautiful answer. [64:58] So just to repeat, so the left side is actually very fast.

### 68:16–68:56（0.7 分钟）

[68:15] Okay. Any quick questions here? [68:22] Um, if not, we are going to finish, um, with the agentic reg. [68:27] Um, so, so far, if you look at the reg that I mentioned, [68:31] it's a lot of kind of, uh, probability, uh, models, encoding, index, et cetera. [68:38] But we have AI and agents right now. [68:41] So, um, everything so far feels like they are not really have the initiative to do something. [68:48] Because the system cannot decide whether to retrieve, what to ask, and when to stop. [68:56] What if we could actually make a retrieval and...

### 71:38–72:00（0.4 分钟）

[71:38] So this kind of design is really [71:39] like a plug plate on any kind of rack stack we can implement. [71:45] It answers like a decision three with a separate, [71:50] very lightweight model, [71:52] and it does not need to touch the generator at all. [71:57] So with more and more like kind of reasoning,

### 74:10–74:40（0.5 分钟）

[74:09] The process actually works pretty well. [74:12] Researchers show that compared to R1, SFT, REG, Search O1, [74:19] Search R1 actually have much better performance [74:22] in the process. [74:25] So this is actually what we have for the agentic reg. [74:28] So reg as a design principle, you can actually [74:31] use it in many, many settings. [74:34] This is why when agentic systems come out, [74:36] we can still use similar principle here.

### 74:46–76:31（1.7 分钟）

[74:43] some kind of failure mode here. [74:46] This actually goes back to some of the questions [74:48] asked earlier. [74:50] Reg is powerful. [74:51] Some people will see that reg is out of date today. [74:55] others will see that it's really hard to anticipate [74:58] what may go wrong with RAC. [75:00] So. [75:00] So here, we break them into three parts. [75:03] The retrieval part, how ragged would it fail? [75:06] You can imagine, maybe it didn't catch the right evidence. [75:11] Maybe embedding the offline documents we have [75:14] are just so out of date. [75:16] Maybe the search actually look at some content [75:20] which we should not look at. [75:23] So all of those questions may happen at the retrieval side. [75:27] From a reader side, there may be loss in the middle. [75:32] Models may get distracted. [75:34] Evidence we have may conflict with each other. [75:37] That is, when reg go outside to fetch evidence, …（另有 16 句）
