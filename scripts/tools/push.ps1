<#
推送入口：从 .env 读凭据，注入 URL 推送，不弹账号选择、不写 .git/config。

为什么要这个脚本：`credential.helper=manager` 会在 push 时弹 Windows 凭据窗口让你选账号；
本项目固定 GitHub=kwchg0901、Gitee=chg0901，凭据只在 .env 里，脚本内联注入即可绕过管理器。

用法：
  pwsh scripts/tools/push.ps1                       # 推 origin(main) + gitee(master)
  pwsh scripts/tools/push.ps1 -Only github
  pwsh scripts/tools/push.ps1 -Only gitee -Branch main:master
  pwsh scripts/tools/push.ps1 -DryRun               # 只验证认证，不真正推
#>
param(
    [ValidateSet("all", "github", "gitee")]
    [string]$Only = "all",
    [string]$Branch = "",
    [switch]$DryRun
)

$ErrorActionPreference = "Stop"

# 仓库根 = 向上找 .git 的目录（本脚本在 scripts/tools/ 下，兼容被移动）
$root = $PSScriptRoot
while ($root -and -not (Test-Path (Join-Path $root ".git"))) {
    $parent = Split-Path -Parent $root
    if ($parent -eq $root) { break }
    $root = $parent
}
$envFile = Join-Path $root ".env"
if (-not (Test-Path $envFile)) { throw "缺少 .env，先复制 .env.example 并填入凭据" }

$cfg = @{}
Get-Content $envFile | ForEach-Object {
    if ($_ -match '^\s*([A-Za-z_][A-Za-z0-9_]*)\s*=\s*(.*?)\s*$') { $cfg[$Matches[1]] = $Matches[2] }
}

$git = "D:\Program Files\Git\cmd\git.exe"
if (-not (Test-Path $git)) { $git = "git" }

function Get-RemoteUrl([string]$name) {
    $u = & $git -C $root remote get-url $name 2>$null
    if (-not $u) { return $null }
    return ($u -replace 'https://[^@/]*@', 'https://')
}

function Push-One([string]$name, [string]$branchSpec) {
    $url = Get-RemoteUrl $name
    if (-not $url) { Write-Host "跳过 $name（未配置 remote）" -ForegroundColor DarkGray; return }
    if ($url -match 'github\.com') {
        if (-not $cfg["GITHUB_PAT"]) { throw "GITHUB_PAT 未配置" }
        $auth = "https://" + $cfg["GITHUB_PAT"] + "@" + ($url -replace '^https://', '')
    } elseif ($url -match 'gitee\.com') {
        if (-not $cfg["GITEE_TOKEN"]) { throw "GITEE_TOKEN 未配置" }
        $auth = "https://" + $cfg["GITEE_OWNER"] + ":" + $cfg["GITEE_TOKEN"] + "@" + ($url -replace '^https://', '')
    } else { $auth = $url }

    # 禁用凭据管理器，避免弹窗；Gitee 直连，GitHub 走系统代理
    $gitArgs = @("-C", $root, "-c", "credential.helper=", "push", $auth)
    if ($branchSpec) { $gitArgs += $branchSpec }
    if ($DryRun) { $gitArgs = @("-C", $root, "-c", "credential.helper=", "ls-remote", "--heads", $auth) }

    if ($url -match 'gitee\.com') { $env:NO_PROXY = "gitee.com" } else { Remove-Item Env:NO_PROXY -ErrorAction SilentlyContinue }
    $out = & $git @gitArgs 2>&1
    $code = $LASTEXITCODE
    $shown = ($out | Out-String) -replace [regex]::Escape($cfg["GITHUB_PAT"]), "***" -replace [regex]::Escape($cfg["GITEE_TOKEN"]), "***"
    Write-Host $shown.Trim()
    Write-Host ("[{0}] {1}" -f $name, $(if ($code -eq 0) { "OK" } else { "FAIL rc=$code" })) -ForegroundColor $(if ($code -eq 0) { "Green" } else { "Red" })
    return $code
}

$rc = 0
if ($Only -in @("all", "github")) {
    $b = if ($Branch) { $Branch } else { "main" }
    $rc += Push-One "origin" $b
}
if ($Only -in @("all", "gitee")) {
    $b = if ($Branch) { $Branch } else { "main:master" }
    $rc += Push-One "gitee" $b
}
exit $rc
