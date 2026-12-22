# Run records

One folder per deliverable: `records/runs/<YYYYMMDD>-<slug>/`. The owner creates it; everyone else writes only where the brief says.

| File | Who | What |
|---|---|---|
| `brief.md` | lead | Question, scope, boundaries, inputs (paths, commits), deliverable, tracker issue |
| `RESULTS.md` | owner | What was done, what it establishes, what it does not, how to reproduce |
| `review.md` | reviewer | Verdict (pass / pass with changes / hold), findings, what was not checked |
| other files | owner | Data, logs, scripts, figures the results cite |

Keep failures and partial results; a run that didn't work is still a record. A run folder is evidence, not approval — adoption of a claim is Will's decision, recorded in `theory/APPROVALS.jsonl`.

Earlier runs (2026-10-20 to 22) live in the arkenOS record at `/Users/agent/Documents/obelisk/obelisk-repo/.arkenos/runs/` and are not copied here.
