# Agent 工程进阶（中文改编）

> 源课：Stanford CS329Z *Engineering AI Agents*（Fall 2026）
> 不是逐讲翻译，而是按“决策点 → 讲义证据 → 视频原话 → 最小实现 → 练习”重写的中文进阶课。

## 文档

| 文档 | 内容 | 飞书正本 |
| --- | --- | --- |
| [00-blueprint.md](00-blueprint.md) | 课程定位、受众、模块地图、单章模板、练习体系、验收标准 | [飞书](https://my.feishu.cn/docx/QGEWdoDEjon6erxKkL0c689nnXc) |
| [01-tooling-and-pipeline.md](01-tooling-and-pipeline.md) | 视频/讲义抽取工具选型与流水线、踩坑记录 | [飞书](https://my.feishu.cn/docx/QOcJdLTB5oXEuvxKdxXc2cZxnad) |
| [page-index.md](page-index.md) | **全页底稿总索引**（仓库版）：每讲页数、底稿链接、视频/讲稿状态；只放仓库绝对链接 | [飞书](https://my.feishu.cn/docx/BSbEdOp4KoueWpx7ig3c4L6cnpe) |
| [L06-design-patterns/README.md](L06-design-patterns/README.md) | 示范精讲章：控制权、五种工作流、推理模式、上下文工程、Pi 案例 | [飞书](https://my.feishu.cn/docx/Z2y8duZjsoUjiOxgVqHcuouvn0d) |
| [L06-design-patterns/page_speech.git.md](L06-design-patterns/page_speech.git.md) | L06 全页底稿（文字版）：86 页讲义原文 + 视频原话，不含图片语法 | [飞书](https://my.feishu.cn/docx/MxMedwAZuogjyRxLCiGcBAren5e) |
| [L11-agent-data/README.md](L11-agent-data/README.md) | 精讲章：轨迹 vs 环境、五种采集策略、reward hacking 与 harness 过拟合 | [飞书](https://my.feishu.cn/docx/LYyPdl4Yno6QrWxMumKcc58LnHh) |
| [L11-agent-data/page_speech.git.md](L11-agent-data/page_speech.git.md) | L11 全页底稿（文字版）：75 页逐页讲稿对齐，不含图片语法 | [飞书](https://my.feishu.cn/docx/Cb3JdrdCZomeyBxJWRgcTcI3nVh) |

页面图、PDF 与视频不随仓库分发，统一放飞书云空间，按需下载：

| 资源 | 位置 |
| --- | --- |
| L06 离线包（86 张页面图 + 图文版 md，12.3 MB） | [下载 zip](https://my.feishu.cn/file/N3mYbOUAtonJSGx8YhjceTovn8f) |
| L06 页面图（86 张 PNG，可单张取） | [飞书文件夹](https://my.feishu.cn/drive/folder/XXr0fZEcblw14wdi8YBcvsDHnwg) |
| L11 离线包（75 张页面图 + 图文版 md，17.6 MB） | [下载 zip](https://my.feishu.cn/file/WkjlbD8bToySvHxu1wzceY7Fnmh) |
| L11 页面图（75 张 PNG，可单张取） | [飞书文件夹](https://my.feishu.cn/drive/folder/J85cfiUnolko9mdqOguczZhwn31) |
| 17 份讲义 PDF | [01 Slides 讲义](https://my.feishu.cn/drive/folder/MJ56fiLAHlaIbsdt1NqcW96Gnyc) |
| 课程视频 | [03 Videos 课程视频](https://my.feishu.cn/drive/folder/Fxy8fUzFIlxAzUddOPecHakqnOc) |

离线包解压到仓库根目录即可（或 `pwsh tools/setup-assets.ps1 -Url <下载地址>` 自动落位），让 `page_index.md` / `page_speech.md` 里的 `slides/pNNN.png` 显示出来；仓库本身不含图片。

## 三层交付物：全页底稿 / 精讲章 / 速记

同一讲产出三样东西，读的人不同、维护成本也不同。**不要指望一篇文档同时干三件事。**

| 交付物 | 覆盖范围 | 结构 | 谁读 | 什么时候更新 | L06 实际 | L11 实际 |
| --- | --- | --- | --- | --- | --- | --- |
| **全页底稿** | 该讲 PDF 的每一页，一页不落 | 按页平铺：页面图 + 讲义文字 + 视频原话 + 批注位，无主线、无练习 | 写作者、要核对原页的人 | 只在换源/重转写时重建（脚本产物） | 86 页 / 约 16 万字 | 75 页 / 约 15 万字 |
| **精讲章** | 只选 15–20 页 | 有主线：场景 → 概念卡 → 关键页解读 → 最小实现 → 练习 + 答案 | 学员、第一次读这讲的人 | 随理解迭代，改一句就改 | 20 页 / 约 1.2 万字 | 18 页 / 约 1.7 万字 |
| **速记** | 一屏 | 代码块 + 自检三问 | 复习、面试前扫一眼 | 跟着精讲章改 | 章末一节 | 章末一节 |

三条判断标准，用来决定某个讲次该做到哪一层：

1. **能不能写出一句“本讲解决什么决策”**——写不出来，先只做全页底稿，别急着写精讲章。
2. **有没有可跑的东西**（代码、验证器、可复现实验）——有，精讲章才撑得起“最小实现 + 练习”这一层；纯综述型讲次做到“关键页解读 + 练习”即可，不必硬塞代码。
3. **20 页装不下就说明没做取舍**——精讲章的页数是硬约束，超出说明你在做“缩写版底稿”，那就退回去只留底稿。

推进顺序的建议：优先给“前半程主干 + 有视频 + 有可跑示例”的讲次写精讲章（L06 设计模式、L11 数据已是样板）；纯工程细节、与相邻讲次高度重叠的（如 L02 内部机制 176 页、L05 框架 132 页）先只留底稿，等主干写齐再回头补。宁可少两篇精讲，也不要出现两篇互相矛盾的精讲。

每讲两份索引：

| 文件 | 是否入库 | 用途 |
| --- | --- | --- |
| `page_index.git.md` | 是 | 文字版：每页标题 + 讲义文字，无图片语法，GitHub/Gitee 上永不裂图 |
| `page_index.md` | 否（`.gitignore`） | 图文版：页面图 `slides/pNNN.png` + 批注位，只在本机与飞书用 |

逐页底稿同理：`page_speech.git.md` 入库（文字版），`page_speech.md` 只在本机与飞书用（带页面图）。

> 已知缺口：L14 没有 PDF；L15–L19 没有视频；目前只有 L06、L11 做过 ASR。

## 两条交付通道（别混）

| 通道 | 放什么 | 不放什么 |
| --- | --- | --- |
| GitHub / Gitee | Markdown、`tools/` 落位脚本、`page_index.git.md`（无图） | `scripts/`、`slides/` 页面图、`*.json` 中间产物、`page_index.md` 图文版 |
| 飞书云空间 | 在线文档（含页面图）、`W05-lecture09.pdf` 等原始资料 | — |

飞书侧由 `scripts/sync_course_feishu.py` 统一推送：正文里的 `![](slides/pNNN.png)` 会被改写成 `@./slides/pNNN.png`，由 CLI 上传后插入图片；同一篇重复执行是原地覆盖，不会新建副本。映射记在 `docs/course/feishu-map.json`。

## 链接口径（踩过的坑）

- 仓库里的文档（`page-index.md`、`*/page_index.git.md`）只写**绝对地址**：仓库链接用 GitHub blob、本地用 `file:///D:/...`。相对路径在飞书、微信里必然是死链。
- 「图文版」的页面图走 `slides/pNNN.png`，只有本机存在；公开仓库里请不要链它，否则别人点开就是一排裂图。
- 「文字版」刻意不写任何图片语法，页面图只写成一行文本（本地路径 + 飞书页号），所以在 GitHub/Gitee 上永远不裂。

## 已落地

- L06 精讲章：20 张讲义页 + 时间轴 + 中文解读 + 9 道练习。
- L06 全页底稿：86 页，71 页稳定命中视频，88 次页面出现，讲稿按页前/页中/页后分开。
- L11 全页底稿：75 页，60 页命中视频，78 次页面出现，6 条低质量命中已剔除；飞书正本已发，页面图与离线包同样走云空间。
- L11 精讲章：18 张讲义页（18 / 75）、五种来源对照、可验证轨迹的最小流水线、9 道练习。与 L06 精讲章同一套结构，差异说明见上表。
- 17 份讲义共 1491 页全部建索引（L09 换源后 125 页），每讲同时产出 `page_index.md`（本地图文版）与 `page_index.git.md`（仓库文字版，无图片语法、不会裂图）。
- `scripts/extract_lecture.py`：PDF 页面渲染、视频抽帧匹配、ASR 挂载，产出 `lecture.json`。
- `scripts/transcribe.py`：faster-whisper 本地转写（CPU int8）；L06 已转完 76.8 分钟。
- `scripts/merge_transcript.py`：把带时间戳的转写合并回 `lecture.json`。
- `scripts/align_page_speech.py`：按“页面每次出现”对齐讲稿，生成 `page_speech.md/json/html`。
- `scripts/build_course_pages.py`：批量渲染所有 PDF，生成每讲 `page_index.md` / `page_index.git.md` 和总索引。**默认只补缺、不覆盖已有产物**；要按 PDF 重新推导页标题（会覆盖人工校订结果）需显式加 `--refresh-index`。

## 重新生成

脚本只在本地 `scripts/`（`.gitignore` 已排除，不入仓库）：

```bash
# L06：页面 + 时间轴 + 转写
python scripts/extract_lecture.py \
  --pdf D:\Proj\CS329-attachments\slides\W04-lecture06.pdf \
  --video "D:\Proj\CS329-attachments\videos\W04-lec06-Agent Design Patterns & Scaffolds.mp4" \
  --out docs/course/L06-design-patterns --id L06 \
  --title "Agent Design Patterns and Scaffolds" --model small.en

# 若转写是单独跑的，再合并回页面
python scripts/merge_transcript.py \
  --lecture docs/course/L06-design-patterns/lecture.json \
  --transcript _work/l06.transcript.json

# L06：逐页讲稿对齐（全页底稿）
python scripts/align_page_speech.py \
  --lecture docs/course/L06-design-patterns/lecture.json \
  --transcript _work/l06.transcript.json \
  --out docs/course/L06-design-patterns

# 其余 16 份讲义：批量生成全页底稿与总索引（只补缺，不动已存在的产物）
python scripts/build_course_pages.py
```

## 版权

讲义与视频版权归 Stanford University 及课程作者所有。仓库只保留中文批注与索引；`slides/`、`transcript.json`、`lecture.json` 为本地工作产物，已在 `.gitignore` 中排除，不随公开仓库分发。
