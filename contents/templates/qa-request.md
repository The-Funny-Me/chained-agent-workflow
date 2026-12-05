# QA request

Save as `workflow/qa/qa-<M>.md`. 3 to 8 scenarios. Each one exercises the running system the way a person would, and each could fail. A scenario that only restates a unit test, or that nothing in this milestone could break, is cut.

```
# QA <M> — <milestone: what a person can observe>
Status: draft | final
Environment: <local | preview | live> — boot: <README command>

## S1 — <short name>
who: agent | human
where: <url, screen, endpoint, CLI>
steps:
1. <action>
expected: <observable result>
catches: <the bug this would expose>
result: pending | pass | fail — <evidence path or note>

## Suite
full test suite: pending | pass | fail — <counts>

## Human confirm
confirmed by: <name> on <date> — GO | not yet
```
