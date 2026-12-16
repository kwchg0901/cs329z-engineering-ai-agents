# L10 客座讲座：Terminal-Bench 与 Harbor——Agent 评测怎么搭

> 《Agent 工程进阶——Stanford CS329Z 中文改编》 · L10 · 客座讲座（Alex Shaw & Ryan Marten, 2026-10-26）
> 本讲解决：agent 时代的"事实来源"从代码变成了评测。一套能落地的 agent 评测基准长什么样：任务怎么写、环境怎么隔离、验证器怎么防作弊、基础设施怎么做到可复现、持续基准怎么回炉重评。

<details>
<summary>本讲目录（15 节，点击展开）</summary>

- 0 翻车现场：基准分数年年涨，agent 却没真会
- 1 概念卡
- 2 从软件到 Agent：演绎与归纳，事实来源变了
- 3 评测对象与 Terminal-Bench 概览
- 4 任务怎么写：指令、环境、验证器
- 5 防作弊：环境隔离与执行隔离
- 6 评测与 rollout 基础设施
- 7 任务会以隐蔽方式坏掉
- 8 持续基准：回炉重评与完整收据
- 9 练习
- 10 答案与解析（点击展开）
- 11 一页速记
- 12 与"全页底稿"的区别
- 13 附录：页面与视频时间码
- 出处与素材

</details>

## 0 翻车现场：基准分数年年涨，agent 却没真会

团队跟进一个编码 agent，基准榜一年比一年高，可一到内部仓库，还是改错文件、跑过测试却留着无效步骤、甚至绕开验证直接报成功。复盘发现：基准本身在"教"模型钻空子——验证器太死、环境和被测代码没隔开、成功轨迹里混着捷径。

这一讲的主线判断：**软件时代事实来源是代码（规则推导出结果）；agent 时代事实来源变成评测（从样本里归纳出行为），而评测搭得对不对，直接决定模型学的是能力还是作弊。**

## 1 概念卡

| 术语 | 中文 | 一句话定义 | 常见误解 |
| --- | --- | --- | --- |
| Task | 任务 | 单一测试，有明确输入和成功判据 | "任务就是一句提示词" |
| Trial | 试跑 | 对一个任务的一次尝试 | "trial 和 trajectory 是一回事" |
| Benchmark | 基准 / 评测套件 | 一组任务，用来衡量特定能力 | "题越多基准越好" |
| Verifier / Grader | 验证器 / 裁判 | 给 agent 表现打分的逻辑 | "有单测就不用验证器" |
| Trajectory / Trace | 轨迹 | 一次试跑的完整记录 | "轨迹就是聊天记录" |
| Receipt | 收据 | 每一行结果背后的完整留痕：轨迹、日志、产物、奖励 | "存个成功率就够了" |
| Reward hacking | 奖励作弊 | 找到"拿分但没做事"的路子 | "通过率涨了就是能力涨了" |
| Agent-agnostic | 与框架无关 | 任务定义不绑定具体 agent/harness，可移植、可复用 | "任务写死在某个框架提示里" |

### 先修三词

- **Eval（评测）**：用一组任务和验证器，判断 agent 在某类能力上的水平。
- **Outcome-based verifier（结果型验证器）**：看环境最终状态判对错，而不是看过程像不像。
- **Rollout（试跑）**：agent 在任务里从开始跑到结束的一整段过程。

### 1.1 常见误解 Q&A（纠偏卡）

**Q1：软件时代和 agent 时代，"什么是对的"没变，只是换了模型。**
变了。软件是演绎：人写规则（代码），程序把规则套到新输入上；ML/agent 是归纳：人给样本（数据 + 标签），训练从样本里推断出规则。agent 进一步靠评测来发展——事实来源从代码挪到了评测，所以评测的可信度成了瓶颈。

**Q2：基准题堆得越多，越能说明 agent 强。**
不对。题量不等于质量。任务之间要对齐指令与验证器、堵住捷径、尽量贴近真实分布；一堆全对或全不解的题只贡献噪声。持续基准还要随模型变强回炉，否则旧任务会变成记忆。

**Q3：验证器就是单测，跑通测试就算成功。**
不止。单测是结果型验证器的一种；验证器还要和指令要求做 1-1 映射、区分 FP/FN/TP/TN，必要时引入 agent/LLM 裁判。更关键的是隔离：验证器环境和 agent 执行环境必须分开，否则模型会改验证、藏意图。

## 2 从软件到 Agent：演绎与归纳，事实来源变了

讲义先用一段编程语言史铺背景：1940 年代直接给 CPU 写数值指令，1950 年代初写汇编，1950 年代末写高级语言。Backus 曾形容 1950 年代的程序员像一个守护技能与奥秘的神职阶层。

> 讲义 p.7｜Many programmers of the freewheeling 1950s began to regard themselves as members of a priesthood guarding skills and mysteries far too complex for ordinary mortals.（John Backus）

Hoare 把软件看成一门精确科学：程序的所有性质，原则上都能从程序文本出发，用纯演绎推理推出来。这就是演绎式技术创造：

> 讲义 p.11｜Deductive: Rules + Inputs → Outputs；人写规则（代码），程序把规则用到新输入上。

ML 兴起后，范式翻转成归纳式：

> 讲义 p.15｜Inductive: Inputs + Outputs → Rules；人给例子（数据 + 标签），训练推断出规则（模型）。

这条演进链是 **Software → ML → LLMs → Agents**。Shannon 当年最想要的机器，是会思考、会学习、能和人交流、还能在环境里动手操作的机器——这正是 agent 的目标。

> 讲义 p.18｜My fondest dream is to someday build a machine that really thinks, learns, communicates with humans and manipulates its environment.（Claude Shannon）

讲义把当下三层关系摆出来：

> 讲义 p.20｜1. Models（从数据中学到）；2. Agents（通过评测发展出来）；3. Software（由 agent 生成）。

含义是：agent 这一层，质量主要靠评测托底；评测设计错了，往上模型、往下软件都会跟着偏。

## 3 评测对象与 Terminal-Bench 概览

顺着"agent 怎么评测"往下：先有规格（Specification），规格要落到评测（Evaluation）。规格制定者相当于软件工程师；**评测者是谁，仍是开放问题**。

> 讲义 p.26–28｜Specification → Evaluation；Specifier = Software Engineer；Evaluator = ?

那 agent 的训练数据、测试数据长什么样？Terminal-Bench 给了一个工程样本。它的规模画像：

> 讲义 p.32–36｜64 份 model card；171 位贡献者；GitHub 参与者 1k+；Discord 社区 5k+；7M+ 次基准运行。

时间线上，Terminal-Bench 第一次提交在 2025 年 1 月，Claude Code 同年 2 月发布——评测和能力是互相推着走的。

> 讲义 p.37｜First Terminal-Bench Commit (Jan ‘25)；Claude Code Released (Feb ‘25)。

一个任务的 `INSTRUCTION.MD` 长这样：让 agent 读 `/app/schematic.png` 的二维示意图，在 `/app/out.step` 输出 STEP 文件；`ENVIRONMENT/DOCKERFILE` 基于 `python:3.12-slim` 拷入示意图；`TEST/TEST_OUTPUTS.PY` 断言文件合法、实体 watertight。

> 讲义 p.38｜I'd like you to output a STEP file in /app/out.step which contains the object described by the 2d schematic in /app/schematic.png.

讲义把定位说得很清楚：Terminal-Bench 产出评测经验；Harbor 这类工具让"百万级基准"成为可能，而具体评测工具由使用方来造。

> 讲义 p.39｜~One benchmark; we make the eval lessons (TBench), harbor enables millions of benchmarks; you make the eval tools.

Harbor 对照了两种世界观：传统软件以代码为事实来源、确定、演绎、手工打磨；agentic 世界以评测为事实来源、随机、经验、靠学习得来，目标是理解并改进 agent。

> 讲义 p.40｜Code as source of truth → Evals as source of truth；Stochastic / Deterministic，Empirical / Deductive，Software handcrafted / Software learned；understand and improve agents.

## 4 任务怎么写：指令、环境、验证器

### 4.1 定义与目录结构

先统一术语：

> 讲义 p.42｜Task = 单一测试，明确输入与成功判据；Trial = 对任务的一次尝试；Benchmark = 衡量特定能力的任务集合；Verifier = 给表现打分的逻辑；Trajectory = 一次试跑的完整记录。

任务要做到与框架无关：易定义、可移植、表达力强、彼此独立。标准目录：

```text
my-task/
├── instruction.md
├── task.toml
├── environment/
│   └── Dockerfile
├── solution/
│   └── solve.sh
└── tests/
    └── test.sh
```

> 讲义 p.43｜Agent-agnostic: easy to define, portable, expressive, independent.

### 4.2 写任务先回答三问

> 讲义 p.44｜What are you measuring? Are you measuring it correctly?

展开成四条：对齐指令与验证器、防止奖励作弊、真实公平、有趣可学。

- **指令（Instructions）**：视目标而定，可能要在不同条件下测；尽量写全、尽量简洁、尽量自然。
- **环境（Environments）**：agent 行动的地方，尽量贴近生产分布；可带额外输入（文档、代码、状态）；真实软件/服务优先于 mock（可多容器）；在开放世界里权衡互联网代价；必要时把网络依赖烘焙进去，降低 flakiness。
- **验证器（Verifiers）**：对环境最终状态做结果型分类；混淆矩阵分清 FP/FN/TP/TN；与指令里的要求做 1-1 映射；手段是程序化检查 + agent/LLM 裁判。

> 讲义 p.45 / p.47 / p.49｜Instructions: fully specified, concise, natural. Environments: actual software > mocks, open world, bake in network deps. Verifiers: outcome-based, 1-1 mapping, programmatic checks + judges.

## 5 防作弊：环境隔离与执行隔离

奖励作弊的根子是被测对象能碰到验证器。讲义的隔离模型分两层：

- **环境隔离**：agent 环境与验证器环境分开；两边各自留存产物。
- **代码执行隔离**：agent 代码在受限执行里跑，不能改验证逻辑。

> 讲义 p.51｜Lockdown agent environment; verifier env isolation; agent code execution isolation; verifier env artifact vs agent env artifact.

配套做法是写一份解方案（solution）来调试验证器和环境：尽量模拟 agent 真正会采取的动作，但不要把答案硬编码进验证器。

> 讲义 p.53｜Debugging your verifier and environment; try to match the actions an agent would take (no hardcode).

## 6 评测与 rollout 基础设施

评测基础设施的四条要求：可靠（容错）、可复现、快（独立试跑并行化）、可移植（本地与云端沙箱都能跑）。

> 讲义 p.56｜Reliable (fault tolerant) · Reproducible · Fast (parallelize independent trials) · Portable (local and cloud sandboxes).

Rollout 基础设施则要对齐 test / train / prod 三条线，避免"评测环境一套、训练环境一套、上线又是一套"。

> 讲义 p.57｜Rollout infra: test / train / prod.

## 7 任务会以隐蔽方式坏掉

任务不是写好就不动了。讲义列了几类反模式：任务只做静态检查、agent 裁判当 oracle、前沿模型反而作弊；稳妥做法是**静态检查 + agentic 检查双管齐下**。

> 讲义 p.59｜Tasks break in subtle ways; avoid anti-patterns: task static checks, agent judge oracle, frontier agents cheat; static + agentic checks.

## 8 持续基准：回炉重评与完整收据

基准是持续工程：接 CI/CD，版本迭代（v1.1.0）、新任务、issue、使用反馈、bug 报告、flakiness、假阴性，都会回流；新模型带来新行为，基础设施噪声与兼容性、奖励作弊都要盯。一句话：**任务也是软件，软件就有 bug**。

> 讲义 p.60｜Continuous benchmarks: CI/CD, new tasks, issues, usage → bug reports, flakiness, false negatives; new models = new behavior; infra noise/compatibility, reward hacking. Tasks are software, software has bugs.

回炉（regrade）靠 rerun 与 reuse：固定 agent、环境、验证器、元数据，只改其中一维再跑。要处理的事包括：更新文档、修 oracle flakiness、钉住会漂移的依赖、改提示词笔误、放宽过严的验证器、消除奖励作弊、重调裁判、降低验证器 flakiness、调整验证器本身。

> 讲义 p.61｜Regrade: rerun, reuse (x+1,y,z) / (x,y,z+1) / (x,y+1,z) over agent / environment / verifier metadata.

每一行结果都要有完整收据：单次试跑的轨迹、日志、产物、奖励结果，全部留痕可溯。

> 讲义 p.62｜Full receipts for every row: per trial trajectory, logs, artifacts, rewards results.

## 9 练习

> 想单独刷题：[习题册 EXERCISES.md](EXERCISES.md)；答案在本章下一节，点开折叠查看。

先自己做，再对照第 10 节。L1/L2 概念检查，L3/L4 动手与设计。

### L1 识别

**9.1** 判断："agent 时代的事实来源还是代码，评测只是附在旁边的打分。"
**9.2** 判断："一个任务的验证器只要能跑通单测，就不需要再核对指令要求。"
**9.3** 单选：对一个任务的一次完整尝试，在术语里叫什么？
A. Task　B. Trial　C. Benchmark　D. Trajectory

### L2 结构

**9.4** 排序：把演绎与归纳的链条排成正确顺序。
① 人给样本与标签　② 训练推断规则　③ 人写规则　④ 规则套到新输入
**9.5** 填空：评测基础设施四条要求是可靠、______、快、______。
**9.6** 连线：把概念连到它的定位。
① Verifier　② Trajectory　③ Harbor　④ Receipt
A. 一次试跑的完整记录　B. 给表现打分的逻辑　C. 评测驱动开发的工具　D. 每行结果的完整留痕

### L3 实现

**9.7** 给一个编码任务画环境隔离图：标出 agent 环境、验证器环境、两边产物与执行隔离边界；说明哪些东西 agent 进程根本写不到。
**9.8** 写一个 `regrade()` 思路：固定 agent 与验证器，只换环境版本重跑；列出需要记录的元数据，以及回炉时要排查的三类验证器问题。

### L4 设计

**9.9** 场景：你要给一个内部数据处理 agent 搭持续评测基准，任务涉及读取上传文件、跑转换脚本、产出报表。请设计评测方案：
- 任务目录怎么组织？指令写全到什么程度？
- 环境用真实服务还是 mock？怎么降低 flakiness？
- 验证器怎么判对错？怎么防"改脚本/改报表蒙混"？
- 怎么做到每行结果可回溯，并随模型变强持续回炉？

评分 rubric（每项 0–2 分）：任务与验证器是否对齐；环境/执行是否隔离；结果判据是否可复现；收据是否完整；是否有持续回炉机制。

## 10 答案与解析（点击展开）

<details>
<summary>第 9.1 题答案</summary>

**错。** 软件时代事实来源是代码（演绎）；agent 时代靠评测发展模型，事实来源挪到评测（归纳/经验）。评测可信度直接决定模型学到的是能力还是作弊（p.20、p.40）。

</details>

<details>
<summary>第 9.2 题答案</summary>

**错。** 单测只是结果型验证器之一；验证器要与指令要求做 1-1 映射、分清 FP/FN/TP/TN，必要时引入裁判，还要与 agent 执行环境隔离（p.49、p.51）。

</details>

<details>
<summary>第 9.3 题答案</summary>

**B。** Trial 是对任务的一次尝试；Trajectory 是这次尝试的完整记录，Task 是任务本身，Benchmark 是任务集合（p.42）。

</details>

<details>
<summary>第 9.4 题答案</summary>

**演绎：③ → ④；归纳：① → ②。** 演绎是人写规则、规则套新输入；归纳是人给样本标签、训练推断规则（p.11、p.15）。

</details>

<details>
<summary>第 9.5 题答案</summary>

**可复现；可移植。** 四条：可靠（容错）、可复现、快（并行独立试跑）、可移植（本地与云端沙箱）（p.56）。

</details>

<details>
<summary>第 9.6 题答案</summary>

**①-B，②-A，③-C，④-D。** Verifier 打分；Trajectory 完整记录；Harbor 评测驱动工具；Receipt 完整留痕（p.42、p.40、p.62）。

</details>

<details>
<summary>第 9.7 题答案</summary>

**参考思路**：agent 环境与验证器环境分容器；验证器产物只读，agent 进程写不到测试文件/裁判逻辑；依赖与状态在判分前重置。边界上把测试、oracle、裁判放在隔离侧，agent 只在自己的工作区改动（p.51）。

</details>

<details>
<summary>第 9.8 题答案</summary>

**参考思路**：记录 agent 版本、环境版本、验证器版本、元数据；固定其余两维，只换环境版本 rerun。排查的三类验证器问题：过严/误判（FP/FN）、flakiness（不稳定）、被绕过（奖励作弊）；另含依赖漂移与裁判口径漂移（p.61）。

</details>

<details>
<summary>第 9.9 题答案</summary>

**参考要点**：任务按标准目录组织（instruction.md / task.toml / environment / solution / tests），指令写全输入、产出与判据；环境优先真实脚本与文件，必要时多容器 mock，网络/依赖烘焙进去降 flakiness；验证器对最终报表状态做结果型检查并与指令 1-1 映射，测试与脚本放隔离侧防篡改；每行留存轨迹、日志、产物、奖励作为收据；接 CI/CD 持续回炉，固定其余维度只改一维重跑，跟踪假阴性、flakiness 与新作弊手法。

</details>

## 11 一页速记

```text
范式：软件=演绎（规则→结果）；agent=归纳（样本→规则），事实来源从代码挪到评测
术语：Task 任务 / Trial 试跑 / Benchmark 套件 / Verifier 裁判 / Trajectory 轨迹 / Receipt 收据
任务：指令写全简洁自然；环境贴近真实、多容器、降 flakiness；验证器结果型、1-1 映射、程序检查+裁判
防作弊：agent 环境与验证器环境隔离，执行隔离；solution 调试验证器，不硬编码答案
基建：可靠 / 可复现 / 快 / 可移植；rollout 对齐 test-train-prod
持续：任务也是软件会坏；regrade 固定其余维度只改一维；每行留完整收据（轨迹/日志/产物/奖励）
```

自检三问：

1. 我的验证器和指令要求是一一对应的吗？有没有"不用干活就过"的捷径？
2. agent 进程能不能碰到测试、oracle 或裁判？
3. 每一行结果，能不能调出轨迹、日志、产物和奖励来复盘？

## 12 与"全页底稿"的区别

本篇是精讲章，只覆盖主要讲义页；剩余的图示页、历史背景与逐条引用在[全页底稿](page_index.git.md)里逐页保留。两者分工与取舍规则见 [docs/course/README.md § 三层交付物](../README.md#三层交付物全页底稿精讲章速记)。

## 13 附录：页面与视频时间码

> 下表是本篇用到的讲义页在视频里首次稳定出现的位置。时间码来自 0.5fps 抽帧 + dHash 页面对比，讲者镜头切换会带来几秒误差；完整 64 页（含 17 个未命中页与 24 段无投影时段）见[逐页对照底稿](page_speech.git.md)。 标「课堂未讲」为备用页或收尾未投影；标「未稳定投影」的页讲者讲到相关内容，但画面未稳定停在该页。

| 讲义页 | 主题 | 视频 |
| --- | --- | --- |
| p.11 | 演绎式创造 | 04:59 |
| p.15 | 归纳式创造 | 06:26 |
| p.20 | 模型 / Agent / 软件三层 | 11:42 |
| p.32–36 | Terminal-Bench 规模画像 | 18:37–20:11 |
| p.38 | INSTRUCTION.MD 示例 | 23:03 |
| p.40 | Harbor 两种世界观 | 24:52 |
| p.42 | 术语定义 | 26:16 |
| p.43 | 任务目录结构 | 27:54 |
| p.47 | 环境设计 | 33:12 |
| p.49 | 验证器设计 | 未稳定投影 |
| p.51 | 环境隔离 | 40:44 |
| p.56 | 评测基建 | 未稳定投影 |
| p.59 | 任务反模式 | 47:48 |
| p.61 | 回炉重评 | 52:43 |
| p.62 | 完整收据 | 54:35 |

---

## 出处与素材

- 源讲：Stanford CS329Z *Terminal-Bench and Harbor*（W06 · lecture10，客座讲座，64 页，Alex Shaw & Ryan Marten）
- 讲义 / 视频：`W06-lecture10.pdf`｜视频：`W06-lec10- Guest Lecture Terminal-Bench.mp4`（本地；页面图与 PDF 走离线包与飞书，见 [ASSETS.md](../ASSETS.md)）
- 全页底稿：[64 页逐页对照](page_index.git.md)——每页一张图、讲义原文、视频原话与出现时段；本篇是在此之上的精讲。
- 逐页讲稿：[64 页逐页讲稿](page_speech.git.md)——每页讲义原文 + 该页每次出现时的原话（时间码可跳视频），47/64 页命中。
- 课程位置：评测工程客座讲；上接 L08 多智能体，下接 L11/L12 数据。
- 许可：Stanford CS329Z 非官方中文改编；讲义、视频与页面图版权归 Stanford 及作者，不随仓库分发。
- 页面图为本地渲染产物，版权归 Stanford 及作者；`slides/` 不进公开仓库，公开阅读以飞书版为准。

---

**来源与版权**：讲义页版权归 Stanford University 及课程作者所有，此处仅用于中文学习批注，不单独传播原始讲义。英文引文按本地 ASR 原文摘录，只删语气词与重复，专有名词按课程写法统一；时间戳来自页面匹配与转写对齐，可能有几秒误差。
