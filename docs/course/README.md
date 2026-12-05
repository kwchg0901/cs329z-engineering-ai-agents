# 《Agent 工程进阶——Stanford CS329Z 中文改编》 / Engineering AI Agents: Chinese Rewrite

> 课程全称：**Agent 工程进阶——Stanford CS329Z 中文改编**（简称「Agent 工程进阶」）
>
> 源课：Stanford CS329Z *Engineering AI Agents* （Fall 2026）
>
> 不是逐讲翻译，而是按“决策点 → 讲义证据 → 视频原话 → 最小实现 → 练习”重写的中文进阶课。
>
> 读法：先看下面「一眼看全课」和「学习路径」，再按讲次进入精讲章；每章末尾有机考题，答案折叠。

## 一眼看全课

| 17 讲 | 1491 页讲义 | 4 篇精讲章 | 32 道练习 | 4 讲逐页讲稿 | 更新至 2026-12-05 |
| --- | --- | --- | --- | --- | --- |
| L01–L19（缺 L14） | 全部建了页级索引 | L06 / L11 / L13 / L18 | L1 识别 → L4 设计四层 | L06 / L11 / L13 / L18 | 精讲 + 习题 + 飞书镜像 |

## 四篇精讲章（现在就能读）

| 讲 | 一句话能拿走什么 | 选中页 | 练习 | 仓库 | 飞书 |
| --- | --- | --- | --- | --- | --- |
| **L06** Agent 设计模式 | 给定任务，说清该用 workflow 还是 agent，并写出失败条件与回滚点 | 20 / 86 | 9 题 | [读](L06-design-patterns/README.md) · [习题](L06-design-patterns/EXERCISES.md) | [飞书](https://my.feishu.cn/docx/Z2y8duZjsoUjiOxgVqHcuouvn0d) |
| **L11** Agent 需要什么数据 | 判断你的 agent 是缺轨迹还是缺环境，并给出“200 条金标准”的采集方案 | 18 / 75 | 9 题 | [读](L11-agent-data/README.md) · [习题](L11-agent-data/EXERCISES.md) | [飞书](https://my.feishu.cn/docx/LYyPdl4Yno6QrWxMumKcc58LnHh) |
| **L13** 评测与基准设计 | 设计一个基准，并主动说出它牺牲了七条性质里的哪一条 | 44 / 71 | 4 题 | [读](L13-evaluation/README.md) · [习题](L13-evaluation/EXERCISES.md) | [飞书](https://my.feishu.cn/docx/FAQfdcovZo8hcRxtaACcP2VWnlh) |
| **L18** 编码 Agent | 看懂 SWE-bench 分数怎么被脚手架抬起来，并写出 80 行 ACI 骨架 | 33 / 84 | 10 题 | [读](L18-coding-agents/README.md) · [习题](L18-coding-agents/EXERCISES.md) | [飞书](https://my.feishu.cn/docx/ScI9dM0Q0obZZXxzGPpcz3ytn00) |

练习三处形态一致：仓库 md 里答案折叠（`<details>`）、每讲一份纯题面的 `EXERCISES.md`、飞书版平铺（飞书不渲染折叠标签）。

## 学习路径

从“会调 API”到“能交付可评测系统”，按四段走，每段都有可交付物：

| 段 | 讲次 | 这一段解决什么 | 读完手上有 |
| --- | --- | --- | --- |
| 0 先修 | L01–L05（压成 3 篇速通） | 术语、模型内部、RAG、工具调用、框架 | 能读懂后面所有页，不被名词卡住 |
| 1 骨架 | **L06** → L07 → L08 | 控制权怎么放、记忆放哪、多 agent 什么时候值得 | 一张“任务 → 形态”选择表 |
| 2 数据 | **L11** → L12 | 轨迹与环境怎么造、怎么选、怎么防教坏 | 一份数据采集与验收方案 |
| 3 评测 | **L13** → L15 | 基准七条性质、可信分数、LLM-as-judge | 一个能自证“变好了”的评测集 |
| 4 落地 | **L18** → L19 | 编码 agent、脚手架、真实仓库里的失败链 | 一套 harness 与消融实验 |

```
L01–L05 速通 → L06 设计模式 → L07 记忆 → L08 多智能体
                    ↓
             L11 数据 → L13 评测 → L18 编码 Agent
                    ↓
        L15 Judge / L17 安全 / L19 主动式（选读）
```

判断某讲该读到哪一层，只有三条标准：

1. **能不能写出一句“本讲解决什么决策”**——写不出来，先只做全页底稿，别急着写精讲章。
2. **有没有可跑的东西**（代码、验证器、可复现实验）——有，才撑得起“最小实现 + 练习”；纯综述型做到“关键页解读 + 练习”即可。
3. **20 页装不下就说明没做取舍**——精讲章的页数是硬约束；确有必要超（L13 为 44 页、L18 为 33 页），必须在章内声明超了几页、超在哪一节。

## 三层交付物：全页底稿 / 精讲章 / 习题册

同一讲产出三样东西，读的人不同、维护成本也不同。**不要指望一篇文档同时干三件事。**

| 交付物 | 覆盖范围 | 结构 | 谁读 | 什么时候更新 |
| --- | --- | --- | --- | --- |
| **全页底稿** | 该讲 PDF 的每一页，一页不落 | 按页平铺：页面图 + 讲义文字 + 视频原话 + 批注位，无主线 | 写作者、要核对原页的人 | 只在换源/重转写时重建 |
| **精讲章** | 只选 18–44 页 | 有主线：场景 → 概念卡 → 关键页解读 → 最小实现 → 练习 | 学员、第一次读这讲的人 | 随理解迭代 |
| **习题册** | 与精讲章同源的题 | 只有题面，答案回到精讲章折叠处 | 想先做后对的人 | 跟精讲章同步 |

每讲两份索引：

| 文件 | 是否入库 | 用途 |
| --- | --- | --- |
| `page_index.git.md` | 是 | 文字版：每页标题 + 讲义文字，无图片语法，GitHub/Gitee 上永不裂图 |
| `page_index.md` | 否（`.gitignore`） | 图文版：页面图 `slides/pNNN.png` + 批注位，只在本机与飞书用 |

逐页底稿同理：`page_speech.git.md` 入库（文字版），`page_speech.md` 只在本机与飞书用（带页面图）。

> 现状：L14 没有 PDF；L15–L19 没有视频；L06 / L11 / L13 / L18 四讲完成 ASR 与逐页讲稿对齐。

## 文档

| 文档 | 内容 | 飞书正本 |
| --- | --- | --- |
| [00-blueprint.md](00-blueprint.md) | 课程定位、受众、模块地图、单章模板、练习体系、验收标准 | [飞书](https://my.feishu.cn/docx/QGEWdoDEjon6erxKkL0c689nnXc) |
| [01-page-index.md](01-page-index.md) | **全页底稿总索引**（仓库版）：每讲页数、底稿链接、视频/讲稿状态 | [飞书](https://my.feishu.cn/docx/BSbEdOp4KoueWpx7ig3c4L6cnpe) |
| [PIPELINE.md](PIPELINE.md) | 从官网素材到页图、转写、对齐、写作、双轨发布的完整链路与判据 | — |
| [ASSETS.md](ASSETS.md) | 图片不入库的实现细节与文件矩阵 | — |
| `L06 / L11 / L13 / L18` | 四篇精讲章（`README.md`）+ 四份习题册（`EXERCISES.md`） | 见上表 |
| `L*/page_speech.git.md` | 四讲逐页讲稿（文字版），每页：图位 + 原文 + 原话 + 出现时段 | 见下 |

全页底稿飞书正本：[L06](https://my.feishu.cn/docx/MxMedwAZuogjyRxLCiGcBAren5e) · [L11](https://my.feishu.cn/docx/Cb3JdrdCZomeyBxJWRgcTcI3nVh) · [L13](https://my.feishu.cn/docx/I24rd2zOCoreLJxZCmwcmHMIneh) · [L18](https://my.feishu.cn/docx/S8zOd2MJNoR6ORxCzsAczblJnAe) · [L01 索引](https://my.feishu.cn/docx/CAHFdA34DoVGhdxUZBycWBIQnGL)。

## 素材

页面图、PDF 与视频不随仓库分发，统一放飞书云空间与 Release，按需下载：

| 资源 | 位置 |
| --- | --- |
| L06 离线包（86 张页面图 + 图文版 md，12.3 MB） | [下载 zip](https://my.feishu.cn/file/N3mYbOUAtonJSGx8YhjceTovn8f) |
| L06 页面图（86 张 PNG，可单张取） | [飞书文件夹](https://my.feishu.cn/drive/folder/XXr0fZEcblw14wdi8YBcvsDHnwg) |
| L11 离线包（75 张页面图 + 图文版 md，17.6 MB） | [下载 zip](https://my.feishu.cn/file/WkjlbD8bToySvHxu1wzceY7Fnmh) |
| L11 页面图（75 张 PNG，可单张取） | [飞书文件夹](https://my.feishu.cn/drive/folder/J85cfiUnolko9mdqOguczZhwn31) |
| 17 份讲义 PDF | [01 Slides 讲义](https://my.feishu.cn/drive/folder/MJ56fiLAHlaIbsdt1NqcW96Gnyc) |
| 课程视频（18 条，权威源） | [GitHub Release · cs329-videos-20261204](https://github.com/kwchg0901/cs329z-engineering-ai-agents/releases/tag/cs329-videos-20261204)（1.7 GB） |
| 课程视频（在线预览） | [03 Videos 课程视频](https://my.feishu.cn/drive/folder/Fxy8fUzFIlxAzUddOPecHakqnOc) |

离线包解压到仓库根目录即可，让 `page_index.md` / `page_speech.md` 里的 `slides/pNNN.png` 显示出来；仓库本身不含图片。

## 两条交付通道（别混）

| 通道 | 放什么 | 不放什么 |
| --- | --- | --- |
| GitHub / Gitee | Markdown 正文（含 `page_index.git.md` 文字版）、`feishu-map.json` | 页面图、PDF、视频、`*.json` 中间产物、图文版（`page_index.md` / `page_speech.md` / `README.images.md`） |
| 飞书云空间 | 在线文档（含页面图）、讲义 PDF、课程视频、离线包 zip | — |

飞书是镜像正本：正文里的页面图在推送时上传替换，同一篇重复推送是原地覆盖、不会新建副本；文档映射记在 `docs/course/feishu-map.json`。

## 链接口径（踩过的坑）

- 仓库里的文档（`01-page-index.md`、`*/page_index.git.md`）只写**绝对地址**：仓库链接用 GitHub blob、本地用 `file:///D:/...`。相对路径在飞书、微信里必然是死链。
- 「图文版」的页面图走 `slides/pNNN.png`，只有本机存在；公开仓库里请不要链它，否则别人点开就是一排裂图。
- 「文字版」刻意不写任何图片语法，页面图只写成一行文本（本地路径 + 飞书页号），所以在 GitHub/Gitee 上永远不裂。

## 已落地

- **四篇精讲章**：L06 20 页 / 9 题、L11 18 页 / 9 题、L13 44 页 / 4 题（7.1–7.7 七节 + 取舍统计）、L18 33 页 / 10 题；四篇均带 A/B/C 或分层说明，课堂未讲的页单独标注。
- **四份习题册**：`EXERCISES.md` 只放题面，答案在精讲章内折叠；总索引逐讲挂了入口。
- **全页底稿**：17 讲 1491 页全部建索引（L09 换源后 125 页），每讲同时产出图文版与文字版；L06 / L11 / L13 / L18 四讲完成逐页讲稿对齐（L06 76.8 分钟、L11 75 页 78 次出现、L13 53/71 命中、L18 74/84 命中 81.5 分钟）。
- **飞书镜像**：11 篇文档与仓库同源，图随文走，重复推送原地覆盖。

## 版权与致谢

- 这是 **Stanford CS329Z *Engineering AI Agents* 的非官方中文改编**，未获 Stanford 授权；课程名、讲次编号沿用原课，便于对照原讲义。
- 讲义 PDF、课程视频、页面图的版权归 **Stanford University 及课程作者** 所有；本仓库只保留中文批注、索引、逐页对齐文本与原创插图之外的文字内容。
- 页面图、音频、视频、转写与抽取结果属于本地工作产物，已在 `.gitignore` 中排除，**不随公开仓库分发**；离线包与飞书文档仅供个人学习，不要二次公开传播。
- 中文解读、练习与代码骨架是本项目原创，引用请注明《Agent 工程进阶——Stanford CS329Z 中文改编》并链回本仓库。