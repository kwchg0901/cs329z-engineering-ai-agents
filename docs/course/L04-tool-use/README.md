# L04 工具调用（Tool Use & Function Calling）

> 《Agent 工程进阶——Stanford CS329Z 中文改编》 · L04
> 本讲解决：模型为什么需要外部工具、工具怎么被学会调用（从自监督到海量 API）、工具接口怎么标准化（REST / Function Calling / MCP），以及怎么评测工具调用的可靠性与幻觉。

<details>
<summary>本讲目录（12 节，点击展开）</summary>

- 0 翻车现场：RAG 留下的工具缺口
- 1 概念卡
- 2 为什么需要工具
- 3 什么是工具
- 4 学会调用：Toolformer、ToolkenGPT、ToolLLM、Gorilla
- 5 标准化接口：REST、Function Calling、MCP
- 6 评测：BFCL、ToolBench、τ-bench
- 7 练习
- 8 答案与解析（点击展开）
- 9 一页速记
- 10 附录：页面与视频时间码
- 出处与素材

</details>

## 0 翻车现场：RAG 留下的工具缺口

上一讲收尾的 RAG 问题里有一类：上下文塞不下、检索召回有限、引用还会幻觉。模型算不了大算术、看不到训练截止后的事、够不着数据库和 API。工具调用就是补这三件事：把"计算、事实、外部世界"交给模型外部的程序。

> 讲义 p.004–013｜Issues with RAG: recall ceiling, stale index, permission leak, lost in middle, distraction, evidence conflict; many documents can't be attended; citations may be hallucinated.

## 1 概念卡

| 术语 | 中文 | 一句话定义 | 常见误解 |
| --- | --- | --- | --- |
| Tool | 工具 | 模型外部程序的函数接口，模型生成调用与参数 | "工具是提示词里的一段说明" |
| Function Calling | 函数调用 | 模型输出工具名 + 参数，由 harness 校验分发 | "函数调用靠模型直接执行代码" |
| Toolformer | 工具自学习 | 自监督采样、执行、过滤出有用 API 调用 | "每个工具都要人写标注" |
| Gorilla | 海量 API 连接 | 面向大规模 API 的检索感知训练与幻觉度量 | "工具越多准确率自动越高" |
| MCP | 模型上下文协议 | 标准化工具发现与调用的协议 | "MCP 是一个模型" |
| RAT | 检索感知训练 | 微调时混入正确/错误检索上下文，增强鲁棒性 | "检索上下文只给对的" |
| AST 子树匹配 | 抽象语法树匹配 | 对比调用结构度量工具幻觉 | "参数对了就算调用对" |
| Pass^k | k 次通过率 | 重复跑 k 次都成功才记可靠 | "一次成功就说明可靠" |

### 先修三词

- **API 调用**：模型产出 `工具名 + 参数`，外部程序执行后把结果放回上下文。
- **Tool schema**：工具名、描述、参数类型与必填约束的机器可读契约。
- **Harness（工具执行外壳）**：校验 schema、分发调用、隔离执行、回传结果的一层。

### 1.1 常见误解 Q&A（纠偏卡）

**Q1：模型可以靠自己心算和记忆解决所有任务。**
不对。规模算术、多步精确逻辑、可验证操作算不准；长尾事实、截止后事件、私有数据训练时没见过；API、数据库这类非语言界面根本够不着。

**Q2：工具多接几个，模型自然就会用。**
不对。工具规模变大后幻觉、错配、参数错误会上升；需要检索感知训练、高质量调用数据和结构化接口配合。

**Q3：模型一次成功，就说明工具调用可靠。**
单次成功不代表可靠。可靠性看重复多次是否稳定一致，τ-bench 用 Pass^k 奖励可靠性与一致性；还要看是否选错工具、是否传错参数。

## 2 为什么需要工具

模型的三类短板：

1. **算不了**：大规模算术、多步逻辑推演、精确可验证操作。
2. **没见过**：长尾事实、截止后的事件、私有与专有数据。
3. **够不着**：非语言界面（API、数据库）。

> 讲义 p.016–017｜LLMs struggle as task complexity increases; what LLMs can't compute / never saw / can't reach.

复杂任务上零样本准确率随规模下降，工具与外部环境正是补这个落差。

> 讲义 p.016｜Zero-shot accuracy drops as problem size grows (Dziri et al., 2023).

## 3 什么是工具

工具是一个计算机程序的函数接口，运行在 LM 外部；LM 生成函数调用与输入参数，以此使用该工具。

> 讲义 p.018｜An LM-used tool is a function interface to a computer program running externally to the LM; LM generates calls and arguments.

基础例子：问 17,423 × 892，模型产出 `calculate(17423 × 892)`，计算器返回 15,541,316，结果再进入推理。

> 讲义 p.020｜Basic tool use: calculator call, result returns to reasoning.

## 4 学会调用：Toolformer、ToolkenGPT、ToolLLM、Gorilla

### 4.1 Toolformer：自监督学会用工具

Toolformer 训练 LM 决定调哪个 API、什么时候调、传什么参数、怎么把结果并进去；用自监督学习，每个 API 只需少量演示。候选工具：问答、计算器、搜索、翻译、日历。

> 讲义 p.022–023｜Toolformer: decide which API/when/arguments/how to incorporate; self-supervised, few demos per API; tools: Q&A, calculator, search, translation, calendar.

三步流程：

1. **采样 API 调用**：对输入 x，选概率高于阈值 τ_s 的位置，采样候选调用。
2. **执行 API 调用**：真实执行，过滤掉不降低后续 token 损失的调用。
3. **过滤 API 调用**：用加权交叉熵损失比较"调用 + 执行输出""不调用""调用但无输出"几种情况，保留损失差大于阈值 τ_f 的调用。

> 讲义 p.024–029｜Sample API calls → execute → filter by loss reduction; threshold τ_s, τ_f; weighted cross-entropy.

然后把这些调用增强进数据集，微调 GPT-J 6B。在事实补全、问答、数学、时序、多语言任务上，Toolformer 6B 相对 GPT-J 6B 普遍提升，部分任务逼近甚至超过 GPT-3 175B。

> 讲义 p.024、p.030–031｜Augment dataset, finetune GPT-J 6B; results across tasks vs GPT-J 6B and GPT-3 175B.

### 4.2 ToolkenGPT：把工具当"词"

把每个工具表示成一个 token（toolken）并学一个嵌入；触发 toolken 后，LM 补全该工具的参数。生成在工具模式暂停，参数按 `[tool](args)` 语法填，工具执行后返回值再回到推理。

> 讲义 p.032–035｜Represent each tool as a token/toolken with learned embedding; mode switch, tool-mode prompt, ICL, args filled, tool executes, value re-enters reasoning; loss only at toolken positions.

### 4.3 ToolLLM / Gorilla：扩到海量 API

**ToolLLM**：微调 LLaMA 得到 ToolLLaMA，并配神经 API 检索器，为每条指令推荐合适 API，覆盖 16k+ API。

> 讲义 p.037–038｜Fine-tune LLaMA → ToolLLaMA; neural API retriever; 16k+ APIs.

**Gorilla**：数据来自 HuggingFace Model Hub、PyTorch Hub、TensorFlow Hub 的 1645 条 JSON 调用（domain/framework/functionality/api_name/api_call/arguments/…），用 GPT-4 生成合成数据。**检索感知训练（RAT）**：微调时同时引入正确与错误检索上下文，让模型对低质量检索更鲁棒。**AST 子树匹配**度量调用幻觉；Gorilla 在提升准确率的同时降低幻觉。

> 讲义 p.040–044｜Data: 1645 API calls JSON; GPT-4 synthetic; RAT correct/incorrect retrieval; AST subtree matching hallucination; improved accuracy + reduced hallucination.

四种路线对比：Toolformer 是自监督文本调用；ToolkenGPT 把工具当新 token；ToolLLM 走 ReAct 式轨迹 + ChatGPT 轨迹；Gorilla 用 GPT-4 合成调用。

> 讲义 p.045｜Summary table: Toolformer / ToolkenGPT / ToolLLM / Gorilla — call form, what is trained, labels.

## 5 标准化接口：REST、Function Calling、MCP

### 5.1 为什么要标准接口

前一类方法（Toolformer、ToolkenGPT、Gorilla）是"改模型适配工具"：每个新 API 都要再训练。标准化思路反过来：**改工具的描述方式，让任意模型在运行时用 schema 调用，而不是每 API 微调**。

> 讲义 p.047｜Change model to fit tools (retrain per API) vs change how tools are described (schema at runtime, any model).

### 5.2 三代标准接口

| 代际 | 面向 | 契约 | 特点 |
| --- | --- | --- | --- |
| REST API | 人 | 端点 + 文档，按服务鉴权 | 模型要读文档、手写请求；无机器可读契约 |
| Function Calling | 模型 | 每工具 JSON schema | 模型出工具名 + 参数，harness 校验分发 |
| MCP | 模型 | 协议化工具发现与调用 | 标准化 host/client/server，工具可即插即用 |

> 讲义 p.048｜Three generations: human-facing REST; model-facing function calling; protocol MCP.

**REST**：`GET https://api.weather.com/v1/current?city=Stanford` 一类；GET 读、POST 建、PUT 改、DELETE 删；限制是模型必须知道 URL、参数名与响应结构。

> 讲义 p.049｜REST over HTTP: endpoints, methods; limitation: model must know URL, param names, response shape.

**Function Calling**：工具 schema 含 name、description、parameters（类型、必填）；模型输出工具名与参数；harness 校验后分发。

> 讲义 p.050｜JSON schema: name, description, parameters properties/required; model output name + args.

**MCP**：三层——Host（宿主应用）、Client（客户端）、Server（工具服务）。工具发现走 `tools/list`（返回 name/title/description/参数 schema）；工具执行走 `tools/call`（传 name 与 arguments，返回 content）。

> 讲义 p.051–054｜MCP architecture host/client/server; tools/list discovery; tools/call execution; JSON-RPC request/response.

实例：把课程 LMS 的 REST 路由包成 MCP 工具（`GET /assignments` → `list_assignments` 等）。鉴权分入站与出站：agent 入站用 `AGENT_TOKEN` 验身份，MCP server 出站用 `LMS_TOKEN` 调内部 REST API。

> 讲义 p.055–056｜LMS REST → MCP tools; inbound AGENT_TOKEN, outbound LMS_TOKEN.

## 6 评测：BFCL、ToolBench、τ-bench

### 6.1 BFCL（Berkeley Function-Calling Leaderboard）

BFCL 综合评估 LLM 的函数调用能力。评测方式三类：基于 AST 的离线评估、真实执行函数、基于状态的评估。

> 讲义 p.058–059｜BFCL: comprehensive function-calling eval; AST offline, real function execution, state-based evaluation.

典型题目类型：多函数选对（add vs mult）、并行函数（同时算两组）、相关性检测（任务不需要工具时应报错/不调用）。

> 讲义 p.060｜Multiple functions; parallel functions; relevance detection.

### 6.2 ToolBench / ToolLLM

爬取 RapidAPI 上 6000+ 真实 API，编写涉及这些 API 的真实感人类指令，构成大规模工具使用评测。

> 讲义 p.061–062｜ToolBench: 6000+ real APIs from RapidAPI, realistic human instructions.

### 6.3 τ-bench：工具–智能体–用户交互

τ-bench 面向 agent、工具、用户三方交互；**Pass^k**：同一任务跑 k 次、全部通过才记可靠，奖励可靠性与一致性。它覆盖工具使用中的失败模式。

> 讲义 p.063–066｜τ-bench: tool-agent-user interaction; Pass^k rewards reliability and consistency.

### 6.4 工具使用的失败模式

工具使用常见失败：选错工具、参数类型/必填错误、并行调用编排错误、该调用时不调用、不该调用时强行调用、检索到错误 API、幻觉出不存在的工具或参数。

> 讲义 p.067｜Failure modes in tool use.

## 7 练习

> 想单独刷题：[习题册 EXERCISES.md](EXERCISES.md)；答案在本章下一节，点开折叠查看。

### L1 识别

**7.1** 判断："工具运行在 LM 外部，模型生成调用与参数。"
**7.2** 判断："每个新 API 都必须重新微调模型才能用。"
**7.3** 单选：MCP 中工具发现走哪个方法？
A. `tools/call`　B. `tools/list`　C. `tools/exec`　D. `tools/run`

### L2 概念

**7.4** 排序：Toolformer 三步法。
① 执行 API 调用　② 采样候选调用　③ 按损失差过滤调用
**7.5** 配对：评测方式到对应基准。
① AST 离线 / 真实执行 / 状态评估　② 6000+ 真实 API 与指令　③ 工具-用户交互，Pass^k
A. ToolBench　B. τ-bench　C. BFCL
**7.6** 简答：RAT（检索感知训练）为什么同时喂正确与错误检索上下文？

### L3 实现

**7.7** 为一个 `get_weather` 工具写 Function Calling JSON schema（名称、描述、参数、必填），并写出模型一次正确调用与一次相关性拒绝（任务不需要天气工具）的输出。
**7.8** 把一组内部 REST 路由映射成 MCP 工具清单，标注入站鉴权与出站鉴权分别放什么令牌。

### L4 设计

**7.9** 场景：做一个能查订单、改地址、退款的客服工具 agent。请设计：
- 工具清单与 schema 粒度怎么定？
- 哪些调用必须沙箱/二次确认？鉴权怎么分入站/出站？
- 评测怎么覆盖选错工具、参数错误、该拒则拒、并行调用与可靠性（Pass^k）？
- 用哪些指标对比不同模型/接口方案？

评分 rubric（每项 0–2）：工具划分与 schema 合理；安全与鉴权落地；评测覆盖失败模式；指标区分单次正确率与重复可靠性。

## 8 答案与解析（点击展开）

<details>
<summary>第 7.1 题答案</summary>

**对。** 工具是外部程序的函数接口，LM 生成函数调用与参数（p.018）。

</details>

<details>
<summary>第 7.2 题答案</summary>

**错。** 标准化接口（REST/Function Calling/MCP）让模型运行时按 schema 调用，不必每 API 微调；只有 Toolformer/Gorilla 一类训练路线才需要再训练（p.047–048）。

</details>

<details>
<summary>第 7.3 题答案</summary>

**B。** `tools/list` 做发现，`tools/call` 做执行（p.053–054）。

</details>

<details>
<summary>第 7.4 题答案</summary>

**② → ① → ③。** 采样候选 → 执行 → 按损失差过滤（p.025–027）。

</details>

<details>
<summary>第 7.5 题答案</summary>

**①-C，②-A，③-B。**（p.058、p.061、p.063）

</details>

<details>
<summary>第 7.6 题答案</summary>

**参考要点**：同时见到正确与错误检索上下文，模型学会何时采信、何时忽略检索结果，对低质量/无关检索更鲁棒（p.042）。

</details>

<details>
<summary>第 7.7 题答案</summary>

**参考思路**：schema 含 name/description/parameters（city 字符串、必填，单位可选）；正确调用输出工具名 + city 参数；任务与天气无关时不产出调用或返回拒绝（p.050、p.060）。

</details>

<details>
<summary>第 7.8 题答案</summary>

**参考思路**：REST 路由逐条映射为 MCP 工具；入站用 agent 令牌验证调用方身份，出站由 server 持内部令牌访问后端（p.055–056）。

</details>

<details>
<summary>第 7.9 题答案</summary>

**参考要点**：工具按读/写拆分，退款、改地址为高危操作；schema 明确参数与必填；写操作沙箱 + 二次确认；鉴权分入站/出站。评测覆盖选错工具、参数错、相关性拒绝、并行调用、Pass^k 重复可靠；指标含调用正确率、参数合法率、拒绝正确率、重复通过率、误操作率、单均成本。

</details>

## 9 一页速记

```text
为什么工具：算不了（算术/精确逻辑）· 没见过（长尾/截止后/私有）· 够不着（API/数据库）
学会调用：Toolformer 采样→执行→按损失过滤；ToolkenGPT 工具即 token；ToolLLM 16k+ API + 检索器；Gorilla RAT + AST 度量幻觉
接口三代：REST（人读文档）→ Function Calling（JSON schema）→ MCP（host/client/server，tools/list + tools/call）
鉴权：入站验 agent，出站调后端；REST 路由可包成 MCP 工具
评测：BFCL（AST/执行/状态）· ToolBench（6000+ 真实 API）· τ-bench（交互，Pass^k 重复可靠）
失败：选错工具、参数错、该拒未拒、不该拒强拒、幻觉工具/参数
```

自检三问：

1. 这个能力是模型该算的，还是该交给外部工具？
2. 工具契约机器可读吗？模型输出能被 harness 校验分发吗？
3. 我的评测是看一次成功，还是重复 k 次都稳？

## 10 附录：页面与视频时间码

> 下表是本篇用到的讲义页在视频里首次稳定出现的位置。时间码来自 0.5fps 抽帧 + dHash 页面对比，讲者镜头切换会带来几秒误差；完整 68 页（含 11 个未命中页与 25 段无投影时段）见[逐页对照底稿](page_speech.git.md)。 标「课堂未讲」为备用页或收尾未投影；标「未稳定投影」的页讲者讲到相关内容，但画面未稳定停在该页。

| 讲义页 | 主题 | 视频 |
| --- | --- | --- |
| p.015–020 | 为什么工具 / 工具定义 | 19:06–27:14 |
| p.022–031 | Toolformer 三步法与结果 | 31:38–44:50 |
| p.032–035 | ToolkenGPT | 45:53–48:04 |
| p.037–044 | ToolLLM / Gorilla / RAT / AST | 50:52–61:26 |
| p.047–050 | 标准接口 REST / Function Calling | 63:46–68:12 |
| p.051–056 | MCP 架构 / list / call / 鉴权 | 69:18–74:22 |
| p.058–066 | BFCL / ToolBench / τ-bench / Pass^k | 75:34–78:52 |
| p.067 | 失败模式 | 课堂未讲（收尾未投影） |

---

## 出处与素材

- 源讲：Stanford CS329Z *Tool Use*（W04 · lecture04，68 页）
- 讲义 / 视频：`W04-lecture04.pdf`｜视频：`W04-lecture04-Tool Use.mp4`（本地；页面图与 PDF 走离线包与飞书）
- 全页底稿：[68 页逐页对照](page_index.git.md)；本篇是在此之上的精讲。
- 课程位置：承接 L03 RAG，衔接 L05 框架与编排。
- 许可：Stanford CS329Z 非官方中文改编；讲义、视频与页面图版权归 Stanford 及作者，不随仓库分发。
