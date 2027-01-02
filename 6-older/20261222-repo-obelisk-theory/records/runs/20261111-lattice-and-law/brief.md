# Brief: a lattice of fixed places, the law of change on it, and what the outside can learn (tracker #144, #145, #146)

Agent-written 2026-11-11 by the Claude Code session `e13cf057` (a worker session; Will has not named it lead). Branch `claude/session-e13cf057-20261111`, cut from `main` at `ada0dae`. Nothing here is adopted, nothing is committed.

**Will's words opening the session** (typed, with the seal's `PROMPT.md` attached): "see prompt. this session will focus on working through things and genuinely advancing the theory".

**Question.** From `records/runs/20261111-seal/AGENDA.md` items 3 to 6: what may new Lean work rest on; a lattice of fixed places with neighbours; how much of the inside the outside can learn from a field that falls off; the law by which the field changes expression at fixed places, in three readings, and whether Will's sentence "Wouldn't the field basically just determine the diffusion gradient?" holds under each.

**Scope and boundaries.** Lean outside the build root, every definition an ADDED candidate encoding that adopts nothing, with its hypothesis and test (his inclusion bar). No sorry, no axioms beyond propext, Classical.choice, Quot.sound. Rulings respected: W-090, W-093 (a cell is a fixed place), W-091 (no angle test from A), W-085 to W-087, W-092 (no cylinder as a rule), W-055, W-082, W-083 (nothing is read as activation). Held and untouched: L3, V, the residual space, the density line, H1. His right-angle statement is a statement, not a ruling, so it is a predicate, never a requirement. No downloads, no `lake exe cache get`, no experiments on data (the scratch tests are synthetic). No theory text, carrier, approval or existing Lean module is edited.

**Inputs.** `theory/proofs/lean/Obelisk/` at `ada0dae`; `AGENDA.md`, `HANDOFF.md` of the seal; `research/history/decisions.jsonl`; `theory/APPROVALS.jsonl`.

**Deliverables.**
- `theory/proofs/lean/Obelisk/DriftDiffusion.lean` (#146): the three readings on any finite set of linked places.
- `theory/proofs/lean/Obelisk/DriftDiffusionConvergence.lean` (#146; written by an alpha-trion subagent, Opus 5.5): every run converges.
- `theory/proofs/lean/Obelisk/PlaceLattice.lean` (#144): places with links; the slice grid.
- `theory/proofs/lean/Obelisk/LatticeDynamics.lean` (#146): the readings on a lattice with the cone's fields.
- `theory/proofs/lean/Obelisk/FieldReadings.lean` (#145): what places can and cannot learn.
- `theory/proofs/lean/check/RuledOutBasesAudit.lean` (#144): the dependency check.
- Axiom reports `check/<M>Axioms.lean` for the five modules; checker, claim-map and reproduce.sh entries.
- `tests/`: the three scratch tests and their outputs (synthetic, exact arithmetic where it matters).
- `RESULTS.md`; `review.md` (starscream, independent).

**Done when.** See the three tracker issues.
