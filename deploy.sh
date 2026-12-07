#!/usr/bin/env bash
# TTOKDDI OFFICE (똑띠 비서실) → GitHub Pages
# 사용법: ./deploy.sh [repo-name]
set -euo pipefail
cd "$(dirname "$0")"

REPO="${1:-mandol-office}"
OWNER="$(gh api user --jq .login)"
echo "owner: $OWNER / repo: $REPO"

if ! git remote get-url origin >/dev/null 2>&1; then
  if ! gh repo create "$REPO" --public --source=. --remote=origin --push; then
    echo
    echo "!! 저장소 생성이 거부되었습니다 (GitHub App 권한: createRepository)."
    if gh api "repos/$OWNER/$REPO" >/dev/null 2>&1; then
      echo "   저장소는 이미 있으니 remote를 연결하고 push합니다."
      git remote add origin "https://github.com/$OWNER/$REPO.git"
    else
      echo "   github.com에서 빈 공개 저장소 $OWNER/$REPO 를 만든 뒤 다시 실행하세요:"
      echo "   ./deploy.sh"
      exit 1
    fi
  fi
fi

# 원격에 초기 커밋(README 등)이 있으면 한 번 합쳐 올린다.
if ! git push -u origin main; then
  echo "push 거부 → 원격 초기 커밋 병합 시도"
  git fetch origin main || true
  git merge --allow-unrelated-histories -X ours -m "Merge remote initial commit" origin/main || true
  git push -u origin main
fi

# 이 저장소의 Pages는 'gh-pages' 브랜치에서 게시된다.
# (Pickle의 GitHub App에는 Pages 관리 권한이 없어 API 활성화가 403으로 막혔고,
#  gh-pages 브랜치 push로 Pages가 자동 켜졌다. main push만으로는 사이트가 갱신되지 않는다.)
git push origin main:gh-pages && echo "gh-pages 갱신 완료"

if ! gh api -X POST "repos/$OWNER/$REPO/pages" \
  -F build_type=legacy -f 'source[branch]=gh-pages' -f 'source[path]=/' >/dev/null 2>&1; then
  echo "Pages 게시 소스: gh-pages / (root) · 활성화는 이미 되어 있으면 그대로 둔다."
  echo "꺼져 있다면 저장소 Settings → Pages → Deploy from a branch → gh-pages / (root) 를 선택."
fi

echo "URL: https://$OWNER.github.io/$REPO/"
