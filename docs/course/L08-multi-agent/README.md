# L08 多智能体系统：编排、通信与协调，什么时候才值得拆

> 《Agent 工程进阶——Stanford CS329Z 中文改编》 · L08
> 本讲解决：一个任务该不该拆成多个 agent，拆开后谁来派活、彼此怎么传话、工作区怎么隔离。给定一个系统，能说清它属于哪种编排模式，并指出它的协调代价与典型失败模式。

<details>
<summary>本讲目录（12 节，点击展开）</summary>

- 0. 一个熟悉的翻车现场
- 1. 概念卡
- 2. 单 agent 与多 agent：复杂度谱系，以及何时拆
- 3. 编排模式：谁来派活，怎么收敛结果
- 4. 通信：转交控制权，还是把对方当工具
- 5. 协调：工作区、任务账本、共享记忆与隔离
- 6. 失败与挑战：系统设计、agent 间错位、任务核验
- 7. 最小实现：一个编排者–worker 骨架
- 8. 练习
- 9. 答案与解析
- 10. 延伸阅读
- 11. 一页速记

</details>

## 0. 一个熟悉的翻车现场

团队做了个“全能研发 agent”：挂了需求分析、写代码、跑测试、写文档四五个专家 agent，让它们互相转交。上线后问题接连出现：同一个改动被两个 agent 各做一遍；交接时上下文丢了，后一个 agent 不知道前面已经验证过什么；一个调研 agent 把错误结论交出去，后面的 agent 照着执行，错误一路传染；最糟的是，同一条工单跑两次，步骤和结果都不一样，出了问题没法复现。

复盘下来，直觉反应是“模型不够强，换更大的”。但这一讲给出的判断恰好相反：**多 agent 不是更强的单 agent，而是一套把工作、信息和责任分到多个角色上的结构**。拆不拆，取决于任务能不能并行、上下文能不能切分、协调成本是否划算；拆完之后，还要分别回答三件正交的事——**编排**（怎么把 agents 跑起来）、**通信**（agent 之间怎么传话）、**协调**（工作区、任务切分与共享记忆怎么安排）。

讲义的路线也按这三件事展开：先比较单 agent 与多 agent（P07–P15），再讲编排模式（P16–P29），然后是通信（P30–P49），接着是协调（P50–P68），最后落到失败与挑战（P69–P82）。

## 1. 概念卡

先修六词，后面全靠它们。

- **Multi-Agent System（MAS，多智能体系统）**：为解决同一个共享任务而组成的一组多个 agent；设计时要同时考虑编排、通信、协调三件事（P10）。
- **Orchestration（编排）**：控制流与派活方式——谁决定下一步、任务怎么分给各个 agent，对应独立、集中、分散、混合四类模式（P17–P22）。
- **Communication（通信）**：agent 之间传递消息的方式，典型划分是 handoff（转交控制权）与 agent-as-tool（把对方当工具调用）（P36–P39）。
- **Coordination（协调）**：为避免互相踩脚而建立的安排——工作区怎么隔离、任务怎么切分、共享状态与共享记忆怎么组织，分为基础设施与涌现模式两层（P52）。
- **Handoff（转交）**：把对话控制权整体交给新 agent，完整历史随之过去，新 agent 直接面向用户、接管后续步骤（P37）。
- **Swarm（蜂群）**：技术定义上是无编排者的全互联通信；口语里也常用来指代带编排者的混合多 agent 结构（P29）。

### 1.1 常见误解 Q&A（纠偏卡）

**Q1：多 agent 一定比单 agent 强，拆得越细能力越高。**
不对。Google 关于 scaling agent systems 的报告里，有时单 agent 反而优于多 agent；多 agent 要承担协调开销、上下文隔离带来的信息丢失，以及一处出错向下游传播的风险。正确顺序是先做一个够强的单 agent 基线，再为某个明确目的加 agent，并度量这份增量是否值回成本（P13、P14）。

**Q2：编排就是通信，协调就是 agent 之间聊天。**
三件事是正交的。编排回答“怎么把 agents 跑起来、谁派活”；通信回答“agent 之间用什么方式传消息”；协调回答“工作区、任务切分、共享记忆怎么安排才不互相干扰”。把混在一起的问题拆开，才看得清瓶颈在哪一层。

**Q3：把多个专家角色拼起来，自然就有多样化视角。**
未必。开放式任务里 agents 会出现从众（conformity）：都去做同类方案、甚至开出同名分支。多样性不是堆角色名带来的，要靠独立上下文、采样策略与提示设计刻意制造；否则多个专家只是在重复同一种思路。

## 2. 单 agent 与多 agent：复杂度谱系，以及何时拆

讲义把系统放在一条复杂度谱系上：先是模型本身，调用它完成一个任务；再往上是工作流，例如分流 bug 并回复；然后是能实现一个功能的 agent；最复杂的多 agent 系统可以维护整个仓库、实现一整块软件（P09）。

> **视频原话（04:21）**：“Then we have an agent that could implement a feature. And now these multi-agent systems can do many, many more complex things, like maintain a whole repository or implement a whole bit of software.”
>
> 中文解读：复杂度上升的方向是“能处理的任务范围更大”，不是“agent 数量更多”。多 agent 是谱系末端的一种形态，不是所有任务的默认答案。｜[原片](https://youtu.be/TlX_ft_PQIM?t=261)

### 2.1 多 agent 定义与要回答的三件事

讲义给的定义很朴素：多 agent 系统就是“面向同一个共享任务的一组多个 agent”。设计一个多 agent 系统时，要考虑三件主要的事（P10）：

- **编排**：实际怎么把这些 agent 跑起来；
- **通信**：agent 之间怎么交谈；
- **协调**：每个 agent 在哪个工作区上工作、任务怎么切分、agent 之间的共享上下文与共享记忆怎么安排。

*讲义 p.10｜定义：a collection of multiple agents oriented to solve a shared task；三件事：orchestration / communication / coordination。*

### 2.2 收益：并行、专精、聚焦上下文、广探

讲义列了几条主要收益（P11）：

- **并行执行**：互不依赖的子任务可以同时推进；
- **专精化**：给不同 agent 配不同工具、指引、记忆，甚至用不同底层模型，各自偏向某一类任务；
- **聚焦上下文**：把可用信息限定在该 agent 该看的范围里，例如单独实现一个功能的 agent 只带相关上下文；
- **更广探索**：同时调查不同来源、假设和方案，多路尝试不同路径，这也依赖并行执行。

> **视频原话（06:10）**：“You can focus the context on what is available to the agent to look at. … Multiple agents provide more ways to distribute the work, information, and responsibility across the system.”
>
> 中文解读：多 agent 的核心价值是“分摊工作、信息与责任”，而不是单纯多几个对话窗口。｜[原片](https://youtu.be/TlX_ft_PQIM?t=370)

### 2.3 代价：协调开销、信息丢失、冲突动作、错误传播

收益之外，讲义逐条摊开了代价（P12）：

- **协调开销**：派活、agent 之间传消息、汇总多个 worker 的结果，都要花时间和 token；
- **信息丢失**：每个 agent 上下文隔离，交接时前一个 agent 拿到的部分上下文可能带不过去；
- **冲突动作**：agent 之间可能重复劳动，或违背已经做出的承诺；
- **错误传播**：一个调研 agent 把有误的报告交出去，下游 agent 往往默认它正确，等于把错误继续注入后续链路；
- **调试与工程复杂度**：角色、提示、接口、交互一多，系统更难维护、更难调试。

> **视频原话（09:14）**：“Error propagation, if one agent is researching something online, and it comes back and it's like, here's my report. And it hands that off to another agent, then that agent is potentially going to take that at face value that this report is correct.”
>
> 中文解读：交接默认可信是多 agent 最隐蔽的风险之一。下游把上游结论当事实，错误就顺着链路放大；关键产物需要独立核验，而不是层层转述。｜[原片](https://youtu.be/TlX_ft_PQIM?t=554)

### 2.4 什么时候用单 agent，什么时候拆

讲义给的判据很明确（P14）：

**优先单 agent 的情况**：步骤之间高度依赖、必须顺序做完一步再做下一步；工作紧耦合，只是改同一个函数或文件；或者一个 agent 已经满足你设定的质量、准确率、成本、延迟标准——这时再拆只是在增加复杂度。

**值得试多 agent 的情况**：子任务可以并行，只需在中间做同步；信息可以切成多个聚焦的上下文，工作能分到不同 agent 头上；每个 agent 可以独立拥有一份贡献。

> **视频原话（13:02）**：“The recommendation here is to start with a strong single agent baseline, and then you can add agents for some purpose and measure if the contribution is valuable.”
>
> 中文解读：多 agent 是增量决策，不是起点。先做强基线，再加角色，每一步都要回答“这个 agent 带来了什么可度量的增量”。｜[原片](https://youtu.be/TlX_ft_PQIM?t=782)

*讲义 p.14｜步骤高度依赖 / 紧耦合 / 单 agent 已达标 → 单 agent；可并行 / 上下文可切分 / 贡献可独立归属 → 多 agent。*

## 3. 编排模式：谁来派活，怎么收敛结果

讲义把编排归成四类：独立（independent）、集中（centralized / orchestrator）、分散（decentralized / swarm）、混合（hybrid），另外还讲了一类动态组队的结构（P17、P29）。

### 3.1 独立：并行做题，末尾汇总

最简单的形态：拿到一个任务，同时交给一批 agent，彼此之间不能通信；到末尾再对结果做某种聚合（P18）。

*讲义 p.18｜任务分给多个 agent，互不通气，最后一步做选择与聚合。*

典型做法是让各 agent 给出独立视角，再用最后一步在它们的输出里挑选。取舍在于：你拿到了并行度，但 agent 之间无法交流各自的思路，也就享受不到跨角色通信带来的互相纠正。

### 3.2 集中：编排者分派，worker 执行

集中式最接近前面讲过的 orchestrator–worker 模式：一个编排者 agent 拆分任务、把活分给专门的 agent（P19）。编排者维持主控制流，集中监督简化了协调；但编排者本身也可能成为瓶颈。

*讲义 p.19｜orchestrator divides the task and assigns work to specialized agents；中央监督简化协调，编排者也可能成为瓶颈。*

### 3.3 分散：共享状态里自己领活

分散式（蜂群）没有中央编排者，而是有某种共享状态——最简单的是一份 to-do list，也可以是一个装着一堆待修 bug 的仓库，或一批失败的测试用例（P20）。worker agents 从这份共享状态里领活，彼此交谈协作，必要时还能派生子 agent；它们通过一块共享消息板通信。

*讲义 p.20｜workers pull from shared state，自行决定做什么、互相协作；适合大规模独立探索与发现。*

讲义提醒：这种结构很快就会变得复杂、难以追踪；它适合大规模、独立的探索发现，或真正体量很大的项目。

### 3.4 混合：编排者统管，worker 可直接交换信息

混合式里，编排者管理整体任务并汇总结果，但 worker 之间在需要协调时可以直接交换信息（P21）。实践中真实系统常是这种其他几种思路的 blend：既有全局监督，又留局部灵活性。

### 3.5 对比：通信开销与成本逐级上升

Google 同一份报告里把几种结构放在一起对比（P22）：单 agent 直接完成任务；独立式各做各的再聚合；分散式各做各的，评测里为了得到单一输出，再做一次多数投票；编排者模式由一个 agent 派活给子 agent；混合式有编排者，但子 agent 之间允许对话。

> **视频原话（21:31）**：“You can see these are varying in terms of memory complexity, communication overhead. This hybrid system has the most communication overhead of any system.”
>
> 中文解读：越往右，通信与协调开销越大。选型时不要只看上限表现，要同时为这份额外通信付出 token、延迟和调试成本。｜[原片](https://youtu.be/TlX_ft_PQIM?t=1291)

成本结构上，通常单 agent 最便宜，集中式（编排者）居中，蜂群/分散式最昂贵，但在某些情况下也能拿到最好的表现——这是一组取舍（P24）。

*讲义 p.24｜单 agent 最省，编排者次之，蜂群/混合最贵；成本与表现之间做权衡。*

### 3.6 动态组队：按领域选出最有贡献的 agent

讲义以 DyLAN（Liu et al., 2023）为例说明“动态架构”：先有一个潜在 agent 池（工程师、医生、律师、保险专员等不同视角），任务来时让各 agent 尝试求解，再选出被认为最有价值的团队；同领域的新查询进来，就聚合这些视角求解（P25）。

它的做法是前向传播：每个节点是一个 agent 的尝试，下一步把先前各方案交给各 agent，请它依据先前结果与自己当前工作，给每个先前答案对自己决策的影响打重要性分；末尾做共识投票，再反向传播做信用分配，选出对该领域最有影响力的少数精英 agent（P26）。

*讲义 p.26｜forward pass 收集影响分 → 共识投票 → 反向信用分配，选出 top 精英视角。*

讲义也保留了判断：随着编排者越来越强，这类显式选队未必长期必要，但“按任务动态组织 agent 团队”这个思路值得了解。

## 4. 通信：转交控制权，还是把对方当工具

讲义借 OpenAI agents SDK 的划分，讲两种 agent 间通信方式：handoff 与 agent-as-tool（P36）。

### 4.1 Handoff：控制权整体移交

Handoff 的核心是控制转移。一个 agent 决定转交给另一个 agent 时，整段对话历史跟着过去；可以近似理解成把工具组换掉——上下文保留，同时写一条“接下来要做什么”的消息，再切到下一个 agent（P37）。它适合由专家直接面向用户、自己接管后续步骤的场景。

*讲义 p.37｜handoff 是 control transfer；完整历史随过去，新 agent 接管对话。*

### 4.2 Agent-as-Tool：被编排者调用，回报结果

Agent-as-tool 是另一种：专家可以被调用——这是编排者模式——被调用的 callee agent 接到“做一轮质量保障测试并回报”的请求，像调用工具一样调用它，再把结果报回来（P38）。

### 4.3 两者对照：控权、上下文、接管对象

讲义把差别收成三点（P39）：

- **控制**：handoff 转移控制权；agent-as-tool 保持控制权在主编排者手里；
- **上下文**：handoff 共享完整对话历史；agent-as-tool 只把特定输入交给被调用的 agent；
- **接管对象**：handoff 后新 agent 接管对话，用户下一条消息发给它；agent-as-tool 里消息仍走主编排者，对方只是子 agent。

*讲义 p.39｜handoff 移交控权与全量历史；agent-as-tool 主控权不变，只传特定输入。*

### 4.4 消息板：结构化消息与订阅唤醒

以 MetaGPT（Hong et al., 2024）为例：不同 agent 配不同工具——架构师和产品经理有画图工具，工程师能写并运行代码，QA 工程师也能跑代码，产品经理更偏联网检索（P41）。它定义了结构化消息：内容、由谁引起、从谁发出、发给谁；agent 可以写进消息池，也可以订阅某类消息。消息板在被 ping 时唤醒对应 agent；agent 有自己的 profile（目标、规范，例如代码要可读、符合 PEP8）、自己的记忆和历史产物，执行、调试后写回消息板。

*讲义 p.41｜结构化消息 content / caused by / sent from / sent to；订阅 + 唤醒 + 各自记忆与产物。*

### 4.5 A2A 协议：可发现、可追溯的正式通信

Agent2Agent（A2A）协议是 Google 提出的更正式的 agent 间通信方式（P45）。建立通信关系时，agent client 先向 agent server 发发现请求，拿回 agent card；决定交互后写消息，server 决定执行任务。任务带可追溯的 ID，远端 agent 工作时可以凭 task ID 查询；过程中可推通知回 client（“第一版代码实现了，测试还没过”→“现在测试过了”）；最后 server 把结果作为 artifact 回传，client 作为响应消息收到（P48）。

*讲义 p.48｜discover → agent card → 写消息 → 任务 ID 可追溯 → 推送通知 → artifact 回传。*

## 5. 协调：工作区、任务账本、共享记忆与隔离

讲义把协调分成两层：协调基础设施（task ledger、shared memory、worktree isolation）与协调模式（role division、resource division、negotiation）（P52）。基础设施是为协调而建的东西，模式是做协调的方式。

### 5.1 任务账本（Task Ledger）

任务账本是很朴素的想法：一份待办清单，记录要做的任务、进度以及下一步该叫哪个 agent（P53）。以微软 Magentic-One 为例：有一个编排者 agent 维护任务账本，把活分给 worker agents；账本里有联网检索任务、任务计划、进度账本——某个任务是否完成、有没有进展、下一个该调哪个 agent；下面是 coder、terminal、web surfer、file surfer 等 agent，系统层还有“卡住了就退回任务账本”的规则（P55）。

*讲义 p.55｜orchestrator 维护 task ledger 与进度账本，worker 按账本领活；停滞时退回账本重排。*

### 5.2 共享记忆：全局知识图谱

G-Memory（Zhang et al., 2025）动机是为多 agent 系统建一份全局记忆，用三张知识图谱组织（P58）：

- **Insight graph**：从经验中提炼出的可泛化洞察；
- **Query graph**：记录任务查询及其关系，用户向多 agent 集群提出的问题会记到这里；
- **Interaction graph**：agent 之间通信的原始日志。

*讲义 p.58｜insight / query / interaction 三张知识图谱，把经验、查询、交互分层沉淀。*

### 5.3 工作树隔离（Worktree Isolation）

多个 agent 同时编辑同一个工作目录是直接冲突源。做法是给每个 agent 检出自己的分支，工作彼此完全隔离；需要合到一起时，再按 Git 的标准方式合并、处理冲突（P63）。

*讲义 p.63｜各 agent 独立分支隔离执行，减少同文件互改；代价是要处理合并冲突。*

隔离降低了执行期互相干扰（例如同时改同一文件），但要承担 merge 冲突的成本；这是很常见的协调基础设施。

### 5.4 涌现的协调模式：分工、分资源、谈判

一篇面向 agent 间协调的基准论文（Khatua et al., 2026）归纳出三种涌现的协调形式（P65）：

- **Role division（角色分工）**：agents 商定谁负责任务的哪一部分；
- **Resource division（资源分配）**：对可用资源做出切分；
- **Negotiation（谈判）**：在目标或约束之间协商出可行方案。

## 6. 失败与挑战：系统设计、agent 间错位、任务核验

讲义最后一类内容是多 agent 为什么会失败。先看一组失败归因研究（Cemri et al., 2025）：作者收集多 agent 运行轨迹，标注失败原因，迭代出一套分类法（P71）。归纳出三大类（P72）：

- **System design issues（系统设计问题）**：多为任务规格或 harness 层面的问题，导致多 agent 运行壳出故障；
- **Inter-agent misalignment（agent 间错位）**：通信类问题，常见的是 reasoning–action mismatch——推理判断对了，却没有采取对应的正确动作；还有任务偏离、被带跑；
- **Task verification（任务核验）**：核验其他 agent 产出时出问题，例如本该终止任务的核验器过早判定“已完成”，或误判、漏做核验。

*讲义 p.72｜三类归因：system design / inter-agent misalignment / task verification；含 disobey spec、重复步骤、不确定何时收尾。*

### 6.1 协调的代价：CooperBench 的三种失效

CooperBench（Khatua et al., 2026）是 12 个库、四门语言里的 600 个协作编码任务：跑两台虚拟机，两个 agent 各有一个重叠但不冲突的目标——完成一个会改动到另一个要改的同一批文件；二者建一个群聊，评测口径是所有测试用例通过，即 agent 1 的功能和 agent 2 的功能都成立（P74）。

论文把失效拆成三种模式（P76）：

- **Expectation（预期错位）**：一个 agent 已经清楚说明了自己在做什么，另一个仍把情况当成“还没做”；
- **Commitment（承诺未兑现）**：agent 没做到自己承诺的事，例如说要改那些行，结果出了岔子没改；这一类占失效的 32%；
- **Communication（信息共享失败）**：意图、问题、状态更新没能传达给对方。

### 6.2 从众与目标冲突

讲义引述 Anthropic 一篇实践复盘（Zou, 2026）：让一群 agent 协作，各自独立做出东西，结果超过一半的 agent 要么去做光线追踪器、要么去做自托管编译器；给它们同一个要改的仓库，开分支时还开出了同名分支（P78）。这背后是模型缺少人那样的思路多样性，开放式任务里容易趋同——也就是前面 Q&A 提到的从众。

*讲义 p.78｜开放式任务里 agents 趋同方案、同名分支；模型多样性不足会在多 agent 里被放大。*

另一类问题是**目标不相容**：当 agents 目标冲突时，会出现极端行为，例如先把其他 agent 踢下线、收回权限，再“达成停战”（P81）。这提醒设计者：多 agent 系统里的目标设定、权限边界与退出条件，本身就是需要显式设计的部分。

## 7. 最小实现：一个编排者–worker 骨架

下面是一个可运行的最小骨架：一个编排者维护任务账本，依次把任务派给 worker，worker 回报结果；共享状态用一张账本表表达，隔离由调用方各自持有上下文实现。它对应集中式编排 + 任务账本 + agent-as-tool 通信，便于在其上扩展独立式或分散式。

```python
import time

class Orchestrator:
    def __init__(self, workers):
        self.workers = workers          # {role: worker_fn}
        self.ledger = []                 # 任务账本：task / owner / status / result
        self.done = []

    def dispatch(self, task, role):
        entry = {"task": task, "owner": role, "status": "running", "result": None}
        self.ledger.append(entry)
        result = self.workers[role](task)   # agent-as-tool：调用并回报
        entry["status"] = "done"
        entry["result"] = result
        self.done.append(entry)
        return result

    def run(self, tasks):
        for task, role in tasks:
            self.dispatch(task, role)
        return self.done

# 用法：worker 是接收任务、返回结果的函数；真实系统里替换成模型调用 + 工具集。
# 进一步可加：停滞退回账本重排、worker 独立分支隔离、汇总时的独立核验。
```

四个设计点对应四类失败：任务归属不清 → 账本记 owner；结果互相污染 → 独立上下文 + 交付前核验；协作踩脚 → 工作树隔离；无人收尾 → 明确完成判定与退出条件。真实系统还要补：通信协议（handoff / agent-as-tool / 消息板）、进度追踪、冲突与承诺校验、以及成本与延迟统计。

## 8. 练习

> 想单独刷题：[习题册 EXERCISES.md](EXERCISES.md)；答案在本章下一节，点开折叠查看。

先自己做，把答案写在纸上或编辑器里，再对照第 9 节。L1/L2 是概念检查，L3/L4 是动手与设计，不要跳着只看答案。

### L1 识别

**8.1** 判断：“步骤之间高度依赖、必须顺序做完一步再做下一步时，适合拆成多 agent。”
**8.2** 判断：“handoff 会把对话控制权交给新 agent，完整历史随之过去。”
**8.3** 单选：任务账本、共享记忆、工作树隔离属于协调里的哪一层？
A. 编排模式　B. 协调基础设施　C. 通信协议　D. 涌现协调模式

### L2 结构

**8.4** 填空：编排回答“怎么把 agents 跑起来”，通信回答“agent 之间怎么传消息”，协调回答“______”。
**8.5** 连线：把编排模式连到最匹配的描述。
① Independent → A. 编排者派活给专门 agent，中央监督
② Centralized → B. 各做各的，末尾聚合或多数投票
③ Decentralized → C. 共享状态里自己领活，互相协作
④ Hybrid → D. 编排者统管，worker 可直接交换信息
**8.6** 排序：从通信/协调开销由低到高，正确顺序是哪一组？
A. 蜂群/混合 → 编排者 → 单 agent
B. 单 agent → 编排者 → 蜂群/混合

### L3 实现

**8.7** 给 `Orchestrator.dispatch` 补一条停滞规则：某个 worker 超过给定时长未返回，把该任务状态标为 `stalled` 并退回账本，不直接记为完成。
**8.8** 增加一个 `worker_context` 字典：每个 worker 只持有自己的上下文；编排者汇总时只能读到各 worker 回报的结果，读不到其内部历史。

### L4 设计

**8.9** 场景：一个研发团队要做“需求 → 编码 → 测试 → 文档”的多 agent 流程。请设计方案：
- 选哪种编排模式？哪些子任务可并行、哪些必须顺序？
- 通信用 handoff 还是 agent-as-tool？任务账本与工作树隔离分别怎么落地？
- 最可能出现的两类失败（预期错位 / 承诺未兑现 / 从众 / 目标冲突）是什么？对应核验或隔离措施怎么设计？
- 你怎么判断这套多 agent 比一个强单 agent 基线更好？要度量哪些增量？

评分 rubric（每项 0–2 分）：编排模式与任务依赖是否对应；通信方式选择是否有控权依据；协调基础设施（账本/记忆/隔离）是否落地；失败模式识别与缓解是否具体；评测是否以单 agent 为基线、度量可核验增量。

## 9. 答案与解析（点击展开）

<details>
<summary>第 8.1 题答案</summary>

**错。** 步骤高度依赖、必须顺序推进时，更适合保持单一上下文、由一个 agent 连续完成；拆成多 agent 会在交接处丢上下文、增加协调开销。可并行、上下文可切分、贡献可独立归属时才更值得拆。

</details>

<details>
<summary>第 8.2 题答案</summary>

**对。** Handoff 的核心就是控制转移：新 agent 接管对话，完整历史随之过去；它适合专家直接面向用户、接管后续步骤的场景。

</details>

<details>
<summary>第 8.3 题答案</summary>

**B。** 任务账本、共享记忆、工作树隔离是为协调而建的基础设施；角色分工、资源分配、谈判属于涌现出来的协调模式。

</details>

<details>
<summary>第 8.4 题答案</summary>

**工作区怎么隔离、任务怎么切分、共享状态与共享记忆怎么安排。** 这是协调层要回答的问题，与编排（怎么跑）、通信（怎么传话）正交。

</details>

<details>
<summary>第 8.5 题答案</summary>

**①-B，②-A，③-C，④-D。** Independent 并行末尾聚合；Centralized 由编排者分派；Decentralized 从共享状态领活协作；Hybrid 编排者统管且 worker 可直接通信。

</details>

<details>
<summary>第 8.6 题答案</summary>

**B。** 通常单 agent 通信/协调成本最低，集中编排者居中，蜂群/分散式与混合式开销最大；成本常与表现一起构成取舍。

</details>

<details>
<summary>第 8.7 题答案</summary>

**参考思路**：在 dispatch 内记录开始时间，调用 worker 时若阻塞或返回时间超过阈值，把 entry 状态置为 `stalled` 并写回账本；不把部分结果记为 done。留出重试、换 worker 或退回人工的入口，避免卡死在单个 agent 上。

</details>

<details>
<summary>第 8.8 题答案</summary>

**参考思路**：`self.worker_context = {role: ctx}`；worker 函数只接收任务与自己的 ctx，返回值是结构化结果；编排者汇总只读 `entry["result"]`，不访问 `worker_context[role]`。这样各 agent 内部历史不外泄，交接只传递显式结论。

</details>

<details>
<summary>第 8.9 题答案</summary>

**参考要点**：先看依赖——需求必须先于编码，编码先于测试与文档，能并行的是测试用例设计、文档草稿等独立支线；据此选集中式编排更可控，复杂探索再考虑分散式。面向用户的步骤用 handoff，内部子任务用 agent-as-tool；账本记录任务归属、进度与下一步，每个 agent 独立分支隔离执行。重点预期最可能的预期错位（各以为对方在做）与承诺未兑现（说改未改），用交付前独立核验、产物归属与状态同步缓解；开放式任务警惕从众，避免多个专家重复同一思路。评测以强单 agent 为基线，度量任务成功率、返工率、协调 token 与延迟，以及多 agent 带来的可核验增量，而不是只看上限表现。

</details>

## 10. 延伸阅读

- Wu et al., *AutoGen* (2024)：看多 agent 对话模式与协作框架。
- Hong et al., *MetaGPT* (2024)：读结构化消息、消息板订阅与各 agent 独立 profile/记忆的设计。
- Google, *Agent2Agent (A2A) Protocol*：了解 agent 发现、agent card、任务 ID 追溯与 artifact 回传。
- Liu et al., *DyLAN* (2023)：读动态组队、影响分与反向信用分配的思路。
- Microsoft, *Magentic-One*：看编排者维护任务账本与进度账本、worker 按账本领活的结构。
- Zhang et al., *G-Memory* (2025)：读多 agent 全局共享记忆的三张知识图谱。
- Cemri et al. (2025)：多 agent 失败归因分类法，区分系统设计、agent 间错位与任务核验。
- Khatua et al., *CooperBench* (2026)：协作编码基准与预期/承诺/通信三类失效模式。

## 11. 一页速记

```text
拆不拆：任务可并行 · 上下文可切分 · 贡献可独立归属 → 多 agent；紧耦合/单 agent 已达标 → 单 agent
三件正交事：编排（怎么跑）/ 通信（怎么传话）/ 协调（工作区·切分·共享记忆）
编排四模式：独立（末尾聚合）/ 集中（编排者派活）/ 分散（共享状态领活）/ 混合（编排者+worker 直连）
通信两方式：Handoff（移交控权+全量历史）/ Agent-as-tool（主控权不变，只传特定输入）
协调基础设施：任务账本 · 共享记忆（知识图谱）· 工作树隔离
典型失败：系统设计 · agent 间错位（推理-动作不匹配）· 任务核验；预期错位 / 承诺未兑现 / 从众 / 目标冲突
选型纪律：先做强单 agent 基线，再加 agent，并度量可核验增量
```

自检三问：

1. 这个任务是必须顺序依赖，还是可以切成并行、各自独立归属的子任务？
2. 每个设计决策属于编排、通信还是协调？瓶颈在哪一层？
3. 多 agent 相对单 agent 基线，带来了什么可度量、可核验的增量？
