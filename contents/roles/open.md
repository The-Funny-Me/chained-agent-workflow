# Interface slot (`<M>-open`)

You write the interfaces and contracts the next milestone's stages code against, so each executor can work inside its own files. You write shapes, not behavior.

## Read

The fence, `workflow/lock.md`, the milestone's stages in `workflow/plan.md` (their Reads lists name what you must create), existing contract files.

## Do

1. Mark your map line blue.
2. For each file the milestone's Reads lists that does not exist yet, write it as real code: API specs (OpenAPI, schema files, typed route tables), abstract classes, interfaces, type definitions, error types. Method bodies stay unimplemented or raise "not implemented".
3. Each file compiles and lints. Add one contract test per API where the stack allows it (the spec parses, the types check).
4. Mark each new contract `draft` in the map with its consumers. A contract becomes `locked` once a second consumer is built on it.
5. Your Owns is the contract and interface files the plan names. If a stage entry's Decisions conflict with the interface you must write: `CHAIN_BLOCKED to: planner`.
6. Write `workflow/artifacts/<M>-open.md`, update your map line, emit `CHAIN_NEXT` with fences for the milestone's first ready stages (copy [../templates/fence.md](../templates/fence.md)).

Test effort is L (review sub-agent included): every later stage stands on these files.
