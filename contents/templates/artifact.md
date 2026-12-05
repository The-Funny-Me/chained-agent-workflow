# Artifact

Save as `workflow/artifacts/<slot>.md`. At most 40 lines. Raw output goes to `workflow/evidence/<slot>/`, not here.

```
# <slot> — <stage title> — <date>

Status: GO ready | not yet | blocked
Built: <bullets: behavior, not file lists>
Not built (later slots): <slot ids>

Decisions (under latitude): <decision — why, or none>
Outside reads: <path — why, or none>
Findings: <F-id — severity — text — fixed | for <slot> | for planner, or none>

Proof:
| Check | Result | Evidence |
|---|---|---|
| `<command>` | pass/fail | workflow/evidence/<slot>/<file> |

Contracts touched: <path — no change | draft edit | needs fix slot>
Next: <slot ids> (not started here)
```
