# 一键：用 GitHub Token 建私有仓库 + 推骨架 + 邀协作者
#
# 用法（在 C:\Users\32696\Desktop\SD-Training-G21 目录里执行）：
#   powershell -ExecutionPolicy Bypass -File .\一键发布.ps1 -Token ghp_xxx
#   powershell -ExecutionPolicy Bypass -File .\一键发布.ps1 -Token ghp_xxx -Collaborators "组员A,组员B,老师用户名"
#
# Token 怎么来：GitHub → 右上头像 → Settings → Developer settings
#   → Personal access tokens → Tokens (classic) → Generate new token (classic)
#   勾选 repo + workflow，有效期选 7 天，生成后只显示一次，复制下来。
# 用完记得回 GitHub 把该 token 删掉（Delete）。

param(
  [Parameter(Mandatory = $true)][string]$Token,
  [string]$RepoName = "SD-Training-G21",
  [string]$Collaborators = ""
)

$ErrorActionPreference = "Stop"
$git = "C:\Users\32696\Tools\PortableGit\cmd\git.exe"
if (-not (Test-Path $git)) { throw "找不到 git：$git" }

$headers = @{
  Authorization = "Bearer $Token"
  "User-Agent"  = "powershell"
  Accept        = "application/vnd.github+json"
}

# 1) 查自己是谁
try { $me = Invoke-RestMethod -Uri "https://api.github.com/user" -Headers $headers -TimeoutSec 30 }
catch { throw "Token 无效或没有权限：$($_.Exception.Message)" }
$owner = $me.login
Write-Output "账号：$owner"

# 2) 建私有空仓库（已存在就跳过）
$body = @{
  name        = $RepoName
  private     = $true
  auto_init   = $false
  description = "第 21 组《软件开发项目实训》项目仓库"
} | ConvertTo-Json
try {
  Invoke-RestMethod -Uri "https://api.github.com/user/repos" -Method Post -Headers $headers -Body $body -ContentType "application/json" -TimeoutSec 60 | Out-Null
  Write-Output "已创建私有仓库：$RepoName"
} catch {
  $code = $_.Exception.Response.StatusCode.value__
  if ($code -eq 422) { Write-Output "仓库已存在，继续" } else { throw }
}

# 3) 本地提交并推送
if (-not (Test-Path ".git")) { & $git init -q; Write-Output "git init 完成" }
& $git branch -M main
& $git add -A
& $git diff --cached --quiet
if ($LASTEXITCODE -ne 0) {
  & $git -c user.name=$owner -c user.email="$owner@users.noreply.github.com" commit -q -m "chore: 初始化小组仓库骨架"
  Write-Output "已提交骨架"
} else {
  Write-Output "没有新改动，跳过提交"
}

$tokenUrl = "https://x-access-token:$Token@github.com/$owner/$RepoName.git"
& $git remote remove origin 2>$null
& $git remote add origin $tokenUrl
& $git push -u origin main
if ($LASTEXITCODE -ne 0) { throw "推送失败：检查 token 是否勾了 repo 与 workflow 权限" }
Write-Output "已推送 main"

# 4) 邀请协作者（组员 Write）
if ($Collaborators -ne "") {
  foreach ($u in ($Collaborators -split ",")) {
    $u = $u.Trim()
    if (-not $u) { continue }
    $b = @{ permission = "push" } | ConvertTo-Json
    try {
      Invoke-RestMethod -Uri "https://api.github.com/repos/$owner/$RepoName/collaborators/$u" -Method Put -Headers $headers -Body $b -ContentType "application/json" -TimeoutSec 30 | Out-Null
      Write-Output "已发出邀请：$u（Write）"
    } catch {
      Write-Output "邀请 $u 失败：$($_.Exception.Message)"
    }
  }
}

# 5) 把 remote 里的 token 抹掉，避免留在 .git/config
& $git remote set-url origin "https://github.com/$owner/$RepoName.git"
Write-Output "remote 已改回无 token 地址"

Write-Output ""
Write-Output "完成。仓库地址：https://github.com/$owner/$RepoName"
Write-Output "剩下两件在网页做："
Write-Output "  1) Settings → Secrets and variables → Actions：加 API_KEY、API_BASE_URL"
Write-Output "  2) Settings → Branches：给 main 加分支保护，勾 gate / plan / verify 三个检查"
Write-Output "  3) 用完后回 GitHub 删除这个 token"
