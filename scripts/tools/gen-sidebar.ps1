#Requires -Version 7.0
<#
侧栏生成/校验器：docsify 的 _sidebar.md 是手写清单，很容易"书里有、侧栏没有"。
本脚本把 docs/ 的 Markdown 树当作事实源，对比 _sidebar.md：

  pwsh scripts/tools/gen-sidebar.ps1 -Check    # 只校验（verify-repo.ps1 调它），有缺口 exit 1
  pwsh scripts/tools/gen-sidebar.ps1 -Write    # 重写 _sidebar.md：保留已有短名，补新增、删失效

分区规则（顺序固定）：
  首页       docs/README.md
  课程       course/README.md、course/00-blueprint.md、course/01-page-index.md
  精讲章     course/L*/README.md、course/L*/EXERCISES.md
  全页底稿   course/L*/page_index.git.md（逐讲页级索引，按 L 号排序）
  流程与素材 course/PIPELINE.md、course/ASSETS.md
  周文档     weeks/*.md
  其他       其余 docs 根目录的 .md（如 00-whitepaper.md）

不进侧栏（生成器产物，由 01-page-index.md 索引）：*.git.md、*.images.md
不进侧栏（docsify 内部页）：下划线开头的文件，如 _sidebar.md、_404.md
新条目的标题取自文件首个 H1，截到第一个 · 或 / 之前；生成后请人工改短。
#>
param(
    [string]$Root = "",
    [string]$DocsDir = "docs",
    [switch]$Check,
    [switch]$Write
)

$ErrorActionPreference = "Stop"
if ([string]::IsNullOrWhiteSpace($Root)) { $Root = (Get-Location).Path }
$docs = Join-Path (Resolve-Path $Root).Path $DocsDir
if (-not (Test-Path $docs)) { Write-Error "找不到 docs 目录：$docs"; exit 2 }
$sidebarPath = Join-Path $docs "_sidebar.md"

$excluded = '\.images\.md$|page_speech\.git\.md$'
# 只认 git 跟踪的文件：工作区里的 page_index.md / page_speech.md 等生成副本不进侧栏
$trackedDocs = @(git -C $Root ls-files 2>$null | Where-Object { $_ -match '^docs/.+\.md$' })
$all = if ($trackedDocs.Count) {
    $trackedDocs | ForEach-Object { ($_ -replace '^docs/', '') } |
        Where-Object { $_ -ne '_sidebar.md' -and $_ -notmatch $excluded -and (Split-Path $_ -Leaf) -notmatch '^_' }
} else {
    Get-ChildItem $docs -Recurse -File -Filter *.md |
        Where-Object { $_.Name -ne '_sidebar.md' -and $_.FullName -notmatch $excluded -and $_.Name -notmatch '^_' } |
        ForEach-Object { $_.FullName.Substring($docs.Length + 1).Replace('\', '/') }
}

function Section-Of([string]$rel) {
    if ($rel -eq 'README.md') { return 'home' }
    if ($rel -in @('course/README.md', 'course/00-blueprint.md', 'course/01-page-index.md')) { return 'course' }
    if ($rel -match '^course/L\d+[^/]*/(README|EXERCISES|NOTES)\.md$') { return 'chapter' }
    if ($rel -match '^course/L\d+[^/]*/page_index\.git\.md$') { return 'lecture' }
    if ($rel -in @('course/PIPELINE.md', 'course/ASSETS.md', 'course/CONTRIBUTING.md')) { return 'flow' }
    if ($rel -match '^weeks/[^/]+\.md$') { return 'week' }
    return 'other'
}

function Short-Title([string]$rel) {
    $h1 = (Get-Content -LiteralPath (Join-Path $docs $rel) -Encoding UTF8 -TotalCount 40 |
        Where-Object { $_ -match '^#\s+\S' } | Select-Object -First 1)
    if ($rel -match 'EXERCISES\.md$' -and $rel -match '(L\d+)') {
        return "$($matches[1]) 练习"
    }
    # 全页底稿：H1 形如「L18 编码与软件 Agent」；旧格式「L18-coding-agents · 中文」仍兼容
    if ($rel -match 'page_index\.git\.md$' -and $h1) {
        $code = [regex]::Match($rel, 'L\d+').Value
        $body = ($h1 -replace '^#\s+', '').Trim()
        $parts = $body -split '·'
        $cn = if ($parts.Count -ge 2) { $parts[1].Trim() } else { ($body -replace '^L\d+\s+', '').Trim() }
        if ($cn) {
            if ($cn.length -gt 18) {
                $cut = $cn.IndexOfAny([char[]]@('：', '（', '，'))
                $dash = $cn.IndexOf('——')
                if ($dash -gt $cut) { $cut = $dash }
                $cn = if ($cut -ge 6 -and $cut -lt 18) { $cn.Substring(0, $cut) } else { $cn.Substring(0, 18) + '…' }
            }
            return "$code $cn"
        }
    }
    $t = if ($h1) { ($h1 -replace '^#\s+', '').Trim() } else { [IO.Path]::GetFileNameWithoutExtension($rel) }
    $t = (($t -split '·')[0] -split ' / ')[0].Trim()
    if ($t.Length -gt 30) { $t = $t.Substring(0, 30) + '…' }
    return $t
}

# 现有侧栏：href -> 短名（保留人工写好的短名）
$known = [ordered]@{}
if (Test-Path $sidebarPath) {
    Get-Content $sidebarPath -Encoding UTF8 | ForEach-Object {
        if ($_ -match '^\s*[-*]\s*\[([^\]]+)\]\(([^)]+)\)') { $known[$matches[2]] = $matches[1] }
    }
}

$groups = [ordered]@{ home = @(); course = @(); chapter = @(); lecture = @(); flow = @(); week = @(); other = @() }
foreach ($rel in ($all | Sort-Object)) {
    $groups[(Section-Of $rel)] += [pscustomobject]@{ href = $rel; rel = $rel }
}
$groups['chapter'] = @($groups['chapter'] | Sort-Object { [int]([regex]::Match($_.href, 'L(\d+)').Groups[1].Value -replace '^$', '0') }, { if ($_.href -match 'README\.md$') { 0 } else { 1 } })
$groups['lecture'] = @($groups['lecture'] | Sort-Object { [int]([regex]::Match($_.href, 'L(\d+)').Groups[1].Value -replace '^$', '0') })
# 组内固定顺序：总目录在前，练习跟在讲次后
function Reorder([object[]]$items, [string[]]$order) {
    $ranked = $items | Sort-Object { $i = [array]::IndexOf($order, $_.href); if ($i -lt 0) { 999 } else { $i } }
    return @($ranked)
}
$groups['course'] = Reorder $groups['course'] @('course/README.md', 'course/00-blueprint.md', 'course/01-page-index.md')
$groups['flow'] = Reorder $groups['flow'] @('course/PIPELINE.md', 'course/ASSETS.md', 'course/CONTRIBUTING.md')

$treeHrefs = @($groups.Values | ForEach-Object { $_ } | ForEach-Object { $_.href })
$inSidebar = @($known.Keys | Where-Object { $_ -notmatch '^https?:' })
$missing = @($treeHrefs | Where-Object { $inSidebar -notcontains $_ })
$dead = @($inSidebar | Where-Object { $treeHrefs -notcontains $_ })

if ($Check) {
    if ($missing.Count -eq 0 -and $dead.Count -eq 0) {
        Write-Host "  [PASS] 侧栏覆盖 $($treeHrefs.Count) 篇，无遗漏、无死条目" -ForegroundColor Green
        exit 0
    }
    if ($missing.Count) {
        Write-Host "  [FAIL] 侧栏缺 $($missing.Count) 篇（书里有、侧栏没有）" -ForegroundColor Red
        $missing | Select-Object -First 20 | ForEach-Object { Write-Host "         + $_" -ForegroundColor DarkYellow }
    }
    if ($dead.Count) {
        Write-Host "  [FAIL] 侧栏有 $($dead.Count) 条指向不存在的文件" -ForegroundColor Red
        $dead | Select-Object -First 20 | ForEach-Object { Write-Host "         - $_" -ForegroundColor DarkYellow }
    }
    Write-Host "         修复：pwsh scripts/tools/gen-sidebar.ps1 -Write" -ForegroundColor DarkGray
    exit 1
}

function Line-For($item) {
    $t = if ($item.href -match 'page_index\.git\.md$') { Short-Title $item.rel }
         elseif ($known.Contains($item.href)) { $known[$item.href] }
         else { Short-Title $item.rel }
    return "  - [$t]($($item.href))"
}

$sb = [System.Text.StringBuilder]::new()
[void]$sb.AppendLine("- [$(if ($known.Contains('README.md')) { $known['README.md'] } else { Short-Title 'README.md' })](README.md)")
foreach ($s in @(
        @{ title = '课程'; key = 'course' },
        @{ title = '精讲章'; key = 'chapter' },
        @{ title = '全页底稿'; key = 'lecture' },
        @{ title = '流程与素材'; key = 'flow' },
        @{ title = '周文档'; key = 'week' },
        @{ title = '其他'; key = 'other' })) {
    $items = $groups[$s.key]
    if (-not $items -or $items.Count -eq 0) { continue }
    [void]$sb.AppendLine("- **$($s.title)**")
    foreach ($i in $items) { [void]$sb.AppendLine((Line-For $i)) }
}
$newText = $sb.ToString().TrimEnd() + "`n"

if ($Write) {
    Set-Content -LiteralPath $sidebarPath -Value $newText -Encoding UTF8 -NoNewline
    Write-Host "已重写 $sidebarPath（$($treeHrefs.Count) 条）" -ForegroundColor Green
    if ($missing.Count) {
        Write-Host "新增 $($missing.Count) 条（标题自动截取，建议改短）：" -ForegroundColor DarkYellow
        $missing | ForEach-Object { Write-Host "  + $_" -ForegroundColor DarkYellow }
    }
    if ($dead.Count) { Write-Host "已删除失效条目 $($dead.Count) 条" -ForegroundColor DarkYellow }
    exit 0
}

Write-Host "== 侧栏预览（未写入）==" -ForegroundColor Cyan
Write-Host $newText
if ($missing.Count) { Write-Host "缺 $($missing.Count) 条：$($missing -join ', ')" -ForegroundColor DarkYellow }
if ($dead.Count) { Write-Host "死条目 $($dead.Count) 条：$($dead -join ', ')" -ForegroundColor DarkYellow }

