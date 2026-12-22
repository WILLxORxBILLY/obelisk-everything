# Brief: software housekeeping (tracker #34)

```text
owner: ratchet          lead: the Obelisk head session          tracker: #34
worktree: .claude/worktrees/obelisk-head-handover-a8d468 (HEAD a3c8a32); no commits by the owner, the head commits
scope: package/ and this folder only
```

The lead's brief, in summary (the full text is in the head session's transcript):

1. `flow.LAW_STATUS` says "not ruled by Will", which has been stale since W-030. Reword `LAW_STATUS` and
   `ACTIVATION_STATUS` to state W-030 exactly: a declared synthetic law for test worlds only (Will, W-030,
   2026-10-24); not a claim about real systems; the speed law and activation's entry are unmade choices;
   activation off by default. Keep every place that prints, documents or tests them consistent (records are
   frozen), and pin the new wording with a test.
2. The near-surface series below R = 1.1 is about 7x slower than elsewhere. Profile it on the frozen grids of
   the flow test (protocol v4, the 20261025 rerun) and the identifiability run (protocol v4); find the cost;
   speed it up without changing any returned value beyond 1e-12 absolute, or tighter if the protocols pin
   tighter. Record a before/after timing table, and a value comparison over a dense R grid in (1.0, 1.2] and at
   the frozen check points, with the script that made them. If no safe speedup exists, say so and stop.
3. Run the full test command before and after, keep both logs, and note the blob hashes of the changed files
   before and after.
