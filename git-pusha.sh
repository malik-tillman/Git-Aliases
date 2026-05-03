#!/bin/bash

# Usage: git bo [name] [remote] [prefix]
# Pushes the current branch to the remote repository with confirmation.

# Get the current branch name
CURRENT_BRANCH=$(git rev-parse --abbrev-ref HEAD)

# Check if the current branch is clean
if ! git diff-index --quiet HEAD --; then
  echo "Your branch has uncommitted changes. Please commit or stash them before pushing."
  exit 1
fi

# Ask for confirmation to push to the current branch
read -p "Are you sure you want to push to the current branch '$CURRENT_BRANCH'? (y/n): " CONFIRMATION

if [[ ! "$CONFIRMATION" =~ ^[Yy]$ ]]; then
  echo "Push cancelled."
  exit 0
fi

# Ask if the user wants to force push
read -p "Do you want to force push? (y/n): " FORCE_PUSH

if [[ "$FORCE_PUSH" =~ ^[Yy]$ ]]; then
  FORCE_OPTION="--force"
else
  FORCE_OPTION=""
fi

# Push the current branch to the remote repository
git push $FORCE_OPTION origin "$CURRENT_BRANCH" || {
  echo "Push failed. Please check your remote settings or network connection."
  exit 1
}
