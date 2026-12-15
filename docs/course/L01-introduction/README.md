# L01 导论：什么是智能体系统（Agentic Systems）

> 《Agent 工程进阶——Stanford CS329Z 中文改编》 · L01
> 本讲解决：把"Agent"拆开看清楚——它由哪些部件组成、历史从哪来、工作流和 Agent 的分界在哪，以及做 agent 工程最容易踩的可靠性、安全与评测坑。

<details>
<summary>本讲目录（16 节，点击展开）</summary>

- 0 翻车现场：会聊天，不等于会干活
- 1 概念卡
- 2 课程地图与 Agent 简史
- 3 Agent 解剖：核心、规划、记忆、工具、环境
- 4 推理与规划：从 CoT 到 ReAct
- 5 记忆：情节、语义、程序
- 6 工具：模型自己学会调用
- 7 三层视角：系统、数据、评测
- 8 复合系统预览：RAG、工具调用、MCP
- 9 关键挑战：可靠性、训练、长程、安全、评测
- 10 练习
- 11 答案与解析（点击展开）
- 12 一页速记
- 13 与"全页底稿"的区别
- 14 附录：页面与视频时间码
- 出处与素材

</details>

## 0 翻车现场：会聊天，不等于会干活

一个助手能解释什么是递归、背诵工具用法，可真给它一个仓库和一个任务，它不会走"读代码 → 改文件 → 跑测试 → 看报错 → 再改"这一圈。复盘下来：对话教的是"怎么说"，环境轨迹教的是"做完怎么知道做对了"。导论先把这两件事分开——后面所有讲次，都在回答 agent 到底缺哪一块。

## 1 概念卡

| 术语 | 中文 | 一句话定义 | 常见误解 |
| --- | --- | --- | --- |
| Agent | 智能体 | 以 LLM 为核心，能规划、调用工具、利用记忆、在环境中行动的系统 | "Agent 就是一个聊天机器人" |
| LLM Core | 模型核心 | 承担判断与生成的基础模型 | "核心之外的部件都是装饰" |
| Planning & Reasoning | 规划与推理 | 更新自身状态的内部动作与中间生成 | "推理就是多说几句背景" |
| Memory | 记忆 | 跨步骤保留经验、知识与技能的机制 | "记忆就是把对话存成 JSON" |
| Tool | 工具 | 模型外部程序的函数接口，由模型生成调用与参数 | "工具必须写死在提示词里" |
| Environment | 环境 | 模型外部世界：桌面、浏览器、应用、数据库等 | "环境就是一套提示模板" |
| Workflow | 工作流 | 代码固定步骤、模型填内容的复合系统 | "工作流和 Agent 是一回事" |
| Trajectory | 轨迹 | 一次行动过程的完整记录 | "轨迹等于聊天记录" |

### 先修三词

- **Action（动作）**：agent 对外发起的工具调用、交互或对用户的回复。
- **Observation（观察）**：环境对动作的反馈，回到 agent 的上下文。
- **Compound AI System（复合 AI 系统）**：一个 LLM 加上工具、检索、记忆等其他部件组成的系统。

### 1.1 常见误解 Q&A（纠偏卡）

**Q1：Agent 就是套了壳的聊天机器人。**
不是。聊天机器人主要生成文本；Agent 要在环境里行动：规划、调工具、保留记忆、根据观察调整下一步。判断标准不是"能不能说"，而是"能不能在闭环里把事做成"。

**Q2：步骤固定的流水线也能叫 Agent。**
分界在"谁决定步骤"。工作流由代码固定步骤，模型填内容；Agent 由 LLM 自己决定下一步。同一个 LLM，配工作流壳还是 Agent 壳，行为差异很大。

**Q3：记忆就是把历史对话存下来。**
不对。记忆按内容分三类：情节记忆存经验事件、语义记忆存知识、程序记忆存技能（代码化）。只存对话文本，缺了动作链和环境反馈，算不上可训练的记忆。

## 2 课程地图与 Agent 简史

这门课同时看建模与系统两个视角：做模型的人懂训练、提示、对齐与评测；做系统的人懂工具、API、环境与基础设施。课程主线是：LLM 基础 → RAG → 工具调用与函数调用 → 设计模式与脚手架 → 记忆 → 多智能体 → 优化与 harness → agent 数据 → 评测与基准 → 安全。

> 讲义 p.6｜Foundational basics: LLMs for builders, RAG, tool use/function calling, design patterns, memory, multi-agent, optimization & harness, data, evaluation, safety.

Agent 的概念比 LLM 早得多。词源来自拉丁语 *agens*（行动者），15 世纪末；1973 年 Hewitt、Bishop、Steiger 的 ACTOR 形式主义是最早被索引的 AI 用法之一。1980 年 Contract Net Protocol 讨论 agent 间协商任务，1986 年 Minsky 提出《心智社会》。

> 讲义 p.19–20｜Hewitt/Bishop/Steiger 1973；Contract Net Protocol 1980；Society of Mind 1986。

1990 年代，Maes 1994 设计自主 agent；Wooldridge 与 Jennings 1995 用自主性、社交能力、反应性、主动性定义 agent；Russell 与 Norvig 教材把 agent 定义为"通过传感器感知、再通过执行器行动"的东西。RL 时代是 agent-环境闭环（Sutton & Barto 1998）、DQN 打 Atari（Mnih 2015）；LLM 时代从 GPT-3 与上下文学习起步。

> 讲义 p.21–23｜Wooldridge & Jennings 1995；Russell & Norvig 1995；agent-environment loop；DQN 2015；GPT-3 in-context learning。

LLM 让"推理 + 工具使用"成为可能（MRKL 2022）。2022 年 10 月 ReAct 出现，11 月底 ChatGPT，2023 年 3 月 GPT-4、BabyAGI、AutoGPT 接连登场，"Agent"作为一个工程方向快速成型。

> 讲义 p.24–25｜MRKL 2022；ReAct Oct 2022；ChatGPT Nov 30 2022；GPT-4 / BabyAGI / AutoGPT Mar 2023。

## 3 Agent 解剖：核心、规划、记忆、工具、环境

讲义用 ReAct 那张解剖图把 agent 拆成几块：模型 → LLM Core；思考与规划 → Planning & Reasoning；已有痕迹 → Memory；调用能力 → Tools；外部世界 → Environment。

> 讲义 p.29｜Anatomy of an Agent (ReAct, Yao et al. 2022): model → LLM Core; Think → Planning & Reasoning; traces → Memory; Act → Tools; Obs → Environment.

- **LLM Core**：判断与生成的基础模型。
- **Planning & Reasoning**：对人是演绎、类比、规划；对 LLM 是模仿人类部分心理过程的中间生成；对 agent 是更新自身状态的内部动作。
- **Memory**：跨步骤保留经验、知识、技能。
- **Tools**：检索、计算器、代码、搜索、读写文件等。
- **Environment**：桌面 OS、浏览器、移动应用、游戏、数据库等外部世界。

> 讲义 p.30｜Tools: Retrieval, Calculator, Code, Search, File Operations… Environment: Desktop OS, Web browser, Mobile apps, Games, Databases…

## 4 推理与规划：从 CoT 到 ReAct

推理为什么对 agent 有用？观察到行动的映射可能很难，中间需要"先想一步"。讲义给的例子：菜要咸、盐没了，就该找酱油，而酱油在右边柜子——推理带来两点：**泛化**与**对齐**。

> 讲义 p.34｜Observation to Action mapping could be hard; Reasoning → Generalization, Alignment.

推理可以不行动（纯思考链，CoT），也可以边想边做（ReAct，Reason + Act）。对比来看：ReAct 稳定优于纯行动；CoT 容易产生幻觉，ReAct 用行动反馈能缓解一部分。

> 讲义 p.35–37｜Reasoning without acting (CoT); Reasoning with acting (ReAct); ReAct outperforms Act consistently; helps mitigate CoT hallucination.

几条代表性增强路线：

- **Self-Consistency（Wang 2023）**：用 CoT 提示生成多条推理路径，聚合选最一致的答案。
- **Reflexion（Shinn 2023）**：agent 用自然语言反思任务反馈，保留自己的反思文本，改善后续决策；把长的失败轨迹蒸馏成可复用的"自我提示"。
- **多智能体辩论（Du 2023）**：多个 agent 互相辩论，改进推理。
- **协调编排**：与编排者配合分工（Magentic-One 一类系统）。

> 讲义 p.38–43｜Self-Consistency; Reflexion; multi-agent debate; coordinate with orchestrator.

## 5 记忆：情节、语义、程序

上下文窗口装不下所有事件流，就算装得下，也未必注意得到相关信息、消化得了长历史。这就是为什么需要记忆。

> 讲义 p.45｜Context window cannot hold all event streams; hard to attend to relevant events or digest over them.

按内容分三类（借鉴人类长期记忆）：

| 类型 | 存什么 | 写入 | 读取 |
| --- | --- | --- | --- |
| 情节记忆 Episodic | 经验事件 | 追加式事件流 | 启发式分数检索 |
| 语义记忆 Semantic | 知识 | LLM 对事件推理后写入 | 检索 |
| 程序记忆 Procedural | 技能 | 代码化技能 | 嵌入检索 |

> 讲义 p.46–49｜Episodic: append-only streams, heuristic read; Semantic: LLM reasoning write, retrieval read; Procedural: code-based skills, embedding retrieval.

## 6 工具：模型自己学会调用

Toolformer 让 LM 自己决定调哪个 API、什么时候调、传什么参数、怎么把结果并进去；候选工具含问答系统、计算器、搜索引擎、翻译、日历。它用自监督学习，每个 API 只需少量演示。

> 讲义 p.51｜Toolformer: decide which APIs to call, when, what arguments, how to incorporate results; tools: calculator, Q&A, search, translation, calendar.

Gorilla 则把 LLM 接到海量 API 上，解决工具规模扩大后的调用与幻觉问题。把这些拼起来，就是一张 agent 的完整骨架。

> 讲义 p.52–53｜Gorilla: LLMs connected with massive APIs; skeleton of an agent.

## 7 三层视角：系统、数据、评测

尽管部件很多，agent 工程可以归到三层：

- **系统（架构设计等）**：模型、复合系统/工作流、agentic 系统。
- **数据**：训练样本、演示、上下文。
- **评测（+ 指标）**：通过率、精确匹配、LLM 裁判、成本/延迟。

> 讲义 p.55｜The system (architecture design), the data (training examples, demonstrations, context), the evals (+ the metric).

工作流与 Agent 都是复合系统，区别在谁决定步骤：工作流代码固定步骤（如 Agentless、AlphaCode 2），Agent 由 LLM 决定步骤（如 SWE-agent）。

> 讲义 p.56｜Workflow: code fixes the steps; Agent: the LLM decides the steps.

## 8 复合系统预览：RAG、工具调用、MCP

- **RAG**：检索 → 增补上下文 → 生成，把 LLM 实时接到外部知识源。
- **工具调用**：从上下文 schema 里选工具 → 填参数 → schema 校验/约束解码 → 沙箱执行，结果回到上下文。
- **MCP（模型上下文协议）**：标准化工具发现与调用的协议架构。

> 讲义 p.57–59｜RAG: retrieve, augment, generate; Tool call: select tool, arguments, validate, execute; MCP architecture.

## 9 关键挑战：可靠性、训练、长程、安全、评测

做 agent 主要难在五处：

| 挑战 | 含义 |
| --- | --- |
| 可靠性 | agent 链路里错误会累积；要跨运行一致、对扰动稳健、失败可辨识 |
| 训练 | 奖励稀疏、 horizon 长、rollout 贵 |
| 长程 | 上下文不断增长并漂移 |
| 安全 | 任务完成 ≠ 行为安全 |
| 评测 | 评什么、怎么评 |

> 讲义 p.61｜Reliability: errors compound; Training: sparse reward, long horizon, expensive rollouts; Long-horizon: context grows and drifts; Safety: task success ≠ safe behavior; Evaluation: what and how to evaluate.

可靠性要问三件事：两次跑同一任务结果是否一致、对提示/工具的小扰动是否稳健、失败时是否以可理解的方式失败。能力与可靠性之间存在明显缺口。

> 讲义 p.62–63｜Consistency across runs; robustness to perturbations; predictable failure modes; capability-reliability gap.

安全侧的典型风险：协作意识与自主性缺失；弹窗干扰可让攻击成功率达 87%（agent 分心、完不成原任务）；隐私与安全；错位与谄媚；多智能体合谋。

> 讲义 p.64–70｜Task completion ≠ safety compliance; collaboration awareness; pop-ups 87% attack success; privacy/security; misalignment & sycophancy; multi-agent collusion.

## 10 练习

> 想单独刷题：[习题册 EXERCISES.md](EXERCISES.md)；答案在本章下一节，点开折叠查看。

先自己做，再对照第 11 节。L1/L2 概念检查，L3/L4 动手与设计。

### L1 识别

**10.1** 判断："只要模型能多轮对话，它就是一个 Agent。"
**10.2** 判断："工作流和 Agent 的区别，在于用了几个模型。"
**10.3** 单选：存"技能（可复用做法）"的是哪类记忆？
A. 情节记忆　B. 语义记忆　C. 程序记忆　D. 工作记忆

### L2 结构

**10.4** 排序：ReAct 一次行动循环的正确顺序。
① 观察环境反馈　② 思考/推理　③ 调用工具行动　④ 读取已有痕迹
**10.5** 填空：agent 工程三层是：系统、______、______（+ 指标）。
**10.6** 连线：把记忆类型连到它的写入方式。
① 情节记忆　② 语义记忆　③ 程序记忆
A. 代码化技能　B. 追加式事件流　C. LLM 推理后写入

### L3 实现

**10.7** 给一个最小 agent 循环画出部件：LLM 核心、规划、记忆、工具、环境；标注动作与观察的流向，说明哪些信息进上下文、哪些参与决策。
**10.8** 写一个 `reliability_check()` 思路：同一任务跑 5 次，记录结果一致性与失败类型；说明"失败可辨识"要看哪些信号。

### L4 设计

**10.9** 场景：你要做一个内部工单处理 agent。请设计：
- 哪些部件属于 LLM 核心、规划、记忆、工具、环境？
- 步骤由代码固定还是模型决定？为什么？
- 可靠性、长程、安全、评测各要防什么坑？
- 用什么指标证明它比"历史工单对话直接 SFT"更好？

评分 rubric（每项 0–2 分）：部件划分是否清楚；工作流/Agent 分界是否有据；风险是否覆盖可靠性/长程/安全/评测；是否有留出评测集与量化对比。

## 11 答案与解析（点击展开）

<details>
<summary>第 10.1 题答案</summary>

**错。** 多轮对话只生成文本；Agent 要在环境里规划、调工具、用记忆、按观察闭环行动。判断标准是能不能把事做成，而不是能不能说（p.29、p.30）。

</details>

<details>
<summary>第 10.2 题答案</summary>

**错。** 分界在"谁决定步骤"：工作流代码固定步骤，Agent 由 LLM 决定步骤，与模型数量无关（p.56）。

</details>

<details>
<summary>第 10.3 题答案</summary>

**C。** 程序记忆存代码化技能，嵌入检索；情节记忆存事件，语义记忆存知识（p.49）。

</details>

<details>
<summary>第 10.4 题答案</summary>

**④ → ② → ③ → ①。** 先读已有痕迹，再思考推理，接着调工具行动，最后拿环境观察进入下一轮（p.29）。

</details>

<details>
<summary>第 10.5 题答案</summary>

**数据；评测。** 三层：系统、数据、评测（+ 指标）（p.55）。

</details>

<details>
<summary>第 10.6 题答案</summary>

**①-B，②-C，③-A。** 情节追加事件流；语义经 LLM 推理写入；程序是代码化技能（p.47–49）。

</details>

<details>
<summary>第 10.7 题答案</summary>

**参考思路**：核心模型产出思考与动作；规划模块维护状态；记忆读写事件/知识/技能；工具是外部函数接口；环境是外部世界。动作（工具调用/回复）流出，观察（日志/结果）流回；工具输出、系统提示、任务文本属上下文，模型主要学思考与动作。

</details>

<details>
<summary>第 10.8 题答案</summary>

**参考思路**：跑 5 次记录成功/失败轨迹；一致性看结果与路径是否稳定。失败可辨识信号：是否报错明确、卡点位置可定位、是否走了已知捷径/幻觉、失败类型能否归类（格式/推理/重复/工具误用）。

</details>

<details>
<summary>第 10.9 题答案</summary>

**参考要点**：核心是工单分类与回复；规划走查单→校验→处理；记忆存历史工单与规则；工具调退款/物流/查询 API；环境是内部系统与数据。先按工作流固化主干流程，异常与安抚交给模型判断。可靠性防错误累积，长程防上下文漂移，安全防越权调用，评测留未见过的真实工单，对比成功率、平均轮次、越权调用率、单均成本。

</details>

## 12 一页速记

```text
解剖：LLM 核心 + 规划推理 + 记忆 + 工具 + 环境；动作流出，观察流回
历史：概念早于 LLM（ACTOR 1973 → Contract Net → 心智社会 → Wooldridge/Jennings → RL 闭环 → LLM 时代）
推理：CoT 想而不做；ReAct 边想边做；SC 多路径聚合；Reflexion 反思留痕；多智能体辩论
记忆：情节（事件流）/ 语义（知识）/ 程序（技能）
三层：系统 · 数据 · 评测；工作流代码定步骤，Agent 模型定步骤
挑战：可靠性（错误累积）· 训练（稀疏奖励/长 horizon）· 长程（上下文漂移）· 安全（完成≠合规）· 评测（评什么怎么评）
```

自检三问：

1. 我的系统里，模型决定步骤还是代码决定步骤？分界清楚吗？
2. 记忆里存的是事件、知识还是技能？读取方式对不对？
3. 失败时能不能说清是哪一步、哪类原因？

## 13 与"全页底稿"的区别

本篇是精讲章，只覆盖主要讲义页；剩余历史背景、图示页与逐条引用在[全页底稿](page_index.git.md)里逐页保留。两者分工与取舍规则见 [docs/course/README.md § 三层交付物](../README.md#三层交付物全页底稿精讲章速记)。

## 14 附录：页面与视频时间码

下表是本篇用到的讲义页在视频里首次稳定出现的位置。时间码来自 0.5fps 抽帧 + dHash 页面对比，讲者镜头切换会带来几秒误差；完整 71 页（含 12 个未命中页与 30 段无投影时段）见[逐页对照底稿](page_speech.git.md)。

| 讲义页 | 主题 | 视频 |
| --- | --- | --- |
| p.19–23 | Agent 简史 | 08:18–11:38 |
| p.29–30 | Agent 解剖图 | 22:42–25:46 |
| p.34 | 推理为何有用 | 29:36 |
| p.37 | ReAct vs CoT | 33:28 |
| p.38–40 | SC / Reflexion | 34:22–36:10 |
| p.46–49 | 三类记忆 | 44:46–46:06 |
| p.51–52 | Toolformer / Gorilla | 46:54–48:54 |
| p.55 | 三层视角 | 54:06 |
| p.56 | 工作流 vs Agent | 57:30 |
| p.57–59 | RAG / 工具 / MCP | 58:04–60:14 |
| p.61–63 | 可靠性与能力缺口 | 61:30–63:02 |
| p.66–70 | 安全与合谋 | 64:58–68:26 |

---

## 出处与素材

- 源讲：Stanford CS329Z *Introduction — What Are Agentic Systems?*（W01 · lecture01，71 页）
- 讲义 / 视频：`W01-lecture01.pdf`｜视频：`W01-lecture01-Introduction — What Are Agentic Systems.mp4`（本地；页面图与 PDF 走离线包与飞书，见 [ASSETS.md](../ASSETS.md)）
- 全页底稿：[71 页逐页对照](page_index.git.md)；本篇是在此之上的精讲。
- 课程位置：全课程开篇，承接 L02 LLM 基础。
- 许可：Stanford CS329Z 非官方中文改编；讲义、视频与页面图版权归 Stanford 及作者，不随仓库分发。
