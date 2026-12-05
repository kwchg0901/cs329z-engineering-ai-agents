<#
课程资料离线包 · 维护者打包脚本

把本机散落的素材收拢成一份可分发的 zip，结构镜像仓库路径，读者解压后即可让
docs/course/*/page_index.md 里的 `![P001](slides/p001.png)` 正常显示。

包里放三类东西：
  1. docs/course/<讲>/slides/*.png    —— PDF 拆出来的单页图（md 用的就是它）
  2. docs/course/<讲>/page_index.md   —— 图文版索引（仓库里只有无图的 .git.md）
  3. pdf/                             —— 全部原始 PDF（slides + readings）

用法：
  pwsh tools/pack-assets.ps1                      # 全量打包到 _assets/dist/
  pwsh tools/pack-assets.ps1 -Only L09            # 只打一讲（验证结构）
  pwsh tools/pack-assets.ps1 -AttachDir D:\Proj\CS329-attachments
#>
param(
    [string]$RepoRoot = (Resolve-Path (Join-Path $PSScriptRoot "..\..")).Path,
    [string]$AttachDir = "D:\Proj\CS329-attachments",
    [string]$Only = "",
    [switch]$IncludePdf,
    [string]$OutFile = ""
)

$ErrorActionPreference = "Stop"
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem

$staging = Join-Path $RepoRoot "_assets\_stage\cs329-assets"
if (Test-Path $staging) { Remove-Item $staging -Recurse -Force }
New-Item -ItemType Directory -Path $staging -Force | Out-Null

# 1) 页面图 + 图文版 md
$courseDirs = Get-ChildItem (Join-Path $RepoRoot "docs\course") -Directory |
    Where-Object { $_.Name -match '^L\d+-' -and ($Only -eq "" -or $_.Name -like "$Only*") }

$imgCount = 0
$mdCount = 0
foreach ($d in $courseDirs) {
    $dstSlides = Join-Path $staging ("docs\course\" + $d.Name + "\slides")
    New-Item -ItemType Directory -Path $dstSlides -Force | Out-Null
    $png = Get-ChildItem (Join-Path $d.FullName "slides") -Filter *.png -ErrorAction SilentlyContinue
    foreach ($p in $png) { Copy-Item $p.FullName $dstSlides -Force; $imgCount++ }
    # 只带"带图版"：page_index.md / page_speech.md / README.images.md；.git.md 与无图 README 由仓库提供
    foreach ($md in @("page_index.md", "page_speech.md", "README.images.md")) {
        $src = Join-Path $d.FullName $md
        if (Test-Path $src) {
            Copy-Item $src (Join-Path $staging ("docs\course\" + $d.Name)) -Force
            $mdCount++
        }
    }
    "{0,-24} {1,4} 页" -f $d.Name, $png.Count | Write-Host
}

# 2) 原始 PDF（-Only 子集模式默认不打 PDF：Lxx 与 Wxx-lectureNN 的映射不唯一，只用于结构验证）
$pdfCount = 0
if ((Test-Path $AttachDir) -and -not ($Only -ne "" -and -not $IncludePdf)) {
    $pdfs = Get-ChildItem $AttachDir -Recurse -Filter *.pdf -ErrorAction SilentlyContinue
    foreach ($p in $pdfs) {
        $rel = $p.Directory.FullName.Substring($AttachDir.Length).TrimStart('\')
        $dst = Join-Path $staging ("pdf\" + $rel)
        New-Item -ItemType Directory -Path $dst -Force | Out-Null
        Copy-Item $p.FullName $dst -Force
        $pdfCount++
    }
}

# 3) 包内说明
@"
# CS329 课程资料离线包

解压到仓库根目录即可（或用 tools/setup-assets.ps1 自动落位）：

- ``docs/course/<讲>/slides/*.png`` —— 讲义 PDF 拆成的单页图，md 里 ``![Pxxx](slides/pNNN.png)`` 靠它显示
- ``docs/course/<讲>/page_index.md`` —— 带图的图文版索引（仓库里只有无图的 ``page_index.git.md``）
- ``pdf/`` —— 原始讲义与论文 PDF

页面图与 PDF 版权归 Stanford University 及课程作者所有，仅供个人学习使用，请勿再分发。
"@ | Set-Content (Join-Path $staging "README.md") -Encoding utf8

# 4) 压成 zip（UTF-8 文件名，避免中文乱码）
if (-not $OutFile) {
    $stamp = Get-Date -Format "yyyyMMdd"
    $suffix = if ($Only -ne "") { "-$Only" } else { "" }
    $OutFile = Join-Path $RepoRoot "_assets\dist\cs329-assets-$stamp$suffix.zip"
}
New-Item -ItemType Directory -Path (Split-Path $OutFile) -Force | Out-Null
if (Test-Path $OutFile) { Remove-Item $OutFile -Force }

$zip = [System.IO.Compression.ZipFile]::Open($OutFile, 'Create')
try {
    Get-ChildItem $staging -Recurse -File | ForEach-Object {
        $entryName = "cs329-assets/" + $_.FullName.Substring($staging.Length).TrimStart('\').Replace('\', '/')
        [void][System.IO.Compression.ZipFileExtensions]::CreateEntryFromFile(
            $zip, $_.FullName, $entryName, [System.IO.Compression.CompressionLevel]::Optimal)
    }
} finally { $zip.Dispose() }

$mb = [math]::Round((Get-Item $OutFile).Length / 1MB, 1)
"`n== 完成 =="
"图片 $imgCount 张 / 图文 md $mdCount 份 / PDF $pdfCount 份"
"输出：$OutFile（$mb MB）"
"提示：_assets/ 已在 .gitignore 里，zip 不会进仓库；发布走 GitHub Release 或飞书 Drive。"
