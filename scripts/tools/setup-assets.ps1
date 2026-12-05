<#
课程资料离线包 · 读者一键落位脚本（Windows）

作用：把 cs329-assets.zip 里的单页图、图文版 md 和 PDF 放到仓库对应位置，
让 docs/course/<讲>/page_index.md 里的图片能正常显示。

用法：
  pwsh tools/setup-assets.ps1 -Zip D:\Downloads\cs329-assets-20261204.zip
  pwsh tools/setup-assets.ps1 -Url https://github.com/.../cs329-assets.zip
  pwsh tools/setup-assets.ps1 -Zip ... -Force      # 覆盖已有文件

不做的事：不写 git、不改 md、不动仓库里已跟踪的文件（只补被 .gitignore 排除的素材）。
#>
param(
    [string]$Zip = "",
    [string]$Url = "",
    [string]$Dest = (Resolve-Path (Join-Path $PSScriptRoot "..\..")).Path,
    [switch]$Force
)

$ErrorActionPreference = "Stop"
Add-Type -AssemblyName System.IO.Compression.FileSystem

if (-not $Zip) {
    if (-not $Url) { throw "需要 -Zip <本地包> 或 -Url <下载地址>" }
    New-Item -ItemType Directory -Path (Join-Path $Dest "_assets\download") -Force | Out-Null
    $Zip = Join-Path $Dest ("_assets\download\" + [IO.Path]::GetFileName($Url))
    "下载 $Url ..."
    Invoke-WebRequest -Uri $Url -OutFile $Zip
}

if (-not (Test-Path $Zip)) { throw "找不到压缩包：$Zip" }

$tmp = Join-Path $env:TEMP ("cs329-assets-" + [Guid]::NewGuid().ToString("N").Substring(0, 8))
New-Item -ItemType Directory -Path $tmp -Force | Out-Null
"解压到 $tmp ..."
[System.IO.Compression.ZipFile]::ExtractToDirectory($Zip, $tmp)

# 兼容包内是否套了一层 cs329-assets/
$root = $tmp
$inner = Get-ChildItem $tmp -Directory | Where-Object { $_.Name -eq "cs329-assets" }
if ($inner) { $root = $inner.FullName }

$copied = 0
$skipped = 0
Get-ChildItem $root -Recurse -File | Where-Object { $_.Name -ne "README.md" } | ForEach-Object {
    $rel = $_.FullName.Substring($root.Length).TrimStart('\')
    if ($rel -like "pdf\*" -or $rel -like "pdf/*") {
        $dst = Join-Path $Dest ("_assets\" + $rel)
    } else {
        $dst = Join-Path $Dest $rel
    }
    New-Item -ItemType Directory -Path (Split-Path $dst) -Force | Out-Null
    if ((Test-Path $dst) -and -not $Force) { $skipped++; return }
    Copy-Item $_.FullName $dst -Force
    $copied++
}

Remove-Item $tmp -Recurse -Force
"`n== 完成 =="
"落位 $copied 个文件，跳过 $skipped 个（已存在；-Force 可覆盖）"
"现在可以打开 docs/course/<讲>/page_index.md 看带图版本（VS Code / Typora / 浏览器均可）。"
