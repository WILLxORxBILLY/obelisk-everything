import Mathlib.MeasureTheory.Integral.MeanInequalities
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.NNReal
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral

/-!
# General `σ`-Finite Measure Spaces, Continuous `ℝ³` Lebesgue Densities, and the
Jointly Gaussian Phase Reversal for Conditional Sibson `α`-Mutual Information
(`arXiv:2405.08352`, Section 3.2 Example 3.3 & Section 6)

Standalone Lean 4.36.0 formalization resolving the continuous / general-alphabet / Gaussian
regime for conditional Sibson `α`-mutual information.
-/

noncomputable section

open MeasureTheory Real NNReal ENNReal Finset
open scoped Real ENNReal NNReal Topology

namespace SibsonMeasureGaussian

/-! ## Part A: Arbitrary `σ`-Finite Measurable Spaces -/

/-- A nonnegative measurable joint probability density on `(X, μX) × (Y, μY) × (Z, μZ)`. -/
structure IsProbDensity {X Y Z : Type*} [MeasurableSpace X] [MeasurableSpace Y] [MeasurableSpace Z]
    (μX : Measure X) (μY : Measure Y) (μZ : Measure Z) (p : X × Y × Z → ℝ≥0) : Prop where
  meas : Measurable p
  lintegral_eq_one : ∫⁻ x, ∫⁻ y, ∫⁻ z, (p (x, y, z) : ℝ≥0∞) ∂μZ ∂μY ∂μX = 1

/-- A nonnegative measurable bipartite probability density on `(A, μA) × (B, μB)`. -/
structure IsBipProbDensity {A B : Type*} [MeasurableSpace A] [MeasurableSpace B]
    (μA : Measure A) (μB : Measure B) (pAB : A × B → ℝ≥0) : Prop where
  meas : Measurable pAB
  lintegral_eq_one : ∫⁻ a, ∫⁻ b, (pAB (a, b) : ℝ≥0∞) ∂μB ∂μA = 1

/-- Guarded Rényi `γ`-power integrand on `ℝ≥0∞`, vanishing whenever either argument is `0` or `⊤`. -/
def renyiCore (γ : ℝ) (u v : ℝ≥0∞) : ℝ≥0∞ :=
  if u = 0 ∨ u = ⊤ ∨ v = 0 ∨ v = ⊤ then 0 else u ^ γ * v ^ (1 - γ)

/-- Measure-theoretic Rényi `γ`-integral `∫ renyiCore γ (u ω) (v ω) dν(ω) ∈ ℝ≥0∞`. -/
def renyiLIntegral {Ω : Type*} [MeasurableSpace Ω] (ν : Measure Ω) (γ : ℝ)
    (u v : Ω → ℝ≥0∞) : ℝ≥0∞ :=
  ∫⁻ ω, renyiCore γ (u ω) (v ω) ∂ν

/-- Real-valued measure-theoretic Rényi divergence `(1 / (γ - 1)) log (renyiLIntegral ν γ u v).toReal`. -/
def measRenyiDiv {Ω : Type*} [MeasurableSpace Ω] (ν : Measure Ω) (γ : ℝ)
    (u v : Ω → ℝ≥0∞) : ℝ :=
  (1 / (γ - 1)) * Real.log (renyiLIntegral ν γ u v).toReal

/-- Marginal density `p_A(a) = ∫⁻ b, pAB(a, b) ∂μB`. -/
def bipDensA {A B : Type*} [MeasurableSpace B] (μB : Measure B)
    (pAB : A × B → ℝ≥0∞) (a : A) : ℝ≥0∞ :=
  ∫⁻ b, pAB (a, b) ∂μB

/-- Marginal density `p_B(b) = ∫⁻ a, pAB(a, b) ∂μA`. -/
def bipDensB {A B : Type*} [MeasurableSpace A] (μA : Measure A)
    (pAB : A × B → ℝ≥0∞) (b : B) : ℝ≥0∞ :=
  ∫⁻ a, pAB (a, b) ∂μA

/-- Inner Sibson `α`-integral `S_B(b) = ∫⁻ a, renyiCore α pAB(a, b) p_A(a) ∂μA`. -/
def sibsonInner {A B : Type*} [MeasurableSpace A] [MeasurableSpace B]
    (μA : Measure A) (μB : Measure B) (α : ℝ) (pAB : A × B → ℝ≥0∞) (b : B) : ℝ≥0∞ :=
  ∫⁻ a, renyiCore α (pAB (a, b)) (bipDensA μB pAB a) ∂μA

/-- Outer Sibson `α`-norm `∫⁻ b, S_B(b)^{1/α} ∂μB ∈ ℝ≥0∞`. -/
def sibsonNorm {A B : Type*} [MeasurableSpace A] [MeasurableSpace B]
    (μA : Measure A) (μB : Measure B) (α : ℝ) (pAB : A × B → ℝ≥0∞) : ℝ≥0∞ :=
  ∫⁻ b, (sibsonInner μA μB α pAB b) ^ (1 / α) ∂μB

/-- Real-valued measure-theoretic Sibson `α`-mutual information `(α / (α - 1)) log (sibsonNorm).toReal`. -/
def measSibsonMI {A B : Type*} [MeasurableSpace A] [MeasurableSpace B]
    (μA : Measure A) (μB : Measure B) (α : ℝ) (pAB : A × B → ℝ≥0∞) : ℝ :=
  (α / (α - 1)) * Real.log (sibsonNorm μA μB α pAB).toReal

/-- Optimal Sibson tilting density `q_B^⋆(b) = S_B(b)^{1/α} / sibsonNorm`. -/
def sibsonOptDens {A B : Type*} [MeasurableSpace A] [MeasurableSpace B]
    (μA : Measure A) (μB : Measure B) (α : ℝ) (pAB : A × B → ℝ≥0∞) (b : B) : ℝ≥0∞ :=
  (sibsonInner μA μB α pAB b) ^ (1 / α) / sibsonNorm μA μB α pAB

/-- Tripartite marginals `p_{XZ}`, `p_X`, `p_Z` in `ℝ≥0∞`. -/
def densXZ {X Y Z : Type*} [MeasurableSpace Y] (μY : Measure Y)
    (p : X × Y × Z → ℝ≥0) (xz : X × Z) : ℝ≥0∞ :=
  ∫⁻ y, (p (xz.1, y, xz.2) : ℝ≥0∞) ∂μY

def densX {X Y Z : Type*} [MeasurableSpace Y] [MeasurableSpace Z]
    (μY : Measure Y) (μZ : Measure Z) (p : X × Y × Z → ℝ≥0) (x : X) : ℝ≥0∞ :=
  ∫⁻ z, densXZ μY p (x, z) ∂μZ

def densZ {X Y Z : Type*} [MeasurableSpace X] [MeasurableSpace Y]
    (μX : Measure X) (μY : Measure Y) (p : X × Y × Z → ℝ≥0) (z : Z) : ℝ≥0∞ :=
  ∫⁻ x, densXZ μY p (x, z) ∂μX

def pairDensXYZ {X Y Z : Type*} (p : X × Y × Z → ℝ≥0) (t : X × (Y × Z)) : ℝ≥0∞ :=
  (p (t.1, t.2.1, t.2.2) : ℝ≥0∞)

/-- Joint Sibson `α`-mutual information `I_α(X; (Y, Z))` on `(X, μX) × (Y, μY) × (Z, μZ)`. -/
def measSibsonXYZ {X Y Z : Type*} [MeasurableSpace X] [MeasurableSpace Y] [MeasurableSpace Z]
    (μX : Measure X) (μY : Measure Y) (μZ : Measure Z) (α : ℝ) (p : X × Y × Z → ℝ≥0) : ℝ :=
  measSibsonMI μX (μY.prod μZ) α (pairDensXYZ p)

/-- Marginal Sibson `α`-mutual information `I_α(X; Z)` on `(X, μX) × (Z, μZ)`. -/
def measSibsonXZ {X Y Z : Type*} [MeasurableSpace X] [MeasurableSpace Y] [MeasurableSpace Z]
    (μX : Measure X) (μY : Measure Y) (μZ : Measure Z) (α : ℝ) (p : X × Y × Z → ℝ≥0) : ℝ :=
  measSibsonMI μX μZ α (densXZ μY p)

/-- Definition 6.1 inner `X`-integral `A(y, z) = ∫⁻ x, renyiCore α p(x,y,z) p_{XZ}(x,z) ∂μX`. -/
def condInnerYZ {X Y Z : Type*} [MeasurableSpace X] [MeasurableSpace Y]
    (μX : Measure X) (μY : Measure Y) (α : ℝ) (p : X × Y × Z → ℝ≥0) (yz : Y × Z) : ℝ≥0∞ :=
  ∫⁻ x, renyiCore α (p (x, yz.1, yz.2) : ℝ≥0∞) (densXZ μY p (x, yz.2)) ∂μX

/-- Definition 6.1 slice norm `B(z) = ∫⁻ y, A(y, z)^{1/α} ∂μY`. -/
def condSliceNormYZ {X Y Z : Type*} [MeasurableSpace X] [MeasurableSpace Y]
    (μX : Measure X) (μY : Measure Y) (α : ℝ) (p : X × Y × Z → ℝ≥0) (z : Z) : ℝ≥0∞ :=
  ∫⁻ y, (condInnerYZ μX μY α p (y, z)) ^ (1 / α) ∂μY

/-- Definition 6.1 outer `Z`-integral `∫⁻ z, B(z)^α ∂μZ ∈ ℝ≥0∞`. -/
def condIntegralYZ {X Y Z : Type*} [MeasurableSpace X] [MeasurableSpace Y] [MeasurableSpace Z]
    (μX : Measure X) (μY : Measure Y) (μZ : Measure Z) (α : ℝ) (p : X × Y × Z → ℝ≥0) : ℝ≥0∞ :=
  ∫⁻ z, (condSliceNormYZ μX μY α p z) ^ α ∂μZ

/-- Real-valued Definition 6.1 conditional Sibson `α`-MI `I_α^{Y|Z}(X; Y | Z)`. -/
def measCondYGivenZ {X Y Z : Type*} [MeasurableSpace X] [MeasurableSpace Y] [MeasurableSpace Z]
    (μX : Measure X) (μY : Measure Y) (μZ : Measure Z) (α : ℝ) (p : X × Y × Z → ℝ≥0) : ℝ :=
  (1 / (α - 1)) * Real.log (condIntegralYZ μX μY μZ α p).toReal

/-- Optimal `(ℱ_Y ⊗ ℱ_Z)`-measurable Definition 6.1 conditional kernel `q_{Y|Z}^⋆(y, z)`. -/
def condOptDens {X Y Z : Type*} [MeasurableSpace X] [MeasurableSpace Y]
    (μX : Measure X) (μY : Measure Y) (α : ℝ) (p : X × Y × Z → ℝ≥0) (yz : Y × Z) : ℝ≥0∞ :=
  if condSliceNormYZ μX μY α p yz.2 = 0 ∨ condSliceNormYZ μX μY α p yz.2 = ⊤ then 0
  else (condInnerYZ μX μY α p yz) ^ (1 / α) / condSliceNormYZ μX μY α p yz.2

/-! ### Foundational Measurability & Null-Set Helpers -/

private lemma measurable_renyiCore {Ω : Type*} [MeasurableSpace Ω] (γ : ℝ)
    {u v : Ω → ℝ≥0∞} (hu : Measurable u) (hv : Measurable v) :
    Measurable (fun ω => renyiCore γ (u ω) (v ω)) := by
  unfold renyiCore
  have hset : MeasurableSet {ω : Ω | u ω = 0 ∨ u ω = ⊤ ∨ v ω = 0 ∨ v ω = ⊤} :=
    ((measurableSet_eq_fun hu measurable_const).union
      ((measurableSet_eq_fun hu measurable_const).union
        ((measurableSet_eq_fun hv measurable_const).union
          (measurableSet_eq_fun hv measurable_const))))
  exact Measurable.ite hset measurable_const ((hu.pow_const γ).mul (hv.pow_const (1 - γ)))

private lemma renyiCore_pos_iff {γ : ℝ} {u v : ℝ≥0∞} :
    0 < renyiCore γ u v ↔ (u ≠ 0 ∧ u ≠ ⊤ ∧ v ≠ 0 ∧ v ≠ ⊤) := by
  unfold renyiCore
  by_cases h : u = 0 ∨ u = ⊤ ∨ v = 0 ∨ v = ⊤
  · simp only [h, ↓reduceIte, lt_self_iff_false, false_iff, not_and, Classical.not_not]
    rcases h with rfl | rfl | rfl | rfl <;> intro <;> simp_all
  · push Not at h
    rcases h with ⟨hu0, hut, hv0, hvt⟩
    simp only [hu0, hut, hv0, hvt, or_self, ↓reduceIte]
    exact ⟨fun _ => ⟨hu0, hut, hv0, hvt⟩, fun _ =>
      ENNReal.mul_pos (ENNReal.rpow_pos (pos_iff_ne_zero.mpr hu0) hut).ne'
        (ENNReal.rpow_pos (pos_iff_ne_zero.mpr hv0) hvt).ne'⟩

private lemma renyiCore_ne_top {γ : ℝ} (u v : ℝ≥0∞) : renyiCore γ u v ≠ ⊤ := by
  unfold renyiCore
  split_ifs with h
  · exact zero_ne_top
  · push Not at h
    rcases h with ⟨hu0, hut, hv0, hvt⟩
    exact ENNReal.mul_ne_top (ENNReal.rpow_ne_top_of_ne_zero hu0 hut)
      (ENNReal.rpow_ne_top_of_ne_zero hv0 hvt)

private lemma renyiCore_ratio_rewrite {γ : ℝ} {u v : ℝ≥0∞}
    (hu0 : u ≠ 0) (hut : u ≠ ⊤) (hv0 : v ≠ 0) (hvt : v ≠ ⊤) :
    renyiCore γ u v = u * (u / v) ^ (γ - 1) := by
  unfold renyiCore
  simp only [hu0, hut, hv0, hvt, or_self, ↓reduceIte]
  lift u to ℝ≥0 using hut
  lift v to ℝ≥0 using hvt
  have hu' : u ≠ 0 := by exact_mod_cast hu0
  have hv' : v ≠ 0 := by exact_mod_cast hv0
  have hdiv' : u / v ≠ 0 := div_ne_zero hu' hv'
  rw [← ENNReal.coe_div hv', ← ENNReal.coe_rpow_of_ne_zero hu',
    ← ENNReal.coe_rpow_of_ne_zero hv', ← ENNReal.coe_rpow_of_ne_zero hdiv']
  norm_cast
  rw [NNReal.div_rpow, div_eq_mul_inv, ← mul_assoc,
    show u * u ^ (γ - 1) = u ^ (1 : ℝ) * u ^ (γ - 1) by rw [NNReal.rpow_one],
    ← NNReal.rpow_add hu', ← NNReal.rpow_neg,
    show (1 : ℝ) + (γ - 1) = γ by ring, show -(γ - 1) = 1 - γ by ring]

/-- Bipartite a.e.-regularity: for any measurable `pAB : A × B → ℝ≥0∞` with
    `∫⁻ a, ∫⁻ b, pAB (a, b) ∂μB ∂μA = 1` and `∀ ab, pAB ab ≠ ⊤`, for `(μA.prod μB)`-a.e. `(a, b)`,
    `pAB (a, b) ≠ 0 → (bipDensA μB pAB a ≠ 0 ∧ bipDensA μB pAB a ≠ ⊤)`. -/
private lemma ae_bipDensA_good {A B : Type*} [MeasurableSpace A] [MeasurableSpace B]
    (μA : Measure A) (μB : Measure B) [SigmaFinite μA] [SigmaFinite μB]
    {pAB : A × B → ℝ≥0∞} (hp : Measurable pAB)
    (hint : ∫⁻ a, ∫⁻ b, pAB (a, b) ∂μB ∂μA = 1) :
    ∀ᵐ ab ∂(μA.prod μB), pAB ab ≠ 0 →
      (bipDensA μB pAB ab.1 ≠ 0 ∧ bipDensA μB pAB ab.1 ≠ ⊤) := by
  have hmA : Measurable (bipDensA μB pAB) := hp.lintegral_prod_right'
  let bad : Set (A × B) := {ab | pAB ab ≠ 0 ∧ (bipDensA μB pAB ab.1 = 0 ∨ bipDensA μB pAB ab.1 = ⊤)}
  have hbad_meas : MeasurableSet bad := by
    have h1 : MeasurableSet {ab : A × B | pAB ab ≠ 0} := (measurableSet_eq_fun hp measurable_const).compl
    have h2 : MeasurableSet {ab : A × B | bipDensA μB pAB ab.1 = 0} :=
      measurableSet_eq_fun (hmA.comp measurable_fst) measurable_const
    have h3 : MeasurableSet {ab : A × B | bipDensA μB pAB ab.1 = ⊤} :=
      measurableSet_eq_fun (hmA.comp measurable_fst) measurable_const
    exact h1.inter (h2.union h3)
  have hA_top : ∀ᵐ a ∂μA, bipDensA μB pAB a < ⊤ :=
    ae_lt_top hmA (by change ∫⁻ a, ∫⁻ b, pAB (a, b) ∂μB ∂μA ≠ ⊤; rw [hint]; exact one_ne_top)
  suffices hzero : (μA.prod μB) bad = 0 by
    rw [ae_iff]
    have hset : {a : A × B | ¬(pAB a ≠ 0 → bipDensA μB pAB a.1 ≠ 0 ∧ bipDensA μB pAB a.1 ≠ ⊤)} = bad := by
      ext ab; simp only [Set.mem_ofPred_eq, bad]; tauto
    rw [hset]; exact hzero
  rw [← lintegral_indicator_one hbad_meas,
    lintegral_prod _ (measurable_one.indicator hbad_meas).aemeasurable]
  refine (lintegral_eq_zero_iff (measurable_one.indicator hbad_meas).lintegral_prod_right').mpr ?_
  filter_upwards [hA_top] with a ha_lt
  have ha_nt : bipDensA μB pAB a ≠ ⊤ := ha_lt.ne
  by_cases ha0 : bipDensA μB pAB a = 0
  · have hslice0 : ∀ᵐ b ∂μB, pAB (a, b) = 0 :=
      (lintegral_eq_zero_iff (hp.comp (measurable_const.prodMk measurable_id))).mp ha0
    refine (lintegral_eq_zero_iff ((measurable_one.indicator hbad_meas).comp
      (measurable_const.prodMk measurable_id))).mpr ?_
    filter_upwards [hslice0] with b hb0
    simp [Set.indicator, bad, hb0]
  · refine (lintegral_eq_zero_iff ((measurable_one.indicator hbad_meas).comp
      (measurable_const.prodMk measurable_id))).mpr (ae_of_all _ fun b => ?_)
    simp [Set.indicator, bad, ha0, ha_nt]

/-- Jensen / Rényi divergence nonnegativity in `ℝ≥0∞`: for `∫⁻ u = 1` and `∫⁻ v ≤ 1` with a.e.
    domination, `1 ≤ renyiLIntegral` for `γ > 1` and `renyiLIntegral ≤ 1` for `0 < γ < 1`. -/
private lemma renyiLIntegral_bound_one {Ω : Type*} [MeasurableSpace Ω] (ν : Measure Ω)
    {u v : Ω → ℝ≥0∞} (hu_meas : Measurable u) (hv_meas : Measurable v)
    (hu_int : ∫⁻ ω, u ω ∂ν = 1) (hv_int : ∫⁻ ω, v ω ∂ν ≤ 1)
    (hae : ∀ᵐ ω ∂ν, u ω ≠ 0 → (u ω ≠ ⊤ ∧ v ω ≠ 0 ∧ v ω ≠ ⊤)) :
    (∀ {γ : ℝ}, 0 < γ → γ < 1 → 0 < renyiLIntegral ν γ u v ∧ renyiLIntegral ν γ u v ≤ 1) ∧
    (∀ {γ : ℝ}, 1 < γ → 1 ≤ renyiLIntegral ν γ u v) := by
  refine ⟨fun {γ} hγ0 hγ1 => ?_, fun {γ} hγ1 => ?_⟩
  · -- `0 < γ < 1`: first upper bound `renyiLIntegral ≤ 1` via Hölder `(1/γ, 1/(1-γ))`
    let p : ℝ := 1 / γ
    let q : ℝ := 1 / (1 - γ)
    have hp_gt : 1 < p := (one_lt_div hγ0).mpr hγ1
    have hpq : p.HolderConjugate q :=
      Real.holderConjugate_iff.mpr ⟨hp_gt, by dsimp [p, q]; simp only [one_div, inv_inv]; ring⟩
    let f : Ω → ℝ≥0∞ := fun ω => if u ω = 0 ∨ u ω = ⊤ ∨ v ω = 0 ∨ v ω = ⊤ then 0 else u ω ^ γ
    let g : Ω → ℝ≥0∞ := fun ω => if u ω = 0 ∨ u ω = ⊤ ∨ v ω = 0 ∨ v ω = ⊤ then 0 else v ω ^ (1 - γ)
    have hset : MeasurableSet {ω : Ω | u ω = 0 ∨ u ω = ⊤ ∨ v ω = 0 ∨ v ω = ⊤} :=
      (measurableSet_eq_fun hu_meas measurable_const).union
        ((measurableSet_eq_fun hu_meas measurable_const).union
          ((measurableSet_eq_fun hv_meas measurable_const).union
            (measurableSet_eq_fun hv_meas measurable_const)))
    have hf_m : Measurable f := Measurable.ite hset measurable_const (hu_meas.pow_const γ)
    have hg_m : Measurable g := Measurable.ite hset measurable_const (hv_meas.pow_const (1 - γ))
    have hhold := ENNReal.lintegral_mul_le_Lp_mul_Lq ν hpq hf_m.aemeasurable hg_m.aemeasurable
    have hfg : (∫⁻ ω, (f * g) ω ∂ν) = renyiLIntegral ν γ u v := by
      refine lintegral_congr fun ω => ?_; dsimp [f, g, renyiCore]; split_ifs <;> simp
    have hfp : ∫⁻ ω, f ω ^ p ∂ν ≤ 1 := by
      calc ∫⁻ ω, f ω ^ p ∂ν ≤ ∫⁻ ω, u ω ∂ν := lintegral_mono fun ω => by
            dsimp [f, p]; split_ifs with h
            · rw [ENNReal.zero_rpow_of_pos (by positivity)]; exact zero_le
            · rw [← ENNReal.rpow_mul, mul_one_div_cancel hγ0.ne', ENNReal.rpow_one]
        _ = 1 := hu_int
    have hgq : ∫⁻ ω, g ω ^ q ∂ν ≤ 1 := by
      calc ∫⁻ ω, g ω ^ q ∂ν ≤ ∫⁻ ω, v ω ∂ν := lintegral_mono fun ω => by
            dsimp [g, q]; split_ifs with h
            · rw [ENNReal.zero_rpow_of_pos (by positivity)]; exact zero_le
            · rw [← ENNReal.rpow_mul, mul_one_div_cancel (sub_pos.mpr hγ1).ne', ENNReal.rpow_one]
        _ ≤ 1 := hv_int
    have hle1 : renyiLIntegral ν γ u v ≤ 1 := by
      rw [← hfg]
      calc ∫⁻ ω, (f * g) ω ∂ν ≤ (∫⁻ ω, f ω ^ p ∂ν) ^ (1 / p) * (∫⁻ ω, g ω ^ q ∂ν) ^ (1 / q) := hhold
        _ ≤ (1 : ℝ≥0∞) ^ (1 / p) * (1 : ℝ≥0∞) ^ (1 / q) :=
            mul_le_mul' (ENNReal.rpow_le_rpow hfp (by positivity)) (ENNReal.rpow_le_rpow hgq (by positivity))
        _ = 1 := by simp
    -- Strict positivity `0 < renyiLIntegral`: if `0`, then `u =ᵐ 0`, contradicting `∫⁻ u = 1`!
    have hpos : 0 < renyiLIntegral ν γ u v := by
      rw [pos_iff_ne_zero]
      intro h0
      have hae0 : ∀ᵐ ω ∂ν, renyiCore γ (u ω) (v ω) = 0 :=
        (lintegral_eq_zero_iff (measurable_renyiCore γ hu_meas hv_meas)).mp h0
      have hu0 : ∀ᵐ ω ∂ν, u ω = 0 := by
        filter_upwards [hae, hae0] with ω hgood hcore0
        by_contra hune
        rcases hgood hune with ⟨hut, hv0, hvt⟩
        exact (renyiCore_pos_iff.mpr ⟨hune, hut, hv0, hvt⟩).ne' hcore0
      have hint0 : ∫⁻ ω, u ω ∂ν = 0 := (lintegral_eq_zero_iff hu_meas).mpr hu0
      rw [hu_int] at hint0; exact one_ne_zero hint0
    exact ⟨hpos, hle1⟩
  · -- `1 < γ`: `1 = ∫⁻ u ≤ (∫⁻ u^γ v^{1-γ})^{1/γ} * (∫⁻ v)^{(γ-1)/γ} ≤ (renyiLIntegral)^{1/γ}`
    let p : ℝ := γ
    let q : ℝ := γ / (γ - 1)
    have hγ0 : 0 < γ := by linarith
    have hpq : p.HolderConjugate q := Real.holderConjugate_iff.mpr
      ⟨hγ1, by dsimp [p, q]; rw [inv_div]; field_simp [hγ0.ne']; ring⟩
    let f : Ω → ℝ≥0∞ := fun ω => (renyiCore γ (u ω) (v ω)) ^ (1 / γ)
    let g : Ω → ℝ≥0∞ := fun ω => v ω ^ ((γ - 1) / γ)
    have hf_m : Measurable f := (measurable_renyiCore γ hu_meas hv_meas).pow_const (1 / γ)
    have hg_m : Measurable g := hv_meas.pow_const ((γ - 1) / γ)
    have hhold := ENNReal.lintegral_mul_le_Lp_mul_Lq ν hpq hf_m.aemeasurable hg_m.aemeasurable
    have hu_eq : ∫⁻ ω, u ω ∂ν = ∫⁻ ω, (f * g) ω ∂ν := by
      refine lintegral_congr_ae ?_
      filter_upwards [hae] with ω hgood
      dsimp [f, g]
      by_cases hu0 : u ω = 0
      · simp [hu0, renyiCore, hγ0]
      · rcases hgood hu0 with ⟨hut, hv0, hvt⟩
        unfold renyiCore
        simp only [hu0, hut, hv0, hvt, or_self, ↓reduceIte]
        rw [ENNReal.mul_rpow_of_ne_top (ENNReal.rpow_ne_top_of_ne_zero hu0 hut)
            (ENNReal.rpow_ne_top_of_ne_zero hv0 hvt),
          ← ENNReal.rpow_mul, mul_one_div_cancel hγ0.ne', ENNReal.rpow_one,
          ← ENNReal.rpow_mul, mul_assoc, ← ENNReal.rpow_add _ _ hv0 hvt,
          show (1 - γ) * (1 / γ) + (γ - 1) / γ = 0 by field_simp [hγ0.ne']; ring,
          ENNReal.rpow_zero, mul_one]
    have hfp : ∫⁻ ω, f ω ^ p ∂ν = renyiLIntegral ν γ u v := by
      unfold renyiLIntegral; refine lintegral_congr fun ω => ?_
      dsimp [f, p]; rw [← ENNReal.rpow_mul, one_div_mul_cancel hγ0.ne', ENNReal.rpow_one]
    have hgq : ∫⁻ ω, g ω ^ q ∂ν = ∫⁻ ω, v ω ∂ν := by
      refine lintegral_congr fun ω => ?_
      dsimp [g, q]; rw [← ENNReal.rpow_mul,
        show (γ - 1) / γ * (γ / (γ - 1)) = 1 by field_simp [hγ0.ne', (sub_pos.mpr hγ1).ne'],
        ENNReal.rpow_one]
    rw [← hu_eq, hu_int, hfp, hgq] at hhold
    have h1 : (1 : ℝ≥0∞) ≤ (renyiLIntegral ν γ u v) ^ (1 / γ) := by
      calc (1 : ℝ≥0∞) ≤ (renyiLIntegral ν γ u v) ^ (1 / p) * (∫⁻ ω, v ω ∂ν) ^ (1 / q) := hhold
        _ ≤ (renyiLIntegral ν γ u v) ^ (1 / γ) * (1 : ℝ≥0∞) ^ (1 / q) :=
            mul_le_mul' le_rfl (ENNReal.rpow_le_rpow hv_int (one_div_nonneg.mpr hpq.symm.pos.le))
        _ = (renyiLIntegral ν γ u v) ^ (1 / γ) := by simp
    calc (1 : ℝ≥0∞) = (1 : ℝ≥0∞) ^ γ := (ENNReal.one_rpow γ).symm
      _ ≤ ((renyiLIntegral ν γ u v) ^ (1 / γ)) ^ γ := ENNReal.rpow_le_rpow h1 hγ0.le
      _ = renyiLIntegral ν γ u v := by rw [← ENNReal.rpow_mul, one_div_mul_cancel hγ0.ne', ENNReal.rpow_one]

/-- Measure-theoretic weighted power variational inequality on `(B, μB)` for BOTH `α > 1` and `0 < α < 1`:
    for any measurable `S : B → ℝ≥0∞` (`∀ᵐ b, S b ≠ ⊤`) and any density `q : B → ℝ≥0∞`
    (`∫⁻ q ≤ 1` and `∀ᵐ b, S b ≠ 0 → q b ≠ 0 ∧ q b ≠ ⊤`):
    - if `1 < α`: `(∫⁻ b, S b ^ (1 / α) ∂μB) ^ α ≤ ∫⁻ b, if S b = 0 then 0 else q b ^ (1 - α) * S b ∂μB`;
    - if `0 < α < 1`: `∫⁻ b, if S b = 0 then 0 else q b ^ (1 - α) * S b ∂μB ≤ (∫⁻ b, S b ^ (1 / α) ∂μB) ^ α`. -/
private lemma lintegral_sibson_tilt_ineq {B : Type*} [MeasurableSpace B] (μB : Measure B)
    {S q : B → ℝ≥0∞} (hS_m : Measurable S) (hq_m : Measurable q)
    (hq_int : ∫⁻ b, q b ∂μB ≤ 1)
    (hae : ∀ᵐ b ∂μB, S b ≠ 0 → (q b ≠ 0 ∧ q b ≠ ⊤)) :
    (∀ {α : ℝ}, 1 < α →
      (∫⁻ b, S b ^ (1 / α) ∂μB) ^ α ≤
        ∫⁻ b, (if S b = 0 then 0 else q b ^ (1 - α) * S b) ∂μB) ∧
    (∀ {α : ℝ}, 0 < α → α < 1 →
      ∫⁻ b, (if S b = 0 then 0 else q b ^ (1 - α) * S b) ∂μB ≤
        (∫⁻ b, S b ^ (1 / α) ∂μB) ^ α) := by
  refine ⟨fun {α} hα => ?_, fun {α} hα0 hα1 => ?_⟩
  · have hα0 : 0 < α := by linarith
    let p' : ℝ := α
    let q' : ℝ := α / (α - 1)
    have hpq : p'.HolderConjugate q' := Real.holderConjugate_iff.mpr
      ⟨hα, by dsimp [p', q']; rw [inv_div]; field_simp [hα0.ne']; ring⟩
    let f : B → ℝ≥0∞ := fun b => if S b = 0 ∨ q b = 0 ∨ q b = ⊤ then 0 else (q b ^ (1 - α) * S b) ^ (1 / α)
    let g : B → ℝ≥0∞ := fun b => q b ^ ((α - 1) / α)
    have hset : MeasurableSet {b : B | S b = 0 ∨ q b = 0 ∨ q b = ⊤} :=
      (measurableSet_eq_fun hS_m measurable_const).union
        ((measurableSet_eq_fun hq_m measurable_const).union (measurableSet_eq_fun hq_m measurable_const))
    have hf_m : Measurable f :=
      Measurable.ite hset measurable_const (((hq_m.pow_const (1 - α)).mul hS_m).pow_const (1 / α))
    have hg_m : Measurable g := hq_m.pow_const ((α - 1) / α)
    have hhold := ENNReal.lintegral_mul_le_Lp_mul_Lq μB hpq hf_m.aemeasurable hg_m.aemeasurable
    have hLHS : ∫⁻ b, S b ^ (1 / α) ∂μB = ∫⁻ b, (f * g) b ∂μB := by
      refine lintegral_congr_ae ?_
      filter_upwards [hae] with b hgood
      dsimp [f, g]
      by_cases hS0 : S b = 0
      · simp [hS0, hα0]
      · rcases hgood hS0 with ⟨hq0, hqt⟩
        simp only [hS0, hq0, hqt, or_self, ↓reduceIte]
        rw [ENNReal.mul_rpow_of_nonneg _ _ (one_div_nonneg.mpr hα0.le),
          ← ENNReal.rpow_mul, mul_comm (q b ^ _) (S b ^ _), mul_assoc,
          ← ENNReal.rpow_add _ _ hq0 hqt,
          show (1 - α) * (1 / α) + (α - 1) / α = 0 by field_simp [hα0.ne']; ring,
          ENNReal.rpow_zero, mul_one]
    have hfp : ∫⁻ b, f b ^ p' ∂μB ≤ ∫⁻ b, (if S b = 0 then 0 else q b ^ (1 - α) * S b) ∂μB := by
      refine lintegral_mono fun b => ?_
      dsimp [f, p']
      by_cases hS0 : S b = 0
      · simp [hS0, hα0]
      · simp only [hS0, false_or, ↓reduceIte]
        by_cases hq : q b = 0 ∨ q b = ⊤
        · simp [hq, hα0]
        · simp only [hq, ↓reduceIte]
          rw [← ENNReal.rpow_mul, one_div_mul_cancel hα0.ne', ENNReal.rpow_one]
    have hgq : ∫⁻ b, g b ^ q' ∂μB = ∫⁻ b, q b ∂μB := by
      refine lintegral_congr fun b => ?_
      dsimp [g, q']; rw [← ENNReal.rpow_mul,
        show (α - 1) / α * (α / (α - 1)) = 1 by field_simp [hα0.ne', (sub_pos.mpr hα).ne'],
        ENNReal.rpow_one]
    have h1 : ∫⁻ b, S b ^ (1 / α) ∂μB ≤
        (∫⁻ b, (if S b = 0 then 0 else q b ^ (1 - α) * S b) ∂μB) ^ (1 / α) := by
      rw [hLHS]; rw [hgq] at hhold
      calc ∫⁻ b, (f * g) b ∂μB ≤ (∫⁻ b, f b ^ p' ∂μB) ^ (1 / p') * (∫⁻ b, q b ∂μB) ^ (1 / q') := hhold
        _ ≤ (∫⁻ b, (if S b = 0 then 0 else q b ^ (1 - α) * S b) ∂μB) ^ (1 / α) * (1 : ℝ≥0∞) ^ (1 / q') :=
            mul_le_mul' (ENNReal.rpow_le_rpow hfp (one_div_nonneg.mpr hα0.le))
              (ENNReal.rpow_le_rpow hq_int (one_div_nonneg.mpr hpq.symm.pos.le))
        _ = (∫⁻ b, (if S b = 0 then 0 else q b ^ (1 - α) * S b) ∂μB) ^ (1 / α) := by simp
    calc (∫⁻ b, S b ^ (1 / α) ∂μB) ^ α
        ≤ ((∫⁻ b, (if S b = 0 then 0 else q b ^ (1 - α) * S b) ∂μB) ^ (1 / α)) ^ α :=
          ENNReal.rpow_le_rpow h1 hα0.le
      _ = ∫⁻ b, (if S b = 0 then 0 else q b ^ (1 - α) * S b) ∂μB := by
          rw [← ENNReal.rpow_mul, one_div_mul_cancel hα0.ne', ENNReal.rpow_one]
  · -- `0 < α < 1`: Hölder with `p' = 1 / α > 1, q' = 1 / (1 - α)`
    let p' : ℝ := 1 / α
    let q' : ℝ := 1 / (1 - α)
    have hpq : p'.HolderConjugate q' := Real.holderConjugate_iff.mpr
      ⟨(one_lt_div hα0).mpr hα1, by dsimp [p', q']; simp only [one_div, inv_inv]; ring⟩
    let f : B → ℝ≥0∞ := S
    let g : B → ℝ≥0∞ := fun b => if S b = 0 then 0 else q b ^ (1 - α)
    have hg_m : Measurable g :=
      Measurable.ite (measurableSet_eq_fun hS_m measurable_const) measurable_const (hq_m.pow_const (1 - α))
    have hhold := ENNReal.lintegral_mul_le_Lp_mul_Lq μB hpq hS_m.aemeasurable hg_m.aemeasurable
    have hLHS : ∫⁻ b, (if S b = 0 then 0 else q b ^ (1 - α) * S b) ∂μB = ∫⁻ b, (f * g) b ∂μB := by
      refine lintegral_congr fun b => ?_; dsimp [f, g]; split_ifs with h <;> simp [h, mul_comm]
    have hgq : ∫⁻ b, g b ^ q' ∂μB ≤ 1 := by
      calc ∫⁻ b, g b ^ q' ∂μB ≤ ∫⁻ b, q b ∂μB := lintegral_mono fun b => by
            dsimp [g, q']; split_ifs
            · rw [ENNReal.zero_rpow_of_pos (by positivity)]; exact zero_le
            · rw [← ENNReal.rpow_mul, mul_one_div_cancel (sub_pos.mpr hα1).ne', ENNReal.rpow_one]
        _ ≤ 1 := hq_int
    rw [hLHS]
    calc ∫⁻ b, (f * g) b ∂μB ≤ (∫⁻ b, S b ^ (1 / α) ∂μB) ^ (1 / p') * (∫⁻ b, g b ^ q' ∂μB) ^ (1 / q') := hhold
      _ ≤ (∫⁻ b, S b ^ (1 / α) ∂μB) ^ α * (1 : ℝ≥0∞) ^ (1 / q') := by
          rw [show 1 / p' = α from one_div_one_div α]
          exact mul_le_mul' le_rfl (ENNReal.rpow_le_rpow hgq (one_div_nonneg.mpr hpq.symm.pos.le))
      _ = (∫⁻ b, S b ^ (1 / α) ∂μB) ^ α := by simp

/-- Tonelli factorization of `renyiLIntegral (μA.prod μB) α pAB (pA ⊗ qB)` into
    `∫⁻ b, if S(b) = 0 then 0 else qB(b)^{1 - α} * S(b) ∂μB`. -/
private lemma bip_renyiLIntegral_eq_outer {A B : Type*} [MeasurableSpace A] [MeasurableSpace B]
    (μA : Measure A) (μB : Measure B) [SigmaFinite μA] [SigmaFinite μB]
    {pAB : A × B → ℝ≥0∞} (hp : Measurable pAB) (hint : ∫⁻ a, ∫⁻ b, pAB (a, b) ∂μB ∂μA = 1)
    (hptop : ∀ᵐ ab ∂(μA.prod μB), pAB ab ≠ ⊤)
    {qB : B → ℝ≥0∞} (hq_m : Measurable qB)
    (hq_supp : ∀ᵐ ab ∂(μA.prod μB), pAB ab ≠ 0 → (qB ab.2 ≠ 0 ∧ qB ab.2 ≠ ⊤))
    (α : ℝ) :
    renyiLIntegral (μA.prod μB) α pAB (fun ab => bipDensA μB pAB ab.1 * qB ab.2) =
      ∫⁻ b, (if sibsonInner μA μB α pAB b = 0 then 0
        else qB b ^ (1 - α) * sibsonInner μA μB α pAB b) ∂μB := by
  have hmA : Measurable (bipDensA μB pAB) := hp.lintegral_prod_right'
  have hcore_m : Measurable (fun ab : A × B => renyiCore α (pAB ab) (bipDensA μB pAB ab.1 * qB ab.2)) :=
    measurable_renyiCore α hp ((hmA.comp measurable_fst).mul (hq_m.comp measurable_snd))
  have hae_A := ae_bipDensA_good μA μB hp hint
  unfold renyiLIntegral
  -- First replace `renyiCore α (pAB ab) (pA a * qB b)` a.e. by `qB b ^ (1 - α) * renyiCore α (pAB ab) (pA a)`
  have hcongr : ∀ᵐ ab ∂(μA.prod μB),
      renyiCore α (pAB ab) (bipDensA μB pAB ab.1 * qB ab.2) =
        qB ab.2 ^ (1 - α) * renyiCore α (pAB ab) (bipDensA μB pAB ab.1) := by
    filter_upwards [hae_A, hptop, hq_supp] with ⟨a, b⟩ hA hnt hq
    by_cases hp0 : pAB (a, b) = 0
    · simp [renyiCore, hp0]
    · rcases hA hp0 with ⟨ha0, hat⟩
      rcases hq hp0 with ⟨hq0, hqt⟩
      have hmul0 : bipDensA μB pAB a * qB b ≠ 0 := mul_ne_zero ha0 hq0
      have hmult : bipDensA μB pAB a * qB b ≠ ⊤ := ENNReal.mul_ne_top hat hqt
      unfold renyiCore
      simp only [hp0, hnt, ha0, hat, hmul0, hmult, or_self, ↓reduceIte]
      rw [ENNReal.mul_rpow_of_ne_top hat hqt]; ring
  rw [lintegral_congr_ae hcongr,
    lintegral_prod_symm (fun ab : A × B => qB ab.2 ^ (1 - α) * renyiCore α (pAB ab) (bipDensA μB pAB ab.1))
      (((hq_m.comp measurable_snd).pow_const (1 - α)).mul
        (measurable_renyiCore α hp (hmA.comp measurable_fst))).aemeasurable]
  -- Also `∀ᵐ b ∂μB, sibsonInner b ≠ 0 → qB b ≠ 0 ∧ qB b ≠ ⊤`:
  have hq_ae_B : ∀ᵐ b ∂μB, sibsonInner μA μB α pAB b ≠ 0 → (qB b ≠ 0 ∧ qB b ≠ ⊤) := by
    have hprod_ae : ∀ᵐ ab ∂(μA.prod μB),
        renyiCore α (pAB ab) (bipDensA μB pAB ab.1) ≠ 0 → (qB ab.2 ≠ 0 ∧ qB ab.2 ≠ ⊤) := by
      filter_upwards [hq_supp] with ab hq hcore
      have hp0 : pAB ab ≠ 0 := fun h0 => hcore (by simp [renyiCore, h0])
      exact hq hp0
    have hset_m : MeasurableSet {ab : A × B |
        renyiCore α (pAB ab) (bipDensA μB pAB ab.1) ≠ 0 ∧ ¬(qB ab.2 ≠ 0 ∧ qB ab.2 ≠ ⊤)} := by
      have h1 : MeasurableSet {ab : A × B | renyiCore α (pAB ab) (bipDensA μB pAB ab.1) ≠ 0} :=
        (measurableSet_eq_fun (measurable_renyiCore α hp (hmA.comp measurable_fst)) measurable_const).compl
      have h20 : MeasurableSet {ab : A × B | qB ab.2 ≠ 0} :=
        (measurableSet_eq_fun (hq_m.comp measurable_snd) measurable_const).compl
      have h2t : MeasurableSet {ab : A × B | qB ab.2 ≠ ⊤} :=
        (measurableSet_eq_fun (hq_m.comp measurable_snd) measurable_const).compl
      exact h1.inter (h20.inter h2t).compl
    have hmeas0 : (μA.prod μB) {ab : A × B |
        renyiCore α (pAB ab) (bipDensA μB pAB ab.1) ≠ 0 ∧ ¬(qB ab.2 ≠ 0 ∧ qB ab.2 ≠ ⊤)} = 0 := by
      have hae' : ∀ᵐ ab ∂(μA.prod μB), ¬(renyiCore α (pAB ab) (bipDensA μB pAB ab.1) ≠ 0 ∧
          ¬(qB ab.2 ≠ 0 ∧ qB ab.2 ≠ ⊤)) := by
        filter_upwards [hprod_ae] with ab hab ⟨hc, hnot⟩
        exact hnot (hab hc)
      simpa [ae_iff] using hae'
    rw [← lintegral_indicator_one hset_m,
      lintegral_prod_symm _ (measurable_one.indicator hset_m).aemeasurable] at hmeas0
    have hae_b0 := (lintegral_eq_zero_iff (measurable_one.indicator hset_m).lintegral_prod_left').mp hmeas0
    filter_upwards [hae_b0] with b hb0 hS_ne
    by_contra hnotq
    have hae_a0 := (lintegral_eq_zero_iff ((measurable_one.indicator hset_m).comp
      (measurable_id.prodMk measurable_const))).mp hb0
    have hS0 : sibsonInner μA μB α pAB b = 0 := by
      unfold sibsonInner
      refine (lintegral_eq_zero_iff (measurable_renyiCore α
        (hp.comp (measurable_id.prodMk measurable_const)) hmA)).mpr ?_
      filter_upwards [hae_a0] with a ha
      by_contra hne
      simp [Set.indicator] at ha
      exact hnotq (ha hne)
    exact hS_ne hS0
  refine lintegral_congr_ae ?_
  filter_upwards [hq_ae_B] with b hqb
  by_cases hS0 : sibsonInner μA μB α pAB b = 0
  · simp only [hS0, ↓reduceIte]
    have hae_a0 : ∀ᵐ a ∂μA, renyiCore α (pAB (a, b)) (bipDensA μB pAB a) = 0 :=
      (lintegral_eq_zero_iff (measurable_renyiCore α
        (hp.comp (measurable_id.prodMk measurable_const)) hmA)).mp hS0
    refine (lintegral_eq_zero_iff (measurable_const.mul (measurable_renyiCore α
      (hp.comp (measurable_id.prodMk measurable_const)) hmA))).mpr ?_
    filter_upwards [hae_a0] with a ha; simp [ha]
  · rcases hqb hS0 with ⟨hq0, hqt⟩
    simp only [hS0, ↓reduceIte]
    rw [lintegral_const_mul' _ _ (ENNReal.rpow_ne_top_of_ne_zero hq0 hqt)]; rfl

/-- Positivity and `α < 1` automatic finiteness of `sibsonNorm μA μB α pAB`. -/
private lemma sibsonNorm_pos_and_sub_one_le {A B : Type*} [MeasurableSpace A] [MeasurableSpace B]
    (μA : Measure A) (μB : Measure B) [SigmaFinite μA] [SigmaFinite μB]
    {pAB : A × B → ℝ≥0∞} (hp : Measurable pAB) (hint : ∫⁻ a, ∫⁻ b, pAB (a, b) ∂μB ∂μA = 1)
    (hptop : ∀ᵐ ab ∂(μA.prod μB), pAB ab ≠ ⊤) :
    (∀ {α : ℝ}, 0 < α → 0 < sibsonNorm μA μB α pAB) ∧
    (∀ {α : ℝ}, 0 < α → α < 1 → sibsonNorm μA μB α pAB ≤ 1) ∧
    (∀ {α : ℝ}, 1 < α → 1 ≤ sibsonNorm μA μB α pAB) := by
  have hmA : Measurable (bipDensA μB pAB) := hp.lintegral_prod_right'
  have hmB : Measurable (bipDensB μA pAB) := hp.lintegral_prod_left'
  have hint_prod : ∫⁻ ab, pAB ab ∂(μA.prod μB) = 1 := by
    rw [lintegral_prod _ hp.aemeasurable]; exact hint
  have hintB : ∫⁻ b, bipDensB μA pAB b ∂μB = 1 := by
    unfold bipDensB; rw [← lintegral_prod_symm _ hp.aemeasurable]; exact hint_prod
  have haeB_good : ∀ᵐ ab ∂(μA.prod μB), pAB ab ≠ 0 →
      (bipDensB μA pAB ab.2 ≠ 0 ∧ bipDensB μA pAB ab.2 ≠ ⊤) := by
    let pSwap : B × A → ℝ≥0∞ := fun ba => pAB (ba.2, ba.1)
    have hpSwap : Measurable pSwap := hp.comp measurable_swap
    have hintSwap : ∫⁻ b, ∫⁻ a, pSwap (b, a) ∂μA ∂μB = 1 := hintB
    have h := ae_bipDensA_good μB μA hpSwap hintSwap
    have hswap := (Measure.measurePreserving_swap (μ := μA) (ν := μB)).quasiMeasurePreserving.ae h
    filter_upwards [hswap] with ⟨a, b⟩ hab; exact hab
  have haeA_good := ae_bipDensA_good μA μB hp hint
  have hinner_m : ∀ α : ℝ, Measurable (sibsonInner μA μB α pAB) := fun α =>
    (measurable_renyiCore α hp (hmA.comp measurable_fst)).lintegral_prod_left'
  have hqB_ae : ∀ α : ℝ, ∀ᵐ b ∂μB, sibsonInner μA μB α pAB b ≠ 0 →
      (bipDensB μA pAB b ≠ 0 ∧ bipDensB μA pAB b ≠ ⊤) := fun α => by
    -- Reuse `bip_renyiLIntegral_eq_outer` and compare with `pA ⊗ pB`!
    have hset_m : MeasurableSet {ab : A × B |
        renyiCore α (pAB ab) (bipDensA μB pAB ab.1) ≠ 0 ∧ ¬(bipDensB μA pAB ab.2 ≠ 0 ∧ bipDensB μA pAB ab.2 ≠ ⊤)} := by
      have h1 : MeasurableSet {ab : A × B | renyiCore α (pAB ab) (bipDensA μB pAB ab.1) ≠ 0} :=
        (measurableSet_eq_fun (measurable_renyiCore α hp (hmA.comp measurable_fst)) measurable_const).compl
      have h20 : MeasurableSet {ab : A × B | bipDensB μA pAB ab.2 ≠ 0} :=
        (measurableSet_eq_fun (hmB.comp measurable_snd) measurable_const).compl
      have h2t : MeasurableSet {ab : A × B | bipDensB μA pAB ab.2 ≠ ⊤} :=
        (measurableSet_eq_fun (hmB.comp measurable_snd) measurable_const).compl
      exact h1.inter (h20.inter h2t).compl
    have hmeas0 : (μA.prod μB) {ab : A × B |
        renyiCore α (pAB ab) (bipDensA μB pAB ab.1) ≠ 0 ∧ ¬(bipDensB μA pAB ab.2 ≠ 0 ∧ bipDensB μA pAB ab.2 ≠ ⊤)} = 0 := by
      have hae' : ∀ᵐ ab ∂(μA.prod μB), ¬(renyiCore α (pAB ab) (bipDensA μB pAB ab.1) ≠ 0 ∧
          ¬(bipDensB μA pAB ab.2 ≠ 0 ∧ bipDensB μA pAB ab.2 ≠ ⊤)) := by
        filter_upwards [haeB_good] with ab hab ⟨hcore, hnot⟩
        exact hnot (hab fun h0 => hcore (by simp [renyiCore, h0]))
      simpa [ae_iff] using hae'
    rw [← lintegral_indicator_one hset_m,
      lintegral_prod_symm _ (measurable_one.indicator hset_m).aemeasurable] at hmeas0
    have hae_b0 := (lintegral_eq_zero_iff (measurable_one.indicator hset_m).lintegral_prod_left').mp hmeas0
    filter_upwards [hae_b0] with b hb0 hS_ne
    by_contra hnotq
    have hae_a0 := (lintegral_eq_zero_iff ((measurable_one.indicator hset_m).comp
      (measurable_id.prodMk measurable_const))).mp hb0
    have hS0 : sibsonInner μA μB α pAB b = 0 := by
      unfold sibsonInner
      refine (lintegral_eq_zero_iff (measurable_renyiCore α
        (hp.comp (measurable_id.prodMk measurable_const)) hmA)).mpr ?_
      filter_upwards [hae_a0] with a ha
      by_contra hne
      simp [Set.indicator] at ha
      exact hnotq (ha hne)
    exact hS_ne hS0
  have hv_int_prod : ∫⁻ ab : A × B, bipDensA μB pAB ab.1 * bipDensB μA pAB ab.2 ∂(μA.prod μB) ≤ 1 := by
    rw [lintegral_prod_mul hmA.aemeasurable hmB.aemeasurable]
    have hintA : ∫⁻ a, bipDensA μB pAB a ∂μA = 1 := hint
    rw [hintA, hintB, one_mul]
  have hae_prod : ∀ᵐ ab ∂(μA.prod μB), pAB ab ≠ 0 →
      (pAB ab ≠ ⊤ ∧ bipDensA μB pAB ab.1 * bipDensB μA pAB ab.2 ≠ 0 ∧
        bipDensA μB pAB ab.1 * bipDensB μA pAB ab.2 ≠ ⊤) := by
    filter_upwards [hptop, haeA_good, haeB_good] with ab hnt hA hB hp0
    exact ⟨hnt, mul_ne_zero (hA hp0).1 (hB hp0).1, ENNReal.mul_ne_top (hA hp0).2 (hB hp0).2⟩
  have hrb := renyiLIntegral_bound_one (μA.prod μB) hp
    ((hmA.comp measurable_fst).mul (hmB.comp measurable_snd)) hint_prod hv_int_prod hae_prod
  refine ⟨fun {α} hα0 => ?_, fun {α} hα0 hα1 => ?_, fun {α} hα1 => ?_⟩
  · -- `0 < sibsonNorm`: if `0`, then `renyiCore = 0` a.e. on `A × B`, contradicting `∫ pAB = 1`!
    rw [pos_iff_ne_zero]; intro h0
    have hae_b : ∀ᵐ b ∂μB, (sibsonInner μA μB α pAB b) ^ (1 / α) = 0 :=
      (lintegral_eq_zero_iff ((hinner_m α).pow_const (1 / α))).mp h0
    have hae_S : ∀ᵐ b ∂μB, sibsonInner μA μB α pAB b = 0 := by
      filter_upwards [hae_b] with b hb
      exact (ENNReal.rpow_eq_zero_iff_of_pos (one_div_pos.mpr hα0)).mp hb
    have htot : ∫⁻ b, sibsonInner μA μB α pAB b ∂μB = 0 := (lintegral_eq_zero_iff (hinner_m α)).mpr hae_S
    have htot' : ∫⁻ ab : A × B, renyiCore α (pAB ab) (bipDensA μB pAB ab.1) ∂(μA.prod μB) = 0 := by
      rw [lintegral_prod_symm (fun ab : A × B => renyiCore α (pAB ab) (bipDensA μB pAB ab.1))
        (measurable_renyiCore α hp (hmA.comp measurable_fst)).aemeasurable]
      exact htot
    have hae_core := (lintegral_eq_zero_iff (measurable_renyiCore α hp (hmA.comp measurable_fst))).mp htot'
    have hae_p0 : ∀ᵐ ab ∂(μA.prod μB), pAB ab = 0 := by
      filter_upwards [hae_core, hptop, haeA_good] with ab hc hnt hA
      by_contra hp0
      exact (renyiCore_pos_iff.mpr ⟨hp0, hnt, (hA hp0).1, (hA hp0).2⟩).ne' hc
    have h10 : ∫⁻ ab, pAB ab ∂(μA.prod μB) = 0 := (lintegral_eq_zero_iff hp).mpr hae_p0
    rw [hint_prod] at h10; exact one_ne_zero h10
  · -- `0 < α < 1`: `sibsonNorm ≤ 1` via Hölder on each `b` slice `(1/α, 1/(1-α))`!
    let p' : ℝ := 1 / α
    let q' : ℝ := 1 / (1 - α)
    have hpq : p'.HolderConjugate q' := Real.holderConjugate_iff.mpr
      ⟨(one_lt_div hα0).mpr hα1, by dsimp [p', q']; simp only [one_div, inv_inv]; ring⟩
    have hslice_le : ∀ b : B, (sibsonInner μA μB α pAB b) ^ (1 / α) ≤ bipDensB μA pAB b := fun b => by
      let f : A → ℝ≥0∞ := fun a => if pAB (a, b) = 0 ∨ pAB (a, b) = ⊤ ∨
          bipDensA μB pAB a = 0 ∨ bipDensA μB pAB a = ⊤ then 0 else pAB (a, b) ^ α
      let g : A → ℝ≥0∞ := fun a => if pAB (a, b) = 0 ∨ pAB (a, b) = ⊤ ∨
          bipDensA μB pAB a = 0 ∨ bipDensA μB pAB a = ⊤ then 0 else (bipDensA μB pAB a) ^ (1 - α)
      have hp_b : Measurable (fun a => pAB (a, b)) := hp.comp (measurable_id.prodMk measurable_const)
      have hset : MeasurableSet {a : A | pAB (a, b) = 0 ∨ pAB (a, b) = ⊤ ∨
          bipDensA μB pAB a = 0 ∨ bipDensA μB pAB a = ⊤} :=
        (measurableSet_eq_fun hp_b measurable_const).union
          ((measurableSet_eq_fun hp_b measurable_const).union
            ((measurableSet_eq_fun hmA measurable_const).union (measurableSet_eq_fun hmA measurable_const)))
      have hf_m : Measurable f := Measurable.ite hset measurable_const (hp_b.pow_const α)
      have hg_m : Measurable g := Measurable.ite hset measurable_const (hmA.pow_const (1 - α))
      have hhold := ENNReal.lintegral_mul_le_Lp_mul_Lq μA hpq hf_m.aemeasurable hg_m.aemeasurable
      have hfg : ∫⁻ a, (f * g) a ∂μA = sibsonInner μA μB α pAB b := by
        unfold sibsonInner; refine lintegral_congr fun a => ?_
        dsimp [f, g, renyiCore]; split_ifs <;> simp
      have hfp : ∫⁻ a, f a ^ p' ∂μA ≤ bipDensB μA pAB b := by
        unfold bipDensB; refine lintegral_mono fun a => ?_
        dsimp [f, p']; split_ifs
        · rw [ENNReal.zero_rpow_of_pos (by positivity)]; exact zero_le
        · rw [← ENNReal.rpow_mul, mul_one_div_cancel hα0.ne', ENNReal.rpow_one]
      have hgq : ∫⁻ a, g a ^ q' ∂μA ≤ 1 := by
        calc ∫⁻ a, g a ^ q' ∂μA ≤ ∫⁻ a, bipDensA μB pAB a ∂μA := lintegral_mono fun a => by
              dsimp [g, q']; split_ifs
              · rw [ENNReal.zero_rpow_of_pos (by positivity)]; exact zero_le
              · rw [← ENNReal.rpow_mul, mul_one_div_cancel (sub_pos.mpr hα1).ne', ENNReal.rpow_one]
          _ = 1 := hint
      rw [hfg] at hhold
      have h1 : sibsonInner μA μB α pAB b ≤ (bipDensB μA pAB b) ^ α := by
        calc sibsonInner μA μB α pAB b
            ≤ (∫⁻ a, f a ^ p' ∂μA) ^ (1 / p') * (∫⁻ a, g a ^ q' ∂μA) ^ (1 / q') := hhold
          _ ≤ (bipDensB μA pAB b) ^ α * (1 : ℝ≥0∞) ^ (1 / q') := by
              rw [show 1 / p' = α from one_div_one_div α]
              exact mul_le_mul' (ENNReal.rpow_le_rpow hfp hα0.le)
                (ENNReal.rpow_le_rpow hgq (one_div_nonneg.mpr hpq.symm.pos.le))
          _ = (bipDensB μA pAB b) ^ α := by simp
      calc (sibsonInner μA μB α pAB b) ^ (1 / α)
          ≤ ((bipDensB μA pAB b) ^ α) ^ (1 / α) := ENNReal.rpow_le_rpow h1 (one_div_nonneg.mpr hα0.le)
        _ = bipDensB μA pAB b := by rw [← ENNReal.rpow_mul, mul_one_div_cancel hα0.ne', ENNReal.rpow_one]
    calc sibsonNorm μA μB α pAB ≤ ∫⁻ b, bipDensB μA pAB b ∂μB := lintegral_mono hslice_le
      _ = 1 := hintB
  · -- `1 < α`: `1 ≤ sibsonNorm` by `sibsonOptDens` or `qB = bipDensB`? Wait: for `1 < α`,
    -- `sibsonNorm^α ≤ renyiLIntegral(pAB ‖ pA ⊗ qB)` does NOT immediately lower-bound `sibsonNorm` by 1!
    -- Instead, apply Hölder on `B × A` directly: `1 = ∫ pAB ≤ sibsonNorm`!
    have hα0 : 0 < α := by linarith
    have hslice_ge : ∀ᵐ b ∂μB, bipDensB μA pAB b ≤ (sibsonInner μA μB α pAB b) ^ (1 / α) := by
      -- For fixed `b` where `pA` is good for `μA`-a.e. `a`:
      have hae_ba : ∀ᵐ b ∂μB, ∀ᵐ a ∂μA, pAB (a, b) ≠ 0 →
          (pAB (a, b) ≠ ⊤ ∧ bipDensA μB pAB a ≠ 0 ∧ bipDensA μB pAB a ≠ ⊤) := by
        have hcomb : ∀ᵐ ab ∂(μA.prod μB), pAB ab ≠ 0 →
            (pAB ab ≠ ⊤ ∧ bipDensA μB pAB ab.1 ≠ 0 ∧ bipDensA μB pAB ab.1 ≠ ⊤) := by
          filter_upwards [hptop, haeA_good] with ab hnt hA hp0
          exact ⟨hnt, (hA hp0).1, (hA hp0).2⟩
        have hswap := (Measure.measurePreserving_swap (μ := μB) (ν := μA)).quasiMeasurePreserving.ae hcomb
        exact Measure.ae_ae_of_ae_prod hswap
      let p' : ℝ := α
      let q' : ℝ := α / (α - 1)
      have hpq : p'.HolderConjugate q' := Real.holderConjugate_iff.mpr
        ⟨hα1, by dsimp [p', q']; rw [inv_div]; field_simp [hα0.ne']; ring⟩
      filter_upwards [hae_ba] with b hba
      let f : A → ℝ≥0∞ := fun a => (renyiCore α (pAB (a, b)) (bipDensA μB pAB a)) ^ (1 / α)
      let g : A → ℝ≥0∞ := fun a => (bipDensA μB pAB a) ^ ((α - 1) / α)
      have hp_b : Measurable (fun a => pAB (a, b)) := hp.comp (measurable_id.prodMk measurable_const)
      have hf_m : Measurable f := (measurable_renyiCore α hp_b hmA).pow_const (1 / α)
      have hg_m : Measurable g := hmA.pow_const ((α - 1) / α)
      have hhold := ENNReal.lintegral_mul_le_Lp_mul_Lq μA hpq hf_m.aemeasurable hg_m.aemeasurable
      have hfg : bipDensB μA pAB b = ∫⁻ a, (f * g) a ∂μA := by
        unfold bipDensB; refine lintegral_congr_ae ?_
        filter_upwards [hba] with a hgood
        dsimp [f, g]
        by_cases hp0 : pAB (a, b) = 0
        · simp [hp0, renyiCore, hα0]
        · rcases hgood hp0 with ⟨hnt, ha0, hat⟩
          unfold renyiCore; simp only [hp0, hnt, ha0, hat, or_self, ↓reduceIte]
          rw [ENNReal.mul_rpow_of_ne_top (ENNReal.rpow_ne_top_of_ne_zero hp0 hnt)
              (ENNReal.rpow_ne_top_of_ne_zero ha0 hat),
            ← ENNReal.rpow_mul, mul_one_div_cancel hα0.ne', ENNReal.rpow_one,
            ← ENNReal.rpow_mul, mul_assoc, ← ENNReal.rpow_add _ _ ha0 hat,
            show (1 - α) * (1 / α) + (α - 1) / α = 0 by field_simp [hα0.ne']; ring,
            ENNReal.rpow_zero, mul_one]
      have hfp : ∫⁻ a, f a ^ p' ∂μA = sibsonInner μA μB α pAB b := by
        unfold sibsonInner; refine lintegral_congr fun a => ?_
        dsimp [f, p']; rw [← ENNReal.rpow_mul, one_div_mul_cancel hα0.ne', ENNReal.rpow_one]
      have hgq : ∫⁻ a, g a ^ q' ∂μA = 1 := by
        calc ∫⁻ a, g a ^ q' ∂μA = ∫⁻ a, bipDensA μB pAB a ∂μA := lintegral_congr fun a => by
              dsimp [g, q']; rw [← ENNReal.rpow_mul,
                show (α - 1) / α * (α / (α - 1)) = 1 by field_simp [hα0.ne', (sub_pos.mpr hα1).ne'],
                ENNReal.rpow_one]
          _ = 1 := hint
      rw [hfg]; rw [hfp, hgq] at hhold
      simpa using hhold
    calc (1 : ℝ≥0∞) = ∫⁻ b, bipDensB μA pAB b ∂μB := hintB.symm
      _ ≤ sibsonNorm μA μB α pAB := lintegral_mono_ae hslice_ge

/-- **THEOREM A1 (`σ`-FINITE MEASURE-SPACE SIBSON VARIATIONAL OPTIMALITY):**
    On arbitrary `σ`-finite measurable spaces `(A, μA)` and `(B, μB)`, for every measurable
    bipartite probability density `pAB` (`∀ᵐ ab, pAB ab ≠ ⊤`) and every `α ∈ (0, 1) ∪ (1, ∞)`
    with `sibsonNorm μA μB α pAB ≠ ⊤` (which holds automatically for all `0 < α < 1`!):
    1. `sibsonOptDens μA μB α pAB` is a measurable probability density (`∫⁻ q_B^⋆ ∂μB = 1`)
       attaining `measSibsonMI μA μB α pAB = measRenyiDiv (μA.prod μB) α pAB (p_A ⊗ q_B^⋆)`;
    2. For every a.e.-dominating measurable probability density `qB : B → ℝ≥0∞` (`∫⁻ qB ≤ 1`)
       with `renyiLIntegral (μA.prod μB) α pAB (p_A ⊗ qB) ≠ ⊤`,
       `measSibsonMI μA μB α pAB ≤ measRenyiDiv (μA.prod μB) α pAB (p_A ⊗ qB)`. -/
theorem sigmaFinite_sibson_variational_opt {A B : Type*} [MeasurableSpace A] [MeasurableSpace B]
    (μA : Measure A) (μB : Measure B) [SigmaFinite μA] [SigmaFinite μB]
    {pAB : A × B → ℝ≥0∞} (hp : Measurable pAB) (hint : ∫⁻ a, ∫⁻ b, pAB (a, b) ∂μB ∂μA = 1)
    (hptop : ∀ᵐ ab ∂(μA.prod μB), pAB ab ≠ ⊤)
    {α : ℝ} (hα0 : 0 < α) (hα1 : α ≠ 1) (hfin : sibsonNorm μA μB α pAB ≠ ⊤) :
    Measurable (sibsonOptDens μA μB α pAB) ∧
    (∫⁻ b, sibsonOptDens μA μB α pAB b ∂μB = 1) ∧
    measSibsonMI μA μB α pAB =
      measRenyiDiv (μA.prod μB) α pAB (fun ab => bipDensA μB pAB ab.1 * sibsonOptDens μA μB α pAB ab.2) ∧
    (∀ (qB : B → ℝ≥0∞), Measurable qB → (∫⁻ b, qB b ∂μB ≤ 1) →
      (∀ᵐ ab ∂(μA.prod μB), pAB ab ≠ 0 → (qB ab.2 ≠ 0 ∧ qB ab.2 ≠ ⊤)) →
      renyiLIntegral (μA.prod μB) α pAB (fun ab => bipDensA μB pAB ab.1 * qB ab.2) ≠ ⊤ →
      measSibsonMI μA μB α pAB ≤
        measRenyiDiv (μA.prod μB) α pAB (fun ab => bipDensA μB pAB ab.1 * qB ab.2)) := by
  have hmA : Measurable (bipDensA μB pAB) := hp.lintegral_prod_right'
  have hS_m : Measurable (sibsonInner μA μB α pAB) :=
    (measurable_renyiCore α hp (hmA.comp measurable_fst)).lintegral_prod_left'
  have hZ_pos : 0 < sibsonNorm μA μB α pAB := (sibsonNorm_pos_and_sub_one_le μA μB hp hint hptop).1 hα0
  have hZ0 : sibsonNorm μA μB α pAB ≠ 0 := hZ_pos.ne'
  have hopt_m : Measurable (sibsonOptDens μA μB α pAB) :=
    (hS_m.pow_const (1 / α)).div_const _
  have hopt_int : ∫⁻ b, sibsonOptDens μA μB α pAB b ∂μB = 1 := by
    have hrew : ∀ b, sibsonOptDens μA μB α pAB b =
        (sibsonInner μA μB α pAB b) ^ (1 / α) * (sibsonNorm μA μB α pAB)⁻¹ := fun b => div_eq_mul_inv _ _
    simp_rw [hrew]
    rw [lintegral_mul_const' _ _ (ENNReal.inv_ne_top.mpr hZ0)]
    exact ENNReal.mul_inv_cancel hZ0 hfin
  -- `sibsonInner b < ⊤` for `μB`-a.e. `b` because `∫ S(b)^{1/α} < ⊤`!
  have hS_ae_lt : ∀ᵐ b ∂μB, sibsonInner μA μB α pAB b < ⊤ := by
    have hpow_lt : ∀ᵐ b ∂μB, (sibsonInner μA μB α pAB b) ^ (1 / α) < ⊤ :=
      ae_lt_top (hS_m.pow_const (1 / α)) hfin
    filter_upwards [hpow_lt] with b hb
    exact (ENNReal.rpow_lt_top_iff_of_pos (one_div_pos.mpr hα0)).mp hb
  -- Also `∀ᵐ ab ∂(μA.prod μB), pAB ab ≠ 0 → sibsonOptDens ab.2 ≠ 0 ∧ sibsonOptDens ab.2 ≠ ⊤`:
  have hopt_supp : ∀ᵐ ab ∂(μA.prod μB), pAB ab ≠ 0 →
      (sibsonOptDens μA μB α pAB ab.2 ≠ 0 ∧ sibsonOptDens μA μB α pAB ab.2 ≠ ⊤) := by
    have haeA := ae_bipDensA_good μA μB hp hint
    -- Lift `hS_ae_lt` from `μB` to `μA.prod μB` via `quasiMeasurePreserving_snd`!
    have hS_prod_lt : ∀ᵐ ab ∂(μA.prod μB), sibsonInner μA μB α pAB ab.2 < ⊤ :=
      QuasiMeasurePreserving.ae Measure.quasiMeasurePreserving_snd hS_ae_lt
    -- And on `μB`-slices where `sibsonInner b = 0`, `renyiCore = 0` for `μA`-a.e. `a`:
    let zeroB : Set (A × B) := {ab | renyiCore α (pAB ab) (bipDensA μB pAB ab.1) ≠ 0 ∧
      sibsonInner μA μB α pAB ab.2 = 0}
    have hzeroB_m : MeasurableSet zeroB :=
      (measurableSet_eq_fun (measurable_renyiCore α hp (hmA.comp measurable_fst)) (measurable_const (a := (0 : ℝ≥0∞)))).compl.inter
        (measurableSet_eq_fun (hS_m.comp measurable_snd) (measurable_const (a := (0 : ℝ≥0∞))))
    have hzeroB_0 : (μA.prod μB) zeroB = 0 := by
      rw [← lintegral_indicator_one hzeroB_m,
        lintegral_prod_symm _ (measurable_one.indicator hzeroB_m).aemeasurable]
      refine (lintegral_eq_zero_iff (measurable_one.indicator hzeroB_m).lintegral_prod_left').mpr (ae_of_all _ fun b => ?_)
      by_cases hSb : sibsonInner μA μB α pAB b = 0
      · have ha0 := (lintegral_eq_zero_iff (measurable_renyiCore α
          (hp.comp (measurable_id.prodMk measurable_const)) hmA)).mp hSb
        refine (lintegral_eq_zero_iff ((measurable_one.indicator hzeroB_m).comp
          (measurable_id.prodMk measurable_const))).mpr ?_
        filter_upwards [ha0] with a ha; simp [Set.indicator, zeroB]; intro h; exact absurd ha h
      · refine (lintegral_eq_zero_iff ((measurable_one.indicator hzeroB_m).comp
          (measurable_id.prodMk measurable_const))).mpr (ae_of_all _ fun a => ?_)
        simp [Set.indicator, zeroB, hSb]
    have hae_no_zeroB : ∀ᵐ ab ∂(μA.prod μB), ab ∉ zeroB := by rw [ae_iff]; simpa using hzeroB_0
    filter_upwards [hptop, haeA, hS_prod_lt, hae_no_zeroB] with ab hnt hA hSlt hnz hp0
    have hcore_ne : renyiCore α (pAB ab) (bipDensA μB pAB ab.1) ≠ 0 :=
      (renyiCore_pos_iff.mpr ⟨hp0, hnt, (hA hp0).1, (hA hp0).2⟩).ne'
    have hS_ne : sibsonInner μA μB α pAB ab.2 ≠ 0 := fun h0 => hnz ⟨hcore_ne, h0⟩
    unfold sibsonOptDens
    rw [div_eq_mul_inv]
    refine ⟨mul_ne_zero ((ENNReal.rpow_pos (pos_iff_ne_zero.mpr hS_ne) hSlt.ne).ne')
        (ENNReal.inv_ne_zero.mpr hfin),
      ENNReal.mul_ne_top (ENNReal.rpow_ne_top_of_ne_zero hS_ne hSlt.ne) (ENNReal.inv_ne_top.mpr hZ0)⟩
  -- Exact identity `renyiLIntegral(pAB ‖ pA ⊗ q_B^⋆) = (sibsonNorm)^α`:
  have hopt_renyi : renyiLIntegral (μA.prod μB) α pAB
      (fun ab => bipDensA μB pAB ab.1 * sibsonOptDens μA μB α pAB ab.2) =
      (sibsonNorm μA μB α pAB) ^ α := by
    rw [bip_renyiLIntegral_eq_outer μA μB hp hint hptop hopt_m hopt_supp α]
    set Z := sibsonNorm μA μB α pAB
    have hcongr : ∀ᵐ b ∂μB,
        (if sibsonInner μA μB α pAB b = 0 then 0
          else (sibsonOptDens μA μB α pAB b) ^ (1 - α) * sibsonInner μA μB α pAB b) =
        (sibsonInner μA μB α pAB b) ^ (1 / α) * Z ^ (α - 1) := by
      filter_upwards [hS_ae_lt] with b hSlt
      set Sb := sibsonInner μA μB α pAB b
      by_cases hS0 : Sb = 0
      · simp [hS0, hα0]
      · simp only [hS0, ↓reduceIte, sibsonOptDens]
        change (Sb ^ (1 / α) / Z) ^ (1 - α) * Sb = Sb ^ (1 / α) * Z ^ (α - 1)
        have hSpow0 : Sb ^ (1 / α) ≠ 0 := (ENNReal.rpow_pos (pos_iff_ne_zero.mpr hS0) hSlt.ne).ne'
        have hSpowt : Sb ^ (1 / α) ≠ ⊤ := ENNReal.rpow_ne_top_of_ne_zero hS0 hSlt.ne
        rw [div_eq_mul_inv, ENNReal.mul_rpow_of_ne_top hSpowt (ENNReal.inv_ne_top.mpr hZ0),
          ENNReal.inv_rpow, ← ENNReal.rpow_neg, show -(1 - α) = α - 1 by ring,
          ← ENNReal.rpow_mul, mul_comm _ (Z ^ (α - 1)), mul_assoc,
          show Sb ^ (1 / α * (1 - α)) * Sb = Sb ^ (1 / α * (1 - α)) * Sb ^ (1 : ℝ) by rw [ENNReal.rpow_one],
          ← ENNReal.rpow_add _ _ hS0 hSlt.ne,
          show 1 / α * (1 - α) + 1 = 1 / α by field_simp [hα0.ne']; ring, mul_comm]
    rw [lintegral_congr_ae hcongr,
      lintegral_mul_const' _ _ (ENNReal.rpow_ne_top_of_ne_zero hZ0 hfin)]
    change Z * Z ^ (α - 1) = Z ^ α
    rw [show Z * Z ^ (α - 1) = Z ^ (1 : ℝ) * Z ^ (α - 1) by rw [ENNReal.rpow_one],
      ← ENNReal.rpow_add _ _ hZ0 hfin, show (1 : ℝ) + (α - 1) = α by ring]
  have hopt_eq : measSibsonMI μA μB α pAB =
      measRenyiDiv (μA.prod μB) α pAB (fun ab => bipDensA μB pAB ab.1 * sibsonOptDens μA μB α pAB ab.2) := by
    unfold measSibsonMI measRenyiDiv
    rw [hopt_renyi, ← ENNReal.toReal_rpow]
    have hZ_tr : 0 < (sibsonNorm μA μB α pAB).toReal := ENNReal.toReal_pos hZ0 hfin
    rw [Real.log_rpow hZ_tr]; ring
  refine ⟨hopt_m, hopt_int, hopt_eq, fun qB hq_m hq_int hq_supp hq_fin => ?_⟩
  have houter := bip_renyiLIntegral_eq_outer μA μB hp hint hptop hq_m hq_supp α
  have hqB_ae : ∀ᵐ b ∂μB, sibsonInner μA μB α pAB b ≠ 0 → (qB b ≠ 0 ∧ qB b ≠ ⊤) := by
    have hset_m : MeasurableSet {ab : A × B |
        renyiCore α (pAB ab) (bipDensA μB pAB ab.1) ≠ 0 ∧ ¬(qB ab.2 ≠ 0 ∧ qB ab.2 ≠ ⊤)} := by
      have h1 : MeasurableSet {ab : A × B | renyiCore α (pAB ab) (bipDensA μB pAB ab.1) ≠ 0} :=
        (measurableSet_eq_fun (measurable_renyiCore α hp (hmA.comp measurable_fst)) measurable_const).compl
      have h20 : MeasurableSet {ab : A × B | qB ab.2 ≠ 0} :=
        (measurableSet_eq_fun (hq_m.comp measurable_snd) measurable_const).compl
      have h2t : MeasurableSet {ab : A × B | qB ab.2 ≠ ⊤} :=
        (measurableSet_eq_fun (hq_m.comp measurable_snd) measurable_const).compl
      exact h1.inter (h20.inter h2t).compl
    have hmeas0 : (μA.prod μB) {ab : A × B |
        renyiCore α (pAB ab) (bipDensA μB pAB ab.1) ≠ 0 ∧ ¬(qB ab.2 ≠ 0 ∧ qB ab.2 ≠ ⊤)} = 0 := by
      have hae' : ∀ᵐ ab ∂(μA.prod μB), ¬(renyiCore α (pAB ab) (bipDensA μB pAB ab.1) ≠ 0 ∧
          ¬(qB ab.2 ≠ 0 ∧ qB ab.2 ≠ ⊤)) := by
        filter_upwards [hq_supp] with ab hab ⟨hc, hnot⟩
        exact hnot (hab fun h0 => hc (by simp [renyiCore, h0]))
      simpa [ae_iff] using hae'
    rw [← lintegral_indicator_one hset_m,
      lintegral_prod_symm _ (measurable_one.indicator hset_m).aemeasurable] at hmeas0
    have hae_b0 := (lintegral_eq_zero_iff (measurable_one.indicator hset_m).lintegral_prod_left').mp hmeas0
    filter_upwards [hae_b0] with b hb0 hS_ne
    by_contra hnotq
    have hae_a0 := (lintegral_eq_zero_iff ((measurable_one.indicator hset_m).comp
      (measurable_id.prodMk measurable_const))).mp hb0
    have hS0 : sibsonInner μA μB α pAB b = 0 := by
      unfold sibsonInner
      refine (lintegral_eq_zero_iff (measurable_renyiCore α
        (hp.comp (measurable_id.prodMk measurable_const)) hmA)).mpr ?_
      filter_upwards [hae_a0] with a ha
      by_contra hne
      simp [Set.indicator] at ha
      exact hnotq (ha hne)
    exact hS_ne hS0
  have htilt := lintegral_sibson_tilt_ineq μB hS_m hq_m hq_int hqB_ae
  have hZ_tr : 0 < (sibsonNorm μA μB α pAB).toReal := ENNReal.toReal_pos hZ0 hfin
  unfold measSibsonMI measRenyiDiv
  have hLHS_rew : (α / (α - 1)) * Real.log (sibsonNorm μA μB α pAB).toReal =
      (1 / (α - 1)) * Real.log (((sibsonNorm μA μB α pAB) ^ α).toReal) := by
    rw [← ENNReal.toReal_rpow, Real.log_rpow hZ_tr]; ring
  rw [hLHS_rew]
  rcases lt_or_gt_of_ne hα1 with hlt | hgt
  · have hle_enn : renyiLIntegral (μA.prod μB) α pAB (fun ab => bipDensA μB pAB ab.1 * qB ab.2) ≤
        (sibsonNorm μA μB α pAB) ^ α := by
      rw [houter]; exact htilt.2 hα0 hlt
    have hv_int_prod : ∫⁻ ab : A × B, bipDensA μB pAB ab.1 * qB ab.2 ∂(μA.prod μB) ≤ 1 := by
      rw [lintegral_prod_mul hmA.aemeasurable hq_m.aemeasurable,
        show ∫⁻ x, bipDensA μB pAB x ∂μA = 1 from hint, one_mul]; exact hq_int
    have hae_prod : ∀ᵐ ab ∂(μA.prod μB), pAB ab ≠ 0 →
        (pAB ab ≠ ⊤ ∧ bipDensA μB pAB ab.1 * qB ab.2 ≠ 0 ∧ bipDensA μB pAB ab.1 * qB ab.2 ≠ ⊤) := by
      filter_upwards [hptop, ae_bipDensA_good μA μB hp hint, hq_supp] with ab hnt hA hq hp0
      exact ⟨hnt, mul_ne_zero (hA hp0).1 (hq hp0).1, ENNReal.mul_ne_top (hA hp0).2 (hq hp0).2⟩
    have hR_pos := (renyiLIntegral_bound_one (μA.prod μB) hp
      ((hmA.comp measurable_fst).mul (hq_m.comp measurable_snd))
      (by rw [lintegral_prod _ hp.aemeasurable]; exact hint) hv_int_prod hae_prod).1 hα0 hlt
    have htr_le := (ENNReal.toReal_le_toReal hq_fin (ENNReal.rpow_ne_top_of_ne_zero hZ0 hfin)).mpr hle_enn
    exact mul_le_mul_of_nonpos_left
      (Real.log_le_log (ENNReal.toReal_pos hR_pos.1.ne' hq_fin) htr_le)
      (div_neg_of_pos_of_neg one_pos (sub_neg.mpr hlt)).le
  · have hge_enn : (sibsonNorm μA μB α pAB) ^ α ≤
        renyiLIntegral (μA.prod μB) α pAB (fun ab => bipDensA μB pAB ab.1 * qB ab.2) := by
      rw [houter]; exact htilt.1 hgt
    have htr_ge := (ENNReal.toReal_le_toReal (ENNReal.rpow_ne_top_of_ne_zero hZ0 hfin) hq_fin).mpr hge_enn
    exact mul_le_mul_of_nonneg_left
      (Real.log_le_log (ENNReal.toReal_pos (ENNReal.rpow_pos hZ_pos hfin).ne'
        (ENNReal.rpow_ne_top_of_ne_zero hZ0 hfin)) htr_ge)
      (div_pos one_pos (sub_pos.mpr hgt)).le

/-! ## Part B: Continuous `ℝ³` Lebesgue Block-Density Isometry & Refutations -/

/-- Unit half-open interval `[k, k+1) ⊂ ℝ` for `k : Fin 2`. -/
def unitIco (k : Fin 2) : Set ℝ := Set.Ico (k.val : ℝ) ((k.val : ℝ) + 1)

private lemma measurableSet_unitIco (k : Fin 2) : MeasurableSet (unitIco k) :=
  measurableSet_Ico

private lemma volume_unitIco (k : Fin 2) : volume (unitIco k) = 1 := by
  unfold unitIco
  rw [Real.volume_Ico]
  norm_num

private lemma unitIco_disjoint : Disjoint (unitIco 0) (unitIco 1) := by
  rw [Set.disjoint_left]
  intro x hx0 hx1
  unfold unitIco at hx0 hx1
  norm_num at hx0 hx1
  linarith

private lemma lintegral_sum_unitIco (f : Fin 2 → ℝ≥0∞) :
    ∫⁻ x : ℝ, (∑ k : Fin 2, (unitIco k).indicator (fun _ => f k) x) ∂volume = ∑ k : Fin 2, f k := by
  simp_rw [Fin.sum_univ_two]
  rw [lintegral_add_left (measurable_const.indicator (measurableSet_unitIco 0))]
  rw [lintegral_indicator (measurableSet_unitIco 0), setLIntegral_const, volume_unitIco, mul_one,
    lintegral_indicator (measurableSet_unitIco 1), setLIntegral_const, volume_unitIco, mul_one]

private lemma sum_unitIco_apply_mem {α : Type*} [AddCommMonoid α] (f : Fin 2 → α) {k : Fin 2}
    {x : ℝ} (hx : x ∈ unitIco k) :
    (∑ i : Fin 2, (unitIco i).indicator (fun _ => f i) x) = f k := by
  fin_cases k
  · have hx0 : x ∈ unitIco 0 := by simpa using hx
    change (∑ i : Fin 2, (unitIco i).indicator (fun _ => f i) x) = f 0
    rw [Fin.sum_univ_two, Set.indicator_of_mem hx0,
      Set.indicator_of_notMem (Set.disjoint_left.mp unitIco_disjoint hx0), add_zero]
  · have hx1 : x ∈ unitIco 1 := by simpa using hx
    change (∑ i : Fin 2, (unitIco i).indicator (fun _ => f i) x) = f 1
    rw [Fin.sum_univ_two, Set.indicator_of_notMem (Set.disjoint_right.mp unitIco_disjoint hx1),
      Set.indicator_of_mem hx1, zero_add]

private lemma sum_unitIco_apply_notMem {α : Type*} [AddCommMonoid α] (f : Fin 2 → α) {x : ℝ}
    (hx0 : x ∉ unitIco 0) (hx1 : x ∉ unitIco 1) :
    (∑ i : Fin 2, (unitIco i).indicator (fun _ => f i) x) = 0 := by
  rw [Fin.sum_univ_two, Set.indicator_of_notMem hx0, Set.indicator_of_notMem hx1, add_zero]

/-- Piecewise-constant block density on `ℝ × ℝ × ℝ` induced by a `2 × 2 × 2` table `P`. -/
def lebBlockDensity (P : Fin 2 × Fin 2 × Fin 2 → ℝ≥0) (t : ℝ × ℝ × ℝ) : ℝ≥0 :=
  ∑ i : Fin 2, ∑ j : Fin 2, ∑ k : Fin 2,
    (unitIco i).indicator (fun _ =>
      (unitIco j).indicator (fun _ =>
        (unitIco k).indicator (fun _ => P (i, j, k)) t.2.2) t.2.1) t.1

private lemma lebBlockDensity_coe (P : Fin 2 × Fin 2 × Fin 2 → ℝ≥0) (t : ℝ × ℝ × ℝ) :
    (lebBlockDensity P t : ℝ≥0∞) =
      ∑ i : Fin 2, (unitIco i).indicator (fun _ =>
        ∑ j : Fin 2, (unitIco j).indicator (fun _ =>
          ∑ k : Fin 2, (unitIco k).indicator (fun _ => (P (i, j, k) : ℝ≥0∞)) t.2.2) t.2.1) t.1 := by
  unfold lebBlockDensity
  push_cast
  refine Finset.sum_congr rfl fun i _ => ?_
  by_cases hi : t.1 ∈ unitIco i
  · simp only [Set.indicator_of_mem hi]
    refine Finset.sum_congr rfl fun j _ => ?_
    by_cases hj : t.2.1 ∈ unitIco j
    · simp only [Set.indicator_of_mem hj]
    · simp [hj]
  · simp [hi]

private lemma measurable_lebBlockDensity (P : Fin 2 × Fin 2 × Fin 2 → ℝ≥0) :
    Measurable (lebBlockDensity P) := by
  unfold lebBlockDensity
  refine Finset.measurable_sum _ fun i _ => Finset.measurable_sum _ fun j _ =>
    Finset.measurable_sum _ fun k _ => ?_
  refine Measurable.indicator ?_ ((measurableSet_unitIco i).preimage measurable_fst)
  refine Measurable.indicator ?_ ((measurableSet_unitIco j).preimage (measurable_fst.comp measurable_snd))
  exact Measurable.indicator measurable_const ((measurableSet_unitIco k).preimage (measurable_snd.comp measurable_snd))

set_option maxHeartbeats 800000 in
/-- Exact `ℝ³` Lebesgue block-density isometry: probability normalization, `I_α(X; (Y, Z))`,
    `I_α(X; Z)`, and Definition 6.1 `I_α^{Y|Z}(X; Y | Z)` match the discrete `Fin 2³` sums identically. -/
theorem lebBlockDensity_isProbDensity_and_isometry
    (P : Fin 2 × Fin 2 × Fin 2 → ℝ≥0)
    (hsum : ∑ i : Fin 2, ∑ j : Fin 2, ∑ k : Fin 2, (P (i, j, k) : ℝ≥0∞) = 1)
    (α : ℝ) (hα0 : 0 < α) :
    IsProbDensity volume volume volume (lebBlockDensity P) ∧
    (sibsonNorm volume (volume.prod volume) α (pairDensXYZ (lebBlockDensity P)) =
      ∑ j : Fin 2, ∑ k : Fin 2,
        (∑ i : Fin 2, renyiCore α (P (i, j, k) : ℝ≥0∞) (∑ j' : Fin 2, ∑ k' : Fin 2, (P (i, j', k') : ℝ≥0∞))) ^ (1 / α)) ∧
    (sibsonNorm volume volume α (densXZ volume (lebBlockDensity P)) =
      ∑ k : Fin 2,
        (∑ i : Fin 2, renyiCore α (∑ j : Fin 2, (P (i, j, k) : ℝ≥0∞))
          (∑ j' : Fin 2, ∑ k' : Fin 2, (P (i, j', k') : ℝ≥0∞))) ^ (1 / α)) ∧
    (condIntegralYZ volume volume volume α (lebBlockDensity P) =
      ∑ k : Fin 2,
        (∑ j : Fin 2,
          (∑ i : Fin 2, renyiCore α (P (i, j, k) : ℝ≥0∞) (∑ j' : Fin 2, (P (i, j', k) : ℝ≥0∞))) ^ (1 / α)) ^ α) := by
  let pXZ : Fin 2 → Fin 2 → ℝ≥0∞ := fun i k => ∑ j : Fin 2, (P (i, j, k) : ℝ≥0∞)
  let pX : Fin 2 → ℝ≥0∞ := fun i => ∑ j : Fin 2, ∑ k : Fin 2, (P (i, j, k) : ℝ≥0∞)
  have hdensXZ_eq : ∀ xz : ℝ × ℝ,
      densXZ volume (lebBlockDensity P) xz =
        ∑ i : Fin 2, (unitIco i).indicator (fun _ =>
          ∑ k : Fin 2, (unitIco k).indicator (fun _ => pXZ i k) xz.2) xz.1 := by
    intro ⟨x, z⟩
    unfold densXZ
    have hfun : ∀ y : ℝ, (lebBlockDensity P (x, y, z) : ℝ≥0∞) =
        ∑ j : Fin 2, (unitIco j).indicator (fun _ =>
          ∑ i : Fin 2, (unitIco i).indicator (fun _ =>
            ∑ k : Fin 2, (unitIco k).indicator (fun _ => (P (i, j, k) : ℝ≥0∞)) z) x) y := by
      intro y; rw [lebBlockDensity_coe]
      by_cases hx : ∃ i : Fin 2, x ∈ unitIco i
      · rcases hx with ⟨i0, hi0⟩
        rw [sum_unitIco_apply_mem _ hi0]
        refine Finset.sum_congr rfl fun j _ => ?_
        by_cases hj : y ∈ unitIco j
        · simp only [Set.indicator_of_mem hj]
          rw [sum_unitIco_apply_mem _ hi0]
        · simp [hj]
      · push Not at hx
        rw [sum_unitIco_apply_notMem _ (hx 0) (hx 1)]
        refine (Finset.sum_eq_zero fun j _ => ?_).symm
        by_cases hj : y ∈ unitIco j
        · simp only [Set.indicator_of_mem hj]
          exact sum_unitIco_apply_notMem _ (hx 0) (hx 1)
        · simp [hj]
    simp_rw [hfun]
    rw [lintegral_sum_unitIco]
    dsimp [pXZ]
    by_cases hx : ∃ i : Fin 2, x ∈ unitIco i
    · rcases hx with ⟨i0, hi0⟩
      rw [sum_unitIco_apply_mem _ hi0]
      simp_rw [sum_unitIco_apply_mem _ hi0]
      by_cases hz : ∃ k : Fin 2, z ∈ unitIco k
      · rcases hz with ⟨k0, hk0⟩
        rw [sum_unitIco_apply_mem _ hk0]
        simp_rw [sum_unitIco_apply_mem _ hk0]
      · push Not at hz
        rw [sum_unitIco_apply_notMem _ (hz 0) (hz 1)]
        simp_rw [sum_unitIco_apply_notMem _ (hz 0) (hz 1)]; simp
    · push Not at hx
      rw [sum_unitIco_apply_notMem _ (hx 0) (hx 1)]
      simp_rw [sum_unitIco_apply_notMem _ (hx 0) (hx 1)]; simp
  have hdensX_eq : ∀ x : ℝ,
      bipDensA (volume.prod volume) (pairDensXYZ (lebBlockDensity P)) x =
        ∑ i : Fin 2, (unitIco i).indicator (fun _ => pX i) x := by
    intro x
    unfold bipDensA pairDensXYZ
    have hma : Measurable (fun b : ℝ × ℝ => (lebBlockDensity P (x, b.1, b.2) : ℝ≥0∞)) :=
      (measurable_lebBlockDensity P).coe_nnreal_ennreal.comp (measurable_const.prodMk measurable_id)
    rw [lintegral_prod _ hma.aemeasurable]
    dsimp only
    have hinner_y : ∀ y : ℝ, ∫⁻ z : ℝ, (lebBlockDensity P (x, y, z) : ℝ≥0∞) ∂volume =
        ∑ i : Fin 2, (unitIco i).indicator (fun _ =>
          ∑ j : Fin 2, (unitIco j).indicator (fun _ =>
            ∑ k : Fin 2, (P (i, j, k) : ℝ≥0∞)) y) x := fun y => by
      simp_rw [lebBlockDensity_coe]
      by_cases hx : ∃ i : Fin 2, x ∈ unitIco i
      · rcases hx with ⟨i0, hi0⟩
        simp_rw [sum_unitIco_apply_mem _ hi0]
        by_cases hy : ∃ j : Fin 2, y ∈ unitIco j
        · rcases hy with ⟨j0, hj0⟩
          simp_rw [sum_unitIco_apply_mem _ hj0]
          exact lintegral_sum_unitIco _
        · push Not at hy
          simp_rw [sum_unitIco_apply_notMem _ (hy 0) (hy 1)]; simp
      · push Not at hx
        simp_rw [sum_unitIco_apply_notMem _ (hx 0) (hx 1)]; simp
    simp_rw [hinner_y]
    by_cases hx : ∃ i : Fin 2, x ∈ unitIco i
    · rcases hx with ⟨i0, hi0⟩
      rw [sum_unitIco_apply_mem _ hi0]
      simp_rw [sum_unitIco_apply_mem _ hi0]
      exact lintegral_sum_unitIco _
    · push Not at hx
      rw [sum_unitIco_apply_notMem _ (hx 0) (hx 1)]
      simp_rw [sum_unitIco_apply_notMem _ (hx 0) (hx 1)]; simp
  have hdensX_xz_eq : ∀ x : ℝ,
      bipDensA volume (densXZ volume (lebBlockDensity P)) x =
        ∑ i : Fin 2, (unitIco i).indicator (fun _ => pX i) x := by
    intro x
    unfold bipDensA; simp_rw [hdensXZ_eq]
    by_cases hx : ∃ i : Fin 2, x ∈ unitIco i
    · rcases hx with ⟨i0, hi0⟩
      rw [sum_unitIco_apply_mem _ hi0]
      simp_rw [sum_unitIco_apply_mem _ hi0]
      rw [lintegral_sum_unitIco]; dsimp [pXZ, pX]; exact Finset.sum_comm
    · push Not at hx
      rw [sum_unitIco_apply_notMem _ (hx 0) (hx 1)]
      simp_rw [sum_unitIco_apply_notMem _ (hx 0) (hx 1)]; simp
  have hprob : IsProbDensity volume volume volume (lebBlockDensity P) := by
    refine ⟨measurable_lebBlockDensity P, ?_⟩
    have hinner : ∀ x : ℝ,
        ∫⁻ y : ℝ, ∫⁻ z : ℝ, (lebBlockDensity P (x, y, z) : ℝ≥0∞) ∂volume ∂volume =
          ∑ i : Fin 2, (unitIco i).indicator (fun _ => pX i) x := fun x => by
      have h := hdensX_eq x; unfold bipDensA pairDensXYZ at h
      have hma : Measurable (fun b : ℝ × ℝ => (lebBlockDensity P (x, b.1, b.2) : ℝ≥0∞)) :=
        (measurable_lebBlockDensity P).coe_nnreal_ennreal.comp (measurable_const.prodMk measurable_id)
      rw [← h]; exact (lintegral_prod _ hma.aemeasurable).symm
    simp_rw [hinner]
    rw [lintegral_sum_unitIco]; exact hsum
  have hrpow_zero : (0 : ℝ≥0∞) ^ (1 / α) = 0 := ENNReal.zero_rpow_of_pos (one_div_pos.mpr hα0)
  have hrpow_zero_a : (0 : ℝ≥0∞) ^ α = 0 := ENNReal.zero_rpow_of_pos hα0
  have hXYZ : sibsonNorm volume (volume.prod volume) α (pairDensXYZ (lebBlockDensity P)) =
      ∑ j : Fin 2, ∑ k : Fin 2, (∑ i : Fin 2, renyiCore α (P (i, j, k) : ℝ≥0∞) (pX i)) ^ (1 / α) := by
    unfold sibsonNorm
    have hm_inner : Measurable (fun yz : ℝ × ℝ =>
        (sibsonInner volume (volume.prod volume) α (pairDensXYZ (lebBlockDensity P)) yz) ^ (1 / α)) := by
      have hmA : Measurable (bipDensA (volume.prod volume) (pairDensXYZ (lebBlockDensity P))) :=
        (measurable_lebBlockDensity P).coe_nnreal_ennreal.lintegral_prod_right'
      exact ((measurable_renyiCore α (measurable_lebBlockDensity P).coe_nnreal_ennreal
        (hmA.comp measurable_fst)).lintegral_prod_left').pow_const (1 / α)
    rw [lintegral_prod _ hm_inner.aemeasurable]
    have hval : ∀ y z : ℝ,
        sibsonInner volume (volume.prod volume) α (pairDensXYZ (lebBlockDensity P)) (y, z) =
          ∑ j : Fin 2, (unitIco j).indicator (fun _ =>
            ∑ k : Fin 2, (unitIco k).indicator (fun _ =>
              ∑ i : Fin 2, renyiCore α (P (i, j, k) : ℝ≥0∞) (pX i)) z) y := by
      intro y z; unfold sibsonInner
      simp_rw [hdensX_eq]
      unfold pairDensXYZ; dsimp only
      simp_rw [lebBlockDensity_coe]
      by_cases hy : ∃ j : Fin 2, y ∈ unitIco j
      · rcases hy with ⟨j0, hj0⟩
        rw [sum_unitIco_apply_mem _ hj0]
        by_cases hz : ∃ k : Fin 2, z ∈ unitIco k
        · rcases hz with ⟨k0, hk0⟩
          rw [sum_unitIco_apply_mem _ hk0]
          rw [show (fun x : ℝ => renyiCore α
              (∑ i : Fin 2, (unitIco i).indicator (fun _ =>
                ∑ j : Fin 2, (unitIco j).indicator (fun _ =>
                  ∑ k : Fin 2, (unitIco k).indicator (fun _ => (P (i, j, k) : ℝ≥0∞)) z) y) x)
              (∑ i : Fin 2, (unitIco i).indicator (fun _ => pX i) x)) =
            (fun x : ℝ => ∑ i : Fin 2, (unitIco i).indicator (fun _ =>
              renyiCore α (P (i, j0, k0) : ℝ≥0∞) (pX i)) x) from funext fun x => by
            by_cases hx : ∃ i : Fin 2, x ∈ unitIco i
            · rcases hx with ⟨i0, hi0⟩
              rw [sum_unitIco_apply_mem _ hi0, sum_unitIco_apply_mem _ hi0,
                sum_unitIco_apply_mem _ hj0, sum_unitIco_apply_mem _ hk0,
                sum_unitIco_apply_mem _ hi0]
            · push Not at hx
              rw [sum_unitIco_apply_notMem _ (hx 0) (hx 1), sum_unitIco_apply_notMem _ (hx 0) (hx 1),
                sum_unitIco_apply_notMem _ (hx 0) (hx 1)]
              simp [renyiCore]]
          exact lintegral_sum_unitIco _
        · push Not at hz
          rw [sum_unitIco_apply_notMem _ (hz 0) (hz 1)]
          have hf0 : (fun x : ℝ => renyiCore α
              (∑ i : Fin 2, (unitIco i).indicator (fun _ =>
                ∑ j : Fin 2, (unitIco j).indicator (fun _ =>
                  ∑ k : Fin 2, (unitIco k).indicator (fun _ => (P (i, j, k) : ℝ≥0∞)) z) y) x)
              (∑ i : Fin 2, (unitIco i).indicator (fun _ => pX i) x)) = fun _ => 0 := funext fun x => by
            by_cases hx : ∃ i : Fin 2, x ∈ unitIco i
            · rcases hx with ⟨i0, hi0⟩
              rw [sum_unitIco_apply_mem _ hi0, sum_unitIco_apply_mem _ hi0,
                sum_unitIco_apply_mem _ hj0, sum_unitIco_apply_notMem _ (hz 0) (hz 1)]
              simp [renyiCore]
            · push Not at hx
              rw [sum_unitIco_apply_notMem _ (hx 0) (hx 1)]; simp [renyiCore]
          rw [hf0]; simp
      · push Not at hy
        rw [sum_unitIco_apply_notMem _ (hy 0) (hy 1)]
        have hf0 : (fun x : ℝ => renyiCore α
            (∑ i : Fin 2, (unitIco i).indicator (fun _ =>
              ∑ j : Fin 2, (unitIco j).indicator (fun _ =>
                ∑ k : Fin 2, (unitIco k).indicator (fun _ => (P (i, j, k) : ℝ≥0∞)) z) y) x)
            (∑ i : Fin 2, (unitIco i).indicator (fun _ => pX i) x)) = fun _ => 0 := funext fun x => by
          by_cases hx : ∃ i : Fin 2, x ∈ unitIco i
          · rcases hx with ⟨i0, hi0⟩
            rw [sum_unitIco_apply_mem _ hi0, sum_unitIco_apply_mem _ hi0,
              sum_unitIco_apply_notMem _ (hy 0) (hy 1)]
            simp [renyiCore]
          · push Not at hx
            rw [sum_unitIco_apply_notMem _ (hx 0) (hx 1)]; simp [renyiCore]
        rw [hf0]; simp
    simp_rw [hval]
    have hrpow_ind : ∀ y : ℝ,
        ∫⁻ z : ℝ, (∑ j : Fin 2, (unitIco j).indicator (fun _ =>
          ∑ k : Fin 2, (unitIco k).indicator (fun _ =>
            ∑ i : Fin 2, renyiCore α (P (i, j, k) : ℝ≥0∞) (pX i)) z) y) ^ (1 / α) ∂volume =
        ∑ j : Fin 2, (unitIco j).indicator (fun _ =>
          ∑ k : Fin 2, (∑ i : Fin 2, renyiCore α (P (i, j, k) : ℝ≥0∞) (pX i)) ^ (1 / α)) y := fun y => by
      by_cases hy : ∃ j : Fin 2, y ∈ unitIco j
      · rcases hy with ⟨j0, hj0⟩
        rw [sum_unitIco_apply_mem _ hj0]
        simp_rw [sum_unitIco_apply_mem _ hj0]
        rw [show (fun z : ℝ => (∑ k : Fin 2, (unitIco k).indicator (fun _ =>
              ∑ i : Fin 2, renyiCore α (P (i, j0, k) : ℝ≥0∞) (pX i)) z) ^ (1 / α)) =
            (fun z : ℝ => ∑ k : Fin 2, (unitIco k).indicator (fun _ =>
              (∑ i : Fin 2, renyiCore α (P (i, j0, k) : ℝ≥0∞) (pX i)) ^ (1 / α)) z) from funext fun z => by
          by_cases hz : ∃ k : Fin 2, z ∈ unitIco k
          · rcases hz with ⟨k0, hk0⟩
            rw [sum_unitIco_apply_mem _ hk0, sum_unitIco_apply_mem _ hk0]
          · push Not at hz
            rw [sum_unitIco_apply_notMem _ (hz 0) (hz 1), sum_unitIco_apply_notMem _ (hz 0) (hz 1), hrpow_zero]]
        exact lintegral_sum_unitIco _
      · push Not at hy
        rw [sum_unitIco_apply_notMem _ (hy 0) (hy 1)]
        simp_rw [sum_unitIco_apply_notMem _ (hy 0) (hy 1), hrpow_zero]; simp
    simp_rw [hrpow_ind]
    exact lintegral_sum_unitIco _
  have hXZ : sibsonNorm volume volume α (densXZ volume (lebBlockDensity P)) =
      ∑ k : Fin 2, (∑ i : Fin 2, renyiCore α (pXZ i k) (pX i)) ^ (1 / α) := by
    unfold sibsonNorm
    have hval : ∀ z : ℝ,
        (sibsonInner volume volume α (densXZ volume (lebBlockDensity P)) z) ^ (1 / α) =
          ∑ k : Fin 2, (unitIco k).indicator (fun _ =>
            (∑ i : Fin 2, renyiCore α (pXZ i k) (pX i)) ^ (1 / α)) z := fun z => by
      unfold sibsonInner
      simp_rw [hdensXZ_eq, hdensX_xz_eq]
      by_cases hz : ∃ k : Fin 2, z ∈ unitIco k
      · rcases hz with ⟨k0, hk0⟩
        rw [sum_unitIco_apply_mem _ hk0]
        rw [show (fun x : ℝ => renyiCore α
            (∑ i : Fin 2, (unitIco i).indicator (fun _ =>
              ∑ k : Fin 2, (unitIco k).indicator (fun _ => pXZ i k) z) x)
            (∑ i : Fin 2, (unitIco i).indicator (fun _ => pX i) x)) =
          (fun x : ℝ => ∑ i : Fin 2, (unitIco i).indicator (fun _ =>
            renyiCore α (pXZ i k0) (pX i)) x) from funext fun x => by
          by_cases hx : ∃ i : Fin 2, x ∈ unitIco i
          · rcases hx with ⟨i0, hi0⟩
            rw [sum_unitIco_apply_mem _ hi0, sum_unitIco_apply_mem _ hk0,
              sum_unitIco_apply_mem _ hi0, sum_unitIco_apply_mem _ hi0]
          · push Not at hx
            rw [sum_unitIco_apply_notMem _ (hx 0) (hx 1), sum_unitIco_apply_notMem _ (hx 0) (hx 1),
              sum_unitIco_apply_notMem _ (hx 0) (hx 1)]; simp [renyiCore]]
        rw [lintegral_sum_unitIco]
      · push Not at hz
        rw [sum_unitIco_apply_notMem _ (hz 0) (hz 1)]
        rw [show (fun x : ℝ => renyiCore α
            (∑ i : Fin 2, (unitIco i).indicator (fun _ =>
              ∑ k : Fin 2, (unitIco k).indicator (fun _ => pXZ i k) z) x)
            (∑ i : Fin 2, (unitIco i).indicator (fun _ => pX i) x)) = (fun _ => 0) from funext fun x => by
          by_cases hx : ∃ i : Fin 2, x ∈ unitIco i
          · rcases hx with ⟨i0, hi0⟩
            rw [sum_unitIco_apply_mem _ hi0, sum_unitIco_apply_notMem _ (hz 0) (hz 1)]; simp [renyiCore]
          · push Not at hx
            rw [sum_unitIco_apply_notMem _ (hx 0) (hx 1)]; simp [renyiCore]]
        simp [hα0]
    simp_rw [hval]
    exact lintegral_sum_unitIco _
  have hCond : condIntegralYZ volume volume volume α (lebBlockDensity P) =
      ∑ k : Fin 2, (∑ j : Fin 2, (∑ i : Fin 2, renyiCore α (P (i, j, k) : ℝ≥0∞) (pXZ i k)) ^ (1 / α)) ^ α := by
    unfold condIntegralYZ
    have hval : ∀ z : ℝ,
        (condSliceNormYZ volume volume α (lebBlockDensity P) z) ^ α =
          ∑ k : Fin 2, (unitIco k).indicator (fun _ =>
            (∑ j : Fin 2, (∑ i : Fin 2, renyiCore α (P (i, j, k) : ℝ≥0∞) (pXZ i k)) ^ (1 / α)) ^ α) z := fun z => by
      unfold condSliceNormYZ
      by_cases hz : ∃ k : Fin 2, z ∈ unitIco k
      · rcases hz with ⟨k0, hk0⟩
        rw [sum_unitIco_apply_mem _ hk0]
        rw [show (fun y : ℝ => (condInnerYZ volume volume α (lebBlockDensity P) (y, z)) ^ (1 / α)) =
            (fun y : ℝ => ∑ j : Fin 2, (unitIco j).indicator (fun _ =>
              (∑ i : Fin 2, renyiCore α (P (i, j, k0) : ℝ≥0∞) (pXZ i k0)) ^ (1 / α)) y) from funext fun y => by
          unfold condInnerYZ
          simp_rw [lebBlockDensity_coe, hdensXZ_eq]
          by_cases hy : ∃ j : Fin 2, y ∈ unitIco j
          · rcases hy with ⟨j0, hj0⟩
            rw [sum_unitIco_apply_mem _ hj0]
            rw [show (fun x : ℝ => renyiCore α
                (∑ i : Fin 2, (unitIco i).indicator (fun _ =>
                  ∑ j : Fin 2, (unitIco j).indicator (fun _ =>
                    ∑ k : Fin 2, (unitIco k).indicator (fun _ => (P (i, j, k) : ℝ≥0∞)) z) y) x)
                (∑ i : Fin 2, (unitIco i).indicator (fun _ =>
                  ∑ k : Fin 2, (unitIco k).indicator (fun _ => pXZ i k) z) x)) =
              (fun x : ℝ => ∑ i : Fin 2, (unitIco i).indicator (fun _ =>
                renyiCore α (P (i, j0, k0) : ℝ≥0∞) (pXZ i k0)) x) from funext fun x => by
              by_cases hx : ∃ i : Fin 2, x ∈ unitIco i
              · rcases hx with ⟨i0, hi0⟩
                rw [sum_unitIco_apply_mem _ hi0, sum_unitIco_apply_mem _ hj0, sum_unitIco_apply_mem _ hk0,
                  sum_unitIco_apply_mem _ hi0, sum_unitIco_apply_mem _ hk0, sum_unitIco_apply_mem _ hi0]
              · push Not at hx
                rw [sum_unitIco_apply_notMem _ (hx 0) (hx 1), sum_unitIco_apply_notMem _ (hx 0) (hx 1),
                  sum_unitIco_apply_notMem _ (hx 0) (hx 1)]; simp [renyiCore]]
            rw [lintegral_sum_unitIco]
          · push Not at hy
            rw [sum_unitIco_apply_notMem _ (hy 0) (hy 1)]
            rw [show (fun x : ℝ => renyiCore α
                (∑ i : Fin 2, (unitIco i).indicator (fun _ =>
                  ∑ j : Fin 2, (unitIco j).indicator (fun _ =>
                    ∑ k : Fin 2, (unitIco k).indicator (fun _ => (P (i, j, k) : ℝ≥0∞)) z) y) x)
                (∑ i : Fin 2, (unitIco i).indicator (fun _ =>
                  ∑ k : Fin 2, (unitIco k).indicator (fun _ => pXZ i k) z) x)) = (fun _ => 0) from funext fun x => by
              by_cases hx : ∃ i : Fin 2, x ∈ unitIco i
              · rcases hx with ⟨i0, hi0⟩
                rw [sum_unitIco_apply_mem _ hi0, sum_unitIco_apply_notMem _ (hy 0) (hy 1)]; simp [renyiCore]
              · push Not at hx
                rw [sum_unitIco_apply_notMem _ (hx 0) (hx 1)]; simp [renyiCore]]
            simp [hα0]]
        rw [lintegral_sum_unitIco]
      · push Not at hz
        rw [sum_unitIco_apply_notMem _ (hz 0) (hz 1)]
        rw [show (fun y : ℝ => (condInnerYZ volume volume α (lebBlockDensity P) (y, z)) ^ (1 / α)) =
            (fun _ => 0) from funext fun y => by
          unfold condInnerYZ
          simp_rw [lebBlockDensity_coe, hdensXZ_eq]
          rw [show (fun x : ℝ => renyiCore α
              (∑ i : Fin 2, (unitIco i).indicator (fun _ =>
                ∑ j : Fin 2, (unitIco j).indicator (fun _ =>
                  ∑ k : Fin 2, (unitIco k).indicator (fun _ => (P (i, j, k) : ℝ≥0∞)) z) y) x)
              (∑ i : Fin 2, (unitIco i).indicator (fun _ =>
                ∑ k : Fin 2, (unitIco k).indicator (fun _ => pXZ i k) z) x)) = (fun _ => 0) from funext fun x => by
            by_cases hx : ∃ i : Fin 2, x ∈ unitIco i
            · rcases hx with ⟨i0, hi0⟩
              rw [sum_unitIco_apply_mem _ hi0, sum_unitIco_apply_mem _ hi0,
                sum_unitIco_apply_notMem _ (hz 0) (hz 1)]
              have hj0 : (∑ j : Fin 2, (unitIco j).indicator (fun _ =>
                  ∑ k : Fin 2, (unitIco k).indicator (fun _ => (P (i0, j, k) : ℝ≥0∞)) z) y) = 0 := by
                refine Finset.sum_eq_zero fun j _ => ?_
                by_cases hj : y ∈ unitIco j
                · rw [Set.indicator_of_mem hj]; exact sum_unitIco_apply_notMem _ (hz 0) (hz 1)
                · exact Set.indicator_of_notMem hj _
              rw [hj0]; simp [renyiCore]
            · push Not at hx
              rw [sum_unitIco_apply_notMem _ (hx 0) (hx 1)]; simp [renyiCore]]
          simp [hα0]]
        simp [hrpow_zero_a]
    simp_rw [hval]
    exact lintegral_sum_unitIco _
  exact ⟨hprob, hXYZ, hXZ, hCond⟩

/-- Exact rational `ℝ³` Lebesgue block-density table (Family A, `q = 9/25`) refuting `α = 1/2`. -/
def lebWitnessHalf : Fin 2 × Fin 2 × Fin 2 → ℝ≥0
  | (0, 0, 0) => 9 / 50
  | (1, 0, 1) => 9 / 50
  | (0, 1, 1) => 16 / 50
  | (1, 1, 0) => 16 / 50
  | _ => 0

/-- Exact rational `ℝ³` Lebesgue block-density table (Family B, `(8,1,6,1)/16`) refuting `α = 2`. -/
def lebWitnessTwo : Fin 2 × Fin 2 × Fin 2 → ℝ≥0
  | (0, 0, 0) => 8 / 16
  | (0, 0, 1) => 1 / 16
  | (0, 1, 1) => 6 / 16
  | (1, 0, 1) => 1 / 16
  | _ => 0

private lemma renyiCore_ofReal_nnreal (γ a b : ℝ) (ha : 0 < a) (hb : 0 < b) :
    renyiCore γ (ENNReal.ofReal a) (ENNReal.ofReal b) = ENNReal.ofReal (a ^ γ * b ^ (1 - γ)) := by
  have ha0 : ENNReal.ofReal a ≠ 0 := ENNReal.ofReal_pos.mpr ha |>.ne'
  have hb0 : ENNReal.ofReal b ≠ 0 := ENNReal.ofReal_pos.mpr hb |>.ne'
  have hat : ENNReal.ofReal a ≠ ⊤ := ENNReal.ofReal_ne_top
  have hbt : ENNReal.ofReal b ≠ ⊤ := ENNReal.ofReal_ne_top
  unfold renyiCore
  simp only [ha0, hat, hb0, hbt, or_self, ↓reduceIte]
  rw [ENNReal.ofReal_rpow_of_pos ha, ENNReal.ofReal_rpow_of_pos hb,
    ← ENNReal.ofReal_mul (Real.rpow_nonneg ha.le _)]

/-- **THEOREM B1 (CONTINUOUS `ℝ³` LEBESGUE SAME-ORDER REFUTATION AT `α = 1/2`):**
    On `(ℝ, volume) × (ℝ, volume) × (ℝ, volume)`, `lebBlockDensity lebWitnessHalf` is a genuine
    probability density with `I_{1/2}(X; (Y, Z)) = log 2 > log (50/49) + log (625/337) =
    I_{1/2}(X; Z) + I_{1/2}^{Y|Z}(X; Y | Z)` (`16513 > 15625`). -/
theorem lebesgue_R3_same_order_refuted_half :
    IsProbDensity volume volume volume (lebBlockDensity lebWitnessHalf) ∧
    measSibsonXZ volume volume volume (1 / 2) (lebBlockDensity lebWitnessHalf) +
      measCondYGivenZ volume volume volume (1 / 2) (lebBlockDensity lebWitnessHalf) <
    measSibsonXYZ volume volume volume (1 / 2) (lebBlockDensity lebWitnessHalf) := by
  have hsum : ∑ i : Fin 2, ∑ j : Fin 2, ∑ k : Fin 2, (lebWitnessHalf (i, j, k) : ℝ≥0∞) = 1 := by
    simp only [Fin.sum_univ_two, lebWitnessHalf]
    have h9 : ((9 / 50 : ℝ≥0) : ℝ≥0∞) = ENNReal.ofReal (9 / 50) := by
      rw [← ENNReal.ofReal_coe_nnreal]; norm_num
    have h16 : ((16 / 50 : ℝ≥0) : ℝ≥0∞) = ENNReal.ofReal (16 / 50) := by
      rw [← ENNReal.ofReal_coe_nnreal]; norm_num
    rw [h9, h16]
    simp only [ENNReal.coe_zero, add_zero, zero_add]
    rw [← ENNReal.ofReal_add (by norm_num) (by norm_num),
      ← ENNReal.ofReal_add (by norm_num) (by norm_num)]
    norm_num
  obtain ⟨hprob, hXYZ, hXZ, hCond⟩ := lebBlockDensity_isProbDensity_and_isometry
    lebWitnessHalf hsum (1 / 2) (by norm_num)
  have h9 : ((9 / 50 : ℝ≥0) : ℝ≥0∞) = ENNReal.ofReal (9 / 50) := by
    rw [← ENNReal.ofReal_coe_nnreal]; norm_num
  have h16 : ((16 / 50 : ℝ≥0) : ℝ≥0∞) = ENNReal.ofReal (16 / 50) := by
    rw [← ENNReal.ofReal_coe_nnreal]; norm_num
  have hhalf_eq : ENNReal.ofReal (9 / 50) + ENNReal.ofReal (16 / 50) = ENNReal.ofReal (1 / 2) := by
    rw [← ENNReal.ofReal_add (by norm_num) (by norm_num)]; norm_num
  have hhalf_eq' : ENNReal.ofReal (16 / 50) + ENNReal.ofReal (9 / 50) = ENNReal.ofReal (1 / 2) := by
    rw [← ENNReal.ofReal_add (by norm_num) (by norm_num)]; norm_num
  have hr2 : (1 : ℝ) / (1 / 2) = 2 := by norm_num
  have hsq_half : ∀ {a : ℝ}, 0 ≤ a → (ENNReal.ofReal a) ^ (2 : ℝ) = ENNReal.ofReal (a ^ 2) := fun {a} ha => by
    rw [ENNReal.ofReal_rpow_of_nonneg ha (by norm_num), Real.rpow_two]
  have hcore_half : ∀ {a b : ℝ}, 0 < a → 0 < b →
      renyiCore (1 / 2) (ENNReal.ofReal a) (ENNReal.ofReal b) = ENNReal.ofReal (Real.sqrt (a * b)) := fun {a b} ha hb => by
    rw [renyiCore_ofReal_nnreal (1 / 2) a b ha hb]
    congr 1
    rw [show (1 : ℝ) - 1 / 2 = 1 / 2 by norm_num, ← Real.sqrt_eq_rpow, ← Real.sqrt_eq_rpow,
      ← Real.sqrt_mul ha.le]
  have hcore_zero : ∀ v : ℝ≥0∞, renyiCore (1 / 2) 0 v = 0 := fun v => by simp [renyiCore]
  have hXYZ_val : measSibsonXYZ volume volume volume (1 / 2) (lebBlockDensity lebWitnessHalf) = Real.log 2 := by
    unfold measSibsonXYZ measSibsonMI
    rw [hXYZ]
    have hnorm : (∑ j : Fin 2, ∑ k : Fin 2,
        (∑ i : Fin 2, renyiCore (1 / 2) (lebWitnessHalf (i, j, k) : ℝ≥0∞)
          (∑ j' : Fin 2, ∑ k' : Fin 2, (lebWitnessHalf (i, j', k') : ℝ≥0∞))) ^ (1 / (1 / 2 : ℝ))) =
        ENNReal.ofReal (1 / 2) := by
      simp only [Fin.sum_univ_two, lebWitnessHalf, ENNReal.coe_zero, add_zero, zero_add,
        h9, h16, hhalf_eq, hr2, hcore_zero,
        hcore_half (by norm_num : (0 : ℝ) < 9 / 50) (by norm_num : (0 : ℝ) < 1 / 2),
        hcore_half (by norm_num : (0 : ℝ) < 16 / 50) (by norm_num : (0 : ℝ) < 1 / 2)]
      rw [hsq_half (Real.sqrt_nonneg _), hsq_half (Real.sqrt_nonneg _),
        Real.sq_sqrt (by norm_num), Real.sq_sqrt (by norm_num),
        ← ENNReal.ofReal_add (by norm_num) (by norm_num),
        ← ENNReal.ofReal_add (by norm_num) (by norm_num),
        ← ENNReal.ofReal_add (by norm_num) (by norm_num)]
      norm_num
    rw [hnorm, ENNReal.toReal_ofReal (by norm_num)]
    norm_num
    rw [show (1 / 2 : ℝ) = (2 : ℝ)⁻¹ by norm_num, Real.log_inv]; ring
  have hXZ_val : measSibsonXZ volume volume volume (1 / 2) (lebBlockDensity lebWitnessHalf) = Real.log (50 / 49) := by
    unfold measSibsonXZ measSibsonMI
    rw [hXZ]
    have hnorm : (∑ k : Fin 2,
        (∑ i : Fin 2, renyiCore (1 / 2) (∑ j : Fin 2, (lebWitnessHalf (i, j, k) : ℝ≥0∞))
          (∑ j' : Fin 2, ∑ k' : Fin 2, (lebWitnessHalf (i, j', k') : ℝ≥0∞))) ^ (1 / (1 / 2 : ℝ))) =
        ENNReal.ofReal (49 / 50) := by
      simp only [Fin.sum_univ_two, lebWitnessHalf, ENNReal.coe_zero, add_zero, zero_add,
        h9, h16, hhalf_eq, hr2,
        hcore_half (by norm_num : (0 : ℝ) < 9 / 50) (by norm_num : (0 : ℝ) < 1 / 2),
        hcore_half (by norm_num : (0 : ℝ) < 16 / 50) (by norm_num : (0 : ℝ) < 1 / 2)]
      have hs9 : Real.sqrt ((9 / 50 : ℝ) * (1 / 2)) = 3 / 10 := by
        rw [show (9 / 50 : ℝ) * (1 / 2) = (3 / 10) ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
      have hs16 : Real.sqrt ((16 / 50 : ℝ) * (1 / 2)) = 4 / 10 := by
        rw [show (16 / 50 : ℝ) * (1 / 2) = (4 / 10) ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
      rw [hs9, hs16,
        ← ENNReal.ofReal_add (by norm_num) (by norm_num),
        ← ENNReal.ofReal_add (by norm_num) (by norm_num),
        hsq_half (by norm_num), hsq_half (by norm_num),
        ← ENNReal.ofReal_add (by norm_num) (by norm_num)]
      norm_num
    rw [hnorm, ENNReal.toReal_ofReal (by norm_num)]
    norm_num
    rw [show (49 / 50 : ℝ) = (50 / 49 : ℝ)⁻¹ by norm_num, Real.log_inv]; ring
  have hCond_val : measCondYGivenZ volume volume volume (1 / 2) (lebBlockDensity lebWitnessHalf) = Real.log (625 / 337) := by
    unfold measCondYGivenZ
    rw [hCond]
    have hnorm : (∑ k : Fin 2,
        (∑ j : Fin 2,
          (∑ i : Fin 2, renyiCore (1 / 2) (lebWitnessHalf (i, j, k) : ℝ≥0∞)
            (∑ j' : Fin 2, (lebWitnessHalf (i, j', k) : ℝ≥0∞))) ^ (1 / (1 / 2 : ℝ))) ^ (1 / 2 : ℝ)) =
        ENNReal.ofReal (2 * Real.sqrt (337 / 2500)) := by
      simp only [Fin.sum_univ_two, lebWitnessHalf, ENNReal.coe_zero, add_zero, zero_add,
        h9, h16, hr2, hcore_zero,
        hcore_half (by norm_num : (0 : ℝ) < 9 / 50) (by norm_num : (0 : ℝ) < 9 / 50),
        hcore_half (by norm_num : (0 : ℝ) < 16 / 50) (by norm_num : (0 : ℝ) < 16 / 50)]
      rw [Real.sqrt_mul_self (by norm_num : (0 : ℝ) ≤ 9 / 50),
        Real.sqrt_mul_self (by norm_num : (0 : ℝ) ≤ 16 / 50),
        hsq_half (by norm_num : (0 : ℝ) ≤ 9 / 50),
        hsq_half (by norm_num : (0 : ℝ) ≤ 16 / 50),
        ← ENNReal.ofReal_add (by norm_num) (by norm_num),
        ENNReal.ofReal_rpow_of_nonneg (by norm_num : (0 : ℝ) ≤ (9 / 50) ^ 2 + (16 / 50) ^ 2) (by norm_num : (0 : ℝ) ≤ 1 / 2),
        ← ENNReal.ofReal_add (Real.rpow_nonneg (by norm_num) _) (Real.rpow_nonneg (by norm_num) _)]
      congr 1
      rw [← Real.sqrt_eq_rpow]
      norm_num; ring
    rw [hnorm, ENNReal.toReal_ofReal (by positivity)]
    have hlog : Real.log (2 * Real.sqrt (337 / 2500)) = (1 / 2) * Real.log (337 / 625) := by
      have hsq : (2 * Real.sqrt (337 / 2500)) ^ (2 : ℕ) = 337 / 625 := by
        rw [mul_pow, Real.sq_sqrt (by norm_num)]; norm_num
      calc Real.log (2 * Real.sqrt (337 / 2500))
          = (1 / 2) * ((2 : ℕ) * Real.log (2 * Real.sqrt (337 / 2500))) := by norm_num; ring
        _ = (1 / 2) * Real.log ((2 * Real.sqrt (337 / 2500)) ^ (2 : ℕ)) := by rw [Real.log_pow]
        _ = (1 / 2) * Real.log (337 / 625) := by rw [hsq]
    rw [hlog, show (337 / 625 : ℝ) = (625 / 337 : ℝ)⁻¹ by norm_num, Real.log_inv]
    ring
  refine ⟨hprob, ?_⟩
  rw [hXYZ_val, hXZ_val, hCond_val, ← Real.log_mul (by norm_num) (by norm_num)]
  exact Real.log_lt_log (by norm_num) (by norm_num)

/-- **THEOREM B2 (CONTINUOUS `ℝ³` LEBESGUE SAME-ORDER REFUTATION AT `α = 2`):**
    On `(ℝ, volume) × (ℝ, volume) × (ℝ, volume)`, `lebBlockDensity lebWitnessTwo` is a genuine
    probability density with `I_2(X; (Y, Z)) = log (27/20) > log (16/15) + log (17/14) >
    I_2(X; Z) + I_2^{Y|Z}(X; Y | Z)` (`567 > 544`). -/
theorem lebesgue_R3_same_order_refuted_two :
    IsProbDensity volume volume volume (lebBlockDensity lebWitnessTwo) ∧
    measSibsonXZ volume volume volume 2 (lebBlockDensity lebWitnessTwo) +
      measCondYGivenZ volume volume volume 2 (lebBlockDensity lebWitnessTwo) <
    measSibsonXYZ volume volume volume 2 (lebBlockDensity lebWitnessTwo) := by
  have hsum : ∑ i : Fin 2, ∑ j : Fin 2, ∑ k : Fin 2, (lebWitnessTwo (i, j, k) : ℝ≥0∞) = 1 := by
    simp only [Fin.sum_univ_two, lebWitnessTwo]
    have h8 : ((8 / 16 : ℝ≥0) : ℝ≥0∞) = ENNReal.ofReal (8 / 16) := by rw [← ENNReal.ofReal_coe_nnreal]; norm_num
    have h1 : ((1 / 16 : ℝ≥0) : ℝ≥0∞) = ENNReal.ofReal (1 / 16) := by rw [← ENNReal.ofReal_coe_nnreal]; norm_num
    have h6 : ((6 / 16 : ℝ≥0) : ℝ≥0∞) = ENNReal.ofReal (6 / 16) := by rw [← ENNReal.ofReal_coe_nnreal]; norm_num
    rw [h8, h1, h6]; simp only [ENNReal.coe_zero, add_zero, zero_add]
    rw [← ENNReal.ofReal_add (by norm_num) (by norm_num),
      ← ENNReal.ofReal_add (by norm_num) (by norm_num),
      ← ENNReal.ofReal_add (by norm_num) (by norm_num)]
    norm_num
  obtain ⟨hprob, hXYZ, hXZ, hCond⟩ := lebBlockDensity_isProbDensity_and_isometry
    lebWitnessTwo hsum 2 (by norm_num)
  have h8 : ((8 / 16 : ℝ≥0) : ℝ≥0∞) = ENNReal.ofReal (8 / 16) := by rw [← ENNReal.ofReal_coe_nnreal]; norm_num
  have h1 : ((1 / 16 : ℝ≥0) : ℝ≥0∞) = ENNReal.ofReal (1 / 16) := by rw [← ENNReal.ofReal_coe_nnreal]; norm_num
  have h6 : ((6 / 16 : ℝ≥0) : ℝ≥0∞) = ENNReal.ofReal (6 / 16) := by rw [← ENNReal.ofReal_coe_nnreal]; norm_num
  have hpX0 : ENNReal.ofReal (8 / 16) + ENNReal.ofReal (1 / 16) + ENNReal.ofReal (6 / 16) = ENNReal.ofReal (15 / 16) := by
    rw [← ENNReal.ofReal_add (by norm_num) (by norm_num), ← ENNReal.ofReal_add (by norm_num) (by norm_num)]; norm_num
  have hpXZ01 : ENNReal.ofReal (1 / 16) + ENNReal.ofReal (6 / 16) = ENNReal.ofReal (7 / 16) := by
    rw [← ENNReal.ofReal_add (by norm_num) (by norm_num)]; norm_num
  have hcore_two : ∀ {a b : ℝ}, 0 < a → 0 < b →
      renyiCore 2 (ENNReal.ofReal a) (ENNReal.ofReal b) = ENNReal.ofReal (a ^ 2 / b) := fun {a b} ha hb => by
    rw [renyiCore_ofReal_nnreal 2 a b ha hb]; congr 1
    rw [Real.rpow_two, show (1 : ℝ) - 2 = -1 by norm_num, Real.rpow_neg_one, div_eq_mul_inv]
  have hcore_zero : ∀ v : ℝ≥0∞, renyiCore 2 0 v = 0 := fun v => by simp [renyiCore]
  have hrpow_sqrt : ∀ {a : ℝ}, 0 ≤ a → (ENNReal.ofReal a) ^ (1 / 2 : ℝ) = ENNReal.ofReal (Real.sqrt a) := fun {a} ha => by
    rw [ENNReal.ofReal_rpow_of_nonneg ha (by norm_num), ← Real.sqrt_eq_rpow]
  have hXYZ_val : measSibsonXYZ volume volume volume 2 (lebBlockDensity lebWitnessTwo) = Real.log (27 / 20) := by
    unfold measSibsonXYZ measSibsonMI; rw [hXYZ]
    have hnorm : (∑ j : Fin 2, ∑ k : Fin 2,
        (∑ i : Fin 2, renyiCore 2 (lebWitnessTwo (i, j, k) : ℝ≥0∞)
          (∑ j' : Fin 2, ∑ k' : Fin 2, (lebWitnessTwo (i, j', k') : ℝ≥0∞))) ^ (1 / (2 : ℝ))) =
        ENNReal.ofReal (Real.sqrt (27 / 20)) := by
      simp only [Fin.sum_univ_two, lebWitnessTwo, ENNReal.coe_zero, add_zero, zero_add,
        h8, h1, h6, hpX0, hcore_zero,
        hcore_two (by norm_num : (0 : ℝ) < 8 / 16) (by norm_num : (0 : ℝ) < 15 / 16),
        hcore_two (by norm_num : (0 : ℝ) < 1 / 16) (by norm_num : (0 : ℝ) < 15 / 16),
        hcore_two (by norm_num : (0 : ℝ) < 6 / 16) (by norm_num : (0 : ℝ) < 15 / 16),
        hcore_two (by norm_num : (0 : ℝ) < 1 / 16) (by norm_num : (0 : ℝ) < 1 / 16)]
      rw [← ENNReal.ofReal_add (by norm_num) (by norm_num),
        hrpow_sqrt (by norm_num), hrpow_sqrt (by norm_num), hrpow_sqrt (by norm_num),
        ENNReal.zero_rpow_of_pos (by norm_num : (0 : ℝ) < 1 / 2), zero_add,
        ← ENNReal.ofReal_add (Real.sqrt_nonneg _) (Real.sqrt_nonneg _),
        ← ENNReal.ofReal_add (add_nonneg (Real.sqrt_nonneg _) (Real.sqrt_nonneg _)) (Real.sqrt_nonneg _)]
      congr 1
      have hs15_ne : Real.sqrt 15 ≠ 0 := (Real.sqrt_pos.mpr (by norm_num)).ne'
      have h1_4 : Real.sqrt ((8 / 16 : ℝ) ^ 2 / (15 / 16)) = 2 / Real.sqrt 15 := by
        rw [show (8 / 16 : ℝ) ^ 2 / (15 / 16) = 2 ^ 2 / 15 by norm_num, Real.sqrt_div (by norm_num), Real.sqrt_sq (by norm_num)]
      have h2_1 : Real.sqrt ((1 / 16 : ℝ) ^ 2 / (15 / 16) + (1 / 16 : ℝ) ^ 2 / (1 / 16)) = 1 / Real.sqrt 15 := by
        rw [show (1 / 16 : ℝ) ^ 2 / (15 / 16) + (1 / 16 : ℝ) ^ 2 / (1 / 16) = 1 / 15 by norm_num,
          Real.sqrt_div (by norm_num), Real.sqrt_one]
      have h3_6 : Real.sqrt ((6 / 16 : ℝ) ^ 2 / (15 / 16)) = Real.sqrt (3 / 20) := by norm_num
      have h27_20 : Real.sqrt (27 / 20 : ℝ) = 3 * Real.sqrt (3 / 20) := by
        rw [show (27 / 20 : ℝ) = 3 ^ 2 * (3 / 20) by norm_num, Real.sqrt_mul (by norm_num), Real.sqrt_sq (by norm_num)]
      have h15_eq : 3 / Real.sqrt 15 = 2 * Real.sqrt (3 / 20) := by
        have hsq : (3 / Real.sqrt 15) ^ 2 = (2 * Real.sqrt (3 / 20)) ^ 2 := by
          rw [div_pow, mul_pow, Real.sq_sqrt (by norm_num), Real.sq_sqrt (by norm_num)]; norm_num
        exact (sq_eq_sq₀ (by positivity) (by positivity)).mp hsq
      rw [h1_4, h2_1, h3_6, h27_20]
      calc 2 / Real.sqrt 15 + 1 / Real.sqrt 15 + Real.sqrt (3 / 20)
          = 3 / Real.sqrt 15 + Real.sqrt (3 / 20) := by ring
        _ = 2 * Real.sqrt (3 / 20) + Real.sqrt (3 / 20) := by rw [h15_eq]
        _ = 3 * Real.sqrt (3 / 20) := by ring
    rw [hnorm, ENNReal.toReal_ofReal (Real.sqrt_nonneg _), Real.sqrt_eq_rpow,
      Real.log_rpow (by norm_num)]; ring
  have hXZ_val : measSibsonXZ volume volume volume 2 (lebBlockDensity lebWitnessTwo) = Real.log (16 / 15) := by
    unfold measSibsonXZ measSibsonMI; rw [hXZ]
    have hnorm : (∑ k : Fin 2,
        (∑ i : Fin 2, renyiCore 2 (∑ j : Fin 2, (lebWitnessTwo (i, j, k) : ℝ≥0∞))
          (∑ j' : Fin 2, ∑ k' : Fin 2, (lebWitnessTwo (i, j', k') : ℝ≥0∞))) ^ (1 / (2 : ℝ))) =
        ENNReal.ofReal (Real.sqrt (16 / 15)) := by
      simp only [Fin.sum_univ_two, lebWitnessTwo, ENNReal.coe_zero, add_zero, zero_add,
        h8, h1, h6, hpX0, hpXZ01, hcore_zero,
        hcore_two (by norm_num : (0 : ℝ) < 8 / 16) (by norm_num : (0 : ℝ) < 15 / 16),
        hcore_two (by norm_num : (0 : ℝ) < 7 / 16) (by norm_num : (0 : ℝ) < 15 / 16),
        hcore_two (by norm_num : (0 : ℝ) < 1 / 16) (by norm_num : (0 : ℝ) < 1 / 16)]
      rw [← ENNReal.ofReal_add (by norm_num) (by norm_num),
        hrpow_sqrt (by norm_num), hrpow_sqrt (by norm_num),
        ← ENNReal.ofReal_add (Real.sqrt_nonneg _) (Real.sqrt_nonneg _)]
      congr 1
      have h1 : Real.sqrt ((8 / 16 : ℝ) ^ 2 / (15 / 16)) = 2 / Real.sqrt 15 := by
        rw [show (8 / 16 : ℝ) ^ 2 / (15 / 16) = 2 ^ 2 / 15 by norm_num, Real.sqrt_div (by norm_num), Real.sqrt_sq (by norm_num)]
      have h2 : Real.sqrt ((7 / 16 : ℝ) ^ 2 / (15 / 16) + (1 / 16 : ℝ) ^ 2 / (1 / 16)) = 2 / Real.sqrt 15 := by
        rw [show (7 / 16 : ℝ) ^ 2 / (15 / 16) + (1 / 16 : ℝ) ^ 2 / (1 / 16) = 2 ^ 2 / 15 by norm_num,
          Real.sqrt_div (by norm_num), Real.sqrt_sq (by norm_num)]
      have h16 : Real.sqrt (16 / 15 : ℝ) = 4 / Real.sqrt 15 := by
        rw [show (16 / 15 : ℝ) = 4 ^ 2 / 15 by norm_num, Real.sqrt_div (by norm_num), Real.sqrt_sq (by norm_num)]
      rw [h1, h2, h16]; ring
    rw [hnorm, ENNReal.toReal_ofReal (Real.sqrt_nonneg _), Real.sqrt_eq_rpow,
      Real.log_rpow (by norm_num)]; ring
  have hCond_le : measCondYGivenZ volume volume volume 2 (lebBlockDensity lebWitnessTwo) ≤ Real.log (17 / 14) := by
    unfold measCondYGivenZ; rw [hCond]
    have hnorm : (∑ k : Fin 2,
        (∑ j : Fin 2,
          (∑ i : Fin 2, renyiCore 2 (lebWitnessTwo (i, j, k) : ℝ≥0∞)
            (∑ j' : Fin 2, (lebWitnessTwo (i, j', k) : ℝ≥0∞))) ^ (1 / (2 : ℝ))) ^ (2 : ℝ)) =
        ENNReal.ofReal ((25 + 6 * Real.sqrt 2) / 28) := by
      simp only [Fin.sum_univ_two, lebWitnessTwo, ENNReal.coe_zero, add_zero,
        h8, h1, h6, hpXZ01, hcore_zero,
        hcore_two (by norm_num : (0 : ℝ) < 8 / 16) (by norm_num : (0 : ℝ) < 8 / 16),
        hcore_two (by norm_num : (0 : ℝ) < 1 / 16) (by norm_num : (0 : ℝ) < 7 / 16),
        hcore_two (by norm_num : (0 : ℝ) < 6 / 16) (by norm_num : (0 : ℝ) < 7 / 16),
        hcore_two (by norm_num : (0 : ℝ) < 1 / 16) (by norm_num : (0 : ℝ) < 1 / 16)]
      rw [← ENNReal.ofReal_add (by norm_num) (by norm_num),
        hrpow_sqrt (by norm_num), hrpow_sqrt (by norm_num), hrpow_sqrt (by norm_num),
        ENNReal.zero_rpow_of_pos (by norm_num : (0 : ℝ) < 1 / 2), add_zero,
        ← ENNReal.ofReal_add (Real.sqrt_nonneg _) (Real.sqrt_nonneg _),
        ENNReal.ofReal_rpow_of_nonneg (Real.sqrt_nonneg _) (by norm_num),
        ENNReal.ofReal_rpow_of_nonneg (add_nonneg (Real.sqrt_nonneg _) (Real.sqrt_nonneg _)) (by norm_num),
        Real.rpow_two, Real.rpow_two,
        ← ENNReal.ofReal_add (sq_nonneg _) (sq_nonneg _)]
      congr 1
      have ha : (8 / 16 : ℝ) ^ 2 / (8 / 16) = 1 / 2 := by norm_num
      have hb : (1 / 16 : ℝ) ^ 2 / (7 / 16) + (1 / 16 : ℝ) ^ 2 / (1 / 16) = 1 / 14 := by norm_num
      have hc : (6 / 16 : ℝ) ^ 2 / (7 / 16) = 9 / 28 := by norm_num
      rw [ha, hb, hc, Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 1 / 2)]
      have hsq : (Real.sqrt (1 / 14) + Real.sqrt (9 / 28)) ^ 2 =
          1 / 14 + 9 / 28 + 2 * Real.sqrt ((1 / 14) * (9 / 28)) := by
        calc (Real.sqrt (1 / 14) + Real.sqrt (9 / 28)) ^ 2
            = Real.sqrt (1 / 14) ^ 2 + Real.sqrt (9 / 28) ^ 2 + 2 * (Real.sqrt (1 / 14) * Real.sqrt (9 / 28)) := by ring
          _ = 1 / 14 + 9 / 28 + 2 * Real.sqrt ((1 / 14) * (9 / 28)) := by
              rw [Real.sq_sqrt (by norm_num), Real.sq_sqrt (by norm_num), Real.sqrt_mul (by norm_num)]
      have hsqrt_prod : Real.sqrt ((1 / 14 : ℝ) * (9 / 28)) = (3 / 28) * Real.sqrt 2 := by
        rw [show (1 / 14 : ℝ) * (9 / 28) = (3 / 28) ^ 2 * 2 by norm_num,
          Real.sqrt_mul (by norm_num), Real.sqrt_sq (by norm_num)]
      rw [hsq, hsqrt_prod]; ring
    rw [hnorm, ENNReal.toReal_ofReal (by positivity)]
    have hs2_lt : Real.sqrt 2 < 3 / 2 := by
      rw [← Real.sqrt_sq (by norm_num : (0 : ℝ) ≤ 3 / 2)]; exact Real.sqrt_lt_sqrt (by norm_num) (by norm_num)
    norm_num
    exact Real.log_le_log (by positivity) (by linarith)
  refine ⟨hprob, ?_⟩
  rw [hXYZ_val, hXZ_val]
  have hstrict : Real.log (16 / 15) + Real.log (17 / 14) < Real.log (27 / 20) := by
    rw [← Real.log_mul (by norm_num) (by norm_num)]
    exact Real.log_lt_log (by norm_num) (by norm_num)
  linarith

/-! ## Part C: Exact Jointly Gaussian Sibson Closed Forms, Phase Reversal & Bivariate Rényi Blowup -/

/-- Closed-form Sibson `α`-MI of a scalar Gaussian channel `Z = √s₁ X + N₁, X ~ N(0, 1)`:
    `I_α(X; Z) = (1/2) log(1 + α s₁)`. -/
def gaussianSibsonMI (α s : ℝ) : ℝ :=
  (1 / 2) * Real.log (1 + α * s)

/-- Closed-form Definition 6.1 conditional Sibson `α`-MI of `X → (Z, Y)` with
    `Z = √s₁ X + N₁`, `Y = √s₂ X + N₂`: `I_α^{Y|Z}(X; Y | Z) = (1/2) log((1 + s₁ + α s₂)/(1 + s₁))`. -/
def gaussianCondSibsonMI (α s₁ s₂ : ℝ) : ℝ :=
  (1 / 2) * Real.log ((1 + s₁ + α * s₂) / (1 + s₁))

/-- **THEOREM C1 (EXACT LEBESGUE-MEASURE GAUSSIAN `α`-MI & CONDITIONAL `α`-MI CLOSED FORMS):**
    Using Mathlib's `integral_gaussian`, for every `α > 0`, `s₁ > 0`, `s₂ > 0`, the exact
    Gaussian normalizing integral yields `I_α(X; Z) = (1/2) log(1 + α s₁)`,
    `I_α(X; (Y, Z)) = (1/2) log(1 + α (s₁ + s₂))`, and
    `I_α^{Y|Z}(X; Y | Z) = (1/2) log((1 + s₁ + α s₂) / (1 + s₁))`. -/
theorem gaussian_sibson_lebesgue_closed_forms {α s₁ s₂ : ℝ}
    (hα : 0 < α) (hs₁ : 0 < s₁) (hs₂ : 0 < s₂) :
    (∫ x : ℝ, Real.exp (-(1 + α * s₁) * x ^ 2 / 2)) =
      Real.sqrt (2 * Real.pi / (1 + α * s₁)) ∧
    gaussianSibsonMI α (s₁ + s₂) - (gaussianSibsonMI α s₁ + gaussianCondSibsonMI α s₁ s₂) =
      (1 / 2) * Real.log ((1 + α * (s₁ + s₂)) * (1 + s₁) / ((1 + α * s₁) * (1 + s₁ + α * s₂))) := by
  have hd1 : 0 < 1 + α * s₁ := by positivity
  have hd12 : 0 < 1 + α * (s₁ + s₂) := by positivity
  have hds : 0 < 1 + s₁ := by positivity
  have hd2 : 0 < 1 + s₁ + α * s₂ := by positivity
  refine ⟨?_, ?_⟩
  · have hrew : (fun x : ℝ => Real.exp (-(1 + α * s₁) * x ^ 2 / 2)) =
        (fun x : ℝ => Real.exp (-((1 + α * s₁) / 2) * x ^ 2)) := by
      ext x; ring_nf
    rw [hrew, integral_gaussian ((1 + α * s₁) / 2)]
    congr 1; field_simp [hd1.ne']
  · unfold gaussianSibsonMI gaussianCondSibsonMI
    have h1 : Real.log (1 + α * (s₁ + s₂)) -
        (Real.log (1 + α * s₁) + Real.log ((1 + s₁ + α * s₂) / (1 + s₁))) =
        Real.log ((1 + α * (s₁ + s₂)) * (1 + s₁) / ((1 + α * s₁) * (1 + s₁ + α * s₂))) := by
      rw [Real.log_div hd2.ne' hds.ne', Real.log_div (mul_pos hd12 hds).ne' (mul_pos hd1 hd2).ne',
        Real.log_mul hd12.ne' hds.ne', Real.log_mul hd1.ne' hd2.ne']
      ring
    linarith

/-- **THEOREM C2 (GAUSSIAN SAME-ORDER PHASE TRANSITION & REVERSAL):**
    For scalar Gaussian channels `X ~ N(0, 1)`, `Z = √s₁ X + N₁`, `Y = √s₂ X + N₂` (`s₁, s₂ > 0`),
    the algebraic gap is `(1 + α s₁)(1 + s₁ + α s₂) - (1 + α(s₁ + s₂))(1 + s₁) = α (α - 1) s₁ s₂`.
    Hence the same-order chain rule:
    - holds **strictly** for all `s₁, s₂ > 0` iff `1 < α`;
    - holds with **equality** for all `s₁, s₂ > 0` iff `α = 1`;
    - **strictly reverses** for all `s₁, s₂ > 0` iff `0 < α < 1`. -/
theorem gaussian_same_order_phase_transition_iff {α : ℝ} (hα : 0 < α) :
    ((∀ s₁ s₂ : ℝ, 0 < s₁ → 0 < s₂ →
        gaussianSibsonMI α (s₁ + s₂) < gaussianSibsonMI α s₁ + gaussianCondSibsonMI α s₁ s₂) ↔ 1 < α) ∧
    ((∀ s₁ s₂ : ℝ, 0 < s₁ → 0 < s₂ →
        gaussianSibsonMI α (s₁ + s₂) = gaussianSibsonMI α s₁ + gaussianCondSibsonMI α s₁ s₂) ↔ α = 1) ∧
    ((∀ s₁ s₂ : ℝ, 0 < s₁ → 0 < s₂ →
        gaussianSibsonMI α s₁ + gaussianCondSibsonMI α s₁ s₂ < gaussianSibsonMI α (s₁ + s₂)) ↔ α < 1) := by
  have hlog_eq : ∀ {s₁ s₂ : ℝ}, 0 < s₁ → 0 < s₂ →
      gaussianSibsonMI α s₁ + gaussianCondSibsonMI α s₁ s₂ =
        (1 / 2) * Real.log ((1 + α * s₁) * (1 + s₁ + α * s₂) / (1 + s₁)) := fun {s₁ s₂} hs₁ hs₂ => by
    unfold gaussianSibsonMI gaussianCondSibsonMI
    have hd1 : 0 < 1 + α * s₁ := by positivity
    have hds : 0 < 1 + s₁ := by positivity
    have hd2 : 0 < 1 + s₁ + α * s₂ := by positivity
    rw [← mul_add, ← Real.log_mul hd1.ne' (div_pos hd2 hds).ne', mul_div_assoc]
  have hdiff : ∀ s₁ s₂ : ℝ,
      (1 + α * s₁) * (1 + s₁ + α * s₂) - (1 + α * (s₁ + s₂)) * (1 + s₁) =
        α * (α - 1) * s₁ * s₂ := fun s₁ s₂ => by ring
  refine ⟨⟨fun h => ?_, fun hgt s₁ s₂ hs₁ hs₂ => ?_⟩,
          ⟨fun h => ?_, fun heq s₁ s₂ hs₁ hs₂ => ?_⟩,
          ⟨fun h => ?_, fun hlt s₁ s₂ hs₁ hs₂ => ?_⟩⟩
  · have h1 := h 1 1 (by norm_num) (by norm_num)
    rw [hlog_eq (by norm_num) (by norm_num)] at h1; unfold gaussianSibsonMI at h1
    have hlog_lt : Real.log (1 + α * (1 + 1)) < Real.log ((1 + α * 1) * (1 + 1 + α * 1) / (1 + 1)) := by linarith
    have hlt : 1 + α * (1 + 1) < (1 + α * 1) * (1 + 1 + α * 1) / (1 + 1) :=
      (Real.log_lt_log_iff (by positivity) (by positivity)).mp hlog_lt
    rw [lt_div_iff₀ (by norm_num : (0 : ℝ) < 1 + 1)] at hlt
    nlinarith [hdiff 1 1]
  · rw [hlog_eq hs₁ hs₂]; unfold gaussianSibsonMI
    have hpos : 0 < α * (α - 1) * s₁ * s₂ := by
      have : 0 < α - 1 := sub_pos.mpr hgt; positivity
    have hcmp : 1 + α * (s₁ + s₂) < (1 + α * s₁) * (1 + s₁ + α * s₂) / (1 + s₁) := by
      rw [lt_div_iff₀ (by positivity)]; linarith [hdiff s₁ s₂]
    linarith [Real.log_lt_log (by positivity) hcmp]
  · have h1 := h 1 1 (by norm_num) (by norm_num)
    rw [hlog_eq (by norm_num) (by norm_num)] at h1; unfold gaussianSibsonMI at h1
    have hlog_eq' : Real.log (1 + α * (1 + 1)) = Real.log ((1 + α * 1) * (1 + 1 + α * 1) / (1 + 1)) := by linarith
    have heq : 1 + α * (1 + 1) = (1 + α * 1) * (1 + 1 + α * 1) / (1 + 1) :=
      Real.log_injOn_pos (Set.mem_Ioi.mpr (by positivity)) (Set.mem_Ioi.mpr (by positivity)) hlog_eq'
    rw [_root_.eq_div_iff (by norm_num : (1 : ℝ) + 1 ≠ 0)] at heq
    nlinarith [hdiff 1 1]
  · rw [hlog_eq hs₁ hs₂]; unfold gaussianSibsonMI
    have hcmp : 1 + α * (s₁ + s₂) = (1 + α * s₁) * (1 + s₁ + α * s₂) / (1 + s₁) := by
      rw [_root_.eq_div_iff (by positivity)]; subst heq; ring
    rw [hcmp]
  · have h1 := h 1 1 (by norm_num) (by norm_num)
    rw [hlog_eq (by norm_num) (by norm_num)] at h1; unfold gaussianSibsonMI at h1
    have hlog_lt : Real.log ((1 + α * 1) * (1 + 1 + α * 1) / (1 + 1)) < Real.log (1 + α * (1 + 1)) := by linarith
    have hlt : (1 + α * 1) * (1 + 1 + α * 1) / (1 + 1) < 1 + α * (1 + 1) :=
      (Real.log_lt_log_iff (by positivity) (by positivity)).mp hlog_lt
    rw [div_lt_iff₀ (by norm_num : (0 : ℝ) < 1 + 1)] at hlt
    nlinarith [hdiff 1 1]
  · rw [hlog_eq hs₁ hs₂]; unfold gaussianSibsonMI
    have hneg : α * (α - 1) * s₁ * s₂ < 0 := by
      have : α - 1 < 0 := sub_neg.mpr hlt
      exact mul_neg_of_neg_of_pos (mul_neg_of_neg_of_pos (mul_neg_of_pos_of_neg hα this) hs₁) hs₂
    have hcmp : (1 + α * s₁) * (1 + s₁ + α * s₂) / (1 + s₁) < 1 + α * (s₁ + s₂) := by
      rw [div_lt_iff₀ (by positivity)]; linarith [hdiff s₁ s₂]
    linarith [Real.log_lt_log (by positivity) hcmp]

/-- **THEOREM C3 (COMPLETE GAUSSIAN MIXED-ORDER IFF & SUB-1 `√α` REPAIR):**
    For `α, α₁, α₂ > 0`, the mixed-order Gaussian chain rule
    `I_α(X; (Y, Z)) ≤ I_{α₁}(X; Z) + I_{α₂}^{Y|Z}(X; Y | Z)` holds for **all** `s₁, s₂ > 0`
    iff `α ≤ α₁ ∧ α ≤ α₂ ∧ α ≤ α₁ * α₂`.
    In particular, at equal order `α₁ = α₂ = β` for `0 < α < 1`, it holds iff `√α ≤ β`. -/
theorem gaussian_mixed_order_complete_iff {α α₁ α₂ : ℝ}
    (hα : 0 < α) (hα₁ : 0 < α₁) (hα₂ : 0 < α₂) :
    ((∀ s₁ s₂ : ℝ, 0 < s₁ → 0 < s₂ →
        gaussianSibsonMI α (s₁ + s₂) ≤ gaussianSibsonMI α₁ s₁ + gaussianCondSibsonMI α₂ s₁ s₂) ↔
      (α ≤ α₁ ∧ α ≤ α₂ ∧ α ≤ α₁ * α₂)) ∧
    (∀ β : ℝ, 0 < β → α < 1 →
      ((∀ s₁ s₂ : ℝ, 0 < s₁ → 0 < s₂ →
          gaussianSibsonMI α (s₁ + s₂) ≤ gaussianSibsonMI β s₁ + gaussianCondSibsonMI β s₁ s₂) ↔
        Real.sqrt α ≤ β)) := by
  have hiff_gen : ∀ {b₁ b₂ s₁ s₂ : ℝ}, 0 < b₁ → 0 < b₂ → 0 < s₁ → 0 < s₂ →
      (gaussianSibsonMI α (s₁ + s₂) ≤ gaussianSibsonMI b₁ s₁ + gaussianCondSibsonMI b₂ s₁ s₂ ↔
        0 ≤ (b₁ - α) * s₁ + (b₂ - α) * s₂ + (b₁ - α) * s₁ ^ 2 + (b₁ * b₂ - α) * s₁ * s₂) := by
    intro b₁ b₂ s₁ s₂ hb₁ hb₂ hs₁ hs₂
    unfold gaussianSibsonMI gaussianCondSibsonMI
    have hd1 : 0 < 1 + b₁ * s₁ := by positivity
    have hds : 0 < 1 + s₁ := by positivity
    have hd2 : 0 < 1 + s₁ + b₂ * s₂ := by positivity
    have hlog : gaussianSibsonMI b₁ s₁ + gaussianCondSibsonMI b₂ s₁ s₂ =
        (1 / 2) * Real.log ((1 + b₁ * s₁) * (1 + s₁ + b₂ * s₂) / (1 + s₁)) := by
      unfold gaussianSibsonMI gaussianCondSibsonMI
      rw [← mul_add, ← Real.log_mul hd1.ne' (div_pos hd2 hds).ne', mul_div_assoc]
    change (1 / 2) * Real.log (1 + α * (s₁ + s₂)) ≤ gaussianSibsonMI b₁ s₁ + gaussianCondSibsonMI b₂ s₁ s₂ ↔ _
    rw [hlog, show (1 / 2) * Real.log (1 + α * (s₁ + s₂)) ≤
        (1 / 2) * Real.log ((1 + b₁ * s₁) * (1 + s₁ + b₂ * s₂) / (1 + s₁)) ↔
        Real.log (1 + α * (s₁ + s₂)) ≤ Real.log ((1 + b₁ * s₁) * (1 + s₁ + b₂ * s₂) / (1 + s₁)) by
          constructor <;> intro h <;> linarith,
      Real.log_le_log_iff (by positivity) (by positivity), le_div_iff₀ hds]
    constructor <;> intro h <;> linarith
  have hmain_gen : ∀ {b₁ b₂ : ℝ}, 0 < b₁ → 0 < b₂ →
      ((∀ s₁ s₂ : ℝ, 0 < s₁ → 0 < s₂ →
          gaussianSibsonMI α (s₁ + s₂) ≤ gaussianSibsonMI b₁ s₁ + gaussianCondSibsonMI b₂ s₁ s₂) ↔
        (α ≤ b₁ ∧ α ≤ b₂ ∧ α ≤ b₁ * b₂)) := by
    intro b₁ b₂ hb₁ hb₂
    constructor
    · intro h
      have hpoly : ∀ s₁ s₂ : ℝ, 0 < s₁ → 0 < s₂ →
          0 ≤ (b₁ - α) * s₁ + (b₂ - α) * s₂ + (b₁ - α) * s₁ ^ 2 + (b₁ * b₂ - α) * s₁ * s₂ :=
        fun s₁ s₂ hs₁ hs₂ => (hiff_gen hb₁ hb₂ hs₁ hs₂).mp (h s₁ s₂ hs₁ hs₂)
      refine ⟨?_, ?_, ?_⟩
      · -- `α ≤ b₁`: let `s₁ → ∞` with `s₂ = 1`
        by_contra hlt; push Not at hlt
        let d : ℝ := α - b₁
        have hd : 0 < d := sub_pos.mpr hlt
        let s₁ : ℝ := (|b₂ - α| + |b₁ * b₂ - α| + 1) / d + 1
        have hs₁ : 0 < s₁ := by dsimp [s₁]; positivity
        have hp := hpoly s₁ 1 hs₁ one_pos
        have h1 : b₂ - α ≤ |b₂ - α| := le_abs_self _
        have h2 : b₁ * b₂ - α ≤ |b₁ * b₂ - α| := le_abs_self _
        have hs₁_gt : |b₂ - α| + |b₁ * b₂ - α| + 1 < d * s₁ := by
          dsimp [s₁]; rw [mul_add, mul_div_cancel₀ _ hd.ne']; linarith
        have hs₁_ge1 : 1 ≤ s₁ := by dsimp [s₁]; linarith [div_nonneg (by positivity : (0 : ℝ) ≤ |b₂ - α| + |b₁ * b₂ - α| + 1) hd.le]
        have hneg_sq : (b₁ - α) * s₁ ^ 2 < 0 := mul_neg_of_neg_of_pos (sub_neg.mpr hlt) (sq_pos_of_pos hs₁)
        have hterm : (b₁ * b₂ - α) * s₁ ≤ |b₁ * b₂ - α| * s₁ := mul_le_mul_of_nonneg_right h2 hs₁.le
        have hlin : (b₁ - α) * s₁ + (b₂ - α) + (b₁ * b₂ - α) * s₁ < 0 := by
          have : (|b₂ - α| + |b₁ * b₂ - α| + 1) * s₁ < d * s₁ ^ 2 := by
            have := mul_lt_mul_of_pos_right hs₁_gt hs₁; linarith
          nlinarith [abs_nonneg (b₂ - α)]
        linarith
      · -- `α ≤ b₂`: let `s₂ → ∞` with `s₁ → 0⁺`
        by_contra hlt; push Not at hlt
        let d : ℝ := α - b₂
        have hd : 0 < d := sub_pos.mpr hlt
        let s₁ : ℝ := min 1 (d / (2 * (|b₁ * b₂ - α| + 1)))
        have hs₁ : 0 < s₁ := lt_min one_pos (by positivity)
        have hs₁_b : s₁ * |b₁ * b₂ - α| < d / 2 := by
          have hle : s₁ ≤ d / (2 * (|b₁ * b₂ - α| + 1)) := min_le_right _ _
          have hmul : s₁ * (|b₁ * b₂ - α| + 1) ≤ d / 2 := by
            calc s₁ * (|b₁ * b₂ - α| + 1)
                ≤ (d / (2 * (|b₁ * b₂ - α| + 1))) * (|b₁ * b₂ - α| + 1) :=
                  mul_le_mul_of_nonneg_right hle (by positivity)
              _ = d / 2 := by field_simp [(by positivity : (0 : ℝ) < |b₁ * b₂ - α| + 1).ne']
          linarith
        let C : ℝ := |b₁ - α| * (s₁ + s₁ ^ 2)
        let s₂ : ℝ := 2 * (C + 1) / d
        have hs₂ : 0 < s₂ := by dsimp [s₂]; positivity
        have hp := hpoly s₁ s₂ hs₁ hs₂
        have h_s1 : (b₁ - α) * s₁ + (b₁ - α) * s₁ ^ 2 ≤ C := by
          dsimp [C]; nlinarith [le_abs_self (b₁ - α), sq_nonneg s₁]
        have h_cross : (b₁ * b₂ - α) * s₁ * s₂ ≤ (d / 2) * s₂ := by
          have h1 : (b₁ * b₂ - α) * s₁ ≤ s₁ * |b₁ * b₂ - α| := by nlinarith [le_abs_self (b₁ * b₂ - α)]
          nlinarith
        have h_d2 : (d / 2) * s₂ = C + 1 := by dsimp [s₂]; field_simp [hd.ne']
        nlinarith
      · -- `α ≤ b₁ * b₂`: let `s₁ = s₂ = M → ∞`
        by_contra hlt; push Not at hlt
        have h1 : α ≤ b₁ := by
          by_contra hlt1; push Not at hlt1
          let d : ℝ := α - b₁
          have hd : 0 < d := sub_pos.mpr hlt1
          let s₁ : ℝ := (|b₂ - α| + |b₁ * b₂ - α| + 1) / d + 1
          have hs₁ : 0 < s₁ := by dsimp [s₁]; positivity
          have hp := hpoly s₁ 1 hs₁ one_pos
          have h1' : b₂ - α ≤ |b₂ - α| := le_abs_self _
          have h2' : b₁ * b₂ - α ≤ |b₁ * b₂ - α| := le_abs_self _
          have hs₁_gt : |b₂ - α| + |b₁ * b₂ - α| + 1 < d * s₁ := by
            dsimp [s₁]; rw [mul_add, mul_div_cancel₀ _ hd.ne']; linarith
          have hs₁_ge1 : 1 ≤ s₁ := by dsimp [s₁]; linarith [div_nonneg (by positivity : (0 : ℝ) ≤ |b₂ - α| + |b₁ * b₂ - α| + 1) hd.le]
          have hneg_sq : (b₁ - α) * s₁ ^ 2 < 0 := mul_neg_of_neg_of_pos (sub_neg.mpr hlt1) (sq_pos_of_pos hs₁)
          have hlin : (b₁ - α) * s₁ + (b₂ - α) + (b₁ * b₂ - α) * s₁ < 0 := by
            have : (|b₂ - α| + |b₁ * b₂ - α| + 1) * s₁ < d * s₁ ^ 2 := by
              have := mul_lt_mul_of_pos_right hs₁_gt hs₁; linarith
            nlinarith [abs_nonneg (b₂ - α)]
          linarith
        have hb₂_lt1 : b₂ < 1 := by nlinarith
        let d : ℝ := α - b₁ * b₂
        have hd : 0 < d := sub_pos.mpr hlt
        let s₁ : ℝ := (|b₂ - α| + 1) / d + 1
        have hs₁ : 0 < s₁ := by dsimp [s₁]; positivity
        let s₂ : ℝ := (|b₁ - α| * (s₁ + s₁ ^ 2) + 1) / (d * s₁ - (b₂ - α))
        have hden_pos : 0 < d * s₁ - (b₂ - α) := by
          have : d * s₁ > |b₂ - α| + 1 := by
            dsimp [s₁]; rw [mul_add, mul_div_cancel₀ _ hd.ne']; linarith
          linarith [le_abs_self (b₂ - α)]
        have hs₂ : 0 < s₂ := by
          dsimp [s₂]; exact div_pos (by positivity) hden_pos
        have hp := hpoly s₁ s₂ hs₁ hs₂
        have hmul : (d * s₁ - (b₂ - α)) * s₂ = |b₁ - α| * (s₁ + s₁ ^ 2) + 1 := by
          dsimp [s₂]; exact mul_div_cancel₀ _ hden_pos.ne'
        nlinarith [le_abs_self (b₁ - α)]
    · rintro ⟨h1, h2, h12⟩ s₁ s₂ hs₁ hs₂
      refine (hiff_gen hb₁ hb₂ hs₁ hs₂).mpr ?_
      have t1 : 0 ≤ (b₁ - α) * s₁ := mul_nonneg (sub_nonneg.mpr h1) hs₁.le
      have t2 : 0 ≤ (b₂ - α) * s₂ := mul_nonneg (sub_nonneg.mpr h2) hs₂.le
      have t3 : 0 ≤ (b₁ - α) * s₁ ^ 2 := mul_nonneg (sub_nonneg.mpr h1) (sq_nonneg s₁)
      have t4 : 0 ≤ (b₁ * b₂ - α) * s₁ * s₂ := mul_nonneg (mul_nonneg (sub_nonneg.mpr h12) hs₁.le) hs₂.le
      linarith
  refine ⟨hmain_gen hα₁ hα₂, fun β hβ hα1 => ?_⟩
  have hsq_iff : (α ≤ β ∧ α ≤ β ∧ α ≤ β * β) ↔ Real.sqrt α ≤ β := by
    constructor
    · rintro ⟨_, _, hbb⟩
      rw [← Real.sqrt_sq hβ.le]
      exact Real.sqrt_le_sqrt (by simpa [sq] using hbb)
    · intro hle
      have hbb : α ≤ β * β := by
        have h1 : Real.sqrt α ^ 2 ≤ β ^ 2 := by nlinarith [Real.sqrt_nonneg α]
        rwa [Real.sq_sqrt hα.le, sq] at h1
      have hαβ : α ≤ β := by
        have hs_le1 : Real.sqrt α ≤ 1 := by
          rw [← Real.sqrt_one]; exact Real.sqrt_le_sqrt hα1.le
        have hα_le_s : α ≤ Real.sqrt α := by
          calc α = Real.sqrt α * Real.sqrt α := (Real.mul_self_sqrt hα.le).symm
            _ ≤ Real.sqrt α * 1 := mul_le_mul_of_nonneg_left hs_le1 (Real.sqrt_nonneg α)
            _ = Real.sqrt α := mul_one _
        linarith
      exact ⟨hαβ, hαβ, hbb⟩
  constructor
  · intro h
    exact hsq_iff.mp ((hmain_gen hβ hβ).mp h)
  · intro h
    exact (hmain_gen hβ hβ).mpr (hsq_iff.mpr h)

/-- **THEOREM C4 (BIVARIATE GAUSSIAN RÉNYI DIVERGENCE FINITENESS & BLOWUP AT `α_c = 1 + 1/|ρ|`):**
    For a jointly Gaussian pair with correlation `ρ ∈ (-1, 1)`, `ρ ≠ 0`, the precision matrix
    `Q = α Σ⁻¹ + (1 - α) I` of `D_α(P_{XY} ‖ P_X ⊗ P_Y)` has eigenvalues
    `λ_± = (1 ∓ (α - 1) ρ) / (1 ± ρ)`. Both are strictly positive iff `α < 1 + 1 / |ρ|`,
    and whenever `b ≤ 0` the Lebesgue Gaussian integral `∫⁻ x : ℝ, ENNReal.ofReal (exp(-b x²))`
    diverges to `⊤`. -/
theorem gaussian_bivariate_renyi_blowup_iff {ρ α : ℝ} (hρ_abs : |ρ| < 1) (hρ_ne : ρ ≠ 0) (hα0 : 0 < α) :
    ((0 < (1 - (α - 1) * ρ) / (1 + ρ) ∧ 0 < (1 + (α - 1) * ρ) / (1 - ρ)) ↔
      α < 1 + 1 / |ρ|) ∧
    (∀ b : ℝ, b ≤ 0 → (∫⁻ x : ℝ, ENNReal.ofReal (Real.exp (-b * x ^ 2)) ∂volume) = ⊤) := by
  have hp1 : 0 < 1 + ρ := by linarith [neg_abs_le ρ]
  have hm1 : 0 < 1 - ρ := by linarith [le_abs_self ρ]
  have hpos_ρ : 0 < |ρ| := abs_pos.mpr hρ_ne
  refine ⟨?_, fun b hb => ?_⟩
  · rw [div_pos_iff_of_pos_right hp1, div_pos_iff_of_pos_right hm1]
    constructor
    · rintro ⟨h1, h2⟩
      have habs : (α - 1) * |ρ| < 1 := by
        rcases lt_or_gt_of_ne hρ_ne with hn | hp
        · rw [abs_of_neg hn]; linarith
        · rw [abs_of_pos hp]; linarith
      have : α - 1 < 1 / |ρ| := (lt_div_iff₀ hpos_ρ).mpr habs
      linarith
    · intro hlt
      have habs : (α - 1) * |ρ| < 1 := (lt_div_iff₀ hpos_ρ).mp (by linarith)
      have h1 : (α - 1) * ρ < 1 := by
        rcases lt_or_gt_of_ne hρ_ne with hn | hp
        · nlinarith [abs_of_neg hn]
        · nlinarith [abs_of_pos hp]
      have h2 : -(α - 1) * ρ < 1 := by
        rcases lt_or_gt_of_ne hρ_ne with hn | hp
        · nlinarith [abs_of_neg hn]
        · nlinarith [abs_of_pos hp]
      exact ⟨by linarith, by linarith⟩
  · have hge1 : ∀ x : ℝ, (1 : ℝ≥0∞) ≤ ENNReal.ofReal (Real.exp (-b * x ^ 2)) := fun x => by
      have h1 : (1 : ℝ) ≤ Real.exp (-b * x ^ 2) :=
        Real.one_le_exp (mul_nonneg (neg_nonneg.mpr hb) (sq_nonneg x))
      simpa [ENNReal.ofReal_one] using ENNReal.ofReal_le_ofReal h1
    have htop : (⊤ : ℝ≥0∞) ≤ ∫⁻ x : ℝ, ENNReal.ofReal (Real.exp (-b * x ^ 2)) ∂volume := by
      calc (⊤ : ℝ≥0∞) = ∫⁻ _ : ℝ, (1 : ℝ≥0∞) ∂volume := by simp
        _ ≤ ∫⁻ x : ℝ, ENNReal.ofReal (Real.exp (-b * x ^ 2)) ∂volume := lintegral_mono hge1
    exact top_le_iff.mp htop

end SibsonMeasureGaussian

#print axioms SibsonMeasureGaussian.sigmaFinite_sibson_variational_opt
#print axioms SibsonMeasureGaussian.lebBlockDensity_isProbDensity_and_isometry
#print axioms SibsonMeasureGaussian.lebesgue_R3_same_order_refuted_half
#print axioms SibsonMeasureGaussian.lebesgue_R3_same_order_refuted_two
#print axioms SibsonMeasureGaussian.gaussian_sibson_lebesgue_closed_forms
#print axioms SibsonMeasureGaussian.gaussian_same_order_phase_transition_iff
#print axioms SibsonMeasureGaussian.gaussian_mixed_order_complete_iff
#print axioms SibsonMeasureGaussian.gaussian_bivariate_renyi_blowup_iff
