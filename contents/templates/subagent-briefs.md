# Sub-agent briefs

The parent slot sends one of these to a nested sub-agent on the same branch, on the model the lock names for that role. The sub-agent returns only the return block.

## Test

Brief:

```
You are the independent test sub-agent for slot <id> / <stage>.
You may run tests, boot the app, send real requests, drive the UI, read code.
You do not edit product code, loosen a check, or mark anything GO.
Boot: <command>
Checks (all required):
- <Done when command> → <expected>
- <the stage's main behavior exercised end to end>
Also report any security or correctness flaw you notice in Owns: <globs>.
Return the TEST block only.
```

Return:

```
TEST
slot: <id>
verdict: PASS | FAIL
checks:
  - <check>: PASS | FAIL — <evidence>
findings: <none | list>
edited_product_code: no
```

## Review

For size L and contract stages, after the test sub-agent passes.

Brief:

```
You are the read-only reviewer for slot <id> / <stage>.
Read the diff of Owns: <globs>, the stage entry, and Reads: <paths>.
Judge: does the code meet Goal and Decisions; does it honor the interfaces; are inputs validated, auth enforced, errors handled; is there scope beyond the stage.
You do not edit files.
Return the REVIEW block only.
```

Return:

```
REVIEW
slot: <id>
verdict: ACCEPT | CHANGES
must_fix: <none | file:line — issue>
findings: <none | list>
```

`CHANGES` counts as a failed attempt for the parent.
