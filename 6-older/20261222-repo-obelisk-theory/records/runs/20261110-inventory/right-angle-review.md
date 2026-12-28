# Review: `Obelisk/RightAngleLaw.lean` (right-angle law)

Reviewer: Starscream (agent-written). No tracker issue, as the brief states. Reviewed the working tree on top of `ce12dcf` (module and check file are untracked; SHA not re-hashed). Not committed by me.

## Verdict: pass with changes

The Lean is sound and says what the prose says on every point I could attack. The changes are about wording and about one encoding choice that deserves to be put to Will, not about correctness.

## What I reproduced

- `lake build Obelisk.RightAngleLaw` (nothing downloaded): "Build completed successfully (8943 jobs)". Warnings shown are upstream deprecations.
- `lake env lean check/RightAngleLawAxioms.lean`: 43 lines, every one on `[propext, Classical.choice, Quot.sound]`, nothing else.
- `grep sorry|admit|axiom` on the module: only the word "axioms" in a comment (line 8). No `sorry`, `admit`, `native_decide`, `axiom` declaration.
- Edited existing theorems: none (module is new, edits to Geometry/MoveKinds are others'). Nothing weakened.
- Ledger quotes: the module's verbatim quote of `dec-20261110-no-cylinder-only-right-angle-law` matches the ledger text; the cast-on-nothing quote matches (the ledger line continues "do u know what i'm talking about?", the module's quote stops earlier, fairly).

## Findings

### Blocking
None.

### Should fix

1. **"The shape is the same" overstates (RESULTS, "A picture first"; module docstring result 1 is fine).** The derived region is `cylinder ∩ OnOrOutside`, i.e. the old cylinder minus the open interior of the cone (`law_iff`). Under the surface reading a point strictly inside the cone fails the law (its drop and its arm across never touch the surface), and at height 0 only the rim `‖x‖ = 1` passes (`law_height_zero`). So the law does not give the cylinder; it gives the cylinder's outside-the-cone part, and `law_iff_cylinder` needs the extra hypothesis `OnOrOutside`. The module states this honestly in its theorems; the RESULTS sentence "same shape, only status changes" and the headline "the cylinder comes out" should say "the cylinder minus the cone's interior (surface reading), the whole cylinder (solid reading)".
2. **Surface vs solid is a consequential choice, not a detail.** It changes the answer to Will's own question ("what are the outer bounds of expressionspace?"): surface reading excludes the cone interior from the law, solid reading does not (`lawSolid_iff_cylinder`, no hypothesis). Both are proved, which is good, but RESULTS lists the choice only in a table row and a closing bullet. It should be flagged to Will as the one reading that moves the region, in plain words.
3. **The "bound" (Result 3) is the cylinder's wall restated.** `law_bound` says arm length ≤ height. With arm length `‖x‖ − (1 − h)` this is exactly `‖x‖ ≤ 1`, and the proof indeed uses only the drop landing at height ≥ 0, so the claim "not from the cylinder" is true as worded. But it does not give the arm length a meaning independent of the wall; "derived from the law, not the cylinder" should not be read as independent support for a bound on distance from the surface. The derivation of the cylinder itself is largely the cone's own bounding box (apex height 1, base radius 1 baked into `coneSurface`), so "derived, not assumed" is true of the cylinder as a named hypothesis but the numbers 1 and 1 come from the cone. One sentence of disclosure would do.

### Notes

4. (1) No hidden use of `cylinder` or `InWall` as hypotheses: `cylinder` appears only in the statements (`law_iff`, `lawSolid_iff_cylinder`) and is unfolded to compare; `dropMeets_iff` and `acrossMeets_iff` are proved from the ray/surface definitions alone. Edge cases check out by hand and by the proofs: height 0 (rim only), height 1 (every top-disc point, across reaches A with `s = 0`), on the axis (only A, both arms length zero; the `‖x‖ = 0` branch is handled separately and the `(1−h)/0 = 0` junk value is only used where it is the point itself). The one fragile spot is `acrossPt` on the axis at height ≠ 1: the junk value gives a point not on the surface, but `acrossPt_mem` and `arms_equal` are guarded by `Law`, so nothing false is claimed.
5. (2) `arms_equal`, `dist_arms_equal`, `arm_eq_departure`, `departure_le_height_of_law` say what is claimed. The `Prod` max metric caveat is disclosed and the proof handles it correctly (one coordinate difference is zero).
6. (3) `Law` is a `def` predicate only; not a structure field, not a hypothesis on `Place`/cell types, no aperture or 67.5° condition. `cell_law_iff_inWall` and `place_law_iff` are iffs, not requirements. `OnOrOutside` is a predicate on points, not a restriction. One residual risk: `not_law_of_one_lt` is phrased "fails the law", good; keep that wording in any downstream note, never "excluded".
7. (4) Encoding choices disclosed: surface vs solid, arm across stopped at the axis, own vertical half-plane, "points are cones" not encoded. Fair to his words, with finding 2. "Straight across ... to reach two points on the cone" could also mean the across line may run through the axis to the far side; the stop-at-axis choice is stated with its reason.
8. (5) Labelling: all 10 definitions carry "ADDED candidate encoding, adopts nothing"; his words verbatim and marked "statement, not a ruling"; no new definition named distance or departure (`downArm`/`acrossArm` are theorem names for lengths, no new meaning). The RESULTS "A picture first" uses "distance 0.8 from the axis" for axis distance, which is a different quantity and acceptable. The module comment says an agent relayed the "nothing" quote: marked as relayed, appropriate.
9. Adversarial case tried: a point at height ½, distance 1.2 (outside cylinder). `law_iff` gives fail, `not_law_of_one_lt` agrees, and RESULTS' worked example is consistent with the definitions. Interior point (height ½, distance 0.2): surface reading fails, solid reading passes; matches finding 1.

## Did not check

- Whether the module's imports (`Expressionspace`, `MoveKinds`, `Interior`, untracked) carry any assumption that leaks into `Place.Outside` or `IsCell` beyond what RESULTS says; I relied on the axiom report and `toPoint_axisDist`.
- Whether the existing `CylinderModel`/`WallCells` modules are stale relative to Will's statement (RESULTS flags this; a theory decision for Will, not reviewed here).
- SHA-256 hashes in RESULTS; the build log and axiom log (stated as not saved to the repo).
- `theory/proofs/reproduce.sh` (no step added, as RESULTS says).

REVIEW: pass with changes (3 findings)


## RECHECK, 2026-11-13 (starscream; tracker #211, workstream C2)

Agent-written 2026-11-13 by starscream, independent reviewer. I wrote none of the fixes. Read-only recheck against HEAD `b7a8733e` (branch `claude/head-b7231f99-20261113`). Files under `theory/`, and the formal statement and panel brief, were read with `git show b7a8733e:<path>`, because another agent (alpha-trion, workstream P2) is editing them now; the verdicts below hold for b7a8733e, not for that agent's later edits. No Lean was built or compiled: no Lean line was in question, and every fix rechecked here is prose or comment. Adopts nothing, approves nothing.

**What was reviewed.** The untracked `RightAngleLaw.lean` over `ce12dcf`. The fixes are in `right-angle-RESULTS.md`, in its section "Corrections after review (added by the head …)", first committed in `6dc5ee22`.

| Finding | State | Evidence at b7a8733e |
|---|---|---|
| 1. "The shape is the same" overstates | closed, by an appended correction | Correction 1 states the narrowing exactly: the law gives the cylinder minus the open inside of the cone, and only the solid reading gives the whole cylinder. Residual: the title ("the cylinder comes out as a consequence") and the bold sentence in "A picture first" ("The shape is the same. Only its status changes …") stand unchanged, with no pointer to the correction. A pointer beside them would finish this. |
| 2. Surface versus solid put to Will | **not closed** (low) | Correction 2 says "It is reported to him in plain words". I found no record that it was: no ledger row, STATUS entry or seal agenda question on the surface-versus-solid reading. The seal's `AGENDA.md` line 69 also says "with a solid-cone variant shown equivalent", without the qualifier the Lean needs: `law_iff_lawSolid` holds only for points on or outside the cone. Fix: either put the one question to Will in plain words, or strike "It is reported to him in plain words" from correction 2 and say it has not been put to him. In both cases, change `AGENDA.md` line 69 to "shown equivalent for points on or outside the cone (`law_iff_lawSolid`); for points inside the cone the two readings differ". Files: `records/runs/20261110-inventory/right-angle-RESULTS.md`, `records/runs/20261111-seal/AGENDA.md`. |
| 3. Bound is the wall restated | closed | Correction 3: "The bound gives the arm length no meaning of its own", and the 1 is the cone's own base radius and apex height. |

RECHECK: 1 open
