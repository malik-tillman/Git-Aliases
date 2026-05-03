#!/bin/bash

# Usage: git bo [name] [remote] [prefix]
# Creates a new branch with a prefix and name from a remote branch.

NAME_INPUT="$1"
REMOTE_INPUT="$2"
PREFIX_INPUT="$3"

# Default values
NAME="unnamed"
REMOTE_BRANCH="develop"
PREFIX="feature"
BASE_URL="https://github.com/$(git config --get remote.origin.url | sed 's/.*github.com[:/]\(.*\).git/\1/')"

# Map shorthand remote names
case "$REMOTE_INPUT" in
  rc) REMOTE_BRANCH="release-candidate" ;;
  d | dv | "") REMOTE_BRANCH="develop" ;;
  main) REMOTE_BRANCH="main" ;;
  *) REMOTE_BRANCH="$REMOTE_INPUT" ;;
esac

# Override prefix if given
if [ "$PREFIX_INPUT" == "f" ]; then
  PREFIX_INPUT="fix"
fi

if [ "$PREFIX_INPUT" != "" ]; then
  PREFIX="$PREFIX_INPUT"
fi

# Assign name if give
if [ "$NAME_INPUT" != "" ]; then
  NAME="$NAME_INPUT"
fi

BRANCH_NAME="$PREFIX/$NAME"

echo "Creating branch: $BRANCH_NAME from origin/$REMOTE_BRANCH"

git fetch && git checkout --no-track -b "$BRANCH_NAME" "origin/$REMOTE_BRANCH"
