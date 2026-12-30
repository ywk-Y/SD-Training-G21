# 一键初始化并推送（Windows PowerShell 版）
# 用法：在仓库目录内执行
#   ./init-repo.ps1 21 https://github.com/<你的账号>/SD-Training-G21.git
# 若不让执行脚本，先跑一次：Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass

param(
  [string]$Group = "03",
  [string]$RepoUrl = ""
)

$ErrorActionPreference = "Stop"

Write-Host "==> 1/5 检查 git 身份"
$name  = git config --global user.name
$email = git config --global user.email
if (-not $name -or -not $email) {
  Write-Host "!! 先配身份：git config --global user.name '姓名拼音'；git config --global user.email 'GitHub 邮箱'"
  exit 1
}
Write-Host "    $name <$email>"

Write-Host "==> 2/5 写 .grill.json（组号 $Group）"
$groupNum = $Group.TrimStart("0")
if ($groupNum -eq "") { $groupNum = "0" }
@"
{
  "group": "$groupNum",
  "phase": "topic",
  "autopr": false
}
"@ | Set-Content -Path ".grill.json" -Encoding utf8

Write-Host "==> 3/5 初始化 git"
if (-not (Test-Path ".git")) { git init -q }
git branch -M main

Write-Host "==> 4/5 首次提交"
git add -A
git diff --cached --quiet
if ($LASTEXITCODE -eq 0) {
  Write-Host "    没有新改动，跳过提交"
} else {
  git commit -q -m "chore: 初始化小组仓库骨架"
}

Write-Host "==> 5/5 关联远端并推送"
if ($RepoUrl -ne "") {
  $existing = git remote get-url origin 2>$null
  if ($LASTEXITCODE -eq 0) { git remote set-url origin $RepoUrl } else { git remote add origin $RepoUrl }
  git push -u origin main
} else {
  Write-Host "    未提供仓库地址：git remote add origin https://github.com/<账号>/SD-Training-$Group.git 然后 git push -u origin main"
}

Write-Host ""
Write-Host "==> 完成。接下来："
Write-Host "    1) Settings → Collaborators：组员 Write，老师 Write/Admin"
Write-Host "    2) node <课程包>/harness/bin/install-cross-agent.mjs --root ."
Write-Host "    3) Settings → Secrets：API_KEY / API_BASE_URL；再到 Branches 给 main 设分支保护"
