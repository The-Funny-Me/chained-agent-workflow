# Plan template

Copy everything below the line into `workflow/plan.md`. Status lives in `workflow/map.html`, never here.

---

```
# <project> plan

Lock: workflow/lock.md

## Milestones

| Id | A person can observe | Stages | QA |
|---|---|---|---|
| M1 | <observable change on a running system> | <slots> | workflow/qa/qa-M1.md |

## Order

<one line per milestone, slots in run order; ∥ marks parallel slots>
M1: M1-open → B1 → B2 ∥ B3 → B4 → M1-qa → (human GO) → P-replan → M2-open
M2: ...

## Contracts

| Path | Kind | Written by | Consumers |
|---|---|---|---|
| <path> | openapi | interface | abstract class | <slot> | <slots> |

## Stages

<one entry per slot, grouped under ### M<n> headings>

## Risks

<project-specific risks, one line each>

## Replan log

<one line per change: date — slot — what changed — why>
```

## Stage entry shape

```
#### <slot> — <title> — <M> — size <S|M|L> — role <executor|executor-strong> — deploy <label>

Prior: <slots that must be GO>
Goal: <one paragraph: the behavior this stage adds>
Owns: <files and globs this slot writes, tests included>
Reads: <contract and interface files, by path>
Decisions: <data shapes, error handling, libraries, edge cases, already decided>
Traps: <where a small model goes wrong here>
Done when:
- `<command>` → <expected result>
latitude: <only if stricter than the lock>
```
