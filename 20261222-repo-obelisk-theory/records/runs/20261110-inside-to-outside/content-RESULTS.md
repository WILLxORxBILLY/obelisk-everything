# Results: content as a weight (fixed fact places whose content reaches the outside)

Agent-written 2026-11-10 by the Claude Code session `62d1a55c` (prover subagent). No tracker issue (the brief says so). Nothing adopted; every Lean definition is an ADDED candidate encoding. Nothing committed. Revised after review (`content-review.md`, pass with changes, none blocking); findings 1 to 5 applied, finding 6 (commit, then rebuild from a clean commit) is the head's. Module: `theory/proofs/lean/Obelisk/ContentLink.lean` (outside the build root, imports `Obelisk.InsideToOutside` unchanged); axiom report: `theory/proofs/lean/check/ContentLinkAxioms.lean`.

## His words (verbatim, as relayed in the brief)

- Turn 8: "definitely cell memory"; and "some agientic cells on the outside cluster and move etc on the basis of stale factspace, and it is only through persuasion that they are activated to orient around an updated projection of order or factspace".
- Turn 6: "it can massively influence the dynamics in a first order way. i just meant that the edges never really meet".
- His question (ledger `dec-20261110-eventually-no-new-room-question`), in part: "the same defined factspace being defined differently".

Everything below is the agent's: the encoding, the readings, the statements.

## Why this was tested

The place-only link (`InsideToOutside.factDual`) admits an outside place when it pairs non-negatively, under §2a's pairing measured from A, with every fact. It never reads what a fact says. So if fact places stay fixed and only their content updates, every version admits the same region (`admittedHeld_iff_of_const`). And `FactSaturation` shows that new positional constraint becomes negligible after finitely many events. So "the same defined factspace being defined differently" has to carry more and more of the change, and the place-only link cannot see it at all.

The candidate, the lead's: a version gives each fact (fixed place `q i`) a real weight `w i`, its content. The facts add as vectors from A into one resultant `R = Σ w i · fromA(q i)`. The version's field on the outside is `φ(p) = ⟨⟨R, p⟩⟩` (the same pairing). A place is admitted iff `φ(p) ≥ 0`.

## The picture first

Take two facts that never move, both at half height, two fifths of a unit from the axis: one on the local side (direction 180°), one on the global side (direction 0°). The cone's radius at that height is one half, so both are strictly inside.

**Place-only link (before).** Each fact casts its own wall through A. At half height each wall stands 5/8 from the axis, on the side opposite its fact. Both sides of the room are cut beyond 5/8. A cell at half height, 3/4 from the axis, is excluded on the global side and on the local side, whatever the facts say (`placeOnly_excludes_both`).

**Content link, old version (after).** Content 1 on the local fact and 12 on the global fact. The facts add up to one direction from A, and the version acts like a single fact sitting on the cone's base, 44/65 of a unit from the axis on the global side (`effFact_resultant`). It casts one wall through A, on the local side only. At half height it stands about 0.739 from the axis (65/88). The local cell at 3/4 is just beyond it, so it is excluded (its field is −1/20). The global cell at 3/4 is admitted.

**Content link, current version.** Same two facts, same places, contents swapped (12 on local, 1 on global). The wall jumps to the global side. Now the global cell is excluded and the local one admitted (`content_matters`). Both contents are strictly positive. Nothing moved inside the cone; what moved is the wall.

So the surviving shape changes, not just a reading. The place-only link leaves the cylinder minus two wedges. The content link leaves it minus one wedge, on the side the content points away from, and that wedge swings when the content changes. The content link's region always contains the place-only one when contents are non-negative (`factDual_subset_contentDual`). In fact the place-only region is exactly what every non-negative content agrees on (`factDual_eq_iInter_contentDual`).

**Stale cells, two pictures.** The fact places are fixed in both, and no fact is withdrawn, but between the old version and the current one the global fact's content drops from 12 to 1 (and the local fact's rises from 1 to 12). Read as a retraction in spirit if one wishes; in the encoding it is a change of content only.

*Two cells at different places* (`twoCellsSF`: one at 3/4 on the global side, never persuaded, holding the old version; one at 3/4 on the local side, up to date). The stale cell is admitted by the version it holds and excluded by the current one; the up-to-date cell is admitted (`stale_content_admitted_current_excludes`; the converse, `stale_content_excluded_current_admits`, uses the swapped contents).

*Two cells at one place* (`sameCells`: both 3/4 out on the global side at half height, one holding the old version, one the current). The step law: a cell its own version admits rests; one it excludes slides in toward the cone at rate r. The stale cell is admitted by its old version and rests at 3/4 for good. The current cell is excluded and moves (`same_place_versions_move_differently`). From step 1 on its departure is at most (1 − r)/4, below the stale cell's 1/4 (`stale_and_current_rest_apart`). It comes to rest after finitely many steps (`current_cell_comes_to_rest`), but where it stops depends on the rate: anywhere inside the current wall's clearance, and on the surface itself when r = 1. So the two cells end at different places. It is not shown that cells settle on their version's wall. That is as far as this goes toward "cluster and move etc on the basis of stale factspace".

## Results (Lean names in `Obelisk.ContentLink`)

| Brief item | Result | Lean |
|---|---|---|
| encoding | Resultant, field, admitted region; one place per fact, fixed; weights per version | `resultant`, `field`, `halfDual`, `contentDual`, `CAdmits`, `CAdmittedHeld`, `CAdmittedCur` |
| 1 | Content matters with places fixed: two versions, same two strictly interior facts, all contents strictly positive, each excludes a cell inside the cylinder that the other admits | `content_matters` |
| 1 | Contrast: the place-only link on the same places excludes both cells under every version | `placeOnly_excludes_both` |
| 1 | Over `StaleFactspace` (cells of `twoCellsSF`, at directions 0 and π), places fixed, no fact withdrawn, but the global fact's content drops from 12 to 1: stale cell admitted by its old version, excluded by the current one; the up-to-date cell admitted | `stale_content_admitted_current_excludes` |
| 1 | The converse, also without withdrawal (contrast `stale_excluded_current_admits`, which needed one) | `stale_content_excluded_current_admits` |
| 1 | Raising one content and lowering none can admit a cell that was excluded: content is not a monotone constraint | `more_content_can_admit` |
| 2 | Non-negative contents on facts of the cone keep `R` in the cone of directions `‖R.1‖ ≤ R.2` | `resultant_mem_dirCone` |
| 2 | Self-duality, exactly: a version admits the whole cone (surface included) iff `R` lies in the cone of directions | `cone_subset_halfDual_iff`, `exists_cone_excluded_iff` |
| 2 | Hence non-negative content can never exclude the cone | `cone_subset_contentDual` |
| 2 | Place-only region = intersection over all non-negative contents; contained in each | `factDual_eq_iInter_contentDual`, `factDual_subset_contentDual` |
| 2 | One wall per version: with non-negative contents, a version admits everything or the half-space of one effective fact on the cone's base, the facts' weighted projection from A | `contentDual_one_wall`, `halfDual_eq_factDual_effFact`, `effFact_mem_cone`, `effFact_resultant` |
| 2 | With a negative content the cone can be excluded, interior included: contents 2 (local fact) and −1 (global fact) exclude the cone place at height 0, half a unit out on the global side | `negative_weight_excludes_cone` |
| 3 | Edges never meet ("edges" is the agent's object: the version's boundary plane against the cone), exactly: `φ > 0` on every place of the cone below A iff `‖R.1‖ < R.2` (analogue of `edges_never_meet_iff` for a whole version) | `edges_never_meet_resultant_iff` |
| 3 | Margin on the cone, `φ(p) ≥ (R.2 − ‖R.1‖)(1 − h)`; clearance: where `φ ≤ 0` (boundary included), `‖R.1‖ · departure ≥ (R.2 − ‖R.1‖)(1 − h)`. The gap closes only at A's height | `field_margin`, `boundary_clearance` |
| 3 | One strictly interior fact with positive content is enough for `R` strictly inside | `resultant_strict` |
| 3 | A surface fact paired with an interior fact: its own edge meets the cone below A, but under any strictly positive contents the version's edge does not | `surface_fact_absorbed` |
| 4 | Superposition: `φ = Σ w i · ⟨⟨q i, p⟩⟩`; linear in contents | `field_eq_sum`, `field_add`, `field_smul` |
| 4 | Affine in the place with constant derivative, by construction (the pairing is linear): `φ(p + v) = φ(p) + ⟨R.1, v.1⟩ − R.2 v.2`, and `HasFDerivAt φ (gradForm R) p` at every `p` | `field_add_disp`, `hasFDerivAt_field`, `gradForm`, `gradForm_apply` |
| 5 | Content step (admitted rests, excluded slides): keeps the cylinder; never lowers the field (for `R.2 ≥ 0`); runs likewise | `contentStep`, `contentStep_inWall`, `field_contentStep_ge`, `contentRun`, `contentRun_inWall`, `field_contentRun_mono` |
| 5 | For `R` strictly inside and a rate in (0, 1], a cell is admitted after finitely many steps and then rests for good | `contentRun_eventually_admitted`, `contentRun_rest` |
| 5 | Two cells at one place inside the cylinder (`sameCells`), holding different versions over a `StaleFactspace`: one step, the stale one rests, the current one moves | `same_place_versions_move_differently` (over `sameCells`, `sameSF`, `stepHeld`) |
| 5 | Run level: they do not end at the same place (old: departure 1/4 for good; current: at most (1 − r)/4 from step 1 on) | `stale_and_current_rest_apart` |
| 5 | The current cell comes to rest after finitely many steps, at a place that depends on the rate | `current_cell_comes_to_rest` |
| 5 | Moving toward A along the ray only multiplies the field by `t`, so it cannot change admission (why the step slides instead) | `field_mvToward` |
| 6 | Alternating two contents on fixed places, event by event: the change in the admitted region (gained or lost, inside the cylinder) is the same set at every event, of positive volume | `changedAlt_eq`, `volume_changedAlt`, `volume_changedAlt_pos` |
| 6 | So under this chosen alternation the per-event change does not tend to zero, and the changes add up to infinity (set against `FactSaturation.tendsto_excluded` and `tsum_excluded_le`, which are about places only accumulating); every version still admits the whole cone | `not_tendsto_changedAlt`, `tsum_changedAlt`, `cone_subset_contentAdmitted_alt` |

## What works

- **Content now reaches the outside with places fixed**, with strictly positive contents, inside the cylinder, through the approved pairing alone. This closes the null result of the place-only link (`admittedHeld_iff_of_const`) without moving any fact. Staleness now runs both ways without withdrawing a fact.
- **The two links are related cleanly.** The place-only region is the intersection of the content regions over all non-negative contents. The place-only link is the worst case over what the facts might say. The content link reads what they do say.
- **The agent's "edges" (a version's boundary plane against the cone, not the thread's outer space and surface) have an exact never-meet condition**: its resultant strictly inside the cone of directions. One interior fact with positive content is enough. The clash the place-only run found between surface facts (T5's "and indeed the surface", read as facts on the surface) and T6 disappears here, provided at least one interior fact carries weight (`surface_fact_absorbed`).
- **The field reads content.** That is what is new against the place-only duals. `φ` is linear in content (superposition) and affine in place, with one constant gradient `(R.1, −R.2)` across the whole outside. These hold by construction, because the pairing is linear. Reading his "first order" as this linearity is the agent's reading, and "massively" is not measured. No divergence or flux claim is made.
- **Versions change motion along whole runs**, not just one step. Under the content step, a cell's version decides whether it moves. Two cells at one place holding different versions do not end at the same place. Where the moving one stops depends on the rate as well as the version.
- **Nothing in this encoding bounds content change.** Two alternating contents on two fixed facts change the admitted region by the same positive volume at every event, forever. This sets a chosen alternation against `FactSaturation`'s monotone accumulation of places, so it is not a like-for-like contrast. A place-only link with facts withdrawn and re-added would not saturate either. What it does show for "the same defined factspace being defined differently": under the content link, redefining contents on fixed places can change the outside, and the saturation result for added places does not limit it.

## Where it fails, or holds only under a condition

1. **One voice per version.** With non-negative contents, a version always cuts the outside with exactly one plane through A (`contentDual_one_wall`). Many facts, one wall: the effective fact is their weighted projection from A onto the cone's base. The place-only link's shape, an intersection of many half-spaces, is lost. Whether that loss is right depends on what a version is meant to say. Adding facts no longer shrinks the region monotonically, and raising content can admit more (`more_content_can_admit`). So `FactSaturation`'s finite-room argument does not apply to the content link.
2. **Sign is a large step.** With a negative content, the cone itself, interior included, can be excluded (`negative_weight_excludes_cone`). Then the "project" no longer admits itself. Non-negative content keeps self-duality; nothing in his words fixes the sign.
3. **The field does not set speed or direction.** In `contentStep` the field only decides who moves. The motion is still the slide (`SlideLaw`, a candidate, not adopted). A gradient step (moving along `(R.1, −R.2)`) was not tried in Lean. At fixed height it moves a cell horizontally along `R.1`. Elementarily, that can carry a cell at the wall out of the cylinder, or a cell near the surface into the cone, so it needs a constraint the theory does not give. "Massively" is not measured.
4. **The run results need `R` strictly inside** (eventual admission) and `R.2 ≥ 0` (field never lowered). Both hold for non-negative contents with one interior fact weighted. Without them, a cell can slide forever unadmitted.
5. **The saturation contrast is built in, and unlike.** Contents that go back and forth trivially keep changing the region, and `FactSaturation` is about places only accumulating; a place-only link with facts withdrawn and re-added would not saturate either. The theorem shows only that nothing like `FactSaturation`'s limit constrains content change. It does not show that content does change this way. If contents converged, the region would converge too (not proved here).
6. **Witnesses are thin.** Two facts, two cells, two contents, all at half height. The size of the effect (wall at about 0.739 vs cells at 3/4) is tuned. With contents 1 and 4 instead of 1 and 12, neither cell is excluded.

## The agent's readings (not his)

- Content as one real number per fact, added as vectors from A. "Content" in his words is not a number.
- Fact identity by index (`q : ι → Point`), one fixed place each (T7, which is his question; his T8 answer is "definitely cell memory").
- Admission at `φ ≥ 0` (the ruled right-angle threshold for "opposes", applied to a version against a place).
- The content step, and "cluster ... on the basis of stale factspace" read as cells holding different versions ending at different places (settling on the held version's wall is not shown).
- "Edges" read as the version's boundary plane against the cone, and "first order" read as linearity of the field.
- "Activated" in turn 8 is not encoded. Activation (L2, W-082/W-083) is not touched; persuasion here only changes which version a cell holds (`StaleFactspace`).

## A genuine fork for Will, if the head judges it ripe (the head's pick first)

**When several facts carry content, does the outside answer to their combined pull or to each fact separately?** Combined pull is this module: one wall per version, which swings with content. Each separately is the place-only link: one wall per fact, blind to content. The head's likely pick is combined, because it is the only one of the two in which content reaches the outside with places fixed. But it means a version speaks with one voice. A middle way (each fact's wall moved by its own content) was not built, and the second question below bears on it. A second question, smaller: may content be negative, against its own fact's direction? If yes, a version can disown part of the cone.

## What this does not establish

That content is a weight, or that facts sit at fixed places. Any law of motion beyond the agent's `contentStep`. Any measure of how strong "massively" is. Any link to activation, L3, V, the State Law or H1 (none mentioned or redefined). Anything about tents, drawings or drawn volume (none appear). Cells are inside the cylinder in every witness (`InWall`, W-088).

## Build receipt

- Toolchain: Lean 4.34.0 (`arm64-apple-darwin24.6.0`, commit 293d5d0c0c3f3dded4688b3ccd6a33939ac5102b), Mathlib pinned at `v4.34.0` in `lakefile.toml`. No download, no `lake update`, no cache fetch.
- Repository: HEAD `ce12dcf22607995785521c5a3f7d67e3da3df00d`. The working tree is not clean. The module imports `InsideToOutside` and, through it, untracked and modified modules (`CylinderModel`, `SlideLaw`, `StaleFactspace`, `Expressionspace`, `Cells.lean`, `Geometry.lean`, `MoveKinds.lean`, `CellAdmissibility.lean` and others) as they stand on disk.
- Commands, from `theory/proofs/lean`: `lake build Obelisk.ContentLink`: exit 0, "Build completed successfully (8953 jobs)". Then `lake env lean check/ContentLinkAxioms.lean`: exit 0.
- Warnings: 43 warning lines, all deprecations in `Interior.lean` (29), `Cells.lean` (9) and `CircleSegment.lean` (5). None in `ContentLink.lean`.
- Axiom report: 110 declarations, every non-internal name the module adds, from an environment scan after the review edits (adds `current_cell_comes_to_rest`). One auto-generated equation lemma, `Obelisk.Factspace.twoCellsSF.eq_1`, lands in another namespace and is included. All 110 report exactly `[propext, Classical.choice, Quot.sound]`. No `sorry`, `admit` (as a tactic), `sorryAx`, `native_decide` or `axiom` declaration. The word "admit" occurs only in prose.
- Not done: no step in `theory/proofs/reproduce.sh` and no entry for `check_proofs.py`'s inventory, because the brief limits writes to three files. Reviewed (`content-review.md`); rebuilt and the axiom report rerun after the review edits.
- SHA-256 (after the review edits): `ContentLink.lean` `b1b65f074db6e51d3e9ad67136c9d23f79e363bce9d66c15e7a60855d78af7a3`; `check/ContentLinkAxioms.lean` `91f91f9d64e68da0f3f99d6d3bc57ab5f68a9d77a1de051c44342750c2ba843a`; build log `ad4b085350039407c8c8c62fd8a699ff9da0010c2a12012e3eef7d47d9191d09`; axiom log `6ff340b3bf2d6aadda178f54ab8ce63c21c319fda5fdfa184060062fcc2a9b95` (logs in the session scratchpad, not in the repository).

## How to check

From `theory/proofs/lean`: `lake build Obelisk.ContentLink`, then `lake env lean check/ContentLinkAxioms.lean`. Every line should read `[propext, Classical.choice, Quot.sound]`. The picture's numbers come from `field_q2_dir0` (`(−a + 11b)/20`) and `field_q2_dirPi` (`(11a − b)/20`), with `a` the content on the local-side fact and `b` on the global-side fact. The 0.739 is the clearance `(R.2 − ‖R.1‖)/‖R.1‖ · (1 − h) = 21/88` beyond the surface at half height, from `boundary_clearance`, with `R = ((22/5)·e₀, 13/2)`.
