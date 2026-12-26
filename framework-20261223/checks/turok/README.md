# Turok session files (Dec 26)

Agent-written by the framework session. The nested Turok session sent these files by message, at Billy's word, to be saved and rechecked here. Each is rebuilt from the message, and kept only if it matches the sha256 the session gave. Its report is `turok-ghost-parity.md`, which went to Billy in that session; `../../related/TUROK.md` has the summaries.

**Lean** (Lean 4.36.0, Mathlib v4.36.0). Import order: GhostParity, PushLink, OneWay, Constraint, Resolved, Vacuum, Complement, Tower, Rigid, Space, Matter. GhostModel uses core only; GhostParityControl imports GhostParity.

**`.obl`.** Written for the session's own evaluator, where each `model` line starts a new scope. `obelisk-lang` allows one model per file, so `Donut.obl` is also given split into its four model sections in `obl/split/` (no judgment changed). Most columns in the other `.obl` files come from the session's Python scripts, so a recheck tests the judgments, not the columns. In `Donut.obl` everything is derived with `other` and `change` except the one line marked INPUT.

## Status

All files below match the sha256 the session gave.

**`.obl`: all 12 files pass on `obelisk-lang`** (receipts in `obl/receipts/`). Two needed a form the record's evaluator accepts, with no judgment changed:
- `Donut.obl` and `Push.obl` have more than one `model`; `obelisk-lang` allows one per file, so they are also given split in `obl/split/`.
- `Search.obl` names a column `cancel`, which is one of the 32 reserved `.obl` words; `obl/split/Search_renamed.obl` renames that column to `cancels` and passes.
- A planted false spinor-sign judgment in `Donut.obl` was rejected.
- In all files but `Donut.obl` the columns come from the session's Python; the recheck tests the judgments, not the columns.

**Lean: all 13 files rechecked here (Dec 26).** They came by a branch push (`claude/turok-files`, commit 80c4821e, at Billy's word), and each matches `SHA256SUMS` and the hash the session sent earlier. Compiled with Lean 4.36.0 and Mathlib v4.36.0 (the v6 core build), in import order: every file exits 0 with no `sorry`, and every `#print axioms` line shows at most `propext`, `Classical.choice`, `Quot.sound`. Logs in `logs/`; rebuild with `build.sh V6ROOT`. The main theorem is `no_negative_probability_iff_ghost_parity` (`GhostParity.lean`): on a finite space with an indefinite length, a family of processes closed under sums, products and the adjoint has no negative probability exactly when one ghost parity makes every process weakly ghost symmetric. `Matter.lean`'s `spinor_sign_forced` is the Lean form of the fermion sign in `obl/Donut.obl`, with its one physics input.

**Six more files (Dec 26, commit bc388e23 on `claude/turok-files`, at Billy's word):** `SignLaw.lean` and `TurnLift.lean` match their sha256 and compile here with Lean 4.36 and Mathlib (exit 0, no `sorry`, standard axioms only); `obl/Sign_1_Law.obl` to `Sign_4_Total.obl` (one model each) match and pass on `obelisk-lang`. They are not listed in `SHA256SUMS`, which the session left unchanged. What they claim: if the donut's two loops act as the record's two replies, the minus for 8 fermions and the plus for 16 follow. That identification is the session's own reading; the files do not prove it.

**Three more files (Dec 26, commit 8e84c064, at Billy's word):** `Size24.lean` matches its sha256 and compiles here (Lean 4.36 + Mathlib; exit 0, no `sorry`, standard axioms only); `obl/Size24_1_Keep.obl` and `Size24_2_Nine.obl` match and pass on `obelisk-lang`. Limits, as the session states them: Lean proves that among counts of the size-24 form with `a` words of weight 4, the collision chance is strictly smallest at a = 0 for every noise 0 < p < 1/2; that exactly one of the nine spaces has a = 0 is computed in Python, not proved; in `Size24_2_Nine.obl` all columns come from Python; which entropy to use is supplied, not derived.

**Two more files (Dec 26, commit 6ec5a45c, at Billy's word):** `Size16.lean` matches its sha256 and compiles here (Lean 4.36 + Mathlib; exit 0, no `sorry`, standard axioms only); `obl/Size16_1_Switch.obl` matches and passes on `obelisk-lang`. Limits, as the session states them: Lean proves, for the bit version only, that the two size-16 spaces tie for orders 1 to 3 and that E8+E8 is strictly more mixed at every whole order from 4 on, at every noise; non-whole orders and everything about real space are computed, not proved; the `.obl` file takes the switching rule as a marked INPUT.


**Dec 26 (framework session):** `tools/run_all.sh` now runs this folder's `.obl` files with `obelisk-lang run` (the split copies in place of `Donut.obl`, `Push.obl` and `Search.obl`). Before that they were outside its loop. All 20 originals and 7 split copies run with exit 0. The four files merged on Dec 26 were first checked here with `obelisk-lang check`, which only type-checks; they were then rerun with `run`, which decides the judgments, and pass.
