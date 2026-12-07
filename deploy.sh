#!/usr/bin/env bash
# One-command GitHub Pages setup for this site.
# Needs: git and the GitHub CLI (https://cli.github.com). Run once: gh auth login
#
# Usage:   bash deploy.sh                 (repo name: memphis-stories)
#          bash deploy.sh my-repo-name
set -euo pipefail

REPO="${1:-memphis-stories}"

cd "$(dirname "$0")"

# 1. Make this folder a git repo (skipped if it already is one)
[ -d .git ] || git init -b main
git add -A
git commit -m "Update site" || echo "Nothing new to commit."

# 2. Create the GitHub repo and push (skipped if it already exists)
if gh repo view "$REPO" >/dev/null 2>&1; then
  git remote get-url origin >/dev/null 2>&1 || git remote add origin "$(gh repo view "$REPO" --json url -q .url).git"
  git push -u origin main
else
  gh repo create "$REPO" --public --source=. --remote=origin --push
fi

# 3. Turn on GitHub Pages (serve from the main branch, root folder)
OWNER="$(gh api user -q .login)"
gh api -X POST "repos/$OWNER/$REPO/pages" -f "source[branch]=main" -f "source[path]=/" >/dev/null 2>&1 \
  || echo "Pages was already enabled (or enable it in Settings > Pages)."

echo
echo "Done. Your site will be live in about 1 minute at:"
echo "  https://$OWNER.github.io/$REPO/"
