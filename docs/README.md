# Agent 工程进阶 · Stanford CS329Z 中文改编

> 不是逐讲翻译，而是按「决策点 → 讲义证据 → 视频原话 → 最小实现 → 练习」重写的中文进阶课。
> 源课：Stanford **CS 329Z: Engineering AI Agents**（Fall 2026）。

这是学习者入口：顺着下面的路径读，先修速通 → 主干精讲 → 数据 / 评测 / 落地。配套框架文档——课程全貌见[白皮书](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/00-whitepaper.md)，写作规范与验收口径见[改造蓝图](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/00-blueprint.md)，逐讲页数与完成度台账见[底稿总索引](https://github.com/kwchg0901/cs329z-engineering-ai-agents/blob/main/docs/course/01-page-index.md)。

这是一个可以顺着读的在线书：左侧按「课程 → 精讲章 → 全页底稿 → 周文档」组织，右上角能全文搜索。

## 从哪开始

- 第一次来：先看[课程总目录](course/README.md)，里面有受众、先修、单章结构与三层交付物的口径。
- 想直接读一讲：[L06 设计模式](course/L06-design-patterns/README.md)、[L07 记忆架构](course/L07-memory/README.md)、[L11 Agent 数据](course/L11-agent-data/README.md)、[L13 评测](course/L13-evaluation/README.md)、[L18 编码 Agent](course/L18-coding-agents/README.md)。
- 想按页核对讲义：[全页底稿总索引](course/01-page-index.md)（17 份讲义 / 1491 页，逐讲链到页级底稿）。
- 想按周跟进：[周文档](weeks/) 里有每周资料、导读与节点。

## 学习路径

从「会调 API」到「能交付可评测系统」，按五段走，每段都有可交付物：

| 段 | 讲次 | 这一段解决什么 | 读完手上有 |
| --- | --- | --- | --- |
| 0 先修 | L01–L05（压成速通） | 术语、模型内部、RAG、工具调用、框架 | 能读懂后面所有页，不被名词卡住 |
| 1 骨架 | **L06** → **L07** → L08 | 控制权怎么放、记忆放哪、多 agent 什么时候值得 | 一张「任务 → 形态」选择表 |
| 2 数据 | **L11** → L12 | 轨迹与环境怎么造、怎么选、怎么防教坏 | 一份数据采集与验收方案 |
| 3 评测 | **L13** → L15 | 基准性质、可信分数、LLM-as-judge | 一个能自证「变好了」的评测集 |
| 4 落地 | **L18** → L19 | 编码 agent、脚手架、真实仓库里的失败链 | 一套 harness 与消融实验 |

> 目前 **L06 / L07 / L08 / L11 / L13 / L18** 六讲完成精讲章与逐页讲稿；其余 13 讲已建全页底稿，精讲章按主干讲次优先推进，状态见底稿总索引。

## 这套材料的分层

| 层 | 是什么 | 谁读 |
| --- | --- | --- |
| 精讲章 | 选 12–20 页讲透，带取舍表与练习 | 第一次学这一讲的人 |
| 全页底稿 | PDF 每一页都有标题、原文、视频原话与批注位 | 要核对原页、写批注的人 |
| 习题册 | 与精讲章同源的题，只有题面，答案回到精讲章折叠处 | 想先做后对的人 |
| 周文档 | 每周的资料清单、导读与截止节点 | 跟课节奏的人 |

页面图、PDF、视频不随仓库分发：图片走离线包与飞书，视频只在飞书云空间（版权归 Stanford 与授课教师）。

## 版权

仓库里的中文导读、结构整理与脚本为本仓库原创；讲义、论文、录像版权归 Stanford University 及原作者，仅供个人学习，不再分发或商用。详见 [LICENSE](../LICENSE)。
