---
name: chained-agent-workflow
description: Plans a whole project as milestones of fenced stages and runs it as a chain of agents. A heavy planner writes the plan, interfaces and fences. Smaller executor agents each build one stage inside the files it owns and end with CHAIN_NEXT, CHAIN_WAIT, CHAIN_BLOCKED or CONTINUE_IN_SLOT. Progress shows in workflow/map.html. Use when starting or replanning a multi-agent project, or when a prompt contains YOU ARE HERE, a slot id (B2, B2-fix, M1-qa, M2-open, P-replan), a CHAIN_ block, or a workflow/plan.md stage.
---

# Chained-agent workflow

A heavy **planner** designs the whole project. Smaller **executors** build one stage each, inside rails the planner set. A human (or the session the human drives) passes each fence to the next agent. `workflow/map.html` is the single place a human reads progress.

Skill directory = the folder holding this file. Copy templates from `templates/` and fill `<brackets>`. Execute `scripts/`; do not open them.

## Pick your role

Read only the file for your role.

| Signal in the prompt | Role | Open |
|---|---|---|
| `/chained-agent-workflow`, "start a workflow", no `workflow/plan.md` | Init planner (`P0`) | [planner.md](planner.md) |
| `YOU ARE HERE: slot P-replan` | Replanner | [planner.md](planner.md) § Replan |
| `YOU ARE HERE: slot <id>` (a build stage) | Executor | [executor.md](executor.md) |
| Slot id ends in `-fix` | Fix slot | [roles/fix.md](roles/fix.md) |
| Slot id ends in `-qa` | Milestone QA | [roles/qa.md](roles/qa.md) |
| Slot id ends in `-open` | Interface writer | [roles/open.md](roles/open.md) |
| "independent test sub-agent" / "review sub-agent" | Sub-agent | [templates/subagent-briefs.md](templates/subagent-briefs.md), return shape only |
| `workflow/rulebook.md` exists in the repo | Legacy project | the project's own `.cursor/skills/chained-agent-workflow/` copy, not this one |

If you cannot name your slot: ask at most 3 questions. Never guess a later stage.

## When not to chain

One coherent change with one check fits in one session: do it there. A chain pays off when the work spans several modules, milestones a person can see, or more context than one agent holds.

## Vocabulary (all roles)

- **Milestone**: a change a person can observe on a running system. Ends with a QA request, a `-qa` slot, human confirm, then replan and `-open`.
- **Stage**: one module or feature slice with its own write set, done by one slot. Sized S / M / L. Size sets test effort only.
- **Slot**: one agent session with an id. Families: `P` planner, `B` build, `<M>-qa`, `<M>-open`, `<id>-fix`. The product profile adds A / E / H / T / M / L and `<id>-close`. Never invent slots.
- **Owns**: files the slot may write. **Reads**: contracts and interfaces it codes against. Everything else is off the slot's map.
- **Contract**: an API spec or code interface file. `draft` (edited in place) until a second consumer is built on it, then `locked` (changes need a fix slot).
- **GO ready**: the slot's own proof passed. **GO**: the human accepted it.
- **latitude**: how much an executor may decide alone: `strict`, `logged`, `ask` (defined in [executor.md](executor.md)).
- **Colors** (map and terminal blocks): grey not started, blue working, green done and tested, yellow issue waiting for a fix slot, red flaw that needs replanning.

## Law (all roles)

1. **Smallest thing that passes** limits scope, never quality. Input validation, auth checks and error paths are part of done.
2. Tests and checks are evidence: fix the code until they pass. Deleting, skipping or loosening a check to pass it voids the stage.
3. Every security or correctness flaw you notice becomes a **finding**: fixed if inside Owns, otherwise recorded for the planner.
4. Only planner slots change `workflow/plan.md`. A fix slot may edit its own stage entry after the human says yes.
5. Raw evidence (logs, screenshots, outputs) goes in `workflow/evidence/` (gitignored). Artifacts stay at most 40 lines.
6. Docs that state ports, commands or URLs read them from the real config. A copied value goes stale.
7. Before your terminal block, update your own line in `workflow/map.html` (see [map/README.md](map/README.md)).
8. End with exactly one terminal block from [templates/terminal-blocks.md](templates/terminal-blocks.md). Start the next stage only in a new slot.

## Dispatch

Set in `workflow/lock.md`:

- `paste` (default, works in Cursor and Claude Code): the human opens a new agent, picks the model the fence names, and pastes the fence.
- `subagents` (Claude Code): when the human says go, their session launches each ready fence as a subagent with the fence's model. Parallel writers each get an isolated worktree. The terminal block returns to that session and is shown to the human.
