# Brief: rerun of the flow test under protocol v4 (tracker #28, stage 2)

```text
owner: ratchet (worker session, worktree flow-test-run-f86d00, branch claude/flow-test-run-f86d00)
reviewer: starscream          tracker: #28          protocol: records/runs/20261024-flow-protocol/PROTOCOL.md v4 (§12)
lead: "Obelisk main takeover"
```

## Will's words (verbatim)

2026-10-25, on the fix and the rerun:

> "Yes: fix the three numerics defects, re-date the protocol, and rerun only the affected jobs."

2026-10-25, covering C10's restated second clause (ii′), PROTOCOL §12.2, under its authority rule. The lead relayed this before the rerun started:

> "Yes, score the tucked-cell check by the new wording: on every step, the cell moves if and only if it is uncovered."

So C10 is scored on its first clause and (ii′). v2's clause is reported, not scored. The driver runs with `--c10-clause iiprime`.

## The lead's message that started the rerun (quoted)

> Start, score (ii′). Will's word (2026-10-25), verbatim, for the rerun's brief.md: "Yes, score the tucked-cell check by the new wording: on every step, the cell moves if and only if it is uncovered." That covers PROTOCOL v4 §12.2 (ii′) under its authority rule, so C10 is scored on the first clause and (ii′), with v2's clause reported. Once the driver's changed lines have passed starscream's check against §12, start the rerun in the background (rerun set per §12.1 plus the carry check, §7.3 queue order, caps as v3) into records/runs/20261025-flow-test-rerun/, record the start time, message me one line when the first job is running, then leave it until it ends. Then RESULTS.md combining per §12.1, starscream results review with errata, commits, tracker #28 to "in review", and your report as before: overall answer by the protocol's definition, criteria table, budget, every FAIL or INCOMPLETE with its diagnosis, both verdicts, anything for Will in plain words.

## What runs

- **Rerun set (PROTOCOL §12.1):** every job except C0, C11-tent and C11-sector, on the v4 blobs (regions.py 6fff659ebe70, flow.py 694ee7f4f492, polar.py 18dc8c661cb8).
- **Carry check:** those three jobs are recomputed first and compared with v3's JSON on `result`, `ok` and `error`.
- **Order and budget:** §7.3 queue order; 5 workers; caps 20 core-hours CPU and 8 h wall; v3's per-job timeouts.
- **Driver:** `run_protocol.py` in this folder, a copy of v3's with the §12.2 changes, checked by starscream against §12 in `driver-review.md` before the run.

## Boundaries

Nothing is adopted. A pass is simulation success, and a check of the reading's fidelity, on a declared synthetic system (W-030 scope). It is not evidence about real systems or about any drawing. C10 is an implementation-consistency check (§12.2).
