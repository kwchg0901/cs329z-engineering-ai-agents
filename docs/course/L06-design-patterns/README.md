# L06 Agent 设计模式：控制权、行动与上下文

> 源讲：Stanford CS329Z *Agent Design Patterns and Scaffolds*（Mon Oct 12）
> 讲义：[lecture06.pdf](https://web.stanford.edu/class/cs329z/slides/lecture06.pdf)｜视频：[youtu.be/JC_pLC5EX_w](https://youtu.be/JC_pLC5EX_w)
> 页面图为本地渲染产物，版权归 Stanford 及作者；`slides/` 不进公开仓库，公开阅读以飞书版为准。
> 课程位置：L05 之后的第一篇正文；L01–L05 压成三篇先修速通，见[课程地图](../00-blueprint.md)。
> 全页底稿：[86 页逐页对照](page_speech.md)——每页一张图、讲义原文、视频原话与出现时段；本篇是在此之上的精讲。
> 本讲解决一个决策：**哪些控制权交给代码，哪些交给模型，模型每一步又该看到什么。**

## 0. 一个熟悉的翻车现场

设想一个客服团队做“全能 agent”：给它订单查询、退款、发邮件、改地址等十几个工具，让它自己决定下一步。上线后，简单工单还能跑；一旦遇到“先查物流、再判断是否赔付、最后写一封安抚邮件”的组合，它就开始绕圈：重复查单、忘记已经退过款、把内部备注写进给用户的信里。更麻烦的是，同一个工单跑两次，步骤和结果都不一样，出了问题无法复现。

团队的第一反应通常是“模型不够强，换更大的”。但复盘下来，问题往往不在模型，而在**控制权放错了位置**：大多数工单其实只有三类固定路径，真正需要临场探索的只是少数。把固定路径交给模型去“自由发挥”，等于用最贵、最不稳定的组件去做最确定的事。

这一讲给出的不是“agent 万能论”，而是一套分层的设计词汇：先判断控制权在哪，再选工作流模式，再选推理/行动模式，最后决定上下文怎么管。

## 1. 概念卡

| 术语 | 中文 | 一句话定义 | 常见误解 |
| --- | --- | --- | --- |
| Workflow | 工作流 | 控制流由代码写死：分支、路由、循环都是程序决定的 | “工作流就是低级，agent 才高级” |
| Agent | 智能体 | 控制流由 LLM 根据观察决定下一步 | “agent 就是加了工具的聊天机器人” |
| Scaffold / Harness | 脚手架 / 运行壳 | 模型之外的一切：循环、工具、上下文、权限、重试、日志 | “脚手架只是壳，模型强就无所谓” |
| Context engineering | 上下文工程 | 决定每一步模型能看到什么、看不到什么 | “上下文越长，信息越全越好” |
| Test-time compute | 推理时计算 | 用更多步数/采样/验证换准确率 | “多想几步一定更好” |

### 先修三词

如果你刚接触 agent，先把这三个词分清，后面的模式才不会看晕：

- **Tool call（工具调用）**：模型不是“直接操作世界”，而是输出一个结构化请求（工具名 + 参数）；真正执行的是外面的 harness，执行结果再作为 observation 塞回上下文。
- **Context window（上下文窗口）**：这一次调用里模型能看到的全部 token 预算。系统提示、历史消息、工具定义、工具返回都占额度，不是“免费的记忆”。
- **Harness（运行壳）**：模型之外的所有工程件——循环、工具注册、权限、重试、日志、上下文裁剪。同一个模型换个 harness，表现可以差一个档。

## 2. 控制权在哪：Workflow 还是 Agent

讲义把系统画成一条谱：左端是“模型只占系统一小部分”，中间是“逻辑与编排在程序里”，右端是“控制流是模型的职责”。

> 🖼 **讲义 p.9：控制流的位置**　页面图：`slides/p009.png`（离线包 / [飞书图文版](https://my.feishu.cn/docx/MxMedwAZuogjyRxLCiGcBAren5e)）
*讲义 p.9｜Where does the control flow lie? 从 Model 到 Workflow/Compound AI System 再到 Agent。*

判断时不要问“哪个更先进”，只问一句：**下一步做什么，是现在就能写死的，还是必须看了工具返回才知道？**

- 能写死：分支、路由、循环由代码管，模型只做局部生成或分类。这就是 workflow。
- 不能写死：下一步依赖未知的观察，模型必须边做边判断。这才是 agent。

讲义给了一张对照表，把差异落到四个维度：

> 🖼 **讲义 p.12：Workflows vs Agents 对照表**　页面图：`slides/p012.png`（离线包 / [飞书图文版](https://my.feishu.cn/docx/MxMedwAZuogjyRxLCiGcBAren5e)）
*讲义 p.12｜Workflows vs Agents：控制流、适应方式、最佳适用、例子。*

| 维度 | Workflow | Agent |
| --- | --- | --- |
| 控制流 | 代码 | LLM |
| 适应方式 | 固定的分支、路由、循环 | 根据观察选择下一步 |
| 最适合 | 结构清晰、可重复的任务 | 需要探索、判断灵活的任务 |
| 例子 | 工单分类 → 查政策 → 起草回复 | 用工具有条理地调查并解决工单 |

注意最后一行：**真实系统通常是两者组合**。不是“选 workflow 还是 agent”，而是“哪一段用 workflow 包住，哪一段放权给 agent”。

> **视频原话（05:29）**：“The control flow for a workflow lies in the code, whereas for the agent, it lies within the LLM to decide what tools to call, what to do next. … You can imagine the control flow graph looks different every time you run it.”
>
> 中文解读：老师把“可复现性”说得很具体——workflow 的控制流图是固定的，agent 的图每次运行都可能不一样。调试、回归、审计的成本，就从这里开始。｜[原片](https://youtu.be/JC_pLC5EX_w?t=329)

> 工程判断：如果一条流程一年跑十万次、步骤稳定、出错要能复现，默认用 workflow。Agent 的灵活性是拿可复现性和成本换来的，只在“下一步真的无法预判”时付这个溢价。

## 3. 五种工作流模式

讲义把常见工作流拆成五种。它们的区别不是“形状好不好看”，而是**你在用哪种方式分解任务、把不确定性放在哪一层**。

> 🖼 **讲义 p.15：五种工作流模式**　页面图：`slides/p015.png`（离线包 / [飞书图文版](https://my.feishu.cn/docx/MxMedwAZuogjyRxLCiGcBAren5e)）
*讲义 p.15｜Prompt Chaining、Routing、Parallelization、Orchestrator-Workers、Evaluator-Optimizer。*

| 模式 | 做什么 | 什么时候用 | 主要代价 |
| --- | --- | --- | --- |
| Prompt Chaining | 把大任务拆成串联小步，中间加 gate | 任务可分解、每步可检查 | 延迟叠加；前一步错会传下去 |
| Routing | 先分类，再交给专门的提示/模型 | 任务有几类，处理方式不同 | 分类错会导致整条路径错 |
| Parallelization | 并行拆分（sectioning）或多次采样投票（voting） | 子任务独立，或需要降低单次方差 | token 成本；聚合逻辑容易糊 |
| Orchestrator-Workers | 一个 LLM 动态拆子任务，再派给 worker | 子任务的数量和类型无法预先确定 | 调度与验收成本高 |
| Evaluator-Optimizer | 生成 → 评审 → 修改，循环 | 有清晰可表达的评审标准 | 评审者偏见；循环不收敛 |

### 3.1 Prompt Chaining：拆开，但别拆碎

> 🖼 **讲义 p.16：Prompt Chaining**　页面图：`slides/p016.png`（离线包 / [飞书图文版](https://my.feishu.cn/docx/MxMedwAZuogjyRxLCiGcBAren5e)）
*讲义 p.16｜Prompt Chaining：串联多步，中间用 gate 决定继续还是退出。*

关键不是“多调几次模型”，而是**每一步的输出都能被检查**。图中的 Gate 就是检查点：第一步的输出不合格就直接 Exit，不把错误带到下一步。

适用条件：任务本身有自然的阶段划分，且每阶段的成功标准可以写出来。反例：把“写一篇文章”硬拆成“写第一段、写第二段”，中间没有可验证的 gate，只是把延迟变长。

### 3.2 Routing：先分类，再交给合适的人

> 🖼 **讲义 p.17：Routing**　页面图：`slides/p017.png`（离线包 / [飞书图文版](https://my.feishu.cn/docx/MxMedwAZuogjyRxLCiGcBAren5e)）
*讲义 p.17｜Routing：先判断输入类别，再路由到不同的模型或提示。*

Routing 的收益有两个：**质量**（不同类别用不同提示/模型）和**成本**（简单问题用弱模型）。它成立的前提是分类器足够准，且类别边界清楚。分类错的时候，后面的专门提示会放大错误，而不是纠正它。

### 3.3 Parallelization：拆开并行，或重复投票

> 🖼 **讲义 p.18：Parallelization**　页面图：`slides/p018.png`（离线包 / [飞书图文版](https://my.feishu.cn/docx/MxMedwAZuogjyRxLCiGcBAren5e)）
*讲义 p.18｜Parallelization：sectioning 拆独立子任务；voting 对同一输入多次采样再聚合。*

两种用法要分开：

- **Sectioning**：子任务彼此独立，比如同时判断“是否安全”和“是否相关”。适合关注点不同、可以并行的场景。
- **Voting**：同一输入跑多次，由聚合器做最终结论。适合降低单次采样的方差，但成本随采样数线性上升，且聚合器本身也可能错。

### 3.4 Orchestrator-Workers：动态拆活

> 🖼 **讲义 p.19：Orchestrator-Workers**　页面图：`slides/p019.png`（离线包 / [飞书图文版](https://my.feishu.cn/docx/MxMedwAZuogjyRxLCiGcBAren5e)）
*讲义 p.19｜Orchestrator-Workers：一个 LLM 动态拆解任务，再派给 worker。*

它和 Parallelization 的区别常被混淆：Parallelization 的子任务是**预先定义**的；Orchestrator-Workers 的子任务是**运行时生成**的。后者适合“不知道要查几个来源、每个来源要查什么”的调研类任务，代价是调度、去重和验收都要额外设计。

### 3.5 Evaluator-Optimizer：生成与评审的循环

> 🖼 **讲义 p.20：Evaluator-Optimizer**　页面图：`slides/p020.png`（离线包 / [飞书图文版](https://my.feishu.cn/docx/MxMedwAZuogjyRxLCiGcBAren5e)）
*讲义 p.20｜Evaluator-Optimizer：一个 LLM 生成，另一个评审并给反馈，循环改进。*

讲义给了两个必要条件，外加一个前提：

1. 存在**清晰、可表达**的反馈标准；
2. 评审者（LLM 或工具）**有能力**给出这种反馈；
3. 生成者**能根据反馈改进**——讲义把它列为“同样重要”，不是必要条件，但缺了它循环就是空转。

> **视频原话（13:50）**：“…there's clear, articulable feedback that you can give. Because if there's not a way to articulate what is good or bad about a solution, then iterating on it with LLM-based feedback doesn't make sense… It also matters that the LLM is capable of providing that feedback.”
>
> 中文解读：先有能说清的“好坏标准”，再谈让 LLM 当评审。说不清标准时，多跑几轮评审只是把模糊放大。｜[原片](https://youtu.be/JC_pLC5EX_w?t=830)

少一个，循环就会变成“两个模型互相客气”，或者“越改越差”。所以 evaluator-optimizer 不是默认选项，它需要 rubric、停止条件和回归检查。

### 3.6 组合案例：STORM

STORM 不是单一模式，而是把多种模式拼起来：先多视角提问与检索，生成大纲，再分节写作，最后评审。讲义里最值得记的不是流程图，而是一张消融表：

> 🖼 **讲义 p.25：STORM 去掉大纲阶段的对比**　页面图：`slides/p025.png`（离线包 / [飞书图文版](https://my.feishu.cn/docx/MxMedwAZuogjyRxLCiGcBAren5e)）
*讲义 p.25｜STORM 与去掉 Outline Stage 的对比：ROUGE-1 从 45.82 掉到 26.77。*

这张表说明：**分解结构本身比“多调几次模型”更重要**。去掉大纲阶段，模型仍然能写，但写出来的东西覆盖度和组织度都明显下降。对中文课程的启示是：不要急着堆 agent，先把任务的结构画出来。

## 4. 推理与行动：Agent 的五种“内核”

工作流解决“怎么编排”，Agent 还要解决“每一步怎么想、怎么动”。讲义给了五个代表性模式，可以看成同一问题的不同答案：**推理要不要显式写出来？反思可不可信？动作用什么形式？计划要不要先做完？**

### 4.1 ReAct：先想再做

> 🖼 **讲义 p.33：ReAct**　页面图：`slides/p033.png`（离线包 / [飞书图文版](https://my.feishu.cn/docx/MxMedwAZuogjyRxLCiGcBAren5e)）
*讲义 p.33｜ReAct (2023)：Key Insight — reason before taking actions。*

ReAct 的基本循环是 Thought → Action → Observation，再重复。它把“推理”显式写进上下文，让模型在调用工具前先说明意图，调用后根据观察修正。好处是：

- 动作有依据，便于调试；
- 观察能纠正错误的推理；
- 轨迹本身可以作为数据。

代价是步数变多、token 变多；如果没有步数上限和循环检测，模型会在两个工具之间来回横跳。

### 4.2 Reflexion：把反思变成记忆

> 🖼 **讲义 p.38：Reflexion 算法**　页面图：`slides/p038.png`（离线包 / [飞书图文版](https://my.feishu.cn/docx/MxMedwAZuogjyRxLCiGcBAren5e)）
*讲义 p.38｜Reflexion：Actor 执行，Evaluator 评分，Self-Reflection 生成文字反思，写回 memory。*

Reflexion 的关键不是“让模型反省一下”，而是把评估结果转成**可复用的文字记忆**，下一轮带给 actor。它适合“同一类任务会重复做、每次失败原因相似”的场景。

但讲义在第 41 页给了一个重要限制：**没有外部反馈时，LLM 的自我评估并不可靠**。同一张表里，让 GPT-4-Turbo 自评并修正，GSM8K 从 91.5 掉到 88.0/90.0，CommonSenseQA 从 84.0 掉到 81.5/83.0——越“反思”越差。

> 🖼 **讲义 p.41：自我反思的局限**　页面图：`slides/p041.png`（离线包 / [飞书图文版](https://my.feishu.cn/docx/MxMedwAZuogjyRxLCiGcBAren5e)）
*讲义 p.41｜Limitations of Self-Reflection：自评修正反而降低准确率；Reflexion 靠外部环境反馈绕开这一点。*

如果 evaluator 仍然是同一个模型、同一套信息，它很可能把错的判成对的。Reflexion 的收益来自“评估信号”，不是来自“反思”这个动作本身。

### 4.3 CRITIC：给验证器装上工具

> 🖼 **讲义 p.42：CRITIC**　页面图：`slides/p042.png`（离线包 / [飞书图文版](https://my.feishu.cn/docx/MxMedwAZuogjyRxLCiGcBAren5e)）
*讲义 p.42｜CRITIC：让验证环节调用 Wikipedia、计算器、搜索等外部工具，而不是只让模型自查。*

CRITIC 的实验结论很直接：**验证器接上外部工具后才有明显提升；去掉工具，收益基本消失**。这把“自我反思”从“模型再想一遍”拉回到“拿证据核对”。

> **视频原话（44:55）**：“In the CRITIC paper, they add all of these tools to the verifier and basically make the verifier more agentic… CRITIC without tools, which is sort of like reflection, is a lot worse than once you add in tools.”
>
> 中文解读：关键不是“加一个 critic 角色”，而是**让验证器能动手查**。只让模型自查，等于把 reflection 换了个名字。｜[原片](https://youtu.be/JC_pLC5EX_w?t=2695)

工程含义：如果你的 evaluator 只能读文本、不能查数据库/跑代码/搜网页，那它的评审能力上限就是“文风检查”，不要指望它发现事实错误。

### 4.4 CodeAct：用代码当动作

> 🖼 **讲义 p.43：CodeAct**　页面图：`slides/p043.png`（离线包 / [飞书图文版](https://my.feishu.cn/docx/MxMedwAZuogjyRxLCiGcBAren5e)）
*讲义 p.43｜CodeAct (2024)：Key Insight — code is the right form factor for actions。*

CodeAct 把动作从 JSON 函数调用换成可执行代码。讲义给的结论是：代码动作成功率更高、步数更少。原因很实际：复杂参数、循环、条件、数据变换，用代码表达比用 JSON 拼更自然，也更省 token。

代价是安全边界变成“代码执行沙箱”。一旦模型能写代码，权限、文件系统、网络、超时、资源限制都必须由 harness 兜住，不能只靠提示词。

### 4.5 先计划再执行：ReWOO 与 LLMCompiler

> 🖼 **讲义 p.48：ReWOO**　页面图：`slides/p048.png`（离线包 / [飞书图文版](https://my.feishu.cn/docx/MxMedwAZuogjyRxLCiGcBAren5e)）
*讲义 p.48｜ReWOO：Planner 一次性列出计划与证据依赖，Worker 执行，Solver 汇总。*

ReWOO 的思路是“先把计划写完，再执行，执行时不再逐步观察”。好处是 token 少、计划可审计；坏处是计划一旦基于错误假设，中间没有观察来纠正。

LLMCompiler 在 ReWOO 基础上加了两个能力：**并行执行**与**动态重规划**。这更接近真实工程：计划可以先画，但执行中发现依赖变化要能改。

| 模式 | 核心主张 | 适合 | 代价 |
| --- | --- | --- | --- |
| ReAct | 想一步做一步 | 观察会改变下一步 | 步数多、易循环 |
| Reflexion | 反思写回记忆 | 同类任务重复失败 | 自评不可靠 |
| CRITIC | 验证要接外部工具 | 事实/计算类任务 | 工具与权限成本 |
| CodeAct | 动作用代码 | 复杂参数、数据变换 | 沙箱与安全 |
| ReWOO | 先计划后执行 | 计划稳定、追求省 token | 计划错误无法中途纠 |
| LLMCompiler | 计划 + 并行 + 重规划 | 多依赖、可并行的任务 | 调度复杂 |

## 5. 上下文工程：模型每一步看到什么

前面讲的是“怎么动”，这一节讲“动的时候眼前有什么”。讲义把上下文管理单独拎出来，因为 agent 的失败很大一部分不是“不会想”，而是**该看的信息没看到，不该看的信息占满了窗口**。

> 🖼 **讲义 p.57：Context Engineering**　页面图：`slides/p057.png`（离线包 / [飞书图文版](https://my.feishu.cn/docx/MxMedwAZuogjyRxLCiGcBAren5e)）
*讲义 p.57｜Context Engineering：把“进入上下文的信息”当成一个需要设计的对象。*

讲义给了五种模式：

> 🖼 **讲义 p.61：五种上下文模式**　页面图：`slides/p061.png`（离线包 / [飞书图文版](https://my.feishu.cn/docx/MxMedwAZuogjyRxLCiGcBAren5e)）
*讲义 p.61｜Persistent Event Log、Memory Offloading、Compaction、Observation Masking、Context Isolation。*

| 模式 | 机制 | 收益 | 风险 |
| --- | --- | --- | --- |
| Persistent Event Log | 把所有事件按原样存下来，需要时重建上下文 | 可回溯、可审计 | 存储与重建成本；上下文仍会爆 |
| Memory Offloading | 把知识写到文件/记忆库，需要时再取 | 腾出窗口，支持长期任务 | 取不回来就等于没存 |
| Compaction | 让 LLM 把历史总结成更短的描述 | 保留语义、减少 token | 有损；总结可能丢关键约束 |
| Observation Masking | 隐藏/截断旧的工具输出 | 便宜、保留推理链 | 证据被遮住，复查困难 |
| Context Isolation | 用子 agent/技能文件，只给当前任务需要的上下文 | 降干扰、可并行 | 协调成本；子 agent 可能看不到全局 |

### 5.1 不是“越长越好”

长上下文有三个隐性成本：token 钱、延迟、注意力稀释。更长的上下文不等于更好的决策，尤其当中间塞满旧工具输出时，模型会抓住显眼但不相关的内容。

### 5.2 怎么选：按“信息形态”而不是按“流行度”

- 原始证据必须保留 → Persistent Event Log（或落盘 + 索引）。
- 证据很大、但后面还要查 → Memory Offloading。
- 推理链太长、但结论已稳定 → Compaction。
- 旧的工具输出是噪声、推理链仍有用 → Observation Masking。
- 子任务只需要一小块上下文 → Context Isolation。

讲义强调这些策略**可以组合**：先把知识卸载到文件，再压缩推理，再遮掉旧观察，最后用子 agent 隔离。顺序很重要：先保证“可找回”，再做有损压缩。

> 🖼 **讲义 p.70：渐进披露**　页面图：`slides/p070.png`（离线包 / [飞书图文版](https://my.feishu.cn/docx/MxMedwAZuogjyRxLCiGcBAren5e)）
*讲义 p.70｜Context Isolation: Progressive Disclosure。初始提示不必塞满工具与说明，按需再展开技能文件。*

渐进披露是 Context Isolation 的一个具体做法：系统提示只放“有哪些能力、什么时候用”，具体用法放在技能文件里，用到再读。它把“上下文预算”从一次性静态分配，变成按任务阶段动态分配。

> **视频原话（69:01）**：“We can have all of these skills and capabilities that we want the model to be able to do, but we don't need to have them all in the context. We can have the model actually request the information when it needs it.”
>
> 中文解读：能力可以很多，但不必一次全塞进窗口。让模型在需要时请求技能说明，既省 token，也减少无关信息干扰。｜[原片](https://youtu.be/JC_pLC5EX_w?t=4141)

## 6. 案例：Pi 的极简 harness

讲义最后用 Pi 做一个反向案例：如果把 agent 的运行壳剥到最少，会剩下什么？

> 🖼 **讲义 p.78：Pi 的设计哲学**　页面图：`slides/p078.png`（离线包 / [飞书图文版](https://my.feishu.cn/docx/MxMedwAZuogjyRxLCiGcBAren5e)）
*讲义 p.78｜Pi 是一个极简 harness：没有子 agent、没有权限检查、没有 plan mode、没有 todo、没有后台 bash。*

> 🖼 **讲义 p.80：Pi 的 Agent Loop**　页面图：`slides/p080.png`（离线包 / [飞书图文版](https://my.feishu.cn/docx/MxMedwAZuogjyRxLCiGcBAren5e)）
*讲义 p.80｜Pi 用 ReAct 风格的循环，上下文组织成树，可以回到之前的分支。*

Pi 的选择很激进：默认只开 read、bash、edit、write 四个工具，其他能力都是 bash 的子集；上下文用事件日志 → 渐进披露 → 压缩来管。

> **视频原话（72:10）**：“Pi is a minimalist agent harness. And the design philosophy behind Pi is that you should be adapting Pi to your workflows, not adapting your workflows to Pi.”
>
> 中文解读：极简 harness 是“起点”，不是“标准答案”。先留最小内核，再按自己的工作流加扩展；顺序反了，就会为了框架改业务。｜[原片](https://youtu.be/JC_pLC5EX_w?t=4330)

它值得学的不是“照抄极简”，而是**把每个功能都当成一个设计决策来问**：

- 加子 agent，是为了隔离上下文，还是为了并行？协调成本谁付？
- 加权限弹窗，是为了安全，还是为了把责任推给用户？
- 加 plan mode，是因为任务真的需要计划，还是因为模型爱乱跑？

Pi 的代价也写得很清楚：它和进程同权限、没有弹窗、等于永远 auto-mode。这不是“更安全”，而是把安全责任完全交给运行环境和使用者。极简 harness 适合可信环境与高控制力的用户，不适合多租户、不可信输入的场景。

## 7. 最小实现：一个带预算的 ReAct 循环

下面这段代码不是完整 agent，只演示四个关键约束：**步数上限、观察截断、无动作即停止、工具失败也变成观察**。把它接上任意 `llm()` 和工具表就能跑。

```python
import json, re

def parse_action(text):
    m = re.search(r"Action:\s*(\{.*\})", text, re.S)
    if not m:
        return None
    try:
        return json.loads(m.group(1))
    except json.JSONDecodeError:
        return None

def react(question, tools, llm, max_steps=8, max_obs_chars=2000):
    ctx = [f"Question: {question}"]
    for step in range(max_steps):
        out = llm("\n".join(ctx) + "\nThought:")
        ctx.append(out.strip())
        action = parse_action(out)
        if action is None:                  # 模型认为已经可以回答
            return out.strip()
        name, args = action.get("tool"), action.get("args", {})
        if name not in tools:
            ctx.append(f"Observation: unknown tool {name}")
            continue
        try:
            obs = str(tools[name](**args))
        except Exception as e:              # 工具失败也要变成观察，而不是让循环崩掉
            obs = f"tool error: {e}"
        ctx.append(f"Observation: {obs[:max_obs_chars]}")  # 旧观察也会被后续轮次看到
    return "stop: max_steps reached"
```

四个约束分别对应四类失败：无限循环、上下文爆炸、模型不肯停、工具出错拖垮循环。真实系统还要加：工具超时、重复动作检测、成本上限、人工确认点。

## 8. 练习

先自己做，把答案写在纸上或编辑器里，再对照第 9 节。L1/L2 是概念检查，L3/L4 是动手与设计，不要跳着只看答案。

### L1 识别

**8.1** 判断：“Agent 比 workflow 灵活，所以复杂任务应优先用 agent。”
**8.2** 判断：“Reflexion 让模型自我反思，因此可以替代外部验证。”
**8.3** 单选：一个系统先把输入分成“退款/物流/投诉”三类，再分别用不同提示处理。这是哪种模式？
A. Prompt Chaining　B. Routing　C. Voting　D. Orchestrator-Workers

### L2 结构

**8.4** 排序：把 STORM 的流程排成正确顺序。
① 多视角提问与检索　② 生成大纲　③ 分节写作　④ 评审/修订

**8.5** 填空：ReAct 的基本循环是 Thought → ______ → ______。

**8.6** 连线：把场景连到最合适的上下文策略。
① 一次调试产生 2GB 日志，后面还要查 → A. Compaction
② 推理链很长，但结论已稳定 → B. Memory Offloading
③ 旧工具输出是噪声，推理步骤还要保留 → C. Observation Masking
④ 子任务只需读一个文件 → D. Context Isolation

### L3 实现

**8.7** 给上面的 `react()` 加一个“连续两次调用同一工具且参数相同就停止”的保护。
**8.8** 给 `evaluator-optimizer` 写一个循环：最多 3 轮，评审不通过就把评审意见拼进下一轮提示；第 3 轮仍不通过则返回“需人工复核”。

### L4 设计

**8.9** 场景：一个跨电商、支付、物流三系统的退款流程。正常路径固定，但异常（支付已结算、物流已签收、优惠券分摊）需要临场判断。请设计形态：
- 哪些段落用 workflow 包住？
- 哪一段放权给 agent？
- 失败条件与回滚点是什么？
- 你如何评测它比纯 workflow 更好？

评分 rubric（每项 0–2 分）：控制权归属是否说清；异常分支是否有验证器；成本/延迟是否量化；失败是否可复现；是否有回滚与人工兜底。

## 9. 答案与解析

**8.1 错。** 灵活性不是免费收益，它用可复现性、成本和调试难度换。若分支可预知，workflow 更优。

**8.2 错。** 讲义明确指出，没有外部反馈时 LLM 自评不可靠；CRITIC 的结论是“验证器要接外部工具”。

**8.3 B。** 先分类再路由到不同处理路径，是 Routing。

**8.4 ① → ② → ③ → ④。** 大纲阶段不能省；消融表显示去掉后 ROUGE-1 从 45.82 降到 26.77。

**8.5 Action → Observation。**

**8.6 ①-B，②-A，③-C，④-D。** 关键判断是“信息是否还需要找回”和“要保留的是证据还是推理”。

**8.7 参考思路**：在 `ctx` 之外维护 `last_action`，若 `(name, args)` 与上次相同则追加“Observation: duplicate action, stop”并 `break`。注意参数要做规范化（字典排序）再比较。

**8.8 参考思路**：`for i in range(3): draft = gen(...); verdict = judge(...); if verdict.pass_: return draft; prompt += verdict.feedback`；循环结束返回 `{"status": "human_review", "draft": draft}`。一定要有最大轮数与人工兜底。

**8.9 参考要点**：正常路径（查单 → 校验资格 → 退款 → 通知）用 workflow；异常判断段用 agent，但每个工具调用后接规则校验器；回滚点设在“发起退款”之前；评测要分“正常集/异常集”，并比较成功率、平均步数、P95 延迟、单均成本。

## 10. 延伸阅读

- Anthropic, *Building Effective Agents*：本讲工作流分类的来源，重点读 “Workflow” 与 “Agents” 两节。
- Yao et al., *ReAct* (2023)：读 §3 的轨迹示例，理解 thought/action/observation 如何交错。
- Shinn et al., *Reflexion* (2023)：读算法 1 与 limitation 部分。
- Gou et al., *CRITIC* (2024)：重点看“无工具”与“有工具”的对比。
- Wang et al., *CodeAct* (2024)：看动作形式对成功率与步数的影响。
- Xu et al., *ReWOO* (2023)；Kim et al., *LLMCompiler* (2024)：对照“先计划”的两种实现。
- Anthropic, *Effective Context Engineering for AI Agents*：本讲五种上下文模式的延伸。

## 11. 一页速记

```text
控制权：能写死 → workflow；必须看观察 → agent
工作流：chaining（串联+gate）/ routing（分类）/ parallel（拆分或投票）
        / orchestrator（动态拆）/ evaluator（生成+评审循环）
推理：ReAct（想再做）/ Reflexion（反思写回）/ CRITIC（外部验证）
       / CodeAct（代码动作）/ ReWOO（先计划）/ LLMCompiler（并行+重规划）
上下文：事件日志（保真）→ 卸载（腾空间）→ 压缩（有损）→ 遮蔽（去噪）→ 隔离（减干扰）
Harness：每个功能都是取舍；极简不是更好，是把责任换了个位置
```

自检三问：

1. 这条流程的下一步，真的无法预判吗？
2. 我的验证器，除了“再想一遍”，还能查什么？
3. 上下文里删掉的那部分，之后还找得回来吗？

## 12. 附录：页面与视频时间码

下表是本讲用到的讲义页在视频里首次稳定出现的位置，点时间码可直接跳转。时间码来自 0.5fps 抽帧 + dHash 页面对比，讲者镜头切换会带来几秒误差。完整 86 页（含未命中页与无投影时段）见[逐页对照底稿](page_speech.md)。

| 讲义页 | 主题 | 视频 |
| --- | --- | --- |
| p9 | 控制流位置谱 | [03:36](https://youtu.be/JC_pLC5EX_w?t=216) |
| p12 | Workflows vs Agents | [05:24](https://youtu.be/JC_pLC5EX_w?t=324) |
| p15 | 五种工作流 | [07:00](https://youtu.be/JC_pLC5EX_w?t=420) |
| p16 | Prompt Chaining | [07:54](https://youtu.be/JC_pLC5EX_w?t=474) |
| p17 | Routing | [09:18](https://youtu.be/JC_pLC5EX_w?t=558) |
| p18 | Parallelization | [10:54](https://youtu.be/JC_pLC5EX_w?t=654) |
| p19 | Orchestrator-Workers | [12:12](https://youtu.be/JC_pLC5EX_w?t=732) |
| p20 | Evaluator-Optimizer | [13:24](https://youtu.be/JC_pLC5EX_w?t=804) |
| p25 | STORM 消融 | [24:18](https://youtu.be/JC_pLC5EX_w?t=1458) |
| p33 | ReAct | [34:06](https://youtu.be/JC_pLC5EX_w?t=2046) |
| p38 | Reflexion | [37:48](https://youtu.be/JC_pLC5EX_w?t=2268) |
| p42 | CRITIC | [44:36](https://youtu.be/JC_pLC5EX_w?t=2676) |
| p43 | CodeAct | [45:30](https://youtu.be/JC_pLC5EX_w?t=2730) |
| p48 | ReWOO | [51:18](https://youtu.be/JC_pLC5EX_w?t=3078) |
| p57 | Context Engineering | [56:36](https://youtu.be/JC_pLC5EX_w?t=3396) |
| p61 | 五种上下文模式 | [58:54](https://youtu.be/JC_pLC5EX_w?t=3534) |
| p70 | 渐进披露 | [68:24](https://youtu.be/JC_pLC5EX_w?t=4104) |
| p78 | Pi 设计哲学 | [72:12](https://youtu.be/JC_pLC5EX_w?t=4332) |
| p80 | Pi Agent Loop | [73:12](https://youtu.be/JC_pLC5EX_w?t=4392) |

---

**来源与版权**：讲义页版权归 Stanford University 及课程作者所有，此处仅用于中文学习批注，不单独传播原始讲义。英文引文按本地 ASR 原文摘录，只删语气词与重复，专有名词按课程写法统一；时间戳来自页面匹配与转写对齐，可能有几秒误差。
