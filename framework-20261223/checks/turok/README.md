# Turok session files (Dec 26)

Agent-written by the framework session. The nested Turok session sent these files by message, at Billy's word, to be saved and rechecked here. Each is rebuilt from the message, and kept only if it matches the sha256 the session gave. Its report is `turok-ghost-parity.md`, which went to Billy in that session; `../../related/TUROK.md` has the summaries.

**Lean** (Lean 4.36.0, Mathlib v4.36.0). Import order: GhostParity, PushLink, OneWay, Constraint, Resolved, Vacuum, Complement, Tower, Rigid, Space, Matter. GhostModel uses core only; GhostParityControl imports GhostParity.

**`.obl`.** Written for the session's own evaluator, where each `model` line starts a new scope. `obelisk-lang` allows one model per file, so `Donut.obl` is also given split into its four model sections in `obl/split/` (no judgment changed). Most columns in the other `.obl` files come from the session's Python scripts, so a recheck tests the judgments, not the columns. In `Donut.obl` everything is derived with `other` and `change` except the one line marked INPUT.

## Status

| File | Hash | Recheck |
|---|---|---|
| `PushLink.lean` | matches | waits for `GhostParity.lean` |
| `Matter.lean` | matches | waits for the import chain up to `Space.lean` |
| `obl/Donut.obl` | matches | `obelisk-lang`: all four model sections satisfied (`obl/split/`, receipts in `obl/receipts/`); a planted false spinor-sign judgment was rejected |
| `obl/Matter.obl` | matches | `obelisk-lang`: all satisfied |

The remaining files are still arriving.
