#!/usr/bin/env bash
# 一键部署 christmas-tree-v17.6 到 GitHub Pages
# 用法：bash deploy.sh [仓库名]，默认仓库名 christmas-tree-v17.6
# 前提：已安装 gh（https://cli.github.com）并已完成 gh auth login

set -euo pipefail

REPO_NAME="${1:-christmas-tree-v17.6}"
BRANCH="main"
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

cd "$DIR"

if ! command -v gh >/dev/null 2>&1; then
  echo "未找到 gh，请先安装：https://cli.github.com"
  exit 1
fi

if ! gh auth status >/dev/null 2>&1; then
  echo "未登录 GitHub，开始登录流程…"
  gh auth login
fi

OWNER="$(gh api user --jq .login)"

# 初始化并提交（若尚无 git 仓库）
if [ ! -d .git ]; then
  git init -b "$BRANCH" >/dev/null
  git add index.html .nojekyll README.md deploy.sh
  git -c user.name="$OWNER" -c user.email="$OWNER@users.noreply.github.com" commit -m "christmas-tree v17.6" >/dev/null
fi

# 建仓库并推送；已存在则直接推
if gh repo view "$OWNER/$REPO_NAME" >/dev/null 2>&1; then
  echo "仓库已存在，推送更新…"
  git remote set-url origin "https://github.com/$OWNER/$REPO_NAME.git" 2>/dev/null || git remote add origin "https://github.com/$OWNER/$REPO_NAME.git"
  git push -u origin "$BRANCH"
else
  echo "创建仓库 $OWNER/$REPO_NAME …"
  gh repo create "$REPO_NAME" --public --source=. --remote=origin --push
fi

# 开启 GitHub Pages（已开启会报 409，忽略）
echo "开启 GitHub Pages…"
gh api -X POST "repos/$OWNER/$REPO_NAME/pages" \
  -f "source[branch]=$BRANCH" -f "source[path]=/" >/dev/null 2>&1 \
  || echo "（Pages 可能已开启，继续）"

echo
echo "完成。稍等 1~2 分钟构建后访问："
echo "  https://$OWNER.github.io/$REPO_NAME/"
