import Mathlib.Analysis.Convex.SpecificFunctions.Pow
import Mathlib.Analysis.SpecialFunctions.Pow.Deriv
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Tactic

/-!
# Complete Resolution of the Chain Rule for Conditional Sibson α-Mutual Information

Formal standalone verification in Lean 4.36.0 resolving the open problem from
Section 6 of Esposito, Gastpar, and Issa (*"Sibson's α-Mutual Information and its
Variational Representations"*, `arXiv:2405.08352`, Section 6):

> Does any conditional Sibson `α`-mutual information definition `I_α^•(X, Y | Z)`
> satisfy the mutual-information-like chain rule
> `I_α(X, (Y, Z)) ≤ I_α(X, Z) + I_α^•(X, Y | Z)`?

## Summary of Machine-Checked Results

1. **Part 1 — General Definitions & Master Dominance Theorem:**
   For arbitrary finite alphabets `(X, Y, Z)` and probability distributions `P : X × Y × Z → ℝ`,
   we define Rényi divergence `renyiDiv`, Sibson `α`-mutual information `sibsonMI`,
   the Markov reference `markovRef P (x, y, z) = P_{X|Z}(x|z) P_{Y|Z}(y|z) P_Z(z)`,
   and all seven single-factor Section 6 conditional Sibson variants (`I^{Y|Z}`, `I^{X|Z}`,
   `I^{Z}`, `I^{Z|X}`, `I^{X}`, `I^{Z|Y}`, `I^{Y}`) plus the two-factor variants
   (`I^{YZ}`, `I^{XZ}`). Using Jensen's inequality on `t ↦ t ^ α`, we prove:
   - Variational lower bounds connecting the closed-form formulas directly to the
     Section 6 divergence minimizations (`condYGivenZ_le_renyiDiv`, `condZ_le_renyiDiv`,
     `sibsonMI_le_renyiDiv`), and
   - The **Master Dominance Theorem**: every Section 6 conditional variant is bounded above
     by the unminimized Markov Rényi divergence `D_α(P_{XYZ} ‖ P_{X|Z} P_{Y|Z} P_Z)` for
     every `α ∈ (0, 1) ∪ (1, ∞)`.

2. **Part 2 — Universal Refutation for Every `α ∈ (0, 1)`:**
   On a single 4-atom `2 × 2 × 2` biased one-time-pad distribution `lawA q`
   (`P(0,0,0) = P(1,0,1) = q/2`, `P(0,1,1) = P(1,1,0) = (1-q)/2`, `q ∈ (0,1) \ {1/2}`),
   a complete-square identity proves
   `I_α(X, (Y, Z)) > I_α(X, Z) + D_α(P ‖ M)`
   for **every** `α ∈ (0, 1)` simultaneously, refuting every Section 6 variant as well as
   `max_z I_α(X, Y | Z = z)` (`refute_all_alpha_lt_one`, `refute_all_variants_alpha_lt_one`,
   `refute_maxCond_alpha_lt_one`).
   Specializing to `α = 1/2`, `q = 9/25` gives pure rational logarithms with exact ratios
   `637^2 / 625^2 > 1` (`D_{1/2}`) and `16513 / 15625 > 1` (`I_{1/2}^{Y|Z}`)
   (`witness_alpha_half`).

3. **Part 3 — Universal Refutation for Every `α ∈ (1, ∞)` & Exact Rational Witnesses:**
   On the 4-atom `2 × 2 × 2` L-shaped Z-relay family `lawB a b c d`:
   - `witness_alpha_two`: `(a, b, c, d) = (8/16, 1/16, 6/16, 1/16)` at `α = 2` gives exact
     rational logs `I_2(X,(Y,Z)) = log(27/20)`, `I_2(X,Z) = log(16/15)`,
     `D_2(P ‖ M) = log(17/14)`, with `27/20 > (16/15)(17/14)` (`567 > 544`).
   - `witness_alpha_three`: `(a, b, c, d) = (12/16, 1/16, 2/16, 1/16)` at `α = 3` gives
     `D_3(P ‖ M) = (1/2) log(5/4)` and `I_3(X,(Y,Z)) > I_3(X,Z) + D_3(P ‖ M)` via exact
     rational cube bounds (`6^3 ≤ 226`, `(32/5)^3 ≥ 252`, `(27/25)^3 ≥ 5/4`, `2500 > 2484`).
   - `refute_all_alpha_gt_one`: for **every** real `α ∈ (1, ∞)`, the 1-parameter family
     `lawB (1/2 - d) (1/4) (1/4) d` satisfies `F_α(0) = 0` and exact derivative
     `F'_α(0) = (2^(α - 1) - 1)^2 / (α - 1) > 0`, yielding an explicit violation of
     `D_α(P ‖ M)` and hence every Section 6 minimization variant for every `α ∈ (1, ∞)`.
   - `witness_maxCond_alpha_two` & `refute_maxCond_all_alpha_gt_one`: on the 4-atom `3 × 2 × 2`
     symmetric sparse relay `lawC d`, even worst-case `max_z I_α(X, Y | Z = z)` fails for
     every `α ∈ (1, ∞)` (at `α = 2, d = 1/8` via `96 > 75`).

4. **Part 4 — Complete Classification at `α = ∞` (Proved Theorems + Binary Dichotomy + Refutations):**
   - `chain_rule_alpha_inf_Y_given_Z` & `chain_rule_alpha_inf_markovDiv`: for all finite
     `(X, Y, Z)` and all `P`, `I_∞(X,(Y,Z)) ≤ I_∞(X,Z) + I_∞^{Y|Z}(X,Y|Z) ≤ I_∞(X,Z) + D_∞(P ‖ M)`.
   - `chain_rule_alpha_inf_binary_X_YZ`, `chain_rule_alpha_inf_binary_X_Z`,
     `chain_rule_alpha_inf_binary_X_Z_given_X`, `chain_rule_alpha_inf_binary_X_Z_given_Y`,
     `chain_rule_alpha_inf_binary_X_Y`: whenever `|X| = 2`, the `α = ∞` chain rule actually
     **holds** for `I_∞^{YZ}`, `I_∞^Z`, `I_∞^{Z|X}`, `I_∞^{Z|Y}`, and `I_∞^Y` for arbitrary
     finite `(Y, Z)`.
   - `refute_alpha_inf_*`: explicit small rational witnesses refute `X|Z`, `X`, `XZ` (at `|X| = 2`,
     `44 > 35`), `Z`, `Z|Y`, `YZ` (at `|X| = 3`, `6 > 5`), `Y` (at `|X| = 3`, `125 > 116`),
     `Z|X` (at `|X| = 3`, `10 > 9`, and `|X| = 4`, `4 > 3`), `diff_XZY` (`9 > 8`), and
     `avg_cond` (at `|X| = 2`, `9 > 8`).

5. **Part 5 — Positive Structural Theorem under `X ⊥ Z` Independence:**
   - `chain_rule_indep_XZ`: whenever `P_{XZ} = P_X P_Z`, `I_α(X, Z) = 0` and
     `I_α(X, (Y, Z)) ≤ I_α(X, Z) + I_α^{Y|Z}(X, Y | Z)` holds for **every**
     `α ∈ (0, 1) ∪ (1, ∞)`.
-/

noncomputable section

open Finset Real

namespace SibsonChainRule

/-! ## Part 1: Finite Joint Distributions, Rényi/Sibson Measures, and Master Dominance -/

/-- A finite probability distribution `P : ι → ℝ`. -/
def IsProb {ι : Type*} [Fintype ι] (P : ι → ℝ) : Prop :=
  (∀ i, 0 ≤ P i) ∧ ∑ i, P i = 1

/-- Marginals of a tripartite joint law `P : X × Y × Z → ℝ`. -/
def margX {X Y Z : Type*} [Fintype Y] [Fintype Z] (P : X × Y × Z → ℝ) (x : X) : ℝ :=
  ∑ y : Y, ∑ z : Z, P (x, y, z)

def margY {X Y Z : Type*} [Fintype X] [Fintype Z] (P : X × Y × Z → ℝ) (y : Y) : ℝ :=
  ∑ x : X, ∑ z : Z, P (x, y, z)

def margZ {X Y Z : Type*} [Fintype X] [Fintype Y] (P : X × Y × Z → ℝ) (z : Z) : ℝ :=
  ∑ x : X, ∑ y : Y, P (x, y, z)

def margXZ {X Y Z : Type*} [Fintype Y] (P : X × Y × Z → ℝ) (xz : X × Z) : ℝ :=
  ∑ y : Y, P (xz.1, y, xz.2)

def margYZ {X Y Z : Type*} [Fintype X] (P : X × Y × Z → ℝ) (yz : Y × Z) : ℝ :=
  ∑ x : X, P (x, yz.1, yz.2)

/-- Markov chain reference distribution `M(x,y,z) = P_{XZ}(x,z) P_{YZ}(y,z) / P_Z(z)` for `X - Z - Y`. -/
def markovRef {X Y Z : Type*} [Fintype X] [Fintype Y] (P : X × Y × Z → ℝ)
    (xyz : X × Y × Z) : ℝ :=
  if margZ P xyz.2.2 = 0 then 0
  else margXZ P (xyz.1, xyz.2.2) * margYZ P (xyz.2.1, xyz.2.2) / margZ P xyz.2.2

/-- First marginal of a bipartite law `P : A × B → ℝ`. -/
def margA {A B : Type*} [Fintype B] (P : A × B → ℝ) (a : A) : ℝ :=
  ∑ b : B, P (a, b)

/-- Rényi divergence `D_α(P ‖ Q)` (van Erven–Harremoës convention: terms with `P i = 0` contribute `0`). -/
def renyiDiv {ι : Type*} [Fintype ι] (α : ℝ) (P Q : ι → ℝ) : ℝ :=
  (1 / (α - 1)) * Real.log (∑ i : ι, if P i = 0 then 0 else (P i) ^ α * (Q i) ^ (1 - α))

/-- Sibson `α`-mutual information `I_α(A, B)` for finite `α ∈ (0, 1) ∪ (1, ∞)`. -/
def sibsonMI {A B : Type*} [Fintype A] [Fintype B] (α : ℝ) (P : A × B → ℝ) : ℝ :=
  (α / (α - 1)) * Real.log
    (∑ b : B, (∑ a : A, if P (a, b) = 0 then 0 else (margA P a) ^ (1 - α) * (P (a, b)) ^ α) ^ (1 / α))

/-- Joint Sibson `α`-MI `I_α(X, (Y, Z))`. -/
def sibsonMI_XYZ {X Y Z : Type*} [Fintype X] [Fintype Y] [Fintype Z]
    (α : ℝ) (P : X × Y × Z → ℝ) : ℝ :=
  sibsonMI α (fun p : X × (Y × Z) => P (p.1, p.2.1, p.2.2))

/-- Marginal Sibson `α`-MI `I_α(X, Z)`. -/
def sibsonMI_XZ {X Y Z : Type*} [Fintype X] [Fintype Y] [Fintype Z]
    (α : ℝ) (P : X × Y × Z → ℝ) : ℝ :=
  sibsonMI α (margXZ P)

/-- Unminimized Markov Rényi divergence `D_α(P_{XYZ} ‖ P_{X|Z} P_{Y|Z} P_Z)` (Section 6, Eq. 1905). -/
def markovDiv {X Y Z : Type*} [Fintype X] [Fintype Y] [Fintype Z]
    (α : ℝ) (P : X × Y × Z → ℝ) : ℝ :=
  renyiDiv α P (markovRef P)

/-- Section 6 Def. 6.1 (Eq. 1941, 1949): `I_α^{Y|Z}(X, Y | Z) = min_{Q_{Y|Z}} D_α(P ‖ P_{X|Z} Q_{Y|Z} P_Z)`. -/
def condYGivenZ {X Y Z : Type*} [Fintype X] [Fintype Y] [Fintype Z]
    (α : ℝ) (P : X × Y × Z → ℝ) : ℝ :=
  (1 / (α - 1)) * Real.log
    (∑ z : Z, (∑ y : Y, (∑ x : X,
      if P (x, y, z) = 0 then 0 else (margXZ P (x, z)) ^ (1 - α) * (P (x, y, z)) ^ α) ^ (1 / α)) ^ α)

/-- Section 6 Eq. 1933: `I_α^{X|Z}(X, Y | Z) = min_{Q_{X|Z}} D_α(P ‖ Q_{X|Z} P_{Y|Z} P_Z)`. -/
def condXGivenZ {X Y Z : Type*} [Fintype X] [Fintype Y] [Fintype Z]
    (α : ℝ) (P : X × Y × Z → ℝ) : ℝ :=
  (1 / (α - 1)) * Real.log
    (∑ z : Z, (∑ x : X, (∑ y : Y,
      if P (x, y, z) = 0 then 0 else (margYZ P (y, z)) ^ (1 - α) * (P (x, y, z)) ^ α) ^ (1 / α)) ^ α)

/-- Section 6 Def. 6.2 (Eq. 1956, 1964): `I_α^{Z}(X, Y | Z) = min_{Q_Z} D_α(P ‖ P_{X|Z} P_{Y|Z} Q_Z)`. -/
def condZ {X Y Z : Type*} [Fintype X] [Fintype Y] [Fintype Z]
    (α : ℝ) (P : X × Y × Z → ℝ) : ℝ :=
  (α / (α - 1)) * Real.log
    (∑ z : Z, (if margZ P z = 0 then 0 else
      (margZ P z) ^ (α - 1) * ∑ x : X, ∑ y : Y,
        if P (x, y, z) = 0 then 0 else (P (x, y, z)) ^ α * (markovRef P (x, y, z)) ^ (1 - α)) ^ (1 / α))

/-- Section 6 line 1909: `I_α^{Z|X}(X, Y | Z) = min_{Q_{Z|X}} D_α(P ‖ P_X Q_{Z|X} P_{Y|Z})`. -/
def condZGivenX {X Y Z : Type*} [Fintype X] [Fintype Y] [Fintype Z]
    (α : ℝ) (P : X × Y × Z → ℝ) : ℝ :=
  (1 / (α - 1)) * Real.log
    (∑ x : X, if margX P x = 0 then 0 else (margX P x) ^ (1 - α) *
      (∑ z : Z, (∑ y : Y, if P (x, y, z) = 0 then 0 else
        (P (x, y, z)) ^ α * (margYZ P (y, z) / margZ P z) ^ (1 - α)) ^ (1 / α)) ^ α)

/-- Section 6 line 1911: `I_α^{X}(X, Y | Z) = min_{Q_X} D_α(P ‖ Q_X P_{Z|X} P_{Y|Z})`. -/
def condX {X Y Z : Type*} [Fintype X] [Fintype Y] [Fintype Z]
    (α : ℝ) (P : X × Y × Z → ℝ) : ℝ :=
  (α / (α - 1)) * Real.log
    (∑ x : X, (if margX P x = 0 then 0 else
      (margX P x) ^ (α - 1) * ∑ y : Y, ∑ z : Z,
        if P (x, y, z) = 0 then 0 else (P (x, y, z)) ^ α * (markovRef P (x, y, z)) ^ (1 - α)) ^ (1 / α))

/-- Section 6 line 1936 (symmetric factorization): `I_α^{Z|Y}(X, Y | Z) = min_{Q_{Z|Y}} D_α(P ‖ P_{X|Z} Q_{Z|Y} P_Y)`. -/
def condZGivenY {X Y Z : Type*} [Fintype X] [Fintype Y] [Fintype Z]
    (α : ℝ) (P : X × Y × Z → ℝ) : ℝ :=
  (1 / (α - 1)) * Real.log
    (∑ y : Y, if margY P y = 0 then 0 else (margY P y) ^ (1 - α) *
      (∑ z : Z, (∑ x : X, if P (x, y, z) = 0 then 0 else
        (P (x, y, z)) ^ α * (margXZ P (x, z) / margZ P z) ^ (1 - α)) ^ (1 / α)) ^ α)

/-- Section 6 line 1936 (symmetric factorization): `I_α^{Y}(X, Y | Z) = min_{Q_Y} D_α(P ‖ P_{X|Z} P_{Z|Y} Q_Y)`. -/
def condY {X Y Z : Type*} [Fintype X] [Fintype Y] [Fintype Z]
    (α : ℝ) (P : X × Y × Z → ℝ) : ℝ :=
  (α / (α - 1)) * Real.log
    (∑ y : Y, (if margY P y = 0 then 0 else
      (margY P y) ^ (α - 1) * ∑ x : X, ∑ z : Z,
        if P (x, y, z) = 0 then 0 else (P (x, y, z)) ^ α * (markovRef P (x, y, z)) ^ (1 - α)) ^ (1 / α))

/-- Two-factor minimization `I_α^{YZ}(X, Y | Z) = min_{Q_{YZ}} D_α(P ‖ P_{X|Z} Q_{YZ})`. -/
def condYZJoint {X Y Z : Type*} [Fintype X] [Fintype Y] [Fintype Z]
    (α : ℝ) (P : X × Y × Z → ℝ) : ℝ :=
  (α / (α - 1)) * Real.log
    (∑ z : Z, if margZ P z = 0 then 0 else
      (margZ P z) ^ ((α - 1) / α) * ∑ y : Y, (∑ x : X,
        if P (x, y, z) = 0 then 0 else (margXZ P (x, z)) ^ (1 - α) * (P (x, y, z)) ^ α) ^ (1 / α))

/-- Conditional Sibson `α`-MI given a fixed event `Z = z`, `I_α(X, Y | Z = z)`. -/
def condAtZ {X Y Z : Type*} [Fintype X] [Fintype Y]
    (α : ℝ) (P : X × Y × Z → ℝ) (z : Z) : ℝ :=
  sibsonMI α (fun xy : X × Y => P (xy.1, xy.2, z) / margZ P z)

/-- Worst-case conditional Sibson `α`-MI `max_{z : P_Z(z) > 0} I_α(X, Y | Z = z)`. -/
def maxCond {X Y Z : Type*} [Fintype X] [Fintype Y] [Fintype Z] [Nonempty Z]
    (α : ℝ) (P : X × Y × Z → ℝ) : ℝ :=
  Finset.univ.sup' Finset.univ_nonempty (fun z => if margZ P z = 0 then 0 else condAtZ α P z)

/-! ### Core Jensen / Hölder Workhorse Lemmas -/

lemma rpow_weighted_le_of_one_lt {ι : Type*} {s : Finset ι} {w a : ι → ℝ} {α : ℝ}
    (hα : 1 < α)
    (hw : ∀ i ∈ s, 0 ≤ w i) (hsum : ∑ i ∈ s, w i = 1)
    (ha : ∀ i ∈ s, 0 ≤ a i) (hsupp : ∀ i ∈ s, 0 < a i → 0 < w i) :
    (∑ i ∈ s, (a i) ^ (1 / α)) ^ α ≤
      ∑ i ∈ s, if a i = 0 then 0 else (w i) ^ (1 - α) * a i := by
  have hα0 : 0 < α := by linarith
  let p : ι → ℝ := fun i => if w i = 0 then 0 else (a i) ^ (1 / α) / w i
  have hp_mem : ∀ i ∈ s, p i ∈ Set.Ici (0 : ℝ) := by
    intro i hi
    simp only [Set.mem_Ici, p]
    split_ifs with hwi
    · exact le_rfl
    · exact div_nonneg (Real.rpow_nonneg (ha i hi) _) (hw i hi)
  have hj := (convexOn_rpow (le_of_lt hα)).map_sum_le hw hsum hp_mem
  have hL : ∑ i ∈ s, w i • p i = ∑ i ∈ s, (a i) ^ (1 / α) := by
    refine Finset.sum_congr rfl fun i hi => ?_
    simp only [smul_eq_mul, p]
    split_ifs with hwi
    · have hai : a i = 0 := by
        by_contra hne
        have hpos : 0 < a i := lt_of_le_of_ne (ha i hi) (Ne.symm hne)
        exact (hsupp i hi hpos).ne' hwi
      rw [hai, Real.zero_rpow (by positivity), mul_zero]
    · exact mul_div_cancel₀ _ hwi
  have hR : ∑ i ∈ s, w i • (p i) ^ α =
      ∑ i ∈ s, if a i = 0 then 0 else (w i) ^ (1 - α) * a i := by
    refine Finset.sum_congr rfl fun i hi => ?_
    simp only [smul_eq_mul, p]
    by_cases hai : a i = 0
    · simp only [hai, ↓reduceIte]
      split_ifs with hwi
      · rw [Real.zero_rpow hα0.ne', mul_zero]
      · rw [Real.zero_rpow (by positivity), zero_div, Real.zero_rpow hα0.ne', mul_zero]
    · have hapos : 0 < a i := lt_of_le_of_ne (ha i hi) (Ne.symm hai)
      have hwpos : 0 < w i := hsupp i hi hapos
      simp only [hai, ↓reduceIte, hwpos.ne']
      rw [Real.div_rpow (Real.rpow_nonneg hapos.le _) hwpos.le,
        ← Real.rpow_mul hapos.le, one_div_mul_cancel hα0.ne', Real.rpow_one]
      have h1 : w i * (a i / (w i) ^ α) = (w i) ^ (1 : ℝ) * (w i) ^ (-α) * a i := by
        rw [Real.rpow_one, Real.rpow_neg hwpos.le]; ring
      rw [h1, ← Real.rpow_add hwpos, sub_eq_add_neg]
  simpa only [hL, hR] using hj

lemma rpow_weighted_ge_of_lt_one {ι : Type*} {s : Finset ι} {w a : ι → ℝ} {α : ℝ}
    (hα0 : 0 < α) (hα1 : α < 1)
    (hw : ∀ i ∈ s, 0 ≤ w i) (hsum : ∑ i ∈ s, w i = 1)
    (ha : ∀ i ∈ s, 0 ≤ a i) (hsupp : ∀ i ∈ s, 0 < a i → 0 < w i) :
    ∑ i ∈ s, (if a i = 0 then 0 else (w i) ^ (1 - α) * a i) ≤
      (∑ i ∈ s, (a i) ^ (1 / α)) ^ α := by
  let p : ι → ℝ := fun i => if w i = 0 then 0 else (a i) ^ (1 / α) / w i
  have hp_mem : ∀ i ∈ s, p i ∈ Set.Ici (0 : ℝ) := by
    intro i hi
    simp only [Set.mem_Ici, p]
    split_ifs with hwi
    · exact le_rfl
    · exact div_nonneg (Real.rpow_nonneg (ha i hi) _) (hw i hi)
  have hj := (Real.concaveOn_rpow hα0.le hα1.le).le_map_sum hw hsum hp_mem
  have hL : ∑ i ∈ s, w i • p i = ∑ i ∈ s, (a i) ^ (1 / α) := by
    refine Finset.sum_congr rfl fun i hi => ?_
    simp only [smul_eq_mul, p]
    split_ifs with hwi
    · have hai : a i = 0 := by
        by_contra hne
        have hpos : 0 < a i := lt_of_le_of_ne (ha i hi) (Ne.symm hne)
        exact (hsupp i hi hpos).ne' hwi
      rw [hai, Real.zero_rpow (by positivity), mul_zero]
    · exact mul_div_cancel₀ _ hwi
  have hR : ∑ i ∈ s, w i • (p i) ^ α =
      ∑ i ∈ s, if a i = 0 then 0 else (w i) ^ (1 - α) * a i := by
    refine Finset.sum_congr rfl fun i hi => ?_
    simp only [smul_eq_mul, p]
    by_cases hai : a i = 0
    · simp only [hai, ↓reduceIte]
      split_ifs with hwi
      · rw [Real.zero_rpow hα0.ne', mul_zero]
      · rw [Real.zero_rpow (by positivity), zero_div, Real.zero_rpow hα0.ne', mul_zero]
    · have hapos : 0 < a i := lt_of_le_of_ne (ha i hi) (Ne.symm hai)
      have hwpos : 0 < w i := hsupp i hi hapos
      simp only [hai, ↓reduceIte, hwpos.ne']
      rw [Real.div_rpow (Real.rpow_nonneg hapos.le _) hwpos.le,
        ← Real.rpow_mul hapos.le, one_div_mul_cancel hα0.ne', Real.rpow_one]
      have h1 : w i * (a i / (w i) ^ α) = (w i) ^ (1 : ℝ) * (w i) ^ (-α) * a i := by
        rw [Real.rpow_one, Real.rpow_neg hwpos.le]; ring
      rw [h1, ← Real.rpow_add hwpos, sub_eq_add_neg]
  simpa only [hL, hR] using hj

/-- General monotone/antitone log-scaling helper for `1 / (α - 1) * log`. -/
lemma ren_scale_le {α u v : ℝ} (hα0 : 0 < α) (hα1 : α ≠ 1) (hu : 0 < u) (hv : 0 < v)
    (h : (1 < α → u ≤ v) ∧ (α < 1 → v ≤ u)) :
    (1 / (α - 1)) * Real.log u ≤ (1 / (α - 1)) * Real.log v := by
  rcases lt_or_gt_of_ne hα1 with hlt | hgt
  · have hneg : 1 / (α - 1) < 0 := div_neg_of_pos_of_neg one_pos (sub_neg.mpr hlt)
    have hlog : Real.log v ≤ Real.log u := Real.log_le_log hv (h.2 hlt)
    nlinarith
  · have hpos : 0 < 1 / (α - 1) := div_pos one_pos (sub_pos.mpr hgt)
    have hlog : Real.log u ≤ Real.log v := Real.log_le_log hu (h.1 hgt)
    nlinarith

/-- Marginals are nonnegative and support-compatible whenever `P` is a probability law. -/
lemma margX_nonneg {X Y Z : Type*} [Fintype Y] [Fintype Z] {P : X × Y × Z → ℝ}
    (hP : ∀ t, 0 ≤ P t) (x : X) : 0 ≤ margX P x :=
  Finset.sum_nonneg fun _ _ => Finset.sum_nonneg fun _ _ => hP _

lemma margY_nonneg {X Y Z : Type*} [Fintype X] [Fintype Z] {P : X × Y × Z → ℝ}
    (hP : ∀ t, 0 ≤ P t) (y : Y) : 0 ≤ margY P y :=
  Finset.sum_nonneg fun _ _ => Finset.sum_nonneg fun _ _ => hP _

lemma margZ_nonneg {X Y Z : Type*} [Fintype X] [Fintype Y] {P : X × Y × Z → ℝ}
    (hP : ∀ t, 0 ≤ P t) (z : Z) : 0 ≤ margZ P z :=
  Finset.sum_nonneg fun _ _ => Finset.sum_nonneg fun _ _ => hP _

lemma margXZ_nonneg {X Y Z : Type*} [Fintype Y] {P : X × Y × Z → ℝ}
    (hP : ∀ t, 0 ≤ P t) (xz : X × Z) : 0 ≤ margXZ P xz :=
  Finset.sum_nonneg fun _ _ => hP _

lemma margYZ_nonneg {X Y Z : Type*} [Fintype X] {P : X × Y × Z → ℝ}
    (hP : ∀ t, 0 ≤ P t) (yz : Y × Z) : 0 ≤ margYZ P yz :=
  Finset.sum_nonneg fun _ _ => hP _

lemma pos_margXZ_of_pos {X Y Z : Type*} [Fintype Y] {P : X × Y × Z → ℝ}
    (hP : ∀ t, 0 ≤ P t) {x : X} {y : Y} {z : Z} (h : 0 < P (x, y, z)) :
    0 < margXZ P (x, z) :=
  lt_of_lt_of_le h (Finset.single_le_sum (f := fun y' => P (x, y', z))
    (fun _ _ => hP _) (Finset.mem_univ y))

lemma pos_margYZ_of_pos {X Y Z : Type*} [Fintype X] {P : X × Y × Z → ℝ}
    (hP : ∀ t, 0 ≤ P t) {x : X} {y : Y} {z : Z} (h : 0 < P (x, y, z)) :
    0 < margYZ P (y, z) :=
  lt_of_lt_of_le h (Finset.single_le_sum (f := fun x' => P (x', y, z))
    (fun _ _ => hP _) (Finset.mem_univ x))

lemma pos_margZ_of_pos {X Y Z : Type*} [Fintype X] [Fintype Y] {P : X × Y × Z → ℝ}
    (hP : ∀ t, 0 ≤ P t) {x : X} {y : Y} {z : Z} (h : 0 < P (x, y, z)) :
    0 < margZ P z := by
  have h1 : P (x, y, z) ≤ ∑ y' : Y, P (x, y', z) :=
    Finset.single_le_sum (f := fun y' => P (x, y', z)) (fun _ _ => hP _) (Finset.mem_univ y)
  have h2 : ∑ y' : Y, P (x, y', z) ≤ margZ P z :=
    Finset.single_le_sum (f := fun x' => ∑ y' : Y, P (x', y', z))
      (fun _ _ => Finset.sum_nonneg fun _ _ => hP _) (Finset.mem_univ x)
  linarith

lemma pos_margX_of_pos {X Y Z : Type*} [Fintype Y] [Fintype Z] {P : X × Y × Z → ℝ}
    (hP : ∀ t, 0 ≤ P t) {x : X} {y : Y} {z : Z} (h : 0 < P (x, y, z)) :
    0 < margX P x := by
  have h1 : P (x, y, z) ≤ ∑ z' : Z, P (x, y, z') :=
    Finset.single_le_sum (f := fun z' => P (x, y, z')) (fun z' _ => hP _) (Finset.mem_univ z)
  have h2 : ∑ z' : Z, P (x, y, z') ≤ margX P x :=
    Finset.single_le_sum (f := fun y' => ∑ z' : Z, P (x, y', z'))
      (fun y' _ => Finset.sum_nonneg fun z' _ => hP _) (Finset.mem_univ y)
  linarith

lemma pos_margY_of_pos {X Y Z : Type*} [Fintype X] [Fintype Z] {P : X × Y × Z → ℝ}
    (hP : ∀ t, 0 ≤ P t) {x : X} {y : Y} {z : Z} (h : 0 < P (x, y, z)) :
    0 < margY P y := by
  have h1 : P (x, y, z) ≤ ∑ z' : Z, P (x, y, z') :=
    Finset.single_le_sum (f := fun z' => P (x, y, z')) (fun z' _ => hP _) (Finset.mem_univ z)
  have h2 : ∑ z' : Z, P (x, y, z') ≤ margY P y :=
    Finset.single_le_sum (f := fun x' => ∑ z' : Z, P (x', y, z'))
      (fun x' _ => Finset.sum_nonneg fun z' _ => hP _) (Finset.mem_univ x)
  linarith

lemma sum_margZ_eq_one {X Y Z : Type*} [Fintype X] [Fintype Y] [Fintype Z]
    {P : X × Y × Z → ℝ} (hP : IsProb P) : ∑ z : Z, margZ P z = 1 := by
  have h := hP.2
  simp_rw [Fintype.sum_prod_type] at h
  simp only [margZ]
  rw [Finset.sum_comm]
  calc ∑ x : X, ∑ z : Z, ∑ y : Y, P (x, y, z)
      = ∑ x : X, ∑ y : Y, ∑ z : Z, P (x, y, z) :=
        Finset.sum_congr rfl fun x _ => Finset.sum_comm
    _ = 1 := h

lemma sum_margX_eq_one {X Y Z : Type*} [Fintype X] [Fintype Y] [Fintype Z]
    {P : X × Y × Z → ℝ} (hP : IsProb P) : ∑ x : X, margX P x = 1 := by
  have h := hP.2
  simp_rw [Fintype.sum_prod_type] at h
  exact h

lemma sum_margY_eq_one {X Y Z : Type*} [Fintype X] [Fintype Y] [Fintype Z]
    {P : X × Y × Z → ℝ} (hP : IsProb P) : ∑ y : Y, margY P y = 1 := by
  have h := hP.2
  simp_rw [Fintype.sum_prod_type] at h
  simp only [margY]
  rw [Finset.sum_comm]
  exact h

lemma sum_margYZ_eq_margZ {X Y Z : Type*} [Fintype X] [Fintype Y] (P : X × Y × Z → ℝ) (z : Z) :
    ∑ y : Y, margYZ P (y, z) = margZ P z := by
  simp only [margYZ, margZ]
  exact Finset.sum_comm

lemma sum_margXZ_eq_margZ {X Y Z : Type*} [Fintype X] [Fintype Y] (P : X × Y × Z → ℝ) (z : Z) :
    ∑ x : X, margXZ P (x, z) = margZ P z := by
  simp only [margXZ, margZ]

lemma sum_margXZ_eq_margX {X Y Z : Type*} [Fintype Y] [Fintype Z] (P : X × Y × Z → ℝ) (x : X) :
    ∑ z : Z, margXZ P (x, z) = margX P x := by
  simp only [margXZ, margX]
  exact Finset.sum_comm

lemma sum_margYZ_eq_margY {X Y Z : Type*} [Fintype X] [Fintype Z] (P : X × Y × Z → ℝ) (y : Y) :
    ∑ z : Z, margYZ P (y, z) = margY P y := by
  simp only [margYZ, margY]
  exact Finset.sum_comm

lemma exists_pos_of_isProb {ι : Type*} [Fintype ι] {P : ι → ℝ} (hP : IsProb P) :
    ∃ i, 0 < P i := by
  by_contra h
  push Not at h
  have hz : ∀ i, P i = 0 := fun i => le_antisymm (h i) (hP.1 i)
  have hsum : ∑ i : ι, P i = 0 := Finset.sum_eq_zero fun i _ => hz i
  linarith [hP.2]

lemma markovRef_pos_of_pos {X Y Z : Type*} [Fintype X] [Fintype Y] {P : X × Y × Z → ℝ}
    (hP : ∀ t, 0 ≤ P t) {x : X} {y : Y} {z : Z} (h : 0 < P (x, y, z)) :
    0 < markovRef P (x, y, z) := by
  have hz := pos_margZ_of_pos hP h
  have hxz := pos_margXZ_of_pos hP h
  have hyz := pos_margYZ_of_pos hP h
  simp only [markovRef, hz.ne', ↓reduceIte]
  positivity

lemma markovDiv_sum_pos {X Y Z : Type*} [Fintype X] [Fintype Y] [Fintype Z]
    {P : X × Y × Z → ℝ} (hP : IsProb P) (α : ℝ) :
    0 < ∑ t : X × Y × Z, if P t = 0 then 0 else (P t) ^ α * (markovRef P t) ^ (1 - α) := by
  obtain ⟨⟨x, y, z⟩, hpos⟩ := exists_pos_of_isProb hP
  have hterm : 0 < (P (x, y, z)) ^ α * (markovRef P (x, y, z)) ^ (1 - α) :=
    mul_pos (Real.rpow_pos_of_pos hpos _) (Real.rpow_pos_of_pos (markovRef_pos_of_pos hP.1 hpos) _)
  refine lt_of_lt_of_le ?_ (Finset.single_le_sum
    (f := fun t => if P t = 0 then 0 else (P t) ^ α * (markovRef P t) ^ (1 - α))
    (fun t _ => ?_) (Finset.mem_univ (x, y, z)))
  · simpa [hpos.ne'] using hterm
  · split_ifs with ht
    · exact le_rfl
    · have htpos : 0 < P t := lt_of_le_of_ne (hP.1 t) (Ne.symm ht)
      exact mul_nonneg (Real.rpow_nonneg htpos.le _)
        (Real.rpow_nonneg (markovRef_pos_of_pos hP.1 htpos).le _)

/-! ### Variational Equivalence & Master Dominance Theorems -/

/-- Variational lower bound for `I_α^{Y|Z}`: for every conditional law `Q_{Y|Z}` dominating `P`,
    the closed form `condYGivenZ α P` is `≤ D_α(P ‖ P_{X|Z} Q_{Y|Z} P_Z)`. -/
theorem condYGivenZ_le_renyiDiv {X Y Z : Type*} [Fintype X] [Fintype Y] [Fintype Z]
    {P : X × Y × Z → ℝ} (hP : IsProb P) {α : ℝ} (hα0 : 0 < α) (hα1 : α ≠ 1)
    (Q_YgZ : Y → Z → ℝ)
    (hQnn : ∀ y z, 0 ≤ Q_YgZ y z) (hQsum : ∀ z, ∑ y : Y, Q_YgZ y z = 1)
    (hQsupp : ∀ x y z, 0 < P (x, y, z) → 0 < Q_YgZ y z) :
    condYGivenZ α P ≤
      renyiDiv α P (fun t => margXZ P (t.1, t.2.2) * Q_YgZ t.2.1 t.2.2) := by
  unfold condYGivenZ renyiDiv
  -- Rewrite the RHS sum by grouping over (z, y, x)
  let A : Y → Z → ℝ := fun y z =>
    ∑ x : X, if P (x, y, z) = 0 then 0 else (margXZ P (x, z)) ^ (1 - α) * (P (x, y, z)) ^ α
  have hA_nn : ∀ y z, 0 ≤ A y z := fun y z => Finset.sum_nonneg fun x _ => by
    split_ifs with h
    · exact le_rfl
    · have hp : 0 < P (x, y, z) := lt_of_le_of_ne (hP.1 _) (Ne.symm h)
      exact mul_nonneg (Real.rpow_nonneg (pos_margXZ_of_pos hP.1 hp).le _)
        (Real.rpow_nonneg hp.le _)
  have hA_supp : ∀ z y, 0 < A y z → 0 < Q_YgZ y z := by
    intro z y hAy
    by_contra hq
    have hq0 : Q_YgZ y z = 0 := le_antisymm (not_lt.mp hq) (hQnn y z)
    have hAz : A y z = 0 := Finset.sum_eq_zero fun x _ => by
      split_ifs with hp
      · rfl
      · exfalso
        have hppos : 0 < P (x, y, z) := lt_of_le_of_ne (hP.1 _) (Ne.symm hp)
        exact hq0.not_gt (hQsupp x y z hppos)
    linarith
  have hRHS_eq :
      (∑ t : X × Y × Z, if P t = 0 then 0 else
        (P t) ^ α * (margXZ P (t.1, t.2.2) * Q_YgZ t.2.1 t.2.2) ^ (1 - α)) =
      ∑ z : Z, ∑ y : Y, if A y z = 0 then 0 else (Q_YgZ y z) ^ (1 - α) * A y z := by
    simp_rw [Fintype.sum_prod_type]
    calc ∑ x : X, ∑ y : Y, ∑ z : Z,
          (if P (x, y, z) = 0 then 0 else
            (P (x, y, z)) ^ α * (margXZ P (x, z) * Q_YgZ y z) ^ (1 - α))
        = ∑ x : X, ∑ z : Z, ∑ y : Y,
          (if P (x, y, z) = 0 then 0 else
            (P (x, y, z)) ^ α * (margXZ P (x, z) * Q_YgZ y z) ^ (1 - α)) :=
          Finset.sum_congr rfl fun _ _ => Finset.sum_comm
      _ = ∑ z : Z, ∑ x : X, ∑ y : Y,
          (if P (x, y, z) = 0 then 0 else
            (P (x, y, z)) ^ α * (margXZ P (x, z) * Q_YgZ y z) ^ (1 - α)) :=
          Finset.sum_comm
      _ = ∑ z : Z, ∑ y : Y, ∑ x : X,
          (if P (x, y, z) = 0 then 0 else
            (P (x, y, z)) ^ α * (margXZ P (x, z) * Q_YgZ y z) ^ (1 - α)) :=
          Finset.sum_congr rfl fun _ _ => Finset.sum_comm
      _ = ∑ z : Z, ∑ y : Y, if A y z = 0 then 0 else (Q_YgZ y z) ^ (1 - α) * A y z := by
          refine Finset.sum_congr rfl fun z _ => Finset.sum_congr rfl fun y _ => ?_
          by_cases hAy : A y z = 0
          · simp only [hAy, ↓reduceIte]
            refine Finset.sum_eq_zero fun x _ => ?_
            split_ifs with hp
            · rfl
            · exfalso
              have hppos : 0 < P (x, y, z) := lt_of_le_of_ne (hP.1 _) (Ne.symm hp)
              have hpos_t : 0 < (margXZ P (x, z)) ^ (1 - α) * (P (x, y, z)) ^ α :=
                mul_pos (Real.rpow_pos_of_pos (pos_margXZ_of_pos hP.1 hppos) _)
                  (Real.rpow_pos_of_pos hppos _)
              have hle := Finset.single_le_sum
                (f := fun x' => if P (x', y, z) = 0 then 0 else
                  (margXZ P (x', z)) ^ (1 - α) * (P (x', y, z)) ^ α)
                (fun x' _ => by
                  split_ifs with h'
                  · exact le_rfl
                  · have h'p : 0 < P (x', y, z) := lt_of_le_of_ne (hP.1 _) (Ne.symm h')
                    exact mul_nonneg (Real.rpow_nonneg (pos_margXZ_of_pos hP.1 h'p).le _)
                      (Real.rpow_nonneg h'p.le _))
                (Finset.mem_univ x)
              simp only [hp, ↓reduceIte] at hle
              change _ ≤ A y z at hle
              linarith
          · simp only [hAy, ↓reduceIte, A, Finset.mul_sum]
            refine Finset.sum_congr rfl fun x _ => ?_
            split_ifs with hp
            · rw [mul_zero]
            · have hppos : 0 < P (x, y, z) := lt_of_le_of_ne (hP.1 _) (Ne.symm hp)
              rw [Real.mul_rpow (pos_margXZ_of_pos hP.1 hppos).le
                (hQsupp x y z hppos).le]
              ring
  rw [hRHS_eq]
  have hLHS_pos : 0 < ∑ z : Z, (∑ y : Y, (A y z) ^ (1 / α)) ^ α := by
    obtain ⟨⟨x, y, z⟩, hp⟩ := exists_pos_of_isProb hP
    have hAy_pos : 0 < A y z := by
      have h1 : 0 < (margXZ P (x, z)) ^ (1 - α) * (P (x, y, z)) ^ α :=
        mul_pos (Real.rpow_pos_of_pos (pos_margXZ_of_pos hP.1 hp) _) (Real.rpow_pos_of_pos hp _)
      refine lt_of_lt_of_le ?_ (Finset.single_le_sum
        (f := fun x' => if P (x', y, z) = 0 then 0 else
          (margXZ P (x', z)) ^ (1 - α) * (P (x', y, z)) ^ α)
        (fun x' _ => by
          split_ifs with h'
          · exact le_rfl
          · have h'p : 0 < P (x', y, z) := lt_of_le_of_ne (hP.1 _) (Ne.symm h')
            exact mul_nonneg (Real.rpow_nonneg (pos_margXZ_of_pos hP.1 h'p).le _)
              (Real.rpow_nonneg h'p.le _))
        (Finset.mem_univ x))
      simpa [hp.ne'] using h1
    have hSy_pos : 0 < ∑ y' : Y, (A y' z) ^ (1 / α) :=
      lt_of_lt_of_le (Real.rpow_pos_of_pos hAy_pos _)
        (Finset.single_le_sum (f := fun y' => (A y' z) ^ (1 / α))
          (fun y' _ => Real.rpow_nonneg (hA_nn y' z) _) (Finset.mem_univ y))
    exact lt_of_lt_of_le (Real.rpow_pos_of_pos hSy_pos _)
      (Finset.single_le_sum (f := fun z' => (∑ y' : Y, (A y' z') ^ (1 / α)) ^ α)
        (fun z' _ => Real.rpow_nonneg (Finset.sum_nonneg fun y' _ => Real.rpow_nonneg (hA_nn y' z') _) _)
        (Finset.mem_univ z))
  have hRHS_pos : 0 < ∑ z : Z, ∑ y : Y, if A y z = 0 then 0 else (Q_YgZ y z) ^ (1 - α) * A y z := by
    rw [← hRHS_eq]
    obtain ⟨⟨x, y, z⟩, hp⟩ := exists_pos_of_isProb hP
    refine lt_of_lt_of_le ?_ (Finset.single_le_sum
      (f := fun t => if P t = 0 then 0 else
        (P t) ^ α * (margXZ P (t.1, t.2.2) * Q_YgZ t.2.1 t.2.2) ^ (1 - α))
      (fun t _ => by
        split_ifs with ht
        · exact le_rfl
        · have htp : 0 < P t := lt_of_le_of_ne (hP.1 t) (Ne.symm ht)
          exact mul_nonneg (Real.rpow_nonneg htp.le _)
            (Real.rpow_nonneg (mul_pos (pos_margXZ_of_pos hP.1 htp) (hQsupp _ _ _ htp)).le _))
      (Finset.mem_univ (x, y, z)))
    simp only [hp.ne', ↓reduceIte]
    exact mul_pos (Real.rpow_pos_of_pos hp _)
      (Real.rpow_pos_of_pos (mul_pos (pos_margXZ_of_pos hP.1 hp) (hQsupp x y z hp)) _)
  refine ren_scale_le hα0 hα1 hLHS_pos hRHS_pos ⟨?_, ?_⟩
  · intro hgt
    exact Finset.sum_le_sum fun z _ =>
      rpow_weighted_le_of_one_lt hgt (fun y _ => hQnn y z) (hQsum z)
        (fun y _ => hA_nn y z) (fun y _ => hA_supp z y)
  · intro hlt
    exact Finset.sum_le_sum fun z _ =>
      rpow_weighted_ge_of_lt_one hα0 hlt (fun y _ => hQnn y z) (hQsum z)
        (fun y _ => hA_nn y z) (fun y _ => hA_supp z y)

/-- **Master Dominance (Variant 1: `I_α^{Y|Z}`):** `I_α^{Y|Z}(X,Y|Z) ≤ D_α(P_{XYZ} ‖ M_{XYZ})`. -/
theorem condYGivenZ_le_markovDiv {X Y Z : Type*} [Fintype X] [Fintype Y] [Fintype Z] [Nonempty Y]
    {P : X × Y × Z → ℝ} (hP : IsProb P) {α : ℝ} (hα0 : 0 < α) (hα1 : α ≠ 1) :
    condYGivenZ α P ≤ markovDiv α P := by
  classical
  let y0 : Y := Classical.arbitrary Y
  let Q : Y → Z → ℝ := fun y z =>
    if margZ P z = 0 then (if y = y0 then 1 else 0) else margYZ P (y, z) / margZ P z
  have hQnn : ∀ y z, 0 ≤ Q y z := fun y z => by
    simp only [Q]
    split_ifs
    · exact zero_le_one
    · exact le_rfl
    · exact div_nonneg (margYZ_nonneg hP.1 _) (margZ_nonneg hP.1 _)
  have hQsum : ∀ z, ∑ y : Y, Q y z = 1 := fun z => by
    simp only [Q]
    split_ifs with hz
    · simp
    · rw [← Finset.sum_div, sum_margYZ_eq_margZ, div_self hz]
  have hQsupp : ∀ x y z, 0 < P (x, y, z) → 0 < Q y z := fun x y z hp => by
    have hz := pos_margZ_of_pos hP.1 hp
    have hyz := pos_margYZ_of_pos hP.1 hp
    simp only [Q, hz.ne', ↓reduceIte]
    exact div_pos hyz hz
  have hle := condYGivenZ_le_renyiDiv hP hα0 hα1 Q hQnn hQsum hQsupp
  have heq : renyiDiv α P (fun t => margXZ P (t.1, t.2.2) * Q t.2.1 t.2.2) = markovDiv α P := by
    unfold renyiDiv markovDiv
    congr 2
    refine Finset.sum_congr rfl fun t _ => ?_
    split_ifs with hp
    · rfl
    · have htp : 0 < P t := lt_of_le_of_ne (hP.1 t) (Ne.symm hp)
      have hz := pos_margZ_of_pos hP.1 htp
      simp only [Q, markovRef, hz.ne', ↓reduceIte]
      rw [mul_div_assoc]
  rwa [heq] at hle

/-- **Master Dominance (Variant 2: `I_α^{X|Z}`):** `I_α^{X|Z}(X,Y|Z) ≤ D_α(P_{XYZ} ‖ M_{XYZ})`. -/
theorem condXGivenZ_le_markovDiv {X Y Z : Type*} [Fintype X] [Fintype Y] [Fintype Z] [Nonempty X]
    {P : X × Y × Z → ℝ} (hP : IsProb P) {α : ℝ} (hα0 : 0 < α) (hα1 : α ≠ 1) :
    condXGivenZ α P ≤ markovDiv α P := by
  -- Swap X and Y and apply condYGivenZ_le_markovDiv!
  let Pswap : Y × X × Z → ℝ := fun t => P (t.2.1, t.1, t.2.2)
  have hPswap : IsProb Pswap := by
    refine ⟨fun t => hP.1 _, ?_⟩
    have h := hP.2
    simp_rw [Fintype.sum_prod_type] at h ⊢
    rw [Finset.sum_comm]
    exact h
  have hle := condYGivenZ_le_markovDiv hPswap hα0 hα1
  have h1 : condYGivenZ α Pswap = condXGivenZ α P := rfl
  have h2 : markovDiv α Pswap = markovDiv α P := by
    unfold markovDiv renyiDiv
    congr 2
    simp_rw [Fintype.sum_prod_type]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun x _ => Finset.sum_congr rfl fun y _ =>
      Finset.sum_congr rfl fun z _ => by
        have hmz : margZ Pswap z = margZ P z := by
          simp only [margZ, Pswap]; exact Finset.sum_comm
        have hmx : margXZ Pswap (y, z) = margYZ P (y, z) := rfl
        have hmy : margYZ Pswap (x, z) = margXZ P (x, z) := rfl
        simp only [Pswap, markovRef, hmz, hmx, hmy, mul_comm]
  rwa [h1, h2] at hle

/-- **Master Dominance (Variant 3: `I_α^{Z}`):** `I_α^{Z}(X,Y|Z) ≤ D_α(P_{XYZ} ‖ M_{XYZ})`. -/
theorem condZ_le_markovDiv {X Y Z : Type*} [Fintype X] [Fintype Y] [Fintype Z]
    {P : X × Y × Z → ℝ} (hP : IsProb P) {α : ℝ} (hα0 : 0 < α) (hα1 : α ≠ 1) :
    condZ α P ≤ markovDiv α P := by
  unfold condZ markovDiv renyiDiv
  let a : Z → ℝ := fun z =>
    if margZ P z = 0 then 0 else
      (margZ P z) ^ (α - 1) * ∑ x : X, ∑ y : Y,
        if P (x, y, z) = 0 then 0 else (P (x, y, z)) ^ α * (markovRef P (x, y, z)) ^ (1 - α)
  have ha_nn : ∀ z, 0 ≤ a z := fun z => by
    simp only [a]
    split_ifs with hz
    · exact le_rfl
    · refine mul_nonneg (Real.rpow_nonneg (margZ_nonneg hP.1 z) _) (Finset.sum_nonneg fun x _ =>
        Finset.sum_nonneg fun y _ => ?_)
      split_ifs with hp
      · exact le_rfl
      · have htp : 0 < P (x, y, z) := lt_of_le_of_ne (hP.1 _) (Ne.symm hp)
        exact mul_nonneg (Real.rpow_nonneg htp.le _)
          (Real.rpow_nonneg (markovRef_pos_of_pos hP.1 htp).le _)
  have ha_supp : ∀ z, 0 < a z → 0 < margZ P z := fun z haz => by
    by_contra h
    have hz0 : margZ P z = 0 := le_antisymm (not_lt.mp h) (margZ_nonneg hP.1 z)
    simp only [a, hz0, ↓reduceIte] at haz
    exact lt_irrefl 0 haz
  have hS_pos : 0 < ∑ z : Z, (a z) ^ (1 / α) := by
    obtain ⟨⟨x, y, z⟩, hp⟩ := exists_pos_of_isProb hP
    have hz := pos_margZ_of_pos hP.1 hp
    have hinner : 0 < ∑ x' : X, ∑ y' : Y,
        if P (x', y', z) = 0 then 0 else (P (x', y', z)) ^ α * (markovRef P (x', y', z)) ^ (1 - α) := by
      have hterm : 0 < (P (x, y, z)) ^ α * (markovRef P (x, y, z)) ^ (1 - α) :=
        mul_pos (Real.rpow_pos_of_pos hp _) (Real.rpow_pos_of_pos (markovRef_pos_of_pos hP.1 hp) _)
      have h1 : (P (x, y, z)) ^ α * (markovRef P (x, y, z)) ^ (1 - α) ≤
          ∑ y' : Y, if P (x, y', z) = 0 then 0 else
            (P (x, y', z)) ^ α * (markovRef P (x, y', z)) ^ (1 - α) := by
        simpa [hp.ne'] using Finset.single_le_sum
          (f := fun y' => if P (x, y', z) = 0 then 0 else
            (P (x, y', z)) ^ α * (markovRef P (x, y', z)) ^ (1 - α))
          (fun y' _ => by
            split_ifs with h'
            · exact le_rfl
            · have h'p : 0 < P (x, y', z) := lt_of_le_of_ne (hP.1 _) (Ne.symm h')
              exact mul_nonneg (Real.rpow_nonneg h'p.le _)
                (Real.rpow_nonneg (markovRef_pos_of_pos hP.1 h'p).le _))
          (Finset.mem_univ y)
      have h2 := Finset.single_le_sum
        (f := fun x' => ∑ y' : Y, if P (x', y', z) = 0 then 0 else
          (P (x', y', z)) ^ α * (markovRef P (x', y', z)) ^ (1 - α))
        (fun x' _ => Finset.sum_nonneg fun y' _ => by
          split_ifs with h'
          · exact le_rfl
          · have h'p : 0 < P (x', y', z) := lt_of_le_of_ne (hP.1 _) (Ne.symm h')
            exact mul_nonneg (Real.rpow_nonneg h'p.le _)
              (Real.rpow_nonneg (markovRef_pos_of_pos hP.1 h'p).le _))
        (Finset.mem_univ x)
      linarith
    have haz : 0 < a z := by
      simp only [a, hz.ne', ↓reduceIte]
      exact mul_pos (Real.rpow_pos_of_pos hz _) hinner
    exact lt_of_lt_of_le (Real.rpow_pos_of_pos haz _)
      (Finset.single_le_sum (f := fun z' => (a z') ^ (1 / α))
        (fun z' _ => Real.rpow_nonneg (ha_nn z') _) (Finset.mem_univ z))
  -- Rewrite (α/(α-1)) * log S = (1/(α-1)) * log (S ^ α)
  have hLHS_rw : (α / (α - 1)) * Real.log (∑ z : Z, (a z) ^ (1 / α)) =
      (1 / (α - 1)) * Real.log ((∑ z : Z, (a z) ^ (1 / α)) ^ α) := by
    rw [Real.log_rpow hS_pos]; ring
  have hRHS_rw :
      (∑ z : Z, if a z = 0 then 0 else (margZ P z) ^ (1 - α) * a z) =
      ∑ t : X × Y × Z, if P t = 0 then 0 else (P t) ^ α * (markovRef P t) ^ (1 - α) := by
    simp_rw [Fintype.sum_prod_type]
    have hcomm :
        (∑ x : X, ∑ y : Y, ∑ z : Z, if P (x, y, z) = 0 then 0 else
          (P (x, y, z)) ^ α * (markovRef P (x, y, z)) ^ (1 - α)) =
        ∑ z : Z, ∑ x : X, ∑ y : Y, if P (x, y, z) = 0 then 0 else
          (P (x, y, z)) ^ α * (markovRef P (x, y, z)) ^ (1 - α) := by
      calc ∑ x : X, ∑ y : Y, ∑ z : Z, _
          = ∑ x : X, ∑ z : Z, ∑ y : Y, _ := Finset.sum_congr rfl fun _ _ => Finset.sum_comm
        _ = ∑ z : Z, ∑ x : X, ∑ y : Y, _ := Finset.sum_comm
    rw [hcomm]
    refine Finset.sum_congr rfl fun z _ => ?_
    by_cases hz : margZ P z = 0
    · simp only [a, hz, ↓reduceIte]
      symm
      refine Finset.sum_eq_zero fun x _ => Finset.sum_eq_zero fun y _ => ?_
      split_ifs with hp
      · rfl
      · exfalso
        exact (pos_margZ_of_pos hP.1 (lt_of_le_of_ne (hP.1 _) (Ne.symm hp))).ne' hz
    · have hzpos : 0 < margZ P z := lt_of_le_of_ne (margZ_nonneg hP.1 z) (Ne.symm hz)
      by_cases haz : a z = 0
      · simp only [haz, ↓reduceIte]
        simp only [a, hz, ↓reduceIte] at haz
        rcases mul_eq_zero.mp haz with h1 | h2
        · exfalso; exact (Real.rpow_pos_of_pos hzpos _).ne' h1
        · exact h2.symm
      · simp only [haz, ↓reduceIte]
        simp only [a, hz, ↓reduceIte]
        rw [← mul_assoc, ← Real.rpow_add hzpos, show (1 - α) + (α - 1) = 0 by ring,
          Real.rpow_zero, one_mul]
  rw [hLHS_rw, ← hRHS_rw]
  have hRHS_pos : 0 < ∑ z : Z, if a z = 0 then 0 else (margZ P z) ^ (1 - α) * a z := by
    rw [hRHS_rw]; exact markovDiv_sum_pos hP α
  refine ren_scale_le hα0 hα1 (Real.rpow_pos_of_pos hS_pos _) hRHS_pos ⟨?_, ?_⟩
  · intro hgt
    exact rpow_weighted_le_of_one_lt hgt (fun z _ => margZ_nonneg hP.1 z) (sum_margZ_eq_one hP)
      (fun z _ => ha_nn z) (fun z _ => ha_supp z)
  · intro hlt
    exact rpow_weighted_ge_of_lt_one hα0 hlt (fun z _ => margZ_nonneg hP.1 z) (sum_margZ_eq_one hP)
      (fun z _ => ha_nn z) (fun z _ => ha_supp z)

/-- **Master Dominance (Variant 4: `I_α^{Z|X}`):** `I_α^{Z|X}(X,Y|Z) ≤ D_α(P_{XYZ} ‖ M_{XYZ})`. -/
theorem condZGivenX_le_markovDiv {X Y Z : Type*} [Fintype X] [Fintype Y] [Fintype Z] [Nonempty Z]
    {P : X × Y × Z → ℝ} (hP : IsProb P) {α : ℝ} (hα0 : 0 < α) (hα1 : α ≠ 1) :
    condZGivenX α P ≤ markovDiv α P := by
  classical
  unfold condZGivenX markovDiv renyiDiv
  let B : X → Z → ℝ := fun x z =>
    ∑ y : Y, if P (x, y, z) = 0 then 0 else
      (P (x, y, z)) ^ α * (margYZ P (y, z) / margZ P z) ^ (1 - α)
  have hB_nn : ∀ x z, 0 ≤ B x z := fun x z => Finset.sum_nonneg fun y _ => by
    split_ifs with hp
    · exact le_rfl
    · have htp : 0 < P (x, y, z) := lt_of_le_of_ne (hP.1 _) (Ne.symm hp)
      exact mul_nonneg (Real.rpow_nonneg htp.le _)
        (Real.rpow_nonneg (div_pos (pos_margYZ_of_pos hP.1 htp) (pos_margZ_of_pos hP.1 htp)).le _)
  have hB_supp : ∀ x z, 0 < B x z → 0 < margXZ P (x, z) := by
    intro x z hBpos
    by_contra h
    have hxz0 : margXZ P (x, z) = 0 := le_antisymm (not_lt.mp h) (margXZ_nonneg hP.1 _)
    have hB0 : B x z = 0 := Finset.sum_eq_zero fun y _ => by
      split_ifs with hp
      · rfl
      · exfalso; exact hxz0.not_gt (pos_margXZ_of_pos hP.1 (lt_of_le_of_ne (hP.1 _) (Ne.symm hp)))
    linarith
  have hRHS_eq :
      (∑ t : X × Y × Z, if P t = 0 then 0 else (P t) ^ α * (markovRef P t) ^ (1 - α)) =
      ∑ x : X, if margX P x = 0 then 0 else (margX P x) ^ (1 - α) *
        ∑ z : Z, if B x z = 0 then 0 else (margXZ P (x, z) / margX P x) ^ (1 - α) * B x z := by
    simp_rw [Fintype.sum_prod_type]
    refine Finset.sum_congr rfl fun x _ => ?_
    by_cases hx : margX P x = 0
    · simp only [hx, ↓reduceIte]
      refine Finset.sum_eq_zero fun y _ => Finset.sum_eq_zero fun z _ => ?_
      split_ifs with hp
      · rfl
      · exfalso; exact (pos_margX_of_pos hP.1 (lt_of_le_of_ne (hP.1 _) (Ne.symm hp))).ne' hx
    · have hxpos : 0 < margX P x := lt_of_le_of_ne (margX_nonneg hP.1 x) (Ne.symm hx)
      simp only [hx, ↓reduceIte, Finset.mul_sum]
      rw [Finset.sum_comm]
      refine Finset.sum_congr rfl fun z _ => ?_
      by_cases hBz : B x z = 0
      · simp only [hBz, ↓reduceIte, mul_zero]
        refine Finset.sum_eq_zero fun y _ => ?_
        split_ifs with hp
        · rfl
        · exfalso
          have htp : 0 < P (x, y, z) := lt_of_le_of_ne (hP.1 _) (Ne.symm hp)
          have hpos_t : 0 < (P (x, y, z)) ^ α * (margYZ P (y, z) / margZ P z) ^ (1 - α) :=
            mul_pos (Real.rpow_pos_of_pos htp _)
              (Real.rpow_pos_of_pos (div_pos (pos_margYZ_of_pos hP.1 htp) (pos_margZ_of_pos hP.1 htp)) _)
          have hle := Finset.single_le_sum
            (f := fun y' => if P (x, y', z) = 0 then 0 else
              (P (x, y', z)) ^ α * (margYZ P (y', z) / margZ P z) ^ (1 - α))
            (fun y' _ => by
              split_ifs with h'
              · exact le_rfl
              · have h'p : 0 < P (x, y', z) := lt_of_le_of_ne (hP.1 _) (Ne.symm h')
                exact mul_nonneg (Real.rpow_nonneg h'p.le _)
                  (Real.rpow_nonneg (div_pos (pos_margYZ_of_pos hP.1 h'p) (pos_margZ_of_pos hP.1 h'p)).le _))
            (Finset.mem_univ y)
          simp only [hp, ↓reduceIte] at hle
          change _ ≤ B x z at hle
          linarith
      · have hxzpos : 0 < margXZ P (x, z) := hB_supp x z (lt_of_le_of_ne (hB_nn x z) (Ne.symm hBz))
        simp only [hBz, ↓reduceIte, B]
        rw [Real.div_rpow hxzpos.le hxpos.le,
          show (margX P x) ^ (1 - α) * ((margXZ P (x, z)) ^ (1 - α) / (margX P x) ^ (1 - α) *
            ∑ y : Y, _) = (margXZ P (x, z)) ^ (1 - α) * ∑ y : Y, _ by
              field_simp [(Real.rpow_pos_of_pos hxpos _).ne'],
          Finset.mul_sum]
        refine Finset.sum_congr rfl fun y _ => ?_
        split_ifs with hp
        · rw [mul_zero]
        · have htp : 0 < P (x, y, z) := lt_of_le_of_ne (hP.1 _) (Ne.symm hp)
          have hzpos := pos_margZ_of_pos hP.1 htp
          have hyzpos := pos_margYZ_of_pos hP.1 htp
          simp only [markovRef, hzpos.ne', ↓reduceIte]
          rw [mul_div_assoc, Real.mul_rpow hxzpos.le (div_pos hyzpos hzpos).le]
          ring
  have hLHS_pos : 0 < ∑ x : X, if margX P x = 0 then 0 else
      (margX P x) ^ (1 - α) * (∑ z : Z, (B x z) ^ (1 / α)) ^ α := by
    obtain ⟨⟨x, y, z⟩, hp⟩ := exists_pos_of_isProb hP
    have hxpos := pos_margX_of_pos hP.1 hp
    have hBpos : 0 < B x z := by
      have hterm : 0 < (P (x, y, z)) ^ α * (margYZ P (y, z) / margZ P z) ^ (1 - α) :=
        mul_pos (Real.rpow_pos_of_pos hp _)
          (Real.rpow_pos_of_pos (div_pos (pos_margYZ_of_pos hP.1 hp) (pos_margZ_of_pos hP.1 hp)) _)
      refine lt_of_lt_of_le ?_ (Finset.single_le_sum
        (f := fun y' => if P (x, y', z) = 0 then 0 else
          (P (x, y', z)) ^ α * (margYZ P (y', z) / margZ P z) ^ (1 - α))
        (fun y' _ => by
          split_ifs with h'
          · exact le_rfl
          · have h'p : 0 < P (x, y', z) := lt_of_le_of_ne (hP.1 _) (Ne.symm h')
            exact mul_nonneg (Real.rpow_nonneg h'p.le _)
              (Real.rpow_nonneg (div_pos (pos_margYZ_of_pos hP.1 h'p) (pos_margZ_of_pos hP.1 h'p)).le _))
        (Finset.mem_univ y))
      simpa [hp.ne'] using hterm
    have hSz : 0 < ∑ z' : Z, (B x z') ^ (1 / α) :=
      lt_of_lt_of_le (Real.rpow_pos_of_pos hBpos _)
        (Finset.single_le_sum (f := fun z' => (B x z') ^ (1 / α))
          (fun z' _ => Real.rpow_nonneg (hB_nn x z') _) (Finset.mem_univ z))
    refine lt_of_lt_of_le ?_ (Finset.single_le_sum
      (f := fun x' => if margX P x' = 0 then 0 else
        (margX P x') ^ (1 - α) * (∑ z' : Z, (B x' z') ^ (1 / α)) ^ α)
      (fun x' _ => by
        split_ifs with hx'
        · exact le_rfl
        · exact mul_nonneg (Real.rpow_nonneg (margX_nonneg hP.1 x') _)
            (Real.rpow_nonneg (Finset.sum_nonneg fun z' _ => Real.rpow_nonneg (hB_nn x' z') _) _))
      (Finset.mem_univ x))
    simp only [hxpos.ne', ↓reduceIte]
    exact mul_pos (Real.rpow_pos_of_pos hxpos _) (Real.rpow_pos_of_pos hSz _)
  refine ren_scale_le hα0 hα1 hLHS_pos (markovDiv_sum_pos hP α) ⟨?_, ?_⟩
  · intro hgt
    rw [hRHS_eq]
    refine Finset.sum_le_sum fun x _ => ?_
    split_ifs with hx
    · exact le_rfl
    · have hxpos : 0 < margX P x := lt_of_le_of_ne (margX_nonneg hP.1 x) (Ne.symm hx)
      refine mul_le_mul_of_nonneg_left ?_ (Real.rpow_nonneg hxpos.le _)
      exact rpow_weighted_le_of_one_lt hgt
        (fun z _ => div_nonneg (margXZ_nonneg hP.1 _) hxpos.le)
        (by rw [← Finset.sum_div, sum_margXZ_eq_margX, div_self hxpos.ne'])
        (fun z _ => hB_nn x z)
        (fun z _ hBp => div_pos (hB_supp x z hBp) hxpos)
  · intro hlt
    rw [hRHS_eq]
    refine Finset.sum_le_sum fun x _ => ?_
    split_ifs with hx
    · exact le_rfl
    · have hxpos : 0 < margX P x := lt_of_le_of_ne (margX_nonneg hP.1 x) (Ne.symm hx)
      refine mul_le_mul_of_nonneg_left ?_ (Real.rpow_nonneg hxpos.le _)
      exact rpow_weighted_ge_of_lt_one hα0 hlt
        (fun z _ => div_nonneg (margXZ_nonneg hP.1 _) hxpos.le)
        (by rw [← Finset.sum_div, sum_margXZ_eq_margX, div_self hxpos.ne'])
        (fun z _ => hB_nn x z)
        (fun z _ hBp => div_pos (hB_supp x z hBp) hxpos)

/-- **Master Dominance (Variant 5: `I_α^{X}`):** `I_α^{X}(X,Y|Z) ≤ D_α(P_{XYZ} ‖ M_{XYZ})`. -/
theorem condX_le_markovDiv {X Y Z : Type*} [Fintype X] [Fintype Y] [Fintype Z]
    {P : X × Y × Z → ℝ} (hP : IsProb P) {α : ℝ} (hα0 : 0 < α) (hα1 : α ≠ 1) :
    condX α P ≤ markovDiv α P := by
  unfold condX markovDiv renyiDiv
  let a : X → ℝ := fun x =>
    if margX P x = 0 then 0 else
      (margX P x) ^ (α - 1) * ∑ y : Y, ∑ z : Z,
        if P (x, y, z) = 0 then 0 else (P (x, y, z)) ^ α * (markovRef P (x, y, z)) ^ (1 - α)
  have ha_nn : ∀ x, 0 ≤ a x := fun x => by
    simp only [a]
    split_ifs with hx
    · exact le_rfl
    · refine mul_nonneg (Real.rpow_nonneg (margX_nonneg hP.1 x) _)
        (Finset.sum_nonneg fun y _ => Finset.sum_nonneg fun z _ => ?_)
      split_ifs with hp
      · exact le_rfl
      · have htp : 0 < P (x, y, z) := lt_of_le_of_ne (hP.1 _) (Ne.symm hp)
        exact mul_nonneg (Real.rpow_nonneg htp.le _)
          (Real.rpow_nonneg (markovRef_pos_of_pos hP.1 htp).le _)
  have ha_supp : ∀ x, 0 < a x → 0 < margX P x := fun x hax => by
    by_contra h
    have hx0 : margX P x = 0 := le_antisymm (not_lt.mp h) (margX_nonneg hP.1 x)
    simp only [a, hx0, ↓reduceIte] at hax
    exact lt_irrefl 0 hax
  have hS_pos : 0 < ∑ x : X, (a x) ^ (1 / α) := by
    obtain ⟨⟨x, y, z⟩, hp⟩ := exists_pos_of_isProb hP
    have hx := pos_margX_of_pos hP.1 hp
    have hinner : 0 < ∑ y' : Y, ∑ z' : Z,
        if P (x, y', z') = 0 then 0 else (P (x, y', z')) ^ α * (markovRef P (x, y', z')) ^ (1 - α) := by
      have hterm : 0 < (P (x, y, z)) ^ α * (markovRef P (x, y, z)) ^ (1 - α) :=
        mul_pos (Real.rpow_pos_of_pos hp _) (Real.rpow_pos_of_pos (markovRef_pos_of_pos hP.1 hp) _)
      have h1 : (P (x, y, z)) ^ α * (markovRef P (x, y, z)) ^ (1 - α) ≤
          ∑ z' : Z, if P (x, y, z') = 0 then 0 else
            (P (x, y, z')) ^ α * (markovRef P (x, y, z')) ^ (1 - α) := by
        simpa [hp.ne'] using Finset.single_le_sum
          (f := fun z' => if P (x, y, z') = 0 then 0 else
            (P (x, y, z')) ^ α * (markovRef P (x, y, z')) ^ (1 - α))
          (fun z' _ => by
            split_ifs with h'
            · exact le_rfl
            · have h'p : 0 < P (x, y, z') := lt_of_le_of_ne (hP.1 _) (Ne.symm h')
              exact mul_nonneg (Real.rpow_nonneg h'p.le _)
                (Real.rpow_nonneg (markovRef_pos_of_pos hP.1 h'p).le _))
          (Finset.mem_univ z)
      have h2 := Finset.single_le_sum
        (f := fun y' => ∑ z' : Z, if P (x, y', z') = 0 then 0 else
          (P (x, y', z')) ^ α * (markovRef P (x, y', z')) ^ (1 - α))
        (fun y' _ => Finset.sum_nonneg fun z' _ => by
          split_ifs with h'
          · exact le_rfl
          · have h'p : 0 < P (x, y', z') := lt_of_le_of_ne (hP.1 _) (Ne.symm h')
            exact mul_nonneg (Real.rpow_nonneg h'p.le _)
              (Real.rpow_nonneg (markovRef_pos_of_pos hP.1 h'p).le _))
        (Finset.mem_univ y)
      linarith
    have hax : 0 < a x := by
      simp only [a, hx.ne', ↓reduceIte]
      exact mul_pos (Real.rpow_pos_of_pos hx _) hinner
    exact lt_of_lt_of_le (Real.rpow_pos_of_pos hax _)
      (Finset.single_le_sum (f := fun x' => (a x') ^ (1 / α))
        (fun x' _ => Real.rpow_nonneg (ha_nn x') _) (Finset.mem_univ x))
  have hLHS_rw : (α / (α - 1)) * Real.log (∑ x : X, (a x) ^ (1 / α)) =
      (1 / (α - 1)) * Real.log ((∑ x : X, (a x) ^ (1 / α)) ^ α) := by
    rw [Real.log_rpow hS_pos]; ring
  have hRHS_rw :
      (∑ x : X, if a x = 0 then 0 else (margX P x) ^ (1 - α) * a x) =
      ∑ t : X × Y × Z, if P t = 0 then 0 else (P t) ^ α * (markovRef P t) ^ (1 - α) := by
    simp_rw [Fintype.sum_prod_type]
    refine Finset.sum_congr rfl fun x _ => ?_
    by_cases hx : margX P x = 0
    · simp only [a, hx, ↓reduceIte]
      symm
      refine Finset.sum_eq_zero fun y _ => Finset.sum_eq_zero fun z _ => ?_
      split_ifs with hp
      · rfl
      · exfalso; exact (pos_margX_of_pos hP.1 (lt_of_le_of_ne (hP.1 _) (Ne.symm hp))).ne' hx
    · have hxpos : 0 < margX P x := lt_of_le_of_ne (margX_nonneg hP.1 x) (Ne.symm hx)
      by_cases hax : a x = 0
      · simp only [hax, ↓reduceIte]
        simp only [a, hx, ↓reduceIte] at hax
        rcases mul_eq_zero.mp hax with h1 | h2
        · exfalso; exact (Real.rpow_pos_of_pos hxpos _).ne' h1
        · exact h2.symm
      · simp only [hax, ↓reduceIte]
        simp only [a, hx, ↓reduceIte]
        rw [← mul_assoc, ← Real.rpow_add hxpos, show (1 - α) + (α - 1) = 0 by ring,
          Real.rpow_zero, one_mul]
  rw [hLHS_rw, ← hRHS_rw]
  have hRHS_pos : 0 < ∑ x : X, if a x = 0 then 0 else (margX P x) ^ (1 - α) * a x := by
    rw [hRHS_rw]; exact markovDiv_sum_pos hP α
  refine ren_scale_le hα0 hα1 (Real.rpow_pos_of_pos hS_pos _) hRHS_pos ⟨?_, ?_⟩
  · intro hgt
    exact rpow_weighted_le_of_one_lt hgt (fun x _ => margX_nonneg hP.1 x) (sum_margX_eq_one hP)
      (fun x _ => ha_nn x) (fun x _ => ha_supp x)
  · intro hlt
    exact rpow_weighted_ge_of_lt_one hα0 hlt (fun x _ => margX_nonneg hP.1 x) (sum_margX_eq_one hP)
      (fun x _ => ha_nn x) (fun x _ => ha_supp x)

/-- **Master Dominance (Variant 6: `I_α^{Z|Y}`):** `I_α^{Z|Y}(X,Y|Z) ≤ D_α(P_{XYZ} ‖ M_{XYZ})`. -/
theorem condZGivenY_le_markovDiv {X Y Z : Type*} [Fintype X] [Fintype Y] [Fintype Z] [Nonempty Z]
    {P : X × Y × Z → ℝ} (hP : IsProb P) {α : ℝ} (hα0 : 0 < α) (hα1 : α ≠ 1) :
    condZGivenY α P ≤ markovDiv α P := by
  let Pswap : Y × X × Z → ℝ := fun t => P (t.2.1, t.1, t.2.2)
  have hPswap : IsProb Pswap := by
    refine ⟨fun t => hP.1 _, ?_⟩
    have h := hP.2
    simp_rw [Fintype.sum_prod_type] at h ⊢
    rw [Finset.sum_comm]; exact h
  have hle := condZGivenX_le_markovDiv hPswap hα0 hα1
  have h1 : condZGivenX α Pswap = condZGivenY α P := by
    unfold condZGivenX condZGivenY
    congr 2
    refine Finset.sum_congr rfl fun y _ => by
      have hmX : margX Pswap y = margY P y := rfl
      simp only [hmX]
      split_ifs with hy
      · rfl
      · congr 1
        refine congrArg (· ^ α) <| Finset.sum_congr rfl fun z _ =>
          congrArg (· ^ (1 / α)) <| Finset.sum_congr rfl fun x _ => by
            have hmz : margZ Pswap z = margZ P z := by
              simp only [margZ, Pswap]; exact Finset.sum_comm
            have hmyz : margYZ Pswap (x, z) = margXZ P (x, z) := rfl
            simp only [Pswap, hmz, hmyz]
  have h2 : markovDiv α Pswap = markovDiv α P := by
    unfold markovDiv renyiDiv
    congr 2
    simp_rw [Fintype.sum_prod_type]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun x _ => Finset.sum_congr rfl fun y _ =>
      Finset.sum_congr rfl fun z _ => by
        have hmz : margZ Pswap z = margZ P z := by
          simp only [margZ, Pswap]; exact Finset.sum_comm
        have hmx : margXZ Pswap (y, z) = margYZ P (y, z) := rfl
        have hmy : margYZ Pswap (x, z) = margXZ P (x, z) := rfl
        simp only [Pswap, markovRef, hmz, hmx, hmy, mul_comm]
  rwa [h1, h2] at hle

/-- **Master Dominance (Variant 7: `I_α^{Y}`):** `I_α^{Y}(X,Y|Z) ≤ D_α(P_{XYZ} ‖ M_{XYZ})`. -/
theorem condY_le_markovDiv {X Y Z : Type*} [Fintype X] [Fintype Y] [Fintype Z]
    {P : X × Y × Z → ℝ} (hP : IsProb P) {α : ℝ} (hα0 : 0 < α) (hα1 : α ≠ 1) :
    condY α P ≤ markovDiv α P := by
  let Pswap : Y × X × Z → ℝ := fun t => P (t.2.1, t.1, t.2.2)
  have hPswap : IsProb Pswap := by
    refine ⟨fun t => hP.1 _, ?_⟩
    have h := hP.2
    simp_rw [Fintype.sum_prod_type] at h ⊢
    rw [Finset.sum_comm]; exact h
  have hle := condX_le_markovDiv hPswap hα0 hα1
  have h1 : condX α Pswap = condY α P := by
    unfold condX condY
    congr 2
    refine Finset.sum_congr rfl fun y _ => congrArg (· ^ (1 / α)) <| by
      have hmX : margX Pswap y = margY P y := rfl
      simp only [hmX]
      split_ifs with hy
      · rfl
      · congr 1
        refine Finset.sum_congr rfl fun x _ => Finset.sum_congr rfl fun z _ => by
          have hmz : margZ Pswap z = margZ P z := by
            simp only [margZ, Pswap]; exact Finset.sum_comm
          have hmx : margXZ Pswap (y, z) = margYZ P (y, z) := rfl
          have hmy : margYZ Pswap (x, z) = margXZ P (x, z) := rfl
          simp only [Pswap, markovRef, hmz, hmx, hmy, mul_comm]
  have h2 : markovDiv α Pswap = markovDiv α P := by
    unfold markovDiv renyiDiv
    congr 2
    simp_rw [Fintype.sum_prod_type]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun x _ => Finset.sum_congr rfl fun y _ =>
      Finset.sum_congr rfl fun z _ => by
        have hmz : margZ Pswap z = margZ P z := by
          simp only [margZ, Pswap]; exact Finset.sum_comm
        have hmx : margXZ Pswap (y, z) = margYZ P (y, z) := rfl
        have hmy : margYZ Pswap (x, z) = margXZ P (x, z) := rfl
        simp only [Pswap, markovRef, hmz, hmx, hmy, mul_comm]
  rwa [h1, h2] at hle

/-- **Master Dominance (Two-factor `I_α^{YZ}`):** `I_α^{YZ}(X,Y|Z) ≤ I_α^{Y|Z}(X,Y|Z)`. -/
theorem condYZJoint_le_condYGivenZ {X Y Z : Type*} [Fintype X] [Fintype Y] [Fintype Z]
    {P : X × Y × Z → ℝ} (hP : IsProb P) {α : ℝ} (hα0 : 0 < α) (hα1 : α ≠ 1) :
    condYZJoint α P ≤ condYGivenZ α P := by
  unfold condYZJoint condYGivenZ
  let Sy : Z → ℝ := fun z =>
    ∑ y : Y, (∑ x : X, if P (x, y, z) = 0 then 0 else
      (margXZ P (x, z)) ^ (1 - α) * (P (x, y, z)) ^ α) ^ (1 / α)
  have hSy_nn : ∀ z, 0 ≤ Sy z := fun z => Finset.sum_nonneg fun y _ =>
    Real.rpow_nonneg (Finset.sum_nonneg fun x _ => by
      split_ifs with hp
      · exact le_rfl
      · have htp : 0 < P (x, y, z) := lt_of_le_of_ne (hP.1 _) (Ne.symm hp)
        exact mul_nonneg (Real.rpow_nonneg (pos_margXZ_of_pos hP.1 htp).le _)
          (Real.rpow_nonneg htp.le _)) _
  let a : Z → ℝ := fun z => if margZ P z = 0 then 0 else (margZ P z) ^ (α - 1) * (Sy z) ^ α
  have ha_nn : ∀ z, 0 ≤ a z := fun z => by
    simp only [a]
    split_ifs with hz
    · exact le_rfl
    · exact mul_nonneg (Real.rpow_nonneg (margZ_nonneg hP.1 z) _) (Real.rpow_nonneg (hSy_nn z) _)
  have ha_supp : ∀ z, 0 < a z → 0 < margZ P z := fun z haz => by
    by_contra h
    have hz0 : margZ P z = 0 := le_antisymm (not_lt.mp h) (margZ_nonneg hP.1 z)
    simp only [a, hz0, ↓reduceIte] at haz
    exact lt_irrefl 0 haz
  have ha_rpow : ∀ z, (a z) ^ (1 / α) =
      if margZ P z = 0 then 0 else (margZ P z) ^ ((α - 1) / α) * Sy z := fun z => by
    simp only [a]
    split_ifs with hz
    · exact Real.zero_rpow (by positivity)
    · have hzpos : 0 < margZ P z := lt_of_le_of_ne (margZ_nonneg hP.1 z) (Ne.symm hz)
      rw [Real.mul_rpow (Real.rpow_nonneg hzpos.le _) (Real.rpow_nonneg (hSy_nn z) _),
        ← Real.rpow_mul hzpos.le, ← Real.rpow_mul (hSy_nn z),
        mul_one_div, mul_one_div_cancel hα0.ne', Real.rpow_one]
  have hSy_pos_ex : ∃ z, 0 < margZ P z ∧ 0 < Sy z := by
    obtain ⟨⟨x, y, z⟩, hp⟩ := exists_pos_of_isProb hP
    refine ⟨z, pos_margZ_of_pos hP.1 hp, ?_⟩
    have hinner : 0 < ∑ x' : X, if P (x', y, z) = 0 then 0 else
        (margXZ P (x', z)) ^ (1 - α) * (P (x', y, z)) ^ α := by
      refine lt_of_lt_of_le ?_ (Finset.single_le_sum
        (f := fun x' => if P (x', y, z) = 0 then 0 else
          (margXZ P (x', z)) ^ (1 - α) * (P (x', y, z)) ^ α)
        (fun x' _ => by
          split_ifs with h'
          · exact le_rfl
          · have h'p : 0 < P (x', y, z) := lt_of_le_of_ne (hP.1 _) (Ne.symm h')
            exact mul_nonneg (Real.rpow_nonneg (pos_margXZ_of_pos hP.1 h'p).le _)
              (Real.rpow_nonneg h'p.le _))
        (Finset.mem_univ x))
      simp only [hp.ne', ↓reduceIte]
      exact mul_pos (Real.rpow_pos_of_pos (pos_margXZ_of_pos hP.1 hp) _) (Real.rpow_pos_of_pos hp _)
    exact lt_of_lt_of_le (Real.rpow_pos_of_pos hinner _)
      (Finset.single_le_sum (f := fun y' => (∑ x' : X, if P (x', y', z) = 0 then 0 else
          (margXZ P (x', z)) ^ (1 - α) * (P (x', y', z)) ^ α) ^ (1 / α))
        (fun y' _ => Real.rpow_nonneg (Finset.sum_nonneg fun x' _ => by
          split_ifs with h'
          · exact le_rfl
          · have h'p : 0 < P (x', y', z) := lt_of_le_of_ne (hP.1 _) (Ne.symm h')
            exact mul_nonneg (Real.rpow_nonneg (pos_margXZ_of_pos hP.1 h'p).le _)
              (Real.rpow_nonneg h'p.le _)) _)
        (Finset.mem_univ y))
  have hS_pos : 0 < ∑ z : Z, (a z) ^ (1 / α) := by
    obtain ⟨z, hz, hsy⟩ := hSy_pos_ex
    refine lt_of_lt_of_le ?_ (Finset.single_le_sum (f := fun z' => (a z') ^ (1 / α))
      (fun z' _ => Real.rpow_nonneg (ha_nn z') _) (Finset.mem_univ z))
    rw [ha_rpow z, ite_eq_right (fun h => absurd h hz.ne')]
    exact mul_pos (Real.rpow_pos_of_pos hz _) hsy
  have hR_pos : 0 < ∑ z : Z, (Sy z) ^ α := by
    obtain ⟨z, _, hsy⟩ := hSy_pos_ex
    exact lt_of_lt_of_le (Real.rpow_pos_of_pos hsy _)
      (Finset.single_le_sum (f := fun z' => (Sy z') ^ α)
        (fun z' _ => Real.rpow_nonneg (hSy_nn z') _) (Finset.mem_univ z))
  have hL_eq : (∑ z : Z, if margZ P z = 0 then 0 else (margZ P z) ^ ((α - 1) / α) * Sy z) =
      ∑ z : Z, (a z) ^ (1 / α) := Finset.sum_congr rfl fun z _ => (ha_rpow z).symm
  have hR_eq : (∑ z : Z, if a z = 0 then 0 else (margZ P z) ^ (1 - α) * a z) =
      ∑ z : Z, (Sy z) ^ α := by
    refine Finset.sum_congr rfl fun z _ => ?_
    by_cases hz : margZ P z = 0
    · simp only [a, hz, ↓reduceIte]
      have hsy0 : Sy z = 0 := Finset.sum_eq_zero fun y _ => by
        have hin0 : (∑ x : X, if P (x, y, z) = 0 then 0 else
            (margXZ P (x, z)) ^ (1 - α) * (P (x, y, z)) ^ α) = 0 :=
          Finset.sum_eq_zero fun x _ => by
            split_ifs with hp
            · rfl
            · exfalso; exact (pos_margZ_of_pos hP.1 (lt_of_le_of_ne (hP.1 _) (Ne.symm hp))).ne' hz
        rw [hin0, Real.zero_rpow (by positivity)]
      rw [hsy0, Real.zero_rpow hα0.ne']
    · have hzpos : 0 < margZ P z := lt_of_le_of_ne (margZ_nonneg hP.1 z) (Ne.symm hz)
      by_cases haz : a z = 0
      · simp only [haz, ↓reduceIte]
        simp only [a, hz, ↓reduceIte] at haz
        rcases mul_eq_zero.mp haz with h1 | h2
        · exfalso; exact (Real.rpow_pos_of_pos hzpos _).ne' h1
        · exact h2.symm
      · simp only [haz, ↓reduceIte]
        simp only [a, hz, ↓reduceIte]
        rw [← mul_assoc, ← Real.rpow_add hzpos, show (1 - α) + (α - 1) = 0 by ring,
          Real.rpow_zero, one_mul]
  change (α / (α - 1)) * Real.log (∑ z : Z, if margZ P z = 0 then 0 else
      (margZ P z) ^ ((α - 1) / α) * Sy z) ≤ (1 / (α - 1)) * Real.log (∑ z : Z, (Sy z) ^ α)
  rw [hL_eq, show (α / (α - 1)) * Real.log (∑ z : Z, (a z) ^ (1 / α)) =
      (1 / (α - 1)) * Real.log ((∑ z : Z, (a z) ^ (1 / α)) ^ α) by
        rw [Real.log_rpow hS_pos]; ring,
      ← hR_eq]
  refine ren_scale_le hα0 hα1 (Real.rpow_pos_of_pos hS_pos _) (by rwa [hR_eq]) ⟨?_, ?_⟩
  · intro hgt
    exact rpow_weighted_le_of_one_lt hgt (fun z _ => margZ_nonneg hP.1 z) (sum_margZ_eq_one hP)
      (fun z _ => ha_nn z) (fun z _ => ha_supp z)
  · intro hlt
    exact rpow_weighted_ge_of_lt_one hα0 hlt (fun z _ => margZ_nonneg hP.1 z) (sum_margZ_eq_one hP)
      (fun z _ => ha_nn z) (fun z _ => ha_supp z)

/-! ## Part 2: Universal Refutation for Every `α ∈ (0, 1)` (4-Atom Biased OTP) -/

/-- Family A: 4-atom biased one-time pad on `Fin 2 × Fin 2 × Fin 2`:
    `X ~ Unif{0,1}`, `Y ~ Bern(1 - q)` independent of `X`, `Z = X ⊕ Y`. -/
def lawA (q : ℝ) : Fin 2 × Fin 2 × Fin 2 → ℝ
  | (0, 0, 0) => q / 2
  | (1, 0, 1) => q / 2
  | (0, 1, 1) => (1 - q) / 2
  | (1, 1, 0) => (1 - q) / 2
  | _ => 0

lemma lawA_isProb {q : ℝ} (hq0 : 0 < q) (hq1 : q < 1) : IsProb (lawA q) := by
  refine ⟨?_, ?_⟩
  · rintro ⟨x, y, z⟩
    fin_cases x <;> fin_cases y <;> fin_cases z <;> simp [lawA] <;> linarith
  · simp_rw [Fintype.sum_prod_type]
    simp [Fin.sum_univ_two, lawA]
    ring

lemma lawA_margX {q : ℝ} (x : Fin 2) : margX (lawA q) x = 1 / 2 := by
  fin_cases x <;> simp [margX, Fin.sum_univ_two, lawA] <;> ring

lemma lawA_margZ {q : ℝ} (z : Fin 2) : margZ (lawA q) z = 1 / 2 := by
  fin_cases z <;> simp [margZ, Fin.sum_univ_two, lawA] <;> ring

lemma lawA_margXZ {q : ℝ} (x z : Fin 2) :
    margXZ (lawA q) (x, z) = if x = z then q / 2 else (1 - q) / 2 := by
  fin_cases x <;> fin_cases z <;> simp [margXZ, Fin.sum_univ_two, lawA]

lemma lawA_margYZ {q : ℝ} (y z : Fin 2) :
    margYZ (lawA q) (y, z) = if y = 0 then q / 2 else (1 - q) / 2 := by
  fin_cases y <;> fin_cases z <;> simp [margYZ, Fin.sum_univ_two, lawA]

lemma lawA_sibsonMI_XYZ {q α : ℝ} (hq0 : 0 < q) (hq1 : q < 1) (hα0 : 0 < α) (hα1 : α ≠ 1) :
    sibsonMI_XYZ α (lawA q) = Real.log 2 := by
  have h1q : 0 < 1 - q := sub_pos.mpr hq1
  have hmA : ∀ x : Fin 2, margA (fun p : Fin 2 × (Fin 2 × Fin 2) => lawA q (p.1, p.2.1, p.2.2)) x = 1 / 2 := by
    intro x
    fin_cases x <;> simp [margA, Fintype.sum_prod_type, Fin.sum_univ_two, lawA] <;> ring
  unfold sibsonMI_XYZ sibsonMI
  simp_rw [hmA]
  rw [Fintype.sum_prod_type]
  simp only [Fin.sum_univ_two, lawA, ↓reduceIte,
    show q / 2 ≠ 0 by linarith, show (1 - q) / 2 ≠ 0 by linarith, add_zero, zero_add]
  have hterm : ∀ t : ℝ, 0 < t →
      ((1 / 2 : ℝ) ^ (1 - α) * (t / 2) ^ α) ^ (1 / α) = (1 / 2 : ℝ) ^ (1 / α) * t := by
    intro t ht
    have hmul : (1 / 2 : ℝ) ^ (1 - α) * (t / 2) ^ α = (1 / 2 : ℝ) * t ^ α := by
      rw [show t / 2 = (1 / 2 : ℝ) * t by ring, Real.mul_rpow (by positivity) ht.le,
        ← mul_assoc, ← Real.rpow_add (by positivity : (0 : ℝ) < 1 / 2),
        show 1 - α + α = 1 by ring, Real.rpow_one]
    rw [hmul, Real.mul_rpow (by positivity) (Real.rpow_nonneg ht.le _),
      ← Real.rpow_mul ht.le, mul_one_div_cancel hα0.ne', Real.rpow_one]
  rw [hterm q hq0, hterm (1 - q) h1q]
  have hsum :
      (1 / 2 : ℝ) ^ (1 / α) * q + (1 / 2 : ℝ) ^ (1 / α) * q +
        ((1 / 2 : ℝ) ^ (1 / α) * (1 - q) + (1 / 2 : ℝ) ^ (1 / α) * (1 - q)) =
      (2 : ℝ) ^ ((α - 1) / α) := by
    have hfac : (1 / 2 : ℝ) ^ (1 / α) * q + (1 / 2 : ℝ) ^ (1 / α) * q +
        ((1 / 2 : ℝ) ^ (1 / α) * (1 - q) + (1 / 2 : ℝ) ^ (1 / α) * (1 - q)) =
        2 * (1 / 2 : ℝ) ^ (1 / α) := by ring
    rw [hfac, one_div, Real.inv_rpow (by positivity : (0 : ℝ) ≤ 2),
      ← Real.rpow_neg (by positivity : (0 : ℝ) ≤ 2),
      show (2 : ℝ) * (2 : ℝ) ^ (-(1 / α)) = (2 : ℝ) ^ (1 : ℝ) * (2 : ℝ) ^ (-(1 / α)) by
        rw [Real.rpow_one],
      ← Real.rpow_add (by positivity : (0 : ℝ) < 2)]
    congr 1
    field_simp [hα0.ne']
    ring
  rw [hsum, Real.log_rpow (by positivity : (0 : ℝ) < 2)]
  field_simp [hα0.ne', sub_ne_zero.mpr hα1]

lemma lawA_sibsonMI_XZ {q α : ℝ} (hq0 : 0 < q) (hq1 : q < 1) (hα0 : 0 < α) (hα1 : α ≠ 1) :
    sibsonMI_XZ α (lawA q) =
      Real.log 2 + (1 / (α - 1)) * Real.log (q ^ α + (1 - q) ^ α) := by
  have h1q : 0 < 1 - q := sub_pos.mpr hq1
  have hmA : ∀ x : Fin 2, margA (margXZ (lawA q)) x = 1 / 2 := by
    intro x
    fin_cases x <;> simp [margA, Fin.sum_univ_two, lawA_margXZ] <;> ring
  unfold sibsonMI_XZ sibsonMI
  simp_rw [hmA, lawA_margXZ]
  simp only [Fin.sum_univ_two, ↓reduceIte,
    show (0 : Fin 2) ≠ 1 by decide, show (1 : Fin 2) ≠ 0 by decide,
    show q / 2 ≠ 0 by linarith, show (1 - q) / 2 ≠ 0 by linarith]
  have h1 : (1 / 2 : ℝ) ^ (1 - α) * (q / 2) ^ α + (1 / 2 : ℝ) ^ (1 - α) * ((1 - q) / 2) ^ α =
      (1 / 2 : ℝ) * (q ^ α + (1 - q) ^ α) := by
    have hp : ∀ t : ℝ, 0 < t → (1 / 2 : ℝ) ^ (1 - α) * (t / 2) ^ α = (1 / 2 : ℝ) * t ^ α := by
      intro t ht
      rw [show t / 2 = (1 / 2 : ℝ) * t by ring, Real.mul_rpow (by positivity) ht.le,
        ← mul_assoc, ← Real.rpow_add (by positivity : (0 : ℝ) < 1 / 2),
        show 1 - α + α = 1 by ring, Real.rpow_one]
    rw [hp q hq0, hp (1 - q) h1q]; ring
  have h2 : (1 / 2 : ℝ) ^ (1 - α) * ((1 - q) / 2) ^ α + (1 / 2 : ℝ) ^ (1 - α) * (q / 2) ^ α =
      (1 / 2 : ℝ) * (q ^ α + (1 - q) ^ α) := by rw [add_comm]; exact h1
  rw [h1, h2]
  have hqa_pos : 0 < q ^ α + (1 - q) ^ α := by positivity
  have hcomb :
      ((1 / 2 : ℝ) * (q ^ α + (1 - q) ^ α)) ^ (1 / α) +
        ((1 / 2 : ℝ) * (q ^ α + (1 - q) ^ α)) ^ (1 / α) =
      (2 : ℝ) ^ ((α - 1) / α) * (q ^ α + (1 - q) ^ α) ^ (1 / α) := by
    rw [Real.mul_rpow (by positivity) hqa_pos.le]
    have h2pow : 2 * (1 / 2 : ℝ) ^ (1 / α) = (2 : ℝ) ^ ((α - 1) / α) := by
      rw [one_div, Real.inv_rpow (by positivity : (0 : ℝ) ≤ 2),
        ← Real.rpow_neg (by positivity : (0 : ℝ) ≤ 2),
        show (2 : ℝ) * (2 : ℝ) ^ (-(1 / α)) = (2 : ℝ) ^ (1 : ℝ) * (2 : ℝ) ^ (-(1 / α)) by
          rw [Real.rpow_one],
        ← Real.rpow_add (by positivity : (0 : ℝ) < 2)]
      congr 1; field_simp [hα0.ne']; ring
    calc (1 / 2 : ℝ) ^ (1 / α) * (q ^ α + (1 - q) ^ α) ^ (1 / α) +
          (1 / 2 : ℝ) ^ (1 / α) * (q ^ α + (1 - q) ^ α) ^ (1 / α)
        = (2 * (1 / 2 : ℝ) ^ (1 / α)) * (q ^ α + (1 - q) ^ α) ^ (1 / α) := by ring
      _ = (2 : ℝ) ^ ((α - 1) / α) * (q ^ α + (1 - q) ^ α) ^ (1 / α) := by rw [h2pow]
  rw [hcomb, Real.log_mul (Real.rpow_pos_of_pos (by positivity) _).ne'
      (Real.rpow_pos_of_pos hqa_pos _).ne',
    Real.log_rpow (by positivity : (0 : ℝ) < 2), Real.log_rpow hqa_pos]
  field_simp [hα0.ne', sub_ne_zero.mpr hα1]

lemma lawA_markovDiv {q α : ℝ} (hq0 : 0 < q) (hq1 : q < 1) :
    markovDiv α (lawA q) = (1 / (α - 1)) * Real.log (q ^ (2 - α) + (1 - q) ^ (2 - α)) := by
  have h1q : 0 < 1 - q := sub_pos.mpr hq1
  unfold markovDiv renyiDiv
  simp_rw [Fintype.sum_prod_type]
  simp only [Fin.sum_univ_two, lawA, markovRef, lawA_margZ, lawA_margXZ, lawA_margYZ,
    ↓reduceIte, show (1 / 2 : ℝ) ≠ 0 by norm_num,
    show (0 : Fin 2) ≠ 1 by decide, show (1 : Fin 2) ≠ 0 by decide,
    show q / 2 ≠ 0 by linarith, show (1 - q) / 2 ≠ 0 by linarith, add_zero, zero_add]
  have hterm : ∀ t : ℝ, 0 < t →
      (t / 2) ^ α * (t / 2 * (t / 2) / (1 / 2)) ^ (1 - α) = (1 / 2 : ℝ) * t ^ (2 - α) := by
    intro t ht
    rw [show t / 2 * (t / 2) / (1 / 2) = (1 / 2 : ℝ) * t ^ (2 : ℝ) by
        rw [Real.rpow_two]; ring,
      show t / 2 = (1 / 2 : ℝ) * t by ring,
      Real.mul_rpow (by positivity) ht.le,
      Real.mul_rpow (by positivity) (Real.rpow_nonneg ht.le _),
      ← Real.rpow_mul ht.le]
    calc (1 / 2 : ℝ) ^ α * t ^ α * ((1 / 2 : ℝ) ^ (1 - α) * t ^ (2 * (1 - α)))
        = ((1 / 2 : ℝ) ^ α * (1 / 2 : ℝ) ^ (1 - α)) * (t ^ α * t ^ (2 * (1 - α))) := by ring
      _ = (1 / 2 : ℝ) ^ (α + (1 - α)) * t ^ (α + 2 * (1 - α)) := by
          rw [← Real.rpow_add (by positivity : (0 : ℝ) < 1 / 2), ← Real.rpow_add ht]
      _ = (1 / 2 : ℝ) * t ^ (2 - α) := by
          rw [show α + (1 - α) = 1 by ring, Real.rpow_one,
            show α + 2 * (1 - α) = 2 - α by ring]
  rw [hterm q hq0, hterm (1 - q) h1q]
  congr 2
  ring

lemma lawA_maxCond {q α : ℝ} (hq0 : 0 < q) (hq1 : q < 1) :
    maxCond α (lawA q) = (α / (α - 1)) * Real.log (q ^ (1 / α) + (1 - q) ^ (1 / α)) := by
  have h1q : 0 < 1 - q := sub_pos.mpr hq1
  have hcond : ∀ z : Fin 2, condAtZ α (lawA q) z =
      (α / (α - 1)) * Real.log (q ^ (1 / α) + (1 - q) ^ (1 / α)) := by
    intro z
    unfold condAtZ sibsonMI
    have hmA : ∀ x : Fin 2,
        margA (fun xy : Fin 2 × Fin 2 => lawA q (xy.1, xy.2, z) / margZ (lawA q) z) x =
          if x = z then q else 1 - q := by
      intro x
      fin_cases z <;> fin_cases x <;>
        simp [margA, Fin.sum_univ_two, lawA, lawA_margZ]
    simp_rw [hmA]
    fin_cases z
    · simp only [Fin.sum_univ_two, Fin.zero_eta, lawA, lawA_margZ, zero_div, ↓reduceIte,
        show q / 2 / (1 / 2) = q by ring, show (1 - q) / 2 / (1 / 2) = 1 - q by ring,
        hq0.ne', h1q.ne', show (1 : Fin 2) ≠ 0 by decide,
        add_zero, zero_add]
      rw [← Real.rpow_add hq0, ← Real.rpow_add h1q, show 1 - α + α = 1 by ring,
        Real.rpow_one, Real.rpow_one]
    · simp only [Fin.sum_univ_two, Fin.mk_one, lawA, lawA_margZ, zero_div, ↓reduceIte,
        show q / 2 / (1 / 2) = q by ring, show (1 - q) / 2 / (1 / 2) = 1 - q by ring,
        hq0.ne', h1q.ne', show (0 : Fin 2) ≠ 1 by decide,
        add_zero, zero_add]
      rw [← Real.rpow_add hq0, ← Real.rpow_add h1q, show 1 - α + α = 1 by ring,
        Real.rpow_one, Real.rpow_one, add_comm]
  unfold maxCond
  have hfun : (fun z : Fin 2 => if margZ (lawA q) z = 0 then 0 else condAtZ α (lawA q) z) =
      fun _ => (α / (α - 1)) * Real.log (q ^ (1 / α) + (1 - q) ^ (1 / α)) := by
    funext z
    simp [lawA_margZ, hcond z]
  rw [hfun, Finset.sup'_const]

/-- **Complete-Square Identity:** `(q^α + (1-q)^α)(q^{2-α} + (1-q)^{2-α}) > 1`
    for every `q ∈ (0, 1) \ {1/2}` and every `α ≠ 1`. -/
lemma complete_square_gt_one {q α : ℝ} (hq0 : 0 < q) (hq1 : q < 1) (hqhalf : q ≠ 1 / 2)
    (hα1 : α ≠ 1) :
    1 < (q ^ α + (1 - q) ^ α) * (q ^ (2 - α) + (1 - q) ^ (2 - α)) := by
  have h1q : 0 < 1 - q := sub_pos.mpr hq1
  let t : ℝ := (q / (1 - q)) ^ ((α - 1) / 2)
  have ht_pos : 0 < t := Real.rpow_pos_of_pos (div_pos hq0 h1q) _
  have ht_ne : t ≠ 1 := by
    intro ht1
    have hlog := congrArg Real.log ht1
    rw [Real.log_rpow (div_pos hq0 h1q), Real.log_one] at hlog
    rcases mul_eq_zero.mp hlog with h1 | h2
    · exact hα1 (by linarith)
    · have hdiv1 : q / (1 - q) = 1 := by
        have := congrArg Real.exp h2
        rw [Real.exp_log (div_pos hq0 h1q), Real.exp_zero] at this
        exact this
      have : q = 1 - q := (div_eq_one_iff_eq h1q.ne').mp hdiv1
      exact hqhalf (by linarith)
  have ht2 : t ^ 2 = (q / (1 - q)) ^ (α - 1) := by
    dsimp [t]
    rw [← Real.rpow_natCast, ← Real.rpow_mul (div_pos hq0 h1q).le]
    congr 1; push_cast; ring
  have htinv2 : t⁻¹ ^ 2 = ((1 - q) / q) ^ (α - 1) := by
    rw [inv_pow, ht2, ← Real.inv_rpow (div_pos hq0 h1q).le, inv_div]
  have hsq_pos : 0 < (t - t⁻¹) ^ 2 := sq_pos_of_ne_zero (by
    intro h
    have hmul : t * t = 1 := by
      have : t = t⁻¹ := sub_eq_zero.mp h
      calc t * t = t * t⁻¹ := by rw [← this]
        _ = 1 := mul_inv_cancel₀ ht_pos.ne'
    have : t = 1 := by nlinarith
    exact ht_ne this)
  have hident :
      (q ^ α + (1 - q) ^ α) * (q ^ (2 - α) + (1 - q) ^ (2 - α)) =
        1 + q * (1 - q) * (t - t⁻¹) ^ 2 := by
    have hq2 : q ^ α * q ^ (2 - α) = q ^ 2 := by
      rw [← Real.rpow_add hq0, show α + (2 - α) = (2 : ℕ) by norm_num, Real.rpow_natCast]
    have h1q2 : (1 - q) ^ α * (1 - q) ^ (2 - α) = (1 - q) ^ 2 := by
      rw [← Real.rpow_add h1q, show α + (2 - α) = (2 : ℕ) by norm_num, Real.rpow_natCast]
    have hcross1 : q ^ α * (1 - q) ^ (2 - α) = q * (1 - q) * t ^ 2 := by
      rw [ht2, Real.div_rpow hq0.le h1q.le]
      have h1 : q * (q ^ (α - 1)) = q ^ α := by
        conv_lhs => arg 1; rw [← Real.rpow_one q]
        rw [← Real.rpow_add hq0, show 1 + (α - 1) = α by ring]
      have h2 : (1 - q) / (1 - q) ^ (α - 1) = (1 - q) ^ (2 - α) := by
        conv_lhs => arg 1; rw [← Real.rpow_one (1 - q)]
        rw [← Real.rpow_sub h1q, show 1 - (α - 1) = 2 - α by ring]
      calc q ^ α * (1 - q) ^ (2 - α)
          = (q * q ^ (α - 1)) * ((1 - q) / (1 - q) ^ (α - 1)) := by rw [h1, h2]
        _ = q * (1 - q) * (q ^ (α - 1) / (1 - q) ^ (α - 1)) := by ring
    have hcross2 : (1 - q) ^ α * q ^ (2 - α) = q * (1 - q) * t⁻¹ ^ 2 := by
      rw [htinv2, Real.div_rpow h1q.le hq0.le]
      have h1 : (1 - q) * ((1 - q) ^ (α - 1)) = (1 - q) ^ α := by
        conv_lhs => arg 1; rw [← Real.rpow_one (1 - q)]
        rw [← Real.rpow_add h1q, show 1 + (α - 1) = α by ring]
      have h2 : q / q ^ (α - 1) = q ^ (2 - α) := by
        conv_lhs => arg 1; rw [← Real.rpow_one q]
        rw [← Real.rpow_sub hq0, show 1 - (α - 1) = 2 - α by ring]
      calc (1 - q) ^ α * q ^ (2 - α)
          = ((1 - q) * (1 - q) ^ (α - 1)) * (q / q ^ (α - 1)) := by rw [h1, h2]
        _ = q * (1 - q) * ((1 - q) ^ (α - 1) / q ^ (α - 1)) := by ring
    have htsq : (t - t⁻¹) ^ 2 = t ^ 2 + t⁻¹ ^ 2 - 2 := by
      have : t * t⁻¹ = 1 := mul_inv_cancel₀ ht_pos.ne'
      linear_combination -2 * this
    calc (q ^ α + (1 - q) ^ α) * (q ^ (2 - α) + (1 - q) ^ (2 - α))
        = q ^ α * q ^ (2 - α) + (1 - q) ^ α * (1 - q) ^ (2 - α) +
            q ^ α * (1 - q) ^ (2 - α) + (1 - q) ^ α * q ^ (2 - α) := by ring
      _ = q ^ 2 + (1 - q) ^ 2 + q * (1 - q) * t ^ 2 + q * (1 - q) * t⁻¹ ^ 2 := by
          rw [hq2, h1q2, hcross1, hcross2]
      _ = 1 + q * (1 - q) * (t ^ 2 + t⁻¹ ^ 2 - 2) := by ring
      _ = 1 + q * (1 - q) * (t - t⁻¹) ^ 2 := by rw [htsq]
  rw [hident]
  nlinarith [mul_pos hq0 h1q]

/-- **Universal Refutation for ALL `α ∈ (0, 1)` (Dominating Markov Divergence):**
    On the single fixed 4-atom law `lawA q` (`q ∈ (0, 1) \ {1/2}`, e.g., `q = 9/25`),
    `I_α(X, (Y, Z)) > I_α(X, Z) + D_α(P_{XYZ} ‖ P_{X|Z} P_{Y|Z} P_Z)` for every `α ∈ (0, 1)`. -/
theorem refute_all_alpha_lt_one {q α : ℝ} (hq0 : 0 < q) (hq1 : q < 1) (hqhalf : q ≠ 1 / 2)
    (hα0 : 0 < α) (hα1 : α < 1) :
    sibsonMI_XZ α (lawA q) + markovDiv α (lawA q) < sibsonMI_XYZ α (lawA q) := by
  have h1q : 0 < 1 - q := sub_pos.mpr hq1
  rw [lawA_sibsonMI_XYZ hq0 hq1 hα0 hα1.ne, lawA_sibsonMI_XZ hq0 hq1 hα0 hα1.ne,
    lawA_markovDiv hq0 hq1]
  have hprod := complete_square_gt_one hq0 hq1 hqhalf hα1.ne
  have hlog_pos : 0 < Real.log ((q ^ α + (1 - q) ^ α) * (q ^ (2 - α) + (1 - q) ^ (2 - α))) :=
    Real.log_pos hprod
  rw [Real.log_mul (by positivity) (by positivity)] at hlog_pos
  have hneg : 1 / (α - 1) < 0 := div_neg_of_pos_of_neg one_pos (sub_neg.mpr hα1)
  nlinarith

/-- Corollary: Every Section 6 conditional variant fails the chain rule on `lawA (9/25)` for
    **every** `α ∈ (0, 1)` simultaneously. -/
theorem refute_all_variants_alpha_lt_one {α : ℝ} (hα0 : 0 < α) (hα1 : α < 1) :
    let P := lawA (9 / 25)
    sibsonMI_XZ α P + markovDiv α P < sibsonMI_XYZ α P ∧
    sibsonMI_XZ α P + condYGivenZ α P < sibsonMI_XYZ α P ∧
    sibsonMI_XZ α P + condXGivenZ α P < sibsonMI_XYZ α P ∧
    sibsonMI_XZ α P + condZ α P < sibsonMI_XYZ α P ∧
    sibsonMI_XZ α P + condZGivenX α P < sibsonMI_XYZ α P ∧
    sibsonMI_XZ α P + condX α P < sibsonMI_XYZ α P ∧
    sibsonMI_XZ α P + condZGivenY α P < sibsonMI_XYZ α P ∧
    sibsonMI_XZ α P + condY α P < sibsonMI_XYZ α P ∧
    sibsonMI_XZ α P + condYZJoint α P < sibsonMI_XYZ α P := by
  have hP := lawA_isProb (q := 9 / 25) (by norm_num) (by norm_num)
  have hbase := refute_all_alpha_lt_one (q := 9 / 25) (by norm_num) (by norm_num) (by norm_num) hα0 hα1
  refine ⟨hbase, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · linarith [condYGivenZ_le_markovDiv hP hα0 hα1.ne]
  · linarith [condXGivenZ_le_markovDiv hP hα0 hα1.ne]
  · linarith [condZ_le_markovDiv hP hα0 hα1.ne]
  · linarith [condZGivenX_le_markovDiv hP hα0 hα1.ne]
  · linarith [condX_le_markovDiv hP hα0 hα1.ne]
  · linarith [condZGivenY_le_markovDiv hP hα0 hα1.ne]
  · linarith [condY_le_markovDiv hP hα0 hα1.ne]
  · linarith [condYZJoint_le_condYGivenZ hP hα0 hα1.ne, condYGivenZ_le_markovDiv hP hα0 hα1.ne]

/-- Even worst-case `maxCond α P = max_z I_α(X, Y | Z = z)` fails on `lawA q` for every `α ∈ (0, 1)`. -/
theorem refute_maxCond_alpha_lt_one {q α : ℝ} (hq0 : 0 < q) (hq1 : q < 1) (hqhalf : q ≠ 1 / 2)
    (hα0 : 0 < α) (hα1 : α < 1) :
    sibsonMI_XZ α (lawA q) + maxCond α (lawA q) < sibsonMI_XYZ α (lawA q) := by
  -- Note on lawA q, maxCond = condYGivenZ ≤ markovDiv!
  have hP := lawA_isProb hq0 hq1
  have h1q : 0 < 1 - q := sub_pos.mpr hq1
  have hmax_le : maxCond α (lawA q) ≤ markovDiv α (lawA q) := by
    rw [lawA_maxCond hq0 hq1, lawA_markovDiv hq0 hq1]
    have hSpos : 0 < q ^ (1 / α) + (1 - q) ^ (1 / α) := by positivity
    rw [show (α / (α - 1)) * Real.log (q ^ (1 / α) + (1 - q) ^ (1 / α)) =
        (1 / (α - 1)) * Real.log ((q ^ (1 / α) + (1 - q) ^ (1 / α)) ^ α) by
          rw [Real.log_rpow hSpos]; ring]
    -- Apply rpow_weighted_ge_of_lt_one on Fin 2 with weights (q, 1-q) and a = (q, 1-q)
    have hge := rpow_weighted_ge_of_lt_one (s := (Finset.univ : Finset (Fin 2)))
      (w := fun i => if i = 0 then q else 1 - q)
      (a := fun i => if i = 0 then q else 1 - q)
      hα0 hα1
      (fun i _ => by fin_cases i <;> simp <;> linarith)
      (by simp [Fin.sum_univ_two])
      (fun i _ => by fin_cases i <;> simp <;> linarith)
      (fun i _ _ => by fin_cases i <;> simp <;> linarith)
    simp only [Fin.sum_univ_two, ↓reduceIte, show (1 : Fin 2) ≠ 0 by decide,
      hq0.ne', h1q.ne'] at hge
    have hrw1 : q ^ (1 - α) * q = q ^ (2 - α) := by
      conv_lhs => arg 2; rw [← Real.rpow_one q]
      rw [← Real.rpow_add hq0, show 1 - α + 1 = 2 - α by ring]
    have hrw2 : (1 - q) ^ (1 - α) * (1 - q) = (1 - q) ^ (2 - α) := by
      conv_lhs => arg 2; rw [← Real.rpow_one (1 - q)]
      rw [← Real.rpow_add h1q, show 1 - α + 1 = 2 - α by ring]
    rw [hrw1, hrw2] at hge
    have hneg : 1 / (α - 1) < 0 := div_neg_of_pos_of_neg one_pos (sub_neg.mpr hα1)
    have hlog := Real.log_le_log (by positivity) hge
    nlinarith
  linarith [refute_all_alpha_lt_one hq0 hq1 hqhalf hα0 hα1]

/-- Exact rational benchmark at `α = 1/2` on `lawA (9/25)`: pure rational log evaluations. -/
theorem witness_alpha_half :
    let P := lawA (9 / 25)
    sibsonMI_XYZ (1 / 2) P = Real.log 2 ∧
    sibsonMI_XZ (1 / 2) P = Real.log (50 / 49) ∧
    markovDiv (1 / 2) P = Real.log (15625 / 8281) ∧
    maxCond (1 / 2) P = Real.log (625 / 337) ∧
    sibsonMI_XZ (1 / 2) P + markovDiv (1 / 2) P < sibsonMI_XYZ (1 / 2) P := by
  have h1 : sibsonMI_XYZ (1 / 2) (lawA (9 / 25)) = Real.log 2 :=
    lawA_sibsonMI_XYZ (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have hsq9 : (9 / 25 : ℝ) ^ (1 / 2 : ℝ) = 3 / 5 := by
    rw [show (9 / 25 : ℝ) = (3 / 5 : ℝ) ^ (2 : ℝ) by norm_num,
      ← Real.rpow_mul (by norm_num : (0 : ℝ) ≤ 3 / 5)]
    norm_num
  have hsq16 : (1 - 9 / 25 : ℝ) ^ (1 / 2 : ℝ) = 4 / 5 := by
    rw [show (1 - 9 / 25 : ℝ) = (4 / 5 : ℝ) ^ (2 : ℝ) by norm_num,
      ← Real.rpow_mul (by norm_num : (0 : ℝ) ≤ 4 / 5)]
    norm_num
  have h2 : sibsonMI_XZ (1 / 2) (lawA (9 / 25)) = Real.log (50 / 49) := by
    rw [lawA_sibsonMI_XZ (by norm_num) (by norm_num) (by norm_num) (by norm_num), hsq9, hsq16]
    have hcoeff : (1 / ((1 / 2 : ℝ) - 1)) = -2 := by norm_num
    rw [hcoeff, show (3 / 5 : ℝ) + 4 / 5 = 7 / 5 by norm_num]
    have hlog : Real.log (50 / 49 : ℝ) = Real.log 2 + (-2) * Real.log (7 / 5) := by
      rw [show (50 / 49 : ℝ) = 2 / (7 / 5) ^ 2 by norm_num,
        Real.log_div (by norm_num) (by norm_num), Real.log_pow]
      push_cast; ring
    linarith
  have h3 : markovDiv (1 / 2) (lawA (9 / 25)) = Real.log (15625 / 8281) := by
    rw [lawA_markovDiv (by norm_num) (by norm_num)]
    have hp1 : (9 / 25 : ℝ) ^ (2 - (1 / 2 : ℝ)) = 27 / 125 := by
      rw [show (9 / 25 : ℝ) = (3 / 5 : ℝ) ^ (2 : ℝ) by norm_num,
        ← Real.rpow_mul (by norm_num : (0 : ℝ) ≤ 3 / 5)]
      norm_num
    have hp2 : (1 - 9 / 25 : ℝ) ^ (2 - (1 / 2 : ℝ)) = 64 / 125 := by
      rw [show (1 - 9 / 25 : ℝ) = (4 / 5 : ℝ) ^ (2 : ℝ) by norm_num,
        ← Real.rpow_mul (by norm_num : (0 : ℝ) ≤ 4 / 5)]
      norm_num
    rw [hp1, hp2]
    have hcoeff : (1 / ((1 / 2 : ℝ) - 1)) = -2 := by norm_num
    rw [hcoeff, show (27 / 125 : ℝ) + 64 / 125 = 91 / 125 by norm_num,
      show (15625 / 8281 : ℝ) = ((91 / 125 : ℝ) ^ 2)⁻¹ by norm_num,
      Real.log_inv, Real.log_pow]
    push_cast; ring
  have h4 : maxCond (1 / 2) (lawA (9 / 25)) = Real.log (625 / 337) := by
    rw [lawA_maxCond (by norm_num) (by norm_num)]
    have hcoeff : ((1 / 2 : ℝ) / ((1 / 2 : ℝ) - 1)) = -1 := by norm_num
    have hexp : (1 / (1 / 2 : ℝ)) = (2 : ℕ) := by norm_num
    rw [hcoeff, hexp, Real.rpow_natCast, Real.rpow_natCast]
    rw [show (9 / 25 : ℝ) ^ 2 + (1 - 9 / 25) ^ 2 = (625 / 337 : ℝ)⁻¹ by norm_num,
      Real.log_inv]
    ring
  refine ⟨h1, h2, h3, h4, ?_⟩
  rw [h1, h2, h3, ← Real.log_mul (by norm_num) (by norm_num)]
  exact Real.log_lt_log (by norm_num) (by norm_num)

/-! ## Part 3: Universal Refutation for Every `α ∈ (1, ∞)` & Exact Rational Benchmarks -/

/-- Family B: 4-atom L-shaped Z-relay on `Fin 2 × Fin 2 × Fin 2`:
    `P(0,0,0) = a`, `P(0,0,1) = b`, `P(0,1,1) = c`, `P(1,0,1) = d`. -/
def lawB (a b c d : ℝ) : Fin 2 × Fin 2 × Fin 2 → ℝ
  | (0, 0, 0) => a
  | (0, 0, 1) => b
  | (0, 1, 1) => c
  | (1, 0, 1) => d
  | _ => 0

lemma lawB_isProb {a b c d : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (hd : 0 ≤ d)
    (hsum : a + b + c + d = 1) : IsProb (lawB a b c d) := by
  refine ⟨?_, ?_⟩
  · rintro ⟨x, y, z⟩
    fin_cases x <;> fin_cases y <;> fin_cases z <;> simp [lawB] <;> linarith
  · simp_rw [Fintype.sum_prod_type]
    simp [Fin.sum_univ_two, lawB]
    linarith

lemma lawB_margZ {a b c d : ℝ} (z : Fin 2) :
    margZ (lawB a b c d) z = if z = 0 then a else b + c + d := by
  fin_cases z <;> simp [margZ, Fin.sum_univ_two, lawB]

lemma lawB_margXZ {a b c d : ℝ} (x z : Fin 2) :
    margXZ (lawB a b c d) (x, z) =
      match x, z with
      | 0, 0 => a
      | 0, 1 => b + c
      | 1, 0 => 0
      | 1, 1 => d := by
  fin_cases x <;> fin_cases z <;> simp [margXZ, Fin.sum_univ_two, lawB]

lemma lawB_margYZ {a b c d : ℝ} (y z : Fin 2) :
    margYZ (lawB a b c d) (y, z) =
      match y, z with
      | 0, 0 => a
      | 0, 1 => b + d
      | 1, 0 => 0
      | 1, 1 => c := by
  fin_cases y <;> fin_cases z <;> simp [margYZ, Fin.sum_univ_two, lawB]

/-- Exact closed form of `sibsonMI_XYZ` on `lawB a b c d` for `a, b, c, d > 0`, `a+b+c+d = 1`. -/
lemma lawB_sibsonMI_XYZ {a b c d α : ℝ} (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hd : 0 < d)
    (hsum : a + b + c + d = 1) (hα0 : 0 < α) :
    sibsonMI_XYZ α (lawB a b c d) =
      (α / (α - 1)) * Real.log
        ((1 - d) ^ ((1 - α) / α) * (a + c) + (d + (1 - d) ^ (1 - α) * b ^ α) ^ (1 / α)) := by
  have h1d : a + b + c = 1 - d := by linarith
  have h1d_pos : 0 < 1 - d := by linarith
  have hmA : ∀ x : Fin 2,
      margA (fun p : Fin 2 × (Fin 2 × Fin 2) => lawB a b c d (p.1, p.2.1, p.2.2)) x =
        if x = 0 then 1 - d else d := by
    intro x
    fin_cases x
    · simp [margA, Fintype.sum_prod_type, Fin.sum_univ_two, lawB]; linarith
    · simp [margA, Fintype.sum_prod_type, Fin.sum_univ_two, lawB]
  unfold sibsonMI_XYZ sibsonMI
  simp_rw [hmA]
  rw [Fintype.sum_prod_type]
  simp only [Fin.sum_univ_two, lawB, ↓reduceIte, show (1 : Fin 2) ≠ 0 by decide,
    ha.ne', hb.ne', hc.ne', hd.ne', add_zero, zero_add, Real.zero_rpow (by positivity : (1 / α) ≠ 0)]
  have hdd : d ^ (1 - α) * d ^ α = d := by
    rw [← Real.rpow_add hd, show 1 - α + α = 1 by ring, Real.rpow_one]
  have hpow : ∀ t : ℝ, 0 < t →
      ((1 - d) ^ (1 - α) * t ^ α) ^ (1 / α) = (1 - d) ^ ((1 - α) / α) * t := by
    intro t ht
    rw [Real.mul_rpow (Real.rpow_nonneg h1d_pos.le _) (Real.rpow_nonneg ht.le _),
      ← Real.rpow_mul h1d_pos.le, ← Real.rpow_mul ht.le,
      mul_one_div, mul_one_div_cancel hα0.ne', Real.rpow_one]
  rw [hdd, hpow a ha, hpow c hc]
  congr 2
  ring

/-- Exact closed form of `sibsonMI_XZ` on `lawB a b c d` for `a, b, c, d > 0`, `a+b+c+d = 1`. -/
lemma lawB_sibsonMI_XZ {a b c d α : ℝ} (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hd : 0 < d)
    (hsum : a + b + c + d = 1) (hα0 : 0 < α) :
    sibsonMI_XZ α (lawB a b c d) =
      (α / (α - 1)) * Real.log
        ((1 - d) ^ ((1 - α) / α) * a + (d + (1 - d) ^ (1 - α) * (b + c) ^ α) ^ (1 / α)) := by
  have h1d_pos : 0 < 1 - d := by linarith
  have hbc : 0 < b + c := by linarith
  have hmA : ∀ x : Fin 2, margA (margXZ (lawB a b c d)) x = if x = 0 then 1 - d else d := by
    intro x
    fin_cases x
    · simp [margA, Fin.sum_univ_two, lawB_margXZ]; linarith
    · simp [margA, Fin.sum_univ_two, lawB_margXZ]
  unfold sibsonMI_XZ sibsonMI
  simp_rw [hmA, lawB_margXZ]
  simp only [Fin.sum_univ_two, ↓reduceIte, show (1 : Fin 2) ≠ 0 by decide,
    ha.ne', hbc.ne', hd.ne', add_zero]
  have hdd : d ^ (1 - α) * d ^ α = d := by
    rw [← Real.rpow_add hd, show 1 - α + α = 1 by ring, Real.rpow_one]
  have ha_pow : ((1 - d) ^ (1 - α) * a ^ α) ^ (1 / α) = (1 - d) ^ ((1 - α) / α) * a := by
    rw [Real.mul_rpow (Real.rpow_nonneg h1d_pos.le _) (Real.rpow_nonneg ha.le _),
      ← Real.rpow_mul h1d_pos.le, ← Real.rpow_mul ha.le,
      mul_one_div, mul_one_div_cancel hα0.ne', Real.rpow_one]
  rw [hdd, ha_pow]
  congr 2
  ring

/-- Exact closed form of `markovDiv` on `lawB a b c d` for `a, b, c, d > 0`. -/
lemma lawB_markovDiv {a b c d α : ℝ} (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hd : 0 < d) :
    markovDiv α (lawB a b c d) =
      (1 / (α - 1)) * Real.log
        (a + (b + c + d) ^ (α - 1) *
          (b ^ α * (b + c) ^ (1 - α) * (b + d) ^ (1 - α) +
           c * (b + c) ^ (1 - α) + d * (b + d) ^ (1 - α))) := by
  have hbc : 0 < b + c := by linarith
  have hbd : 0 < b + d := by linarith
  have hbcd : 0 < b + c + d := by linarith
  unfold markovDiv renyiDiv
  simp_rw [Fintype.sum_prod_type]
  simp only [Fin.sum_univ_two, lawB, markovRef, lawB_margZ, lawB_margXZ, lawB_margYZ,
    ↓reduceIte, show (1 : Fin 2) ≠ 0 by decide,
    ha.ne', hb.ne', hc.ne', hd.ne', hbcd.ne', add_zero, zero_add]
  have h000 : a ^ α * (a * a / a) ^ (1 - α) = a := by
    rw [mul_div_cancel_right₀ a ha.ne', ← Real.rpow_add ha,
      show α + (1 - α) = 1 by ring, Real.rpow_one]
  have h001 : b ^ α * ((b + c) * (b + d) / (b + c + d)) ^ (1 - α) =
      (b + c + d) ^ (α - 1) * (b ^ α * (b + c) ^ (1 - α) * (b + d) ^ (1 - α)) := by
    rw [Real.div_rpow (mul_pos hbc hbd).le hbcd.le, Real.mul_rpow hbc.le hbd.le,
      show (b + c + d) ^ (α - 1) = ((b + c + d) ^ (1 - α))⁻¹ by
        rw [← Real.rpow_neg hbcd.le, neg_sub]]
    ring
  have h011 : c ^ α * ((b + c) * c / (b + c + d)) ^ (1 - α) =
      (b + c + d) ^ (α - 1) * (c * (b + c) ^ (1 - α)) := by
    rw [Real.div_rpow (mul_pos hbc hc).le hbcd.le, Real.mul_rpow hbc.le hc.le,
      show (b + c + d) ^ (α - 1) = ((b + c + d) ^ (1 - α))⁻¹ by
        rw [← Real.rpow_neg hbcd.le, neg_sub]]
    have hcc : c ^ α * c ^ (1 - α) = c := by
      rw [← Real.rpow_add hc, show α + (1 - α) = 1 by ring, Real.rpow_one]
    calc c ^ α * ((b + c) ^ (1 - α) * c ^ (1 - α) / (b + c + d) ^ (1 - α))
        = ((b + c + d) ^ (1 - α))⁻¹ * ((c ^ α * c ^ (1 - α)) * (b + c) ^ (1 - α)) := by ring
      _ = ((b + c + d) ^ (1 - α))⁻¹ * (c * (b + c) ^ (1 - α)) := by rw [hcc]
  have h101 : d ^ α * (d * (b + d) / (b + c + d)) ^ (1 - α) =
      (b + c + d) ^ (α - 1) * (d * (b + d) ^ (1 - α)) := by
    rw [Real.div_rpow (mul_pos hd hbd).le hbcd.le, Real.mul_rpow hd.le hbd.le,
      show (b + c + d) ^ (α - 1) = ((b + c + d) ^ (1 - α))⁻¹ by
        rw [← Real.rpow_neg hbcd.le, neg_sub]]
    have hdd : d ^ α * d ^ (1 - α) = d := by
      rw [← Real.rpow_add hd, show α + (1 - α) = 1 by ring, Real.rpow_one]
    calc d ^ α * (d ^ (1 - α) * (b + d) ^ (1 - α) / (b + c + d) ^ (1 - α))
        = ((b + c + d) ^ (1 - α))⁻¹ * ((d ^ α * d ^ (1 - α)) * (b + d) ^ (1 - α)) := by ring
      _ = ((b + c + d) ^ (1 - α))⁻¹ * (d * (b + d) ^ (1 - α)) := by rw [hdd]
  rw [h000, h001, h011, h101]
  congr 2
  ring

/-- **Exact Pure-Rational Counterexample at `α = 2`:**
    On `P = lawB (8/16) (1/16) (6/16) (1/16)`:
    `I_2(X, (Y, Z)) = log(27/20)`, `I_2(X, Z) = log(16/15)`, `D_2(P ‖ M) = log(17/14)`,
    and `27/20 > (16/15) * (17/14)` (`567 > 544`), refuting every Section 6 variant at `α = 2`. -/
theorem witness_alpha_two :
    let P := lawB (8 / 16) (1 / 16) (6 / 16) (1 / 16)
    sibsonMI_XYZ 2 P = Real.log (27 / 20) ∧
    sibsonMI_XZ 2 P = Real.log (16 / 15) ∧
    markovDiv 2 P = Real.log (17 / 14) ∧
    sibsonMI_XZ 2 P + markovDiv 2 P < sibsonMI_XYZ 2 P ∧
    sibsonMI_XZ 2 P + condYGivenZ 2 P < sibsonMI_XYZ 2 P ∧
    sibsonMI_XZ 2 P + condXGivenZ 2 P < sibsonMI_XYZ 2 P ∧
    sibsonMI_XZ 2 P + condZ 2 P < sibsonMI_XYZ 2 P ∧
    sibsonMI_XZ 2 P + condZGivenX 2 P < sibsonMI_XYZ 2 P ∧
    sibsonMI_XZ 2 P + condX 2 P < sibsonMI_XYZ 2 P ∧
    sibsonMI_XZ 2 P + condZGivenY 2 P < sibsonMI_XYZ 2 P ∧
    sibsonMI_XZ 2 P + condY 2 P < sibsonMI_XYZ 2 P ∧
    sibsonMI_XZ 2 P + condYZJoint 2 P < sibsonMI_XYZ 2 P := by
  have hP := lawB_isProb (a := 8 / 16) (b := 1 / 16) (c := 6 / 16) (d := 1 / 16)
    (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have h1 : sibsonMI_XYZ 2 (lawB (8 / 16) (1 / 16) (6 / 16) (1 / 16)) = Real.log (27 / 20) := by
    rw [lawB_sibsonMI_XYZ (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)]
    have hc : (2 / ((2 : ℝ) - 1)) = 2 := by norm_num
    rw [hc, show (1 - (1 / 16 : ℝ)) = 15 / 16 by norm_num,
      show (1 - (2 : ℝ)) / 2 = -(1 / 2 : ℝ) by norm_num,
      show (1 - (2 : ℝ)) = (-1 : ℝ) by norm_num,
      show (8 / 16 : ℝ) + 6 / 16 = 7 / 8 by norm_num,
      Real.rpow_neg_one, Real.rpow_two]
    have hinner : (1 / 16 : ℝ) + (15 / 16 : ℝ)⁻¹ * (1 / 16 : ℝ) ^ 2 = 1 / 15 := by norm_num
    rw [hinner]
    have hsum : (15 / 16 : ℝ) ^ (-(1 / 2 : ℝ)) * (7 / 8 : ℝ) + (1 / 15 : ℝ) ^ (1 / 2 : ℝ) =
        (27 / 20 : ℝ) ^ (1 / 2 : ℝ) := by
      have hsq1 : (15 / 16 : ℝ) ^ (-(1 / 2 : ℝ)) * (7 / 8 : ℝ) =
          (7 / 2 : ℝ) * (1 / 15 : ℝ) ^ (1 / 2 : ℝ) := by
        rw [Real.rpow_neg (by norm_num : (0 : ℝ) ≤ 15 / 16),
          ← Real.inv_rpow (by norm_num : (0 : ℝ) ≤ 15 / 16),
          show ((15 / 16 : ℝ)⁻¹) = (16 : ℝ) * (1 / 15 : ℝ) by norm_num,
          Real.mul_rpow (by norm_num) (by norm_num),
          show (16 : ℝ) ^ (1 / 2 : ℝ) = 4 by
            rw [show (16 : ℝ) = (4 : ℝ) ^ (2 : ℝ) by norm_num,
              ← Real.rpow_mul (by norm_num : (0 : ℝ) ≤ 4)]; norm_num]
        ring
      rw [hsq1,
        show (7 / 2 : ℝ) * (1 / 15 : ℝ) ^ (1 / 2 : ℝ) + (1 / 15 : ℝ) ^ (1 / 2 : ℝ) =
          (9 / 2 : ℝ) * (1 / 15 : ℝ) ^ (1 / 2 : ℝ) by ring,
        show (9 / 2 : ℝ) = (81 / 4 : ℝ) ^ (1 / 2 : ℝ) by
          rw [show (81 / 4 : ℝ) = (9 / 2 : ℝ) ^ (2 : ℝ) by norm_num,
            ← Real.rpow_mul (by norm_num : (0 : ℝ) ≤ 9 / 2)]; norm_num,
        ← Real.mul_rpow (by norm_num) (by norm_num)]
      norm_num
    rw [hsum, Real.log_rpow (by norm_num)]
    ring
  have h2 : sibsonMI_XZ 2 (lawB (8 / 16) (1 / 16) (6 / 16) (1 / 16)) = Real.log (16 / 15) := by
    rw [lawB_sibsonMI_XZ (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)]
    have hc : (2 / ((2 : ℝ) - 1)) = 2 := by norm_num
    rw [hc, show (1 - (1 / 16 : ℝ)) = 15 / 16 by norm_num,
      show (1 - (2 : ℝ)) / 2 = -(1 / 2 : ℝ) by norm_num,
      show (1 - (2 : ℝ)) = (-1 : ℝ) by norm_num,
      show (1 / 16 : ℝ) + 6 / 16 = 7 / 16 by norm_num,
      Real.rpow_neg_one, Real.rpow_two]
    have hinner : (1 / 16 : ℝ) + (15 / 16 : ℝ)⁻¹ * (7 / 16 : ℝ) ^ 2 = 4 / 15 := by norm_num
    rw [hinner]
    have hsum : (15 / 16 : ℝ) ^ (-(1 / 2 : ℝ)) * (8 / 16 : ℝ) + (4 / 15 : ℝ) ^ (1 / 2 : ℝ) =
        (16 / 15 : ℝ) ^ (1 / 2 : ℝ) := by
      have hsq1 : (15 / 16 : ℝ) ^ (-(1 / 2 : ℝ)) * (8 / 16 : ℝ) =
          2 * (1 / 15 : ℝ) ^ (1 / 2 : ℝ) := by
        rw [Real.rpow_neg (by norm_num : (0 : ℝ) ≤ 15 / 16),
          ← Real.inv_rpow (by norm_num : (0 : ℝ) ≤ 15 / 16),
          show ((15 / 16 : ℝ)⁻¹) = (16 : ℝ) * (1 / 15 : ℝ) by norm_num,
          Real.mul_rpow (by norm_num) (by norm_num),
          show (16 : ℝ) ^ (1 / 2 : ℝ) = 4 by
            rw [show (16 : ℝ) = (4 : ℝ) ^ (2 : ℝ) by norm_num,
              ← Real.rpow_mul (by norm_num : (0 : ℝ) ≤ 4)]; norm_num]
        ring
      have hsq2 : (4 / 15 : ℝ) ^ (1 / 2 : ℝ) = 2 * (1 / 15 : ℝ) ^ (1 / 2 : ℝ) := by
        rw [show (4 / 15 : ℝ) = 4 * (1 / 15 : ℝ) by norm_num,
          Real.mul_rpow (by norm_num) (by norm_num),
          show (4 : ℝ) ^ (1 / 2 : ℝ) = 2 by
            rw [show (4 : ℝ) = (2 : ℝ) ^ (2 : ℝ) by norm_num,
              ← Real.rpow_mul (by norm_num : (0 : ℝ) ≤ 2)]; norm_num]
      rw [hsq1, hsq2,
        show 2 * (1 / 15 : ℝ) ^ (1 / 2 : ℝ) + 2 * (1 / 15 : ℝ) ^ (1 / 2 : ℝ) =
          (16 : ℝ) ^ (1 / 2 : ℝ) * (1 / 15 : ℝ) ^ (1 / 2 : ℝ) by
            rw [show (16 : ℝ) ^ (1 / 2 : ℝ) = 4 by
              rw [show (16 : ℝ) = (4 : ℝ) ^ (2 : ℝ) by norm_num,
                ← Real.rpow_mul (by norm_num : (0 : ℝ) ≤ 4)]; norm_num]; ring,
        ← Real.mul_rpow (by norm_num) (by norm_num)]
      norm_num
    rw [hsum, Real.log_rpow (by norm_num)]
    ring
  have h3 : markovDiv 2 (lawB (8 / 16) (1 / 16) (6 / 16) (1 / 16)) = Real.log (17 / 14) := by
    rw [lawB_markovDiv (by norm_num) (by norm_num) (by norm_num) (by norm_num)]
    have h1m : (1 - (2 : ℝ)) = -1 := by norm_num
    have h2m : ((2 : ℝ) - 1) = 1 := by norm_num
    rw [h1m, h2m, Real.rpow_one, Real.rpow_neg_one, Real.rpow_two]
    norm_num
  have hlt : sibsonMI_XZ 2 (lawB (8 / 16) (1 / 16) (6 / 16) (1 / 16)) +
      markovDiv 2 (lawB (8 / 16) (1 / 16) (6 / 16) (1 / 16)) <
      sibsonMI_XYZ 2 (lawB (8 / 16) (1 / 16) (6 / 16) (1 / 16)) := by
    rw [h1, h2, h3, ← Real.log_mul (by norm_num) (by norm_num)]
    exact Real.log_lt_log (by norm_num) (by norm_num)
  refine ⟨h1, h2, h3, hlt, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · linarith [condYGivenZ_le_markovDiv hP (α := 2) (by norm_num) (by norm_num)]
  · linarith [condXGivenZ_le_markovDiv hP (α := 2) (by norm_num) (by norm_num)]
  · linarith [condZ_le_markovDiv hP (α := 2) (by norm_num) (by norm_num)]
  · linarith [condZGivenX_le_markovDiv hP (α := 2) (by norm_num) (by norm_num)]
  · linarith [condX_le_markovDiv hP (α := 2) (by norm_num) (by norm_num)]
  · linarith [condZGivenY_le_markovDiv hP (α := 2) (by norm_num) (by norm_num)]
  · linarith [condY_le_markovDiv hP (α := 2) (by norm_num) (by norm_num)]
  · linarith [condYZJoint_le_condYGivenZ hP (α := 2) (by norm_num) (by norm_num),
      condYGivenZ_le_markovDiv hP (α := 2) (by norm_num) (by norm_num)]

/-- **Exact Rational Cube-Root Witness at `α = 3`:**
    On `P = lawB (12/16) (1/16) (2/16) (1/16)`:
    `D_3(P ‖ M) = (1/2) log(5/4)` and `I_3(X, (Y, Z)) > I_3(X, Z) + D_3(P ‖ M)`,
    refuting every Section 6 minimization variant at `α = 3`. -/
theorem witness_alpha_three :
    let P := lawB (12 / 16) (1 / 16) (2 / 16) (1 / 16)
    markovDiv 3 P = (1 / 2) * Real.log (5 / 4) ∧
    sibsonMI_XZ 3 P + markovDiv 3 P < sibsonMI_XYZ 3 P := by
  have hD : markovDiv 3 (lawB (12 / 16) (1 / 16) (2 / 16) (1 / 16)) =
      (1 / 2) * Real.log (5 / 4) := by
    rw [lawB_markovDiv (by norm_num) (by norm_num) (by norm_num) (by norm_num)]
    have h1 : (1 - (3 : ℝ)) = (-2 : ℤ) := by norm_num
    have h2 : ((3 : ℝ) - 1) = (2 : ℕ) := by norm_num
    have h3 : (3 : ℝ) = (3 : ℕ) := by norm_num
    rw [show (1 / ((3 : ℝ) - 1)) = 1 / 2 by norm_num, h1, h2, h3,
      Real.rpow_intCast, Real.rpow_natCast, Real.rpow_natCast]
    norm_num
  refine ⟨hD, ?_⟩
  rw [hD, lawB_sibsonMI_XYZ (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num),
    lawB_sibsonMI_XZ (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)]
  -- Factor out common positive scale (15/16)^(-2/3) * (1/16) = 1 / (15^(2/3) * 16^(1/3))
  set s : ℝ := (15 / 16 : ℝ) ^ (-(2 / 3 : ℝ)) * (1 / 16 : ℝ) with hs_def
  have hs_pos : 0 < s := by positivity
  have hA : (1 - (1 / 16 : ℝ)) ^ ((1 - 3) / 3 : ℝ) * ((12 / 16 : ℝ) + 2 / 16) +
      ((1 / 16 : ℝ) + (1 - 1 / 16) ^ (1 - 3 : ℝ) * (1 / 16 : ℝ) ^ (3 : ℝ)) ^ (1 / 3 : ℝ) =
      s * (14 + (226 : ℝ) ^ (1 / 3 : ℝ)) := by
    have hterm2 : ((1 / 16 : ℝ) + (1 - 1 / 16) ^ (1 - 3 : ℝ) * (1 / 16 : ℝ) ^ (3 : ℝ)) ^ (1 / 3 : ℝ) =
        s * (226 : ℝ) ^ (1 / 3 : ℝ) := by
      have h1 : (1 / 16 : ℝ) + (1 - 1 / 16) ^ (1 - 3 : ℝ) * (1 / 16 : ℝ) ^ (3 : ℝ) =
          (15 / 16 : ℝ) ^ (-2 : ℝ) * (1 / 16 : ℝ) ^ (3 : ℝ) * 226 := by
        rw [show (1 - (3 : ℝ)) = (-2 : ℤ) by norm_num, show (-2 : ℝ) = (-2 : ℤ) by norm_num,
          show (3 : ℝ) = (3 : ℕ) by norm_num, Real.rpow_intCast, Real.rpow_natCast]
        norm_num
      rw [h1, Real.mul_rpow (by positivity) (by norm_num),
        Real.mul_rpow (by positivity) (by positivity),
        ← Real.rpow_mul (by norm_num : (0 : ℝ) ≤ 15 / 16),
        ← Real.rpow_mul (by norm_num : (0 : ℝ) ≤ 1 / 16)]
      norm_num [hs_def]
    rw [hterm2, hs_def]
    norm_num; ring
  have hB : (1 - (1 / 16 : ℝ)) ^ ((1 - 3) / 3 : ℝ) * (12 / 16 : ℝ) +
      ((1 / 16 : ℝ) + (1 - 1 / 16) ^ (1 - 3 : ℝ) * ((1 / 16 : ℝ) + 2 / 16) ^ (3 : ℝ)) ^ (1 / 3 : ℝ) =
      s * (12 + (252 : ℝ) ^ (1 / 3 : ℝ)) := by
    have hterm2 : ((1 / 16 : ℝ) + (1 - 1 / 16) ^ (1 - 3 : ℝ) * ((1 / 16 : ℝ) + 2 / 16) ^ (3 : ℝ)) ^ (1 / 3 : ℝ) =
        s * (252 : ℝ) ^ (1 / 3 : ℝ) := by
      have h1 : (1 / 16 : ℝ) + (1 - 1 / 16) ^ (1 - 3 : ℝ) * ((1 / 16 : ℝ) + 2 / 16) ^ (3 : ℝ) =
          (15 / 16 : ℝ) ^ (-2 : ℝ) * (1 / 16 : ℝ) ^ (3 : ℝ) * 252 := by
        rw [show (1 - (3 : ℝ)) = (-2 : ℤ) by norm_num, show (-2 : ℝ) = (-2 : ℤ) by norm_num,
          show (3 : ℝ) = (3 : ℕ) by norm_num, Real.rpow_intCast, Real.rpow_natCast]
        norm_num
      rw [h1, Real.mul_rpow (by positivity) (by norm_num),
        Real.mul_rpow (by positivity) (by positivity),
        ← Real.rpow_mul (by norm_num : (0 : ℝ) ≤ 15 / 16),
        ← Real.rpow_mul (by norm_num : (0 : ℝ) ≤ 1 / 16)]
      norm_num [hs_def]
    rw [hterm2, hs_def]
    norm_num; ring
  rw [hA, hB]
  -- Cube-root rational certificates: 6 ≤ 226^(1/3), 252^(1/3) ≤ 32/5, (5/4)^(1/3) ≤ 27/25
  have hu : (6 : ℝ) ≤ (226 : ℝ) ^ (1 / 3 : ℝ) := by
    rw [show (6 : ℝ) = ((216 : ℝ) ^ (1 / 3 : ℝ)) by
      rw [show (216 : ℝ) = (6 : ℝ) ^ (3 : ℝ) by norm_num,
        ← Real.rpow_mul (by norm_num : (0 : ℝ) ≤ 6)]; norm_num]
    exact Real.rpow_le_rpow (by norm_num) (by norm_num) (by norm_num)
  have hv : (252 : ℝ) ^ (1 / 3 : ℝ) ≤ 32 / 5 := by
    rw [show (32 / 5 : ℝ) = ((32768 / 125 : ℝ) ^ (1 / 3 : ℝ)) by
      rw [show (32768 / 125 : ℝ) = (32 / 5 : ℝ) ^ (3 : ℝ) by norm_num,
        ← Real.rpow_mul (by norm_num : (0 : ℝ) ≤ 32 / 5)]; norm_num]
    exact Real.rpow_le_rpow (by norm_num) (by norm_num) (by norm_num)
  have hr : (5 / 4 : ℝ) ^ (1 / 3 : ℝ) ≤ 27 / 25 := by
    rw [show (27 / 25 : ℝ) = ((19683 / 15625 : ℝ) ^ (1 / 3 : ℝ)) by
      rw [show (19683 / 15625 : ℝ) = (27 / 25 : ℝ) ^ (3 : ℝ) by norm_num,
        ← Real.rpow_mul (by norm_num : (0 : ℝ) ≤ 27 / 25)]; norm_num]
    exact Real.rpow_le_rpow (by norm_num) (by norm_num) (by norm_num)
  have hmain : (5 / 4 : ℝ) ^ (1 / 3 : ℝ) * (12 + (252 : ℝ) ^ (1 / 3 : ℝ)) <
      14 + (226 : ℝ) ^ (1 / 3 : ℝ) := by
    have h1 : (5 / 4 : ℝ) ^ (1 / 3 : ℝ) * (12 + (252 : ℝ) ^ (1 / 3 : ℝ)) ≤
        (27 / 25 : ℝ) * (12 + 32 / 5) :=
      mul_le_mul hr (by linarith) (by positivity) (by norm_num)
    linarith
  have hlog : Real.log ((5 / 4 : ℝ) ^ (1 / 3 : ℝ) * (s * (12 + (252 : ℝ) ^ (1 / 3 : ℝ)))) <
      Real.log (s * (14 + (226 : ℝ) ^ (1 / 3 : ℝ))) := by
    refine Real.log_lt_log (by positivity) ?_
    calc (5 / 4 : ℝ) ^ (1 / 3 : ℝ) * (s * (12 + (252 : ℝ) ^ (1 / 3 : ℝ)))
        = s * ((5 / 4 : ℝ) ^ (1 / 3 : ℝ) * (12 + (252 : ℝ) ^ (1 / 3 : ℝ))) := by ring
      _ < s * (14 + (226 : ℝ) ^ (1 / 3 : ℝ)) := mul_lt_mul_of_pos_left hmain hs_pos
  rw [Real.log_mul (by positivity) (by positivity), Real.log_rpow (by norm_num)] at hlog
  have hc : (3 / ((3 : ℝ) - 1)) = 3 / 2 := by norm_num
  rw [hc]
  linarith

/-- **Universal Continuous-`α` Refutation for EVERY `α ∈ (1, ∞)`:**
    On the 1-parameter 4-atom family `P_d = lawB (1/2 - d) (1/4) (1/4) d` (`d ∈ (0, 1/2)`),
    the chain-rule defect `F_α(d) = I_α(X, (Y, Z)) - I_α(X, Z) - D_α(P_d ‖ M_d)` satisfies
    `F_α(0) = 0` and exact derivative `F'_α(0) = (2^(α - 1) - 1)^2 / (α - 1) > 0`.
    Hence for EVERY real `α > 1`, there exists `d ∈ (0, 1/2)` violating `D_α(P ‖ M)` and
    consequently EVERY Section 6 minimization variant simultaneously. -/
theorem refute_all_alpha_gt_one {α : ℝ} (hα : 1 < α) :
    ∃ d : ℝ, 0 < d ∧ d < 1 / 2 ∧
      let P := lawB (1 / 2 - d) (1 / 4) (1 / 4) d
      IsProb P ∧
      sibsonMI_XZ α P + markovDiv α P < sibsonMI_XYZ α P ∧
      sibsonMI_XZ α P + condYGivenZ α P < sibsonMI_XYZ α P ∧
      sibsonMI_XZ α P + condXGivenZ α P < sibsonMI_XYZ α P ∧
      sibsonMI_XZ α P + condZ α P < sibsonMI_XYZ α P ∧
      sibsonMI_XZ α P + condZGivenX α P < sibsonMI_XYZ α P ∧
      sibsonMI_XZ α P + condX α P < sibsonMI_XYZ α P ∧
      sibsonMI_XZ α P + condZGivenY α P < sibsonMI_XYZ α P ∧
      sibsonMI_XZ α P + condY α P < sibsonMI_XYZ α P ∧
      sibsonMI_XZ α P + condYZJoint α P < sibsonMI_XYZ α P := by
  have hα0 : 0 < α := by linarith
  have hα1 : α ≠ 1 := ne_of_gt hα
  -- Define smooth surrogates for the three terms around d = 0:
  let g1 : ℝ → ℝ := fun d =>
    (1 - d) ^ ((1 - α) / α) * (3 / 4 - d) + (d + (1 - d) ^ (1 - α) * (1 / 4 : ℝ) ^ α) ^ (1 / α)
  let g2 : ℝ → ℝ := fun d =>
    (1 - d) ^ ((1 - α) / α) * (1 / 2 - d) + (d + (1 - d) ^ (1 - α) * (1 / 2 : ℝ) ^ α) ^ (1 / α)
  let g3 : ℝ → ℝ := fun d =>
    (1 / 2 - d) + (1 / 2 + d) ^ (α - 1) *
      ((1 / 4 : ℝ) ^ α * (1 / 2 : ℝ) ^ (1 - α) * (1 / 4 + d) ^ (1 - α) +
       (1 / 4 : ℝ) * (1 / 2 : ℝ) ^ (1 - α) + d * (1 / 4 + d) ^ (1 - α))
  let F : ℝ → ℝ := fun d =>
    (α / (α - 1)) * Real.log (g1 d) - (α / (α - 1)) * Real.log (g2 d) -
      (1 / (α - 1)) * Real.log (g3 d)
  -- Values at d = 0: g1(0) = 1, g2(0) = 1, g3(0) = 1
  have hg1_0 : g1 0 = 1 := by
    simp only [g1, sub_zero, zero_add, Real.one_rpow, one_mul]
    rw [← Real.rpow_mul (by norm_num : (0 : ℝ) ≤ 1 / 4), mul_one_div_cancel hα0.ne', Real.rpow_one]
    norm_num
  have hg2_0 : g2 0 = 1 := by
    simp only [g2, sub_zero, zero_add, Real.one_rpow, one_mul]
    rw [← Real.rpow_mul (by norm_num : (0 : ℝ) ≤ 1 / 2), mul_one_div_cancel hα0.ne', Real.rpow_one]
    norm_num
  have hg3_0 : g3 0 = 1 := by
    simp only [g3, sub_zero, add_zero, zero_mul]
    have h1 : (1 / 4 : ℝ) ^ α * (1 / 4 : ℝ) ^ (1 - α) = 1 / 4 := by
      rw [← Real.rpow_add (by norm_num : (0 : ℝ) < 1 / 4), show α + (1 - α) = 1 by ring, Real.rpow_one]
    have h2 : (1 / 2 : ℝ) ^ (α - 1) * (1 / 2 : ℝ) ^ (1 - α) = 1 := by
      rw [← Real.rpow_add (by norm_num : (0 : ℝ) < 1 / 2), show α - 1 + (1 - α) = 0 by ring, Real.rpow_zero]
    calc (1 / 2 : ℝ) + (1 / 2 : ℝ) ^ (α - 1) *
          ((1 / 4 : ℝ) ^ α * (1 / 2 : ℝ) ^ (1 - α) * (1 / 4 : ℝ) ^ (1 - α) +
           (1 / 4 : ℝ) * (1 / 2 : ℝ) ^ (1 - α))
        = (1 / 2 : ℝ) + ((1 / 2 : ℝ) ^ (α - 1) * (1 / 2 : ℝ) ^ (1 - α)) *
            ((1 / 4 : ℝ) ^ α * (1 / 4 : ℝ) ^ (1 - α) + 1 / 4) := by ring
      _ = 1 / 2 + 1 * (1 / 4 + 1 / 4) := by rw [h1, h2]
      _ = 1 := by norm_num
  have hF0 : F 0 = 0 := by simp [F, hg1_0, hg2_0, hg3_0]
  -- Derivatives at d = 0:
  have hd_sub : HasDerivAt (fun d : ℝ => 1 - d) (-1) 0 := by
    simpa using (hasDerivAt_id (0 : ℝ)).const_sub 1
  -- Derivative of g1 at 0: (4^(α-1) - 1) / α
  have hdg1 : HasDerivAt g1 (((1 / 4 : ℝ) ^ (1 - α) - 1) / α) 0 := by
    have hA : HasDerivAt (fun d : ℝ => (1 - d) ^ ((1 - α) / α)) (-((1 - α) / α)) 0 := by
      have h := hd_sub.rpow_const (p := (1 - α) / α) (Or.inl (by norm_num))
      simpa [Real.one_rpow] using h
    have hB : HasDerivAt (fun d : ℝ => (3 / 4 : ℝ) - d) (-1) 0 := by
      simpa using (hasDerivAt_id (0 : ℝ)).const_sub (3 / 4 : ℝ)
    have hAB := hA.mul hB
    have hC1 : HasDerivAt (fun d : ℝ => (1 - d) ^ (1 - α)) (-(1 - α)) 0 := by
      have h := hd_sub.rpow_const (p := 1 - α) (Or.inl (by norm_num))
      simpa [Real.one_rpow] using h
    have hC : HasDerivAt (fun d : ℝ => d + (1 - d) ^ (1 - α) * (1 / 4 : ℝ) ^ α)
        (1 + -(1 - α) * (1 / 4 : ℝ) ^ α) 0 :=
      (hasDerivAt_id (0 : ℝ)).add (hC1.mul_const _)
    have hC0 : (0 : ℝ) + (1 - 0) ^ (1 - α) * (1 / 4 : ℝ) ^ α = (1 / 4 : ℝ) ^ α := by
      simp [Real.one_rpow]
    have hCpow := hC.rpow_const (p := 1 / α) (Or.inl (by rw [hC0]; positivity))
    have htot := hAB.add hCpow
    convert htot using 1
    rw [hC0, ← Real.rpow_mul (by norm_num : (0 : ℝ) ≤ 1 / 4),
      show α * (1 / α - 1) = 1 - α by field_simp [hα0.ne']]
    have hmul : (1 / 4 : ℝ) ^ α * (1 / 4 : ℝ) ^ (1 - α) = 1 / 4 := by
      rw [← Real.rpow_add (by norm_num : (0 : ℝ) < 1 / 4), show α + (1 - α) = 1 by ring, Real.rpow_one]
    simp only [sub_zero, Real.one_rpow]
    field_simp [hα0.ne']
    nlinarith [hmul]
  -- Derivative of g2 at 0: (2^(α-1) - 1) / α
  have hdg2 : HasDerivAt g2 (((1 / 2 : ℝ) ^ (1 - α) - 1) / α) 0 := by
    have hA : HasDerivAt (fun d : ℝ => (1 - d) ^ ((1 - α) / α)) (-((1 - α) / α)) 0 := by
      have h := hd_sub.rpow_const (p := (1 - α) / α) (Or.inl (by norm_num))
      simpa [Real.one_rpow] using h
    have hB : HasDerivAt (fun d : ℝ => (1 / 2 : ℝ) - d) (-1) 0 := by
      simpa using (hasDerivAt_id (0 : ℝ)).const_sub (1 / 2 : ℝ)
    have hAB := hA.mul hB
    have hC1 : HasDerivAt (fun d : ℝ => (1 - d) ^ (1 - α)) (-(1 - α)) 0 := by
      have h := hd_sub.rpow_const (p := 1 - α) (Or.inl (by norm_num))
      simpa [Real.one_rpow] using h
    have hC : HasDerivAt (fun d : ℝ => d + (1 - d) ^ (1 - α) * (1 / 2 : ℝ) ^ α)
        (1 + -(1 - α) * (1 / 2 : ℝ) ^ α) 0 :=
      (hasDerivAt_id (0 : ℝ)).add (hC1.mul_const _)
    have hC0 : (0 : ℝ) + (1 - 0) ^ (1 - α) * (1 / 2 : ℝ) ^ α = (1 / 2 : ℝ) ^ α := by
      simp [Real.one_rpow]
    have hCpow := hC.rpow_const (p := 1 / α) (Or.inl (by rw [hC0]; positivity))
    have htot := hAB.add hCpow
    convert htot using 1
    rw [hC0, ← Real.rpow_mul (by norm_num : (0 : ℝ) ≤ 1 / 2),
      show α * (1 / α - 1) = 1 - α by field_simp [hα0.ne']]
    have hmul : (1 / 2 : ℝ) ^ α * (1 / 2 : ℝ) ^ (1 - α) = 1 / 2 := by
      rw [← Real.rpow_add (by norm_num : (0 : ℝ) < 1 / 2), show α + (1 - α) = 1 by ring, Real.rpow_one]
    simp only [sub_zero, Real.one_rpow]
    field_simp [hα0.ne']
    nlinarith [hmul]
  -- Derivative of g3 at 0: 2^(α-1) - 1
  have hdg3 : HasDerivAt g3 ((1 / 2 : ℝ) ^ (1 - α) - 1) 0 := by
    have h1 : HasDerivAt (fun d : ℝ => (1 / 2 : ℝ) - d) (-1) 0 := by
      simpa using (hasDerivAt_id (0 : ℝ)).const_sub (1 / 2 : ℝ)
    have h2a : HasDerivAt (fun d : ℝ => (1 / 2 : ℝ) + d) 1 0 := by
      simpa using (hasDerivAt_id (0 : ℝ)).const_add (1 / 2 : ℝ)
    have h2 := h2a.rpow_const (p := α - 1) (Or.inl (by norm_num))
    have h3a : HasDerivAt (fun d : ℝ => (1 / 4 : ℝ) + d) 1 0 := by
      simpa using (hasDerivAt_id (0 : ℝ)).const_add (1 / 4 : ℝ)
    have h3p := h3a.rpow_const (p := 1 - α) (Or.inl (by norm_num))
    have h3t1 := h3p.const_mul ((1 / 4 : ℝ) ^ α * (1 / 2 : ℝ) ^ (1 - α))
    have h3t2 := hasDerivAt_const (0 : ℝ) ((1 / 4 : ℝ) * (1 / 2 : ℝ) ^ (1 - α))
    have h3t3 := (hasDerivAt_id' (0 : ℝ)).mul h3p
    have h3 := (h3t1.add h3t2).add h3t3
    have htot := h1.add (h2.mul h3)
    refine htot.congr_deriv ?_
    simp only [Pi.add_apply, Pi.mul_apply, add_zero, zero_mul, one_mul]
    have h20 : (1 / 2 : ℝ) ^ (α - 1) * (1 / 2 : ℝ) ^ (1 - α) = 1 := by
      rw [← Real.rpow_add (by norm_num : (0 : ℝ) < 1 / 2), show α - 1 + (1 - α) = 0 by ring, Real.rpow_zero]
    have h21 : (1 / 2 : ℝ) ^ (α - 1 - 1) * (1 / 2 : ℝ) ^ (1 - α) = 2 := by
      rw [← Real.rpow_add (by norm_num : (0 : ℝ) < 1 / 2),
        show α - 1 - 1 + (1 - α) = -1 by ring, Real.rpow_neg_one]; norm_num
    have h40 : (1 / 4 : ℝ) ^ α * (1 / 4 : ℝ) ^ (1 - α) = 1 / 4 := by
      rw [← Real.rpow_add (by norm_num : (0 : ℝ) < 1 / 4), show α + (1 - α) = 1 by ring, Real.rpow_one]
    have h41 : (1 / 4 : ℝ) ^ α * (1 / 4 : ℝ) ^ (1 - α - 1) = 1 := by
      rw [← Real.rpow_add (by norm_num : (0 : ℝ) < 1 / 4), show α + (1 - α - 1) = 0 by ring, Real.rpow_zero]
    have h24 : (1 / 2 : ℝ) ^ (α - 1) * (1 / 4 : ℝ) ^ (1 - α) = (1 / 2 : ℝ) ^ (1 - α) := by
      rw [show (1 / 4 : ℝ) = (1 / 2 : ℝ) * (1 / 2 : ℝ) by norm_num,
        Real.mul_rpow (by norm_num) (by norm_num), ← mul_assoc, h20, one_mul]
    symm
    calc (1 / 2 : ℝ) ^ (1 - α) - 1
        = -1 + ((α - 1) * ((1 / 2 : ℝ) ^ (α - 1 - 1) * (1 / 2 : ℝ) ^ (1 - α)) *
            ((1 / 4 : ℝ) ^ α * (1 / 4 : ℝ) ^ (1 - α) + 1 / 4) +
            ((1 / 2 : ℝ) ^ (α - 1) * (1 / 2 : ℝ) ^ (1 - α)) *
              ((1 - α) * ((1 / 4 : ℝ) ^ α * (1 / 4 : ℝ) ^ (1 - α - 1))) +
            (1 / 2 : ℝ) ^ (α - 1) * (1 / 4 : ℝ) ^ (1 - α)) := by
          rw [h20, h21, h40, h41, h24]; ring
      _ = -1 + ((α - 1) * (1 / 2 : ℝ) ^ (α - 1 - 1) *
            ((1 / 4 : ℝ) ^ α * (1 / 2 : ℝ) ^ (1 - α) * (1 / 4 : ℝ) ^ (1 - α) +
             (1 / 4 : ℝ) * (1 / 2 : ℝ) ^ (1 - α)) +
            (1 / 2 : ℝ) ^ (α - 1) *
              ((1 / 4 : ℝ) ^ α * (1 / 2 : ℝ) ^ (1 - α) * ((1 - α) * (1 / 4 : ℝ) ^ (1 - α - 1)) +
               (1 / 4 : ℝ) ^ (1 - α))) := by ring
  -- Combine into HasDerivAt F F' 0 with F' = (2^(α-1) - 1)^2 / (α - 1) > 0
  have hdF : HasDerivAt F (((2 : ℝ) ^ (α - 1) - 1) ^ 2 / (α - 1)) 0 := by
    have hl1 := (hdg1.log (by rw [hg1_0]; norm_num)).const_mul (α / (α - 1))
    have hl2 := (hdg2.log (by rw [hg2_0]; norm_num)).const_mul (α / (α - 1))
    have hl3 := (hdg3.log (by rw [hg3_0]; norm_num)).const_mul (1 / (α - 1))
    have hcomb := (hl1.sub hl2).sub hl3
    convert hcomb using 1
    rw [hg1_0, hg2_0, hg3_0, div_one, div_one, div_one]
    have h2p : (1 / 2 : ℝ) ^ (1 - α) = (2 : ℝ) ^ (α - 1) := by
      rw [one_div, Real.inv_rpow (by norm_num : (0 : ℝ) ≤ 2),
        ← Real.rpow_neg (by norm_num : (0 : ℝ) ≤ 2), neg_sub]
    have h4p : (1 / 4 : ℝ) ^ (1 - α) = ((2 : ℝ) ^ (α - 1)) ^ 2 := by
      rw [show (1 / 4 : ℝ) = (1 / 2 : ℝ) * (1 / 2 : ℝ) by norm_num,
        Real.mul_rpow (by norm_num) (by norm_num), h2p]; ring
    rw [h2p, h4p]
    field_simp [hα0.ne', sub_ne_zero.mpr hα1]
    ring
  have hF'_pos : 0 < ((2 : ℝ) ^ (α - 1) - 1) ^ 2 / (α - 1) := by
    have h2gt1 : 1 < (2 : ℝ) ^ (α - 1) := Real.one_lt_rpow (by norm_num) (sub_pos.mpr hα)
    exact div_pos (sq_pos_of_pos (sub_pos.mpr h2gt1)) (sub_pos.mpr hα)
  -- Extract small d ∈ (0, 1/2) with F(d) > 0 from HasDerivAt F F' 0
  have htend := hasDerivAt_iff_tendsto_slope_zero.mp hdF
  have hev : ∀ᶠ d in nhdsWithin (0 : ℝ) {(0 : ℝ)}ᶜ, 0 < d⁻¹ • (F (0 + d) - F 0) :=
    htend.eventually (Ioi_mem_nhds hF'_pos)
  rw [eventually_nhdsWithin_iff, Metric.eventually_nhds_iff] at hev
  obtain ⟨ε, hε, hball⟩ := hev
  let d : ℝ := min (ε / 2) (1 / 4)
  have hd0 : 0 < d := lt_min (half_pos hε) (by norm_num)
  have hd_half : d < 1 / 2 := lt_of_le_of_lt (min_le_right _ _) (by norm_num)
  have hd_mem : d ∈ Metric.ball (0 : ℝ) ε := by
    rw [Metric.mem_ball, Real.dist_eq, sub_zero, abs_of_pos hd0]
    exact lt_of_le_of_lt (min_le_left _ _) (half_lt_self hε)
  have hslope_pos : 0 < d⁻¹ • (F (0 + d) - F 0) := hball hd_mem hd0.ne'
  rw [zero_add, hF0, sub_zero, smul_eq_mul] at hslope_pos
  have hFd_pos : 0 < F d := by
    have := mul_pos hd0 hslope_pos
    rwa [← mul_assoc, mul_inv_cancel₀ hd0.ne', one_mul] at this
  -- Relate F d back to sibsonMI_XYZ, sibsonMI_XZ, markovDiv on lawB (1/2 - d) (1/4) (1/4) d
  have hP := lawB_isProb (a := 1 / 2 - d) (b := 1 / 4) (c := 1 / 4) (d := d)
    (by linarith) (by norm_num) (by norm_num) hd0.le (by ring)
  have hXYZ := lawB_sibsonMI_XYZ (a := 1 / 2 - d) (b := 1 / 4) (c := 1 / 4) (d := d) (α := α)
    (by linarith) (by norm_num) (by norm_num) hd0 (by ring) hα0
  have hXZ := lawB_sibsonMI_XZ (a := 1 / 2 - d) (b := 1 / 4) (c := 1 / 4) (d := d) (α := α)
    (by linarith) (by norm_num) (by norm_num) hd0 (by ring) hα0
  have hD := lawB_markovDiv (a := 1 / 2 - d) (b := 1 / 4) (c := 1 / 4) (d := d) (α := α)
    (by linarith) (by norm_num) (by norm_num) hd0
  have hF_eq : F d = sibsonMI_XYZ α (lawB (1 / 2 - d) (1 / 4) (1 / 4) d) -
      sibsonMI_XZ α (lawB (1 / 2 - d) (1 / 4) (1 / 4) d) -
      markovDiv α (lawB (1 / 2 - d) (1 / 4) (1 / 4) d) := by
    rw [hXYZ, hXZ, hD]
    dsimp only [F, g1, g2, g3]
    rw [show (1 / 2 - d) + 1 / 4 = 3 / 4 - d by ring,
      show (1 / 4 : ℝ) + 1 / 4 = 1 / 2 by norm_num]
  have hbase : sibsonMI_XZ α (lawB (1 / 2 - d) (1 / 4) (1 / 4) d) +
      markovDiv α (lawB (1 / 2 - d) (1 / 4) (1 / 4) d) <
      sibsonMI_XYZ α (lawB (1 / 2 - d) (1 / 4) (1 / 4) d) := by linarith
  refine ⟨d, hd0, hd_half, hP, hbase, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · linarith [condYGivenZ_le_markovDiv hP hα0 hα1]
  · linarith [condXGivenZ_le_markovDiv hP hα0 hα1]
  · linarith [condZ_le_markovDiv hP hα0 hα1]
  · linarith [condZGivenX_le_markovDiv hP hα0 hα1]
  · linarith [condX_le_markovDiv hP hα0 hα1]
  · linarith [condZGivenY_le_markovDiv hP hα0 hα1]
  · linarith [condY_le_markovDiv hP hα0 hα1]
  · linarith [condYZJoint_le_condYGivenZ hP hα0 hα1, condYGivenZ_le_markovDiv hP hα0 hα1]

/-- Family C: 4-atom symmetric sparse relay on `Fin 3 × Fin 2 × Fin 2`
    (`P(0,1,0) = d`, `P(2,0,0) = 1/2 - d`, `P(1,1,1) = d`, `P(2,0,1) = 1/2 - d`),
    which refutes even `max_z I_α(X, Y | Z = z)` for every `α ∈ (1, ∞)`. -/
def lawC (d : ℝ) : Fin 3 × Fin 2 × Fin 2 → ℝ
  | (0, 1, 0) => d
  | (2, 0, 0) => 1 / 2 - d
  | (1, 1, 1) => d
  | (2, 0, 1) => 1 / 2 - d
  | _ => 0

lemma lawC_isProb {d : ℝ} (hd0 : 0 < d) (hd1 : d < 1 / 2) : IsProb (lawC d) := by
  refine ⟨?_, ?_⟩
  · rintro ⟨x, y, z⟩
    fin_cases x <;> fin_cases y <;> fin_cases z <;> simp [lawC] <;> linarith
  · simp_rw [Fintype.sum_prod_type]
    simp [Fin.sum_univ_three, Fin.sum_univ_two, lawC]
    ring

lemma lawC_margZ {d : ℝ} (z : Fin 2) : margZ (lawC d) z = 1 / 2 := by
  fin_cases z <;> simp [margZ, Fin.sum_univ_three, Fin.sum_univ_two, lawC]

lemma lawC_margXZ {d : ℝ} (x : Fin 3) (z : Fin 2) :
    margXZ (lawC d) (x, z) =
      match x, z with
      | 0, 0 => d
      | 1, 1 => d
      | 2, _ => 1 / 2 - d
      | _, _ => 0 := by
  fin_cases x <;> fin_cases z <;> simp [margXZ, Fin.sum_univ_two, lawC]

lemma lawC_formulas {d α : ℝ} (hd0 : 0 < d) (hd1 : d < 1 / 2) (hα0 : 0 < α) :
    sibsonMI_XYZ α (lawC d) =
      (α / (α - 1)) * Real.log (2 * d ^ (1 / α) + (1 - 2 * d) ^ (1 / α)) ∧
    sibsonMI_XZ α (lawC d) =
      (α / (α - 1)) * Real.log ((2 ^ α * d + (1 - 2 * d)) ^ (1 / α)) ∧
    maxCond α (lawC d) =
      (α / (α - 1)) * Real.log ((2 * d) ^ (1 / α) + (1 - 2 * d) ^ (1 / α)) := by
  have h12d : 0 < 1 - 2 * d := by linarith
  have hhalf : 0 < 1 / 2 - d := by linarith
  have h1 : sibsonMI_XYZ α (lawC d) =
      (α / (α - 1)) * Real.log (2 * d ^ (1 / α) + (1 - 2 * d) ^ (1 / α)) := by
    have hmA : ∀ x : Fin 3,
        margA (fun p : Fin 3 × (Fin 2 × Fin 2) => lawC d (p.1, p.2.1, p.2.2)) x =
          match x with | 0 => d | 1 => d | 2 => 1 - 2 * d := by
      intro x
      fin_cases x
      · simp [margA, Fintype.sum_prod_type, Fin.sum_univ_two, lawC]
      · simp [margA, Fintype.sum_prod_type, Fin.sum_univ_two, lawC]
      · simp [margA, Fintype.sum_prod_type, Fin.sum_univ_two, lawC]; ring
    unfold sibsonMI_XYZ sibsonMI
    simp_rw [hmA]
    rw [Fintype.sum_prod_type]
    simp only [Fin.sum_univ_two, Fin.sum_univ_three, lawC, ↓reduceIte,
      hd0.ne', hhalf.ne', add_zero, zero_add]
    have hdd : d ^ (1 - α) * d ^ α = d := by
      rw [← Real.rpow_add hd0, show 1 - α + α = 1 by ring, Real.rpow_one]
    have h2t : ((1 - 2 * d) ^ (1 - α) * (1 / 2 - d) ^ α) ^ (1 / α) =
        (1 / 2 : ℝ) * (1 - 2 * d) ^ (1 / α) := by
      rw [show 1 / 2 - d = (1 / 2 : ℝ) * (1 - 2 * d) by ring,
        Real.mul_rpow (by positivity) h12d.le,
        show (1 - 2 * d) ^ (1 - α) * ((1 / 2 : ℝ) ^ α * (1 - 2 * d) ^ α) =
          (1 / 2 : ℝ) ^ α * ((1 - 2 * d) ^ (1 - α) * (1 - 2 * d) ^ α) by ring,
        ← Real.rpow_add h12d, show 1 - α + α = 1 by ring, Real.rpow_one,
        Real.mul_rpow (Real.rpow_nonneg (by positivity) _) h12d.le,
        ← Real.rpow_mul (by positivity : (0 : ℝ) ≤ 1 / 2), mul_one_div_cancel hα0.ne', Real.rpow_one]
    rw [hdd, h2t]
    congr 2; ring
  have h2 : sibsonMI_XZ α (lawC d) =
      (α / (α - 1)) * Real.log ((2 ^ α * d + (1 - 2 * d)) ^ (1 / α)) := by
    have hmA : ∀ x : Fin 3, margA (margXZ (lawC d)) x =
        match x with | 0 => d | 1 => d | 2 => 1 - 2 * d := by
      intro x
      fin_cases x
      · simp [margA, Fin.sum_univ_two, lawC_margXZ]
      · simp [margA, Fin.sum_univ_two, lawC_margXZ]
      · simp [margA, lawC_margXZ]
    unfold sibsonMI_XZ sibsonMI
    simp_rw [hmA, lawC_margXZ]
    simp only [Fin.sum_univ_two, Fin.sum_univ_three, ↓reduceIte,
      hd0.ne', hhalf.ne', add_zero, zero_add]
    have hdd : d ^ (1 - α) * d ^ α = d := by
      rw [← Real.rpow_add hd0, show 1 - α + α = 1 by ring, Real.rpow_one]
    have h2t : (1 - 2 * d) ^ (1 - α) * (1 / 2 - d) ^ α = (1 / 2 : ℝ) ^ α * (1 - 2 * d) := by
      rw [show 1 / 2 - d = (1 / 2 : ℝ) * (1 - 2 * d) by ring,
        Real.mul_rpow (by positivity) h12d.le,
        show (1 - 2 * d) ^ (1 - α) * ((1 / 2 : ℝ) ^ α * (1 - 2 * d) ^ α) =
          (1 / 2 : ℝ) ^ α * ((1 - 2 * d) ^ (1 - α) * (1 - 2 * d) ^ α) by ring,
        ← Real.rpow_add h12d, show 1 - α + α = 1 by ring, Real.rpow_one]
    rw [hdd, h2t]
    have hsum :
        (d + (1 / 2 : ℝ) ^ α * (1 - 2 * d)) ^ (1 / α) +
          (d + (1 / 2 : ℝ) ^ α * (1 - 2 * d)) ^ (1 / α) =
        (2 ^ α * d + (1 - 2 * d)) ^ (1 / α) := by
      have h2eq : (2 : ℝ) = ((2 : ℝ) ^ α) ^ (1 / α) := by
        rw [← Real.rpow_mul (by positivity : (0 : ℝ) ≤ 2), mul_one_div_cancel hα0.ne', Real.rpow_one]
      have hmul : (2 : ℝ) ^ α * (1 / 2 : ℝ) ^ α = 1 := by
        rw [← Real.mul_rpow (by positivity) (by positivity)]; norm_num
      calc (d + (1 / 2 : ℝ) ^ α * (1 - 2 * d)) ^ (1 / α) +
            (d + (1 / 2 : ℝ) ^ α * (1 - 2 * d)) ^ (1 / α)
          = 2 * (d + (1 / 2 : ℝ) ^ α * (1 - 2 * d)) ^ (1 / α) := by ring
        _ = ((2 : ℝ) ^ α) ^ (1 / α) * (d + (1 / 2 : ℝ) ^ α * (1 - 2 * d)) ^ (1 / α) := by
            conv_lhs => arg 1; rw [h2eq]
        _ = ((2 : ℝ) ^ α * (d + (1 / 2 : ℝ) ^ α * (1 - 2 * d))) ^ (1 / α) := by
            rw [← Real.mul_rpow (by positivity) (by positivity)]
        _ = (2 ^ α * d + (1 - 2 * d)) ^ (1 / α) := by
            congr 1; rw [mul_add, ← mul_assoc, hmul, one_mul]
    rw [hsum]
  have h3 : maxCond α (lawC d) =
      (α / (α - 1)) * Real.log ((2 * d) ^ (1 / α) + (1 - 2 * d) ^ (1 / α)) := by
    have hcz : ∀ z : Fin 2, condAtZ α (lawC d) z =
        (α / (α - 1)) * Real.log ((2 * d) ^ (1 / α) + (1 - 2 * d) ^ (1 / α)) := by
      intro z
      unfold condAtZ sibsonMI
      have hmA : ∀ x : Fin 3,
          margA (fun xy : Fin 3 × Fin 2 => lawC d (xy.1, xy.2, z) / margZ (lawC d) z) x =
            match z, x with
            | 0, 0 => 2 * d
            | 1, 1 => 2 * d
            | _, 2 => 1 - 2 * d
            | _, _ => 0 := by
        intro x; fin_cases z <;> fin_cases x <;>
          simp [margA, Fin.sum_univ_two, lawC, lawC_margZ] <;> ring
      simp_rw [hmA]
      fin_cases z
      · simp only [Fin.sum_univ_two, Fin.sum_univ_three, Fin.zero_eta, lawC, lawC_margZ, zero_div, ↓reduceIte,
          show d / (1 / 2 : ℝ) = 2 * d by ring,
          show (1 / 2 - d) / (1 / 2 : ℝ) = 1 - 2 * d by ring,
          show (2 * d) ≠ 0 by linarith, h12d.ne', add_zero, zero_add]
        rw [← Real.rpow_add (by linarith : 0 < 2 * d), ← Real.rpow_add h12d,
          show 1 - α + α = 1 by ring, Real.rpow_one, Real.rpow_one, add_comm]
      · simp only [Fin.sum_univ_two, Fin.sum_univ_three, Fin.mk_one, lawC, lawC_margZ, zero_div, ↓reduceIte,
          show d / (1 / 2 : ℝ) = 2 * d by ring,
          show (1 / 2 - d) / (1 / 2 : ℝ) = 1 - 2 * d by ring,
          show (2 * d) ≠ 0 by linarith, h12d.ne', add_zero, zero_add]
        rw [← Real.rpow_add (by linarith : 0 < 2 * d), ← Real.rpow_add h12d,
          show 1 - α + α = 1 by ring, Real.rpow_one, Real.rpow_one, add_comm]
    unfold maxCond
    have hfun : (fun z : Fin 2 => if margZ (lawC d) z = 0 then 0 else condAtZ α (lawC d) z) =
        fun _ => (α / (α - 1)) * Real.log ((2 * d) ^ (1 / α) + (1 - 2 * d) ^ (1 / α)) := by
      funext z; simp [lawC_margZ, hcz z]
    rw [hfun, Finset.sup'_const]
  exact ⟨h1, h2, h3⟩

/-- **Exact Counterexample for `maxCond` at `α = 2` (`96 > 75`):**
    On `lawC (1/8)` (`3 × 2 × 2`, 4 atoms), `I_2(X, (Y, Z)) > I_2(X, Z) + max_z I_2(X, Y | Z = z)`. -/
theorem witness_maxCond_alpha_two :
    let P := lawC (1 / 8)
    sibsonMI_XZ 2 P + maxCond 2 P < sibsonMI_XYZ 2 P := by
  obtain ⟨h1, h2, h3⟩ := lawC_formulas (d := 1 / 8) (α := 2) (by norm_num) (by norm_num) (by norm_num)
  dsimp only
  rw [h1, h2, h3]
  have hc : (2 / ((2 : ℝ) - 1)) = 2 := by norm_num
  rw [hc, ← mul_add, ← Real.log_mul (by positivity) (by positivity)]
  refine mul_lt_mul_of_pos_left (Real.log_lt_log (by positivity) ?_) (by norm_num)
  -- Need: (5/4)^(1/2) * ((1/4)^(1/2) + (3/4)^(1/2)) < 2*(1/8)^(1/2) + (3/4)^(1/2)
  have h54 : (2 : ℝ) ^ (2 : ℝ) * (1 / 8 : ℝ) + (1 - 2 * (1 / 8)) = 5 / 4 := by
    rw [show (2 : ℝ) = (2 : ℕ) by norm_num, Real.rpow_natCast]; norm_num
  rw [h54, show 2 * (1 / 8 : ℝ) = 1 / 4 by norm_num, show 1 - (1 / 4 : ℝ) = 3 / 4 by norm_num]
  have hrp2 : ∀ t : ℝ, 0 ≤ t → ((t ^ (1 / 2 : ℝ)) ^ 2) = t := fun t ht => by
    rw [← Real.rpow_natCast, ← Real.rpow_mul ht]; norm_num
  have hsq1 : (1 / 4 : ℝ) ^ (1 / 2 : ℝ) = 1 / 2 := by
    rw [show (1 / 4 : ℝ) = (1 / 2 : ℝ) ^ (2 : ℝ) by norm_num,
      ← Real.rpow_mul (by norm_num : (0 : ℝ) ≤ 1 / 2)]; norm_num
  rw [hsq1]
  have hLnn : 0 ≤ (5 / 4 : ℝ) ^ (1 / 2 : ℝ) * (1 / 2 + (3 / 4 : ℝ) ^ (1 / 2 : ℝ)) := by positivity
  have hRnn : 0 ≤ 2 * (1 / 8 : ℝ) ^ (1 / 2 : ℝ) + (3 / 4 : ℝ) ^ (1 / 2 : ℝ) := by positivity
  -- Show LHS^2 < RHS^2 directly (reduces to 75 < 96!)
  have hsq_lt :
      ((5 / 4 : ℝ) ^ (1 / 2 : ℝ) * (1 / 2 + (3 / 4 : ℝ) ^ (1 / 2 : ℝ))) ^ 2 <
        (2 * (1 / 8 : ℝ) ^ (1 / 2 : ℝ) + (3 / 4 : ℝ) ^ (1 / 2 : ℝ)) ^ 2 := by
    have hL2 : ((5 / 4 : ℝ) ^ (1 / 2 : ℝ) * (1 / 2 + (3 / 4 : ℝ) ^ (1 / 2 : ℝ))) ^ 2 =
        5 / 4 + (5 / 4 : ℝ) * (3 / 4 : ℝ) ^ (1 / 2 : ℝ) := by
      rw [mul_pow, hrp2 (5 / 4) (by norm_num)]
      have h34 := hrp2 (3 / 4) (by norm_num)
      linear_combination (5 / 4 : ℝ) * h34
    have hR2 : (2 * (1 / 8 : ℝ) ^ (1 / 2 : ℝ) + (3 / 4 : ℝ) ^ (1 / 2 : ℝ)) ^ 2 =
        5 / 4 + 4 * ((1 / 8 : ℝ) ^ (1 / 2 : ℝ) * (3 / 4 : ℝ) ^ (1 / 2 : ℝ)) := by
      have h18 := hrp2 (1 / 8) (by norm_num)
      have h34 := hrp2 (3 / 4) (by norm_num)
      linear_combination 4 * h18 + h34
    rw [hL2, hR2]
    -- Need (5/4) * (3/4)^(1/2) < 4 * (1/8)^(1/2) * (3/4)^(1/2) <=> 5/4 < 4 * (1/8)^(1/2) <=> 25/16 < 2!
    have h34pos : 0 < (3 / 4 : ℝ) ^ (1 / 2 : ℝ) := by positivity
    have h54_lt : (5 / 4 : ℝ) < 4 * (1 / 8 : ℝ) ^ (1 / 2 : ℝ) := by
      have hsq : ((5 / 4 : ℝ)) ^ 2 < (4 * (1 / 8 : ℝ) ^ (1 / 2 : ℝ)) ^ 2 := by
        rw [mul_pow, hrp2 (1 / 8) (by norm_num)]; norm_num
      nlinarith [Real.rpow_nonneg (by norm_num : (0 : ℝ) ≤ 1 / 8) (1 / 2 : ℝ)]
    nlinarith
  nlinarith

/-- **Universal Continuous-`α` Refutation of `maxCond` for EVERY `α ∈ (1, ∞)`:**
    On `lawC d` (`3 × 2 × 2`, 4 atoms), as `d → 0+`, `2 > 2^(1/α)` forces
    `I_α(X, (Y, Z)) > I_α(X, Z) + max_z I_α(X, Y | Z = z)` for every real `α > 1`. -/
theorem refute_maxCond_all_alpha_gt_one {α : ℝ} (hα : 1 < α) :
    ∃ d : ℝ, 0 < d ∧ d < 1 / 2 ∧
      IsProb (lawC d) ∧ sibsonMI_XZ α (lawC d) + maxCond α (lawC d) < sibsonMI_XYZ α (lawC d) := by
  have hα0 : 0 < α := by linarith
  -- Compare (2^α d + 1 - 2d)^(1/α) * ((2d)^(1/α) + (1 - 2d)^(1/α)) vs 2 d^(1/α) + (1 - 2d)^(1/α).
  -- Change variable u = d^(1/α) > 0, so d = u^α! Wait: even simpler, compare via elementary bounds!
  -- Since (2^α d + 1 - 2d)^(1/α) ≤ 1 + ((2^α - 2)/α) d (by concavity of x ↦ x^(1/α) at x = 1)
  -- and (1 - 2d)^(1/α) ≤ 1, we only need:
  --   (1 + C * d) * (2^(1/α) * d^(1/α) + (1 - 2d)^(1/α)) < 2 * d^(1/α) + (1 - 2d)^(1/α)
  -- <=> C * d * (2^(1/α) * d^(1/α) + (1 - 2d)^(1/α)) < (2 - 2^(1/α)) * d^(1/α)
  -- <=> C * d^(1 - 1/α) * (2^(1/α) * d^(1/α) + (1 - 2d)^(1/α)) < 2 - 2^(1/α)!
  -- Since 1 - 1/α > 0 and 2 - 2^(1/α) > 0, choosing tiny d > 0 makes LHS arbitrarily small!
  have h2lt : (2 : ℝ) ^ (1 / α) < 2 := by
    have hinv : 1 / α < 1 := (div_lt_one hα0).mpr hα
    calc (2 : ℝ) ^ (1 / α) < (2 : ℝ) ^ (1 : ℝ) := Real.rpow_lt_rpow_of_exponent_lt (by norm_num) hinv
      _ = 2 := Real.rpow_one 2
  have hgap : 0 < 2 - (2 : ℝ) ^ (1 / α) := sub_pos.mpr h2lt
  let C : ℝ := 2 ^ α
  have hCpos : 0 < C := by positivity
  -- Choose d > 0 so that d < 1/4 AND d^(1 - 1/α) < (2 - 2^(1/α)) / (3 * C)
  have hexp_pos : 0 < (α - 1) / α := div_pos (sub_pos.mpr hα) hα0
  let δ : ℝ := (2 - (2 : ℝ) ^ (1 / α)) / (3 * C)
  have hδpos : 0 < δ := div_pos hgap (by positivity)
  let d : ℝ := min (1 / 4) ((min (δ / 2) (1 / 2)) ^ (α / (α - 1)))
  have hd0 : 0 < d := lt_min (by norm_num) (Real.rpow_pos_of_pos (lt_min (half_pos hδpos) (by norm_num)) _)
  have hd_quarter : d ≤ 1 / 4 := min_le_left _ _
  have hd_half : d < 1 / 2 := by linarith
  have hd_pow : d ^ ((α - 1) / α) < δ := by
    have hle : d ≤ (min (δ / 2) (1 / 2)) ^ (α / (α - 1)) := min_le_right _ _
    have h1 : d ^ ((α - 1) / α) ≤ ((min (δ / 2) (1 / 2)) ^ (α / (α - 1))) ^ ((α - 1) / α) :=
      Real.rpow_le_rpow hd0.le hle hexp_pos.le
    rw [← Real.rpow_mul (le_of_lt (lt_min (half_pos hδpos) (by norm_num))),
      show α / (α - 1) * ((α - 1) / α) = 1 by field_simp [hα0.ne', (sub_pos.mpr hα).ne'],
      Real.rpow_one] at h1
    exact lt_of_le_of_lt h1 (lt_of_le_of_lt (min_le_left _ _) (half_lt_self hδpos))
  refine ⟨d, hd0, hd_half, lawC_isProb hd0 hd_half, ?_⟩
  obtain ⟨h1, h2, h3⟩ := lawC_formulas hd0 hd_half hα0
  rw [h1, h2, h3]
  have h12d_pos : 0 < 1 - 2 * d := by linarith
  have hcpos : 0 < α / (α - 1) := div_pos hα0 (sub_pos.mpr hα)
  rw [← mul_add, ← Real.log_mul (by positivity) (by positivity)]
  refine mul_lt_mul_of_pos_left (Real.log_lt_log (by positivity) ?_) hcpos
  -- Bound (2^α * d + (1 - 2*d))^(1/α) ≤ 1 + C * d (since 1/α < 1 and (1 + t)^(1/α) ≤ 1 + t for t ≥ 0!)
  have hbase_ge1 : 1 ≤ 2 ^ α * d + (1 - 2 * d) := by
    have h2ge2 : (2 : ℝ) ≤ 2 ^ α := by
      calc (2 : ℝ) = (2 : ℝ) ^ (1 : ℝ) := (Real.rpow_one 2).symm
        _ ≤ (2 : ℝ) ^ α := Real.rpow_le_rpow_of_exponent_le (by norm_num) hα.le
    nlinarith
  have hfac_le : (2 ^ α * d + (1 - 2 * d)) ^ (1 / α) ≤ 1 + C * d := by
    have hle1 : (2 ^ α * d + (1 - 2 * d)) ^ (1 / α) ≤ (2 ^ α * d + (1 - 2 * d)) ^ (1 : ℝ) :=
      Real.rpow_le_rpow_of_exponent_le hbase_ge1 (div_le_one_of_le₀ hα.le hα0.le)
    rw [Real.rpow_one] at hle1
    change (2 ^ α * d + (1 - 2 * d)) ^ (1 / α) ≤ 1 + 2 ^ α * d
    linarith
  have hsum_le3 : (2 * d) ^ (1 / α) + (1 - 2 * d) ^ (1 / α) ≤ 3 := by
    have h2d_le1 : 2 * d ≤ 1 := by linarith
    have ha : (2 * d) ^ (1 / α) ≤ 1 := Real.rpow_le_one (by linarith) h2d_le1 (by positivity)
    have hb : (1 - 2 * d) ^ (1 / α) ≤ 1 := Real.rpow_le_one h12d_pos.le (by linarith) (by positivity)
    linarith
  have h2d_split : (2 * d) ^ (1 / α) = (2 : ℝ) ^ (1 / α) * d ^ (1 / α) :=
    Real.mul_rpow (by norm_num) hd0.le
  have hd_split : d = d ^ ((α - 1) / α) * d ^ (1 / α) := by
    rw [← Real.rpow_add hd0, show (α - 1) / α + 1 / α = 1 by field_simp [hα0.ne']; ring, Real.rpow_one]
  have hstep1 : (2 ^ α * d + (1 - 2 * d)) ^ (1 / α) *
      ((2 * d) ^ (1 / α) + (1 - 2 * d) ^ (1 / α)) ≤
      (1 + C * d) * ((2 * d) ^ (1 / α) + (1 - 2 * d) ^ (1 / α)) :=
    mul_le_mul_of_nonneg_right hfac_le (by positivity)
  have hstep2 : C * d * ((2 * d) ^ (1 / α) + (1 - 2 * d) ^ (1 / α)) ≤ 3 * C * d := by
    have := mul_le_mul_of_nonneg_left hsum_le3 (mul_nonneg hCpos.le hd0.le)
    linarith
  have hstep3 : 3 * C * d < (2 - (2 : ℝ) ^ (1 / α)) * d ^ (1 / α) := by
    conv_lhs => rw [hd_split]
    have hmul : 3 * C * d ^ ((α - 1) / α) < 2 - (2 : ℝ) ^ (1 / α) := by
      have := mul_lt_mul_of_pos_left hd_pow (by positivity : 0 < 3 * C)
      dsimp [δ] at this
      rwa [mul_div_cancel₀ _ (by positivity : 3 * C ≠ 0)] at this
    have hdp : 0 < d ^ (1 / α) := Real.rpow_pos_of_pos hd0 _
    nlinarith
  rw [h2d_split] at hstep1 hstep2 ⊢
  linarith

/-! ## Part 4: Complete Classification at `α = ∞` (Proved Theorems, Binary-`X` Dichotomy, Refutations) -/

/-- Conditional probabilities and Radon–Nikodym ratio for `α = ∞` (maximal leakage regime). -/
def condP_YZ_given_X {X Y Z : Type*} [Fintype Y] [Fintype Z] (P : X × Y × Z → ℝ)
    (x : X) (y : Y) (z : Z) : ℝ :=
  if margX P x = 0 then 0 else P (x, y, z) / margX P x

def condP_Z_given_X {X Y Z : Type*} [Fintype Y] [Fintype Z] (P : X × Y × Z → ℝ)
    (x : X) (z : Z) : ℝ :=
  if margX P x = 0 then 0 else margXZ P (x, z) / margX P x

def condP_Y_given_XZ {X Y Z : Type*} [Fintype Y] (P : X × Y × Z → ℝ)
    (x : X) (y : Y) (z : Z) : ℝ :=
  if margXZ P (x, z) = 0 then 0 else P (x, y, z) / margXZ P (x, z)

def condP_X_given_YZ {X Y Z : Type*} [Fintype X] (P : X × Y × Z → ℝ)
    (x : X) (y : Y) (z : Z) : ℝ :=
  if margYZ P (y, z) = 0 then 0 else P (x, y, z) / margYZ P (y, z)

def ratioPM {X Y Z : Type*} [Fintype X] [Fintype Y] (P : X × Y × Z → ℝ)
    (x : X) (y : Y) (z : Z) : ℝ :=
  if P (x, y, z) = 0 then 0 else P (x, y, z) / markovRef P (x, y, z)

/-- Exponential `α = ∞` Sibson mutual informations `exp(I_∞(X, (Y, Z)))` and `exp(I_∞(X, Z))`. -/
def expIInf_XYZ {X Y Z : Type*} [Fintype X] [Fintype Y] [Fintype Z] [Nonempty X]
    (P : X × Y × Z → ℝ) : ℝ :=
  ∑ z : Z, ∑ y : Y, Finset.univ.sup' Finset.univ_nonempty (fun x => condP_YZ_given_X P x y z)

def expIInf_XZ {X Y Z : Type*} [Fintype X] [Fintype Y] [Fintype Z] [Nonempty X]
    (P : X × Y × Z → ℝ) : ℝ :=
  ∑ z : Z, Finset.univ.sup' Finset.univ_nonempty (fun x => condP_Z_given_X P x z)

/-- Exponential `α = ∞` limits of all Section 6 conditional variants. -/
def expCondInf_YGivenZ {X Y Z : Type*} [Fintype X] [Fintype Y] [Fintype Z] [Nonempty X] [Nonempty Z]
    (P : X × Y × Z → ℝ) : ℝ :=
  Finset.univ.sup' Finset.univ_nonempty (fun z =>
    if margZ P z = 0 then 0 else
      ∑ y : Y, Finset.univ.sup' Finset.univ_nonempty (fun x => condP_Y_given_XZ P x y z))

def expMarkovDivInf {X Y Z : Type*} [Fintype X] [Fintype Y] [Fintype Z]
    [Nonempty X] [Nonempty Y] [Nonempty Z] (P : X × Y × Z → ℝ) : ℝ :=
  Finset.univ.sup' Finset.univ_nonempty (fun t : X × Y × Z => ratioPM P t.1 t.2.1 t.2.2)

def expCondInf_XGivenZ {X Y Z : Type*} [Fintype X] [Fintype Y] [Fintype Z] [Nonempty Y] [Nonempty Z]
    (P : X × Y × Z → ℝ) : ℝ :=
  Finset.univ.sup' Finset.univ_nonempty (fun z =>
    if margZ P z = 0 then 0 else
      ∑ x : X, Finset.univ.sup' Finset.univ_nonempty (fun y => condP_X_given_YZ P x y z))

def expCondInf_Z {X Y Z : Type*} [Fintype X] [Fintype Y] [Fintype Z] [Nonempty X] [Nonempty Y]
    (P : X × Y × Z → ℝ) : ℝ :=
  ∑ z : Z, margZ P z *
    Finset.univ.sup' Finset.univ_nonempty (fun xy : X × Y => ratioPM P xy.1 xy.2 z)

def expCondInf_ZGivenX {X Y Z : Type*} [Fintype X] [Fintype Y] [Fintype Z] [Nonempty X] [Nonempty Y]
    (P : X × Y × Z → ℝ) : ℝ :=
  Finset.univ.sup' Finset.univ_nonempty (fun x =>
    if margX P x = 0 then 0 else
      ∑ z : Z, condP_Z_given_X P x z *
        Finset.univ.sup' Finset.univ_nonempty (fun y => ratioPM P x y z))

def expCondInf_X {X Y Z : Type*} [Fintype X] [Fintype Y] [Fintype Z] [Nonempty Y] [Nonempty Z]
    (P : X × Y × Z → ℝ) : ℝ :=
  ∑ x : X, margX P x *
    Finset.univ.sup' Finset.univ_nonempty (fun yz : Y × Z => ratioPM P x yz.1 yz.2)

def expCondInf_ZGivenY {X Y Z : Type*} [Fintype X] [Fintype Y] [Fintype Z] [Nonempty X] [Nonempty Y]
    (P : X × Y × Z → ℝ) : ℝ :=
  Finset.univ.sup' Finset.univ_nonempty (fun y =>
    if margY P y = 0 then 0 else
      ∑ z : Z, (margYZ P (y, z) / margY P y) *
        Finset.univ.sup' Finset.univ_nonempty (fun x => ratioPM P x y z))

def expCondInf_Y {X Y Z : Type*} [Fintype X] [Fintype Y] [Fintype Z] [Nonempty X] [Nonempty Z]
    (P : X × Y × Z → ℝ) : ℝ :=
  ∑ y : Y, margY P y *
    Finset.univ.sup' Finset.univ_nonempty (fun xz : X × Z => ratioPM P xz.1 y xz.2)

def expCondInf_YZJoint {X Y Z : Type*} [Fintype X] [Fintype Y] [Fintype Z] [Nonempty X]
    (P : X × Y × Z → ℝ) : ℝ :=
  ∑ z : Z, margZ P z *
    (if margZ P z = 0 then 0 else
      ∑ y : Y, Finset.univ.sup' Finset.univ_nonempty (fun x => condP_Y_given_XZ P x y z))

def expCondInf_XZJoint {X Y Z : Type*} [Fintype X] [Fintype Y] [Fintype Z] [Nonempty Y]
    (P : X × Y × Z → ℝ) : ℝ :=
  ∑ z : Z, margZ P z *
    (if margZ P z = 0 then 0 else
      ∑ x : X, Finset.univ.sup' Finset.univ_nonempty (fun y => condP_X_given_YZ P x y z))

def expCondInf_diffXZY {X Y Z : Type*} [Fintype X] [Fintype Y] [Fintype Z] [Nonempty X] [Nonempty Z]
    (P : X × Y × Z → ℝ) : ℝ :=
  (∑ y : Y, Finset.univ.sup' Finset.univ_nonempty (fun xz : X × Z => condP_Y_given_XZ P xz.1 y xz.2)) /
  (∑ y : Y, Finset.univ.sup' Finset.univ_nonempty (fun z : Z =>
    if margZ P z = 0 then 0 else margYZ P (y, z) / margZ P z))

lemma condP_nonneg {X Y Z : Type*} [Fintype Y] [Fintype Z] {P : X × Y × Z → ℝ}
    (hP : ∀ t, 0 ≤ P t) (x : X) (y : Y) (z : Z) :
    0 ≤ condP_YZ_given_X P x y z ∧ 0 ≤ condP_Z_given_X P x z ∧ 0 ≤ condP_Y_given_XZ P x y z := by
  refine ⟨?_, ?_, ?_⟩
  · unfold condP_YZ_given_X; split_ifs; exact le_rfl; exact div_nonneg (hP _) (margX_nonneg hP x)
  · unfold condP_Z_given_X; split_ifs; exact le_rfl; exact div_nonneg (margXZ_nonneg hP _) (margX_nonneg hP x)
  · unfold condP_Y_given_XZ; split_ifs; exact le_rfl; exact div_nonneg (hP _) (margXZ_nonneg hP _)

lemma condP_Z_given_X_nonneg {X Y Z : Type*} [Fintype X] [Fintype Y] [Fintype Z]
    {P : X × Y × Z → ℝ} (hP : ∀ t, 0 ≤ P t) (x : X) (z : Z) :
    0 ≤ condP_Z_given_X P x z := by
  unfold condP_Z_given_X
  split_ifs
  · exact le_rfl
  · exact div_nonneg (margXZ_nonneg hP (x, z)) (margX_nonneg hP x)

lemma condP_factor {X Y Z : Type*} [Fintype Y] [Fintype Z] {P : X × Y × Z → ℝ}
    (hP : ∀ t, 0 ≤ P t) (x : X) (y : Y) (z : Z) :
    condP_YZ_given_X P x y z = condP_Z_given_X P x z * condP_Y_given_XZ P x y z := by
  unfold condP_YZ_given_X condP_Z_given_X condP_Y_given_XZ
  by_cases hx : margX P x = 0
  · simp [hx]
  · by_cases hxz : margXZ P (x, z) = 0
    · have hp0 : P (x, y, z) = 0 := by
        by_contra hne
        exact (pos_margXZ_of_pos hP (lt_of_le_of_ne (hP _) (Ne.symm hne))).ne' hxz
      simp [hx, hxz, hp0]
    · simp only [hx, hxz, ↓reduceIte]
      field_simp [hx, hxz]

lemma condP_Y_given_XZ_eq_mul_ratio {X Y Z : Type*} [Fintype X] [Fintype Y] {P : X × Y × Z → ℝ}
    (hP : ∀ t, 0 ≤ P t) (x : X) (y : Y) (z : Z) :
    condP_Y_given_XZ P x y z =
      (if margZ P z = 0 then 0 else margYZ P (y, z) / margZ P z) * ratioPM P x y z := by
  unfold condP_Y_given_XZ ratioPM
  by_cases hp : P (x, y, z) = 0
  · simp [hp]
  · have htp : 0 < P (x, y, z) := lt_of_le_of_ne (hP _) (Ne.symm hp)
    have hxz := pos_margXZ_of_pos hP htp
    have hyz := pos_margYZ_of_pos hP htp
    have hz := pos_margZ_of_pos hP htp
    simp only [hp, hxz.ne', hz.ne', ↓reduceIte, markovRef]
    field_simp [hxz.ne', hyz.ne', hz.ne']

lemma expIInf_XZ_ge_one {X Y Z : Type*} [Fintype X] [Fintype Y] [Fintype Z] [Nonempty X]
    {P : X × Y × Z → ℝ} (hP : IsProb P) : 1 ≤ expIInf_XZ P := by
  obtain ⟨⟨x, y, z⟩, hp⟩ := exists_pos_of_isProb hP
  have hx := pos_margX_of_pos hP.1 hp
  calc (1 : ℝ) = ∑ z' : Z, condP_Z_given_X P x z' := by
        simp only [condP_Z_given_X, hx.ne', ↓reduceIte]
        rw [← Finset.sum_div, sum_margXZ_eq_margX, div_self hx.ne']
    _ ≤ expIInf_XZ P := Finset.sum_le_sum fun z' _ =>
        Finset.le_sup' (f := fun x' => condP_Z_given_X P x' z') (Finset.mem_univ x)

lemma expIInf_XYZ_pos {X Y Z : Type*} [Fintype X] [Fintype Y] [Fintype Z] [Nonempty X]
    {P : X × Y × Z → ℝ} (hP : IsProb P) : 0 < expIInf_XYZ P := by
  obtain ⟨⟨x, y, z⟩, hp⟩ := exists_pos_of_isProb hP
  have hx := pos_margX_of_pos hP.1 hp
  have h1 : 0 < condP_YZ_given_X P x y z := by
    simp only [condP_YZ_given_X, hx.ne', ↓reduceIte]; exact div_pos hp hx
  have h2 : condP_YZ_given_X P x y z ≤
      Finset.univ.sup' Finset.univ_nonempty (fun x' => condP_YZ_given_X P x' y z) :=
    Finset.le_sup' (f := fun x' => condP_YZ_given_X P x' y z) (Finset.mem_univ x)
  have hnn : ∀ z' y', 0 ≤ Finset.univ.sup' Finset.univ_nonempty (fun x' => condP_YZ_given_X P x' y' z') :=
    fun z' y' => le_trans (condP_nonneg hP.1 x y' z').1
      (Finset.le_sup' (f := fun x' => condP_YZ_given_X P x' y' z') (Finset.mem_univ x))
  have h3 := Finset.single_le_sum (f := fun y' =>
    Finset.univ.sup' Finset.univ_nonempty (fun x' => condP_YZ_given_X P x' y' z))
    (fun y' _ => hnn z y') (Finset.mem_univ y)
  have h4 := Finset.single_le_sum (f := fun z' => ∑ y' : Y,
    Finset.univ.sup' Finset.univ_nonempty (fun x' => condP_YZ_given_X P x' y' z'))
    (fun z' _ => Finset.sum_nonneg fun y' _ => hnn z' y') (Finset.mem_univ z)
  unfold expIInf_XYZ
  linarith

/-- **PROVED THEOREM (`α = ∞`, `I_∞^{Y|Z}`):**
    Conditional maximal leakage satisfies the chain rule for all finite alphabets `(X, Y, Z)`
    and all joint distributions `P`:
    `I_∞(X, (Y, Z)) ≤ I_∞(X, Z) + I_∞^{Y|Z}(X, Y | Z)`. -/
theorem chain_rule_alpha_inf_Y_given_Z {X Y Z : Type*} [Fintype X] [Fintype Y] [Fintype Z]
    [Nonempty X] [Nonempty Z] {P : X × Y × Z → ℝ} (hP : IsProb P) :
    expIInf_XYZ P ≤ expIInf_XZ P * expCondInf_YGivenZ P ∧
    Real.log (expIInf_XYZ P) ≤ Real.log (expIInf_XZ P) + Real.log (expCondInf_YGivenZ P) := by
  have hexp : expIInf_XYZ P ≤ expIInf_XZ P * expCondInf_YGivenZ P := by
    unfold expIInf_XYZ expIInf_XZ
    rw [Finset.sum_mul]
    refine Finset.sum_le_sum fun z _ => ?_
    by_cases hz : margZ P z = 0
    · have h0 : ∑ y : Y, Finset.univ.sup' Finset.univ_nonempty (fun x => condP_YZ_given_X P x y z) = 0 := by
        refine Finset.sum_eq_zero fun y _ => le_antisymm ?_ ?_
        · refine Finset.sup'_le _ _ fun x _ => ?_
          have hp0 : P (x, y, z) = 0 := by
            by_contra hne
            exact (pos_margZ_of_pos hP.1 (lt_of_le_of_ne (hP.1 _) (Ne.symm hne))).ne' hz
          simp [condP_YZ_given_X, hp0]
        · obtain ⟨x0⟩ := ‹Nonempty X›
          exact le_trans (condP_nonneg hP.1 x0 y z).1
            (Finset.le_sup' (f := fun x => condP_YZ_given_X P x y z) (Finset.mem_univ x0))
      rw [h0]
      obtain ⟨x0⟩ := ‹Nonempty X›
      have h1 : 0 ≤ Finset.univ.sup' Finset.univ_nonempty (fun x => condP_Z_given_X P x z) :=
        le_trans (condP_Z_given_X_nonneg hP.1 x0 z)
          (Finset.le_sup' (f := fun x => condP_Z_given_X P x z) (Finset.mem_univ x0))
      have h2 : 0 ≤ expCondInf_YGivenZ P := by
        have hz0 : (if margZ P z = 0 then 0 else ∑ y : Y,
            Finset.univ.sup' Finset.univ_nonempty (fun x => condP_Y_given_XZ P x y z)) = 0 := by
          simp [hz]
        calc (0 : ℝ) = if margZ P z = 0 then 0 else ∑ y : Y,
              Finset.univ.sup' Finset.univ_nonempty (fun x => condP_Y_given_XZ P x y z) := hz0.symm
          _ ≤ expCondInf_YGivenZ P := Finset.le_sup' (f := fun z' =>
              if margZ P z' = 0 then 0 else ∑ y : Y,
                Finset.univ.sup' Finset.univ_nonempty (fun x => condP_Y_given_XZ P x y z'))
              (Finset.mem_univ z)
      exact mul_nonneg h1 h2
    · let Mz : ℝ := Finset.univ.sup' Finset.univ_nonempty (fun x => condP_Z_given_X P x z)
      have hMz_nn : 0 ≤ Mz := by
        obtain ⟨x0⟩ := ‹Nonempty X›
        exact le_trans (condP_Z_given_X_nonneg hP.1 x0 z)
          (Finset.le_sup' (f := fun x => condP_Z_given_X P x z) (Finset.mem_univ x0))
      have hstep1 : ∑ y : Y, Finset.univ.sup' Finset.univ_nonempty (fun x => condP_YZ_given_X P x y z) ≤
          Mz * ∑ y : Y, Finset.univ.sup' Finset.univ_nonempty (fun x => condP_Y_given_XZ P x y z) := by
        rw [Finset.mul_sum]
        refine Finset.sum_le_sum fun y _ => ?_
        refine Finset.sup'_le _ _ fun x _ => ?_
        rw [condP_factor hP.1 x y z]
        exact mul_le_mul
          (Finset.le_sup' (f := fun x' => condP_Z_given_X P x' z) (Finset.mem_univ x))
          (Finset.le_sup' (f := fun x' => condP_Y_given_XZ P x' y z) (Finset.mem_univ x))
          (condP_nonneg hP.1 x y z).2.2 hMz_nn
      have hstep2 : ∑ y : Y, Finset.univ.sup' Finset.univ_nonempty (fun x => condP_Y_given_XZ P x y z) ≤
          expCondInf_YGivenZ P := by
        calc ∑ y : Y, Finset.univ.sup' Finset.univ_nonempty (fun x => condP_Y_given_XZ P x y z)
            = if margZ P z = 0 then 0 else ∑ y : Y,
                Finset.univ.sup' Finset.univ_nonempty (fun x => condP_Y_given_XZ P x y z) := by simp [hz]
          _ ≤ expCondInf_YGivenZ P := Finset.le_sup' (f := fun z' =>
                if margZ P z' = 0 then 0 else ∑ y : Y,
                  Finset.univ.sup' Finset.univ_nonempty (fun x => condP_Y_given_XZ P x y z'))
              (Finset.mem_univ z)
      exact le_trans hstep1 (mul_le_mul_of_nonneg_left hstep2 hMz_nn)
  refine ⟨hexp, ?_⟩
  have hpos_xyz := expIInf_XYZ_pos hP
  have hpos_xz : 0 < expIInf_XZ P := lt_of_lt_of_le zero_lt_one (expIInf_XZ_ge_one hP)
  have hpos_c : 0 < expCondInf_YGivenZ P := by
    by_contra h
    have hle0 : expCondInf_YGivenZ P ≤ 0 := not_lt.mp h
    have := mul_nonpos_of_nonneg_of_nonpos hpos_xz.le hle0
    linarith
  rw [← Real.log_mul hpos_xz.ne' hpos_c.ne']
  exact Real.log_le_log hpos_xyz hexp

/-- **PROVED THEOREM (`α = ∞`, `D_∞(P ‖ M)`):**
    `I_∞^{Y|Z}(X, Y | Z) ≤ D_∞(P ‖ M)`, so `D_∞(P ‖ M)` also satisfies the `α = ∞` chain rule. -/
theorem chain_rule_alpha_inf_markovDiv {X Y Z : Type*} [Fintype X] [Fintype Y] [Fintype Z]
    [Nonempty X] [Nonempty Y] [Nonempty Z] {P : X × Y × Z → ℝ} (hP : IsProb P) :
    expCondInf_YGivenZ P ≤ expMarkovDivInf P ∧
    Real.log (expIInf_XYZ P) ≤ Real.log (expIInf_XZ P) + Real.log (expMarkovDivInf P) := by
  have hD_nn : 0 ≤ expMarkovDivInf P := by
    obtain ⟨x0⟩ := ‹Nonempty X›; obtain ⟨y0⟩ := ‹Nonempty Y›; obtain ⟨z0⟩ := ‹Nonempty Z›
    have h0 : 0 ≤ ratioPM P x0 y0 z0 := by
      unfold ratioPM; split_ifs with hp
      · exact le_rfl
      · have htp : 0 < P (x0, y0, z0) := lt_of_le_of_ne (hP.1 _) (Ne.symm hp)
        exact div_nonneg htp.le (markovRef_pos_of_pos hP.1 htp).le
    exact le_trans h0 (Finset.le_sup' (f := fun t : X × Y × Z => ratioPM P t.1 t.2.1 t.2.2)
      (Finset.mem_univ (x0, y0, z0)))
  have hle : expCondInf_YGivenZ P ≤ expMarkovDivInf P := by
    refine Finset.sup'_le _ _ fun z _ => ?_
    split_ifs with hz
    · exact hD_nn
    · calc ∑ y : Y, Finset.univ.sup' Finset.univ_nonempty (fun x => condP_Y_given_XZ P x y z)
          ≤ ∑ y : Y, (margYZ P (y, z) / margZ P z) * expMarkovDivInf P := by
            refine Finset.sum_le_sum fun y _ => Finset.sup'_le _ _ fun x _ => ?_
            rw [condP_Y_given_XZ_eq_mul_ratio hP.1 x y z, ite_eq_right (fun h => absurd h hz)]
            exact mul_le_mul_of_nonneg_left
              (Finset.le_sup' (f := fun t : X × Y × Z => ratioPM P t.1 t.2.1 t.2.2)
                (Finset.mem_univ (x, y, z)))
              (div_nonneg (margYZ_nonneg hP.1 _) (margZ_nonneg hP.1 z))
        _ = (∑ y : Y, margYZ P (y, z) / margZ P z) * expMarkovDivInf P := (Finset.sum_mul _ _ _).symm
        _ = expMarkovDivInf P := by rw [← Finset.sum_div, sum_margYZ_eq_margZ, div_self hz, one_mul]
  have hY := chain_rule_alpha_inf_Y_given_Z hP
  refine ⟨hle, ?_⟩
  have hpos_y : 0 < expCondInf_YGivenZ P := by
    have hpos_xyz := expIInf_XYZ_pos hP
    have hpos_xz : 0 < expIInf_XZ P := lt_of_lt_of_le zero_lt_one (expIInf_XZ_ge_one hP)
    by_contra h
    have := mul_nonpos_of_nonneg_of_nonpos hpos_xz.le (not_lt.mp h)
    linarith [hY.1]
  linarith [hY.2, Real.log_le_log hpos_y hle]

/-- Universal `α = ∞` dominance inequalities: `I_∞^{YZ} ≤ I_∞^Z, I_∞^Y, I_∞^{Z|Y}` for all finite `(X,Y,Z)`. -/
theorem alpha_inf_YZJoint_le_Z_Y_ZGivenY {X Y Z : Type*} [Fintype X] [Fintype Y] [Fintype Z]
    [Nonempty X] [Nonempty Y] [Nonempty Z] {P : X × Y × Z → ℝ} (hP : IsProb P) :
    expCondInf_YZJoint P ≤ expCondInf_Z P ∧
    expCondInf_YZJoint P ≤ expCondInf_Y P ∧
    expCondInf_YZJoint P ≤ expCondInf_ZGivenY P := by
  -- Express expCondInf_YZJoint P = ∑ z, ∑ y, margYZ P (y, z) * sup'_x (ratioPM P x y z)
  have hYZ_eq : expCondInf_YZJoint P =
      ∑ z : Z, ∑ y : Y, margYZ P (y, z) *
        Finset.univ.sup' Finset.univ_nonempty (fun x => ratioPM P x y z) := by
    unfold expCondInf_YZJoint
    refine Finset.sum_congr rfl fun z _ => ?_
    by_cases hz : margZ P z = 0
    · simp only [hz, ↓reduceIte, mul_zero]
      symm
      refine Finset.sum_eq_zero fun y _ => ?_
      have hyz0 : margYZ P (y, z) = 0 := by
        have hle := Finset.single_le_sum (f := fun y' => margYZ P (y', z))
          (fun y' _ => margYZ_nonneg hP.1 _) (Finset.mem_univ y)
        rw [sum_margYZ_eq_margZ, hz] at hle
        exact le_antisymm hle (margYZ_nonneg hP.1 _)
      rw [hyz0, zero_mul]
    · have hzpos : 0 < margZ P z := lt_of_le_of_ne (margZ_nonneg hP.1 z) (Ne.symm hz)
      simp only [hz, ↓reduceIte, Finset.mul_sum]
      refine Finset.sum_congr rfl fun y _ => ?_
      have hyz_nn : 0 ≤ margYZ P (y, z) := margYZ_nonneg hP.1 _
      have hsup : Finset.univ.sup' Finset.univ_nonempty (fun x => condP_Y_given_XZ P x y z) =
          (margYZ P (y, z) / margZ P z) *
            Finset.univ.sup' Finset.univ_nonempty (fun x => ratioPM P x y z) := by
        refine le_antisymm ?_ ?_
        · refine Finset.sup'_le _ _ fun x _ => ?_
          rw [condP_Y_given_XZ_eq_mul_ratio hP.1 x y z, ite_eq_right (fun h => absurd h hz)]
          exact mul_le_mul_of_nonneg_left
            (Finset.le_sup' (f := fun x' => ratioPM P x' y z) (Finset.mem_univ x))
            (div_nonneg hyz_nn hzpos.le)
        · by_cases hyz0 : margYZ P (y, z) = 0
          · simp only [hyz0, zero_div, zero_mul]
            obtain ⟨x0⟩ := ‹Nonempty X›
            exact le_trans (condP_nonneg hP.1 x0 y z).2.2
              (Finset.le_sup' (f := fun x => condP_Y_given_XZ P x y z) (Finset.mem_univ x0))
          · have hyzpos : 0 < margYZ P (y, z) := lt_of_le_of_ne hyz_nn (Ne.symm hyz0)
            have hfac : 0 < margYZ P (y, z) / margZ P z := div_pos hyzpos hzpos
            rw [← le_div_iff₀' hfac]
            refine Finset.sup'_le _ _ fun x _ => ?_
            rw [le_div_iff₀' hfac]
            have := Finset.le_sup' (f := fun x' => condP_Y_given_XZ P x' y z) (Finset.mem_univ x)
            rwa [condP_Y_given_XZ_eq_mul_ratio hP.1 x y z, ite_eq_right (fun h => absurd h hz)] at this
      rw [hsup, ← mul_assoc, mul_div_cancel₀ _ hz]
  refine ⟨?_, ?_, ?_⟩
  · -- YZJoint ≤ Z
    rw [hYZ_eq]
    unfold expCondInf_Z
    refine Finset.sum_le_sum fun z _ => ?_
    calc ∑ y : Y, margYZ P (y, z) * Finset.univ.sup' Finset.univ_nonempty (fun x => ratioPM P x y z)
        ≤ ∑ y : Y, margYZ P (y, z) *
            Finset.univ.sup' Finset.univ_nonempty (fun xy : X × Y => ratioPM P xy.1 xy.2 z) := by
          refine Finset.sum_le_sum fun y _ => mul_le_mul_of_nonneg_left ?_ (margYZ_nonneg hP.1 _)
          exact Finset.sup'_le _ _ fun x _ =>
            Finset.le_sup' (f := fun xy : X × Y => ratioPM P xy.1 xy.2 z) (Finset.mem_univ (x, y))
      _ = margZ P z * Finset.univ.sup' Finset.univ_nonempty (fun xy : X × Y => ratioPM P xy.1 xy.2 z) := by
          rw [← Finset.sum_mul, sum_margYZ_eq_margZ]
  · -- YZJoint ≤ Y
    rw [hYZ_eq, Finset.sum_comm]
    unfold expCondInf_Y
    refine Finset.sum_le_sum fun y _ => ?_
    calc ∑ z : Z, margYZ P (y, z) * Finset.univ.sup' Finset.univ_nonempty (fun x => ratioPM P x y z)
        ≤ ∑ z : Z, margYZ P (y, z) *
            Finset.univ.sup' Finset.univ_nonempty (fun xz : X × Z => ratioPM P xz.1 y xz.2) := by
          refine Finset.sum_le_sum fun z _ => mul_le_mul_of_nonneg_left ?_ (margYZ_nonneg hP.1 _)
          exact Finset.sup'_le _ _ fun x _ =>
            Finset.le_sup' (f := fun xz : X × Z => ratioPM P xz.1 y xz.2) (Finset.mem_univ (x, z))
      _ = margY P y * Finset.univ.sup' Finset.univ_nonempty (fun xz : X × Z => ratioPM P xz.1 y xz.2) := by
          rw [← Finset.sum_mul, sum_margYZ_eq_margY]
  · -- YZJoint ≤ ZGivenY (weighted average over P_Y ≤ max over y)
    rw [hYZ_eq, Finset.sum_comm]
    have hM_nn : 0 ≤ expCondInf_ZGivenY P := by
      obtain ⟨y0⟩ := ‹Nonempty Y›
      by_cases hy : margY P y0 = 0
      · have h0 : (if margY P y0 = 0 then 0 else ∑ z : Z, (margYZ P (y0, z) / margY P y0) *
            Finset.univ.sup' Finset.univ_nonempty (fun x => ratioPM P x y0 z)) = 0 := by simp [hy]
        calc (0 : ℝ) = _ := h0.symm
          _ ≤ expCondInf_ZGivenY P := Finset.le_sup' (f := fun y =>
              if margY P y = 0 then 0 else ∑ z : Z, (margYZ P (y, z) / margY P y) *
                Finset.univ.sup' Finset.univ_nonempty (fun x => ratioPM P x y z)) (Finset.mem_univ y0)
      · have hsum_nn : 0 ≤ ∑ z : Z, (margYZ P (y0, z) / margY P y0) *
            Finset.univ.sup' Finset.univ_nonempty (fun x => ratioPM P x y0 z) :=
          Finset.sum_nonneg fun z _ => mul_nonneg (div_nonneg (margYZ_nonneg hP.1 _) (margY_nonneg hP.1 y0))
            (by obtain ⟨x0⟩ := ‹Nonempty X›
                have hr : 0 ≤ ratioPM P x0 y0 z := by
                  unfold ratioPM; split_ifs with hp
                  · exact le_rfl
                  · exact div_nonneg (hP.1 _) (markovRef_pos_of_pos hP.1 (lt_of_le_of_ne (hP.1 _) (Ne.symm hp))).le
                exact le_trans hr (Finset.le_sup' (f := fun x => ratioPM P x y0 z) (Finset.mem_univ x0)))
        calc (0 : ℝ) ≤ if margY P y0 = 0 then 0 else ∑ z : Z, (margYZ P (y0, z) / margY P y0) *
              Finset.univ.sup' Finset.univ_nonempty (fun x => ratioPM P x y0 z) := by simpa [hy] using hsum_nn
          _ ≤ expCondInf_ZGivenY P := Finset.le_sup' (f := fun y =>
              if margY P y = 0 then 0 else ∑ z : Z, (margYZ P (y, z) / margY P y) *
                Finset.univ.sup' Finset.univ_nonempty (fun x => ratioPM P x y z)) (Finset.mem_univ y0)
    calc ∑ y : Y, ∑ z : Z, margYZ P (y, z) *
            Finset.univ.sup' Finset.univ_nonempty (fun x => ratioPM P x y z)
        ≤ ∑ y : Y, margY P y * expCondInf_ZGivenY P := by
          refine Finset.sum_le_sum fun y _ => ?_
          by_cases hy : margY P y = 0
          · have hz0 : ∑ z : Z, margYZ P (y, z) *
                Finset.univ.sup' Finset.univ_nonempty (fun x => ratioPM P x y z) = 0 :=
              Finset.sum_eq_zero fun z _ => by
                have hyz0 : margYZ P (y, z) = 0 := by
                  have hle := Finset.single_le_sum (f := fun z' => margYZ P (y, z'))
                    (fun z' _ => margYZ_nonneg hP.1 _) (Finset.mem_univ z)
                  rw [sum_margYZ_eq_margY, hy] at hle
                  exact le_antisymm hle (margYZ_nonneg hP.1 _)
                rw [hyz0, zero_mul]
            rw [hz0, hy, zero_mul]
          · have hypos : 0 < margY P y := lt_of_le_of_ne (margY_nonneg hP.1 y) (Ne.symm hy)
            have hle := Finset.le_sup' (f := fun y' =>
              if margY P y' = 0 then 0 else ∑ z : Z, (margYZ P (y', z) / margY P y') *
                Finset.univ.sup' Finset.univ_nonempty (fun x => ratioPM P x y' z)) (Finset.mem_univ y)
            simp only [hy, ↓reduceIte] at hle
            have hrew : ∑ z : Z, margYZ P (y, z) *
                Finset.univ.sup' Finset.univ_nonempty (fun x => ratioPM P x y z) =
                margY P y * ∑ z : Z, (margYZ P (y, z) / margY P y) *
                  Finset.univ.sup' Finset.univ_nonempty (fun x => ratioPM P x y z) := by
              rw [Finset.mul_sum]
              refine Finset.sum_congr rfl fun z _ => by field_simp [hypos.ne']
            rw [hrew]
            exact mul_le_mul_of_nonneg_left hle hypos.le
      _ = expCondInf_ZGivenY P := by rw [← Finset.sum_mul, sum_margY_eq_one hP, one_mul]

/-- Binary-`X` (`|X| = 2`) key per-`z` bound:
    `∑ y, max(a u_y, b v_y) ≤ max(a, b) + min(a, b) * (∑ y, max(u_y, v_y) - 1)`. -/
lemma binary_X_per_z_bound {Y Z : Type*} [Fintype Y] [Fintype Z]
    {P : Fin 2 × Y × Z → ℝ} (hP : IsProb P) (z : Z) :
    let a := condP_Z_given_X P 0 z
    let b := condP_Z_given_X P 1 z
    let Sz := if margZ P z = 0 then 1 else
      ∑ y : Y, Finset.univ.sup' Finset.univ_nonempty (fun x : Fin 2 => condP_Y_given_XZ P x y z)
    (∑ y : Y, Finset.univ.sup' Finset.univ_nonempty (fun x : Fin 2 => condP_YZ_given_X P x y z)) ≤
      max a b + min a b * (Sz - 1) ∧ 1 ≤ Sz := by
  have hsup2 : ∀ f : Fin 2 → ℝ, Finset.univ.sup' Finset.univ_nonempty f = max (f 0) (f 1) := by
    intro f
    refine le_antisymm (Finset.sup'_le _ _ fun x _ => by fin_cases x <;> simp) ?_
    exact max_le (Finset.le_sup' f (Finset.mem_univ 0)) (Finset.le_sup' f (Finset.mem_univ 1))
  dsimp only
  simp_rw [hsup2]
  have ha_nn : 0 ≤ condP_Z_given_X P 0 z := condP_Z_given_X_nonneg hP.1 0 z
  have hb_nn : 0 ≤ condP_Z_given_X P 1 z := condP_Z_given_X_nonneg hP.1 1 z
  have hsum_u : ∀ x : Fin 2, margXZ P (x, z) ≠ 0 → ∑ y : Y, condP_Y_given_XZ P x y z = 1 := by
    intro x hxz
    simp only [condP_Y_given_XZ, hxz, ↓reduceIte]
    rw [← Finset.sum_div]; exact div_self hxz
  by_cases hz : margZ P z = 0
  · simp only [hz, ↓reduceIte, sub_self, mul_zero, add_zero]
    have h0 : ∀ x : Fin 2, ∀ y : Y, condP_YZ_given_X P x y z = 0 := fun x y => by
      have hp0 : P (x, y, z) = 0 := by
        by_contra hne
        exact (pos_margZ_of_pos hP.1 (lt_of_le_of_ne (hP.1 _) (Ne.symm hne))).ne' hz
      simp [condP_YZ_given_X, hp0]
    simp only [h0, max_self, Finset.sum_const_zero]
    exact ⟨le_max_of_le_left ha_nn, le_rfl⟩
  · simp only [hz, ↓reduceIte]
    -- Show 1 ≤ Sz
    have hSz_ge1 : 1 ≤ ∑ y : Y, max (condP_Y_given_XZ P 0 y z) (condP_Y_given_XZ P 1 y z) := by
      have hne : margXZ P (0, z) ≠ 0 ∨ margXZ P (1, z) ≠ 0 := by
        by_contra h
        push Not at h
        have : margZ P z = 0 := by
          rw [← sum_margXZ_eq_margZ, Fin.sum_univ_two, h.1, h.2, add_zero]
        exact hz this
      rcases hne with h0 | h1
      · calc (1 : ℝ) = ∑ y : Y, condP_Y_given_XZ P 0 y z := (hsum_u 0 h0).symm
          _ ≤ _ := Finset.sum_le_sum fun y _ => le_max_left _ _
      · calc (1 : ℝ) = ∑ y : Y, condP_Y_given_XZ P 1 y z := (hsum_u 1 h1).symm
          _ ≤ _ := Finset.sum_le_sum fun y _ => le_max_right _ _
    refine ⟨?_, hSz_ge1⟩
    simp_rw [condP_factor hP.1]
    by_cases ha0 : condP_Z_given_X P 0 z = 0
    · by_cases hb0 : condP_Z_given_X P 1 z = 0
      · simp [ha0, hb0]
      · have hxz1 : margXZ P (1, z) ≠ 0 := by
          intro h; apply hb0; simp [condP_Z_given_X, h]
        have h1 : ∑ y : Y, max (0 * condP_Y_given_XZ P 0 y z)
            (condP_Z_given_X P 1 z * condP_Y_given_XZ P 1 y z) = condP_Z_given_X P 1 z := by
          calc ∑ y : Y, max (0 * condP_Y_given_XZ P 0 y z)
                (condP_Z_given_X P 1 z * condP_Y_given_XZ P 1 y z)
              = ∑ y : Y, condP_Z_given_X P 1 z * condP_Y_given_XZ P 1 y z :=
                Finset.sum_congr rfl fun y _ => by
                  rw [zero_mul, max_eq_right (mul_nonneg hb_nn (condP_nonneg hP.1 1 y z).2.2)]
            _ = condP_Z_given_X P 1 z * ∑ y : Y, condP_Y_given_XZ P 1 y z := (Finset.mul_sum _ _ _).symm
            _ = condP_Z_given_X P 1 z := by rw [hsum_u 1 hxz1, mul_one]
        rw [ha0, h1, min_eq_left hb_nn, max_eq_right hb_nn, zero_mul, add_zero]
    · by_cases hb0 : condP_Z_given_X P 1 z = 0
      · have hxz0 : margXZ P (0, z) ≠ 0 := by
          intro h; apply ha0; simp [condP_Z_given_X, h]
        have h1 : ∑ y : Y, max (condP_Z_given_X P 0 z * condP_Y_given_XZ P 0 y z)
            (0 * condP_Y_given_XZ P 1 y z) = condP_Z_given_X P 0 z := by
          calc ∑ y : Y, max (condP_Z_given_X P 0 z * condP_Y_given_XZ P 0 y z)
                (0 * condP_Y_given_XZ P 1 y z)
              = ∑ y : Y, condP_Z_given_X P 0 z * condP_Y_given_XZ P 0 y z :=
                Finset.sum_congr rfl fun y _ => by
                  rw [zero_mul, max_eq_left (mul_nonneg ha_nn (condP_nonneg hP.1 0 y z).2.2)]
            _ = condP_Z_given_X P 0 z * ∑ y : Y, condP_Y_given_XZ P 0 y z := (Finset.mul_sum _ _ _).symm
            _ = condP_Z_given_X P 0 z := by rw [hsum_u 0 hxz0, mul_one]
        rw [hb0, h1, min_eq_right ha_nn, max_eq_left ha_nn, zero_mul, add_zero]
      · have hxz0 : margXZ P (0, z) ≠ 0 := fun h => ha0 (by simp [condP_Z_given_X, h])
        have hxz1 : margXZ P (1, z) ≠ 0 := fun h => hb0 (by simp [condP_Z_given_X, h])
        rcases le_total (condP_Z_given_X P 1 z) (condP_Z_given_X P 0 z) with hba | hab
        · rw [max_eq_left hba, min_eq_right hba]
          calc ∑ y : Y, max (condP_Z_given_X P 0 z * condP_Y_given_XZ P 0 y z)
                (condP_Z_given_X P 1 z * condP_Y_given_XZ P 1 y z)
              ≤ ∑ y : Y, ((condP_Z_given_X P 0 z - condP_Z_given_X P 1 z) * condP_Y_given_XZ P 0 y z +
                  condP_Z_given_X P 1 z * max (condP_Y_given_XZ P 0 y z) (condP_Y_given_XZ P 1 y z)) := by
                refine Finset.sum_le_sum fun y _ => max_le ?_ ?_
                · have := mul_le_mul_of_nonneg_left (le_max_left (condP_Y_given_XZ P 0 y z)
                    (condP_Y_given_XZ P 1 y z)) hb_nn
                  linarith
                · have h1 := mul_nonneg (sub_nonneg.mpr hba) (condP_nonneg hP.1 0 y z).2.2
                  have h2 := mul_le_mul_of_nonneg_left (le_max_right (condP_Y_given_XZ P 0 y z)
                    (condP_Y_given_XZ P 1 y z)) hb_nn
                  linarith
            _ = (condP_Z_given_X P 0 z - condP_Z_given_X P 1 z) * (∑ y : Y, condP_Y_given_XZ P 0 y z) +
                condP_Z_given_X P 1 z * ∑ y : Y, max (condP_Y_given_XZ P 0 y z) (condP_Y_given_XZ P 1 y z) := by
                rw [Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.mul_sum]
            _ = condP_Z_given_X P 0 z + condP_Z_given_X P 1 z *
                ((∑ y : Y, max (condP_Y_given_XZ P 0 y z) (condP_Y_given_XZ P 1 y z)) - 1) := by
                rw [hsum_u 0 hxz0]; ring
        · rw [max_eq_right hab, min_eq_left hab]
          calc ∑ y : Y, max (condP_Z_given_X P 0 z * condP_Y_given_XZ P 0 y z)
                (condP_Z_given_X P 1 z * condP_Y_given_XZ P 1 y z)
              ≤ ∑ y : Y, ((condP_Z_given_X P 1 z - condP_Z_given_X P 0 z) * condP_Y_given_XZ P 1 y z +
                  condP_Z_given_X P 0 z * max (condP_Y_given_XZ P 0 y z) (condP_Y_given_XZ P 1 y z)) := by
                refine Finset.sum_le_sum fun y _ => max_le ?_ ?_
                · have h1 := mul_nonneg (sub_nonneg.mpr hab) (condP_nonneg hP.1 1 y z).2.2
                  have h2 := mul_le_mul_of_nonneg_left (le_max_left (condP_Y_given_XZ P 0 y z)
                    (condP_Y_given_XZ P 1 y z)) ha_nn
                  linarith
                · have := mul_le_mul_of_nonneg_left (le_max_right (condP_Y_given_XZ P 0 y z)
                    (condP_Y_given_XZ P 1 y z)) ha_nn
                  linarith
            _ = (condP_Z_given_X P 1 z - condP_Z_given_X P 0 z) * (∑ y : Y, condP_Y_given_XZ P 1 y z) +
                condP_Z_given_X P 0 z * ∑ y : Y, max (condP_Y_given_XZ P 0 y z) (condP_Y_given_XZ P 1 y z) := by
                rw [Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.mul_sum]
            _ = condP_Z_given_X P 1 z + condP_Z_given_X P 0 z *
                ((∑ y : Y, max (condP_Y_given_XZ P 0 y z) (condP_Y_given_XZ P 1 y z)) - 1) := by
                rw [hsum_u 1 hxz1]; ring

/-- Pure algebraic Cauchy-Schwarz lemma for the binary-`X`, `α = ∞` `I_∞^{Z|X}` chain rule. -/
private lemma binary_X_cs_step {p q a b mz M0 M1 WS WT t : ℝ}
    (hp : 0 < p) (hq : 0 < q) (hpq : p + q = 1)
    (ha : 0 < a) (hb : 0 < b) (hmz : mz = p * a + q * b)
    (hWS : 0 < WS) (hWT : 0 < WT) (hW : WS + WT = 1)
    (ht : 0 < t)
    (hA : (q * b / mz) * t ≤ (M0 - 1) * WS)
    (hB : (p * a / mz) * t ≤ (M1 - 1) * WT) :
    q * a + p * b + min a b * t ≤ q * (a * M0) + p * (b * M1) := by
  have hmz_pos : 0 < mz := by rw [hmz]; positivity
  have hA_div : (q * b / mz) * t / WS ≤ M0 - 1 := (div_le_iff₀ hWS).mpr hA
  have hB_div : (p * a / mz) * t / WT ≤ M1 - 1 := (div_le_iff₀ hWT).mpr hB
  have hcs : 1 ≤ q ^ 2 / WS + p ^ 2 / WT := by
    have hnum : WS * WT ≤ q ^ 2 * WT + p ^ 2 * WS := by
      have hsq : 0 ≤ (q * WT - p * WS) ^ 2 := sq_nonneg _
      have hid : (q ^ 2 * WT + p ^ 2 * WS) * (WS + WT) - WS * WT * (p + q) ^ 2 =
          (q * WT - p * WS) ^ 2 := by ring
      rw [hW, hpq, mul_one, one_pow, mul_one] at hid
      linarith
    rw [div_add_div _ _ hWS.ne' hWT.ne', one_le_div (mul_pos hWS hWT)]
    linarith
  have hmin_ab : min a b ≤ a * b / mz := by
    rw [le_div_iff₀ hmz_pos, hmz]
    have h1 := mul_le_mul_of_nonneg_left (le_max_left a b) hp.le
    have h2 := mul_le_mul_of_nonneg_left (le_max_right a b) hq.le
    have h3 : (p + q) * max a b = max a b := by rw [hpq, one_mul]
    have hmax_ge : p * a + q * b ≤ max a b := by linarith
    have hprod : min a b * max a b = a * b := by
      rcases le_total a b with h | h
      · rw [min_eq_left h, max_eq_right h]
      · rw [min_eq_right h, max_eq_left h, mul_comm]
    calc min a b * (p * a + q * b) ≤ min a b * max a b :=
          mul_le_mul_of_nonneg_left hmax_ge (le_min ha.le hb.le)
      _ = a * b := hprod
  have hstep : (a * b / mz) * t * (q ^ 2 / WS + p ^ 2 / WT) ≤
      q * a * (M0 - 1) + p * b * (M1 - 1) := by
    have heq : (a * b / mz) * t * (q ^ 2 / WS + p ^ 2 / WT) =
        q * a * ((q * b / mz) * t / WS) + p * b * ((p * a / mz) * t / WT) := by
      field_simp [hmz_pos.ne', hWS.ne', hWT.ne']
    rw [heq]
    exact add_le_add (mul_le_mul_of_nonneg_left hA_div (mul_nonneg hq.le ha.le))
      (mul_le_mul_of_nonneg_left hB_div (mul_nonneg hp.le hb.le))
  have h1 : min a b * t ≤ (a * b / mz) * t := mul_le_mul_of_nonneg_right hmin_ab ht.le
  have h2 : (a * b / mz) * t ≤ (a * b / mz) * t * (q ^ 2 / WS + p ^ 2 / WT) :=
    le_mul_of_one_le_right (by positivity) hcs
  linarith

/-- **PROVED BINARY-`X` DICHOTOMY THEOREM (`α = ∞`, `|X| = 2`):**
    Whenever `X = Fin 2` (binary `X`), for arbitrary finite `(Y, Z)` and every joint law `P`,
    the `α = ∞` chain rule **HOLDS** for `I_∞^{YZ}`, `I_∞^Z`, `I_∞^{Z|Y}`, `I_∞^Y`, AND `I_∞^{Z|X}`! -/
theorem chain_rule_alpha_inf_binary_X {Y Z : Type*} [Fintype Y] [Fintype Z] [Nonempty Y] [Nonempty Z]
    {P : Fin 2 × Y × Z → ℝ} (hP : IsProb P) :
    expIInf_XYZ P ≤ expIInf_XZ P * expCondInf_YZJoint P ∧
    expIInf_XYZ P ≤ expIInf_XZ P * expCondInf_Z P ∧
    expIInf_XYZ P ≤ expIInf_XZ P * expCondInf_ZGivenY P ∧
    expIInf_XYZ P ≤ expIInf_XZ P * expCondInf_Y P ∧
    expIInf_XYZ P ≤ expIInf_XZ P * expCondInf_ZGivenX P := by
  have hsup2 : ∀ f : Fin 2 → ℝ, Finset.univ.sup' Finset.univ_nonempty f = max (f 0) (f 1) := by
    intro f
    refine le_antisymm (Finset.sup'_le _ _ fun x _ => by fin_cases x <;> simp) ?_
    exact max_le (Finset.le_sup' f (Finset.mem_univ 0)) (Finset.le_sup' f (Finset.mem_univ 1))
  let a : Z → ℝ := fun z => condP_Z_given_X P 0 z
  let b : Z → ℝ := fun z => condP_Z_given_X P 1 z
  let Sz : Z → ℝ := fun z => if margZ P z = 0 then 1 else
    ∑ y : Y, Finset.univ.sup' Finset.univ_nonempty (fun x : Fin 2 => condP_Y_given_XZ P x y z)
  have hperz : ∀ z, (∑ y : Y, Finset.univ.sup' Finset.univ_nonempty
      (fun x : Fin 2 => condP_YZ_given_X P x y z)) ≤ max (a z) (b z) + min (a z) (b z) * (Sz z - 1) ∧
      1 ≤ Sz z := fun z => binary_X_per_z_bound hP z
  have hXYZ_le : expIInf_XYZ P ≤ expIInf_XZ P + ∑ z : Z, min (a z) (b z) * (Sz z - 1) := by
    unfold expIInf_XYZ expIInf_XZ
    calc ∑ z : Z, ∑ y : Y, Finset.univ.sup' Finset.univ_nonempty (fun x : Fin 2 => condP_YZ_given_X P x y z)
        ≤ ∑ z : Z, (max (a z) (b z) + min (a z) (b z) * (Sz z - 1)) :=
          Finset.sum_le_sum fun z _ => (hperz z).1
      _ = (∑ z : Z, max (a z) (b z)) + ∑ z : Z, min (a z) (b z) * (Sz z - 1) := Finset.sum_add_distrib
      _ = (∑ z : Z, Finset.univ.sup' Finset.univ_nonempty (fun x : Fin 2 => condP_Z_given_X P x z)) +
            ∑ z : Z, min (a z) (b z) * (Sz z - 1) := by simp_rw [hsup2]; rfl
  have hXZ_ge1 : 1 ≤ expIInf_XZ P := expIInf_XZ_ge_one hP
  have hp_nn : 0 ≤ margX P 0 := margX_nonneg hP.1 0
  have hq_nn : 0 ≤ margX P 1 := margX_nonneg hP.1 1
  have hpq : margX P 0 + margX P 1 = 1 := by
    have := sum_margX_eq_one hP; rwa [Fin.sum_univ_two] at this
  have hmargZ_eq : ∀ z, margZ P z = margX P 0 * a z + margX P 1 * b z := fun z => by
    rw [← sum_margXZ_eq_margZ, Fin.sum_univ_two]
    have hmul : ∀ x : Fin 2, margX P x * condP_Z_given_X P x z = margXZ P (x, z) := fun x => by
      unfold condP_Z_given_X
      by_cases hx : margX P x = 0
      · simp only [hx, ↓reduceIte, mul_zero]
        symm
        have hle := Finset.single_le_sum (f := fun z' => margXZ P (x, z'))
          (fun z' _ => margXZ_nonneg hP.1 _) (Finset.mem_univ z)
        rw [sum_margXZ_eq_margX, hx] at hle
        exact le_antisymm hle (margXZ_nonneg hP.1 _)
      · simp only [hx, ↓reduceIte]; exact mul_div_cancel₀ _ hx
    rw [hmul 0, hmul 1]
  have hmin_le_margZ : ∀ z, min (a z) (b z) ≤ margZ P z := fun z => by
    rw [hmargZ_eq z]
    have h1 := mul_le_mul_of_nonneg_left (min_le_left (a z) (b z)) hp_nn
    have h2 := mul_le_mul_of_nonneg_left (min_le_right (a z) (b z)) hq_nn
    have h3 : (margX P 0 + margX P 1) * min (a z) (b z) = min (a z) (b z) := by rw [hpq, one_mul]
    linarith
  have hYZJ_eq : expCondInf_YZJoint P = 1 + ∑ z : Z, margZ P z * (Sz z - 1) := by
    unfold expCondInf_YZJoint
    have h1 : ∑ z : Z, margZ P z * (Sz z - 1) =
        (∑ z : Z, margZ P z * (if margZ P z = 0 then 0 else
          ∑ y : Y, Finset.univ.sup' Finset.univ_nonempty (fun x : Fin 2 => condP_Y_given_XZ P x y z))) -
        ∑ z : Z, margZ P z := by
      rw [← Finset.sum_sub_distrib]
      refine Finset.sum_congr rfl fun z _ => ?_
      dsimp [Sz]
      split_ifs with hz
      · simp [hz]
      · ring
    rw [h1, sum_margZ_eq_one hP]; ring
  have hYZJ : expIInf_XYZ P ≤ expIInf_XZ P * expCondInf_YZJoint P := by
    have hsum_le : ∑ z : Z, min (a z) (b z) * (Sz z - 1) ≤ ∑ z : Z, margZ P z * (Sz z - 1) :=
      Finset.sum_le_sum fun z _ => mul_le_mul_of_nonneg_right (hmin_le_margZ z) (sub_nonneg.mpr (hperz z).2)
    have hsum_nn : 0 ≤ ∑ z : Z, margZ P z * (Sz z - 1) :=
      Finset.sum_nonneg fun z _ => mul_nonneg (margZ_nonneg hP.1 z) (sub_nonneg.mpr (hperz z).2)
    rw [hYZJ_eq]
    nlinarith
  obtain ⟨hZ, hY, hZY⟩ := alpha_inf_YZJoint_le_Z_Y_ZGivenY hP
  -- Now prove the Cauchy-Schwarz bound for Z|X: 1 + ∑ z, min(a z, b z) * (Sz z - 1) ≤ expCondInf_ZGivenX P!
  have hZgX_ge : 1 + ∑ z : Z, min (a z) (b z) * (Sz z - 1) ≤ expCondInf_ZGivenX P := by
    let M0 : Z → ℝ := fun z => Finset.univ.sup' Finset.univ_nonempty (fun y => ratioPM P 0 y z)
    let M1 : Z → ℝ := fun z => Finset.univ.sup' Finset.univ_nonempty (fun y => ratioPM P 1 y z)
    have hM_nn : ∀ x : Fin 2, ∀ z, 0 ≤ Finset.univ.sup' Finset.univ_nonempty (fun y => ratioPM P x y z) := by
      intro x z; obtain ⟨y0⟩ := ‹Nonempty Y›
      have hr : 0 ≤ ratioPM P x y0 z := by
        unfold ratioPM; split_ifs with hp; exact le_rfl
        exact div_nonneg (hP.1 _) (markovRef_pos_of_pos hP.1 (lt_of_le_of_ne (hP.1 _) (Ne.symm hp))).le
      exact le_trans hr (Finset.le_sup' (f := fun y => ratioPM P x y z) (Finset.mem_univ y0))
    by_cases hp0 : margX P 0 = 0
    · -- Degenerate X ≡ 1: a z = 0, so min(a z, b z) = 0, and M1 z = 1 on support
      have hq1 : margX P 1 = 1 := by linarith
      have ha0 : ∀ z, a z = 0 := fun z => by simp [a, condP_Z_given_X, hp0]
      have hmin0 : ∑ z : Z, min (a z) (b z) * (Sz z - 1) = 0 :=
        Finset.sum_eq_zero fun z _ => by
          rw [ha0 z, min_eq_left (condP_nonneg hP.1 1 (Classical.arbitrary _) z).2.1, zero_mul]
      rw [hmin0, add_zero]
      -- Show 1 ≤ ∑ z, b z * M1 z ≤ expCondInf_ZGivenX P
      have hle_sup : (∑ z : Z, b z * M1 z) ≤ expCondInf_ZGivenX P := by
        calc ∑ z : Z, b z * M1 z
            = if margX P 1 = 0 then 0 else ∑ z : Z, condP_Z_given_X P 1 z *
                Finset.univ.sup' Finset.univ_nonempty (fun y => ratioPM P 1 y z) := by simp [hq1]; rfl
          _ ≤ expCondInf_ZGivenX P := Finset.le_sup' (f := fun x : Fin 2 =>
                if margX P x = 0 then 0 else ∑ z : Z, condP_Z_given_X P x z *
                  Finset.univ.sup' Finset.univ_nonempty (fun y => ratioPM P x y z)) (Finset.mem_univ 1)
      have hge1 : 1 ≤ ∑ z : Z, b z * M1 z := by
        have h1 : (1 : ℝ) = ∑ z : Z, b z := by
          simp only [b, condP_Z_given_X, hq1, one_ne_zero, ↓reduceIte, div_one]
          rw [sum_margXZ_eq_margX, hq1]
        rw [h1]
        refine Finset.sum_le_sum fun z _ => ?_
        by_cases hbz : b z = 0
        · rw [hbz, zero_mul]
        · have hxz1 : 0 < margXZ P (1, z) := by
            have hnn := margXZ_nonneg hP.1 (1, z)
            refine lt_of_le_of_ne hnn (fun h => hbz ?_)
            simp [b, condP_Z_given_X, ← h]
          have hex : ∃ y : Y, 0 < P (1, y, z) := by
            by_contra hall; push Not at hall
            have : margXZ P (1, z) = 0 := Finset.sum_eq_zero fun y _ => le_antisymm (hall y) (hP.1 _)
            linarith
          obtain ⟨y, hyp⟩ := hex
          have hP0_z : P (0, y, z) = 0 := by
            by_contra hne
            exact (pos_margX_of_pos hP.1 (lt_of_le_of_ne (hP.1 _) (Ne.symm hne))).ne' hp0
          have hP0_all : ∀ y' : Y, P (0, y', z) = 0 := fun y' => by
            by_contra hne
            exact (pos_margX_of_pos hP.1 (lt_of_le_of_ne (hP.1 _) (Ne.symm hne))).ne' hp0
          have hmz : margZ P z = margXZ P (1, z) := by
            rw [← sum_margXZ_eq_margZ, Fin.sum_univ_two]
            have : margXZ P (0, z) = 0 := Finset.sum_eq_zero fun y' _ => hP0_all y'
            rw [this, zero_add]
          have hmyz : margYZ P (y, z) = P (1, y, z) := by
            simp [margYZ, Fin.sum_univ_two, hP0_z]
          have hrat : ratioPM P 1 y z = 1 := by
            simp only [ratioPM, hyp.ne', ↓reduceIte, markovRef, hmz, hxz1.ne', hmyz]
            field_simp [hxz1.ne', hyp.ne']
          have hM1 : 1 ≤ M1 z := hrat ▸ Finset.le_sup' (f := fun y' => ratioPM P 1 y' z) (Finset.mem_univ y)
          have hbn : 0 ≤ b z := condP_Z_given_X_nonneg hP.1 1 z
          exact le_mul_of_one_le_right hbn hM1
      linarith
    · by_cases hq0 : margX P 1 = 0
      · -- Degenerate X ≡ 0: symmetric
        have hp1 : margX P 0 = 1 := by linarith
        have hb0 : ∀ z, b z = 0 := fun z => by simp [b, condP_Z_given_X, hq0]
        have hmin0 : ∑ z : Z, min (a z) (b z) * (Sz z - 1) = 0 :=
          Finset.sum_eq_zero fun z _ => by
            rw [hb0 z, min_eq_right (condP_Z_given_X_nonneg hP.1 0 z), zero_mul]
        rw [hmin0, add_zero]
        have hle_sup : (∑ z : Z, a z * M0 z) ≤ expCondInf_ZGivenX P := by
          calc ∑ z : Z, a z * M0 z
              = if margX P 0 = 0 then 0 else ∑ z : Z, condP_Z_given_X P 0 z *
                  Finset.univ.sup' Finset.univ_nonempty (fun y => ratioPM P 0 y z) := by simp [hp1]; rfl
            _ ≤ expCondInf_ZGivenX P := Finset.le_sup' (f := fun x : Fin 2 =>
                  if margX P x = 0 then 0 else ∑ z : Z, condP_Z_given_X P x z *
                    Finset.univ.sup' Finset.univ_nonempty (fun y => ratioPM P x y z)) (Finset.mem_univ 0)
        have hge1 : 1 ≤ ∑ z : Z, a z * M0 z := by
          have h1 : (1 : ℝ) = ∑ z : Z, a z := by
            simp only [a, condP_Z_given_X, hp1, one_ne_zero, ↓reduceIte, div_one]
            rw [sum_margXZ_eq_margX, hp1]
          rw [h1]
          refine Finset.sum_le_sum fun z _ => ?_
          by_cases haz : a z = 0
          · rw [haz, zero_mul]
          · have hxz0 : 0 < margXZ P (0, z) := by
              have hnn := margXZ_nonneg hP.1 (0, z)
              refine lt_of_le_of_ne hnn (fun h => haz ?_)
              simp [a, condP_Z_given_X, ← h]
            have hex : ∃ y : Y, 0 < P (0, y, z) := by
              by_contra hall; push Not at hall
              have : margXZ P (0, z) = 0 := Finset.sum_eq_zero fun y _ => le_antisymm (hall y) (hP.1 _)
              linarith
            obtain ⟨y, hyp⟩ := hex
            have hP1_all : ∀ y' : Y, P (1, y', z) = 0 := fun y' => by
              by_contra hne
              exact (pos_margX_of_pos hP.1 (lt_of_le_of_ne (hP.1 _) (Ne.symm hne))).ne' hq0
            have hmz : margZ P z = margXZ P (0, z) := by
              rw [← sum_margXZ_eq_margZ, Fin.sum_univ_two]
              have : margXZ P (1, z) = 0 := Finset.sum_eq_zero fun y' _ => hP1_all y'
              rw [this, add_zero]
            have hmyz : margYZ P (y, z) = P (0, y, z) := by
              simp [margYZ, Fin.sum_univ_two, hP1_all y]
            have hrat : ratioPM P 0 y z = 1 := by
              simp only [ratioPM, hyp.ne', ↓reduceIte, markovRef, hmz, hxz0.ne', hmyz]
              field_simp [hxz0.ne', hyp.ne']
            have hM0 : 1 ≤ M0 z := hrat ▸ Finset.le_sup' (f := fun y' => ratioPM P 0 y' z) (Finset.mem_univ y)
            have han : 0 ≤ a z := condP_Z_given_X_nonneg hP.1 0 z
            exact le_mul_of_one_le_right han hM0
        linarith
      · -- Non-degenerate: p > 0 and q > 0! Use convex combination q*(∑ a_z M0_z) + p*(∑ b_z M1_z)
        have hp_pos : 0 < margX P 0 := lt_of_le_of_ne hp_nn (Ne.symm hp0)
        have hq_pos : 0 < margX P 1 := lt_of_le_of_ne hq_nn (Ne.symm hq0)
        have hle0 : (∑ z : Z, a z * M0 z) ≤ expCondInf_ZGivenX P := by
          calc ∑ z : Z, a z * M0 z
              = if margX P 0 = 0 then 0 else ∑ z : Z, condP_Z_given_X P 0 z *
                  Finset.univ.sup' Finset.univ_nonempty (fun y => ratioPM P 0 y z) := by simp [hp0]; rfl
            _ ≤ expCondInf_ZGivenX P := Finset.le_sup' (f := fun x : Fin 2 =>
                  if margX P x = 0 then 0 else ∑ z : Z, condP_Z_given_X P x z *
                    Finset.univ.sup' Finset.univ_nonempty (fun y => ratioPM P x y z)) (Finset.mem_univ 0)
        have hle1 : (∑ z : Z, b z * M1 z) ≤ expCondInf_ZGivenX P := by
          calc ∑ z : Z, b z * M1 z
              = if margX P 1 = 0 then 0 else ∑ z : Z, condP_Z_given_X P 1 z *
                  Finset.univ.sup' Finset.univ_nonempty (fun y => ratioPM P 1 y z) := by simp [hq0]; rfl
            _ ≤ expCondInf_ZGivenX P := Finset.le_sup' (f := fun x : Fin 2 =>
                  if margX P x = 0 then 0 else ∑ z : Z, condP_Z_given_X P x z *
                    Finset.univ.sup' Finset.univ_nonempty (fun y => ratioPM P x y z)) (Finset.mem_univ 1)
        have hconv : margX P 1 * (∑ z : Z, a z * M0 z) + margX P 0 * (∑ z : Z, b z * M1 z) ≤
            expCondInf_ZGivenX P := by
          calc margX P 1 * (∑ z : Z, a z * M0 z) + margX P 0 * (∑ z : Z, b z * M1 z)
              ≤ margX P 1 * expCondInf_ZGivenX P + margX P 0 * expCondInf_ZGivenX P :=
                add_le_add (mul_le_mul_of_nonneg_left hle0 hq_nn) (mul_le_mul_of_nonneg_left hle1 hp_nn)
            _ = (margX P 0 + margX P 1) * expCondInf_ZGivenX P := by ring
            _ = expCondInf_ZGivenX P := by rw [hpq, one_mul]
        have hsum_ab : ∑ z : Z, (margX P 1 * a z + margX P 0 * b z) = 1 := by
          rw [Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.mul_sum]
          have hsa : ∑ z : Z, a z = 1 := by
            simp only [a, condP_Z_given_X, hp0, ↓reduceIte]
            rw [← Finset.sum_div, sum_margXZ_eq_margX, div_self hp0]
          have hsb : ∑ z : Z, b z = 1 := by
            simp only [b, condP_Z_given_X, hq0, ↓reduceIte]
            rw [← Finset.sum_div, sum_margXZ_eq_margX, div_self hq0]
          rw [hsa, hsb]; linarith
        suffices hper : ∀ z : Z,
            margX P 1 * a z + margX P 0 * b z + min (a z) (b z) * (Sz z - 1) ≤
              margX P 1 * (a z * M0 z) + margX P 0 * (b z * M1 z) by
          have htot := Finset.sum_le_sum fun z (_ : z ∈ Finset.univ) => hper z
          rw [Finset.sum_add_distrib, hsum_ab, Finset.sum_add_distrib,
            ← Finset.mul_sum, ← Finset.mul_sum] at htot
          linarith
        intro z
        have ha_nn : 0 ≤ a z := condP_Z_given_X_nonneg hP.1 0 z
        have hb_nn : 0 ≤ b z := condP_Z_given_X_nonneg hP.1 1 z
        -- Helper: whenever a z > 0, 1 ≤ M0 z; whenever b z > 0, 1 ≤ M1 z
        have hM0_ge1 : 0 < a z → 1 ≤ M0 z := fun haz => by
          have hxz0 : 0 < margXZ P (0, z) := by
            have : margX P 0 * a z = margXZ P (0, z) := by
              simp only [a, condP_Z_given_X, hp0, ↓reduceIte]; exact mul_div_cancel₀ _ hp0
            linarith [mul_pos hp_pos haz]
          have hz_pos : 0 < margZ P z := by
            have := hmargZ_eq z; nlinarith [mul_pos hp_pos haz]
          have hsum_u : ∑ y : Y, condP_Y_given_XZ P 0 y z = 1 := by
            simp only [condP_Y_given_XZ, hxz0.ne', ↓reduceIte]; rw [← Finset.sum_div]; exact div_self hxz0.ne'
          have hsum_w : ∑ y : Y, margYZ P (y, z) / margZ P z = 1 := by
            rw [← Finset.sum_div, sum_margYZ_eq_margZ, div_self hz_pos.ne']
          calc (1 : ℝ) = ∑ y : Y, condP_Y_given_XZ P 0 y z := hsum_u.symm
            _ ≤ ∑ y : Y, (margYZ P (y, z) / margZ P z) * M0 z := by
                refine Finset.sum_le_sum fun y _ => ?_
                rw [condP_Y_given_XZ_eq_mul_ratio hP.1 0 y z, ite_eq_right (fun h => absurd h hz_pos.ne')]
                exact mul_le_mul_of_nonneg_left
                  (Finset.le_sup' (f := fun y' => ratioPM P 0 y' z) (Finset.mem_univ y))
                  (div_nonneg (margYZ_nonneg hP.1 _) hz_pos.le)
            _ = M0 z := by rw [← Finset.sum_mul, hsum_w, one_mul]
        have hM1_ge1 : 0 < b z → 1 ≤ M1 z := fun hbz => by
          have hxz1 : 0 < margXZ P (1, z) := by
            have : margX P 1 * b z = margXZ P (1, z) := by
              simp only [b, condP_Z_given_X, hq0, ↓reduceIte]; exact mul_div_cancel₀ _ hq0
            linarith [mul_pos hq_pos hbz]
          have hz_pos : 0 < margZ P z := by
            have := hmargZ_eq z; nlinarith [mul_pos hq_pos hbz]
          have hsum_v : ∑ y : Y, condP_Y_given_XZ P 1 y z = 1 := by
            simp only [condP_Y_given_XZ, hxz1.ne', ↓reduceIte]; rw [← Finset.sum_div]; exact div_self hxz1.ne'
          have hsum_w : ∑ y : Y, margYZ P (y, z) / margZ P z = 1 := by
            rw [← Finset.sum_div, sum_margYZ_eq_margZ, div_self hz_pos.ne']
          calc (1 : ℝ) = ∑ y : Y, condP_Y_given_XZ P 1 y z := hsum_v.symm
            _ ≤ ∑ y : Y, (margYZ P (y, z) / margZ P z) * M1 z := by
                refine Finset.sum_le_sum fun y _ => ?_
                rw [condP_Y_given_XZ_eq_mul_ratio hP.1 1 y z, ite_eq_right (fun h => absurd h hz_pos.ne')]
                exact mul_le_mul_of_nonneg_left
                  (Finset.le_sup' (f := fun y' => ratioPM P 1 y' z) (Finset.mem_univ y))
                  (div_nonneg (margYZ_nonneg hP.1 _) hz_pos.le)
            _ = M1 z := by rw [← Finset.sum_mul, hsum_w, one_mul]
        by_cases haz0 : a z = 0
        · simp only [haz0, min_eq_left hb_nn, zero_mul, mul_zero, add_zero, zero_add]
          rcases hb_nn.eq_or_lt with hbz0 | hbzpos
          · rw [← hbz0]; simp
          · rw [← mul_assoc]; exact le_mul_of_one_le_right (mul_nonneg hp_nn hb_nn) (hM1_ge1 hbzpos)
        · by_cases hbz0 : b z = 0
          · simp only [hbz0, min_eq_right ha_nn, zero_mul, mul_zero, add_zero]
            have hazpos : 0 < a z := lt_of_le_of_ne ha_nn (Ne.symm haz0)
            rw [← mul_assoc]; exact le_mul_of_one_le_right (mul_nonneg hq_nn ha_nn) (hM0_ge1 hazpos)
          · -- Both a z > 0 and b z > 0: apply the exact Cauchy-Schwarz quadratic!
            have hazpos : 0 < a z := lt_of_le_of_ne ha_nn (Ne.symm haz0)
            have hbzpos : 0 < b z := lt_of_le_of_ne hb_nn (Ne.symm hbz0)
            have hM0 : 1 ≤ M0 z := hM0_ge1 hazpos
            have hM1 : 1 ≤ M1 z := hM1_ge1 hbzpos
            have hmz_pos : 0 < margZ P z := by rw [hmargZ_eq z]; positivity
            have hxz0 : 0 < margXZ P (0, z) := by
              have : margX P 0 * a z = margXZ P (0, z) := by
                simp only [a, condP_Z_given_X, hp0, ↓reduceIte]; exact mul_div_cancel₀ _ hp0
              linarith [mul_pos hp_pos hazpos]
            have hxz1 : 0 < margXZ P (1, z) := by
              have : margX P 1 * b z = margXZ P (1, z) := by
                simp only [b, condP_Z_given_X, hq0, ↓reduceIte]; exact mul_div_cancel₀ _ hq0
              linarith [mul_pos hq_pos hbzpos]
            let u : Y → ℝ := fun y => condP_Y_given_XZ P 0 y z
            let v : Y → ℝ := fun y => condP_Y_given_XZ P 1 y z
            let w : Y → ℝ := fun y => margYZ P (y, z) / margZ P z
            let pz : ℝ := margX P 0 * a z / margZ P z
            let qz : ℝ := margX P 1 * b z / margZ P z
            have hpz_pos : 0 < pz := div_pos (mul_pos hp_pos hazpos) hmz_pos
            have hqz_pos : 0 < qz := div_pos (mul_pos hq_pos hbzpos) hmz_pos
            have hpzqz : pz + qz = 1 := by
              dsimp [pz, qz]; rw [← add_div, ← hmargZ_eq z, div_self hmz_pos.ne']
            have hw_eq : ∀ y, w y = pz * u y + qz * v y := fun y => by
              dsimp [w, pz, qz, u, v, condP_Y_given_XZ]
              simp only [hxz0.ne', hxz1.ne', ↓reduceIte]
              have h0 : margX P 0 * a z = margXZ P (0, z) := by
                simp only [a, condP_Z_given_X, hp0, ↓reduceIte]; exact mul_div_cancel₀ _ hp0
              have h1 : margX P 1 * b z = margXZ P (1, z) := by
                simp only [b, condP_Z_given_X, hq0, ↓reduceIte]; exact mul_div_cancel₀ _ hq0
              rw [h0, h1]
              have hmyz : margYZ P (y, z) = P (0, y, z) + P (1, y, z) := by
                simp [margYZ, Fin.sum_univ_two]
              rw [hmyz]; field_simp [hxz0.ne', hxz1.ne', hmz_pos.ne']
            have hsum_u : ∑ y : Y, u y = 1 := by
              simp only [u, condP_Y_given_XZ, hxz0.ne', ↓reduceIte]; rw [← Finset.sum_div]; exact div_self hxz0.ne'
            have hsum_v : ∑ y : Y, v y = 1 := by
              simp only [v, condP_Y_given_XZ, hxz1.ne', ↓reduceIte]; rw [← Finset.sum_div]; exact div_self hxz1.ne'
            have hsum_w : ∑ y : Y, w y = 1 := by
              simp only [w]; rw [← Finset.sum_div, sum_margYZ_eq_margZ, div_self hmz_pos.ne']
            classical
            let Sset : Finset Y := Finset.univ.filter (fun y => v y < u y)
            let Tset : Finset Y := Finset.univ.filter (fun y => ¬ (v y < u y))
            have hdisj : Disjoint Sset Tset := Finset.disjoint_filter.mpr fun _ _ h1 h2 => h2 h1
            have hunion : Sset ∪ Tset = Finset.univ := by
              ext y; simp only [Sset, Tset, Finset.mem_union, Finset.mem_filter, Finset.mem_univ, true_and]
              exact iff_true_intro (em _)
            let US := ∑ y ∈ Sset, u y
            let VS := ∑ y ∈ Sset, v y
            let WS := ∑ y ∈ Sset, w y
            let UT := ∑ y ∈ Tset, u y
            let VT := ∑ y ∈ Tset, v y
            let WT := ∑ y ∈ Tset, w y
            have hU : US + UT = 1 := by
              dsimp [US, UT]; rw [← Finset.sum_union hdisj, hunion, hsum_u]
            have hV : VS + VT = 1 := by
              dsimp [VS, VT]; rw [← Finset.sum_union hdisj, hunion, hsum_v]
            have hW : WS + WT = 1 := by
              dsimp [WS, WT]; rw [← Finset.sum_union hdisj, hunion, hsum_w]
            have hWS_eq : WS = pz * US + qz * VS := by
              dsimp [WS, US, VS]; simp_rw [hw_eq, Finset.sum_add_distrib, ← Finset.mul_sum]
            have hWT_eq : WT = pz * UT + qz * VT := by
              dsimp [WT, UT, VT]; simp_rw [hw_eq, Finset.sum_add_distrib, ← Finset.mul_sum]
            have hSz_eq : Sz z = US + VT := by
              dsimp [Sz]
              rw [ite_eq_right (fun h => absurd h hmz_pos.ne')]
              simp_rw [hsup2]
              rw [← hunion, Finset.sum_union hdisj]
              congr 1
              · refine Finset.sum_congr rfl fun y hy => ?_
                have hlt : v y < u y := (Finset.mem_filter.mp hy).2
                exact max_eq_left hlt.le
              · refine Finset.sum_congr rfl fun y hy => ?_
                have hle : u y ≤ v y := not_lt.mp (Finset.mem_filter.mp hy).2
                exact max_eq_right hle
            let t : ℝ := Sz z - 1
            have ht_eq1 : US - VS = t := by dsimp [t]; linarith
            have ht_eq2 : VT - UT = t := by dsimp [t]; linarith
            have ht_nn : 0 ≤ t := sub_nonneg.mpr (hperz z).2
            -- u y ≤ M0 z * w y and v y ≤ M1 z * w y
            have hu_le : US ≤ M0 z * WS := by
              dsimp [US, WS]; rw [Finset.mul_sum]
              refine Finset.sum_le_sum fun y _ => ?_
              have h1 := condP_Y_given_XZ_eq_mul_ratio hP.1 0 y z
              rw [ite_eq_right (fun h => absurd h hmz_pos.ne')] at h1
              change u y ≤ M0 z * w y
              have : u y = w y * ratioPM P 0 y z := h1
              rw [this, mul_comm (M0 z)]
              exact mul_le_mul_of_nonneg_left
                (Finset.le_sup' (f := fun y' => ratioPM P 0 y' z) (Finset.mem_univ y))
                (div_nonneg (margYZ_nonneg hP.1 _) hmz_pos.le)
            have hv_le : VT ≤ M1 z * WT := by
              dsimp [VT, WT]; rw [Finset.mul_sum]
              refine Finset.sum_le_sum fun y _ => ?_
              have h1 := condP_Y_given_XZ_eq_mul_ratio hP.1 1 y z
              rw [ite_eq_right (fun h => absurd h hmz_pos.ne')] at h1
              change v y ≤ M1 z * w y
              have : v y = w y * ratioPM P 1 y z := h1
              rw [this, mul_comm (M1 z)]
              exact mul_le_mul_of_nonneg_left
                (Finset.le_sup' (f := fun y' => ratioPM P 1 y' z) (Finset.mem_univ y))
                (div_nonneg (margYZ_nonneg hP.1 _) hmz_pos.le)
            have hA_bd : qz * t ≤ (M0 z - 1) * WS := by
              have hUS_eq : US = WS + qz * t := by
                calc US = (pz + qz) * US := by rw [hpzqz, one_mul]
                  _ = (pz * US + qz * VS) + qz * (US - VS) := by ring
                  _ = WS + qz * t := by rw [← hWS_eq, ht_eq1]
              linarith
            have hB_bd : pz * t ≤ (M1 z - 1) * WT := by
              have hVT_eq : VT = WT + pz * t := by
                calc VT = (pz + qz) * VT := by rw [hpzqz, one_mul]
                  _ = (pz * UT + qz * VT) + pz * (VT - UT) := by ring
                  _ = WT + pz * t := by rw [← hWT_eq, ht_eq2]
              linarith
            rcases ht_nn.eq_or_lt with ht0 | ht_pos
            · change margX P 1 * a z + margX P 0 * b z + min (a z) (b z) * t ≤ _
              rw [← ht0, mul_zero, add_zero]
              have h1 : margX P 1 * a z ≤ margX P 1 * (a z * M0 z) := by
                rw [← mul_assoc]; exact le_mul_of_one_le_right (mul_nonneg hq_nn ha_nn) hM0
              have h2 : margX P 0 * b z ≤ margX P 0 * (b z * M1 z) := by
                rw [← mul_assoc]; exact le_mul_of_one_le_right (mul_nonneg hp_nn hb_nn) hM1
              linarith
            · have hWS_pos : 0 < WS := by
                have hWS_nn : 0 ≤ WS := Finset.sum_nonneg fun y _ =>
                  div_nonneg (margYZ_nonneg hP.1 _) hmz_pos.le
                rcases hWS_nn.eq_or_lt with h0 | hpos
                · exfalso; rw [← h0, mul_zero] at hA_bd; linarith [mul_pos hqz_pos ht_pos]
                · exact hpos
              have hWT_pos : 0 < WT := by
                have hWT_nn : 0 ≤ WT := Finset.sum_nonneg fun y _ =>
                  div_nonneg (margYZ_nonneg hP.1 _) hmz_pos.le
                rcases hWT_nn.eq_or_lt with h0 | hpos
                · exfalso; rw [← h0, mul_zero] at hB_bd; linarith [mul_pos hpz_pos ht_pos]
                · exact hpos
              exact binary_X_cs_step hp_pos hq_pos hpq hazpos hbzpos (hmargZ_eq z)
                hWS_pos hWT_pos hW ht_pos hA_bd hB_bd
  have hZgX : expIInf_XYZ P ≤ expIInf_XZ P * expCondInf_ZGivenX P := by
    have hsum_nn : 0 ≤ ∑ z : Z, min (a z) (b z) * (Sz z - 1) :=
      Finset.sum_nonneg fun z _ => mul_nonneg
        (le_min (condP_nonneg hP.1 0 (Classical.arbitrary _) z).2.1
          (condP_nonneg hP.1 1 (Classical.arbitrary _) z).2.1)
        (sub_nonneg.mpr (hperz z).2)
    nlinarith
  exact ⟨hYZJ, le_trans hYZJ (mul_le_mul_of_nonneg_left hZ (by linarith)),
    le_trans hYZJ (mul_le_mul_of_nonneg_left hZY (by linarith)),
    le_trans hYZJ (mul_le_mul_of_nonneg_left hY (by linarith)), hZgX⟩

/-! ### Explicit Rational `α = ∞` Counterexamples for All Failing Variants -/

/-- Witness `W_inf_1` (`2 × 2 × 1`, 3 atoms): refutes `I_∞^{X|Z}`, `I_∞^X`, `I_∞^{XZ}` (`44 > 35`). -/
def winf1 : Fin 2 × Fin 2 × Fin 1 → ℝ
  | (0, 0, 0) => 4 / 8
  | (0, 1, 0) => 3 / 8
  | (1, 1, 0) => 1 / 8
  | _ => 0

theorem refute_alpha_inf_XGivenZ_X_XZ :
    IsProb winf1 ∧
    expIInf_XZ winf1 * expCondInf_XGivenZ winf1 < expIInf_XYZ winf1 ∧
    expIInf_XZ winf1 * expCondInf_X winf1 < expIInf_XYZ winf1 ∧
    expIInf_XZ winf1 * expCondInf_XZJoint winf1 < expIInf_XYZ winf1 := by
  have hsup2 : ∀ f : Fin 2 → ℝ, Finset.univ.sup' Finset.univ_nonempty f = max (f 0) (f 1) := fun f =>
    le_antisymm (Finset.sup'_le _ _ fun x _ => by fin_cases x <;> simp)
      (max_le (Finset.le_sup' f (Finset.mem_univ 0)) (Finset.le_sup' f (Finset.mem_univ 1)))
  have hsup1 : ∀ f : Fin 1 → ℝ, Finset.univ.sup' Finset.univ_nonempty f = f 0 := fun f =>
    le_antisymm (Finset.sup'_le _ _ fun x _ => by fin_cases x; simp) (Finset.le_sup' f (Finset.mem_univ 0))
  have hprob : IsProb winf1 := by
    refine ⟨fun ⟨x, y, z⟩ => by fin_cases x <;> fin_cases y <;> fin_cases z <;> norm_num [winf1], ?_⟩
    simp_rw [Fintype.sum_prod_type]
    norm_num [Fin.sum_univ_two, Fin.sum_univ_one, winf1]
  have hmX : ∀ x, margX winf1 x = if x = 0 then 7 / 8 else 1 / 8 := fun x => by
    fin_cases x <;> norm_num [margX, Fin.sum_univ_two, Fin.sum_univ_one, winf1]
  have hmZ : margZ winf1 0 = 1 := by
    norm_num [margZ, Fin.sum_univ_two, winf1]
  have hmXZ : ∀ x, margXZ winf1 (x, 0) = if x = 0 then 7 / 8 else 1 / 8 := fun x => by
    fin_cases x <;> norm_num [margXZ, Fin.sum_univ_two, winf1]
  have hmYZ : ∀ y, margYZ winf1 (y, 0) = 1 / 2 := fun y => by
    fin_cases y <;> norm_num [margYZ, Fin.sum_univ_two, winf1]
  have hXYZ : expIInf_XYZ winf1 = 11 / 7 := by
    unfold expIInf_XYZ condP_YZ_given_X
    simp_rw [hsup2, Fin.sum_univ_one, Fin.sum_univ_two, hmX]
    norm_num [winf1]
  have hXZ : expIInf_XZ winf1 = 1 := by
    unfold expIInf_XZ condP_Z_given_X
    simp_rw [hsup2, Fin.sum_univ_one, hmX, hmXZ]
    norm_num
  have hXgZ : expCondInf_XGivenZ winf1 = 5 / 4 := by
    unfold expCondInf_XGivenZ condP_X_given_YZ
    simp_rw [hsup1, hsup2, Fin.sum_univ_two, hmZ, hmYZ]
    norm_num [winf1]
  have hXZJ : expCondInf_XZJoint winf1 = 5 / 4 := by
    unfold expCondInf_XZJoint condP_X_given_YZ
    simp_rw [Fin.sum_univ_one, hsup2, Fin.sum_univ_two, hmZ, hmYZ]
    norm_num [winf1]
  have hX : expCondInf_X winf1 = 5 / 4 := by
    unfold expCondInf_X
    simp only [Fin.sum_univ_two, hmX, ↓reduceIte, show (1 : Fin 2) ≠ 0 by decide]
    have hs0 : Finset.univ.sup' Finset.univ_nonempty (fun yz : Fin 2 × Fin 1 => ratioPM winf1 0 yz.1 yz.2) = 8 / 7 := by
      refine le_antisymm (Finset.sup'_le _ _ fun ⟨y, z⟩ _ => ?_) ?_
      · fin_cases y <;> fin_cases z <;> norm_num [ratioPM, markovRef, hmZ, hmXZ, hmYZ, winf1]
      · have hval : ratioPM winf1 0 0 0 = 8 / 7 := by
          norm_num [ratioPM, markovRef, hmZ, hmXZ, hmYZ, winf1]
        exact le_trans (le_of_eq hval.symm)
          (Finset.le_sup' (f := fun yz : Fin 2 × Fin 1 => ratioPM winf1 0 yz.1 yz.2) (Finset.mem_univ (0, 0)))
    have hs1 : Finset.univ.sup' Finset.univ_nonempty (fun yz : Fin 2 × Fin 1 => ratioPM winf1 1 yz.1 yz.2) = 2 := by
      refine le_antisymm (Finset.sup'_le _ _ fun ⟨y, z⟩ _ => ?_) ?_
      · fin_cases y <;> fin_cases z <;> norm_num [ratioPM, markovRef, hmZ, hmXZ, hmYZ, winf1]
      · have hval : ratioPM winf1 1 1 0 = 2 := by
          norm_num [ratioPM, markovRef, hmZ, hmXZ, hmYZ, winf1]
        exact le_trans (le_of_eq hval.symm)
          (Finset.le_sup' (f := fun yz : Fin 2 × Fin 1 => ratioPM winf1 1 yz.1 yz.2) (Finset.mem_univ (1, 0)))
    rw [hs0, hs1]; norm_num
  refine ⟨hprob, ?_, ?_, ?_⟩
  · rw [hXYZ, hXZ, hXgZ]; norm_num
  · rw [hXYZ, hXZ, hX]; norm_num
  · rw [hXYZ, hXZ, hXZJ]; norm_num

/-- Witness `W_inf_2` (`3 × 2 × 2`, 4 atoms): refutes `I_∞^Z`, `I_∞^{Z|Y}`, `I_∞^{YZ}` (`6 > 5`). -/
def winf2 : Fin 3 × Fin 2 × Fin 2 → ℝ
  | (0, 0, 1) => 3 / 8
  | (0, 1, 1) => 3 / 8
  | (1, 0, 0) => 1 / 8
  | (2, 1, 0) => 1 / 8
  | _ => 0

theorem refute_alpha_inf_Z_ZGivenY_YZ :
    IsProb winf2 ∧
    expIInf_XZ winf2 * expCondInf_Z winf2 < expIInf_XYZ winf2 ∧
    expIInf_XZ winf2 * expCondInf_ZGivenY winf2 < expIInf_XYZ winf2 ∧
    expIInf_XZ winf2 * expCondInf_YZJoint winf2 < expIInf_XYZ winf2 := by
  have hsup3 : ∀ f : Fin 3 → ℝ, Finset.univ.sup' Finset.univ_nonempty f = max (f 0) (max (f 1) (f 2)) := fun f =>
    le_antisymm (Finset.sup'_le _ _ fun x _ => by
        fin_cases x
        · exact le_max_left _ _
        · exact le_max_of_le_right (le_max_left _ _)
        · exact le_max_of_le_right (le_max_right _ _))
      (max_le (Finset.le_sup' f (Finset.mem_univ 0))
        (max_le (Finset.le_sup' f (Finset.mem_univ 1)) (Finset.le_sup' f (Finset.mem_univ 2))))
  have hsup2 : ∀ f : Fin 2 → ℝ, Finset.univ.sup' Finset.univ_nonempty f = max (f 0) (f 1) := fun f =>
    le_antisymm (Finset.sup'_le _ _ fun x _ => by fin_cases x <;> simp)
      (max_le (Finset.le_sup' f (Finset.mem_univ 0)) (Finset.le_sup' f (Finset.mem_univ 1)))
  have hprob : IsProb winf2 := by
    refine ⟨fun ⟨x, y, z⟩ => by fin_cases x <;> fin_cases y <;> fin_cases z <;> norm_num [winf2], ?_⟩
    simp_rw [Fintype.sum_prod_type]
    norm_num [Fin.sum_univ_three, Fin.sum_univ_two, winf2]
  have hmX : ∀ x, margX winf2 x = match x with | 0 => 3 / 4 | 1 => 1 / 8 | 2 => 1 / 8 := fun x => by
    fin_cases x <;> norm_num [margX, Fin.sum_univ_two, winf2]
  have hmY : ∀ y, margY winf2 y = 1 / 2 := fun y => by
    fin_cases y <;> norm_num [margY, Fin.sum_univ_three, Fin.sum_univ_two, winf2]
  have hmZ : ∀ z, margZ winf2 z = if z = 0 then 1 / 4 else 3 / 4 := fun z => by
    fin_cases z <;> norm_num [margZ, Fin.sum_univ_three, Fin.sum_univ_two, winf2]
  have hmXZ : ∀ x z, margXZ winf2 (x, z) = match x, z with
      | 0, 1 => 3 / 4 | 1, 0 => 1 / 8 | 2, 0 => 1 / 8 | _, _ => 0 := fun x z => by
    fin_cases x <;> fin_cases z <;> norm_num [margXZ, Fin.sum_univ_two, winf2]
  have hmYZ : ∀ y z, margYZ winf2 (y, z) = if z = 0 then 1 / 8 else 3 / 8 := fun y z => by
    fin_cases y <;> fin_cases z <;> norm_num [margYZ, Fin.sum_univ_three, winf2]
  have hXYZ : expIInf_XYZ winf2 = 3 := by
    unfold expIInf_XYZ condP_YZ_given_X
    simp_rw [hsup3, Fin.sum_univ_two, hmX]
    norm_num [winf2]
  have hXZ : expIInf_XZ winf2 = 2 := by
    unfold expIInf_XZ condP_Z_given_X
    simp_rw [hsup3, Fin.sum_univ_two, hmX, hmXZ]
    norm_num
  have hYZJ : expCondInf_YZJoint winf2 = 5 / 4 := by
    unfold expCondInf_YZJoint condP_Y_given_XZ
    simp_rw [hsup3, Fin.sum_univ_two, hmZ, hmXZ]
    norm_num [winf2]
  have hZ : expCondInf_Z winf2 = 5 / 4 := by
    unfold expCondInf_Z
    simp only [Fin.sum_univ_two, hmZ, ↓reduceIte, show (1 : Fin 2) ≠ 0 by decide]
    have hs0 : Finset.univ.sup' Finset.univ_nonempty (fun xy : Fin 3 × Fin 2 => ratioPM winf2 xy.1 xy.2 0) = 2 := by
      refine le_antisymm (Finset.sup'_le _ _ fun ⟨x, y⟩ _ => ?_) ?_
      · fin_cases x <;> fin_cases y <;> norm_num [ratioPM, markovRef, hmZ, hmXZ, hmYZ, winf2]
      · have hval : ratioPM winf2 1 0 0 = 2 := by
          norm_num [ratioPM, markovRef, hmZ, hmXZ, hmYZ, winf2]
        exact le_trans (le_of_eq hval.symm)
          (Finset.le_sup' (f := fun xy : Fin 3 × Fin 2 => ratioPM winf2 xy.1 xy.2 0) (Finset.mem_univ (1, 0)))
    have hs1 : Finset.univ.sup' Finset.univ_nonempty (fun xy : Fin 3 × Fin 2 => ratioPM winf2 xy.1 xy.2 1) = 1 := by
      refine le_antisymm (Finset.sup'_le _ _ fun ⟨x, y⟩ _ => ?_) ?_
      · fin_cases x <;> fin_cases y <;> norm_num [ratioPM, markovRef, hmZ, hmXZ, hmYZ, winf2]
      · have hval : ratioPM winf2 0 0 1 = 1 := by
          norm_num [ratioPM, markovRef, hmZ, hmXZ, hmYZ, winf2]
        exact le_trans (le_of_eq hval.symm)
          (Finset.le_sup' (f := fun xy : Fin 3 × Fin 2 => ratioPM winf2 xy.1 xy.2 1) (Finset.mem_univ (0, 0)))
    rw [hs0, hs1]; norm_num
  have hZY : expCondInf_ZGivenY winf2 = 5 / 4 := by
    unfold expCondInf_ZGivenY
    simp_rw [hsup2, hmY, Fin.sum_univ_two, hsup3, hmYZ, ratioPM, markovRef, hmZ, hmXZ, hmYZ]
    norm_num [winf2]
  refine ⟨hprob, ?_, ?_, ?_⟩
  · rw [hXYZ, hXZ, hZ]; norm_num
  · rw [hXYZ, hXZ, hZY]; norm_num
  · rw [hXYZ, hXZ, hYZJ]; norm_num

/-- Witness `W_inf_3` (`3 × 2 × 2`, 3 atoms): refutes `I_∞^Y` (`125 > 116`) and `diff_XZY`. -/
def winf3 : Fin 3 × Fin 2 × Fin 2 → ℝ
  | (0, 0, 1) => 19 / 25
  | (1, 0, 0) => 5 / 25
  | (2, 1, 0) => 1 / 25
  | _ => 0

theorem refute_alpha_inf_Y :
    IsProb winf3 ∧ expIInf_XZ winf3 * expCondInf_Y winf3 < expIInf_XYZ winf3 := by
  have hsup3 : ∀ f : Fin 3 → ℝ, Finset.univ.sup' Finset.univ_nonempty f = max (f 0) (max (f 1) (f 2)) := fun f =>
    le_antisymm (Finset.sup'_le _ _ fun x _ => by
        fin_cases x
        · exact le_max_left _ _
        · exact le_max_of_le_right (le_max_left _ _)
        · exact le_max_of_le_right (le_max_right _ _))
      (max_le (Finset.le_sup' f (Finset.mem_univ 0))
        (max_le (Finset.le_sup' f (Finset.mem_univ 1)) (Finset.le_sup' f (Finset.mem_univ 2))))
  have hprob : IsProb winf3 := by
    refine ⟨fun ⟨x, y, z⟩ => by fin_cases x <;> fin_cases y <;> fin_cases z <;> norm_num [winf3], ?_⟩
    simp_rw [Fintype.sum_prod_type]
    norm_num [Fin.sum_univ_three, Fin.sum_univ_two, winf3]
  have hmX : ∀ x, margX winf3 x = match x with | 0 => 19 / 25 | 1 => 5 / 25 | 2 => 1 / 25 := fun x => by
    fin_cases x <;> norm_num [margX, Fin.sum_univ_two, winf3]
  have hmY : ∀ y, margY winf3 y = if y = 0 then 24 / 25 else 1 / 25 := fun y => by
    fin_cases y <;> norm_num [margY, Fin.sum_univ_three, Fin.sum_univ_two, winf3]
  have hmZ : ∀ z, margZ winf3 z = if z = 0 then 6 / 25 else 19 / 25 := fun z => by
    fin_cases z <;> norm_num [margZ, Fin.sum_univ_three, Fin.sum_univ_two, winf3]
  have hmXZ : ∀ x z, margXZ winf3 (x, z) = match x, z with
      | 0, 1 => 19 / 25 | 1, 0 => 5 / 25 | 2, 0 => 1 / 25 | _, _ => 0 := fun x z => by
    fin_cases x <;> fin_cases z <;> norm_num [margXZ, Fin.sum_univ_two, winf3]
  have hmYZ : ∀ y z, margYZ winf3 (y, z) = match y, z with
      | 0, 0 => 5 / 25 | 0, 1 => 19 / 25 | 1, 0 => 1 / 25 | 1, 1 => 0 := fun y z => by
    fin_cases y <;> fin_cases z <;> norm_num [margYZ, Fin.sum_univ_three, winf3]
  have hXYZ : expIInf_XYZ winf3 = 3 := by
    unfold expIInf_XYZ condP_YZ_given_X
    simp_rw [hsup3, Fin.sum_univ_two, hmX]
    norm_num [winf3]
  have hXZ : expIInf_XZ winf3 = 2 := by
    unfold expIInf_XZ condP_Z_given_X
    simp_rw [hsup3, Fin.sum_univ_two, hmX, hmXZ]
    norm_num
  have hY : expCondInf_Y winf3 = 174 / 125 := by
    unfold expCondInf_Y
    simp only [Fin.sum_univ_two, hmY, ↓reduceIte, show (1 : Fin 2) ≠ 0 by decide]
    have hs0 : Finset.univ.sup' Finset.univ_nonempty (fun xz : Fin 3 × Fin 2 => ratioPM winf3 xz.1 0 xz.2) = 6 / 5 := by
      refine le_antisymm (Finset.sup'_le _ _ fun ⟨x, z⟩ _ => ?_) ?_
      · fin_cases x <;> fin_cases z <;> norm_num [ratioPM, markovRef, hmZ, hmXZ, hmYZ, winf3]
      · have hval : ratioPM winf3 1 0 0 = 6 / 5 := by
          norm_num [ratioPM, markovRef, hmZ, hmXZ, hmYZ, winf3]
        exact le_trans (le_of_eq hval.symm)
          (Finset.le_sup' (f := fun xz : Fin 3 × Fin 2 => ratioPM winf3 xz.1 0 xz.2) (Finset.mem_univ (1, 0)))
    have hs1 : Finset.univ.sup' Finset.univ_nonempty (fun xz : Fin 3 × Fin 2 => ratioPM winf3 xz.1 1 xz.2) = 6 := by
      refine le_antisymm (Finset.sup'_le _ _ fun ⟨x, z⟩ _ => ?_) ?_
      · fin_cases x <;> fin_cases z <;> norm_num [ratioPM, markovRef, hmZ, hmXZ, hmYZ, winf3]
      · have hval : ratioPM winf3 2 1 0 = 6 := by
          norm_num [ratioPM, markovRef, hmZ, hmXZ, hmYZ, winf3]
        exact le_trans (le_of_eq hval.symm)
          (Finset.le_sup' (f := fun xz : Fin 3 × Fin 2 => ratioPM winf3 xz.1 1 xz.2) (Finset.mem_univ (2, 0)))
    rw [hs0, hs1]; norm_num
  refine ⟨hprob, ?_⟩
  rw [hXYZ, hXZ, hY]; norm_num

/-- Witness `W_inf_4` (`3 × 2 × 2`, `X ⊥ Z`, denominator 30): minimal `|X| = 3` witness refuting `I_∞^{Z|X}` (`10 > 9`). -/
def winf4 : Fin 3 × Fin 2 × Fin 2 → ℝ
  | (0, 0, 0) => 4 / 30
  | (0, 0, 1) => 4 / 30
  | (0, 1, 1) => 4 / 30
  | (1, 0, 0) => 1 / 30
  | (1, 1, 0) => 1 / 30
  | (1, 0, 1) => 4 / 30
  | (2, 1, 0) => 4 / 30
  | (2, 0, 1) => 4 / 30
  | (2, 1, 1) => 4 / 30
  | _ => 0

theorem refute_alpha_inf_ZGivenX :
    IsProb winf4 ∧ expIInf_XZ winf4 * expCondInf_ZGivenX winf4 < expIInf_XYZ winf4 := by
  have hsup3 : ∀ f : Fin 3 → ℝ, Finset.univ.sup' Finset.univ_nonempty f = max (f 0) (max (f 1) (f 2)) := fun f =>
    le_antisymm (Finset.sup'_le _ _ fun x _ => by
        fin_cases x
        · exact le_max_left _ _
        · exact le_max_of_le_right (le_max_left _ _)
        · exact le_max_of_le_right (le_max_right _ _))
      (max_le (Finset.le_sup' f (Finset.mem_univ 0))
        (max_le (Finset.le_sup' f (Finset.mem_univ 1)) (Finset.le_sup' f (Finset.mem_univ 2))))
  have hsup2 : ∀ f : Fin 2 → ℝ, Finset.univ.sup' Finset.univ_nonempty f = max (f 0) (f 1) := fun f =>
    le_antisymm (Finset.sup'_le _ _ fun x _ => by fin_cases x <;> simp)
      (max_le (Finset.le_sup' f (Finset.mem_univ 0)) (Finset.le_sup' f (Finset.mem_univ 1)))
  have hprob : IsProb winf4 := by
    refine ⟨fun ⟨x, y, z⟩ => by fin_cases x <;> fin_cases y <;> fin_cases z <;> norm_num [winf4], ?_⟩
    simp_rw [Fintype.sum_prod_type]
    norm_num [Fin.sum_univ_three, Fin.sum_univ_two, winf4]
  have hmX : ∀ x, margX winf4 x = match x with | 0 => 12 / 30 | 1 => 6 / 30 | 2 => 12 / 30 := fun x => by
    fin_cases x <;> norm_num [margX, Fin.sum_univ_two, winf4]
  have hmZ : ∀ z, margZ winf4 z = if z = 0 then 10 / 30 else 20 / 30 := fun z => by
    fin_cases z <;> norm_num [margZ, Fin.sum_univ_three, Fin.sum_univ_two, winf4]
  have hmXZ : ∀ x z, margXZ winf4 (x, z) = match x, z with
      | 0, 0 => 4 / 30 | 0, 1 => 8 / 30 | 1, 0 => 2 / 30 | 1, 1 => 4 / 30
      | 2, 0 => 4 / 30 | 2, 1 => 8 / 30 := fun x z => by
    fin_cases x <;> fin_cases z <;> norm_num [margXZ, Fin.sum_univ_two, winf4]
  have hmYZ : ∀ y z, margYZ winf4 (y, z) = match y, z with
      | 0, 0 => 5 / 30 | 1, 0 => 5 / 30 | 0, 1 => 12 / 30 | 1, 1 => 8 / 30 := fun y z => by
    fin_cases y <;> fin_cases z <;> norm_num [margYZ, Fin.sum_univ_three, winf4]
  have hXYZ : expIInf_XYZ winf4 = 5 / 3 := by
    unfold expIInf_XYZ condP_YZ_given_X
    simp_rw [hsup3, Fin.sum_univ_two, hmX]
    norm_num [winf4]
  have hXZ : expIInf_XZ winf4 = 1 := by
    unfold expIInf_XZ condP_Z_given_X
    simp_rw [hsup3, Fin.sum_univ_two, hmX, hmXZ]
    norm_num
  have hZgX : expCondInf_ZGivenX winf4 = 3 / 2 := by
    unfold expCondInf_ZGivenX condP_Z_given_X
    simp_rw [hsup3, hmX, Fin.sum_univ_two, hmXZ, hsup2, ratioPM, markovRef, hmZ, hmXZ, hmYZ]
    norm_num [winf4]
  refine ⟨hprob, ?_⟩
  rw [hXYZ, hXZ, hZgX]; norm_num

/-- Witness `W_inf_5` (`3 × 2 × 2`, 3 atoms): refutes `diff_XZY = I_∞((X,Z), Y) - I_∞(Z, Y)` (`9 > 8`). -/
def winf5 : Fin 3 × Fin 2 × Fin 2 → ℝ
  | (0, 0, 1) => 6 / 8
  | (1, 0, 0) => 1 / 8
  | (2, 1, 0) => 1 / 8
  | _ => 0

theorem refute_alpha_inf_diffXZY :
    IsProb winf5 ∧ expIInf_XZ winf5 * expCondInf_diffXZY winf5 < expIInf_XYZ winf5 := by
  have hsup3 : ∀ f : Fin 3 → ℝ, Finset.univ.sup' Finset.univ_nonempty f = max (f 0) (max (f 1) (f 2)) := fun f =>
    le_antisymm (Finset.sup'_le _ _ fun x _ => by
        fin_cases x
        · exact le_max_left _ _
        · exact le_max_of_le_right (le_max_left _ _)
        · exact le_max_of_le_right (le_max_right _ _))
      (max_le (Finset.le_sup' f (Finset.mem_univ 0))
        (max_le (Finset.le_sup' f (Finset.mem_univ 1)) (Finset.le_sup' f (Finset.mem_univ 2))))
  have hsup2 : ∀ f : Fin 2 → ℝ, Finset.univ.sup' Finset.univ_nonempty f = max (f 0) (f 1) := fun f =>
    le_antisymm (Finset.sup'_le _ _ fun x _ => by fin_cases x <;> simp)
      (max_le (Finset.le_sup' f (Finset.mem_univ 0)) (Finset.le_sup' f (Finset.mem_univ 1)))
  have hprob : IsProb winf5 := by
    refine ⟨fun ⟨x, y, z⟩ => by fin_cases x <;> fin_cases y <;> fin_cases z <;> norm_num [winf5], ?_⟩
    simp_rw [Fintype.sum_prod_type]
    norm_num [Fin.sum_univ_three, Fin.sum_univ_two, winf5]
  have hmX : ∀ x, margX winf5 x = match x with | 0 => 6 / 8 | 1 => 1 / 8 | 2 => 1 / 8 := fun x => by
    fin_cases x <;> norm_num [margX, Fin.sum_univ_two, winf5]
  have hmZ : ∀ z, margZ winf5 z = if z = 0 then 2 / 8 else 6 / 8 := fun z => by
    fin_cases z <;> norm_num [margZ, Fin.sum_univ_three, Fin.sum_univ_two, winf5]
  have hmXZ : ∀ x z, margXZ winf5 (x, z) = match x, z with
      | 0, 1 => 6 / 8 | 1, 0 => 1 / 8 | 2, 0 => 1 / 8 | _, _ => 0 := fun x z => by
    fin_cases x <;> fin_cases z <;> norm_num [margXZ, Fin.sum_univ_two, winf5]
  have hmYZ : ∀ y z, margYZ winf5 (y, z) = match y, z with
      | 0, 0 => 1 / 8 | 0, 1 => 6 / 8 | 1, 0 => 1 / 8 | 1, 1 => 0 := fun y z => by
    fin_cases y <;> fin_cases z <;> norm_num [margYZ, Fin.sum_univ_three, winf5]
  have hXYZ : expIInf_XYZ winf5 = 3 := by
    unfold expIInf_XYZ condP_YZ_given_X
    simp_rw [hsup3, Fin.sum_univ_two, hmX]
    norm_num [winf5]
  have hXZ : expIInf_XZ winf5 = 2 := by
    unfold expIInf_XZ condP_Z_given_X
    simp_rw [hsup3, Fin.sum_univ_two, hmX, hmXZ]
    norm_num
  have hdiff : expCondInf_diffXZY winf5 = 4 / 3 := by
    unfold expCondInf_diffXZY
    simp only [Fin.sum_univ_two]
    have hnum0 : Finset.univ.sup' Finset.univ_nonempty (fun xz : Fin 3 × Fin 2 => condP_Y_given_XZ winf5 xz.1 0 xz.2) = 1 := by
      refine le_antisymm (Finset.sup'_le _ _ fun ⟨x, z⟩ _ => ?_) ?_
      · fin_cases x <;> fin_cases z <;> norm_num [condP_Y_given_XZ, hmXZ, winf5]
      · have hval : condP_Y_given_XZ winf5 0 0 1 = 1 := by
          norm_num [condP_Y_given_XZ, hmXZ, winf5]
        exact le_trans (le_of_eq hval.symm)
          (Finset.le_sup' (f := fun xz : Fin 3 × Fin 2 => condP_Y_given_XZ winf5 xz.1 0 xz.2) (Finset.mem_univ (0, 1)))
    have hnum1 : Finset.univ.sup' Finset.univ_nonempty (fun xz : Fin 3 × Fin 2 => condP_Y_given_XZ winf5 xz.1 1 xz.2) = 1 := by
      refine le_antisymm (Finset.sup'_le _ _ fun ⟨x, z⟩ _ => ?_) ?_
      · fin_cases x <;> fin_cases z <;> norm_num [condP_Y_given_XZ, hmXZ, winf5]
      · have hval : condP_Y_given_XZ winf5 2 1 0 = 1 := by
          norm_num [condP_Y_given_XZ, hmXZ, winf5]
        exact le_trans (le_of_eq hval.symm)
          (Finset.le_sup' (f := fun xz : Fin 3 × Fin 2 => condP_Y_given_XZ winf5 xz.1 1 xz.2) (Finset.mem_univ (2, 0)))
    rw [hnum0, hnum1]
    simp_rw [hsup2, hmZ, hmYZ]
    norm_num
  refine ⟨hprob, ?_⟩
  rw [hXYZ, hXZ, hdiff]; norm_num

/-- Witness `W_inf_5b` (`2 × 2 × 2`, 3 atoms, denominator 4):
    refutes `diff_XZY = I_∞((X,Z), Y) - I_∞(Z, Y)` already at binary `|X| = 2` (`5 > 4`). -/
def winf5b : Fin 2 × Fin 2 × Fin 2 → ℝ
  | (0, 0, 0) => 1 / 4
  | (0, 1, 1) => 1 / 2
  | (1, 0, 1) => 1 / 4
  | _ => 0

theorem refute_alpha_inf_diffXZY_binary_X :
    IsProb winf5b ∧ expIInf_XZ winf5b * expCondInf_diffXZY winf5b < expIInf_XYZ winf5b := by
  have hsup2 : ∀ f : Fin 2 → ℝ, Finset.univ.sup' Finset.univ_nonempty f = max (f 0) (f 1) := fun f =>
    le_antisymm (Finset.sup'_le _ _ fun x _ => by fin_cases x <;> simp)
      (max_le (Finset.le_sup' f (Finset.mem_univ 0)) (Finset.le_sup' f (Finset.mem_univ 1)))
  have hprob : IsProb winf5b := by
    refine ⟨fun ⟨x, y, z⟩ => by fin_cases x <;> fin_cases y <;> fin_cases z <;> norm_num [winf5b], ?_⟩
    simp_rw [Fintype.sum_prod_type]
    norm_num [Fin.sum_univ_two, winf5b]
  have hmX : ∀ x, margX winf5b x = if x = 0 then 3 / 4 else 1 / 4 := fun x => by
    fin_cases x <;> norm_num [margX, Fin.sum_univ_two, winf5b]
  have hmZ : ∀ z, margZ winf5b z = if z = 0 then 1 / 4 else 3 / 4 := fun z => by
    fin_cases z <;> norm_num [margZ, Fin.sum_univ_two, winf5b]
  have hmXZ : ∀ x z, margXZ winf5b (x, z) = match x, z with
      | 0, 0 => 1 / 4 | 0, 1 => 1 / 2 | 1, 1 => 1 / 4 | 1, 0 => 0 := fun x z => by
    fin_cases x <;> fin_cases z <;> norm_num [margXZ, Fin.sum_univ_two, winf5b]
  have hmYZ : ∀ y z, margYZ winf5b (y, z) = match y, z with
      | 0, 0 => 1 / 4 | 0, 1 => 1 / 4 | 1, 1 => 1 / 2 | 1, 0 => 0 := fun y z => by
    fin_cases y <;> fin_cases z <;> norm_num [margYZ, Fin.sum_univ_two, winf5b]
  have hXYZ : expIInf_XYZ winf5b = 2 := by
    unfold expIInf_XYZ condP_YZ_given_X
    simp_rw [hsup2, Fin.sum_univ_two, hmX]
    norm_num [winf5b]
  have hXZ : expIInf_XZ winf5b = 4 / 3 := by
    unfold expIInf_XZ condP_Z_given_X
    simp_rw [hsup2, Fin.sum_univ_two, hmX, hmXZ]
    norm_num
  have hdiff : expCondInf_diffXZY winf5b = 6 / 5 := by
    unfold expCondInf_diffXZY
    simp only [Fin.sum_univ_two]
    have hnum0 : Finset.univ.sup' Finset.univ_nonempty (fun xz : Fin 2 × Fin 2 => condP_Y_given_XZ winf5b xz.1 0 xz.2) = 1 := by
      refine le_antisymm (Finset.sup'_le _ _ fun ⟨x, z⟩ _ => ?_) ?_
      · fin_cases x <;> fin_cases z <;> norm_num [condP_Y_given_XZ, hmXZ, winf5b]
      · have hval : condP_Y_given_XZ winf5b 0 0 0 = 1 := by
          norm_num [condP_Y_given_XZ, hmXZ, winf5b]
        exact le_trans (le_of_eq hval.symm)
          (Finset.le_sup' (f := fun xz : Fin 2 × Fin 2 => condP_Y_given_XZ winf5b xz.1 0 xz.2) (Finset.mem_univ (0, 0)))
    have hnum1 : Finset.univ.sup' Finset.univ_nonempty (fun xz : Fin 2 × Fin 2 => condP_Y_given_XZ winf5b xz.1 1 xz.2) = 1 := by
      refine le_antisymm (Finset.sup'_le _ _ fun ⟨x, z⟩ _ => ?_) ?_
      · fin_cases x <;> fin_cases z <;> norm_num [condP_Y_given_XZ, hmXZ, winf5b]
      · have hval : condP_Y_given_XZ winf5b 0 1 1 = 1 := by
          norm_num [condP_Y_given_XZ, hmXZ, winf5b]
        exact le_trans (le_of_eq hval.symm)
          (Finset.le_sup' (f := fun xz : Fin 2 × Fin 2 => condP_Y_given_XZ winf5b xz.1 1 xz.2) (Finset.mem_univ (0, 1)))
    rw [hnum0, hnum1]
    simp_rw [hsup2, hmZ, hmYZ]
    norm_num
  refine ⟨hprob, ?_⟩
  rw [hXYZ, hXZ, hdiff]; norm_num

/-- Average conditional maximal leakage `E_{P_Z}[I_∞(X, Y | Z = z)]`. -/
noncomputable def avgCondInf {X Y Z : Type*} [Fintype X] [Fintype Y] [Fintype Z] [Nonempty X]
    (P : X × Y × Z → ℝ) : ℝ :=
  ∑ z : Z, if margZ P z = 0 then 0 else
    margZ P z * Real.log (∑ y : Y, Finset.univ.sup' Finset.univ_nonempty (fun x => condP_Y_given_XZ P x y z))

/-- Witness `W_inf_6` (`2 × 2 × 2`, `X ⊥ Z`): refutes `avg_cond = E_{P_Z}[I_∞(X, Y | Z = z)]` (`9 > 8`). -/
def winf6 : Fin 2 × Fin 2 × Fin 2 → ℝ
  | (0, 0, 0) => 1 / 4
  | (1, 1, 0) => 1 / 4
  | (0, 0, 1) => 1 / 8
  | (0, 1, 1) => 1 / 8
  | (1, 0, 1) => 1 / 8
  | (1, 1, 1) => 1 / 8
  | _ => 0

theorem refute_alpha_inf_avgCond :
    IsProb winf6 ∧
    Real.log (expIInf_XZ winf6) + avgCondInf winf6 < Real.log (expIInf_XYZ winf6) := by
  have hsup2 : ∀ f : Fin 2 → ℝ, Finset.univ.sup' Finset.univ_nonempty f = max (f 0) (f 1) := fun f =>
    le_antisymm (Finset.sup'_le _ _ fun x _ => by fin_cases x <;> simp)
      (max_le (Finset.le_sup' f (Finset.mem_univ 0)) (Finset.le_sup' f (Finset.mem_univ 1)))
  have hprob : IsProb winf6 := by
    refine ⟨fun ⟨x, y, z⟩ => by fin_cases x <;> fin_cases y <;> fin_cases z <;> norm_num [winf6], ?_⟩
    simp_rw [Fintype.sum_prod_type]
    norm_num [Fin.sum_univ_two, winf6]
  have hmX : ∀ x, margX winf6 x = 1 / 2 := fun x => by
    fin_cases x <;> norm_num [margX, Fin.sum_univ_two, winf6]
  have hmZ : ∀ z, margZ winf6 z = 1 / 2 := fun z => by
    fin_cases z <;> norm_num [margZ, Fin.sum_univ_two, winf6]
  have hmXZ : ∀ x z, margXZ winf6 (x, z) = 1 / 4 := fun x z => by
    fin_cases x <;> fin_cases z <;> norm_num [margXZ, Fin.sum_univ_two, winf6]
  have hXYZ : expIInf_XYZ winf6 = 3 / 2 := by
    unfold expIInf_XYZ condP_YZ_given_X
    simp_rw [hsup2, Fin.sum_univ_two, hmX]
    norm_num [winf6]
  have hXZ : expIInf_XZ winf6 = 1 := by
    unfold expIInf_XZ condP_Z_given_X
    simp_rw [hsup2, Fin.sum_univ_two, hmX, hmXZ]
    norm_num
  have havg : avgCondInf winf6 = (1 / 2 : ℝ) * Real.log 2 := by
    unfold avgCondInf condP_Y_given_XZ
    simp_rw [Fin.sum_univ_two, hsup2, hmZ, hmXZ]
    norm_num [winf6]
  refine ⟨hprob, ?_⟩
  rw [hXYZ, hXZ, havg, Real.log_one, zero_add]
  have h2 : Real.log 2 < 2 * Real.log (3 / 2) := by
    rw [← Real.log_rpow (by norm_num : (0 : ℝ) < 3 / 2)]
    exact Real.log_lt_log (by norm_num) (by norm_num)
  linarith

/-! ## Part 5: Positive Structural Theorem Under `X ⊥ Z` Independence -/

/-- **PROVED POSITIVE THEOREM (`X ⊥ Z` Independence):**
    Whenever `P_{XZ}(x, z) = P_X(x) P_Z(z)` (i.e., `X` and `Z` are independent),
    `I_α(X, Z) = 0`, `I_α(X, (Y, Z)) = I_α^{YZ}(X, Y | Z)`, and the chain rule
    `I_α(X, (Y, Z)) ≤ I_α(X, Z) + I_α^{Y|Z}(X, Y | Z)` holds for **every**
    `α ∈ (0, 1) ∪ (1, ∞)`. -/
theorem chain_rule_indep_XZ {X Y Z : Type*} [Fintype X] [Fintype Y] [Fintype Z]
    {P : X × Y × Z → ℝ} (hP : IsProb P)
    (hindep : ∀ x z, margXZ P (x, z) = margX P x * margZ P z)
    {α : ℝ} (hα0 : 0 < α) (hα1 : α ≠ 1) :
    sibsonMI_XZ α P = 0 ∧
    sibsonMI_XYZ α P = condYZJoint α P ∧
    sibsonMI_XYZ α P ≤ sibsonMI_XZ α P + condYGivenZ α P := by
  have hXZ_zero : sibsonMI_XZ α P = 0 := by
    unfold sibsonMI_XZ sibsonMI
    have hmA : ∀ x : X, margA (margXZ P) x = margX P x := fun x => sum_margXZ_eq_margX P x
    simp_rw [hmA, hindep]
    have hsum : (∑ z : Z, (∑ x : X, if margX P x * margZ P z = 0 then 0 else
        (margX P x) ^ (1 - α) * (margX P x * margZ P z) ^ α) ^ (1 / α)) = 1 := by
      calc (∑ z : Z, (∑ x : X, if margX P x * margZ P z = 0 then 0 else
              (margX P x) ^ (1 - α) * (margX P x * margZ P z) ^ α) ^ (1 / α))
          = ∑ z : Z, margZ P z := by
            refine Finset.sum_congr rfl fun z _ => ?_
            by_cases hz : margZ P z = 0
            · simp only [hz, mul_zero, ↓reduceIte, Finset.sum_const_zero, one_div]
              exact Real.zero_rpow (inv_ne_zero hα0.ne')
            · have hzpos : 0 < margZ P z := lt_of_le_of_ne (margZ_nonneg hP.1 z) (Ne.symm hz)
              have hinner : (∑ x : X, if margX P x * margZ P z = 0 then 0 else
                  (margX P x) ^ (1 - α) * (margX P x * margZ P z) ^ α) = (margZ P z) ^ α := by
                calc (∑ x : X, if margX P x * margZ P z = 0 then 0 else
                        (margX P x) ^ (1 - α) * (margX P x * margZ P z) ^ α)
                    = ∑ x : X, margX P x * (margZ P z) ^ α := by
                      refine Finset.sum_congr rfl fun x _ => ?_
                      by_cases hx : margX P x = 0
                      · simp [hx]
                      · have hxpos : 0 < margX P x := lt_of_le_of_ne (margX_nonneg hP.1 x) (Ne.symm hx)
                        have hmul_ne : margX P x * margZ P z ≠ 0 := mul_ne_zero hx hz
                        simp only [hmul_ne, ↓reduceIte]
                        rw [Real.mul_rpow hxpos.le hzpos.le, ← mul_assoc,
                          ← Real.rpow_add hxpos, show 1 - α + α = 1 by ring, Real.rpow_one]
                  _ = (∑ x : X, margX P x) * (margZ P z) ^ α := (Finset.sum_mul _ _ _).symm
                  _ = (margZ P z) ^ α := by rw [sum_margX_eq_one hP, one_mul]
              rw [hinner, ← Real.rpow_mul hzpos.le, mul_one_div_cancel hα0.ne', Real.rpow_one]
        _ = 1 := sum_margZ_eq_one hP
    rw [hsum, Real.log_one, mul_zero]
  have hXYZ_eq : sibsonMI_XYZ α P = condYZJoint α P := by
    unfold sibsonMI_XYZ sibsonMI condYZJoint
    congr 2
    have hmA : ∀ x : X, margA (fun p : X × (Y × Z) => P (p.1, p.2.1, p.2.2)) x = margX P x := by
      intro x; unfold margA margX; exact Fintype.sum_prod_type _
    simp_rw [hmA, hindep]
    rw [Fintype.sum_prod_type, Finset.sum_comm]
    refine Finset.sum_congr rfl fun z _ => ?_
    by_cases hz : margZ P z = 0
    · simp only [hz, ↓reduceIte]
      refine Finset.sum_eq_zero fun y _ => ?_
      have h0 : (∑ x : X, if P (x, y, z) = 0 then 0 else (margX P x) ^ (1 - α) * (P (x, y, z)) ^ α) = 0 :=
        Finset.sum_eq_zero fun x _ => by
          split_ifs with hp
          · rfl
          · exfalso; exact (pos_margZ_of_pos hP.1 (lt_of_le_of_ne (hP.1 _) (Ne.symm hp))).ne' hz
      rw [h0, Real.zero_rpow (by positivity)]
    · have hzpos : 0 < margZ P z := lt_of_le_of_ne (margZ_nonneg hP.1 z) (Ne.symm hz)
      simp only [hz, ↓reduceIte, Finset.mul_sum]
      refine Finset.sum_congr rfl fun y _ => ?_
      have hfactor : (∑ x : X, if P (x, y, z) = 0 then 0 else
          (margX P x * margZ P z) ^ (1 - α) * (P (x, y, z)) ^ α) =
          (margZ P z) ^ (1 - α) * (∑ x : X, if P (x, y, z) = 0 then 0 else
            (margX P x) ^ (1 - α) * (P (x, y, z)) ^ α) := by
        rw [Finset.mul_sum]
        refine Finset.sum_congr rfl fun x _ => ?_
        split_ifs with hp
        · rw [mul_zero]
        · have hxpos := pos_margX_of_pos hP.1 (lt_of_le_of_ne (hP.1 _) (Ne.symm hp))
          rw [Real.mul_rpow hxpos.le hzpos.le]; ring
      rw [hfactor, Real.mul_rpow (Real.rpow_nonneg hzpos.le _)
          (Finset.sum_nonneg fun x _ => by
            split_ifs with hp
            · exact le_rfl
            · have htp : 0 < P (x, y, z) := lt_of_le_of_ne (hP.1 _) (Ne.symm hp)
              exact mul_nonneg (Real.rpow_nonneg (pos_margX_of_pos hP.1 htp).le _)
                (Real.rpow_nonneg htp.le _)),
        ← Real.rpow_mul hzpos.le, ← mul_assoc, ← Real.rpow_add hzpos,
        show (α - 1) / α + (1 - α) * (1 / α) = 0 by field_simp [hα0.ne']; ring,
        Real.rpow_zero, one_mul]
  refine ⟨hXZ_zero, hXYZ_eq, ?_⟩
  rw [hXZ_zero, zero_add, hXYZ_eq]
  exact condYZJoint_le_condYGivenZ hP hα0 hα1

end SibsonChainRule

/-! ## Part 6: Axiom Audit -/

#print axioms SibsonChainRule.condYGivenZ_le_renyiDiv
#print axioms SibsonChainRule.condYGivenZ_le_markovDiv
#print axioms SibsonChainRule.condXGivenZ_le_markovDiv
#print axioms SibsonChainRule.condZ_le_markovDiv
#print axioms SibsonChainRule.condZGivenX_le_markovDiv
#print axioms SibsonChainRule.condX_le_markovDiv
#print axioms SibsonChainRule.condZGivenY_le_markovDiv
#print axioms SibsonChainRule.condY_le_markovDiv
#print axioms SibsonChainRule.condYZJoint_le_condYGivenZ
#print axioms SibsonChainRule.refute_all_alpha_lt_one
#print axioms SibsonChainRule.refute_all_variants_alpha_lt_one
#print axioms SibsonChainRule.refute_maxCond_alpha_lt_one
#print axioms SibsonChainRule.witness_alpha_half
#print axioms SibsonChainRule.witness_alpha_two
#print axioms SibsonChainRule.witness_alpha_three
#print axioms SibsonChainRule.refute_all_alpha_gt_one
#print axioms SibsonChainRule.witness_maxCond_alpha_two
#print axioms SibsonChainRule.refute_maxCond_all_alpha_gt_one
#print axioms SibsonChainRule.chain_rule_alpha_inf_Y_given_Z
#print axioms SibsonChainRule.chain_rule_alpha_inf_markovDiv
#print axioms SibsonChainRule.chain_rule_alpha_inf_binary_X
#print axioms SibsonChainRule.refute_alpha_inf_XGivenZ_X_XZ
#print axioms SibsonChainRule.refute_alpha_inf_Z_ZGivenY_YZ
#print axioms SibsonChainRule.refute_alpha_inf_Y
#print axioms SibsonChainRule.refute_alpha_inf_ZGivenX
#print axioms SibsonChainRule.refute_alpha_inf_diffXZY
#print axioms SibsonChainRule.refute_alpha_inf_diffXZY_binary_X
#print axioms SibsonChainRule.refute_alpha_inf_avgCond
#print axioms SibsonChainRule.chain_rule_indep_XZ

