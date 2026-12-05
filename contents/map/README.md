# Map lines

`workflow/map.html` is the project's progress page. A human opens it with a double-click. Its data is the block between `<script type="text/plain" id="state">` and `</script>`: **one JSON object per line**, so parallel branches merge cleanly.

## Who edits what

- Planner slots write and restructure `project`, `milestone`, `stage` and `contract` lines.
- Every other slot edits **only its own `stage` line**, and adds its `finding` lines directly under that line.
- The `-qa` slot also edits its milestone's `qa` field. The `-open` slot also adds and edits the `contract` lines it writes.
- On every status change, append `[status, "<ISO time>"]` to `history`. Do not rewrite earlier entries.

Keep each object on one line, with no line breaks inside strings and no `</script` text.

## Line kinds

```
{"kind":"project","name":"<name>","goal":"<one line>","profile":"build","latitude":"logged","dispatch":"paste"}
{"kind":"milestone","id":"M1","title":"<short>","observe":"<what a person sees>","status":"grey","qa":"workflow/qa/qa-M1.md","qa_result":"pending","history":[]}
{"kind":"stage","slot":"B1","milestone":"M1","title":"<short>","size":"M","role":"executor","model":"<model>","status":"grey","prior":["M1-open"],"fence":"workflow/prompts/B1.md","artifact":"","human":"","note":"","history":[]}
{"kind":"contract","path":"api/openapi.yaml","status":"draft","writer":"M1-open","consumers":["B2","B3"]}
{"kind":"finding","id":"F-B2-1","slot":"B2","severity":"yellow","text":"<what is wrong>","owner":"planner","status":"open"}
```

## Fields

- `status`: `grey` not started, `blue` working, `green` done and tested, `yellow` issue waiting for a fix slot, `red` needs replanning. A milestone is `green` only after the human confirms GO.
- `human`: the next thing a person must do for this slot (paste a fence, run QA scenarios, answer a question). Empty when nothing waits on a person. The map's **Now** panel lists every non-empty `human`.
- `qa_result`: `pending`, `agent-pass` (waiting for the human), `pass`, `fail`.
- `severity` on findings: `info`, `yellow`, `red`. `owner`: a slot id or `planner`. `status`: `open` or `resolved`.
- Paths are repo-relative.
