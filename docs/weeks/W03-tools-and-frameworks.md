# W03 第3周 · 工具调用与框架编排

> Stanford CS329Z: Engineering AI Agents（Fall 2026）

> 覆盖日期：Mon Oct 5 – Wed Oct 7｜资料取自课程官网 https://cs329z.stanford.edu/

英文标题、讲义与阅读条目保留官网原文，中文为导读说明。

## 本周概览

| 日期 | 讲次 | 讲义 | 视频 |
| --- | --- | --- | --- |
| Mon Oct 5 | 第1讲 工具使用与函数调用 | [讲义](https://web.stanford.edu/class/cs329z/slides/lecture04.pdf) | [视频](https://youtu.be/s0S38lz6O7M) |
| Wed Oct 7 | 第2讲 框架与编排 | [讲义](https://web.stanford.edu/class/cs329z/slides/lecture05.pdf) | [视频](https://youtu.be/q0Q-Hy8TTps) |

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

| 事项 | 日期 | 时间（太平洋时间） |
| --- | --- | --- |
| [HW1 Released](https://github.com/cs329z/assignment1-harness) | Mon Oct 5 | — |
| Project Proposal Due | Fri Oct 9 | 11:59 p.m. |

---
资料索引：官网 https://cs329z.stanford.edu/ ｜ 课程日历见官网 Logistics 与 Google Calendar。
