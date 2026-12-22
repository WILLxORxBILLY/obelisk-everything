# Results: fold-in of the 2026-11-09 work

Agent-written by the Claude Code head session `346801cb`, 2026-11-10 (overnight). No tracker issue. See `brief.md`.

## What was done

Five Lean modules were written or extended by Opus 5.5 provers, each the sole writer of its file. One further attempt (a closed form for the volume of one cell's tent) was stopped by the head on Will's word about the tent and its unfinished file is kept here as `TentVolume.partial.lean.txt`; it does not compile and proves nothing.

The head rebuilt every module and reran every axiom report itself, after the provers' last edits:

| Module | Lines | Theorems and lemmas | Axiom-report lines | SHA-256 (first 16) |
|---|---:|---:|---:|---|
| `Obelisk/WedgeLorentz.lean` | 857 | 62 | 72 | `065ab01f943d4461…` |
| `Obelisk/LevelMotionFacts.lean` | 908 | 76 | 76 | `54b36f7876c310ac…` |
| `Obelisk/CandidateLawFacts.lean` | 1320 | 89 | 89 | `0b8c01a8111b86e1…` |
| `Obelisk/MoveKinds.lean` | 1556 | 172 | 190 | `131766718f6659cc…` |
| `Obelisk/ConeDynamics.lean` | 1038 | 70 | 70 | `18d7ce97087e5bbf…` |

*Dated note, 2026-11-13 (agent-written; head session `b7231f99`, tracker #211, recheck of `review.md`):* Line counts and hashes are those of 2026-11-10; the modules have since gained comment-only notes (ConeDynamics: 1142 lines at b7a8733e).

For each: `lake build Obelisk.<Module>` ended "Build completed successfully"; `lake env lean check/<Module>Axioms.lean` exited 0; every line names only `propext`, `Classical.choice`, `Quot.sound` or fewer; no `sorry`, `admit`, `axiom` or `native_decide` in the file. The build root (`lake build`, 8952 jobs) still builds; it imports `ConeDynamics` by another agent's uncommitted edit of 2026-11-09 and none of the other four.

Lean 4.34.0, the existing `.lake` cache, no downloads. Repository at `5b95917` plus uncommitted work.

## What it establishes

Sorted in `research/proposals/standing-2026-11-10/FOLD-IN.md`; the plain summary is `TOMORROW.md` in the same folder.

## What it does not establish

- Nothing about any real system.
- Nothing is adopted into the theory. By W-073 these are "proved under their stated assumptions, but not adopted".
- `CandidateLawFacts` covers the candidate law's one-moment step without noise, the clock, calendar relaxation, longer links or the perception term.
- `LevelMotionFacts` and `ConeDynamics` use a private `Cell` structure, not Obelisk's `Place`; the exit results need a positive rate constant, and the candidate law's default is 0.
- Which move a cell makes, and whether L3 must be read from a drawn volume, are Will's and are not decided.

## Reviews

- First review (three modules, first versions): `research/proposals/standing-2026-11-10/readers/R5-review-new-lean.md`, pass with changes, seven wording findings, all since applied by the provers.
- Second review (three revised modules and `MoveKinds`): `review.md` in this folder. Pass with changes, nothing blocking, seven wording findings and eight notes. The provers applied all of them after the review; three were met by stronger theorems rather than wording (the exchange cut-off tied to the firing margin; the neighbours in the "can raise" results proved to be cells; a turn-away witness with two distinct cells). The table above is the state after those edits, rebuilt by the head. The post-review edits have not themselves been reviewed. *Dated note, 2026-11-13 (agent-written; head session `b7231f99`, tracker #211, recheck of `review.md`):* Rechecked 2026-11-13 (tracker #211): the review's new RECHECK section has 0 open.

**Correction 2026-11-11 (agent-written, seal, tracker #140).** Neither review above covers `Obelisk/ConeDynamics.lean`: R5 says it did not read the whole file, and `review.md` lists it under "Not checked" beyond its use by the other modules. The table above lists it with the reviewed modules, and commit `63f6847`'s message says of the five modules "Two independent reviews: pass with changes, applied."; for ConeDynamics that review claim is not backed. The first independent review of ConeDynamics is `records/runs/20261111-seal/CONEDYNAMICS-REVIEW.md` (2026-11-11, pass with changes, 9 findings). The table row (1038 lines, `18d7ce97…`) is also pre-note: the file has since changed in comments only.

## Also done under the same order

- Claims-register locator repair: four rows re-pointed, record at `research/proposals/standing-2026-11-10/REGISTER-REPAIR.md`.

## How to reproduce

From `theory/proofs/lean`: `lake build Obelisk.<Module>` then `lake env lean check/<Module>Axioms.lean`, for each module in the table. These four new modules are not in `theory/proofs/reproduce.sh`.

## Not run

- `lake exe cache get` and a cold build.
- The other axiom reports in `reproduce.sh`.
- The dossier's Python tests.
