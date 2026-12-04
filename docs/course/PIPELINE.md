# 全流程总览：从官网素材到可读课程

> 这份文档回答一个问题：**这门课的资料是怎么被造出来的，别人能不能照着重跑一遍。**
> 素材归档的机制在 [ASSETS.md](ASSETS.md)，工具选型的对比在技能 `course-material-archive` / `course-notes-rebuild` 里；这里只讲阶段、判据和入口命令。

## 一、全景

```text
官网清单 ──► 素材下载 ──► 体积预算压缩 ──► 云盘归档 ──► Markdown 索引
   │                                                          │
   └──► 讲义 PDF ──► 页图 ──► 视频转写 ──► 逐页对齐 ──► 双语写作
                                                          │
                              ┌───────────────────────────┴──────────┐
                        仓库（无图，可 clone）              飞书（图文正本）
                              │                                      │
                        离线包 + 落位命令  ◄──────  同一内容源  ──────┘
```

三层产物，职责不许混：

| 层 | 存放 | 内容 | 大小 |
|---|---|---|---|
| 仓库 | GitHub / Gitee | `*.md`、索引 JSON、通用脚本 | 几 MB |
| 云盘 | 飞书 Drive（01 Slides / 02 Readings / 03 Videos） | PDF、视频、页面图 | GB 级 |
| 离线包 | Release 附件 / 云盘 | 拆好的页图 + 带图 md | ~600MB |

## 二、阶段与入口

| 阶段 | 做什么 | 入口 | 判据 |
|---|---|---|---|
| S0 侦察 | 读系统代理、验连通、查 ffmpeg/node/yt-dlp | `course-material-archive/scripts/probe_env.ps1` | 代理存在则所有 CLI 显式 `--proxy` |
| S1 清单 | 把官网的周/讲/资源抓成 `data.json` | `scripts/sync.py` 抓取段 | 每条 `status=ok`，条数等于官网 |
| S2 素材 | 下载 PDF 与视频 | `_scripts/dl_videos.py` | 文件可打开，页数/时长合理 |
| S3 压缩 | 按目标体积反推码率 | `course-material-archive/scripts/encode_for_cloud.py` | 每条 ≤110MB，<20MB 判残缺 |
| S4 归档 | 串行上传 + manifest | `bulk_upload.py` | manifest 键集 = 期望集，无缺无重 |
| S5 页图 | PDF → 1920px PNG | `course-notes-rebuild/scripts/render_pdf_pages.py` | 页数 = PDF 页数，命名连续 |
| S6 转写对齐 | ASR + dHash 页面时间轴 | `extract_lecture.py` / `align_page_speech.py` | 每处引用能跳回秒数 |
| S7 写作 | 中文导读 + 英文摘要 + 页码锚点 | 人工 + `build_course_pages.py` | 五块结构齐、锚点可核对 |
| S8 发布 | 仓库无图版 + 飞书图文版 | `scripts/sync.py --feishu` + 打包 | 双远端一致、飞书与 md 结构一致 |
| S9 质量门 | 图引用、裂图、链接回检 | `audit_md_images.py` + 人工回检 | 三断言全绿（见下） |

## 三、四条体积与质量口径（全部来自实测）

1. **视频压到 110MB**：飞书分片上传的临时令牌只有 300s，家庭上行 0.4–0.5MB/s 时超过约 130MB 必超时。按 `码率 ≈ 目标MB × 8 × 1024 ÷ 时长 − 64k` 反推，比固定 CRF 稳。
2. **页图宽 1920px**：1491 页约 284MB，平均 190KB/页；再高只增体积不提可读性。
3. **dHash 阈值 10**：全屏幻灯片与 PDF 页距离 0–8，讲者镜头 16–21。
4. **残缺线 20MB**：编码进程被 kill 会留半截文件，体积异常小一律重压。

## 四、版权与权限边界

- 仓库 public，但**只放导读、摘要、链接**；PDF 与视频不搬本体，页面图只进离线包与飞书。
- 飞书 Drive 三分类目录：01 Slides `MJ56fiLAHlaIbsdt1NqcW96Gnyc`、02 Readings `Kd8kfotVjlgzYJduUe6ciZObnyc`、03 Videos `Fxy8fUzFIlxAzUddOPecHakqnOc`。
- 仓库内的 Markdown 是唯一内容源，飞书是分发副本；改动先落 md 再回写飞书，避免两边各改一半。

## 五、验收三断言

```bash
python <skill>/scripts/audit_md_images.py docs --require-all   # 1) 图引用全命中
git ls-files '*.md' | xargs grep -l '!\['                      # 2) 入库 md 无本地图引用
git rev-parse HEAD origin/main && git rev-parse gitee/master    # 3) 双远端一致
```

第 2 条若命中，正解是**拆双版本**（无图版入库、带图版 gitignore），不是删图。

## 六、换一门课要改的六处

| # | 位置 | 改什么 |
|---|---|---|
| 1 | `data.json` | 周/讲/标题/URL 全换，`file` 命名保持 `W{周}-{lecture}-{title}` |
| 2 | `scripts/sync.py` | 官网解析规则与「本周资料」模板字段 |
| 3 | `render_pdf_pages.py` | 只改 `--pdf/--out`，页标题人工校订 |
| 4 | 课程词表 | 换成该课 10–20 个术语（ASR 纠错用） |
| 5 | `pack-assets.ps1` | staging 根、slides glob、PDF 源目录三处 |
| 6 | `setup-assets.*` | 不用改，按包内相对路径落位 |

## 七、这套流程沉淀成了什么

| 资产 | 位置 | 覆盖范围 |
|---|---|---|
| 技能 `course-material-archive` | 五层 `global/skills/` | 素材下载/压缩/上传/打包/双仓 |
| 技能 `course-notes-rebuild` | 五层 `global/skills/` | 页图/转写/对齐/双语写作/双轨发布 |
| 规则 `binary-assets-out-of-git` | 五层 `global/rules/` | 二进制与凭据永不入库 |
| 记忆 `feedback_cli_vs_system_proxy` | 五层 `memory/system/` | 代理误判的判据与代价 |
| 记忆 `feedback_parallel_sessions_same_repo` | 五层 `memory/system/` | 同仓多会话提交纪律 |

两条技能按「素材入库 vs 内容生产」分工，不合并；规则与记忆提供跨项目可迁的约束与事实。
