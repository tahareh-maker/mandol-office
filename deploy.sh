#!/usr/bin/env bash
# Deploy MANDOL OFFICE to GitHub Pages.
# Usage: ./deploy.sh [repo-name]
set -euo pipefail
cd "$(dirname "$0")"

REPO="${1:-mandol-office}"
OWNER="$(gh api user --jq .login)"
echo "owner: $OWNER / repo: $REPO"

if git remote get-url origin >/dev/null 2>&1; then
  echo "remote origin already set: $(git remote get-url origin)"
else
  if ! gh repo create "$REPO" --public --source=. --remote=origin --push; then
    echo
    echo "!! 저장소 생성이 거부되었습니다 (GitHub App 권한)."
    echo "   github.com에서 빈 공개 저장소 $OWNER/$REPO 를 만든 뒤 다시 실행하세요:"
    echo "   git remote add origin https://github.com/$OWNER/$REPO.git && git push -u origin main"
    exit 1
  fi
fi

git push -u origin main || true

if ! gh api -X POST "repos/$OWNER/$REPO/pages" \
  -F build_type=legacy -f 'source[branch]=main' -f 'source[path]=/'; then
  echo
  echo "!! Pages 자동 활성화가 거부되었습니다."
  echo "   저장소 Settings → Pages → Source: Deploy from a branch → main / (root) 를 선택하세요."
fi

echo "URL: https://$OWNER.github.io/$REPO/"
