# W07 第7周 · 数据选择与评测基础 / Data Selection & Evaluation

> Stanford CS329Z: Engineering AI Agents（Fall 2026）

> 覆盖日期：Mon Nov 2 – Wed Nov 4｜资料取自课程官网 https://cs329z.stanford.edu/

英文标题、讲义与阅读条目保留官网原文，中文为导读说明。

## 本周概览

| 日期 | 讲次 | 讲义 | 视频 |
| --- | --- | --- | --- |
| Mon Nov 2 | 第1讲 数据选择与质量 | [讲义](https://web.stanford.edu/class/cs329z/slides/lecture12.pdf) | [视频](https://youtu.be/y2cwbmOy12U) |
| Wed Nov 4 | 第2讲 评测基础与基准设计 | [讲义](https://web.stanford.edu/class/cs329z/slides/lecture13.pdf) | [视频](https://youtu.be/_iVIugwpiUI) |

## 本周资料（飞书云空间存档）

讲义、论文与博客已下载归档到飞书 Drive，仓库不托管文件本体，只保留索引；下表中的飞书链接可直接打开原文。

**资料目录**：[01 Slides 讲义](https://my.feishu.cn/drive/folder/MJ56fiLAHlaIbsdt1NqcW96Gnyc) ｜ [02 Readings 论文与博客](https://my.feishu.cn/drive/folder/Kd8kfotVjlgzYJduUe6ciZObnyc) ｜ [03 Videos 课程视频](https://my.feishu.cn/drive/folder/Fxy8fUzFIlxAzUddOPecHakqnOc)

**讲义（2）**

1. [W07-lecture12.pdf](https://my.feishu.cn/file/CfaUb73AzoEQVvxCGAxcAMNHnmg)
2. [W07-lecture13.pdf](https://my.feishu.cn/file/RkEbbo7XmoNlaAxi1Y5cHXeInnb)

**阅读材料（6）**

1. [W07-R34-Yang et al. SWE-smith Scaling Data for Software Engineering Agents. Ne.pdf](https://my.feishu.cn/file/Palcbza1GosJXQxGMZMcKQgjneg)
2. [W07-R35-Shankar et al. Who Validates the Validators Aligning LLM-Assisted Eval.pdf](https://my.feishu.cn/file/AbWNbq18koZ9Ilxtynnc6kgVnPg)
3. [W07-R36-Zhou et al. LIMA Less Is More for Alignment. NeurIPS (2023).pdf](https://my.feishu.cn/file/CtgUbWSxnoZB7BxnU67cGgrSnHb)
4. [W07-R37-Zhu et al. Establishing Best Practices for Building Rigorous Agentic B.pdf](https://my.feishu.cn/file/H6JObXu5HoApWGxUBqAcHmUznTb)
5. [W07-R38-Press. How to Build Good Language Modeling Benchmarks. (2024).pdf](https://my.feishu.cn/file/BkS1b28sMovzt6xk2ZEcHjnFnMc)
6. [W07-R39-Polo et al. tinyBenchmarks Evaluating LLMs with Fewer Examples. ICML (.pdf](https://my.feishu.cn/file/XUgAbt7OVonIOaxaJqPcMKqLnpf)

**课程视频（2）**

1. [W07-lec12-Data Selection & Quality.mp4](https://my.feishu.cn/file/KMXfbuAWvoelXIxD55bcARl6nTe)
2. [W07-lec13-Evaluation Fundamentals & Benchmark Design.mp4](https://my.feishu.cn/file/GMo7bozp4osTQyxJZGucc9LCnue)

## 第1讲｜数据选择与质量（Mon Nov 2）

**English title**：Data Selection & Quality

**导读**：如何找到信息量最大的数据：过滤与选择策略、小而准的基准、标注实践、质量评估，以及从 agent 轨迹中构建数据集。

**官网摘要（原文）**：Finding maximally informative data, filtering and selection strategies, tiny-but-targeted benchmarks, annotation practices, quality assessment, and building datasets from agent traces.


**课程材料**

- Slides：https://web.stanford.edu/class/cs329z/slides/lecture12.pdf
- Video：https://youtu.be/y2cwbmOy12U

**必读 Readings**

1. [Yang et al. "SWE-smith: Scaling Data for Software Engineering Agents." NeurIPS D&B (2025).](https://arxiv.org/abs/2504.21798)
2. [Shankar et al. "Who Validates the Validators? Aligning LLM-Assisted Evaluation with Human Preferences." UIST (2024).](https://arxiv.org/abs/2404.12272)

**补充阅读 Additional readings**

1. [Zhou et al. "LIMA: Less Is More for Alignment." NeurIPS (2023).](https://arxiv.org/abs/2305.11206)

## 第2讲｜评测基础与基准设计（Wed Nov 4）

**English title**：Evaluation Fundamentals & Benchmark Design

**Theme**：Evaluation for Agentic Systems

**导读**：评测为何困难、四元组框架（请求、环境、停止条件、评分器）、每个组件如何设计、好基准应具备的性质、贴近真实的脚手架，以及可靠性维度。

**官网摘要（原文）**：Why evals are hard, the 4-tuple framework (request, environment, stopping criteria, scorer), designing each component, properties of good benchmarks, realistic scaffolding, and reliability dimensions.


**课程材料**

- Slides：https://web.stanford.edu/class/cs329z/slides/lecture13.pdf
- Video：https://youtu.be/_iVIugwpiUI

**必读 Readings**

1. [Zhu et al. "Establishing Best Practices for Building Rigorous Agentic Benchmarks." (2025).](https://arxiv.org/abs/2507.02825)

**补充阅读 Additional readings**

1. [Press. "How to Build Good Language Modeling Benchmarks." (2024).](https://ofir.io/How-to-Build-Good-Language-Modeling-Benchmarks/)
2. [Polo et al. "tinyBenchmarks: Evaluating LLMs with Fewer Examples." ICML (2024).](https://arxiv.org/abs/2402.14992)

## 本周节点

> **作业提示**：中期节点：中期 Demo 视频与中期报告截止；HW2 评测方案应在本周成形。


| 事项 | 日期 | 时间（太平洋时间） |
| --- | --- | --- |
| Midpoint Demo Video Due | Fri Nov 6 | 11:59 p.m. |
| Midway Report Due | Fri Nov 6 | 11:59 p.m. |

---
资料索引：官网 https://cs329z.stanford.edu/ ｜ 课程日历见官网 Logistics 与 Google Calendar。
