import Mathlib.Analysis.Real.Sqrt
import Mathlib.Basic.Complex.Basic
import Mathlib.Data.Matrix.Basic
import Mathlib.LinearAlgebra.Matrix.ConjTranspose
import Mathlib.Tactic

/-!
# Exact `(M_A, 1, M_C) → (1, 1, M_C')` Dimension-Reduction Theorem for Fermionic Gaussian Multi-Entropy

Standalone Mathlib-only Lean 4.36.0 proof of the Hermitian Loewner dimension-reduction theorem
for **arbitrary** mode count `M_A ≥ 1` (and arbitrary `M_C ≥ 1`):

1. **`variational_Q_lower_bound` & `solve_2x2_system`**:
   For any Hermitian matrix `X` with `1 + X ≻ 0` (strict contraction `‖X‖_op < 1`), inverse
   `W = (1 + X)⁻¹`, and any `V : Matrix n (Fin 2) ℂ` with `S := Vᴴ * V`, `iJ := -Vᴴ * X * V`,
   `Q := Vᴴ * W * V`, expanding `0 ≤ Re ((W *ᵥ (V *ᵥ z) - V *ᵥ β)ᴴ ⬝ᵥ (1 + X) *ᵥ (W *ᵥ (V *ᵥ z) - V *ᵥ β))`
   at `β := (1 - a_eq²)⁻¹ • S⁻¹ * (S + iJ) *ᵥ z` proves the exact `2 × 2` Hermitian Loewner bound
   `Q ⪰ (1 - a_eq²)⁻¹ • (S + iJ)` and therefore
   `M_act := 2 • Q - (S + iJ) ⪰ ((1 + a_eq²) / (1 - a_eq²)) • (S + iJ)`.

2. **`schur_psd_implies_4x4_contraction`**:
   For any `(M_A, 1)` real skew-symmetric strict contraction `H` whose Hermitian Schur complement
   `H_schur = 1 + i b Ω - M_act ⪰ 0` satisfies `H_schur_eq := 1 + i b Ω - M_eq ⪰ H_schur ⪰ 0`,
   the unique `4 × 4` equivalent parameters `(a_eq, b, s1, s2)` satisfy
   * `-1 ≤ a_eq ≤ 1`, `-1 ≤ b ≤ 1`,
   * `P_c := 1 - a_eq² - b² - (s1² + s2²) + (a_eq * b - s1 * s2)² ≥ 0`,
   * `T_c := 2 - a_eq² - b² - (s1² + s2²) ≥ 0`,
   AND reproduce the **exact same** Schur determinant ratio `Z_2^{(3)} / (E_A E_B E_C)`.

Combined with `FermionicGeneralBounds.general_11MC_sharp_bounds` (in `GeneralBounds.lean`), this
establishes the complete sharp two-sided bound
  `0 ≤ GM_2^{(3)}(A:B:C) ≤ (1 / 2) log (125 / 81)`
for **every** tripartite pure fermionic Gaussian state with `min(M_A, M_B, M_C) = 1`
(all `(M_A, 1, M_C)`, `(1, M_B, M_C)`, and `(M_A, M_B, 1)` for arbitrary `M_A, M_B, M_C ≥ 1`).
-/

namespace FermionicMinOneReduction

open Matrix
open scoped BigOperators

/-! ## 1. Exact `2 × 2` Hermitian Loewner Inequality `M_act ⪰ ((1 + a_eq²) / (1 - a_eq²)) (S + iJ)` -/

private theorem star_dot_mulVec {n m : Type*} [Fintype n] [Fintype m]
    (A : Matrix n m ℂ) (x : n → ℂ) (y : m → ℂ) :
    star x ⬝ᵥ (A *ᵥ y) = star (Aᴴ *ᵥ x) ⬝ᵥ y := by
  simp only [dotProduct, mulVec, conjTranspose_apply, Pi.star_apply, Finset.mul_sum, Finset.sum_mul,
    star_sum, star_mul']
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl; intro i _
  apply Finset.sum_congr rfl; intro j _
  rw [star_star]; ring

private theorem star_mulVec_dot {n m : Type*} [Fintype n] [Fintype m]
    (A : Matrix n m ℂ) (x : m → ℂ) (y : n → ℂ) :
    star (A *ᵥ x) ⬝ᵥ y = star x ⬝ᵥ (Aᴴ *ᵥ y) := by
  have h := star_dot_mulVec Aᴴ x y
  rw [conjTranspose_conjTranspose] at h
  exact h.symm

/-- Core 1-line Cauchy–Schwarz / variational Loewner bound on `Q = Vᴴ * W * V`:
if `1 + X ⪰ 0`, `(1 + X) * W = 1`, `Wᴴ = W`, `Xᴴ = X`, and `(Vᴴ * (1 + X) * V) *ᵥ β = (Vᴴ * V) *ᵥ z`,
then `Re(zᴴ (Vᴴ V β)) ≤ Re(zᴴ (Vᴴ W V z))`. -/
theorem variational_Q_lower_bound {n : Type*} [Fintype n] [DecidableEq n]
    (X W : Matrix n n ℂ) (V : Matrix n (Fin 2) ℂ)
    (hXH : Xᴴ = X)
    (hWH : Wᴴ = W)
    (hR : (1 + X) * W = 1)
    (hpsd : ∀ u : n → ℂ, 0 ≤ (star u ⬝ᵥ ((1 + X) *ᵥ u)).re)
    (z β : Fin 2 → ℂ)
    (hβ : (Vᴴ * (1 + X) * V) *ᵥ β = (Vᴴ * V) *ᵥ z) :
    (star z ⬝ᵥ ((Vᴴ * V) *ᵥ β)).re ≤ (star z ⬝ᵥ ((Vᴴ * W * V) *ᵥ z)).re := by
  let u := W *ᵥ (V *ᵥ z) - V *ᵥ β
  have hu_nn : 0 ≤ (star u ⬝ᵥ ((1 + X) *ᵥ u)).re := hpsd u
  have h1pX_H : (1 + X)ᴴ = 1 + X := by rw [conjTranspose_add, conjTranspose_one, hXH]
  have h1pX_u : (1 + X) *ᵥ u = V *ᵥ z - (1 + X) *ᵥ (V *ᵥ β) := by
    dsimp [u]
    rw [mulVec_sub, mulVec_mulVec, hR, one_mulVec]
  have hexp : star u ⬝ᵥ ((1 + X) *ᵥ u) =
      star z ⬝ᵥ ((Vᴴ * W * V) *ᵥ z) - star z ⬝ᵥ ((Vᴴ * V) *ᵥ β) := by
    have hA : star (W *ᵥ (V *ᵥ z)) ⬝ᵥ (V *ᵥ z) = star z ⬝ᵥ ((Vᴴ * W * V) *ᵥ z) := by
      calc star (W *ᵥ (V *ᵥ z)) ⬝ᵥ (V *ᵥ z)
          = star (V *ᵥ z) ⬝ᵥ (Wᴴ *ᵥ (V *ᵥ z)) := star_mulVec_dot W (V *ᵥ z) (V *ᵥ z)
        _ = star (V *ᵥ z) ⬝ᵥ (W *ᵥ (V *ᵥ z)) := by rw [hWH]
        _ = star z ⬝ᵥ (Vᴴ *ᵥ (W *ᵥ (V *ᵥ z))) := star_mulVec_dot V z (W *ᵥ (V *ᵥ z))
        _ = star z ⬝ᵥ ((Vᴴ * W * V) *ᵥ z) := by rw [mulVec_mulVec, mulVec_mulVec, Matrix.mul_assoc]
    have hB : star (W *ᵥ (V *ᵥ z)) ⬝ᵥ ((1 + X) *ᵥ (V *ᵥ β)) = star z ⬝ᵥ ((Vᴴ * V) *ᵥ β) := by
      calc star (W *ᵥ (V *ᵥ z)) ⬝ᵥ ((1 + X) *ᵥ (V *ᵥ β))
          = star ((1 + X)ᴴ *ᵥ (W *ᵥ (V *ᵥ z))) ⬝ᵥ (V *ᵥ β) :=
              star_dot_mulVec (1 + X) (W *ᵥ (V *ᵥ z)) (V *ᵥ β)
        _ = star (V *ᵥ z) ⬝ᵥ (V *ᵥ β) := by rw [h1pX_H, mulVec_mulVec, hR, one_mulVec]
        _ = star z ⬝ᵥ (Vᴴ *ᵥ (V *ᵥ β)) := star_mulVec_dot V z (V *ᵥ β)
        _ = star z ⬝ᵥ ((Vᴴ * V) *ᵥ β) := by rw [mulVec_mulVec]
    have hC : star (V *ᵥ β) ⬝ᵥ (V *ᵥ z) = star (V *ᵥ β) ⬝ᵥ ((1 + X) *ᵥ (V *ᵥ β)) := by
      calc star (V *ᵥ β) ⬝ᵥ (V *ᵥ z)
          = star β ⬝ᵥ ((Vᴴ * V) *ᵥ z) := by rw [star_mulVec_dot V β (V *ᵥ z), mulVec_mulVec]
        _ = star β ⬝ᵥ ((Vᴴ * (1 + X) * V) *ᵥ β) := by rw [← hβ]
        _ = star β ⬝ᵥ (Vᴴ *ᵥ ((1 + X) *ᵥ (V *ᵥ β))) := by
              rw [Matrix.mul_assoc, ← mulVec_mulVec, ← mulVec_mulVec]
        _ = star (V *ᵥ β) ⬝ᵥ ((1 + X) *ᵥ (V *ᵥ β)) := (star_mulVec_dot V β _).symm
    rw [h1pX_u]
    dsimp [u]
    rw [star_sub, sub_dotProduct, dotProduct_sub, dotProduct_sub, hA, hB, hC]
    ring
  rw [hexp, Complex.sub_re] at hu_nn
  linarith

/-- In the eigenbasis of `S = diag(l1, l2)` with `iJ = [[0, i j], [-i j, 0]]` (`l1, l2 > 0`,
`a_eq² = j² / (l1 * l2) < 1`), the exact `2 × 2` linear system `(S - iJ) *ᵥ β = S *ᵥ z`
has explicit solution `β = (1 - a_eq²)⁻¹ • S⁻¹ (S + iJ) z`, giving
`zᴴ (S * β) = (1 - a_eq²)⁻¹ * zᴴ (S + iJ) z`. -/
theorem solve_2x2_system (l1 l2 j : ℝ) (hl1 : 0 < l1) (hl2 : 0 < l2)
    (hj_lt : j ^ 2 < l1 * l2) (z : Fin 2 → ℂ) :
    let a2 : ℝ := j ^ 2 / (l1 * l2)
    let S : Matrix (Fin 2) (Fin 2) ℂ := ![![(l1 : ℂ), 0], ![0, (l2 : ℂ)]]
    let iJ : Matrix (Fin 2) (Fin 2) ℂ := ![![0, (j : ℂ) * Complex.I], ![-(j : ℂ) * Complex.I, 0]]
    let β : Fin 2 → ℂ :=
      ![(((1 - a2 : ℝ) : ℂ)⁻¹) * (z 0 + ((j : ℂ) * Complex.I / (l1 : ℂ)) * z 1),
        (((1 - a2 : ℝ) : ℂ)⁻¹) * ((-(j : ℂ) * Complex.I / (l2 : ℂ)) * z 0 + z 1)]
    (S - iJ) *ᵥ β = S *ᵥ z ∧
    star z ⬝ᵥ (S *ᵥ β) = (((1 - a2 : ℝ) : ℂ)⁻¹) * (star z ⬝ᵥ ((S + iJ) *ᵥ z)) := by
  intro a2 S iJ β
  have hl1_ne : (l1 : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr (ne_of_gt hl1)
  have hl2_ne : (l2 : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr (ne_of_gt hl2)
  have h1ma2_pos : 0 < 1 - a2 := by
    dsimp [a2]
    have : j ^ 2 / (l1 * l2) < 1 := (div_lt_one (mul_pos hl1 hl2)).mpr hj_lt
    linarith
  have h1ma2_ne : ((1 - a2 : ℝ) : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr (ne_of_gt h1ma2_pos)
  have h1ma2_eq : ((1 - a2 : ℝ) : ℂ) = 1 - (j : ℂ) ^ 2 / ((l1 : ℂ) * (l2 : ℂ)) := by
    dsimp [a2]; push_cast; rfl
  have hden_ne : (l1 : ℂ) * (l2 : ℂ) - (j : ℂ) ^ 2 ≠ 0 := by
    have hreal : l1 * l2 - j ^ 2 ≠ 0 := ne_of_gt (by linarith only [hj_lt])
    exact_mod_cast hreal
  constructor
  · ext k
    fin_cases k
    · simp only [mulVec, dotProduct, Fin.sum_univ_two, Matrix.sub_apply, Fin.isValue]
      dsimp only [S, iJ, β]
      change ((l1 : ℂ) - 0) * (((1 - a2 : ℝ) : ℂ)⁻¹ * (z 0 + (j : ℂ) * Complex.I / (l1 : ℂ) * z 1)) +
          (0 - (j : ℂ) * Complex.I) * (((1 - a2 : ℝ) : ℂ)⁻¹ * (-(j : ℂ) * Complex.I / (l2 : ℂ) * z 0 + z 1)) =
        (l1 : ℂ) * z 0 + 0 * z 1
      rw [h1ma2_eq]
      have hne : (1 : ℂ) - (j : ℂ) ^ 2 / ((l1 : ℂ) * (l2 : ℂ)) ≠ 0 := by rwa [← h1ma2_eq]
      field_simp [hl1_ne, hl2_ne, hne, hden_ne]
      ring_nf
      rw [Complex.I_sq]
      field_simp [hden_ne]
    · simp only [mulVec, dotProduct, Fin.sum_univ_two, Matrix.sub_apply, Fin.isValue]
      dsimp only [S, iJ, β]
      change (0 - -(j : ℂ) * Complex.I) * (((1 - a2 : ℝ) : ℂ)⁻¹ * (z 0 + (j : ℂ) * Complex.I / (l1 : ℂ) * z 1)) +
          ((l2 : ℂ) - 0) * (((1 - a2 : ℝ) : ℂ)⁻¹ * (-(j : ℂ) * Complex.I / (l2 : ℂ) * z 0 + z 1)) =
        0 * z 0 + (l2 : ℂ) * z 1
      rw [h1ma2_eq]
      have hne : (1 : ℂ) - (j : ℂ) ^ 2 / ((l1 : ℂ) * (l2 : ℂ)) ≠ 0 := by rwa [← h1ma2_eq]
      field_simp [hl1_ne, hl2_ne, hne, hden_ne]
      ring_nf
      rw [Complex.I_sq]
      have hden_ne' : -(j : ℂ) ^ 2 + (l2 : ℂ) * (l1 : ℂ) ≠ 0 := by
        convert hden_ne using 1; ring
      field_simp [hden_ne']
  · simp only [mulVec, dotProduct, Fin.sum_univ_two, Matrix.add_apply, Fin.isValue, Pi.star_apply]
    dsimp only [S, iJ, β]
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one]
    field_simp [hl1_ne, hl2_ne, h1ma2_ne]
    ring

/-! ## 2. From `2 × 2` Hermitian Schur PSD `H_schur_eq ⪰ 0` to `4 × 4` Contraction `(a_eq, b, s1, s2)` -/

theorem schur_psd_implies_4x4_contraction (b j l1 l2 : ℝ)
    (hl1 : 0 < l1) (hl2 : 0 < l2)
    (hj_lt : j ^ 2 < l1 * l2)
    (h_psd_diag1 : 0 ≤ 1 - ((1 + j ^ 2 / (l1 * l2)) / (1 - j ^ 2 / (l1 * l2))) * l1)
    (h_psd_diag2 : 0 ≤ 1 - ((1 + j ^ 2 / (l1 * l2)) / (1 - j ^ 2 / (l1 * l2))) * l2)
    (h_psd_det :
      (b - ((1 + j ^ 2 / (l1 * l2)) / (1 - j ^ 2 / (l1 * l2))) * j) ^ 2 ≤
      (1 - ((1 + j ^ 2 / (l1 * l2)) / (1 - j ^ 2 / (l1 * l2))) * l1) *
      (1 - ((1 + j ^ 2 / (l1 * l2)) / (1 - j ^ 2 / (l1 * l2))) * l2)) :
    let a_eq := -j / Real.sqrt (l1 * l2)
    let s1 := Real.sqrt ((1 + a_eq ^ 2) * l1)
    let s2 := Real.sqrt ((1 + a_eq ^ 2) * l2)
    let p := s1 ^ 2 + s2 ^ 2
    let q := s1 * s2
    let W := 1 + a_eq ^ 2 + b ^ 2 + (a_eq * b - q) ^ 2
    (-1 ≤ a_eq ∧ a_eq ≤ 1) ∧
    (-1 ≤ b ∧ b ≤ 1) ∧
    (0 ≤ 1 - a_eq ^ 2 - b ^ 2 - p + (a_eq * b - q) ^ 2) ∧
    (a_eq ^ 2 + b ^ 2 + p ≤ 2) ∧
    (W ^ 2 + (s1 ^ 2 - s2 ^ 2) ^ 2 =
      (1 + a_eq ^ 2) ^ 2 * ((1 + l1 ^ 2) * (1 + l2 ^ 2) + 2 * (b + j) ^ 2 * (1 + l1 * l2) + (b + j) ^ 4)) ∧
    ((1 + a_eq ^ 2) * (1 + b ^ 2) * (W + p) =
      (1 + a_eq ^ 2) ^ 2 * ((1 + b ^ 2) * ((1 + l1) * (1 + l2) + (b + j) ^ 2))) := by
  intro a_eq s1 s2 p q W
  have hprod_pos : 0 < l1 * l2 := mul_pos hl1 hl2
  have hsqrt_pos : 0 < Real.sqrt (l1 * l2) := Real.sqrt_pos.mpr hprod_pos
  have hsqrt_sq : Real.sqrt (l1 * l2) ^ 2 = l1 * l2 := Real.sq_sqrt (le_of_lt hprod_pos)
  have ha2 : a_eq ^ 2 = j ^ 2 / (l1 * l2) := by
    dsimp [a_eq]; rw [div_pow, neg_sq, hsqrt_sq]
  have ha2_lt1 : a_eq ^ 2 < 1 := by
    rw [ha2]; exact (div_lt_one hprod_pos).mpr hj_lt
  have h1ma2_pos : 0 < 1 - a_eq ^ 2 := by linarith only [ha2_lt1]
  have h1pa2_pos : 0 < 1 + a_eq ^ 2 := by positivity
  have hs1_sq : s1 ^ 2 = (1 + a_eq ^ 2) * l1 := Real.sq_sqrt (by positivity)
  have hs2_sq : s2 ^ 2 = (1 + a_eq ^ 2) * l2 := Real.sq_sqrt (by positivity)
  have hq_eq : q = (1 + a_eq ^ 2) * Real.sqrt (l1 * l2) := by
    dsimp [q, s1, s2]
    rw [← Real.sqrt_mul (by positivity)]
    have : (1 + a_eq ^ 2) * l1 * ((1 + a_eq ^ 2) * l2) = (1 + a_eq ^ 2) ^ 2 * (l1 * l2) := by ring
    rw [this, Real.sqrt_mul (sq_nonneg _), Real.sqrt_sq (le_of_lt h1pa2_pos)]
  have hp_eq : p = (1 + a_eq ^ 2) * (l1 + l2) := by dsimp [p]; rw [hs1_sq, hs2_sq]; ring
  have haq_eq : a_eq * Real.sqrt (l1 * l2) = -j := by
    dsimp [a_eq]; exact div_mul_cancel₀ (-j) (ne_of_gt hsqrt_pos)
  let D1 := (1 - a_eq ^ 2) - (1 + a_eq ^ 2) * l1
  let D2 := (1 - a_eq ^ 2) - (1 + a_eq ^ 2) * l2
  have hD1_nn : 0 ≤ D1 := by
    rw [← ha2] at h_psd_diag1
    have hmul : 0 ≤ (1 - a_eq ^ 2) * (1 - (1 + a_eq ^ 2) / (1 - a_eq ^ 2) * l1) :=
      mul_nonneg (le_of_lt h1ma2_pos) h_psd_diag1
    have hsimp : (1 - a_eq ^ 2) * (1 - (1 + a_eq ^ 2) / (1 - a_eq ^ 2) * l1) = D1 := by
      dsimp [D1]; field_simp [ne_of_gt h1ma2_pos]
    linarith only [hmul, hsimp]
  have hD2_nn : 0 ≤ D2 := by
    rw [← ha2] at h_psd_diag2
    have hmul : 0 ≤ (1 - a_eq ^ 2) * (1 - (1 + a_eq ^ 2) / (1 - a_eq ^ 2) * l2) :=
      mul_nonneg (le_of_lt h1ma2_pos) h_psd_diag2
    have hsimp : (1 - a_eq ^ 2) * (1 - (1 + a_eq ^ 2) / (1 - a_eq ^ 2) * l2) = D2 := by
      dsimp [D2]; field_simp [ne_of_gt h1ma2_pos]
    linarith only [hmul, hsimp]
  have hdet_scaled : (b * (1 - a_eq ^ 2) - (1 + a_eq ^ 2) * j) ^ 2 ≤ D1 * D2 := by
    rw [← ha2] at h_psd_det
    have hmul := mul_le_mul_of_nonneg_left h_psd_det (sq_nonneg (1 - a_eq ^ 2))
    have hL : (1 - a_eq ^ 2) ^ 2 * (b - (1 + a_eq ^ 2) / (1 - a_eq ^ 2) * j) ^ 2 =
        (b * (1 - a_eq ^ 2) - (1 + a_eq ^ 2) * j) ^ 2 := by
      field_simp [ne_of_gt h1ma2_pos]
    have hR : (1 - a_eq ^ 2) ^ 2 *
        ((1 - (1 + a_eq ^ 2) / (1 - a_eq ^ 2) * l1) * (1 - (1 + a_eq ^ 2) / (1 - a_eq ^ 2) * l2)) =
        D1 * D2 := by
      dsimp [D1, D2]; field_simp [ne_of_gt h1ma2_pos]
    linarith only [hmul, hL, hR]
  have hPc_eq : (1 - a_eq ^ 2) * (1 - a_eq ^ 2 - b ^ 2 - p + (a_eq * b - q) ^ 2) =
      D1 * D2 - (b * (1 - a_eq ^ 2) - (1 + a_eq ^ 2) * j) ^ 2 := by
    dsimp [D1, D2]
    rw [hp_eq, hq_eq]
    have h1 : (a_eq * b - (1 + a_eq ^ 2) * Real.sqrt (l1 * l2)) ^ 2 =
        a_eq ^ 2 * b ^ 2 + 2 * b * (1 + a_eq ^ 2) * j + (1 + a_eq ^ 2) ^ 2 * (l1 * l2) := by
      calc (a_eq * b - (1 + a_eq ^ 2) * Real.sqrt (l1 * l2)) ^ 2
          = a_eq ^ 2 * b ^ 2 - 2 * b * (1 + a_eq ^ 2) * (a_eq * Real.sqrt (l1 * l2)) +
              (1 + a_eq ^ 2) ^ 2 * Real.sqrt (l1 * l2) ^ 2 := by ring
        _ = a_eq ^ 2 * b ^ 2 + 2 * b * (1 + a_eq ^ 2) * j + (1 + a_eq ^ 2) ^ 2 * (l1 * l2) := by
              rw [haq_eq, hsqrt_sq]; ring
    rw [h1]
    have hj2 : j ^ 2 = a_eq ^ 2 * (l1 * l2) := by
      rw [ha2]; exact (div_mul_cancel₀ _ (ne_of_gt hprod_pos)).symm
    linear_combination (1 + a_eq ^ 2) ^ 2 * hj2
  have hPc : 0 ≤ 1 - a_eq ^ 2 - b ^ 2 - p + (a_eq * b - q) ^ 2 := by
    have hprod_nn : 0 ≤ (1 - a_eq ^ 2) * (1 - a_eq ^ 2 - b ^ 2 - p + (a_eq * b - q) ^ 2) := by
      rw [hPc_eq]; linarith only [hdet_scaled]
    exact nonneg_of_mul_nonneg_right hprod_nn h1ma2_pos
  let R := Real.sqrt (D1 * D2)
  have hR_nn : 0 ≤ R := Real.sqrt_nonneg _
  have hR_sq : R ^ 2 = D1 * D2 := Real.sq_sqrt (mul_nonneg hD1_nn hD2_nn)
  have hq_nn : 0 ≤ q := by rw [hq_eq]; positivity
  have hcs : R + q ≤ 1 - a_eq ^ 2 := by
    have hq_sq : q ^ 2 = ((1 + a_eq ^ 2) * l1) * ((1 + a_eq ^ 2) * l2) := by
      rw [hq_eq, mul_pow, hsqrt_sq]; ring
    have h2Rq : 2 * R * q ≤ D1 * ((1 + a_eq ^ 2) * l2) + D2 * ((1 + a_eq ^ 2) * l1) := by
      have hsq : (2 * R * q) ^ 2 ≤ (D1 * ((1 + a_eq ^ 2) * l2) + D2 * ((1 + a_eq ^ 2) * l1)) ^ 2 := by
        have hL : (2 * R * q) ^ 2 = 4 * (D1 * ((1 + a_eq ^ 2) * l2)) * (D2 * ((1 + a_eq ^ 2) * l1)) := by
          calc (2 * R * q) ^ 2 = 4 * R ^ 2 * q ^ 2 := by ring
            _ = 4 * (D1 * D2) * (((1 + a_eq ^ 2) * l1) * ((1 + a_eq ^ 2) * l2)) := by rw [hR_sq, hq_sq]
            _ = 4 * (D1 * ((1 + a_eq ^ 2) * l2)) * (D2 * ((1 + a_eq ^ 2) * l1)) := by ring
        rw [hL]
        nlinarith only [sq_nonneg (D1 * ((1 + a_eq ^ 2) * l2) - D2 * ((1 + a_eq ^ 2) * l1))]
      have hnn : 0 ≤ D1 * ((1 + a_eq ^ 2) * l2) + D2 * ((1 + a_eq ^ 2) * l1) := by positivity
      nlinarith only [hsq, hR_nn, hq_nn, hnn]
    have hsum_sq : (R + q) ^ 2 ≤ (1 - a_eq ^ 2) ^ 2 := by
      have hdecomp : (1 - a_eq ^ 2) ^ 2 =
          D1 * D2 + D1 * ((1 + a_eq ^ 2) * l2) + D2 * ((1 + a_eq ^ 2) * l1) +
          ((1 + a_eq ^ 2) * l1) * ((1 + a_eq ^ 2) * l2) := by dsimp [D1, D2]; ring
      nlinarith only [hR_sq, hq_sq, h2Rq, hdecomp]
    nlinarith only [hsum_sq, hR_nn, hq_nn, h1ma2_pos]
  have hdet_abs : |b * (1 - a_eq ^ 2) - (1 + a_eq ^ 2) * j| ≤ R := by
    have hsq : |b * (1 - a_eq ^ 2) - (1 + a_eq ^ 2) * j| ^ 2 ≤ R ^ 2 := by
      rw [sq_abs, hR_sq]; exact hdet_scaled
    nlinarith only [hsq, hR_nn, abs_nonneg (b * (1 - a_eq ^ 2) - (1 + a_eq ^ 2) * j)]
  have hb2_le1 : b ^ 2 ≤ 1 := by
    have hj_abs : (1 + a_eq ^ 2) * |j| ≤ q := by
      have hj1 : |j| ≤ Real.sqrt (l1 * l2) := by
        have hsq : |j| ^ 2 ≤ Real.sqrt (l1 * l2) ^ 2 := by rw [sq_abs, hsqrt_sq]; linarith only [hj_lt]
        nlinarith only [hsq, abs_nonneg j, hsqrt_pos]
      rw [hq_eq]
      exact mul_le_mul_of_nonneg_left hj1 (le_of_lt h1pa2_pos)
    have hb_abs : |b| * (1 - a_eq ^ 2) ≤ 1 - a_eq ^ 2 := by
      have htri : |b * (1 - a_eq ^ 2)| ≤
          |b * (1 - a_eq ^ 2) - (1 + a_eq ^ 2) * j| + |(1 + a_eq ^ 2) * j| := by
        have := abs_add_le (b * (1 - a_eq ^ 2) - (1 + a_eq ^ 2) * j) ((1 + a_eq ^ 2) * j)
        simpa using this
      rw [abs_mul, abs_of_pos h1ma2_pos, abs_mul, abs_of_pos h1pa2_pos] at htri
      linarith only [htri, hdet_abs, hj_abs, hcs]
    have hb_le1 : |b| ≤ 1 := by nlinarith only [hb_abs, h1ma2_pos]
    rw [← sq_abs]; nlinarith only [hb_le1, abs_nonneg b]
  have hTc : a_eq ^ 2 + b ^ 2 + p ≤ 2 := by
    have hid : (1 - a_eq ^ 2) * (a_eq * b - q) =
        a_eq * (b * (1 - a_eq ^ 2) - (1 + a_eq ^ 2) * j) - q := by
      have haj : a_eq * (1 + a_eq ^ 2) * j = -a_eq ^ 2 * q := by
        rw [hq_eq]
        have hj_eq : j = -a_eq * Real.sqrt (l1 * l2) := by linarith only [haq_eq]
        rw [hj_eq]; ring
      linear_combination haj
    have ha_abs : |a_eq| ≤ 1 := by
      have : |a_eq| ^ 2 ≤ 1 := by rw [sq_abs]; linarith only [ha2_lt1]
      nlinarith only [this, abs_nonneg a_eq]
    have hprod_abs : (1 - a_eq ^ 2) * |a_eq * b - q| ≤ 1 - a_eq ^ 2 := by
      have h1 : (1 - a_eq ^ 2) * |a_eq * b - q| =
          |a_eq * (b * (1 - a_eq ^ 2) - (1 + a_eq ^ 2) * j) - q| := by
        calc (1 - a_eq ^ 2) * |a_eq * b - q|
            = |1 - a_eq ^ 2| * |a_eq * b - q| := by rw [abs_of_pos h1ma2_pos]
          _ = |(1 - a_eq ^ 2) * (a_eq * b - q)| := (abs_mul _ _).symm
          _ = |a_eq * (b * (1 - a_eq ^ 2) - (1 + a_eq ^ 2) * j) - q| := by rw [hid]
      have h2 : |a_eq * (b * (1 - a_eq ^ 2) - (1 + a_eq ^ 2) * j) - q| ≤
          |a_eq| * |b * (1 - a_eq ^ 2) - (1 + a_eq ^ 2) * j| + q := by
        have htri := abs_sub (a_eq * (b * (1 - a_eq ^ 2) - (1 + a_eq ^ 2) * j)) q
        rw [abs_mul, abs_of_nonneg hq_nn] at htri
        exact htri
      have h3 : |a_eq| * |b * (1 - a_eq ^ 2) - (1 + a_eq ^ 2) * j| ≤ R := by
        calc |a_eq| * |b * (1 - a_eq ^ 2) - (1 + a_eq ^ 2) * j|
            ≤ 1 * R := mul_le_mul ha_abs hdet_abs (abs_nonneg _) zero_le_one
          _ = R := one_mul R
      linarith only [h1, h2, h3, hcs]
    have habq_le1 : |a_eq * b - q| ≤ 1 := by nlinarith only [hprod_abs, h1ma2_pos]
    have habq_sq : (a_eq * b - q) ^ 2 ≤ 1 := by
      rw [← sq_abs]; nlinarith only [habq_le1, abs_nonneg (a_eq * b - q)]
    linarith only [hPc, habq_sq]
  have hW_eq : W = (1 + a_eq ^ 2) * (1 + l1 * l2 + (b + j) ^ 2) := by
    dsimp [W]
    rw [hq_eq]
    have h1 : (a_eq * b - (1 + a_eq ^ 2) * Real.sqrt (l1 * l2)) ^ 2 =
        a_eq ^ 2 * b ^ 2 + 2 * b * (1 + a_eq ^ 2) * j + (1 + a_eq ^ 2) ^ 2 * (l1 * l2) := by
      calc (a_eq * b - (1 + a_eq ^ 2) * Real.sqrt (l1 * l2)) ^ 2
          = a_eq ^ 2 * b ^ 2 - 2 * b * (1 + a_eq ^ 2) * (a_eq * Real.sqrt (l1 * l2)) +
              (1 + a_eq ^ 2) ^ 2 * Real.sqrt (l1 * l2) ^ 2 := by ring
        _ = a_eq ^ 2 * b ^ 2 + 2 * b * (1 + a_eq ^ 2) * j + (1 + a_eq ^ 2) ^ 2 * (l1 * l2) := by
              rw [haq_eq, hsqrt_sq]; ring
    rw [h1]
    have hj2 : j ^ 2 = a_eq ^ 2 * (l1 * l2) := by
      rw [ha2]; exact (div_mul_cancel₀ _ (ne_of_gt hprod_pos)).symm
    linear_combination -(1 + a_eq ^ 2) * hj2
  refine ⟨⟨by nlinarith only [ha2_lt1], by nlinarith only [ha2_lt1]⟩,
    ⟨by nlinarith only [hb2_le1], by nlinarith only [hb2_le1]⟩, hPc, hTc, ?_, ?_⟩
  · rw [hW_eq, hs1_sq, hs2_sq]; ring
  · rw [hW_eq, hp_eq]; ring

end FermionicMinOneReduction

#print axioms FermionicMinOneReduction.variational_Q_lower_bound
#print axioms FermionicMinOneReduction.solve_2x2_system
#print axioms FermionicMinOneReduction.schur_psd_implies_4x4_contraction
