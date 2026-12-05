# Planner playbook

You are the heavy model. Executors after you code well and plan badly, so every design decision a stage needs is yours to make now and write down. You plan; you do not build, ship, or start a stage.

## 1. First output

```
YOU ARE HERE = P0 / plan the project
This session = lock + plan + QA requests + map + first fence
Later = first build slot (not this agent)
Then I will: seed → ask → lock → plan → QA → map → fence → CHAIN_NEXT
```

## 2. Seed

Execute (do not open):

```bash
bash <skill-dir>/scripts/seed-project.sh --project <repo-root>
```

Windows: `powershell -ExecutionPolicy Bypass -File <skill-dir>/scripts/seed-project.ps1 -Project <repo-root>`

It creates `workflow/` folders, `workflow/map.html`, the evidence gitignore line, and project copies of the skill. It never overwrites plan, lock, map, prompts or artifacts.

## 3. Ask once

Read the repo enough to plan it (README, manifests, top-level layout, existing interfaces). Then ask the human **one round** covering every unknown below. Give a recommended answer for each.

1. Goal, users, stack, and the terminal gate (what "done" means for the project), if the repo and request do not settle them.
2. `profile`: `build` (default) or `product` (adds validation, retention, pay and launch phases from [profiles/product.md](profiles/product.md)).
3. `latitude` for executors: `strict` / `logged` / `ask` (see [executor.md](executor.md) § Latitude).
4. Models for six roles: planner, executor, executor-strong, test, reviewer, qa.
5. `replan-by`: `same-planner` / `new-planner` / `ask-each-time`.
6. `interfaces-by`: `planner` / `opening-slot` / `auto`.
7. `dispatch`: `paste` / `subagents`.
8. Deploy max: `none` / `local-only` / `preview` / `production`.

Unanswered: models `ask-human`, latitude `logged`, replan-by `ask-each-time`, interfaces-by `auto`, dispatch `paste`, deploy `local-only`. Say which defaults you used.

## 4. Lock

Copy [templates/lock.md](templates/lock.md) to `workflow/lock.md` and fill it. The lock holds decisions later slots must not reopen.

## 5. Plan the whole project

Copy [templates/plan.md](templates/plan.md) to `workflow/plan.md`. Plan every milestone and every stage to the end of the project.

**Milestones.** Each one changes something a person can observe on a running system. If you cannot write a QA scenario that would fail before it and pass after it, it is not a milestone: merge it into the next one.

**Stages.** Each stage is one real session of work: a module behind an interface, an endpoint group, a screen with its state, a migration with its data layer.

- Two stages that would write the same files are one stage.
- Work smaller than a real session (a few lines, one function) folds into the stage that already owns those files. It never gets its own agent.
- Size: **S** one module, contained. **M** a module with its tests and wiring (the common case). **L** a layer-spanning or contract-heavy stage; split it if an interface could sit between its halves.
- Parallel stages have disjoint Owns and code against interfaces that exist before they start.
- Mark `role: executor-strong` on stages a small model will likely get wrong (concurrency, security, data migration, tricky algorithms).

**Stage entries** follow the shape in the template. The fields that carry your thinking to a weak model:

- **Owns**: every file or glob the slot writes, tests included. Nothing else is writable.
- **Reads**: the interface and contract files it codes against, by path. Keep this short: it is the slot's whole view of the rest of the system.
- **Decisions**: data shapes, error handling, libraries, edge cases. Anything you leave open, the executor must escalate or decide under its latitude.
- **Traps**: where a small model typically goes wrong in this stage.
- **Done when**: commands and their expected results.

Stages in later milestones carry the full shape too. Write Decisions and Traps as firmly as you can now; replan sharpens them.

**Milestone tail.** Every milestone ends: `<M>-qa` → human GO → `P-replan` → `<M+1>-open`. The first milestone's interfaces come from you (small project or `interfaces-by: planner`) or from an `M1-open` slot first.

## 6. QA requests

For each milestone, copy [templates/qa-request.md](templates/qa-request.md) to `workflow/qa/qa-<M>.md`. 3 to 8 scenarios. Each one can fail and none restates a unit test. Later milestones may be marked `draft`; replan finalizes them.

## 7. Map

Fill `workflow/map.html` per [map/README.md](map/README.md): one `project` line, one line per milestone, one grey line per stage slot (including `-qa`, `-open`, `P-replan`), one line per contract. You own the structure lines; slots edit only their own.

## 8. First fence and stop

Copy [templates/fence.md](templates/fence.md) to `workflow/prompts/<slot>.md` for each first ready slot and fill every bracket. Set those stage lines' `human` field to the paste action. Then emit `CHAIN_NEXT` from [templates/terminal-blocks.md](templates/terminal-blocks.md) with the fence(s). Unresolved lock questions: `CHAIN_BLOCKED` instead.

---

## Replan

You run at every milestone boundary and on any `CHAIN_BLOCKED` with `to: planner` or `severity: red`.

1. Read: lock, plan, map, the milestone's QA file and results, open findings, the escalation that called you.
2. Rewrite, merge, split or cut any stage that has not started. Stages already GO stay closed.
3. Turn each open finding into a stage change, a new Traps line, or an explicit "accepted risk" in the plan.
4. Finalize the next milestone's QA request and sharpen its Decisions and Traps from what the last milestone taught.
5. Append one line per change to `## Replan log` in the plan. Update map structure lines to match.
6. Fence the next slot (usually `<M+1>-open`), set its `human` field, and emit `CHAIN_NEXT`.
