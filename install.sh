#!/usr/bin/env bash
# install.sh — stress-relief skill installer
# Supports: Claude Code (personal), Claude Code (project)
set -e

SKILL_NAME="stress-relief"
REPO_URL="https://github.com/billyyangmacmini/stress-relief-skill.git"
PERSONAL_DIR="$HOME/.claude/skills/$SKILL_NAME"
PROJECT_DIR=".claude/skills/$SKILL_NAME"

usage() {
  echo "Usage: $0 [--personal|--project]"
  echo ""
  echo "  --personal  Install to ~/.claude/skills/ (all your projects, default)"
  echo "  --project   Install to .claude/skills/ in the current directory"
  echo ""
}

install_skill() {
  local target="$1"
  local source_dir

  # Determine source: already cloned repo, or clone fresh
  if [ -f "$(dirname "$0")/SKILL.md" ]; then
    source_dir="$(dirname "$0")"
  else
    command -v git >/dev/null 2>&1 \
      || { echo "ERROR: 'git' is required but not installed. Install git and retry."; exit 1; }
    echo "Cloning $REPO_URL..."
    tmp_dir=$(mktemp -d)
    trap 'rm -rf "$tmp_dir"' EXIT
    git clone --depth=1 "$REPO_URL" "$tmp_dir" \
      || { echo "ERROR: Failed to clone $REPO_URL. Check network or URL."; exit 1; }
    source_dir="$tmp_dir"
  fi

  mkdir -p "$target" \
    || { echo "ERROR: Cannot create $target (permission denied?). Try with sudo or check path."; exit 1; }
  cp -r "$source_dir"/SKILL.md "$target"/ \
    || { echo "ERROR: Failed to copy SKILL.md to $target"; exit 1; }
  cp -r "$source_dir"/examples "$target"/ 2>/dev/null || true

  echo "✅ Installed: $target/SKILL.md"
  echo "   Invoke with: /stress-relief"
  echo "   Or: just tell Claude you're feeling anxious or stressed."
}

MODE="--personal"
for arg in "$@"; do
  case $arg in
    --personal) MODE="--personal" ;;
    --project)  MODE="--project" ;;
    --help|-h)  usage; exit 0 ;;
    *) echo "Unknown option: $arg"; usage; exit 1 ;;
  esac
done

case $MODE in
  --personal)
    install_skill "$PERSONAL_DIR"
    ;;
  --project)
    install_skill "$PROJECT_DIR"
    ;;
esac
