#!/bin/bash

# Usage: git bo [name] [remote] [prefix]
# Rebases the current branch onto a specified remote branch.

REMOTE_INPUT="$1"

# Default values
REMOTE_BRANCH="develop"

# Map shorthand remote names
case "$REMOTE_INPUT" in
  rc) REMOTE_BRANCH="release-candidate" ;;
  dv | "") REMOTE_BRANCH="develop" ;;
  d) REMOTE_BRANCH="dev" ;;
  main) REMOTE_BRANCH="main" ;;
  *) REMOTE_BRANCH="$REMOTE_INPUT" ;;
esac

echo "Rebasing current branch onto origin/$REMOTE_BRANCH"

git rebase "origin/$REMOTE_BRANCH" || {
  echo "Rebase failed. Please resolve to continue."
  exit 1
}
