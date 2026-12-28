# Merge record 2: main ca300ff → the head branch (2026-10-28, on Will's word W-048)

```text
by: the head ("Obelisk head 2"), from the main checkout: git -C /Users/agent/Documents/obelisk/obelisk-repo merge --ff-only claude/obelisk-head-2-a53011
before: main ca300ff (merge 1, 2026-10-28 morning); main checkout on main, no tracked changes
after: main = the head branch claude/obelisk-head-2-a53011 at the commit carrying this record (60 commits after ca300ff;
  the hash is named in the tracker's closing comments on #91–#96 and in the head's memory)
shared clone: /Users/Shared/obelisk-claude-review/repo fetched after the merge
not merged: claude/3d-explorer-33b46c (#79, the explorer; its own merge on Will's word after the grid-load check)
Will's word (verbatim, W-048; the message sent by the button "Merge" in the head's wrap-up, drafted by the head):
  "Yes, fast-forward main with the real-text check, the second-reader attempt and my decisions W-042 to W-047.
  Consolidation only: nothing approved, activated, spent or selected by the merge."
```

## What landed

- **The direction check on real dated essays** (tracker #91 the protocol reissue in force for that check only, #92 the run, #93 the blinding amendment): `records/runs/20261028-first-real-check/PROTOCOL.md` v1.9 with Amendments v2.0–v4.0, `records/runs/20261028-direction-check-run/` (921 calls on claude-haiku-5-5 via the subscription route; VERDICT **AGAINST at the bar**: 60 steps, 19 moved, 6 our way, 13 the other way, ceiling 13; reviewed and rechecked; RESULTS.md §15 in plain words).
- **The second-reader attempt** (#94 Amendment v3.0, #95 the run, #96 Amendment v4.0): `records/runs/20261028-second-reader-run/` (claude-sonnet-5-5; the preamble stop and its diagnosis; the restored line; the reader gate **failed** on one of twelve anchors; no essay read; no second verdict; 14 calls; reviewed; RESULTS.md §8–§9).
- **Will's decisions W-042 to W-047** as appended rows in `theory/APPROVALS.jsonl` ("Change it"; "okay understood. proceed"; "accept the boilerplate. use a cheap model (haiku or sonnet, whichever makes sense) using my subscription"; the second reader; "Restore the missing line…"; "1, fine. go"), and W-048 (this merge).
- Head batch 11 plan and report (`records/runs/20261028-head-batch-11/`).

No file under `package/`, `.github/`, `theory/` other than `APPROVALS.jsonl`, or `.claude/` changed. No money was spent anywhere in this span (both readers ran on Will's subscription).

## What this merge does not do (Will's qualifications)

Consolidation only. It approves no pending scientific choice (queue items 6–41 remain Will's, item 39 included), activates nothing (the direction-check protocol and its amendments were in force for that check and its replicate only, both now finished; nothing is in force for any further run), spends nothing and authorises no further call, and selects no drawing (W-031 stands; the four drawings of W-040 stay in play; the tent is a working default only). The real-motion route on this collection, as the first reader placed the essays, is closed by the frozen rule's verdict; what, if anything, follows (a date probe, the single-writer route, narrowed subjects, a third reader) waits on Will's word.

## Known failures and unavailable checks, preserved as they are

Measured at the merge candidate in the head's worktree, with `PYTHONPATH=package/src` so the suite imports this worktree's code (the shared venv's editable install points at an older worktree, `loving-vaughan-7a9d78`; without the override 15 further package tests fail against that stale code, which is a measurement artefact, not a change):

- `package/tests` (excluding `repository`): 181 passed, 1 known failure (`test_installed.py`), 2 skipped. Unchanged from merge 1.
- `.github/scripts`, whole folder: 21 failed, 114 passed. Of these, `test_claims_register.py` 19 and `test_check_all.py` 1 are the known failures recorded at merge 1 (unchanged); `test_preserved_source_whitespace.py::test_only_the_verbatim_transcription_is_exempt` fails too ("unspecified" vs "unset" on an oversight file's whitespace label). That test and its inputs are unchanged since the initial import (02536b9) and nothing under `oversight/` changed after ca300ff, so the failure predates this merge; it was outside merge 1's measurement, which covered the two files only. Not fixed here.
- `check_proofs.py`: PASS (does not compile Lean). `check_docs.py`: PASS (external URLs and heading fragments not checked).
- `check_all.py` lanes, `check_research.mjs`: not rerun (nothing they cover changed after ca300ff).

## Issues closed with this merge

#91, #92, #93, #94, #95, #96 (each `done`, with the merge commit named). Left open: #5 (reader protocol text landed at merge 1; D1–D7 Will's), #48 (Will's decision), #79 (its own branch), #3, #4, #8, #9, #12 (Will's decisions and earlier scope).

tracker #91; tracker #92; tracker #93; tracker #94; tracker #95; tracker #96
