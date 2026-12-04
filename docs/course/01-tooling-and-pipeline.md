# 视频→讲义→笔记：工具选型与抽取流水线

> 目标不是“把视频转成文字”，而是建立一条可追溯的证据链：**哪一页讲义、在视频的第几秒、老师当时说了什么、我们据此补了什么**。

## 一、结论先行

我们已经有 17 份官方讲义 PDF，视频只是补充证据，不是版面的来源。因此选型分两条路：

| 场景 | 首选 | 理由 |
| --- | --- | --- |
| 有官方 PDF 的正课 | `lecture-to-notes` 的“PDF deck 优先”架构 + 本仓库的 `scripts/extract_lecture.py` | 页面直接从 PDF 渲染，清晰、无遮挡、可引用；视频只负责转写与时间戳 |
| 无讲义 PDF 的客座/对谈（吴恩达、SWE-bench、Demo Day） | `video-devour` | ASR + 关键帧 + 结构化报告一条龙，适合把“只有视频”的素材先啃成初稿 |
| 只需要把录屏里的 PPT 抠出来 | `vid2slides` / `slide-extract` | 纯视觉抽页，快；但有镜头切换、鼠标遮挡时不如官方 PDF |

**不要**把“从视频抽幻灯片”当主流程：课堂录像大量时间在拍人、拍白板，抽出来的页面既有透视变形也有遮挡，后期清洗成本高于直接用 PDF。

## 二、候选工具对比

星数为 2026-12 查询时的 GitHub 数据，仅作活跃度参考。

| 工具 | 星 | 许可证 | 能力 | 适合我们吗 |
| --- | --- | --- | --- | --- |
| [datawhalechina/video-devour](https://github.com/datawhalechina/video-devour) | 179 | MIT | FunASR 转写、VLM 选关键帧、章节大纲、视频切片、图文报告；另有测验、导图、学习卡片、公众号草稿 | **适合客座讲座**。中文生态完整，但产物是“视频笔记”，不是“讲义页对齐” |
| [drpwchen/lecture-to-notes](https://github.com/drpwchen/lecture-to-notes) | 124 | MIT | 本地 faster-whisper、抽帧、OCR、VLM、**PDF deck 优先**、`slides_grounded.json`、同步 HTML 阅读器 | **架构最值得借鉴**。明确把“讲义页 + 转写 + 时间戳”做成可追溯证据 |
| [HHousen/lecture2notes](https://github.com/HHousen/lecture2notes) | 69 | AGPL-3.0 | CNN 幻灯片分类、透视裁剪、聚类去重、OCR、ASR、抽取/生成式摘要 | 研究型全流程；适合“拍的幻灯片”而非官方 PDF，栈偏老 |
| [szanni/slideextract](https://github.com/szanni/slideextract) | 75 | 未标 | 从视频中抽幻灯片 | 只解决抽页，不解决讲解对齐 |
| [patrickmineault/vid2slides](https://github.com/patrickmineault/vid2slides) | 58 | 未标 | 抽幻灯片 | 同上，轻量 |
| [johan456789/slide-extractor](https://github.com/johan456789/slide-extractor) | 21 | 未标 | 抽页并生成可搜索 OCR PDF | 产物是 PDF，不是结构化笔记 |
| [krystophny/slidegeist](https://github.com/krystophny/slidegeist) | 6 | 未标 | FFmpeg 场景检测 + Whisper HTTP + Tesseract + Markdown；按“每小时约 30 页”自适应阈值 | 算法干净，适合读实现；生态太小，不作为主依赖 |

补充：BibiGPT、Video2Any 这类商业产品能做“视频转 PPT”，但在线服务、版权与稳定性都不适合作为课程生产底座；只可作为应急。

## 三、为什么是“PDF 优先 + 视频佐证”

`lecture-to-notes` 的路线图里有一句关键设计：**PDF deck 走 `build_slides_from_pdf.py`，页面渲染 + 内嵌文字；只有“视频里才有幻灯片”时才走抽帧**。这正好匹配 CS329Z：官网给了 17 份 PDF，视频里反而是“人 + 幕布 + 局部投影”。

我们保留它的三个原则：

1. **页面是页面，讲解是讲解**：页面图从 PDF 来，讲解从 ASR 来，二者用时间戳绑定。
2. **每个结论能回到证据**：正文里出现的“老师提到”“课上强调”，必须能点回视频秒数或讲义页码。
3. **ASR 不自动改写**：专有名词、数字、论文名保留原样，疑点标记出来人工核。

## 四、本仓库的轻量流水线

```text
PDF ──► PyMuPDF 渲染 1920px 页面 ──► slides/pXX.png
  └──► 逐页文字 ───────────────────► lecture.json

视频 ─► ffmpeg 16k 单声道 ─► faster-whisper ─► transcript.json（带时间戳）
  └──► 0.5fps 抽帧 ─► dHash 与 PDF 页比对 ─► 页面出现时间段（timeline）

timeline + transcript ─► 每页挂上“这一页在讲什么” ─► lecture.json
```

对应脚本：

```bash
# 一次跑完：页面、时间轴、转写
python scripts/extract_lecture.py \
  --pdf D:\Proj\CS329-attachments\slides\W04-lecture06.pdf \
  --video "D:\Proj\CS329-attachments\videos\W04-lec06-Agent Design Patterns & Scaffolds.mp4" \
  --out docs/course/L06-design-patterns --id L06 \
  --title "Agent Design Patterns and Scaffolds" --model small.en

# 逐页讲稿对齐：按“页面每次出现”单列，不把多次出现合成一个大窗
python scripts/align_page_speech.py \
  --lecture docs/course/L06-design-patterns/lecture.json \
  --transcript _work/l06.transcript.json \
  --out docs/course/L06-design-patterns \
  --video-url https://youtu.be/JC_pLC5EX_w

# 其余讲义：批量生成所有页面的 Markdown 底稿与总索引（只补缺，不动已存在的产物）
python scripts/build_course_pages.py
```

> `page_index*.md` 的页标题是用 PDF 文本启发式取的，之后经人工校订。重跑脚本默认**跳过已存在的产物**，只有加 `--refresh-index` 才会整体重算（会覆盖校订结果）。

产出分三层：

| 文件 | 粒度 | 用途 |
| --- | --- | --- |
| `page_speech.md` | 每页每次出现 | 页面 ↔ 讲稿对齐，适合做逐页批注和视频核对 |
| `page_index.md` | 每页 | 只有 PDF 的讲次，保留全部页面和文字节选，留批注位 |
| `page-index.md` | 全课程 | 17 份讲义的页数、底稿链接、视频/精讲状态 |

L06 的实测对齐结果：86 页里 71 页稳定命中，88 次页面出现，15 页未命中，29 段无投影共 24.6 分钟；低置信度命中剔除 9 段。未命中不等于没讲，很多是讲者镜头或白板，原话留在“无投影时段”里。

已实测的点：

- 全屏讲幻灯片时，dHash 与 PDF 页的距离为 0–8；切到讲者镜头时距离升到 16–21。阈值取 10 能稳定区分。
- 讲义页与视频并非一一对应：同一页会多次出现、动画会停留，时间轴按“连续命中 ≥2 个采样点”合并。
- 只有镜头、没有投影的段落不会命中任何页，这正好留给“讲者原话”而不是硬配页面。
- L06 实测：86 页讲义、76.8 分钟视频、1706 段转写；76/86 页与转写有时间交集，严格页面命中去重后 71 页稳定命中，正文引用 5 处并带秒级链接。

### 逐页讲稿对齐：`scripts/align_page_speech.py`

`extract_lecture.py` 的 `attach_transcript()` 把同一页的**所有出现时段**合并成一个 `[min(start), max(end)]` 大窗口，
同一页出现 6 次时窗口横跨数十分钟，会把别的页的讲解串进来。因此单独加了对齐脚本：

```bash
python scripts/align_page_speech.py \
  --lecture docs/course/L06-design-patterns/lecture.json \
  --transcript _work/l06.transcript.json \
  --out docs/course/L06-design-patterns \
  --before 20 --after 20 --max-dist 8 --min-duration 6 \
  --video-url https://youtu.be/JC_pLC5EX_w
```

规则：

1. **按次不按页**：每次页面命中单独成为一个 occurrence，`during` 只取与该次窗口相交的 ASR 句。
2. **语境只取空档**：`before` 从「上一次任意页面结束」到「本次开始」，`after` 从「本次结束」到「下一次任意页面开始」，再分别截断到 20 秒；不会跨过相邻页面。
3. **质量过滤**：dHash 距离 > 8 或持续 < 6 秒的命中剔除并留痕，不静默丢弃。
4. **无投影单独列**：相邻命中之间超过 20 秒的空档作为「讲者镜头 / 白板」段落输出，不硬配页面。

L06 实测：86 页 → 命中 71 页 / 88 次出现，剔除 9 段低质量命中，另有 29 段无投影空档（24.6 分钟）。
产物：`page_speech.json`（结构化）、`page_speech.md`（逐页文字稿）、`page_speech.html`（左图右稿、可搜索、时间戳可跳回视频）。

## 五、转写与对齐的坑

| 坑 | 处理 |
| --- | --- |
| YouTube 直连被断 | 本机无代理时 `yt-dlp` 抓字幕会 `WinError 10054`；改用本地 MP4 + faster-whisper，或给 yt-dlp 配代理 |
| PyAV 与 faster-whisper 版本冲突 | `av.open(..., metadata_errors=...)` 报错；改为 `wave` 读 PCM 后直接传 numpy 数组，绕开 PyAV |
| 76 分钟 CPU 转写慢 | `small.en` + `int8` 可跑，但需数十分钟；有 GPU 的机器用 `float16`，或只转写重点段落 |
| ASR 把术语听错 | 建立课程词表（ReAct、Reflexion、CodeAct、LLMCompiler、Pi、MemGPT），转写后批量替换并标记 |
| 页面时间轴漂移 | 以“页面首次稳定出现”的起点为准，不用镜头切换点；旁白跨页时保留重叠区间 |

## 六、给后续客座讲座的兜底

吴恩达对谈、SWE-bench 客座、Demo Day 没有讲义 PDF，走 `video-devour` 更省事：

```bash
git clone https://github.com/datawhalechina/video-devour
# 按其 README 启动后端/桌面端，或直接调用 .agents/skills/videodevour/scripts/devour.py
python .agents/skills/videodevour/scripts/devour.py process "<视频链接或本地文件>" --level 大学
```

它产出的 `final_report.md` 只作为**初稿**：章节结构可用，关键帧可挑，但其中的概括句必须回到原视频核对后再进入课程正文。
