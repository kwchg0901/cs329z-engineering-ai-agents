# W03 第3周 · 工具调用与框架编排 / Tools & Frameworks

> Stanford CS329Z: Engineering AI Agents（Fall 2026）

> 覆盖日期：Mon Oct 5 – Wed Oct 7｜资料取自课程官网 https://cs329z.stanford.edu/

英文标题、讲义与阅读条目保留官网原文，中文为导读说明。

## 本周概览

| 日期 | 讲次 | 讲义 | 视频 |
| --- | --- | --- | --- |
| Mon Oct 5 | 第1讲 工具使用与函数调用 | [讲义](https://web.stanford.edu/class/cs329z/slides/lecture04.pdf) | [视频](https://youtu.be/s0S38lz6O7M) |
| Wed Oct 7 | 第2讲 框架与编排 | [讲义](https://web.stanford.edu/class/cs329z/slides/lecture05.pdf) | [视频](https://youtu.be/q0Q-Hy8TTps) |

## 本周资料（飞书云空间存档）

讲义、论文与博客已下载归档到飞书 Drive，仓库不托管文件本体，只保留索引；下表中的飞书链接可直接打开原文。

**资料目录**：[01 Slides 讲义](https://my.feishu.cn/drive/folder/MJ56fiLAHlaIbsdt1NqcW96Gnyc) ｜ [02 Readings 论文与博客](https://my.feishu.cn/drive/folder/Kd8kfotVjlgzYJduUe6ciZObnyc) ｜ [03 Videos 课程视频](https://my.feishu.cn/drive/folder/Fxy8fUzFIlxAzUddOPecHakqnOc)

**讲义（2）**

1. [W03-lecture04.pdf](https://my.feishu.cn/file/XLTZbT4ofoV8yuxZQCvcp4SLnze)
2. [W03-lecture05.pdf](https://my.feishu.cn/file/MiF9bAJmnoEsgUx0LmZcnt1gnud)

**阅读材料（6）**

1. [W03-R10-Schick et al. Toolformer Language Models Can Teach Themselves to Use T.pdf](https://my.feishu.cn/file/YJ31bUPfjoVT50x0fTvcIc68nGe)
2. [W03-R11-Patil et al. Gorilla Large Language Model Connected with Massive APIs.pdf](https://my.feishu.cn/file/RirybIGV6oxaoQxL5gicybehnzc)
3. [W03-R12-Model Context Protocol Specification, revision 2025-06-18. modelcontex.pdf](https://my.feishu.cn/file/Wljiboq8XoseClxcFUpc5Uv9ned)
4. [W03-R13-Khattab et al. DSPy Compiling Declarative Language Model Calls into Se.pdf](https://my.feishu.cn/file/OtiXb9hoxo7uC7xOwLucVXdXnBJ)
5. [W03-R14-LangChain. LangGraph Overview. LangChain Docs.pdf](https://my.feishu.cn/file/PRiMbWz0yos3b6x0RQncBSxpnqb)
6. [W03-R15-Arena.ai. HarnessTax How Much Does the Harness Matter for Coding Agent.pdf](https://my.feishu.cn/file/A0S2bdTNJodNVcxCW1McmwgGnPh)

**课程视频（2）**

1. [W03-lec04-Tool Use & Function Calling.mp4](https://my.feishu.cn/file/D7TcbvEhDonmmJxljngc0vm3ngb)
2. [W03-lec05-Frameworks & Orchestration.mp4](https://my.feishu.cn/file/RJixbrMsMoceiwxfafTcdiMBnrT)

## 第1讲｜工具使用与函数调用（Mon Oct 5）

**English title**：Tool Use & Function Calling

**导读**：为什么需要工具、模型怎样学会用工具：Toolformer、Gorilla 与 ToolLLM 的规模化 API 调用、从 REST 到 function calling 到 MCP 的接口标准、BFCL / ToolBench / τ-bench 评测，以及典型失败模式。

**官网摘要（原文）**：Why LLMs need tools and how they learn to use them: Toolformer, scaling to thousands of APIs with Gorilla and ToolLLM, standard interfaces from REST to function calling to MCP, evaluating tool use with BFCL, ToolBench, and τ-bench, and common failure modes.


**课程材料**

- Slides：https://web.stanford.edu/class/cs329z/slides/lecture04.pdf
- Video：https://youtu.be/s0S38lz6O7M

**必读 Readings**

1. [Schick et al. "Toolformer: Language Models Can Teach Themselves to Use Tools." NeurIPS (2023).](https://arxiv.org/abs/2302.04761)
2. [Patil et al. "Gorilla: Large Language Model Connected with Massive APIs." NeurIPS (2024).](https://arxiv.org/abs/2305.15334)
3. [Model Context Protocol Specification, revision 2025-06-18. modelcontextprotocol.io (2025).](https://modelcontextprotocol.io/specification/2025-06-18)

## 第2讲｜框架与编排（Wed Oct 7）

**English title**：Frameworks & Orchestration

**Theme**：Frameworks & Agent Design

**导读**：Agent 工程的三大支柱（数据、系统、评测），现场演示 DSPy（签名、模块、优化器）与 LangGraph（状态、节点、边），并巡览开源 agent harness（mini-SWE-agent、OpenHands、Pi）、Temporal 持久编排与可观测性工具。

**官网摘要（原文）**：The data, system, and evals pillars of agent engineering, with live demos of DSPy (signatures, modules, optimizers) and LangGraph (state, nodes, edges). A tour of open-source agent harnesses (mini-SWE-agent, OpenHands, Pi), durable orchestration with Temporal, observability tooling, and best practices.


**课程材料**

- Slides：https://web.stanford.edu/class/cs329z/slides/lecture05.pdf
- Video：https://youtu.be/q0Q-Hy8TTps

**必读 Readings**

1. [Khattab et al. "DSPy: Compiling Declarative Language Model Calls into Self-Improving Pipelines." ICLR (2024).](https://arxiv.org/abs/2310.03714)
2. [LangChain. "LangGraph Overview." LangChain Docs.](https://docs.langchain.com/oss/python/langgraph/overview)
3. [Arena.ai. "HarnessTax: How Much Does the Harness Matter for Coding Agents?" Arena Blog (2026).](https://arena.ai/blog/coding-agents-harness-tax)

## 本周节点

> **作业提示**：HW1 本周发布：从零手搓 agent harness——不用框架，只给 chat-completion 接口与自写代码；先在企业邮件档案上做分级、摘要、手写 BM25 检索与多跳问答，再长成带工具、终端、记忆与人机审批的完整系统。


| 事项 | 日期 | 时间（太平洋时间） |
| --- | --- | --- |
| [HW1 Released](https://github.com/cs329z/assignment1-harness) | Mon Oct 5 | — |
| Project Proposal Due | Fri Oct 9 | 11:59 p.m. |

---
资料索引：官网 https://cs329z.stanford.edu/ ｜ 课程日历见官网 Logistics 与 Google Calendar。
