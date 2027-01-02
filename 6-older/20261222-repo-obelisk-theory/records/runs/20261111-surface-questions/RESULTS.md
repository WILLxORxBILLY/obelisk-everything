# Results: what other fields know about the three open choices at the surface

> **Tracker #161** (filed afterwards by the bookkeeping session `e13cf057`, 2026-11-11; note agent-written). Where this file says the tracker is pending or that no issue exists, read #161.

Agent-written 2026-11-11 by the worker session on branch `claude/activation-l2-answer-0de6a4`. Tracker: pending (no issue exists; the lead is asked to file it). Nothing is committed. No file outside this folder was changed. Nothing here is adopted.

## What is in this folder

| File | What |
|---|---|
| `brief.md` | the questions, the limits, whose word started the work, the inputs Will added during the run |
| `FINDINGS.md` | the findings per question; open first. Section 6 lists, per open choice, the reading that would tell the alternatives apart |
| `interactions.md` | how the three choices bear on one another; the worked example; the reading of two pasted proposals |
| `coupled_example.py`, `coupled_example.out` | the worked example (pure arithmetic, standard library, no data) |
| `sweep-medium.md`, `sweep-memory.md`, `sweep-patch.md`, `sweep-prior-art.md` | the four source sweeps by `skyfire` (Opus 5.5), with every source, what was read of it, refusals and lapses |
| `review.md` | independent review by `starscream` (Opus 5.5): pass with changes, 16 findings |

## What was and was not rechecked

- The review was of `FINDINGS.md` at `027c15e4…` and `interactions.md` at `7b2edac1…`. All 16 findings were applied afterwards, mostly in the reviewer's own wording. The corrected files were not rechecked. *Dated note, 2026-11-13 (agent-written; head session `b7231f99`, tracker #211, recheck of `review.md`):* Rechecked 2026-11-13 (tracker #211): the review's new RECHECK section has 0 open.
- The reviewer opened no source. Nothing in the sweeps has been checked against its source by anyone other than the sweep that read it, and the sweeps read through a tool that returns summaries.
- The worked example was re-derived by hand by the reviewer and rerun; it is not in Lean. The mirror of the evening-out inequality is not in Lean.
- No Lean was built. No repository check was run (no tracked file changed). No dataset was fetched; nothing was run on data.

## Final versions (SHA-256)

```
b39e40123222fde99508e8cd73d682fae48d92595afc1ed38fae3486fc9a1808  FINDINGS.md
a2c7c20e92fc961c13479307530e0b00a5e800015f63f03ab19840d0d495f6ee  brief.md
35b2a1e15c023c406ec302c39011d0068a1b3a1190e66aa62df64f8f3d6df58d  interactions.md
7335c0c5cabfe9c8ea8eb683d3cba581aae05127b3525c6fd4b62cd66107ba35  coupled_example.py
a30c7c7e691c24985dd4d31a5c50c95afed713eade05d2c689000d811026242b  coupled_example.out
8a2650d10627dd7d97b938aad942ca8ca6595fcfe63aa509c7c6b7ad2a675f26  sweep-medium.md
a9f6d51354cbfaf12a7d7728eea0ecf73ab1b1c8327f8b68b6190706181ec8d1  sweep-memory.md
d115d3661d57fa739d9798c68b93310b598d7225565bd47c8bfc37b1a080e5c2  sweep-patch.md
27f058d2c0ebcef6f0e23f705d6ef8033b62fdc69abd874984cd1b54eff16bd0  sweep-prior-art.md
a8152ca6ebdf142f822999de5d15107831b1535fbec2add7f5faccea0a7d0c85  review.md
```

STATUS: done, not run: reviewer recheck of the 16 corrections; any check of the sweeps against their sources; Lean for the worked example. No commit. Run folder: `records/runs/20261111-surface-questions/`. *Dated note, 2026-11-13 (agent-written; head session `b7231f99`, tracker #211, recheck of `review.md`):* Rechecked 2026-11-13 (tracker #211): 0 open.
