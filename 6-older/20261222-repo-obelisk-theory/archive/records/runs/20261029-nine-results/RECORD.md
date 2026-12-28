# The nine results proved on 22 October: recorded as proved under their stated assumptions, not adopted (tracker #104, W-073)

Will's words, 2026-10-29 (W-073): "Record all nine as proved under their stated assumptions, but not adopted into the theory. Use the existing proof records to retain each result's exact statement, assumptions, source version and verification evidence. Don't imply they've been rechecked under the proof changes currently running. Any later proposal to incorporate one into the theory can come separately, one at a time."

## What this record says, and what it does not

- **Status of each of the nine: proved under its stated assumptions; not adopted into the theory.** Nothing here is part of what the theory claims. Any proposal to adopt one comes to Will on its own, one at a time.
- **Source version:** every statement below is quoted from the agreed copy at commit `f9faf05a3378` (main after merge 4). Each Lean file's blob hash and the commit that added it are given.
- **Verification evidence:** the full reproduction run committed at `0e1140e` (2026-10-26), `records/runs/20261026-lean-registration/reproduce-final.log` (`lake build` and the per-module builds completed successfully; each declaration's axiom report lists only `propext`, `Classical.choice`, `Quot.sound`), and for items 1, 2, 3 and 7 also the axiom reports of `records/runs/20261027-axiom-report-gaps/outputs/`. The nine modules, and the modules they import down to `Obelisk.Interior`, `Residual`, `Geometry` and `Core`, are byte-identical between `0e1140e` and the agreed copy (`git diff 0e1140e main` touches only new modules and `WeekFacts.lean`), so that evidence is evidence for exactly these sources.
- **Not rechecked under the proof update now running (TC-030, tracker #107).** That update changes the oldest modules these results import (`Interior`, `Residual`, `Geometry`, `Core`). Nothing in this record says these results hold, unchanged, after that update; whether they do will be shown by TC-030's own build and theorem ledger, and reported separately.
- **Assumptions:** each statement's hypotheses are its own (quoted in full below). Besides them, every one of the nine is stated in the formal encoding imported from the old project, which places points on fixed rays from the top point (the "fixed-ray encoding"); items 1 to 9 concern the interior share of the cone, which the theory text treats as a positional fact, never a reading (the 22 October list's note on item 3). Where the 22 October list already flagged a statement that presupposes something later rulings changed (item 4's equal-heights theorem; item 5's point at the top point's height), that flag is repeated.
- **The register:** the nine claim-map entries stay `proved`; their register rows stay unapproved. The register notes recording W-073 are added after the proof update lands (the register file is being edited by that work now; one writer per file).

## 1. `circle-segment`

**In plain words:** The room one cell carves inside the cone has an exact formula in terms of its height and its distance beyond the surface.

- File: `theory/proofs/lean/Obelisk/CircleSegment.lean`, blob `c9fa8efdea5e`, added in `02536b9 2026-10-20`, unchanged since (last change `02536b9`).
- Claim map: id `circle-segment`, status `proved`.
- Evidence: `03-CircleSegmentAxioms.txt`, `reproduce-final.log`; every declaration below: axioms `propext`, `Classical.choice`, `Quot.sound` only.

Exact statements:

```lean
theorem interior_share_single (p : Place) (_hp : p.Outside) (hh : p.height < 1) (hd : 0 < p.departure) :
    iotaE {toPoint p} = (Real.arccos (segA p.height p.departure) -
      segA p.height p.departure * Real.sqrt (1 - segA p.height p.departure ^ 2)) / π
```

## 2. `lipschitz`

**In plain words:** That room changes at a bounded rate as the cell's relative distance changes (at most about 0.245 per unit), and no smaller bound works.

- File: `theory/proofs/lean/Obelisk/Lipschitz.lean`, blob `1434a105723e`, added in `02536b9 2026-10-20`, unchanged since (last change `02536b9`).
- Claim map: id `lipschitz`, status `proved`.
- Evidence: `04-LipschitzAxioms.txt`, `reproduce-final.log`; every declaration below: axioms `propext`, `Classical.choice`, `Quot.sound` only.

Exact statements:

```lean
/-- The canonical expression of relative departure `ρ`: height `0`, global direction, and
axis distance `1 + ρ` (so that its departure is `ρ`). The absolute value keeps `dist_nonneg`
automatic; for `ρ ≥ 0` it equals `1 + ρ`. -/
def relDepPlace (ρ : ℝ) : Place := {
  height := 0
  direction := globalDir
  axisDist := |1 + ρ|
  height_mem := by norm_num [Set.mem_Icc]
  dist_nonneg := abs_nonneg _
}

lemma relDepPlace_height (ρ : ℝ) : (relDepPlace ρ).height = 0 := rfl

lemma relDepPlace_axisDist (ρ : ℝ) (hρ : 0 ≤ ρ) : (relDepPlace ρ).axisDist = 1 + ρ := by
  unfold relDepPlace
  exact abs_of_nonneg (by linarith)

lemma relDepPlace_departure (ρ : ℝ) (hρ : 0 ≤ ρ) : (relDepPlace ρ).departure = ρ := by
  simp [Place.departure, coneRadius, relDepPlace]
  rw [abs_of_nonneg (show 0 ≤ 1 + ρ by linarith)]
  ring

lemma relDepPlace_Outside (ρ : ℝ) (hρ : 0 ≤ ρ) : (relDepPlace ρ).Outside := by
  unfold Place.Outside
  simp [coneRadius, relDepPlace]
  rw [abs_of_nonneg (show 0 ≤ 1 + ρ by linarith)]
  linarith

/-- The reduced parameter as a function of relative departure. -/
def aOf (ρ : ℝ) : ℝ := 1 / (1 + ρ)

/-- The segment-area term `arccos a - a√(1-a²)`. -/
def g (a : ℝ) : ℝ := Real.arccos a - a * Real.sqrt (1 - a ^ 2)

/-- The analytic interior share as a function of relative departure. -/
def G (ρ : ℝ) : ℝ := g (aOf ρ) / π

/-- The interior share of the canonical expression (the Obelisk quantity). -/
def F (ρ : ℝ) : ℝ := iotaE {toPoint (relDepPlace ρ)}

/-- The sharp constant. -/
def L : ℝ := 4 / (3 * Real.sqrt 3 * π)

/-- The maximizer of the derivative. -/
def ρstar : ℝ := Real.sqrt (3 / 2) - 1

/-! ## 2. `F` agrees with the analytic formula `G` on `[0, ∞)` -/

lemma relDepPlace_segA (ρ : ℝ) (hρ : 0 ≤ ρ) :
    segA (relDepPlace ρ).height (relDepPlace ρ).departure = aOf ρ := by
  unfold segA aOf
  rw [relDepPlace_height, relDepPlace_departure ρ hρ]
  norm_num

lemma G_zero : G 0 = 0 := by
  unfold G g aOf
  norm_num [Real.arccos_one]

lemma F_eq_G (ρ : ℝ) (hρ : 0 < ρ) : F ρ = G ρ := by
  unfold F G g
  have hp := relDepPlace_Outside ρ hρ.le
  have hh : (relDepPlace ρ).height < 1 := by
    rw [relDepPlace_height ρ]
    norm_num
  have hd : 0 < (relDepPlace ρ).departure := by
    rw [relDepPlace_departure ρ hρ.le]
    exact hρ
  have hmain := interior_share_single (relDepPlace ρ) hp hh hd
  rw [hmain, relDepPlace_segA ρ hρ.le]

lemma F_zero : F 0 = 0 := by
  unfold F iotaE irv
  have hcarved : cone \ exprInterior {toPoint (relDepPlace 0)} = ∅ := by
    ext q
    constructor
    · intro hq
      rcases hq with ⟨hq_cone, hq_opp⟩
      have hpair_not_ge : ¬ 0 ≤ pair (fromA q) (fromA (toPoint (relDepPlace 0))) := by
        intro h
        apply hq_opp
        unfold exprInterior
        refine ⟨hq_cone, ?_⟩
        intro p hp
        rw [Set.mem_singleton_iff.mp hp]
        exact h
      have hpair_neg : pair (fromA q) (fromA (toPoint (relDepPlace 0))) < 0 :=
        lt_of_not_ge hpair_not_ge
      have hcs : |inner ℝ q.1 (dirVec globalDir)| ≤ ‖q.1‖ := by
        have h := norm_inner_le_norm (𝕜 := ℝ) q.1 (dirVec globalDir)
        simpa [norm_dirVec globalDir, Real.norm_eq_abs] using h
      have hnorm : ‖q.1‖ ≤ 1 - q.2 := hq_cone.2.2
      have hlower : q.2 - 1 ≤ inner ℝ q.1 (dirVec globalDir) := by
        have : -‖q.1‖ ≤ inner ℝ q.1 (dirVec globalDir) := by
          exact neg_le_of_abs_le hcs
        nlinarith
      have hnn : 0 ≤ inner ℝ q.1 (dirVec globalDir) + 1 - q.2 := by
        linarith [hlower]
      -- now contradict hpair_neg by simplifying the pair
      have hpair_eq : pair (fromA q) (fromA (toPoint (relDepPlace 0))) =
          inner ℝ q.1 (dirVec globalDir) + 1 - q.2 := by
        simp [pair, fromA, toPoint, relDepPlace]
        ring
      rw [hpair_eq] at hpair_neg
      linarith
    · intro h
      cases h
  rw [hcarved, measure_empty]
  norm_num

lemma F_eq_G' (ρ : ℝ) (hρ : 0 ≤ ρ) : F ρ = G ρ := by
  by_cases h : ρ = 0
  · subst h
    rw [F_zero, G_zero]
  · exact F_eq_G ρ (lt_of_le_of_ne hρ (Ne.symm h))

/-! ## 3. The derivative of `G` -/

lemma aOf_pos (ρ : ℝ) (hρ : 0 ≤ ρ) : 0 < aOf ρ := by
  unfold aOf
  positivity

lemma aOf_lt_one (ρ : ℝ) (hρ : 0 < ρ) : aOf ρ < 1 := by
  unfold aOf
  rw [div_lt_one (by linarith : 0 < 1 + ρ)]
  linarith

lemma hasDerivAt_aOf (ρ : ℝ) (hρ : ρ ≠ -1) : HasDerivAt aOf (-(aOf ρ ^ 2)) ρ := by
  have h1 : HasDerivAt (fun x : ℝ => 1 + x) 1 ρ := (hasDerivAt_id ρ).const_add (1 : ℝ)
  have h2 : HasDerivAt (fun y : ℝ => y⁻¹) (-((1 + ρ) ^ 2)⁻¹) (1 + ρ) :=
    hasDerivAt_inv (by intro h; exact hρ (by linarith))
  have h3 := h2.comp ρ h1
  have hfun : (fun y : ℝ => y⁻¹) ∘ (HAdd.hAdd 1) = aOf := by
    ext x
    simp [aOf, one_div]
  have hder : -((1 + ρ) ^ 2)⁻¹ * 1 = -(aOf ρ ^ 2) := by
    rw [aOf]
    rw [one_div, inv_pow]
    ring
  simpa [hfun, hder] using h3

lemma hasDerivAt_g (a : ℝ) (ha0 : 0 < a) (ha1 : a < 1) :
    HasDerivAt g (-2 * Real.sqrt (1 - a ^ 2)) a := by
  have hane1 : a ≠ 1 := ne_of_lt ha1
  have hane_neg1 : a ≠ -1 := ne_of_gt (by linarith)
  have hsq1 : a ^ 2 < 1 := by
    rw [sq_lt_one_iff_abs_lt_one]
    rw [abs_of_pos ha0]
    exact ha1
  have h1sub : 0 < 1 - a ^ 2 := by linarith
  have hs_ne : Real.sqrt (1 - a ^ 2) ≠ 0 := ne_of_gt (Real.sqrt_pos.2 h1sub)
  have harccos : HasDerivAt Real.arccos (-(1 / Real.sqrt (1 - a ^ 2))) a :=
    hasDerivAt_arccos hane_neg1 hane1
  have hsqrt : HasDerivAt (fun x => Real.sqrt (1 - x ^ 2)) (-(a / Real.sqrt (1 - a ^ 2))) a := by
    have hf : HasDerivAt (fun x : ℝ => 1 - x ^ 2) (-(2 * a)) a := by
      have hx2 : HasDerivAt (fun x : ℝ => x ^ 2) (2 * a) a := by
        simpa using hasDerivAt_pow (n := 2) (x := a)
      simpa using (hx2.const_sub (1 : ℝ))
    have hsqrt_base : HasDerivAt Real.sqrt (1 / (2 * Real.sqrt (1 - a ^ 2))) (1 - a ^ 2) :=
      hasDerivAt_sqrt (ne_of_gt h1sub)
    have hcomp := hsqrt_base.comp a hf
    have hfun : (sqrt ∘ fun x : ℝ => 1 - x ^ 2) = fun x => Real.sqrt (1 - x ^ 2) := by
      funext x
      rfl
    have hder : -((Real.sqrt (1 - a ^ 2))⁻¹ * 2⁻¹ * (2 * a)) = -(a / Real.sqrt (1 - a ^ 2)) := by
      field_simp [hs_ne]
    simpa [hfun, hder] using hcomp
  have hprod : HasDerivAt (fun x => x * Real.sqrt (1 - x ^ 2))
      (Real.sqrt (1 - a ^ 2) + a * (-(a / Real.sqrt (1 - a ^ 2)))) a := by
    have hmul := (hasDerivAt_id a).mul hsqrt
    change HasDerivAt (fun x => x * Real.sqrt (1 - x ^ 2))
      (1 * Real.sqrt (1 - a ^ 2) + a * (-(a / Real.sqrt (1 - a ^ 2)))) a at hmul
    simpa [one_mul] using hmul
  have hg := harccos.sub hprod
  unfold g
  convert hg using 1
  have hsq : Real.sqrt (1 - a ^ 2) ^ 2 = 1 - a ^ 2 := Real.sq_sqrt h1sub.le
  field_simp [hs_ne]
  rw [hsq]
  ring

lemma hasDerivAt_G (ρ : ℝ) (hρ : 0 < ρ) :
    HasDerivAt G (2 * aOf ρ ^ 2 * Real.sqrt (1 - aOf ρ ^ 2) / π) ρ := by
  have ha := hasDerivAt_g (aOf ρ) (aOf_pos ρ hρ.le) (aOf_lt_one ρ hρ)
  have haOf := hasDerivAt_aOf ρ (by linarith : ρ ≠ -1)
  have hcomp := ha.comp ρ haOf
  -- hcomp : HasDerivAt (g ∘ aOf) ((-2√(1-a²)) * (-(a²))) ρ
  convert hcomp.div_const π using 1
  · ext x
    rfl
  · ring_nf

lemma deriv_G (ρ : ℝ) (hρ : 0 < ρ) :
    deriv G ρ = 2 * aOf ρ ^ 2 * Real.sqrt (1 - aOf ρ ^ 2) / π :=
  (hasDerivAt_G ρ hρ).deriv

lemma differentiableAt_G (ρ : ℝ) (hρ : 0 < ρ) : DifferentiableAt ℝ G ρ :=
  (hasDerivAt_G ρ hρ).differentiableAt

lemma differentiableOn_G_Ioo (ρ₁ ρ₂ : ℝ) (h0 : 0 ≤ ρ₁) :
    DifferentiableOn ℝ G (Set.Ioo ρ₁ ρ₂) :=
  fun x hx => (differentiableAt_G x (lt_of_le_of_lt h0 hx.1)).differentiableWithinAt

lemma continuousOn_G : ContinuousOn G (Set.Ici (0 : ℝ)) := by
  unfold G g
  have hcont_aOf : ContinuousOn aOf (Set.Ici (0 : ℝ)) := by
    unfold aOf
    exact continuousOn_const.div
      (by fun_prop : ContinuousOn (fun ρ : ℝ => 1 + ρ) (Set.Ici (0 : ℝ)))
      (by intro x hx h; linarith [Set.mem_Ici.mp hx, h] : ∀ x ∈ Set.Ici (0 : ℝ), 1 + x ≠ 0)
  have hsqrt_cont : ContinuousOn (fun ρ => Real.sqrt (1 - aOf ρ ^ 2)) (Set.Ici (0 : ℝ)) := by
    have hconst : ContinuousOn (fun _ : ℝ => (1 : ℝ)) (Set.Ici (0 : ℝ)) := continuousOn_const
    exact (hconst.sub (hcont_aOf.pow 2)).sqrt
  have hmain : ContinuousOn (fun ρ => Real.arccos (aOf ρ) - aOf ρ * Real.sqrt (1 - aOf ρ ^ 2))
      (Set.Ici (0 : ℝ)) := by
    refine (continuous_arccos.comp_continuousOn hcont_aOf).sub
      (hcont_aOf.mul hsqrt_cont)
  exact hmain.div_const π

/-! ## 4. The pointwise derivative bound -/

lemma x_sq_mul_one_sub_le (x : ℝ) (hx0 : 0 ≤ x) (_hx1 : x ≤ 1) :
    x ^ 2 * (1 - x) ≤ 4 / 27 := by
  have hfac : (3 * x - 2) ^ 2 * (3 * x + 1) = 4 - 27 * (x ^ 2 * (1 - x)) := by ring
  have hnonneg : 0 ≤ (3 * x - 2) ^ 2 * (3 * x + 1) := by
    exact mul_nonneg (sq_nonneg _) (by linarith)
  rw [hfac] at hnonneg
  nlinarith

lemma a_sq_sqrt_le (a : ℝ) (ha0 : 0 ≤ a) (ha1 : a ≤ 1) :
    a ^ 2 * Real.sqrt (1 - a ^ 2) ≤ 2 / (3 * Real.sqrt 3) := by
  have hsq1 : a ^ 2 ≤ 1 := (sq_le_one_iff_abs_le_one a).mpr (by
    rw [abs_of_nonneg ha0]
    exact ha1)
  have h1sub : 0 ≤ 1 - a ^ 2 := by linarith
  have hsq_le : (a ^ 2 * Real.sqrt (1 - a ^ 2)) ^ 2 ≤ (2 / (3 * Real.sqrt 3)) ^ 2 := by
    rw [mul_pow, Real.sq_sqrt h1sub]
    have hrhs : (2 / (3 * Real.sqrt 3)) ^ 2 = 4 / 27 := by
      rw [div_pow, mul_pow]
      rw [Real.sq_sqrt (by norm_num : 0 ≤ (3 : ℝ))]
      norm_num
    rw [hrhs]
    exact x_sq_mul_one_sub_le (a ^ 2) (sq_nonneg a) hsq1
  have hnonneg_lhs : 0 ≤ a ^ 2 * Real.sqrt (1 - a ^ 2) :=
    mul_nonneg (sq_nonneg a) (Real.sqrt_nonneg _)
  have hnonneg_rhs : 0 ≤ 2 / (3 * Real.sqrt 3) := by positivity
  have habs : |a ^ 2 * Real.sqrt (1 - a ^ 2)| ≤ |2 / (3 * Real.sqrt 3)| := by
    exact sq_le_sq.mp hsq_le
  simpa [abs_of_nonneg hnonneg_lhs, abs_of_nonneg hnonneg_rhs] using habs

lemma deriv_G_nonneg (ρ : ℝ) (hρ : 0 < ρ) : 0 ≤ deriv G ρ := by
  rw [deriv_G ρ hρ]
  positivity

lemma deriv_G_le_L (ρ : ℝ) (hρ : 0 < ρ) : deriv G ρ ≤ L := by
  rw [deriv_G ρ hρ]
  have ha0 : 0 ≤ aOf ρ := le_of_lt (aOf_pos ρ hρ.le)
  have ha1 : aOf ρ ≤ 1 := le_of_lt (aOf_lt_one ρ hρ)
  have hbound := a_sq_sqrt_le (aOf ρ) ha0 ha1
  have hπ : 0 < (π : ℝ) := Real.pi_pos
  have hmain : 2 * (aOf ρ ^ 2 * Real.sqrt (1 - aOf ρ ^ 2)) ≤ 4 / (3 * Real.sqrt 3) := by
    have hmul := mul_le_mul_of_nonneg_left hbound (by norm_num : 0 ≤ (2 : ℝ))
    have h2 : 2 * (2 / (3 * Real.sqrt 3)) = 4 / (3 * Real.sqrt 3) := by ring_nf
    rwa [h2] at hmul
  rw [div_le_iff₀ hπ]
  unfold L
  rw [show (4 / (3 * Real.sqrt 3 * π)) * π = 4 / (3 * Real.sqrt 3) from by
    field_simp [show (π : ℝ) ≠ 0 from Real.pi_ne_zero,
      show (3 : ℝ) * Real.sqrt 3 ≠ 0 from by positivity]]
  simpa [mul_assoc] using hmain

/-! ## 5. The Lipschitz bound -/

lemma G_slope_le_L (ρ₁ ρ₂ : ℝ) (h : ρ₁ ≤ ρ₂) (h0 : 0 ≤ ρ₁) :
    G ρ₂ - G ρ₁ ≤ L * (ρ₂ - ρ₁) := by
  by_cases hlt : ρ₁ < ρ₂
  · obtain ⟨ξ, hξ, hξeq⟩ := exists_deriv_eq_slope G hlt
      (continuousOn_G.mono (by intro x hx; exact le_trans h0 hx.1))
      (differentiableOn_G_Ioo ρ₁ ρ₂ h0)
    have hξpos : 0 < ξ := lt_of_le_of_lt h0 hξ.1
    have hd : deriv G ξ ≤ L := deriv_G_le_L ξ hξpos
    have hsub : 0 < ρ₂ - ρ₁ := sub_pos.mpr hlt
    have hξeq' : G ρ₂ - G ρ₁ = deriv G ξ * (ρ₂ - ρ₁) := by
      rw [hξeq]
      field_simp [sub_ne_zero.mpr hlt.ne']
    nlinarith
  · have hEq : ρ₁ = ρ₂ := le_antisymm h (not_lt.mp hlt)
    subst hEq
    simp

lemma G_lipschitz (ρ₁ ρ₂ : ℝ) (hρ₁ : 0 ≤ ρ₁) (hρ₂ : 0 ≤ ρ₂) :
    |G ρ₂ - G ρ₁| ≤ L * |ρ₂ - ρ₁| := by
  by_cases h : ρ₁ ≤ ρ₂
  · have hnonneg := G_slope_le_L ρ₁ ρ₂ h hρ₁
    have hmono : 0 ≤ G ρ₂ - G ρ₁ := by
      -- G is increasing on [0,∞): use the slope lemma with a subinterval? Simpler: MVT + deriv ≥ 0
      by_cases hlt : ρ₁ < ρ₂
      · obtain ⟨ξ, hξ, hξeq⟩ := exists_deriv_eq_slope G hlt
          (continuousOn_G.mono (by intro x hx; exact le_trans hρ₁ hx.1))
          (differentiableOn_G_Ioo ρ₁ ρ₂ hρ₁)
        have hξpos : 0 < ξ := lt_of_le_of_lt hρ₁ hξ.1
        have hd : 0 ≤ deriv G ξ := deriv_G_nonneg ξ hξpos
        have hsub : 0 < ρ₂ - ρ₁ := sub_pos.mpr hlt
        have : G ρ₂ - G ρ₁ = deriv G ξ * (ρ₂ - ρ₁) := by
          rw [hξeq]
          field_simp [sub_ne_zero.mpr hlt.ne']
        nlinarith
      · have hEq : ρ₁ = ρ₂ := le_antisymm h (not_lt.mp hlt)
        subst hEq; norm_num
    rw [abs_of_nonneg (sub_nonneg.mpr h), abs_of_nonneg hmono]
    exact hnonneg
  · have h' : ρ₂ ≤ ρ₁ := le_of_not_ge h
    have hnonneg := G_slope_le_L ρ₂ ρ₁ h' hρ₂
    have hmono : 0 ≤ G ρ₁ - G ρ₂ := by
      by_cases hlt : ρ₂ < ρ₁
      · obtain ⟨ξ, hξ, hξeq⟩ := exists_deriv_eq_slope G hlt
          (continuousOn_G.mono (by intro x hx; exact le_trans hρ₂ hx.1))
          (differentiableOn_G_Ioo ρ₂ ρ₁ hρ₂)
        have hξpos : 0 < ξ := lt_of_le_of_lt hρ₂ hξ.1
        have hd : 0 ≤ deriv G ξ := deriv_G_nonneg ξ hξpos
        have hsub : 0 < ρ₁ - ρ₂ := sub_pos.mpr hlt
        have : G ρ₁ - G ρ₂ = deriv G ξ * (ρ₁ - ρ₂) := by
          rw [hξeq]
          field_simp [sub_ne_zero.mpr hlt.ne']
        nlinarith
      · have hEq : ρ₂ = ρ₁ := le_antisymm h' (not_lt.mp hlt)
        subst hEq; norm_num
    have h1 : |G ρ₂ - G ρ₁| = G ρ₁ - G ρ₂ := by
      rw [abs_sub_comm]
      exact abs_of_nonneg hmono
    have h2 : |ρ₂ - ρ₁| = ρ₁ - ρ₂ := by
      rw [abs_sub_comm]
      exact abs_of_nonneg (sub_nonneg.mpr h')
    rw [h1, h2]
    exact hnonneg

/-! ## 6. The Lipschitz bound and optimality for `F` -/

theorem interior_share_lipschitz (ρ₁ ρ₂ : ℝ) (hρ₁ : 0 ≤ ρ₁) (hρ₂ : 0 ≤ ρ₂) :
    |F ρ₂ - F ρ₁| ≤ L * |ρ₂ - ρ₁|
```
```lean
theorem interior_share_lipschitz_optimal (c : ℝ)
    (hc : ∀ ρ₁ ρ₂ : ℝ, 0 ≤ ρ₁ → 0 ≤ ρ₂ → |F ρ₂ - F ρ₁| ≤ c * |ρ₂ - ρ₁|) :
    L ≤ c
```
```lean
theorem interior_share_zero : F 0 = 0
```

## 3. `rel-departure`

**In plain words:** For one cell, only its relative distance beyond the surface (distance divided by its remaining height below the top point) matters.

- File: `theory/proofs/lean/Obelisk/RelDeparture.lean`, blob `4bbae261325d`, added in `02536b9 2026-10-20`, unchanged since (last change `02536b9`).
- Claim map: id `rel-departure`, status `proved`.
- Evidence: `05-RelDepartureAxioms.txt`, `reproduce-final.log`; every declaration below: axioms `propext`, `Classical.choice`, `Quot.sound` only.

Exact statements:

```lean
/-- `segA h d = aOf (d / (1 - h))`: the reduced parameter only depends on relative departure. -/
lemma segA_eq_aOf (h d : ℝ) (hh : h < 1) : segA h d = aOf (d / (1 - h)) := by
  unfold segA aOf
  have hne : 1 - h ≠ 0 := (sub_pos.mpr hh).ne'
  have hdenom : ((1 - h) + d) / (1 - h) = 1 + d / (1 - h) := by
    rw [add_div, div_self hne]
  rw [← hdenom]
  rw [one_div, inv_div]

/-- Relative departure is positive when departure is positive and height is below 1. -/
lemma relDeparture_pos (p : Place) (hh : p.height < 1) (hd : 0 < p.departure) :
    0 < p.departure / (1 - p.height) :=
  div_pos hd (sub_pos.mpr hh)

/-! ## 2. Zero departure: the expression sits on the cone and carves nothing -/

/-- A zero-departure expression is exactly on the cone surface. -/
lemma toPoint_in_cone_of_departure_zero (p : Place) (hd0 : p.departure = 0) : toPoint p ∈ cone := by
  unfold cone toPoint
  unfold Place.departure coneRadius at hd0
  refine ⟨p.height_mem.1, p.height_mem.2, ?_⟩
  have haxis : p.axisDist = 1 - p.height := by linarith
  have hnorm : ‖p.axisDist • dirVec p.direction‖ = 1 - p.height := by
    rw [haxis]
    rw [norm_smul, norm_dirVec, mul_one]
    rw [Real.norm_eq_abs, abs_of_nonneg (sub_nonneg.mpr p.height_mem.2)]
  exact le_of_eq hnorm

/-- A zero-departure expression carves nothing: its interior share is `0`. -/
lemma iotaE_eq_zero_of_departure_zero (p : Place) (hd0 : p.departure = 0) : iotaE {toPoint p} = 0 := by
  unfold iotaE irv
  have hsubset : ({toPoint p} : Set Point) ⊆ cone := by
    intro x hx
    rw [Set.mem_singleton_iff.mp hx]
    exact toPoint_in_cone_of_departure_zero p hd0
  rw [exprInterior_eq_cone_of_subset hsubset]
  have hdiff : cone \ cone = (∅ : Set Point) := by
    ext x; simp
  rw [hdiff, measure_empty]
  norm_num

/-! ## 3. The main theorem -/

/-- **Milestone 1.** For an expression at height `h < 1` with departure `d ≥ 0` in any
direction, its interior share equals `F (d / (1 - h))`, the canonical height-`0` share at
relative departure `d / (1 - h)`. -/
theorem interior_share_relDep (p : Place) (hp : p.Outside) (hh : p.height < 1) (hd : 0 ≤ p.departure) :
    iotaE {toPoint p} = F (p.departure / (1 - p.height))
```

## 4. `rel-departure-recovery`

**In plain words:** The room carved by one cell grows strictly with its relative distance, so two single cells carving the same room have the same relative distance (one cell at a time; not for groups). Also proved: at equal heights they have the same distance.

- File: `theory/proofs/lean/Obelisk/RelDepartureRecovery.lean`, blob `b316659b11af`, added in `02536b9 2026-10-20`, unchanged since (last change `02536b9`).
- Claim map: id `rel-departure-recovery`, status `proved`.
- Evidence: `reproduce-final.log`; every declaration below: axioms `propext`, `Classical.choice`, `Quot.sound` only.
- Flag carried from the 22 October list: `departure_eq_of_height_eq_of_interior_share_eq` presupposes equal heights at two moments, which since Will's 22 October words is a coincidence, not a rule.

Exact statements:

```lean
/-- The single-expression interior share is strictly increasing on nonnegative relative
 departures, including the zero endpoint. -/
theorem strictMonoOn_F : StrictMonoOn F (Set.Ici (0 : ℝ))
```
```lean
/-- The single-expression interior share is strictly increasing on nonnegative relative
 departures, including the zero endpoint. -/
theorem strictMonoOn_F : StrictMonoOn F (Set.Ici (0 : ℝ)) := by
  have hG : StrictMonoOn G (Set.Ici (0 : ℝ)) := by
    apply strictMonoOn_of_deriv_pos (convex_Ici (0 : ℝ)) continuousOn_G
    intro ρ hρ
    have hpos : 0 < ρ := by
      simpa only [interior_Ici, Set.mem_Ioi] using hρ
    have ha0 := aOf_pos ρ hpos.le
    have ha1 := aOf_lt_one ρ hpos
    have hsq : aOf ρ ^ 2 < 1 := by
      rw [sq_lt_one_iff_abs_lt_one, abs_of_pos ha0]
      exact ha1
    have hsqrt : 0 < Real.sqrt (1 - aOf ρ ^ 2) :=
      Real.sqrt_pos.2 (sub_pos.mpr hsq)
    rw [deriv_G ρ hpos]
    positivity
  intro ρ₁ hρ₁ ρ₂ hρ₂ hlt
  rw [F_eq_G' ρ₁ hρ₁, F_eq_G' ρ₂ hρ₂]
  exact hG hρ₁ hρ₂ hlt

/-- The single-expression interior share is injective on nonnegative relative departures. -/
theorem injOn_F : Set.InjOn F (Set.Ici (0 : ℝ))
```
```lean
/-- The single-expression interior share is strictly increasing on nonnegative relative
 departures, including the zero endpoint. -/
theorem strictMonoOn_F : StrictMonoOn F (Set.Ici (0 : ℝ)) := by
  have hG : StrictMonoOn G (Set.Ici (0 : ℝ)) := by
    apply strictMonoOn_of_deriv_pos (convex_Ici (0 : ℝ)) continuousOn_G
    intro ρ hρ
    have hpos : 0 < ρ := by
      simpa only [interior_Ici, Set.mem_Ioi] using hρ
    have ha0 := aOf_pos ρ hpos.le
    have ha1 := aOf_lt_one ρ hpos
    have hsq : aOf ρ ^ 2 < 1 := by
      rw [sq_lt_one_iff_abs_lt_one, abs_of_pos ha0]
      exact ha1
    have hsqrt : 0 < Real.sqrt (1 - aOf ρ ^ 2) :=
      Real.sqrt_pos.2 (sub_pos.mpr hsq)
    rw [deriv_G ρ hpos]
    positivity
  intro ρ₁ hρ₁ ρ₂ hρ₂ hlt
  rw [F_eq_G' ρ₁ hρ₁, F_eq_G' ρ₂ hρ₂]
  exact hG hρ₁ hρ₂ hlt

/-- The single-expression interior share is injective on nonnegative relative departures. -/
theorem injOn_F : Set.InjOn F (Set.Ici (0 : ℝ)) :=
  strictMonoOn_F.injOn

/-- Equal single-expression interior shares recover equal relative departures, without
requiring equal heights or directions. Zero departure is included. -/
theorem relDeparture_eq_of_interior_share_eq
    (p q : Place) (hp : p.Outside) (hq : q.Outside)
    (hph : p.height < 1) (hqh : q.height < 1)
    (hpd : 0 ≤ p.departure) (hqd : 0 ≤ q.departure)
    (hshare : iotaE {toPoint p} = iotaE {toPoint q}) :
    p.departure / (1 - p.height) = q.departure / (1 - q.height)
```
```lean
/-- The single-expression interior share is strictly increasing on nonnegative relative
 departures, including the zero endpoint. -/
theorem strictMonoOn_F : StrictMonoOn F (Set.Ici (0 : ℝ)) := by
  have hG : StrictMonoOn G (Set.Ici (0 : ℝ)) := by
    apply strictMonoOn_of_deriv_pos (convex_Ici (0 : ℝ)) continuousOn_G
    intro ρ hρ
    have hpos : 0 < ρ := by
      simpa only [interior_Ici, Set.mem_Ioi] using hρ
    have ha0 := aOf_pos ρ hpos.le
    have ha1 := aOf_lt_one ρ hpos
    have hsq : aOf ρ ^ 2 < 1 := by
      rw [sq_lt_one_iff_abs_lt_one, abs_of_pos ha0]
      exact ha1
    have hsqrt : 0 < Real.sqrt (1 - aOf ρ ^ 2) :=
      Real.sqrt_pos.2 (sub_pos.mpr hsq)
    rw [deriv_G ρ hpos]
    positivity
  intro ρ₁ hρ₁ ρ₂ hρ₂ hlt
  rw [F_eq_G' ρ₁ hρ₁, F_eq_G' ρ₂ hρ₂]
  exact hG hρ₁ hρ₂ hlt

/-- The single-expression interior share is injective on nonnegative relative departures. -/
theorem injOn_F : Set.InjOn F (Set.Ici (0 : ℝ)) :=
  strictMonoOn_F.injOn

/-- Equal single-expression interior shares recover equal relative departures, without
requiring equal heights or directions. Zero departure is included. -/
theorem relDeparture_eq_of_interior_share_eq
    (p q : Place) (hp : p.Outside) (hq : q.Outside)
    (hph : p.height < 1) (hqh : q.height < 1)
    (hpd : 0 ≤ p.departure) (hqd : 0 ≤ q.departure)
    (hshare : iotaE {toPoint p} = iotaE {toPoint q}) :
    p.departure / (1 - p.height) = q.departure / (1 - q.height) := by
  apply injOn_F (div_nonneg hpd (sub_pos.mpr hph).le)
    (div_nonneg hqd (sub_pos.mpr hqh).le)
  rw [← interior_share_relDep p hp hph hpd, ← interior_share_relDep q hq hqh hqd]
  exact hshare

/-- At equal heights below one, equal single-expression interior shares recover equal
 departures. No configuration uniqueness is claimed. -/
theorem departure_eq_of_height_eq_of_interior_share_eq
    (p q : Place) (hp : p.Outside) (hq : q.Outside)
    (hph : p.height < 1) (hqh : q.height < 1)
    (hpd : 0 ≤ p.departure) (hqd : 0 ≤ q.departure)
    (hheight : p.height = q.height)
    (hshare : iotaE {toPoint p} = iotaE {toPoint q}) :
    p.departure = q.departure
```

## 5. `boundary`

**In plain words:** The room carved by one cell tends to half the cone as its relative distance grows. Also proved: a point at the top point's own height, off the axis, carves exactly half; by your 22 October words such a point is not a cell.

- File: `theory/proofs/lean/Obelisk/Boundary.lean`, blob `ed0957b7a290`, added in `02536b9 2026-10-20`, unchanged since (last change `02536b9`).
- Claim map: id `boundary`, status `proved`.
- Evidence: `reproduce-final.log`; every declaration below: axioms `propext`, `Classical.choice`, `Quot.sound` only.
- Flag carried from the 22 October list: `interior_share_top` is about a point at the top point's own height, which by Will's 22 October words ("sliding straight out would constitute another A altogether") is not a cell.

Exact statements:

```lean
/-- The set of points whose horizontal part is orthogonal to a fixed nonzero `n` has measure
zero (it lies in a proper subspace times the height line). -/
lemma plane_null {n : Plane} (hn : n ≠ 0) : volume {q : Point | inner ℝ q.1 n = 0} = 0 := by
  set S : Submodule ℝ Plane := LinearMap.ker (innerₛₗ ℝ n) with hS
  have hne : S ≠ ⊤ := by
    intro h
    have hmem : n ∈ S := by rw [h]; exact Submodule.mem_top
    rw [hS, LinearMap.mem_ker, innerₛₗ_apply_apply, real_inner_self_eq_norm_sq] at hmem
    have := norm_pos_iff.2 hn
    nlinarith
  have h0 : volume (S : Set Plane) = 0 := Measure.addHaar_submodule volume S hne
  have hsub : {q : Point | inner ℝ q.1 n = 0} ⊆ (S : Set Plane) ×ˢ (Set.univ : Set ℝ) := by
    intro q hq
    refine ⟨?_, Set.mem_univ _⟩
    show q.1 ∈ S
    rw [hS, LinearMap.mem_ker, innerₛₗ_apply_apply, real_inner_comm]
    exact hq
  refine measure_mono_null hsub ?_
  rw [Measure.volume_eq_prod, Measure.prod_prod, h0, zero_mul]

/-! ## 2. The carved region of a top-height point is a half-cone -/

/-- For a point at height `1`, the pairing loses its vertical term, so the carved region is
the part of the cone on the far side of the vertical plane orthogonal to `p.1`. -/
theorem carved_top_eq {p : Point} (hp : p.2 = 1) :
    cone \ exprInterior {p} = {q | q ∈ cone ∧ inner ℝ q.1 p.1 < 0} := by
  ext q
  rw [mem_carved_single]
  have e : pair (fromA q) (fromA p) = inner ℝ q.1 p.1 := by
    change inner ℝ q.1 p.1 + (1 - q.2) * (1 - p.2) = inner ℝ q.1 p.1
    rw [hp]; ring
  rw [e]; rfl

/-! ## 3. At height `1`, one expression carves exactly half (point form) -/

/-- **At height `1`, one off-axis point carves exactly half of the interior.** Re-declared
from the research archive (`lean-test/Obelisk/Deep2/G4.lean:895`) against this tree's `iotaE`.
The carved region and its mirror image across the axis are disjoint, have equal volume, and
together with a null plane cover the cone; `carved_single_le_half` gives the other half. -/
theorem iotaE_top_half {p : Point} (hp : p.2 = 1) (hr : p.1 ≠ 0) : iotaE {p} = 1 / 2 := by
  have hK : MeasurableSet (cone \ exprInterior {p}) :=
    cone_isClosed.measurableSet.diff
      (by rw [exprInterior_eq_dualIn]; exact (dualIn_isClosed _).measurableSet)
  have hpre : volume (mirror ⁻¹' (cone \ exprInterior {p})) = volume (cone \ exprInterior {p}) :=
    mirror_measurePreserving.measure_preimage hK.nullMeasurableSet
  have hcover : cone ⊆ (cone \ exprInterior {p}) ∪ (mirror ⁻¹' (cone \ exprInterior {p})) ∪
      {q : Point | inner ℝ q.1 p.1 = 0} := by
    intro q hq
    rcases lt_trichotomy (inner ℝ q.1 p.1) 0 with h | h | h
    · left; left; rw [carved_top_eq hp]; exact ⟨hq, h⟩
    · right; exact h
    · left; right
      rw [Set.mem_preimage, carved_top_eq hp]
      refine ⟨?_, ?_⟩
      · obtain ⟨a, b, c⟩ := hq
        refine ⟨a, b, ?_⟩
        show ‖-q.1‖ ≤ 1 - q.2
        rw [norm_neg]; exact c
      · show inner ℝ (-q.1) p.1 < 0
        rw [inner_neg_left]; linarith
  have hle : volume cone ≤ 2 * volume (cone \ exprInterior {p}) := by
    calc volume cone ≤ volume ((cone \ exprInterior {p}) ∪ (mirror ⁻¹' (cone \ exprInterior {p}))
          ∪ {q : Point | inner ℝ q.1 p.1 = 0}) := measure_mono hcover
      _ ≤ volume (cone \ exprInterior {p}) + volume (mirror ⁻¹' (cone \ exprInterior {p})) +
          volume {q : Point | inner ℝ q.1 p.1 = 0} :=
          (measure_union_le _ _).trans (add_le_add_left (measure_union_le _ _) _)
      _ = 2 * volume (cone \ exprInterior {p}) := by rw [hpre, plane_null hr, add_zero, two_mul]
  have hge := carved_single_le_half p (show p ∈ slab from ⟨by rw [hp]; norm_num, le_of_eq hp⟩)
  have heq : 2 * volume (cone \ exprInterior {p}) = volume cone := le_antisymm hge hle
  have hreal := congrArg ENNReal.toReal heq
  rw [ENNReal.toReal_mul, volume_cone, ENNReal.toReal_ofReal (by positivity)] at hreal
  have h2 : (2 : ENNReal).toReal = 2 := by norm_num
  rw [h2] at hreal
  unfold iotaE irv
  rw [div_eq_iff (by positivity)]
  linarith

/-! ## 4. Deliverable 1: an expression at height `1` with positive departure has share `1/2` -/

/-- At height `1` the cone radius is `0`, so departure is the axis distance itself. -/
lemma departure_top (p : Place) (h1 : p.height = 1) : p.departure = p.axisDist := by
  unfold Place.departure coneRadius
  rw [h1]; ring

/-- A height-`1` place with positive departure is a legitimate expression position: on or
beyond the surface and not at the apex. -/
lemma Outside_of_top (p : Place) (h1 : p.height = 1) (hd : 0 < p.departure) : p.Outside := by
  rw [departure_top p h1] at hd
  unfold Place.Outside coneRadius
  rw [h1]
  exact ⟨by linarith, fun h => by linarith [h.2]⟩

/-- **An expression at height `1` with positive departure has interior share exactly `1/2`**,
in every direction and for every positive departure. -/
theorem interior_share_top (p : Place) (h1 : p.height = 1) (hd : 0 < p.departure) :
    iotaE {toPoint p} = 1 / 2
```
```lean
/-- The set of points whose horizontal part is orthogonal to a fixed nonzero `n` has measure
zero (it lies in a proper subspace times the height line). -/
lemma plane_null {n : Plane} (hn : n ≠ 0) : volume {q : Point | inner ℝ q.1 n = 0} = 0 := by
  set S : Submodule ℝ Plane := LinearMap.ker (innerₛₗ ℝ n) with hS
  have hne : S ≠ ⊤ := by
    intro h
    have hmem : n ∈ S := by rw [h]; exact Submodule.mem_top
    rw [hS, LinearMap.mem_ker, innerₛₗ_apply_apply, real_inner_self_eq_norm_sq] at hmem
    have := norm_pos_iff.2 hn
    nlinarith
  have h0 : volume (S : Set Plane) = 0 := Measure.addHaar_submodule volume S hne
  have hsub : {q : Point | inner ℝ q.1 n = 0} ⊆ (S : Set Plane) ×ˢ (Set.univ : Set ℝ) := by
    intro q hq
    refine ⟨?_, Set.mem_univ _⟩
    show q.1 ∈ S
    rw [hS, LinearMap.mem_ker, innerₛₗ_apply_apply, real_inner_comm]
    exact hq
  refine measure_mono_null hsub ?_
  rw [Measure.volume_eq_prod, Measure.prod_prod, h0, zero_mul]

/-! ## 2. The carved region of a top-height point is a half-cone -/

/-- For a point at height `1`, the pairing loses its vertical term, so the carved region is
the part of the cone on the far side of the vertical plane orthogonal to `p.1`. -/
theorem carved_top_eq {p : Point} (hp : p.2 = 1) :
    cone \ exprInterior {p} = {q | q ∈ cone ∧ inner ℝ q.1 p.1 < 0} := by
  ext q
  rw [mem_carved_single]
  have e : pair (fromA q) (fromA p) = inner ℝ q.1 p.1 := by
    change inner ℝ q.1 p.1 + (1 - q.2) * (1 - p.2) = inner ℝ q.1 p.1
    rw [hp]; ring
  rw [e]; rfl

/-! ## 3. At height `1`, one expression carves exactly half (point form) -/

/-- **At height `1`, one off-axis point carves exactly half of the interior.** Re-declared
from the research archive (`lean-test/Obelisk/Deep2/G4.lean:895`) against this tree's `iotaE`.
The carved region and its mirror image across the axis are disjoint, have equal volume, and
together with a null plane cover the cone; `carved_single_le_half` gives the other half. -/
theorem iotaE_top_half {p : Point} (hp : p.2 = 1) (hr : p.1 ≠ 0) : iotaE {p} = 1 / 2 := by
  have hK : MeasurableSet (cone \ exprInterior {p}) :=
    cone_isClosed.measurableSet.diff
      (by rw [exprInterior_eq_dualIn]; exact (dualIn_isClosed _).measurableSet)
  have hpre : volume (mirror ⁻¹' (cone \ exprInterior {p})) = volume (cone \ exprInterior {p}) :=
    mirror_measurePreserving.measure_preimage hK.nullMeasurableSet
  have hcover : cone ⊆ (cone \ exprInterior {p}) ∪ (mirror ⁻¹' (cone \ exprInterior {p})) ∪
      {q : Point | inner ℝ q.1 p.1 = 0} := by
    intro q hq
    rcases lt_trichotomy (inner ℝ q.1 p.1) 0 with h | h | h
    · left; left; rw [carved_top_eq hp]; exact ⟨hq, h⟩
    · right; exact h
    · left; right
      rw [Set.mem_preimage, carved_top_eq hp]
      refine ⟨?_, ?_⟩
      · obtain ⟨a, b, c⟩ := hq
        refine ⟨a, b, ?_⟩
        show ‖-q.1‖ ≤ 1 - q.2
        rw [norm_neg]; exact c
      · show inner ℝ (-q.1) p.1 < 0
        rw [inner_neg_left]; linarith
  have hle : volume cone ≤ 2 * volume (cone \ exprInterior {p}) := by
    calc volume cone ≤ volume ((cone \ exprInterior {p}) ∪ (mirror ⁻¹' (cone \ exprInterior {p}))
          ∪ {q : Point | inner ℝ q.1 p.1 = 0}) := measure_mono hcover
      _ ≤ volume (cone \ exprInterior {p}) + volume (mirror ⁻¹' (cone \ exprInterior {p})) +
          volume {q : Point | inner ℝ q.1 p.1 = 0} :=
          (measure_union_le _ _).trans (add_le_add_left (measure_union_le _ _) _)
      _ = 2 * volume (cone \ exprInterior {p}) := by rw [hpre, plane_null hr, add_zero, two_mul]
  have hge := carved_single_le_half p (show p ∈ slab from ⟨by rw [hp]; norm_num, le_of_eq hp⟩)
  have heq : 2 * volume (cone \ exprInterior {p}) = volume cone := le_antisymm hge hle
  have hreal := congrArg ENNReal.toReal heq
  rw [ENNReal.toReal_mul, volume_cone, ENNReal.toReal_ofReal (by positivity)] at hreal
  have h2 : (2 : ENNReal).toReal = 2 := by norm_num
  rw [h2] at hreal
  unfold iotaE irv
  rw [div_eq_iff (by positivity)]
  linarith

/-! ## 4. Deliverable 1: an expression at height `1` with positive departure has share `1/2` -/

/-- At height `1` the cone radius is `0`, so departure is the axis distance itself. -/
lemma departure_top (p : Place) (h1 : p.height = 1) : p.departure = p.axisDist := by
  unfold Place.departure coneRadius
  rw [h1]; ring

/-- A height-`1` place with positive departure is a legitimate expression position: on or
beyond the surface and not at the apex. -/
lemma Outside_of_top (p : Place) (h1 : p.height = 1) (hd : 0 < p.departure) : p.Outside := by
  rw [departure_top p h1] at hd
  unfold Place.Outside coneRadius
  rw [h1]
  exact ⟨by linarith, fun h => by linarith [h.2]⟩

/-- **An expression at height `1` with positive departure has interior share exactly `1/2`**,
in every direction and for every positive departure. -/
theorem interior_share_top (p : Place) (h1 : p.height = 1) (hd : 0 < p.departure) :
    iotaE {toPoint p} = 1 / 2 := by
  apply iotaE_top_half
  · show p.height = 1
    exact h1
  · show p.axisDist • dirVec p.direction ≠ 0
    have hr : p.axisDist ≠ 0 := by
      rw [departure_top p h1] at hd
      exact hd.ne'
    have hv : dirVec p.direction ≠ 0 := by
      intro h0
      have hn := norm_dirVec p.direction
      rw [h0, norm_zero] at hn
      norm_num at hn
    exact smul_ne_zero hr hv

/-! ## 5. Deliverable 2: `F ρ → 1/2` as `ρ → ∞` -/

/-- The reduced parameter `aOf ρ = 1 / (1 + ρ)` tends to `0` at infinity. -/
lemma aOf_tendsto_zero : Tendsto aOf atTop (𝓝 0) := by
  have h1 : Tendsto (fun ρ : ℝ => 1 + ρ) atTop atTop :=
    tendsto_atTop_add_const_left atTop (1 : ℝ) tendsto_id
  have h2 := h1.inv_tendsto_atTop
  refine h2.congr (fun ρ => ?_)
  show (1 + ρ)⁻¹ = aOf ρ
  rw [aOf, one_div]

/-- The segment-area term is continuous. -/
lemma continuous_g : Continuous g := by
  unfold g
  fun_prop

/-- `g 0 = π / 2`: a half disc. -/
lemma g_zero : g 0 = π / 2 := by
  unfold g
  simp [Real.arccos_zero]

/-- The analytic share `G` tends to `1/2` at infinity. -/
lemma G_tendsto_half : Tendsto G atTop (𝓝 (1 / 2)) := by
  have hg0π : g 0 / π = 1 / 2 := by
    rw [g_zero, div_eq_iff Real.pi_ne_zero]
    ring
  have h := ((continuous_g.tendsto 0).comp aOf_tendsto_zero).div_const π
  rw [hg0π] at h
  exact h

/-- **The canonical interior share tends to `1/2` as the relative departure tends to
infinity**: `lim_{ρ → ∞} F ρ = 1 / 2`. -/
theorem F_tendsto_half : Tendsto F atTop (𝓝 (1 / 2))
```
```lean
/-- The set of points whose horizontal part is orthogonal to a fixed nonzero `n` has measure
zero (it lies in a proper subspace times the height line). -/
lemma plane_null {n : Plane} (hn : n ≠ 0) : volume {q : Point | inner ℝ q.1 n = 0} = 0 := by
  set S : Submodule ℝ Plane := LinearMap.ker (innerₛₗ ℝ n) with hS
  have hne : S ≠ ⊤ := by
    intro h
    have hmem : n ∈ S := by rw [h]; exact Submodule.mem_top
    rw [hS, LinearMap.mem_ker, innerₛₗ_apply_apply, real_inner_self_eq_norm_sq] at hmem
    have := norm_pos_iff.2 hn
    nlinarith
  have h0 : volume (S : Set Plane) = 0 := Measure.addHaar_submodule volume S hne
  have hsub : {q : Point | inner ℝ q.1 n = 0} ⊆ (S : Set Plane) ×ˢ (Set.univ : Set ℝ) := by
    intro q hq
    refine ⟨?_, Set.mem_univ _⟩
    show q.1 ∈ S
    rw [hS, LinearMap.mem_ker, innerₛₗ_apply_apply, real_inner_comm]
    exact hq
  refine measure_mono_null hsub ?_
  rw [Measure.volume_eq_prod, Measure.prod_prod, h0, zero_mul]

/-! ## 2. The carved region of a top-height point is a half-cone -/

/-- For a point at height `1`, the pairing loses its vertical term, so the carved region is
the part of the cone on the far side of the vertical plane orthogonal to `p.1`. -/
theorem carved_top_eq {p : Point} (hp : p.2 = 1) :
    cone \ exprInterior {p} = {q | q ∈ cone ∧ inner ℝ q.1 p.1 < 0} := by
  ext q
  rw [mem_carved_single]
  have e : pair (fromA q) (fromA p) = inner ℝ q.1 p.1 := by
    change inner ℝ q.1 p.1 + (1 - q.2) * (1 - p.2) = inner ℝ q.1 p.1
    rw [hp]; ring
  rw [e]; rfl

/-! ## 3. At height `1`, one expression carves exactly half (point form) -/

/-- **At height `1`, one off-axis point carves exactly half of the interior.** Re-declared
from the research archive (`lean-test/Obelisk/Deep2/G4.lean:895`) against this tree's `iotaE`.
The carved region and its mirror image across the axis are disjoint, have equal volume, and
together with a null plane cover the cone; `carved_single_le_half` gives the other half. -/
theorem iotaE_top_half {p : Point} (hp : p.2 = 1) (hr : p.1 ≠ 0) : iotaE {p} = 1 / 2 := by
  have hK : MeasurableSet (cone \ exprInterior {p}) :=
    cone_isClosed.measurableSet.diff
      (by rw [exprInterior_eq_dualIn]; exact (dualIn_isClosed _).measurableSet)
  have hpre : volume (mirror ⁻¹' (cone \ exprInterior {p})) = volume (cone \ exprInterior {p}) :=
    mirror_measurePreserving.measure_preimage hK.nullMeasurableSet
  have hcover : cone ⊆ (cone \ exprInterior {p}) ∪ (mirror ⁻¹' (cone \ exprInterior {p})) ∪
      {q : Point | inner ℝ q.1 p.1 = 0} := by
    intro q hq
    rcases lt_trichotomy (inner ℝ q.1 p.1) 0 with h | h | h
    · left; left; rw [carved_top_eq hp]; exact ⟨hq, h⟩
    · right; exact h
    · left; right
      rw [Set.mem_preimage, carved_top_eq hp]
      refine ⟨?_, ?_⟩
      · obtain ⟨a, b, c⟩ := hq
        refine ⟨a, b, ?_⟩
        show ‖-q.1‖ ≤ 1 - q.2
        rw [norm_neg]; exact c
      · show inner ℝ (-q.1) p.1 < 0
        rw [inner_neg_left]; linarith
  have hle : volume cone ≤ 2 * volume (cone \ exprInterior {p}) := by
    calc volume cone ≤ volume ((cone \ exprInterior {p}) ∪ (mirror ⁻¹' (cone \ exprInterior {p}))
          ∪ {q : Point | inner ℝ q.1 p.1 = 0}) := measure_mono hcover
      _ ≤ volume (cone \ exprInterior {p}) + volume (mirror ⁻¹' (cone \ exprInterior {p})) +
          volume {q : Point | inner ℝ q.1 p.1 = 0} :=
          (measure_union_le _ _).trans (add_le_add_left (measure_union_le _ _) _)
      _ = 2 * volume (cone \ exprInterior {p}) := by rw [hpre, plane_null hr, add_zero, two_mul]
  have hge := carved_single_le_half p (show p ∈ slab from ⟨by rw [hp]; norm_num, le_of_eq hp⟩)
  have heq : 2 * volume (cone \ exprInterior {p}) = volume cone := le_antisymm hge hle
  have hreal := congrArg ENNReal.toReal heq
  rw [ENNReal.toReal_mul, volume_cone, ENNReal.toReal_ofReal (by positivity)] at hreal
  have h2 : (2 : ENNReal).toReal = 2 := by norm_num
  rw [h2] at hreal
  unfold iotaE irv
  rw [div_eq_iff (by positivity)]
  linarith

/-! ## 4. Deliverable 1: an expression at height `1` with positive departure has share `1/2` -/

/-- At height `1` the cone radius is `0`, so departure is the axis distance itself. -/
lemma departure_top (p : Place) (h1 : p.height = 1) : p.departure = p.axisDist := by
  unfold Place.departure coneRadius
  rw [h1]; ring

/-- A height-`1` place with positive departure is a legitimate expression position: on or
beyond the surface and not at the apex. -/
lemma Outside_of_top (p : Place) (h1 : p.height = 1) (hd : 0 < p.departure) : p.Outside := by
  rw [departure_top p h1] at hd
  unfold Place.Outside coneRadius
  rw [h1]
  exact ⟨by linarith, fun h => by linarith [h.2]⟩

/-- **An expression at height `1` with positive departure has interior share exactly `1/2`**,
in every direction and for every positive departure. -/
theorem interior_share_top (p : Place) (h1 : p.height = 1) (hd : 0 < p.departure) :
    iotaE {toPoint p} = 1 / 2 := by
  apply iotaE_top_half
  · show p.height = 1
    exact h1
  · show p.axisDist • dirVec p.direction ≠ 0
    have hr : p.axisDist ≠ 0 := by
      rw [departure_top p h1] at hd
      exact hd.ne'
    have hv : dirVec p.direction ≠ 0 := by
      intro h0
      have hn := norm_dirVec p.direction
      rw [h0, norm_zero] at hn
      norm_num at hn
    exact smul_ne_zero hr hv

/-! ## 5. Deliverable 2: `F ρ → 1/2` as `ρ → ∞` -/

/-- The reduced parameter `aOf ρ = 1 / (1 + ρ)` tends to `0` at infinity. -/
lemma aOf_tendsto_zero : Tendsto aOf atTop (𝓝 0) := by
  have h1 : Tendsto (fun ρ : ℝ => 1 + ρ) atTop atTop :=
    tendsto_atTop_add_const_left atTop (1 : ℝ) tendsto_id
  have h2 := h1.inv_tendsto_atTop
  refine h2.congr (fun ρ => ?_)
  show (1 + ρ)⁻¹ = aOf ρ
  rw [aOf, one_div]

/-- The segment-area term is continuous. -/
lemma continuous_g : Continuous g := by
  unfold g
  fun_prop

/-- `g 0 = π / 2`: a half disc. -/
lemma g_zero : g 0 = π / 2 := by
  unfold g
  simp [Real.arccos_zero]

/-- The analytic share `G` tends to `1/2` at infinity. -/
lemma G_tendsto_half : Tendsto G atTop (𝓝 (1 / 2)) := by
  have hg0π : g 0 / π = 1 / 2 := by
    rw [g_zero, div_eq_iff Real.pi_ne_zero]
    ring
  have h := ((continuous_g.tendsto 0).comp aOf_tendsto_zero).div_const π
  rw [hg0π] at h
  exact h

/-- **The canonical interior share tends to `1/2` as the relative departure tends to
infinity**: `lim_{ρ → ∞} F ρ = 1 / 2`. -/
theorem F_tendsto_half : Tendsto F atTop (𝓝 (1 / 2)) := by
  have hGF : G =ᶠ[atTop] F :=
    (eventually_ge_atTop (0 : ℝ)).mono (fun ρ hρ => (F_eq_G' ρ hρ).symm)
  exact G_tendsto_half.congr' hGF

/-! ## 6. Deliverable 3: the two results side by side, connected only by their statements -/

/-- The relative-departure expression is **not** an instance at height `1`: there the quotient
`departure / (1 - height)` is `d / 0`, which Lean evaluates to `0`, so the literal expression
`F (departure / (1 - height))` is `F 0 = 0`, not the share `1/2` of `interior_share_top`. This
is a remark about the formula's domain (the hypothesis `height < 1` of
`interior_share_relDep`), not a statement about any interior share. -/
lemma relDep_formula_degenerate_at_top (p : Place) (h1 : p.height = 1) :
    F (p.departure / (1 - p.height)) = 0 := by
  rw [h1, sub_self, div_zero, F_zero]

/-- **Boundary behaviour of the single-expression interior share, both sides stated exactly.**
(i) Below the top (`height < 1`, `departure ≥ 0`) the share is `F` of the relative departure
(`interior_share_relDep`); (ii) `F` tends to `1/2` as the relative departure tends to infinity
(`F_tendsto_half`); (iii) at the top (`height = 1`, `departure > 0`) the share is exactly `1/2`
(`interior_share_top`). The height hypotheses of (i) and (iii) are disjoint; nothing is stated
about `iotaE {toPoint p}` as `p.height → 1`, and no continuous extension through A is claimed. -/
theorem interior_share_boundary :
    (∀ p : Place, p.Outside → p.height < 1 → 0 ≤ p.departure →
        iotaE {toPoint p} = F (p.departure / (1 - p.height))) ∧
    Tendsto F atTop (𝓝 (1 / 2)) ∧
    (∀ p : Place, p.height = 1 → 0 < p.departure → iotaE {toPoint p} = 1 / 2)
```

## 6. `arrangement`

**In plain words:** Two cells together carve the union of what each carves alone: the larger of the two when they face the same way, the sum when they face opposite ways; no rule using only the two single amounts gives the joint amount.

- File: `theory/proofs/lean/Obelisk/Arrangement.lean`, blob `453e0e619425`, added in `02536b9 2026-10-20`, unchanged since (last change `02536b9`).
- Claim map: id `arrangement`, status `proved`.
- Evidence: `reproduce-final.log`; every declaration below: axioms `propext`, `Classical.choice`, `Quot.sound` only.

Exact statements:

```lean
/-- **Union reduction.** The carved region of two expressions is the union of the carved regions
of each. -/
theorem carved_union_pair (P Q : Point) :
    cone \ exprInterior {P, Q} = (cone \ exprInterior {P}) ∪ (cone \ exprInterior {Q}) := by
  rw [carved_eq_iUnion ({P, Q} : Set Point)]
  exact Set.biUnion_pair P Q (fun p => cone \ exprInterior {p})

lemma carved_single_measurableSet (P : Point) : MeasurableSet (cone \ exprInterior {P}) :=
  cone_isClosed.measurableSet.diff
    (by rw [exprInterior_eq_dualIn]; exact (dualIn_isClosed _).measurableSet)

/-- A larger single carved region, a larger singleton share. -/
lemma iotaE_single_mono {P Q : Point}
    (h : cone \ exprInterior {P} ⊆ cone \ exprInterior {Q}) : iotaE {P} ≤ iotaE {Q} := by
  unfold iotaE irv
  exact div_le_div_of_nonneg_right
    (ENNReal.toReal_mono (carved_finite _) (measure_mono h)) (by positivity)

/-! ## 2. Same direction: the carved regions are nested -/

/-- **Nesting.** Two expressions in the same direction: the carved region of the one with the
smaller relative departure `d / (1 - h)` lies inside the carved region of the other. -/
theorem carved_subset_of_same_dir (p q : Place) (hdir : p.direction = q.direction)
    (hhp : p.height < 1) (hhq : q.height < 1) (hrp : 0 < p.axisDist) (hrq : 0 < q.axisDist)
    (hle : p.departure / (1 - p.height) ≤ q.departure / (1 - q.height)) :
    cone \ exprInterior {toPoint p} ⊆ cone \ exprInterior {toPoint q} := by
  intro x hx
  rw [mem_carved_single] at hx ⊢
  refine ⟨hx.1, ?_⟩
  have hx1 : 0 ≤ 1 - x.2 := sub_nonneg.mpr hx.1.2.1
  have h1p : 0 < 1 - p.height := sub_pos.mpr hhp
  have h1q : 0 < 1 - q.height := sub_pos.mpr hhq
  have hcross : p.axisDist * (1 - q.height) ≤ q.axisDist * (1 - p.height) := by
    rw [div_le_div_iff₀ h1p h1q] at hle
    unfold Place.departure coneRadius at hle
    nlinarith [hle]
  have hp := hx.2
  rw [carved_pair x p, real_inner_smul_right] at hp
  rw [carved_pair x q, real_inner_smul_right, ← hdir]
  set t := inner ℝ x.1 (dirVec p.direction) with ht
  have hA : 0 < q.axisDist * -(p.axisDist * t + (1 - x.2) * (1 - p.height)) :=
    mul_pos hrq (neg_pos.mpr hp)
  have hB : (1 - x.2) * (p.axisDist * (1 - q.height)) ≤
      (1 - x.2) * (q.axisDist * (1 - p.height)) :=
    mul_le_mul_of_nonneg_left hcross hx1
  have hC : p.axisDist * (q.axisDist * t + (1 - x.2) * (1 - q.height)) < 0 := by
    nlinarith [hA, hB]
  by_contra hcon
  have := mul_nonneg hrp.le (not_lt.mp hcon)
  linarith

/-- **Same direction: the joint share is the maximum of the singleton shares.** -/
theorem iotaE_pair_same_dir (p q : Place) (hp : p.Outside) (hq : q.Outside)
    (hhp : p.height < 1) (hhq : q.height < 1) (hdir : p.direction = q.direction) :
    iotaE {toPoint p, toPoint q} = max (iotaE {toPoint p}) (iotaE {toPoint q}) := by
  have hrp := axisDist_pos_of_outside p hp
  have hrq := axisDist_pos_of_outside q hq
  rcases le_total (p.departure / (1 - p.height)) (q.departure / (1 - q.height)) with hle | hle
  · have hsub := carved_subset_of_same_dir p q hdir hhp hhq hrp hrq hle
    have hmono : iotaE {toPoint p} ≤ iotaE {toPoint q} := iotaE_single_mono hsub
    rw [max_eq_right hmono]
    unfold iotaE irv
    rw [carved_union_pair, Set.union_eq_right.mpr hsub]
  · have hsub := carved_subset_of_same_dir q p hdir.symm hhq hhp hrq hrp hle
    have hmono : iotaE {toPoint q} ≤ iotaE {toPoint p} := iotaE_single_mono hsub
    rw [max_eq_left hmono]
    unfold iotaE irv
    rw [carved_union_pair, Set.union_eq_left.mpr hsub]

/-- Same direction, in terms of the canonical share `F` of the two relative departures. -/
theorem interior_share_pair_same_dir (p q : Place) (hp : p.Outside) (hq : q.Outside)
    (hhp : p.height < 1) (hhq : q.height < 1) (hdir : p.direction = q.direction) :
    iotaE {toPoint p, toPoint q} =
      max (F (p.departure / (1 - p.height))) (F (q.departure / (1 - q.height)))
```
```lean
/-- **Union reduction.** The carved region of two expressions is the union of the carved regions
of each. -/
theorem carved_union_pair (P Q : Point) :
    cone \ exprInterior {P, Q} = (cone \ exprInterior {P}) ∪ (cone \ exprInterior {Q}) := by
  rw [carved_eq_iUnion ({P, Q} : Set Point)]
  exact Set.biUnion_pair P Q (fun p => cone \ exprInterior {p})

lemma carved_single_measurableSet (P : Point) : MeasurableSet (cone \ exprInterior {P}) :=
  cone_isClosed.measurableSet.diff
    (by rw [exprInterior_eq_dualIn]; exact (dualIn_isClosed _).measurableSet)

/-- A larger single carved region, a larger singleton share. -/
lemma iotaE_single_mono {P Q : Point}
    (h : cone \ exprInterior {P} ⊆ cone \ exprInterior {Q}) : iotaE {P} ≤ iotaE {Q} := by
  unfold iotaE irv
  exact div_le_div_of_nonneg_right
    (ENNReal.toReal_mono (carved_finite _) (measure_mono h)) (by positivity)

/-! ## 2. Same direction: the carved regions are nested -/

/-- **Nesting.** Two expressions in the same direction: the carved region of the one with the
smaller relative departure `d / (1 - h)` lies inside the carved region of the other. -/
theorem carved_subset_of_same_dir (p q : Place) (hdir : p.direction = q.direction)
    (hhp : p.height < 1) (hhq : q.height < 1) (hrp : 0 < p.axisDist) (hrq : 0 < q.axisDist)
    (hle : p.departure / (1 - p.height) ≤ q.departure / (1 - q.height)) :
    cone \ exprInterior {toPoint p} ⊆ cone \ exprInterior {toPoint q} := by
  intro x hx
  rw [mem_carved_single] at hx ⊢
  refine ⟨hx.1, ?_⟩
  have hx1 : 0 ≤ 1 - x.2 := sub_nonneg.mpr hx.1.2.1
  have h1p : 0 < 1 - p.height := sub_pos.mpr hhp
  have h1q : 0 < 1 - q.height := sub_pos.mpr hhq
  have hcross : p.axisDist * (1 - q.height) ≤ q.axisDist * (1 - p.height) := by
    rw [div_le_div_iff₀ h1p h1q] at hle
    unfold Place.departure coneRadius at hle
    nlinarith [hle]
  have hp := hx.2
  rw [carved_pair x p, real_inner_smul_right] at hp
  rw [carved_pair x q, real_inner_smul_right, ← hdir]
  set t := inner ℝ x.1 (dirVec p.direction) with ht
  have hA : 0 < q.axisDist * -(p.axisDist * t + (1 - x.2) * (1 - p.height)) :=
    mul_pos hrq (neg_pos.mpr hp)
  have hB : (1 - x.2) * (p.axisDist * (1 - q.height)) ≤
      (1 - x.2) * (q.axisDist * (1 - p.height)) :=
    mul_le_mul_of_nonneg_left hcross hx1
  have hC : p.axisDist * (q.axisDist * t + (1 - x.2) * (1 - q.height)) < 0 := by
    nlinarith [hA, hB]
  by_contra hcon
  have := mul_nonneg hrp.le (not_lt.mp hcon)
  linarith

/-- **Same direction: the joint share is the maximum of the singleton shares.** -/
theorem iotaE_pair_same_dir (p q : Place) (hp : p.Outside) (hq : q.Outside)
    (hhp : p.height < 1) (hhq : q.height < 1) (hdir : p.direction = q.direction) :
    iotaE {toPoint p, toPoint q} = max (iotaE {toPoint p}) (iotaE {toPoint q}) := by
  have hrp := axisDist_pos_of_outside p hp
  have hrq := axisDist_pos_of_outside q hq
  rcases le_total (p.departure / (1 - p.height)) (q.departure / (1 - q.height)) with hle | hle
  · have hsub := carved_subset_of_same_dir p q hdir hhp hhq hrp hrq hle
    have hmono : iotaE {toPoint p} ≤ iotaE {toPoint q} := iotaE_single_mono hsub
    rw [max_eq_right hmono]
    unfold iotaE irv
    rw [carved_union_pair, Set.union_eq_right.mpr hsub]
  · have hsub := carved_subset_of_same_dir q p hdir.symm hhq hhp hrq hrp hle
    have hmono : iotaE {toPoint q} ≤ iotaE {toPoint p} := iotaE_single_mono hsub
    rw [max_eq_left hmono]
    unfold iotaE irv
    rw [carved_union_pair, Set.union_eq_left.mpr hsub]

/-- Same direction, in terms of the canonical share `F` of the two relative departures. -/
theorem interior_share_pair_same_dir (p q : Place) (hp : p.Outside) (hq : q.Outside)
    (hhp : p.height < 1) (hhq : q.height < 1) (hdir : p.direction = q.direction) :
    iotaE {toPoint p, toPoint q} =
      max (F (p.departure / (1 - p.height))) (F (q.departure / (1 - q.height))) := by
  rw [iotaE_pair_same_dir p q hp hq hhp hhq hdir,
    interior_share_relDep p hp hhp (p.departure_nonneg hp),
    interior_share_relDep q hq hhq (q.departure_nonneg hq)]

/-! ## 3. Opposite directions: the carved regions are disjoint -/

/-- Turning a direction by a half-turn negates its unit vector. -/
lemma dirVec_add_pi (θ : Real.Angle) : dirVec (θ + π) = -dirVec θ := by
  ext i
  fin_cases i <;> simp [dirVec, Real.Angle.cos_add_pi, Real.Angle.sin_add_pi]

/-- **Disjointness.** Two expressions in opposite directions carve disjoint regions. The offsets
`(1 - z) * (1 - h)` of the two constraints are kept; only `0 < axisDist` is used. -/
theorem carved_disjoint_of_antipodal (p q : Place) (hdir : q.direction = p.direction + π)
    (hrp : 0 < p.axisDist) (hrq : 0 < q.axisDist) :
    Disjoint (cone \ exprInterior {toPoint p}) (cone \ exprInterior {toPoint q}) := by
  rw [Set.disjoint_left]
  intro x hxp hxq
  rw [mem_carved_single] at hxp hxq
  have hx1 : 0 ≤ 1 - x.2 := sub_nonneg.mpr hxp.1.2.1
  have h1p : 0 ≤ 1 - p.height := sub_nonneg.mpr p.height_mem.2
  have h1q : 0 ≤ 1 - q.height := sub_nonneg.mpr q.height_mem.2
  have hp := hxp.2
  have hq := hxq.2
  rw [carved_pair x p, real_inner_smul_right] at hp
  rw [carved_pair x q, real_inner_smul_right, hdir, dirVec_add_pi, inner_neg_right] at hq
  have hoff_p : 0 ≤ (1 - x.2) * (1 - p.height) := mul_nonneg hx1 h1p
  have hoff_q : 0 ≤ (1 - x.2) * (1 - q.height) := mul_nonneg hx1 h1q
  have ht_neg : inner ℝ x.1 (dirVec p.direction) < 0 := by
    by_contra h
    have := mul_nonneg hrp.le (not_lt.mp h)
    linarith
  have ht_pos : 0 < inner ℝ x.1 (dirVec p.direction) := by
    by_contra h
    have := mul_nonneg hrq.le (neg_nonneg.mpr (not_lt.mp h))
    linarith
  linarith

/-- **Opposite directions: the joint share is the sum of the singleton shares.** -/
theorem iotaE_pair_antipodal (p q : Place) (hp : p.Outside) (hq : q.Outside)
    (hdir : q.direction = p.direction + π) :
    iotaE {toPoint p, toPoint q} = iotaE {toPoint p} + iotaE {toPoint q} := by
  have hdisj := carved_disjoint_of_antipodal p q hdir
    (axisDist_pos_of_outside p hp) (axisDist_pos_of_outside q hq)
  unfold iotaE irv
  rw [carved_union_pair, measure_union hdisj (carved_single_measurableSet _),
    ENNReal.toReal_add (carved_finite _) (carved_finite _), add_div]

/-- Opposite directions, in terms of the canonical share `F` of the two relative departures. -/
theorem interior_share_pair_antipodal (p q : Place) (hp : p.Outside) (hq : q.Outside)
    (hhp : p.height < 1) (hhq : q.height < 1) (hdir : q.direction = p.direction + π) :
    iotaE {toPoint p, toPoint q} =
      F (p.departure / (1 - p.height)) + F (q.departure / (1 - q.height))
```
```lean
/-- **Union reduction.** The carved region of two expressions is the union of the carved regions
of each. -/
theorem carved_union_pair (P Q : Point) :
    cone \ exprInterior {P, Q} = (cone \ exprInterior {P}) ∪ (cone \ exprInterior {Q}) := by
  rw [carved_eq_iUnion ({P, Q} : Set Point)]
  exact Set.biUnion_pair P Q (fun p => cone \ exprInterior {p})

lemma carved_single_measurableSet (P : Point) : MeasurableSet (cone \ exprInterior {P}) :=
  cone_isClosed.measurableSet.diff
    (by rw [exprInterior_eq_dualIn]; exact (dualIn_isClosed _).measurableSet)

/-- A larger single carved region, a larger singleton share. -/
lemma iotaE_single_mono {P Q : Point}
    (h : cone \ exprInterior {P} ⊆ cone \ exprInterior {Q}) : iotaE {P} ≤ iotaE {Q} := by
  unfold iotaE irv
  exact div_le_div_of_nonneg_right
    (ENNReal.toReal_mono (carved_finite _) (measure_mono h)) (by positivity)

/-! ## 2. Same direction: the carved regions are nested -/

/-- **Nesting.** Two expressions in the same direction: the carved region of the one with the
smaller relative departure `d / (1 - h)` lies inside the carved region of the other. -/
theorem carved_subset_of_same_dir (p q : Place) (hdir : p.direction = q.direction)
    (hhp : p.height < 1) (hhq : q.height < 1) (hrp : 0 < p.axisDist) (hrq : 0 < q.axisDist)
    (hle : p.departure / (1 - p.height) ≤ q.departure / (1 - q.height)) :
    cone \ exprInterior {toPoint p} ⊆ cone \ exprInterior {toPoint q} := by
  intro x hx
  rw [mem_carved_single] at hx ⊢
  refine ⟨hx.1, ?_⟩
  have hx1 : 0 ≤ 1 - x.2 := sub_nonneg.mpr hx.1.2.1
  have h1p : 0 < 1 - p.height := sub_pos.mpr hhp
  have h1q : 0 < 1 - q.height := sub_pos.mpr hhq
  have hcross : p.axisDist * (1 - q.height) ≤ q.axisDist * (1 - p.height) := by
    rw [div_le_div_iff₀ h1p h1q] at hle
    unfold Place.departure coneRadius at hle
    nlinarith [hle]
  have hp := hx.2
  rw [carved_pair x p, real_inner_smul_right] at hp
  rw [carved_pair x q, real_inner_smul_right, ← hdir]
  set t := inner ℝ x.1 (dirVec p.direction) with ht
  have hA : 0 < q.axisDist * -(p.axisDist * t + (1 - x.2) * (1 - p.height)) :=
    mul_pos hrq (neg_pos.mpr hp)
  have hB : (1 - x.2) * (p.axisDist * (1 - q.height)) ≤
      (1 - x.2) * (q.axisDist * (1 - p.height)) :=
    mul_le_mul_of_nonneg_left hcross hx1
  have hC : p.axisDist * (q.axisDist * t + (1 - x.2) * (1 - q.height)) < 0 := by
    nlinarith [hA, hB]
  by_contra hcon
  have := mul_nonneg hrp.le (not_lt.mp hcon)
  linarith

/-- **Same direction: the joint share is the maximum of the singleton shares.** -/
theorem iotaE_pair_same_dir (p q : Place) (hp : p.Outside) (hq : q.Outside)
    (hhp : p.height < 1) (hhq : q.height < 1) (hdir : p.direction = q.direction) :
    iotaE {toPoint p, toPoint q} = max (iotaE {toPoint p}) (iotaE {toPoint q}) := by
  have hrp := axisDist_pos_of_outside p hp
  have hrq := axisDist_pos_of_outside q hq
  rcases le_total (p.departure / (1 - p.height)) (q.departure / (1 - q.height)) with hle | hle
  · have hsub := carved_subset_of_same_dir p q hdir hhp hhq hrp hrq hle
    have hmono : iotaE {toPoint p} ≤ iotaE {toPoint q} := iotaE_single_mono hsub
    rw [max_eq_right hmono]
    unfold iotaE irv
    rw [carved_union_pair, Set.union_eq_right.mpr hsub]
  · have hsub := carved_subset_of_same_dir q p hdir.symm hhq hhp hrq hrp hle
    have hmono : iotaE {toPoint q} ≤ iotaE {toPoint p} := iotaE_single_mono hsub
    rw [max_eq_left hmono]
    unfold iotaE irv
    rw [carved_union_pair, Set.union_eq_left.mpr hsub]

/-- Same direction, in terms of the canonical share `F` of the two relative departures. -/
theorem interior_share_pair_same_dir (p q : Place) (hp : p.Outside) (hq : q.Outside)
    (hhp : p.height < 1) (hhq : q.height < 1) (hdir : p.direction = q.direction) :
    iotaE {toPoint p, toPoint q} =
      max (F (p.departure / (1 - p.height))) (F (q.departure / (1 - q.height))) := by
  rw [iotaE_pair_same_dir p q hp hq hhp hhq hdir,
    interior_share_relDep p hp hhp (p.departure_nonneg hp),
    interior_share_relDep q hq hhq (q.departure_nonneg hq)]

/-! ## 3. Opposite directions: the carved regions are disjoint -/

/-- Turning a direction by a half-turn negates its unit vector. -/
lemma dirVec_add_pi (θ : Real.Angle) : dirVec (θ + π) = -dirVec θ := by
  ext i
  fin_cases i <;> simp [dirVec, Real.Angle.cos_add_pi, Real.Angle.sin_add_pi]

/-- **Disjointness.** Two expressions in opposite directions carve disjoint regions. The offsets
`(1 - z) * (1 - h)` of the two constraints are kept; only `0 < axisDist` is used. -/
theorem carved_disjoint_of_antipodal (p q : Place) (hdir : q.direction = p.direction + π)
    (hrp : 0 < p.axisDist) (hrq : 0 < q.axisDist) :
    Disjoint (cone \ exprInterior {toPoint p}) (cone \ exprInterior {toPoint q}) := by
  rw [Set.disjoint_left]
  intro x hxp hxq
  rw [mem_carved_single] at hxp hxq
  have hx1 : 0 ≤ 1 - x.2 := sub_nonneg.mpr hxp.1.2.1
  have h1p : 0 ≤ 1 - p.height := sub_nonneg.mpr p.height_mem.2
  have h1q : 0 ≤ 1 - q.height := sub_nonneg.mpr q.height_mem.2
  have hp := hxp.2
  have hq := hxq.2
  rw [carved_pair x p, real_inner_smul_right] at hp
  rw [carved_pair x q, real_inner_smul_right, hdir, dirVec_add_pi, inner_neg_right] at hq
  have hoff_p : 0 ≤ (1 - x.2) * (1 - p.height) := mul_nonneg hx1 h1p
  have hoff_q : 0 ≤ (1 - x.2) * (1 - q.height) := mul_nonneg hx1 h1q
  have ht_neg : inner ℝ x.1 (dirVec p.direction) < 0 := by
    by_contra h
    have := mul_nonneg hrp.le (not_lt.mp h)
    linarith
  have ht_pos : 0 < inner ℝ x.1 (dirVec p.direction) := by
    by_contra h
    have := mul_nonneg hrq.le (neg_nonneg.mpr (not_lt.mp h))
    linarith
  linarith

/-- **Opposite directions: the joint share is the sum of the singleton shares.** -/
theorem iotaE_pair_antipodal (p q : Place) (hp : p.Outside) (hq : q.Outside)
    (hdir : q.direction = p.direction + π) :
    iotaE {toPoint p, toPoint q} = iotaE {toPoint p} + iotaE {toPoint q} := by
  have hdisj := carved_disjoint_of_antipodal p q hdir
    (axisDist_pos_of_outside p hp) (axisDist_pos_of_outside q hq)
  unfold iotaE irv
  rw [carved_union_pair, measure_union hdisj (carved_single_measurableSet _),
    ENNReal.toReal_add (carved_finite _) (carved_finite _), add_div]

/-- Opposite directions, in terms of the canonical share `F` of the two relative departures. -/
theorem interior_share_pair_antipodal (p q : Place) (hp : p.Outside) (hq : q.Outside)
    (hhp : p.height < 1) (hhq : q.height < 1) (hdir : q.direction = p.direction + π) :
    iotaE {toPoint p, toPoint q} =
      F (p.departure / (1 - p.height)) + F (q.departure / (1 - q.height)) := by
  rw [iotaE_pair_antipodal p q hp hq hdir,
    interior_share_relDep p hp hhp (p.departure_nonneg hp),
    interior_share_relDep q hq hhq (q.departure_nonneg hq)]

/-! ## 4. The witness: indistinguishable by singleton interior share, different joint shares -/

/-- A departing expression carves a region of positive volume (W6), so its share is positive. -/
lemma iotaE_single_pos (p : Place) (hp : p.Outside) (hd : 0 < p.departure) :
    0 < iotaE {toPoint p} := by
  have hX : ∀ x ∈ ({toPoint p} : Set Point), 0 ≤ x.2 ∧ x.2 ≤ 1 := by
    intro x hx
    rw [Set.mem_singleton_iff.mp hx]
    exact ⟨p.height_mem.1, p.height_mem.2⟩
  have hne : volume (cone \ exprInterior {toPoint p}) ≠ 0 := by
    intro h0
    have hmem : toPoint p ∈ cone := (irvVol_zero_iff _ hX).mp h0 (Set.mem_singleton _)
    have := (toPoint_mem_cone_iff p hp).mp hmem
    linarith
  have hpos : 0 < irv {toPoint p} := ENNReal.toReal_pos hne (carved_finite _)
  unfold iotaE
  exact div_pos hpos (by positivity)

/-- Witness place: height `½`, global direction, distance `1` from the axis (departure `½`,
relative departure `1`); the same direction as `plA`. -/
def wSame : Place := ⟨1 / 2, globalDir, 1, ⟨by norm_num, by norm_num⟩, by norm_num⟩

/-- Witness place: height `½`, local direction, distance `1` from the axis (departure `½`,
relative departure `1`); the direction opposite to `plA`. -/
def wOpp : Place := ⟨1 / 2, localDir, 1, ⟨by norm_num, by norm_num⟩, by norm_num⟩

lemma wSame_outside : wSame.Outside := by
  refine ⟨?_, ?_⟩
  · show coneRadius (1 / 2) ≤ 1
    unfold coneRadius; norm_num
  · rintro ⟨h1, _⟩
    norm_num [wSame] at h1

lemma wOpp_outside : wOpp.Outside := by
  refine ⟨?_, ?_⟩
  · show coneRadius (1 / 2) ≤ 1
    unfold coneRadius; norm_num
  · rintro ⟨h1, _⟩
    norm_num [wOpp] at h1

lemma wSame_dep : wSame.departure = 1 / 2 := by norm_num [Place.departure, coneRadius, wSame]

lemma wOpp_dep : wOpp.departure = 1 / 2 := by norm_num [Place.departure, coneRadius, wOpp]

/-- The local pole is the global pole turned by a half-turn. -/
lemma localDir_eq_globalDir_add_pi : localDir = globalDir + (π : Real.Angle) := by
  unfold localDir globalDir
  rw [Real.Angle.coe_zero, zero_add]

/-- Singleton share of `plA`: relative departure `1 / (1 - 0) = 1`. -/
theorem witness_single_plA : iotaE {toPoint plA} = F 1 := by
  rw [interior_share_relDep plA plA_outside (by norm_num [plA]) (by rw [plA_dep]; norm_num),
    plA_dep]
  norm_num [plA]

/-- Singleton share of `wSame`: relative departure `(1/2) / (1 - 1/2) = 1`. -/
theorem witness_single_wSame : iotaE {toPoint wSame} = F 1 := by
  rw [interior_share_relDep wSame wSame_outside (by norm_num [wSame])
    (by rw [wSame_dep]; norm_num), wSame_dep]
  norm_num [wSame]

/-- Singleton share of `wOpp`: relative departure `(1/2) / (1 - 1/2) = 1`. -/
theorem witness_single_wOpp : iotaE {toPoint wOpp} = F 1 := by
  rw [interior_share_relDep wOpp wOpp_outside (by norm_num [wOpp])
    (by rw [wOpp_dep]; norm_num), wOpp_dep]
  norm_num [wOpp]

lemma F_one_pos : 0 < F 1 := by
  rw [← witness_single_plA]
  exact iotaE_single_pos plA plA_outside (by rw [plA_dep]; norm_num)

/-- Same direction: the joint share of `plA` and `wSame` is `F 1`. -/
theorem witness_joint_same : iotaE {toPoint plA, toPoint wSame} = F 1 := by
  rw [iotaE_pair_same_dir plA wSame plA_outside wSame_outside (by norm_num [plA])
    (by norm_num [wSame]) rfl, witness_single_plA, witness_single_wSame, max_self]

/-- Opposite directions: the joint share of `plA` and `wOpp` is `2 * F 1`. -/
theorem witness_joint_opp : iotaE {toPoint plA, toPoint wOpp} = 2 * F 1 := by
  rw [iotaE_pair_antipodal plA wOpp plA_outside wOpp_outside localDir_eq_globalDir_add_pi,
    witness_single_plA, witness_single_wOpp, two_mul]

theorem witness_joint_ne :
    iotaE {toPoint plA, toPoint wSame} ≠ iotaE {toPoint plA, toPoint wOpp} := by
  rw [witness_joint_same, witness_joint_opp]
  intro h
  linarith [F_one_pos]

/-- **Relative arrangement matters.** The places `plA`, `wSame`, `wOpp` are indistinguishable by
singleton interior share (each has share `F 1`), yet the same-direction pair `{plA, wSame}` has
joint share `F 1` and the opposite-direction pair `{plA, wOpp}` has joint share `2 * F 1`, and
these differ. -/
theorem arrangement_matters :
    (iotaE {toPoint plA} = F 1 ∧ iotaE {toPoint wSame} = F 1 ∧ iotaE {toPoint wOpp} = F 1) ∧
    iotaE {toPoint plA, toPoint wSame} = F 1 ∧
    iotaE {toPoint plA, toPoint wOpp} = 2 * F 1 ∧
    iotaE {toPoint plA, toPoint wSame} ≠ iotaE {toPoint plA, toPoint wOpp} :=
  ⟨⟨witness_single_plA, witness_single_wSame, witness_single_wOpp⟩, witness_joint_same,
    witness_joint_opp, witness_joint_ne⟩

/-- Existential form: two pairs of outside places, matched one-to-one by singleton interior
share, with different joint shares. -/
theorem exists_pair_indistinguishable_by_singleton_share :
    ∃ p₁ p₂ q₁ q₂ : Place, p₁.Outside ∧ p₂.Outside ∧ q₁.Outside ∧ q₂.Outside ∧
      iotaE {toPoint p₁} = iotaE {toPoint q₁} ∧ iotaE {toPoint p₂} = iotaE {toPoint q₂} ∧
      iotaE {toPoint p₁, toPoint p₂} ≠ iotaE {toPoint q₁, toPoint q₂} :=
  ⟨plA, wSame, plA, wOpp, plA_outside, wSame_outside, plA_outside, wOpp_outside, rfl,
    witness_single_wSame.trans witness_single_wOpp.symm, witness_joint_ne⟩

/-- **Obstruction.** The joint share is not a function of the two singleton shares. -/
theorem no_joint_share_from_singleton_shares :
    ¬ ∃ Φ : ℝ → ℝ → ℝ, ∀ p q : Place, p.Outside → q.Outside →
      iotaE {toPoint p, toPoint q} = Φ (iotaE {toPoint p}) (iotaE {toPoint q})
```

## 7. `aperture`

**In plain words:** Among round cones, only the 45-degree cone (slope 1) is its own dual under the ruled pairing; rescaling the base maps it onto other slopes and rescales the formula accordingly.

- File: `theory/proofs/lean/Obelisk/Aperture.lean`, blob `0a711e6808c1`, added in `02536b9 2026-10-20`, unchanged since (last change `02536b9`).
- Claim map: id `aperture`, status `proved`.
- Evidence: `02-ApertureAxioms.txt`, `reproduce-final.log`; every declaration below: axioms `propext`, `Classical.choice`, `Quot.sound` only.

Exact statements:

```lean
/-- **Aperture lemma.** Among the circular cones `roundCone s = {q | ‖q.1‖ ≤ s * q.2}` (for
`s > 0` the `u ≥ 0` side condition holds automatically), the cone is self-dual for the Euclidean
pairing `pair` if and only if `s = 1`. -/
theorem aperture_selfDual_iff (s : ℝ) (hs : 0 < s) :
    dual (roundCone s) = roundCone s ↔ s = 1
```
```lean
/-- **Aperture lemma.** Among the circular cones `roundCone s = {q | ‖q.1‖ ≤ s * q.2}` (for
`s > 0` the `u ≥ 0` side condition holds automatically), the cone is self-dual for the Euclidean
pairing `pair` if and only if `s = 1`. -/
theorem aperture_selfDual_iff (s : ℝ) (hs : 0 < s) :
    dual (roundCone s) = roundCone s ↔ s = 1 := by
  constructor
  · intro h
    rw [dual_roundCone s hs] at h
    have m1 : (s • e0, (1 : ℝ)) ∈ roundCone s := by
      simp [roundCone, norm_smul, norm_e0, abs_of_pos hs]
    have m2 : ((1 / s) • e0, (1 : ℝ)) ∈ roundCone (1 / s) := by
      simp [roundCone, norm_smul, norm_e0, abs_of_pos hs]
    rw [← h] at m1
    rw [h] at m2
    simp only [roundCone, Set.mem_ofPred_eq, norm_smul, norm_e0, Real.norm_eq_abs, abs_of_pos hs,
      mul_one, abs_div, abs_one] at m1 m2
    have h1 : s ≤ 1 / s := m1
    have h2 : 1 / s ≤ s := m2
    have : s = 1 / s := le_antisymm h1 h2
    have hsq : s * s = 1 := by field_simp at this; nlinarith
    nlinarith
  · rintro rfl
    exact dual_roundCone_one

/-! ## 2. The rescaled reduced parameter -/

/-- The reduced parameter `a` of the aperture-`lam` cone at height `h` with departure `d`:
`a = lam(1-h) / (lam(1-h) + d)`. For `lam = 1` this is `segA h d`. -/
def apertureA (lam h d : ℝ) : ℝ := lam * (1 - h) / (lam * (1 - h) + d)

/-- The reduced parameter of the aperture-`lam` cone equals `aOf` of the relative departure
`d / (lam(1-h))`. -/
lemma apertureA_eq_aOf (lam h d : ℝ) (hlam : 0 < lam) (hh : h < 1) :
    apertureA lam h d = aOf (d / (lam * (1 - h))) := by
  unfold apertureA aOf
  have hne : lam * (1 - h) ≠ 0 := mul_ne_zero hlam.ne' (sub_pos.mpr hh).ne'
  have hdenom : (lam * (1 - h) + d) / (lam * (1 - h)) = 1 + d / (lam * (1 - h)) := by
    rw [add_div, div_self hne]
  rw [← hdenom]
  rw [one_div, inv_div]

/-! ## 3. The rescaling consequence -/

/-- The self-dual cone `roundCone 1`, under the radius rescaling `(x, u) ↦ (lam • x, u)`, is the
aperture-`lam` cone `roundCone lam`. This is an image equality, not a duality assertion
for the image under the original or a rescaled pairing. -/
lemma selfDual_cone_rescaled (lam : ℝ) (hlam : 0 < lam) :
    (fun q : Plane × ℝ => (lam • q.1, q.2)) '' roundCone 1 = roundCone lam
```
```lean
/-- **Aperture lemma.** Among the circular cones `roundCone s = {q | ‖q.1‖ ≤ s * q.2}` (for
`s > 0` the `u ≥ 0` side condition holds automatically), the cone is self-dual for the Euclidean
pairing `pair` if and only if `s = 1`. -/
theorem aperture_selfDual_iff (s : ℝ) (hs : 0 < s) :
    dual (roundCone s) = roundCone s ↔ s = 1 := by
  constructor
  · intro h
    rw [dual_roundCone s hs] at h
    have m1 : (s • e0, (1 : ℝ)) ∈ roundCone s := by
      simp [roundCone, norm_smul, norm_e0, abs_of_pos hs]
    have m2 : ((1 / s) • e0, (1 : ℝ)) ∈ roundCone (1 / s) := by
      simp [roundCone, norm_smul, norm_e0, abs_of_pos hs]
    rw [← h] at m1
    rw [h] at m2
    simp only [roundCone, Set.mem_ofPred_eq, norm_smul, norm_e0, Real.norm_eq_abs, abs_of_pos hs,
      mul_one, abs_div, abs_one] at m1 m2
    have h1 : s ≤ 1 / s := m1
    have h2 : 1 / s ≤ s := m2
    have : s = 1 / s := le_antisymm h1 h2
    have hsq : s * s = 1 := by field_simp at this; nlinarith
    nlinarith
  · rintro rfl
    exact dual_roundCone_one

/-! ## 2. The rescaled reduced parameter -/

/-- The reduced parameter `a` of the aperture-`lam` cone at height `h` with departure `d`:
`a = lam(1-h) / (lam(1-h) + d)`. For `lam = 1` this is `segA h d`. -/
def apertureA (lam h d : ℝ) : ℝ := lam * (1 - h) / (lam * (1 - h) + d)

/-- The reduced parameter of the aperture-`lam` cone equals `aOf` of the relative departure
`d / (lam(1-h))`. -/
lemma apertureA_eq_aOf (lam h d : ℝ) (hlam : 0 < lam) (hh : h < 1) :
    apertureA lam h d = aOf (d / (lam * (1 - h))) := by
  unfold apertureA aOf
  have hne : lam * (1 - h) ≠ 0 := mul_ne_zero hlam.ne' (sub_pos.mpr hh).ne'
  have hdenom : (lam * (1 - h) + d) / (lam * (1 - h)) = 1 + d / (lam * (1 - h)) := by
    rw [add_div, div_self hne]
  rw [← hdenom]
  rw [one_div, inv_div]

/-! ## 3. The rescaling consequence -/

/-- The self-dual cone `roundCone 1`, under the radius rescaling `(x, u) ↦ (lam • x, u)`, is the
aperture-`lam` cone `roundCone lam`. This is an image equality, not a duality assertion
for the image under the original or a rescaled pairing. -/
lemma selfDual_cone_rescaled (lam : ℝ) (hlam : 0 < lam) :
    (fun q : Plane × ℝ => (lam • q.1, q.2)) '' roundCone 1 = roundCone lam := by
  ext q
  constructor
  · rintro ⟨p, hp, rfl⟩
    simp only [roundCone, Set.mem_ofPred_eq, norm_smul, Real.norm_eq_abs, abs_of_pos hlam, one_mul] at hp ⊢
    exact mul_le_mul_of_nonneg_left hp hlam.le
  · intro hq
    refine ⟨(lam⁻¹ • q.1, q.2), ?_, by ext <;> simp [smul_smul, mul_inv_cancel₀ hlam.ne']⟩
    simp only [roundCone, Set.mem_ofPred_eq, norm_smul, Real.norm_eq_abs,
      abs_of_nonneg (inv_nonneg.mpr hlam.le), one_mul] at hq ⊢
    have hmul := mul_le_mul_of_nonneg_left hq (inv_nonneg.mpr hlam.le)
    rwa [← mul_assoc, inv_mul_cancel₀ hlam.ne', one_mul] at hmul

/-- **Formula identity.** At `lam > 0`, `h < 1`, `d ≥ 0`, the circle-segment expression
with the rescaled parameter equals the same canonical share `F` at the rescaled argument.
No new cone, pairing or measure-valued interior is defined by this statement. -/
theorem interior_share_aperture (lam h d : ℝ) (hlam : 0 < lam) (hh : h < 1) (hd : 0 ≤ d) :
    (Real.arccos (apertureA lam h d) - apertureA lam h d * Real.sqrt (1 - apertureA lam h d ^ 2)) / π =
      F (d / (lam * (1 - h)))
```

## 8. `diminishing-returns`

**In plain words:** Adding cells never shrinks the room carved, and each added cell adds less as the group grows (diminishing returns), never more than its own single amount, never more than half.

- File: `theory/proofs/lean/Obelisk/DiminishingReturns.lean`, blob `04ccc35079ab`, added in `02536b9 2026-10-20`, unchanged since (last change `02536b9`).
- Claim map: id `diminishing-returns`, status `proved`.
- Evidence: `reproduce-final.log`; every declaration below: axioms `propext`, `Classical.choice`, `Quot.sound` only.

Exact statements:

```lean
/-- The interior of a union of place sets is the intersection of the interiors. -/
theorem exprInterior_union (X Y : Set Point) :
    exprInterior (X ∪ Y) = exprInterior X ∩ exprInterior Y := by
  ext q
  constructor
  · rintro ⟨hq, hall⟩
    exact ⟨⟨hq, fun p hp => hall p (Or.inl hp)⟩, ⟨hq, fun p hp => hall p (Or.inr hp)⟩⟩
  · rintro ⟨⟨hq, hX⟩, ⟨-, hY⟩⟩
    refine ⟨hq, fun p hp => ?_⟩
    rcases hp with hp | hp
    · exact hX p hp
    · exact hY p hp

/-- The carved region of a union is the union of the carved regions. -/
theorem carved_union (X Y : Set Point) :
    cone \ exprInterior (X ∪ Y) = (cone \ exprInterior X) ∪ (cone \ exprInterior Y) := by
  rw [exprInterior_union, Set.sdiff_inter]

/-- **Monotone, set form.** Adding expression places cannot shrink the carved region. -/
theorem carved_mono {X Y : Set Point} (h : X ⊆ Y) :
    cone \ exprInterior X ⊆ cone \ exprInterior Y :=
  Set.sdiff_subset_sdiff_right (exprInterior_anti h)

/-- The carved region of an intersection lies in the intersection of the carved regions. -/
theorem carved_inter_subset (X Y : Set Point) :
    cone \ exprInterior (X ∩ Y) ⊆ (cone \ exprInterior X) ∩ (cone \ exprInterior Y) :=
  Set.subset_inter (carved_mono Set.inter_subset_left) (carved_mono Set.inter_subset_right)

/-- Every carved region is measurable: the cone is closed and so is the interior. -/
theorem carved_measurableSet (X : Set Point) : MeasurableSet (cone \ exprInterior X) :=
  cone_isClosed.measurableSet.diff
    (by rw [exprInterior_eq_dualIn]; exact (dualIn_isClosed _).measurableSet)

/-- With no expression, nothing is carved. -/
theorem carved_empty : cone \ exprInterior (∅ : Set Point) = ∅ := by
  rw [exprInterior_eq_cone_of_subset (Set.empty_subset _), Set.sdiff_self]

/-! ## 2. Monotone: carved volume, interior residual, share -/

/-- Adding expression places cannot decrease the carved volume. -/
theorem volume_carved_mono {X Y : Set Point} (h : X ⊆ Y) :
    volume (cone \ exprInterior X) ≤ volume (cone \ exprInterior Y) :=
  measure_mono (carved_mono h)

/-- Adding expression places cannot decrease the interior residual. -/
theorem irv_mono {X Y : Set Point} (h : X ⊆ Y) : irv X ≤ irv Y :=
  irv_le_of_subset (exprInterior_anti h)

/-- **Monotone, share form.** Adding expression places cannot decrease the share. -/
theorem iotaE_mono {X Y : Set Point} (h : X ⊆ Y) : iotaE X ≤ iotaE Y
```
```lean
/-- The interior of a union of place sets is the intersection of the interiors. -/
theorem exprInterior_union (X Y : Set Point) :
    exprInterior (X ∪ Y) = exprInterior X ∩ exprInterior Y := by
  ext q
  constructor
  · rintro ⟨hq, hall⟩
    exact ⟨⟨hq, fun p hp => hall p (Or.inl hp)⟩, ⟨hq, fun p hp => hall p (Or.inr hp)⟩⟩
  · rintro ⟨⟨hq, hX⟩, ⟨-, hY⟩⟩
    refine ⟨hq, fun p hp => ?_⟩
    rcases hp with hp | hp
    · exact hX p hp
    · exact hY p hp

/-- The carved region of a union is the union of the carved regions. -/
theorem carved_union (X Y : Set Point) :
    cone \ exprInterior (X ∪ Y) = (cone \ exprInterior X) ∪ (cone \ exprInterior Y) := by
  rw [exprInterior_union, Set.sdiff_inter]

/-- **Monotone, set form.** Adding expression places cannot shrink the carved region. -/
theorem carved_mono {X Y : Set Point} (h : X ⊆ Y) :
    cone \ exprInterior X ⊆ cone \ exprInterior Y :=
  Set.sdiff_subset_sdiff_right (exprInterior_anti h)

/-- The carved region of an intersection lies in the intersection of the carved regions. -/
theorem carved_inter_subset (X Y : Set Point) :
    cone \ exprInterior (X ∩ Y) ⊆ (cone \ exprInterior X) ∩ (cone \ exprInterior Y) :=
  Set.subset_inter (carved_mono Set.inter_subset_left) (carved_mono Set.inter_subset_right)

/-- Every carved region is measurable: the cone is closed and so is the interior. -/
theorem carved_measurableSet (X : Set Point) : MeasurableSet (cone \ exprInterior X) :=
  cone_isClosed.measurableSet.diff
    (by rw [exprInterior_eq_dualIn]; exact (dualIn_isClosed _).measurableSet)

/-- With no expression, nothing is carved. -/
theorem carved_empty : cone \ exprInterior (∅ : Set Point) = ∅ := by
  rw [exprInterior_eq_cone_of_subset (Set.empty_subset _), Set.sdiff_self]

/-! ## 2. Monotone: carved volume, interior residual, share -/

/-- Adding expression places cannot decrease the carved volume. -/
theorem volume_carved_mono {X Y : Set Point} (h : X ⊆ Y) :
    volume (cone \ exprInterior X) ≤ volume (cone \ exprInterior Y) :=
  measure_mono (carved_mono h)

/-- Adding expression places cannot decrease the interior residual. -/
theorem irv_mono {X Y : Set Point} (h : X ⊆ Y) : irv X ≤ irv Y :=
  irv_le_of_subset (exprInterior_anti h)

/-- **Monotone, share form.** Adding expression places cannot decrease the share. -/
theorem iotaE_mono {X Y : Set Point} (h : X ⊆ Y) : iotaE X ≤ iotaE Y :=
  div_le_div_of_nonneg_right (irv_mono h) (by positivity)

theorem irv_empty : irv (∅ : Set Point) = 0 := by
  unfold irv; rw [carved_empty, measure_empty, ENNReal.toReal_zero]

theorem iotaE_empty : iotaE (∅ : Set Point) = 0 := by
  unfold iotaE; rw [irv_empty, zero_div]

/-! ## 3. Submodular: carved volume, interior residual, share -/

/-- **Submodular, carved-volume form.** The volume of the carved region is a submodular function
of the expression places. -/
theorem volume_carved_submodular (X Y : Set Point) :
    volume (cone \ exprInterior (X ∪ Y)) + volume (cone \ exprInterior (X ∩ Y)) ≤
      volume (cone \ exprInterior X) + volume (cone \ exprInterior Y) :=
  calc volume (cone \ exprInterior (X ∪ Y)) + volume (cone \ exprInterior (X ∩ Y))
      = volume ((cone \ exprInterior X) ∪ (cone \ exprInterior Y)) +
          volume (cone \ exprInterior (X ∩ Y)) := by rw [carved_union]
    _ ≤ volume ((cone \ exprInterior X) ∪ (cone \ exprInterior Y)) +
          volume ((cone \ exprInterior X) ∩ (cone \ exprInterior Y)) :=
        add_le_add le_rfl (measure_mono (carved_inter_subset X Y))
    _ = volume (cone \ exprInterior X) + volume (cone \ exprInterior Y) :=
        measure_union_add_inter _ (carved_measurableSet Y)

/-- **Submodular, interior-residual form** (real-valued). -/
theorem irv_submodular (X Y : Set Point) :
    irv (X ∪ Y) + irv (X ∩ Y) ≤ irv X + irv Y := by
  have h := ENNReal.toReal_mono (ENNReal.add_ne_top.mpr ⟨carved_finite X, carved_finite Y⟩)
    (volume_carved_submodular X Y)
  rw [ENNReal.toReal_add (carved_finite _) (carved_finite _),
    ENNReal.toReal_add (carved_finite _) (carved_finite _)] at h
  exact h

/-- **Submodular, share form.** -/
theorem iotaE_submodular (X Y : Set Point) :
    iotaE (X ∪ Y) + iotaE (X ∩ Y) ≤ iotaE X + iotaE Y
```
```lean
/-- The interior of a union of place sets is the intersection of the interiors. -/
theorem exprInterior_union (X Y : Set Point) :
    exprInterior (X ∪ Y) = exprInterior X ∩ exprInterior Y := by
  ext q
  constructor
  · rintro ⟨hq, hall⟩
    exact ⟨⟨hq, fun p hp => hall p (Or.inl hp)⟩, ⟨hq, fun p hp => hall p (Or.inr hp)⟩⟩
  · rintro ⟨⟨hq, hX⟩, ⟨-, hY⟩⟩
    refine ⟨hq, fun p hp => ?_⟩
    rcases hp with hp | hp
    · exact hX p hp
    · exact hY p hp

/-- The carved region of a union is the union of the carved regions. -/
theorem carved_union (X Y : Set Point) :
    cone \ exprInterior (X ∪ Y) = (cone \ exprInterior X) ∪ (cone \ exprInterior Y) := by
  rw [exprInterior_union, Set.sdiff_inter]

/-- **Monotone, set form.** Adding expression places cannot shrink the carved region. -/
theorem carved_mono {X Y : Set Point} (h : X ⊆ Y) :
    cone \ exprInterior X ⊆ cone \ exprInterior Y :=
  Set.sdiff_subset_sdiff_right (exprInterior_anti h)

/-- The carved region of an intersection lies in the intersection of the carved regions. -/
theorem carved_inter_subset (X Y : Set Point) :
    cone \ exprInterior (X ∩ Y) ⊆ (cone \ exprInterior X) ∩ (cone \ exprInterior Y) :=
  Set.subset_inter (carved_mono Set.inter_subset_left) (carved_mono Set.inter_subset_right)

/-- Every carved region is measurable: the cone is closed and so is the interior. -/
theorem carved_measurableSet (X : Set Point) : MeasurableSet (cone \ exprInterior X) :=
  cone_isClosed.measurableSet.diff
    (by rw [exprInterior_eq_dualIn]; exact (dualIn_isClosed _).measurableSet)

/-- With no expression, nothing is carved. -/
theorem carved_empty : cone \ exprInterior (∅ : Set Point) = ∅ := by
  rw [exprInterior_eq_cone_of_subset (Set.empty_subset _), Set.sdiff_self]

/-! ## 2. Monotone: carved volume, interior residual, share -/

/-- Adding expression places cannot decrease the carved volume. -/
theorem volume_carved_mono {X Y : Set Point} (h : X ⊆ Y) :
    volume (cone \ exprInterior X) ≤ volume (cone \ exprInterior Y) :=
  measure_mono (carved_mono h)

/-- Adding expression places cannot decrease the interior residual. -/
theorem irv_mono {X Y : Set Point} (h : X ⊆ Y) : irv X ≤ irv Y :=
  irv_le_of_subset (exprInterior_anti h)

/-- **Monotone, share form.** Adding expression places cannot decrease the share. -/
theorem iotaE_mono {X Y : Set Point} (h : X ⊆ Y) : iotaE X ≤ iotaE Y :=
  div_le_div_of_nonneg_right (irv_mono h) (by positivity)

theorem irv_empty : irv (∅ : Set Point) = 0 := by
  unfold irv; rw [carved_empty, measure_empty, ENNReal.toReal_zero]

theorem iotaE_empty : iotaE (∅ : Set Point) = 0 := by
  unfold iotaE; rw [irv_empty, zero_div]

/-! ## 3. Submodular: carved volume, interior residual, share -/

/-- **Submodular, carved-volume form.** The volume of the carved region is a submodular function
of the expression places. -/
theorem volume_carved_submodular (X Y : Set Point) :
    volume (cone \ exprInterior (X ∪ Y)) + volume (cone \ exprInterior (X ∩ Y)) ≤
      volume (cone \ exprInterior X) + volume (cone \ exprInterior Y) :=
  calc volume (cone \ exprInterior (X ∪ Y)) + volume (cone \ exprInterior (X ∩ Y))
      = volume ((cone \ exprInterior X) ∪ (cone \ exprInterior Y)) +
          volume (cone \ exprInterior (X ∩ Y)) := by rw [carved_union]
    _ ≤ volume ((cone \ exprInterior X) ∪ (cone \ exprInterior Y)) +
          volume ((cone \ exprInterior X) ∩ (cone \ exprInterior Y)) :=
        add_le_add le_rfl (measure_mono (carved_inter_subset X Y))
    _ = volume (cone \ exprInterior X) + volume (cone \ exprInterior Y) :=
        measure_union_add_inter _ (carved_measurableSet Y)

/-- **Submodular, interior-residual form** (real-valued). -/
theorem irv_submodular (X Y : Set Point) :
    irv (X ∪ Y) + irv (X ∩ Y) ≤ irv X + irv Y := by
  have h := ENNReal.toReal_mono (ENNReal.add_ne_top.mpr ⟨carved_finite X, carved_finite Y⟩)
    (volume_carved_submodular X Y)
  rw [ENNReal.toReal_add (carved_finite _) (carved_finite _),
    ENNReal.toReal_add (carved_finite _) (carved_finite _)] at h
  exact h

/-- **Submodular, share form.** -/
theorem iotaE_submodular (X Y : Set Point) :
    iotaE (X ∪ Y) + iotaE (X ∩ Y) ≤ iotaE X + iotaE Y := by
  unfold iotaE
  rw [← add_div, ← add_div]
  exact div_le_div_of_nonneg_right (irv_submodular X Y) (by positivity)

/-! ## 4. Diminishing returns: the marginal contribution falls as the set grows -/

/-- Diminishing returns for an arbitrary added set `U` (interior residual). -/
theorem irv_marginal_antitone_set {S T : Set Point} (h : S ⊆ T) (U : Set Point) :
    irv (T ∪ U) - irv T ≤ irv (S ∪ U) - irv S := by
  have h1 := irv_submodular (S ∪ U) T
  have h2 : (S ∪ U) ∪ T = T ∪ U := by
    rw [Set.union_right_comm, Set.union_eq_right.mpr h]
  have h3 : irv S ≤ irv ((S ∪ U) ∩ T) :=
    irv_mono (Set.subset_inter Set.subset_union_left h)
  rw [h2] at h1
  linarith

/-- Diminishing returns for an arbitrary added set `U` (share). -/
theorem iotaE_marginal_antitone_set {S T : Set Point} (h : S ⊆ T) (U : Set Point) :
    iotaE (T ∪ U) - iotaE T ≤ iotaE (S ∪ U) - iotaE S := by
  unfold iotaE
  rw [← sub_div, ← sub_div]
  exact div_le_div_of_nonneg_right (irv_marginal_antitone_set h U) (by positivity)

/-- Diminishing returns for one added place (interior residual). -/
theorem irv_marginal_antitone {S T : Set Point} (h : S ⊆ T) (e : Point) :
    irv (T ∪ {e}) - irv T ≤ irv (S ∪ {e}) - irv S :=
  irv_marginal_antitone_set h {e}

/-- **Diminishing returns, point form.** For expression places `S ⊆ T` and a place `e`, the
marginal share of `e` on top of `T` is at most its marginal share on top of `S`. -/
theorem iotaE_marginal_antitone {S T : Set Point} (h : S ⊆ T) (e : Point) :
    iotaE (T ∪ {e}) - iotaE T ≤ iotaE (S ∪ {e}) - iotaE S
```
```lean
/-- The interior of a union of place sets is the intersection of the interiors. -/
theorem exprInterior_union (X Y : Set Point) :
    exprInterior (X ∪ Y) = exprInterior X ∩ exprInterior Y := by
  ext q
  constructor
  · rintro ⟨hq, hall⟩
    exact ⟨⟨hq, fun p hp => hall p (Or.inl hp)⟩, ⟨hq, fun p hp => hall p (Or.inr hp)⟩⟩
  · rintro ⟨⟨hq, hX⟩, ⟨-, hY⟩⟩
    refine ⟨hq, fun p hp => ?_⟩
    rcases hp with hp | hp
    · exact hX p hp
    · exact hY p hp

/-- The carved region of a union is the union of the carved regions. -/
theorem carved_union (X Y : Set Point) :
    cone \ exprInterior (X ∪ Y) = (cone \ exprInterior X) ∪ (cone \ exprInterior Y) := by
  rw [exprInterior_union, Set.sdiff_inter]

/-- **Monotone, set form.** Adding expression places cannot shrink the carved region. -/
theorem carved_mono {X Y : Set Point} (h : X ⊆ Y) :
    cone \ exprInterior X ⊆ cone \ exprInterior Y :=
  Set.sdiff_subset_sdiff_right (exprInterior_anti h)

/-- The carved region of an intersection lies in the intersection of the carved regions. -/
theorem carved_inter_subset (X Y : Set Point) :
    cone \ exprInterior (X ∩ Y) ⊆ (cone \ exprInterior X) ∩ (cone \ exprInterior Y) :=
  Set.subset_inter (carved_mono Set.inter_subset_left) (carved_mono Set.inter_subset_right)

/-- Every carved region is measurable: the cone is closed and so is the interior. -/
theorem carved_measurableSet (X : Set Point) : MeasurableSet (cone \ exprInterior X) :=
  cone_isClosed.measurableSet.diff
    (by rw [exprInterior_eq_dualIn]; exact (dualIn_isClosed _).measurableSet)

/-- With no expression, nothing is carved. -/
theorem carved_empty : cone \ exprInterior (∅ : Set Point) = ∅ := by
  rw [exprInterior_eq_cone_of_subset (Set.empty_subset _), Set.sdiff_self]

/-! ## 2. Monotone: carved volume, interior residual, share -/

/-- Adding expression places cannot decrease the carved volume. -/
theorem volume_carved_mono {X Y : Set Point} (h : X ⊆ Y) :
    volume (cone \ exprInterior X) ≤ volume (cone \ exprInterior Y) :=
  measure_mono (carved_mono h)

/-- Adding expression places cannot decrease the interior residual. -/
theorem irv_mono {X Y : Set Point} (h : X ⊆ Y) : irv X ≤ irv Y :=
  irv_le_of_subset (exprInterior_anti h)

/-- **Monotone, share form.** Adding expression places cannot decrease the share. -/
theorem iotaE_mono {X Y : Set Point} (h : X ⊆ Y) : iotaE X ≤ iotaE Y :=
  div_le_div_of_nonneg_right (irv_mono h) (by positivity)

theorem irv_empty : irv (∅ : Set Point) = 0 := by
  unfold irv; rw [carved_empty, measure_empty, ENNReal.toReal_zero]

theorem iotaE_empty : iotaE (∅ : Set Point) = 0 := by
  unfold iotaE; rw [irv_empty, zero_div]

/-! ## 3. Submodular: carved volume, interior residual, share -/

/-- **Submodular, carved-volume form.** The volume of the carved region is a submodular function
of the expression places. -/
theorem volume_carved_submodular (X Y : Set Point) :
    volume (cone \ exprInterior (X ∪ Y)) + volume (cone \ exprInterior (X ∩ Y)) ≤
      volume (cone \ exprInterior X) + volume (cone \ exprInterior Y) :=
  calc volume (cone \ exprInterior (X ∪ Y)) + volume (cone \ exprInterior (X ∩ Y))
      = volume ((cone \ exprInterior X) ∪ (cone \ exprInterior Y)) +
          volume (cone \ exprInterior (X ∩ Y)) := by rw [carved_union]
    _ ≤ volume ((cone \ exprInterior X) ∪ (cone \ exprInterior Y)) +
          volume ((cone \ exprInterior X) ∩ (cone \ exprInterior Y)) :=
        add_le_add le_rfl (measure_mono (carved_inter_subset X Y))
    _ = volume (cone \ exprInterior X) + volume (cone \ exprInterior Y) :=
        measure_union_add_inter _ (carved_measurableSet Y)

/-- **Submodular, interior-residual form** (real-valued). -/
theorem irv_submodular (X Y : Set Point) :
    irv (X ∪ Y) + irv (X ∩ Y) ≤ irv X + irv Y := by
  have h := ENNReal.toReal_mono (ENNReal.add_ne_top.mpr ⟨carved_finite X, carved_finite Y⟩)
    (volume_carved_submodular X Y)
  rw [ENNReal.toReal_add (carved_finite _) (carved_finite _),
    ENNReal.toReal_add (carved_finite _) (carved_finite _)] at h
  exact h

/-- **Submodular, share form.** -/
theorem iotaE_submodular (X Y : Set Point) :
    iotaE (X ∪ Y) + iotaE (X ∩ Y) ≤ iotaE X + iotaE Y := by
  unfold iotaE
  rw [← add_div, ← add_div]
  exact div_le_div_of_nonneg_right (irv_submodular X Y) (by positivity)

/-! ## 4. Diminishing returns: the marginal contribution falls as the set grows -/

/-- Diminishing returns for an arbitrary added set `U` (interior residual). -/
theorem irv_marginal_antitone_set {S T : Set Point} (h : S ⊆ T) (U : Set Point) :
    irv (T ∪ U) - irv T ≤ irv (S ∪ U) - irv S := by
  have h1 := irv_submodular (S ∪ U) T
  have h2 : (S ∪ U) ∪ T = T ∪ U := by
    rw [Set.union_right_comm, Set.union_eq_right.mpr h]
  have h3 : irv S ≤ irv ((S ∪ U) ∩ T) :=
    irv_mono (Set.subset_inter Set.subset_union_left h)
  rw [h2] at h1
  linarith

/-- Diminishing returns for an arbitrary added set `U` (share). -/
theorem iotaE_marginal_antitone_set {S T : Set Point} (h : S ⊆ T) (U : Set Point) :
    iotaE (T ∪ U) - iotaE T ≤ iotaE (S ∪ U) - iotaE S := by
  unfold iotaE
  rw [← sub_div, ← sub_div]
  exact div_le_div_of_nonneg_right (irv_marginal_antitone_set h U) (by positivity)

/-- Diminishing returns for one added place (interior residual). -/
theorem irv_marginal_antitone {S T : Set Point} (h : S ⊆ T) (e : Point) :
    irv (T ∪ {e}) - irv T ≤ irv (S ∪ {e}) - irv S :=
  irv_marginal_antitone_set h {e}

/-- **Diminishing returns, point form.** For expression places `S ⊆ T` and a place `e`, the
marginal share of `e` on top of `T` is at most its marginal share on top of `S`. -/
theorem iotaE_marginal_antitone {S T : Set Point} (h : S ⊆ T) (e : Point) :
    iotaE (T ∪ {e}) - iotaE T ≤ iotaE (S ∪ {e}) - iotaE S :=
  iotaE_marginal_antitone_set h {e}

/-- The marginal share of a place is never negative. -/
theorem iotaE_marginal_nonneg (S : Set Point) (e : Point) :
    0 ≤ iotaE (S ∪ {e}) - iotaE S :=
  sub_nonneg.mpr (iotaE_mono Set.subset_union_left)

/-- **Redundancy.** The marginal share of a place never exceeds its share on its own. -/
theorem iotaE_marginal_le_single (S : Set Point) (e : Point) :
    iotaE (S ∪ {e}) - iotaE S ≤ iotaE {e}
```
```lean
/-- The interior of a union of place sets is the intersection of the interiors. -/
theorem exprInterior_union (X Y : Set Point) :
    exprInterior (X ∪ Y) = exprInterior X ∩ exprInterior Y := by
  ext q
  constructor
  · rintro ⟨hq, hall⟩
    exact ⟨⟨hq, fun p hp => hall p (Or.inl hp)⟩, ⟨hq, fun p hp => hall p (Or.inr hp)⟩⟩
  · rintro ⟨⟨hq, hX⟩, ⟨-, hY⟩⟩
    refine ⟨hq, fun p hp => ?_⟩
    rcases hp with hp | hp
    · exact hX p hp
    · exact hY p hp

/-- The carved region of a union is the union of the carved regions. -/
theorem carved_union (X Y : Set Point) :
    cone \ exprInterior (X ∪ Y) = (cone \ exprInterior X) ∪ (cone \ exprInterior Y) := by
  rw [exprInterior_union, Set.sdiff_inter]

/-- **Monotone, set form.** Adding expression places cannot shrink the carved region. -/
theorem carved_mono {X Y : Set Point} (h : X ⊆ Y) :
    cone \ exprInterior X ⊆ cone \ exprInterior Y :=
  Set.sdiff_subset_sdiff_right (exprInterior_anti h)

/-- The carved region of an intersection lies in the intersection of the carved regions. -/
theorem carved_inter_subset (X Y : Set Point) :
    cone \ exprInterior (X ∩ Y) ⊆ (cone \ exprInterior X) ∩ (cone \ exprInterior Y) :=
  Set.subset_inter (carved_mono Set.inter_subset_left) (carved_mono Set.inter_subset_right)

/-- Every carved region is measurable: the cone is closed and so is the interior. -/
theorem carved_measurableSet (X : Set Point) : MeasurableSet (cone \ exprInterior X) :=
  cone_isClosed.measurableSet.diff
    (by rw [exprInterior_eq_dualIn]; exact (dualIn_isClosed _).measurableSet)

/-- With no expression, nothing is carved. -/
theorem carved_empty : cone \ exprInterior (∅ : Set Point) = ∅ := by
  rw [exprInterior_eq_cone_of_subset (Set.empty_subset _), Set.sdiff_self]

/-! ## 2. Monotone: carved volume, interior residual, share -/

/-- Adding expression places cannot decrease the carved volume. -/
theorem volume_carved_mono {X Y : Set Point} (h : X ⊆ Y) :
    volume (cone \ exprInterior X) ≤ volume (cone \ exprInterior Y) :=
  measure_mono (carved_mono h)

/-- Adding expression places cannot decrease the interior residual. -/
theorem irv_mono {X Y : Set Point} (h : X ⊆ Y) : irv X ≤ irv Y :=
  irv_le_of_subset (exprInterior_anti h)

/-- **Monotone, share form.** Adding expression places cannot decrease the share. -/
theorem iotaE_mono {X Y : Set Point} (h : X ⊆ Y) : iotaE X ≤ iotaE Y :=
  div_le_div_of_nonneg_right (irv_mono h) (by positivity)

theorem irv_empty : irv (∅ : Set Point) = 0 := by
  unfold irv; rw [carved_empty, measure_empty, ENNReal.toReal_zero]

theorem iotaE_empty : iotaE (∅ : Set Point) = 0 := by
  unfold iotaE; rw [irv_empty, zero_div]

/-! ## 3. Submodular: carved volume, interior residual, share -/

/-- **Submodular, carved-volume form.** The volume of the carved region is a submodular function
of the expression places. -/
theorem volume_carved_submodular (X Y : Set Point) :
    volume (cone \ exprInterior (X ∪ Y)) + volume (cone \ exprInterior (X ∩ Y)) ≤
      volume (cone \ exprInterior X) + volume (cone \ exprInterior Y) :=
  calc volume (cone \ exprInterior (X ∪ Y)) + volume (cone \ exprInterior (X ∩ Y))
      = volume ((cone \ exprInterior X) ∪ (cone \ exprInterior Y)) +
          volume (cone \ exprInterior (X ∩ Y)) := by rw [carved_union]
    _ ≤ volume ((cone \ exprInterior X) ∪ (cone \ exprInterior Y)) +
          volume ((cone \ exprInterior X) ∩ (cone \ exprInterior Y)) :=
        add_le_add le_rfl (measure_mono (carved_inter_subset X Y))
    _ = volume (cone \ exprInterior X) + volume (cone \ exprInterior Y) :=
        measure_union_add_inter _ (carved_measurableSet Y)

/-- **Submodular, interior-residual form** (real-valued). -/
theorem irv_submodular (X Y : Set Point) :
    irv (X ∪ Y) + irv (X ∩ Y) ≤ irv X + irv Y := by
  have h := ENNReal.toReal_mono (ENNReal.add_ne_top.mpr ⟨carved_finite X, carved_finite Y⟩)
    (volume_carved_submodular X Y)
  rw [ENNReal.toReal_add (carved_finite _) (carved_finite _),
    ENNReal.toReal_add (carved_finite _) (carved_finite _)] at h
  exact h

/-- **Submodular, share form.** -/
theorem iotaE_submodular (X Y : Set Point) :
    iotaE (X ∪ Y) + iotaE (X ∩ Y) ≤ iotaE X + iotaE Y := by
  unfold iotaE
  rw [← add_div, ← add_div]
  exact div_le_div_of_nonneg_right (irv_submodular X Y) (by positivity)

/-! ## 4. Diminishing returns: the marginal contribution falls as the set grows -/

/-- Diminishing returns for an arbitrary added set `U` (interior residual). -/
theorem irv_marginal_antitone_set {S T : Set Point} (h : S ⊆ T) (U : Set Point) :
    irv (T ∪ U) - irv T ≤ irv (S ∪ U) - irv S := by
  have h1 := irv_submodular (S ∪ U) T
  have h2 : (S ∪ U) ∪ T = T ∪ U := by
    rw [Set.union_right_comm, Set.union_eq_right.mpr h]
  have h3 : irv S ≤ irv ((S ∪ U) ∩ T) :=
    irv_mono (Set.subset_inter Set.subset_union_left h)
  rw [h2] at h1
  linarith

/-- Diminishing returns for an arbitrary added set `U` (share). -/
theorem iotaE_marginal_antitone_set {S T : Set Point} (h : S ⊆ T) (U : Set Point) :
    iotaE (T ∪ U) - iotaE T ≤ iotaE (S ∪ U) - iotaE S := by
  unfold iotaE
  rw [← sub_div, ← sub_div]
  exact div_le_div_of_nonneg_right (irv_marginal_antitone_set h U) (by positivity)

/-- Diminishing returns for one added place (interior residual). -/
theorem irv_marginal_antitone {S T : Set Point} (h : S ⊆ T) (e : Point) :
    irv (T ∪ {e}) - irv T ≤ irv (S ∪ {e}) - irv S :=
  irv_marginal_antitone_set h {e}

/-- **Diminishing returns, point form.** For expression places `S ⊆ T` and a place `e`, the
marginal share of `e` on top of `T` is at most its marginal share on top of `S`. -/
theorem iotaE_marginal_antitone {S T : Set Point} (h : S ⊆ T) (e : Point) :
    iotaE (T ∪ {e}) - iotaE T ≤ iotaE (S ∪ {e}) - iotaE S :=
  iotaE_marginal_antitone_set h {e}

/-- The marginal share of a place is never negative. -/
theorem iotaE_marginal_nonneg (S : Set Point) (e : Point) :
    0 ≤ iotaE (S ∪ {e}) - iotaE S :=
  sub_nonneg.mpr (iotaE_mono Set.subset_union_left)

/-- **Redundancy.** The marginal share of a place never exceeds its share on its own. -/
theorem iotaE_marginal_le_single (S : Set Point) (e : Point) :
    iotaE (S ∪ {e}) - iotaE S ≤ iotaE {e} := by
  have h := iotaE_marginal_antitone (Set.empty_subset S) e
  rwa [Set.empty_union, iotaE_empty, sub_zero] at h

/-- **Redundancy.** A place already present contributes nothing. -/
theorem iotaE_marginal_eq_zero_of_mem {S : Set Point} {e : Point} (he : e ∈ S) :
    iotaE (S ∪ {e}) - iotaE S = 0 := by
  rw [Set.union_singleton, Set.insert_eq_of_mem he, sub_self]

/-- One expression's share is at most ½ (the share form of `carved_single_le_half`). -/
theorem iotaE_single_le_half {p : Point} (hp : p ∈ slab) : iotaE {p} ≤ 1 / 2 := by
  have h := carved_single_le_half p hp
  rw [volume_cone] at h
  have h' := ENNReal.toReal_mono ENNReal.ofReal_ne_top h
  rw [ENNReal.toReal_mul, ENNReal.toReal_ofReal (by positivity), ENNReal.toReal_ofNat] at h'
  unfold iotaE irv
  rw [div_le_iff₀ (by positivity)]
  linarith

/-- The marginal share of a place of the slab is at most ½. -/
theorem iotaE_marginal_le_half (S : Set Point) {e : Point} (he : e ∈ slab) :
    iotaE (S ∪ {e}) - iotaE S ≤ 1 / 2
```
```lean
/-- The interior of a union of place sets is the intersection of the interiors. -/
theorem exprInterior_union (X Y : Set Point) :
    exprInterior (X ∪ Y) = exprInterior X ∩ exprInterior Y := by
  ext q
  constructor
  · rintro ⟨hq, hall⟩
    exact ⟨⟨hq, fun p hp => hall p (Or.inl hp)⟩, ⟨hq, fun p hp => hall p (Or.inr hp)⟩⟩
  · rintro ⟨⟨hq, hX⟩, ⟨-, hY⟩⟩
    refine ⟨hq, fun p hp => ?_⟩
    rcases hp with hp | hp
    · exact hX p hp
    · exact hY p hp

/-- The carved region of a union is the union of the carved regions. -/
theorem carved_union (X Y : Set Point) :
    cone \ exprInterior (X ∪ Y) = (cone \ exprInterior X) ∪ (cone \ exprInterior Y) := by
  rw [exprInterior_union, Set.sdiff_inter]

/-- **Monotone, set form.** Adding expression places cannot shrink the carved region. -/
theorem carved_mono {X Y : Set Point} (h : X ⊆ Y) :
    cone \ exprInterior X ⊆ cone \ exprInterior Y :=
  Set.sdiff_subset_sdiff_right (exprInterior_anti h)

/-- The carved region of an intersection lies in the intersection of the carved regions. -/
theorem carved_inter_subset (X Y : Set Point) :
    cone \ exprInterior (X ∩ Y) ⊆ (cone \ exprInterior X) ∩ (cone \ exprInterior Y) :=
  Set.subset_inter (carved_mono Set.inter_subset_left) (carved_mono Set.inter_subset_right)

/-- Every carved region is measurable: the cone is closed and so is the interior. -/
theorem carved_measurableSet (X : Set Point) : MeasurableSet (cone \ exprInterior X) :=
  cone_isClosed.measurableSet.diff
    (by rw [exprInterior_eq_dualIn]; exact (dualIn_isClosed _).measurableSet)

/-- With no expression, nothing is carved. -/
theorem carved_empty : cone \ exprInterior (∅ : Set Point) = ∅ := by
  rw [exprInterior_eq_cone_of_subset (Set.empty_subset _), Set.sdiff_self]

/-! ## 2. Monotone: carved volume, interior residual, share -/

/-- Adding expression places cannot decrease the carved volume. -/
theorem volume_carved_mono {X Y : Set Point} (h : X ⊆ Y) :
    volume (cone \ exprInterior X) ≤ volume (cone \ exprInterior Y) :=
  measure_mono (carved_mono h)

/-- Adding expression places cannot decrease the interior residual. -/
theorem irv_mono {X Y : Set Point} (h : X ⊆ Y) : irv X ≤ irv Y :=
  irv_le_of_subset (exprInterior_anti h)

/-- **Monotone, share form.** Adding expression places cannot decrease the share. -/
theorem iotaE_mono {X Y : Set Point} (h : X ⊆ Y) : iotaE X ≤ iotaE Y :=
  div_le_div_of_nonneg_right (irv_mono h) (by positivity)

theorem irv_empty : irv (∅ : Set Point) = 0 := by
  unfold irv; rw [carved_empty, measure_empty, ENNReal.toReal_zero]

theorem iotaE_empty : iotaE (∅ : Set Point) = 0 := by
  unfold iotaE; rw [irv_empty, zero_div]

/-! ## 3. Submodular: carved volume, interior residual, share -/

/-- **Submodular, carved-volume form.** The volume of the carved region is a submodular function
of the expression places. -/
theorem volume_carved_submodular (X Y : Set Point) :
    volume (cone \ exprInterior (X ∪ Y)) + volume (cone \ exprInterior (X ∩ Y)) ≤
      volume (cone \ exprInterior X) + volume (cone \ exprInterior Y) :=
  calc volume (cone \ exprInterior (X ∪ Y)) + volume (cone \ exprInterior (X ∩ Y))
      = volume ((cone \ exprInterior X) ∪ (cone \ exprInterior Y)) +
          volume (cone \ exprInterior (X ∩ Y)) := by rw [carved_union]
    _ ≤ volume ((cone \ exprInterior X) ∪ (cone \ exprInterior Y)) +
          volume ((cone \ exprInterior X) ∩ (cone \ exprInterior Y)) :=
        add_le_add le_rfl (measure_mono (carved_inter_subset X Y))
    _ = volume (cone \ exprInterior X) + volume (cone \ exprInterior Y) :=
        measure_union_add_inter _ (carved_measurableSet Y)

/-- **Submodular, interior-residual form** (real-valued). -/
theorem irv_submodular (X Y : Set Point) :
    irv (X ∪ Y) + irv (X ∩ Y) ≤ irv X + irv Y := by
  have h := ENNReal.toReal_mono (ENNReal.add_ne_top.mpr ⟨carved_finite X, carved_finite Y⟩)
    (volume_carved_submodular X Y)
  rw [ENNReal.toReal_add (carved_finite _) (carved_finite _),
    ENNReal.toReal_add (carved_finite _) (carved_finite _)] at h
  exact h

/-- **Submodular, share form.** -/
theorem iotaE_submodular (X Y : Set Point) :
    iotaE (X ∪ Y) + iotaE (X ∩ Y) ≤ iotaE X + iotaE Y := by
  unfold iotaE
  rw [← add_div, ← add_div]
  exact div_le_div_of_nonneg_right (irv_submodular X Y) (by positivity)

/-! ## 4. Diminishing returns: the marginal contribution falls as the set grows -/

/-- Diminishing returns for an arbitrary added set `U` (interior residual). -/
theorem irv_marginal_antitone_set {S T : Set Point} (h : S ⊆ T) (U : Set Point) :
    irv (T ∪ U) - irv T ≤ irv (S ∪ U) - irv S := by
  have h1 := irv_submodular (S ∪ U) T
  have h2 : (S ∪ U) ∪ T = T ∪ U := by
    rw [Set.union_right_comm, Set.union_eq_right.mpr h]
  have h3 : irv S ≤ irv ((S ∪ U) ∩ T) :=
    irv_mono (Set.subset_inter Set.subset_union_left h)
  rw [h2] at h1
  linarith

/-- Diminishing returns for an arbitrary added set `U` (share). -/
theorem iotaE_marginal_antitone_set {S T : Set Point} (h : S ⊆ T) (U : Set Point) :
    iotaE (T ∪ U) - iotaE T ≤ iotaE (S ∪ U) - iotaE S := by
  unfold iotaE
  rw [← sub_div, ← sub_div]
  exact div_le_div_of_nonneg_right (irv_marginal_antitone_set h U) (by positivity)

/-- Diminishing returns for one added place (interior residual). -/
theorem irv_marginal_antitone {S T : Set Point} (h : S ⊆ T) (e : Point) :
    irv (T ∪ {e}) - irv T ≤ irv (S ∪ {e}) - irv S :=
  irv_marginal_antitone_set h {e}

/-- **Diminishing returns, point form.** For expression places `S ⊆ T` and a place `e`, the
marginal share of `e` on top of `T` is at most its marginal share on top of `S`. -/
theorem iotaE_marginal_antitone {S T : Set Point} (h : S ⊆ T) (e : Point) :
    iotaE (T ∪ {e}) - iotaE T ≤ iotaE (S ∪ {e}) - iotaE S :=
  iotaE_marginal_antitone_set h {e}

/-- The marginal share of a place is never negative. -/
theorem iotaE_marginal_nonneg (S : Set Point) (e : Point) :
    0 ≤ iotaE (S ∪ {e}) - iotaE S :=
  sub_nonneg.mpr (iotaE_mono Set.subset_union_left)

/-- **Redundancy.** The marginal share of a place never exceeds its share on its own. -/
theorem iotaE_marginal_le_single (S : Set Point) (e : Point) :
    iotaE (S ∪ {e}) - iotaE S ≤ iotaE {e} := by
  have h := iotaE_marginal_antitone (Set.empty_subset S) e
  rwa [Set.empty_union, iotaE_empty, sub_zero] at h

/-- **Redundancy.** A place already present contributes nothing. -/
theorem iotaE_marginal_eq_zero_of_mem {S : Set Point} {e : Point} (he : e ∈ S) :
    iotaE (S ∪ {e}) - iotaE S = 0 := by
  rw [Set.union_singleton, Set.insert_eq_of_mem he, sub_self]

/-- One expression's share is at most ½ (the share form of `carved_single_le_half`). -/
theorem iotaE_single_le_half {p : Point} (hp : p ∈ slab) : iotaE {p} ≤ 1 / 2 := by
  have h := carved_single_le_half p hp
  rw [volume_cone] at h
  have h' := ENNReal.toReal_mono ENNReal.ofReal_ne_top h
  rw [ENNReal.toReal_mul, ENNReal.toReal_ofReal (by positivity), ENNReal.toReal_ofNat] at h'
  unfold iotaE irv
  rw [div_le_iff₀ (by positivity)]
  linarith

/-- The marginal share of a place of the slab is at most ½. -/
theorem iotaE_marginal_le_half (S : Set Point) {e : Point} (he : e ∈ slab) :
    iotaE (S ∪ {e}) - iotaE S ≤ 1 / 2 :=
  (iotaE_marginal_le_single S e).trans (iotaE_single_le_half he)

/-- **Redundancy against relative departure.** The marginal share of an expression at height
`h < 1` with departure `d ≥ 0` is at most `F (d / (1 - h))`, its own share (`interior_share_relDep`). -/
theorem iotaE_marginal_le_relDep (S : Set Point) (p : Place) (hp : p.Outside) (hh : p.height < 1)
    (hd : 0 ≤ p.departure) :
    iotaE (S ∪ {toPoint p}) - iotaE S ≤ F (p.departure / (1 - p.height))
```

## 9. `finite-sandwich`

**In plain words:** For any finite group of cells, the joint room is at least the largest single amount and at most the smaller of the whole cone and the sum of the single amounts.

- File: `theory/proofs/lean/Obelisk/FiniteSandwich.lean`, blob `e6b3726d2915`, added in `377a2a0 2026-10-20`, unchanged since (last change `377a2a0`).
- Claim map: id `finite-sandwich`, status `proved`.
- Evidence: `reproduce-final.log`; every declaration below: axioms `propext`, `Classical.choice`, `Quot.sound` only.

Exact statements:

```lean
/-- The joint interior share of a finite set is at most the sum of its singleton shares. -/
theorem iotaE_finset_le_sum (S : Finset Point) :
    iotaE (↑S : Set Point) ≤ ∑ p ∈ S, iotaE {p}
```
```lean
/-- The joint interior share of a finite set is at most the sum of its singleton shares. -/
theorem iotaE_finset_le_sum (S : Finset Point) :
    iotaE (↑S : Set Point) ≤ ∑ p ∈ S, iotaE {p} := by
  unfold iotaE
  rw [← Finset.sum_div]
  apply div_le_div_of_nonneg_right _ (by positivity)
  unfold irv
  calc
    (volume (cone \ exprInterior (↑S : Set Point))).toReal ≤
        (∑ p ∈ S, volume (cone \ exprInterior {p})).toReal :=
      ENNReal.toReal_mono
        (ENNReal.sum_ne_top.mpr fun p _ => carved_finite {p})
        (irv_le_sum S)
    _ = ∑ p ∈ S, (volume (cone \ exprInterior {p})).toReal :=
      ENNReal.toReal_sum fun p _ => carved_finite {p}

/-- **Finite sandwich, including the empty-set convention.** Every singleton share in `S` is at
most its joint share; that joint share is at most both `1` and the sum of the singleton shares. -/
theorem iotaE_finset_sandwich (S : Finset Point) :
    (∀ p ∈ S, iotaE {p} ≤ iotaE (↑S : Set Point)) ∧
      iotaE (↑S : Set Point) ≤ min 1 (∑ p ∈ S, iotaE {p})
```
```lean
/-- The joint interior share of a finite set is at most the sum of its singleton shares. -/
theorem iotaE_finset_le_sum (S : Finset Point) :
    iotaE (↑S : Set Point) ≤ ∑ p ∈ S, iotaE {p} := by
  unfold iotaE
  rw [← Finset.sum_div]
  apply div_le_div_of_nonneg_right _ (by positivity)
  unfold irv
  calc
    (volume (cone \ exprInterior (↑S : Set Point))).toReal ≤
        (∑ p ∈ S, volume (cone \ exprInterior {p})).toReal :=
      ENNReal.toReal_mono
        (ENNReal.sum_ne_top.mpr fun p _ => carved_finite {p})
        (irv_le_sum S)
    _ = ∑ p ∈ S, (volume (cone \ exprInterior {p})).toReal :=
      ENNReal.toReal_sum fun p _ => carved_finite {p}

/-- **Finite sandwich, including the empty-set convention.** Every singleton share in `S` is at
most its joint share; that joint share is at most both `1` and the sum of the singleton shares. -/
theorem iotaE_finset_sandwich (S : Finset Point) :
    (∀ p ∈ S, iotaE {p} ≤ iotaE (↑S : Set Point)) ∧
      iotaE (↑S : Set Point) ≤ min 1 (∑ p ∈ S, iotaE {p}) := by
  constructor
  · intro p hp
    exact iotaE_mono (Set.singleton_subset_iff.mpr (by simpa using hp))
  · exact le_min (iotaE_mem _).2 (iotaE_finset_le_sum S)

/-- **Finite sandwich, nonempty largest-singleton form.** -/
theorem iotaE_finset_sandwich_nonempty (S : Finset Point) (hS : S.Nonempty) :
    S.sup' hS (fun p => iotaE {p}) ≤ iotaE (↑S : Set Point) ∧
      iotaE (↑S : Set Point) ≤ min 1 (∑ p ∈ S, iotaE {p})
```

## Not in this record

The tenth item of the old 22 October list (one pending sentence of the formal rules, register row CL-209) is not one of the nine and is not decided here.
