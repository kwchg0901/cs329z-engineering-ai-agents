# L05 框架与编排（Frameworks & Orchestration）

> 《Agent 工程进阶——Stanford CS329Z 中文改编》 · L05
> 本讲解决：把模型调用、工具、程序逻辑拼成可靠 AI 系统时，框架抽象帮你省掉哪些底层细节；DSPy / LangGraph 各自用什么抽象；什么是 agent harness；长程运行为什么需要编排与遥测，以及怎么落地评测。

<details>
<summary>本讲目录（12 节，点击展开）</summary>

- 0 翻车现场：裸写提示拼出的系统，跑第二次就崩
- 1 概念卡
- 2 工程化 Agent：三支柱与 agency 谱系
- 3 工作流框架：DSPy 与 LangGraph
- 4 开源 Agent Harness
- 5 编排与遥测
- 6 最佳实践与挑战
- 7 练习
- 8 答案与解析（点击展开）
- 9 一页速记
- 10 附录：页面与视频时间码
- 出处与素材

</details>

## 0 翻车现场：裸写提示拼出的系统，跑第二次就崩

第一版 agent 靠手写提示、命令式顺序拼出来，演示能过；换个输入就乱跳步骤，出错了查不到在哪一步挂的，长任务跑到一半上下文爆掉。复盘：缺的不是更强模型，而是框架抽象（状态、节点、工具、优化）、可靠编排（重试、持久化、队列）和可观测性（日志、追踪、评测）。

## 1 概念卡

| 术语 | 中文 | 一句话定义 | 常见误解 |
| --- | --- | --- | --- |
| Framework | 框架 | 抽象底层细节、暴露标准部件的工程骨架 | "框架决定模型好坏" |
| Abstraction | 抽象 | 把系统细节藏到标准部件后面 | "会用框架就等于懂底层" |
| Signature | 签名 | 严格定义模型输入/输出契约 | "签名就是函数注释" |
| Module | 模块 | 组合签名与程序逻辑的可调用单元 | "模块就是一个提示模板" |
| Optimizer | 优化器 | 给定数据与指标，改进程序的提示/权重 | "优化器只调模型权重" |
| State | 状态 | 图上共享、被各节点读写的工作区 | "状态就是聊天记录" |
| Node / Edge | 节点 / 边 | 读写状态的函数；定义控制流（含条件边） | "节点就是一次模型调用" |
| Harness | 执行外壳 | 包裹模型与工具、管理记忆/上下文/执行的外壳 | "harness 就是提示词模板" |
| Telemetry | 遥测 | 日志、追踪、指标等可观测信号 | "遥测等于打印报错" |

### 先修三词

- **Workflow（工作流）**：模型调用、工具与程序逻辑组合成的较大 AI 系统，控制流在程序侧。
- **Compound AI System**：LLM + 其他部件的复合系统。
- **Durable Workflow（持久化工作流）**：状态与历史落盘，进程崩溃可续跑的编排流程。

### 1.1 常见误解 Q&A（纠偏卡）

**Q1：框架把底层细节藏起来，就不用懂系统设计了。**
讲义明确：框架抽象掉一部分底层系统细节，但本课程其余部分要求你实现/理解系统细节；今天学的是这些抽象，不是把底层忘掉。

**Q2：Agent 与工作流的区别是用没用框架。**
不是。区别在控制流归属：谱系上模型 → 工作流 → agent；工作流逻辑在程序侧，agent 控制流更多由模型决定。同一套框架可搭工作流，也可搭 agent。

**Q3：harness 只是个系统提示词。**
不对。harness 是包裹层：工具选择、记忆、上下文管理、执行方式都在里面；不同 harness 在任务成功率、稳健性、资源消耗上做不同取舍，harness 本身能造成很大差距。

## 2 工程化 Agent：三支柱与 agency 谱系

### 2.1 三支柱

工程化 AI 系统有三个核心组件：

- **数据**：训练数据、rollout、演示、人类反馈等。
- **系统 / 模型**：语言模型、复合 AI 系统/工作流、agentic 系统。
- **评测 + 指标**：通过率、精确匹配、LLM 裁判、成本/延迟。

> 讲义 p.010–012｜Three pillars: Data (training data, rollouts, demos, feedback); System/Model; Evaluation + Metric (pass rate, EM, LLM judge, cost/latency).

### 2.2 agency 谱系

框架全景按谱系排：模型 → 工作流/复合 AI 系统 → agent。模型只是更大系统的一小部分；工作流的逻辑与编排落在程序里；agent 的控制流由 AI 模型承担。谱系上还有可靠性与可观测性框架。

> 讲义 p.014–017、p.019–020｜Framework landscape: Model / Workflow or Compound AI System / Agent; agency spectrum; reliability & observability frameworks.

工程化 Agent 的四个抓手：工作流、agent harness、编排、最佳实践。

> 讲义 p.009｜"Engineer" Agents: Workflows, Agent Harnesses, Orchestration, Best Practices.

## 3 工作流框架：DSPy 与 LangGraph

### 3.1 DSPy：签名、模块、优化器

DSPy 三层抽象：

- **Signatures（签名）**：严格定义模型的输入/输出（What）。
- **Modules（模块）**：把签名与程序逻辑组合成可调用函数（How）。
- **Optimizers（优化器）**：给定数据与指标，改进程序的提示或权重。

> 讲义 p.022｜Signatures: strictly define inputs/outputs; Modules: compose signatures and logic into callable functions; Optimizers: improve prompts/weights to maximize metrics.

模块可复用：`dspy.Predict`、`dspy.ChainOfThought`、`dspy.BestOfN` 等。优化器在数据 + 指标上优化提示/权重；也涉及反应式（React）与递归 LM（RLM）一类结构。

> 讲义 p.049–051｜DSPy summary: signatures define I/O contracts; modules compose; Predict/CoT/BestOfN; optimizers improve prompts/weights given data and metric.

### 3.2 LangGraph：状态、节点、边

LangGraph 在共享状态上跑图。**State** 是图要修改的共享工作区（一个对象）；每个图需要 Start 与 End 节点；**Nodes** 是读写共享状态的函数；**Edges** 定义控制流，部分边是条件边（分支）。

> 讲义 p.053–057｜State is shared workspace object; every graph needs Start/End; Nodes read/write state; Edges define control flow, some conditional.

搭 agent 图时，状态可以是消息历史；节点在 LLM 与工具之间流转，形成 agent 回路。

> 讲义 p.058｜LangGraph agent: state (can be message history), Start, Tools, LLM, End.

小结：LangGraph 跑在共享状态上的图；节点读写状态；边定义控制流，条件边支持分支；内置工具化 agent 的配套能力。

> 讲义 p.062–076｜State, Node, Graph, Conditional Edge; LangGraph summary.

两个框架对照：DSPy 用签名与模块；LangGraph 用状态、节点、边；控制流由我们设计，模型只承担其中角色。

> 讲义 p.077｜Recap: workflows compose model calls/tools/logic; DSPy signatures/modules; LangGraph state/nodes/edges; we design control flow.

## 4 开源 Agent Harness

### 4.1 什么是 harness，差异在哪

搭 agent 涉及设计选择：工具、记忆、上下文管理、执行方式。不同 harness 为任务与运行环境做不同取舍；好的 harness 在任务成功率、稳健性、资源消耗之间平衡。

> 讲义 p.080–081｜What is an agent harness; differences: tools, memory, context management, execution; tradeoffs success/robustness/resource.

### 4.2 几个代表性 harness

- **Mini SWE-Agent**：除 bash 外无工具；历史完全线性，每步只追加消息；动作用 `subprocess.run` 执行，每次动作相互独立。
- **Open Hands**：每步作为一个事件落盘（一事件一 JSON），每步从事件重建送模型的消息；持久化终端（tmux 会话），cd、环境变量、虚拟环境跨命令保留。
- **Pi Agent**：仅 read/write/edit/bash 四个工具，系统提示不足 1000 token；无权限系统，以启动权限运行；历史存成树而不是列表，可回到更早消息分支。
- **Open Claw**：每 30 分钟心跳自唤醒，静默时回 `NO_REPLY`；作为一个长生命周期 Gateway 进程持有所有聊天通道；身份从 Markdown 文件（AGENTS.md 等）构建。

> 讲义 p.082–085｜Mini SWE-Agent, Open Hands, Pi Agent, Open Claw design choices.

harness 本身能造成很大差距；还有 Meta-Harness 一类对 harness 再做抽象/组合。结论：没有唯一正确的搭法，本课程就是在这些设计选择上实验。

> 讲义 p.086–088｜Harness can make a big difference; meta-harness; there is no one way to build an agent.

## 5 编排与遥测

### 5.1 为什么需要编排/遥测

agent 长时间运行（讲义以"人类时间"类比），支撑它的基础设施必须可靠；调试需要日志与可观测工具；这些都是踩过坑才总结出的硬经验。

> 讲义 p.092–093｜Agents run long; infra must be reliable; logs and observability for debugging; hard-taught lessons.

### 5.2 Temporal 执行模型

Temporal 把执行拆成：

- **Activities（活动）**：可失败的功能单元。
- **Workflows（工作流）**：把活动串起来。
- **Workers**：活动 worker、工作流 worker；任务队列（活动队列、工作流队列）。
- **Execution History & State Storage**：执行历史与状态落盘，支撑持久化与续跑。

> 讲义 p.095–098｜Activities are functional units that can fail; workflows link activities; activity/workflow workers; queues; execution history & state storage.

持久化工作流的做法：定义活动、定义工作流、起 worker、运行。对不稳定活动配置重试；服务端编排负责定时与调度；服务器侧计时驱动流程。

> 讲义 p.100–117｜Durable workflow: activities, workflow, worker, run; retrying flaky activities; server-based orchestration and timing.

### 5.3 可观测性框架

额外可观测性工具：**MLFlow**、**LangSmith**、**LangFuse**。编排的目标是让 agent 保持可靠。

> 讲义 p.118–122｜MLFlow, LangSmith, LangFuse; recap: orchestration keeps agents reliable.

## 6 最佳实践与挑战

- **保持简单**：不要一上来堆复杂框架与多智能体。
- **让失败可观测、可恢复**：错误能被看到、能从断点恢复（如 Shepherd 一类兜底做法）。
- **坚持跑评测**：改一版就用评测集对比，而不是凭感觉。

> 讲义 p.124–128｜Keep it simple; make failures observable and recoverable; run evaluations.

挑战与局限：框架选型、抽象与底层的平衡、长程可靠性、成本延迟。整体闭环：**构建 → 运行 → 评测**，循环迭代。

> 讲义 p.129–132｜Challenges/limitations; recap: engineer agents by Building → Running → Eval; summary.

## 7 练习

> 想单独刷题：[习题册 EXERCISES.md](EXERCISES.md)；答案在本章下一节，点开折叠查看。

### L1 识别

**7.1** 判断："框架把底层细节抽象掉后，就不需要理解系统设计。"
**7.2** 判断："agent 与工作流的区别在于用没用框架。"
**7.3** 单选：DSPy 中"严格定义模型输入/输出契约"的是哪一层？
A. Module　B. Signature　C. Optimizer　D. State

### L2 概念

**7.4** 填空：AI 系统三支柱是 ______、______、______（+ 指标）。
**7.5** 配对：LangGraph 概念到作用。
① State　② Node　③ Edge（含条件边）
A. 读写共享状态的函数　B. 共享工作区对象　C. 定义控制流/分支
**7.6** 简答：为什么长程 agent 需要编排与遥测？说出两个理由。

### L3 实现

**7.7** 用 DSPy 思路为一个"工单分类 → 起草回复"程序设计签名与模块：列出输入输出字段、模块组合、可用优化器与评测指标。
**7.8** 用 LangGraph 思路画一个检索 → LLM → 工具 → 再检索的 agent 图：标注状态、节点、条件边（证据不足回到检索）。

### L4 设计

**7.9** 场景：做一个长任务编码 agent（跑测试、改代码、循环多轮）。请设计：
- harness 的工具、历史、上下文管理怎么取舍？参考哪类 harness 做法？
- 编排上怎么保证崩溃可续跑、不稳定步骤可重试？
- 遥测接哪些框架，看哪些信号？
- 评测怎么按 构建 → 运行 → 评测 闭环？用哪些指标？

评分 rubric（每项 0–2）：harness 设计有据；持久化与重试落地；遥测信号明确；评测闭环与指标可量化。

## 8 答案与解析（点击展开）

<details>
<summary>第 7.1 题答案</summary>

**错。** 框架抽象掉一部分细节，但课程要求仍理解/实现底层；抽象不等于可以不懂系统（p.005）。

</details>

<details>
<summary>第 7.2 题答案</summary>

**错。** 区别在控制流归属：工作流逻辑在程序侧，agent 控制流更多由模型决定；框架两边都能用（p.014–017、p.077）。

</details>

<details>
<summary>第 7.3 题答案</summary>

**B。** Signature 定义输入/输出契约；Module 组合逻辑，Optimizer 改进提示/权重（p.022）。

</details>

<details>
<summary>第 7.4 题答案</summary>

**数据；系统/模型；评测。**（p.010–012）

</details>

<details>
<summary>第 7.5 题答案</summary>

**①-B，②-A，③-C。**（p.053–057、p.062–069）

</details>

<details>
<summary>第 7.6 题答案</summary>

**参考要点**：长任务基础设施必须可靠，崩溃要能续跑；出错需要日志/追踪定位；不稳定步骤要可重试；调度与定时需要服务端编排（p.092–093、p.107–117）。

</details>

<details>
<summary>第 7.7 题答案</summary>

**参考思路**：签名含工单文本（输入）、类别、回复草稿（输出）；模块组合分类模块 + 起草模块；优化器在标注数据上按分类准确率/回复评分优化；指标含分类准确率、采纳率、成本延迟（p.022、p.051）。

</details>

<details>
<summary>第 7.8 题答案</summary>

**参考思路**：状态存消息历史与检索证据；节点：检索、LLM、工具；条件边：证据充分 → 回复，不足 → 回到检索；工具结果再回 LLM（p.053–058、p.066–069）。

</details>

<details>
<summary>第 7.9 题答案</summary>

**参考要点**：harness 可参考 Mini SWE-Agent 的线性历史 + bash，或 Open Hands 的事件落盘 + 持久终端；上下文定期压缩。编排用持久化工作流：活动可失败、历史状态落盘、重试不稳定步骤；遥测接 LangSmith/LangFuse/MLFlow，看轨迹、报错、重试次数、成本延迟。评测闭环：构建后跑测试通过率/修复成功率，运行记录轨迹，评测对比基线，按指标迭代。

</details>

## 9 一页速记

```text
三支柱：数据 · 系统/模型 · 评测+指标；谱系：模型 → 工作流 → agent
DSPy：Signature（输入输出契约）· Module（组合逻辑）· Optimizer（数据+指标改提示/权重）
LangGraph：State（共享工作区）· Node（读写状态）· Edge（控制流/条件分支）
Harness：工具/记忆/上下文/执行取舍；Mini SWE-Agent 线性历史独立动作；Open Hands 事件落盘+持久终端；Pi Agent 四工具树状历史；Open Claw 心跳+长生命周期 Gateway
编排：Temporal 活动/工作流/worker/队列/历史状态；重试与服务端定时；遥测 MLFlow/LangSmith/LangFuse
实践：保持简单 · 失败可观测可恢复 · 坚持评测；闭环 构建 → 运行 → 评测
```

自检三问：

1. 控制流是代码定还是模型定？框架抽象背后的底层我懂吗？
2. 长任务崩了能不能从断点续跑？不稳定步骤重试策略是什么？
3. 出问题能不能从轨迹/日志定位到具体节点与原因？

## 10 附录：页面与视频时间码

> 下表是本篇用到的讲义页在视频里首次稳定出现的位置。时间码来自 0.5fps 抽帧 + dHash 页面对比，讲者镜头切换会带来几秒误差；完整 132 页（含 62 个未命中页与 12 段无投影时段）见[逐页对照底稿](page_speech.git.md)。 标「课堂未讲」为备用页或收尾未投影；标「未稳定投影」的页讲者讲到相关内容，但画面未稳定停在该页。

| 讲义页 | 主题 | 视频 |
| --- | --- | --- |
| p.004–012 | 抽象与三支柱 | 00:32–03:47 |
| p.014–020 | agency 谱系与框架全景 | 04:24–08:58 |
| p.022、p.049–051 | DSPy 签名/模块/优化器 | 09:29–41:31 |
| p.053–058、p.062–076 | LangGraph 状态/节点/边 | 42:23–54:44 |
| p.080–088 | harness 与 Meta-Harness | 55:52–60:29 |
| p.092–098 | 编排必要性与 Temporal 模型 | 62:28–63:50 |
| p.100–117 | 持久化工作流 / 重试 / 定时 | 课堂未讲（备用页，demo 替代） |
| p.118–122 | MLFlow / LangSmith / LangFuse | 66:32–67:22 |
| p.124–132 | 最佳实践与闭环 | 68:05–76:38 |

---

## 出处与素材

- 源讲：Stanford CS329Z *Frameworks & Orchestration*（W05 · lecture05，132 页；讲义含大量 live demo 备份页，本篇只取主线概念）
- 讲义 / 视频：`W05-lecture05.pdf`｜视频：`W05-lecture05-Frameworks & Orchestration.mp4`（本地；页面图与 PDF 走离线包与飞书）
- 全页底稿：[132 页逐页对照](page_index.git.md)；本篇是在此之上的精讲。
- 逐页讲稿：[132 页逐页讲稿](page_speech.git.md)——每页讲义原文 + 该页每次出现时的原话；70/132 页命中（未命中的多为 live demo 备用页，讲者在课上没翻到）。
- 课程位置：承接 L04 工具调用，进入 L06 设计模式与脚手架。
- 许可：Stanford CS329Z 非官方中文改编；讲义、视频与页面图版权归 Stanford 及作者，不随仓库分发。
