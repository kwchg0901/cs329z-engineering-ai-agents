# 把图文版逐页底稿 page_speech.md 转成仓库版 page_speech.git.md：
# 剥除本地 markdown 图片行，替换为文字指针（仓库里不随附 slides/，避免公开侧裂图）。
# 用法：
#   pwsh scripts/tools/speech-git-md.ps1 -Dir docs/course/L07-memory
# 依据：.gitignore 中 page_speech.md 被忽略，跟踪件为 page_speech.git.md。
param(
    [Parameter(Mandatory = $true)][string]$Dir
)
$src = Join-Path $Dir "page_speech.md"
$dst = Join-Path $Dir "page_speech.git.md"
if (-not (Test-Path $src)) { Write-Error "未找到 $src"; exit 1 }

$lines = Get-Content -LiteralPath $src -Encoding UTF8
$out = New-Object System.Collections.Generic.List[string]
foreach ($line in $lines) {
    if ($line -match '^\s*!\[([^\]]*)\]\((slides/[^)]+)\)') {
        $label = $matches[1]
        $rel = $matches[2]
        $page = [regex]::Match($rel, 'p(\d{3})').Groups[1].Value
        $pointer = if ($page) {
            "页面图：``$rel``（本地）｜飞书图文版 P$page"
        } else {
            "页面图：``$rel``（本地）"
        }
        $out.Add($pointer)
    } else {
        $out.Add($line)
    }
}
# 压缩图片行替换后留下的连续空行
$text = [string]::Join("`n", $out)
$text = [regex]::Replace($text, "`n{3,}", "`n`n")
Set-Content -LiteralPath $dst -Value $text -Encoding UTF8
Write-Host "git.md -> $dst ($($out.Count) lines)"
