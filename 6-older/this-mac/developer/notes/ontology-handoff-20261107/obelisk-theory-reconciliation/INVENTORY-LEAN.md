# Inventory: the Obelisk Lean development, read against THE-SPACE version 8

Agent-written, 2026-11-08, read-only inventory. Nothing here approves, rejects or folds anything.

Billy's ruling (2026-11-08, verbatim): "you should treat our model here as the absolute reference. you should treat the zip file and its contents as prior work that can be leveraged to move our model further along in certain places, and you should be wise about what does or doesn't travel across the two models"

Read as text, nothing built or run: the Lean modules, CLAIM-MAP.md, claim-map.json, RULES.md, LEAN.md, STATUS.md, CLAIMS.jsonl, and the W-073 approvals row. Ours: THE-SPACE.md in full, the two proofs skimmed.

Recounted: 26 modules, 12,058 lines, 952 theorems and lemmas, no `sorry`.

"Approved" and "unapproved" are the `status` of the `claim-map:*` rows of CLAIMS.jsonl. W-073 (2026-10-29, verbatim): "Record all nine as proved under their stated assumptions, but not adopted into the theory." Its binding names the nine: circle-segment, lipschitz, rel-departure, rel-departure-recovery, boundary, arrangement, aperture, diminishing-returns, finite-sandwich. The cell-era claims and the E7 consequences are "proved" in claim-map.json with no CLAIMS.jsonl row ("not in register").

Era: "fixed-ray" needs the hypothesis `Placement.OlderEncodingFixedRay` (old A10, withdrawn W-017); "point-set" holds for any placement, cells included; "cell era" was written under TC-020 or later.

## 1. Module table

| Module | Lines | Thms | What it is about | RULES items | Era | Claim status |
|---|---|---|---|---|---|---|
| Core | 124 | 2 | A defines its space; invocations; agents (W-054); the older content/expression units; H1 as a named hypothesis | A1, A2, A3, D9, H1, T17 | updated TC-030; `Configurations` marked older units | reference-geometry and h1: approved |
| StateLaw | 387 | 21 | Windows, L1, L2, L3, V, the State Law `outcome`, and its theorems | §C, D4 to D8, A4 (as field `cut`), A11, T1 to T8, T11 | era-free (no geometry) | state-law-domain, state-law-reading, normalization: approved |
| Geometry | 276 | 15 | `Place`, `coneRadius`, `Outside`, `departure`, poles, `Placement`, compatibility, `cone`, cylinder, volumes | D1, D2, A10 (as hypothesis), A12, A13, D10, T10, T12, T13 | point-set; one fixed-ray theorem | reference-geometry, normalization, cylinder-candidate: approved |
| Residual | 99 | 4 | `StateSpace`, residual and its volume, the cylinder normalization | A5, A7, A8, D3, T9, T10 | point-set | reference-geometry, state-space-expressions, cylinder-candidate: approved |
| Model | 111 | 7 | A worked model with every verdict and one incompatible window; T15 | T14, T15 | era-free | model-nonvacuity: approved |
| Coverage | 33 | 1 | Cut windows cover every moment | T16 | era-free | reference-geometry: approved |
| Interior | 2068 | 181 | Section E: pairing from A, opposition, dual interior, residual and share, duality of round cones, certificate, hull/shadow/reach drawings, two routes | D11 to D16, T18 to T32 | mostly point-set; 17 results fixed-ray (W9, W10, W12, W13, HY-W(a)) | interior-core, full-cone-versus-bounded-solid, exterior-links (conditional), h1: approved |
| Consequences | 149 | 10 | Gap as symmetric-difference volume; room slices equal hemisphere slices; dual of slope k is slope 1/k | E7a, E7c, E7d (W-012) | point-set | registered proved; no CLAIMS.jsonl row |
| CircleSegment | 657 | 27 | Exact share of one expression below height 1 | E4 (W7 formula) | point-set (single `Place`) | unapproved (W-073) |
| Lipschitz | 472 | 30 | Sharp Lipschitz constant of the share in relative departure | E4 | point-set | unapproved (W-073) |
| RelDeparture | 95 | 5 | One expression's share depends only on d/(1 − h) | E4, T21 | point-set | unapproved (W-073) |
| RelDepartureRecovery | 69 | 4 | The share determines d/(1 − h) | E4 | point-set | unapproved (W-073) |
| Boundary | 213 | 13 | A point at height 1 off the axis carves exactly 1/2 | A13 note (W-020) | point-set; non-occupants for cells | unapproved (W-073) |
| Arrangement | 298 | 26 | Joint share of two expressions: max, sum, not a function of singletons | T21 extension | point-set; witnesses reused for cells | unapproved (W-073) |
| Aperture | 105 | 4 | Round cone slope s self-dual iff s = 1; radius rescaling | D12, E4 45° remark | point-set | unapproved (W-073) |
| DiminishingReturns | 258 | 31 | Share is monotone and submodular | T19, T21 extension | point-set | unapproved (W-073) |
| FiniteSandwich | 60 | 3 | max of singletons ≤ joint ≤ min(1, sum) | T19 extension | point-set | unapproved (W-073) |
| Cells | 829 | 68 | `Cells` structure; tilt dominance replaces ray dominance; witnesses that T24, T27, T28 fail for cells | A9, A13 (height < 1), T20 to T25, T29 to T31 | cell era (TC-020) | registered proved; not in register |
| CellRules | 1740 | 129 | Union drawing rules as closure operators; sector rule; A-dominance; cell routes; partial closed forms | A5 to A8 for drawings, D16, E3 | cell era | registered proved; not in register |
| WeekFacts | 633 | 50 | Star-shapedness, the Minkowski sweep, sector maximality, Lorentzian pairing, never-raises equivalence | E1 pairing, E3 | cell era | registered proved; not in register |
| NeverRaisesInstances | 1075 | 103 | Never-raises instances for tent, sector, sweep; witnesses | E3 | cell era | registered proved; not in register |
| Heredity | 348 | 34 | Covered cells add nothing; moving toward A never enlarges a cell's region | E3 | cell era | registered proved; not in register |
| CellAdmissibility | 578 | 66 | Never-raises restated over cell domains | A13 for cells | cell era | registered proved; not in register |
| Wedges | 586 | 52 | Where a cell's region can leave the cone; gaps add for cells apart | E3 | cell era | registered proved; not in register |
| Attraction | 626 | 58 | Two cells never push apart (rearrangement across a wall) | none (packet #30) | cell era | registered proved; not in register |
| ReachInSweep | 169 | 8 | The reach drawing lies inside the sweep drawing (TC-025) | E3 | cell era | registered proved; not in register |

Historical, not built: `theory/formalization/lean/` (10 files, "a retained historical duplicate"); `proofs/lean/history/` (8 files, pre-TC-030); `formalization/draft/` (5 drafts imported by nothing); `origin/origin-2026-09/` (74 files, 27,910 lines; Deep holds `Breakthrough.lean`, source of Interior; Deep2 holds `G4.lean`, source of Boundary).

## 2. The geometry core, verbatim

Ambient space and cone (Geometry.lean):

```lean
abbrev Point := EuclideanSpace ℝ (Fin 2) × ℝ
def cone : Set Point := {p | 0 ≤ p.2 ∧ p.2 ≤ 1 ∧ ‖p.1‖ ≤ 1 - p.2}
def coneRadius (h : ℝ) : ℝ := 1 - h
def Place.Outside (p : Place) : Prop :=
  coneRadius p.height ≤ p.axisDist ∧ ¬ (p.height = 1 ∧ p.axisDist = 0)
def Place.departure (p : Place) : ℝ := p.axisDist - coneRadius p.height
```

`Place` has `height ∈ [0,1]`, `direction : Real.Angle`, `axisDist ≥ 0`; poles global 0, output π/2, local π, input −π/2. Cells add `height_lt_one`.

The pairing B and opposition (Interior.lean):

```lean
def pair (y q : Plane × ℝ) : ℝ := inner ℝ y.1 q.1 + y.2 * q.2
def fromA (p : Point) : Plane × ℝ := (p.1, 1 - p.2)
def Opp (p q : Point) : Prop := pair (fromA q) (fromA p) < 0
```

Dual interior, residual and share:

```lean
def exprInterior (P : Set Point) : Set Point :=
  {q | q ∈ cone ∧ ∀ p ∈ P, 0 ≤ pair (fromA q) (fromA p)}
def irv (X : Set Point) : ℝ := (volume (cone \ exprInterior X)).toReal
def iotaE (X : Set Point) : ℝ := irv X / (π / 3)
```

T15 (Model.lean):

```lean
theorem apex_right_angle : 2 * Real.arctan (1 / 1) = Real.pi / 2
theorem slant_sqrt_two : Real.sqrt (1 ^ 2 + 1 ^ 2) = Real.sqrt 2
```

full-cone-versus-bounded-solid (Interior.lean):

```lean
def roundCone (k : ℝ) : Set (Plane × ℝ) := {q | ‖q.1‖ ≤ k * q.2}
def trunc (k : ℝ) : Set (Plane × ℝ) := {q | q ∈ roundCone k ∧ q.2 ≤ 1}
theorem dual_roundCone_one : dual (roundCone 1) = roundCone 1
theorem selfDual_iff (k : ℝ) (hk : 0 < k) : dual (roundCone k) = roundCone k ↔ k = 1
theorem dual_trunc (k : ℝ) (hk : 0 < k) : dual (trunc k) = roundCone (1 / k)
theorem restingInterior_iff (k : ℝ) (hk : 0 < k) :
    {q | q ∈ dual (trunc k) ∧ q.2 ≤ 1} = trunc k ↔ k = 1
```

with `dual K := {y | ∀ q ∈ K, 0 ≤ pair y q}`; `mirror_iff` is the second form of the 45° remark.

aperture (Aperture.lean):

```lean
theorem aperture_selfDual_iff (s : ℝ) (hs : 0 < s) :
    dual (roundCone s) = roundCone s ↔ s = 1
```

## 3. The State Law encoding

`WindowData` carries a window, one `axiomA : Option Ax`, `L1 : Ax → M → Bool`, `L2 : Option L2Val` (a value in [0,1] or missing), the gaps shown at the two ends, and the field `cut` (L1 constant on the window, A4).

```lean
noncomputable def outcome (n : Normalization) : Outcome :=
  match D.axiomA with
  | none => .absent
  | some _ =>
    if D.OpThroughout then
      match D.L2, D.L3 n with
      | some x, some y => .reading x y ((x : ℝ) * y)
      | _, _ => .unsigned
    else .inoperative
def ReadingDefined : Prop := D.axiomA ≠ none ∧ D.OpThroughout ∧ D.L2Pos ∧ D.L3Readable
def Incompatible : Prop := (D.OpThroughout ∧ D.L2Zero) ∨ (D.OffSomewhere ∧ D.L2Pos)
def WellFormed : Prop := ¬ D.Incompatible
```

`verdict` is `outcome` on a `WellFormed` window; L3 normalizes earlier gap minus later gap.

- T1 `exactly_one`: a well-formed window satisfies exactly one of reading, absent, inoperative, unsigned.
- T2 `number_isSome_iff`: only a reading has a number.
- T3, T4 `reading_props_wf`: V = L2·L3 in [−1, 1], L2 > 0, V has L3's sign.
- T5 `L3_eq_zero_iff`; T6 `L3_pos_iff` (positive exactly when the gap shrank).
- T7 `wellFormed_iff_agree`: with A fixed and L2 known, well-formed iff (L1 on throughout iff L2 > 0).
- T8 has no theorem: it holds by construction, since a window carries exactly one `axiomA`.
- Model non-vacuity: `model_reading`, `model_absent`, `model_inoperative`, `model_unsigned`, `model_incompatible` exhibit each verdict and one rejected window.

Our model has no counterpart of L1, L2, L3, V, windows or the State Law.

## 4. The cell-era modules

A Lean cell is a labelled occupant outside the cone, below height 1, one position per moment (`Cells`: `place`, `present`, `outside`, `height_lt_one`). Our cells are agentic cells of the compass and grid cells inside the cone. The word is shared; the objects are not.

- **Cells.** `TiltDom p q := ∃ c > 0, q.1 = c • p.1 ∧ 1 − q.2 ≤ c * (1 − p.2)`; `exprInterior_tiltDom`; T20, T21, T25, T29 to T31 restated. Witnesses that the two-routes laws fail for moving cells: (3,0,0) to (0.05,0,0.99) raises the share while the hull gap falls; a turn to opposite azimuth doubles the share (`cell_turn_raises_irv`).
- **CellRules.** Union rules are closure operators iff cone-hereditary; sector rule; A-dominance; cell routes; `cdirMonotone_not_strictly_radial` (a gap monotone in direction cones is constant along rays from A); the sector gap scales as t³ toward A.
- **WeekFacts.** Star-shapedness; the sweep; sector maximality; `lpair y q := y.2 * q.2 - inner ℝ y.1 q.1` with `lpair_eq_pair_reflectA`, `irvL_eq_irv`, `iotaL_eq_iotaE`; §7, never-raises iff regions hold the targets, given `NeighbourSeparates`.
- **NeverRaisesInstances, CellAdmissibility.** `NeighbourSeparates` for tent, sector, sweep; straight down never raises the sweep, can raise tent and sector; straight pull never raises tent and sweep, can raise the sector; restated over cells.
- **Heredity.** Covered cells add nothing; moving a cell toward A along its ray never enlarges its region (strict decrease not proved).
- **Wedges.** Outside the cone a cell's region lies in a wedge of half-width `arccos((1 − h)/‖p.1‖)`; gaps add for cells apart.
- **Attraction.** `volume_pair_mono_angle`: turning one cell away from another, at fixed height and axis distance, never lowers the pair's drawn volume. Under W-030's declared gap-descent law (not encoded), the sideways pull is toward the other cell or zero.
- **ReachInSweep.** `Reach q p := ‖q.1 - p.1‖ ≤ p.2 - q.2` (Interior.lean, marked ADDED L07), with `reach_refl`, `reach_trans` (proved by the triangle inequality), `reachCl` a closure operator, and `drawn_reach_subset_sweep`. Reach is kept only as a witness; `reach_not_domResp` removed it as a candidate.

On motion: no module has a law of motion, a speed limit per moment, or attraction toward A; theorems compare drawn volumes or shares before and after a change of `place`. Nearest to ours: `Reach` is our Reach relation at c = 1, and `reach_trans` is the step of PROOF-HORIZONTAL-PLANE Theorem 5. Heredity and the t³ law mean gap descent would draw cells toward A, and Attraction says pairs do not push apart; both concern occupants' drawn regions, not facts' probability. Core's `Agents` (W-054, an agent moves cells "toward a target pattern and back to it when disturbed") resembles our agentic cells but has no theorem. The historical September `DynamicsCertificate.lean` proves a Lipschitz scalar trajectory never reaches an equilibrium in finite time unless it started there (`autonomous_no_critical_point`).

## 5. Interior theorems under the dictionary

The dictionary is already in the Lean. With unit height and c = 1, our form is ⟨u, v⟩_M = −lpair(fromA u, fromA v), and WeekFacts proves `lpair y q = pair (reflectA y) q`. So ⟨q, p⟩_M = −B(q, p̄): the coordinating session's identity is `lpair_eq_pair_reflectA` with a sign. Hence "p opposes q" (B(q, p) < 0) is "q lies beyond the standard p̄" (s(q, p̄) < 0), and `exprInterior P` is the set of facts within every standard of P̄, the set of all p̄ with p in P.

General facts every item below depends on:
- The reflection (axis antipode) keeps height, axis distance and departure, preserves the cone and volume, and preserves relative angles. So each theorem keeps its numbers, and every direction label turns half a turn: an Obelisk expression at θ is our standard at θ + π.
- Our drawn cone has depth 2 and slope c = 1/2. The Lean cone is our metric cone scaled by 1/2 about A. Set statements are unchanged by that scaling (`exprInterior_ray`, `exprInterior_towardA_iff`), and so are shares.
- In our terms a = (1 − h)/((1 − h) + d) = D_w/ρ′_w = tanh t_w (checked numerically here), and relative departure ρ = d/(1 − h) = coth t_w − 1. Each single-expression result is a function of the standard's tilt alone, consistent with THE-SPACE Theorem 4.4(c).
- Shares use Euclidean volume on a cone cut by a horizontal floor. THE-SPACE defines no volume on the inside, the floor is open (§8), and the share is not Lorentz invariant, though standing is. Only the sign-level statements avoid this.
- Obelisk tests every point against every expression; ours pairs each fact with its addressing standard (Theorem 6.1), so "within every standard of a set" is not yet an object of ours.

What each becomes:

1. **Zero iff all departures zero** (`irv_eq_zero_iff`). Ours: facts beyond some standard have zero volume iff every standard is on the surface (σ = 0); so any genuine standard (σ > 0) has facts of positive volume beyond it. Unchanged through the reflection. Check: surface standards are limits in ours (Theorem 5.1), allowed in Lean; the measure.
2. **One expression carves at most half** (`carved_single_le_half`). Ours: at most half the cone's volume lies beyond one standard. Unchanged. Check: Euclidean only; on a hyperbolic level both sides of a line have infinite area.
3. **Tilt dominance** (`exprInterior_tiltDom`). Ours: in one direction, every fact beyond the higher-tilt standard is beyond the lower-tilt one (the axis fact's standing is t_w). Sign-level, unchanged, valid on the whole cone. Check: Lean needs D ≥ 0.
4. **Direction-closure certificate** (`irv_certificate`). Ours: if each new standard lies in the closed convex cone at A spanned by K and the old standards, nothing within all old standards is beyond a new one. Unchanged: the reflection is linear and fixes K, so `Cdir` commutes with it.
5. **Circle-segment** (`interior_share_single`). Ours: share beyond one standard with t_w > 0 is (arccos(tanh t_w) − tanh t_w · sech t_w)/π. Unchanged numbers; the rewrite in t_w is not in Lean.
6. **Lipschitz** (`interior_share_lipschitz`, constant 4/(3√3π), attained at ρ = √(3/2) − 1). Ours: the same bound in coth t_w − 1. Proof: unchanged in that variable; a bound in t_w or in standing would need a new proof.
7. **Diminishing returns, submodularity** (`iotaE_submodular`, `iotaE_marginal_le_half`). Ours: the share beyond some standard of a set is monotone and submodular; one more standard adds at most its own share and at most 1/2. Unchanged.
8. **Finite sandwich** (`iotaE_finset_sandwich`). Ours: largest single share ≤ joint share ≤ min(1, sum of shares). Unchanged.
9. **Arrangement** (`interior_share_pair_same_dir`, `interior_share_pair_antipodal`, `no_joint_share_from_singleton_shares`). Ours: two standards in one direction give the larger share; two in opposite directions give the sum; no rule combines single shares. Unchanged, since the reflection keeps "same" and "opposite".
10. **Boundary at height 1** (`interior_share_top`, `F_tendsto_half`). Ours: a standard at A's depth (t_w = 0, vertical plane through A) has exactly half beyond it; shares rise to 1/2 as tilt falls to 0. Unchanged. Check: Lean makes these non-occupants (W-020); our Def 4.1 admits them.

Also transferable as statements: `exprInterior_ray` and `cdirMonotone_const_on_rays` are our "only the ray matters" (Theorem 4.4(b), (c)); `iotaE_eq_zero_of_departure_zero` is the set-level form of Theorem 5.1; `dual_trunc` says cutting K at a floor does not change its dual, which bears on the open floor; `exprInterior_towardA_iff` makes every horizontal slice carry the same share, so shares do not depend on the floor's depth, only on its being horizontal.

Do not travel unchanged: E5 (CL-180, "poles half a turn apart are more than a right angle apart at A"). Under our form antipodal points give ⟨q, p⟩_M = −D_q D_p − ρ′_q ρ′_p < 0, never beyond, so this consequence reverses. Aperture is a statement about the Euclidean pairing; our form carries c (X′ = X/c), so our cone is self-dual in metric units for any c, and the drawn cone (slope 1/2) is not Euclidean self-dual. T15's right angle holds in metric units; in drawn units the apex angle is 2·arctan(1/2), about 53.13°.

## 6. No counterpart

**In the Lean, not in our model.** The State Law and its windows, L1 to L3, V, normalization, compatibility. State spaces, the gap, the cylinder room, the drawing rules and all built on them (exterior links, H1 equivalences, the cell-era modules). Moving occupants outside the cone. Volume shares. The older units and the fixed ray. Name collisions to watch: `mirror` in Lean is the axis reflection, not our Definition 7.1 mirror across the cone; "cell" as above.

**In our model, not in the Lean.**
- Reach as a law and theorem: Lean has `Reach`, `reach_trans`, `reachCl` only as a withdrawn candidate drawing; nothing derives Theorem 2.2 or the horizontal half.
- A at the centre by the half-turn (PROOF-HORIZONTAL-PLANE Theorem 3): Lean fixes `apexPt := (0, 1)` by definition and calls the pole at 0° "labelling only".
- Standing s(f, w) as a signed hyperbolic distance and its Lorentz invariance (Theorem 4.4): Lean has the reflection and `lpair`, no Lorentz group, no graded standing.
- Reality's levels as hyperbolic planes, (τ, η, θ), the shared circle at infinity.
- The 360° theorem (Theorem 5.1) beyond its set-level shadow.
- The fact's own expression (Theorem 7.2); FORMAL-MODEL Lemmas 1 and 2 and content as a pairing.
- The two-clock structure and the excitable law (loop eigenbasis, Hopfield energy, clouds moving one cell per moment, the ratchet). Core's `Dynamics` is an unselected property; the drafts are outside the build.
