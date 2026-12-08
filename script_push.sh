#!/bin/bash
# sync.sh — commit and push the L&L companion to GitHub.
# Usage:  ./sync.sh                 (default commit message)
#         ./sync.sh "§15: Runge–Lenz"   (your own message)
#         ./sync.sh -w "message"    (also open the repo in the browser)

set -e
cd "$(dirname "$0")"

open_web=false
if [ "$1" = "-w" ]; then open_web=true; shift; fi
msg="${1:-Update companion $(date '+%Y-%m-%d %H:%M')}"

git status --short

if [ -z "$(git status --porcelain)" ]; then
    echo "Nothing to commit."
else
    git add -A
    git commit -m "$msg"
fi

git push

if $open_web; then gh repo view --web; fi
