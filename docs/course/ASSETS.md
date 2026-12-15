# 课程资料离线包（ASSETS）

> 仓库只存 Markdown；页面图、PDF、视频这些“重素材”通过离线包分发。**图片永远不进 git。**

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

课程视频**既不在离线包里、也不在仓库和 Release 里**：19 条（18 条 720p 各 90–109 MB，L19 为 1080p），只在飞书 [03 Videos](https://my.feishu.cn/drive/folder/Fxy8fUzFIlxAzUddOPecHakqnOc) 归档。理由有三条：视频会把离线包从 567 MB 涨到 2.3 GB；图片与视频的使用时机不同（写文档要图，看课要视频）；录像版权归 Stanford 与授课教师，公开仓再分发不合适。

命名约定只有一条：**带图的那份加后缀、被 gitignore；仓库里那份不带图**（`page_index.git.md` 用 `.git` 中缀是历史命名，`README.images.md` 用 `.images` 后缀，语义一致：谁进仓库谁不裂图）。

`page_index.md` 里除图片外还有 `file:///D:/...` 的本机导航链接，那些只影响“点链接跳转”，不影响看图。

## 怎么取

三种取法，按需要选：

1. **整包**：下载离线包 zip，解压到仓库根目录，包内结构镜像仓库路径，图片位置自然对上。
2. **一键落位**：仓库自带 `scripts/tools/` 下两份落位脚本（Windows 与 macOS/Linux），只补被 `.gitignore` 排除的素材、不动已跟踪文件、重复执行跳过已存在项；参数见文件头注释。
3. **只取一讲**：包内每讲是独立目录（`docs/course/<讲>/`），只解压需要的那几讲即可，不必下整包。

包内结构大致如下：

| 路径 | 内容 |
| --- | --- |
| `docs/course/<讲>/page_index.md` | 该讲图文版底稿 |
| `docs/course/<讲>/page_speech.md` | 该讲逐页讲稿（带图） |
| `docs/course/<讲>/slides/pNNN.png` | 该讲页面图，按页号命名 |
| `pdf/slides/*.pdf` | 讲义 PDF 原件 |
| `pdf/readings/*.pdf` | 论文与博客 PDF |

PDF 统一落在 `_assets/pdf/` 一侧，不覆盖仓库目录。

## 打包约定（维护者）

整包按日期命名，产物落在 `_assets/dist/`，已被 `.gitignore` 排除。支持三种粒度：全量、只打某一讲、单讲外加全部 PDF。打包脚本是 `scripts/tools/pack-assets.ps1`，随仓库分发。

另有逐讲分包：`scripts/tools/pack-slides.ps1` 把每一讲的页图（可选连同图文版 md）单独打成 `cs329-slides-Lxx.zip`，产物在 `_assets/dist/slides/`，用于逐讲上传飞书 Drive、只取一讲；无讲义页的 L14/L16 自动跳过。

从 PDF 重新拆页用 `scripts/tools/render_slides.py`（PyMuPDF，`pip install pymupdf`）：单讲 `--pdf <PDF> --out docs/course/<讲目录>`，批量 `--batch-attach-dir <附件目录>` 按 `lectureNN` 编号自动匹配本地讲目录，输出 `slides/pNNN.png`，命名与其他脚本一致。

## 发布渠道

| 渠道 | 适用 | 备注 |
| --- | --- | --- |
| 飞书 Drive（唯一渠道） | 逐讲页图包 zip、讲义 PDF、课程视频 | 19 条视频归档在 03 Videos；17 讲逐讲页图包在 05 讲义页图。**不再散建原始图片文件夹**；分片上传临时令牌约 300 秒，批量上传一条一冷却 |
| 仓库 | 只放 Markdown 与索引 | 不含任何媒体文件 |
| Release 附件 | **不使用** | 视频与素材包都不挂 Release：版权限于个人学习，公开再分发不合适；仓库页面也不该承担素材站的体积 |

## 资源存放渠道（两渠道，防膨胀）

页面图只走两条渠道，**不要第三条**：

1. **在线阅读 → 图片随飞书文档嵌入**：推送时由管线把 `slides/pNNN.png` 上传成文档内嵌图片块，读者打开在线文档即看图，这是主用渠道。
2. **离线 / 克隆 → 只认 05 逐讲 zip**：`pack-slides.ps1` 逐讲分包，读者解压到仓库根目录让图文版 md 正常显示。除此之外不再保留原始页图文件夹、旧 all-in-one 包等重复副本。

防膨胀硬规则：

- **仓库零媒体**：`*.png/*.pdf/*.mp4/*.zip` 与 `docs/course/*/slides/` 一律 gitignore，`verify-repo.ps1` 守门，跟踪文件里出现媒体即 FAIL。
- **离线包只走分包脚本**：逐讲 zip 由 `pack-slides.ps1` 生成；不手工往 Drive 散传裸图、不新增原始图片文件夹。
- **PDF 不进逐讲包**：讲义 PDF 只存 01 Slides；逐讲 zip 只含页图 + 图文版 md，避免同一 PDF 被多包重复携带。
- **定期对账**：`audit_images` 复测飞书内嵌图数与本地引用是否一致、缺口是否为 0；被新版分包替代的 legacy 包/旧文件夹及时退役。
- **不再三存同一批图**：同一张页图的权威离线副本只在对应 05 zip 里；在线文档内嵌一份即可，不为单张取图另建散件目录。

> 观察项（暂不处理）：同一讲的索引稿与讲稿稿各嵌一遍全页图，内嵌侧约 2×；若后续还要瘦身，可评估讲稿稿复用索引稿的图片 token（飞书按 token 引用），改动风险高，需单独立项。

## 版权与使用范围

页面图与 PDF 版权归 Stanford University 及课程作者所有，**仅供个人学习使用，不要再分发或商用**。仓库里的中文导读与结构整理是本仓库原创内容。