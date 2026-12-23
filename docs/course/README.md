# 《Agent 工程进阶 ——Stanford CS329Z 中文改编》 / Engineering AI Agents: Chinese Rewrite

> 课程全称：**Agent 工程进阶——Stanford CS329Z 中文改编**（简称「Agent 工程进阶」）
>
> 源课：Stanford CS329Z *Engineering AI Agents*（Fall 2026）
>
> 不是逐讲翻译，而是按“决策点 → 讲义证据 → 视频原话 → 最小实现 → 练习”重写的中文进阶课。
>
> 读法：先看下面「一眼看全课」和「学习路径」，再按讲次进入精讲章；每章末尾有机考题，答案折叠。

## 一眼看全课

| 全页底稿 | 精讲章 | 逐页讲稿 | 更新至 |
| --- | --- | --- | --- |
| L01–L19（L14/L16 无讲义 PDF，出讲座要点笔记）页级索引齐全，17 讲底稿索引 + 2 篇要点笔记已上飞书 | 17 篇成文，17 篇讲稿已对齐（L01–L13、L15、L17、L18、L19） | 17 讲已对齐 | 2026-12-23 |

## 精讲章目录

### 逐页讲稿已对齐（17 篇）

| 讲 | 什么时候读它 | 讲义（PDF / 页图包） | 视频 | 仓库：精讲章 · 习题 · 底稿 · 讲稿 | 飞书镜像 |
| --- | --- | --- | --- | --- | --- |
| **L01** 导论：什么是 Agent | 把“Agent”拆开看清楚——它由哪些部件组成、历史从哪来、工作流和 Agent 的分界在哪，以及做 agent 工程最容易踩的可靠性、安全与评测坑。 | 71 页 · [PDF](https://my.feishu.cn/file/URahb9bg0oGMjmx9xF5cl1wknJg) · [页图包](https://my.feishu.cn/drive/folder/DYhIfnaIBlaoGDdX2UbcvR1YnpD) | [视频](https://my.feishu.cn/file/Nrv3bQs1LomyvixEFV1crk3XnNd) | [精讲章](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L01-introduction/README.md) · [习题 9 题](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L01-introduction/EXERCISES.md) · [底稿](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L01-introduction/page_index.git.md) · [讲稿](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L01-introduction/page_speech.git.md) | [精讲章](https://my.feishu.cn/docx/VmBXdkapHoeOBExgOeUcAv4Vnzh) · [底稿索引](https://my.feishu.cn/docx/CAHFdA34DoVGhdxUZBycWBIQnGL) · [讲稿](https://my.feishu.cn/docx/IPkzdqLs6oFo0bxg3TncHxULnJg) |
| **L02** 给构建者的 LLM 基础 | 站在 LLM 栈最高层，看懂现代大模型的核心设计取舍——概率建模、解码策略、架构、训练三段式、推理瓶颈，以及这些取舍如何反过来约束 agent 的用法。 | 176 页 · [PDF](https://my.feishu.cn/file/OkTdbJ6nDoD8mHx19Ljcu0IFnxF) · [页图包](https://my.feishu.cn/drive/folder/DYhIfnaIBlaoGDdX2UbcvR1YnpD) | [视频](https://my.feishu.cn/file/UpxabVfEuo4t1rx9diJcqAA6n4c) | [精讲章](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L02-llms-for-builders/README.md) · [习题 9 题](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L02-llms-for-builders/EXERCISES.md) · [底稿](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L02-llms-for-builders/page_index.git.md) · [讲稿](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L02-llms-for-builders/page_speech.git.md) | [精讲章](https://my.feishu.cn/docx/TRTQdGEtCo34HuxzStMcZD6en3e) · [底稿索引](https://my.feishu.cn/docx/S3K5deQH8oTZnCxZzIlc6r8inYg) · [讲稿](https://my.feishu.cn/docx/N8oOdFkw2oqRbXxZr3CcZ9amnY8) |
| **L03** 检索增强生成（RAG） | RAG 管线从索引到检索再到生成的完整链路——分块与上下文检索、稀疏/稠密/晚交互检索器怎么选、怎么评分，以及把检索变成 agent 回路里的一个动作。 | 63 页 · [PDF](https://my.feishu.cn/file/KgilbhXIAoEk6sxUqDqcm3VnnQe) · [页图包](https://my.feishu.cn/drive/folder/DYhIfnaIBlaoGDdX2UbcvR1YnpD) | [视频](https://my.feishu.cn/file/Ck6ubrNpCo9hPyxEXM5carPNn6e) | [精讲章](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L03-rag/README.md) · [习题 9 题](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L03-rag/EXERCISES.md) · [底稿](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L03-rag/page_index.git.md) · [讲稿](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L03-rag/page_speech.git.md) | [精讲章](https://my.feishu.cn/docx/DS41d66vMoZSmZxUMVHc43nqnbf) · [底稿索引](https://my.feishu.cn/docx/F1mNdNbEkopFLLxF0t0cpmpfnVd) · [讲稿](https://my.feishu.cn/docx/BdVfdMMBSoQJ4UxFLxSczVC6nJh) |
| **L04** 工具调用 | 模型为什么需要外部工具、工具怎么被学会调用（从自监督到海量 API）、工具接口怎么标准化（REST / Function Calling / MCP），以及怎么评测工具调用的可靠性与幻觉。 | 68 页 · [PDF](https://my.feishu.cn/file/XLTZbT4ofoV8yuxZQCvcp4SLnze) · [页图包](https://my.feishu.cn/drive/folder/DYhIfnaIBlaoGDdX2UbcvR1YnpD) | [视频](https://my.feishu.cn/file/D7TcbvEhDonmmJxljngc0vm3ngb) | [精讲章](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L04-tool-use/README.md) · [习题 9 题](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L04-tool-use/EXERCISES.md) · [底稿](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L04-tool-use/page_index.git.md) · [讲稿](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L04-tool-use/page_speech.git.md) | [精讲章](https://my.feishu.cn/docx/XEDXdUU1HomMpNxsa3BcLmIon9b) · [底稿索引](https://my.feishu.cn/docx/WIh3dWAJOohlyfx72xzcfkoYnXd) · [讲稿](https://my.feishu.cn/docx/Ar57dvt4joRcDgxzOM7cOcAvn8b) |
| **L05** 框架与编排 | 把模型调用、工具、程序逻辑拼成可靠 AI 系统时，框架抽象帮你省掉哪些底层细节；DSPy / LangGraph 各自用什么抽象；什么是 agent harness；长程运行为什么需要编排与遥测。 | 132 页 · [PDF](https://my.feishu.cn/file/MiF9bAJmnoEsgUx0LmZcnt1gnud) · [页图包](https://my.feishu.cn/drive/folder/DYhIfnaIBlaoGDdX2UbcvR1YnpD) | [视频](https://my.feishu.cn/file/RJixbrMsMoceiwxfafTcdiMBnrT) | [精讲章](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L05-frameworks/README.md) · [习题 9 题](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L05-frameworks/EXERCISES.md) · [底稿](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L05-frameworks/page_index.git.md) · [讲稿](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L05-frameworks/page_speech.git.md) | [精讲章](https://my.feishu.cn/docx/Myh8dZAg4ovNpYxC2rschIuLnAg) · [底稿索引](https://my.feishu.cn/docx/DfS4dBUWtojNiBxoHdGcsrbcnIb) · [讲稿](https://my.feishu.cn/docx/KqJkdG8cpoXnUbxbtgMcifN1nRc) |
| **L06** Agent 设计模式 | 你正犹豫：这个需求该写成固定 workflow，还是放手让 agent 自己决策？ | 20 / 86 页 · [PDF](https://my.feishu.cn/file/GfNBbZwesoT09cxxwYWcwUfynte) · [页图包](https://my.feishu.cn/drive/folder/DYhIfnaIBlaoGDdX2UbcvR1YnpD) | [视频](https://my.feishu.cn/file/Blgdbqw6CoFe10xRpEoc41NNnpR) | [精讲章](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L06-design-patterns/README.md) · [习题 9 题](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L06-design-patterns/EXERCISES.md) · [底稿](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L06-design-patterns/page_index.git.md) · [讲稿](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L06-design-patterns/page_speech.git.md) | [精讲章](https://my.feishu.cn/docx/Z2y8duZjsoUjiOxgVqHcuouvn0d) · [底稿索引](https://my.feishu.cn/docx/AQGRdPgHbouNtWx14nHcFJ1Wnxf) · [讲稿](https://my.feishu.cn/docx/MxMedwAZuogjyRxLCiGcBAren5e) |
| **L07** Agent 记忆架构 | 一个跨会话、面向用户的 agent，哪些信息该进记忆、什么时候触发存取、用什么载体存；并能判断一套记忆方案的失败条件与评测口径。 | 103 页 · [PDF](https://my.feishu.cn/file/R5JUb15xToUiQcxASuCcqVITnPe) · [页图包](https://my.feishu.cn/drive/folder/DYhIfnaIBlaoGDdX2UbcvR1YnpD) | [视频](https://my.feishu.cn/file/MtMMbv9EBovkirxHQKZcSJ0hndc) | [精讲章](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L07-memory/README.md) · [习题 9 题](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L07-memory/EXERCISES.md) · [底稿](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L07-memory/page_index.git.md) · [讲稿](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L07-memory/page_speech.git.md) | [精讲章](https://my.feishu.cn/docx/SHjEde6KzoxuQtxt6PQcm3Yanie) · [底稿索引](https://my.feishu.cn/docx/AWyKd3sjfoUMwgxWSqdcYMGwnfd) · [讲稿](https://my.feishu.cn/docx/YhF4dYGfBoWbkOxA1TOc4BLynNe) |
| **L08** 多智能体系统 | 一个任务该不该拆成多个 agent，拆开后谁来派活、彼此怎么传话、工作区怎么隔离。给定一个系统，能说清它属于哪种编排模式，并指出它的协调代价与典型失败模式。 | 92 页 · [PDF](https://my.feishu.cn/file/ULAqbMHjtof63exQWIZcvHAWnzp) · [页图包](https://my.feishu.cn/drive/folder/DYhIfnaIBlaoGDdX2UbcvR1YnpD) | [视频](https://my.feishu.cn/file/WO1sbyfPdoFxJrxMAZ6cX5uFn2d) | [精讲章](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L08-multi-agent/README.md) · [习题 9 题](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L08-multi-agent/EXERCISES.md) · [底稿](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L08-multi-agent/page_index.git.md) · [讲稿](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L08-multi-agent/page_speech.git.md) | [精讲章](https://my.feishu.cn/docx/DKyJdmgBLoooQmxhZKBcnm9Fnvd) · [底稿索引](https://my.feishu.cn/docx/FrPrdqf64oOe9Sx4fARc6gAGnhh) · [讲稿](https://my.feishu.cn/docx/Y1EndueghoCT5GxG8Zhc0CGynnh) |
| **L09** 优化 | 系统“差一点”时，该改 prompt 与示例、该动权重，还是让 agent 自己在实验里试？给出选层判据、三条路的成本与失效条件，以及一套可复用的“自举 + 组合搜索”循环。 | 20 / 125 页 · [PDF](https://my.feishu.cn/file/QpbdbRoTCoc7pnxmLiec19ulnBh) · [页图包](https://my.feishu.cn/drive/folder/DYhIfnaIBlaoGDdX2UbcvR1YnpD) | [视频](https://my.feishu.cn/file/CB5fb0Q60oLptgxI4CTcPqXcnzA) | [精讲章](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L09-optimization/README.md) · [习题 9 题](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L09-optimization/EXERCISES.md) · [底稿](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L09-optimization/page_index.git.md) · [讲稿](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L09-optimization/page_speech.git.md) | [精讲章](https://my.feishu.cn/docx/WU8ld1jgposPvlx7dutcm0z0nHc) · [底稿索引](https://my.feishu.cn/docx/U8nxdGOz9o2GOixyJByc5aXRno9) · [讲稿](https://my.feishu.cn/docx/O9a4df2FdoBn9jxjqa2cJhK9nNe) |
| **L10** Terminal-Bench 客座 | agent 时代的“事实来源”从代码变成了评测。一套能落地的 agent 评测基准长什么样：任务怎么写、环境怎么隔离、验证器怎么防作弊、基础设施怎么做到可复现。 | 64 页 · [PDF](https://my.feishu.cn/file/OL1lbiOYMoD3EGx4yykc2PeVnnf) · [页图包](https://my.feishu.cn/drive/folder/DYhIfnaIBlaoGDdX2UbcvR1YnpD) | [视频](https://my.feishu.cn/file/AuFFbP6Lrob38CxHZj3cwFT6nxw) | [精讲章](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L10-terminal-bench/README.md) · [习题 9 题](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L10-terminal-bench/EXERCISES.md) · [底稿](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L10-terminal-bench/page_index.git.md) · [讲稿](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L10-terminal-bench/page_speech.git.md) | [精讲章](https://my.feishu.cn/docx/FyuBdLXTio4dxnxuUr4cndBonCd) · [底稿索引](https://my.feishu.cn/docx/I76EdA0Bzo87cWxhcPmcM5L8ny7) · [讲稿](https://my.feishu.cn/docx/EUFDdc1xVox6Pzxpdk5ckh7gnxh) |
| **L11** Agent 需要什么数据 | 团队要训练 / 微调一个 agent，却不知道该收哪些轨迹和环境数据？ | 18 / 75 页 · [PDF](https://my.feishu.cn/file/MHz0b5EkNoNy0UxKHfLcpD41nte) · [页图包](https://my.feishu.cn/drive/folder/DYhIfnaIBlaoGDdX2UbcvR1YnpD) | [视频](https://my.feishu.cn/file/EbHFbI2NNofhPNxAxg4cjoYpned) | [精讲章](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L11-agent-data/README.md) · [习题 9 题](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L11-agent-data/EXERCISES.md) · [底稿](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L11-agent-data/page_index.git.md) · [讲稿](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L11-agent-data/page_speech.git.md) | [精讲章](https://my.feishu.cn/docx/LYyPdl4Yno6QrWxMumKcc58LnHh) · [底稿索引](https://my.feishu.cn/docx/HV4pdLPEKoZhUhxrzVhc30Pcn4b) · [讲稿](https://my.feishu.cn/docx/Cb3JdrdCZomeyBxJWRgcTcI3nVh) |
| **L12** 数据选择与质量 | 任务和轨迹造起来已经很便宜，难的是决定留什么。判断一个候选任务/轨迹该不该进训练集，识别“通过测试但靠作弊”的示范，并在“小而精”与“大规模”之间选对阶段策略。 | 70 页 · [PDF](https://my.feishu.cn/file/CfaUb73AzoEQVvxCGAxcAMNHnmg) · [页图包](https://my.feishu.cn/drive/folder/DYhIfnaIBlaoGDdX2UbcvR1YnpD) | [视频](https://my.feishu.cn/file/KMXfbuAWvoelXIxD55bcARl6nTe) | [精讲章](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L12-data-selection/README.md) · [习题 9 题](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L12-data-selection/EXERCISES.md) · [底稿](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L12-data-selection/page_index.git.md) · [讲稿](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L12-data-selection/page_speech.git.md) | [精讲章](https://my.feishu.cn/docx/AXDIdMLwZovHiYxHiPkcWi1Fnpd) · [底稿索引](https://my.feishu.cn/docx/JJ77dEA1voMO9txmyEPcamR8nkc) · [讲稿](https://my.feishu.cn/docx/KyVQdWaACojNyMx1noLcZPjVnSe) |
| **L13** 评测与基准设计 | 你要给团队立一套评测规矩，又怕分数好看其实是自欺？ | 44 / 71 页 · [PDF](https://my.feishu.cn/file/RkEbbo7XmoNlaAxi1Y5cHXeInnb) · [页图包](https://my.feishu.cn/drive/folder/DYhIfnaIBlaoGDdX2UbcvR1YnpD) | [视频](https://my.feishu.cn/file/GMo7bozp4osTQyxJZGucc9LCnue) | [精讲章](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L13-evaluation/README.md) · [习题 4 题](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L13-evaluation/EXERCISES.md) · [底稿](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L13-evaluation/page_index.git.md) · [讲稿](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L13-evaluation/page_speech.git.md) | [精讲章](https://my.feishu.cn/docx/FAQfdcovZo8hcRxtaACcP2VWnlh) · [底稿索引](https://my.feishu.cn/docx/VjD1dIZpEo2V9rx7uNVcDUoYnYc) · [讲稿](https://my.feishu.cn/docx/I24rd2zOCoreLJxZCmwcmHMIneh) |
| **L15** 判分：判官、偏见与 pass^k | 自动评测的分数涨了，你怎么证明它没在自欺——该用代码判、人判还是模型判，模型判官偏在哪、怎么去偏，以及“跑五次中两次”该报 pass@k 还是 pass^k。 | 88 页 · [PDF](https://my.feishu.cn/file/DdRGbzgLzowpw3xCgWBcl2SsncN) · [页图包](https://my.feishu.cn/drive/folder/DYhIfnaIBlaoGDdX2UbcvR1YnpD) | [视频](https://my.feishu.cn/file/Y3VJbakeMomp6oxPneAcncvrnRh) | [精讲章](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L15-llm-as-judge/README.md) · [习题 9 题](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L15-llm-as-judge/EXERCISES.md) · [底稿](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L15-llm-as-judge/page_index.git.md) · [讲稿](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L15-llm-as-judge/page_speech.git.md) | [精讲章](https://my.feishu.cn/docx/ESwbdujU0oOWZ4xrGN3cPakZnMc) · [底稿索引](https://my.feishu.cn/docx/AVO7d88ncopavPx8IQqcWETJn9f) · [讲稿](https://my.feishu.cn/docx/EKIqdx7uMovBVLxoudVc47Icnoh) |
| **L17** Agent 安全与护栏 | 把 agent 放进真实环境前，先画出威胁模型：它会怎么自己翻车、会被人从哪个入口下指令（issue 正文、网页、工具返回值），以及谁能在哪一层拦住。 | 64 页 · [PDF](https://my.feishu.cn/file/EcSnbXNExoLonKx8wdxclAOwn4g) · [页图包](https://my.feishu.cn/drive/folder/DYhIfnaIBlaoGDdX2UbcvR1YnpD) | [视频](https://my.feishu.cn/file/HSo2bro86oJSHZxynENcsXHunib) | [精讲章](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L17-safety/README.md) · [习题 9 题](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L17-safety/EXERCISES.md) · [底稿](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L17-safety/page_index.git.md) · [讲稿](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L17-safety/page_speech.git.md) | [精讲章](https://my.feishu.cn/docx/XZeDdYrIdoJfZyxB9HlcHVacngc) · [底稿索引](https://my.feishu.cn/docx/SG1QdoUshodhfExvYDpc1LxBnqh) · [讲稿](https://my.feishu.cn/docx/J8a5dWOv5oJp99xoM6QcPsBinTc) |
| **L18** 编码 Agent | 老板问 “SWE-bench 比上月高 5 个点，是不是真的变好了”，你接得住吗？ | 33 / 84 页 · [PDF](https://my.feishu.cn/file/F3eybUnKooeZCtxKQNtcFZXLn2c) · [页图包](https://my.feishu.cn/drive/folder/DYhIfnaIBlaoGDdX2UbcvR1YnpD) | [视频](https://my.feishu.cn/file/E2JNb8wkUo85Six1Nbjcf1ZlnNh) | [精讲章](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L18-coding-agents/README.md) · [习题 10 题](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L18-coding-agents/EXERCISES.md) · [底稿](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L18-coding-agents/page_index.git.md) · [讲稿](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L18-coding-agents/page_speech.git.md) | [精讲章](https://my.feishu.cn/docx/ScI9dM0Q0obZZXxzGPpcz3ytn00) · [底稿索引](https://my.feishu.cn/docx/O1u0dPKqAoxF2RxNYZEcTe5Nnrg) · [讲稿](https://my.feishu.cn/docx/S8zOd2MJNoR6ORxCzsAczblJnAe) |
| **L19** 主动式 Agent | 做一个不等指令、自己找机会帮忙的 agent：难点不是“能不能想到”，而是“此刻值不值得开口”——期望效用怎么算、打扰预算怎么设、隐私与评估怎么落地。 | 59 页 · [PDF](https://my.feishu.cn/file/FfXTbX9zwoInlKxLFCRc8VwlnJc) · [页图包](https://my.feishu.cn/drive/folder/DYhIfnaIBlaoGDdX2UbcvR1YnpD) | [视频 1080p](https://my.feishu.cn/file/SvJXbFa3coC0fAxhIvvcLJ93n2f) | [精讲章](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L19-proactive-agents/README.md) · [习题 9 题](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L19-proactive-agents/EXERCISES.md) · [底稿](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L19-proactive-agents/page_index.git.md) · [讲稿](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/L19-proactive-agents/page_speech.git.md) | [精讲章](https://my.feishu.cn/docx/VQradOtzMos47dxU05Xc5LHznfb) · [底稿索引](https://my.feishu.cn/docx/J1BZdsbdBo5NnFxyXRJcQGcKnof) · [讲稿](https://my.feishu.cn/docx/Zg82dDPxYo2nLDxTsF6cMXfbncN) |

练习三处形态一致：仓库 md 里答案折叠（`<details>`）、每讲一份纯题面的 `EXERCISES.md`、飞书版答案 / 出处 / 超长列表用原生折叠标题默认收起，正文概念卡与表格保持展开。

## 学习路径

从 “会调 API” 到 “能交付可评测系统”，按四段走，每段都有可交付物：



| 段    | 讲次                  | 这一段解决什么                    | 读完手上有            | 负责人 | 审阅（reviewer至少两人） |
| ---- | ------------------- | -------------------------- | ---------------- | --- | --- |
| 0 先修 | L01–L05（压成 3 篇速通）   | 术语、模型内部、RAG、工具调用、框架        | 能读懂后面所有页，不被名词卡住  |  |  |
| 1 骨架 | **L06** → L07 → L08 | 控制权怎么放、记忆放哪、多 agent 什么时候值得 | 一张 “任务 → 形态” 选择表 | L06:<br>L07:<br>L08: 李长庚 |  |
| 2 数据 | **L11** → L12       | 轨迹与环境怎么造、怎么选、怎么防教坏         | 一份数据采集与验收方案      | L11: 程宏（九月）<br>L12: 程宏（九月） |  |
| 3 评测 | **L13** → L15       | 基准七条性质、可信分数、LLM-as-judge   | 一个能自证 “变好了” 的评测集 | L13: 高立业<br>L15: 高立业 |  |
| 4 落地 | **L18** → L19       | 编码 agent、脚手架、真实仓库里的失败链     | 一套 harness 与消融实验 |  |  |



```mermaid
%%{init: {"securityLevel": "loose", "flowchart": {"nodeSpacing": 36, "rankSpacing": 44, "curve": "basis"}}}%%
flowchart TB
    subgraph S0["0 先修"]
        A["L01–L05 速通<br/>术语 · RAG · 工具调用 · 框架"]
    end
    subgraph S1["1 骨架"]
        B["L06 设计模式"] --> C["L07 记忆"] --> D["L08 多智能体"]
    end
    subgraph S2["2 数据"]
        E["L11 Agent 数据"] --> F["L12 数据选择"]
    end
    subgraph S3["3 评测"]
        G["L13 评测基础"] --> H["L15 LLM-as-Judge"]
    end
    subgraph S4["4 落地"]
        I["L18 编码 Agent"] --> J["L19 主动式"]
    end
    K["L17 安全护栏 · 选读"]
    A --> B
    D --> E
    F --> G
    H --> I
    K -. 选读 .-> G

    classDef stage fill:#eef3ff,stroke:#2f6feb,color:#1a3a6b;
    classDef optional fill:#f6f6f8,stroke:#9aa4b2,color:#444;
    class A,B,C,D,E,F,G,H,I,J stage;
    class K optional;
```

> 图源码：[`diagrams/learning-path.mmd`](diagrams/learning-path.mmd)（本地 `file:///D:/Proj/HandsOnCS329/docs/course/diagrams/learning-path.mmd`）。飞书画板是手工对齐的三列回环排版：dagre 对这条严格主链排不出该网格；画板节点备份见同目录 `learning-path.board.json`（原始节点）与 `learning-path.svg`（视觉快照），若被全量覆盖重建为竖向链路，用备份恢复，不要改动既有图的连线与配色。

判断某讲该读到哪一层，只有三条标准：



1. **能不能写出一句 “本讲解决什么决策”**—— 写不出来，先只做全页底稿，别急着写精讲章。

2. **有没有可跑的东西**（代码、验证器、可复现实验）—— 有，才撑得起 “最小实现 + 练习”；纯综述型做到 “关键页解读 + 练习” 即可。

3. **20 页装不下就说明没做取舍**—— 精讲章的页数是硬约束；确有必要超（L13 为 44 页、L18 为 33 页），必须在章内声明超了几页、超在哪一节。

### 按目标切入（自学者视角）

时间有限不必从 L01 硬刷到尾，可按手头目标先切对应讲次：

| 你的目标 | 优先看 | 动手重点 |
| --- | --- | --- |
| 刚入门 Agent 工程，先把概念和骨架理顺 | L01–L02、L06 | 看懂术语与模型内部，分清 workflow 与 agent；动手跑通 HW1 的无框架 agent 循环 |
| 排查线上 Agent 抽风、做数据与评测 | L10–L13、L15、L17 | 基准四元组、数据选择、LLM-as-judge 与 pass^k、安全护栏；对照 HW2 开源的 104 道评测任务轨迹复盘 |
| 补前沿论文与新方向 | L18、L19 | 编码 agent 脚手架差异、主动式个人 agent；再看官网 paper video 的学生论文精讲 |

**源课作业与考核**：HW1 手搓 agent harness、HW2 设计评测套件，另有论文视频、期末项目与同行评审；考核占比、AI 使用政策与实操前置见[白皮书 · 作业与考核](https://my.feishu.cn/docx/GFDFdx7TLoZ3Krxoj7FcTfGenkf)。作业仓库：[HW1 assignment1-harness](https://github.com/cs329z/assignment1-harness) ｜ [HW2 assignment2-evals](https://github.com/cs329z/assignment2-evals) ｜ [HW2 学生评测题 hw2-submissions](https://github.com/cs329z/hw2-submissions)。

## 三层交付物：全页底稿 / 精讲章 / 习题册

同一讲产出三样东西，读的人不同、维护成本也不同。**不要指望一篇文档同时干三件事。**



| 交付物      | 覆盖范围             | 结构                               | 谁读          | 什么时候更新        |
| -------- | ---------------- | -------------------------------- | ----------- | ------------- |
| **全页底稿** | 该讲 PDF 的每一页，一页不落 | 按页平铺：页面图 + 讲义文字 + 视频原话 + 批注位，无主线 | 写作者、要核对原页的人 | 只在换源 / 重转写时重建 |
| **精讲章**  | 只选 18–44 页       | 有主线：场景 → 概念卡 → 关键页解读 → 最小实现 → 练习 | 学员、第一次读这讲的人 | 随理解迭代         |
| **习题册**  | 与精讲章同源的题         | 只有题面，答案回到精讲章折叠处                  | 想先做后对的人     | 跟精讲章同步        |

### AI 辅助与人工审校（课程仍在制作中）

- **AI 是起草与整理工具，不是最终结论**：底稿抽取、逐页对齐、初稿撰写可由 AI 辅助完成；任何讲次在发布前都必须经人工对照讲义与视频核事实，补入我们自己的理解、取舍判断和学习体验，不能直接采用 AI 成稿。
- **人工章节与 AI 章节并存**：部分精讲章由人工从头撰写，部分以 AI 初稿为基础再改写；成稿的判断标准一致——能否讲清一个工程决策、最小实现能否跑通、练习解析是否点出错误推理。
- **容量与解释持续加厚**：随着讲次推进，会在关键页补背景、踩坑和最小实现，解释密度高于直译；样板章节会作为后续讲次的参照，逐步沉淀到[改造蓝图](00-blueprint.md)与[协作指南](CONTRIBUTING.md)。
- **制作进度**：当前 17 篇精讲章成文，17 篇（L01–L13、L15、L17、L18、L19）均已完成逐页讲稿对齐。状态以[底稿总索引](01-page-index.md)为准，未完成章节不代表最终质量。

每讲两份索引：



| 文件                  | 是否入库            | 用途                                       |
| ------------------- | --------------- | ---------------------------------------- |
| `page_index.git.md` | 是               | 文字版：每页标题 + 讲义文字，无图片语法，GitHub/Gitee 上永不裂图 |
| `page_index.md`     | 否（`.gitignore`） | 图文版：页面图 `slides/pNNN.png` + 批注位，只在本机与飞书用 |

逐页底稿同理：`page_speech.git.md` 入库（文字版），`page_speech.md` 只在本机与飞书用（带页面图）。

> 现状：L14（吴恩达炉边谈话）、L16（SWE-bench 客座）没有讲义 PDF，已按对话型讲座出要点笔记；L01–L13、L15、L17、L18 与 L19 共十七讲完成 ASR 与逐页讲稿对齐（L10 机位拍不到幕布，视觉通道改去黑边 + 余弦后 47/64 页命中，其余讲稿按时间顺序落在文末「无投影时段」）。

## 文档



| 文档 | 内容 | 仓库在线 | 本地 | 飞书正本 |
| --- | --- | --- | --- | --- |
| `00-blueprint.md` | 课程定位、受众、模块地图、单章模板、练习体系、验收标准 | [GitHub](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/00-blueprint.md) · [Gitee](https://gitee.com/chg0901/cs329z-engineering-ai-agents/blob/main/docs/course/00-blueprint.md) | [file:///](file:///D:/Proj/HandsOnCS329/docs/course/00-blueprint.md) | [飞书](https://my.feishu.cn/docx/QGEWdoDEjon6erxKkL0c689nnXc) |
| `01-page-index.md` | **全页底稿总索引**（仓库版）：每讲页数、底稿链接、视频 / 讲稿状态 | [GitHub](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/01-page-index.md) · [Gitee](https://gitee.com/chg0901/cs329z-engineering-ai-agents/blob/main/docs/course/01-page-index.md) | [file:///](file:///D:/Proj/HandsOnCS329/docs/course/01-page-index.md) | [飞书](https://my.feishu.cn/docx/BSbEdOp4KoueWpx7ig3c4L6cnpe) |
| `CONTRIBUTING.md` | 协作者合作指南：仓库边界、写稿结构、双轨发布、质量门与领任务流程 | [GitHub](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/CONTRIBUTING.md) · [Gitee](https://gitee.com/chg0901/cs329z-engineering-ai-agents/blob/main/docs/course/CONTRIBUTING.md) | [file:///](file:///D:/Proj/HandsOnCS329/docs/course/CONTRIBUTING.md) | — |
| `PIPELINE.md` | 从官网素材到页图、转写、对齐、写作、双轨发布的完整链路与判据 | [GitHub](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/PIPELINE.md) · [Gitee](https://gitee.com/chg0901/cs329z-engineering-ai-agents/blob/main/docs/course/PIPELINE.md) | [file:///](file:///D:/Proj/HandsOnCS329/docs/course/PIPELINE.md) | — |
| `ASSETS.md` | 图片不入库的实现细节与文件矩阵 | [GitHub](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/ASSETS.md) · [Gitee](https://gitee.com/chg0901/cs329z-engineering-ai-agents/blob/main/docs/course/ASSETS.md) | [file:///](file:///D:/Proj/HandsOnCS329/docs/course/ASSETS.md) | — |
| 17 篇精讲章 | 十七份 `README.md` + 十七份习题册（`EXERCISES.md`） | 见上表 | 见上表 | 见上表 |
| `L*/page_speech.git.md` | 十七讲逐页讲稿（文字版），每页：图位 + 原文 + 原话 + 出现时段 | 见[总索引](01-page-index.md) | 见上表（本机不入库） | 见下 |

逐页讲稿飞书正本：[L01](https://my.feishu.cn/docx/IPkzdqLs6oFo0bxg3TncHxULnJg) · [L02](https://my.feishu.cn/docx/N8oOdFkw2oqRbXxZr3CcZ9amnY8) · [L03](https://my.feishu.cn/docx/BdVfdMMBSoQJ4UxFLxSczVC6nJh) · [L04](https://my.feishu.cn/docx/Ar57dvt4joRcDgxzOM7cOcAvn8b) · [L05](https://my.feishu.cn/docx/KqJkdG8cpoXnUbxbtgMcifN1nRc) · [L06](https://my.feishu.cn/docx/MxMedwAZuogjyRxLCiGcBAren5e) · [L07](https://my.feishu.cn/docx/YhF4dYGfBoWbkOxA1TOc4BLynNe) · [L08](https://my.feishu.cn/docx/Y1EndueghoCT5GxG8Zhc0CGynnh) · [L09](https://my.feishu.cn/docx/O9a4df2FdoBn9jxjqa2cJhK9nNe) · [L10](https://my.feishu.cn/docx/EUFDdc1xVox6Pzxpdk5ckh7gnxh) · [L11](https://my.feishu.cn/docx/Cb3JdrdCZomeyBxJWRgcTcI3nVh) · [L12](https://my.feishu.cn/docx/KyVQdWaACojNyMx1noLcZPjVnSe) · [L13](https://my.feishu.cn/docx/I24rd2zOCoreLJxZCmwcmHMIneh) · [L18](https://my.feishu.cn/docx/S8zOd2MJNoR6ORxCzsAczblJnAe) · [L15](https://my.feishu.cn/docx/EKIqdx7uMovBVLxoudVc47Icnoh) · [L17](https://my.feishu.cn/docx/J8a5dWOv5oJp99xoM6QcPsBinTc)。17 讲全页底稿索引的逐讲飞书链接齐全，见 [飞书总索引](https://my.feishu.cn/docx/BSbEdOp4KoueWpx7ig3c4L6cnpe)。

## 素材

页面图、PDF 与视频不随仓库分发，统一放飞书云空间，按需下载：



| 资源                                | 位置                                                                              |
| --------------------------------- | ------------------------------------------------------------------------------- |
| 17 讲逐讲页图包（页图 + 图文版 md；无讲义页的 L14/L16 不含） | [05 讲义页图（slides PNG）](https://my.feishu.cn/drive/folder/DYhIfnaIBlaoGDdX2UbcvR1YnpD) |
| 17 份讲义 PDF                        | [01 Slides 讲义](https://my.feishu.cn/drive/folder/MJ56fiLAHlaIbsdt1NqcW96Gnyc)   |
| 课程视频（19 条 MP4，权威正本）               | [03 Videos 课程视频](https://my.feishu.cn/drive/folder/Fxy8fUzFIlxAzUddOPecHakqnOc) |

离线包解压到仓库根目录即可，让 `page_index.md` / `page_speech.md` 里的 `slides/pNNN.png` 显示出来；仓库本身不含图片。

## 两条交付通道（别混）



| 通道             | 放什么                                                      | 不放什么                                                                                  |
| -------------- | -------------------------------------------------------- | ------------------------------------------------------------------------------------- |
| GitHub / Gitee | Markdown 正文（含 `page_index.git.md` 文字版）、`feishu-map.json` | 页面图、PDF、视频、`*.json` 中间产物、图文版（`page_index.md` / `page_speech.md` / `README.images.md`） |
| 飞书云空间          | 在线文档（含页面图）、讲义 PDF、课程视频、离线包 zip                           | —                                                                                     |

飞书是镜像正本：正文里的页面图在推送时上传替换，同一篇重复推送是原地覆盖、不会新建副本；文档映射记在 `docs/course/feishu-map.json`。

## 链接口径（踩过的坑）



* 链接分轨：仓库列写 **GitHub blob 绝对地址**（`README.md` / `EXERCISES.md` / `page_index.git.md` / `page_speech.git.md`）；飞书镜像列写 **飞书 docx URL**；素材（PDF / 视频 / 页图包）链飞书 Drive。规则底稿沉淀在项目五层体系 rules（`cs329z-link-routing`）。

* 站内相对 `*.md` 路径只有在 `feishu-map.json` 有映射时才能写进表格：同步第二遍会改写成飞书 URL；未映射的相对链接在飞书侧会被剥成纯文本、撑破表格。没有飞书镜像的文件（习题册等）直接写 GitHub 绝对地址。

* 「图文版」的页面图走 `slides/pNNN.png`，只有本机存在；公开仓库里请不要链它，否则别人点开就是一排裂图。

* 「文字版」刻意不写任何图片语法，页面图只写成一行文本（本地路径 + 飞书页号），所以在 GitHub/Gitee 上永远不裂。

## 已落地



* **十七篇精讲章**：十七篇逐页讲稿已对齐（L01–L13、L15、L17、L18、L19；L13 4 题、L18 10 题，其余各 9 题）。已对齐章节带 A/B/C 或分层说明，课堂未讲的页单独标注。

* **十七份习题册**：`EXERCISES.md` 只放题面，答案在精讲章内折叠；总索引逐讲挂了入口。

* **全页底稿**：17 讲全部建索引（L09 换源后 125 页），每讲同时产出图文版与文字版；十七讲完成逐页讲稿对齐（L01 59/71 页命中、L02 113/176、L03 56/63、L04 57/68、L05 70/132、L09 93/125、L10 47/64、L12 51/70、L15 70/88、L17 60/64）。

* **飞书镜像**：56 篇文档（3 总览 + 17 精讲章 + 17 讲稿 + 17 底稿索引 + 2 讲座要点笔记）与仓库同源，图随文走，重复推送原地覆盖。

## 版权与致谢



* 这是 **Stanford CS329Z&#x20;***Engineering AI Agents***&#x20;的非官方中文改编**，未获 Stanford 授权；课程名、讲次编号沿用原课，便于对照原讲义。

* 讲义 PDF、课程视频、页面图的版权归 **Stanford University 及课程作者** 所有；本仓库只保留中文批注、索引、逐页对齐文本与原创插图之外的文字内容。

* 页面图、音频、视频、转写与抽取结果属于本地工作产物，已在 `.gitignore` 中排除，**不随公开仓库分发**；离线包与飞书文档仅供个人学习，不要二次公开传播。

* 中文解读、练习与代码骨架是本项目原创，引用请注明《Agent 工程进阶 ——Stanford CS329Z 中文改编》并链回本仓库。