# 课程资料离线包（ASSETS）

> 仓库只存 Markdown；页面图、PDF、视频这些"重素材"通过离线包分发。**图片永远不进 git。**

## 为什么这么设计

- **体积**：17 讲共 1491 张页面图（284MB）+ 74 份 PDF（327MB）。进 git 会让每次 clone 超过 600MB，且历史不可回收。
- **版权**：讲义与论文版权归 Stanford 及课程作者所有，公开仓库只放导读、结构与链接，不搬运文件本体。
- **可读性**：`page_index.md`（带图）用相对路径 `slides/pNNN.png`，只要有素材就能在 VS Code / Typora / 浏览器里直接看图，和在线版一致。

## 仓库里 / 离线包里 各有什么

| 文件 | 在仓库 | 在离线包 | 说明 |
| --- | --- | --- | --- |
| `page_index.git.md` | ✅ | — | 文字版，**刻意不写图片语法**，GitHub/Gitee 上不会裂图 |
| `page_index.md` | ❌（gitignore） | ✅ | 图文版，`![P001](slides/p001.png)` 相对路径 |
| `page_speech.md` | ❌ | ✅ | 逐页讲稿（带图） |
| `README.md`（如 L06 精讲章） | ✅ | — | 无图版：图片位置写成 `> 🖼 页面图：slides/pNNN.png` 指引 |
| `README.images.md` | ❌（gitignore） | ✅ | 带图版目录页 |
| `slides/*.png` | ❌ | ✅ | PDF 拆出的单页图 |
| `pdf/` 原始讲义与论文 | ❌ | ✅ | 与飞书 Drive 同一批文件 |
| `tools/setup-assets.*` | ✅ | — | 一键落位脚本 |

命名约定只有一条：**带图的那份加后缀、被 gitignore；仓库里那份不带图**（`page_index.git.md` 用 `.git` 中缀是历史命名，`README.images.md` 用 `.images` 后缀，语义一致：谁进仓库谁不裂图）。

`page_index.md` 里除图片外还有 `file:///D:/...` 的本机导航链接，那些只影响"点链接跳转"，不影响看图。

## 获取与落位

**方式一：一键（推荐）**

```powershell
# Windows
pwsh tools/setup-assets.ps1 -Zip D:\Downloads\cs329-assets-20261204.zip
pwsh tools/setup-assets.ps1 -Url https://github.com/kwchg0901/cs329z-engineering-ai-agents/releases/download/assets-v1/cs329-assets-20261204.zip
```

```bash
# macOS / Linux
bash tools/setup-assets.sh --zip ~/Downloads/cs329-assets-20261204.zip
bash tools/setup-assets.sh --url https://example.com/cs329-assets-20261204.zip
```

脚本只补被 `.gitignore` 排除的素材，不动仓库已跟踪的文件；重复执行会跳过已存在项（`-Force` / `--force` 覆盖）。PDF 统一落到 `_assets/pdf/`。

**方式二：手动解压**

包内结构镜像仓库路径，解压到仓库根目录即可：

```
cs329-assets/
  docs/course/L09-optimization/page_index.md
  docs/course/L09-optimization/slides/p001.png ... p125.png
  pdf/slides/*.pdf
  pdf/readings/*.pdf
```

**方式三：只取单讲**

不想下 600MB 就只取一讲：包里每讲是独立目录，用 `unzip cs329-assets.zip "cs329-assets/docs/course/L09-*" -d .`。

## 维护者：怎么重新打包

```powershell
pwsh tools/pack-assets.ps1                      # 全量 → _assets/dist/cs329-assets-YYYYMMDD.zip
pwsh tools/pack-assets.ps1 -Only L09            # 只打一讲（验证结构，不含 PDF）
pwsh tools/pack-assets.ps1 -IncludePdf -Only L09  # 单讲 + 全部 PDF
pwsh tools/pack-assets.ps1 -AttachDir D:\Proj\CS329-attachments
```

`-AttachDir` 指向 PDF 原件目录（默认 `D:\Proj\CS329-attachments`）。产物落在 `_assets/dist/`，已被 `.gitignore` 排除。

## 发布渠道

| 渠道 | 适用 | 备注 |
| --- | --- | --- |
| GitHub Release 附件 | 公开分发 | 单文件上限 2GB，600MB 的包可直接放 |
| Gitee Release 附件 | 国内加速 | 有单文件体积限制，超过就只挂 GitHub |
| 飞书 Drive | 自用/小范围 | 已存三分类目录（01 Slides / 02 Readings / 03 Videos） |

## 版权与使用范围

页面图与 PDF 版权归 Stanford University 及课程作者所有，**仅供个人学习使用，不要再分发或商用**。仓库里的中文导读与结构整理是本仓库原创内容。
