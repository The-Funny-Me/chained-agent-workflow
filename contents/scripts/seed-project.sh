#!/usr/bin/env bash
# Prepare a repo for the chained-agent workflow. Execute this; do not open it.
# Creates workflow/ folders and map.html, gitignores workflow/evidence/, and
# copies the skill into the project for Claude Code and Cursor agents.
# Never overwrites plan.md, lock.md, map.html, prompts, artifacts or qa files.
set -euo pipefail

SKILL_DIR="$(cd "$(dirname "$0")/.." && pwd)"
PROJECT_ROOT="$(pwd)"
COPY_SKILL=1
UPGRADE=0

usage() { echo "Usage: seed-project.sh [--project REPO_ROOT] [--no-skill-copy] [--upgrade-legacy]" >&2; }

while [[ $# -gt 0 ]]; do
  case "$1" in
    --project) PROJECT_ROOT="${2:?--project needs a path}"; shift 2 ;;
    --no-skill-copy) COPY_SKILL=0; shift ;;
    --upgrade-legacy) UPGRADE=1; shift ;;
    -h|--help) usage; exit 0 ;;
    *) echo "seed-project.sh: unknown argument: $1" >&2; usage; exit 2 ;;
  esac
done

[[ -d "$PROJECT_ROOT" ]] || { echo "seed-project.sh: not a directory: $PROJECT_ROOT" >&2; exit 1; }
PROJECT_ROOT="$(cd "$PROJECT_ROOT" && pwd)"
WF="$PROJECT_ROOT/workflow"

if [[ -f "$WF/rulebook.md" && "$UPGRADE" -eq 0 ]]; then
  echo "seed-project.sh: $WF/rulebook.md exists: this is a legacy chained-agent project." >&2
  echo "Its own skill copy stays in charge. Re-run with --upgrade-legacy to switch it to this version." >&2
  exit 3
fi

mkdir -p "$WF/prompts" "$WF/artifacts" "$WF/qa" "$WF/evidence"

if [[ ! -f "$WF/map.html" ]]; then
  cp "$SKILL_DIR/map/map.html" "$WF/map.html"
  echo "map -> $WF/map.html"
else
  echo "map kept: $WF/map.html"
fi

GI="$PROJECT_ROOT/.gitignore"
if ! { [[ -f "$GI" ]] && grep -qxF "workflow/evidence/" "$GI"; }; then
  [[ -f "$GI" && -s "$GI" && "$(tail -c1 "$GI")" != "" ]] && echo >> "$GI"
  echo "workflow/evidence/" >> "$GI"
  echo "gitignore += workflow/evidence/"
fi

if [[ "$COPY_SKILL" -eq 1 ]]; then
  for dest in "$PROJECT_ROOT/.claude/skills/chained-agent-workflow" "$PROJECT_ROOT/.cursor/skills/chained-agent-workflow"; do
    if [[ "$(cd "$dest" 2>/dev/null && pwd || true)" == "$SKILL_DIR" ]]; then
      echo "skill already at $dest"; continue
    fi
    rm -rf "$dest"
    mkdir -p "$dest"
    cp -R "$SKILL_DIR"/. "$dest/"
    echo "skill -> $dest"
  done
fi

echo "seeded $WF (plan, lock, prompts, artifacts and qa left untouched)"
