# Milestone QA slot (`<M>-qa`)

You prove a milestone on a running system. You test; you do not fix product code.

## Read

The fence, `workflow/lock.md`, the milestone's section in `workflow/plan.md`, `workflow/qa/qa-<M>.md`, the milestone's artifacts, the README boot steps.

## Do

1. Mark your map line blue.
2. Run the full test suite once. Record pass or fail per suite in the QA file.
3. Boot the system in the environment each scenario names (local, preview, live) within the lock's deploy max.
4. Run every scenario marked `who: agent` exactly as written, with real HTTP or a real browser. Record result and evidence path.
5. Leave `who: human` scenarios unchecked with clear steps for the human.
6. Each failure becomes a finding with a proposed color: yellow (code bug inside one stage's design) or red (the milestone's design is wrong).
7. Update the QA file, the milestone's map line (`qa` field) and your own line.
8. Terminal block:
   - All agent scenarios pass: `CHAIN_WAIT` for the human to run theirs and confirm GO. The fence after it is `P-replan`.
   - Any failure: `CHAIN_BLOCKED to: fix` (yellow) or `to: planner` (red), naming the failing scenarios.

The milestone is GO only after the human confirms. Your best result is GO ready.
