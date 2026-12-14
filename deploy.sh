#!/bin/sh
# SG에듀플러스컨설팅 홈페이지 → GitHub Pages 배포 (리포지토리가 이미 존재할 때 실행)
# 사용: sh work/sg-eduplus/deploy.sh
set -e
REPO="sys771215/sg-eduplus-consulting"
cd "$(dirname "$0")"

if [ ! -d .git ]; then
  git init -b main -q
  git config user.name "신용석"
  git config user.email "sys771215@users.noreply.github.com"
fi

git add -A
git commit -q -m "SG에듀플러스컨설팅 입시컨설팅 홈페이지" || echo "변경 없음"
git remote remove origin 2>/dev/null || true
git remote add origin "https://github.com/$REPO.git"
git push -u origin main

# GitHub Pages 활성화 (이미 켜져 있으면 PUT으로 갱신)
gh api -X POST "repos/$REPO/pages" -f 'source[branch]=main' -f 'source[path]=/' 2>/dev/null \
  || gh api -X PUT "repos/$REPO/pages" -f 'source[branch]=main' -f 'source[path]=/'

gh api "repos/$REPO/pages" --jq '{url:.html_url,status:.status,branch:.source.branch,path:.source.path}'
