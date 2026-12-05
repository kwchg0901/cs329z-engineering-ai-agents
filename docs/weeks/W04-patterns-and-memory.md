# W04 第4周 · 设计模式与记忆架构 / Patterns & Memory

> Stanford CS329Z: Engineering AI Agents（Fall 2026）

> 覆盖日期：Mon Oct 12 – Wed Oct 14｜资料取自课程官网 https://cs329z.stanford.edu/

英文标题、讲义与阅读条目保留官网原文，中文为导读说明。

## 本周概览

| 日期 | 讲次 | 讲义 | 视频 |
| --- | --- | --- | --- |
| Mon Oct 12 | 第1讲 Agent 设计模式与脚手架 | [讲义](https://web.stanford.edu/class/cs329z/slides/lecture06.pdf) | [视频](https://youtu.be/JC_pLC5EX_w) |
| Wed Oct 14 | 第2讲 Agent 记忆架构 | [讲义](https://web.stanford.edu/class/cs329z/slides/lecture07.pdf) | [视频](https://youtu.be/qh5tP6PBZ6U) |

## 本周资料（飞书云空间存档）

讲义、论文与博客已下载归档到飞书 Drive，仓库不托管文件本体，只保留索引；下表中的飞书链接可直接打开原文。

**资料目录**：[01 Slides 讲义](https://my.feishu.cn/drive/folder/MJ56fiLAHlaIbsdt1NqcW96Gnyc) ｜ [02 Readings 论文与博客](https://my.feishu.cn/drive/folder/Kd8kfotVjlgzYJduUe6ciZObnyc) ｜ [03 Videos 课程视频](https://my.feishu.cn/drive/folder/Fxy8fUzFIlxAzUddOPecHakqnOc)

**讲义（2）**

1. [W04-lecture06.pdf](https://my.feishu.cn/file/GfNBbZwesoT09cxxwYWcwUfynte)
2. [W04-lecture07.pdf](https://my.feishu.cn/file/R5JUb15xToUiQcxASuCcqVITnPe)

**阅读材料（8）**

1. [W04-R16-Yao et al. ReAct Synergizing Reasoning and Acting in Language Models.pdf](https://my.feishu.cn/file/IVJ9bM7lfoB2JNxcF8lcgc1fnId)
2. [W04-R17-Schluntz & Zhang. Building Effective AI Agents. Anthropic (2024).pdf](https://my.feishu.cn/file/OMZrbqCCTo6Jo7xlTyScg4zunlb)
3. [W04-R18-LangChain. Context Engineering. LangChain Blog (2025).pdf](https://my.feishu.cn/file/YxoUbuh3zoLrB5x4UXic3ZTRnLf)
4. [W04-R19-Shinn et al. Reflexion Language Agents with Verbal Reinforcement Learn.pdf](https://my.feishu.cn/file/MXxhbk8s5o5bd2xvgbQcykiVn58)
5. [W04-R20-Wang et al. Executable Code Actions Elicit Better LLM Agents. ICML (20.pdf](https://my.feishu.cn/file/PZJLblSZHoO265xBmFNcTSqgnSe)
6. [W04-R21-Sumers et al. Cognitive Architectures for Language Agents. TMLR (2024).pdf](https://my.feishu.cn/file/EcgabZEdOopucFxylv1cK1IenWb)
7. [W04-R22-Packer et al. MemGPT Towards LLMs as Operating Systems. arXiv (2023).pdf](https://my.feishu.cn/file/O3KQbGHotoPWSQxZEpycdXlJnxh)
8. [W04-R23-Park et al. Generative Agents Interactive Simulacra of Human Behavior.pdf](https://my.feishu.cn/file/J0rvba02ZoyhycxjDCzc3vsCnBc)

**课程视频（2）**

1. [W04-lec06-Agent Design Patterns & Scaffolds.mp4](https://my.feishu.cn/file/Blgdbqw6CoFe10xRpEoc41NNnpR)
2. [W04-lec07-Agent Memory Architectures.mp4](https://my.feishu.cn/file/MtMMbv9EBovkirxHQKZcSJ0hndc)

## 第1讲｜Agent 设计模式与脚手架（Mon Oct 12）

**English title**：Agent Design Patterns & Scaffolds

**导读**：workflow 与 agent 各自的设计模式：五种可组合的 workflow 模式、ReAct / Reflexion / CodeAct / ReWOO 的推理-行动模式、上下文管理模式（事件日志、压缩、观察遮蔽、上下文隔离），并以 Pi harness 作案例。

**官网摘要（原文）**：Workflows vs. agents and the design patterns for each: five composable workflow patterns, reasoning and acting patterns (ReAct, Reflexion, CodeAct, ReWOO), and context-management patterns (event logs, compaction, observation masking, context isolation). Case study of the Pi harness.


**课程材料**

- Slides：https://web.stanford.edu/class/cs329z/slides/lecture06.pdf
- Video：https://youtu.be/JC_pLC5EX_w

**必读 Readings**

1. [Yao et al. "ReAct: Synergizing Reasoning and Acting in Language Models." ICLR (2023).](https://arxiv.org/abs/2210.03629)
2. [Schluntz & Zhang. "Building Effective AI Agents." Anthropic (2024).](https://www.anthropic.com/engineering/building-effective-agents)
3. [LangChain. "Context Engineering." LangChain Blog (2025).](https://www.langchain.com/blog/context-engineering-for-agents)

**补充阅读 Additional readings**

1. [Shinn et al. "Reflexion: Language Agents with Verbal Reinforcement Learning." NeurIPS (2023).](https://arxiv.org/abs/2303.11366)
2. [Wang et al. "Executable Code Actions Elicit Better LLM Agents." ICML (2024).](https://arxiv.org/abs/2402.01030)

## 第2讲｜Agent 记忆架构（Wed Oct 14）

**English title**：Agent Memory Architectures

**Theme**：Memory & Multi-Agent Systems

**导读**：为什么 agent 需要记忆、四类记忆（工作、情景、语义、程序性），以及四种架构范式：技能库、MemGPT 式分层、反思式巩固、记忆维护；同时讨论记忆基准与遗忘、隐私、过度个性化等开放问题。

**官网摘要（原文）**：Why agents need memory and the four types (working, episodic, semantic, procedural). Four architecture patterns: skill libraries, tiered hierarchies like MemGPT, reflective consolidation, and memory maintenance. Memory benchmarks and open problems in forgetting, privacy, and over-personalization.


**课程材料**

- Slides：https://web.stanford.edu/class/cs329z/slides/lecture07.pdf
- Video：https://youtu.be/qh5tP6PBZ6U

**必读 Readings**

1. [Sumers et al. "Cognitive Architectures for Language Agents." TMLR (2024).](https://arxiv.org/abs/2309.02427)
2. [Packer et al. "MemGPT: Towards LLMs as Operating Systems." arXiv (2023).](https://arxiv.org/abs/2310.08560)
3. [Park et al. "Generative Agents: Interactive Simulacra of Human Behavior." UIST (2023).](https://arxiv.org/abs/2304.03442)

## 本周节点

本周无提交节点。

---
资料索引：官网 https://cs329z.stanford.edu/ ｜ 课程日历见官网 Logistics 与 Google Calendar。
