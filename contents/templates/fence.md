# Fence

The paste that starts a slot. Save it as `workflow/prompts/<slot>.md`. The next agent must be able to run from this fence plus the files it names. Fill every bracket; "see plan" alone is not a stage body.

~~~~
```
YOU ARE HERE: slot <id> / <stage title> / <M>
Model: <model from the lock for this role>
Role file: chained-agent-workflow skill → <executor.md | roles/fix.md | roles/qa.md | roles/open.md>
  (project copy: .claude/skills/chained-agent-workflow/ or .cursor/skills/chained-agent-workflow/)

Repo: <path or url>   Start on: <main after merge | branch>
Prior GO: <slot → artifact path, or none>

Read only:
- workflow/lock.md
- workflow/plan.md → heading "<slot> — <title>"
- Owns: <globs>
- Reads: <paths>

Size: <S|M|L>   latitude: <strict|logged|ask>
Done when:
- `<command>` → <expected>

Not this slot: <next slots by id>; files outside Owns.
<fix slots only> Failure to fix: <quote from the CHAIN_BLOCKED block>. Extra files approved: <paths or none>.

Finish: test by size → artifact workflow/artifacts/<id>.md → your line in workflow/map.html → one terminal block.
```
~~~~
