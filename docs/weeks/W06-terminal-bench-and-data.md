# W06 第6周 · Terminal-Bench 客座与 Agent 数据 / Terminal-Bench & Agent Data

> Stanford CS329Z: Engineering AI Agents（Fall 2026）

> 覆盖日期：Mon Oct 26 – Wed Oct 28｜资料取自课程官网 https://cs329z.stanford.edu/

英文标题、讲义与阅读条目保留官网原文，中文为导读说明。

## 本周概览

| 日期 | 讲次 | 讲义 | 视频 |
| --- | --- | --- | --- |
| Mon Oct 26 | 第1讲 客座讲座：Terminal-Bench | [讲义](https://web.stanford.edu/class/cs329z/slides/lecture10.pdf) | [视频](https://youtu.be/7GW-9ug2nvw) |
| Wed Oct 28 | 第2讲 Agent 需要什么样的数据 | [讲义](https://web.stanford.edu/class/cs329z/slides/lecture11.pdf) | [视频](https://youtu.be/HbgZFwWj4vY) |

## 本周资料（飞书云空间存档）

讲义、论文与博客已下载归档到飞书 Drive，仓库不托管文件本体，只保留索引；下表中的飞书链接可直接打开原文。

**资料目录**：[01 Slides 讲义](https://my.feishu.cn/drive/folder/MJ56fiLAHlaIbsdt1NqcW96Gnyc) ｜ [02 Readings 论文与博客](https://my.feishu.cn/drive/folder/Kd8kfotVjlgzYJduUe6ciZObnyc) ｜ [03 Videos 课程视频](https://my.feishu.cn/drive/folder/Fxy8fUzFIlxAzUddOPecHakqnOc)

**讲义（2）**

1. [W06-lecture10.pdf](https://my.feishu.cn/file/OL1lbiOYMoD3EGx4yykc2PeVnnf)
2. [W06-lecture11.pdf](https://my.feishu.cn/file/MHz0b5EkNoNy0UxKHfLcpD41nte)

**阅读材料（4）**

1. [W06-R30-Terminal-Bench project site (leaderboard, tasks, and harness).pdf](https://my.feishu.cn/file/EmN5bSn46oaQHuxAuVbcGx6wnBd)
2. [W06-R31-Merrill et al. Terminal-Bench Benchmarking Agents on Hard, Realistic T.pdf](https://my.feishu.cn/file/ZiKrbJRkqoF6XxxAbnycN6aCnDc)
3. [W06-R32-Shankar. Data Flywheels for LLM Applications. (2024).pdf](https://my.feishu.cn/file/KuyJbi0syo1duTxyv0zcQHhsn6b)
4. [W06-R33-Tan et al. Large Language Models for Data Annotation and Synthesis A S.pdf](https://my.feishu.cn/file/AU9IbyCpnogEWHxtr8kc3LxgnCZ)

**课程视频（2）**

1. [W06-lec10-📺 Guest Lecture Terminal-Bench.mp4](https://my.feishu.cn/file/AuFFbP6Lrob38CxHZj3cwFT6nxw)
2. [W06-lec11-What Data Do Agents Need.mp4](https://my.feishu.cn/file/EbHFbI2NNofhPNxAxg4cjoYpned)

## 第1讲｜客座讲座：Terminal-Bench（Mon Oct 26）

**English title**：📺 Guest Lecture: Terminal-Bench

**导读**：Terminal-Bench 两位联合创作者 Ryan Marten 与 Alex Shaw（Laude Institute）讲解：如何在终端环境里对 agent 完成真实任务的能力做基准测试。

**官网摘要（原文）**：Ryan Marten and Alex Shaw (Laude Institute), co-creators of Terminal-Bench, on benchmarking how well AI agents accomplish real-world tasks in a terminal environment.


**讲者**

- Ryan Marten：https://ryanmarten.com
- Alex Shaw：https://www.alexgshaw.com

**课程材料**

- Slides：https://web.stanford.edu/class/cs329z/slides/lecture10.pdf
- Video：https://youtu.be/7GW-9ug2nvw

**必读 Readings**

1. [Terminal-Bench project site (leaderboard, tasks, and harness).](https://www.tbench.ai/)
2. [Merrill et al. "Terminal-Bench: Benchmarking Agents on Hard, Realistic Tasks in Command Line Interfaces." ICLR (2026).](https://arxiv.org/abs/2601.11868)

## 第2讲｜Agent 需要什么样的数据（Wed Oct 28）

**English title**：What Data Do Agents Need?

**Theme**：Data for Agentic Systems

**导读**：Agent 需要的数据：轨迹（traces）、示范与反馈；面向优化与面向评测的数据之别；数据飞轮、合成数据生成，以及从人机交互中采集数据。

**官网摘要（原文）**：Traces, demonstrations, and feedback, data for optimization vs. evaluation, data flywheels, synthetic data generation, and collecting data from human-agent interaction.


**课程材料**

- Slides：https://web.stanford.edu/class/cs329z/slides/lecture11.pdf
- Video：https://youtu.be/HbgZFwWj4vY

**必读 Readings**

1. [Shankar. "Data Flywheels for LLM Applications." (2024).](https://www.sh-reya.com/blog/ai-engineering-flywheel/)

**补充阅读 Additional readings**

1. [Tan et al. "Large Language Models for Data Annotation and Synthesis: A Survey." EMNLP (2024).](https://aclanthology.org/2024.emnlp-main.54/)

## 本周节点

> **作业提示**：HW1 本周截止；HW2 本周发布：给定预构建 agent，设计评测套件（代码评分器、LLM-as-judge、四元组基准任务、错误分析）。


| 事项 | 日期 | 时间（太平洋时间） |
| --- | --- | --- |
| HW1 Due | Fri Oct 30 | 11:59 p.m. |
| [HW2 Released](https://github.com/cs329z/assignment2-harness) | Sun Nov 1 | — |

---
资料索引：官网 https://cs329z.stanford.edu/ ｜ 课程日历见官网 Logistics 与 Google Calendar。
