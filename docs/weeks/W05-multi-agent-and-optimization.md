# W05 第5周 · 多智能体与优化 / Multi-Agent & Optimization

> Stanford CS329Z: Engineering AI Agents（Fall 2026）

> 覆盖日期：Mon Oct 19 – Wed Oct 21｜资料取自课程官网 https://cs329z.stanford.edu/

英文标题、讲义与阅读条目保留官网原文，中文为导读说明。

## 本周概览

| 日期 | 讲次 | 讲义 | 视频 |
| --- | --- | --- | --- |
| Mon Oct 19 | 第1讲 多智能体系统 | [讲义](https://web.stanford.edu/class/cs329z/slides/lecture08.pdf) | [视频](https://youtu.be/TlX_ft_PQIM) |
| Wed Oct 21 | 第2讲 优化 | [讲义](https://web.stanford.edu/class/cs329z/slides/lecture09.pdf) | [视频](https://youtu.be/e_m99aR7_3Q) |

## 本周资料（飞书云空间存档）

讲义、论文与博客已下载归档到飞书 Drive，仓库不托管文件本体，只保留索引；下表中的飞书链接可直接打开原文。

**资料目录**：[01 Slides 讲义](https://my.feishu.cn/drive/folder/MJ56fiLAHlaIbsdt1NqcW96Gnyc) ｜ [02 Readings 论文与博客](https://my.feishu.cn/drive/folder/Kd8kfotVjlgzYJduUe6ciZObnyc) ｜ [03 Videos 课程视频](https://my.feishu.cn/drive/folder/Fxy8fUzFIlxAzUddOPecHakqnOc)

**讲义（2）**

1. [W05-lecture08.pdf](https://my.feishu.cn/file/ULAqbMHjtof63exQWIZcvHAWnzp)
2. [W05-lecture09.pdf](https://my.feishu.cn/file/QpbdbRoTCoc7pnxmLiec19ulnBh)

**阅读材料（6）**

1. [W05-R24-Wu et al. AutoGen Enabling Next-Gen LLM Applications via Multi-Agent C.pdf](https://my.feishu.cn/file/NQWjbXBxroNYD5xlPvScVoPPndg)
2. [W05-R25-Cemri et al. Why Do Multi-Agent LLM Systems Fail NeurIPS Datasets & Be.pdf](https://my.feishu.cn/file/KNb6bP6RQo2VfMxUCT2c8WkJnHf)
3. [W05-R26-Kim et al. Towards a Science of Scaling Agent Systems. arXiv (2025).pdf](https://my.feishu.cn/file/S8arbrju5oIFSzxGbmzcrcbrn0T)
4. [W05-R27-Agrawal et al. GEPA Reflective Prompt Evolution Can Outperform Reinfor.pdf](https://my.feishu.cn/file/KJYsbx89Oo7y9fxkyg0c9vYfnPd)
5. [W05-R28-Opsahl-Ong et al. Optimizing Instructions and Demonstrations for Multi.pdf](https://my.feishu.cn/file/HMjRbJse5o1hmyxi0PicaptBnYb)
6. [W05-R29-Shao et al. DeepSeekMath Pushing the Limits of Mathematical Reasoning.pdf](https://my.feishu.cn/file/XDo4bE3FQockWkxJ1BWcc3k0nXD)

**课程视频（2）**

1. [W05-lec08-Multi-Agent Systems.mp4](https://my.feishu.cn/file/WO1sbyfPdoFxJrxMAZ6cX5uFn2d)
2. [W05-lec09-Optimization.mp4](https://my.feishu.cn/file/CB5fb0Q60oLptgxI4CTcPqXcnzA)

## 第1讲｜多智能体系统（Mon Oct 19）

**English title**：Multi-Agent Systems

**导读**：何时该用单 agent、何时该上多 agent：编排模式（编排者、蜂群、混合）、交接与消息板、A2A 协议，以及任务账本、共享记忆、worktree 隔离等协作基础设施；重点分析多 agent 为什么会失败。

**官网摘要（原文）**：When to use single vs. multi-agent systems and how to build them: orchestration patterns (orchestrator, swarm, hybrid), communication through handoffs, message boards, and the A2A protocol, and coordination infrastructure (task ledgers, shared memory, worktree isolation). Why multi-agent systems fail.


**课程材料**

- Slides：https://web.stanford.edu/class/cs329z/slides/lecture08.pdf
- Video：https://youtu.be/TlX_ft_PQIM

**必读 Readings**

1. [Wu et al. "AutoGen: Enabling Next-Gen LLM Applications via Multi-Agent Conversation." COLM (2024).](https://arxiv.org/abs/2308.08155)
2. [Cemri et al. "Why Do Multi-Agent LLM Systems Fail?" NeurIPS Datasets & Benchmarks (2025).](https://arxiv.org/abs/2503.13657)
3. [Kim et al. "Towards a Science of Scaling Agent Systems." arXiv (2025).](https://arxiv.org/abs/2512.08296)

## 第2讲｜优化（Wed Oct 21）

**English title**：Optimization

**Theme**：Optimization

**导读**：优化在什么场景下值得做：上下文优化（bootstrapped few-shot、MIPROv2、OPRO、TextGrad、GEPA）、权重优化（agent rollout 上的 SFT、PPO / GRPO 强化学习、on-policy 蒸馏）、agent 作为优化器（Darwin Gödel Machine、autoresearch），以及何时调 prompt、何时调权重。

**官网摘要（原文）**：When optimization pays off and how to do it: context optimization (bootstrapped few-shot, MIPROv2, OPRO, TextGrad, GEPA), weight optimization (SFT on agent rollouts, RL with PPO and GRPO, on-policy distillation), agents as optimizers (Darwin Gödel Machine, autoresearch), and when to optimize prompts vs. weights.


**课程材料**

- Slides：https://web.stanford.edu/class/cs329z/slides/lecture09.pdf
- Video：https://youtu.be/e_m99aR7_3Q

**必读 Readings**

1. [Agrawal et al. "GEPA: Reflective Prompt Evolution Can Outperform Reinforcement Learning." ICLR (2026).](https://arxiv.org/abs/2507.19457)
2. [Opsahl-Ong et al. "Optimizing Instructions and Demonstrations for Multi-Stage Language Model Programs." EMNLP (2024).](https://arxiv.org/abs/2406.11695)
3. [Shao et al. "DeepSeekMath: Pushing the Limits of Mathematical Reasoning in Open Language Models." arXiv (2024).](https://arxiv.org/abs/2402.03300)

## 本周节点

本周无提交节点。

---
资料索引：官网 https://cs329z.stanford.edu/ ｜ 课程日历见官网 Logistics 与 Google Calendar。
