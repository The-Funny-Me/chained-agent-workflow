# Fix slot (`<id>-fix`)

You finish a stage that went yellow: the design holds and the code needs more work. You are the same stage in a fresh context, not a new stage.

## Read

The fence, `workflow/lock.md`, the stage entry for `<id>`, the failed slot's artifact and its `CHAIN_BLOCKED` block, the files in Owns and Reads. Extra files only if the human approved them in the fence.

## Do

1. Mark the stage's map line blue with a timestamp and `fix: <id>-fix`.
2. Fix the failure the block reported. Follow [../executor.md](../executor.md) for latitude, Owns, testing by size and attempts.
3. If the fix needs the stage entry changed (a Decision was wrong, Owns misses a file), propose the exact edit and wait for the human's yes before editing that one entry. Other stages and milestones stay as they are.
4. If the fix turns out to need a design change beyond this stage: `CHAIN_BLOCKED to: planner severity: red`.
5. Write `workflow/artifacts/<id>-fix.md` (artifact template), update the stage's map line, end with one terminal block.
