# Results: how the inside of the cone reaches an outside cell

Agent-written 2026-11-10 by the Claude Code session `62d1a55c` (prover). No tracker issue (the brief says so). Nothing adopted; every definition is an added candidate encoding. Nothing committed. Revised after review (`review.md`, pass with changes, none blocking); findings 1 to 4 applied. Module: `theory/proofs/lean/Obelisk/InsideToOutside.lean` (outside the build root); axiom report: `theory/proofs/lean/check/InsideToOutsideAxioms.lean`.

The lead tested (the session's, from the brief): facts sit at places inside the cone; what a version of factspace gives the outside is its dual under §2a's pairing, the places that pair non-negatively with every fact. A cell in that region is called **admitted** here, not "compatible": the approved text already uses compatibility for departure (§2), and §2a says ι is never called compatibility. Reusing the word would collide with both.

## The picture first

Put one fact at half height, two fifths of a unit from the axis on the local side (direction 180°). The cone's radius at that height is one half, so the fact is strictly inside.

*Before* (no facts): every place a cell may sit is admitted.

*After*: one flat wall passes through A and cuts the cylinder. In coordinates it is the plane "distance toward the global side = 5/4 × (1 − height)". Every cell beyond it on the global side (direction 0°) is excluded, and everything else is admitted. At half height the wall stands at 5/8 from the axis. The surface there is at 1/2 and the cylinder at 1, so on the global side cells between 1/2 and 5/8 are admitted and cells from 5/8 out to the cylinder are not. Below height 1/5 the wall lies outside the cylinder, so nothing there is excluded. The wall touches the cone only at A. It is a plane, not a cone. In the vertical section through the fact's direction it looks like a wider cone: slope 5/4 against the cone's 1, because the fact's tilt from A is 4/5 and 1/(4/5) = 5/4.

So the shape that survives changes: the room keeps everything except a wedge on the far side, above height 1/5. The cone and its surface are untouched. A cell at half height, 3/4 from the axis, on the global side is excluded. The same cell on the local side is admitted.

*Staleness*: a cell that still holds the version with no facts treats the whole room as open. The current version excludes it. *The slide*: the cell, starting 3/4 from the axis, moves straight in at half height. Once it is within 5/8 of the axis it is admitted and stays admitted. For this cell that takes half its departure; a cell starting at the cylinder wall has to close three quarters of its departure. The slide does this whether or not the fact is there. *A fact on the surface instead* (same height and side, but at 1/2 from the axis): the wall now runs along the surface line opposite the fact, and the sliding cell on that side is excluded at every moment. The edges meet.

## Results (Lean names in `Obelisk.InsideToOutside`)

| Brief item | Result | Lean |
|---|---|---|
| 1 | With no facts, everything is admitted | `factDual_empty`, `outerDual_empty` |
| 1 | More facts, smaller region ("order constrains") | `factDual_anti`, `outerDual_anti`, `factDual_union` |
| 1 | One closed half-space per fact, each bounded by a plane through A; the region is convex | `factDual_eq_iInter`, `mem_factDual_singleton`, `pair_apex`, `apex_mem_factDual`, `convex_factDual` |
| 1 | A place outside one fact's half-space is exactly a place that opposes it (§2a's `Opp`, the ruled right-angle threshold) | `not_mem_factDual_singleton_iff` |
| 1 | For facts in the cone, every cone place, surface included, is admitted (self-duality, read outward) | `cone_subset_factDual`, `factDual_inter_slab` |
| 1 | If the facts fill the cone, the only admitted places where cells may sit are surface places below A | `outerDual_cone` |
| 1 | A fact acts only through its direction from A; moving a fact along its ray changes nothing | `factDual_singleton_ray`, `factDual_singleton_towardA`, `factDual_subset_of_rays` |
| 1 | A fact on the axis excludes nothing in the slab; a fact off the axis excludes some place inside the cylinder (opposite side, near A's height) | `axis_fact_admits`, `offAxis_fact_excludes` |
| 1 (contents) | Positive weights on facts change nothing; a zero weight empties the place; a negative weight reverses a fact (a reversed axis fact excludes everything below A, the cone included) | `factDualW_eq_of_pos`, `factDualW_eq_support`, `negative_axis_fact_excludes` |
| 2 | Fact places fixed and only contents changing: admission by a stale version and by the current one always agree. This is true by the place-only encoding, not a finding | `admittedHeld_iff_of_const` |
| 2 | Facts only accumulate: admission by the current version implies admission by the held one; the stale region contains the current one. This is `factDual_anti` applied to held ≤ current | `admittedHeld_of_admittedCur` |
| 2 | Witness inside the cylinder: the stale cell is admitted by its old version and excluded by the current one, while the up-to-date cell is admitted; the fact is strictly inside the cone and facts only accumulate. Thin by construction: the old version is the empty set, and both witnesses use the one fact `qOpp` | `stale_admitted_current_excludes` (over `StaleFactspace.twoCellsSF`, cells in `twoCellsModel`) |
| 2 | The converse (excluded by the old version, admitted by the current one) needs a fact withdrawn | `stale_excluded_current_admits` |
| 3 | Moving straight in at fixed height and direction never leaves any dual; this is §2a's tilt dominance read from the facts' side | `admits_of_inward`, `factDual_tiltDom` |
| 3 | The slide keeps admission, step by step and along every run | `slideBy_admits`, `slide_run_admits` |
| 3 | Moving along the ray from A (`t > 0`) changes no admission and keeps the cell in the cylinder | `admits_mvToward_iff`, `mvToward_inWall_admits` |
| 3 | Facts within tilt κ admit every place within tilt 1/κ; a finite set of facts strictly inside has a common κ < 1 | `admits_of_tilt`, `exists_tilt_bound` |
| 3 | Under the slide with rates in [ε, 1], a cell becomes admitted after finitely many steps and stays, for facts within tilt κ < 1 (A itself is allowed as a fact; it pairs to zero with everything). The slide does this; the facts do nothing to the cell | `slide_eventually_admitted` |
| 3 | A surface fact excludes the sliding cell opposite it at every moment (rates in [0, 1), started off the surface; at rate 1 the cell lands on the surface and is admitted) | `surfaceFact_never_admits`, `oppSurface`, `pair_oppSurface` |
| 4 | A fact's boundary stays strictly clear of the cone below A's height iff the fact is strictly inside (off the surface). Reading T6's "edges" as this boundary is the agent's | `edges_never_meet_iff` |
| 4 | Every excluded cell is strictly off the surface. Exclusion without contact: a sliding cell never enters the cone, yet strictly interior facts admit it from some moment on. Both halves come from the slide, which ignores the facts; no influence of the facts on the dynamics is shown | `excluded_off_surface`, `exclusion_without_contact` |
| 5 | Pointwise symmetry: p is in q's half-space iff q is in p's | `factDual_singleton_symm` |
| 5 | A cell is admitted by facts of the cone iff every fact lies in §2a's interior accounted from that cell | `mem_factDual_iff_subset_exprInterior` |
| 5 | A configuration lies in the dual of the facts iff the facts lie in the interior accounted from the configuration (one pairing, two sides) | `accord_iff`, `cells_accord_iff`, `subset_factDual_exprInterior`, `subset_exprInterior_factDual` |
| 5 | §2a's interior residual is exactly where a fact would exclude a present cell | `mem_interiorResidual_iff` |
| 3/6 | The agent's candidate law that reads the dual: a cell admitted by the facts it holds stays put, otherwise it slides. It keeps the cylinder and every dual, and a stale cell rests where an up-to-date cell at the same place moves | `orientStep`, `orientStep_inWall`, `orientStep_admits`, `stale_rests_current_moves` |

## What works

- **The two sides connect cleanly.** §2a accounts the interior from the cells. The lead accounts the outside from the facts. These are the two halves of one Galois connection under the one ruled pairing (`accord_iff`): "every cell is admitted by every fact" says the same thing as "every fact lies in the interior the cells leave accounted". The interior residual, the part of the cone some cell opposes, is exactly where a new fact would put a present cell out of accord (`mem_interiorResidual_iff`). This is the connection to state plainly. It does not make ι a reading. Nothing here enters L3, V or the State Law. *Dated note, 2026-11-13 (agent-written; head session `b7231f99`, tracker #211, recheck of `review.md`):* The connection is a swap of quantifiers over one symmetric bilinear form; it is not a result about activation or the project; since W-091 (2026-11-10) the pairing it uses is archived, so it stands as mathematics only.
- **The project is a region the facts fix, not a target each cell carries.** Facts change which outside places are admitted, and cells carry nothing. That avoids the deliberation's central tension: targets belong to agents, not cells.
- **Staleness has a geometric content when facts are added.** A stale cell reads an older and larger region (`admittedHeld_of_admittedCur`), and there is a witness inside the cylinder (`stale_admitted_current_excludes`).
- **Under the agent's reading of T6's "edges" as a fact's half-space boundary, "the edges never meet" holds exactly for facts strictly inside the cone** (`edges_never_meet_iff`). What is shown across the gap is exclusion without contact (`exclusion_without_contact`): cells never enter the cone, and interior facts exclude some cells inside the cylinder. That a sliding cell then becomes admitted is the slide's doing, not the facts'. T6's influence on the dynamics "in a first order way" is **not** shown. Facts change motion only under the agent's own law `orientStep`, and only for one step.
- **The approved ordering carries over.** Same azimuth with lower tilt is admitted whenever higher tilt is (`factDual_tiltDom`, from `pair_tiltDom`). So every inward slide respects every version's region. Full order (facts filling the cone) admits only the surface (`outerDual_cone`). That fits T5's "the inside of the cone and indeed the surface".

## Where it fails, or holds only under a condition

1. **With fact places fixed, versions have no effect, and that is by encoding.** `factDual` reads places only, never contents, so if the places never change, every version has the same region (`admittedHeld_iff_of_const`, a one-line rewrite). This null result comes from the choice to encode facts by place, not from anything Will said. His turn-7 line is a question ("is it that they just occupy the same inner cone cells ... ?"); his turn-8 answer is "definitely cell memory". Within the place-only encoding, positive weights are invisible (`factDualW_eq_of_pos`), and a content update can matter only by emptying or filling a place, or by a sign. A sign is a large step: one reversed fact on the axis excludes everything below A, the cone included (`negative_axis_fact_excludes`). Neither is in his words. If content is to matter, it has to enter the link some other way than position.
2. **With accumulating facts, staleness runs one way only.** This is simply `factDual_anti`, not a discovery. A stale cell is admitted at least as widely as an up-to-date one, never less. Being excluded by the old version while admitted by the current one requires a fact to be withdrawn (`stale_excluded_current_admits`).
3. **Under this reading, surface facts break "the edges never meet".** If T5's "and indeed the surface" is read as "facts may sit on the surface", and T6's "edges" as a fact's half-space boundary (both readings are the agent's), then a fact on the surface has a boundary running along the opposite surface line, and the cell sliding in on that side is excluded at every moment while its rates stay in [0, 1) (`surfaceFact_never_admits`). Under these two readings, T5 and T6 cannot both hold. T6 in context may mean something else: the outer space and the cone's surface not touching at all.
4. **The region is not a force.** Under the slide alone, the facts change nothing about motion: the slide ignores F, and it respects every region anyway, by tilt dominance. For a version to change where a cell goes, a law has to read the region. `orientStep` is one such law, and it is the agent's: proved for one step only (`stale_rests_current_moves`), not as a run law. It is not shown that a stale cell comes to rest farther out than an up-to-date one.
5. **Depth along a ray is invisible.** Two facts on the same ray from A, one more material and one more constitutive, act identically (`factDual_singleton_towardA`). If a fact's height should matter, this pairing cannot express it.
6. **Facts on the axis do nothing** (`axis_fact_admits`). Only off-axis facts exclude anything. Most of what they exclude lies near A's height on the far side: a fact of tilt κ excludes only places of tilt above 1/κ.

## What is the agent's reading, not his

- The lead itself: facts as places in the cone, versions as sets of fact places (`facts : V → Set Point`, a parameter), and the outside as their dual.
- That "orient itself about" (T5) means membership in the region. Nothing in his words says a cell must be admitted, or moves to become admitted.
- That T6's "edges" means a fact's half-space boundary against the cone. In context it may be about the outer space and the cone's surface not touching at all.
- That T5's "and indeed the surface" means facts may sit on the surface.
- That the sign of the pairing carries the meaning. The right-angle threshold is ruled for "opposes" in §2a (G33). Applying it to facts against cells is this module's step.
- The name "admitted", and the law `orientStep`.
- The slide as the motion (a `SlideLaw` candidate, not adopted).
- Fact contents are never used. Weights appear only to show what contents could and could not do.

## Genuine forks for Will (only these two seemed real; the head's pick first)

1. **When factspace updates, can a new fact take a place in the cone where no fact was before, or must the content of a fact reach the outside some other way than by where it sits?** In this encoding only places count. If new facts can take new places, the lead works, and the region only shrinks as facts accumulate. If they cannot, content has to enter the link some other way than position, and this encoding does not provide one. The question is about places; his words do not settle it (T7 is his question, and his T8 answer is "definitely cell memory"). The head's likely pick is to ask this first, because the lead hangs on it.
2. **Can facts sit on the surface itself?** Under the agent's readings (T5's "and indeed the surface" as facts on the surface, T6's "edges" as a fact's boundary): if they can, the edge touches the surface along a line, and the cell opposite never becomes admitted while it approaches the surface without reaching it (rates in [0, 1); at rate 1 it lands on the surface and is admitted). If facts sit strictly inside, the edges never meet. This fork matters only if those readings are his.

## What this does not establish

No law of motion follows from the facts, and no influence of the facts on the dynamics is shown, only exclusion (except one step of the agent's own `orientStep`). No measure is given of how strongly facts act on cells ("massively", "first order" are untouched). Nothing says where facts sit, what a version contains, or whether a persuaded cell takes up the current version. Nothing touches L3, V, the State Law, H1, L2, any tent, drawing or drawn volume. Cells are kept inside the cylinder in every witness (W-088). Reviewed independently (`review.md`, pass with changes, none blocking). Findings 1 to 4 are applied: influence reworded to exclusion, the T7 null result attributed to the encoding, the T5 and T6 readings flagged, and the smaller notes. The review did not check the diff of the modified tracked Lean files, or the proofs inside the imported modules.

## Build receipt

- Toolchain: Lean 4.34.0 (`leanprover/lean4:v4.34.0`, commit 293d5d0c), Mathlib pinned at `v4.34.0` in `lakefile.toml`. No download, no `lake update`, no cache fetch.
- Repository: HEAD `ce12dcf22607995785521c5a3f7d67e3da3df00d`. The working tree is not clean. This module imports untracked modules (`CylinderModel`, `SlideLaw`, `StaleFactspace`, `Expressionspace` and others) and modified tracked ones (`Cells.lean`, `Geometry.lean`, `MoveKinds.lean`, `CellAdmissibility.lean`) as they stand on disk. The result depends on those files.
- Commands, from `theory/proofs/lean`: `lake build Obelisk.InsideToOutside` (exit 0, "Build completed successfully (8952 jobs)"), then `lake env lean check/InsideToOutsideAxioms.lean` (exit 0). Rerun after the review edits; the one rename (`influence_without_meeting` to `exclusion_without_contact`) is carried into the axiom report, and a fresh environment scan matches the report's names exactly.
- Warnings: 43 warning lines, all deprecation warnings in `Interior.lean` (29), `Cells.lean` (9) and `CircleSegment.lean` (5). None in `InsideToOutside.lean`.
- Axiom report: 88 declarations, every non-internal name the module adds, from an environment scan (four auto-generated equation lemmas land in other namespaces and are included). All 88 depend on exactly `propext`, `Classical.choice`, `Quot.sound`. No `sorry`, `admit` (as a tactic), `sorryAx`, `native_decide` or `axiom` declaration. The word "admit" occurs only in prose comments, which `check_proofs.py` strips.
- `check_proofs.py` lists `InsideToOutside.lean` and its report among unlisted, uninventoried, unimported files and uncovered reports, the same as every other out-of-root module of this session. No step was added to `theory/proofs/reproduce.sh`, because the brief limits writes to three files.
- SHA-256 (after the review edits): `InsideToOutside.lean` `97a36c23f8f922f114b6aea3ca682194adff23b8ee0fb67cc380124c9f097dbd`; `check/InsideToOutsideAxioms.lean` `1e180b444fb6eb668d2d0b9ae55efc53e15fdb4a299182965955f0a1d58ee20f`; build log `6eb220a084b7a91fc545bc4d5f32652c6a22b66931afb83726b5bc4eaf76bbf7`; axiom log `2f8239d97632e2250fd3363bfd51f7f63c53a553458f93e1378938cf3a99fd4b` (logs kept in the session scratchpad, not in the repository).

## How to check

From `theory/proofs/lean`: `lake build Obelisk.InsideToOutside`, then `lake env lean check/InsideToOutsideAxioms.lean`. Every line should read `[propext, Classical.choice, Quot.sound]`. The picture's numbers come from `pair_qOpp_basePlace`, `qOpp_excludes_dir0`, `qOpp_admits_dirPi` and `admits_of_tilt` (κ = 4/5).
