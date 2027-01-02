# Brief: the identifiability test under protocol v5, run as evidence (tracker #45)

```text
owner: ratchet (subagent of the "Obelisk head" session)          tracker: #45
worktree: obelisk-head-handover-a8d468 (HEAD 0ddb202; package at the v5 blobs)
protocol: records/runs/20261024-ident-protocol/PROTOCOL.md §17 (v5, PREPARED, NOT IN FORCE; v4 governs)
v4 record compared against: records/runs/20261025-ident-test-v4/
```

## Status of this run

v4 governs; v5 is not in force until Will's word. Will has asked for unattended work, so this run is evidence for his open question "count the earlier results as still holding on the bit-for-bit record, or rerun the motion test first", not a run under a version in force.

## The lead's brief (quoted verbatim)

> tracker #45. Worktree /Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-handover-a8d468 (HEAD 0ddb202). Read CLAUDE.md first. Do not commit, do not write the tracker, install nothing, change nothing in package/ or in any existing run folder or protocol. You are the only writer of records/runs/20261027-flow-test-v5/ and records/runs/20261027-ident-test-v5/ (brief.md with this brief in each, drivers, logs, out/, RESULTS.md).
>
> Background: #39 (records/runs/20261027-protocol-repin/RESULTS.md, review.md, errata-applied.md) prepared v5 amendments: flow protocol §13 in records/runs/20261024-flow-protocol/PROTOCOL.md and identifiability protocol §17 in records/runs/20261024-ident-protocol/PROTOCOL.md, re-pinning flow.py e95d53385ea6, polar.py d218bc27c520, worlds/flow_world.py f2e499c779e5 (the #34 housekeeping, bit-identical outputs on 2,633,302 values), with gate rule G5 (§17.3) and the cache-hash stop (sector cache git hash-object must equal 5ec09901ab5199ccddd8946c2c515a40c839dfb9 after J0; otherwise G5 lapses, the driver stops, no scoring job starts). v4 governs; v5 is not in force until Will's word. Will has asked for unattended work, so this run is evidence for his open question 'count the earlier results as still holding on the bit-for-bit record, or rerun the motion test first', not a run under a version in force. Say exactly that in both RESULTS.md files.
>
> Task: (1) copy records/runs/20261025-flow-test-rerun/run_protocol.py and records/runs/20261025-ident-test-v4/run_ident.py into the two new folders; change only what §13 and §17 require: the pin tables to the v5 blobs, check_gate implementing G5 (the three-file exception table and nothing else), the cache-hash log-and-stop after J0, the v5 version string; keep every criterion, seed, start, grid, stop rule and output format identical; diff each driver against its v4 original and put the diff in the folder. (2) Run the flow test v5 in full (about 37 minutes, ~3 core-hours; use /usr/bin/python3 as the v4 run did; run in the background with nohup and poll the log, never block a shell beyond 10 minutes), then the identifiability test v5 in full (the v4 run's budget was two hours; same interpreter and worker count as v4's run.log shows). Use the existing sector cache if the v4 run folder has it and the hash matches; else build it and check the hash. (3) Compare with v4: every number in criteria.json / report.json / report.md against records/runs/20261025-flow-test-rerun/ and records/runs/20261025-ident-test-v4/, bit for bit; list every difference (expected: none in numbers; the law_status string differs as text, which §13 already records). (4) RESULTS.md in each folder: pins verified by git hash-object, gate outcome, cache hash, runtime, the comparison table, and the status paragraph above. If anything differs by a bit, stop, say so, do not explain it away: G5 lapses by its own terms and the head takes it back to scoping.
>
> Cite tracker #45 everywhere. End with one status line: FINISHED: <flow: runtime, 77/77 or not, differences; ident: runtime, differences> or STOPPED: <why>.

## Boundaries

Nothing is adopted. A pass is simulation success on a declared synthetic system (W-030 scope); it is not evidence about real systems or about which drawing is right. Nothing in `package/`, in any existing run folder or in either protocol is changed.
