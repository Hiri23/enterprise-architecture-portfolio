#!/usr/bin/env bash
set -euo pipefail

# Usage:
#   ./bootstrap_repo.sh <your_git_remote_url>
# Example:
#   ./bootstrap_repo.sh git@github.com:your-username/ea-portfolio.git

REMOTE_URL=${1:-}
if [ -z "$REMOTE_URL" ]; then
  echo "Provide a git remote URL, e.g. git@github.com:<user>/<repo>.git" >&2
  exit 1
fi

git init -b main

git add .
git commit -m "Initial commit: EA & Sustainable Tech Portfolio"

git remote add origin "$REMOTE_URL"

git push -u origin main

echo "✅ Pushed to $REMOTE_URL"
