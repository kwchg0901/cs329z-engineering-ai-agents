# L04 工具使用与函数调用 · 全页底稿（68 页逐页讲稿）

> Tool Use & Function Calling
> 课程：《Agent 工程进阶——Stanford CS329Z 中文改编》｜L04 · 全页底稿 · 逐页讲稿
> 这是**全页底稿**，不是精讲章：每页一张讲义图、讲义原文，以及该页每次出现时的讲稿。
> 页前/页后只取相邻页面之间的空档，分别截断到 20s / 20s；ASR 原样保留，术语与数字需人工复核。
> 后续批注直接写在每页的“本页讲解”之后，不删原始对齐记录。

## 统计

<details>
<summary>展开统计指标</summary>

| 指标 | 值 |
| --- | --- |
| 讲义页数 | 68 |
| 命中页 / 未命中页 | 57 / 11 |
| 页面出现次数 | 73 |
| 剔除的低质量命中 | 9 |
| 无投影时段 | 25 段 / 27.6 分钟 |

</details>

## 页面索引

<details>
<summary>展开页标题索引表</summary>

| 页 | 标题 | 命中 | 首次出现 |
| --- | --- | --- | --- |
| P01 | Tool Use | 0 | — |
| P02 | Announcements | 0 | — |
| P03 | Lecture Overview · Wrap up RAG (5 mins) | 1 | 00:10 |
| P04 | Issues with RAG | 1 | 16:32 |
| P05 | Problem: How many documents can we use? | 2 | 03:40 |
| P06 | LM’s can’t pay attention to the entire context [Liu+ 2023] | 0 | — |
| P07 | Retriever performance | 1 | 06:26 |
| P08 | LLMs citation and hallucinations | 2 | 07:42 |
| P09 | Outputs are easy to read / appear useful to rater (1-5 scale) | 2 | 09:18 |
| P10 | LLMs citation and hallucinations | 1 | 11:02 |
| P11 | （图示页） | 2 | 11:38 |
| P12 | （图示页） | 1 | 13:28 |
| P13 | Issues with RAG | 0 | — |
| P14 | Lecture Overview · Wrap up RAG (5 mins) | 0 | — |
| P15 | LLMs Cannot Solving That? | 1 | 19:06 |
| P16 | LLMs Struggle as Task Complexity Increases | 2 | 19:56 |
| P17 | Why Tools? | 2 | 21:14 |
| P18 | What Are Tools? | 3 | 23:38 |
| P19 | Scenarios of Tool Use | 2 | 25:42 |
| P20 | Basic Tool Use Examples | 1 | 27:14 |
| P21 | Lecture Overview · Wrap up RAG (5 mins) | 1 | 28:28 |
| P22 | LLMs can teach themselves to use tools (Schick et al., 2023) | 3 | 31:38 |
| P23 | Toolformer: Candidate Tools | 1 | 33:46 |
| P24 | Toolformer: Method | 1 | 34:44 |
| P25 | Toolformer: (1) Sample API Calls | 1 | 36:08 |
| P26 | Toolformer: (2) Execute API Calls | 1 | 37:18 |
| P27 | Toolformer: (3) Filter API Calls | 1 | 38:52 |
| P28 | Toolformer: (3) Filter API Calls - Example | 1 | 39:56 |
| P29 | Example Text and Usefulness Scores | 1 | 42:40 |
| P30 | Toolformer Result on Diverse Tasks | 1 | 43:12 |
| P31 | GPT-2 Models with and without Toolformer | 2 | 44:50 |
| P32 | View Tools as “Words”? Toolken GPT [Hao et al., 2024] | 2 | 45:53 |
| P33 | ToolkenGPT Framework | 1 | 46:54 |
| P34 | Learning Toolken Embeddings | 1 | 48:04 |
| P35 | ToolkenGPT involving different numbers of tools | 0 | — |
| P36 | Lecture Overview · Wrap up RAG (5 mins) | 0 | — |
| P37 | ToolLLM: Enable LLMs to Use 16k+ APIs | 1 | 50:52 |
| P38 | ToolLLM: Enable LLMs to Use 16k+ APIs | 2 | 53:00 |
| P39 | Arising Issue in Tool Use and Hallucination | 1 | 56:12 |
| P40 | Gorilla: LLMs connected with massive APIs | 1 | 57:36 |
| P41 | Data: Scaling to Many Tools | 1 | 58:02 |
| P42 | Retrieval Aware Training | 2 | 58:50 |
| P43 | AST Sub-Tree Matching to measure hallucination | 1 | 60:00 |
| P44 | Improved accuracy with reduced hallucination | 1 | 61:26 |
| P45 | Learning to Use Tools: Summary | 1 | 62:06 |
| P46 | Lecture Overview · Wrap up RAG (5 mins) | 1 | 17:44 |
| P47 | Why Standard Interfaces? | 1 | 63:46 |
| P48 | Standard Interfaces: Three Generations | 1 | 64:28 |
| P49 | REST APIs: Tools Over HTTP | 1 | 66:58 |
| P50 | Function Calling: Tools as JSON Schemas | 2 | 68:12 |
| P51 | Model Context Protocol (MCP) | 1 | 69:18 |
| P52 | MCP Architecture: MCP Host, MCP Client, MCP Server | 1 | 70:08 |
| P53 | MCP: Tool Discovery (tools/list) | 1 | 71:26 |
| P54 | MCP: Tool Execution (tools/call) | 1 | 72:06 |
| P55 | Example: Course LMS API → MCP Tools | 1 | 73:10 |
| P56 | Example: Inbound vs. Outbound Auth | 1 | 74:22 |
| P57 | Lecture Overview · Wrap up RAG (5 mins) | 1 | 75:24 |
| P58 | BFCL: Berkeley Function-Calling Leaderboard (Patil et al., 2025) | 1 | 75:34 |
| P59 | Berkeley Function Calling Leaderboard | 1 | 75:50 |
| P60 | Example Function Calls | 0 | — |
| P61 | ToolBench / ToolLLM: 16k Real APIs (Qin et al., 2023) | 1 | 76:56 |
| P62 | ToolBench / ToolLLM: 16k Real APIs (Qin et al., 2023) | 0 | — |
| P63 | 𝜏-bench: Tool-Agent-User Interaction (Yao et al., 2024) | 1 | 77:12 |
| P64 | Pass^k to reward reliability and consistency | 1 | 78:30 |
| P65 | （图示页） | 1 | 78:38 |
| P66 | 𝜏-bench | 1 | 78:52 |
| P67 | Failure Modes in Tool Use | 0 | — |
| P68 | Lecture Summary | 0 | — |

</details>

## 逐页对照

### P01 — Tool Use

页面图：`slides/p001.png`（本地）｜飞书图文版 P001

> 讲义文字（节选）：CS 329Z:Engineering AI Agents Tool Use  Diyi Yang

- 视频中**未稳定命中**该页，讲义文字（节选）：CS 329Z:Engineering AI Agents Tool Use  Diyi Yang

### P02 — Announcements

页面图：`slides/p002.png`（本地）｜飞书图文版 P002

> 讲义文字（节选）：Announcements  • Project proposal examples (see Canvas) • Compute credit • Big thanks to Google, Tinker, Laude • More to come  • Homework 1 out today • Proposal due on Oct 9 (Friday) 2

- 视频中**未稳定命中**该页，讲义文字（节选）：Announcements  • Project proposal examples (see Canvas) • Compute credit • Big thanks to Google, Tinker, Laude • More to come  • Homework 1 out today • Proposal due on Oct 9 (Frida

### P03 — Lecture Overview · Wrap up RAG (5 mins)

页面图：`slides/p003.png`（本地）｜飞书图文版 P003

> 讲义文字（节选）：Lecture Overview ●Wrap up RAG (5 mins)  ●Why tools? (5 mins) ●What are tools? (5 mins) ●Learning to call tools: Toolformer (15 mins) ●Scaling to many tools: Gorilla (10 mins) ●Standard interfaces: REST, function calling, MCP (15 mins) ●Evaluating tool use: BFCL, ToolBench, τ-bench (15 mins) Learning

**出现 1 · 00:10–01:16**（置信距离 3）

- **本页讲解**：[00:10] With that, let's go to our content today. [00:13] First, I'm going to wrap up a rag that we covered last week [00:17] in five minutes, and then we are going [00:19] to move towards tool use, particularly around the why [00:24] we need to consider tool use for agents, what are tools, [00:28] and how to get a model to learn what type of tool to use, [00:34] And then how can we actually scale [00:36] to many, many different type of tools we have? [00:39] We'll then shift from how to teach model to do it [00:43] to how to have a standard that people can [00:46] use different type of tools, from a standard interface [00:50] aspect, where we'll cover REST, function calling, and MACP. …（另有 8 句）
- **页前语境**：[00:05] Today, our topic is going to be around the tool use.
- **页后语境**：[01:18] So with that, let's coming back [01:21] to what we were talking about the last week. [01:24] So I talk about the RAG. [01:26] RAG is more from a design principle perspective, [01:29] where in the process of answering a question [01:33] or working on a task, we actually do retrieval

### P04 — Issues with RAG

页面图：`slides/p004.png`（本地）｜飞书图文版 P004

> 讲义文字（节选）：Issues with RAG 4 Retrieval-side Recall ceiling Missing evidence limits agent Stale index Embeddings not update Permission leak Use content not allowed to access Reader-side Lost in the middle Position bias Distraction Similar but irrelevant content Evidence conflict Sources or knowledge conflicts L

**出现 1 · 16:32–16:52**（置信距离 8）

- **本页讲解**：[16:29] Yes. This is what I was trying to summarize. [16:33] So I showed you an artifact or an issue with RAG. [16:37] But that does not mean that a RAG is not good on its own. [16:40] So I think as an overall general principle, [16:43] especially if you have external knowledge [16:45] during retrieval, fact sheet, [16:47] this is actually one type of tool use as well. [16:50] So retrieval itself is also a tool use.
- **页前语境**：[16:08] the memory component as well. Yes. [16:13] If you want to retrieve external knowledge or you have to use that. [16:21] I didn't hear your first sentence. [16:23] If you have to- [16:24] You have to use external knowledge. [16:27] Is there any alternative?
- **页后语境**：[16:54] So it's still a very powerful approach. [16:56] And when you need external data, [16:58] I would still recommend to go ahead with RAG. [17:01] However, just as large model being a very interesting [17:05] technology, there are problems of it. [17:07] There are also issues that we need to pay attention to. [17:10] So what I would recommend is that for your task,

### P05 — Problem: How many documents can we use?

页面图：`slides/p005.png`（本地）｜飞书图文版 P005

> 讲义文字（节选）：Problem: How many documents can we use? Why not get lots of documents and pass it to the LM?

**出现 1 · 03:40–04:18**（置信距离 1）

- **本页讲解**：[03:38] So let's get started. [03:41] So this is a very simple setup. [03:44] If you read this example, the prompt basically [03:47] says that let's write a high quality answer [03:50] for the gaming question. [03:52] You will only provide the search results. [03:55] And then what we are going to do is that we give you [03:57] many documents here, document one, document two, [04:00] document three, and then the question [04:03] is supposed to read all this content [04:05] and then retrieve the right document [04:08] and then do the question answering. …（另有 3 句）
- **页前语境**：[03:15] decided to inject something negative or malicious [03:21] in the retrieved documents? [03:22] And this actually will destroy or influence your RAG system. [03:28] So I want to go deep into one part here called [03:31] the lost in the middle, which is actually [03:33] a very big issue rag used to suffer from.
- **页后语境**：[04:20] why don't we just give a question answering system [04:24] a lot, a lot of documents? [04:26] We can literally give the internet here [04:28] if the context window permits.

**出现 2 · 04:30–04:42**（置信距离 2）

- **本页讲解**：[04:28] if the context window permits. [04:31] And also, what happens if we have instead of three, [04:35] but many, many, many documents? [04:37] And also, what if the position of the correct document [04:42] is not a two?
- **页前语境**：[04:16] So the question now is, if this is how we do it, [04:20] why don't we just give a question answering system [04:24] a lot, a lot of documents? [04:26] We can literally give the internet here
- **页后语境**：[04:43] It's actually 13, 43, or just somewhere in the sequence? [04:49] Would that change the reg results? [04:53] So the answer is yes. [04:54] And this is a very kind of classic lost in the middle results. [05:00] So if you look at this trend, many of them

### P06 — LM’s can’t pay attention to the entire context [Liu+ 2023]

页面图：`slides/p006.png`（本地）｜飞书图文版 P006

> 讲义文字（节选）：LM’s can’t pay attention to the entire context [Liu+ 2023] Best Closed-Book performance: GPT-3.5-Turbo, ~56% Best Oracle (only feed in relevant doc) performance: GPT-3.5-Turbo, ~88.5%

- 视频中**未稳定命中**该页，讲义文字（节选）：LM’s can’t pay attention to the entire context [Liu+ 2023] Best Closed-Book performance: GPT-3.5-Turbo, ~56% Best Oracle (only feed in relevant doc) performance: GPT-3.5-Turbo, ~88

### P07 — Retriever performance

页面图：`slides/p007.png`（本地）｜飞书图文版 P007

> 讲义文字（节选）：• Retriever performance  (yellow) rises slowly to  90% recall • RAG performance (other  lines) saturates very  quickly, after 10-20  documents. In practice: LMs cannot use many documents

**出现 1 · 06:26–07:10**（置信距离 8）

- **本页讲解**：[06:23] going to instead of thinking about the positions let's look at how many [06:27] documents we can retrieve and how does that affect the results. [06:32] So the yellow line here is the system the authors built, that is, how often the answer [06:39] is somewhere in the retrieved set. [06:42] And you can see that it slowly grow to about 90% at around five zero documents here. [06:50] And I think the other lines here are reader accuracy. [06:54] Most of the reader actually saturates after 10 to 20 documents and around like 50 to 60 [07:01] percent here and some even like go down here. [07:04] So the gap between the yellow and the rest is the evidence that models actually cannot [07:09] use.
- **页前语境**：[06:00] even without search. So this is quite surprising and the answer, the correct [06:08] answer is actually in the context but models actually ignore it. So this is the [06:15] very classic lost in the middle phenomena. So the same paper but I'm
- **页后语境**：[07:10] So more retrieved documents do not mean better results. [07:16] So you need to pick this kind of like carefully and then re-rank etc. [07:21] So all of this is trying to share with you [07:23] that even for an algorithm or a design principle, [07:27] as simple as RAG, it may suffer from certain issues,

### P08 — LLMs citation and hallucinations

页面图：`slides/p008.png`（本地）｜飞书图文版 P008

> 讲义文字（节选）：LLMs citation and hallucinations 8 • Unique benefit of  RAG: citing the  source • These citations  themselves are  generated by LLMs • So the citations could  also be hallucinated ..     How often does that  happen?

**出现 1 · 07:42–07:52**（置信距离 2）

- **本页讲解**：[07:40] If we go this a little bit deeper, [07:43] the reason why people like RAG is earlier days, [07:48] as model hallucinates, we want the evidence, [07:51] We want the citations.
- **页前语境**：[07:21] So all of this is trying to share with you [07:23] that even for an algorithm or a design principle, [07:27] as simple as RAG, it may suffer from certain issues, [07:31] such as loss in the middle, or such as they cannot actually [07:36] use all the retrieved documents there.
- **页后语境**：[07:53] If they tell us that coffee is not good for our health, [07:57] they may need to give us the article that supports that. [08:00] This is a mechanism called a citation. [08:02] And this is actually an earlier approach [08:04] to deal with hallucination. [08:07] But the interesting part here is that

**出现 2 · 08:10–08:26**（置信距离 2）

- **本页讲解**：[08:07] But the interesting part here is that [08:10] because citation is also generated by our arms, [08:14] citation itself can also be hallucinated. [08:18] That is, you were supposed to get a citation [08:21] to support your answer, [08:23] but your citation itself is also wrong.
- **页前语境**：[07:51] We want the citations. [07:53] If they tell us that coffee is not good for our health, [07:57] they may need to give us the article that supports that. [08:00] This is a mechanism called a citation. [08:02] And this is actually an earlier approach [08:04] to deal with hallucination.
- **页后语境**：[08:26] This is why you probably have heard of the lawyer situation [08:30] where they use LLMs to write a court case [08:34] where they were presented with very convincing instance, [08:38] but it turned out to be a hallucination. [08:42] If you kind of quantify this from a rigorous perspective,

### P09 — Outputs are easy to read / appear useful to rater (1-5 scale)

页面图：`slides/p009.png`（本地）｜飞书图文版 P009

> 讲义文字（节选）：9 Outputs are easy to read / appear useful to rater (1-5 scale) But precision and recall are both low.. • Unique benefit of  RAG: citing the  source • These citations  themselves are  generated by LLMs • So the citations could  also be hallucinated ..     How often does that  happen? LLMs citation a

**出现 1 · 09:18–09:58**（置信距离 2）

- **本页讲解**：[09:18] If you look at the citation correctness here, [09:22] so the left side is the citation precision [09:24] and the right side is the citation recall. [09:26] So this is a number from 1 to 100. [09:29] You can see that, wow, the precision is only 75, [09:34] which means that the other 25, other one quarter, [09:38] is actually fake or hallucinating content, [09:42] which means that if you get a full reference there, [09:45] one of them is wrong. [09:47] And same is if you look at the recall. [09:49] This is also pretty low here. [09:52] And I think that this actually reveal …（另有 2 句）
- **页前语境**：[08:54] And they actually look at the different search engines, Bing, Propelacity, and the YouTube. [09:00] at here, if you look at the perceived utility from users [09:05] from 1 to 5, it's actually pretty high, 4.5, 4.48. [09:10] So users think of the results from RAG of high quality [09:15] and float.
- **页后语境**：[10:01] The generation still indicates issues. [10:06] This is also a phenomenon that I want [10:08] to connect with research community. [10:11] So LMS citations and hallucinations [10:14] is actually a big topic. [10:16] Last year, a team was looking at New York's,

**出现 2 · 10:23–10:48**（文本对齐）

- **本页讲解**：[10:23] A lot of the papers are getting accepted there. [10:27] and they check how many of those papers [10:30] actually contain hallucinated citations. [10:33] And turns out that there was at least 100 [10:36] new hallucinations in Europe's proceedings. [10:39] And this is the paper many of us read [10:42] to get to know algorithms, to know a field, [10:45] but we start to see this.
- **页前语境**：[10:01] The generation still indicates issues. [10:06] This is also a phenomenon that I want [10:08] to connect with research community. [10:11] So LMS citations and hallucinations [10:14] is actually a big topic. [10:16] Last year, a team was looking at New York's, [10:21] which is a big machine learning conference.
- **页后语境**：[10:48] Not only with research papers, [10:50] we also start to see this hallucination of citations [10:52] in student research project and the course project. [10:56] So make sure whatever you submit represents your standard [11:00] and the quality.

### P10 — LLMs citation and hallucinations

页面图：`slides/p010.png`（本地）｜飞书图文版 P010

> 讲义文字（节选）：LLMs citation and hallucinations 10

**出现 1 · 11:02–11:20**（置信距离 6）

- **本页讲解**：[11:00] and the quality. [11:02] This year, I cleared a conference, [11:05] which I served as a program chair. [11:07] We also encountered a lot of hallucinating the reference. [11:12] So as a result, there was a conference level action [11:16] to do desk reject based on hallucinating the reference.
- **页前语境**：[10:45] but we start to see this. [10:48] Not only with research papers, [10:50] we also start to see this hallucination of citations [10:52] in student research project and the course project. [10:56] So make sure whatever you submit represents your standard
- **页后语境**：[11:21] So all of this is just to let you [11:23] know that those content may look very authoritative, [11:26] may have a citation or a link, but it's a little bit unclear [11:31] whether they are correct. [11:34] So the last piece of information I want to present here,

### P11 — （图示页）

页面图：`slides/p011.png`（本地）｜飞书图文版 P011

> 讲义文字（节选）：11

**出现 1 · 11:38–13:02**（置信距离 0）

- **本页讲解**：[11:34] So the last piece of information I want to present here, [11:38] because this is a really neat algorithm. [11:41] It's called a needle in a haystack here. [11:44] So if you look at this figure, the x-axis [11:47] is actually the context lens. [11:50] So here, it's a range from 1 to 200k context. [11:55] The model being tested here is a very earlier model, [11:58] cloud 2.1. [12:00] And then. [12:00] you can see on the y-axis, imagine we have one correct [12:05] fact, just like one, one correct fact in a long document. [12:10] And then what if we are going to vary the document …（另有 18 句）
- **页前语境**：[11:16] to do desk reject based on hallucinating the reference. [11:21] So all of this is just to let you [11:23] know that those content may look very authoritative, [11:26] may have a citation or a link, but it's a little bit unclear [11:31] whether they are correct.
- **页后语境**：[13:05] then I can get it right. [13:06] But if it happens like several decades ago, [13:10] or like several documents away from me, [13:12] I cannot get it right. [13:14] So this is actually very surprising

**出现 2 · 13:14–13:28**（置信距离 0）

- **本页讲解**：[13:14] So this is actually very surprising [13:16] because for the first time, [13:18] we see that the expected model can handle [13:21] a 200 key token contacts. [13:24] It cannot reliably use it.
- **页前语境**：[13:01] That is, as long as the correct answer is what I just read, [13:05] then I can get it right. [13:06] But if it happens like several decades ago, [13:10] or like several documents away from me, [13:12] I cannot get it right.
- **页后语境**：（无）

### P12 — （图示页）

页面图：`slides/p012.png`（本地）｜飞书图文版 P012

> 讲义文字（节选）：12 https://github.com/gkamradt/needle-in-a-haystack

**出现 1 · 13:28–14:30**（置信距离 3）

- **本页讲解**：[13:24] It cannot reliably use it. [13:29] So if we do the same kind of needle in a haystack test [13:34] with GPT-4, this is actually a very performative model. [13:39] And here, the context window is 128k here. [13:43] So first, we see that seems great, [13:45] because the color we see here is mostly gray here. [13:50] But you also see that there are some kind of degrade here, [13:55] especially around like 73K, [13:58] we start to see some kind of a red-yellow color here. [14:02] And if you look at this box that we highlighted, [14:05] I think most of those facts, [14:07] they are around like 10 to 15% during that range. …（另有 5 句）
- **页前语境**：（无）
- **页后语境**：[14:30] Okay, so this is a quick overview [14:33] of many of the issues with RAC. [14:35] Despite that, I think it's still a very cool design principle [14:39] because it gave model the capability [14:42] to use external knowledge [14:44] that's not memorized by the model. [14:46] So still a very good principle for us to think about [14:49] when building agents.

### P13 — Issues with RAG

页面图：`slides/p013.png`（本地）｜飞书图文版 P013

> 讲义文字（节选）：Issues with RAG 13 Retrieval-side Recall ceiling Missing evidence limits agent Stale index Embeddings not update Permission leak Use content not allowed to access Reader-side Lost in the middle Position bias Distraction Similar but irrelevant content Evidence conflict Sources or knowledge conflicts 

- 视频中**未稳定命中**该页，讲义文字（节选）：Issues with RAG 13 Retrieval-side Recall ceiling Missing evidence limits agent Stale index Embeddings not update Permission leak Use content not allowed to access Reader-side Lost 

### P14 — Lecture Overview · Wrap up RAG (5 mins)

页面图：`slides/p014.png`（本地）｜飞书图文版 P014

> 讲义文字（节选）：Lecture Overview ●Wrap up RAG (5 mins)  ●Why tools? (5 mins) ●What are tools? (5 mins) ●Learning to call tools: Toolformer (15 mins) ●Scaling to many tools: Gorilla (10 mins) ●Standard interfaces: REST, function calling, MCP (15 mins) ●Evaluating tool use: BFCL, ToolBench, τ-bench (15 mins) 15

- 视频中**未稳定命中**该页，讲义文字（节选）：Lecture Overview ●Wrap up RAG (5 mins)  ●Why tools? (5 mins) ●What are tools? (5 mins) ●Learning to call tools: Toolformer (15 mins) ●Scaling to many tools: Gorilla (10 mins) ●Stan

### P15 — LLMs Cannot Solving That?

页面图：`slides/p015.png`（本地）｜飞书图文版 P015

> 讲义文字（节选）：LLMs Cannot Solving That? 16 https://x.com/yuntiandeng/status/1836114401213989366

**出现 1 · 19:06–19:38**（置信距离 4）

- **本页讲解**：[19:06] this figure is doing O1, which is a pretty strong reasoning [19:10] model that's supposed to be much smarter [19:13] and capable with math. [19:15] So let's do the same task. [19:17] But then you also see this trend. [19:19] When we increase the number of digits in the multiplication, [19:23] even when it's only like 4, you start [19:26] to observe that things start to get right here. [19:29] Right means, like, failure. [19:33] So you see that we start to have worse and worse performance [19:37] in multiplication.
- **页前语境**：[18:43] So overall, you start to notice that it's so interesting. [18:47] This very capable technology, but then [18:50] their accuracy for multiplication is only 59% accuracy. [18:56] their performance on AMI or other kind of score [18:58] is probably much higher than this. [19:02] If you argue like, OK, maybe GPT-4 was not very capable,
- **页后语境**：[19:38] Multiplication is not a hard task. [19:40] I mean, as long as you learn how to do A times B, [19:45] you're the humans can actually do the generalization [19:48] to multiple digits easily. [19:50] But this seems to be an issue with earlier models. [19:54] And this trend is actually very general,

### P16 — LLMs Struggle as Task Complexity Increases

页面图：`slides/p016.png`（本地）｜飞书图文版 P016

> 讲义文字（节选）：LLMs Struggle as Task Complexity Increases 17 Zero-shot accuracy. Axes refer to problem sizes (number of digits in multiplication, number of  houses and attributes in puzzle, and sequence length in the DP task) (Dziri et al., 2023)

**出现 1 · 19:56–20:22**（置信距离 3）

- **本页讲解**：[19:54] And this trend is actually very general, [19:58] like here on my screen, similar VAB. [20:01] You see that not only for multiplication, [20:04] for puzzles, like solving puzzles, [20:06] or even doing like a dynamic programming, [20:09] as the situation get more complex, [20:12] model performance start to get worse. [20:15] That is, maybe models only know how to solve easy problems, [20:20] not harder problems. [20:22] This is not a bug in one particular model.
- **页前语境**：[19:37] in multiplication. [19:38] Multiplication is not a hard task. [19:40] I mean, as long as you learn how to do A times B, [19:45] you're the humans can actually do the generalization [19:48] to multiple digits easily. [19:50] But this seems to be an issue with earlier models.
- **页后语境**：（无）

**出现 2 · 20:22–21:14**（文本对齐）

- **本页讲解**：[20:22] This is not a bug in one particular model. [20:25] And I think the pattern here is that those models [20:28] seems pretty good when the problem is small. [20:31] And then the accuracy actually drop as the number of steps [20:36] that needs to be used to actually grow here. [20:40] So this is actually maybe a component that, [20:43] what if we can actually delegate that to something else? [20:46] Because the model seems still capable. [20:49] they just cannot handle very complicated task. [20:53] This actually lead me to the introduction of tools here. [20:59] So [21:00] So here I summarize why LMs on its own …（另有 4 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P17 — Why Tools?

页面图：`slides/p017.png`（本地）｜飞书图文版 P017

> 讲义文字（节选）：Why Tools?  What LLMs can't compute 1. Arithmetic at scale 2. Multi-step logical deduction 3. Exact, verifiable operations What LLMs never saw in training 1. Long-tail facts 2. Post-cutoff events 3. Private and proprietary data What LLMs can't reach 1. Non-language interfaces (e.g., APIs, databases)

**出现 1 · 21:14–22:11**（文本对齐）

- **本页讲解**：[21:14] models seem to struggle. [21:16] And this is true with multi-step logic deduction, exact [21:21] or very verifiable settings. [21:24] The other thing related to what's [21:26] the weather today in Palo Alto, if the model didn't see that [21:31] in the training coppers, it's really hard for them [21:34] to get them right. [21:35] So you can imagine that the long tail facts, [21:37] or post the cutoff events, or private proprietary [21:46] or external data model seems to struggle with it. [21:50] The other thing is that model seems [21:53] to do well with text, code, math. …（另有 5 句）
- **页前语境**：（无）
- **页后语境**：[22:11] So this is actually what agents can do for you. [22:15] I mean, if they cannot do three digits by three digits, [22:19] maybe we can give them a calculator here. [22:22] If they cannot write dynamic programming easily, [22:24] maybe we can get them to write a code instead. [22:28] We can also give them symbolic solvers, [22:31] verifier that we have from other research field.

**出现 2 · 22:10–23:20**（置信距离 7）

- **本页讲解**：[22:08] that we want to get out of. [22:11] So this is actually what agents can do for you. [22:15] I mean, if they cannot do three digits by three digits, [22:19] maybe we can give them a calculator here. [22:22] If they cannot write dynamic programming easily, [22:24] maybe we can get them to write a code instead. [22:28] We can also give them symbolic solvers, [22:31] verifier that we have from other research field. [22:34] In terms of content that they never see [22:37] in the training coppers, [22:39] we can give them retrieval, reg, web search. [22:43] We can let them access newsfeed, …（另有 11 句）
- **页前语境**：[21:50] The other thing is that model seems [21:53] to do well with text, code, math. [21:56] But we also have a lot of APIs, database, [21:59] like non-language interface. [22:03] We also have the physical world. [22:05] We may also have some kind of live states
- **页后语境**：[23:22] on what really defines an agent, [23:25] what is agentic system and what is not. [23:27] And one big factor is actually whether the system [23:31] knows how to use tools. [23:33] And this is actually a really big differentiator there.

### P18 — What Are Tools?

页面图：`slides/p018.png`（本地）｜飞书图文版 P018

> 讲义文字（节选）：What Are Tools?  An LM-used tool is a function  interface to a computer  program that runs externally  to the LM, where the LM  generates the function calls  and input arguments in order  to use the tool 19 Wang, Zhiruo, Zhoujun Cheng, Hao Zhu, Daniel Fried, and Graham Neubig. "What are tools anyway

**出现 1 · 23:38–24:20**（置信距离 3）

- **本页讲解**：[23:33] And this is actually a really big differentiator there. [23:38] Okay, so what are tools? [23:41] We do not need a formal definition here, [23:44] but just to kind of separate this [23:47] with a lot of the real world tools we have, [23:49] such as a car. [23:51] Here, we are talking about a large English model to use. [23:57] You can view them as a function interface to a computer. [24:00] computer program that runs externally to the LAM, where the LAM actually generates the [24:06] function calls and input parameters, arguments in order to use the tool. [24:13] This is probably a little bit abstract, and I want to mention two words here. [24:19] First external.
- **页前语境**：[23:20] I think in earlier days, there was a lot of debate [23:22] on what really defines an agent, [23:25] what is agentic system and what is not. [23:27] And one big factor is actually whether the system [23:31] knows how to use tools.
- **页后语境**：[24:20] For a lot of the tool used, the model does not need to do the task themselves. [24:26] We only need to write down the two use kind of arguments. [24:30] And then some external program will do it. [24:34] So this is why it's external. [24:35] We'll see some of the examples later.

**出现 2 · 24:38–24:46**（置信距离 4）

- **本页讲解**：[24:35] We'll see some of the examples later. [24:38] Second word that I want to highlight here [24:40] is function interface. [24:42] So a lot of the tool we are going to see is not like, [24:45] OK, here's a car.
- **页前语境**：[24:19] First external. [24:20] For a lot of the tool used, the model does not need to do the task themselves. [24:26] We only need to write down the two use kind of arguments. [24:30] And then some external program will do it. [24:34] So this is why it's external.
- **页后语境**：[24:47] What we are going to see is that it's a text [24:49] string with a name, with a signature, [24:51] with some kind of parameters or arguments. [24:54] So this is actually what we want the models to learn to use. [24:58] It's actually a very interesting setup [25:01] because our arms, in general, are trying to deal with tags.

**出现 3 · 25:12–25:42**（置信距离 3）

- **本页讲解**：[25:10] maybe it would work better. [25:13] So on this figure, you can see that one of the tool use, [25:17] if we want to know what's the time right now, [25:20] they can actually use get time to access the real world [25:23] and figure out that it's 3 p.m. right now. [25:26] And then similarly, they can do some calculations. [25:31] Instead of doing this very complicated math [25:33] that's going to fail, [25:35] it gave it to an external calculator here [25:38] and then can get the correct result. [25:41] So this table actually give you a wide range of examples
- **页前语境**：[24:51] with some kind of parameters or arguments. [24:54] So this is actually what we want the models to learn to use. [24:58] It's actually a very interesting setup [25:01] because our arms, in general, are trying to deal with tags. [25:06] So if we could put a tool use [25:08] also in a similar textual format,
- **页后语境**：（无）

### P19 — Scenarios of Tool Use

页面图：`slides/p019.png`（本地）｜飞书图文版 P019

> 讲义文字（节选）：Scenarios of Tool Use 20

**出现 1 · 25:42–26:10**（置信距离 4）

- **本页讲解**：[25:41] So this table actually give you a wide range of examples [25:46] in terms of the two use. [25:48] I already talk about knowledge access [25:50] or computation activities. [25:53] They can also interact with the real world, [25:55] such as gather weather, gather location, [25:59] look at your calendar, and use your email. [26:04] They can deal with non-text modalities, [26:08] such as maybe they will call image generation tool
- **页前语境**：（无）
- **页后语境**：[26:12] to generate a meme for your specific task. [26:17] So otherwise, you are going to rely on the model themselves [26:20] to do image generation, [26:21] but now you can actually delegate it [26:23] to external image generation tool.

**出现 2 · 26:26–26:50**（置信距离 3）

- **本页讲解**：[26:27] So the last column here is actually something [26:30] I think open to use to a wider range of domains. [26:35] Not only this kind of very ready to use tools [26:38] such as calculator or like Gather Weather API, [26:44] we also have models that we have trained in the past. [26:47] We may have really good machine translation systems.
- **页前语境**：[26:08] such as maybe they will call image generation tool [26:12] to generate a meme for your specific task. [26:17] So otherwise, you are going to rely on the model themselves [26:20] to do image generation, [26:21] but now you can actually delegate it [26:23] to external image generation tool.
- **页后语境**：[26:50] Maybe there's a dictionary that someone maintains [26:53] and it's just awesome to explain the meaning of a word [26:56] in your favorite language. [26:58] And then a lot of those external tools are. [27:00] systems, models that we have built, [27:02] they can also be used as a tool here. [27:05] So the definition of tool is actually very broad. [27:09] Okay, so again, let's look at one last example here

### P20 — Basic Tool Use Examples

页面图：`slides/p020.png`（本地）｜飞书图文版 P020

> 讲义文字（节选）：Basic Tool Use Examples 21 What is 17,423 × 892? It is calculate(17423 × 892) It is 15,541,316 call the tool return result calculator

**出现 1 · 27:14–28:28**（置信距离 3）

- **本页讲解**：[27:13] before I go deep into two use. [27:16] So our familiar multiplication example here. [27:20] What is 17,423 times 892? [27:27] I do not know the answer, [27:29] but models also do not. [27:31] However, they can actually write it down in this format. [27:35] So the one that I highlighted here in yellow [27:38] is actually a specific tool call here. [27:41] So you can see that it's not like some other format, [27:45] it's actually in text. [27:47] It uses like a specific indicator [27:50] to let the models know that here, …（另有 13 句）
- **页前语境**：[26:53] and it's just awesome to explain the meaning of a word [26:56] in your favorite language. [26:58] And then a lot of those external tools are. [27:00] systems, models that we have built, [27:02] they can also be used as a tool here. [27:05] So the definition of tool is actually very broad. [27:09] Okay, so again, let's look at one last example here
- **页后语境**：（无）

### P21 — Lecture Overview · Wrap up RAG (5 mins)

页面图：`slides/p021.png`（本地）｜飞书图文版 P021

> 讲义文字（节选）：Lecture Overview ●Wrap up RAG (5 mins)  ●Why tools? (5 mins) ●What are tools? (5 mins) ●Learning to call tools: Toolformer (15 mins) ●Scaling to many tools: Gorilla (10 mins) ●Standard interfaces: REST, function calling, MCP (15 mins) ●Evaluating tool use: BFCL, ToolBench, τ-bench (15 mins) 22

**出现 1 · 28:28–28:34**（置信距离 2）

- **本页讲解**：[28:27] So before we talk about how to really enable models [28:31] to learn how to use tools, any questions so far?
- **页前语境**：（无）
- **页后语境**：[28:37] So maybe a decade ago, we had all these interface definition [28:40] languages and all the distributed and object stuff [28:44] all about type checking in order to make sure [28:47] that we could get an interface call right. [28:49] And it seems like all of your examples were strings. [28:52] So now we've blown away type checking.

### P22 — LLMs can teach themselves to use tools (Schick et al., 2023)

页面图：`slides/p022.png`（本地）｜飞书图文版 P022

> 讲义文字（节选）：LLMs can teach themselves to use tools (Schick et al., 2023) 23 ●Toolformer trains LMs to  decide which APIs to call, when  to call them, what arguments to  pass, and how to best  incorporate the results. ●Use self-supervised learning  with a handful of  demonstrations for each API.

**出现 1 · 31:38–33:46**（置信距离 2）

- **本页讲解**：[31:36] let's teach models to use tools. [31:40] So the title here is literally what I have been seeing. [31:43] That is, large language models, they [31:46] can teach themselves to use tools. [31:50] So let's be a little bit slow here. [31:53] The system I'm going to share with you [31:54] is called a two-former, earlier from Madhub. [31:59] It basically trains large language model [32:01] to decide which API tool to use, when to use them, [32:06] what arguments I'm going to generate to pass, [32:10] and how to better incorporate those results. [32:13] So we have four stage here. …（另有 27 句）
- **页前语境**：[31:16] It feels like a lot of decisions we need to make. [31:19] And I think many of us have learned machine learning. [31:22] If you figure out that there is a question [31:24] that we need to decide whether to do it, [31:27] which tool to use, this is actually a very classic kind [31:31] of machine learning question. [31:33] So what I'm going to show next is,
- **页后语境**：（无）

**出现 2 · 34:32–34:44**（置信距离 2）

- **本页讲解**：[34:31] such as this very slightly different format that [34:37] very different than natural language, [34:39] but it's also certain type of thing [34:42] that's related to natural language. [34:44] So what if we can actually create a data set?
- **页前语境**：[34:20] Okay, only five tools. [34:23] So now think about a method. [34:25] So what would it be a good training? [34:27] I already showed you some of the examples earlier,
- **页后语境**：（无）

**出现 3 · 35:48–36:02**（置信距离 1）

- **本页讲解**：[35:44] that make it look like the format I shared earlier. [35:48] And now I'm going to train a model on top of that. [35:51] In the inference stage, wherever they saw this kind of prefix, [35:56] they are going to generate a to call at a certain position. [35:59] So this is a little. [36:00] literally a learning problem.
- **页前语境**：[35:41] and I want to insert a few two calls in this string
- **页后语境**：[36:03] So as I mentioned, there are many steps. [36:05] So let's now kind of go a little bit deeper here.

### P23 — Toolformer: Candidate Tools

页面图：`slides/p023.png`（本地）｜飞书图文版 P023

> 讲义文字（节选）：Toolformer: Candidate Tools • Q&A system, calculator, search engine, translation system, calendar. 24 What other name is Pittsburgh known by? The Steel City War memorial Flodden […] was created in  memory of the Battle of  Flodden. 3435*235/9 89691.67 ∅ Thursday, March 10, 2019 Os Melhores Escolas e

**出现 1 · 33:46–34:22**（置信距离 3）

- **本页讲解**：[33:43] So those are the questions we need a model to learn. [33:47] Okay, so before I talk about what's going to happen, [33:50] I'll share you that in two formers, [33:53] the first system that kind of learn how to use tools, [33:56] or maybe the first of many systems, [33:59] actually only work with five tools. [34:02] Today, our agents can actually use thousands of tools. [34:06] But this is actually an earlier idea. [34:08] So there was only five systems we provide. [34:11] A QA system, a calculator here, a search engine, [34:16] a translation system, a calendar. [34:19] And this is all what we have. …（另有 1 句）
- **页前语境**：（无）
- **页后语境**：[34:23] So now think about a method. [34:25] So what would it be a good training? [34:27] I already showed you some of the examples earlier, [34:31] such as this very slightly different format that

### P24 — Toolformer: Method

页面图：`slides/p024.png`（本地）｜飞书图文版 P024

> 讲义文字（节选）：Toolformer: Method • Create a new dataset augmented with API calls • Finetune GPT-J (6B) using this new dataset 25

**出现 1 · 34:44–35:44**（置信距离 8）

- **本页讲解**：[34:44] So what if we can actually create a data set? [34:47] The data set is going to be that kind of string [34:51] that I showed you. [34:52] So every real sentence will have some kind of [34:56] augmented format with API calls. [34:59] And then what if we can actually [35:01] trim a model on top of that? [35:03] Then at inference stage, my model [35:06] knows when to generate such tokens, [35:11] how to parse the results. [35:13] So we literally turn that into a learning problem here. [35:17] On my screen, you probably saw that I showed you this. …（另有 7 句）
- **页前语境**：（无）
- **页后语境**：[35:44] that make it look like the format I shared earlier.

### P25 — Toolformer: (1) Sample API Calls

页面图：`slides/p025.png`（本地）｜飞书图文版 P025

> 讲义文字（节选）：Toolformer: (1) Sample API Calls 26 For an input 𝒙,  select positions 𝑖 where 𝑝𝑖> 𝜏𝑠, then sample API call  candidates 𝑐𝑖 1, 𝑐𝑖 2, … 𝑐𝑖 𝑚.  Your task is to add calls to a Question Answering API to a piece of text […] Input: Pittsburgh is known as the Steel City. Output: Pittsburgh is known as [QA("W

**出现 1 · 36:08–37:00**（置信距离 3）

- **本页讲解**：[36:05] So let's now kind of go a little bit deeper here. [36:09] First is a sentence has so many words. [36:13] Like this sentence, Pittsburgh is known [36:16] as the steel city here. [36:17] So if you need to insert an API call, [36:20] or if you know where to insert an API call, [36:23] where is actually a design choice. [36:27] So we are going to call this magic position I here. [36:31] So for any kind of input, we first [36:34] need to select that position i, where if we insert an API call [36:39] there, that makes a lot of sense. [36:42] So assume we know this. …（另有 5 句）
- **页前语境**：[36:00] literally a learning problem. [36:03] So as I mentioned, there are many steps.
- **页后语境**：[37:02] can give us the highest probability [37:04] of inserting an API call. [37:06] So this is the first step. [37:08] Once I decide that, OK, this is a position [37:11] I want to insert an API call. [37:13] What should I do next? [37:15] I'm going to just sample different API call I can use

### P26 — Toolformer: (2) Execute API Calls

页面图：`slides/p026.png`（本地）｜飞书图文版 P026

> 讲义文字（节选）：Toolformer: (2) Execute API Calls 27 We then execute these API calls and filter out all calls which do not  reduce the loss 𝐿𝑖 over the next tokens.  What other name is Pittsburgh known by? ? The Steel city Pittsburgh is known as [QA("What other name is Pittsburgh known by?")  →the Steel City] the S

**出现 1 · 37:18–38:00**（置信距离 7）

- **本页讲解**：[37:15] I'm going to just sample different API call I can use [37:19] here, because once I know the position three, [37:23] I could use a QA system. [37:24] I could use a math. [37:25] I could use a search engine. [37:27] I could use many, many choices here. [37:29] So which call is going to be great? [37:32] So here, we will have several candidates of API call, [37:37] and then we literally are going to execute those API calls. [37:41] On the figure here, you can see that when I know [37:44] that I need a QA call here, I got the answer [37:48] that it's called a still city, and then I execute that …（另有 3 句）
- **页前语境**：[37:00] So we basically want to find those positions that [37:02] can give us the highest probability [37:04] of inserting an API call. [37:06] So this is the first step. [37:08] Once I decide that, OK, this is a position [37:11] I want to insert an API call. [37:13] What should I do next?
- **页后语境**：[38:00] But now, imagine I tried five different APIs, [38:04] and they all give me some kind of execution outcome. [38:07] Which one should I use as my ground truth here? [38:10] So this is what we call a filtering process. [38:14] The process is also very straightforward. [38:17] So we are going to make this as a learning problem, [38:19] as I mentioned.

### P27 — Toolformer: (3) Filter API Calls

页面图：`slides/p027.png`（本地）｜飞书图文版 P027

> 讲义文字（节选）：Toolformer: (3) Filter API Calls 28 Weighted cross-entropy loss  Compare two differences of this loss: Keep API calls larger than a threshold 𝜏𝑓 Both API call and execution output  Doing no API call and doing an API call without output

**出现 1 · 38:52–39:46**（文本对齐）

- **本页讲解**：[38:48] like wait here, this basically decays with distance. [38:52] So tokens right after the call actually count more, but tokens really further away actually [39:00] does not count. [39:00] count a lot. [39:02] So then what this model does to kind of filter this [39:06] is literally a comparison. [39:08] OK, so we have LI plus. [39:10] This is that we are going to give not only the current prefix, [39:15] but also the tool call and the execution output. [39:19] So this is a complete package. [39:21] This is our LI plus. [39:23] LI manners is like two baselines. …（另有 7 句）
- **页前语境**：[38:24] This is a very classic cross-entropy loss on the tokens from position i and onwards. [38:33] So basically j starts from i, so everything that I'm going to generate from the current [38:38] token till the end. [38:41] One minor thing different from the classic cross-entropy is that we also add this w,
- **页后语境**：[39:46] then I'm going to keep this specific API call. [39:50] So this is actually what's happening here. [39:54] Let's look at one example.

### P28 — Toolformer: (3) Filter API Calls - Example

页面图：`slides/p028.png`（本地）｜飞书图文版 P028

> 讲义文字（节选）：Toolformer: (3) Filter API Calls - Example 29

**出现 1 · 39:56–40:24**（置信距离 8）

- **本页讲解**：[39:54] Let's look at one example. [39:56] So the loss function that I mentioned to you [39:59] that weighted decay cross entropy. [40:01] So let's say we use it to calculate my example of [40:05] Pittsburgh is known by what? [40:09] And then the prefix is Pittsburgh is known by. [40:12] And then let's say we got a Steel City [40:14] from this kind of QA API call. [40:18] So the condition A is that I'm not going to do any API call. [40:22] I will just have this prefix [40:24] and then you get your loss, 2.5 here.
- **页前语境**：[39:44] If this is bigger than a threshold, [39:46] then I'm going to keep this specific API call. [39:50] So this is actually what's happening here.
- **页后语境**：[40:27] If I get the QA call, [40:29] but I didn't give them the answer. [40:32] This is one of the stronger baseline there. [40:36] You can see that my loss is only 2.1. [40:39] If I execute this QA API call [40:42] and also give them the answer,

### P29 — Example Text and Usefulness Scores

页面图：`slides/p029.png`（本地）｜飞书图文版 P029

> 讲义文字（节选）：Example Text and Usefulness Scores  30

**出现 1 · 42:40–43:04**（置信距离 4）

- **本页讲解**：[42:37] And overall, if you just look at more examples, [42:41] so I give you the usefulness score, [42:44] that is the loss comparison. [42:45] So you can see that the first one, [42:49] the WIO will be open on Friday, March 10th, [42:53] so actually they can figure out this with the right API call. [42:58] And then the useful score of this one versus the last one [43:01] is not very useful. [43:02] So you can see the score is pretty low. [43:04] So this is actually how you are going
- **页前语境**：[42:18] So this is why this learning-based approach [42:21] may not be the best, and we will see the evolution [42:24] of how things go. [42:26] Okay, I hope the part is clear, [42:29] like in terms of how they determine [42:31] where to insert API call, [42:33] and then how to determine which API call to use.
- **页后语境**：[43:06] to determine whether a particular API call is [43:09] useful in a position or not.

### P30 — Toolformer Result on Diverse Tasks

页面图：`slides/p030.png`（本地）｜飞书图文版 P030

> 讲义文字（节选）：Toolformer Result on Diverse Tasks 31 18.3 25.3 7.7 4.0 11.0 33.3 31.0 37.7 27.0 11.0 24.7 39.3 14.7 1.0 4.0 Fact Completion Question Answering Math Temporal Multilingual GPT-J (6B) Toolformer (6B) GPT-3 (175B)

**出现 1 · 43:12–44:02**（置信距离 4）

- **本页讲解**：[43:09] useful in a position or not. [43:12] So two formers actually work pretty well [43:15] when it was first introduced. [43:17] So on my screen, you see five different types of tasks. [43:21] Fact, checking, question answering, math, temporal, [43:24] multilingual. [43:26] You can see that models are doing extremely well, [43:29] especially like two formers is probably many times [43:33] smaller than GPT-3. [43:35] You can see that two formers is actually [43:38] turned on GPT-J here, so it's much smaller than GPT-3. [43:43] You can see that at least the two formers results are math. …（另有 4 句）
- **页前语境**：[43:04] So this is actually how you are going [43:06] to determine whether a particular API call is
- **页后语境**：[44:03] It's actually like how modern agencies actually work, [44:08] that basically inside of an output, [44:10] you can stream the model decides to switch to a tool. [44:13] It's more like after one agent turn, [44:16] the agent decides, okay, I'm going to use these tools, [44:18] and another agent turn, it does the output. [44:20] Like, do you have a question?

### P31 — GPT-2 Models with and without Toolformer

页面图：`slides/p031.png`（本地）｜飞书图文版 P031

> 讲义文字（节选）：GPT-2 Models with and without Toolformer 32

**出现 1 · 44:50–45:13**（文本对齐）

- **本页讲解**：[44:44] it's more like agents actually decided that okay, I need to use a tool for this particular question and then they [44:50] retrieve one tool and maybe it didn't work and then they go to another tool [44:54] etc so you get a trace of how agent they use tools okay [45:00] Let's continue, since this is a very classical work [45:03] and people are already eager to ask more than questions. [45:07] So even for a model like a GPT-2 size with and without two
- **页前语境**：[44:24] Again, I'm going to show you an evolution of how the agent the two use evolves at the what I'm covering right now [44:31] It's actually like when you generate each token [44:34] One of the token may trigger the two use and then you put that as part of your generation [44:39] So this is the current fashion later when we go to the very agentic systems today
- **页后语境**：[45:13] formers, the change is actually a lot. [45:17] So the blue curve is actually when we have two formers, [45:20] and then the right is without a two formers. [45:22] And the dashed line here refers to GPT-3. [45:25] So you can see that this is actually [45:26] a very important design. [45:30] Going back to some of the earlier question, [45:32] that is, oh, this is a fashion where the model is generating

**出现 2 · 45:08–45:30**（置信距离 2）

- **本页讲解**：[45:07] So even for a model like a GPT-2 size with and without two [45:13] formers, the change is actually a lot. [45:17] So the blue curve is actually when we have two formers, [45:20] and then the right is without a two formers. [45:22] And the dashed line here refers to GPT-3. [45:25] So you can see that this is actually [45:26] a very important design.
- **页前语境**：[44:44] it's more like agents actually decided that okay, I need to use a tool for this particular question and then they [44:50] retrieve one tool and maybe it didn't work and then they go to another tool [44:54] etc so you get a trace of how agent they use tools okay [45:00] Let's continue, since this is a very classical work [45:03] and people are already eager to ask more than questions.
- **页后语境**：[45:30] Going back to some of the earlier question, [45:32] that is, oh, this is a fashion where the model is generating [45:36] next token, and then suddenly we let [45:38] them to do this kind of tool use. [45:41] And apparently, since this has a lot of connection [45:44] to words, tokens, there was a lot of work [45:48] talking about, what if we just view tools as words?

### P32 — View Tools as “Words”? Toolken GPT [Hao et al., 2024]

页面图：`slides/p032.png`（本地）｜飞书图文版 P032

> 讲义文字（节选）：View Tools as “Words”?  Toolken GPT [Hao et al., 2024] 33 ●Represent each tool as a token (“toolken”) and learns an embedding for it.   ●Once a toolken is triggered, LM will complete arguments for the tool to execute.

**出现 1 · 45:53–46:19**（文本对齐）

- **本页讲解**：[45:53] And then there is this study called a token GPT. [45:57] So you basically view each tool as a token. [46:00] And then you can actually learn an embedding for it. [46:03] So whenever in the generation process, a token, [46:06] not token, a token is triggered, [46:09] large version mode will complement the arguments [46:12] and then for the tool to execute. [46:14] So now we actually really use it [46:16] in a token-based fashion.
- **页前语境**：[45:32] that is, oh, this is a fashion where the model is generating [45:36] next token, and then suddenly we let [45:38] them to do this kind of tool use. [45:41] And apparently, since this has a lot of connection [45:44] to words, tokens, there was a lot of work [45:48] talking about, what if we just view tools as words?
- **页后语境**：[46:19] So I'll give you a quick example. [46:22] We'll be very fast here. [46:23] So imagine you are solving kind of like a math problem here

**出现 2 · 46:24–46:54**（置信距离 2）

- **本页讲解**：[46:23] So imagine you are solving kind of like a math problem here [46:28] And then at this point, the model needs [46:31] to generate the answer for this math question. [46:33] And then they decided that I need to use JCD function here. [46:37] And then they triggered that. [46:39] They used the embedding, that embedding got triggered. [46:42] And then they do this kind of calculation. [46:45] So as a result, you can see that there is this reasoning mode. [46:49] There is this tool mode. [46:50] There is this kind of plugging back mode.
- **页前语境**：[46:16] in a token-based fashion. [46:19] So I'll give you a quick example. [46:22] We'll be very fast here.
- **页后语境**：（无）

### P33 — ToolkenGPT Framework

页面图：`slides/p033.png`（本地）｜飞书图文版 P033

> 讲义文字（节选）：ToolkenGPT Framework • LLM predicts the next token (either a word or a toolken) 34 Toolken  predicted mode switch  Generation  pauses context moved  to a new prompt Tool-mode  prompt demos in   in  `[tool](args)` syntaxsyntax Arguments  filled ICL does the  easy work Tool executes return value re- enters reasoni

**出现 1 · 46:54–47:50**（置信距离 2）

- **本页讲解**：[46:50] There is this kind of plugging back mode. [46:55] We have talked about word embeddings briefly. [46:59] So word embedding, the key idea is that, OK, [47:02] how can I get a dense representation for each word? [47:05] So here, we also want to just view token, [47:08] like token as a regular token. [47:12] This is a process of how it got triggered. [47:15] First, you predict a token here. [47:18] And then once the models see that I need to use the tool, [47:21] they stop the generation. [47:23] And they're going to switch to something else. [47:27] they look at the available tools …（另有 9 句）
- **页前语境**：（无）
- **页后语境**：[47:52] they need to do a tool call, they pause, [47:54] they do the tool calculation. [47:56] Once they get the results, then they continue. [47:59] So this is the process. [48:00] of token GPT. Very briefly, they do a lot of synthetic data to kind of construct these

### P34 — Learning Toolken Embeddings

页面图：`slides/p034.png`（本地）｜飞书图文版 P034

> 讲义文字（节选）：Learning Toolken Embeddings 35 “the area is 256 square feet” s the area is 2 5 6 square feet s′ the area is [square] [N/A] [N/A] square feet [square]: toolken, predicted at the first result token ℒ(Wτ) = Σ(s,s′)∈𝒟 Σi=1…N  − log P(t′i | t<i) · 𝟙[t′i ≠ N/A] loss only at toolken positions Training data

**出现 1 · 48:04–48:18**（置信距离 3）

- **本页讲解**：[48:00] of token GPT. Very briefly, they do a lot of synthetic data to kind of construct these [48:10] training coppers and then they can actually train the specific token embeddings.
- **页前语境**：[47:49] So you can view this as whenever they realize [47:52] they need to do a tool call, they pause, [47:54] they do the tool calculation. [47:56] Once they get the results, then they continue. [47:59] So this is the process.
- **页后语境**：[48:18] This kind of token GPT also works well. One thing I do want you to notice is that [48:26] that you see here, I have one hop versus multi hop here. [48:30] Multi hop means that the agent actually [48:33] to use a sequence of tools. [48:36] It's not like enough if they only use one.

### P35 — ToolkenGPT involving different numbers of tools

页面图：`slides/p035.png`（本地）｜飞书图文版 P035

> 讲义文字（节选）：ToolkenGPT involving different numbers of tools  36

- 视频中**未稳定命中**该页，讲义文字（节选）：ToolkenGPT involving different numbers of tools  36

### P36 — Lecture Overview · Wrap up RAG (5 mins)

页面图：`slides/p036.png`（本地）｜飞书图文版 P036

> 讲义文字（节选）：Lecture Overview ●Wrap up RAG (5 mins)  ●Why tools? (5 mins) ●What are tools? (5 mins) ●Learning to call tools: Toolformer (15 mins) ●Scaling to many tools: Gorilla (10 mins) ●Standard interfaces: REST, function calling, MCP (15 mins) ●Evaluating tool use: BFCL, ToolBench, τ-bench (15 mins) 37

- 视频中**未稳定命中**该页，讲义文字（节选）：Lecture Overview ●Wrap up RAG (5 mins)  ●Why tools? (5 mins) ●What are tools? (5 mins) ●Learning to call tools: Toolformer (15 mins) ●Scaling to many tools: Gorilla (10 mins) ●Stan

### P37 — ToolLLM: Enable LLMs to Use 16k+ APIs

页面图：`slides/p037.png`（本地）｜飞书图文版 P037

> 讲义文字（节选）：ToolLLM: Enable LLMs to Use 16k+ APIs 38 https://github.com/OpenBMB/ToolBench Fine-tune LLaMA to obtain an LLM ToolLLaMA, and equip it with a neural  API retriever to recommend appropriate APIs for each instruction

**出现 1 · 50:52–53:00**（置信距离 4）

- **本页讲解**：[50:48] How can we actually scale this to many, many tools here? [50:53] The first work that I want to share with you is [50:55] actually called a tool alarm. They actually enable AI to use [51:00] over 16,000 APIs. [51:04] The way how they do it is actually very straightforward. [51:08] You can also view this as a modern fashion of self-supervised [51:15] or like a synthetic data construction. [51:17] So what it does is that it first just crawls a lot of APIs [51:22] because those are available online. [51:24] And then they come to chat GPT. [51:26] They ask chat GPT, like, OK, here is a tool use. [51:30] Pretend that you are a user asking for something …（另有 27 句）
- **页前语境**：[50:31] So what I shared here is really just like how to call, [50:35] get introduced to us like two years ago. [50:38] And then a lot of things have changed. [50:40] First is that you probably noticed that in the two farmer, [50:45] they only use five tools. [50:46] But we actually have a lot of tools.
- **页后语境**：（无）

### P38 — ToolLLM: Enable LLMs to Use 16k+ APIs

页面图：`slides/p038.png`（本地）｜飞书图文版 P038

> 讲义文字（节选）：ToolLLM: Enable LLMs to Use 16k+ APIs 39 https://github.com/OpenBMB/ToolBench Fine-tune LLaMA to obtain an LLM ToolLLaMA, and equip it with a neural  API retriever to recommend appropriate APIs for each instruction

**出现 1 · 53:00–53:22**（置信距离 6）

- **本页讲解**：[52:56] So this is a key idea of two LMs. [53:01] And then at inference stage, what the model does [53:04] is that they get an instruction from the user. [53:07] They look for different APIs. [53:10] Then they give it to the two-lama, [53:12] and the two-lama will produce the final answer. [53:15] So this is actually how it works. [53:17] This is a constructed data set to give them [53:21] over 16,000 APIs.
- **页前语境**：（无）
- **页后语境**：[53:25] Yeah. [53:26] If you were like training a smaller model in my domain, [53:31] where I gave the structure models, [53:34] like, okay, do this task and then give me a handful, [53:37] and I want to generate like a training set. [53:40] Now they've probably disabled like a thinking trace

**出现 2 · 54:44–55:02**（置信距离 6）

- **本页讲解**：[54:43] Going back here, so I know this may seem like, [54:48] oh, wow, this is even, like, is this even possible? [54:51] Like, the data seems not even, [54:54] not a very high quality or reliable [54:56] or whatever, the reality is that you can actually [55:00] do this kind of synthetic data generation, [55:02] where you pretend a user is going to ask some question
- **页前语境**：[54:21] and we know if, we know their reasoning traces [54:24] or if we know how they solve the problems, [54:26] we can actually do SFT to enable a much smaller model [54:31] to have similar capabilities here. [54:35] If you pay attention to news, [54:36] you actually see a lot of discussions [54:38] about distillation these days [54:40] between different frontier model providers.
- **页后语境**：[55:06] that may involve this set of tools. [55:08] So then chat GPT can help you write such a question, [55:11] because this is a very clear task, [55:13] not to ask them for their reasoning choices, [55:16] but ask them to do a specific task, right? [55:18] Once they did that, and then you frame it as, [55:21] okay, now this is a question,

### P39 — Arising Issue in Tool Use and Hallucination

页面图：`slides/p039.png`（本地）｜飞书图文版 P039

> 讲义文字（节选）：Arising Issue in Tool Use and Hallucination  40

**出现 1 · 56:12–57:26**（置信距离 1）

- **本页讲解**：[56:11] And then one thing actually occur in this process. [56:15] So this is, again, even at the GPT-4 more recent cloud stage, [56:20] if you want the model to help you with speech to text, [56:24] they need to call certain type of models to do this, right? [56:27] And then on the left side, you can see that here, [56:30] a particular model they call it from Torch Hub [56:33] is actually ASR and the source equals local. [56:37] Those two are actually wrong. [56:38] It does not exist. [56:39] So the model actually hallucinates [56:42] certain type of parameters in the process. [56:45] In the middle, Cloud was also trying to do the same task. …（另有 16 句）
- **页前语境**：[55:51] like in a folder, so we have very more data, [55:53] also ask them for how they are to integrate. [55:55] Exactly. [55:56] So, you can use the output of it. [55:57] Yeah, so you basically use them to do very specific user [56:01] instruct task, and then maybe we need multiple steps [56:04] to construct a training set. [56:07] OK, I'm going to continue. [56:09] So this is about the two LMs.
- **页后语境**：[57:28] about how to quantify hallucination into use. [57:31] It's only like correct or incorrect. [57:33] But is there a way for us to even do this?

### P40 — Gorilla: LLMs connected with massive APIs

页面图：`slides/p040.png`（本地）｜飞书图文版 P040

> 讲义文字（节选）：Gorilla: LLMs connected with massive APIs  (Patil et al., 2023) 41

**出现 1 · 57:36–58:02**（置信距离 0）

- **本页讲解**：[57:33] But is there a way for us to even do this? [57:37] So the Gorilla is actually a system [57:39] from Berkeley where they are trying [57:41] to connect LMs with a lot of APIs. [57:45] By a lot, I mean 1.6 thousand here, [57:48] which is actually 10 times smaller than 2 LMs. [57:52] So what they do is very similar to the construction [57:55] I just mentioned. [57:56] you are going to scan a lot of the APIs. [58:01] So here, they actually focus on a lot of the modern AI tool
- **页前语境**：[57:25] So far, we haven't taught anything [57:28] about how to quantify hallucination into use. [57:31] It's only like correct or incorrect.
- **页后语境**：（无）

### P41 — Data: Scaling to Many Tools

页面图：`slides/p041.png`（本地）｜飞书图文版 P041

> 讲义文字（节选）：Data: Scaling to Many Tools • APIs: HuggingFace’s  “The Model Hub”, PyTorch Hub, and TensorFlow Hub  • 1645 API calls in json format {domain, framework, functionality, api_name, api_call,  api_arguments, environment_requirements, example_code, performance, description} • Use GPT-4 to generate synthe

**出现 1 · 58:02–58:24**（置信距离 3）

- **本页讲解**：[58:01] So here, they actually focus on a lot of the modern AI tool [58:06] use, hacking phase, the model hub, PyTorch hub, [58:10] the TensorFlow hub. [58:12] And then they gather a lot of API calls in JSON format. [58:16] And then they use GPT-4 to generate [58:18] a synthetic instruction data. [58:20] So here's a query. [58:21] Here's what kind of tool you should use, et cetera.
- **页前语境**：（无）
- **页后语境**：[58:26] On top of this sensitive data, [58:28] just like how I mentioned with 2LMs, [58:30] they're going to train a model. [58:33] But the training here may not always be trivial [58:36] because if you only train a model [58:38] with correct docs in the prompt, [58:41] then the model only learns to copy whatever it's giving

### P42 — Retrieval Aware Training

页面图：`slides/p042.png`（本地）｜飞书图文版 P042

> 讲义文字（节选）：Retrieval Aware Training  • Fine-tune the model to use or ignore retrieval context • Introduce correct and incorrect retrieval during instruction fine-tuning • RAT ensures the model is robust to low-quality retrieval  43 Gorilla  Inference:  zero-shot  or retrieval

**出现 1 · 58:50–59:13**（文本对齐）

- **本页讲解**：[58:45] and a wrong doc actually will lead to the wrong call. [58:50] So the way how they deal with it [58:52] is to do this kind of retrieval aware training [58:55] where they introduce both correct and incorrect retrieval [58:59] during the instruction fine tuning process [59:01] with the goal that this kind of setup [59:04] will teach the model to first recognize [59:07] what is incorrect retrieval [59:09] and then do a lot of the generation on top of that. [59:13] So at inference stage, like here,
- **页前语境**：[58:28] just like how I mentioned with 2LMs, [58:30] they're going to train a model. [58:33] But the training here may not always be trivial [58:36] because if you only train a model [58:38] with correct docs in the prompt, [58:41] then the model only learns to copy whatever it's giving
- **页后语境**：[59:15] let's say you can do a zero-shot inference. [59:17] If the user says that I want to see some cats dancing, [59:21] the model is going to look at all the available API database [59:26] and decided that, okay, [59:28] I can actually call stable diffusion pipeline here. [59:31] And then you call stable diffusion

**出现 2 · 59:12–59:48**（置信距离 7）

- **本页讲解**：[59:09] and then do a lot of the generation on top of that. [59:13] So at inference stage, like here, [59:15] let's say you can do a zero-shot inference. [59:17] If the user says that I want to see some cats dancing, [59:21] the model is going to look at all the available API database [59:26] and decided that, okay, [59:28] I can actually call stable diffusion pipeline here. [59:31] And then you call stable diffusion [59:33] by giving them this query. [59:35] And then you get a specific result [59:38] and then Gorilla actually return it. [59:41] And then from a user side, …（另有 2 句）
- **页前语境**：[58:52] is to do this kind of retrieval aware training [58:55] where they introduce both correct and incorrect retrieval [58:59] during the instruction fine tuning process [59:01] with the goal that this kind of setup [59:04] will teach the model to first recognize [59:07] what is incorrect retrieval
- **页后语境**：[59:49] Today, that in the middle just means [59:51] that a lot of token, a lot of cost produced. [59:57] So how would you evaluate an API call?

### P43 — AST Sub-Tree Matching to measure hallucination

页面图：`slides/p043.png`（本地）｜飞书图文版 P043

> 讲义文字（节选）：AST Sub-Tree Matching to measure hallucination 44

**出现 1 · 60:00–60:50**（置信距离 2）

- **本页讲解**：[60:00] If you are going to do string matching, [60:02] it's going to be very strict, [60:03] very hard because those two call like here, [60:07] it's actually very detailed, [60:08] like 1.1 version is very different than 10.1, etc. [60:14] So what this work produced is that we can actually pass [60:20] the generated call into a syntax tree. [60:24] For many of us, when we learned programming earlier days, [60:27] or like computer graph, [60:29] you can actually turn many of them [60:30] into a graph representation here. [60:33] So on the left, this is actually a syntax tree …（另有 5 句）
- **页前语境**：[59:45] Everything that I just described are just like in the middle. [59:49] Today, that in the middle just means [59:51] that a lot of token, a lot of cost produced. [59:57] So how would you evaluate an API call?
- **页后语境**：[60:53] that this is a valid API call. [60:56] So you also get some other numbers. [61:00] First, if the subtree does not match, [61:04] then you know that the model probably hallucinated the API [61:07] that does not exist in my database, right? [61:09] So it give you a very intuitive idea.

### P44 — Improved accuracy with reduced hallucination

页面图：`slides/p044.png`（本地）｜飞书图文版 P044

> 讲义文字（节选）：Improved accuracy with reduced hallucination  45

**出现 1 · 61:26–61:58**（置信距离 1）

- **本页讲解**：[61:26] First, definitely, they are better than a lot [61:29] of the baselines they compare. [61:31] What I want you to see is actually this figure. [61:33] So the zero shot here, you can see [61:36] that if we quantify hallucination of API [61:38] call versus accuracy, like parental analysis figure here, [61:45] Gorilla, because of this AST-based setup, [61:49] they are actually having a much lower hallucination [61:53] and a much higher accuracy compared [61:55] to many of the other models. [61:58] So this is actually one way to teach models
- **页前语境**：[61:04] then you know that the model probably hallucinated the API [61:07] that does not exist in my database, right? [61:09] So it give you a very intuitive idea. [61:12] Or maybe it match, but it give you a round node [61:17] or a sense like that, then that's an error. [61:20] You know that this is an error, not a hallucination. [61:24] To show you the results,
- **页后语境**：[62:00] to use certain type of tools. [62:03] OK, so now I actually shared a lot. [62:06] Those are actually four classic learning frameworks

### P45 — Learning to Use Tools: Summary

页面图：`slides/p045.png`（本地）｜飞书图文版 P045

> 讲义文字（节选）：Learning to Use Tools: Summary Toolformer ToolkenGPT ToolLLM Gorilla Tool call is text one new token ReAct-style trace text, API call code What is  trained model (GPT-J 6B) embeddings  model (LLaMA 7B) model (LLaMA 7B) Labels self-supervised ground-truth or  synthetic calls ChatGPT traces  GPT-4 sel

**出现 1 · 62:06–62:34**（置信距离 2）

- **本页讲解**：[62:06] Those are actually four classic learning frameworks [62:09] to think about how to let models use tools. [62:13] And then, again, take many steps back. [62:17] This is, again, a learning approach, [62:19] which means that we want models to know what kind of API [62:23] to use, where to use, what type of things to use, [62:27] and they need to know how to fetch back the results. [62:31] So this is actually a very different thinking.
- **页前语境**：[61:58] So this is actually one way to teach models [62:00] to use certain type of tools. [62:03] OK, so now I actually shared a lot.
- **页后语境**：[62:36] But the issue here is that if, let's say, [62:40] as some of the question asked earlier, [62:42] like today, different API and the tools come out every day. [62:46] Whenever someone introduced a new API, [62:48] if you trained a model before, now you [62:50] need to retrain your model. [62:51] This is actually very costly. [62:53] Or you need to retrain your word invalid,

### P46 — Lecture Overview · Wrap up RAG (5 mins)

页面图：`slides/p046.png`（本地）｜飞书图文版 P046

> 讲义文字（节选）：Lecture Overview ●Wrap up RAG (5 mins)  ●Why tools? (5 mins) ●What are tools? (5 mins) ●Learning to call tools: Toolformer (15 mins) ●Scaling to many tools: Gorilla (10 mins) ●Standard interfaces: REST, function calling, MCP (15 mins) ●Evaluating tool use: BFCL, ToolBench, τ-bench (15 mins) 47

**出现 1 · 17:44–17:52**（置信距离 2）

- **本页讲解**：[17:44] So we need to talk about tools. [17:47] And as I just mentioned, retrieval [17:49] is also one type of tool use.
- **页前语境**：[17:23] And the sense seems to be not only correct, [17:26] but also I'm not influenced by this kind of precision bias. [17:30] or in the process, all the retrieved content are secure, [17:34] and there is no bad actor's injection of bad content. [17:40] OK, with that, let's continue.
- **页后语境**：[17:53] Before that, I want to give you more examples of earlier days. [17:57] This is, again, around the GPT-4 stage. [17:59] So, at the- [18:00] At that time, if you ask questions such as, [18:03] who is the current president of the United States? [18:06] The model will be like, I don't know. [18:09] If you ask them, like, what day of the week is it today?

### P47 — Why Standard Interfaces?

页面图：`slides/p047.png`（本地）｜飞书图文版 P047

> 讲义文字（节选）：Why Standard Interfaces? 48 Change the model to fit  the tools Toolformer, ToolkenGPT, Gorilla:  every new API means another training  Change how the tools  are described so any  model can use them REST, function calling, MCP: a schema  at runtime instead of fine-tune per API

**出现 1 · 63:46–64:28**（置信距离 5）

- **本页讲解**：[63:44] This is what we call standard interface. [63:48] So just to kind of recap what I have said, [63:52] like why we need a standard interface. [63:55] What I have covered so far is we are changing the model [64:00] to fit the tools and then basically every new API means that we need to do another training. [64:06] But now what I want to share is that in practice what even works better is that we are going to [64:12] change how the tools are described so that any model know how to use them. So this is going [64:19] to be a mindset shift also means that a normal math for the next 15 minutes. Okay so I'm going [64:25] going to show you three generations that we have.
- **页前语境**：[63:22] specified in some kind of universal format [63:26] so that as long as I can have a conversation with the tool, [63:29] I know what kind of tool to use, [63:31] what functions they have, et cetera. [63:33] So this is what I'm going to share next. [63:36] That is, it's actually not from a learning perspective, [63:39] but more from an industry or like a easy to use perspective.
- **页后语境**：（无）

### P48 — Standard Interfaces: Three Generations

页面图：`slides/p048.png`（本地）｜飞书图文版 P048

> 讲义文字（节选）：Standard Interfaces: Three Generations 49 Human-facing REST API o endpoints + docs o auth per service o LLM must read docs and hand- write requests o no machine-readable contract Model-facing Function Calling o JSON schema per tool o model emits name + args o harness validates and  dispatches o sche

**出现 1 · 64:28–66:54**（置信距离 3）

- **本页讲解**：[64:25] going to show you three generations that we have. [64:29] So this is also where a lot of debates about to use happen. [64:34] There was also even a lot of debate [64:35] on whether we should redesign the internet [64:37] so that the internet is going to be agent-friendly, [64:41] because a lot of the APIs we have were human-facing. [64:44] OK, so the very left side, this is actually [64:47] a human-facing tool called the REST API. [64:52] A lot of details that you can learn about that. [64:55] I will have examples next page. [64:57] But this is literally, you give the model or like [65:03] Samsung Street, and then they are going to read it or …（另有 24 句）
- **页前语境**：（无）
- **页后语境**：[66:58] So this is a very classic REST API.

### P49 — REST APIs: Tools Over HTTP

页面图：`slides/p049.png`（本地）｜飞书图文版 P049

> 讲义文字（节选）：REST APIs: Tools Over HTTP 50 GET  https://api.weather.com/v1/current?city=Stanford 200  {"temp_f": 74, "conditions": "sunny"} GET read   POST create   PUT update   DELETE remove Limitation:  the model must know the URL, parameter names and response shape

**出现 1 · 66:58–67:50**（置信距离 5）

- **本页讲解**：[66:58] So this is a very classic REST API. [67:01] A lot of them is actually over like HTTP request. [67:06] So here, if I want to know the weather at Stanford today, [67:10] you'll just use a get and then give them [67:12] this kind of URL query. [67:14] And then you get a code, 200, that means that success. [67:19] And then it give you the specific temperature. [67:23] This is actually what it will look like. [67:27] There are four different actions, or even more. [67:31] I think this is the whole vocabulary, like get, post, [67:34] put, delete. [67:35] So those are very limited actions you can do. …（另有 4 句）
- **页前语境**：[66:54] So let's just look at some examples to make it very clear.
- **页后语境**：[67:51] Second generation, as I was talking about, [67:53] is like a function call. [67:54] That is, what if we actually could get those tools [67:58] in this kind of very structured JSON schema? [68:01] This is actually a concept I think [68:04] OpenEye introduced in around 2023 in the summer. [68:08] And then after that, many companies [68:10] follow this tradition.

### P50 — Function Calling: Tools as JSON Schemas

页面图：`slides/p050.png`（本地）｜飞书图文版 P050

> 讲义文字（节选）：Function Calling: Tools as JSON Schemas 51 Tool Schema { "name": "get_weather",   "description": "Current weather",   "parameters": {     "type": "object",     "properties": {       "city": {"type": "string"} },     "required": ["city"] } } Model Output { "tool_call": {     "name": "get_weather",   

**出现 1 · 68:12–68:44**（置信距离 5）

- **本页讲解**：[68:11] So the key idea here is that we give tools to the model [68:15] as some kind of JSON schema, [68:17] since JSON is just much easier to work with. [68:21] And then the model is going to answer [68:23] with a tool name and tap the arguments instead [68:27] of some kind of free text here. [68:28] And then the code is going to run the call [68:31] and then return the results. [68:32] So here, for the same query, instead of a URL, [68:36] we actually give them a schema. [68:38] And then the model is going to give us some kind of output, [68:40] also in JSON format. …（另有 1 句）
- **页前语境**：[67:51] Second generation, as I was talking about, [67:53] is like a function call. [67:54] That is, what if we actually could get those tools [67:58] in this kind of very structured JSON schema? [68:01] This is actually a concept I think [68:04] OpenEye introduced in around 2023 in the summer. [68:08] And then after that, many companies [68:10] follow this tradition.
- **页后语境**：[68:44] Very earlier days, actually, this kind of JSON schema [68:47] is a great way to do prompt engineering, [68:50] because if you just ask the question, [68:52] it's really hard to get it correct, [68:54] but if you let them to return the output in a JSON format, [68:58] you get a little bit more luck with. [69:00] it. So, again, the limitation here is that since this is a tool called, there's a tool schema,

**出现 2 · 69:04–69:18**（置信距离 5）

- **本页讲解**：[69:00] it. So, again, the limitation here is that since this is a tool called, there's a tool schema, [69:07] et cetera, if I have a new tool, then the API or this kind of JSON schema needs to be rewritten, [69:14] which is not very scalable. This is why, like, the third generation, we are talking about MCP.
- **页前语境**：[68:42] This is just much easier. [68:44] Very earlier days, actually, this kind of JSON schema [68:47] is a great way to do prompt engineering, [68:50] because if you just ask the question, [68:52] it's really hard to get it correct, [68:54] but if you let them to return the output in a JSON format, [68:58] you get a little bit more luck with.
- **页后语境**：（无）

### P51 — Model Context Protocol (MCP)

页面图：`slides/p051.png`（本地）｜飞书图文版 P051

> 讲义文字（节选）：Model Context Protocol (MCP)

**出现 1 · 69:18–70:08**（置信距离 7）

- **本页讲解**：[69:14] which is not very scalable. This is why, like, the third generation, we are talking about MCP. [69:23] So, it's one protocol between any AI applications and any tools or data source. So, on the left, [69:31] you can see that we can have chat, cloud desktop, [69:34] IDE, cloud code, or other AI applications here, [69:38] and then MCP sits in the middle, [69:40] and then on the right, those are different data sources. [69:43] This could be data on the file systems, [69:46] or even your Slack, or developer tools such as Gate here. [69:52] And then this is just a very interesting setup [69:55] because with function call, or function calling, [69:59] we need to do this kind of JSON schemas. [70:01] Here, it seems that we just need to figure out …（另有 1 句）
- **页前语境**：（无）
- **页后语境**：（无）

### P52 — MCP Architecture: MCP Host, MCP Client, MCP Server

页面图：`slides/p052.png`（本地）｜飞书图文版 P052

> 讲义文字（节选）：MCP Architecture: MCP Host, MCP Client, MCP Server

**出现 1 · 70:08–71:10**（置信距离 6）

- **本页讲解**：[70:05] how to do this standardized protocol. [70:10] So if we go a little bit deeper here, [70:12] and there are a few terms that you will encounter. [70:15] So MCP host is the app that you tap into, [70:19] such as Cloud Desktop. [70:21] And then a server is like a tool provider. [70:25] So your local files, your database, remote surveys, [70:30] And now client is actually the connection object [70:33] the host actually creates for each server. [70:36] So you will have one per server. [70:38] It would does the head sheet key, [70:40] deal with the tool list, photo calls, …（另有 10 句）
- **页前语境**：（无）
- **页后语境**：[71:13] a specific file or database format. [71:16] It only need to know how to speak MCP language. [71:20] And then they talk to it with this kind of MCP protocol. [71:25] So you can view it as like a one layer abstraction.

### P53 — MCP: Tool Discovery (tools/list)

页面图：`slides/p053.png`（本地）｜飞书图文版 P053

> 讲义文字（节选）：MCP: Tool Discovery (tools/list) 54 REQ UE ST { "jsonrpc": "2.0", "id": 2,   "method": "tools/list",   "params": { "_meta": { … } } } RES PONSE { "id": 2, "result": { "tools": [   { "name": "weather_current",     "title": "Weather Information",     "description": "Current weather for a  location",  

**出现 1 · 71:26–72:06**（置信距离 6）

- **本页讲解**：[71:25] So you can view it as like a one layer abstraction. [71:28] So let's say you just established a connection [71:33] between the server and the client. [71:34] And then how do I know which tools to use? [71:38] In the past, we need to get you to train a model [71:41] to figure out which one gave the lowest loss. [71:44] Here, you are just going to ask, what tools do you have? [71:48] And this is like tools slash list. [71:51] The server is going to return you a list. [71:54] And then each tool will have the name, description, [71:57] JSON input schema, and then your job is to decide. [72:00] but okay, based on the description, …（另有 1 句）
- **页前语境**：[71:09] So the host never learns anything about [71:13] a specific file or database format. [71:16] It only need to know how to speak MCP language. [71:20] And then they talk to it with this kind of MCP protocol.
- **页后语境**：（无）

### P54 — MCP: Tool Execution (tools/call)

页面图：`slides/p054.png`（本地）｜飞书图文版 P054

> 讲义文字（节选）：MCP: Tool Execution (tools/call) 55 REQ UE ST { "jsonrpc": "2.0", "id": 3,   "method": "tools/call",   "params": {     "name": "weather_current",     "arguments": {       "location": "Stanford",       "units": "imperial" },     "_meta": { … } } } RES PONSE { "id": 3, "result": {     "content": [    

**出现 1 · 72:06–72:52**（置信距离 6）

- **本页讲解**：[72:06] There is another tool execution [72:08] that we keep talking about, [72:10] and this is like the tool slash call in MCP. [72:15] Basically, it tells a model that, [72:17] now I know which tool to use, [72:18] run this tool with those arguments. [72:22] You need to first pick a tool, [72:24] you in the name, [72:26] and arguments basically just like fulfill [72:28] all the input schema, [72:30] And then you get a certain kind of results. [72:32] So this is actually the process. …（另有 6 句）
- **页前语境**：（无）
- **页后语境**：[72:52] As I was talking about, MCP being a protocol, [72:56] we want the models to actually generate [72:59] those detailed schema stuff like that, [73:03] we are only in charge of some high-level specification. [73:07] So let's look at a real example.

### P55 — Example: Course LMS API → MCP Tools

页面图：`slides/p055.png`（本地）｜飞书图文版 P055

> 讲义文字（节选）：Example: Course LMS API → MCP Tools 56 REST route MCP tool GET  /assignments list_assignments GET  /submissions get_submissions POST /grade post_grade from fastmcp import FastMCP import httpx   api = httpx.AsyncClient(     base_url="https://lms.stanford.edu/api/v1")   spec = (await api.get("/openapi

**出现 1 · 73:10–74:22**（置信距离 8）

- **本页讲解**：[73:07] So let's look at a real example. [73:10] So let's say our course actually [73:12] has learning management system and there's an API. [73:17] You can have like assignments, [73:20] summations, or deal with grid. [73:23] So in the MCP fashion, [73:26] there is this package called a fast MCP. [73:29] So you can basically just tell them like, [73:31] this is the specific API I want to visit. [73:35] And then what is the specific specification I want to give? [73:39] And then you establish this. [73:42] Then the model is going to, let's say, …（另有 13 句）
- **页前语境**：[72:50] We are not going to write it. [72:52] As I was talking about, MCP being a protocol, [72:56] we want the models to actually generate [72:59] those detailed schema stuff like that, [73:03] we are only in charge of some high-level specification.
- **页后语境**：（无）

### P56 — Example: Inbound vs. Outbound Auth

页面图：`slides/p056.png`（本地）｜飞书图文版 P056

> 讲义文字（节选）：Example: Inbound vs. Outbound Auth 57 Agent inbound · AGENT_TOKEN Course MCP server outbound · LMS_TOKEN LMS REST API import os, httpx from fastmcp import FastMCP from fastmcp.server.auth.providers.jwt import StaticTokenVerifier   # outbound: server → LMS api = httpx.AsyncClient(     base_url="https

**出现 1 · 74:22–74:58**（置信距离 4）

- **本页讲解**：[74:18] we could also control who has access to what kind of tools. [74:24] So, very simple, again, let's doing this as an example. [74:29] You can see that the course MCP server actually sits between your agent and then our kind [74:35] of like REST API here, and then there is going to be an inbound kind of check whether you [74:40] have access for a specific thing, but again, there is also an outbound here. [74:46] One interesting thing is that agent never sees mine like MS token here, and likewise [74:53] like API you'll never see the agent token so everything is like kind of [74:56] separated so you are only allowed to use
- **页前语境**：（无）
- **页后语境**：[75:00] whatever tools you are allowed to do. [75:02] Anything beyond that, we will get it [75:05] with access or off here. [75:08] So this is actually what we have in terms [75:11] of standard interface. [75:13] It may look like a lot of content, [75:15] but it's really just like a protocol change. [75:18] And people have been using them very often these days.

### P57 — Lecture Overview · Wrap up RAG (5 mins)

页面图：`slides/p057.png`（本地）｜飞书图文版 P057

> 讲义文字（节选）：Lecture Overview ●Wrap up RAG (5 mins)  ●Why tools? (5 mins) ●What are tools? (5 mins) ●Learning to call tools: Toolformer (15 mins) ●Scaling to many tools: Gorilla (10 mins) ●Standard interfaces: REST, function calling, MCP (15 mins) ●Evaluating tool use: BFCL, ToolBench, τ-bench (15 mins) 58

**出现 1 · 75:24–75:34**（置信距离 4）

- **本页讲解**：[75:23] that you can play around. [75:25] So in the next three minutes, [75:26] I'm going to quickly mention a few two-use data sets, [75:31] just as information for you to know where to look at.
- **页前语境**：[75:02] Anything beyond that, we will get it [75:05] with access or off here. [75:08] So this is actually what we have in terms [75:11] of standard interface. [75:13] It may look like a lot of content, [75:15] but it's really just like a protocol change. [75:18] And people have been using them very often these days. [75:22] And so it's a very practical thing
- **页后语境**：（无）

### P58 — BFCL: Berkeley Function-Calling Leaderboard (Patil et al., 2025)

页面图：`slides/p058.png`（本地）｜飞书图文版 P058

> 讲义文字（节选）：BFCL: Berkeley Function-Calling Leaderboard (Patil et al., 2025) 59 https://gorilla.cs.berkeley.edu/leaderboard.html   Leaderboard snapshot, Nov 2025

**出现 1 · 75:34–75:50**（置信距离 2）

- **本页讲解**：[75:31] just as information for you to know where to look at. [75:36] This is actually the live leaderboard [75:38] from Berkeley called the Berkeley Function Call Leaderboard. [75:41] So if you care about the function call, [75:43] this is actually a great resource to check out. [75:45] They benchmark different models in terms of the data set.
- **页前语境**：（无）
- **页后语境**：（无）

### P59 — Berkeley Function Calling Leaderboard

页面图：`slides/p059.png`（本地）｜飞书图文版 P059

> 讲义文字（节选）：Berkeley Function Calling Leaderboard • BFCL: a comprehensive evaluation framework of a LLM’s ability to  invoke functions (also known as tool calling) • Evaluation: • Abstract syntax tree (AST) based offline evaluation • Execution of the function for real-world evaluation • State based evaluation f

**出现 1 · 75:50–76:38**（置信距离 1）

- **本页讲解**：[75:45] They benchmark different models in terms of the data set. [75:51] So the evaluation here, we already briefly talk about that. [75:54] So you can do this abstract syntax tree [75:57] matchy to quantify hallucination. [75:59] You can also look at the execution [76:01] to see whether you get it right or wrong. [76:04] You can also do a lot of state-based evaluation [76:07] for multi-step or multi-turn function call here. [76:11] Their data set is created by looking [76:13] at a lot of real-world use cases established [76:16] from different taxonomies. [76:19] They also try to insert some situations …（另有 5 句）
- **页前语境**：（无）
- **页后语境**：[76:40] If you are interested in checking out the data set, [76:42] I think this is literally what a function call [76:45] look like, multiplication, parallel function, [76:48] or even a relevance detection here, [76:50] so a wide range of function call situations. [76:56] I already talk about the tool bench,

### P60 — Example Function Calls

页面图：`slides/p060.png`（本地）｜飞书图文版 P060

> 讲义文字（节选）：Example Function Calls  61 Multiple Functions USER What is 2 + 3? FUNCTIONS add(a, b) mult(a, b) AGENT add(a=2, b=3) Parallel Functions USER What is (2+3) and  (4+5)? FUNCTIONS add(a, b) AGENT add(a=2, b=3), add(a=4, b=5) Relevance Detection USER What is 2*3? FUNCTIONS add(a, b) AGENT Error: request

- 视频中**未稳定命中**该页，讲义文字（节选）：Example Function Calls  61 Multiple Functions USER What is 2 + 3? FUNCTIONS add(a, b) mult(a, b) AGENT add(a=2, b=3) Parallel Functions USER What is (2+3) and  (4+5)? FUNCTIONS add

### P61 — ToolBench / ToolLLM: 16k Real APIs (Qin et al., 2023)

页面图：`slides/p061.png`（本地）｜飞书图文版 P061

> 讲义文字（节选）：ToolBench / ToolLLM: 16k Real APIs (Qin et al., 2023) • Crawl 6000+ real-world APIs from RapidAPI, and curate realistic  human instructions that involve them 62 https://github.com/OpenBMB/ToolBench

**出现 1 · 76:56–77:12**（置信距离 3）

- **本页讲解**：[76:56] I already talk about the tool bench, [76:58] where they use this kind of synthetic data construction [77:01] to come up with how chat GPTs solve a particular user [77:05] query. [77:06] And then you can use it to quantify [77:08] whether your systems can use tools correctly or not.
- **页前语境**：[76:34] to give you a fixed query or API. [76:40] If you are interested in checking out the data set, [76:42] I think this is literally what a function call [76:45] look like, multiplication, parallel function, [76:48] or even a relevance detection here, [76:50] so a wide range of function call situations.
- **页后语境**：（无）

### P62 — ToolBench / ToolLLM: 16k Real APIs (Qin et al., 2023)

页面图：`slides/p062.png`（本地）｜飞书图文版 P062

> 讲义文字（节选）：ToolBench / ToolLLM: 16k Real APIs (Qin et al., 2023) 63

- 视频中**未稳定命中**该页，讲义文字（节选）：ToolBench / ToolLLM: 16k Real APIs (Qin et al., 2023) 63

### P63 — 𝜏-bench: Tool-Agent-User Interaction (Yao et al., 2024)

页面图：`slides/p063.png`（本地）｜飞书图文版 P063

> 讲义文字（节选）：𝜏-bench: Tool-Agent-User Interaction (Yao et al., 2024)  64

**出现 1 · 77:12–77:42**（置信距离 3）

- **本页讲解**：[77:08] whether your systems can use tools correctly or not. [77:13] Top bench is actually another widely used approach [77:18] or data set. [77:19] It basically introduced the role of customer. [77:21] So now you have an agent, and then the customer [77:24] is interacting with the agent. [77:26] the customer may want to cancel their flight [77:29] or may want to change their flight. [77:30] And then the agent needs to know which correct tool [77:33] call to use to make the action happen. [77:36] So it's actually this kind of tool agent user interaction [77:40] data set.
- **页前语境**：（无）
- **页后语境**：[77:42] Last thing that I want to mention here [77:45] is if you think about evaluation, [77:48] for a lot of retrieval, we talk about the last class. [77:50] We use pass at a k. [77:52] That is, if you try the k times, if you succeed once, [77:56] then that's good. [77:58] However, when it comes to this kind of [78:00] of multi-turn interactions, we actually want reliability and consistency.

### P64 — Pass^k to reward reliability and consistency

页面图：`slides/p064.png`（本地）｜飞书图文版 P064

> 讲义文字（节选）：Pass^k to reward reliability and consistency  65 P(all k sampled trials succeed),  given c of n succeed P(≥1 of k sampled trials succeeds),  given c of n succeed

**出现 1 · 78:30–78:36**（置信距离 2）

- **本页讲解**：[78:27] So this is actually a much stronger metric. [78:31] Top bench, the first version included a retail airline. [78:34] You can see the numbers here.
- **页前语境**：[78:10] they are happy. [78:11] As long as the user tried it, it didn't work, the user is going to be very angry, right? [78:15] So this is why we need a new metric called a pass-hat key here. [78:21] It literally means that if I tried it at key times out of n, I want all my key times [78:26] to succeed.
- **页后语境**：[78:37] What I can share with you, especially in the bottom,

### P65 — （图示页）

页面图：`slides/p065.png`（本地）｜飞书图文版 P065

> 讲义文字（节选）：68

**出现 1 · 78:38–78:52**（置信距离 0）

- **本页讲解**：[78:37] What I can share with you, especially in the bottom, [78:39] is that pass add key has a very different trend. [78:45] So this is why we need to be very careful in terms [78:48] of what metrics we are going to use. [78:51] Top bench also has evolved a lot.
- **页前语境**：[78:34] You can see the numbers here.
- **页后语境**：（无）

### P66 — 𝜏-bench

页面图：`slides/p066.png`（本地）｜飞书图文版 P066

> 讲义文字（节选）：𝜏-bench  Has Evolved  69

**出现 1 · 78:52–79:04**（置信距离 4）

- **本页讲解**：[78:51] Top bench also has evolved a lot. [78:54] The one that I've mentioned is from 2024. [78:57] you can see that over the last two years, [78:59] now we just have tall square bench, tall knowledge, [79:02] tall voice, a lot of those.
- **页前语境**：（无）
- **页后语境**：[79:04] So with that, that's all what I want to cover today [79:08] and thank you, see you next class.

### P67 — Failure Modes in Tool Use

页面图：`slides/p067.png`（本地）｜飞书图文版 P067

> 讲义文字（节选）：Failure Modes in Tool Use Single call Selection: wrong tool, or a tool  when none was needed Arguments: made-up fields,  wrong types or units Hallucinated tool: calls an API  that doesn't exist Multi-step chain Sequencing: skips a prerequisite  call, wrong order Recovery: retries the same  failing c

- 视频中**未稳定命中**该页，讲义文字（节选）：Failure Modes in Tool Use Single call Selection: wrong tool, or a tool  when none was needed Arguments: made-up fields,  wrong types or units Hallucinated tool: calls an API  that 

### P68 — Lecture Summary

页面图：`slides/p068.png`（本地）｜飞书图文版 P068

> 讲义文字（节选）：Lecture Summary ✅Why tools: what LLMs didn’t see in training, or can't reach ✅Toolformer: the LM teaches itself which APIs to call, when, and with what args ✅Gorilla: train on 1.6k API; AST matching measures hallucination ✅REST / function calling/ MCP: from hand-written requests to tools/list, tools

- 视频中**未稳定命中**该页，讲义文字（节选）：Lecture Summary ✅Why tools: what LLMs didn’t see in training, or can't reach ✅Toolformer: the LM teaches itself which APIs to call, when, and with what args ✅Gorilla: train on 1.6k

## 无投影时段（讲者镜头 / 白板）

### 01:16–03:40（2.4 分钟）

[01:14] and how to use is validated. [01:18] So with that, let's coming back [01:21] to what we were talking about the last week. [01:24] So I talk about the RAG. [01:26] RAG is more from a design principle perspective, [01:29] where in the process of answering a question [01:33] or working on a task, we actually do retrieval [01:37] and then use those retrieve the content [01:40] to better facilitate the current task. [01:42] So that's RAG. [01:44] And in addition to many of the algorithm we have learned, [01:48] I want you all to pay attention to issues with RAG [01:51] because this is where RAG actually fail. [01:54] On the retrieval side, as we mentioned, [01:57] maybe agents actually access some information [02:01] which they should not have access to. [02:04] So that's called a permission leak. [02:07] On the reader side, there is this phenomenon [02:09] called a lost in the middle, [02:11] which I will cover in the next few page. …（另有 26 句）

### 04:42–06:26（1.7 分钟）

[04:42] is not a two? [04:43] It's actually 13, 43, or just somewhere in the sequence? [04:49] Would that change the reg results? [04:53] So the answer is yes. [04:54] And this is a very kind of classic lost in the middle results. [05:00] So if you look at this trend, many of them [05:02] is more like this kind of U-shape, [05:06] where if the correct document is in the top [05:10] or in the most recent or the last position of your sequence, [05:14] models are very likely to use them well. [05:17] But if the correct document is somewhere [05:21] in the middle of the sequence, you actually [05:23] get worse the performance here. [05:26] So this is actually very surprising. [05:28] This is also what we call a precision bias [05:31] when we think about RAC. [05:33] In the bottom, I show you some numbers. [05:35] So basically, if you just without a RAC, [05:38] you just do closed book QA. [05:41] GPT-3 Turbo here got a result like 56. …（另有 9 句）

### 07:10–07:42（0.5 分钟）

[07:09] use. [07:10] So more retrieved documents do not mean better results. [07:16] So you need to pick this kind of like carefully and then re-rank etc. [07:21] So all of this is trying to share with you [07:23] that even for an algorithm or a design principle, [07:27] as simple as RAG, it may suffer from certain issues, [07:31] such as loss in the middle, or such as they cannot actually [07:36] use all the retrieved documents there. [07:40] If we go this a little bit deeper,

### 08:26–09:18（0.9 分钟）

[08:23] but your citation itself is also wrong. [08:26] This is why you probably have heard of the lawyer situation [08:30] where they use LLMs to write a court case [08:34] where they were presented with very convincing instance, [08:38] but it turned out to be a hallucination. [08:42] If you kind of quantify this from a rigorous perspective, [08:47] So on my screen, those two tables actually are from the original Lost in the Middle paper. [08:54] And they actually look at the different search engines, Bing, Propelacity, and the YouTube. [09:00] at here, if you look at the perceived utility from users [09:05] from 1 to 5, it's actually pretty high, 4.5, 4.48. [09:10] So users think of the results from RAG of high quality [09:15] and float. [09:18] If you look at the citation correctness here,

### 09:58–10:23（0.4 分钟）

[09:57] That is, even we can gather the right content. [10:01] The generation still indicates issues. [10:06] This is also a phenomenon that I want [10:08] to connect with research community. [10:11] So LMS citations and hallucinations [10:14] is actually a big topic. [10:16] Last year, a team was looking at New York's, [10:21] which is a big machine learning conference.

### 14:30–16:32（2.0 分钟）

[14:25] So it is the same story, lost in the middle. [14:30] Okay, so this is a quick overview [14:33] of many of the issues with RAC. [14:35] Despite that, I think it's still a very cool design principle [14:39] because it gave model the capability [14:42] to use external knowledge [14:44] that's not memorized by the model. [14:46] So still a very good principle for us to think about [14:49] when building agents. [14:52] Any quick questions before we move to two years? [14:57] Sorry, I might have missed it, but is there any intuition? [15:00] for one that happens, right? [15:04] Yes. So, um, I think, uh, [15:08] there, um, uh, several reasons if you think about this. [15:13] First is that, uh, um, [15:15] from, like, if you think about it from like attention perspective, [15:19] especially when some information is in the very middle or just like in the, [15:25] um, in the, er, like, sorry, [15:28] in an earlier stage of the sequence. [15:30] it's just a little bit harder to take care of this kind of long-range dependency. …（另有 18 句）

### 16:52–17:44（0.9 分钟）

[16:50] So retrieval itself is also a tool use. [16:54] So it's still a very powerful approach. [16:56] And when you need external data, [16:58] I would still recommend to go ahead with RAG. [17:01] However, just as large model being a very interesting [17:05] technology, there are problems of it. [17:07] There are also issues that we need to pay attention to. [17:10] So what I would recommend is that for your task, [17:13] you go ahead with RAC. [17:14] And then you do a lot of the ablations or just validity [17:19] check just to make sure that, OK, I do not suffer from this. [17:23] And the sense seems to be not only correct, [17:26] but also I'm not influenced by this kind of precision bias. [17:30] or in the process, all the retrieved content are secure, [17:34] and there is no bad actor's injection of bad content. [17:40] OK, with that, let's continue. [17:44] So we need to talk about tools.

### 17:52–19:06（1.2 分钟）

[17:49] is also one type of tool use. [17:53] Before that, I want to give you more examples of earlier days. [17:57] This is, again, around the GPT-4 stage. [17:59] So, at the- [18:00] At that time, if you ask questions such as, [18:03] who is the current president of the United States? [18:06] The model will be like, I don't know. [18:09] If you ask them, like, what day of the week is it today? [18:13] It cannot help you answer that. [18:15] This fact that they can solve very hard math problems. [18:20] Some say interesting occurred, [18:21] that is, as Professor Yitin Chuo mentioned in her talk, [18:26] when it comes to multiplication. [18:28] So here, let's just ask the GPT-4 a very simple question. [18:32] Multiply 999 by 867. [18:37] And then you get a correct answer. [18:39] You get an answer here, but it's not correct. [18:43] So overall, you start to notice that it's so interesting. [18:47] This very capable technology, but then [18:50] their accuracy for multiplication is only 59% accuracy. …（另有 4 句）

### 24:46–25:12（0.4 分钟）

[24:45] OK, here's a car. [24:47] What we are going to see is that it's a text [24:49] string with a name, with a signature, [24:51] with some kind of parameters or arguments. [24:54] So this is actually what we want the models to learn to use. [24:58] It's actually a very interesting setup [25:01] because our arms, in general, are trying to deal with tags. [25:06] So if we could put a tool use [25:08] also in a similar textual format, [25:10] maybe it would work better.

### 26:50–27:14（0.4 分钟）

[26:47] We may have really good machine translation systems. [26:50] Maybe there's a dictionary that someone maintains [26:53] and it's just awesome to explain the meaning of a word [26:56] in your favorite language. [26:58] And then a lot of those external tools are. [27:00] systems, models that we have built, [27:02] they can also be used as a tool here. [27:05] So the definition of tool is actually very broad. [27:09] Okay, so again, let's look at one last example here [27:13] before I go deep into two use.

### 28:34–31:38（3.1 分钟）

[28:31] to learn how to use tools, any questions so far? [28:37] So maybe a decade ago, we had all these interface definition [28:40] languages and all the distributed and object stuff [28:44] all about type checking in order to make sure [28:47] that we could get an interface call right. [28:49] And it seems like all of your examples were strings. [28:52] So now we've blown away type checking. [28:55] And now we're to semantic questions. [28:58] So how do you deal with versioning of the semantics? [29:02] Is that all just both sides have to make it right? [29:05] It doesn't seem like it's caller makes right. [29:06] It doesn't seem like it's callee makes right. [29:09] How do you deal with that? [29:11] Yeah, great question. [29:12] So we will briefly hint about that [29:15] when we come to the standard interface as well. [29:18] The short answer is that modal suffer from that. [29:22] So you can imagine because you rely on AI [29:24] to generate a stream that specify input arguments, [29:28] functions, things like that, …（另有 51 句）

### 38:00–38:52（0.9 分钟）

[37:57] So that's the execution part. [38:00] But now, imagine I tried five different APIs, [38:04] and they all give me some kind of execution outcome. [38:07] Which one should I use as my ground truth here? [38:10] So this is what we call a filtering process. [38:14] The process is also very straightforward. [38:17] So we are going to make this as a learning problem, [38:19] as I mentioned. [38:22] First, I'm going to share you the loss function here. [38:24] This is a very classic cross-entropy loss on the tokens from position i and onwards. [38:33] So basically j starts from i, so everything that I'm going to generate from the current [38:38] token till the end. [38:41] One minor thing different from the classic cross-entropy is that we also add this w, [38:48] like wait here, this basically decays with distance.

### 40:24–42:40（2.3 分钟）

[40:24] and then you get your loss, 2.5 here. [40:27] If I get the QA call, [40:29] but I didn't give them the answer. [40:32] This is one of the stronger baseline there. [40:36] You can see that my loss is only 2.1. [40:39] If I execute this QA API call [40:42] and also give them the answer, [40:44] and then this gives me a loss of 0.8, [40:48] loss in general is lower the better. [40:50] So here, if I look at the usefulness of this API call [40:54] for the current situation, it's actually 1.3. [40:57] It seems pretty good. [40:59] So I'm going to keep QA call as a choice here. [41:04] Of course, you can do this for many other API calls [41:06] and select whichever give you the smallest loss. [41:13] Because you're being very clear, but why? [41:16] So it's not just a textual comparison. [41:20] You're actually executing the call again, the response. [41:22] So if it was caching the answer to these questions, [41:26] uh, because you don't have any control over what the server's doing. …（另有 23 句）

### 44:02–44:50（0.8 分钟）

[43:59] and they can actually outperform a very big model. [44:03] It's actually like how modern agencies actually work, [44:08] that basically inside of an output, [44:10] you can stream the model decides to switch to a tool. [44:13] It's more like after one agent turn, [44:16] the agent decides, okay, I'm going to use these tools, [44:18] and another agent turn, it does the output. [44:20] Like, do you have a question? [44:22] Yes. So, here, the fashion, [44:24] Again, I'm going to show you an evolution of how the agent the two use evolves at the what I'm covering right now [44:31] It's actually like when you generate each token [44:34] One of the token may trigger the two use and then you put that as part of your generation [44:39] So this is the current fashion later when we go to the very agentic systems today [44:44] it's more like agents actually decided that okay, I need to use a tool for this particular question and then they

### 45:30–45:53（0.4 分钟）

[45:26] a very important design. [45:30] Going back to some of the earlier question, [45:32] that is, oh, this is a fashion where the model is generating [45:36] next token, and then suddenly we let [45:38] them to do this kind of tool use. [45:41] And apparently, since this has a lot of connection [45:44] to words, tokens, there was a lot of work [45:48] talking about, what if we just view tools as words?

### 48:18–50:52（2.6 分钟）

[48:18] This kind of token GPT also works well. One thing I do want you to notice is that [48:26] that you see here, I have one hop versus multi hop here. [48:30] Multi hop means that the agent actually [48:33] to use a sequence of tools. [48:36] It's not like enough if they only use one. [48:38] And then if you look at the numbers, [48:40] like one hop is 0.7, 0.5, it's pretty high. [48:44] But then if it's multi hops, [48:46] this is literally like 0.03, 0.09, it's pretty bad. [48:51] So this is actually a big challenge earlier for two use. [48:54] That is, if the agent needs to use a sequence of tools, [48:58] this is actually much harder. [49:00] Okay. I'll stop here. [49:02] You all just finished the most math-heavy part of this class. [49:07] Any questions? Okay. Yes. [49:12] Um, why are, uh, multi-counts, [49:15] why is multi-counts, uh, like pretty bad? [49:19] Like is it, is it on the new side problem or is it, uh, [49:22] for the reason that I'm getting involved with, uh? [49:25] Yeah, I think that there are many reasons of why Muddy Hub is more challenging. …（另有 27 句）

### 53:22–54:44（1.4 分钟）

[53:21] over 16,000 APIs. [53:25] Yeah. [53:26] If you were like training a smaller model in my domain, [53:31] where I gave the structure models, [53:34] like, okay, do this task and then give me a handful, [53:37] and I want to generate like a training set. [53:40] Now they've probably disabled like a thinking trace [53:43] because of this issue. [53:44] Can I make it such that the model generates [53:47] all the tools that it's used to actually solve that program [53:50] and I'm able to use that to train [53:52] my much more smaller model, [53:54] not the same size, but on power with each other. [54:00] What are your, like, your ideas on how to do it? [54:06] Okay, so this kind of like distillation. [54:09] So first I want to make a claim that this is not the classic [54:13] like Jeff Hinton-ish knowledge distillation. [54:16] This is a new wave of distillation [54:18] where we have a very capable model [54:21] and we know if, we know their reasoning traces …（另有 8 句）

### 55:02–56:12（1.2 分钟）

[55:02] where you pretend a user is going to ask some question [55:06] that may involve this set of tools. [55:08] So then chat GPT can help you write such a question, [55:11] because this is a very clear task, [55:13] not to ask them for their reasoning choices, [55:16] but ask them to do a specific task, right? [55:18] Once they did that, and then you frame it as, [55:21] okay, now this is a question, [55:22] you may could use this set of tools, [55:25] how would you solve it? [55:26] Again, the how is actually a process. [55:29] They are going to describe like, [55:30] okay, I'm going to do this and do that. [55:33] Still, we are not touching the internal reasoning traces. [55:36] So, slightly different here. [55:39] And then once you have this kind of [55:41] synthetic data, your training set, [55:43] you can train a much smaller model on top of that. [55:48] For the output, which you can solve, [55:51] like in a folder, so we have very more data, …（另有 9 句）

### 58:24–58:50（0.4 分钟）

[58:21] Here's what kind of tool you should use, et cetera. [58:26] On top of this sensitive data, [58:28] just like how I mentioned with 2LMs, [58:30] they're going to train a model. [58:33] But the training here may not always be trivial [58:36] because if you only train a model [58:38] with correct docs in the prompt, [58:41] then the model only learns to copy whatever it's giving [58:45] and a wrong doc actually will lead to the wrong call.

### 60:50–61:26（0.6 分钟）

[60:50] So if it match, then at least it means [60:53] that this is a valid API call. [60:56] So you also get some other numbers. [61:00] First, if the subtree does not match, [61:04] then you know that the model probably hallucinated the API [61:07] that does not exist in my database, right? [61:09] So it give you a very intuitive idea. [61:12] Or maybe it match, but it give you a round node [61:17] or a sense like that, then that's an error. [61:20] You know that this is an error, not a hallucination. [61:24] To show you the results, [61:26] First, definitely, they are better than a lot

### 62:34–63:46（1.2 分钟）

[62:31] So this is actually a very different thinking. [62:36] But the issue here is that if, let's say, [62:40] as some of the question asked earlier, [62:42] like today, different API and the tools come out every day. [62:46] Whenever someone introduced a new API, [62:48] if you trained a model before, now you [62:50] need to retrain your model. [62:51] This is actually very costly. [62:53] Or you need to retrain your word invalid, [62:55] which is not going to be very flexible as well. [62:59] So, [63:00] What if instead of training a model, [63:04] we are going to change how those tools are [63:06] described so that any model can actually use them at runtime? [63:12] That is, I'm not going to get my model to [63:15] know what kind of things to use as intrinsic capability. [63:19] I'm going to make sure those tools are [63:22] specified in some kind of universal format [63:26] so that as long as I can have a conversation with the tool, [63:29] I know what kind of tool to use, …（另有 5 句）

### 67:50–68:12（0.4 分钟）

[67:46] So you need to get all of those information there. [67:51] Second generation, as I was talking about, [67:53] is like a function call. [67:54] That is, what if we actually could get those tools [67:58] in this kind of very structured JSON schema? [68:01] This is actually a concept I think [68:04] OpenEye introduced in around 2023 in the summer. [68:08] And then after that, many companies [68:10] follow this tradition. [68:11] So the key idea here is that we give tools to the model

### 68:44–69:04（0.3 分钟）

[68:42] This is just much easier. [68:44] Very earlier days, actually, this kind of JSON schema [68:47] is a great way to do prompt engineering, [68:50] because if you just ask the question, [68:52] it's really hard to get it correct, [68:54] but if you let them to return the output in a JSON format, [68:58] you get a little bit more luck with. [69:00] it. So, again, the limitation here is that since this is a tool called, there's a tool schema,

### 74:58–75:24（0.4 分钟）

[74:56] separated so you are only allowed to use [75:00] whatever tools you are allowed to do. [75:02] Anything beyond that, we will get it [75:05] with access or off here. [75:08] So this is actually what we have in terms [75:11] of standard interface. [75:13] It may look like a lot of content, [75:15] but it's really just like a protocol change. [75:18] And people have been using them very often these days. [75:22] And so it's a very practical thing [75:23] that you can play around.

### 77:42–78:30（0.8 分钟）

[77:40] data set. [77:42] Last thing that I want to mention here [77:45] is if you think about evaluation, [77:48] for a lot of retrieval, we talk about the last class. [77:50] We use pass at a k. [77:52] That is, if you try the k times, if you succeed once, [77:56] then that's good. [77:58] However, when it comes to this kind of [78:00] of multi-turn interactions, we actually want reliability and consistency. [78:05] The user is now going to try our systems eight times, and then as long as one time work, [78:10] they are happy. [78:11] As long as the user tried it, it didn't work, the user is going to be very angry, right? [78:15] So this is why we need a new metric called a pass-hat key here. [78:21] It literally means that if I tried it at key times out of n, I want all my key times [78:26] to succeed. [78:27] So this is actually a much stronger metric.
