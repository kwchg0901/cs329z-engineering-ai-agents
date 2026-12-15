<#
单讲讲义页图离线包 · 维护者打包脚本（与 pack-assets.ps1 配套）

把每一讲的 slides 拆页图（可选连同图文版 md）单独打成一个 zip，方便只取一讲、
也便于逐讲上传飞书 Drive。包内结构镜像仓库路径，读者解压到仓库根目录即可让
docs/course/<讲>/page_index.md 里的 `![P001](slides/pNNN.png)` 正常显示。

与 pack-assets.ps1 的分工：
  - pack-assets.ps1  整包（全部讲 + PDF + 图文 md），产物一份大 zip
  - pack-slides.ps1  逐讲分包（每讲一个 zip），默认只带页图与图文 md，不带 PDF

用法：
  pwsh tools/pack-slides.ps1                         # 全量逐讲打包到 _assets/dist/slides/
  pwsh tools/pack-slides.ps1 -Only L09               # 只打一讲
  pwsh tools/pack-slides.ps1 -OutDir D:\Temp\slides # 自定义输出目录
  pwsh tools/pack-slides.ps1 -NoMd                   # 只打页图，不带图文 md
#>
param(
    [string]$RepoRoot = (Resolve-Path (Join-Path $PSScriptRoot "..\..")).Path,
    [string]$Only = "",
    [string]$OutDir = "",
    [switch]$NoMd
)

$ErrorActionPreference = "Stop"
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem

if (-not $OutDir) {
    $OutDir = Join-Path $RepoRoot "_assets\dist\slides"
}
New-Item -ItemType Directory -Path $OutDir -Force | Out-Null

$courseDirs = Get-ChildItem (Join-Path $RepoRoot "docs\course") -Directory |
    Where-Object { $_.Name -match '^L\d+-' -and ($Only -eq "" -or $_.Name -like "$Only*") }

$totalImg = 0
$totalMb = 0.0
foreach ($d in $courseDirs) {
    $lec = $d.Name.Substring(0, 3)  # Lxx
    $stage = Join-Path $OutDir ("_stage\" + $d.Name)
    if (Test-Path $stage) { Remove-Item $stage -Recurse -Force }
    New-Item -ItemType Directory -Path $stage -Force | Out-Null

    # 1) 页图
    $png = Get-ChildItem (Join-Path $d.FullName "slides") -Filter *.png -ErrorAction SilentlyContinue
    if (-not $png -or $png.Count -eq 0) {
        "{0,-24} 无讲义页（对话 / 客座讲座），跳过" -f $d.Name
        continue
    }
    $dstSlides = Join-Path $stage ("docs\course\" + $d.Name + "\slides")
    New-Item -ItemType Directory -Path $dstSlides -Force | Out-Null
    foreach ($p in $png) { Copy-Item $p.FullName $dstSlides -Force }

    # 2) 图文版 md（page_index / page_speech / README.images）；.git.md 由仓库提供
    $mdCount = 0
    if (-not $NoMd) {
        foreach ($md in @("page_index.md", "page_speech.md", "README.images.md")) {
            $src = Join-Path $d.FullName $md
            if (Test-Path $src) {
                Copy-Item $src (Join-Path $stage ("docs\course\" + $d.Name)) -Force
                $mdCount++
            }
        }
    }

    # 3) 压成 zip，包名 cs329-slides-Lxx.zip
    $zipName = "cs329-slides-" + $lec + ".zip"
    $zipPath = Join-Path $OutDir $zipName
    if (Test-Path $zipPath) { Remove-Item $zipPath -Force }
    $zip = [System.IO.Compression.ZipFile]::Open($zipPath, 'Create')
    try {
        Get-ChildItem $stage -Recurse -File | ForEach-Object {
            $entry = "cs329-slides-" + $lec + "/" + $_.FullName.Substring($stage.Length).TrimStart('\').Replace('\', '/')
            [void][System.IO.Compression.ZipFileExtensions]::CreateEntryFromFile(
                $zip, $_.FullName, $entry, [System.IO.Compression.CompressionLevel]::Optimal)
        }
    } finally { $zip.Dispose() }

    $mb = [math]::Round((Get-Item $zipPath).Length / 1MB, 1)
    $totalImg += $png.Count
    $totalMb += $mb
    "{0,-24} {1,4} 页  md {2}  {3,6} MB" -f $d.Name, $png.Count, $mdCount, $mb
}

Remove-Item (Join-Path $OutDir "_stage") -Recurse -Force -ErrorAction SilentlyContinue
"`n== 完成 =="
"共 $($courseDirs.Count) 讲 / $totalImg 张页图 / $([math]::Round($totalMb,1)) MB"
"输出目录：$OutDir"
"提示：_assets/ 与 *.zip 已在 .gitignore 里，不会进仓库；发布走飞书 Drive。"
