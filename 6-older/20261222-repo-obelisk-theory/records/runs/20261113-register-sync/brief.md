# Brief: the claims register, its checks and its tests, coherent with the approved text

tracker #211, workstream P3. Agent-written 2026-11-13 by ratchet, from the head session `b7231f99`'s brief (recorded here as received, in substance).

**Question.** Make the claims register (`theory/CLAIMS.jsonl`), its builder and checks (`.github/scripts/claims_register.py`), its tests (`.github/scripts/test_claims_register.py`) and the register pins in `.github/scripts/check_all.py` coherent with the approved text, so that `check_all.py`'s register and register-tests parts pass, without any ruling of Will's being taken.

**Scope.** Files: the three scripts above (in `check_all.py` only the register pins and what pins the register), `theory/CLAIMS.jsonl`, and this run folder. Not `theory/CURRENT-POSITION.md`, `theory/APPROVALS.jsonl` or any other theory text: alpha-trion (workstream P2) was changing them during this run (W-097 in place of a placeholder, W-098, TC-041). Worktree `/Users/will/Developer/obelisk/.claude/worktrees/head-b7231f99`, branch `claude/head-b7231f99-20261113`, HEAD `b7a8733e`. No commits; nothing downloaded or installed; nothing written in the main checkout.

**The job, as briefed.**
1. Register a line whose ruling tag is its approval under that ruling (the planned change in `records/runs/20261111-order-and-watch/RECONCILIATION.md` row 6), so the eight rows a rebuild retired bind again and the refused lines with a proper ruling tag are registered; lines that must stay refused (RULES "WITHDRAWN"/"Formerly", hand-retired hull lines) stay refused by explicit rule, with a test.
2. Make the builder keep the hand fields (tc_applied, tc_note, notes) and the rows H-001 to H-017 exactly (tracker #48: Will has not ruled on them), so a rebuild of the current text reproduces the register byte for byte and plain `check` passes.
3. Update the snapshot pins and the tests to the new, reviewed behaviour; give a reason for every changed test.
4. Change no approved statement, status or approval; justify every row change row by row.
5. At the end, reconcile against whatever CURRENT-POSITION and APPROVALS then contain; if P2 has not finished, stop with the builder and tests done and give the head the resync command, writing no rows for unfinished text.

**Checks to run.** `claims_register.py check`, `check --statements`, `check --citations`; `python3 -m unittest test_claims_register` in `.github/scripts`; `check_all.py --output <scratchpad>/p3_check_all.json`.

**Deliverable.** The code change, the register resync, and `RESULTS.md` here (what changed, test output, what remains unverified, how to reproduce), ending with `STATUS #211-P3: ...`.
