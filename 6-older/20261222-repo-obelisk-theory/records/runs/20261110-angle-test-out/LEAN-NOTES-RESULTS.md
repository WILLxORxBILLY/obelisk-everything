# Lean notes for TC-036: results

Agent-written, 2026-11-10, by an `alpha-trion` subagent of the Claude Code session `62d1a55c`. No tracker issue: the brief says the owner's rules for this line of work do not use the tracker. Nothing was committed. Every sentence here is the agent's except where Will's words are quoted, and those are quoted from `theory/APPROVALS.jsonl` (W-091) and `research/history/decisions.jsonl`.

## Findings first

1. **Comments only.** 35 files under `theory/proofs/lean/Obelisk/` changed, in 97 hunks. Every hunk lies inside a comment or docstring, and the code with comments removed is the same token sequence in all 35 (`lean-notes/check-vs-snapshot.txt`). `Obelisk.lean` (the build root) and every file outside `theory/proofs/lean/Obelisk/` are untouched by this pass. No proof, statement, definition body, name or import changed.
2. **Notes.** 33 modules now carry a dated, agent-written note in their header: 20 in the build root and 13 outside it. Each note says that the angle test from A left the theory on 2026-11-10 (W-091, TC-036), that the module's results stand as mathematics and as history, not as theory, and which of its declarations rest on the angle test and which do not. Modules that do not rest on it got no note.
3. **Builds.** `lake build Obelisk` succeeded (8952 jobs). `lake build` of the 15 edited out-of-root modules by name succeeded (8963 jobs). Warnings are the known linter and deprecation warnings in `Interior`, `CircleSegment` and `Cells`, and no new kinds appeared. There is no `sorry` in the log.
4. **Axioms unchanged.** The reports under `check/` for the 15 edited out-of-root modules are byte-identical before and after the edits. Every line names only `propext`, `Classical.choice` and `Quot.sound` (or a subset of them), or no axioms at all. No report names `sorryAx`.
5. **Two older rulings may be stale (for the lead, not decided here).** `CellRules.lean` records Will's earlier ruling that "motion along a ray from A is measured change" (R6), in its header and in the docstring of `residuals_oppose_needs_mixed_cell'`. That gives distance from A a meaning, while his word of 2026-11-10 says not to say that measures from A mean anything. I added a dated clause next to both places and changed nothing else. Whether his newer word retires R6 is his to say. Separately, `ConeField`'s only generator with a name, `pairGen`, rests on the angle test. The general `kernelGen` does not.

## What the notes say, by picture

Before, a module like `Interior` or `ContentLink` read as current theory: draw arrows from A to two places, and if they are more than a right angle apart the places "oppose". The cone's inside that no cell opposes was "accounted". After, the same files say at the top that this test was taken out of the theory on 2026-11-10, in Will's words: "the angle test from A has no meaning. it does not belong in the theory." Every theorem is still there and still proved. The surviving shape is unchanged because nothing about the cone, its surface, the cells or departure was touched. Only the status of the arrows-from-A results changed: theorems about a construction, no longer theory.

## The note's common text

Each note opens with the same paragraph, followed by module-specific text:

> **Note, 2026-11-10 (agent-written; Claude Code session 62d1a55c; TC-036, W-091).** The angle test from A (the pairing measured from A, `Interior.pair` on `Interior.fromA`; "opposes", `Interior.Opp`; the dual interior, `Interior.exprInterior` and `Interior.dual`; and what is built on them) left the theory on 2026-11-10. Will: "the angle test from A has no meaning. it does not belong in the theory." (W-091; `theory/changes/TC-036-angle-test-from-a-out.md`). The results in this file stand as mathematics and as history, not as theory; this note changes no statement, definition or proof.

Next come *Rest on the angle test:* … and *Do not rest on it:* … (named declarations, or families of them). Then any module-specific remark: the sector-drawing remark (`Sec` is built on `Cdir`), the `Drawing.region` remark, or a pointer to a stale "Approved text used" paragraph. Then, where the module uses them, a sentence that the measures along lines from A it uses are kept as quantities only, with no meaning and no constraint (ledger `dec-20261110-measures-from-a-kept-no-meaning`). Last: "Where text below calls any of this ruled, approved, adopted, core or theory, it records the status before 2026-11-10."

## Per module

"Rests" counts declarations whose statement (or, for a definition, its body) names something on the angle test, transitively. "Proof only" counts declarations that use it only inside a proof. These come from a static scan of the source with comments removed (agent's script, method below). They are not compiled facts and may be off by a few. They agree with `DOWNSTREAM.md` §2 except where noted.

| module | root? | rests | proof only | free | header note at | docstring clauses | other comment edits |
|---|---|---|---|---|---|---|---|
| `Interior` | root | 114 | 0 | 123 | line 6 | 38 | 2 |
| `Consequences` | root | 3 | 0 | 7 | line 6 | 0 | 1 |
| `CircleSegment` | root | 5 | 0 | 30 | line 6 | 0 | 0 |
| `Lipschitz` | root | 7 | 0 | 30 | line 6 | 0 | 0 |
| `Aperture` | root | 2 | 0 | 3 | line 6 | 0 | 0 |
| `RelDeparture` | root | 2 | 0 | 3 | line 6 | 0 | 0 |
| `RelDepartureRecovery` | root | 4 | 0 | 0 | line 6 | 0 | 0 |
| `FiniteSandwich` | root | 3 | 0 | 0 | line 6 | 0 | 0 |
| `Arrangement` | root | 20 | 0 | 8 | line 6 | 1 | 0 |
| `DiminishingReturns` | root | 29 | 0 | 2 | line 6 | 0 | 0 |
| `Boundary` | root | 6 | 0 | 7 | line 6 | 0 | 0 |
| `Cells` | root | 32 | 1 | 60 | line 8 | 3 | 0 |
| `CellRules` | root | 76 | 0 | 79 | line 6 | 0 | 2 |
| `WeekFacts` | root | 17 | 0 | 45 | line 6 | 7 | 0 |
| `NeverRaisesInstances` | root | 15 | 0 | 99 | line 6 | 0 | 0 |
| `Heredity` | root | 11 | 0 | 25 | line 6 | 0 | 0 |
| `CellAdmissibility` | root | 11 | 0 | 59 | line 6 | 0 | 0 |
| `Wedges` | root | 10 | 0 | 49 | line 7 | 0 | 0 |
| `Attraction` | root | 11 | 1 | 54 | line 6 | 0 | 0 |
| `ConeDynamics` | root | 1 | 0 | 96 | line 9 | 1 | 0 |
| `InsideToOutside` | out | 63 | 0 | 14 | line 6 | 1 | 1 |
| `ContentLink` | out | 75 | 0 | 23 | line 6 | 2 | 1 |
| `FactSaturation` | out | 40 | 0 | 14 | line 6 | 0 | 0 |
| `FixedCells` | out | 16 | 0 | 72 | line 10 | 0 | 0 |
| `ConeField` | out | 27 | 1 | 82 | line 6 | 1 | 0 |
| `MoveKinds` | out | 32 | 1 | 157 | line 7 | 0 | 0 |
| `LevelMotionFacts` | out | 10 | 1 | 73 | line 12 | 0 | 0 |
| `WedgeLorentz` | out | 1 | 0 | 71 | line 6 | 0 | 0 |
| `Expressionspace` | out | 8 | 0 | 57 | line 6 | 0 | 0 |
| `SlideLaw` | out | 18 | 0 | 41 | line 8 | 0 | 0 |
| `GatedSlide` | out | 6 | 0 | 39 | line 7 | 0 | 0 |
| `VersionCandidates` | out | 8 | 1 | 98 | line 7 | 0 | 0 |
| `VersionReadings2` | out | 5 | 0 | 90 | line 6 | 0 | 0 |

What each note names (the full lists are in the notes themselves):

- **`Interior`.** Rests: the definitions `pair`, `dual`, `fromA`, `Opp`, `Excludes`, `dualIn`, `exprInterior`, `irv`, `iotaE`, `IRV`, `iota`, `carvedCore`, `CdirFun`, `Cdir`; the duality and self-duality of the round cones; the core W1 to W11; and the interior sides of W12 to W17. Free: `roundCone` as a set, placements and events, `towardA`, `mirror`, the drawing machinery and gap results (including `two_routes`, `growth_routes`, `two_routes_window`), and the gap parts of the models. Every tainted docstring carrying a W1 to W17 label got the clause "No longer theory (W-091, 2026-11-10): it rests on the angle test from A." (37 docstrings), and so did `pair_rayDom` ("The core inequality"). The "Status by part" line and the "under the ruled pairing" section header now say the status is as ruled on 2026-10-12 and no longer theory for the angle test.
- **`Consequences`.** Rests: E7d (`dual_roundCone_slope`, `roundCone_one_selfDual`, `selfDual_only_slope_one`). Free: E7a, E7c and `cone_iff_roundCone_one`. `DOWNSTREAM.md` counted the last as resting on it; its statement is the cone as `roundCone 1`, with no pairing. The "ruled pairing" phrase got a dated clause.
- **`CircleSegment`, `Lipschitz`, `Aperture`, `RelDeparture`, `RelDepartureRecovery`, `FiniteSandwich`, `Arrangement`, `DiminishingReturns`, `Boundary`.** Rests: everything stated with `exprInterior`, the carved region, `irv`, `iotaE` or `F`. Free: the analytic geometry (`segA`, `baseCap`, `coneOver`, `aOf`, `G` and its calculus, `G_tendsto_half`, the witness places). The circle-segment expression as a function of `segA` stands without the pairing. Only its reading as an interior share rests on it. `Arrangement`'s `iotaE_single_pos` ("(W6)") got the clause.
- **`Cells`.** Rests: tilt dominance under the pairing, the interior residual and share on cells, the certificates, the interior sides of the links, and the interior parts of the witnesses. Free: `Cells`, `TiltDom` and `TiltDominated` (comparisons of tilt, no pairing), `tanTilt`, the bookkeeping, and the gap and hull facts. Clauses on `pair_tiltDom`, `irv_certificate` and `irv_le_of_tiltDominated`.
- **`CellRules`.** Rests: everything on `Cdir`, the sector drawing `Sec` and what is built on it, `ADom` and the turn bookkeeping, and the mixed move. Free: union rules and heredity, `distA`, the shadow spaces, the ice-cream slice and the hull brackets. Two dated clauses on R6 (finding 5).
- **`WeekFacts`, `NeverRaisesInstances`, `Heredity`, `CellAdmissibility`, `Wedges`, `Attraction`.** Rest on the angle test mainly through `Sec`. `WeekFacts` also has §5's comparison of the two pairings, and its seven "adopted pairing" docstrings got dated clauses. `Attraction` also has two pairing lemmas and the `Cdir` symmetries. `NeverRaisesInstances` also has `pair_shift` and `continuous_pair_fromA`. In each, every tent and sweep result is free.
- **`ConeDynamics`.** Rests: one statement, `Cell.interiorShare_eq_iotaE`, which got the clause. `interiorShare_trig` is a trigonometric identity and is free.
- **`InsideToOutside`, `ContentLink`, `FactSaturation`.** Their main results rest on it (the duals of the facts, `halfDual`, `resultant`, `field`, `contentDual`, the admission results). Each "Approved text used, unchanged" paragraph now says it was approved when written and is no longer theory. Clauses on `factDual_tiltDom` ("§2a's tilt dominance … of the approved text"), `halfDual` and `field`.
- **`FixedCells`.** 16 results rest on it, all through `iotaE`, `InsideToOutside` or `ContentLink`. The structure, the bookkeeping and the "cannot hold" results for the slide, gate, projection and aim are free.
- **`ConeField`.** Rests: `pairKernel`, `pairGen` and the 25 results built on them (`backAction_witness` uses it in its proof only). `kernelGen`, `shapeField`, the innards, occupancy and the coordinate translation are free. Clause on `pairKernel`.
- **`MoveKinds`, `LevelMotionFacts`.** Rest: the lone interior share and the sector results. Free: the moves, `relDep`, `tanTilt`, `distA`, `halfWidth`, and every tent and sweep result.
- **`WedgeLorentz`.** Rests: one statement, `lform_eq_neg_lpair`, which uses `fromA`. `WeekFacts.lpair`'s definition does not use the pairing; `DOWNSTREAM.md` counted it as resting on it.
- **`Expressionspace`, `SlideLaw`, `GatedSlide`, `VersionCandidates`, `VersionReadings2`.** These rest on it only through the sector drawing: `Sec` directly, or `SlideLaw.Drawing.region`, whose `sector` case is `Sec`. Results quantified over a `Drawing` include an instance on the angle test, and their tent and sweep instances do not. In `Expressionspace` the sector conjuncts of `mvSlide_inWall_neverRaises` and `mvToward_inWall_neverRaises` rest on it.

**Not affected, no note** (checked by the same scan): in the root, `Core`, `StateLaw`, `Geometry`, `Residual`, `Model`, `Coverage` and `ReachInSweep` (which imports it but uses none of it). Outside the root: `OutsideComplexity`, `CylinderModel`, `PersuasionCoupling`, `SignalNoise`, `InsideInfluence`, `StaleFactspace`, `DepartureMeasures`, `CandidateLawFacts`, and `RightAngleLaw` (new today and not in `DOWNSTREAM.md`; nothing in it rests on the angle test). Totals: 20 of 27 root modules and 13 of 22 out-of-root modules, the same as `DOWNSTREAM.md` plus `RightAngleLaw`.

## Measures along lines from A

Will's word (ledger `dec-20261110-measures-from-a-kept-no-meaning`): "what are the measures? are they just measures? nothing binding? idk, leave them in the repo? just don't say that they mean anything or that they impose any constraints?"

No measure was deleted or renamed. The definitions' own docstrings (`distA` "Euclidean distance from A", `tanTilt`, `halfWidth`, `depthA`, `sep`, `relDep`, `relDepCone`, `relDepRoom`) already describe quantities and were left alone. The header note of each affected module that uses one of them carries the quantities-only sentence. Where a comment gave a measure a meaning, I made these edits:

- `CellRules` header and `residuals_oppose_needs_mixed_cell'`: dated clauses on R6, "motion along a ray from A is measured change" (finding 5).
- `DepartureMeasures` (no angle-test note): a dated paragraph under "What is the agent's" quoting his word and saying neither number is said to measure how departed a cell is. One agent sentence was reworded from "ranks the **higher** cell more departed" to "gives the **higher** cell the larger number". The title, which quotes his question "relatively departed", is unchanged.
- `InsideInfluence` (no angle-test note): the docstring of the three candidate potentials now says that as numbers they carry no meaning and impose no constraint, and that "potential" names only the role this candidate encoding tests.

## Comment-only check

The script is `lean-notes/comment_only_check.py` (with `lean-notes/strip.py`). It strips Lean comments and docstrings, keeping nested `/- -/`, `--` lines and string literals, and line structure. For each changed file it checks two things: (1) every line removed and every line added, in every hunk of a line diff, lies wholly inside a comment or is blank; (2) the code with comments removed is the identical token sequence. Its output:

- Against a snapshot of all 49 module files taken just before this pass (`lean-notes/check-vs-snapshot.txt`): `files changed: 35; hunks: 97; failing files: 0`.
- Against `HEAD` (`ce12dcf`) for the 24 tracked module files (`lean-notes/check-vs-HEAD.txt`): `files changed: 24; hunks: 85; failing files: 0`. This includes the earlier comment-only edits to `Geometry`, `Cells`, `MoveKinds` and `CellAdmissibility` made by others before this pass.
- Negative control: renaming one lemma in a scratch copy of `RelDeparture.lean` gives `hunk-check FAIL … code-tokens DIFFER`, exit 1.

`git diff --quiet -- theory/proofs/lean/Obelisk.lean` holds.

## Build record

- Host macOS arm64. Toolchain `leanprover/lean4:v4.34.0` (Lean 4.34.0, commit `293d5d0c0c3f3dded4688b3ccd6a33939ac5102b`; Lake 5.0.0-src+293d5d0), elan in `~/.elan/bin`. Nothing was installed or downloaded, and `lake exe cache get` was not run.
- Checkout: the main checkout, `HEAD` `ce12dcf`, with uncommitted changes (other agents' carrier edits under `theory/`, and the untracked out-of-root modules).
- Commands, from `theory/proofs/lean`:
  - `lake build Obelisk`: `Build completed successfully (8952 jobs).` (01:13:28Z to 01:19:54Z, 2026-11-11 UTC).
  - `lake build Obelisk.InsideToOutside Obelisk.ContentLink Obelisk.FactSaturation Obelisk.FixedCells Obelisk.ConeField Obelisk.MoveKinds Obelisk.LevelMotionFacts Obelisk.WedgeLorentz Obelisk.Expressionspace Obelisk.SlideLaw Obelisk.GatedSlide Obelisk.VersionCandidates Obelisk.VersionReadings2 Obelisk.DepartureMeasures Obelisk.InsideInfluence`: `Build completed successfully (8963 jobs).` (to 01:25:12Z).
- Warnings: 43 distinct, each printed twice (built, then replayed), in `Interior` (29), `Cells` (9) and `CircleSegment` (5). They are deprecated Mathlib names (33), unused variables (4), `simpa`/`simp` style (2), "used X where X would suffice" (3) and one no-op tactic. No errors. No `sorry` in the log.
- Axiom reports: `lake env lean check/<M>Axioms.lean` for the 15 edited out-of-root modules, run once on the object files present before the rebuild and once after it. All 15 are byte-identical before and after. In total: 1408 lines name `[propext, Classical.choice, Quot.sound]`, 4 `[propext, Quot.sound]`, 9 `[propext]`, 74 "does not depend on any axioms". The remaining two lines are `VersionReadings2`'s own summary: "axioms used (union): [Quot.sound, Classical.choice, propext]" and "constants with an axiom outside the standard three: []". None names `sorryAx`. The root modules' `check/` reports were not rerun. The root build compiles them, and their code is unchanged token for token.
- Log: `lean-notes/build.log`, SHA-256 `e5bab9fe646a51a0d282b9dfdc2e2d787ddcdabf151ebf32965d1ffbf36840ed`. File hashes before and after: `lean-notes/snapshot-before.sha256`, `lean-notes/after.sha256`.

## Assumptions and what this does not establish

- Which declarations "rest on" the angle test is a static reading. A declaration counts if its statement, or a definition's body, names `Interior.pair`, `fromA`, `Opp`, `dual`, `dualIn`, `exprInterior`, `irv`, `iotaE`, `IRV`, `iota`, `Cdir`, `CdirFun`, `carvedCore` or `Excludes`, or names something that does, transitively. Short-name collisions were removed by hand (a local `F`, `ext'`). The lists in the notes are this reading, not a kernel dependency analysis, and may be off by a few.
- The notes take no theory decision. They record W-091 and the measures word as the lead's brief gives them, and say nothing about the items TC-036 lists for Will's word: the 45° sides, the one-unit sentence, the cone's inside as a solid. The `Interior` header's "Formerly ADDED, now RULED by G33: the common unit for height and distance from the axis" is left as it was. That unit sentence is one of the items listed for his word.
- A passing build shows only that the unchanged theorems still compile with the new comments. It adopts nothing and ratifies nothing.
- The carriers under `theory/` (`RULES.md` §E, `LEAN.md` §7, `CLAIM-MAP`) were not touched. Another agent owns them.

## How to check

From the repository root:

```sh
git diff --quiet -- theory/proofs/lean/Obelisk.lean && echo root-untouched
mkdir -p /tmp/head && for f in $(git ls-files 'theory/proofs/lean/Obelisk/*.lean'); do git show HEAD:$f > /tmp/head/$(basename $f); done
python3 records/runs/20261110-angle-test-out/lean-notes/comment_only_check.py /tmp/head theory/proofs/lean/Obelisk $(cd /tmp/head && ls)
cd theory/proofs/lean && lake build Obelisk && lake build Obelisk.ContentLink Obelisk.InsideToOutside   # and the others above
lake env lean check/ContentLinkAxioms.lean                                                              # and the others above
```

The untracked modules have no `HEAD` version. For them the snapshot check above is the record, and their hashes before the pass are in `lean-notes/snapshot-before.sha256`.
