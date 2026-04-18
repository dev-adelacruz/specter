#!/usr/bin/env bash
set -euo pipefail

REPO_URL="https://github.com/dev-adelacruz/specter.git"
GLOBAL_DIR="$HOME/.claude/skills/specter"
PROJECT_DIR="$(pwd)/.claude/skills/specter"

echo "Where do you want to install specter?"
echo "  1) Global  — $GLOBAL_DIR (available in all projects)"
echo "  2) Project — $PROJECT_DIR (this project only)"
echo ""
read -rp "Choice [1/2]: " choice

case "$choice" in
  2)
    SKILL_DIR="$PROJECT_DIR"
    SCOPE="project"
    ;;
  *)
    SKILL_DIR="$GLOBAL_DIR"
    SCOPE="global"
    ;;
esac

if [ -d "$SKILL_DIR/.git" ]; then
  echo "specter is already installed at $SKILL_DIR. Updating..."
  git -C "$SKILL_DIR" pull
  echo "✅ Updated to latest version."
else
  echo "Installing specter ($SCOPE)..."
  mkdir -p "$(dirname "$SKILL_DIR")"
  git clone "$REPO_URL" "$SKILL_DIR"
  echo "✅ Installed to $SKILL_DIR"
  echo ""
  if [ "$SCOPE" = "project" ]; then
    echo "Tip: add .claude/skills/ to your .gitignore if you don't want to commit this."
  fi
fi

echo ""
echo "Next: restart Claude Code, then run /specter configure to set up your workspace."
