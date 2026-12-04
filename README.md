# CS329Z · Engineering AI Agents 学习库

Stanford **CS 329Z: Engineering AI Agents**（Fall 2026）的个人学习仓库，按周整理官网公开的讲义、视频、代码与论文，并与飞书文档一一对应。

- 课程官网：https://cs329z.stanford.edu/
- 飞书白皮书：[CS329 白皮书](https://my.feishu.cn/docx/GFDFdx7TLoZ3Krxoj7FcTfGenkf)（课程定位、全季课表、关键节点、文档索引）
- 仓库：[GitHub](https://github.com/kwchg0901/cs329z-engineering-ai-agents)（public） ｜ [Gitee](https://gitee.com/chg0901/cs329z-engineering-ai-agents)（public）

## 资料存档（飞书 Drive）

讲义、论文、博客与视频下载后统一放飞书云空间，仓库不托管文件本体，只在 md 里保留链接索引：

| 目录 | 内容 | 链接 |
| --- | --- | --- |
| 01 Slides 讲义 | 官网讲义 PDF 17 份（官网未提供 pptx） | https://my.feishu.cn/drive/folder/MJ56fiLAHlaIbsdt1NqcW96Gnyc |
| 02 Readings 论文与博客 | reading list 去重后 57 篇（PDF） | https://my.feishu.cn/drive/folder/Kd8kfotVjlgzYJduUe6ciZObnyc |
| 03 Videos 课程视频 | 官网 18 个 YouTube 视频的高清 MP4 | https://my.feishu.cn/drive/folder/Fxy8fUzFIlxAzUddOPecHakqnOc |

## 目录结构

```
docs/
  00-whitepaper.md          课程总览，对应飞书「CS329 白皮书」
  weeks/                    按周索引（W01–W12）
    W01-foundations-and-landscape.md
    ...
  course/                   中文进阶课，按讲组织
    ASSETS.md               离线包说明（图片/PDF 如何取）
    page-index.git.md       全页底稿总索引（文字版）
    L09-optimization/
      page_index.git.md     该讲文字版（无图，仓库版）
      page_index.md         该讲图文版（离线包提供，不入库）
      slides/pNNN.png       拆页图（离线包提供，不入库）
tools/
  setup-assets.ps1          Windows 一键落位离线包
  setup-assets.sh           macOS/Linux 一键落位
  pack-assets.ps1           维护者重新打包
scripts/                    抽取/回写脚本（本地保留，不入库）
```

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

## 同步脚本（本地保留，不入库）

抽取、对齐、回写飞书的脚本都在本地 `scripts/`，已被 `.gitignore` 排除：仓库只放 Markdown 与索引，脚本随本机走。换机器时需要自己带一份。

```bash
python scripts/sync.py                    # 抓官网，重建 docs/ 下的周文档
python scripts/sync.py --feishu           # 重建后按 docs/feishu-map.json 回写飞书
python scripts/sync_course_feishu.py      # 中文进阶课：docs/course/*.md → 飞书（按 feishu-map.json 覆盖）
```

`docs/feishu-map.json` 存每篇周文档的标题、URL 与 document_id；`docs/course/feishu-map.json` 存中文进阶课 6 篇文档的同一套映射。

资料索引部分读取 `D:\Proj\CS329-attachments\upload_manifest.json`（上传清单），把飞书 file_token 与链接自动写进每周文档；换机器可用环境变量 `CS329_ATTACH_DIR` 指到清单所在目录。

## 中文进阶课（在建）

不是逐讲翻译，而是给学过 LLM 基础的中文学习者重写的工程课，重点放在第 5 讲之后。目录见 [docs/course/README.md](docs/course/README.md)。

| 文档 | 飞书（正本） | 仓库 Markdown |
| --- | --- | --- |
| 总目录 | [CS329 中文进阶课](https://my.feishu.cn/docx/KLGZdrQRboNixxxoSZ8c3p5fn2m) | [README.md](docs/course/README.md) |
| 00 改造方案 | [00 课程改造方案](https://my.feishu.cn/docx/QGEWdoDEjon6erxKkL0c689nnXc) | [00-blueprint.md](docs/course/00-blueprint.md) |
| 01 工具与流水线 | [01 视频→讲义→笔记](https://my.feishu.cn/docx/QOcJdLTB5oXEuvxKdxXc2cZxnad) | [01-tooling-and-pipeline.md](docs/course/01-tooling-and-pipeline.md) |
| 02 全页底稿索引 | [全页底稿总索引](https://my.feishu.cn/docx/BSbEdOp4KoueWpx7ig3c4L6cnpe) | [page-index.md](docs/course/page-index.md) |
| L06 精讲章 | [L06 精讲章](https://my.feishu.cn/docx/Z2y8duZjsoUjiOxgVqHcuouvn0d) | [L06-design-patterns/README.md](docs/course/L06-design-patterns/README.md) |
| L06 全页底稿 | [L06 全页底稿（86 页）](https://my.feishu.cn/docx/MxMedwAZuogjyRxLCiGcBAren5e) | [page_speech.git.md](docs/course/L06-design-patterns/page_speech.git.md) |
| L11 全页底稿 | [L11 全页底稿（75 页）](https://my.feishu.cn/docx/Cb3JdrdCZomeyBxJWRgcTcI3nVh) | [page_speech.git.md](docs/course/L11-agent-data/page_speech.git.md) |

图片与整页讲义不在仓库里：页面图、PDF、视频统一走离线包与飞书，见下方「课程资料离线包」。仓库里的 Markdown 只保留图文结构，页面图按需取。

## 课程资料离线包（图片不入库）

仓库**永远不提交**页面图、PDF、视频（`.gitignore` 已排除 `*.png` / `*.pdf` / `*.mp4` 与 `docs/course/*/slides/`）。想看带图版就装离线包：

```powershell
# Windows：下载 zip 后一条命令落位
pwsh tools/setup-assets.ps1 -Zip D:\Downloads\cs329-assets-20261204.zip
# 或直接从 Release 拉
pwsh tools/setup-assets.ps1 -Url <release-zip-url>

# macOS / Linux
bash tools/setup-assets.sh --zip ~/Downloads/cs329-assets-20261204.zip
```

落位后 `docs/course/<讲>/page_index.md` 里的 `![P001](slides/p001.png)` 即可正常显示（图文版 md 也是离线包提供的，仓库里只有无图的 `page_index.git.md`）。

- 包内结构、单讲取用、维护者打包命令：见 [docs/course/ASSETS.md](docs/course/ASSETS.md)
- 维护者重新打包：`pwsh tools/pack-assets.ps1`（产物在 `_assets/dist/`，同样不入库）
- 不想装包也可以从飞书单取：L06 页面图见 [飞书文件夹](https://my.feishu.cn/drive/folder/XXr0fZEcblw14wdi8YBcvsDHnwg)，L11 页面图见 [飞书文件夹](https://my.feishu.cn/drive/folder/J85cfiUnolko9mdqOguczZhwn31)，单讲离线包：[L06（12.3 MB）](https://my.feishu.cn/file/N3mYbOUAtonJSGx8YhjceTovn8f)、[L11（17.6 MB）](https://my.feishu.cn/file/WkjlbD8bToySvHxu1wzceY7Fnmh)，全部讲义 PDF 见上方「01 Slides 讲义」


## 使用约定

- Markdown 是唯一内容源：先在 `docs/` 修改，再回写对应的飞书文档，避免两边各改一半。
- 课程材料以官网为准，官网会持续增补讲义与视频；发现官网更新时，先更新周文档的「课程材料」块。
- 本仓库为 public，可自由阅读；讲义与论文版权归原作者及 Stanford 所有，正文只放导读与链接，不搬运受版权保护的文件本体。
