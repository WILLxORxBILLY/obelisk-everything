# The inside acting on the outside: results

Agent-written 2026-11-10 by the Claude Code session `62d1a55c` (prover subagent). No tracker issue (the brief says so). Module: `theory/proofs/lean/Obelisk/InsideInfluence.lean`; axioms: `theory/proofs/lean/check/InsideInfluenceAxioms.lean`. Nothing here is adopted. Every definition is an ADDED candidate encoding that adopts nothing; every theorem is a research consequence with proof status only.

## His words this answers (verbatim, from the brief)

- T5: "i believe the inside of the cone and indeed the surface to be the "project" or literally the projection of the imaginary ordinal space, something for the chaotic and complex outside space to reference and orient itself about"
- T6: "i think that it can massively influence the dynamics in a first order way. i just meant that the edges never really meet if that makes sense"
- T7: new facts "occupy the same inner cone cells so to speak, that those cells don't move but they update with new content"
- 2026-11-10: "if the cone IS the project (literally the projection of setpoints), then there could be a case made for some latent gradient driving cells inward"

## The picture first

Take one cell outside the cone, halfway up, a quarter of a unit beyond the cone's surface. Give every place outside the cone a "height of the landscape": how far it sits beyond the surface (its departure). The cone and its surface fix this landscape by themselves; nothing else goes into it. The surface is the bottom of the valley, at zero; the landscape rises outward to the cylinder wall.

Before: the cell sits a quarter unit up the slope. After one step of the slide at rate one half, it sits an eighth of a unit up, at the same height on the cone and in the same direction. Holding the height fixed, that step is exactly "walk downhill along the steepest slope, by an amount proportional to how high you are": among all sideways moves of the same length, the one straight toward the axis lowers the landscape the most, and it is the only one that does (proved), so the slide attains the steepest sideways descent and that descent keeps the cell's direction. This is a statement about sideways moves at one height, off the axis, only: departure also falls when a cell moves down the cone, so in full three-dimensional space the slide is not the steepest way down, and no field on all of space is built. This is one precise, narrow sense of his "latent gradient driving cells inward".

**Assumed, not derived.** That the slide is the law is assumed (it is one candidate, not adopted). Given it, "the edges never meet" and "first order" below follow directly from the definition of the step, which removes the fraction `r` of departure each time; what the theorems add is the exact list of conditions (rates below 1 for never reaching, bounded away from 0 for approaching).

The step removes the same fraction of the remaining height every time: a quarter, an eighth, a sixteenth. The pull is "first order" in the plain mathematical sense: the change is the rate times the current height, a straight-line function of it, and it does not depend on where else the cell is or on any other cell. **Flag:** by "in a first order way" he may have meant "as a primary, major influence"; that reading is not encoded, and the mathematical reading cannot by itself support "massively influence" (an exactly linear scaling has no higher term by construction, and nothing here measures how large the influence is). That one cell's track ignores the others is a property of this encoding (the slide has no coupling term), not evidence about how the inside acts on the outside. The cell's height is never zero after any finite number of steps, and it shrinks toward zero: the edges never meet, though the cell keeps approaching. The same holds for any finite group of cells: none touches the surface, the lowest of them stays above zero, and the highest goes to zero.

Then factspace versions. With the cone fixed, every version gives the same landscape, so the version a cell holds does not change this pull at all (the collapse already proved in `VersionCandidates`). Taken more generally: give each version any landscape at all, and only require that each step lowers the held version's landscape by a fixed fraction. Then a cell that is never persuaded never reaches the bottom of its own version's landscape, however long it runs. **A sufficient condition:** if all versions share the same bottom, no cell reaches it through any number of version changes (`projects_off_common_zero`); in particular, if every version bottoms out exactly at the cone's surface, no cell reaches the surface (`projects_off_surface`). That every version bottoms out at the surface is the agent's reading of T7's "cells don't move"; T7 is about where facts are stored, not about the outer cells' landscapes, so this is an interpretive step. **Without the condition a step can meet:** for any landscape and two places `P`, `Q` with the landscape positive at `Q` and at least as high at `P` as at `Q`, the move `P → Q` is a step of this kind at some rate below 1 (`meets_of_pos_on_surface`, a one-step arithmetic lemma that does not mention cells, the surface or runs; the surface enters only by choosing `Q` on it). One explicit instance: a landscape whose bottom lies beyond the surface, inside the cone, lets one step at rate one half land a model cell on the surface (`beyond_meets`). No "if and only if" is proved.

Does it change the surviving shape? No drawing is involved. What changes is where each cell is: under the slide every cell's track is a straight horizontal line toward the axis, ending nowhere in finite time.

## Results

| Statement (plain words) | Lean name | Hypotheses worth naming |
|---|---|---|
| Three potentials fixed by the cone: `d`, `d/(1-h)`, `d/h` | `Candidate.pot` | none selected |
| Each is non-negative inside the model | `Candidate.pot_nonneg` | `InWall` |
| Each is zero exactly on the cone's surface | `Candidate.pot_eq_zero_iff`, `Candidate.pot_eq_zero_iff_mem_cone`, `Candidate.pot_pos_iff` | `InWall` (the room measure needs it at height 0) |
| One slide multiplies each potential by `1 - r` | `Candidate.pot_slideBy`, `pot_decrease` | `r ∈ [0,1]` |
| Along the ray, the slide is a gradient step of `d²/2` with step `r` | `slideBy_axisDist_gradStep`, `hasDerivAt_halfSqAlong` | `r ∈ [0,1]` |
| Restatement of the previous row with step `r·d` (the derivative of `d` along the ray is 1); not a separate gradient result | `slideBy_axisDist_depStep`, `hasDerivAt_depAlong` | `r ∈ [0,1]` |
| In the horizontal plane at the cell's height, off the axis, the slide is `x ↦ x - r·∇(d²/2)(x)` with the true gradient; height kept. Not a gradient on 3-space or on places | `toPoint_slideBy_gradStep`, `hasGradientAt_hPot`, `hasGradientAt_hDep`, `toPoint_slideBy_snd` | cell (so off the axis); fixed height |
| At fixed height the slide attains the steepest horizontal descent: no horizontal move of the same length lowers departure more | `slide_steepest`, `hDep_add_ge`, `toPoint_slideBy_sub` | cell, `r ∈ [0,1]`; horizontal moves only |
| The steepest horizontal move is unique (so it keeps the direction) | `slide_steepest_unique` | cell, `r ∈ [0,1]` |
| One cell: potential positive at every moment (follows from the step's definition; the slide is assumed to be the law) | `slide_pot_pos` | model cell, rates in `[0,1)`, starts off the surface |
| One cell: off the surface at every moment and each potential tends to 0 | `slide_never_meets` | rates in `[ε,1)`, `ε > 0` |
| Finite set: all off the surface, least potential positive, greatest tends to 0 | `slide_finset_never_meet` | nonempty finite set, same rate bounds per cell |
| First order, mathematical reading only: change is `-r` times the potential, a linear map of departure alone, by the step's definition. He may mean "primary, major"; this reading cannot by itself support "massively influence" | `pot_change`, `departure_change_linear` | `r ∈ [0,1]` |
| Departures of the configuration move by a diagonal linear map (superposition) | `stepMap`, `stepMap_superpose`, `stepMap_diag`, `slide_departures_step` | |
| No interaction: a cell's whole track is fixed by its own start and rates, whatever other cells exist. A property of the encoding (no coupling term, rates given), not evidence about the inside | `slide_noninteraction` | |
| Fixed cone: every version gives the same potential; the cone-target law is the slide | `coneProject_const`, `coneRule_is_slide` (cites `VersionCandidates.followsTarget_coneRule_iff`) | |
| Abstract law: each step lowers the held version's potential by the fraction `rate` | `FollowsProjects`; the slide is an instance: `slide_followsProjects` | |
| A never-persuaded cell stays off its version's zero set and approaches it | `projects_stale` | any potentials; rates `< 1` (positivity), in `[ε,1]` (approach) |
| Sufficient condition: with a common zero set, every cell stays off it through any version changes | `projects_off_common_zero`, `projects_off_surface` | potentials non-negative on cells, sharing one zero set; rates `< 1`. For the surface case, that every version vanishes exactly on the surface rests on the agent's reading of T7 |
| One-step arithmetic lemma (not about cells, the surface or runs): if `0 < φ Q ≤ φ P`, the move `P → Q` is a gradient-type step at some rate in `[0,1)` | `meets_of_pos_on_surface`, `GradStep` | extra hypothesis `φ Q ≤ φ P`; not a converse of the row above |
| Witness: zero set beyond the surface (disjoint from the open outside), one step at rate 1/2 lands a model cell on the surface | `beyondPot`, `beyondPot_zero_not_cell`, `beyond_meets` | |
| Slide runs exist as model cells and stay inside | `slide_model_run_exists` (cites `CylinderModel.exists_slide_model_run`), `slide_run_inWall` (cites `CylinderModel.slide_inWall`) | inside start |
| The abstract law alone does not keep the cylinder | `projects_can_leave`, `leavePlace` | |

84 declarations, all checked: 66 depend on `propext`, `Classical.choice`, `Quot.sound`; 18 depend on no axiom. No `sorry`, `admit`, `native_decide` or `axiom`.

## The agent's choices (none is his)

1. "Latent gradient" read as a potential on places fixed by the cone and its surface, with the slide as its gradient step. The three potentials are the departure measures already in the record (`DepartureMeasures`); none is selected (his "empirical question").
2. The slide is a gradient step of `d²/2` (step `r`), not of `d` with a fixed step: a fixed-step descent of `d` would move every cell the same distance and could overshoot the surface. Both readings are stated; the second needs the step size `r·d`.
3. "First order" read mathematically (linear in departure, no higher term). He may have meant "as a primary, major influence"; that reading is not encoded. Flagged for him.
4. "The edges never meet" read as: positive potential (off the surface) at every finite moment, approached in the limit. Flagged: his sentence follows "only ever representational, never physical", so "edges" may mean the boundary between inside and outside space generally, not a cell against the cone's surface.
5. `FollowsProjects` constrains only the potential, not where the cell goes; this is the most general form of "steps proportional toward the project", and it is why it does not by itself keep the cylinder.
6. The reading of T7 ("cells don't move") as "every version has the same surface" is the agent's; it is what makes the common-zero-set theorem apply.
7. The rate is given from outside; nothing ties it to activation (L2), persuadability or persuasion.

## What is not shown, and why

- **A field on all of space.** The potentials live on places (and, for the gradient, on the horizontal plane at one height). Nothing says what the pull is inside the cone or above A, and he has given no field.
- **Gauss or divergence statements.** No field is given by him; building one (a charge, a flux) would import the other party's constructions as his. Not attempted.
- **How fact content inside the cone determines the potential.** Version contents are never read (`StaleFactspace` never uses them). The theorems hold for any assignment of potentials to versions; which assignment the facts produce is open.
- **Approach through version changes.** With switches, potentials of different versions are not comparable, so only "never reached" (common zero set) is proved, not "tends to zero".
- **An "if and only if"** for never meeting under the abstract law: only the sufficient condition and the one-step witness are proved.
- **That the slide is the law** (assumed throughout §2 to §4), what a moment is, any coupling between cells (rates are given), and the greatest potential of an infinite set of cells.
- **The inside acting first-order on the outside's own complexity (T4)** is not touched here.

## Carriers and stale encodings

No carrier was edited. `theory/APPROVALS.jsonl` and `CURRENT-POSITION.md` do not yet hold the cylinder ruling (noted already in `DepartureMeasures.lean`); this module relies on it only through `CylinderModel.ModelCells`. Not added: a `reproduce.sh` step for this module (the brief allows writing only the three files); the lead should add one.

## How to check

```bash
cd theory/proofs/lean
lake build Obelisk.InsideInfluence
lake env lean check/InsideInfluenceAxioms.lean
grep -n "sorry\|admit\|native_decide\|^axiom" Obelisk/InsideInfluence.lean   # expect nothing
```

## Build receipt

Rebuilt 2026-11-10 after applying the review (`inside-review.md`, pass with changes): prose changes in the module header, docstrings and this file; two theorems added and proved (`toPoint_slideBy_sub`, `slide_steepest_unique`); no existing statement changed.


- Toolchain: Lean 4.34.0 (commit `293d5d0c0c3f`), Lake 5.0.0-src+293d5d0, pinned Mathlib (`v4.34.0`), arm64-apple-darwin.
- Checkout: `main` at `ce12dcf22607995785521c5a3f7d67e3da3df00d`; the module and its imports (`CylinderModel` and the 2026-11-10 modules) are untracked files, not committed.
- `lake build Obelisk.InsideInfluence`: exit 0, "Build completed successfully (8952 jobs)". 43 warnings, all deprecation warnings replayed from `Interior.lean` (29), `Cells.lean` (9) and `CircleSegment.lean` (5); none from `InsideInfluence.lean`.
- `lake env lean check/InsideInfluenceAxioms.lean`: 84 `#print axioms` lines; 66 report `[propext, Classical.choice, Quot.sound]`, 18 report no axioms; nothing else.
- SHA-256: build log `71a4f6083fa1c70ffe5412d8fe1b6e3d5a07c56f6b1fa999f4e5a0e4e5ebe4b7`; axiom report `f4647945bc693ce8b20a464eb0f753802dcbcf88b6baa1cabf3d93d857accb99`; `InsideInfluence.lean` `31c916d687858c8d14f28023375d58764d307314c93dea1887365e77d78c5c54`; `InsideInfluenceAxioms.lean` `742d24dd87c121d8af0f482b6955de75b847a27a5f3743dbccc93682cb5adf98`. Logs are in the session scratchpad (`scratchpad/inside-influence/`), not in the repository, and the files are uncommitted, so the receipt cannot yet be reproduced from a commit; the lead should commit before treating this as filed.
- No external prover, no remote search, no download. No git writes.
