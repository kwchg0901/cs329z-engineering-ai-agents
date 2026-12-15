# CS329Z · Engineering AI Agents 学习库

Stanford **CS 329Z: Engineering AI Agents**（Fall 2026）的个人学习仓库，按周整理官网公开的讲义、视频、代码与论文，并与飞书文档一一对应。

An archive of Stanford CS 329Z (Fall 2026): slides, videos, papers and a Chinese rewrite course, mirrored to Feishu docs.

- 课程官网 / Course site：https://cs329z.stanford.edu/
- 飞书白皮书 / Whitepaper：[CS329 白皮书](https://my.feishu.cn/docx/GFDFdx7TLoZ3Krxoj7FcTfGenkf)（课程定位、全季课表、关键节点、文档索引）
- 仓库 / Repositories：[GitHub](https://github.com/kwchg0901/cs329z-engineering-ai-agents) ｜ [Gitee](https://gitee.com/chg0901/cs329z-engineering-ai-agents)

## 资料存档（飞书 Drive）

讲义、论文、博客与视频下载后统一放飞书云空间，仓库不托管文件本体，只在 md 里保留链接索引：

| 目录 | 内容 | 链接 |
| --- | --- | --- |
| 01 Slides 讲义 | 官网讲义 PDF 17 份（官网未提供 pptx） | https://my.feishu.cn/drive/folder/MJ56fiLAHlaIbsdt1NqcW96Gnyc |
| 02 Readings 论文与博客 | reading list 去重后 57 篇（PDF） | https://my.feishu.cn/drive/folder/Kd8kfotVjlgzYJduUe6ciZObnyc |
| 03 Videos 课程视频 | 官网 18 个 YouTube 视频的高清 MP4（720p，单条 90–109 MB） | https://my.feishu.cn/drive/folder/Fxy8fUzFIlxAzUddOPecHakqnOc |
| 05 讲义页图（slides PNG） | 17 讲逐讲页图离线包 zip（页图 + 图文版 md，无讲义页的 L14/L16 不含） | https://my.feishu.cn/drive/folder/DYhIfnaIBlaoGDdX2UbcvR1YnpD |

### 课程视频的取用方式

18 条视频只在飞书云空间归档（720p H.264 + AAC 64kbps，单条 90–109 MB），仓库与 Release 都不托管视频文件：

- 目录入口：[03 Videos 课程视频](https://my.feishu.cn/drive/folder/Fxy8fUzFIlxAzUddOPecHakqnOc)
- 单讲直达：见 [总索引](docs/course/01-page-index.md) 的「视频」列与各周文档顶部的「资料目录」
- 官方原片：每讲的 YouTube 地址都写在对应周文档的表里，可在线看

**视频不进仓库、也不挂 Release** 的理由有两条：一是版权（录像归 Stanford 与授课教师，公开仓再分发不合适）；二是体积（1.7 GB 的 mp4 会把一个"纯文字仓库"变成素材站，clone 成本随之失真）。飞书 Drive 分片上传的临时鉴权只有约 300 秒有效期，批量上传必须一条一冷却——这条实测记录留在维护者手册里，读者不需要关心。

## 目录结构 / Layout

```
cs329z-engineering-ai-agents/
├── README.md                         仓库总览（本文件）
├── LICENSE                           MIT 正文（不含讲义/录像/论文）
├── NOTICE.md                         素材授权范围与取用方式
├── .gitignore                        媒体与本地配置的排除规则
├── .env.example                      推送与 API 配置样例（无真实凭据）
├── docs/                             正文与在线书
│   ├── index.html                    docsify 入口
│   ├── _sidebar.md                   侧栏（gen-sidebar.ps1 生成）
│   ├── _404.md                       自定义 404，给出四个出口
│   ├── .nojekyll                     关掉 Jekyll，保住下划线文件
│   ├── feishu-map.json               文档 ↔ 飞书 token 映射
│   ├── 00-whitepaper.md              课程总览 → 飞书「CS329 白皮书」
│   ├── weeks/                        周索引 W01–W12（12 篇）
│   │   ├── W01-foundations-and-landscape.md
│   │   └── …
│   └── course/                       中文进阶课《Agent 工程进阶》（17 讲）
│       ├── README.md                 总目录
│       ├── 00-blueprint.md           改造方案
│       ├── 01-page-index.md          全页底稿总索引
│       ├── ASSETS.md                 离线包说明：图片与 PDF 怎么取
│       ├── PIPELINE.md               生产流水线九阶段
│       └── L09-optimization/         讲目录示例（共 17 个）
│           ├── page_index.git.md     文字版（入库）
│           ├── page_index.md         图文版（离线包提供，不入库）
│           └── slides/pNNN.png       拆页图（离线包提供，不入库）
└── scripts/tools/                    随仓库分发的脚本
    ├── setup-assets.ps1              Windows 一键落位
    ├── setup-assets.sh               macOS / Linux 一键落位
    ├── pack-assets.ps1               整包离线包（全部讲 + PDF + 图文 md）
    ├── pack-slides.ps1               逐讲页图分包（每讲一个 zip）
    ├── render_slides.py              讲义 PDF 拆页到 slides/ 目录
    ├── gen-sidebar.ps1               按 docs/ 重建侧栏
    └── verify-repo.ps1               质量门：体量/死链/blob/SHA/Release/侧栏
```

`scripts/` 下另有一批本地私有脚本（同步、推送、打包上传），不随仓库分发。

每个周文档的结构固定为：本周概览表 → 本周资料（飞书存档链接）→ 逐讲（中文导读 / 官方英文摘要 / 讲义与视频 / 必读 / 补充阅读）→ 本周节点。讲义 PDF、论文与视频本体放在飞书 Drive，仓库只留索引。

## 每周文档（飞书）

| 周 | 主题 | 飞书文档 |
| --- | --- | --- |
| W01 | 第1周 · 基础与全景：什么是 Agentic 系统 | [飞书](https://my.feishu.cn/docx/BxqGdgY9Uosl6wxxrQBck7lMnsd) ｜ [md](docs/weeks/W01-foundations-and-landscape.md) |
| W02 | 第2周 · LLM 构建基础与 RAG | [飞书](https://my.feishu.cn/docx/SI33dFfecoZAeBxgtH1cZkMLnhe) ｜ [md](docs/weeks/W02-llm-builders-and-rag.md) |
| W03 | 第3周 · 工具调用与框架编排 | [飞书](https://my.feishu.cn/docx/CJXJdlrTEoXUGcxP7UwcSOEJn2f) ｜ [md](docs/weeks/W03-tools-and-frameworks.md) |
| W04 | 第4周 · 设计模式与记忆架构 | [飞书](https://my.feishu.cn/docx/Rvfedqw5YoeODYxTXQGcTBWnnxb) ｜ [md](docs/weeks/W04-patterns-and-memory.md) |
| W05 | 第5周 · 多智能体与优化 | [飞书](https://my.feishu.cn/docx/TT12dWeAvoXaMMxmKLTcCLLfnGd) ｜ [md](docs/weeks/W05-multi-agent-and-optimization.md) |
| W06 | 第6周 · Terminal-Bench 客座与 Agent 数据 | [飞书](https://my.feishu.cn/docx/MRywdXqBHo5dV4x5mIWcduXInJd) ｜ [md](docs/weeks/W06-terminal-bench-and-data.md) |
| W07 | 第7周 · 数据选择与评测基础 | [飞书](https://my.feishu.cn/docx/H5MxdsAkooPeB7x9p4scWlCAn7g) ｜ [md](docs/weeks/W07-data-selection-and-eval.md) |
| W08 | 第8周 · 吴恩达对话与 LLM-as-Judge | [飞书](https://my.feishu.cn/docx/N0vWdRGUJo6GANxY4kucR9S8nuh) ｜ [md](docs/weeks/W08-andrew-ng-and-judge.md) |
| W09 | 第9周 · SWE-bench 客座与 Agent 安全 | [飞书](https://my.feishu.cn/docx/XDhldSm4XoAWQHx1Eurcd5c6ndg) ｜ [md](docs/weeks/W09-swebench-and-safety.md) |
| W10 | 第10周 · 感恩节停课 | [飞书](https://my.feishu.cn/docx/VceYdkuJUo6DD9xU73kc8pHfnXb) ｜ [md](docs/weeks/W10-thanksgiving-recess.md) |
| W11 | 第11周 · 编码 Agent 与主动式 Agent | [飞书](https://my.feishu.cn/docx/TI8AdyWwfozsOCxguL9c951LnMh) ｜ [md](docs/weeks/W11-coding-and-proactive-agents.md) |
| W12 | 期末 · Demo Day 与最终交付 | [飞书](https://my.feishu.cn/docx/I2Sodg6uzoUe60xU5NJcNmD1nDf) ｜ [md](docs/weeks/W12-final-demo-day.md) |

## 中文进阶课 ·《Agent 工程进阶——Stanford CS329Z 中文改编》

不是逐讲翻译，而是给学过 LLM 基础的中文学习者重写的工程课，重点放在第 5 讲之后。目录见 [docs/course/README.md](docs/course/README.md)。

| 文档 | 飞书（正本） | 仓库 Markdown |
| --- | --- | --- |
| 总目录 | [CS329 中文进阶课](https://my.feishu.cn/docx/KLGZdrQRboNixxxoSZ8c3p5fn2m) | [README.md](docs/course/README.md) |
| 00 改造方案 | [00 课程改造方案](https://my.feishu.cn/docx/QGEWdoDEjon6erxKkL0c689nnXc) | [00-blueprint.md](docs/course/00-blueprint.md) |
| 01 全页底稿索引 | [全页底稿总索引](https://my.feishu.cn/docx/BSbEdOp4KoueWpx7ig3c4L6cnpe) | [01-page-index.md](docs/course/01-page-index.md) |

逐讲入口不在这张表里复述：**17 讲全页底稿（L01–L19，L14/L16 无讲义 PDF）**；其中 **14 讲另有精讲章与习题册**，**L06 / L07 / L08 / L11 / L13 / L18** 六讲同时含逐页讲稿，全部在 [总索引](docs/course/01-page-index.md) 一表列全（17 份讲义 / 1491 页）。

图片与整页讲义不在仓库里：页面图、PDF、视频统一走离线包与飞书，见下方「课程资料离线包」。仓库里的 Markdown 只保留图文结构，页面图按需取。

## 课程资料离线包（图片不入库）

仓库**永远不提交**页面图、PDF、视频（`.gitignore` 已排除 `*.png` / `*.pdf` / `*.mp4` 与 `docs/course/*/slides/`）。想看带图版就装离线包：下载 zip 后在仓库根目录解压即可，`docs/course/<讲>/page_index.md` 里的 `![](slides/pNNN.png)` 就能正常显示。

整包解压是最省事的做法；包内结构镜像仓库路径，不会覆盖仓库里已跟踪的文件。仓库自带一键落位脚本：[`scripts/tools/setup-assets.ps1`](scripts/tools/setup-assets.ps1)（Windows）、[`scripts/tools/setup-assets.sh`](scripts/tools/setup-assets.sh)（macOS/Linux），只补被 `.gitignore` 排除的素材、跳过已存在项。

- 包内结构、单讲取用、打包约定：见 [docs/course/ASSETS.md](docs/course/ASSETS.md)
- 不想装整包也可以从飞书单取：17 讲逐讲页图离线包在 [05 讲义页图（slides PNG）](https://my.feishu.cn/drive/folder/DYhIfnaIBlaoGDdX2UbcvR1YnpD)，按讲下载对应 zip 解压即可；另有 L06、L11 两讲的原始页图文件夹（[L06](https://my.feishu.cn/drive/folder/XXr0fZEcblw14wdi8YBcvsDHnwg)、[L11](https://my.feishu.cn/drive/folder/J85cfiUnolko9mdqOguczZhwn31)），全部讲义 PDF 见上方「01 Slides 讲义」


## 使用约定

- Markdown 是唯一内容源：先在 `docs/` 修改，再回写对应的飞书文档，避免两边各改一半。
- 课程材料以官网为准，官网会持续增补讲义与视频；发现官网更新时，先更新周文档的「课程材料」块。
- 本仓库可自由阅读；讲义与论文版权归原作者及 Stanford 所有，正文只放导读与链接，不搬运受版权保护的文件本体。
