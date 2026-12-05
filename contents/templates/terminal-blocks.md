# Terminal blocks

The last message of every slot holds exactly one of these four.

## CONTINUE_IN_SLOT

Same stage, not yet GO ready, a known step remains, no human wait.

```
<chain kind="CONTINUE_IN_SLOT">
YOU ARE HERE: slot <id> / <stage> — still this agent
Done: <bullets>
Remains: <bullets>
Next action: <one concrete action>
</chain>
```

## CHAIN_NEXT

This stage is GO ready. The block launches the next slot(s). One fence per slot, each also saved under `workflow/prompts/`.

~~~~
<chain kind="CHAIN_NEXT">
GO ready: <slot> — <artifact path>
Next: <slot ids> (parallel: <yes|no>)
How to launch: new agent per fence, model as named, start on <branch>. Do not continue this thread.
</chain>
~~~~

Then paste each fence from [fence.md](fence.md).

## CHAIN_WAIT

A human or calendar gap: milestone QA confirm, real users, data that does not exist yet.

```
<chain kind="CHAIN_WAIT">
YOU WERE HERE: slot <id> / <stage>
Human does: <exact steps, or the QA file to run>
Reopen when: <concrete condition>
Then paste: workflow/prompts/<next slot>.md into a new agent
</chain>
```

## CHAIN_BLOCKED

Cannot continue and cannot launch the next slot.

```
<chain kind="CHAIN_BLOCKED">
YOU ARE HERE: slot <id> / <stage>
to: planner | fix | human
severity: yellow | red        (failures only)
What happened: <short, with the failing command and output path>
Tried: <attempt 1>, <attempt 2>
Need: <max 3 questions or actions>
After you answer: <CONTINUE_IN_SLOT here | new <id>-fix | P-replan>
</chain>
```

`to: fix` with yellow: the design holds, the code needs a fix slot. `to: planner` with red: the design or plan is wrong. `to: human`: a secret, access, or a decision under `latitude: ask`. The human confirms the color when pasting the next fence.
