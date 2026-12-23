# W08 第8周 · 吴恩达对话与 LLM-as-Judge / Andrew Ng & LLM-as-Judge

> Stanford CS329Z: Engineering AI Agents（Fall 2026）

> 覆盖日期：Mon Nov 9 – Wed Nov 11｜资料取自课程官网 https://cs329z.stanford.edu/

英文标题、讲义与阅读条目保留官网原文，中文为导读说明。

## 本周概览

| 日期 | 讲次 | 讲义 | 视频 |
| --- | --- | --- | --- |
| Mon Nov 9 | 第1讲 炉边对话：吴恩达 | — | [视频](https://youtu.be/aDHf1r6ZZRA) |
| Wed Nov 11 | 第2讲 LLM-as-Judge 与评测基础设施 | [讲义](https://web.stanford.edu/class/cs329z/slides/lecture15.pdf) | [视频](https://youtu.be/J61-q-mk9y0) |

## 本周资料（飞书云空间存档）

讲义、论文与博客已下载归档到飞书 Drive，仓库不托管文件本体，只保留索引；下表中的飞书链接可直接打开原文。

**资料目录**：[01 Slides 讲义](https://my.feishu.cn/drive/folder/MJ56fiLAHlaIbsdt1NqcW96Gnyc) ｜ [02 Readings 论文与博客](https://my.feishu.cn/drive/folder/Kd8kfotVjlgzYJduUe6ciZObnyc) ｜ [03 Videos 课程视频](https://my.feishu.cn/drive/folder/Fxy8fUzFIlxAzUddOPecHakqnOc)

**讲义（1）**

1. [W08-lecture15.pdf](https://my.feishu.cn/file/DdRGbzgLzowpw3xCgWBcl2SsncN)

**阅读材料（4）**

1. [W08-R40-Grace et al. Demystifying Evals for AI Agents. Anthropic (2026).pdf](https://my.feishu.cn/file/JSxoboTYloh99CxHu0WcmK2Gnzc)
2. [W08-R41-Zheng et al. Judging LLM-as-a-Judge with MT-Bench and Chatbot Arena. N.pdf](https://my.feishu.cn/file/B48XbIUaRoiDjjxbXTCc2fqGnIg)
3. [W08-R42-Ryan et al. AutoMetrics Approximate Human Judgements with Automaticall.pdf](https://my.feishu.cn/file/GucNbU6zEoxReXxrch1cXzDrnub)
4. [W08-R43-Zhu et al. AutoLibra Agent Metric Induction from Open-Ended Human Feed.pdf](https://my.feishu.cn/file/TUtfbYDNMoqa6DxtOyocoXoBnrg)

**课程视频（2）**

1. [W08-lec14-📺 Fireside Chat with Andrew Ng.mp4](https://my.feishu.cn/file/EuAwb9MqHoharwxuPwVcCDF8ngd)
2. [W08-lec15-LLM-as-Judge & Evaluation Infrastructure.mp4](https://my.feishu.cn/file/Y3VJbakeMomp6oxPneAcncvrnRh)

## 第1讲｜炉边对话：吴恩达（Mon Nov 9）

**English title**：📺 Fireside Chat with Andrew Ng

**导读**：吴恩达与 Diyi Yang 的炉边对话。吴恩达是 DeepLearning.AI 创始人、Coursera 联合创始人、Google Brain 创始负责人、斯坦福计算机系兼任教授。

**官网摘要（原文）**：A fireside chat with Andrew Ng, hosted by Diyi Yang. Professor Ng is the founder of DeepLearning.AI, co-founder of Coursera, founding lead of Google Brain, and an Adjunct Professor of Computer Science at Stanford.


**讲者**

- Andrew Ng：https://www.andrewng.org

**课程材料**

- Video：https://youtu.be/aDHf1r6ZZRA

## 第2讲｜LLM-as-Judge 与评测基础设施（Wed Nov 11）

**English title**：LLM-as-Judge & Evaluation Infrastructure

**导读**：三类评分器、judge prompt 的设计、已知偏差、成对与单点评测、非确定性指标（pass@k 与 pass^k）、harness 设计，以及 Anthropic 的八步路线图。

**官网摘要（原文）**：The three grader types, designing judge prompts, known biases, pairwise vs. pointwise evaluation, non-determinism metrics (pass@k vs. pass^k), harness design, and Anthropic's 8-step roadmap.


**课程材料**

- Slides：https://web.stanford.edu/class/cs329z/slides/lecture15.pdf
- Video：https://youtu.be/J61-q-mk9y0

**必读 Readings**

1. [Grace et al. "Demystifying Evals for AI Agents." Anthropic (2026).](https://www.anthropic.com/engineering/demystifying-evals-for-ai-agents)
2. [Zheng et al. "Judging LLM-as-a-Judge with MT-Bench and Chatbot Arena." NeurIPS (2023).](https://arxiv.org/abs/2306.05685)
3. [Ryan et al. "AutoMetrics: Approximate Human Judgements with Automatically Generated Evaluators." ICLR (2026).](https://arxiv.org/abs/2512.17267)

**补充阅读 Additional readings**

1. [Zhu et al. "AutoLibra: Agent Metric Induction from Open-Ended Human Feedback." ICLR (2026).](https://openreview.net/forum?id=4BjGVZ7Bxn)

## 本周节点

> **作业提示**：论文视频截止：录制 10–15 分钟自选 agent 论文精讲。


| 事项 | 日期 | 时间（太平洋时间） |
| --- | --- | --- |
| [Paper Video Due (10–15 min)](https://web.stanford.edu/class/cs329z/assignments/paper_video.pdf) | Fri Nov 13 | 11:59 p.m. |

---
资料索引：官网 https://cs329z.stanford.edu/ ｜ 课程日历见官网 Logistics 与 Google Calendar。
