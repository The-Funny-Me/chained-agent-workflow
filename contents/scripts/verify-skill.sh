#!/usr/bin/env bash
# Check the skill's structure: files exist, frontmatter is valid, every
# linked file exists, no model names are hardcoded, map.html parses its state.
set -euo pipefail
SKILL_DIR="$(cd "$(dirname "$0")/.." && pwd)"
fail() { echo "verify-skill: $*" >&2; exit 1; }

need=(SKILL.md planner.md executor.md roles/fix.md roles/qa.md roles/open.md
  templates/lock.md templates/plan.md templates/fence.md templates/terminal-blocks.md
  templates/artifact.md templates/qa-request.md templates/subagent-briefs.md
  map/map.html map/README.md profiles/product.md
  scripts/seed-project.sh scripts/seed-project.ps1)
for rel in "${need[@]}"; do [[ -f "$SKILL_DIR/$rel" ]] || fail "missing $rel"; done

head -1 "$SKILL_DIR/SKILL.md" | grep -qx -- "---" || fail "SKILL.md has no frontmatter"
grep -qx "name: chained-agent-workflow" "$SKILL_DIR/SKILL.md" || fail "frontmatter name mismatch"
desc="$(grep -m1 '^description: ' "$SKILL_DIR/SKILL.md" | cut -c14-)"
[[ -n "$desc" && ${#desc} -le 1024 ]] || fail "description missing or over 1024 chars"
grep -q "disable-model-invocation" "$SKILL_DIR/SKILL.md" && fail "skill must stay model-invoked"

# Every relative markdown link resolves.
while IFS= read -r f; do
  dir="$(dirname "$f")"
  { grep -o '\]([^)#]*\.\(md\|html\))' "$f" || true; } | sed 's/^](//;s/)$//' | while IFS= read -r l; do
    [[ "$l" == http* ]] && continue
    [[ -f "$dir/$l" ]] || { echo "verify-skill: broken link in ${f#$SKILL_DIR/}: $l" >&2; exit 1; }
  done
done < <(find "$SKILL_DIR" -name '*.md' -not -path '*/.git/*')

# Model names belong in the project's lock, not the skill.
if grep -rniE '\b(gpt-[0-9]|claude-(opus|sonnet|haiku)|gemini [0-9]|grok [0-9]|muse spark)' "$SKILL_DIR" --include='*.md'; then
  fail "hardcoded model name found"
fi

# The four terminal blocks are defined.
for k in CONTINUE_IN_SLOT CHAIN_NEXT CHAIN_WAIT CHAIN_BLOCKED; do
  grep -q "kind=\"$k\"" "$SKILL_DIR/templates/terminal-blocks.md" || fail "terminal block $k missing"
done

# Each state line in map.html is valid JSON.
if command -v node >/dev/null 2>&1; then
  node -e '
    const s=require("fs").readFileSync(process.argv[1],"utf8");
    const m=s.match(/<script type="text\/plain" id="state">([\s\S]*?)<\/script>/);
    if(!m){console.error("verify-skill: map.html has no state block");process.exit(1)}
    m[1].split(/\r?\n/).filter(l=>l.trim()).forEach((l,i)=>{try{JSON.parse(l)}catch(e){console.error("verify-skill: map state line "+(i+1)+": "+e.message);process.exit(1)}});
  ' "$SKILL_DIR/map/map.html"
fi

echo "OK $(wc -l < "$SKILL_DIR/SKILL.md") SKILL.md lines, description ${#desc} chars"
