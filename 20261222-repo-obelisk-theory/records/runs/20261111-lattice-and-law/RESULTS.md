# Results: a lattice of fixed places, the law of change on it, and what the outside can learn (tracker #144, #145, #146)

Agent-written 2026-11-11 by the Claude Code session `e13cf057` (worker session; branch `claude/session-e13cf057-20261111`, cut from `main` at `ada0dae`). Nothing here is adopted. Nothing is committed. No theory text, carrier, approval or earlier Lean module was edited. Every Lean definition is an ADDED candidate encoding that adopts nothing. Independent review: `review.md` (starscream); its fixes are listed at the end.

## Findings first

1. **The three ways the field could change expression come apart, and each has a test.** Built on any finite set of linked fixed places (`DriftDiffusion.lean`):
   - (a) expression passes between neighbouring places and the field sets where it collects;
   - (b) expression passes between places and the field sets only how easily;
   - (c) nothing passes; each place rises or falls where it is.

   Under (a) and (b) the total is kept, for any rates (`total_flowStep`); under (c) it is not (`inPlace_total`). Under (a), on a connected set of places, every settled state has log-amounts that differ between two places by a strength times the field difference (`drift_settled_log_gradient`). Under (b) every settled state is even whatever the field (`ease_settled_even`). Under (c) the settled state is whatever level the field sets at each place, and no place affects another. If the field differs anywhere, nothing but the empty state is settled under both (a) and (b) (`drift_ease_settled_zero`).

2. **Will's sentence, "Wouldn't the field basically just determine the diffusion gradient?", holds under (a) and fails under (b).** This is the agent's reading of his sentence against the three candidates, not a ruling. It is close to circular for (a) and should be heard that way: reading (a) was built so that the field sets where expression collects, so "the profile `exp(strength × field)` is settled" is the construction. What is proved beyond the construction: every settled state has that gradient (uniqueness), and every run reaches it (finding 3). Precisely, what the field fixes is the gradient of the logarithm of the amount, up to the free strength; and at the settled state nothing passes on balance. Under (a) the field can be read back from the settled amounts up to a constant (`drift_field_from_settled`). Under (b) the settled gradient is zero for every field. Under (c) there is no gradient between places in any sense that involves passing.

3. **Every run gets to the settled state, whatever the start** (`DriftDiffusionConvergence.flowRun_tendsto`; on a lattice `collect_run_tendsto`, `pass_run_tendsto`). On a connected finite set of places with a step small enough that each place keeps a positive share of what it holds, every run under (a) converges to its total shared out in proportion to `exp(strength × field)`, and under (b) to its total shared out evenly. The start leaves no trace except its total. Proved at a geometric rate (the rate is not computed). These, with uniqueness and the non-increasing weighted mean square, are the standard facts about a finite chain with pairwise balance, formalised here: real proofs, not discoveries.

4. **A grid in (separation from the axis, height) is aligned with the 45° side by construction; a plain x, y, z grid is not.** In one upright plane through the axis, the places at separation i/N and height j/N: the grid places on the cone's surface are exactly those with i + j = N (`sliceGrid_onSurface_iff`), and those at separation 1 are those with i = N (`sliceGrid_atSepOne_iff`). In plain x, y, z at N = 16, 96 places sit exactly on the surface and 608 sit next to it at cut positions (`tests/t1_grid.out`; the comparison is uneven: two dimensions against three). A cone-aligned grid in all directions around the axis is not built. The slice grid is connected (`sliceGrid_connected`). Its extent, separation at most 1, is a choice for the worked example: it coincides with the region of the right-angle statement (a statement, not a ruling) and with where the cylinder's wall was; it is not an edge of the space, and the general structure has no such bound.

5. **Under plain addition, the shape's own field and the field of what sits inside pull opposite ways; an arithmetic witness shows what sits inside can then decide where expression collects.** Moving outward along a row, the shape's field (departure) rises and the fall-off field of a positive fact on the axis falls (`shape_and_axisFact_oppose`). On the two-place row at height 1/2 (the surface place and the place at separation 1) with one fact of weight w on the axis at height 1/2, the summed field is higher at the surface place exactly when w > 5/3 (`crossover`). So under (a) with a positive strength, more settles at the surface place when w > 5/3 and more at the outer place when w < 5/3 (`row_settles_at_surface`, `row_settles_at_outer`). The cone's shape is the same in both cases. The number 5/3 has no meaning of its own: the two fields are added with no common unit, scaling the shape's field by λ moves the threshold to 5λ/3, and a negative strength reverses the conclusion. This is a consequence of two earlier candidate choices (the fields add; one strength for both), each labelled as a hypothesis with this as its test. It is not a reading of expression against the surface and is given no name (L3 is held).

6. **What the outside can learn of the inside** (`FieldReadings.lean`, tests `tests/t3_field.out`):
   - An inside with no negative weights and one positive weight reads positive at every point, for any positive profile (`reading_pos`). It is never invisible.
   - With signed weights, any m places have a blind spot: more than m inside points always admit a weighting, not all zero, that reads zero at all m places (`exists_hidden`); such a weighting has weights of both signs (`hidden_has_both_signs`). This is counting: m places give at most m numbers.
   - Places that all lie in one upright plane through the axis (both sides of the axis) cannot tell an inside from its mirror image across that plane, for any field that depends only on separation (`mirror_reads_same`, `slice_cannot_tell_mirror`), and every candidate law then runs identically for both (`slice_same_collectRate`). So a lattice that is to tell an inside from its mirror image must have places not all in one upright plane through the axis. That is necessary; whether it is enough is open (numerical evidence only). The blind spot concerns positions: with positions known, one slice recovered the weights. `mirror_ne` shows a difference label by label only; a symmetric inside is the same as its mirror image.
   - Numerically (exact arithmetic): with the inside positions known, the readings at as many places as inside points determined the weights in every trial (rank 1, 2, 3, 5, 8 of 1, 2, 3, 5, 8; 12 inside points need 12 places). With positions unknown too, places in four directions pinned everything down locally (rank 4k for k = 1 to 4); one slice did not for k ≥ 2. The look-alike pair from the seal (two facts left and right of the axis against one double fact on the axis) is told apart at all 144 places tried. **Not proved in Lean**: the general statement that the readings determine the weights. It is open.

7. **What new work may rest on is now checked mechanically** (`check/RuledOutBasesAudit.lean`). It follows every declaration of the five new modules through types and proof terms to every earlier Obelisk declaration it uses, and fails unless each is on an explicit allowed list. `DriftDiffusion` and `DriftDiffusionConvergence` rest on no earlier Obelisk declaration at all. The other three rest on 43 to 45: the place and cone definitions, the right-angle predicate, the shape field, innards, generators, the fall-off kernel. None rests on the angle test from A, a drawn region, a moving cell, or the cylinder as a rule. One theorem is exempt and says why: `slide_closed_on_surface` is a statement about the old step map.

8. **A correction to the seal's agenda (item 11).** It said no finite set of places off the surface is closed under the old step for rates 0 < r ≤ 1. That is false at r = 1: the step then lands on the surface in one move, and a finite lattice that contains those landing places is carried into itself. The true statement, proved, is for 0 < r < 1 (`no_finite_lattice_closed`, `slide_closed_on_surface`). The consequence the agenda drew stands: a lattice version of the old moving-cell results is a new law, not a translation.

## The cheapest tests, run before the Lean (CLAUDE.md's first duty)

| Premise | Test | Result |
|---|---|---|
| A regular grid fits the region | `tests/t1_grid.py`, exact | Fits exactly in (separation, height); does not in x, y, z |
| The three readings settle differently | `tests/t2_readings.py`, five-place row | A consistency check of the simulation against the closed forms, not an independent test of a premise (it runs the same equations): (a) follows `exp(strength × field)` to 4 decimals, (b) even, (c) the field's own profile with the total changed. The expected outcomes were written in the seal's agenda beforehand |
| The outside can learn the inside from a fall-off field | `tests/t3_field.py`, exact rank | Weights: yes when places ≥ inside points. Positions too: locally yes with several directions; one slice cannot tell mirror images |

All synthetic. No data was used.

## True by construction (not findings)

- `Balanced.settled`, `drift_settled`: the rate of reading (a) was built to balance against `exp(strength × field)`; that this profile is settled is the construction. The content is uniqueness (`settled_unique`), the gradient statement for every settled state, and convergence.
- `inPlace_local`: reading (c) has no term linking places.
- `toFixedCells`, `ofFixedCells_toFixedCells_place`, `no_links_settled`: a lattice with no links is the earlier description of places.
- `exists_hidden`: counting, true for any kernel.
- `sliceGrid_obeysLaw`, `sliceGrid_onSurface_iff`, `sliceGrid_atSepOne_iff`: the grid was cut at separation 1 and laid with equal spacing against a 45° side.
- `easeRate_balanced`, `ease_even_settled`, `inPlaceStep_eq_self_iff`, `inPlace_total`, `sum_netFlow`, `total_flowStep`, `collect_profile_settled`: each restates how its law was written.
- `shape_surface_even`, `shape_surface_most`, `shape_surface_least`: immediate from the gradient statement and the shape field being departure.
- `mirror_reads_same` and what follows: a symmetry of the kernel and of the places.
- The crossover at 5/3: arithmetic for one sum at one scale.
- The limit in `flowRun_tendsto` has the shape of the profile because the law is assumed balanced against it.

## What was not done

- No general Lean proof that outside readings determine the inside weights (finding 6, open).
- No explicit rate of convergence.
- No ring grid (places in several directions around the axis) in Lean; only the slice grid and the general structure.
- AGENDA items 7 to 14 (two-part state inside the law, feedback, dormancy, nodes, translation, compatibility, line 15, triage) are untouched.
- `check --statements` and the claims register were not touched.
- The failure of the old step at rate exactly 1 (finding 8) is checked by hand, not in Lean.

## Checks (run after the review's fixes, 2026-11-11)

| Check | Result |
|---|---|
| `lake build Obelisk.FieldReadings` (builds all five) | exit 0, no warnings from the five files |
| `grep` for `sorry`, `admit`, `native_decide` in the five files | none |
| `lake env lean check/<M>Axioms.lean`, five reports, every declaration from an environment scan | exit 0 each; 325 declarations: 249 on `[propext, Classical.choice, Quot.sound]`, 14 on `[propext, Quot.sound]`, 54 on `[propext]`, 8 on none; no `sorryAx` (logs `tests/ax_*.log`). Three private match auxiliaries of `flowRun` cannot be named; `flowRun` and its equation lemmas are printed |
| `lake env lean check/RuledOutBasesAudit.lean` | exit 0 (output in finding 7) |
| `python3 .github/scripts/check_proofs.py` | PASS |
| `python3 -m unittest test_check_proofs` | 48 tests OK |
| `make check` | passes |
| `claims_register.py check --citations` | PASS, register unchanged |
| `node .github/scripts/check_research.mjs` | **FAIL, 10 link errors and 25 warnings (first written here as "35 link errors"; corrected 2026-11-11), none in a file this session touched.** The same result appears on a clean checkout of `ada0dae` (checked in a temporary worktree, removed). They are in `CURRENT.md`, `papers/README.md`, `records/runs/20261111-cell-pixel-expression/`, `research/` and `theory/current.md`, `theory/decisions.md`. The seal's handoff says this check passed; at the committed seal it does not. Not fixed here |

Not run: `theory/proofs/reproduce.sh` end to end (its new steps were run one by one, as above).

## Review (starscream, independent): pass with changes, 15 findings

`review.md`. It reviewed the working tree at the hashes it lists; the fixes below changed the files after that, so its verdict carries to the fixed files only through this list. Not rechecked by the reviewer.

- 1 (not committed): stands; committing is Will's word.
- 2 (axiom reports, reproduce.sh and claim-map entries missing; no Checks section): they were written while the review ran; the Checks section is above.
- 3, 4 (mirror result overstated; `mirror_ne` label by label): reworded in `FieldReadings` and here.
- 5 (Will's sentence under (a) close to circular): said so in both module headers, both docstrings and finding 2.
- 6 (5/3 depends on units): said so in `LatticeDynamics` and finding 5; reported as an arithmetic witness.
- 7 (the old wall returning as "edge"): `OnEdge` renamed `AtSepOne`, `sliceGrid_onEdge_iff` renamed `sliceGrid_atSepOne_iff`, `row_settles_at_edge` renamed `row_settles_at_outer`, "edge place" reworded; the grid's extent is stated as a choice.
- 8 (grid-fit claim, uneven comparison): reworded in `PlaceLattice` and finding 4.
- 9 (no Lean witness at rate 1): stated as checked by hand.
- 10 (`energy` clashes with his "gradients of energy"): renamed `weightedSq` throughout; the note on other rates with the same settled state added.
- 11 (true-by-construction lists): extended in each header and above.
- 12 (W-093 paraphrase; an agent sentence under "What is Will's"): fixed.
- 13 (audit limits): stated in the audit file.
- 14 (standard results; "strict needed" overstated): said so; wording fixed.
- 15 (`t2` is a consistency check): the table says so.

Renames changed declaration names, so the axiom reports and the claim-map inventory were regenerated and every check above was rerun after the fixes.

## No question goes to Will from this work (corrected 2026-11-11)

The session's report put the fork between the readings to Will as a question with the session's pick and two reply buttons. He rejected that (ledger `dec-20261111-law-of-dynamics-is-not-a-pick`; his words are there verbatim). The question is withdrawn. A law of dynamics is not settled by a pick between candidates, his or the session's. Nothing here chooses a law.

What the three readings are, stated plainly: three textbook first-order candidates on a toy lattice (a balanced passing law in two forms, and relaxation in place). None is derived from anything the theory fixes. All three only relax toward a settled state: none can carry a wave, none has a second-order term or a phase, and none says what is conserved or why. His own words on the subject include "waves of charge or expression" and "gradients of energy"; this candidate set cannot express either. The proofs stand as proofs about these candidates. They narrow nothing about which law the theory has.

## Files

| What | Where |
|---|---|
| The three readings on any finite set of linked places | `theory/proofs/lean/Obelisk/DriftDiffusion.lean` |
| Every run converges | `theory/proofs/lean/Obelisk/DriftDiffusionConvergence.lean`; `convergence-RESULTS.md` |
| Places with links; the slice grid | `theory/proofs/lean/Obelisk/PlaceLattice.lean` |
| The readings on a lattice with the cone's fields | `theory/proofs/lean/Obelisk/LatticeDynamics.lean` |
| What places can and cannot learn | `theory/proofs/lean/Obelisk/FieldReadings.lean` |
| Dependency check | `theory/proofs/lean/check/RuledOutBasesAudit.lean` |
| Axiom reports | `theory/proofs/lean/check/{DriftDiffusion,DriftDiffusionConvergence,PlaceLattice,LatticeDynamics,FieldReadings}Axioms.lean` |
| Tests | `tests/` |
| Review | `review.md` |
