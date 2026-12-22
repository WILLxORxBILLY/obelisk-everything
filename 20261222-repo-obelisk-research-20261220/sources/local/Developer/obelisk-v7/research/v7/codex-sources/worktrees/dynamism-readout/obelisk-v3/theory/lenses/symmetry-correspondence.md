---
title: Correspondence of the Polarity-Branch Symmetry Theorems to the Current Lean
status: lens
layer: lens
sources:
  - lean/Mathlib/StrandedV1/README.md
  - lean/Mathlib/ObeliskMathlib/ConeMirror.lean
  - lean/Mathlib/ObeliskMathlib/MirrorMeasure.lean
  - lean/Mathlib/ObeliskMathlib/FourChannels.lean
  - lean/Mathlib/ObeliskMathlib/GapSelection.lean
  - lean/Mathlib/ObeliskMathlib/Polarity.lean
  - lean/Mathlib/ObeliskMathlib/HalfTurn.lean
breaks_ceilings: []
---

# What survived the symmetry rewrite

**Plain words.** The files in `lean/Mathlib/StrandedV1/` are the polarity branch `claude/polarity-axes-488038` of the v1 repository. They do not build here. The current modules re-prove some of their statements and leave others out. A module that builds is not the same claim as the original file. This note says which substantive result is which.

Four labels. **Exact:** the statement and hypotheses match, up to the name of the module. **Changed:** the mathematical conclusion is kept, under a representation or hypothesis that is not the original one. **Unported:** the original statement is not a theorem in the current build. That is not a refutation. **Added:** a current theorem that states a hypothesis the original text used in prose.

The source of the named directions says they are a candidate encoding, not the primitive, and tells the work not to promote a polarity interpretation into the primitive without authorization. Current canon coordinates are `(r, θ, h)`. They do not have global, local, input, and output poles. That is why those theorems were not copied. It is not a ruling that their algebra is false.

## Mirror and measure

| Original result | Status | Where, and why |
|---|---|---|
| `MirrorMeasure`: `quarter` is bijective under `mirrorPt`; the derivative has determinant `-(D/r)`; `∫ (D/r) f(mirrorPt) = ∫ f`, with matching integrability | Exact | `ObeliskMathlib/MirrorMeasure.lean`. `mirrorPt` is defined as that formula. |
| Radius-depth swap on the unit square: involution, the two triangles, the diagonal | Exact | `ConeMirror.lean`: `mirror_involutive` through `outside_inter_inside`. |
| Off the axis and below the top, `mirrorPt` is an involution. At height 1 the direction is lost | Exact | `mirrorPt_mirrorPt`, `mirrorPt_top`. |
| In the `(r, h)` plane the swap is a reflection in `r + h = 1`, and the slope-`k` corner map preserves distances exactly when `k = 1` | Exact | `halfMirror_dist`, `cornerMap_isometry_iff`. |
| `mirrorPt` as the fourth corner of the landing rectangle, and the identification of the outside triangle with the landing law | Unported | Those statements use `acrossPt`, `downPt`, and `Law` from v1 `CastGeometry` / `RightAngleLaw`. The formula they equal is what is proved. |
| Cell-lattice swap, `TheWall` unfold, and the flow `flowRun` staying symmetric | Unported | A chosen discrete dynamics, not a fact about the mirror map. |

## Four channels

| Original result | Status | Where, and why |
|---|---|---|
| Algebra of `P_{ε,η} = ¼(I+εS)(I+ηR)`: sum to identity, idempotence, mutual annihilation, uniqueness of the split, commutation with a map that commutes with both | Exact | `FourChannels.lean`, `chan_sum` through `chan_iterate`. |
| Sign rules and the order-`k` selection: a smooth invariant response vanishes at order `k` unless each involution's eigenvalues multiply to 1. Three nontrivial channels can appear together at order 3. Breaking one symmetry lets an odd channel show at order 1 | Exact | `channel_signs`, `four_selection`, `triple_shows`, `first_broken_shows`, `second_broken_shows`, `joint_only`. |
| Orthogonality when `S` and `R` are self-adjoint involutions | Added | `chan_orthogonal`. The original text required a unitary representation and did not isolate this inner-product hypothesis as a theorem. |
| Square of one odd channel is invariant and not identically zero | Added | `one_channel_square`. The selection rule does not forbid it; this states the witness. |
| Jacobian weight `D/r`, and the identity that `√(D/r)` preserves integrals of squares on `quarter` | Changed | `stretch_mirror`, `half_density_preserves_square`. The original `stretch` is defined on the capped set `dom` (`‖x‖ ≤ 1`, `0 ≤ h < 1`) and equals 1 off that set. The current identity is on the uncapped `quarter`. |
| A field odd under the weighted mirror vanishes on the mirror-fixed surface, and a readout that uses only values there cannot see it | Changed | `weighted_odd_vanishes_on_surface`, `surface_value_readout_blind`. These are `fieldChan_reversed_surface` and `surface_rule_blind` for the current `mirrorPt`, at every weight power, because the weight is `1` on `r = 1 − h`. They do not rebuild the operator `fieldChan`. |
| If `BP = 0` and `G` commutes with `P`, then `B e^{tG} P = 0` | Added | `hidden_component_stays_hidden`. Waiting does not reveal a component the readout misses and the generator keeps separate. |
| `mirrorMap` on the capped set `dom`, `sum`/`prod`/`dep`, `hidden_side`, the operator `fieldChan`, and `kept_even_through_surface` | Unported | The vanishing theorem does not install `fieldChan` on the coefficient space of `ObeliskSystem`. |

## Selection rules

| Original result | Status | Where, and why |
|---|---|---|
| Abstract selection: commuting one step commutes for every step; an invariant response has vanishing odd-order derivatives along a reversed direction; a multilinear form vanishes unless the product of eigenvalues is 1 | Exact | `GapSelection.lean`, `iterate_comm` through `futureGap_parity_selection`, except `normalization_blind`. |
| `normalization_blind` | Unported | It quantifies over `StateLaw.Normalization`, a chosen gap drawing. The same fact for an arbitrary function of the raw change is `function_blind`. |
| Half-turn of the four named directions; amounts at those four references; residual volume of a half-turned `StateSpace`; `fieldFlip` | Unported | The four names are the candidate encoding. Residual volume needs v1 `Residual` and `StateLaw`. The half-turn on canon coordinates is the next row, not these labels. |
| What a broken or approximate symmetry still shows: `family_blind`, `joint_parity`, `approx_selection`, `dynamics_needed`, `kink_can_show`, lobe parities | Unported | Not refuted. Not restated. |

## Half-turn and polarity

| Original result | Status | Where, and why |
|---|---|---|
| `flip(x, h) = (−x, h)` is an involution, preserves the cone, fixes exactly the axis, commutes with every horizontal isometry, and changes the sign of a reading | Exact | `Polarity.lean`, through `reading_turn`. |
| `dist_flip = 2‖x‖`, the bound `|reading| ≤ ‖x‖`, the orbit criterion, and the factoring of a turn-invariant function | Unported | True of the same `flip`. Not restated. |
| Points named is, isn't, both, neither, and the three weights `poleW`, `bothW`, `neitherW`, including the place-departure form | Unported | The source defines these names as an encoding of sentences, and says they are not the primitive. |
| `Collapse.lean`: quotient by an involution, fibres of size 1 or 2, what descends to the quotient, moment parity, erased information in a pair of amounts | Changed | `HalfTurn.lean`. The involution is `(r, θ, h) ↦ (r, θ+π, h)` on canon coordinates, not `Polarity.flip` on v1 `Point`. The quotient, the fibre count, even/odd moments, and the pair-erasure statements are re-proved there. Statements that call `GapSelection.fieldFlip` or integrate a field against `Polarity.flip` are not in `HalfTurn`. |

## What this says about a current readout

The surface theorem is about a real function on places. The mirror's fixed set, off the axis, is the cone surface `‖x‖ = 1 − h`. A function that changes sign under the weighted pullback is zero at those points, so two fields that differ by such a function give the same values there. If a generator on a coefficient space leaves that difference in its own subspace, and a linear readout already misses the subspace, the evolved state is still missed (`hidden_component_stays_hidden`).

The current reconstruction does not carry that operator. `ObeliskSystem.F` is sampled on the cone quadrature, whose weights sum to `vol(C) = π/3`, and every point of that quadrature lies in `C`. Canon's `Φ(r, θ, h) = (1−h, θ, 1−r)` sends each of those points into the exterior. Three maps are different and all three vanish on `C` if the field is extended by zero off `C`: the amplitude mirror `(Uf)(p) = √(D/r) f(Φ(p))`, the density map with factor `D/r`, and the plain pullback `f(Φ(p))`. The compressed matrix is the zero matrix. Zero is not a unitary involution, so the active modes have no mirror parity sectors (`mode_mirror.mirror_on_active_modes`, on the native four-mode fixture). The apex configuration evaluates its basis on the same cone points, so the same support obstruction applies there.

Using the profile formula on the exterior is an added extension, not the current inner product. On the native fixture that extension's least-squares compression onto `F` has relative residual about `0.25`, and the resulting matrix is neither unitary nor an involution. The raw profile columns, a different embedding, leave about six percent of the pulled-back energy outside their span (`geometric-mirror-obstruction.md`). Neither number is the other. The smallest representation that would remove the obstruction is a two-sided quadrature, with modes allowed to take values on the exterior as well as on `C`, so that `Φ` can exchange the two sides. That is a change to the model. It is not a property of the current realization, and it is not something a symmetry constraint on the present modes would create.

So there is no `M` on the current active space with `UJ = JM`, `M†M = I`, and `M² = I`. There is nothing to commute with the frozen generator, and no odd projector `P_− = (I−M)/2` for a native port to annihilate. A native port is a vector in the mode coordinates. The surface-blindness theorem does not say what that port misses. `L2` is the whole system's excitation divided by its fixed finite capacity, and it is undefined when there is no system state. Occupancy of a symmetry channel is not that fraction.

Nothing in this table is canon. A row marked unported is a statement whose proof still lives only in `StrandedV1` or on the v1 branch, and whose hypotheses have not been discharged on the current definitions.
