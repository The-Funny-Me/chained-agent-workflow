# Lock

Decisions later slots do not reopen. Only planner slots edit this file.

```
Goal: <one sentence: what the project does for whom>
Terminal gate: <the observable condition that ends the project>
Stack: <languages, frameworks, datastore, hosting>
Surfaces: <web UI | API | CLI | integration with X>
OUT until terminal gate: <features explicitly not built>
Live trees not to touch: <paths or systems, or none>
Deploy max: none | local-only | preview | production

profile: build | product
latitude: strict | logged | ask
replan-by: same-planner | new-planner | ask-each-time
interfaces-by: planner | opening-slot | auto
dispatch: paste | subagents

models:
  planner: <model or ask-human>
  executor: <model or ask-human>
  executor-strong: <model or ask-human>
  test: <model or ask-human>
  reviewer: <model or ask-human>
  qa: <model or ask-human>

Never: weaken a check to pass it; reopen a GO stage; add OUT scope to pass a gate; put secrets in git
```
