#!/usr/bin/env bash
# Build Royal Banquet and publish build/web to this repository's gh-pages branch.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
python3 "$ROOT/tools/build_web.py"

REMOTE="$(git -C "$ROOT" remote get-url origin)"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
cp -R "$ROOT/build/web/." "$TMP/"
touch "$TMP/.nojekyll"

cd "$TMP"
git init -b gh-pages >/dev/null
git add .
git -c user.name="WBmaker2" -c user.email="wbmaker2@users.noreply.github.com" \
    commit -m "Deploy 왕의 만찬" >/dev/null
git remote add origin "$REMOTE"
git push --force origin gh-pages

echo "Deployed to: https://wbmaker2.github.io/royal-banquet/"
