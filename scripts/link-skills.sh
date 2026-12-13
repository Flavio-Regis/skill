#!/usr/bin/env bash
# Symlink promoted skills into local harness skill directories (Matt Pocock pattern).
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SKILL_SRC="$ROOT/skills/engineering/software-engineer-level-codebase"
NAME="software-engineer-level-codebase"

link_into() {
  local dest_root="$1"
  mkdir -p "$dest_root"
  local dest="$dest_root/$NAME"
  rm -rf "$dest"
  ln -s "$SKILL_SRC" "$dest"
  echo "linked $dest -> $SKILL_SRC"
}

link_into "${HOME}/.cursor/skills"
link_into "${HOME}/.agents/skills"
# Optional Claude Code local skills dir
if [[ -d "${HOME}/.claude/skills" ]] || mkdir -p "${HOME}/.claude/skills" 2>/dev/null; then
  link_into "${HOME}/.claude/skills"
fi

echo "Done. git pull in $ROOT keeps skills current via symlinks."
