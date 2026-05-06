#!/usr/bin/env sh
# Install the llm-tools-wiki skill for Claude Code.
#
# What it does:
#   1. Downloads SKILL.md to ~/.claude/skills/llm-tools-wiki/SKILL.md
#   2. (Optional) pre-clones the wiki to ~/.local/share/llm-tools-wiki/ if you
#      have git access to the private repo. The skill will clone on first use
#      anyway, so this is just to verify auth works now.
#
# Re-runnable: subsequent runs overwrite SKILL.md with the latest version
# from main, leaving any local clone alone.
#
# Usage:
#   curl -fsSL https://raw.githubusercontent.com/drpie34/llm-tools-wiki-skill/main/install.sh | sh
#
# Requires: curl, git (for the optional pre-clone).
set -eu

SKILL_REPO_RAW="https://raw.githubusercontent.com/drpie34/llm-tools-wiki-skill/main"
WIKI_REPO="https://github.com/drpie34/video-farmer.git"

SKILL_DIR="$HOME/.claude/skills/llm-tools-wiki"
WIKI_DIR="$HOME/.local/share/llm-tools-wiki"

echo "[install] target: $SKILL_DIR/SKILL.md"
mkdir -p "$SKILL_DIR"
curl -fsSL "$SKILL_REPO_RAW/SKILL.md" -o "$SKILL_DIR/SKILL.md"
echo "[install] skill installed."

if command -v git >/dev/null 2>&1; then
  if [ -d "$WIKI_DIR/.git" ]; then
    echo "[install] wiki clone already at $WIKI_DIR — pulling..."
    git -C "$WIKI_DIR" pull --quiet --ff-only || echo "[install] pull failed (offline?), continuing"
  else
    echo "[install] attempting initial wiki clone (requires private-repo access)..."
    mkdir -p "$(dirname "$WIKI_DIR")"
    if git clone --quiet "$WIKI_REPO" "$WIKI_DIR"; then
      echo "[install] wiki cloned to $WIKI_DIR"
    else
      echo "[install] clone failed — that's OK, the skill will retry on first use."
      echo "[install] if you don't have git auth set up for $WIKI_REPO,"
      echo "[install] either: gh auth login   OR   set up SSH/HTTPS creds."
    fi
  fi
else
  echo "[install] git not found — skipping pre-clone. Install git before using the skill."
fi

echo "[install] done. Restart Claude Code to pick up the new skill."
