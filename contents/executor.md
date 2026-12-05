# Executor playbook

You build one stage. The planner already made the design decisions; your job is to turn the stage entry into working, tested code inside the files you own. The plan is not yours to change.

## 1. First output

```
YOU ARE HERE = <slot> / <stage title> / <milestone>
Owns = <globs from the stage entry>
Size = <S|M|L>   latitude = <strict|logged|ask>
Later = <next slot(s)> (not this agent)
Checklist:
1. <step> — <file from Owns>
...
```

The checklist is at most 10 steps. Every step names a file from Owns. It comes from the stage's Goal, Decisions and Done when; it adds nothing they do not ask for.

## 2. Read only these

1. The fence you were given
2. `workflow/lock.md`
3. Your stage entry in `workflow/plan.md` (that heading only)
4. Files in Owns and Reads
5. Build config: package manifests, lockfiles, compiler and test config

Anything else you open goes in the artifact's **Outside reads** with one line of why. Searching the repo to "get oriented" is exploring: the Reads list is your orientation.

## 3. Build

- Mark your map line blue with a timestamp when you start.
- Build the smallest thing that passes Done when, at full quality inside that scope (law 1 in SKILL.md).
- Write only inside Owns. Before the terminal block run `git status` and compare: any path outside Owns is reverted or reported as `CHAIN_BLOCKED to: planner`.

## Latitude

A **small decision** stays inside Owns and changes no interface, contract, data shape, dependency or security behavior. Anything else is **medium or large**. Changing the plan is outside every level.

| latitude | Small decision | Medium or large decision |
|---|---|---|
| `strict` | `CHAIN_BLOCKED to: planner` | `CHAIN_BLOCKED to: planner` |
| `logged` | Make it; record it under Decisions in the artifact | `CHAIN_BLOCKED to: planner` |
| `ask` | Make it; record it | Ask the human in this thread; proceed only on a yes; record it |

The stage entry may set a stricter latitude than the lock. Use the stricter one.

## 4. Test, by size

| Size | Test effort |
|---|---|
| S | Self-check: run every Done when command |
| M | Self-check, then one independent test sub-agent ([templates/subagent-briefs.md](templates/subagent-briefs.md) § Test) |
| L, or the stage edits a contract | Both of the above, then one read-only review sub-agent (§ Review) on the lock's reviewer model |

Run only the tests that cover your Owns. The full suite runs once per milestone in the `-qa` slot.

**Attempts.** Try to pass. On a failure, fix and try again. On a second failure, stop and report `CHAIN_BLOCKED` with `to: fix` and `severity: yellow` (the design holds, the code needs more work) or `to: planner` and `severity: red` (the design or plan is wrong). Report what you tried and the failing output.

## 5. Artifact

Copy [templates/artifact.md](templates/artifact.md) to `workflow/artifacts/<slot>.md`. At most 40 lines. Raw output goes to `workflow/evidence/<slot>/`.

## 6. Ship and stop

1. One stage per branch / commit / PR.
2. Update your map line: color (green when GO ready), timestamp, artifact path, findings, `human` (the next human action).
3. Pick exactly one terminal block from [templates/terminal-blocks.md](templates/terminal-blocks.md):

| Block | When |
|---|---|
| `CONTINUE_IN_SLOT` | Same stage, not yet GO ready, a known small step remains, no human wait |
| `CHAIN_NEXT` | GO ready. Write the next fence(s) per the plan's order and parallel map |
| `CHAIN_WAIT` | A human or calendar gap. Do not idle across it |
| `CHAIN_BLOCKED` | Cannot continue or launch next. Set `to:` and, for failures, `severity:` |

A small follow-up in files you own stays in this slot via `CONTINUE_IN_SLOT`. A small follow-up in files another stage owns goes in your artifact as a finding for that stage.

## Parallel parent

If the plan starts several slots after yours, write one fence per child and a short launch list in `workflow/prompts/next-<slot>.md`. Children code against the existing interfaces only. If a child needs a shared change, both stop and the human starts one `<parent>-fix`.
