# Lean build on the agent account — 2026-10-22

First build of `theory/proofs/lean/` in the `agent` macOS account, to confirm the local Lean setup used by Claude Code sessions.

- Toolchain: elan installed in `~/.elan` with `leanprover/lean4:v4.34.0` (commit `293d5d0c0c3f3dded4688b3ccd6a33939ac5102b`); Lake 5.0.0-src+293d5d0. Same commit as the 2026-10-14/15 receipts in `theory/proofs/BUILD-RECEIPT.md`.
- Mathlib olean cache: 8,908 `.ltar` files copied read-only from the `founder` account's `~/.cache/mathlib`. `lake exe cache get` reused it; not a cold Mathlib compile.
- Command: `sh theory/proofs/reproduce.sh` at `9f2cd84`, in worktree `claude/fervent-allen-e4b067`. The Lean tree is identical to `d5e4ccc` and to the Canonicle copy in `founder` (`diff -rq` empty).
- Result: exit 0. Every `lake build` step succeeded (8,928–8,932 jobs). No errors; 364 warnings, all deprecation and linter notices of the known kind.
- Axiom reports (all twelve `check/*Axioms.lean`): 175 declarations depend only on `propext`, `Classical.choice` and `Quot.sound`; 2 depend on no axioms. No report names `sorryAx`.
- Wall time: 07:44:53Z to 07:59:50Z. Log SHA-256 `25732b0003af266022b209dc6f1cd30ff66169e5c9991fbbc1cd25503b2fda1d` (log kept in the session scratchpad, not committed).

A passing build shows the encoded theorems follow from their encoded assumptions. It does not adopt or ratify any claim, and the encoding of fixed height is still stale relative to Will's 2026-10-22 decision.
