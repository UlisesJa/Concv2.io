#!/usr/bin/env bash
# deploy.sh - helper to initialize git and push to a remote repo
set -e
if [ -z "$1" ]; then
  echo "Usage: ./deploy.sh <git-remote-url>"
  echo "Example: ./deploy.sh git@github.com:YOUR_USERNAME/YOUR_REPO.git"
  exit 1
fi
REMOTE=$1
git init || true
git add .
git commit -m "Prepare site for GitHub Pages" || true
git branch -M main
git remote remove origin 2>/dev/null || true
git remote add origin "$REMOTE"
git push -u origin main --force
