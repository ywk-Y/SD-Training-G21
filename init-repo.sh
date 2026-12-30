#!/usr/bin/env bash
# 一键把这份骨架变成仓库并推上 GitHub（在 Git Bash 里跑）
#
# 用法：
#   bash init-repo.sh 21 https://github.com/<你的账号>/SD-Training-G21.git
#   bash init-repo.sh 21            # 只本地初始化，不加 remote
#
# 前提：已在网页建好同名空仓库（Private，不勾 README），否则推送会被拒。
set -euo pipefail

GROUP="${1:-03}"
REPO_URL="${2:-}"

echo "==> 1/5 检查 git 身份"
NAME="$(git config --global user.name || true)"
EMAIL="$(git config --global user.email || true)"
if [ -z "$NAME" ] || [ -z "$EMAIL" ]; then
  echo "!! 还没配 git 身份，先跑这两条再回来："
  echo "   git config --global user.name  \"你的姓名拼音\""
  echo "   git config --global user.email \"GitHub 注册邮箱\""
  exit 1
fi
echo "    $NAME <$EMAIL>"
case "$EMAIL" in
  *@*.*) ;;
  *) echo "!! 邮箱看着不像邮箱，GitHub 上不会把 commit 算到你名下"; exit 1 ;;
esac

echo "==> 2/5 把组号写进 .grill.json（当前 $GROUP）"
GROUP_NUM="$(echo "$GROUP" | sed 's/^0*//')"   # 03 -> 3
cat > .grill.json <<JSON
{
  "group": "${GROUP_NUM:-0}",
  "phase": "topic",
  "autopr": false
}
JSON

echo "==> 3/5 初始化 git（已有 .git 则跳过）"
if [ ! -d .git ]; then
  git init -q
fi
git branch -M main

echo "==> 4/5 首次提交"
git add -A
if git diff --cached --quiet; then
  echo "    没有新改动，跳过提交"
else
  git commit -q -m "chore: 初始化小组仓库骨架"
fi

echo "==> 5/5 关联远端并推送"
if [ -n "$REPO_URL" ]; then
  if git remote get-url origin >/dev/null 2>&1; then
    git remote set-url origin "$REPO_URL"
  else
    git remote add origin "$REPO_URL"
  fi
  git push -u origin main
else
  echo "    未提供仓库地址，只做完本地初始化。之后补："
  echo "    git remote add origin https://github.com/<账号>/SD-Training-${GROUP}.git"
  echo "    git push -u origin main"
fi

echo
echo "==> 完成。接下来三件事："
echo "    1) 网页 Settings → Collaborators → Add people：组员给 Write，老师给 Write（要配 secrets 再给 Admin）"
echo "    2) node <课程包>/harness/bin/install-cross-agent.mjs --root .   # 铺 tools/ 与 hooks，CI 才不红"
echo "    3) 网页 Settings → Secrets and variables → Actions：加 API_KEY / API_BASE_URL，再开分支保护"
