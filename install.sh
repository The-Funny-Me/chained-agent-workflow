#!/usr/bin/env bash
# Install the skill for Claude Code and Cursor (user level).
# Usage: ./install.sh [--only claude|cursor|agents]
# Targets: ~/.claude/skills, ~/.cursor/skills, and ~/.agents/skills when ~/.agents exists.
# Override roots with CLAUDE_SKILLS_DIR, CURSOR_SKILLS_DIR, AGENTS_SKILLS_DIR.
set -euo pipefail

readonly NAME="chained-agent-workflow"
readonly SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/contents"
ONLY=""
[[ "${1:-}" == "--only" ]] && ONLY="${2:?--only needs claude, cursor or agents}"

[[ -f "$SRC/SKILL.md" ]] || { echo "error: $SRC/SKILL.md missing" >&2; exit 1; }

install_to() {
  local root="$1" target="$1/$NAME"
  mkdir -p "$root"
  rm -rf "$target"
  mkdir -p "$target"
  cp -a "$SRC/." "$target/"
  chmod +x "$target"/scripts/*.sh 2>/dev/null || true
  [[ -f "$target/SKILL.md" ]] || { echo "error: install to $target failed" >&2; exit 1; }
  echo "installed -> $target"
}

want() { [[ -z "$ONLY" || "$ONLY" == "$1" ]]; }

want claude && install_to "${CLAUDE_SKILLS_DIR:-$HOME/.claude/skills}"
want cursor && install_to "${CURSOR_SKILLS_DIR:-$HOME/.cursor/skills}"
if want agents && { [[ -n "$ONLY" ]] || [[ -d "$HOME/.agents" ]]; }; then
  install_to "${AGENTS_SKILLS_DIR:-$HOME/.agents/skills}"
fi

echo "Open a new agent chat and run /$NAME."
