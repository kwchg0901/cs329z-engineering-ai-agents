# L03 检索增强生成（RAG）

> 课程：《Agent 工程进阶——Stanford CS329Z 中文改编》｜L03 · 全页底稿 · 页级索引
> Retrieval-Augmented Generation (RAG)

**导航**：[全页底稿总索引](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/01-page-index.md) ｜ 本讲 Git 目录：`docs/course/L03-rag` ｜ 图文版（带页面图）不入库，只在本机 `page_index.md` 与飞书图文版里看

> **全页底稿（文字版）**：该讲 PDF 的每一页都在这里，按页号排列，供检索、引用和写批注。
> 源文件：`W02-lecture03.pdf`｜页数：63。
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
| P001 | RAG + Agents |
| P002 | Announcements |
| P003 | Lecture Overview · Project (5 mins) |
| P004 | Pick A Topic that You’re Excited About |
| P005 | Pick A Topic that You’re Excited About |
| P006 | Example Topics for CS329Z Course Projects |
| P007 | Project Team and Key Considerations |
| P008 | Recommendations for Successful Projects |
| P009 | Lecture Overview · Project (5 mins) |
| P010 | Why Retrieval? |
| P011 | Using Retrieval to Overcome LMs’ Shortcomings |
| P012 | Retrieval Often Used in Open-Domain QA |
| P013 | Retriever-Reader Framework |
| P014 | Retrieval Augmented Generation (RAG) |
| P015 | Lecture Overview · Why RAG (5 mins) |
| P016 | Deep Dive into RAG |
| P017 | Deep Dive into RAG |
| P018 | Retriever: DPR |
| P019 | Generator: BART |
| P020 | RAG Performance on Open-Domain QA |
| P021 | Different Variants of RAG |
| P022 | Lecture Overview · Why RAG (5 mins) |
| P023 | What Makes A Good Retriever? Embeddings |
| P024 | Chunking: Basic Unit in Retrieval |
| P025 | Chunking: Same Text, Three Splits |
| P026 | Why Contextual Retrieval |
| P027 | Contextual Retrieval |
| P028 | Contextual Retrieval |
| P029 | Contextual Embeddings Reduced Retrieval Failure Rate |
| P030 | Late Chunking |
| P031 | Retrieval Results with Long Late Chunking for Different Chunk Sizes |
| P032 | Hierarchical/Tree-Structured Indexing: RAPTOR |
| P033 | Cinderella queries: Q1 “central theme of the story?” and Q2 “how did she find a happy endi |
| P034 | GraphRAG: query-focused over LLM-built graph |
| P035 | GraphRAG: More Variants (Han et al., 2025) |
| P036 | Vector Search |
| P037 | HNSW |
| P038 | HNSW |
| P039 | Lecture Overview · Why RAG (5 mins) |
| P040 | Different Types of Retrievers |
| P041 | BM25: the most widely used (even today) |
| P042 | IDF Comparison and Term Frequency Saturation |
| P043 | DPR: dense passage retrieval (Karpukhin et al., 2020) |
| P044 | DPR: dense passage retrieval (Karpukhin et al., 2020) |
| P045 | Scoring a Retriever: Hit@k, Failed@k, nDCG@k |
| P046 | Scoring a Retriever: MRR@k, Recall@k |
| P047 | DPR beats BM25 on 4 of 5 datasets (Karpukhin et al., 2020) |
| P048 | 1,000 QA pairs are enough to beat BM25 |
| P049 | Hybrid Search and Reciprocal Rank Fusion |
| P050 | Cross-Encoders and Reranking |
| P051 | Late Interaction: Score Tokens, Not Documents |
| P052 | General Architecture of ColBERT |
| P053 | ColBERT vs. Other Approaches |
| P054 | Fast vs Slow Retrievers |
| P055 | Lecture Overview · Why RAG (5 mins) |
| P056 | Agentic RAG: Retrieval inside the Loop |
| P057 | Self-RAG: Self-reflective RAG (Asai et al., 2024) |
| P058 | CRAG: a critic grades the retrieval (Yan et al., 2024) |
| P059 | Search-R1: learn the search policy with RL (Jin et al., 2025) · Search-R1 optimizes LLM reasoning trajectories |
| P060 | Search-R1: learn the search policy with RL (Jin et al., 2025) |
| P061 | Search-R1: learn the search policy with RL (Jin et al., 2025) |
| P062 | Lecture Overview · Why RAG (5 mins) |
| P063 | Issues with RAG |

</details>

## 逐页

### P001 — RAG + Agents

> 讲义文字（节选）：CS 329Z:Engineering AI Agents RAG + Agents Diyi Yang

页面图：`slides/p001.png`（本地）｜飞书图文版 P001

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P002 — Announcements

> 讲义文字（节选）：Announcements • Waitlist and Audit • Compute (see Canvas/email) • Office hours (hybrid: half Zoom; half in-person) • Homework 1 will be released on Oct 5 • Project proposal due on Oct 9 2

页面图：`slides/p002.png`（本地）｜飞书图文版 P002

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P003 — Lecture Overview · Project (5 mins)

> 讲义文字（节选）：Lecture Overview ●Project (5 mins) ●Why RAG (5 mins) ●The RAG pipeline (10 mins) ●Indexing: chunking, contextual retrieval (15 mins) ●Retrieval: BM25, DPR, ColBERT (20 mins) ●Agentic RAG: Self-RAG, Search-R1 (10 mins) ●Failure modes (15 mins) 3

页面图：`slides/p003.png`（本地）｜飞书图文版 P003

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P004 — Pick A Topic that You’re Excited About

> 讲义文字（节选）：Pick A Topic that You’re Excited About • What task does your agent do? • What research question drives it? • What data or APIs does it need? • Which frameworks will you use? • How will you evaluate it? 4

页面图：`slides/p004.png`（本地）｜飞书图文版 P004

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P005 — Pick A Topic that You’re Excited About

> 讲义文字（节选）：Pick A Topic that You’re Excited About • Goal: design, build, and evaluate an agentic system of your own  • Focus: building agents (retrieval, tool use, memory, multi-agent systems,  optimization), the data agents need, or evaluating and making agents safe. • Rigorous evaluation: • A demo that works

页面图：`slides/p005.png`（本地）｜飞书图文版 P005

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P006 — Example Topics for CS329Z Course Projects

> 讲义文字（节选）：Example Topics for CS329Z Course Projects Research topics Evaluating agents on cost, latency, and safety Adapting to new tools, APIs, or UIs Robustness to prompt injection and tool errors Why agents misuse tools Learning tool use from little data Interpreting agent behaviors Long-tail and long-horiz

页面图：`slides/p006.png`（本地）｜飞书图文版 P006

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P007 — Project Team and Key Considerations

> 讲义文字（节选）：Project Team and Key Considerations  • Recommend 1-3 people  • Clearly divide the work among team members • Reach out to us if you need anything • Feel free to talk to your neighbors or use Ed Discussion • Consider the availability of data, agentic frameworks, computation,  and evaluation • Example 

页面图：`slides/p007.png`（本地）｜飞书图文版 P007

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P008 — Recommendations for Successful Projects

> 讲义文字（节选）：Recommendations for Successful Projects • Start early and work on it every week rather than rushing at the end • Get your data first!  • Have a clear, well-defined research question (creative ones ++) • Results should teach us something • Present and visualize results well  • Come to office hours an

页面图：`slides/p008.png`（本地）｜飞书图文版 P008

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P009 — Lecture Overview · Project (5 mins)

> 讲义文字（节选）：Lecture Overview ●Project (5 mins) ●Why RAG (5 mins) ●The RAG pipeline (10 mins) ●Indexing: chunking, contextual retrieval (15 mins) ●Retrieval: BM25, DPR, ColBERT (20 mins) ●Agentic RAG: Self-RAG, Search-R1 (10 mins) ●Failure modes (15 mins) Learning Objective: learn how the RAG pipeline is built a

页面图：`slides/p009.png`（本地）｜飞书图文版 P009

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P010 — Why Retrieval?

> 讲义文字（节选）：Why Retrieval?  “Which office hour this week is least crowded?” 10 LLMs Alone “Try the Wednesday  afternoon session -   midweek hours are  usually quietest.” LLMs + Retrieval  Retrieved: “Queue log, last 3 weeks —  Tue 4pm: 14 waiting avg; Thu 9am: 3.” “Thursday 9am — about 3  students ahead of you.

页面图：`slides/p010.png`（本地）｜飞书图文版 P010

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P011 — Using Retrieval to Overcome LMs’ Shortcomings

> 讲义文字（节选）：Using Retrieval to Overcome LMs’ Shortcomings • Instead of asking the LM to memorize everything, can we provide the  LM with relevant and useful content just-in-time? • Retrieval is a common mechanism for identifying such relevant  information. • Dynamic: it’s easy to update / add documents to your 

页面图：`slides/p011.png`（本地）｜飞书图文版 P011

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P012 — Retrieval Often Used in Open-Domain QA

> 讲义文字（节选）：Retrieval Often Used in Open-Domain QA Document Reader Document  Retriever 833,500 https://github.com/facebookresearch/DrQA Chen et al., 2017. Reading Wikipedia to Answer Open-domain Questions How many of Warsaw's inhabitants spoke Polish in 1933?

页面图：`slides/p012.png`（本地）｜飞书图文版 P012

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P013 — Retriever-Reader Framework

> 讲义文字（节选）：Retriever-Reader Framework  Input: a large collection of documents 𝒟= 𝐷1, 𝐷2, … , 𝐷𝑁 and 𝑄 Output: an answer string 𝐴 A reading comprehension problem! K is pre-defined (e.g., 100) Retriever: 𝑓(𝒟, 𝑄) ⟶𝑃1, … , 𝑃𝐾 Reader:    𝑔(𝑄, {𝑃1, … , 𝑃𝐾}) ⟶𝐴 Retriever = A standard TF-IDF information-retrieval spar

页面图：`slides/p013.png`（本地）｜飞书图文版 P013

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P014 — Retrieval Augmented Generation (RAG)

> 讲义文字（节选）：Retrieval Augmented Generation (RAG) See also works like REALM, DPR, etc.. [Lewis et al., 2021]

页面图：`slides/p014.png`（本地）｜飞书图文版 P014

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P015 — Lecture Overview · Why RAG (5 mins)

> 讲义文字（节选）：Lecture Overview ●Why RAG (5 mins) ●The RAG pipeline (10 mins) ●Indexing: chunking, contextual retrieval (15 mins) ●Retrieval: BM25, DPR, ColBERT (20 mins) ●Agentic RAG: Self-RAG, Search-R1 (10 mins) ●Failure modes (15 mins) 15

页面图：`slides/p015.png`（本地）｜飞书图文版 P015

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P016 — Deep Dive into RAG

> 讲义文字（节选）：Deep Dive into RAG ● A retriever 𝑝(𝑧|𝑥) that returns the top-K passages for a query 𝑥 ● A generator 𝑝(𝑦|𝑥, 𝑧) that writes the answer one token at a time,  given the query 𝑥 and a retrieved passage 𝑧 16 Weight each passage's answer by how  likely the retriever rates that passage RAG-Sequence: pick on

页面图：`slides/p016.png`（本地）｜飞书图文版 P016

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P017 — Deep Dive into RAG

> 讲义文字（节选）：Deep Dive into RAG ● A retriever 𝑝(𝑧|𝑥) that returns the top-K passages for a query 𝑥 ● A generator 𝑝(𝑦|𝑥, 𝑧) that writes the answer one token at a time,  given the query 𝑥 and a retrieved passage 𝑧 ● Jointly train the retriever and generator to minimize the negative  marginal log-likelihood σ𝑗−log 

页面图：`slides/p017.png`（本地）｜飞书图文版 P017

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P018 — Retriever: DPR

> 讲义文字（节选）：Retriever: DPR  ● A retriever 𝑝(𝑧|𝑥) that returns the top-K passages for a query 𝑥 18 𝑝(𝑧|𝑥) ∝exp(𝐝(𝑧)⊤𝐪(𝑥)) 𝐝(𝑧) = BERT𝑑(𝑧), 𝐪(𝑥) = BERT𝑞(𝑥) • top-𝑘(𝑝(· |𝑥)): the k highest-scoring passages, solved using   Maximum Inner Product Search (MIPS)

页面图：`slides/p018.png`（本地）｜飞书图文版 P018

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P019 — Generator: BART

> 讲义文字（节选）：Generator: BART  ● A generator 𝑝(𝑦|𝑥, 𝑧) that writes the answer one token at a time,  given the query 𝑥 and a retrieved passage 𝑧 ● The generator can be modeled using any encoder-decoder  ● 𝑥 and 𝑧 are concatenated when generating from BART  19

页面图：`slides/p019.png`（本地）｜飞书图文版 P019

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P020 — RAG Performance on Open-Domain QA

> 讲义文字（节选）：RAG Performance on Open-Domain QA  20 RAG on Natural Questions (NQ), TriviaQA  (TQA), WebQuestions (WQ) and  CuratedTrec (CT), using Exact Match score Human assessments for the  Jeopardy question  generation task

页面图：`slides/p020.png`（本地）｜飞书图文版 P020

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P021 — Different Variants of RAG

> 讲义文字（节选）：Different Variants of RAG 22 (Gao et al, 2024)

页面图：`slides/p021.png`（本地）｜飞书图文版 P021

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P022 — Lecture Overview · Why RAG (5 mins)

> 讲义文字（节选）：Lecture Overview ●Why RAG (5 mins) ●The RAG pipeline (10 mins) ●Indexing: chunking, contextual retrieval (15 mins) ●Retrieval: BM25, DPR, ColBERT (20 mins) ●Agentic RAG: Self-RAG, Search-R1 (10 mins) ●Failure modes (15 mins) 23

页面图：`slides/p022.png`（本地）｜飞书图文版 P022

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P023 — What Makes A Good Retriever? Embeddings

> 讲义文字（节选）：What Makes A Good Retriever? Embeddings Type Examples One vector covers Static word word2vec, GloVe a word type Contextual BERT, RoBERTa a token in context Passage Sentence-BERT, DPR, E5 a chunk Multimodal CLIP text or image, shared space Graph node2vec, GNN encoders a node or relation Retrieval nee

页面图：`slides/p023.png`（本地）｜飞书图文版 P023

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P024 — Chunking: Basic Unit in Retrieval

> 讲义文字（节选）：Chunking: Basic Unit in Retrieval  Fixed-size chunking:  ●Segment based on size (e.g., 100–500 tokens) ○Too small: the vector has no context ○Too large: one vector averages many topics ●Overlap: 10–20%; no sentence lost at chunk boundary  Semantic chunking: segment via logical boundaries (e.g., sent

页面图：`slides/p024.png`（本地）｜飞书图文版 P024

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P025 — Chunking: Same Text, Three Splits

> 讲义文字（节选）：Chunking: Same Text, Three Splits 26 Grading. The project milestone is due Week 6, Thursday 11:59pm. Late days may not be  applied to the milestone. The final report is due Week 10. Fixed-size chunking (50 tokens) … The project milestone is  due Week 6, Thursday 11:59pm. Late days may not be  applie

页面图：`slides/p025.png`（本地）｜飞书图文版 P025

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P026 — Why Contextual Retrieval

> 讲义文字（节选）：Why Contextual Retrieval  27 Chunk  “The company’s revenue grew by 3%  over the previous quarter.” Contextualized Chunk  “From ACME Corp’s Q2 2023 SEC  filing; Q1 2023 revenue was $314M.  The company’s revenue grew by 3%  over the previous quarter.” Query: “What was the revenue growth for ACME Corp 

页面图：`slides/p026.png`（本地）｜飞书图文版 P026

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P027 — Contextual Retrieval

> 讲义文字（节选）：Contextual Retrieval   28 https://www.anthropic.com/engineering/contextual-retrieval Hybrid retrieval: embeddings  catch meaning, TF- IDF/BM25 catches exact  terms; results are merged

页面图：`slides/p027.png`（本地）｜飞书图文版 P027

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P028 — Contextual Retrieval

> 讲义文字（节选）：Contextual Retrieval   29 https://www.anthropic.com/engineering/contextual-retrieval {{WHOLE_DOCUMENT}}  Here is the chunk we want to situate  within the whole document  {{CHUNK_CONTENT}}  Please give a short succinct context to  situate this chunk within the overall  document for the purposes of im

页面图：`slides/p028.png`（本地）｜飞书图文版 P028

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P029 — Contextual Embeddings Reduced Retrieval Failure Rate

> 讲义文字（节选）：Contextual Embeddings Reduced Retrieval Failure Rate 30

页面图：`slides/p029.png`（本地）｜飞书图文版 P029

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P030 — Late Chunking

> 讲义文字（节选）：Late Chunking  • Late chunking: embed the  whole document with a long- context encoder; then mean- pool the token vectors within  each chunk’s span • Compared to Contextual  Retrieval: no LLM call and no  added tokens per chunk; the  context is carried in the vector 31 (Günther et al., 2024)

页面图：`slides/p030.png`（本地）｜飞书图文版 P030

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P031 — Retrieval Results with Long Late Chunking for Different Chunk Sizes

> 讲义文字（节选）：Retrieval Results with Long Late Chunking for Different Chunk Sizes 32

页面图：`slides/p031.png`（本地）｜飞书图文版 P031

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P032 — Hierarchical/Tree-Structured Indexing: RAPTOR

> 讲义文字（节选）：Hierarchical/Tree-Structured Indexing: RAPTOR 33 • For questions whose answer is spread across a document, single chunk representation can’t help  • Build a tree, bottom up: embed chunks → cluster them → summarize each cluster with an LLM  → embed the summaries → repeat • Retrieve across levels: a d

页面图：`slides/p032.png`（本地）｜飞书图文版 P032

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P033 — Cinderella queries: Q1 “central theme of the story?” and Q2 “how did she find a happy endi

> 讲义文字（节选）：Cinderella queries: Q1 “central theme of the story?” and Q2 “how did she find a happy ending?” Highlighted = RAPTOR’s selection; arrows = DPR’s leaves.  RAPTOR’s context usually already contains DPR’s, directly or inside a summary. Hierarchical/Tree-Structured Indexing: RAPTOR

页面图：`slides/p033.png`（本地）｜飞书图文版 P033

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P034 — GraphRAG: query-focused over LLM-built graph

> 讲义文字（节选）：GraphRAG: query-focused over LLM-built graph (Edge et al., 2024) Graph communities detected

页面图：`slides/p034.png`（本地）｜飞书图文版 P034

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P035 — GraphRAG: More Variants (Han et al., 2025)

> 讲义文字（节选）：GraphRAG: More Variants (Han et al., 2025) 36

页面图：`slides/p035.png`（本地）｜飞书图文版 P035

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P036 — Vector Search

> 讲义文字（节选）：Vector Search • The task: given a query vector, return the top-k of N chunk vectors • Exact search: brute-force scan, 𝑂(𝑁⋅𝑑) per query • Approximate nearest neighbor (ANN): trade a little recall for a lot of speed ○Inverted File Index (IVF): cluster the index, probe only the nearest centroids ○Produ

页面图：`slides/p036.png`（本地）｜飞书图文版 P036

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P037 — HNSW

> 讲义文字（节选）：HNSW  (Hierarchical Navigable Small World )  • Layers: all vectors at the  bottom, thinner samples above • Search: start at the top, greedy  hop toward the query, drop a  layer when stuck • Fast: ~log N hops, high recall

页面图：`slides/p037.png`（本地）｜飞书图文版 P037

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P038 — HNSW

> 讲义文字（节选）：HNSW  How the graph is built (backup) • Insert one vector at a time • Pick its top layer at random: most  nodes stay in layer 0, few reach the top • Link it at each layer: M nearest  neighbors, plus a heuristic link across to  another cluster so the greedy walk  cannot get trapped

页面图：`slides/p038.png`（本地）｜飞书图文版 P038

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P039 — Lecture Overview · Why RAG (5 mins)

> 讲义文字（节选）：Lecture Overview ●Why RAG (5 mins) ●The RAG pipeline (10 mins) ●Indexing: chunking, contextual retrieval (15 mins) ●Retrieval: BM25, DPR, ColBERT (20 mins) ●Agentic RAG: Self-RAG, Search-R1 (10 mins) ●Failure modes (15 mins) 40

页面图：`slides/p039.png`（本地）｜飞书图文版 P039

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P040 — Different Types of Retrievers

> 讲义文字（节选）：Different Types of Retrievers How should we retrieve relevant passages for our retrieval system? ● Word-overlap (BM25)  ● Vector retrieval (DPR, Sentence vectors) ● Other, neural systems (ColBERT)

页面图：`slides/p040.png`（本地）｜飞书图文版 P040

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P041 — BM25: the most widely used (even today)

> 讲义文字（节选）：BM25:  the most widely used (even today) score(𝐷, 𝑄) = ෍ 𝑖=1 𝑛 IDF(𝑞𝑖) · 𝑓(𝑞𝑖, 𝐷) · 𝑘1 + 1 𝑓(𝑞𝑖, 𝐷) + 𝑘1 · 1 − 𝑏 + 𝑏 · |𝐷| avgdl IDF(𝑞𝑖) = ln 𝑁 − 𝑛(𝑞𝑖) + 0.5 𝑛(𝑞𝑖) + 0.5 How often 𝑞𝑖 occurs in 𝐷 Doc length vs. the average Docs in the collection Docs that contain 𝑞𝑖 How rare 𝑞𝑖 is

页面图：`slides/p041.png`（本地）｜飞书图文版 P041

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P042 — IDF Comparison and Term Frequency Saturation

> 讲义文字（节选）：IDF Comparison and Term Frequency Saturation Figure credit to https://mbrenndoerfer.com/writing/bm25-search-algorithm-elasticsearch-implementation

页面图：`slides/p042.png`（本地）｜飞书图文版 P042

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P043 — DPR: dense passage retrieval (Karpukhin et al., 2020)

> 讲义文字（节选）：DPR: dense passage retrieval (Karpukhin et al., 2020)  44

页面图：`slides/p043.png`（本地）｜飞书图文版 P043

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P044 — DPR: dense passage retrieval (Karpukhin et al., 2020)

> 讲义文字（节选）：DPR: dense passage retrieval (Karpukhin et al., 2020)  45

页面图：`slides/p044.png`（本地）｜飞书图文版 P044

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P045 — Scoring a Retriever: Hit@k, Failed@k, nDCG@k

> 讲义文字（节选）：Scoring a Retriever: Hit@k, Failed@k, nDCG@k Hit@𝑘= 1 𝑄෍ 𝑞∈𝑄 𝟙𝑅𝑞∩Top𝑘𝑞≠∅ Failed@𝑘= 1 𝑄෍ 𝑞∈𝑄 𝟙𝑅𝑞∩Top𝑘𝑞= ∅= 1 −Hit@𝑘 nDCG@𝑘= 1 𝑄෍ 𝑞∈𝑄 DCG𝑞@𝑘 IDCG𝑞@𝑘 DCG𝑞@𝑘= ෍ 𝑖=1 𝑘 rel𝑞,𝑖 log2 𝑖+ 1 1 if any relevant passage is in the top k, else 0 Position in the top k does not matter Queries with no relevant passage

页面图：`slides/p045.png`（本地）｜飞书图文版 P045

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P046 — Scoring a Retriever: MRR@k, Recall@k

> 讲义文字（节选）：Scoring a Retriever: MRR@k, Recall@k MRR@𝑘 = 1 𝑄෍ 𝑞∈𝑄 1 rank𝑞 Recall@𝑘 = 1 𝑄෍ 𝑞∈𝑄 𝑅𝑞 ∩ Top𝑘(𝑞) 𝑅𝑞 Rank of the first relevant passage Counts as 0 if not in the top k Relevant passages found in the top k All relevant passages for the query Average over all queries

页面图：`slides/p046.png`（本地）｜飞书图文版 P046

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P047 — DPR beats BM25 on 4 of 5 datasets (Karpukhin et al., 2020)

> 讲义文字（节选）：DPR beats BM25 on 4 of 5 datasets (Karpukhin et al., 2020)  Training: contrastive loss with in-batch negatives + BM25 hard negatives 48 Top-20 & Top-100 retrieval accuracy on test sets. Single and Multi denote that our Dense Passage  Retriever (DPR) was trained using individual or combined training 

页面图：`slides/p047.png`（本地）｜飞书图文版 P047

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P048 — 1,000 QA pairs are enough to beat BM25

> 讲义文字（节选）：1,000 QA pairs are enough to beat BM25 No extra pretraining: DPR  also beats ORQA and  REALM end to end

页面图：`slides/p048.png`（本地）｜飞书图文版 P048

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P049 — Hybrid Search and Reciprocal Rank Fusion

> 讲义文字（节选）：Hybrid Search and Reciprocal Rank Fusion  • The two approaches fail differently: BM25 misses paraphrase, dense  retrieval misses rare literals (e.g., error codes, product IDs) • Hybrid search: run both retrievers, then fuse the two ranked lists • Reciprocal rank fusion: merge positions instead of ra

页面图：`slides/p049.png`（本地）｜飞书图文版 P049

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P050 — Cross-Encoders and Reranking

> 讲义文字（节选）：Cross-Encoders and Reranking • Bi-encoder (retrieval): query and passage encoded separately • Cross-encoder (reranking): query and passage go through the model  together, full attention across both  51 (Humeau et al., 2020)

页面图：`slides/p050.png`（本地）｜飞书图文版 P050

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P051 — Late Interaction: Score Tokens, Not Documents

> 讲义文字（节选）：Late Interaction: Score Tokens, Not Documents 52 Late interaction: keep one vector per token, encode query and passage  independently, and interact only at scoring time; scoring is MaxSim 𝑆q,d = ෍ 𝑖∈q max 𝑗 𝐪𝑖⋅𝐝𝑗

页面图：`slides/p051.png`（本地）｜飞书图文版 P051

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P052 — General Architecture of ColBERT

> 讲义文字（节选）：General Architecture of ColBERT  Khattab, Omar, and Matei Zaharia. "Colbert: Efficient and effective passage search via contextualized late interaction over bert." SIGIR 2020.

页面图：`slides/p052.png`（本地）｜飞书图文版 P052

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P053 — ColBERT vs. Other Approaches

> 讲义文字（节选）：ColBERT vs. Other Approaches

页面图：`slides/p053.png`（本地）｜飞书图文版 P053

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P054 — Fast vs Slow Retrievers

> 讲义文字（节选）：Fast vs Slow Retrievers Retriever Precomputed  offline Query latency Wins on Breaks on BM25 (sparse) Inverted index 62 ms  fast Exact terms: IDs,  names, error codes Paraphrase,  synonyms DPR (bi-encoder) One vector per  passage Tens of ms  fast Semantic match at  corpus scale Rare literals; needs  

页面图：`slides/p054.png`（本地）｜飞书图文版 P054

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P055 — Lecture Overview · Why RAG (5 mins)

> 讲义文字（节选）：Lecture Overview ●Why RAG (5 mins) ●The RAG pipeline (10 mins) ●Indexing: chunking, contextual retrieval (15 mins) ●Retrieval: BM25, DPR, ColBERT (20 mins) ●Agentic RAG: Self-RAG, Search-R1 (10 mins) ●Failure modes (15 mins) 56

页面图：`slides/p055.png`（本地）｜飞书图文版 P055

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P056 — Agentic RAG: Retrieval inside the Loop

> 讲义文字（节选）：Agentic RAG: Retrieval inside the Loop Everything so far answers one question well. None of it decides  whether to retrieve, what to ask, or when to stop. • Retrieval should be an action the agent takes • Three decisions: (1) retrieve or answer directly; (2) what query to  issue; (3) whether the res

页面图：`slides/p056.png`（本地）｜飞书图文版 P056

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P057 — Self-RAG: Self-reflective RAG (Asai et al., 2024)

> 讲义文字（节选）：Self-RAG: Self-reflective RAG (Asai et al., 2024) 58 SELF-RAG learns to  retrieve, critique, and  generate text  passages to enhance overall  generation quality,  factuality, and  verifiability.

页面图：`slides/p057.png`（本地）｜飞书图文版 P057

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P058 — CRAG: a critic grades the retrieval (Yan et al., 2024)

> 讲义文字（节选）：CRAG: a critic grades the retrieval (Yan et al., 2024) 59 To evaluate the relevance  of the retrieved docs to  the input, and estimate a  confidence based on  which different  knowledge retrieval  actions can be triggered.

页面图：`slides/p058.png`（本地）｜飞书图文版 P058

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P059 — Search-R1: learn the search policy with RL (Jin et al., 2025) · Search-R1 optimizes LLM reasoning trajectories

> 讲义文字（节选）：Search-R1: learn the search policy with RL (Jin et al., 2025) 60 Search-R1 optimizes LLM reasoning trajectories with multi-turn search interactions

页面图：`slides/p059.png`（本地）｜飞书图文版 P059

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P060 — Search-R1: learn the search policy with RL (Jin et al., 2025)

> 讲义文字（节选）：61 Search-R1: learn the search policy with RL (Jin et al., 2025)

页面图：`slides/p060.png`（本地）｜飞书图文版 P060

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P061 — Search-R1: learn the search policy with RL (Jin et al., 2025)

> 讲义文字（节选）：62 Search-R1: learn the search policy with RL (Jin et al., 2025)

页面图：`slides/p061.png`（本地）｜飞书图文版 P061

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P062 — Lecture Overview · Why RAG (5 mins)

> 讲义文字（节选）：Lecture Overview ●Why RAG (5 mins) ●The RAG pipeline (10 mins) ●Indexing: chunking, contextual retrieval (15 mins) ●Retrieval: BM25, DPR, ColBERT (20 mins) ●Agentic RAG: Self-RAG, Search-R1 (10 mins) ●Failure modes (15 mins) 63

页面图：`slides/p062.png`（本地）｜飞书图文版 P062

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。

### P063 — Issues with RAG

> 讲义文字（节选）：Issues with RAG 64 Retrieval-side Recall ceiling Missing evidence limits agent Stale index Embeddings not update Permission leak Use content not allowed to access Reader-side Lost in the middle Position bias Distraction Similar but irrelevant content Evidence conflict Sources or knowledge conflicts 

页面图：`slides/p063.png`（本地）｜飞书图文版 P063

**讲解 / 批注（待补）**：这页在课程里要承担什么？先写三句话——在说什么、为什么重要、常见误解是什么。
