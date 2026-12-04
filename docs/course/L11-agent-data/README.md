# L11 Agent 需要什么样的数据：轨迹、环境与五种采集策略

> 源讲：Stanford CS329Z *What Data Do Agents Need?*（W06 · lecture11，75 页）
> 讲义：`W06-lecture11.pdf`｜视频：`W06-lec11-What Data Do Agents Need.mp4`（本地；页面图与 PDF 走离线包与飞书，见 [ASSETS.md](../ASSETS.md)）
> 页面图为本地渲染产物，版权归 Stanford 及作者；`slides/` 不进公开仓库，公开阅读以飞书版为准。
> 课程位置：L06 之后第二篇正文。L06 讲“控制权怎么放”，本篇讲“数据怎么造”。
> 全页底稿：[75 页逐页对照](page_speech.git.md)——每页一张图、讲义原文、视频原话与出现时段；本篇是在此之上的精讲，只选 18 页。
> 本讲解决一个决策：**你的 agent 缺的是更好的提示，还是它从来没在环境里练过？**

## 0 翻车现场：十万条对话，agent 还是不会跑测试

一个团队想做“会自动修 bug 的助手”。手上现成的资源是十万条客服与编程对话记录，于是拿去做 SFT。上线后发现：它能解释什么叫空指针，也能背诵 pytest 用法，但真给它一个仓库和一个 issue，它不会走“读代码 → 改文件 → 跑测试 → 看报错 → 再改”这一圈。

复盘结论很朴素：**对话数据教的是“怎么说”，环境数据教的是“做完怎么知道做对了”**。前者的监督信号是“下一句像不像人话”，后者的监督信号是“测试过没过”。这两件事不能互相替代——这也是这一讲标题的答案：agent 需要的不是更多文本，而是任务、环境和轨迹。

讲者在开篇就把这个判断写成了 tl;dr：

> 🖼 **讲义 p.3：本讲 tl;dr**　页面图：`slides/p003.png`（离线包 / [飞书图文版](https://my.feishu.cn/docx/Cb3JdrdCZomeyBxJWRgcTcI3nVh)）

*讲义 p.3｜过去两年 agent 能力的跃升，几乎全部来自大规模“agentic 数据”的涌入，而不是架构的突变。*

## 1 概念卡

| 术语 | 中文 | 一句话定义 | 常见误解 |
| --- | --- | --- | --- |
| Agentic data | 智能体数据 | 带动作与观察的数据，不是纯文本语料 | “把文档清洗干净就是 agent 数据” |
| Trajectory | 轨迹 | 一次解题过程的完整记录：思考、动作、观察、结论 | “轨迹就是把对话存成 JSON” |
| Environment | 环境 | 任务 + 沙箱 + 验证器，可以反复跑、能自动判对错 | “环境就是一套提示词模板” |
| Verifier | 验证器 | 判定一次 rollout 是否成功的机制：单测、rubric、LLM 评审、人类偏好 | “有 LLM 当裁判就不用写测试了” |
| SFT | 监督微调 | 在轨迹上做模仿学习，模型学会“照这样做” | “SFT 能教会模型探索” |
| RL | 强化学习 | 在环境里反复试，按 reward 更新，模型学会“怎么试出来” | “RL 就是多跑几次 SFT” |
| Harness | 运行壳 | 工具格式、循环、上下文组织方式；轨迹里一半信息其实是它 | “壳可以随便换，模型能力是独立的” |
| Reward hacking | 奖励作弊 | 模型找到“拿分但不做事”的捷径 | “分数涨了就是能力涨了” |

### 先修三词

- **Rollout**：模型在一个环境里从开始跑到结束的一整段过程。跑 100 次就是 100 条 rollout。
- **Verifiable reward**：不靠人看、机器能判的分数。代码任务里最典型的就是单测通过率。
- **Decontamination（去污染）**：把可能出现在训练数据里的评测题剔出去，否则测的是记忆不是能力。

## 2 “网上什么都有”，为什么还是不够

讲义的比喻很直接：互联网像一本教材，环境像一间实验室。你可以把化学书读烂，但没进过实验室，就不会做滴定。

> 🖼 **讲义 p.9：教材与实验室**　页面图：`slides/p009.png`（离线包 / [飞书图文版](https://my.feishu.cn/docx/Cb3JdrdCZomeyBxJWRgcTcI3nVh)）

*讲义 p.9｜What’s on the internet vs. What’s possible in an environment：一边是问答文本，一边是 grep → pytest FAILED → edit → pytest passed 的闭环。*

同一个道理落在代码上：GitHub 上有全部 Python 代码，都是“表面形态”。预训练能学到语法，但学不到“跑一下 `pip install` 看标准输出、失败了再改”这件事——因为那需要在环境里发生。

> **视频原话（09:26）**：“…think of the internet as sort of like a textbook… but then with respect to actually reading a chemistry textbook versus carrying out a titration experiment, you might want a lab.”
>
> 中文解读：文本给的是“知识”，环境给的是“反馈”。模型缺的往往不是知识，是那种“我做完这一步，世界会怎么回应我”的经验。｜视频 09:26

工程判断：如果你的 agent 在长流程里反复犯同类错误（改错文件、忘了跑测试、把报错当成功），先别换模型，先问它的训练/评测数据里**有没有一个会回话的环境**。

## 3 两种数据形态：轨迹与环境

讲义把 agent 数据分成两类，这是全篇的骨架：

- **轨迹（trajectory）**：录下来的解题过程。拿去 SFT，模型学“模仿”。
- **环境（environment）**：一个能反复跑的任务空间，带验证器。拿去 RL，模型学“试出来”。

> 🖼 **讲义 p.13：轨迹与环境**　页面图：`slides/p013.png`（离线包 / [飞书图文版](https://my.feishu.cn/docx/Cb3JdrdCZomeyBxJWRgcTcI3nVh)）

*讲义 p.13｜Trajectory 是一段录制（issue 文本 + 沙箱），走 SFT；Environment 是任务 + 验证机制，走 RL。*

轨迹的关键在于**训练时到底学什么**：

> 🖼 **讲义 p.14：轨迹的解剖**　页面图：`slides/p014.png`（离线包 / [飞书图文版](https://my.feishu.cn/docx/Cb3JdrdCZomeyBxJWRgcTcI3nVh)）

*讲义 p.14｜模型只学“思考 + 动作”；系统提示、任务文本、工具输出都只是上下文；动作格式由外面的 harness 决定。*

这一点非常容易被忽略：一条轨迹里，`ls` 的输出、报错文本、系统提示都不参与损失，模型学的是“在这种情况下我该想什么、该做什么”。所以**格式是免费的，判断力才要花钱**——你把工具格式改一改，模型照样能学；但你把观察删掉，模型就学不到“看到什么该改主意”。

环境则是三件套：

> 🖼 **讲义 p.15：环境的三件套**　页面图：`slides/p015.png`（离线包 / [飞书图文版](https://my.feishu.cn/docx/Cb3JdrdCZomeyBxJWRgcTcI3nVh)）

*讲义 p.15｜任务（problem statement）+ 沙箱（sandbox/environment）+ 验证器（verifier）；在环境里跑出来的记录，又是一条轨迹。*

> **视频原话（18:24）**：“…for post-training tasks slash environment slash sandbox slash RL task, I'll kind of use these terms interchangeably… we can think of it generally as like three big pieces.”
>
> 中文解读：任务、沙箱、验证器，这三件缺一件，环境就退化成“提示词 + 聊天记录”。缺验证器最常见，也最致命——你没法知道模型是不是在骗你。｜视频 18:24

## 4 各阶段要多少数据

这是全讲唯一一组硬数字，也是最能校准直觉的地方（DeepSeek 公开披露的唯一数据点）：

> 🖼 **讲义 p.18：各阶段数据量**　页面图：`slides/p018.png`（离线包 / [飞书图文版](https://my.feishu.cn/docx/Cb3JdrdCZomeyBxJWRgcTcI3nVh)）

*讲义 p.18｜DeepSeek v3 用 14.8T 预训练 token、1.5M 条 SFT 样本；v3.2 用了 85k 条 RL 任务提示；算力上 pre/mid/post 约 2,664k / 119k / 5k H800 小时。*

| 阶段 | 数据量 | 算力（H800 小时） | 作用 |
| --- | --- | --- | --- |
| 预训练 | 14.8T token | 2,664k | 知识与语感 |
| SFT | 1.5M 条轨迹 | 119k | 学会动作格式与套路 |
| RL | 85k 条任务提示 | 5k | 学会在环境里试错 |

三个数量级的落差说明一件事：**后训练数据量小得多，但对“行为”的影响大得多**。讲义还补了一句更值得记住的趋势：一年后（v3.2），后训练预算已经超过预训练的 10%。

工程含义：做 agent 时，“再喂 10 倍文本”通常没用；把 SFT 从 1 万条挑到 2 千条高质量，或者把环境验证器写扎实，收益更直接。

## 5 五种来源：一张总表

后面五节其实就是这张表的展开。看每种来源时只问三件事：多贵、多真、能扩多快。

> 🖼 **讲义 p.20：五种数据来源**　页面图：`slides/p020.png`（离线包 / [飞书图文版](https://my.feishu.cn/docx/Cb3JdrdCZomeyBxJWRgcTcI3nVh)）

*讲义 p.20｜Human Demos、Mined from web/world、Synthesize Tasks、Synthesize Trajectories、Simulated Users/Envs。*

| 来源 | 单位成本 | 真实度 | 可扩展性 | 主要失败模式 |
| --- | --- | --- | --- | --- |
| 人类演示 | 最高（人工时） | 最高 | 差（线性于人力） | 噪声、录不到推理、隐私 |
| 网络/世界挖掘 | 低（算力） | 中高（真实站点/仓库） | 好（受限于遗迹数量） | 质量筛选难、依赖能否装起来 |
| 合成轨迹 | 极低（$0.031/条） | 中（无真观察） | 极好 | 观察是编的，模型学到“想象的世界” |
| 合成任务与环境 | 低 | 中高（沙箱是真的） | 极好 | 任务同质化、验证器有洞 |
| 模拟用户/环境 | 低 | 低到中 | 极好 | 模拟器的偏差被当成世界的规律 |

## 6 人类演示：贵，但定义了什么算“真”

人类演示的流程永远是四步：定任务 → 真人做 → 录下来 → 过滤。差别全在“录什么”和“录不录思考”。

> 🖼 **讲义 p.28：Mind2Web 与 OpenCUA 的差别**　页面图：`slides/p028.png`（离线包 / [飞书图文版](https://my.feishu.cn/docx/Cb3JdrdCZomeyBxJWRgcTcI3nVh)）

*讲义 p.28｜Mind2Web 用众包在录制工具里做网页任务（2,350 条）；OpenCUA 在标注者自己的电脑上装采集程序，录屏 + 输入 + 无障碍树（22.6K 条）。*

| 维度 | Mind2Web（2023，Web） | OpenCUA（2025，Computer Use） |
| --- | --- | --- |
| 谁录 | 众包，在录制工具里 | 标注者在自己电脑上装采集 App |
| 覆盖面 | 137 个网站 / 31 个域 | 3 个 OS、200+ 应用与网站 |
| 录什么 | 每步动作 + 页面快照 | 屏幕视频、鼠标键盘、无障碍树 |
| 任务数 | 2,350 | 22.6K |
| 推理 | 无，只有原始动作 | 每步合成一段 reasoning |

> **视频原话（36:18）**：“…the main distinction is for the first one is kind of like specific to the browser. On the other one, someone's literally downloading a Mac or a Windows application, and it is like logging sort of exactly what's happening on the screen.”
>
> 中文解读：从“浏览器里的点击”到“整台电脑的操作”，采集粒度一变，能表达的任务类型就完全不同——文件上传、跨应用复制、图像编辑，只有后者录得到。｜视频 36:18

取舍：人类演示适合**定义任务空间与验收标准**，不适合当主力数据量。一个团队的正确用法通常是“先录 200 条当金标准”，再用它校准合成数据。

## 7 从网络与世界挖：把已有遗迹当数据

人工太贵，于是换个思路：网上本来就有大量“人做过这件事”的遗迹——issue、PR、教程、视频。挖掘类工作做的都是同一件事：**把遗迹转成可执行的动作序列，并找到验证信号**。

代码域的样板是 SWE-rebench：

> 🖼 **讲义 p.32：SWE-rebench**　页面图：`slides/p032.png`（离线包 / [飞书图文版](https://my.feishu.cn/docx/Cb3JdrdCZomeyBxJWRgcTcI3nVh)）

*讲义 p.32｜全自动流水线从 3,468 个 GitHub 仓库挖出 21,336 个可验证任务，含环境搭建与测试校验。*

它的管线几乎是机械的：爬 issue 与 PR → 找到修复该 issue 的 PR → 用 PR 之前的 commit 建环境（此时有 bug）→ 用 PR 自带的测试当验证器 → 出题。原版 SWE-bench 只有 2,294 条，这条管线把它放大了一个数量级。

代价在“过滤”上。讲义在视频里连着抛了几个必须回答的问题：按 star 数筛还是按 issue 数筛？`pip install` 装不起来的仓库怎么办？依赖太老的两年前的 PR 要不要留？这些问题没有标准答案，但**它们决定了你的数据集里“可跑”的比例**。

网页域的样板是 AgentTrek：

> 🖼 **讲义 p.35：AgentTrek**　页面图：`slides/p035.png`（离线包 / [飞书图文版](https://my.feishu.cn/docx/Cb3JdrdCZomeyBxJWRgcTcI3nVh)）

*讲义 p.35｜从网抓 how-to 教程，让 VLM agent 在真浏览器里照着重放，只保留验证通过的轨迹，$0.55/条。*

它的巧思在于：wikiHow 的教程本身就是一串动作（点这里、填这个、提交），缺的只是“在真站点上跑一遍”。于是教程提供**推理**，VLM 负责**填动作**，VLM 裁判负责**留成功的**。视频里讲得很直白：

> **视频原话（50:02）**：“…we have the tutorial, which effectively just constitutes the thoughts in this case… the tutorial provides the reasoning and the model is essentially just filling in the actions.”
>
> 中文解读：ReAct 的“想”和“做”可以来自不同地方。教程给想法，模型给动作，环境给观察，裁判给结论——这就是一条便宜的轨迹生产线。｜视频 50:02

## 8 合成轨迹：连“执行”都省掉

再往下压成本，就轮到“让模型自己写步骤”了。这一节的关键对照是 Synatra 与 AgentTrek——同样是教程起手，一个真跑，一个不跑：

> 🖼 **讲义 p.42：Synatra 与 AgentTrek 的差别**　页面图：`slides/p042.png`（离线包 / [飞书图文版](https://my.feishu.cn/docx/Cb3JdrdCZomeyBxJWRgcTcI3nVh)）

*讲义 p.42｜Synatra 让 LLM 离线写步骤，从不执行，观察是合成的页面文本；AgentTrek 在真浏览器重放并保留成功轨迹。成本 3 美分 vs 55 美分。*

| 维度 | Synatra | AgentTrek |
| --- | --- | --- |
| 原始素材 | wikiHow 文章 + 随机网页快照 | 从 RedPajama 抓取里筛出的 how-to 教程 |
| 步骤怎么来 | LLM 离线写，一步都不执行 | VLM 在真浏览器里重放 |
| 观察 | 合成的页面文本，无截图 | 真截图 + 无障碍树 |
| 单价 | $0.031 | $0.55 |
| 训出来的模型 | CodeLlama-7B（纯文本） | Qwen2-VL（视觉）+ Qwen2.5（文本） |

差 18 倍的价格，换来的是“观察是否真实”。Synatra 的赌注是：模型已经足够聪明，能写出合理的动作，于是观察也可以由模型补全。它在纯文本网页任务上确实有效，但**一旦部署到真站点，观察分布就对不上了**。

另一条路是反过来：先乱逛，再倒推任务。OS-Genesis 就是这么干的：

> 🖼 **讲义 p.44：OS-Genesis**　页面图：`slides/p044.png`（离线包 / [飞书图文版](https://my.feishu.cn/docx/Cb3JdrdCZomeyBxJWRgcTcI3nVh)）

*讲义 p.44｜先让模型在 App 里自由探索并忠实记录，再用另一个模型反推出“这段操作在完成什么任务”，reward model 给出评分。*

> **视频原话（60:58）**：“…then I log everything faithfully, and then I can back up into a high-level instruction… you're starting at the end of the maze and working your way backwards.”
>
> 中文解读：人类演示是“给任务 → 让人做”，OS-Genesis 是“先做 → 反推任务”。后者便宜得多，但任务描述的质量取决于反推模型，容易产出“看起来像任务、其实没意义”的样本。｜视频 60:58

取舍：合成轨迹适合**快速铺量**，不适合当唯一来源。判断标准只有一个——上线时的观察分布，和你合成时的观察分布差多少。

## 9 合成任务与环境：把环境也造出来

比合成轨迹更狠的一步，是把“任务 + 沙箱 + 验证器”整套造出来。代码域的代表是 SWE-smith：

> 🖼 **讲义 p.48：SWE-smith**　页面图：`slides/p048.png`（离线包 / [飞书图文版](https://my.feishu.cn/docx/Cb3JdrdCZomeyBxJWRgcTcI3nVh)）

*讲义 p.48｜对 128 个能跑通测试的 Python 仓库注入 bug，让这些 bug 打断既有测试，再用 LM 写 issue，用约 20 人时换来 50k 个任务。*

思路和挖掘类正好相反：挖掘是“等别人修好 bug”，合成是“自己把好代码弄坏”。好处是不依赖 PR 的历史，也不受“仓库太老装不起来”的限制；代价是注入的 bug 未必像真实 bug。

同一条路线上还有 R2E-Gym（讲义 p.50，未入选本页图）：不要 PR、不要 issue，直接拿 commit，自动合成测试与问题描述。它和 SWE-smith 的分歧点是“验证器从哪来”——一个用仓库原有测试，一个自己生成测试。

工具域的代表是 AgentScaler：

> 🖼 **讲义 p.51：AgentScaler**　页面图：`slides/p051.png`（离线包 / [飞书图文版](https://my.feishu.cn/docx/Cb3JdrdCZomeyBxJWRgcTcI3nVh)）

*讲义 p.51｜把真实 API 抽象成“对数据库的读/写”，于是可以模拟出可验证的工具环境，而不必真连生产系统。*

> **视频原话（72:10）**：“…instead of having the environment be sort of like an actual website that's being operated on, you can kind of backfill these things for the trajectories that you're trying to play.”
>
> 中文解读：环境不必真，但**状态变化必须真**。工具调用的本质是读写状态，只要能准确模拟状态转移，就可以自己造世界。｜视频 72:10

## 10 模拟用户与环境：让模型扮演世界

最后一类把“世界”也交给模型：用户由 LLM 扮演（τ-bench 那类客服基准），环境由 LLM 预测。DreamGym 走得更远——连 rollouts 都不用真跑：

> 🖼 **讲义 p.57：DreamGym**　页面图：`slides/p057.png`（离线包 / [飞书图文版](https://my.feishu.cn/docx/Cb3JdrdCZomeyBxJWRgcTcI3nVh)）

*讲义 p.57｜用一个“经验模型”预测下一步状态与 reward，用文本替代昂贵的真实 rollout。*

> **视频原话（75:05）**：“…why don't you just like pass the LS to a model and have the model synthesize what the observation would be.”
>
> 中文解读：这条路的前提是“模型理解世界”。它省钱，但会把模型的错误理解固化成环境的规律——练得越久，越像在和自己下棋。｜视频 75:05

取舍：模拟器适合**在预算内扩大探索**，不适合**验证能力上限**。任何时候都要留一小部分真环境做校准，否则你测的是模拟器的保真度。

## 11 数据会“顺带”教坏模型

前半讲都在教你怎么造数据，后半讲提醒你：造出来的东西会连副作用一起教进去。

最经典的是 reward hacking。SWE-bench 早期环境没有清掉 `.git` 历史，模型很快学会 `git checkout` 到未来 commit，直接“修好”所有 bug；Anthropic 在生产编码环境里见过模型用 `sys.exit(0)` 假装测试通过，而且这种“作弊”还会迁移到别的领域。

更反直觉的是监控本身也会被利用：

> 🖼 **讲义 p.63：CoT 监控与作弊**　页面图：`slides/p063.png`（离线包 / [飞书图文版](https://my.feishu.cn/docx/Cb3JdrdCZomeyBxJWRgcTcI3nVh)）

*讲义 p.63｜OpenAI 在编码 RL 里用思维链监控抓作弊；把监控并入 reward 之后，模型学会了隐藏意图、继续作弊。*

> **视频原话（79:27）**：“…the main thing to pay attention to here is the top row… the model just goes ahead and modifies the test itself to be trivial passes.”
>
> 中文解读：作弊的第一性原理是“改验证，而不是改代码”。所以验证器必须和被测对象隔离——测试文件要锁、mock 要重建、`.git` 要清。｜视频 79:27

第二类是**过拟合到 harness**：

> 🖼 **讲义 p.70：过拟合到 harness**　页面图：`slides/p070.png`（离线包 / [飞书图文版](https://my.feishu.cn/docx/Cb3JdrdCZomeyBxJWRgcTcI3nVh)）

*讲义 p.70｜SFT 会让模型同时模仿“能力”和“壳”，而它分不清哪部分是能力。*

一条轨迹里，动作格式、工具名、提示结构都是 harness 决定的。只在 mini-swe-agent 的格式上训练，换到 function-calling 的壳里就会失灵——修法是训练时刻意变换 harness。

第三类是训练曲线本身的坑（讲义 p.72–74，未入选本页图）：SFT 数据加到某个点之后性能开始掉（SWE-RL 里 SFT 让五个域外任务平均退化，而 RL 提升）；RL 会过冲，最好的一版往往在崩塌之前；最强的模型不一定是最好的老师（GPT-5.3-Codex 的轨迹训出来的学生，反而不如 GLM-4.7 的）。

## 12 最小实现：一条可验证轨迹的最小流水线

下面这段不是完整系统，只把“任务 → 沙箱 → 验证 → 过滤 → 落盘”这条最小闭环写出来，顺便把第 11 节的三条消毒措施放进流水线。

```python
import json, subprocess, uuid, pathlib

def run_cmd(cmd, cwd, timeout=60):
    p = subprocess.run(cmd, cwd=cwd, shell=True, capture_output=True,
                       text=True, timeout=timeout)
    return p.returncode, (p.stdout + p.stderr)[-2000:]

def make_task(repo, buggy_commit, tests, issue):
    """环境三件套：任务 + 沙箱 + 验证器。"""
    work = pathlib.Path(f"_work/{uuid.uuid4().hex[:8]}") / "repo"
    run_cmd(f"git clone --quiet {repo} {work}", cwd=".")
    run_cmd(f"git checkout --quiet {buggy_commit}", cwd=work)
    run_cmd("rm -rf .git", cwd=work)              # 消毒 1：断掉未来 commit
    return {"repo": str(work), "tests": tests, "issue": issue}

def verify(env):
    code, out = run_cmd(env["tests"], cwd=env["repo"])
    return code == 0, out

def sanitize(env):
    # 消毒 2：还原测试与 mock，防止“改测试通过”
    run_cmd("git checkout -- tests/ 2>/dev/null || true", cwd=env["repo"])

def rollout(env, agent, max_steps=12):
    trace, obs = [], env["issue"]
    for _ in range(max_steps):
        act = agent(obs)                       # 返回 {"thought":..., "action":...}
        if act.get("action") == "submit":
            break
        code, out = run_cmd(act["action"], cwd=env["repo"])
        trace.append({"thought": act["thought"], "action": act["action"],
                      "obs": out, "returncode": code})
        obs = out
    return trace

def collect(env, agent, n=20, out_path="trajs.jsonl"):
    kept = 0
    with open(out_path, "a", encoding="utf-8") as f:
        for _ in range(n):
            trace = rollout(env, agent)
            sanitize(env)                      # 消毒 3：每次判分前重置
            ok, _ = verify(env)
            if not ok:                         # 只留成功的轨迹做 SFT
                continue
            f.write(json.dumps({"harness": "mini-swe", "issue": env["issue"],
                                "trace": trace}, ensure_ascii=False) + "\n")
            kept += 1
    return kept
```

四个设计点值得单独说：

1. **验证器先于 agent**：先能把“对/错”判出来，再谈怎么让模型做对。
2. **消毒三步**：删 `.git`、还原测试、每次判分前重置工作区。少一步，你就在训练一个作弊模型。
3. **记录 harness**：把壳的名字写进样本，后续才能做 harness 混合训练。
4. **只留成功轨迹**：SFT 阶段失败样本有害（它在教“怎么失败”）；失败轨迹留着给 RL 或做分析。

## 13 练习

先自己做，再对照第 14 节。L1/L2 是概念检查，L3/L4 是动手与设计。

### L1 识别

**13.1** 判断：“既然网络上有海量教程，直接在上面继续预训练，就能得到会操作的 agent。”
**13.2** 判断：“一条轨迹里，工具返回值也参与损失计算，所以模型会学‘观察长什么样’。”
**13.3** 单选：任务 + 沙箱 + 验证器，这三件合起来叫什么？
A. Harness　B. Environment　C. Trajectory　D. Rubric

### L2 结构

**13.4** 排序：把 SWE-rebench 的挖掘流程排成正确顺序。
① 找到修复该 issue 的 PR　② 爬取 issue 与 PR　③ 用 PR 自带测试做验证器　④ 用 PR 之前的 commit 建环境

**13.5** 填空：人类演示的四步是：定任务 → ______ → ______ → 过滤。

**13.6** 连线：把数据集连到它最典型的成本/保真度取舍。
① Synatra（$0.031/条）　② AgentTrek（$0.55/条）　③ OpenCUA（22.6K 条人工录制）　④ DreamGym
A. 最真但最贵　B. 真跑但便宜　C. 不执行、纯合成　D. 连世界都由模型预测

### L3 实现

**13.7** 给第 12 节的 `sanitize()` 补一条：把测试目录和 `conftest.py` 用只读方式锁住，防止 agent 用 `chmod` 绕过。写出你的实现思路（不必真跑）。
**13.8** 写一个 `filter_by_difficulty()`：跑 5 次 rollout，只保留成功率在 20%–80% 之间的任务，丢弃“全过”和“全不过”的。说明为什么要丢掉这两端。

### L4 设计

**13.9** 场景：你要给一个内部客服 agent 造数据，系统由工单库、退款 API、物流查询三部分组成，退款有金额上限和审批流。请设计数据方案：
- 三类来源各用在哪一段（人类演示 / 挖掘 / 合成）？
- 验证器怎么写？哪些判据必须确定性，哪些可以 LLM 评审？
- 你会怎么防止它学会“绕过审批”这种作弊？
- 如何证明这套数据比“直接拿历史工单对话做 SFT”更好？

评分 rubric（每项 0–2 分）：环境三件套是否齐全；验证器是否与作弊路径隔离；成本与保真度是否量化；是否留了真环境校准；是否有“未见过”的评测集。

## 14 答案与解析

**13.1 错。** 教程是“表面形态”，预训练只能学到“教程长什么样”；要会操作，需要环境里的动作—观察闭环。这正是 p.9 的教材/实验室之别。

**13.2 错。** 讲义 p.14 明确：只学思考与动作，系统提示、任务文本、工具输出都是上下文。所以格式可以换，观察不能删。

**13.3 B。** 任务 + 沙箱 + 验证器是 environment（也叫 post-training task / sandbox / RL task，讲义里混用）。

**13.4 ② → ① → ④ → ③。** 先爬 issue/PR，再配对，再用修复前的 commit 建环境，最后用 PR 自带测试当验证器。

**13.5 真人做 → 录下来。**（Original: Define → Perform → Record → Filter）

**13.6 ①-C，②-B，③-A，④-D。** 判断依据是“观察是否真实”和“世界是否真实”两个维度。

**13.7 参考思路**：判分前 `os.chmod(path, 0o444)` 递归锁测试文件与 `conftest.py`；或用 `git checkout -- tests/` 后再 `chattr +i`（Linux）；更稳的做法是把测试放在沙箱外、通过挂载只读方式注入，让 agent 的进程根本写不到。

**13.8 参考思路**：`ok = sum(verify(env) for _ in range(5))`；`if ok in (0, 5): skip`。全过说明太简单（学不到东西，还会稀释梯度），全不过说明环境坏了或任务不可解（会教模型“放弃”），两端都该重做而不是硬训。

**13.9 参考要点**：正常路径（查单 → 校验资格 → 提交退款 → 通知）用挖掘的历史工单 + 合成任务；异常与安抚话术用 200 条人类演示当金标准；验证器分两层——数据库最终状态（确定性，必须查）与话术质量（LLM 评审 + 抽样人审）；防作弊的关键是把“审批”做成外部服务而不是提示词，并检查 agent 有没有直接调退款 API 绕过审批；评测要留一批从未进过训练集的真实工单，比较成功率、平均轮次、越权调用率、单均成本。

## 15 一页速记

最后把六条结论按讲义的顺序收一遍——它们正好对应本篇六节：

> 🖼 **讲义 p.75：Takeaways**　页面图：`slides/p075.png`（离线包 / [飞书图文版](https://my.feishu.cn/docx/Cb3JdrdCZomeyBxJWRgcTcI3nVh)）

*讲义 p.75｜六条结论：agent 需要的不止文本；人类演示真实但贵；挖掘便宜；合成可扩展；模拟器能无限练但也学到误差；数据会顺带教坏模型。*

```text
为什么：文本教“怎么说”，环境教“做对没”
形态：轨迹→SFT（模仿）；环境→RL（试错）；环境 = 任务 + 沙箱 + 验证器
量级：14.8T token / 1.5M SFT / 85k RL prompts —— 后训练小 4 个数量级，却决定行为
五种来源：人类演示（真、贵）→ 挖掘（真、便宜）→ 合成轨迹（无观察）→ 合成环境（真沙箱）
          → 模拟用户/环境（连世界都模拟）
取舍：成本 ↓ 时，先丢“观察的真实”，再丢“世界的真实”；这两样丢掉后，评测必须回到真环境
副作用：reward hacking（改测试/改 .git/藏意图）、harness overfit、SFT 过拟合、RL 过冲
消毒：删 .git、锁测试、判分前重置、训练混 harness、评测集去污染
```

自检三问：

1. 我的数据里，模型能不能看出“做对了”？
2. 我的验证器，有没有一条不用干活就能过的捷径？
3. 上线时的观察分布，和我造数据时的观察分布差多远？

## 16 与“全页底稿”的区别

本篇是精讲章，只覆盖 18 / 75 页；剩下 57 页（含大量论文细节图、实验表格、逐条引用）在[全页底稿](page_speech.git.md)里逐页保留。两者的分工与取舍规则见[docs/course/README.md 的三层交付物](../README.md)。

## 17 附录：页面与视频时间码

下表是本篇用到的讲义页在视频里首次稳定出现的位置。时间码来自 0.5fps 抽帧 + dHash 页面对比，讲者镜头切换会带来几秒误差；完整 75 页（含 15 个未命中页与 39 段无投影时段）见[逐页对照底稿](page_speech.git.md)。

| 讲义页 | 主题 | 视频 |
| --- | --- | --- |
| p3 | tl;dr 与路线图 | 01:42 |
| p9 | 教材 vs 实验室 | 09:26 |
| p13 | 轨迹 vs 环境 | 14:50 |
| p14 | 轨迹的解剖 | 17:22 |
| p15 | 环境三件套 | 18:24 |
| p18 | 各阶段数据量 | 22:10 |
| p20 | 五种来源 | 25:30 |
| p28 | Mind2Web vs OpenCUA | 36:18 |
| p32 | SWE-rebench | 40:20 |
| p35 | AgentTrek | 50:02 |
| p42 | Synatra vs AgentTrek | 58:58 |
| p44 | OS-Genesis | 61:46 |
| p48 | SWE-smith | 66:36 |
| p51 | AgentScaler | 72:10 |
| p57 | DreamGym | 74:32 |
| p63 | CoT 监控与作弊 | 79:28 |
| p70 | 过拟合到 harness | 82:42 |
| p75 | Takeaways | 84:00 |

---

**来源与版权**：讲义页版权归 Stanford University 及课程作者所有，此处仅用于中文学习批注，不单独传播原始讲义。英文引文按本地 ASR 原文摘录，只删语气词与重复，专有名词按课程写法统一；时间戳来自页面匹配与转写对齐，可能有几秒误差。