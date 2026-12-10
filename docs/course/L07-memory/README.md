# L07 Agent 记忆架构：存什么、何时取、怎么存

> 《Agent 工程进阶——Stanford CS329Z 中文改编》 · L07
> 本讲解决：一个跨会话、面向用户的 agent，哪些信息该进记忆、什么时候触发存取、用什么载体存；并能判断一套记忆方案的失败条件与评测口径。

<details>
<summary>本讲目录（15 节，点击展开）</summary>

- 0. 一个熟悉的翻车现场
- 1. 概念卡
- 2. 没有记忆会丢什么，记住了又换来什么
- 3. 记忆的类型：工作、情景、语义、程序
- 4. 用什么存：文件系统、数据库、知识图谱
- 5. 四种记忆架构模式
- 6. 怎么评测一套记忆是否有用
- 7. 仍未解决的问题
- 8. 最小实现：一个带三层记忆的最小记忆器
- 9. 练习
- 10. 答案与解析
- 11. 延伸阅读
- 12. 一页速记
- 13. 附录：页面与视频时间码
- 出处与素材

</details>

## 0. 一个熟悉的翻车现场

设想一个日程助手：用户周一让它安排一次跨部门会议，周五回来接着聊“把上回那个会改到下周”。如果助手没有记忆，它不知道“上回那个会”是哪场、定在谁、有哪些约束；于是每轮都要重新交代背景，偏好（“别在上午十点前排会”）也会在会话之间丢掉。更隐蔽的是第三种：对话一长，助手忘了最初的目标，中途跑偏。

团队的第一反应常是“换个更大的模型”。但复盘下来，问题往往不在模型容量，而在**记忆架构没有被当成一个需要设计的对象**：哪些是当前上下文、哪些要落长期存储、取回时按什么口径召回，都没有定下来。

这一讲给出的不是“给 agent 加个向量库”，而是一套分层的判断词汇：先区分记忆类型，再选存储载体，再看四种记忆架构模式各自解决什么失败，最后落到“怎么评测一套记忆是否真的有用”。

## 1. 概念卡

| 术语 | 中文 | 一句话定义 | 常见误解 |
| --- | --- | --- | --- |
| Working memory | 工作记忆 | 当前上下文窗口里模型正在看到、推理和操作的全部内容 | “工作记忆就是长期记住的事实” |
| Episodic memory | 情景记忆 | 过去行为的轨迹：工具调用、观察、历史会话的原始日志 | “情景记忆是提炼后的用户画像” |
| Semantic memory | 语义记忆 | 关于世界、用户偏好、一般知识的事实性条目 | “语义记忆和模型预训练知识是一回事” |
| Procedural memory | 程序性记忆 | 可作用于工作记忆、决定行为的规则与技能，即“怎么做” | “程序性记忆也是一种事实” |
| Parametric / Context memory | 参数记忆 / 上下文记忆 | 信息是写进模型权重，还是临时放进上下文窗口 | “微调过就等于长期记忆已经生效” |

### 先修三词

如果你刚接触 agent，先把这三个词分清，后面的架构才不会看晕：

- **Context window（上下文窗口）**：这一次调用里模型能看到的全部 token 预算。系统提示、历史消息、工具定义、工具返回都占额度，不是免费的记忆。
- **Retrieval（取回）**：长期存储里按相似度、元数据或关键词检索出条目，再拼回工作记忆；取回什么、取回多少，本身就是设计决策。
- **Memory controller（记忆管理器）**：负责决定写入哪类记忆、何时检索、淘汰旧内容的工程件，是 harness 的一部分，而不是模型自己长出来的。

### 1.1 常见误解 Q&A（纠偏卡）

**Q1：把所有历史对话都存进长期记忆，agent 就不会忘。**
不对。全留只抬高召回、上下文与维护成本；条目一多，陈旧事实和矛盾记录会成为召回噪声。记忆是否有用，取决于取回口径、冲突更新与过期清理，而不是存了多少。错在把“留存”当成了“记住”。

**Q2：语义记忆和模型预训练里记住的知识，是一回事。**
落点不同。参数记忆写在模型权重里（来自预训练或微调）；上下文记忆从外部存储取回、临时拼进工作窗口。两者在可回溯、可纠错、可删除上的能力都不一样，不能互相替代。

**Q3：程序性记忆也是一种事实，存进语义库就够了。**
不是。事实回答“世界和用户是什么”，程序回答“这件事怎么做”；两者形态与调用方式不同。混在一起，技能检索会被事实条目稀释，环境漂移时也不易单独更新或淘汰。

## 2. 没有记忆会丢什么，记住了又换来什么

讲义把“记忆为什么必要”拆成三类损失，再对应到三类收益。

*讲义 p.9｜Problems without memory：loss of procedure / knowledge / progress。*

- **Loss of procedure（丢流程）**：没有记忆时，每轮交互都要重新交代任务怎么做，上一轮摸出来的步骤留不下来。
- **Loss of knowledge（丢知识）**：偏好、规则这类跨会话事实会在会话之间丢失，例如“删我邮件之前先问我”。
- **Loss of progress（丢进度）**：对话越长，助手越容易忘记会话开头的目标，丢掉已确认的指令与状态。

*讲义 p.10｜Benefits：personalization / learning from experience / statefulness。*

对应三类收益：**个性化**（学到用户偏好）、**从经验学习**（一次会话形成的技能以后复用）、**有状态**（可以接着上次未完成的事继续做）。

> **视频原话（02:56）**：“There's loss of procedure. So every time you're interacting with the agent, you have to re-instruct it on what to do if you don't have memory.”
>
> 中文解读：流程丢失不是“记性不好”，而是上一轮沉淀下来的操作步骤没有落到任何可复用的位置；换模型解决不了这个结构问题。｜[原片](https://youtu.be/qh5tP6PBZ6U?t=176)

> **工程判断**：先问“这条信息是只在本次会话有用，还是跨会话要留”，再决定要不要写长期存储。把临时状态全落库，会同时背上召回成本、陈旧信息和隐私负担。

## 3. 记忆的类型：工作、情景、语义、程序

讲义借用 CoALA 的认知架构分类，把记忆分成四类。区分它们的标准是**信息形态**：是当前推理内容，还是历史轨迹，还是提炼事实，还是可执行规则。

*讲义 p.17｜Working Memory：typically the context window，包含 observations、goals、user input、internal reasoning。*

**工作记忆**就是当前上下文窗口：模型此刻看到并在推理的内容，包括观察、目标、用户输入和内部推理。窗口之外的东西，不经过取回就进不了工作记忆。

*讲义 p.19｜Semantic Memory：facts about the world、user preferences、general knowledge。*

**语义记忆**存的是事实性条目：世界知识、用户偏好、一般常识。它通常是经过提炼、可以直接引用的条目，而不是整段历史对话。

*讲义 p.20｜Procedural Memory：the set of rules applied on top of the working memory to determine the agent's behavior；本质是 agent 的技能。*

**程序性记忆**是“怎么做”：可作用于工作记忆、决定行为方式的规则与技能。讲义用一份 Markdown 技能文件举例——品牌色怎么用、如何改出符合规范的演示文稿，这类规则写进技能文件供调用。

> **视频原话（08:13）**：“The working memory is typically the context window. It's what the agent currently sees and is reasoning over and acting on. And this includes things like observations, goals, user input, internal reasoning.”
>
> 中文解读：工作记忆的边界是“当前窗口可见”，不是“重要与否”。历史轨迹和长期事实必须先取回、进入窗口，才会成为这一轮的工作记忆。｜[原片](https://youtu.be/qh5tP6PBZ6U?t=493)

### 3.1 参数记忆 vs 上下文记忆

讲义另给了一条 AI 特有的区分：信息记在什么地方。

*讲义 p.21｜Parametric：built into the model weights；Context：added to the model context。*

- **参数记忆（parametric）**：知识写进模型权重。语义类来自预训练，程序类表现为指令遵循能力；也可以用微调继续往里加知识或技能。情景记忆一般不放在权重里。
- **上下文记忆（context）**：从某处取回后临时拼进工作窗口。取回的可以是事实、技能或历史会话，由记忆管理器安排进上下文。

> **视频原话（17:14）**：“The difference between parametric and context memory is where is the information memorized? In parametric memory, this is built into the model weights.”
>
> 中文解读：判断一条信息是参数记忆还是上下文记忆，只看落点——权重里，还是临时窗口里。两者更新成本、可回溯性和可纠错性都不同，不能混为一谈。｜[原片](https://youtu.be/qh5tP6PBZ6U?t=1034)

## 4. 用什么存：文件系统、数据库、知识图谱

类型定下来之后，要选底层载体。讲义给了三种最常见的做法，差别在检索口径与默认层级。

*讲义 p.26｜Filesystem：every memory is a file；hierarchy by default；grep / ls 等 bash 命令即存取方式。*

**文件系统**把每条记忆当成一个文件，默认带目录层级；读写用熟悉的 shell 命令（grep、ls）检索。它直观、可人工审阅，适合技能文件、规则这类结构化条目；代价是规模大了以后，靠目录和命令检索不够稳。

*讲义 p.27｜Database：vector database / SQLite；metadata search；exact term lookup 用 BM25。*

**数据库**可以是向量库做相似度检索，也可以用 SQLite 一类关系库存元数据做条件查询；精确词项查找用 BM25。这里的检索思路与 RAG 一课相通：embedding 相似、元数据过滤、关键词匹配各管一类需求。

*讲义 p.28｜Knowledge Graph（Zep）：episodes / entities / communities 三层，抽取实体与关系并做 LLM 聚类摘要。*

**知识图谱**以实体和关系组织记忆：从对话里抽实体、建关系，再按关联做聚类和摘要，检索时先命中实体与社区摘要。它适合关系链复杂、需要沿边推理的场景，代价是建图与维护成本更高。

> **视频原话（23:13）**：“The first one is a file system. You can treat every memory as a file. And we let the agent manage its own memories. This is actually nice because it's adding some level of hierarchy by default.”
>
> 中文解读：文件系统的优势是“默认就有层级、人和 agent 都能直接读”，不是因为它检索能力最强。选型时按信息形态和检索口径来，不按流行度来。｜[原片](https://youtu.be/qh5tP6PBZ6U?t=1393)

## 5. 四种记忆架构模式

讲义把具体方案归成四类模式：从经验里学流程、分层记忆、反思式巩固、记忆维护。它们不是互相替代的技术清单，而是分别针对不同的记忆失败。

### 5.1 模式一：从经验中学习流程（Learning Procedures）

代表工作是 Voyager 的技能库：把过去成功的轨迹沉淀成可复用的技能条目，后续任务先检索相关技能再行动。

*讲义 p.33｜Skill Library：在 102 次提示迭代后造出钻石工具；没有技能库时只能到铁工具。*

讲义给的对照很直接：有技能库时，agent最终能在 102 次迭代内造出钻石工具；没有技能库，只能做到铁工具。沉淀下来的不是整段轨迹，而是可复用的程序性条目。

> **视频原话（36:06）**：“Eventually the agent progresses all the way to crafting diamond tools in 102 prompt iterations. But this was only possible by building on top of the skill library. Without the skill library, it only ever made it to iron tools.”
>
> 中文解读：技能库的收益是“把成功经验转成下次可直接调用的流程”，而不是把历史对话全塞进上下文。｜[原片](https://youtu.be/qh5tP6PBZ6U?t=2166)

**局限**：这套程序性记忆对动态环境不够稳健——底层环境一变，沉淀下来的步骤就可能过时；技能文件可以由 agent 自行更新，是缓解这个张力的一条路径。

> **视频原话（43:25）**：“If you follow the exact methods of Voyager and Agent Workflow Memory, it's not very good for robust behavior in dynamic environments. If the underlying environment changes quite a bit, then your procedures become outdated.”
>
> 中文解读：程序性记忆假设“过去可行的步骤以后还可行”。环境漂移时，固化的步骤反而会成为错误依据；要配套过期判定与更新机制。｜[原片](https://youtu.be/qh5tP6PBZ6U?t=2605)

### 5.2 模式二：分层记忆层级（Tiered Memory）

代表工作是 MemGPT：给 LLM 一套工具来管理自己的记忆，把工作上下文、对话历史队列、归档长期存储和回忆存储分层安排。

*讲义 p.44｜MemGPT：context window / working context / FIFO queue / archival storage / recall storage。*

MemGPT 的关键思路是让模型用工具读写自己的记忆：上下文将满时，最旧的消息先被挤出；归档存储长期事实与世界知识，回忆存储更接近情景记忆，被挤出的消息先落到回忆存储，再做精确串查找。

> **视频原话（44:20）**：“The key insight in the MemGPT paper is to give the LLM tools to manage its own memory.”
>
> 中文解读：分层不是把信息分文件夹就完了，而是让记忆读写成为一组可调工具；淘汰、归档、取回都有明确位置。｜[原片](https://youtu.be/qh5tP6PBZ6U?t=2660)

### 5.3 模式三：反思式巩固（Reflective Memory）

代表工作是 Generative Agents：agent在模拟环境里积累交互历史、形成目标并采取行动，记忆流先保留原始记录，再经反思提炼成更高层的结论。

*讲义 p.53｜Generative Agents：模拟多个有工作历史、能设定目标并行动的agent。*

反思式巩固的核心是“存之前先想一遍”：不是把发生过的事原样堆进去，而是对轨迹做归纳，提炼出可指导后续行为的反思条目。这与 L06 讲过的 Reflexion 一脉相承——收益来自评估信号，不来自“反省一下”这个动作本身。

> **视频原话（55:34）**：“Let's simulate these generative agents that will have a working history of their interactions with other agents. They can have goals and take actions within this world.”
>
> 中文解读：反思记忆建立在完整轨迹之上；先有可回溯的历史记录，后续的提炼和纠偏才有依据。｜[原片](https://youtu.be/qh5tP6PBZ6U?t=3334)

### 5.4 模式四：记忆维护（Memory Maintenance）

代表工作是 Mem0：后台工作流持续从消息里抽取实体与关系，检测冲突并自动更新记忆，保持知识库与最新对话一致。

*讲义 p.64｜Mem0：entity extractor + relationship generator；冲突检测与更新；ADD / UPDATE / DELETE / NOOP 四类动作。*

记忆维护把“写进去之后怎么办”当成常驻问题：新条目要判断是新增、更新、删除还是不动作；发现旧条目与最新事实冲突时，要能回收或覆盖，而不是让矛盾条目并存。

> **视频原话（66:23）**：“Behind the scenes, we have an entity extractor and a relationship generator from all the things we find in the message. And this works with the ZEP knowledge graph, where we can detect conflicts and resolve them with updates.”
>
> 中文解读：长期记忆会自然腐化，维护机制负责去重、消冲突和过期清理；没有这一层，库里条目越多，召回噪声越大。｜[原片](https://youtu.be/qh5tP6PBZ6U?t=3983)

## 6. 怎么评测一套记忆是否有用

讲义先给评测准则（desiderata），再看四个基准。记忆评测最容易自欺：对话太短、问题太直接、答案不可核验，就分不出记忆系统的好坏。

*讲义 p.68｜Desiderata：Realistic / Long-context / Challenging / Verifiable。*

四条准则：**真实**（记忆来源与查询都贴近真实使用）、**长上下文**（短对话测不出记忆作用）、**有难度**（太容易区分不出失败）、**可核验**（能判断系统是否答对）。

*讲义 p.70｜LoCoMo：面向 LLM agent超长程会话记忆的多任务基准。*

讲义重点提到 LoCoMo：在大量模拟长对话上做多任务记忆评测。另一类如 MemoryArena，则在具体协作场景（如组队旅行规划）里考察agent跨会话维持信息的能力。

> **视频原话（67:14）**：“We care that these agent benchmarks are realistic. The memory source, the haystack, and also the queries should reflect real usage. We care that it's long context requires memory, because if it's not long enough, then we're not really benchmarking memory at all. We care that they're challenging, and we care that they're verifiable.”
>
> 中文解读：一套记忆方案的分数，必须在长程、真实、可核验的设置下才有意义；短对话上的高分，说明不了长期记忆的能力。｜[原片](https://youtu.be/qh5tP6PBZ6U?t=4034)

## 7. 仍未解决的问题

讲义把开放挑战收在两处，它们直接影响产品形态，而不只是模型选型。

**取舍记什么、忘什么**：记忆刚形成时，未来是否有用是未知的。全留会抬高召回、上下文与维护成本；忘又可能丢掉以后有用的证据。像“上午十点前开会别排”这种玩笑式偏好，该不该记、记成多硬的约束，本身就是难点。

*讲义 p.97：未来相关性在写入时未知；保留一切增加检索、上下文与维护成本。*

**信任、隐私与用户控制**：记忆库可能被注入投毒条目。讲义举例，程序性记忆里若存了不安全驾驶的描述，被看似良性的触发条件召回后，agent就可能出现意料之外的行为。这要求记忆来源可追溯、可删除、可由用户控制。

*讲义 p.98：向记忆库注入 poisoned memories；程序性记忆里的不安全描述被召回后影响行为。*

> **视频原话（74:57）**：“The future relevance of information is unknown when the memory is created. Keeping everything increases the retrieval, context, and maintenance costs. And forgetting can obviously remove useful evidence that could have been useful in the future.”
>
> 中文解读：记忆取舍没有“全留最安全”这一说；写入时就要定重要性、过期条件和用户可撤销的范围。｜[原片](https://youtu.be/qh5tP6PBZ6U?t=4497)

## 8. 最小实现：一个带三层记忆的最小记忆器

下面这段代码不接真实向量库，只演示四个关键决策：**工作记忆（当前窗口）、情景记忆（原始轨迹日志）、语义记忆（事实条目）、按关键词/元数据取回**；并保留写入分类与召回上限。接上任意 `llm()` 和持久化后端即可跑。

```python
import re, time

class MinimalMemory:
    """working / episodic / semantic 三层；取回按关键词命中 + 元数据过滤。"""

    def __init__(self, recall_limit=5):
        self.working = []          # 工作记忆：当前窗口内容
        self.episodic = []         # 情景记忆：原始轨迹条目
        self.semantic = {}         # 语义记忆：key -> {fact, tags, ts}
        self.recall_limit = recall_limit

    def add_observation(self, obs: str, goal: str = ""):
        # 新观察先进入工作记忆，同时留一条情景轨迹
        self.working.append({"role": "observation", "text": obs, "goal": goal})
        self.episodic.append({"text": obs, "goal": goal, "ts": time.time()})

    def save_fact(self, key: str, fact: str, tags=None):
        # 语义记忆：同 key 视为更新，避免矛盾条目并存
        self.semantic[key] = {"fact": fact, "tags": tags or [], "ts": time.time()}

    def recall(self, query: str, kind="semantic"):
        # 取回按词命中 + 标签过滤，截断到 recall_limit；不保证语义相似
        tokens = set(re.findall(r"[\w\u4e00-\u9fff]+", query.lower()))
        pool = self.semantic.items() if kind == "semantic" else self.episodic
        hits = []
        for item in pool:
            text = item[1].get("fact", item[1].get("text", ""))
            tags = item[1].get("tags", [])
            if tokens & set(re.findall(r"[\w\u4e00-\u9fff]+", text.lower())) or \
               any(t in query.lower() for t in tags):
                hits.append((item[1].get("ts", 0.0), text))
        hits.sort(reverse=True)
        return [t for _, t in hits[: self.recall_limit]]

    def compact_working(self, keep=6):
        # 工作记忆过长时只保留最近 keep 条；被压缩的内容若重要应先转语义记忆
        if len(self.working) > keep:
            self.working = self.working[-keep:]
```

四个决策分别对应四类失败：工作记忆膨胀 → 截断；轨迹丢失 → 情景日志；事实矛盾 → 同 key 更新；召回噪声 → 命中排序与上限。真实系统还要加：向量相似度检索、重要性打分、过期淘汰、记忆来源与删除入口。

## 9. 练习

> 想单独刷题：[习题册 EXERCISES.md](EXERCISES.md)；答案在本章下一节，点开折叠查看。

先自己做，把答案写在纸上或编辑器里，再对照第 10 节。L1/L2 是概念检查，L3/L4 是动手与设计，不要跳着只看答案。

### L1 识别

**9.1** 判断：“工作记忆就是模型长期记住的用户事实。”
**9.2** 判断：“把历史对话全存进长期记忆，就能保证下次不会忘。”
**9.3** 单选：用户偏好、世界知识这类提炼后的事实，最接近哪类记忆？
A. Working　B. Episodic　C. Semantic　D. Procedural

### L2 结构

**9.4** 填空：CoALA 分类里，决定 agent “怎么做”的规则与技能属于 ______ 记忆。
**9.5** 连线：把载体连到最匹配的检索口径。
① 知识图谱 → A. 沿实体与关系检索，可聚类摘要
② 文件系统 → B. 目录层级，grep / ls 直接存取
③ 数据库 → C. 向量相似 / 元数据条件 / BM25 精确词项
**9.6** 排序：MemGPT 式分层从当前到长期，正确顺序是哪一组？
A. 归档存储 → 工作上下文 → 对话历史队列 → 回忆存储
B. 工作上下文 → 对话历史队列 → 回忆存储 → 归档存储

### L3 实现

**9.7** 给 `MinimalMemory.save_fact` 补一个冲突检测：新事实与旧事实标签相同但表述矛盾时，记录一条待人工复核，不要直接覆盖。
**9.8** 给 `recall` 增加一个 `tag` 过滤参数：只返回带指定标签的条目；无标签时返回全部命中。

### L4 设计

**9.9** 场景：一个面向用户的多日程助手，要跨会话记住用户偏好、历史安排和已确认的流程。请设计记忆方案：
- 三类信息分别落在哪种记忆、用什么载体？
- 什么时候写入、什么时候取回，由谁触发？
- 哪些信息必须可删除、可撤销？失败条件与陈旧判定是什么？
- 你怎么评测这套记忆比“不带长期记忆”更好？

评分 rubric（每项 0–2 分）：记忆类型与信息形态是否对应；存储载体选择是否有检索口径依据；写入/取回触发是否明确；隐私与可删除是否覆盖；评测是否长程、真实、可核验。

## 10. 答案与解析（点击展开）

<details>
<summary>第 9.1 题答案</summary>

**错。** 工作记忆是当前上下文窗口里正在看到和推理的内容；长期记住的用户事实属于语义记忆。错在把“可见”当成“长期保留”。

</details>

<details>
<summary>第 9.2 题答案</summary>

**错。** 全量保存只增加了召回、上下文与维护成本；取回口径、冲突更新和过期清理缺位时，旧条目反而成为噪声。记忆有用不等于存得越多越好。

</details>

<details>
<summary>第 9.3 题答案</summary>

**C。** 提炼后的用户偏好与世界知识是语义记忆；情景记忆保留原始轨迹，程序性记忆存可执行规则。

</details>

<details>
<summary>第 9.4 题答案</summary>

**程序性（procedural）。** 它是可作用于工作记忆、决定行为方式的规则与技能，回答“怎么做”。

</details>

<details>
<summary>第 9.5 题答案</summary>

**①-A，②-B，③-C。** 判断依据是检索口径：关系链走图谱，层级浏览走文件，相似/条件/精确词项走数据库。

</details>

<details>
<summary>第 9.6 题答案</summary>

**B。** 从当前工作上下文，到对话历史 FIFO 队列，再到回忆存储与归档长期存储；越往后越脱离当前窗口。

</details>

<details>
<summary>第 9.7 题答案</summary>

**参考思路**：写入前按标签分组，若新旧条目标签相同且互相否定（关键词/否定词冲突），把旧条目移入 `pending_review` 并标记来源与时间，新条目先挂起；保留旧版本便于回滚。注意不要在没有判据时自动覆盖。

</details>

<details>
<summary>第 9.8 题答案</summary>

**参考思路**：`def recall(self, query, kind="semantic", tag=None)`：遍历命中项后，若 `tag` 不为空且 `tag not in item["tags"]` 则跳过；`tag` 为空保持原逻辑。返回前仍走排序与 `recall_limit` 截断。

</details>

<details>
<summary>第 9.9 题答案</summary>

**参考要点**：偏好与一般事实落语义记忆，历史安排与轨迹落情景记忆，可复用流程落程序性记忆；载体按检索口径选（事实用数据库/文件，关系复杂用图谱）。写入在事实确认或流程跑通后触发，取回在相关任务开始、上下文将满时触发，由记忆管理器调度。偏好、联系方式、历史安排必须可查看、可删除、可撤销；陈旧判定结合环境变化与时间衰减。评测分“无长期记忆 vs 有”两套，用长程、真实场景查询，核验命中率、召回相关性与错误坚持率，而不是短对话上的单次答对率。

</details>

## 11. 延伸阅读

- Sumers et al., *Cognitive Architectures for Language Agents (CoALA)* (2024)：读记忆分类与工作/情景/语义/程序四类的对应关系。
- Packer et al., *MemGPT* (2024)：看分层记忆与让 LLM 用工具管理记忆的设计。
- Park et al., *Generative Agents* (2023)：读记忆流与反思提炼的结构，注意它建立在完整轨迹之上。
- Wang et al., *Voyager* (2023)：看技能库如何把成功轨迹沉淀成可复用流程。
- Chhikara et al., *Mem0* (2025)：重点看冲突检测与 ADD / UPDATE / DELETE / NOOP 维护动作。
- Maharana et al., *LoCoMo* (2024)：了解长程会话记忆基准的任务构造与可核验口径。
- Rasmussen et al., Zep 知识图谱：看实体/关系抽取与社区摘要的召回路径。

## 12. 一页速记

```text
为什么需要：丢流程 / 丢知识 / 丢进度 → 个性化 / 经验复用 / 有状态
记忆类型：工作（当前窗口）/ 情景（轨迹日志）/ 语义（事实条目）/ 程序（规则技能）
参数 vs 上下文：信息写进权重，还是临时放回窗口
存储载体：文件系统（层级+命令检索）/ 数据库（相似·元数据·BM25）/ 知识图谱（实体关系+摘要）
四种模式：学流程（Voyager 技能库）/ 分层（MemGPT）/ 反思巩固（GenAgents）/ 记忆维护（Mem0 消冲突）
评测准则：真实 · 长上下文 · 有难度 · 可核验
开放挑战：记什么忘什么、信任隐私与用户控制
```

自检三问：

1. 这条信息属于哪类记忆，是只在本轮有用，还是跨会话要留？
2. 我的记忆取回按什么口径，旧条目冲突时由谁更新、谁能删除？
3. 评测是不是在长程、真实、可核验的设置下做的，而不是短对话单次答对？

## 13. 附录：页面与视频时间码

下表是本讲用到的讲义页在视频里首次稳定出现的位置，点时间码可直接跳转。时间码来自 0.5fps 抽帧 + dHash 页面对比，讲者镜头切换会带来几秒误差。完整 103 页（含未命中页与无投影时段）见[逐页对照底稿](page_speech.git.md)。

| 讲义页 | 主题 | 视频 |
| --- | --- | --- |
| p9 | 无记忆的三类损失 | [02:50](https://youtu.be/qh5tP6PBZ6U?t=170) |
| p10 | 记忆的三类收益 | [04:20](https://youtu.be/qh5tP6PBZ6U?t=260) |
| p17 | 工作记忆 | [08:00](https://youtu.be/qh5tP6PBZ6U?t=480) |
| p19 | 语义记忆 | [09:46](https://youtu.be/qh5tP6PBZ6U?t=586) |
| p20 | 程序性记忆 | [10:42](https://youtu.be/qh5tP6PBZ6U?t=642) |
| p21 | 参数 vs 上下文记忆 | [17:02](https://youtu.be/qh5tP6PBZ6U?t=1022) |
| p26 | 文件系统记忆 | [23:12](https://youtu.be/qh5tP6PBZ6U?t=1392) |
| p27 | 数据库记忆 | [24:22](https://youtu.be/qh5tP6PBZ6U?t=1462) |
| p28 | 知识图谱记忆 | [25:08](https://youtu.be/qh5tP6PBZ6U?t=1508) |
| p33 | Voyager 技能库 | [35:54](https://youtu.be/qh5tP6PBZ6U?t=2154) |
| p41 | 程序性记忆的局限 | [43:14](https://youtu.be/qh5tP6PBZ6U?t=2594) |
| p44 | MemGPT 分层记忆 | [44:20](https://youtu.be/qh5tP6PBZ6U?t=2660) |
| p53 | Generative Agents 反思记忆 | [55:22](https://youtu.be/qh5tP6PBZ6U?t=3322) |
| p64 | Mem0 记忆维护 | [66:22](https://youtu.be/qh5tP6PBZ6U?t=3982) |
| p68 | 记忆评测准则 | [67:12](https://youtu.be/qh5tP6PBZ6U?t=4032) |
| p70 | LoCoMo 基准 | [67:44](https://youtu.be/qh5tP6PBZ6U?t=4064) |
| p89 | MemoryArena 场景 | [72:20](https://youtu.be/qh5tP6PBZ6U?t=4340) |
| p97 | 记什么忘什么 | [74:56](https://youtu.be/qh5tP6PBZ6U?t=4496) |
| p98 | 信任隐私与用户控制 | [75:42](https://youtu.be/qh5tP6PBZ6U?t=4542) |

---

## 出处与素材

- 源讲：Stanford CS329Z *Agent Memory Architectures*（Wed Oct 14）
- 讲义 / 视频：[lecture07.pdf](https://web.stanford.edu/class/cs329z/slides/lecture07.pdf)｜视频：[youtu.be/qh5tP6PBZ6U](https://youtu.be/qh5tP6PBZ6U)
- 全页底稿：[103 页逐页对照](page_speech.git.md)——每页一张图、讲义原文、视频原话与出现时段；本篇是在此之上的精讲。
- 课程位置：L06 设计模式之后；记忆类型与上下文工程承接 L06 的上下文工程，多智能体与评测在后续讲次展开，见[课程地图](../00-blueprint.md)。
- 许可：Stanford CS329Z 非官方中文改编；讲义、视频与页面图版权归 Stanford 及作者，不随仓库分发。
- 页面图为本地渲染产物，版权归 Stanford 及作者；`slides/` 不进公开仓库，公开阅读以飞书版为准。

---

**来源与版权**：讲义页版权归 Stanford University 及课程作者所有，此处仅用于中文学习批注，不单独传播原始讲义。英文引文按本地 ASR 原文摘录，只删语气词与重复，专有名词按课程写法统一；时间戳来自页面匹配与转写对齐，可能有几秒误差。
