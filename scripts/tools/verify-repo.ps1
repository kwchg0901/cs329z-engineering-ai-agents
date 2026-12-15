#Requires -Version 7.0
<#
质量门：一次跑完五项断言，任一不过即 exit 1。

用法：
  pwsh scripts/tools/verify-repo.ps1                          # 当前目录为仓库根
  pwsh scripts/tools/verify-repo.ps1 -Root D:\Proj\HandsOnCS329
  pwsh scripts/tools/verify-repo.ps1 -SkipRemote                # 无凭据时跳过第 4/5 项

凭据：仓库根 .env 里的 GITHUB_OWNER / GITHUB_PAT / GITEE_OWNER / GITEE_TOKEN（.env 已 gitignore）。
断言：
  1) 跟踪文件无媒体与 .py
  1b) 文件/目录名不含空格，分词只用 _ 或 -
  2) 代码块感知的相对/本地死链扫描
  2b) 内链目标必须是已跟踪文件（存在但被 gitignore/未 add → 公开侧 404）
  2c) 课时标题风格：讲稿 `# LXX 标题 · 全页底稿（N 页逐页讲稿）`、索引 `# LXX 标题`，N 须与正文页数一致
  3) GitHub blob 链接逐条解析
  4) 本地 HEAD / GitHub main / Gitee main 三 SHA 对齐
  5) /releases 无 asset（视频只在飞书 03 Videos）
  6) docsify 侧栏覆盖：docs 下每篇读者面 md 都在 _sidebar.md 里（调 gen-sidebar.ps1 -Check）
#>
param(
    [string]$Root = "",
    [string]$GithubRepo = "",
    [string]$GiteeRepo = "",
    [switch]$SkipRemote
)

$ErrorActionPreference = "Stop"
if ([string]::IsNullOrWhiteSpace($Root)) { $Root = (Get-Location).Path }
$Root = (Resolve-Path $Root).Path
Push-Location $Root
$script:fail = 0
$script:pass = 0

function Ok([string]$msg) { $script:pass++; Write-Host "  [PASS] $msg" -ForegroundColor Green }
function Bad([string]$msg, [string[]]$detail = @()) {
    $script:fail++
    Write-Host "  [FAIL] $msg" -ForegroundColor Red
    $detail | Select-Object -First 20 | ForEach-Object { Write-Host "         $_" -ForegroundColor DarkYellow }
}

function Read-DotEnv([string]$path) {
    $map = @{}
    if (Test-Path $path) {
        Get-Content $path -Encoding UTF8 | ForEach-Object {
            if ($_ -match '^\s*([A-Za-z_][A-Za-z0-9_]*)\s*=\s*(.+?)\s*$') { $map[$matches[1]] = $matches[2].Trim('"').Trim("'") }
        }
    }
    return $map
}

$envMap = Read-DotEnv (Join-Path $Root ".env")

function Get-RemoteSlug([string]$remote) {
    $url = (git remote get-url $remote 2>$null)
    if (-not $url) { return $null }
    if ($url -match '[:/]([^/:]+)/([^/]+?)(\.git)?$') { return "$($matches[1])/$($matches[2])" }
    return $null
}

if (-not $GithubRepo) {
    if ($envMap["GITHUB_REPO"]) { $GithubRepo = $envMap["GITHUB_REPO"] }
    else {
        $slug = Get-RemoteSlug "origin"
        if ($slug) { $GithubRepo = $slug }
    }
}
if (-not $GiteeRepo) {
    if ($envMap["GITEE_REPO"]) { $GiteeRepo = $envMap["GITEE_REPO"] }
    else {
        $slug = Get-RemoteSlug "gitee"
        if ($slug) { $GiteeRepo = $slug }
    }
}
Write-Host "   repo: github=$GithubRepo gitee=$GiteeRepo" -ForegroundColor DarkGray

Write-Host "== verify-repo: $Root ==" -ForegroundColor Cyan

# ---------- 1) 跟踪文件无媒体；.py 仅允许在 scripts/tools/（随仓库分发的工具） ----------
$tracked = @(git ls-files)
$leak = @($tracked | Where-Object {
    if ($_ -match '\.(png|jpe?g|gif|pdf|mp4|mov|zip)$') { $true }
    elseif ($_ -match '\.py$' -and $_ -notmatch '^scripts/tools/') { $true }
    else { $false }
})
if ($leak.Count -eq 0) { Ok "跟踪文件 $($tracked.Count) 个，无 图片/PDF/视频/压缩包；.py 仅在 tools/" }
else { Bad "跟踪文件里混入媒体或私有 .py（$($leak.Count) 个）" $leak }

# ---------- 1b) 文件名规范：不含空格，分词只用 _ 或 - ----------
$badName = @($tracked | Where-Object {
    ($_ -split '[/\\]') | Where-Object { $_ -match '\s' }
})
if ($badName.Count -eq 0) { Ok "文件名/目录名无空格，分词仅用 _ / -" }
else { Bad "路径含空格（$($badName.Count) 个）" $badName }


# ---------- 2) 代码块感知的死链扫描 ----------
$mdFiles = @($tracked | Where-Object { $_ -match '\.md$' })
$trackedSet = [System.Collections.Generic.HashSet[string]]::new([string[]]$tracked, [StringComparer]::OrdinalIgnoreCase)
$badLinks = @()
$ghostLinks = @()
foreach ($f in $mdFiles) {
    $dir = Split-Path $f -Parent
    if ([string]::IsNullOrWhiteSpace($dir)) { $dir = "." }
    $lines = Get-Content -LiteralPath $f -Encoding UTF8
    $inFence = $false
    for ($i = 0; $i -lt $lines.Count; $i++) {
        $line = $lines[$i]
        if ($line -match '^\s*```') { $inFence = -not $inFence; continue }
        if ($inFence) { continue }
        $text = [regex]::Replace($line, '`[^`]*`', '')
        foreach ($m in [regex]::Matches($text, '\[[^\]]*\]\(([^)\s]+)\)')) {
            $url = $m.Groups[1].Value
            if ($url -match '^(https?:|mailto:|#)') { continue }
            $local = ($url -replace '#.*$', '')
            if ($local -eq '') { continue }
            if ($local -match '^file:///') {
                $abs = ($local -replace '^file:///', '')
                if (-not (Test-Path -LiteralPath ($abs -replace '/', '\'))) { $badLinks += "$f -> $url" }
                continue
            }
            if ($local -match '^[A-Za-z]:/') {
                if (-not (Test-Path -LiteralPath ($local -replace '/', '\'))) { $badLinks += "$f -> $url" }
                continue
            }
            $full = Join-Path $dir $local
            if (-not (Test-Path -LiteralPath ($full -replace '/', '\'))) { $badLinks += "$f -> $url"; continue }
            # 文件存在但没入库（被 gitignore 或未 add）：仓库读者拿到的是 404
            if ($local -match '\.md$') {
                $relPath = [System.IO.Path]::GetFullPath($full).Substring($Root.Length + 1).Replace('\', '/')
                if (-not $trackedSet.Contains($relPath)) { $ghostLinks += "$f -> $url（文件在但未跟踪，公开侧 404）" }
            }
        }
    }
}
if ($badLinks.Count -eq 0) { Ok "死链 0（$($mdFiles.Count) 篇 Markdown，已剥离代码块与行内代码）" }
else { Bad "死链 $($badLinks.Count) 条" $badLinks }
if ($ghostLinks.Count -eq 0) { Ok "内链目标全部已跟踪，无本地有仓库无的幽灵链接" }
else { Bad "幽灵内链 $($ghostLinks.Count) 条：指向被 gitignore 或未 add 的本地文件" $ghostLinks }

# ---------- 3) GitHub blob 链接可解析 ----------
$ghBad = @()
foreach ($f in $mdFiles) {
    $text = Get-Content -LiteralPath $f -Raw -Encoding UTF8
    foreach ($m in [regex]::Matches($text, 'github\.com/[^/\s]+/[^/\s]+/(?:blob|tree)/[^/\s]+/([^)#?\s]+)')) {
        $p = $m.Groups[1].Value
        if (-not (Test-Path -LiteralPath ($p -replace '/', '\'))) { $ghBad += "$f -> $p" }
    }
}
if ($ghBad.Count -eq 0) { Ok "GitHub blob 链接全部可解析" } else { Bad "GitHub blob 失效 $($ghBad.Count) 条" $ghBad }

# ---------- 2c) 课时标题风格与页数一致 ----------
$titleBad = @()
$titleChecked = 0
$courseFiles = git ls-files 'docs/course/L*' | Where-Object { $_ -match 'page_(speech|index)\.git\.md$' }
foreach ($rel in $courseFiles) {
    $full = Join-Path $Root ($rel -replace '/', '\')
    if (-not (Test-Path -LiteralPath $full)) { continue }
    $lines = Get-Content -LiteralPath $full -Encoding UTF8
    $head = ($lines | Where-Object { $_.Trim() -ne '' } | Select-Object -First 1)
    $pages = ($lines | Where-Object { $_ -match '^### P\d+' }).Count
    $titleChecked++
    if ($rel -match 'page_speech\.git\.md$') {
        if ($head -notmatch '^# (L\d\d) (.+) · 全页底稿（(\d+) 页逐页讲稿）$') {
            $titleBad += "$rel -> 标题不合讲稿规范：$head"
        }
        elseif ([int]$matches[3] -ne $pages) {
            $titleBad += "$rel -> 标题页数 $($matches[3]) ≠ 正文页数 $pages"
        }
    }
    elseif ($head -notmatch '^# L\d\d .+$' -or $head -match '·') {
        $titleBad += "$rel -> 标题不合索引规范：$head"
    }
}
if ($titleBad.Count -eq 0) { Ok "课时标题风格统一（$titleChecked 篇，页数与正文一致）" }
else { Bad "课时标题 $($titleBad.Count) 篇不合规" $titleBad }

# ---------- 6) 侧栏覆盖（docsify 手写清单最容易"书里有、侧栏没有"） ----------
$gsPath = Join-Path $Root 'scripts/tools/gen-sidebar.ps1'
if (Test-Path $gsPath) {
    & pwsh -NoProfile -File $gsPath -Root $Root -Check | Out-Host
    if ($LASTEXITCODE -eq 0) { $script:pass++ } else { $script:fail++ }
}
else { Write-Host "  [SKIP] 未找到 gen-sidebar.ps1，跳过侧栏覆盖检查" -ForegroundColor DarkGray }

# ---------- 4) 三 SHA 对齐 ----------
$localSha = (git rev-parse HEAD).Trim()
if ($SkipRemote) {
    Write-Host "  [SKIP] 远端 SHA 与 Release 检查（-SkipRemote）" -ForegroundColor DarkGray
}
else {
    $gh = $null; $gt = $null
    try {
        $h = @{ Authorization = "Bearer $($envMap['GITHUB_PAT'])"; 'User-Agent' = 'verify-repo'; Accept = 'application/vnd.github+json' }
        $gh = (Invoke-RestMethod -Uri "https://api.github.com/repos/$GithubRepo/branches/main" -Headers $h).commit.sha
    }
    catch { Write-Host "  [SKIP] GitHub API 不可用：$($_.Exception.Message)" -ForegroundColor DarkGray }
    try {
        $gt = (Invoke-RestMethod -Uri "https://gitee.com/api/v5/repos/$GiteeRepo/branches/main?access_token=$($envMap['GITEE_TOKEN'])").commit.sha
    }
    catch { Write-Host "  [SKIP] Gitee API 不可用：$($_.Exception.Message)" -ForegroundColor DarkGray }

    $pairs = @()
    if ($gh) { $pairs += "GitHub=$($gh.Substring(0,7))" }
    if ($gt) { $pairs += "Gitee=$($gt.Substring(0,7))" }
    $allSame = $true
    if ($gh -and $gh -ne $localSha) { $allSame = $false }
    if ($gt -and $gt -ne $localSha) { $allSame = $false }
    if ($pairs.Count -eq 0) { Write-Host "  [SKIP] 无远端数据，未判定" -ForegroundColor DarkGray }
    elseif ($allSame) { Ok "三 SHA 同点：local=$($localSha.Substring(0,7)) $($pairs -join ' ')" }
    else { Bad "远端未对齐：local=$($localSha.Substring(0,7)) $($pairs -join ' ')" }

    # ---------- 5) Release 必须为零（视频只在飞书） ----------
    if ($gh) {
        try {
            $h = @{ Authorization = "Bearer $($envMap['GITHUB_PAT'])"; 'User-Agent' = 'verify-repo' }
            $rels = @(Invoke-RestMethod -Uri "https://api.github.com/repos/$GithubRepo/releases" -Headers $h | Where-Object { $_ })
            $assets = 0
            foreach ($r in $rels) {
                $n = @($r.assets).Count
                if ($n -gt 0) { $assets += $n; Write-Host "  [BAD] tag $($r.tag_name) 挂着 $n 个 asset（口径：视频只在飞书）" -ForegroundColor Red }
            }
            if ($assets -gt 0) { Bad "Release 共 $assets 个 asset（口径：恒为 0）" }
            else { Ok "Release 0 个、asset 0 个（视频只在飞书 03 Videos）" }
        }
        catch { Write-Host "  [SKIP] Release 检查失败：$($_.Exception.Message)" -ForegroundColor DarkGray }
    }
}

Pop-Location
Write-Host ""
if ($script:fail -eq 0) {
    Write-Host "== 全部通过（$($script:pass) 项）==" -ForegroundColor Green
    exit 0
}
else {
    Write-Host "== 失败 $($script:fail) 项，通过 $($script:pass) 项 ==" -ForegroundColor Red
    exit 1
}

