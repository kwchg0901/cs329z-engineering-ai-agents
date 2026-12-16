# L03 检索增强生成（RAG）

> 《Agent 工程进阶——Stanford CS329Z 中文改编》 · L03
> 本讲解决：RAG 管线从索引到检索再到生成的完整链路——分块与上下文检索、稀疏/稠密/晚交互检索器怎么选、怎么评分，以及把检索变成 agent 回路里的一个动作。

<details>
<summary>本讲目录（13 节，点击展开）</summary>

- 0 翻车现场：检索回来，不等于用上了
- 1 概念卡
- 2 为什么需要检索
- 3 RAG 深潜：检索器 + 生成器
- 4 索引：嵌入、分块、上下文与层级索引
- 5 检索器：BM25、DPR、晚交互与混合检索
- 6 Agentic RAG：把检索放进回路
- 7 RAG 常见问题
- 8 练习
- 9 答案与解析（点击展开）
- 10 一页速记
- 11 附录：页面与视频时间码
- 出处与素材

</details>

## 0 翻车现场：检索回来，不等于用上了

系统接了向量库，query 也能召回文档，但回答还是会编、引用也对不上。复盘常见原因：分块把关键上下文切断了；召回的是语义相近但无关的段落；文档太多模型在中间位置丢了证据；引用本身也是模型生成的。RAG 不是"接个向量库"，而是一整条可评测的管线。

## 1 概念卡

| 术语 | 中文 | 一句话定义 | 常见误解 |
| --- | --- | --- | --- |
| Retrieval | 检索 | 为 query 找出相关文档/段落 | "检索就是关键词匹配" |
| Retriever | 检索器 | 把 query 与文档映射到可比分数的模型 | "检索器只能稠密向量" |
| Reader/Generator | 阅读器/生成器 | 读检索到的段落写答案 | "生成器自己负责找证据" |
| Embedding | 嵌入 | 把文本压成可比向量 | "一个向量覆盖所有长度" |
| Chunking | 分块 | 切出检索的基本单位 | "块越小越精准" |
| BM25 | 稀疏检索 | 词重叠 + IDF + 词频饱和 + 长度归一 | "BM25 已经被向量淘汰" |
| DPR | 稠密段落检索 | 双塔 BERT，内积算相似度 | "稠密检索什么都比 BM25 强" |
| Reranker | 重排器 | Cross-encoder 对候选做精排 | "重排器和检索器一样快" |
| RRF | 倒数排名融合 | 按排名位置合并多路结果 | "融合就是把分数相加" |

### 先修三词

- **Open-domain QA**：答案不在给定短上下文里，需要先从大语料找证据。
- **Hybrid Search**：稀疏 + 稠密两路并行，再融合排名。
- **Late Interaction**：query 与文档各自编码，只在打分阶段逐 token 交互（ColBERT 的 MaxSim）。

### 1.1 常见误解 Q&A（纠偏卡）

**Q1：上了向量检索，就一定比关键词检索好。**
不对。两路失败模式不同：BM25 漏释义/同义词，稠密检索漏罕见字面量（错误码、产品 ID、人名）。实践常做混合检索，按数据评测。

**Q2：分块越小，检索越准。**
过小的块没有上下文，向量平均掉多个主题；过大的块一句话装太多事。固定尺寸块留 10–20% 重叠，也可按语义边界切分。

**Q3：RAG 能自己决定要不要检索、查什么、何时停。**
传统 RAG 只能答好一个问题，不会自己决策。把"是否检索、用什么 query、是否足够"做成回路动作，是 Agentic RAG 的内容。

## 2 为什么需要检索

模型 alone 只能凭训练记忆回答；加入检索后，就能依据刚取到的队列日志这类私有/时新信息作答。检索把"记一切"换成"按需提供相关内容"，而且文档容易动态增删更新。

> 讲义 p.010–011｜Retrieval overcomes LM shortcomings: provide relevant content just-in-time; dynamic, easy to update/add documents.

开放域问答是检索最典型的场景：大文档集合 D = D₁…D_N，给定 query Q，Retriever 取 top-K 段落 P₁…P_K，Reader 综合这些段落出答案 A。早期 retriever 就是 TF-IDF 一类稀疏信息检索。

> 讲义 p.012–013｜Retriever-reader framework: f(D,Q)→P₁…P_K; g(Q,{P})→A; classic TF-IDF sparse retriever.

RAG（Lewis et al. 2021）把检索与生成端到端接起来，相关工作还有 REALM、DPR。

> 讲义 p.014｜RAG, see also REALM, DPR (Lewis et al., 2021).

## 3 RAG 深潜：检索器 + 生成器

形式化：检索器 p(z|x) 为 query x 返回 top-K 段落；生成器 p(y|x,z) 给定 query 与检索段落 z，逐 token 写答案，并按检索器对段落的打分加权。

> 讲义 p.016｜Retriever p(z|x) top-K passages; generator p(y|x,z) token-by-token; weight passages by retriever score.

**DPR 检索器**：段落编码器 d(z)=BERT_d(z)，query 编码器 q(x)=BERT_q(x)，分数正比于内积 d(z)ᵀq(x)；top-k 用最大内积搜索（MIPS）解。**BART 生成器**：encoder-decoder，生成时把 query x 与段落 z 拼接。检索器与生成器可联合训练，最小化负边际对数似然。

> 讲义 p.017–019｜Jointly train retriever and generator; DPR d(z)=BERT_d(z), q(x)=BERT_q(x), MIPS; BART concatenates x and z.

在 NQ、TQA、WQ、CT 等开放域 QA 上用 Exact Match 评测；RAG 还有问答生成的人工评估。后续发展出多种 RAG 变体。

> 讲义 p.020–021｜RAG performance on NQ/TQA/WQ/CT; exact match; human assessment; different RAG variants (Gao 2024).

## 4 索引：嵌入、分块、上下文与层级索引

### 4.1 嵌入类型

| 类型 | 例子 | 覆盖单位 |
| --- | --- | --- |
| 静态词向量 | word2vec、GloVe | 一个词类型 |
| 上下文词向量 | BERT、RoBERTa | 上下文里的一个 token |
| 段落向量 | Sentence-BERT、DPR、E5 | 一个块 |
| 多模态 | CLIP | 文本或图像，共享空间 |
| 图嵌入 | node2vec、GNN 编码器 | 节点或关系 |

> 讲义 p.023｜Embeddings: static word / contextual / passage / multimodal / graph.

### 4.2 分块与上下文检索

固定尺寸块（100–500 token）：太小没上下文，太大平均多个主题；重叠 10–20%，边界不丢句子。语义分块按句子/逻辑边界切。同一段文字三种切法，结果差别很大。

> 讲义 p.024–025｜Fixed-size 100–500 tokens; overlap 10–20%; semantic chunking; same text three splits.

**上下文检索（Contextual Retrieval）**：先给每个块补一段来自整篇文档的简短定位上下文，再做嵌入；稀疏与稠密混合，结果合并。它靠 LLM 为块生成上下文（`{{WHOLE_DOCUMENT}}` + `{{CHUNK_CONTENT}}` 提示），可降低检索失败率。

> 讲义 p.026–029｜Contextualized chunk from whole document; hybrid embeddings + TF-IDF/BM25; prompt template; contextual embeddings reduce retrieval failure.

**晚分块（Late Chunking）**：用长上下文编码器嵌入整篇文档，再在每个块跨度内对 token 向量做 mean-pool；相比上下文检索，不调 LLM、不加 token，上下文信息留在向量里。

> 讲义 p.030–031｜Late chunking: embed whole doc, mean-pool within chunk span; no LLM call, context carried in vector.

### 4.3 层级与图索引

**RAPTOR**：答案跨多段时单块表示不够；自底向上建树：嵌入块 → 聚类 → LLM 总结聚类 → 嵌入总结 → 重复；检索跨层级进行。对"故事中心主题是什么"这类需要汇总的问题，RAPTOR 选中的上下文通常已包含 DPR 叶子段（直接或在总结里）。

> 讲义 p.032–033｜RAPTOR: embed → cluster → summarize → embed summary, repeat; retrieve across levels; hierarchical covers leaf content.

**GraphRAG**：在 LLM 构建的图上做面向 query 的社区检测与汇总；还有更多图 RAG 变体。

> 讲义 p.034–035｜GraphRAG: query-focused over LLM-built graph, communities; more variants (Han 2025).

### 4.4 向量搜索与 HNSW

任务：给定 query 向量，从 N 个块向量里返回 top-k。精确搜索暴力扫描 O(N·d)；ANN 用一点召回换大量速度：IVF 聚簇只探最近质心；**HNSW**（分层可导航小世界）底层放全部向量、上层稀疏采样，从顶部贪心跳跃、卡住再降层，约 log N 跳、高召回。

> 讲义 p.036–038｜Exact O(N·d); ANN: IVF clusters; HNSW layers, greedy hop, drop layer when stuck, ~log N.

## 5 检索器：BM25、DPR、晚交互与混合检索

### 5.1 三类检索器

- **BM25**：最广泛使用，至今仍常见。分数 = Σ IDF(q_i)·TF 饱和项·长度归一项；IDF 衡量词在集合里多稀有，词频有饱和上限，文档长度与平均长度比较。
- **DPR（稠密段落检索）**：双塔 BERT；训练用 in-batch 对比损失 + BM25 难负例。
- **神经晚交互（ColBERT）**：逐 token 交互。

> 讲义 p.040–044｜Word-overlap BM25; vector DPR; neural ColBERT; BM25 formula: IDF, TF saturation, doc length; DPR contrastive + hard negatives.

### 5.2 检索器评分指标

| 指标 | 含义 |
| --- | --- |
| Hit@k | top-k 里有没有相关段，与位置无关 |
| Failed@k | Hit@k 取反 |
| nDCG@k | 按位置与相关性加权的折损增益 |
| MRR@k | 第一个相关段排名的倒数，未进 top-k 记 0 |
| Recall@k | top-k 找到的相关段占全部相关段比例 |

> 讲义 p.045–046｜Hit@k, Failed@k=1−Hit@k, nDCG@k; MRR@k (rank of first relevant), Recall@k.

DPR 在 5 个数据集上 4 个胜过 BM25；而且只要约 1000 条 QA 对就能超过 BM25，无需额外预训练，端到端也胜 ORQA/REALM。

> 讲义 p.047–048｜DPR beats BM25 on 4/5 datasets; 1,000 QA pairs enough to beat BM25; no extra pretraining.

### 5.3 混合检索、重排与晚交互

**Hybrid + RRF**：两路失败不同，BM25 漏释义、稠密漏罕见字面量；同时跑两路，用 RRF 按排名位置融合（不是把原始分数相加）。

**Cross-Encoder 重排**：Bi-encoder 把 query 与段落分别编码；Cross-encoder 把两者一起送进模型、跨双方全注意力。慢但准，适合候选精排。

**ColBERT 晚交互**：每个 token 保留一个向量，query/段落各自独立编码，打分时才交互，用 MaxSim：S(q,d)=Σ_{i∈q} max_j q_i·d_j。

> 讲义 p.049–053｜Hybrid + RRF merge positions; Cross-encoder full attention together, bi-encoder separate; ColBERT late interaction MaxSim.

### 5.4 快慢检索器对比

| 检索器 | 离线预计算 | 查询延迟 | 胜在 | 败在 |
| --- | --- | --- | --- | --- |
| BM25 稀疏 | 倒排索引 | 快（约 62 ms 量级） | 精确字面量：ID、名称、错误码 | 释义、同义词 |
| DPR 双塔 | 一段一向量 | 快（数十 ms） | 大规模语义匹配 | 罕见字面量；需训练数据 |

> 讲义 p.054｜Fast vs slow retrievers: BM25 inverted index 62ms; DPR one vector per passage tens of ms; wins/breaks listed.

## 6 Agentic RAG：把检索放进回路

前面的 RAG 只能答好一个问题，不会决定要不要检索、查什么、何时停。Agentic RAG 把检索做成 agent 的一个动作，三个决策：(1) 直接答还是检索；(2) 发什么 query；(3) 检索结果是否足够、要不要再查。

> 讲义 p.056｜Retrieval inside the loop: three decisions — retrieve or answer directly; what query; whether results are sufficient.

- **Self-RAG（Asai 2024）**：学习自行检索、批判、生成，提升生成质量、事实性与可验证性。
- **CRAG（Yan 2024）**：评判者给检索相关性打分，按置信度触发不同的知识检索动作。
- **Search-R1（Jin 2025）**：用 RL 学习搜索策略，多轮搜索交互优化 LLM 推理轨迹。

> 讲义 p.057–061｜Self-RAG: retrieve, critique, generate; CRAG: critic grades retrieval, confidence-triggered actions; Search-R1: learn search policy with RL, multi-turn.

## 7 RAG 常见问题

**检索侧（Recall 天花板）**：缺证据直接卡住 agent；索引过期；嵌入不更新；权限泄漏（用到无权访问的内容）。

**阅读侧（Reader）**：lost in the middle（位置偏差）；分心；相似但无关的内容；证据冲突（来源/知识互相矛盾）。

> 讲义 p.063｜Retrieval-side: recall ceiling, missing evidence, stale index, embeddings not update, permission leak; Reader-side: lost in middle, position bias, distraction, similar-irrelevant, evidence conflict.

## 8 练习

> 想单独刷题：[习题册 EXERCISES.md](EXERCISES.md)；答案在本章下一节，点开折叠查看。

### L1 识别

**8.1** 判断："BM25 是稀疏词重叠检索，今天仍广泛使用。"
**8.2** 判断："稠密 DPR 检索在所有数据集、所有查询上都比 BM25 强。"
**8.3** 单选：ColBERT 属于哪一类交互？
A. Bi-encoder 双塔　B. Cross-encoder 一起编码　C. 晚交互，逐 token MaxSim　D. 纯词重叠

### L2 概念

**8.4** 排序：标准 RAG 管线。
① 生成答案　② 嵌入/分块建索引　③ 检索 top-K 段落　④ 用 query 取候选
**8.5** 配对：指标到含义。
① MRR@k　② Recall@k　③ nDCG@k　④ Hit@k
A. 第一个相关段排名倒数　B. 相关段找回比例　C. 按位置相关性加权　D. top-k 有无相关段
**8.6** 简答：为什么常做混合检索 + RRF？RRF 融合的是分数还是排名？

### L3 实现

**8.7** 给一个内部文档库设计分块与索引策略：固定尺寸还是语义分块、重叠比例、是否上上下文检索/晚分块；说明每种选择解决什么失败模式。
**8.8** 写一个检索器评测表：对同一批 query 记录 Hit@k、Recall@k、MRR@k；说明 BM25 与 DPR 各在哪些样本上赢/输。

### L4 设计

**8.9** 场景：做一个可回答内部制度问题的 Agentic RAG。请设计：
- 检索侧防什么（过期/权限/缺证据）？
- 阅读侧怎么防 lost-in-the-middle 与证据冲突？
- 三个回路决策（检索与否、query、是否足够）怎么实现？用 Self-RAG / CRAG / Search-R1 哪一类思路？
- 用哪些指标证明检索质量与最终回答质量都提升了？

评分 rubric（每项 0–2）：分块索引选择有据；覆盖检索侧与阅读侧问题；回路三决策落地；指标区分检索指标与生成指标。

## 9 答案与解析（点击展开）

<details>
<summary>第 8.1 题答案</summary>

**对。** BM25 是词重叠 + IDF + 词频饱和 + 长度归一的稀疏检索，至今仍广泛使用（p.041）。

</details>

<details>
<summary>第 8.2 题答案</summary>

**错。** DPR 在 5 个数据集 4 个胜过 BM25，但稠密检索漏罕见字面量；两路失败模式不同，常混合（p.047、p.049）。

</details>

<details>
<summary>第 8.3 题答案</summary>

**C。** ColBERT 是晚交互：各自编码、打分时逐 token MaxSim（p.051–052）。

</details>

<details>
<summary>第 8.4 题答案</summary>

**② → ④ → ③ → ①。** 先建索引，query 取候选，检索 top-K，再生成（p.013–014、p.016）。

</details>

<details>
<summary>第 8.5 题答案</summary>

**①-A，②-B，③-C，④-D。**（p.045–046）

</details>

<details>
<summary>第 8.6 题答案</summary>

**参考要点**：BM25 漏释义、稠密漏罕见字面量，互补；RRF 按排名位置融合，而不是把原始分数相加（p.049）。

</details>

<details>
<summary>第 8.7 题答案</summary>

**参考思路**：制度文档条款边界清晰，可语义分块 + 固定尺寸兜底；留 10–20% 重叠；条款缺上下文时加上下文检索，成本敏感处用晚分块；层级/图索引用于跨章节汇总问题（p.024–035）。

</details>

<details>
<summary>第 8.8 题答案</summary>

**参考思路**：记录每 query 相关段集合与两路 top-k；算 Hit@k/Recall@k/MRR@k；BM25 在编号、术语、错误码样本上赢，DPR 在释义、同义表达样本上赢，逐条归因（p.045–054）。

</details>

<details>
<summary>第 8.9 题答案</summary>

**参考要点**：检索侧定期刷新索引、按权限过滤、缺证据时明确说不知道；阅读侧排序去重、证据冲突时标注来源分歧；回路三决策可借 CRAG 评判相关性、Self-RAG 自我批判，Search-R1 思路用于多轮搜索；指标分开看检索 Hit/Recall/MRR 与生成正确率、引用准确率、冲突标注率。

</details>

## 10 一页速记

```text
管线：索引（嵌入/分块）→ 检索 top-K → 阅读生成
分块：太小无上下文，太大混主题；重叠 10–20%；上下文检索补定位，晚分块把上下文留在向量
索引：RAPTOR 树状汇总跨段答案；GraphRAG 图社区；HNSW 分层贪心 ANN
检索：BM25 精确字面量；DPR 双塔语义；ColBERT 晚交互 MaxSim；Cross-encoder 精排
指标：Hit/Failed@k、nDCG、MRR、Recall；混合检索 + RRF 按排名融合
Agentic RAG：检索是回路动作——查不查、查什么、够不够；Self-RAG / CRAG / Search-R1
问题：检索侧缺证据/过期/权限；阅读侧 lost-in-middle/分心/证据冲突
```

自检三问：

1. 证据是在哪一步丢的——没召回，还是召回了没用上？
2. 我的检索器在字面量和释义上各自输在哪类样本？
3. 系统会自己判断"证据不够，再查一次"吗？

## 11 附录：页面与视频时间码

> 下表是本篇用到的讲义页在视频里首次稳定出现的位置。时间码来自 0.5fps 抽帧 + dHash 页面对比，讲者镜头切换会带来几秒误差；完整 63 页（含 7 个未命中页与 29 段无投影时段）见[逐页对照底稿](page_speech.git.md)。

| 讲义页 | 主题 | 视频 |
| --- | --- | --- |
| p.010–014 | 为什么检索 / retriever-reader / RAG | 06:54–11:18 |
| p.016–020 | DPR / BART / 联合训练 | 13:08–17:28 |
| p.023–031 | 嵌入、分块、上下文检索、晚分块 | 23:54–35:52 |
| p.032–035 | RAPTOR / GraphRAG | 36:40–39:52 |
| p.036–038 | 向量搜索 / HNSW | 45:50–47:58 |
| p.041–044 | BM25 / DPR | 49:26–54:14 |
| p.045–048 | 指标 / DPR 胜 BM25 | 56:22–60:02 |
| p.049–054 | Hybrid/RRF、Cross-encoder、ColBERT | 60:48–67:28 |
| p.056–061 | Self-RAG / CRAG / Search-R1 | 68:56–73:04 |
| p.063 | RAG 问题清单 | 74:46 |

---

## 出处与素材

- 源讲：Stanford CS329Z *Retrieval-Augmented Generation (RAG)*（W03 · lecture03，63 页）
- 讲义 / 视频：`W03-lecture03.pdf`｜视频：`W03-lecture03-RAG + Agents.mp4`（本地；页面图与 PDF 走离线包与飞书）
- 全页底稿：[63 页逐页对照](page_index.git.md)；本篇是在此之上的精讲。
- 课程位置：承接 L02 LLM 基础，衔接 L04 工具调用。
- 许可：Stanford CS329Z 非官方中文改编；讲义、视频与页面图版权归 Stanford 及作者，不随仓库分发。
