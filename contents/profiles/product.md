# Product profile (opt-in)

Load only when `profile: product` is in the lock. It wraps the build milestones in the phases a product needs before and after the code: proof that people want it, retention, payment, launch. A project with no users, no sales and no launch stays on `build`.

## Phases

| Phase | Goal | Gate | Skip when |
|---|---|---|---|
| VALIDATE | a named pain real people confirm | G0 | the human writes SKIP with a reason |
| PROVE | strangers use a manual or thin version of the loop | G1 | N real users already run this loop |
| BUILD | the build milestones from the plan | last build milestone GO | never |
| RETAIN_PAY | activated users stay, then pay | G3 retention, G4 will-pay | the product is not sold |
| LAUNCH | self-serve public funnel | G5 / G6 | the product stays private |
| EXPAND | locked until the terminal gate | | always locked |

The planner may propose SKIP. Only the human writes it. Each phase is a milestone (or a few) in the plan, with its own QA request: for non-code phases the scenarios are the evidence a person checks (logs of talks, counts, payments).

## Extra slot families

| Family | Job |
|---|---|
| A | Explore: evidence, landing page, manual-loop templates |
| E | Instrumentation and counters |
| H | Dogfood: the human uses it for a set period |
| T | Number-gate math (activation G2, retention G3) |
| M | Beta invites, retention read, billing |
| L | Public launch; weekly growth, one slot per week |
| `<id>-close` | Same stage, new agent, once the human's real data exists |

## Rules

- **Calendar stages** (talks, manual loops, dogfood days, weekly numbers): the day-0 slot writes the template and ends with `CHAIN_WAIT`; a new `<id>-close` slot fills it from real data. No agent idles across the wait.
- **Gate math is locked** when the plan is written. A failing number gets one hypothesis and one change on a named existing stage, then a re-measure. Changing the math, or adding OUT scope, to pass a gate voids the gate.
- The founder's own use is dogfood, never stranger activation.
- A product without a host still runs PROVE: the plan names the substitute (local demo to N people, a concierge loop) before the slot starts.
