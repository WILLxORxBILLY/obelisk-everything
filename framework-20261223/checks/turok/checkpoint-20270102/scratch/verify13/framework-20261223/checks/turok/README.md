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

**Lean: saved, hash-matched, not yet compiled.** `PushLink`, `Constraint`, `Resolved`, `Rigid`, `Space`, `Matter`. They all import `GhostParity.lean` (about 61 KB), which is not here yet, so none can compile until it arrives. `OneWay`, `Vacuum`, `Complement`, `Tower`, `GhostModel` and `GhostParityControl` were also sent and are not yet saved.
