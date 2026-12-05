# chained-agent-workflow

A skill for Claude Code and Cursor that plans a whole project and runs it as a chain of agents.

- A **heavy planner** designs every milestone and stage up front: file ownership, interfaces, decisions, traps, and the checks that prove each stage.
- **Smaller executor models** each build one stage inside the files they own, test it in proportion to its size, and hand off with a terminal block (`CHAIN_NEXT`, `CHAIN_WAIT`, `CHAIN_BLOCKED`, `CONTINUE_IN_SLOT`).
- Every **milestone** is something a person can see on a running system, and ends with a QA request, a QA slot, your confirmation, a replan, and the next milestone's interfaces.
- **`workflow/map.html`** shows where everything stands: what waits on you right now, milestones, stages by color, findings, and contracts. Open it with a double-click.

## Install

```bash
git clone https://github.com/The-Funny-Me/chained-agent-workflow.git
cd chained-agent-workflow
./install.sh            # Windows: powershell -ExecutionPolicy Bypass -File install.ps1
```

This copies `contents/` to `~/.claude/skills/chained-agent-workflow` and `~/.cursor/skills/chained-agent-workflow` (and `~/.agents/skills` if `~/.agents` exists). Use `--only claude|cursor|agents` to pick one.

Then open an agent chat in your project and run `/chained-agent-workflow`. The planner seeds the project, which also copies the skill into the repo's `.claude/skills/` and `.cursor/skills/`, so cloud agents find it too.

## How it runs

```
P0 planner ──► M1-open ──► B1 ──► B2 ∥ B3 ──► M1-qa ──► you confirm GO ──► P-replan ──► M2-open ──► …
```

| Slot | Who | Does |
|---|---|---|
| `P0`, `P-replan` | planner model | Plans the whole project, then replans at each milestone boundary or when a stage goes red |
| `B<n>` | executor model | Builds one stage inside its Owns, at the latitude the lock sets |
| `<id>-fix` | executor model | Finishes a stage that went yellow |
| `<M>-qa` | QA model | Runs the full suite and the milestone's QA scenarios |
| `<M>-open` | executor-strong model | Writes the next milestone's interfaces and contracts |

The planner asks you once for models per role, `latitude` (`strict` / `logged` / `ask`), who replans, who writes interfaces, and the dispatch mode (`paste` a fence into a new agent, or `subagents` in Claude Code).

## Layout

```text
contents/                 the skill, copied by install.sh
├── SKILL.md              role router, vocabulary, shared law
├── planner.md            init plan + replan
├── executor.md           one build stage
├── roles/                fix.md, qa.md, open.md
├── templates/            lock, plan, fence, terminal blocks, artifact, QA request, sub-agent briefs
├── map/                  map.html template + line format
├── profiles/product.md   opt-in validate / retain / pay / launch phases
└── scripts/              seed-project.sh/.ps1, verify-skill.sh
```

`bash contents/scripts/verify-skill.sh` checks the skill's structure.

## Projects on the older version

A repo with `workflow/rulebook.md` keeps using its own skill copy. `seed-project` refuses to touch it unless you pass `--upgrade-legacy`.
