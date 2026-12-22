# Review: `Obelisk/ConeDynamics.lean` (tracker #140, MUST-DO item 19)

Reviewer: Starscream (independent; not the owner, not the 2026-11-09 author). 2026-11-11.

**Version reviewed.** `theory/proofs/lean/Obelisk/ConeDynamics.lean`, git blob
`bdcf8751daa18a5320a52ed694cf0d3663438641`, as committed at `6dc5ee2` (branch
`claude/session-62d1a55c-20261111`); the working tree is identical (`git hash-object` gives the same
blob). Axiom report `check/ConeDynamicsAxioms.lean` blob `b9ed2c95…`; root `Obelisk.lean` blob
`56accb57…`, both clean against `6dc5ee2`. The file entered git at `63f6847` (2026-11-10); the only
later change (`6dc5ee2`) is the comment-only W-091 header note and one docstring line (checked by
diff; the angle-test run's `check-vs-HEAD.txt` also records "code-tokens identical"). It was never on
`eval/cone-dynamics`, which holds only the Markdown/Python dossier. The import into the root is
`ce12dcf`, which is already on `main`.

**Verdict: pass with changes (9 findings).** As Lean, the module is sound on the record: no `sorry`,
`admit`, `axiom` or `native_decide` (grep); the axiom report prints all 70 theorems and lemmas (my
diff of names: every one covered); the seal session's rebuild (`MISSED.md` §6) and the 2026-11-10
build log (`angle-test-out/lean-notes/build.log`, "Built Obelisk.ConeDynamics", root 8952 jobs) say
it builds with the three standard axioms. I did not rebuild (brief). The changes needed are about
what the module says and where it sits, not its proofs: most of its content is the candidate law's
own encoding, a good part of it is true by construction, and much of it rests on bases that have
since been withdrawn or archived, which its header does not say.

## Findings, by severity

**F1 (high). The review recorded for this module does not exist.** Commit `63f6847` says of "five
Lean modules", ConeDynamics among them: "Two independent reviews: pass with changes, applied." The
fold-in review (`records/runs/20261110-fold-in/review.md`) covers four modules (WedgeLorentz,
LevelMotionFacts, CandidateLawFacts, MoveKinds) and says under "Not checked": "`ConeDynamics.lean`
beyond its use here (`Cell`, `move`, `applyRates`, `witnessCell`)". Reader R5 likewise: "I did not
read the whole file … It is not under this brief." (Correction to the brief: it is `63f6847`, not
`ce12dcf`, that carries the review claim; `ce12dcf` says only that being compiled adopts nothing.)
This review is the first.

**F2 (high). The header's W-091 note reads as a clean bill for 96 declarations, and it is not.** It
lists everything except `interiorShare_eq_iotaE` as "*Do not rest on it*". That is true for the
angle test only. The module carries no note for W-085/W-086 (the tent and envelope measure
archived), W-090 (a cell is a fixed place), W-089 (W-016 withdrawn) or the height range, although
`LEAN.md` already lists ConeDynamics among the archived-drawing modules and MUST-DO item 17 names it.
A reader of the header alone would take the motion, quiescence and configuration results as
standing. Per the table below, 15 of the 70 theorems rest on moving cells, one on the angle test and one on the tent.

**F3 (high). `Cell` admits points the theory excludes, and excludes points the theory now allows.**
- `depth_nonneg : 0 ≤ depth` admits `depth = 0`, an off-axis cell level with A (height 1). The
  current position says "The cell domain is height < 1" (W-020). Adversarial input:
  `{depth := 0, lean := 1, theta := 0}` type-checks as a `Cell`. (`toPlace` needs `0 < depth`, so
  the author knew; the structure does not enforce it.)
- No upper bound on `depth`: height `1 − depth` may be any negative number. The theory's height is
  "a true scale from 0 (material end) to 1 (A)" [S49] and the state space "stays between base and
  apex levels" [S50]. The header says so openly ("may leave the slab"), but every motion result is
  stated over this enlarged domain, and `Cell.move` actually drives cells there (the spec's own
  example: h = 0.5, d = 0.25 to h ≈ −0.51).
- `outside : depth < lean` forbids cells on or inside the cone. W-016 ("nothing can be placed
  inside the cone") was withdrawn by W-089 as a placeholder; the type still encodes it.

**F4 (medium). Several headline results are true by construction, and their docstrings read as
findings.**
- `applyRates_gap_pos` ("the discrete positive-gap barrier … the cell never reaches the cone's
  surface"): every `Cell` has `gap > 0` from the field `outside` (`Cell.gap_pos`), so this holds for
  any function returning a `Cell`. The barrier is in the type, not derived from the law. (The exact
  formula `applyRates_gap` is a genuine, if immediate, consequence.)
- `Field.quiet_cell` (C-036/C3D4 quiescence): `quietStep` is defined with `cell := s.cell`. The
  substantive step of the spec (no lit cell and nothing waiting ⇒ U_t = 0 ⇒ no moment ticks) is not
  in Lean. `quiet_halfWidth` and `quiet_links` follow by rewriting.
- `move_swap_poles` (C3D6, "stance is orthogonal to place"): `uM + uK = uK + uM`, closed by `ring`.
  The spec's C3D6 is about whole episodes with poles' histories exchanged at κ_E = 0; that is not
  this theorem.
- `Cell.setpoint_on_generatrix`: proves `(2D + d)/2 = (D + ρ)/2`. No point `s*` is defined; "both
  coordinates of `s*` are …, so `s*` lies on the cone's generatrix" is in the docstring only. (I
  checked by hand that the claim is true: in the radial plane, s* = ((D+ρ)/2, (D+ρ)/2) has equal
  depth and radius.)
- `not_markov_on_configuration`: `MomentState` makes the rate a free field beside the cell, so two
  states with one cell and two rates step apart. It is true only for η > 0 (it uses η = 1); at the
  spec's default η_g = 0 the configuration process is constant and so trivially a function of the
  configuration. The docstring does not say η > 0 is needed.
- Also definitional: `configuration_determined` (`rfl`), `move_theta`, `applyRates_theta`,
  `azimuth_invariant` (the move is defined to keep θ), `cell_azimuth_wind_zero` (winding of a
  constant list), `conductance_eq_zero_of_unpersuadable`, `uptake_eq_zero_of_unpersuadable`,
  `tentGap_adds` (a restatement of `unionGap_union`), `halfWidth_zero_of_not_outside`,
  `gap_mul_sqrt_two`, `separationSq_coordinates`.
Standing check (D2): the motion section's conclusions (gap stays positive, setpoint deepens,
half-width narrows, links only close) follow from the update equation g ↦ g·exp(−ηr) at fixed σ
alone; they are properties of the chosen law, not evidence for it.

**F5 (medium). "Linked" gives `halfWidth` a meaning the 2026-11-10 direction withholds.** The header
quotes the ledger row `dec-20261110-measures-from-a-kept-no-meaning` (measures along lines from A
"are kept as quantities only: no meaning and no constraint is attached"), yet `linked := ¬ WedgesApart`
makes the half-widths decide who exchanges with whom, and `links_only_close`, `quiet_links`,
`ring_linked_iff`, `c3d1_*`, `c3d2_five_each_side` are about that rule. `WedgesApart` itself was
built (`Wedges.lean`, tracker #66) as the package's grouping test for drawn regions, i.e. for the
envelope measure now archived (W-085/W-086). It is not the angle test of W-091 (it compares
horizontal azimuths, not the pairing from A), so the header's angle-test count is right; but the
exchange rule rests on a quantity declared meaningless and a test whose purpose was the archived
drawings. As fixed-point geometry the ring theorems stand.

**F6 (medium). The motion as a whole rests on moving cells (W-090).** `Cell.move` replaces a cell's
(depth, lean) at fixed θ: the cell's place changes. W-090: a cell is "a fixed place". Will's later
statement that this is a coordinate transformation (`dec-20261110-fixed-is-coordinate-transformation`)
and that coordinates "represent gradients of energy" might admit a re-reading of `move` as a change
of what a fixed place carries, but no such reading is written, and as stated `move` moves the cell.
Every theorem in "Level motion", `move_eq_of_product_zero`, `move_swap_poles`,
`not_markov_on_configuration` and `azimuth_invariant` is affected (table).

**F7 (low). W-050 is cited as the law's status, but W-090 has since overtaken its premise.** "W-050
keeps this law a hypothesis under test" is a fair agent paraphrase (W-050's binding is about "cells
move down the slope of the extra room" as a hypothesis; his verbatim is only "The second"). Since
W-090 a cell does not move at all, so "hypothesis under test" understates the status of the motion
section; it now rests on a withdrawn basis, not only an unadopted one.

**F8 (low). Records.** `check_proofs.py` fails on it (not in `AXIOM_REPORT_MODULES`, no inventory
entry; `check_proofs-before.txt` lines 1, 30, 81) although it is in the root; the fold-in
`RESULTS.md` row (1038 lines, hash `18d7ce97…`) is pre-note and stale (now 1060 lines, comment-only
difference). `Obelisk.lean`'s comment "It imports every module" is false for 25 modules.

**F9 (low). Attributions to Will, checked verbatim.** W-091's quote in the header matches
`APPROVALS.jsonl` exactly ("the angle test from A has no meaning. it does not belong in the
theory."). The "quantities only" sentence is attributed to "Will, 2026-11-10, ledger
`dec-20261110-measures-from-a-kept-no-meaning`"; the ledger's quote is a hedged question ("…idk,
leave them in the repo? just don't say that they mean anything or that they impose any
constraints?"), and the row says "Applied by the session as …". The header's wording is the
session's reading, stated as his; it should say "as the session applied his words". No other text
in the module is attributed to Will. C-007, C-011, C-035, C-036 are cited as labels only; all four
are "unapproved" conjectures in `CLAIMS.jsonl`, and the module does not call them approved.

## Theorem by theorem

Basis keys. **G**: static geometry of one point outside the cone in its radial plane (no motion);
stands as geometry on the theory's domain (0 < depth ≤ 1, outside the cone), though the `Cell` type
is wider (F3). **HW**: uses `halfWidth` as a quantity. **LINK**: `halfWidth`/`WedgesApart` used as
the exchange rule (F5). **AT**: angle test (W-091). **TENT**: tent/envelope gap (W-085, W-086).
**MOVE**: `Cell.move` / `applyRates`, cells change place and may go below height 0 (W-090, S49/S50).
**LAW**: the candidate law's non-place variables (fatigue, persuadability, conductance), unadopted
(W-050). **M**: pure mathematics, no Obelisk basis.
Status: **stands**; **ruled-out basis**; **by construction** (true from a definition or a structure
field; may also stand).

| Theorem / lemma | Basis | Status |
|---|---|---|
| `sqrt_two_pos`, `sqrt_two_ne_zero`, `exp_neg_mul_le_one`, `ratio_anti` | M | stands |
| `Cell.departure_pos`, `Cell.lean_pos`, `Cell.separationSq_nonneg`, `Cell.separation_sq`, `Cell.separation_pos`, `Cell.gap_pos` | G | stands; by construction (field `outside`) |
| `Cell.separationSq_departure`, `Cell.gap_mul_setpointDepth`, `Cell.point_norm` | G | stands |
| `Cell.separationSq_coordinates`, `Cell.gap_mul_sqrt_two` | G | stands; by construction |
| `Cell.four_area_eq_separationSq` | G | stands as algebra; "area" is a defined formula (hand-checked correct) |
| `Cell.setpoint_on_generatrix` | G | by construction; docstring claims more (F4) |
| `Cell.halfWidth_eq_arccos`, `Cell.halfWidth_eq_arccos_segA`, `Cell.halfWidth_eq_two_arctan` | G, HW | stands (quantity only) |
| `halfWidth_zero_of_not_outside` | HW | stands; by construction |
| `setpointDepth_anti` | M (docstring reads it as motion) | stands as maths |
| `interiorShare_trig` | M (name refers to the angle-test share) | stands as a trig identity |
| `Cell.toPlace_outside`, `Cell.toPlace_point` | G (needs 0 < D ≤ 1) | stands |
| `Cell.interiorShare_eq_iotaE` | AT | ruled-out basis (W-091) |
| `tentGap_adds` | TENT | ruled-out basis (W-085/W-086); by construction (restates `unionGap_union`) |
| `Cell.move_theta` | MOVE | ruled-out basis; by construction |
| `Cell.move_gap` | MOVE | ruled-out basis; by construction |
| `Cell.move_separation`, `Cell.move_eq_of_rate_zero`, `Cell.angle_preserved` | MOVE | ruled-out basis (genuine identities of the update map) |
| `Cell.halfWidth_le_of_move` | MOVE, HW | ruled-out basis |
| `links_only_close` | MOVE, LINK | ruled-out basis |
| `Cell.setpointDepth_move_ge`, `applyRates_gap` | MOVE | ruled-out basis |
| `applyRates_gap_pos` | MOVE | ruled-out basis; by construction (F4) |
| `applyRates_theta`, `azimuth_invariant` | MOVE | ruled-out basis; by construction |
| `move_eq_of_product_zero` | MOVE, LAW | ruled-out basis |
| `move_swap_poles` | MOVE | ruled-out basis; by construction (F4) |
| `not_markov_on_configuration` | MOVE (needs η > 0) | ruled-out basis; by construction (F4) |
| `Field.quiet_succ` | LAW | stands as maths |
| `Field.quiet_cell`, `Field.quiet_halfWidth` | LAW, HW | by construction; consistent with fixed places |
| `Field.quiet_links` | LAW, LINK | by construction; "linked" carries F5 |
| `Field.quiet_fatigueM`, `Field.quiet_fatigueK`, `Field.quiet_persuadability` | LAW | stands as algebra of an unadopted law (no place change) |
| `conductance_eq_zero_of_unpersuadable`, `uptake_eq_zero_of_unpersuadable` | LAW | by construction |
| `forwardSteps_lt`, `forwardSteps_of_le`, `forwardSteps_of_gt`, `cycleSteps_two_mul_le`, `cycleSteps_eq_zero_iff`, `cos_cycle`, `cycleAngle_bounds`, `inner_dirVec`, `cos_dir_sub`, `angle_dirVec`, `angle_ring` | M | stands |
| `ringPt_halfWidth` | G, HW (fixed ring, in the slab) | stands |
| `ring_linked_iff`, `c3d1_nearest_neighbour`, `c3d1_lower_endpoint_no_link`, `c3d2_five_each_side` | LINK on fixed points | stands as geometry; the exchange meaning of "linked" does not (F5) |
| `configuration_determined` | — | by construction (`rfl`) |
| `pathWind_replicate`, `cell_azimuth_wind_zero` | M | stands; by construction (constant list) |

Count: 70 theorems and lemmas. Rest on a ruled-out basis: 17 (15 MOVE, 1 AT, 1 TENT). The cylinder
(W-092) is not used anywhere: `Cell` has no outer bound. The right-angle law is not encoded; as a
statement it is consistent with the static geometry here (the two arms from a cell, straight down
and straight across, both have length d, and s* is the midpoint of their two landing points, so
g = d/√2 is that triangle's altitude; my hand check, not a Lean result).

**What stands on the current model** (fixed places, expression changing, no cylinder, right-angle
law as a statement only): the static geometry of one place (separation, setpoint distance, setpoint
depth, the half-width identities, the bridge to `Place` for 0 < D ≤ 1), the ring results read as
geometry of fixed points, the cycle and angle lemmas, and the quiet-window algebra of fatigue and
persuadability as algebra of a law no one has adopted. None of it says anything about how
expression changes at a fixed place.

## Does anything in the root depend on it?

No. `grep` for `Obelisk.ConeDynamics` across `theory/proofs/`: imported by `Obelisk.lean` (the root
itself), by `LevelMotionFacts.lean` (outside the root) and by its axiom report; named in
`reproduce.sh`. No root module imports it; `ConeField.lean` mentions it in comments only. It imports
`Geometry`, `Interior`, `Wedges`, `CircleSegment`, all root modules. Nothing in `package/` or
`.github/` names it.

## Keep in, move out, or mark: what each would mean

- **Keep it in the root, unchanged.** Every root build compiles a module whose `Cell` moves, goes
  below height 0, admits a cell level with A, and contains a tent lemma and an angle-test lemma. The
  root then holds the one candidate law of motion while the 25 other candidate encodings, including
  `LevelMotionFacts` which is built on it, stay outside. Nothing else breaks; `check_proofs.py` still
  fails until it is listed.
- **Move it out of the root.** Delete one import line in `Obelisk.lean` and the two
  `reproduce.sh` steps, i.e. undo `ce12dcf`, which is on `main`, so this needs Will's word and a
  commit to `main`. Nothing in the root depends on it, so the root should still build (expected
  from the import graph; not built here). It would still build on its own, and through
  `LevelMotionFacts`. It would then match the policy `63f6847` stated for the same five modules
  ("None is imported by Obelisk.lean"), and the head's own hold of 2026-11-10 before "idk what the
  problem is here", which the head read as consent (`dec-20261110-conedynamics-build-root`; that
  reading is the head's).
- **Mark it (in or out).** Add header notes for W-085/W-086 (`tentGap_adds`), W-090 (the motion
  section), the domain (height < 0, depth 0, W-089), and the meaning given to `halfWidth` by
  `linked`; fix the docstrings in F4 and the attribution in F9; add it to `check_proofs.py` and the
  inventory. Marking is needed whichever of the first two is chosen.

Reviewer's pick (not a decision; the decision is Will's): move it out and mark it. The import came
from reading an ambiguous reply, the root needs nothing from it, and its sibling modules are all
outside.

## What I did not check

- I did not rebuild or run the axiom report (brief: another agent is building in this tree). Build
  and axiom status come from the records cited above. The `.olean` (03:14) is newer than the source
  (00:34).
- I did not re-derive the proofs tactic by tactic; I read each statement against its docstring and
  the spec (`DYNAMICS-SPECIFICATION.md` §0, §1, §3, §7 to §9), and spot-checked the algebra of the
  triangle area, the setpoint and `move_separation` by hand.
- I did not run `test_cone_3d_law.py` or compare C3D1/C3D2 numbers with the Python.
- W-092 is in the working tree's `APPROVALS.jsonl` but not in the committed one at `6dc5ee2`; I
  checked its wording only far enough to see that the module does not use a cylinder.
- I did not read `LevelMotionFacts` beyond its header; moving ConeDynamics out of the root does not
  affect it.

REVIEW #140: pass with changes, 9 findings

## Fixes applied

Agent-written, 2026-11-11, for the Claude Code session `62d1a55c` (tracker #140). Comments and
docstrings only in `theory/proofs/lean/Obelisk/ConeDynamics.lean`; no definition, theorem, proof or
import changed, and `Obelisk.lean`'s import list is unchanged. Whether to change the cell type, move
the module out of the root or keep it is Will's decision. Every new note is headed "Note 2026-11-11
(agent-written, seal, review of ConeDynamics #140)". Nothing committed; no tracker writes.

- **F1.** Dated correction in `records/runs/20261110-fold-in/RESULTS.md` (under "Reviews"): the review
  claim in `63f6847`'s message is not backed for ConeDynamics; this file is its first independent review.
- **F2.** Header note listing W-085/W-086/W-087, W-089, W-090, W-091 (already counted), W-092, W-093,
  saying the 96 "do not rest on it" declarations are about the angle test only, and giving this
  review's count (17 of 70 on a ruled-out basis) and what stands.
- **F3.** Note in the `Cell` docstring: depth 0 (height 1, level with A) admitted against W-020 (its
  verbatim is "In theory, sliding straight out would constitute another A altogether"; "height < 1"
  is its recorded scope, session wording, and the note says so); no lower bound on height; `outside`
  encodes W-016, withdrawn by W-089. The type is unchanged.
- **F4.** "True by construction" notes on `Cell.setpoint_on_generatrix`, `applyRates_gap_pos` (new
  docstring), `Field.quiet_cell`, `move_swap_poles`, `not_markov_on_configuration` (needs η > 0; spec
  default η = 0).
- **F5.** Note on `linked`: half-widths decide exchange although the ledger row
  `dec-20261110-measures-from-a-kept-no-meaning` gives measures from A no meaning; `WedgesApart` was
  built for the archived drawings; it is not the angle test.
- **F6/F7.** Note on `Cell.move`: it moves cells, against W-090; W-050's "hypothesis under test" is
  overtaken by W-090; no coordinate-transformation reading is written (his words quoted verbatim from
  `dec-20261110-fixed-is-coordinate-transformation`).
- **F8.** Already fixed under tracker #132 (`LEAN-RECORDS-RESULTS.md`): ConeDynamics is in
  `AXIOM_REPORT_MODULES` and the inventory; `Obelisk.lean`'s comment corrected. Not touched here.
- **F9.** The "quantities only" sentence now says it is the session's application of his words, and
  his words are quoted verbatim from `research/history/decisions.jsonl`.

**Verification (2026-11-11).**
- Comment-only: the HEAD blob and the working copy, with comments (nested `/- -/`, `--`) and string
  literals stripped and blank lines dropped, are identical (823 code lines each); the checker's own
  `strip_lean_comments` agrees after dropping blank lines. No added line starts with a declaration
  keyword; `declaration_counts` unchanged (`structure` 3, `def` 24, `lemma` 25, `theorem` 45), so the
  `claim-map.json` inventory entry was not regenerated.
- `lake build` (root, `theory/proofs/lean`): exit 0, 8952 jobs, "Built Obelisk.ConeDynamics".
- `lake env lean check/ConeDynamicsAxioms.lean`: exit 0; 70 prints; only `propext`,
  `Classical.choice`, `Quot.sound` (one, `forwardSteps_lt`, depends on no axioms); no `sorryAx`.
- `python3 .github/scripts/check_proofs.py`: exit 0. `make check`: exit 0.
  `node .github/scripts/check_research.mjs`: exit 0.
- `lake exe cache get` not run.

Also: dated notes in `records/runs/20261111-seal/PROVED-SUMMARY.md` where it said check_proofs fails
with 105 errors, four axiom reports are incomplete, `reproduce.sh` downloads, or ConeDynamics has no
review (facts from `LEAN-RECORDS-RESULTS.md` and this run).


## RECHECK, 2026-11-13 (starscream; tracker #211, workstream C2)

Agent-written 2026-11-13 by starscream, independent reviewer. I wrote none of the fixes. Read-only recheck against HEAD `b7a8733e` (branch `claude/head-b7231f99-20261113`). Files under `theory/`, and the formal statement and panel brief, were read with `git show b7a8733e:<path>`, because another agent (alpha-trion, workstream P2) is editing them now; the verdicts below hold for b7a8733e, not for that agent's later edits. No Lean was built or compiled: no Lean line was in question, and every fix rechecked here is prose or comment. Adopts nothing, approves nothing.

**What was reviewed.** `ConeDynamics.lean` blob `bdcf8751…` at `6dc5ee2` (tracker #140). The fixes are in the "Fixes applied" section above, committed at the seal (`de2e8b1a`).

| Finding | State | Evidence at b7a8733e |
|---|---|---|
| F1. The recorded review does not exist | closed | `records/runs/20261110-fold-in/RESULTS.md` line 40 has a dated correction naming this file as the first independent review. |
| F2. W-091 note reads as a clean bill | closed | Header note (line 52): "17 of the 70 theorems and lemmas rest on a ruled-out basis". It lists W-085 to W-087, W-089, W-090, W-092 and W-093. |
| F3. `Cell` domain | closed | `Cell` docstring note (lines 80–81, "does not match the theory's cell domain, in three ways"). The type is unchanged, which is Will's to change. |
| F4. True by construction | closed | Notes on `Cell.setpoint_on_generatrix` (line 189), `applyRates_gap_pos` (line 583), `Field.quiet_cell`, `move_swap_poles` and `not_markov_on_configuration` ("η > 0"). |
| F5. "Linked" gives half-width a meaning | closed | Note on `linked` (around line 533): "archived by W-085/W-086. It is not the angle test of W-091". |
| F6, F7. Moving cells; W-050 overtaken | closed | Note on `Cell.move`, with W-090 and W-050. |
| F8. Records | **partly closed** (low) | Closed: `check_proofs.py` lists ConeDynamics, and the "It imports every module" comment in `Obelisk.lean` has a dated correction. Not closed: the fold-in `RESULTS.md` table row still reads "`Obelisk/ConeDynamics.lean` | 1038 | 70 | 70 | `18d7ce97087e5bbf…`", while the file is 1142 lines at b7a8733e after the comment-only notes. Fix: a dated note under that table in `records/runs/20261110-fold-in/RESULTS.md`: "line counts and hashes are those of 2026-11-10; the modules have since gained comment-only notes (ConeDynamics: 1142 lines at b7a8733e)". |
| F9. "quantities only" attribution | closed | It now says "the session's application of his words" (2 hits), with his words quoted verbatim. |

RECHECK: 1 open
