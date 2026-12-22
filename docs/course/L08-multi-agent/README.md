# L08 多智能体系统：编排、通信与协调，什么时候才值得拆

> 《Agent（智能体）工程进阶——Stanford CS329Z 中文改编》 · L08
> 本讲解决：一个任务该不该拆成多个 agent，拆开后谁来派活、彼此怎么传话、工作区怎么隔离。给定一个系统，能说清它属于哪种编排模式，并指出它的协调代价与典型失败模式。
>
> 页面图位置以 `> 🖼 页面图：slides/pNNN.png` 标注；仓库不放图片，图文版见本地 `README.images.md` 与飞书图文版。

<details>
<summary>本讲目录（14 节 + 出处，点击展开）</summary>

- 0. 一个熟悉的翻车现场
- 1. 概念卡
- 2. 单 agent 还是多 agent：先看复杂度，再决定拆不拆
- 3. 编排模式：谁来派活，怎么收结果
- 4. 通信：把对话整个交出去，还是把对方当工具
- 5. 协调（Coordination）：任务账本、共享记忆与工作区隔离
- 6. 失败与挑战：多 agent 系统为什么会失败
- 7. 最小实现：Orchestrator–Worker（编排者–worker）骨架
- 8. 练习
- 9. 答案与解析
- 10. 延伸阅读
- 11. 一页速记
- 12. 附录 A：选页说明（92 页中精讲 19 页）
- 13. 附录 B：页面与时间码
- 出处与素材

</details>

## 0. 一个熟悉的翻车现场

团队做了个“全能研发 agent”：挂了需求分析、写代码、跑测试、写文档四五个专家 agent，让它们互相转交。上线后问题接连出现：同一个改动被两个 agent 各做一遍；交接时上下文丢了，后一个 agent 不知道前面已经验证过什么；一个调研 agent 把错误结论交出去，后面的 agent 照着执行，错误一路传染；最糟的是，同一条工单跑两次，步骤和结果都不一样，出了问题没法复现。

面对这些问题，团队最常见的复盘结论是“模型不够强，换个更大的”。这个结论有道理，但只解释了一半：模型更强，确实可能让每个 agent 少犯错；它解释不了为什么用同一个模型，只改交接方式、任务归属或工作区安排，结果就会完全不同，也解释不了为什么多加了 agent，整体反而更慢、更乱。

把开头那几个症状拆开，会看到它们各自对应一套结构问题：

- 同一个改动被两个 agent 做两遍 → 没人维护唯一任务状态，任务归属不清（协调）；
- 交接后不知道前面验证过什么 → 传整段对话还是传显式结论，没有设计清楚（通信）；
- 错误结论一路传染 → 下游默认上游可信，缺少独立核验（任务核验）；
- 同一工单两次结果不同 → 没有可追踪的账本、完成判定和退出条件（编排与 Harness）。

上面这些问题当然和模型能力有关，但模型只是其中一部分。即便模型不变，agent 尤其是多 agent 系统在设计上如何分工、传递信息、划清责任边界、定位失败，也会直接决定它能不能稳定工作；这部分设计问题与背后的理论，正是 L08 要讲的内容。核心思路可以概括为：**多 agent 是一套结构，把工作、信息和责任分给多个角色**。拆不拆，取决于任务能不能并行、上下文能不能切分、协调成本是否划算；拆完之后，要分别回答三个问题——**编排**（怎么把 agent 系统跑起来）、**通信**（agent 之间怎么传话）、**协调**（工作区、任务切分与共享记忆怎么安排）。

讲义的路线也按这三件事展开：先比较单 agent 与多 agent（讲义第7–15页），再讲编排模式（讲义第16–29页），然后是通信（讲义第30–49页），接着是协调（讲义第50–68页），最后落到失败与挑战（讲义第69–82页）。

> 说明：文中的讲义页码、视频时间码和引文均对应原始材料；其余展开与判断，是整理者基于讲义做的延伸解读。

## 1. 概念卡

先把后面反复用到的词说明白；术语保留原名，后面第一次出现时会解释。本讲统一保留 agent 英文原词（中文称“智能体”）；Handoff 统一译作“转交”；Harness 统一译作“运行壳”。

- **Multi-Agent System（MAS，多智能体系统）**：为了同一个任务，由多个 agent 一起完成的系统。设计时要同时考虑三件事：编排怎么安排任务；通信怎么传消息；协调怎么避免互相干扰。（讲义第10页）
- **Orchestration（编排）**：谁来决定下一步、任务怎么分。常见四类：独立、集中（有一个编排者）、分散（也叫蜂群）、混合。（讲义第17–29页）
- **Communication（通信）**：agent 之间怎么传消息。最常见的两种：handoff（把对话整个交给另一个 agent）和 agent-as-tool（把另一个 agent 当工具调用）。（讲义第36–39页）
- **Coordination（协调）**：多个 agent 怎么避免互相干扰。分两层：提前搭好的 **coordination infrastructure（协调基础设施）**，包括任务账本、共享记忆、工作树隔离；以及 agent 在互动中自己形成的 **coordination patterns（协调模式）**，包括角色分工、资源分配、谈判。（讲义第52页）
- **Coordination overhead（协调开销）**：为了协作额外付出的时间和 token，比如派活、发消息、传上下文、汇总结果、处理重试和冲突。它覆盖把多个 agent 接在一起产生的系统成本，超出单次模型调用的范围，详见 [§2.3 代价](#coordination-overhead)。（讲义第12页）
- **Noise（噪声，上下文噪声）**：塞进上下文、却与当前判断无关或会误导判断的信息，包括无关材料、重复内容、过期结论、互相矛盾的记录和低可信来源。上下文里的噪声越多，关键事实越容易被稀释，模型越可能抓错重点；多 agent 交接时，上游的错误结论也会变成下游的噪声。（本讲整理）
- **Handoff（转交）**：当前 agent 把控制权和完整聊天记录一起交给下一个 agent；之后用户的消息直接发给新 agent。（讲义第37页）
- **Swarm（蜂群）**：指分散式（decentralized）编排，是四类编排模式之一。它没有统一的编排者，agent 从共享任务池里自己领活、互相通信。（讲义第20、29页）
- **Scaling Agent Systems（扩展 agent 系统）**：往系统里加更多 agent、换更复杂的结构，看效果会不会跟着变好。Google 的这篇报告（Kim et al., 2026，[arXiv:2512.08296](https://arxiv.org/abs/2512.08296)）发现：增加 agent 数量不一定会带来收益，有时单个 agent 的成绩更好。

### 1.1 常见误解 Q&A（纠偏卡）

**Q1：多 agent 一定比单 agent 强，拆得越细能力越高。**
这份关于 Scaling Agent Systems 的报告里，有时单个 agent 的表现更好。多 agent 需要付出协调开销，上下文隔离会丢信息，一处出错还会往上下游传播。合理的顺序是：先做一个够强的单 agent 基线，再为了某个明确目的增加 agent，并测量增量是否值得（讲义第13–14页；[报告原文](https://arxiv.org/abs/2512.08296)）。

**Q2：编排就是通信，协调就是 agent 之间聊天。**
这三件事分别回答不同的问题。编排决定谁派活、怎么把系统跑起来；通信决定 agent 之间用什么方式传消息；协调决定工作区、任务切分、共享记忆怎么安排才不互相干扰。分开看，才能定位瓶颈。

**Q3：把多个专家角色拼起来，自然就有多样化视角。**
开放式任务（没有规定必须走哪种方案）里，agents 会出现 **conformity（从众）**：大家选择同一种做法，甚至开出同名分支。多样性要靠独立的上下文、采样设置和提示去制造；只增加角色名，多个专家容易重复同一种思路。

**Q4：共享的上下文越多，agent 之间的误解就越少。**
不一定。共享范围越大，单个 agent 上下文里的噪声（无关材料、重复记录、过期结论、互相矛盾的信息）就越多，关键事实会被稀释，上游错误也更容易被下游当成默认事实继承。共享要围绕任务契约：交接时给出显式结论和必要证据，控制聊天记录的范围；共享记忆则要能追溯来源和失效条件。

## 2. 单 agent 还是多 agent：先看复杂度，再决定拆不拆

在比较具体框架之前，先做一个更靠前的决定：这个任务到底值不值得拆成多个 agent。讲义的判断顺序是先看任务复杂度，再看单 agent 是否已经够用，按这个顺序决定架构，不先按角色数量来选。讲义第 9 页把系统按复杂度分成四档：直接调用模型完成一个任务；把步骤固定成工作流，比如先分流 bug 再自动回复；能独立完成一个功能的 agent；以及多 agent 协作，能维护整个仓库、写出一整块软件（讲义第9页）。

> 🖼 页面图：slides/p009.png（复杂度四档）

> **视频原话（04:35）**：“Then we have an agent that could implement a feature. And now these multi-agent systems can do many, many more complex things, like maintain a whole repository or implement a whole bit of software.”
>
> 中文解读：复杂度上升对应的是能处理的任务范围变大；选用多 agent 之前，要先看任务是否真的需要这一档。｜[原片](https://youtu.be/TlX_ft_PQIM?t=275)

### 2.1 Multi-Agent System（多智能体系统）的定义与三个设计问题

多 agent 系统的定义是“为了同一个任务，由多个 agent 一起完成”（讲义第10页）。设计时要考虑三件事：

- **Orchestration（编排）**：谁安排任务、怎么把这些 agent 跑起来；
- **Communication（通信）**：agent 之间怎么传话；
- **Coordination（协调）**：每个 agent 在哪份工作区里干、任务怎么切、共享上下文和记忆怎么放。

> **讲义第10页｜What is a Multi-Agent System?**
>
> 中文：多智能体系统是“为解决同一个共享任务而组成的一组多个 agent”；设计时要考虑编排、通信、协调。
>
> 原文：A collection of multiple agents oriented to solve a shared task. When designing a MAS, one must consider: Orchestration · Communication · Coordination.

> 🖼 页面图：slides/p010.png（MAS 定义与三个设计问题）

把这三件事放在一起看，会发现它们互相拉扯：更强的通信与共享能减少信息落差，却会增加 token 开销和错误扩散面；更集中的编排便于追踪，却容易让编排者成为瓶颈；更细的任务切分提高并行度，却让交接和合并变多。所谓多 agent 设计，本质是在这三者之间选一个当前任务承受得起的平衡点。

### 2.2 收益：并行执行、专精化、聚焦上下文、更广探索

多 agent 系统的收益主要有四条（讲义第11页）：

- **Parallel execution（并行执行）**：互不依赖的子任务可以一起跑。如果任务本身拆不开，省下的时间会在来回同步中消耗掉。
- **Specialization（专精化）**：不同 agent 配不同的工具、提示、记忆，甚至换不同模型，各自做擅长的部分。分工不清时，多份相似的提示词只会得到多个相似的 agent。
- **Focused context（聚焦上下文）**：一个只负责改某个功能的 agent，不用背着整个仓库的历史，上下文更干净。切分不当会丢掉关键信息。
- **Broader exploration（更广的探索）**：同时查不同来源、试不同假设，更容易碰到答案。代价是最后需要汇总和去重。

> **讲义第11页｜Benefits of Multi Agent Systems**
>
> 中文：并行执行、专精化、聚焦上下文、更广的探索。
>
> 原文：Parallel execution · Specialization · Focused context · Broader exploration.

> 🖼 页面图：slides/p011.png（四条收益）

> **视频原话（07:04）**：“But essentially, multiple agents provide more ways to distribute the work, information, and responsibility across the system.”
>
> 中文解读：多 agent 把工作、信息和责任分摊到系统里，让同一任务有更多分工和承担方式。｜[原片](https://youtu.be/TlX_ft_PQIM?t=424)

收益和代价来自同一个动作——切分。并行收益对应协调开销（派活、传话、汇总结果所花的时间和 token，详见 [§2.3 代价](#coordination-overhead)）；聚焦上下文对应信息丢失；专精化对应角色间的错位与重复；更广探索对应最后的汇总和去重。切得越干净，收益越大；但把必要信息也切断，代价就会压过收益。所以真正要回答的是：沿着哪条边界切分。

<a id="coordination-overhead"></a>

### 2.3 代价：协调开销、信息丢失、冲突动作、错误传播、调试复杂度

多 agent 系统的代价主要有五个（讲义第12页）：

- **Coordination overhead（协调开销）**：派活、传消息、汇总结果，都要消耗时间和 token（模型计费与上下文单位）；
- **Information loss（信息丢失）**：每个 agent 只看自己那份上下文，交接时上一个人手里的部分信息可能没带过来；
- **Conflicting actions（冲突动作）**：两个 agent 重复做同一件事，或者一个 agent 答应过的事没有做到；
- **Error propagation（错误传播）**：一个调研 agent 交出去一份错误报告，下游默认它正确，就跟着错下去；
- **Debugging / engineering complexity（调试与工程复杂度）**：角色、提示、接口一多，出了问题更难排查。

> 🖼 页面图：slides/p012.png（五条代价）

> **视频原话（09:54）**：“Error propagation, if one agent is doing something like researching something online, and it comes back and it's like, here's my report. And it hands that off to another agent, then that agent is potentially going to take that at face value that this report is correct.”
>
> 中文解读：交接默认可信是多 agent 最隐蔽的风险之一。下游把上游结论当事实，错误就顺着链路放大；关键产物需要独立核验，仅靠层层转述会让错误继续传播。｜[原片](https://youtu.be/TlX_ft_PQIM?t=594)

五条代价里，协调开销和调试复杂度是显性的：账单变高、排障变难，团队很快能感觉到。信息丢失和错误传播更隐蔽，因为系统表面上还在正常产出，只是结果悄悄变差了。设计时要把这两类隐性代价也纳入验收，否则很容易用“看起来跑通了”掩盖质量下降。

### 2.4 什么时候用单 agent，什么时候拆

先看讲义给的判断标准（讲义第14页），再把它放进具体场景。

**优先 Single Agent System（SAS，单 agent 系统）**：步骤高度依赖，必须一步一步来；工作紧耦合（大家改的是同一份状态、重叠很多）；或者一个 agent 已经达到质量、成本、延迟的目标——这时候再拆只会增加复杂度。

**尝试 Multi-Agent System（MAS，多 agent 系统）**：子任务能并行，中间只需同步一次；信息能切成多个聚焦的上下文；工作能分给不同 agent；每个 agent 的贡献能单独归属。

> **讲义第14页｜When to use SAS vs MAS**
>
> 中文：
> - 优先单 agent：步骤高度依赖；工作紧耦合在同一份状态上（重叠很多）；一个 agent 已经满足质量、成本、延迟目标。
> - 可以试多 agent：子任务能并行；上下文能切分；工作能分给不同 agent；每个 agent 的贡献能独立归属。
>
> 原文（节选）：Prefer a Single Agent System when… “Steps are highly dependent on one another.” “Work is tightly coupled to a shared state (lots of overlap).” “One agent already meets the quality, cost, and latency goals.” Try a Multi Agent System when…

> 🖼 页面图：slides/p014.png（SAS vs MAS 判断表）

> **视频原话（13:09）**：“So set up your E-Vals, make sure you have a good infrastructure for that, and then you can see if it makes sense to expand to a multi-agent system.”
>
> 中文解读：先搭好评测（evals）与强单 agent 基线，再判断是否值得扩展到多 agent，并随角色增加度量每一步的收益。｜[原片](https://youtu.be/TlX_ft_PQIM?t=789)

把这两组标准放进两个具体场景：

- **优先单 agent 的例子**：修一个函数里的 bug（缺陷）。要先看报错、再改代码、再跑测试，每一步都依赖上一步的结果；拆成“读代码 agent / 改代码 agent / 跑测试 agent”后，它们需要不停同步，反而更慢。只改同一个文件里的一个小逻辑也类似，拆开只会互相抢文件。
- **尝试多 agent 的例子**：一个需求要同时调研三个竞品，或者给三个互不相关的模块补文档；这些子任务可以并行、上下文能分开、每个人的产出也能单独检查。再比如一个 agent 负责查资料、一个负责写代码，两边可以同时开始，最后汇总。

单 agent 的上下文不够用时，多开几个 agent 不就等于扩容吗？没有这么简单。多 agent 会把一个大上下文拆成几个小上下文，并不能等比例扩容。只有子任务能独立表达、交接时能说清需要哪些输入，才算是扩容；否则只是把“上下文超载”换成“信息丢失”。更划算的顺序通常是先试压缩、检索和结构化记忆，再判断是否真的需要拆角色。

同样值得警惕的是按人类职位切分。把“产品经理 agent、开发 agent、测试 agent”各设一个，不一定比一个 agent 顺序做完更好：它们共享同一份需求状态，交接频繁，职责又互相依赖。真正值得切的是能独立验证、能各自持有上下文的子任务；边界由任务和上下文决定，职位名只是标签。

## 3. 编排模式：谁来派活，怎么收结果

编排（Orchestration）回答的是控制权怎么摆：谁决定下一步，谁收结果，出了问题谁负责。与其先背四个名词，不如带着这个问题看模式。讲义把编排分成四类：Independent（独立）、Centralized / Orchestrator（集中）、Decentralized / Swarm（分散，也叫蜂群）、Hybrid（混合）（讲义第17、29页）；后面补充 Dynamic Teaming（动态组队，DyLAN）作为扩展内容。

> 🖼 页面图：slides/p017.png（四类编排总览）

### 3.1 Independent（独立）：各做各的，最后汇总

最简单的形态：把任务同时交给几个 agent，彼此之间不通信；最后再由一个 aggregator（汇总者）挑选或合并结果（讲义第18页）。

这种结构并行、简单；代价是 agent 之间无法交流各自思路，也拿不到跨角色通信带来的互相纠错；最后如何选择与聚合本身也需要设计。Independent 的关键设计是聚合规则：如果只是把几份输出拼在一起，重复和错误会原样进入最终结果，聚合者必须有能力筛选、比对或重做。

### 3.2 Centralized / Orchestrator（集中式 / 编排者）：编排者分派，worker 执行

一个编排者把任务拆开，分给专门的 worker agent（执行子任务的 agent，下文简称 worker）；worker 做完把结果交回来，编排者决定下一步（讲义第19页）。

> 🖼 页面图：slides/p019.png（集中式 / Orchestrator）

好处是全局只有一个控制点，便于跟踪、调试。代价是所有协调都经过编排者，它容易成为瓶颈，也会成为单点故障。更具体地说，集中式的压力往往先落在编排者的上下文上：它要记住每个 worker 的状态和产物，任务一多，最先过载的往往是编排者自己，干活的 worker 反而只承担局部负担。

### 3.3 Decentralized / Swarm（分散，也叫蜂群）：从共享状态里领活

Decentralized（分散式，也叫蜂群 swarm）没有中央编排者，依赖一份共享状态——可以是一张 to-do list（待办清单）、一个装着待修 bug 的仓库，或者一批失败的测试用例（讲义第20页）。worker 从这份共享状态里领活，彼此直接通信，必要时派生子 agent；它们通过共享消息板交流。

> 🖼 页面图：slides/p020.png（分散式 / Swarm）

这种结构适合大规模、彼此独立的探索与发现；系统会很快变得复杂、难以追踪，小项目通常用不上。蜂群并没有取消“编排者”，只是把编排职责转移到了共享状态上：队列里写错一条任务，多个 worker 可能围着它重复浪费一轮，因此任务去重、领取锁和完成标记本身就是核心设计。

### 3.4 Hybrid（混合）：编排者统管，worker 可以直接通信

混合式有一个编排者负责拆任务并汇总结果，worker 在需要配合时可以直接交换信息，消息不必全部经过编排者（讲义第21页）。

例如两个 worker 都要改同一个模块，一个改前端的调用方式，一个改后端的返回格式；它们可以先直接对齐接口（把字段名、参数类型、错误码和调用时序约定一致），再各自修改，最后由编排者验收。好处是兼顾全局监督与局部灵活；代价是通信路径最多，系统也最容易变复杂（第22页的对比中，Hybrid 的通信开销最高）。直连适合高频、局部的接口对齐；如果 worker 私下约定要改模块间接口、交付顺序或验收标准，却没有同步回编排者的任务账本，账本上记录的状态和依赖就会与实际情况不一致，后续派活和验收都会基于错误信息。因此“哪些事可以私下商量、哪些必须回到编排者”要提前划清。

---

> **小结｜把前面四种编排模式放在一起**

| 模式 | 控制点 | 通信方式 | 优势 | 代价 | 更适合 |
| --- | --- | --- | --- | --- | --- |
| Independent（独立） | 末尾聚合器 | agent 之间不通信，各做各的，最后汇总 | 简单、并行 | 无法互相纠错，聚合规则要设计 | 子任务互不依赖、可独立验收 |
| Centralized（集中） | 编排者 | worker 与编排者交互，交回结果 | 全局可追踪、便于调试 | 编排者易成瓶颈和单点故障 | 需要统一调度与验收 |
| Decentralized（分散/蜂群） | 共享状态与局部规则 | worker 从共享状态领活，彼此直接通信 | 扩展性好，适合大规模探索 | 难追踪，依赖共享队列质量 | 大量独立探索、共享任务池 |
| Hybrid（混合） | 编排者 + worker 局部直连 | 编排者调度，worker 按需直连 | 兼顾全局监督与局部灵活 | 通信路径最多，状态易不一致 | 既要全局控制又有高频局部协作 |

这张表先把前面四节的内容收在一起。四种模式的差异，归结为控制点放在哪：Independent 把决策留到末尾聚合；Centralized 把决策收在编排者；Decentralized 把决策分散到共享状态和局部规则；Hybrid 把调度留在编排者、把信息交换下放给 worker。控制点越集中，越容易审计和追责，也越容易堵在路上；控制点越分散，扩展性越好，系统行为也越难解释。四个模式没有先进与落后之分，只有控制点与任务形状是否匹配。

接着看讲义第22页的 Comparison（对比）。这张表把单 agent 也放进来，用同一张表比较五种结构：单 agent 直接完成；独立式各做各的再聚合；分散式各做各的，最后用多数投票得到单一输出；编排者模式；混合式。它来自 Towards a Science of Scaling Agent Systems（Kim et al., 2026，[arXiv:2512.08296](https://arxiv.org/abs/2512.08296)），补充的是通信、内存和上下文的复杂度与总成本。

> 🖼 页面图：slides/p022.png（五种结构对比）

成本从低到高通常是：单 agent < 集中式（编排者）< 分散（蜂群）/ 混合（讲义第24页）。成本更高时，需要结合任务表现判断是否值得。

> **视频原话（24:21）**：“And then on performance, it might match some of the other systems. So this is like a trade-off.”
>
> 中文解读：混合式开销最高，表现可能与其他结构持平；多 agent 的价值要按任务看，复杂度上升会带来成本取舍。｜[原片](https://youtu.be/TlX_ft_PQIM?t=1461)

那么，蜂群更灵活，为什么不一开始就用它？蜂群依赖一份高质量、可并发领取的共享状态，还要求子任务彼此独立；否则 agent 会重复领活、互相踩踏。它还会把流程藏进局部交互里，调试和复现成本更高。小任务用集中式通常更便宜；只有任务规模大到编排者成为瓶颈、且工作能自然拆成独立块时，分散式的扩展性才值得这些代价。

再看 Hybrid。它似乎只是让 worker 省掉一次转发，成本为什么反而最高？因为它同时保留了两套路径：编排者仍要派活和汇总，worker 之间又有直连消息。控制流没有减少，通信面却变多了，还要处理“编排者不知道 worker 私下约定了什么”的状态不一致。省下的是延迟，付出的是可观测性和一致性。

一条粗糙但好用的选择顺序：子任务几乎不共享状态，先用 Independent；需要一个地方看全局、控进度，用 Centralized；任务多到编排者成为瓶颈、又能维护好共享队列，再考虑 Decentralized；只有当全局调度和局部高频协作同时存在时，才值得付出 Hybrid 的复杂度。

### 3.5 补充：Dynamic Teaming（动态组队，DyLAN）

这一节属于扩展内容，可以按需阅读。有些任务事先不知道哪个 agent 最合适，例如一个问题不清楚该叫工程师、医生还是律师。DyLAN（Liu et al., 2023）准备一个 agent 池，让各 agent 先尝试求解，再按影响力选出这一轮的团队（讲义第25–26页）。

具体分两步：

1. **Forward pass（前向传播）**：把问题发给每个 agent 收集答案；再让每个 agent 看先前答案，给每个答案对自身决策的影响打重要性分数。这里借用了神经网络的术语，流程上只是跑一轮推理并收集分数。
2. **Backward pass（反向传播）**：根据影响分做共识投票，再反向做信用分配，给每个 agent 记贡献分，下一轮只保留高分者。这里同样只是按贡献筛选 agent，不更新模型参数。

意义：不需要人工指定团队，系统按任务动态组织。代价是多轮运行，成本更高；实际项目可先作为可选方案。

> **讲义第26页｜DyLAN 的 forward / backward**
>
> 中文：前向传播收集影响分 → 共识投票 → 反向传播做信用分配，选出贡献最大的少数 agent。
>
> 原文：forward pass collects influence scores → consensus voting → backward pass assigns credit / selects top agents.

随着编排者能力增强，这种显式选队在长期可能不再必要；按任务动态组织 agent 团队的思路仍值得了解。从工程角度看，DyLAN 把“选谁”变成了可计算的分配问题，但影响评分本身也由模型给出，会带来额外成本、延迟和裁判偏差。团队人选固定且够用时，动态组队属于过度设计；只有任务类型变化大、代理能力差异明显时，这套机制才值得这份复杂度。

## 4. 通信：把对话整个交出去，还是把对方当工具

通信（Communication）表面上是“怎么发消息”，实质上是控制权和上下文怎么分：交出去的是整个对话，还是一段任务输入？讲义借 OpenAI Agents SDK 的划分，重点讲两种最常见的方式：handoff 和 agent-as-tool（讲义第36页）。

> 🖼 页面图：slides/p036.png（Handoff vs Agent-as-Tool 入口）

OpenAI Agents SDK 是 OpenAI 开源的、用于构建 agent 应用的软件开发工具包（SDK），提供 handoff、agent-as-tool 等能力，[代码仓库在这里](https://github.com/openai/openai-agents-python)。这种划分是一种工程分类。

### 4.1 Handoff：控制权整体转交

Handoff 把整个对话交给下一个 agent。当前 agent 决定转交后，控制权与完整聊天历史一起过去；用户之后发的消息直接由新 agent 处理（讲义第37页）。它适合由专家直接面对用户的场景，比如客服接单后发现是退款问题，将整个会话转给退款专员。

Handoff 默认携带全部历史，也会带来上下文问题：历史可能过长、噪声过多，或包含不该给下一个 agent 的信息；实际使用时常需要先删减或总结历史，再转交。换人接管能减少用户重复描述的成本，也让责任集中到新 agent 身上；前一个 agent 的判断和错误也会一起过继，交接前整理历史因此成为必要步骤。

### 4.2 Agent-as-Tool：作为工具被调用

agent-as-tool 把另一个 agent 当作工具使用。主编排者保留控制权，发起具体请求（例如“做一轮质量检查并回报结果”），子 agent 完成后只交回结果（讲义第38页）。用户始终与主编排者交互。子 agent 看不到完整对话，调用者就要把背景、目标、输入输出格式说清楚；任务契约写得含糊，上下文隔离反而会让子 agent 更快跑偏。

### 4.3 两者对照：控制权、上下文、接管对象

讲义将差异归纳为三点（讲义第39页）：

- **控制权**：handoff 把控制权交给新 agent；agent-as-tool 的控制权仍在主编排者手里；
- **上下文**：handoff 默认携带完整对话历史；agent-as-tool 只把需要的输入交给子 agent；
- **接管对象**：handoff 后新 agent 接管对话，用户下一条消息发给它；agent-as-tool 中消息仍发给主编排者。

选择时先看由谁继续与用户对话：需要把整个会话交给专家时用 handoff；只需请专家处理一个子任务时用 agent-as-tool。

> 🖼 页面图：slides/p039.png（Handoff vs Agent-as-Tool 三点对照）

两者的底层区别，是谁拥有“用户关系”。Handoff 把用户关系和完整会话一起交出去；agent-as-tool 只外包子任务，主编排者继续面对用户。前者适合职责切换，后者适合能力调用。风险也对称：handoff 让新 agent 继承全部历史，包括噪声和上游错误；agent-as-tool 只给一截输入，调用者如果没把任务说清楚，子 agent 只能在残缺上下文里猜。选择时不要只问“哪个更强”，要问“谁该继续对结果负责”。

一个自然的追问是：handoff 既然容易带噪声，为什么不默认只传摘要？因为 handoff 的语义就是“换人接管对话”，新 agent 要能接住用户下一句话，摘要会丢掉它需要追问的细节。所以更稳妥的用法是：面向用户的职责切换才用 handoff，并且转交前主动删减或总结；只是请专家做子任务，就用 agent-as-tool，把输入写成明确的任务契约。

### 4.4 Message Board（消息板）：结构化消息与订阅唤醒

消息板（message board）是 agent 共用的公告板或消息池：agent 可以写入结构化消息，也可以订阅某类消息；匹配的消息会唤醒对应的 agent（讲义第41页）。消息带有固定字段：content（内容）、caused by（由谁引起）、sent from（谁发出）、sent to（发给谁）。

MetaGPT（Hong et al., 2024）使用消息板协作：产品经理发需求，架构师出设计，工程师写代码，QA（质量保障）跑测试。每个角色有自己的 profile（设定，比如“代码要可读、符合规范”）、记忆和历史产物；写完发到消息板上，订阅了这类消息的 agent 被唤醒，继续下一步（讲义第41页）。

> 🖼 页面图：slides/p041.png（MetaGPT 消息板）

消息板的价值，是把“谁该知道什么”从口头转述变成可订阅的事件；代价是角色、字段和流程要预先定义清楚。流程稳定、角色边界明确的软件生成任务适合这种结构；一到开放式探索，预先定义的消息类型很容易装不下意外情况，agent 反而会退回私聊或沉默。

### 4.5 A2A 协议：可发现、可追溯的通信

Agent2Agent（A2A）是 Google 提出的 agent 间发现与派活协议（讲义第45、48页）。三个核心概念：

- **agent client**：发起请求的一方；
- **agent server**：提供能力、接活的一方；
- **agent card**：server 的“名片”，说明会什么、地址在哪、如何认证。

流程：client 先发发现请求，拿回 agent card → 决定合作后发消息，server 接单 → 任务带有 task ID（任务编号），可凭它查进度 → server 中途可推送通知（“第一版代码实现了，测试还没过” → “现在测试过了”）→ 完成后把产物（artifact）作为结果返回 client（讲义第48页）。

A2A 是通信协议，适合跨组织、跨框架的 agent 互相调用。

消息板和 A2A 也常被放在一起比较，但两者处在不同层次。消息板是系统内的协作介质，靠订阅和结构化字段让角色按事件推进；A2A 是系统间的发现与调用协议，解决“我不认识对方，怎么找到、认证、追踪任务”。一个偏内部工作流，一个偏外部互操作，不能互相替代。

A2A 的 agent card 本质上是自我声明，只能当作能力线索，不能直接当作可信证明。协议能把发现、任务编号和进度追踪标准化，却不会自动保证对方能力真实、结果可靠；跨组织调用仍然要补认证、授权、限流和审计。把这些当成协议自带的能力，是落地时常见的误判。

## 5. 协调（Coordination）：任务账本、共享记忆与工作区隔离

协调（Coordination）要给并行工作立规矩：谁做什么、状态放哪、文件谁不能碰。多聊天本身解决不了这些问题。很多团队以为把角色提示写清楚，agent 就会自己协调；但提示是软约束，涉及覆盖、遗漏和错误复用的问题需要硬机制。讲义把协调分两层（讲义第52页）：

- **Coordination Infrastructure（协调基础设施）**：提前搭好的机制，由系统强制执行，包括 Task Ledger（任务账本）、Shared Memory（共享记忆）、Worktree Isolation（工作树隔离）。
- **Coordination Patterns（协调模式）**：没有提前规定、在 agent 互动中形成的做法（涌现模式，emergent），包括 Role Division（角色分工）、Resource Division（资源分配）、Negotiation（谈判）。

> 🖼 页面图：slides/p052.png（协调两层框架）

### 5.1 Task Ledger（任务账本）

任务账本是一张公开的状态表：记录要做什么、做到哪一步、下一步调用哪个 agent（讲义第53页）。

微软的 Magentic-One 使用任务账本：一个编排者维护账本，把任务分给 worker agent；账本记录联网检索任务、任务计划与进度（任务是否完成、有无进展、下一个调用哪个 agent），下面有写代码、开终端、查网页、看文件等 worker；发现停滞（stalled）时，退回任务账本重新规划（讲义第55页）。

> 🖼 页面图：slides/p053.png（Task Ledger 任务账本）

任务账本的核心作用，是让“卡住了”变成可观察的状态。没有账本，停顿只能表现为超时、重复调用或沉默；有了账本，编排者才能看到哪一步没有进展，并决定重试、换人还是退回规划。记录日志是副产品，可操作的进度视图才是关键。

### 5.2 Shared Memory（共享记忆）：三张知识图谱

共享记忆（shared memory）让 agent 复用以前的经验。G-Memory（Zhang et al., 2025）用三张知识图谱组织（讲义第58页）：

- **Insight graph（洞察图谱）**：从经验中提炼的通用规律；
- **Query graph（查询图谱）**：用户提出的问题及其关系；
- **Interaction graph（交互图谱）**：agent 之间通信的原始记录。

可以把它理解为三层笔记：上层是结论，中层是问题，下层是交互记录。三层笔记有助于理解结构；落地时更难的是写入和检索规则：什么算可复用的洞察、谁有权写入、旧经验何时失效。缺少这些规则，共享记忆会迅速变成堆积原始对话的仓库，检索成本高，还容易把过时结论当成规律。

### 5.3 Worktree Isolation（工作树隔离）

工作树（worktree）是 Git 提供的机制：同一个仓库下，可以给不同分支各开一个独立文件夹，每个文件夹里都有一份完整文件；在 A 文件夹里修改，与 B 文件夹彼此独立。

多个 agent 在同一个文件夹里改代码，会互相覆盖。做法是给每个 agent 开一个独立 worktree（独立文件夹 + 独立分支），各自修改；完成后再合并回主分支，有冲突按 Git 的方式解决，最后运行测试（讲义第63页）。

> 🖼 页面图：slides/p063.png（Worktree Isolation 工作树隔离）

把三样协调基础设施放在一起看：任务账本管“谁负责、现在什么状态”，共享记忆管“哪些经验可复用、哪些结论可信”，工作树隔离管“谁会覆盖谁的文件”。先识别冲突类型，再选设施，比笼统地加一个“协调 agent”更有效。

这些设施降低冲突，却没有消灭冲突。worktree 隔离把覆盖冲突从运行时推迟到合并时；合并、测试和返工仍有成本，如果两个子任务频繁改同一批文件，隔离反而说明它们本就紧耦合。共享记忆则可能把错误一起共享出去；错误一旦写进共享层，后面每个 agent 都可能把它当经验复用，所以需要保留来源、时间和适用范围，并把原始记录与提炼出的洞察分层存放。

三样设施能管住可预见的状态、文件和知识冲突，却覆盖不到 agent 在互动中临时形成的分工与约定。讲义接下来要讲的，正是另一层——涌现协调。

### 5.4 Emergent Coordination（涌现的协调模式）：角色分工、资源分配、谈判

涌现（emergence）说的就是这种在互动中形成的做法。一篇协调基准论文（Khatua et al., 2026）总结了三种常见形式（讲义第65页）：

- **Role Division（角色分工）**：约定谁负责任务的哪一部分；
- **Resource Division（资源分配）**：切分可用的资源（时间、工具、文件）；
- **Negotiation（谈判）**：目标或约束冲突时，协商出可行方案。

涌现出的协调方式也可能出现从众、重复劳动，因此仍需要账本与核验机制。换句话说，涌现协调并不天然优于预先设计：它的优势是适应新情况，代价是可预测性差。实践中常见的做法是探索期允许涌现，等某套分工反复有效，再把它固化成规则或账本。

## 6. 失败与挑战：多 agent 系统为什么会失败

前面讲的是如何把多 agent 系统搭起来；系统跑起来之后，更难的问题往往是：它为什么失败？多 agent 的失败可能出在任务规格、agent 之间的互动，也可能出在结果核验；不先分类，排查只能靠猜。Cemri et al. (2025) 收集多 agent 运行轨迹并标注失败原因，把常见问题归纳为三类（讲义第71–72页）：

- **System design issues（系统设计问题）**：任务规格或 Harness（运行壳：包在模型外面、负责调度与工具的执行框架）本身有问题，导致系统出错；常见表现包括不遵守任务说明、不遵守角色说明、同一步反复执行。
- **Inter-agent misalignment（agent 间错位）**：通信问题，例如 reasoning–action mismatch（推理判断与实际动作不一致）、任务偏离、被其他 agent 带跑。
- **Task verification（任务核验）**：核验其他 agent 产物时出错，例如尚未完成就判定“已完成”、误判或漏检。

> 🖼 页面图：slides/p072.png（Cemri 三类失败归因）

### 6.1 协调的代价：CooperBench

协调的代价体现在：两个 agent 即使目标不冲突，也会因为沟通不畅、承诺未兑现、预期不一致而失败。CooperBench 专门用于衡量这类协作失败（讲义第74页）。

CooperBench（Khatua et al., 2026）包含 12 个代码库、4 种语言、600 个协作编码任务。测试时运行两台虚拟机，两个 agent 各领一个目标：目标有重叠但不矛盾，仅会修改同一批文件；两个 agent 有一个群聊。最终要求所有测试通过，即两边功能都成立。

论文将失败分成三种（讲义第76页）：

- **Expectation（预期错位）**：一个 agent 已说明自己在做什么，另一个仍认为“还没做”；
- **Commitment（承诺未兑现）**：agent 未完成自己承诺的事，例如承诺修改那几行，中途出错后搁置；这一类占失败的 32%；
- **Communication（信息共享失败）**：意图、问题、进度没有传达给对方。

> 🖼 页面图：slides/p076.png（CooperBench 三种协作失败）

32% 的失败来自承诺未兑现，这个数字比“agent 不会写代码”更值得注意：两个 agent 有能力完成任务，却败在“说过要做的事没有变成可追踪的契约”。群聊只是沟通渠道，不等于双方对进度有一致认知；把承诺写进任务账本、完成要有证据，才可能消掉这类失败。

### 6.2 Conformity（从众）与目标冲突

**Conformity（从众）** 指 agents 选择同一种做法。Anthropic 的一篇实践复盘（Zou, 2026）中，让一群 agent 各自独立完成“看起来厉害的东西”，超过一半选择光线追踪器或自托管编译器；给同一个仓库开分支时，还出现了同名分支（讲义第78页）。多 agent 系统容易让多个角色共用同一种思路；多样性需要靠不同的上下文、采样设置、工具和角色约束来制造。

> 🖼 页面图：slides/p078.png（Conformity 从众）

另一类问题是**目标不相容**：给两个 agent 互相冲突的目标（比如一个要 Python 部署、一个要 Rust 部署），它们可能采取极端行为——把对方踢下线、收回权限，直到停火（讲义第81页）。目标、权限与退出条件需要在系统设计阶段明确，避免 agent 通过工具自行处理冲突。这里更危险的做法，是系统把裁决权和执行权一起下放给了冲突双方：目标冲突本应由设计者或上层流程裁决，却变成了工具调用。

> 🖼 页面图：slides/p081.png（Incompatible Goals 目标不相容）

### 6.3 把失败分类变成排查顺序

三类失败可以直接当作排障顺序：先看任务说明和 Harness 有没有互相矛盾（系统设计），再看 agent 之间的消息和状态是否对齐（agent 间错位），最后看“完成”有没有独立证据（任务核验）。顺序反过来，团队很容易一上来就怪模型或加一个 verifier，却忽略了规格本身就含糊。

这时很容易想到：多加一个 verifier agent，不就能兜住核验失败吗？不一定。verifier 和被验者往往用同一类模型、看同一套材料，会共享盲区；它还会偏乐观，把“看起来完成”判成完成，同时增加延迟和 token。核验首先应该依赖外部证据：测试是否通过、diff 是否改了该改的文件、命令输出是否真的成功。verifier 只能做补充，不能替代可执行证据。

那从众是不是模型不够强？模型能力提高会缓解一部分，但不会自动带来多样性。只要上下文、工具和提示高度相似，强模型也会收敛到最显眼的做法。要的是结构性差异：不同信息源、不同采样设置、不同的检查视角，并实际度量产出多样性；给 agent 起不同角色名本身不够。

当然，这一讲也有边界。讲义给的是决策框架，证据主要来自 benchmark 和实践复盘，任务分布有限；把它读成“多 agent 一定差”或“某种模式一定好”都会过头。更稳妥的做法是先做单 agent 基线，再用小流量实验和可观测指标决定是否扩展；框架的价值在于帮你定位问题，最终决策仍要结合自己的任务和指标。

## 7. 最小实现：Orchestrator–Worker（编排者–worker）骨架

下面是一个可以直接运行的小例子：一个编排者维护任务账本，按顺序把任务派给三个 mock worker（模拟 worker）；worker 返回结果，由编排者统一面向用户。它对应“集中式编排 + 任务账本 + agent-as-tool 通信”，可以在此基础上扩展独立式或分散式。

```python
# 定义三个 mock worker（模拟 worker）：真实项目里，把它们换成“调用模型 + 工具”的函数。
def researcher(task: str) -> str:
    return f"[调研] 已查完：{task}"

def coder(task: str) -> str:
    return f"[编码] 已改完：{task}"

def tester(task: str) -> str:
    return f"[测试] 已通过：{task}"


class Orchestrator:
    def __init__(self, workers: dict):
        self.workers = workers   # 角色名 -> 干活函数，例如 {"coder": coder}
        self.ledger = []         # 任务账本：每条记录一个任务的状态和结果

    def dispatch(self, task: str, role: str) -> str:
        # 1. 先记账：登记任务、负责人、当前状态
        entry = {"task": task, "owner": role, "status": "running", "result": None}
        self.ledger.append(entry)

        # 2. 把任务当工具调用发给 worker（agent-as-tool），拿到结果
        entry["result"] = self.workers[role](task)

        # 3. 更新账本状态：完成
        entry["status"] = "done"
        return entry["result"]

    def run(self, tasks: list) -> list:
        # 4. 按顺序把每个 (任务, 负责角色) 派出去，返回整本账
        for task, role in tasks:
            self.dispatch(task, role)
        return self.ledger

    def show_ledger(self) -> None:
        # 5. 打印账本，方便看谁做了什么、做到哪一步
        for i, e in enumerate(self.ledger, 1):
            print(f"{i}. [{e['status']}] {e['owner']}: {e['task']} -> {e['result']}")


if __name__ == "__main__":
    # 6. 用法：建编排者并配好 worker，然后派活
    orch = Orchestrator({"researcher": researcher, "coder": coder, "tester": tester})
    tasks = [
        ("调研竞品 A", "researcher"),
        ("实现登录功能", "coder"),
        ("跑回归测试", "tester"),
    ]
    orch.run(tasks)
    orch.show_ledger()
```

运行后会打印三行账本记录，每一行对应一个 worker 的任务和结果。

四个设计点分别对应四类失败：任务归属不清 → 账本记录 owner（负责人）；结果互相污染 → 独立上下文与交付前核验；工作区冲突 → 工作树隔离；缺少收尾判定 → 明确的完成判定与退出条件。这个例子覆盖账本和 agent-as-tool；真实系统还需要通信协议（handoff / 消息板）、进度追踪、冲突与承诺校验、成本与延迟统计。

这个骨架看起来离真实系统很远，它的价值在于把控制流摆到明面上。worker 是 mock，执行是串行；但它强迫你把三件事写清楚：任务属于谁、状态落在哪、谁对用户负责。换成真实模型后，最先暴露的往往是超时、部分失败、结果不可核验和并发写冲突，模型能力问题常常排在后面——这些正是账本、隔离和核验要接住的东西。

有人可能会问：串行执行也算多 agent 吗？算这个结构模式，只是还没有并行化。是否多 agent，看的是是否存在多个职责不同的 agent 以及它们之间的分工与交接；并行只是提高吞吐的一种优化。先把串行账本做对，再把无依赖任务并行化，否则并发只会让状态更难追踪。

## 8. 练习

> 想单独刷题：[习题册 EXERCISES.md](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L08-multi-agent/EXERCISES.md)；答案在本章下一节，点开折叠查看。

建议先独立作答，把答案写在纸上或编辑器里，再对照第 9 节。L1/L2 是概念检查，L3/L4 是动手与设计。

### L1 识别

**8.1** 判断：“步骤之间高度依赖、必须顺序做完一步再做下一步时，适合拆成多 agent。”
**8.2** 判断：“handoff 会把对话控制权交给新 agent，完整历史随之过去。”
**8.3** 单选：任务账本、共享记忆、工作树隔离属于协调里的哪一层？
A. 编排模式　B. 协调基础设施　C. 通信协议　D. 涌现协调模式

### L2 结构

**8.4** 填空：编排回答“怎么把 agent 系统跑起来”，通信回答“agent 之间怎么传消息”，协调回答“______”。
**8.5** 连线：把编排模式连到最匹配的描述。
① Independent → A. 编排者派活给专门 agent，中央监督
② Centralized → B. 各做各的，末尾聚合或多数投票
③ Decentralized → C. 共享状态里自己领活，互相协作
④ Hybrid → D. 编排者统管，worker 可直接交换信息
**8.6** 排序：从通信/协调开销由低到高，正确顺序是哪一组？
A. Decentralized（分散/蜂群）与 Hybrid（混合） → 编排者 → 单 agent
B. 单 agent → 编排者 → Decentralized（分散/蜂群）与 Hybrid（混合）

### L3 实现

**8.7** 给 `Orchestrator.dispatch` 补一条停滞规则：某个 worker 超过给定时长未返回，把该任务状态标为 `stalled`（停滞）并退回账本，等待编排者重新安排。
**8.8** 增加一个 `worker_context`（worker 上下文）字典：每个 worker 持有自己的上下文；编排者汇总时读取各 worker 回报的结果。

### L4 设计

**8.9** 场景：一个研发团队要做“需求 → 编码 → 测试 → 文档”的多 agent 流程。请设计方案：
- 选哪种编排模式？哪些子任务可并行、哪些必须顺序？
- 通信用 handoff 还是 agent-as-tool？任务账本与工作树隔离分别怎么落地？
- 最可能出现的两类失败（预期错位 / 承诺未兑现 / 从众 / 目标冲突）是什么？对应核验或隔离措施怎么设计？
- 你怎么判断这套多 agent 比一个强单 agent 基线更好？要度量哪些增量？
- 什么情况下应停止这套多 agent 流程？如何回滚到单 agent 或人工流程？

评分 rubric（评分细则，每项 0–2 分）：编排模式与任务依赖是否对应；通信方式选择是否有控权依据；协调基础设施（账本/记忆/隔离）是否落地；失败模式识别与缓解是否具体；评测是否以单 agent 为基线、度量可核验增量；是否写明失败条件与回滚方案。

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

**工作区怎么隔离、任务怎么切分、共享状态与共享记忆怎么安排。** 这是协调层回答的问题；编排回答系统怎么跑起来，通信回答 agent 之间怎么传消息。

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

**参考思路**：在 dispatch 内记录开始时间，并为 worker 调用设置 timeout（超时）；超时后把 entry 状态置为 `stalled` 并写回账本，等待编排者重试、换 worker 或转人工处理。部分结果可以保留在账本中，状态保持 `stalled`。

</details>

<details>
<summary>第 8.8 题答案</summary>

**参考思路**：`self.worker_context = {role: ctx}`；worker 函数接收任务与自己的 ctx，返回结构化结果；编排者汇总时读取 `entry["result"]`，`worker_context[role]` 保留在 worker 内部。这样交接只传递显式结论。

</details>

<details>
<summary>第 8.9 题答案</summary>

**参考要点**：需求先于编码，编码先于测试与文档；测试用例设计、文档草稿等支线可以并行。据此优先选集中式编排（Orchestrator），复杂探索场景再考虑分散式。面向用户的入口用 handoff，内部子任务用 agent-as-tool；任务账本记录任务归属、进度与下一步，每个 agent 用独立 worktree 隔离执行。预计最常见的失败是预期错位（双方都以为对方在做）和承诺未兑现（说改未改），用交付前独立核验、产物归属与状态同步来缓解；开放式任务还要减少多个专家重复同一思路的情况。评测以强单 agent 为基线，度量任务成功率、返工率、协调 token、延迟，以及多 agent 带来的可核验增量与上限表现。还需要写明失败条件与回滚方案：当多 agent 的收益低于协调成本，或核验连续失败时，停止多 agent 流程并退回单 agent 或人工处理。

</details>

## 10. 延伸阅读

- Wu et al., *AutoGen* (2024)｜[arXiv:2308.08155](https://arxiv.org/abs/2308.08155)：读 §4 Conversation Patterns（双 agent、群聊、嵌套对话）；回答“多个 agent 靠对话怎么分工、什么时候需要群聊或嵌套”。
- Hong et al., *MetaGPT* (2024)｜[arXiv:2308.00352](https://arxiv.org/abs/2308.00352)：读 Workflow 与 Structured Communications 两节；回答“消息板如何让不同角色按流程协作、共享哪些结构化信息”。
- Google, *Agent2Agent（A2A）Protocol（协议）*｜[GitHub](https://github.com/a2aproject/A2A)：读 Agent Card、Task 与 Discovery 部分；回答“跨组织、跨框架的 agent 如何发现彼此、传递任务并追踪进度”。
- Liu et al., *DyLAN* (2023)｜[arXiv:2310.02170](https://arxiv.org/abs/2310.02170)：读方法部分的两阶段 Forward/Backward Pass 与团队优化；回答“事先不知道谁合适时，如何按影响力自动组队”。
- Microsoft, *Magentic-One*｜[arXiv:2411.04468](https://arxiv.org/abs/2411.04468)：读系统架构一节中的 Orchestrator、Task Ledger 与 Progress Ledger；回答“任务账本如何记录进度并在停滞时重排”。
- Zhang et al., *G-Memory* (2025)｜[arXiv:2506.07398](https://arxiv.org/abs/2506.07398)：读方法部分的 Insight / Query / Interaction 三层图结构与检索流程；回答“多 agent 的共享记忆如何分层存储和检索”。
- Kim et al., *Towards a Science of Scaling Agent Systems* (2026)｜[arXiv:2512.08296](https://arxiv.org/abs/2512.08296)：读不同编排结构的对比与成本分析；回答“加更多 agent、换更复杂结构，什么时候真的带来收益”。
- Cemri et al. (2025)｜[arXiv:2503.13657](https://arxiv.org/abs/2503.13657)：读失败分类一节（System Design / Inter-Agent Misalignment / Task Verification）；回答“多 agent 失败出在系统设计、agent 间协作还是任务核验”。
- Khatua et al., *CooperBench* (2026)｜[arXiv:2601.13295](https://arxiv.org/abs/2601.13295)：读实验设置与 Expectation / Commitment / Communication 三类失败模式；回答“目标不冲突的两个 agent 为什么仍会协作失败”。

## 11. 一页速记

```text
拆不拆：任务可并行 · 上下文可切分 · 贡献可独立归属 → 多 agent；紧耦合 / 单 agent 已达标 → 单 agent
三个设计问题：Orchestration（编排，怎么跑）/ Communication（通信，怎么传话）/ Coordination（协调，工作区·任务切分·共享记忆）
编排四模式：Independent（独立，末尾聚合）/ Centralized（集中，编排者派活）/ Decentralized（分散，共享状态领活）/ Hybrid（混合，编排者 + worker 直连）
通信两方式：Handoff（转交控制权 + 全量历史）/ Agent-as-Tool（主编排者保留控制权，只传特定输入）
协调基础设施：Task Ledger（任务账本）· Shared Memory（共享记忆，知识图谱）· Worktree Isolation（工作树隔离）
典型失败：System design issues（系统设计问题）· Inter-agent misalignment（agent 间错位，推理与动作不一致）· Task verification（任务核验）；Expectation（预期错位）/ Commitment（承诺未兑现）/ Conformity（从众）/ 目标不相容
选型原则：先做强单 agent 基线，再增加 agent，并度量可核验增量
```

自检问题：

1. 这个任务是必须顺序依赖，还是可以切成并行、各自独立归属的子任务？
2. 每个设计决策属于编排、通信还是协调？瓶颈在哪一层？
3. 多 agent 相对单 agent 基线，带来了什么可度量、可核验的增量？
4. 如果把所有 agent 换成一个更强的模型，哪些问题会消失？哪些问题仍然存在？

## 12. 附录 A：选页说明（92 页中精讲 19 页）

讲义共 92 页，正文重点展开 19 页。选页标准是：这一页是否承载一个会影响工程判断的结论。

| 档 | 页数 | 判据 |
| --- | --- | --- |
| A 精讲 | 19 | 定义、收益与代价、选型判据、四类编排、两种通信、协调基础设施、典型失败 |
| B 合并 | 57 | 同类页或支撑例子，合并进正文或表格，不单独占小节 |
| C 略过 | 16 | 封面、公告、路线图、案例区与总结页 |

逐页归属（A 档逐页写理由，B/C 按区间合并）：

| 页 | 档 | 为什么 |
| --- | --- | --- |
| P01–P06 | C | 封面、公告、课程背景、学习目标与路线图，不承载本讲判断 |
| P07–P08 | B | 与 P09 重复的 System Complexity 示意，保留 P09 一张 |
| P09 | A | 复杂度四档总图，给全讲一个共同坐标 |
| P10 | A | MAS 定义与编排、通信、协调三个设计问题，全章骨架 |
| P11 | A | 四条收益，是后文判断“何时拆”的收益侧依据 |
| P12 | A | 五条代价，与 P11 配成选型成本侧 |
| P13 | B | 单 agent 有时表现更好的证据，正文 Q1 引用 |
| P14 | A | SAS vs MAS 选择标准，本讲核心决策表 |
| P15 | B | SAS vs MAS 对比页，并入 §2.4 |
| P16 | B | 章节过渡页 |
| P17 | A | 四类编排模式总览 |
| P18 | B | Independent 模式，并入 §3.1 与对比表 |
| P19 | A | 集中式 / Orchestrator：默认工程形态与瓶颈 |
| P20 | A | 分散式 / Swarm：共享状态领活与追踪代价 |
| P21 | B | Hybrid 模式，并入 §3.4 |
| P22 | A | 五种结构对比（内存复杂度、通信开销） |
| P23–P24 | B | 任务决定架构与成本排序，压缩为“小结｜四种编排模式”的结论 |
| P25–P29 | B | DyLAN 四页与模式总结，压缩为 §3.5 与四类模式总结 |
| P30–P35 | B | 通信开篇与 AutoGen 对话示例，作为 §4 背景 |
| P36 | A | Handoff 与 Agent-as-Tool 的入口分类 |
| P37–P38 | B | Handoff / Agent-as-Tool 单页细节，并入 §4.1–§4.3 |
| P39 | A | 两者三点对照：控制权、上下文、接管对象 |
| P40 | B | 消息板标题页，合并进 §4.4 |
| P41 | A | MetaGPT 消息板：结构化消息、订阅唤醒、角色 profile |
| P42–P44 | B | MetaGPT 续页与 HuggingFace、MoltBook 例子，留作背景 |
| P45–P49 | B | A2A 协议细节与通信总结，压缩为 §4.5 |
| P50–P51 | B | 协调与通信的区分页，合并进 §5 开头 |
| P52 | A | 协调两层框架：基础设施与协调模式 |
| P53 | A | Task Ledger：把任务状态从对话历史里拿出来 |
| P54–P56 | B | 任务账本续页、Magentic-One 与 Symphony 例子，合并进 §5.1 |
| P57–P61 | B | 共享记忆结构、G-Memory 三图谱与检索，压缩为 §5.2 |
| P62 | B | Worktree Isolation 标题页，与 P63 合并 |
| P63 | A | Worktree Isolation：工作区隔离与合并代价 |
| P64 | B | 涌现协调标题页，与 P65–P67 合并 |
| P65–P68 | B | Role Division、Resource Division、Negotiation 与总结，压缩为 §5.4 列表 |
| P69–P71 | B | 失败章节开篇与 Cemri 方法页，作为 §6 引入 |
| P72 | A | Cemri 三类失败归因 |
| P73 | B | The Curse of Coordination，作为协调代价背景 |
| P74–P75 | B | CooperBench 设置与“单 agent 同时做两件事”的结果，压缩为 §6.1 一段 |
| P76 | A | CooperBench 三种协作失败模式（Commitment 占 32%） |
| P77 | B | Behavioral Problems 过渡页 |
| P78 | A | Conformity 从众案例，多样性需要靠设计制造 |
| P79–P80 | B | Incompatible Goals 背景页，与 P81 合并 |
| P81 | A | Incompatible Goals 的极端行为，权限与退出条件需要显式设计 |
| P82 | B | Failures Summary，留作 §11 速记参考 |
| P83–P92 | C | 案例区（Engineering Swarm、worktree 同步、Lessons Learned）与总结、结束页；后续需要案例时可单独拆分 |

## 13. 附录 B：页面与时间码

下表是 A 档 19 页在录播里的首次出现位置，点时间码可直接跳到视频。时间码来自逐页底稿的页面匹配与转写对齐，页面切换会带来几秒误差；完整 92 页见[逐页对照底稿](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L08-multi-agent/page_speech.git.md)。

| 讲义页 | 主题 | 视频（首次出现） |
| --- | --- | --- |
| [P09](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L08-multi-agent/page_speech.git.md#p09--system-complexity) | System Complexity（复杂度四档） | [04:14](https://youtu.be/TlX_ft_PQIM?t=254) |
| [P10](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L08-multi-agent/page_speech.git.md#p10--what-is-a-multi-agent-system) | What is a Multi-Agent System?（定义与三问题） | [05:02](https://youtu.be/TlX_ft_PQIM?t=302) |
| [P11](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L08-multi-agent/page_speech.git.md#p11--benefits-of-multi-agent-systems) | Benefits of Multi Agent Systems（四条收益） | [05:36](https://youtu.be/TlX_ft_PQIM?t=336) |
| [P12](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L08-multi-agent/page_speech.git.md#p12--drawbacks-of-multi-agent-systems) | Drawbacks of Multi Agent Systems（五条代价） | [09:08](https://youtu.be/TlX_ft_PQIM?t=548) |
| [P14](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L08-multi-agent/page_speech.git.md#p14--when-to-use-sas-vs-mas) | When to use SAS vs MAS（选择标准） | [11:48](https://youtu.be/TlX_ft_PQIM?t=708) |
| [P17](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L08-multi-agent/page_speech.git.md#p17--overview) | Overview（四类编排总览） | [17:12](https://youtu.be/TlX_ft_PQIM?t=1032) |
| [P19](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L08-multi-agent/page_speech.git.md#p19--centralized-orchestrator) | Centralized (Orchestrator)（集中式） | [18:40](https://youtu.be/TlX_ft_PQIM?t=1120) |
| [P20](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L08-multi-agent/page_speech.git.md#p20--decentralized-swarm) | Decentralized (Swarm)（分散式/蜂群） | [20:02](https://youtu.be/TlX_ft_PQIM?t=1202) |
| [P22](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L08-multi-agent/page_speech.git.md#p22--comparison) | Comparison（五种结构对比） | [21:38](https://youtu.be/TlX_ft_PQIM?t=1298) |
| [P36](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L08-multi-agent/page_speech.git.md#p36--handoff-vs-agent-as-tool) | Handoff vs Agent-as-tool（两种通信入口） | [37:08](https://youtu.be/TlX_ft_PQIM?t=2228) |
| [P39](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L08-multi-agent/page_speech.git.md#p39--handoff-vs-agent-as-tool) | Handoff vs Agent-as-tool（三点对照） | [38:44](https://youtu.be/TlX_ft_PQIM?t=2324) |
| [P41](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L08-multi-agent/page_speech.git.md#p41--metagpt-hong-et-al-2024) | MetaGPT（消息板与角色协作） | [40:02](https://youtu.be/TlX_ft_PQIM?t=2402) |
| [P52](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L08-multi-agent/page_speech.git.md#p52--coordination) | Coordination（协调两层框架） | [56:36](https://youtu.be/TlX_ft_PQIM?t=3396) |
| [P53](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L08-multi-agent/page_speech.git.md#p53--task-ledger) | Task Ledger（任务账本） | [57:02](https://youtu.be/TlX_ft_PQIM?t=3422) |
| [P63](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L08-multi-agent/page_speech.git.md#p63--worktree-isolation) | Worktree Isolation（工作树隔离） | [64:26](https://youtu.be/TlX_ft_PQIM?t=3866) |
| [P72](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L08-multi-agent/page_speech.git.md#p72--why-do-multi-agent-systems-fail-cemri-et-al-2025) | Why Do Multi-Agent Systems Fail?（Cemri 三类归因） | [69:48](https://youtu.be/TlX_ft_PQIM?t=4188) |
| [P76](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L08-multi-agent/page_speech.git.md#p76--cooperbench-khatua-et-al-2026) | CooperBench（三种协作失败） | [72:46](https://youtu.be/TlX_ft_PQIM?t=4366) |
| [P78](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L08-multi-agent/page_speech.git.md#p78--conformity-zou-2026) | Conformity（从众） | [74:14](https://youtu.be/TlX_ft_PQIM?t=4454) |
| [P81](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L08-multi-agent/page_speech.git.md#p81--incompatible-goals-zou-2026--when-agents-are) | Incompatible Goals（目标不相容） | [76:46](https://youtu.be/TlX_ft_PQIM?t=4606) |

## 出处与素材

- 源讲：Stanford CS329Z *Engineering AI Agents* L08 Multi-Agent Systems（W05）
- 讲义 / 视频：[lecture08.pdf](https://web.stanford.edu/class/cs329z/slides/lecture08.pdf)｜视频：[youtu.be/TlX_ft_PQIM](https://youtu.be/TlX_ft_PQIM)
- 全页底稿：[92 页逐页对照](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L08-multi-agent/page_speech.git.md) · [全页索引](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L08-multi-agent/page_index.git.md)——每页一张图、讲义原文、视频原话与出现时段；本篇是在此之上的精讲。
- 课程位置：见[课程总目录](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/README.md)与[底稿总索引](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/01-page-index.md)。
- 许可：Stanford CS329Z 非官方中文改编；讲义、视频与页面图版权归 Stanford 及作者，不随仓库分发。
- 页面图为本地渲染产物，版权归 Stanford 及作者；`slides/` 不进公开仓库，公开阅读以飞书版为准。

---

**来源与版权**：讲义页版权归 Stanford University 及课程作者所有，此处仅用于中文学习批注，不单独传播原始讲义。英文引文按本地 ASR 原文摘录，只删语气词与重复，专有名词按课程写法统一；时间戳来自页面匹配与转写对齐，可能有几秒误差。
