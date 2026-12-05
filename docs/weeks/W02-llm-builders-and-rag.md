# W02 第2周 · LLM 构建基础与 RAG / LLM Builders & RAG

> Stanford CS329Z: Engineering AI Agents（Fall 2026）

> 覆盖日期：Mon Sep 28 – Wed Sep 30｜资料取自课程官网 https://cs329z.stanford.edu/

英文标题、讲义与阅读条目保留官网原文，中文为导读说明。

## 本周概览

| 日期 | 讲次 | 讲义 | 视频 |
| --- | --- | --- | --- |
| Mon Sep 28 | 第1讲 面向构建者的 LLM 内部机制 | [讲义](https://web.stanford.edu/class/cs329z/slides/lecture02.pdf) | [视频](https://youtu.be/Vr1NzH8bT44) |
| Wed Sep 30 | 第2讲 检索增强生成（RAG） | [讲义](https://web.stanford.edu/class/cs329z/slides/lecture03.pdf) | [视频](https://youtu.be/psLc-46GqY0) |

## 本周资料（飞书云空间存档）

讲义、论文与博客已下载归档到飞书 Drive，仓库不托管文件本体，只保留索引；下表中的飞书链接可直接打开原文。

**资料目录**：[01 Slides 讲义](https://my.feishu.cn/drive/folder/MJ56fiLAHlaIbsdt1NqcW96Gnyc) ｜ [02 Readings 论文与博客](https://my.feishu.cn/drive/folder/Kd8kfotVjlgzYJduUe6ciZObnyc) ｜ [03 Videos 课程视频](https://my.feishu.cn/drive/folder/Fxy8fUzFIlxAzUddOPecHakqnOc)

**讲义（2）**

1. [W02-lecture02.pdf](https://my.feishu.cn/file/OkTdbJ6nDoD8mHx19Ljcu0IFnxF)
2. [W02-lecture03.pdf](https://my.feishu.cn/file/KgilbhXIAoEk6sxUqDqcm3VnnQe)

**阅读材料（6）**

1. [W02-R04-Vaswani et al. Attention Is All You Need. NeurIPS (2017).pdf](https://my.feishu.cn/file/Hg8Cb9plJoBGJmxiTnBcxgXonZq)
2. [W02-R05-Katharopoulos et al. Transformers are RNNs Fast Autoregressive Transfo.pdf](https://my.feishu.cn/file/FTTwbDpDMoMoROxT0SwcDadIn9c)
3. [W02-R06-Rajasekaran et al. Effective Context Engineering for AI Agents. Anthro.pdf](https://my.feishu.cn/file/U4IjbK85toshzLxaIyEc6JZnnfd)
4. [W02-R07-Lewis et al. Retrieval-Augmented Generation for Knowledge-Intensive NL.pdf](https://my.feishu.cn/file/Eh0rb667KoEmzPx2KlCcQu2snde)
5. [W02-R08-Karpukhin et al. Dense Passage Retrieval for Open-Domain Question Answ.pdf](https://my.feishu.cn/file/I9gQbYKnNo8HEWx68h5cL9gOnpe)
6. [W02-R09-Khattab & Zaharia. ColBERT Efficient and Effective Passage Search via.pdf](https://my.feishu.cn/file/ZDagbBcG1o7Y82xzq1OcMEh3nSe)

**课程视频（2）**

1. [W02-lec02-LLMs for Builders.mp4](https://my.feishu.cn/file/UpxabVfEuo4t1rx9diJcqAA6n4c)
2. [W02-lec03-Retrieval-Augmented Generation (RAG).mp4](https://my.feishu.cn/file/Ck6ubrNpCo9hPyxEXM5carPNn6e)

## 第1讲｜面向构建者的 LLM 内部机制（Mon Sep 28）

**English title**：LLMs for Builders

**导读**：站在“造系统”而不是“训模型”的视角看 LLM：解码策略、注意力（含线性与混合注意力）、上下文长度、预训练到后训练的流水线、推理与测试时扩展、结构化输出与约束解码、上下文工程。

**官网摘要（原文）**：Language model internals for agent builders: decoding strategies, transformer attention (including linear and hybrid) and context length, the pretraining-to-post-training pipeline, inference and test-time scaling, structured I/O and constrained decoding, and context engineering.


**课程材料**

- Slides：https://web.stanford.edu/class/cs329z/slides/lecture02.pdf
- Video：https://youtu.be/Vr1NzH8bT44

**必读 Readings**

1. [Vaswani et al. "Attention Is All You Need." NeurIPS (2017).](https://arxiv.org/abs/1706.03762)
2. [Katharopoulos et al. "Transformers are RNNs: Fast Autoregressive Transformers with Linear Attention." ICML (2020).](https://arxiv.org/abs/2006.16236)
3. [Rajasekaran et al. "Effective Context Engineering for AI Agents." Anthropic (2025).](https://www.anthropic.com/engineering/effective-context-engineering-for-ai-agents)

## 第2讲｜检索增强生成（RAG）（Wed Sep 30）

**English title**：Retrieval-Augmented Generation (RAG)

**Theme**：Building Blocks

**导读**：RAG 全链路：索引（切分、上下文检索、RAPTOR、HNSW）、检索器（BM25、DPR 到混合检索）、重排序、ColBERT、Agentic RAG（Self-RAG、Search-R1），以及常见失效模式。

**官网摘要（原文）**：Why retrieval helps, then the RAG pipeline end to end: indexing (chunking, contextual retrieval, RAPTOR, HNSW), retrievers from BM25 and DPR to hybrid search, reranking, and ColBERT, agentic RAG (Self-RAG, Search-R1), and common failure modes. Plus a course project overview.


**课程材料**

- Slides：https://web.stanford.edu/class/cs329z/slides/lecture03.pdf
- Video：https://youtu.be/psLc-46GqY0

**必读 Readings**

1. [Lewis et al. "Retrieval-Augmented Generation for Knowledge-Intensive NLP Tasks." NeurIPS (2020).](https://arxiv.org/abs/2005.11401)
2. [Karpukhin et al. "Dense Passage Retrieval for Open-Domain Question Answering." EMNLP (2020).](https://arxiv.org/abs/2004.04906)
3. [Khattab & Zaharia. "ColBERT: Efficient and Effective Passage Search via Contextualized Late Interaction over BERT." SIGIR (2020).](https://arxiv.org/abs/2004.12832)

## 本周节点

本周无提交节点。

---
资料索引：官网 https://cs329z.stanford.edu/ ｜ 课程日历见官网 Logistics 与 Google Calendar。
