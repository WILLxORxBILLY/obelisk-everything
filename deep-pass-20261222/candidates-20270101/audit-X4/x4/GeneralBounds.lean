import Mathlib.Analysis.Real.Sqrt
import Mathlib.Data.Matrix.Basic
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.Block
import Mathlib.Tactic

/-!
# General-Dimension Structural Theorems for Fermionic Gaussian Multi-Entropy (`n = 2`, `q = 3`)

Standalone Mathlib-only Lean 4.36.0 formalization establishing four general-dimension results:

1. **Exact `2M_B × 2M_B` Schur-Collapse Identity (`schur_collapse_identity`)**:
   For arbitrary dimension `n`, any skew-symmetric `Γ_BB` (`Γ_BBᵀ = -Γ_BB`), and any matrix `K`,
   setting `Y := Γ_BB + K` yields
   `det (fromBlocks 1 (-Γ_BB - K) (-Γ_BB + Kᵀ) 1) = det (1 + Yᵀ * Y)`.

2. **Universal Schur-Complement Contraction Bound (`inv_skew_contraction_psd`,
   `schur_block_contraction`)**:
   For any real skew-symmetric contraction `H` (`Hᵀ = -H`, `u ⬝ᵥ ((1 + H * H) *ᵥ u) ≥ 0`)
   with inverse `M` of `1 + H`, `M + Mᵀ ⪰ 1` as quadratic forms, so any principal Schur block
   `Z⁻¹ = (1 + Y)⁻¹` satisfies `Z + Zᵀ ⪰ Z * Zᵀ`, i.e., `1 - Y * Yᵀ ⪰ 0` (`‖Y‖_op ≤ 1`)
   for arbitrary `(M_A, M_B, M_C)`.

3. **Sharp Maximally-Mixed-Marginals Bounds (`maximally_mixed_factor_bounds`)**:
   When `Γ_AA = 0` and `Γ_BB = 0` for arbitrary `(M_A, M_B, M_C)`, every singular-value factor
   satisfies `9 / 11 ≤ (1 + σ⁴) / (1 + σ²) ≤ 1` (hence `(9/11)² = 81/121 > 81/125` per mode pair).

4. **Complete Non-Negativity `GM_2^{(3)}(A:B:C) ≥ 0` for ALL `(1, 1, M_C)`
   (`general_11MC_nonnegative`)**:
   For arbitrary `M_C ≥ 1` (equivalently every `4 × 4` real skew-symmetric contraction `H`
   with `‖H‖_op ≤ 1`), `det(L(H)) ≤ det(1 + Γ_AA) * det(1 + Γ_BB) * det(1 + H)`.
-/

namespace FermionicGeneralBounds

open Matrix
open scoped BigOperators

/-! ## 1. Exact `2M_B × 2M_B` Schur-Collapse Identity (Arbitrary Dimension `n`) -/

theorem schur_collapse_identity {n : Type*} [Fintype n] [DecidableEq n]
    {R : Type*} [CommRing R]
    (Γ_BB K : Matrix n n R) (hskew : Γ_BBᵀ = -Γ_BB) :
    let Y := Γ_BB + K
    (fromBlocks (1 : Matrix n n R) (-Γ_BB - K) (-Γ_BB + Kᵀ) (1 : Matrix n n R)).det =
    (1 + Yᵀ * Y).det := by
  intro Y
  let _ : Invertible (1 : Matrix n n R) := invertibleOne
  have hY : -Γ_BB - K = -Y := by dsimp [Y]; abel
  have hYT : -Γ_BB + Kᵀ = Yᵀ := by
    dsimp [Y]
    rw [transpose_add, hskew]
  rw [hY, hYT, det_fromBlocks₁₁]
  simp

/-! ## 2. Universal Contraction Bound `I - Y Yᵀ ⪰ 0` (Arbitrary Dimension) -/

private theorem dot_mulVec_eq {n : Type*} [Fintype n]
    (A : Matrix n n ℝ) (x y : n → ℝ) :
    x ⬝ᵥ (A *ᵥ y) = (Aᵀ *ᵥ x) ⬝ᵥ y := by
  rw [dotProduct_mulVec, mulVec_transpose]

theorem inv_skew_contraction_psd {n : Type*} [Fintype n] [DecidableEq n]
    (H M : Matrix n n ℝ)
    (hskew : Hᵀ = -H)
    (hR : (1 + H) * M = 1)
    (hcontr : ∀ u : n → ℝ, 0 ≤ u ⬝ᵥ ((1 + H * H) *ᵥ u))
    (v : n → ℝ) :
    0 ≤ v ⬝ᵥ ((M + Mᵀ - 1) *ᵥ v) := by
  let u := M *ᵥ v
  have hv : (1 + H) *ᵥ u = v := by
    dsimp [u]; rw [mulVec_mulVec, hR, one_mulVec]
  have h_id : v ⬝ᵥ ((M + Mᵀ - 1) *ᵥ v) = u ⬝ᵥ ((1 + H * H) *ᵥ u) := by
    have h1 : v ⬝ᵥ (M *ᵥ v) = u ⬝ᵥ ((1 - H) *ᵥ u) := by
      calc v ⬝ᵥ (M *ᵥ v) = ((1 + H) *ᵥ u) ⬝ᵥ u := by rw [hv]
        _ = u ⬝ᵥ ((1 + H) *ᵥ u) := dotProduct_comm _ _
        _ = ((1 + H)ᵀ *ᵥ u) ⬝ᵥ u := dot_mulVec_eq (1 + H) u u
        _ = u ⬝ᵥ ((1 + H)ᵀ *ᵥ u) := dotProduct_comm _ _
        _ = u ⬝ᵥ ((1 - H) *ᵥ u) := by rw [transpose_add, transpose_one, hskew, sub_eq_add_neg]
    have h2 : v ⬝ᵥ (Mᵀ *ᵥ v) = u ⬝ᵥ ((1 + H) *ᵥ u) := by
      calc v ⬝ᵥ (Mᵀ *ᵥ v) = ((Mᵀ)ᵀ *ᵥ v) ⬝ᵥ v := dot_mulVec_eq Mᵀ v v
        _ = (M *ᵥ v) ⬝ᵥ v := by rw [transpose_transpose]
        _ = u ⬝ᵥ ((1 + H) *ᵥ u) := by rw [hv]
    have h3 : v ⬝ᵥ v = u ⬝ᵥ ((1 - H * H) *ᵥ u) := by
      have hT : (1 + H)ᵀ * (1 + H) = 1 - H * H := by
        rw [transpose_add, transpose_one, hskew]
        noncomm_ring
      calc v ⬝ᵥ v = ((1 + H) *ᵥ u) ⬝ᵥ ((1 + H) *ᵥ u) := by rw [hv]
        _ = ((1 + H)ᵀ *ᵥ ((1 + H) *ᵥ u)) ⬝ᵥ u := by
              rw [dot_mulVec_eq (1 + H) ((1 + H) *ᵥ u) u]
        _ = u ⬝ᵥ (((1 + H)ᵀ * (1 + H)) *ᵥ u) := by
              rw [mulVec_mulVec, dotProduct_comm]
        _ = u ⬝ᵥ ((1 - H * H) *ᵥ u) := by rw [hT]
    have hlin : v ⬝ᵥ ((M + Mᵀ - 1) *ᵥ v) = v ⬝ᵥ (M *ᵥ v) + v ⬝ᵥ (Mᵀ *ᵥ v) - v ⬝ᵥ v := by
      simp only [sub_mulVec, add_mulVec, one_mulVec, dotProduct_sub, dotProduct_add]
    have hrhs : u ⬝ᵥ ((1 - H) *ᵥ u) + u ⬝ᵥ ((1 + H) *ᵥ u) - u ⬝ᵥ ((1 - H * H) *ᵥ u) =
        u ⬝ᵥ ((1 + H * H) *ᵥ u) := by
      simp only [sub_mulVec, add_mulVec, one_mulVec, dotProduct_sub, dotProduct_add]
      ring
    rw [hlin, h1, h2, h3, hrhs]
  rw [h_id]
  exact hcontr u

theorem schur_block_contraction {m : Type*} [Fintype m] [DecidableEq m]
    (Y W : Matrix m m ℝ)
    (hR : (1 + Y) * W = 1)
    (hpsd : ∀ w : m → ℝ, 0 ≤ w ⬝ᵥ ((W + Wᵀ - 1) *ᵥ w))
    (x : m → ℝ) :
    0 ≤ x ⬝ᵥ ((1 - Y * Yᵀ) *ᵥ x) := by
  let w := (1 + Y)ᵀ *ᵥ x
  have hWx : Wᵀ *ᵥ w = x := by
    dsimp [w]
    rw [mulVec_mulVec, ← transpose_mul, hR, transpose_one, one_mulVec]
  have h_eq : w ⬝ᵥ ((W + Wᵀ - 1) *ᵥ w) = x ⬝ᵥ ((1 - Y * Yᵀ) *ᵥ x) := by
    have h1 : w ⬝ᵥ (W *ᵥ w) = x ⬝ᵥ ((1 + Y) *ᵥ x) := by
      calc w ⬝ᵥ (W *ᵥ w) = (Wᵀ *ᵥ w) ⬝ᵥ w := dot_mulVec_eq W w w
        _ = x ⬝ᵥ ((1 + Y)ᵀ *ᵥ x) := by rw [hWx]
        _ = (((1 + Y)ᵀ)ᵀ *ᵥ x) ⬝ᵥ x := dot_mulVec_eq (1 + Y)ᵀ x x
        _ = ((1 + Y) *ᵥ x) ⬝ᵥ x := by rw [transpose_transpose]
        _ = x ⬝ᵥ ((1 + Y) *ᵥ x) := dotProduct_comm _ _
    have h2 : w ⬝ᵥ (Wᵀ *ᵥ w) = x ⬝ᵥ ((1 + Y) *ᵥ x) := by
      calc w ⬝ᵥ (Wᵀ *ᵥ w) = ((1 + Y)ᵀ *ᵥ x) ⬝ᵥ x := by rw [hWx]
        _ = x ⬝ᵥ ((1 + Y)ᵀ *ᵥ x) := dotProduct_comm _ _
        _ = (((1 + Y)ᵀ)ᵀ *ᵥ x) ⬝ᵥ x := dot_mulVec_eq (1 + Y)ᵀ x x
        _ = x ⬝ᵥ ((1 + Y) *ᵥ x) := by rw [transpose_transpose, dotProduct_comm]
    have h3 : w ⬝ᵥ w = x ⬝ᵥ ((1 + Y + Yᵀ + Y * Yᵀ) *ᵥ x) := by
      have hprod : (1 + Y) * (1 + Y)ᵀ = 1 + Y + Yᵀ + Y * Yᵀ := by
        rw [transpose_add, transpose_one]; noncomm_ring
      calc w ⬝ᵥ w = ((1 + Y)ᵀ *ᵥ x) ⬝ᵥ ((1 + Y)ᵀ *ᵥ x) := rfl
        _ = (((1 + Y)ᵀ)ᵀ *ᵥ ((1 + Y)ᵀ *ᵥ x)) ⬝ᵥ x :=
              dot_mulVec_eq (1 + Y)ᵀ ((1 + Y)ᵀ *ᵥ x) x
        _ = x ⬝ᵥ (((1 + Y) * (1 + Y)ᵀ) *ᵥ x) := by
              rw [transpose_transpose, mulVec_mulVec, dotProduct_comm]
        _ = x ⬝ᵥ ((1 + Y + Yᵀ + Y * Yᵀ) *ᵥ x) := by rw [hprod]
    have hlin : w ⬝ᵥ ((W + Wᵀ - 1) *ᵥ w) = w ⬝ᵥ (W *ᵥ w) + w ⬝ᵥ (Wᵀ *ᵥ w) - w ⬝ᵥ w := by
      simp only [sub_mulVec, add_mulVec, one_mulVec, dotProduct_sub, dotProduct_add]
    have hYT : x ⬝ᵥ (Yᵀ *ᵥ x) = x ⬝ᵥ (Y *ᵥ x) := by
      rw [dot_mulVec_eq Yᵀ x x, transpose_transpose, dotProduct_comm]
    rw [hlin, h1, h2, h3]
    simp only [sub_mulVec, add_mulVec, one_mulVec, dotProduct_sub, dotProduct_add, hYT]
    ring
  rw [← h_eq]
  exact hpsd w

/-! ## 3. Maximally-Mixed Marginals (`Γ_AA = 0, Γ_BB = 0`): Sharp Per-Mode Factor Bounds -/

theorem maximally_mixed_factor_bounds {σ : ℝ} (h0 : 0 ≤ σ) (h1 : σ ≤ 1) :
    (9 / 11 : ℝ) ≤ (1 + σ ^ 4) / (1 + σ ^ 2) ∧ (1 + σ ^ 4) / (1 + σ ^ 2) ≤ 1 := by
  have hden : 0 < 1 + σ ^ 2 := by positivity
  constructor
  · rw [div_le_div_iff₀ (by norm_num) hden]
    have hsq : 0 ≤ (11 * σ ^ 2 - 9 / 2) ^ 2 + 23 / 4 := by positivity
    nlinarith
  · rw [div_le_one hden]
    have hdiff : (1 + σ ^ 2) - (1 + σ ^ 4) = σ ^ 2 * (1 - σ) * (1 + σ) := by ring
    have hnonneg : 0 ≤ σ ^ 2 * (1 - σ) * (1 + σ) := by
      have : 0 ≤ 1 - σ := by linarith
      positivity
    linarith

/-! ## 4. Complete Non-Negativity `GM_2^{(3)}(A:B:C) ≥ 0` for ALL `(1, 1, M_C)` -/

private def eA_111 (p0 p1 p2 p3 : ℝ) : ℝ := (p0 + p1) ^ 2 + (p2 + p3) ^ 2
private def eB_111 (p0 p1 p2 p3 : ℝ) : ℝ := (p0 + p2) ^ 2 + (p1 + p3) ^ 2
private def eC_111 (p0 p1 p2 p3 : ℝ) : ℝ := (p0 + p3) ^ 2 + (p1 + p2) ^ 2
private def z2_111 (p0 p1 p2 p3 : ℝ) : ℝ :=
  (p0 ^ 2 + p1 ^ 2 + p2 ^ 2 + p3 ^ 2) ^ 2 + 16 * p0 * p1 * p2 * p3

private theorem simplex_111_upper_bound {p0 p1 p2 p3 : ℝ}
    (h0 : 0 ≤ p0) (h1 : 0 ≤ p1) (h2 : 0 ≤ p2) (h3 : 0 ≤ p3)
    (hsum : p0 + p1 + p2 + p3 = 1) :
    z2_111 p0 p1 p2 p3 ≤ eA_111 p0 p1 p2 p3 * eB_111 p0 p1 p2 p3 * eC_111 p0 p1 p2 p3 := by
  let T1 :=
    p0 ^ 2 * p2 * p3 * (p0 - p1) ^ 2 + p0 ^ 2 * p1 * p3 * (p0 - p2) ^ 2 +
    p0 ^ 2 * p1 * p2 * (p0 - p3) ^ 2 + p1 ^ 2 * p2 * p3 * (p1 - p0) ^ 2 +
    p1 ^ 2 * p0 * p3 * (p1 - p2) ^ 2 + p1 ^ 2 * p0 * p2 * (p1 - p3) ^ 2 +
    p2 ^ 2 * p1 * p3 * (p2 - p0) ^ 2 + p2 ^ 2 * p0 * p3 * (p2 - p1) ^ 2 +
    p2 ^ 2 * p0 * p1 * (p2 - p3) ^ 2 + p3 ^ 2 * p1 * p2 * (p3 - p0) ^ 2 +
    p3 ^ 2 * p0 * p2 * (p3 - p1) ^ 2 + p3 ^ 2 * p0 * p1 * (p3 - p2) ^ 2
  let T2 :=
    p0 * (p2 ^ 2 * p3 + p2 * p3 ^ 2) * (p0 - p1) ^ 2 +
    p0 * (p1 ^ 2 * p3 + p1 * p3 ^ 2) * (p0 - p2) ^ 2 +
    p0 * (p1 ^ 2 * p2 + p1 * p2 ^ 2) * (p0 - p3) ^ 2 +
    p1 * (p2 ^ 2 * p3 + p2 * p3 ^ 2) * (p1 - p0) ^ 2 +
    p1 * (p0 ^ 2 * p3 + p0 * p3 ^ 2) * (p1 - p2) ^ 2 +
    p1 * (p0 ^ 2 * p2 + p0 * p2 ^ 2) * (p1 - p3) ^ 2 +
    p2 * (p1 ^ 2 * p3 + p1 * p3 ^ 2) * (p2 - p0) ^ 2 +
    p2 * (p0 ^ 2 * p3 + p0 * p3 ^ 2) * (p2 - p1) ^ 2 +
    p2 * (p0 ^ 2 * p1 + p0 * p1 ^ 2) * (p2 - p3) ^ 2 +
    p3 * (p1 ^ 2 * p2 + p1 * p2 ^ 2) * (p3 - p0) ^ 2 +
    p3 * (p0 ^ 2 * p2 + p0 * p2 ^ 2) * (p3 - p1) ^ 2 +
    p3 * (p0 ^ 2 * p1 + p0 * p1 ^ 2) * (p3 - p2) ^ 2
  let T3 :=
    p0 ^ 2 * p1 ^ 2 * (p2 - p3) ^ 2 + p0 ^ 2 * p2 ^ 2 * (p1 - p3) ^ 2 +
    p0 ^ 2 * p3 ^ 2 * (p1 - p2) ^ 2 + p1 ^ 2 * p2 ^ 2 * (p0 - p3) ^ 2 +
    p1 ^ 2 * p3 ^ 2 * (p0 - p2) ^ 2 + p2 ^ 2 * p3 ^ 2 * (p0 - p1) ^ 2
  let T4 :=
    p0 * p1 * p2 * p3 * ((p0 - p1) ^ 2 + (p0 - p2) ^ 2 + (p0 - p3) ^ 2 +
      (p1 - p2) ^ 2 + (p1 - p3) ^ 2 + (p2 - p3) ^ 2)
  have hid : 3 * (eA_111 p0 p1 p2 p3 * eB_111 p0 p1 p2 p3 * eC_111 p0 p1 p2 p3 -
      (p0 + p1 + p2 + p3) ^ 2 * z2_111 p0 p1 p2 p3) =
      12 * T1 + 12 * T2 + 8 * T3 + 16 * T4 := by
    unfold eA_111 eB_111 eC_111 z2_111; dsimp [T1, T2, T3, T4]; ring
  rw [hsum, one_pow, one_mul] at hid
  have hT1 : 0 ≤ T1 := by dsimp [T1]; positivity
  have hT2 : 0 ≤ T2 := by dsimp [T2]; positivity
  have hT3 : 0 ≤ T3 := by dsimp [T3]; positivity
  have hT4 : 0 ≤ T4 := by dsimp [T4]; positivity
  linarith

private theorem fa_2q_nonneg_bary {u1 u2 u3 s0 s1 : ℝ}
    (hu1 : 0 ≤ u1) (hu2 : 0 ≤ u2) (hu3 : 0 ≤ u3) (hs0 : 0 ≤ s0) (hs1 : 0 ≤ s1)
    (hu : u1 + u2 + u3 = 1) (hs : s0 + s1 = 1) :
    let a := u1 + u2 - u3
    let b := u1 - u2 + u3
    let q := 4 * u2 * u3 * s1
    let W := 1 + a ^ 2 + b ^ 2 + (a * b - q) ^ 2
    0 ≤ (1 + a ^ 2) * (1 + b ^ 2) * (W + 2 * q) - W ^ 2 := by
  intro a b q W
  let P30 := 16 * u1 ^ 6 + 48 * u1 ^ 5 * u2 + 48 * u1 ^ 5 * u3 + 64 * u1 ^ 4 * u2 ^ 2 + 160 * u1 ^ 4 * u2 * u3 + 64 * u1 ^ 4 * u3 ^ 2 + 64 * u1 ^ 3 * u2 ^ 3 + 192 * u1 ^ 3 * u2 ^ 2 * u3 + 192 * u1 ^ 3 * u2 * u3 ^ 2 + 64 * u1 ^ 3 * u3 ^ 3 + 48 * u1 ^ 2 * u2 ^ 4 + 128 * u1 ^ 2 * u2 ^ 3 * u3 + 224 * u1 ^ 2 * u2 ^ 2 * u3 ^ 2 + 128 * u1 ^ 2 * u2 * u3 ^ 3 + 48 * u1 ^ 2 * u3 ^ 4 + 16 * u1 * u2 ^ 5 + 80 * u1 * u2 ^ 4 * u3 + 96 * u1 * u2 ^ 3 * u3 ^ 2 + 96 * u1 * u2 ^ 2 * u3 ^ 3 + 80 * u1 * u2 * u3 ^ 4 + 16 * u1 * u3 ^ 5 + 32 * u2 ^ 5 * u3 + 64 * u2 ^ 3 * u3 ^ 3 + 32 * u2 * u3 ^ 5
  let P21 := 48 * u1 ^ 6 + 144 * u1 ^ 5 * u2 + 144 * u1 ^ 5 * u3 + 192 * u1 ^ 4 * u2 ^ 2 + 448 * u1 ^ 4 * u2 * u3 + 192 * u1 ^ 4 * u3 ^ 2 + 192 * u1 ^ 3 * u2 ^ 3 + 544 * u1 ^ 3 * u2 ^ 2 * u3 + 544 * u1 ^ 3 * u2 * u3 ^ 2 + 192 * u1 ^ 3 * u3 ^ 3 + 144 * u1 ^ 2 * u2 ^ 4 + 384 * u1 ^ 2 * u2 ^ 3 * u3 + 544 * u1 ^ 2 * u2 ^ 2 * u3 ^ 2 + 384 * u1 ^ 2 * u2 * u3 ^ 3 + 144 * u1 ^ 2 * u3 ^ 4 + 48 * u1 * u2 ^ 5 + 208 * u1 * u2 ^ 4 * u3 + 256 * u1 * u2 ^ 3 * u3 ^ 2 + 256 * u1 * u2 ^ 2 * u3 ^ 3 + 208 * u1 * u2 * u3 ^ 4 + 48 * u1 * u3 ^ 5 + 64 * u2 ^ 5 * u3 + 64 * u2 ^ 4 * u3 ^ 2 + 64 * u2 ^ 3 * u3 ^ 3 + 64 * u2 ^ 2 * u3 ^ 4 + 64 * u2 * u3 ^ 5
  let P12 := 48 * u1 ^ 6 + 144 * u1 ^ 5 * u2 + 144 * u1 ^ 5 * u3 + 192 * u1 ^ 4 * u2 ^ 2 + 416 * u1 ^ 4 * u2 * u3 + 192 * u1 ^ 4 * u3 ^ 2 + 192 * u1 ^ 3 * u2 ^ 3 + 512 * u1 ^ 3 * u2 ^ 2 * u3 + 512 * u1 ^ 3 * u2 * u3 ^ 2 + 192 * u1 ^ 3 * u3 ^ 3 + 144 * u1 ^ 2 * u2 ^ 4 + 384 * u1 ^ 2 * u2 ^ 3 * u3 + 480 * u1 ^ 2 * u2 ^ 2 * u3 ^ 2 + 384 * u1 ^ 2 * u2 * u3 ^ 3 + 144 * u1 ^ 2 * u3 ^ 4 + 48 * u1 * u2 ^ 5 + 176 * u1 * u2 ^ 4 * u3 + 224 * u1 * u2 ^ 3 * u3 ^ 2 + 224 * u1 * u2 ^ 2 * u3 ^ 3 + 176 * u1 * u2 * u3 ^ 4 + 48 * u1 * u3 ^ 5 + 32 * u2 ^ 5 * u3 + 64 * u2 ^ 4 * u3 ^ 2 + 64 * u2 ^ 3 * u3 ^ 3 + 64 * u2 ^ 2 * u3 ^ 4 + 32 * u2 * u3 ^ 5
  let P03 := 16 * u1 ^ 6 + 48 * u1 ^ 5 * u2 + 48 * u1 ^ 5 * u3 + 64 * u1 ^ 4 * u2 ^ 2 + 128 * u1 ^ 4 * u2 * u3 + 64 * u1 ^ 4 * u3 ^ 2 + 64 * u1 ^ 3 * u2 ^ 3 + 160 * u1 ^ 3 * u2 ^ 2 * u3 + 160 * u1 ^ 3 * u2 * u3 ^ 2 + 64 * u1 ^ 3 * u3 ^ 3 + 48 * u1 ^ 2 * u2 ^ 4 + 128 * u1 ^ 2 * u2 ^ 3 * u3 + 160 * u1 ^ 2 * u2 ^ 2 * u3 ^ 2 + 128 * u1 ^ 2 * u2 * u3 ^ 3 + 48 * u1 ^ 2 * u3 ^ 4 + 16 * u1 * u2 ^ 5 + 48 * u1 * u2 ^ 4 * u3 + 64 * u1 * u2 ^ 3 * u3 ^ 2 + 64 * u1 * u2 ^ 2 * u3 ^ 3 + 48 * u1 * u2 * u3 ^ 4 + 16 * u1 * u3 ^ 5
  have hpoly :
      (1 + a ^ 2) * (1 + b ^ 2) * (W + 2 * q) - W ^ 2 =
      q * (
    s0 ^ 3 * P30 +
    s0 ^ 2 * s1 * P21 +
    s0 * s1 ^ 2 * P12 +
    s1 ^ 3 * P03
      ) := by
    dsimp [a, b, q, W, P30, P21, P12, P03]
    have hu' : u1 = 1 - u2 - u3 := by linarith
    have hs' : s0 = 1 - s1 := by linarith
    rw [hu', hs']
    ring
  rw [hpoly]
  have hq : 0 ≤ q := by dsimp [q]; positivity
  have hP30 : 0 ≤ P30 := by dsimp [P30]; positivity
  have hP21 : 0 ≤ P21 := by dsimp [P21]; positivity
  have hP12 : 0 ≤ P12 := by dsimp [P12]; positivity
  have hP03 : 0 ≤ P03 := by dsimp [P03]; positivity
  have hpos : 0 ≤ (
    s0 ^ 3 * P30 +
    s0 ^ 2 * s1 * P21 +
    s0 * s1 ^ 2 * P12 +
    s1 ^ 3 * P03
  ) := by positivity
  exact mul_nonneg hq hpos

private theorem general_11MC_nonnegative_wlog {a b p q : ℝ}
    (ha_hi : a ≤ 1) (hb_hi : b ≤ 1)
    (hab : 0 ≤ a + b) (hq : 0 ≤ q)
    (hp_lo : 2 * q ≤ p)
    (hp_hi : p ≤ 1 - a ^ 2 - b ^ 2 + (a * b - q) ^ 2)
    (hT : a ^ 2 + b ^ 2 + p ≤ 2) :
    let W := 1 + a ^ 2 + b ^ 2 + (a * b - q) ^ 2
    W ^ 2 + p ^ 2 - 4 * q ^ 2 ≤ (1 + a ^ 2) * (1 + b ^ 2) * (W + p) := by
  intro W
  let p0 := 2 * q
  let p1 := 1 - a ^ 2 - b ^ 2 + (a * b - q) ^ 2
  have hp01 : p0 ≤ p1 := le_trans hp_lo hp_hi
  have hq_le : q ≤ (1 - a) * (1 - b) := by
    have hgap : p1 - p0 = ((1 + a) * (1 + b) - q) * ((1 - a) * (1 - b) - q) := by
      dsimp [p0, p1]; ring
    have hprod : 0 ≤ ((1 + a) * (1 + b) - q) * ((1 - a) * (1 - b) - q) := by
      rw [← hgap]; linarith
    by_contra hlt
    push Not at hlt
    have h1 : (1 - a) * (1 - b) - q < 0 := by linarith
    have h2 : (1 + a) * (1 + b) - q ≤ 0 := by
      by_contra hpos
      push Not at hpos
      have : ((1 + a) * (1 + b) - q) * ((1 - a) * (1 - b) - q) < 0 :=
        mul_neg_of_pos_of_neg hpos h1
      linarith
    have hsum_q : 2 + 2 * a * b < 2 * q := by linarith
    have hsq : 0 ≤ (a + b) ^ 2 := sq_nonneg (a + b)
    nlinarith
  have hF0 : 0 ≤ (1 + a ^ 2) * (1 + b ^ 2) * (W + p0) - (W ^ 2 + p0 ^ 2 - 4 * q ^ 2) := by
    have hsimp : (1 + a ^ 2) * (1 + b ^ 2) * (W + p0) - (W ^ 2 + p0 ^ 2 - 4 * q ^ 2) =
        (1 + a ^ 2) * (1 + b ^ 2) * (W + 2 * q) - W ^ 2 := by
      dsimp [p0]; ring
    rw [hsimp]
    by_cases hprod0 : (1 - a) * (1 - b) = 0
    · have hq0 : q = 0 := by linarith
      subst hq0
      dsimp [W]
      ring_nf
      exact le_refl 0
    · have hprod_pos : 0 < (1 - a) * (1 - b) := by
        have hnn : 0 ≤ (1 - a) * (1 - b) := mul_nonneg (by linarith) (by linarith)
        exact lt_of_le_of_ne hnn (Ne.symm hprod0)
      let u1 := (a + b) / 2
      let u2 := (1 - b) / 2
      let u3 := (1 - a) / 2
      let s1 := q / ((1 - a) * (1 - b))
      let s0 := 1 - s1
      have hu1 : 0 ≤ u1 := by dsimp [u1]; linarith
      have hu2 : 0 ≤ u2 := by dsimp [u2]; linarith
      have hu3 : 0 ≤ u3 := by dsimp [u3]; linarith
      have hs1 : 0 ≤ s1 := div_nonneg hq (le_of_lt hprod_pos)
      have hs0 : 0 ≤ s0 := by
        dsimp [s0, s1]
        have : q / ((1 - a) * (1 - b)) ≤ 1 := (div_le_one hprod_pos).mpr hq_le
        linarith
      have hu : u1 + u2 + u3 = 1 := by dsimp [u1, u2, u3]; ring
      have hs : s0 + s1 = 1 := by dsimp [s0]; ring
      have ha_eq : u1 + u2 - u3 = a := by dsimp [u1, u2, u3]; ring
      have hb_eq : u1 - u2 + u3 = b := by dsimp [u1, u2, u3]; ring
      have hq_eq : 4 * u2 * u3 * s1 = q := by
        dsimp [u2, u3, s1]
        have hne : (1 - a) * (1 - b) ≠ 0 := ne_of_gt hprod_pos
        have hcomm : (1 - b) * (1 - a) = (1 - a) * (1 - b) := mul_comm _ _
        calc 4 * ((1 - b) / 2) * ((1 - a) / 2) * (q / ((1 - a) * (1 - b)))
            = ((1 - b) * (1 - a)) * (q / ((1 - a) * (1 - b))) := by ring
          _ = ((1 - a) * (1 - b)) * (q / ((1 - a) * (1 - b))) := by rw [hcomm]
          _ = q := mul_div_cancel₀ q hne
      have hres := fa_2q_nonneg_bary hu1 hu2 hu3 hs0 hs1 hu hs
      simpa only [ha_eq, hb_eq, hq_eq] using hres
  have hF1 : 0 ≤ (1 + a ^ 2) * (1 + b ^ 2) * (W + p1) - (W ^ 2 + p1 ^ 2 - 4 * q ^ 2) := by
    let c := a * b - q
    let q0 := (1 + a + b + c) / 4
    let q1 := (1 + a - b - c) / 4
    let q2 := (1 - a + b - c) / 4
    let q3 := (1 - a - b + c) / 4
    have ha_lo : -1 ≤ a := by linarith
    have hb_lo : -1 ≤ b := by linarith
    have hq0 : 0 ≤ q0 := by
      dsimp [q0, c]
      have : (1 - a) * (1 - b) ≤ (1 + a) * (1 + b) := by linarith
      linarith
    have hq1 : 0 ≤ q1 := by
      dsimp [q1, c]
      have hnn : 0 ≤ (1 + a) * (1 - b) := mul_nonneg (by linarith) (by linarith)
      linarith
    have hq2 : 0 ≤ q2 := by
      dsimp [q2, c]
      have hnn : 0 ≤ (1 - a) * (1 + b) := mul_nonneg (by linarith) (by linarith)
      linarith
    have hq3 : 0 ≤ q3 := by
      dsimp [q3, c]; linarith
    have hqsum : q0 + q1 + q2 + q3 = 1 := by dsimp [q0, q1, q2, q3]; ring
    have hsimp := simplex_111_upper_bound hq0 hq1 hq2 hq3 hqsum
    have hid : (1 + a ^ 2) * (1 + b ^ 2) * (W + p1) - (W ^ 2 + p1 ^ 2 - 4 * q ^ 2) =
        16 * (eA_111 q0 q1 q2 q3 * eB_111 q0 q1 q2 q3 * eC_111 q0 q1 q2 q3 -
          z2_111 q0 q1 q2 q3) := by
      dsimp [W, p1, q0, q1, q2, q3, c, eA_111, eB_111, eC_111, z2_111]
      ring
    rw [hid]
    linarith
  by_cases hgap0 : p1 - p0 = 0
  · have hp_eq : p = p0 := by linarith
    rw [hp_eq]; linarith
  · have hgap_pos : 0 < p1 - p0 := lt_of_le_of_ne (by linarith) (Ne.symm hgap0)
    have hquad :
        (p1 - p0) * ((1 + a ^ 2) * (1 + b ^ 2) * (W + p) - (W ^ 2 + p ^ 2 - 4 * q ^ 2)) =
        (p1 - p) * ((1 + a ^ 2) * (1 + b ^ 2) * (W + p0) - (W ^ 2 + p0 ^ 2 - 4 * q ^ 2)) +
        (p - p0) * ((1 + a ^ 2) * (1 + b ^ 2) * (W + p1) - (W ^ 2 + p1 ^ 2 - 4 * q ^ 2)) +
        (p1 - p0) * (p - p0) * (p1 - p) := by ring
    have hrhs_nn : 0 ≤
        (p1 - p) * ((1 + a ^ 2) * (1 + b ^ 2) * (W + p0) - (W ^ 2 + p0 ^ 2 - 4 * q ^ 2)) +
        (p - p0) * ((1 + a ^ 2) * (1 + b ^ 2) * (W + p1) - (W ^ 2 + p1 ^ 2 - 4 * q ^ 2)) +
        (p1 - p0) * (p - p0) * (p1 - p) := by
      have h1 : 0 ≤ p1 - p := by linarith
      have h2 : 0 ≤ p - p0 := by linarith
      positivity
    have hprod_nn : 0 ≤ (p1 - p0) *
        ((1 + a ^ 2) * (1 + b ^ 2) * (W + p) - (W ^ 2 + p ^ 2 - 4 * q ^ 2)) := by
      rw [hquad]; exact hrhs_nn
    have hres : 0 ≤ (1 + a ^ 2) * (1 + b ^ 2) * (W + p) - (W ^ 2 + p ^ 2 - 4 * q ^ 2) :=
      nonneg_of_mul_nonneg_right hprod_nn hgap_pos
    linarith

theorem general_11MC_nonnegative {a b s1 s2 : ℝ}
    (ha_lo : -1 ≤ a) (ha_hi : a ≤ 1) (hb_lo : -1 ≤ b) (hb_hi : b ≤ 1)
    (hPc : 0 ≤ 1 - a ^ 2 - b ^ 2 - (s1 ^ 2 + s2 ^ 2) + (a * b - s1 * s2) ^ 2)
    (hTc : a ^ 2 + b ^ 2 + (s1 ^ 2 + s2 ^ 2) ≤ 2) :
    let p := s1 ^ 2 + s2 ^ 2
    let q := s1 * s2
    let W := 1 + a ^ 2 + b ^ 2 + (a * b - q) ^ 2
    W ^ 2 + (s1 ^ 2 - s2 ^ 2) ^ 2 ≤ (1 + a ^ 2) * (1 + b ^ 2) * (W + p) := by
  intro p q W
  have hsq_id : W ^ 2 + (s1 ^ 2 - s2 ^ 2) ^ 2 = W ^ 2 + p ^ 2 - 4 * q ^ 2 := by
    dsimp [p, q, W]; ring
  rw [hsq_id]
  have hp_abs : 2 * |q| ≤ p := by
    dsimp [p, q]
    rcases le_or_gt 0 (s1 * s2) with h | h
    · rw [abs_of_nonneg h]; nlinarith [sq_nonneg (s1 - s2)]
    · rw [abs_of_neg h]; nlinarith [sq_nonneg (s1 + s2)]
  suffices hpos_q : ∀ (a' b' q' : ℝ), -1 ≤ a' → a' ≤ 1 → -1 ≤ b' → b' ≤ 1 → 0 ≤ q' →
      2 * q' ≤ p → p ≤ 1 - a' ^ 2 - b' ^ 2 + (a' * b' - q') ^ 2 → a' ^ 2 + b' ^ 2 + p ≤ 2 →
      (1 + a' ^ 2 + b' ^ 2 + (a' * b' - q') ^ 2) ^ 2 + p ^ 2 - 4 * q' ^ 2 ≤
      (1 + a' ^ 2) * (1 + b' ^ 2) * (1 + a' ^ 2 + b' ^ 2 + (a' * b' - q') ^ 2 + p) by
    rcases le_or_gt 0 q with hq | hq
    · exact hpos_q a b q ha_lo ha_hi hb_lo hb_hi hq
        (by rw [abs_of_nonneg hq] at hp_abs; exact hp_abs) (by linarith) hTc
    · have h1 := hpos_q a (-b) (-q) ha_lo ha_hi (by linarith) (by linarith) (by linarith)
        (by rw [abs_of_neg hq] at hp_abs; exact hp_abs)
        (by
          have he1 : (-b) ^ 2 = b ^ 2 := by ring
          have he2 : (a * (-b) - (-q)) ^ 2 = (a * b - q) ^ 2 := by ring
          linarith)
        (by
          have he1 : (-b) ^ 2 = b ^ 2 := by ring
          linarith)
      have heq1 : (a * (-b) - (-q)) ^ 2 = (a * b - q) ^ 2 := by ring
      have heq2 : (-b) ^ 2 = b ^ 2 := by ring
      have heq3 : (-q) ^ 2 = q ^ 2 := by ring
      simpa only [heq1, heq2, heq3] using h1
  intro a' b' q' ha'_lo ha'_hi hb'_lo hb'_hi hq' hp'_lo hp'_hi hT'
  rcases le_or_gt 0 (a' + b') with hab | hab
  · exact general_11MC_nonnegative_wlog ha'_hi hb'_hi hab hq' hp'_lo hp'_hi hT'
  · have h2 := general_11MC_nonnegative_wlog (a := -a') (b := -b') (p := p) (q := q')
      (by linarith) (by linarith) (by linarith) hq' hp'_lo
      (by
        have he1 : (-a') ^ 2 = a' ^ 2 := by ring
        have he2 : (-b') ^ 2 = b' ^ 2 := by ring
        have he3 : (-a') * (-b') = a' * b' := by ring
        linarith)
      (by
        have he1 : (-a') ^ 2 = a' ^ 2 := by ring
        have he2 : (-b') ^ 2 = b' ^ 2 := by ring
        linarith)
    have heq1 : (-a') ^ 2 = a' ^ 2 := by ring
    have heq2 : (-b') ^ 2 = b' ^ 2 := by ring
    have heq3 : (-a') * (-b') = a' * b' := by ring
    simpa only [heq1, heq2, heq3] using h2

/-! ## 5. Complete Sharp Upper Bound `GM_2^{(3)}(A:B:C) ≤ (1/2) log(125/81)` for ALL `(1, 1, M_C)` -/

private theorem simplex_111_lower_bound_ordered {t s u v : ℝ}
    (ht : 0 ≤ t) (hs : 0 ≤ s) (hu : 0 ≤ u) (hv : 0 ≤ v) :
    let p3 := t
    let p2 := t + s
    let p1 := t + s + v
    let p0 := t + s + u
    81 * (eA_111 p0 p1 p2 p3 * eB_111 p0 p1 p2 p3 * eC_111 p0 p1 p2 p3) ≤
    125 * (p0 + p1 + p2 + p3) ^ 2 * z2_111 p0 p1 p2 p3 := by
  intro p3 p2 p1 p0
  let q0 := s + u
  let q1 := s + v
  let q2 := s
  let F0 :=
    ((q0 + q1 + q2) * ((q0 - q1) ^ 2 + (q1 - q2) ^ 2 + (q2 - q0) ^ 2) +
      2 * (q0 * (q1 - q2) ^ 2 + q1 * (q2 - q0) ^ 2 + q2 * (q0 - q1) ^ 2)) *
    (22 * (q0 ^ 3 + q0 ^ 2 * q1 + q0 ^ 2 * q2 + q0 * q1 ^ 2 + q0 * q2 ^ 2 +
      q1 ^ 3 + q1 ^ 2 * q2 + q1 * q2 ^ 2 + q2 ^ 3) + 36 * q0 * q1 * q2)
  let R_pos :=
    125 * (p0 + p1 + p2 + p3) ^ 2 * z2_111 p0 p1 p2 p3 -
    81 * (eA_111 p0 p1 p2 p3 * eB_111 p0 p1 p2 p3 * eC_111 p0 p1 p2 p3) - F0
  have hF0 : 0 ≤ F0 := by
    have hq0 : 0 ≤ q0 := by dsimp [q0]; positivity
    have hq1 : 0 ≤ q1 := by dsimp [q1]; positivity
    have hq2 : 0 ≤ q2 := by dsimp [q2]; positivity
    dsimp [F0]; positivity
  have hR : 0 ≤ R_pos := by
    have hR_eq : R_pos =
      t * (12600 * s ^ 5 + 21000 * s ^ 4 * u + 21000 * s ^ 4 * v + 17336 * s ^ 3 * u ^ 2 +
        24664 * s ^ 3 * u * v + 17336 * s ^ 3 * v ^ 2 + 8472 * s ^ 2 * u ^ 3 +
        13296 * s ^ 2 * u ^ 2 * v + 13296 * s ^ 2 * u * v ^ 2 + 8472 * s ^ 2 * v ^ 3 +
        3104 * s * u ^ 4 + 2264 * s * u ^ 3 * v + 6432 * s * u ^ 2 * v ^ 2 +
        2264 * s * u * v ^ 3 + 3104 * s * v ^ 4 + 528 * u ^ 5 + 232 * u ^ 4 * v +
        760 * u ^ 3 * v ^ 2 + 760 * u ^ 2 * v ^ 3 + 232 * u * v ^ 4 + 528 * v ^ 5) +
      t ^ 2 * (71940 * s ^ 4 + 95920 * s ^ 3 * u + 95920 * s ^ 3 * v + 40632 * s ^ 2 * u ^ 2 +
        103248 * s ^ 2 * u * v + 40632 * s ^ 2 * v ^ 2 + 8752 * s * u ^ 3 +
        27504 * s * u ^ 2 * v + 27504 * s * u * v ^ 2 + 8752 * s * v ^ 3 + 1668 * u ^ 4 +
        1040 * u ^ 3 * v + 4152 * u ^ 2 * v ^ 2 + 1040 * u * v ^ 3 + 1668 * v ^ 4) +
      t ^ 3 * (162752 * s ^ 3 + 162752 * s ^ 2 * u + 162752 * s ^ 2 * v + 38848 * s * u ^ 2 +
        123904 * s * u * v + 38848 * s * v ^ 2 + 3264 * u ^ 3 + 14528 * u ^ 2 * v +
        14528 * u * v ^ 2 + 3264 * v ^ 3) +
      t ^ 4 * (182304 * s ^ 2 + 121536 * s * u + 121536 * s * v + 13344 * u ^ 2 +
        47424 * u * v + 13344 * v ^ 2) +
      t ^ 5 * (101376 * s + 33792 * u + 33792 * v) +
      22528 * t ^ 6 := by
      dsimp [R_pos, F0, q0, q1, q2, p0, p1, p2, p3]
      unfold eA_111 eB_111 eC_111 z2_111
      ring
    rw [hR_eq]; positivity
  dsimp [R_pos] at hR
  linarith

private theorem simplex_111_lower_bound {p0 p1 p2 p3 : ℝ}
    (h0 : 0 ≤ p0) (h1 : 0 ≤ p1) (h2 : 0 ≤ p2) (h3 : 0 ≤ p3)
    (hsum : p0 + p1 + p2 + p3 = 1) :
    81 * (eA_111 p0 p1 p2 p3 * eB_111 p0 p1 p2 p3 * eC_111 p0 p1 p2 p3) ≤
    125 * z2_111 p0 p1 p2 p3 := by
  -- Symmetric in all permutations of (p0, p1, p2, p3); pick the minimum and second-smallest.
  suffices hord : ∀ x0 x1 x2 x3 : ℝ, 0 ≤ x3 → x3 ≤ x2 → x2 ≤ x1 → x2 ≤ x0 →
      x0 + x1 + x2 + x3 = 1 →
      81 * (eA_111 x0 x1 x2 x3 * eB_111 x0 x1 x2 x3 * eC_111 x0 x1 x2 x3) ≤
      125 * z2_111 x0 x1 x2 x3 by
    have hsym_01 : ∀ a b c d : ℝ,
        eA_111 b a c d * eB_111 b a c d * eC_111 b a c d =
          eA_111 a b c d * eB_111 a b c d * eC_111 a b c d ∧
        z2_111 b a c d = z2_111 a b c d := fun a b c d => by
      unfold eA_111 eB_111 eC_111 z2_111; constructor <;> ring
    have hsym_02 : ∀ a b c d : ℝ,
        eA_111 c b a d * eB_111 c b a d * eC_111 c b a d =
          eA_111 a b c d * eB_111 a b c d * eC_111 a b c d ∧
        z2_111 c b a d = z2_111 a b c d := fun a b c d => by
      unfold eA_111 eB_111 eC_111 z2_111; constructor <;> ring
    have hsym_03 : ∀ a b c d : ℝ,
        eA_111 d b c a * eB_111 d b c a * eC_111 d b c a =
          eA_111 a b c d * eB_111 a b c d * eC_111 a b c d ∧
        z2_111 d b c a = z2_111 a b c d := fun a b c d => by
      unfold eA_111 eB_111 eC_111 z2_111; constructor <;> ring
    have hsym_12 : ∀ a b c d : ℝ,
        eA_111 a c b d * eB_111 a c b d * eC_111 a c b d =
          eA_111 a b c d * eB_111 a b c d * eC_111 a b c d ∧
        z2_111 a c b d = z2_111 a b c d := fun a b c d => by
      unfold eA_111 eB_111 eC_111 z2_111; constructor <;> ring
    have hsym_23 : ∀ a b c d : ℝ,
        eA_111 a b d c * eB_111 a b d c * eC_111 a b d c =
          eA_111 a b c d * eB_111 a b c d * eC_111 a b c d ∧
        z2_111 a b d c = z2_111 a b c d := fun a b c d => by
      unfold eA_111 eB_111 eC_111 z2_111; constructor <;> ring
    -- Reduce to minimum in slot 3, then min of remaining 3 in slot 2:
    suffices hmin3 : ∀ a b c d : ℝ, 0 ≤ d → d ≤ a → d ≤ b → d ≤ c → a + b + c + d = 1 →
        81 * (eA_111 a b c d * eB_111 a b c d * eC_111 a b c d) ≤ 125 * z2_111 a b c d by
      by_cases h30 : p3 ≤ p0
      · by_cases h31 : p3 ≤ p1
        · by_cases h32 : p3 ≤ p2
          · exact hmin3 p0 p1 p2 p3 h3 h30 h31 h32 hsum
          · rw [← (hsym_23 p0 p1 p2 p3).1, ← (hsym_23 p0 p1 p2 p3).2]
            exact hmin3 p0 p1 p3 p2 h2 (by linarith) (by linarith) (by linarith) (by linarith)
        · by_cases h12 : p1 ≤ p2
          · rw [← (hsym_12 p0 p1 p2 p3).1, ← (hsym_12 p0 p1 p2 p3).2,
                ← (hsym_23 p0 p2 p1 p3).1, ← (hsym_23 p0 p2 p1 p3).2]
            exact hmin3 p0 p2 p3 p1 h1 (by linarith) (by linarith) (by linarith) (by linarith)
          · rw [← (hsym_23 p0 p1 p2 p3).1, ← (hsym_23 p0 p1 p2 p3).2]
            exact hmin3 p0 p1 p3 p2 h2 (by linarith) (by linarith) (by linarith) (by linarith)
      · by_cases h01 : p0 ≤ p1
        · by_cases h02 : p0 ≤ p2
          · rw [← (hsym_03 p0 p1 p2 p3).1, ← (hsym_03 p0 p1 p2 p3).2]
            exact hmin3 p3 p1 p2 p0 h0 (by linarith) (by linarith) (by linarith) (by linarith)
          · rw [← (hsym_23 p0 p1 p2 p3).1, ← (hsym_23 p0 p1 p2 p3).2]
            exact hmin3 p0 p1 p3 p2 h2 (by linarith) (by linarith) (by linarith) (by linarith)
        · by_cases h12 : p1 ≤ p2
          · rw [← (hsym_12 p0 p1 p2 p3).1, ← (hsym_12 p0 p1 p2 p3).2,
                ← (hsym_23 p0 p2 p1 p3).1, ← (hsym_23 p0 p2 p1 p3).2]
            exact hmin3 p0 p2 p3 p1 h1 (by linarith) (by linarith) (by linarith) (by linarith)
          · rw [← (hsym_23 p0 p1 p2 p3).1, ← (hsym_23 p0 p1 p2 p3).2]
            exact hmin3 p0 p1 p3 p2 h2 (by linarith) (by linarith) (by linarith) (by linarith)
    intro a b c d hd hda hdb hdc hs
    by_cases hca : c ≤ a
    · by_cases hcb : c ≤ b
      · exact hord a b c d hd hdc hcb hca hs
      · rw [← (hsym_12 a b c d).1, ← (hsym_12 a b c d).2]
        exact hord a c b d hd hdb (by linarith) (by linarith) (by linarith)
    · by_cases hab : a ≤ b
      · rw [← (hsym_02 a b c d).1, ← (hsym_02 a b c d).2]
        exact hord c b a d hd hda hab (by linarith) (by linarith)
      · rw [← (hsym_12 a b c d).1, ← (hsym_12 a b c d).2]
        exact hord a c b d hd hdb (by linarith) (by linarith) (by linarith)
  intro x0 x1 x2 x3 hx3 h32 h21 h20 hxs
  have h := simplex_111_lower_bound_ordered hx3 (show 0 ≤ x2 - x3 by linarith)
    (show 0 ≤ x0 - x2 by linarith) (show 0 ≤ x1 - x2 by linarith)
  have e0 : x3 + (x2 - x3) + (x0 - x2) = x0 := by ring
  have e1 : x3 + (x2 - x3) + (x1 - x2) = x1 := by ring
  have e2 : x3 + (x2 - x3) = x2 := by ring
  dsimp only at h
  rw [e0, e1, e2, hxs, one_pow, mul_one] at h
  exact h

private theorem subcase_2a_c01 {t q : ℝ} (ht0 : 0 ≤ t) (ht1 : t ≤ 9 / 100)
    (hq0 : 0 ≤ q) (hq1 : q ≤ 1) :
    0 ≤ 169 * q ^ 2 - 338 * q * t - 162 * q + 88 * t ^ 2 + 176 * t + 88 := by
  let t1 := t / (9 / 100)
  let t0 := 1 - t1
  let q1 := q
  let q0 := 1 - q
  have ht1_nn : 0 ≤ t1 := by dsimp [t1]; linarith
  have ht0_nn : 0 ≤ t0 := by dsimp [t0, t1]; linarith
  have hq1_nn : 0 ≤ q1 := hq0
  have hq0_nn : 0 ≤ q0 := by dsimp [q0]; linarith
  have hid : 1250 * (169 * q ^ 2 - 338 * q * t - 162 * q + 88 * t ^ 2 + 176 * t + 88) =
      (110000 * t0 ^ 2 * q0 ^ 2 +
    17500 * t0 ^ 2 * q0 * q1 +
    118750 * t0 ^ 2 * q1 ^ 2 +
    239800 * t0 * t1 * q0 ^ 2 +
    36575 * t0 * t1 * q0 * q1 +
    219275 * t0 * t1 * q1 ^ 2 +
    130691 * t1 ^ 2 * q0 ^ 2 +
    20857 * t1 ^ 2 * q0 * q1 +
    101416 * t1 ^ 2 * q1 ^ 2) := by
    dsimp [t0, t1, q0, q1]; ring
  have hpos : 0 ≤ (110000 * t0 ^ 2 * q0 ^ 2 +
    17500 * t0 ^ 2 * q0 * q1 +
    118750 * t0 ^ 2 * q1 ^ 2 +
    239800 * t0 * t1 * q0 ^ 2 +
    36575 * t0 * t1 * q0 * q1 +
    219275 * t0 * t1 * q1 ^ 2 +
    130691 * t1 ^ 2 * q0 ^ 2 +
    20857 * t1 ^ 2 * q0 * q1 +
    101416 * t1 ^ 2 * q1 ^ 2) := by positivity
  rw [← hid] at hpos
  linarith only [hpos]

private theorem subcase_2a_c00_lo (t0 t1 q0 q1 : ℝ) (ht : t0 + t1 = 1) (hq : q0 + q1 = 1)
    (ht0 : 0 ≤ t0) (ht1 : 0 ≤ t1) (hq0 : 0 ≤ q0) (hq1 : 0 ≤ q1) :
    let t := (9 / 100 : ℝ) * t1
    let q := (1 / 2 : ℝ) * q1
    let C := (1 + t) ^ 2
    let W := C + q ^ 2 - 2 * t * q
    0 ≤ 125 * W ^ 2 - 81 * C * W - 162 * C * q := by
  intro t q C W
  let A0 := 1100000000 * t0 ^ 4 + 4796000000 * t0 ^ 3 * t1 + 7841460000 * t0 ^ 2 * t1 ^ 2 + 5698127600 * t0 * t1 ^ 3 + 1552739771 * t1 ^ 4
  let A1 := 2375000000 * t0 ^ 4 + 10339250000 * t0 ^ 3 * t1 + 16896742500 * t0 ^ 2 * t1 ^ 2 + 12285485375 * t0 * t1 ^ 3 + 3353281559 * t1 ^ 4
  let A2 := 1581250000 * t0 ^ 4 + 6656875000 * t0 ^ 3 * t1 + 10583210625 * t0 ^ 2 * t1 ^ 2 + 7530801775 * t0 * t1 ^ 3 + 2023649176 * t1 ^ 4
  let A3 := 437500000 * t0 ^ 4 + 1339375000 * t0 ^ 3 * t1 + 1420158750 * t0 ^ 2 * t1 ^ 2 + 575782825 * t0 * t1 ^ 3 + 57787759 * t1 ^ 4
  let A4 := 326562500 * t0 ^ 4 + 1007000000 * t0 ^ 3 * t1 + 1064105625 * t0 ^ 2 * t1 ^ 2 + 413588825 * t0 * t1 ^ 3 + 29992871 * t1 ^ 4
  have hA0 : 0 ≤ A0 := by dsimp [A0]; positivity
  have hA1 : 0 ≤ A1 := by dsimp [A1]; positivity
  have hA2 : 0 ≤ A2 := by dsimp [A2]; positivity
  have hA3 : 0 ≤ A3 := by dsimp [A3]; positivity
  have hA4 : 0 ≤ A4 := by dsimp [A4]; positivity
  have hid : 25000000 * (125 * W ^ 2 - 81 * C * W - 162 * C * q) =
      q0 ^ 4 * A0 + q0 ^ 3 * q1 * A1 + q0 ^ 2 * q1 ^ 2 * A2 + q0 * q1 ^ 3 * A3 + q1 ^ 4 * A4 := by
    have ht0' : t0 = 1 - t1 := by linarith
    have hq0' : q0 = 1 - q1 := by linarith
    dsimp only [t, q, C, W, A0, A1, A2, A3, A4]
    rw [ht0', hq0']
    ring
  have hpos : 0 ≤ q0 ^ 4 * A0 + q0 ^ 3 * q1 * A1 + q0 ^ 2 * q1 ^ 2 * A2 +
      q0 * q1 ^ 3 * A3 + q1 ^ 4 * A4 := by positivity
  rw [← hid] at hpos
  linarith only [hpos]

private theorem subcase_2a_c00_hi (t0 t1 q0 q1 : ℝ) (ht : t0 + t1 = 1) (hq : q0 + q1 = 1)
    (ht0 : 0 ≤ t0) (ht1 : 0 ≤ t1) (hq0 : 0 ≤ q0) (hq1 : 0 ≤ q1) :
    let t := (9 / 100 : ℝ) * t1
    let q := (1 / 2 : ℝ) * q0 + q1
    let C := (1 + t) ^ 2
    let W := C + q ^ 2 - 2 * t * q
    0 ≤ 125 * W ^ 2 - 81 * C * W - 162 * C * q := by
  intro t q C W
  let A0 := 326562500 * t0 ^ 4 + 1007000000 * t0 ^ 3 * t1 + 1064105625 * t0 ^ 2 * t1 ^ 2 + 413588825 * t0 * t1 ^ 3 + 29992871 * t1 ^ 4
  let A1 := 2175000000 * t0 ^ 4 + 6716625000 * t0 ^ 3 * t1 + 7092686250 * t0 ^ 2 * t1 ^ 2 + 2732927775 * t0 * t1 ^ 3 + 182155209 * t1 ^ 4
  let A2 := 6793750000 * t0 ^ 4 + 22788625000 * t0 ^ 3 * t1 + 27600793125 * t0 ^ 2 * t1 ^ 2 + 14002236625 * t0 * t1 ^ 3 + 2396751526 * t1 ^ 4
  let A3 := 9150000000 * t0 ^ 4 + 32439750000 * t0 ^ 3 * t1 + 42445575000 * t0 ^ 2 * t1 ^ 2 + 24163170225 * t0 * t1 ^ 3 + 5007633909 * t1 ^ 4
  let A4 := 4400000000 * t0 ^ 4 + 16142000000 * t0 ^ 3 * t1 + 22045237500 * t0 ^ 2 * t1 ^ 2 + 13261522550 * t0 * t1 ^ 3 + 2958357221 * t1 ^ 4
  have hA0 : 0 ≤ A0 := by dsimp [A0]; positivity
  have hA1 : 0 ≤ A1 := by dsimp [A1]; positivity
  have hA2 : 0 ≤ A2 := by dsimp [A2]; positivity
  have hA3 : 0 ≤ A3 := by dsimp [A3]; positivity
  have hA4 : 0 ≤ A4 := by dsimp [A4]; positivity
  have hid : 25000000 * (125 * W ^ 2 - 81 * C * W - 162 * C * q) =
      q0 ^ 4 * A0 + q0 ^ 3 * q1 * A1 + q0 ^ 2 * q1 ^ 2 * A2 + q0 * q1 ^ 3 * A3 + q1 ^ 4 * A4 := by
    have ht0' : t0 = 1 - t1 := by linarith
    have hq0' : q0 = 1 - q1 := by linarith
    dsimp only [t, q, C, W, A0, A1, A2, A3, A4]
    rw [ht0', hq0']
    ring
  have hpos : 0 ≤ q0 ^ 4 * A0 + q0 ^ 3 * q1 * A1 + q0 ^ 2 * q1 ^ 2 * A2 +
      q0 * q1 ^ 3 * A3 + q1 ^ 4 * A4 := by positivity
  rw [← hid] at hpos
  linarith only [hpos]

private theorem subcase_2a_c00 {t q : ℝ} (ht0 : 0 ≤ t) (ht1 : t ≤ 9 / 100)
    (hq0 : 0 ≤ q) (hq1 : q ≤ 1) :
    let C := (1 + t) ^ 2
    let W := C + q ^ 2 - 2 * t * q
    0 ≤ 125 * W ^ 2 - 81 * C * W - 162 * C * q := by
  intro C W
  let t1 := t / (9 / 100)
  let t0 := 1 - t1
  have ht1_nn : 0 ≤ t1 := by dsimp [t1]; linarith only [ht0]
  have ht0_nn : 0 ≤ t0 := by dsimp [t0, t1]; linarith only [ht1]
  have ht_sum : t0 + t1 = 1 := by dsimp [t0]; ring
  have ht_eq : (9 / 100 : ℝ) * t1 = t := by dsimp [t1]; ring
  rcases le_or_gt q (1 / 2) with hq_half | hq_half
  · let q1 := 2 * q
    let q0 := 1 - q1
    have hq1_nn : 0 ≤ q1 := by dsimp [q1]; linarith only [hq0]
    have hq0_nn : 0 ≤ q0 := by dsimp [q0, q1]; linarith only [hq_half]
    have hq_sum : q0 + q1 = 1 := by dsimp [q0]; ring
    have hq_eq : (1 / 2 : ℝ) * q1 = q := by dsimp [q1]; ring
    have hres := subcase_2a_c00_lo t0 t1 q0 q1 ht_sum hq_sum ht0_nn ht1_nn hq0_nn hq1_nn
    dsimp only at hres
    rw [ht_eq, hq_eq] at hres
    exact hres
  · let q1 := 2 * q - 1
    let q0 := 1 - q1
    have hq1_nn : 0 ≤ q1 := by dsimp [q1]; linarith only [hq_half]
    have hq0_nn : 0 ≤ q0 := by dsimp [q0, q1]; linarith only [hq1]
    have hq_sum : q0 + q1 = 1 := by dsimp [q0]; ring
    have hq_eq : (1 / 2 : ℝ) * q0 + q1 = q := by dsimp [q0, q1]; ring
    have hres := subcase_2a_c00_hi t0 t1 q0 q1 ht_sum hq_sum ht0_nn ht1_nn hq0_nn hq1_nn
    dsimp only at hres
    rw [ht_eq, hq_eq] at hres
    exact hres

private theorem subcase_2b_fast (r0 r1 w0 w1 : ℝ) (hr : r0 + r1 = 1) (hw : w0 + w1 = 1)
    (hr0 : 0 ≤ r0) (hr1 : 0 ≤ r1) (hw0 : 0 ≤ w0) (hw1 : 0 ≤ w1) :
    let r := (3 * r0 + 10 * r1) / 10
    let u := 2 * r + (1 - r) ^ 2 * w1
    let v := r ^ 2
    0 ≤ 838 * u ^ 3 - 1676 * u ^ 2 - 162 * u * v ^ 2 - 676 * u * v +
        1838 * u + 324 * v ^ 2 + 352 * v - 676 := by
  intro r u v
  let Q0 := 730540 * r0 ^ 6 + 470481740 * r0 ^ 5 * r1 + 1986759200 * r0 ^ 4 * r1 ^ 2 + 4191368000 * r0 ^ 3 * r1 ^ 3 + 5327960000 * r0 ^ 2 * r1 ^ 4 + 3653600000 * r0 * r1 ^ 5 + 1000000000 * r1 ^ 6
  let Q1 := 166265131 * r0 ^ 6 + 1880204700 * r0 ^ 5 * r1 + 7497682000 * r0 ^ 4 * r1 ^ 2 + 14882592000 * r0 ^ 3 * r1 ^ 3 + 17050120000 * r0 ^ 2 * r1 ^ 4 + 10960800000 * r0 * r1 ^ 5 + 3000000000 * r1 ^ 6
  let Q2 := 310218262 * r0 ^ 6 + 2731251400 * r0 ^ 5 * r1 + 9437494000 * r0 ^ 4 * r1 ^ 2 + 17191080000 * r0 ^ 3 * r1 ^ 3 + 18116360000 * r0 ^ 2 * r1 ^ 4 + 10960800000 * r0 * r1 ^ 5 + 3000000000 * r1 ^ 6
  let Q3 := 193978602 * r0 ^ 6 + 1321528440 * r0 ^ 5 * r1 + 3926571200 * r0 ^ 4 * r1 ^ 2 + 6499856000 * r0 ^ 3 * r1 ^ 3 + 6394200000 * r0 ^ 2 * r1 ^ 4 + 3653600000 * r0 * r1 ^ 5 + 1000000000 * r1 ^ 6
  have hQ0 : 0 ≤ Q0 := by dsimp [Q0]; positivity
  have hQ1 : 0 ≤ Q1 := by dsimp [Q1]; positivity
  have hQ2 : 0 ≤ Q2 := by dsimp [Q2]; positivity
  have hQ3 : 0 ≤ Q3 := by dsimp [Q3]; positivity
  have hid : 500000 * (838 * u ^ 3 - 1676 * u ^ 2 - 162 * u * v ^ 2 - 676 * u * v +
      1838 * u + 324 * v ^ 2 + 352 * v - 676) =
      w0 ^ 3 * Q0 + w0 ^ 2 * w1 * Q1 + w0 * w1 ^ 2 * Q2 + w1 ^ 3 * Q3 := by
    have hr0' : r0 = 1 - r1 := by linarith
    have hw0' : w0 = 1 - w1 := by linarith
    dsimp only [r, u, v, Q0, Q1, Q2, Q3]
    rw [hr0', hw0']
    ring
  have hpos : 0 ≤ w0 ^ 3 * Q0 + w0 ^ 2 * w1 * Q1 + w0 * w1 ^ 2 * Q2 + w1 ^ 3 * Q3 := by positivity
  rw [← hid] at hpos
  linarith only [hpos]

private theorem subcase_2b_deriv_nonneg {a b : ℝ}
    (ha0 : 0 ≤ a) (ha1 : a ≤ 1) (hb0 : 0 ≤ b) (hb1 : b ≤ 1)
    (hab : 9 / 100 ≤ a * b) :
    let u := a + b
    let v := a * b
    0 ≤ 838 * u ^ 3 - 1676 * u ^ 2 - 162 * u * v ^ 2 - 676 * u * v +
        1838 * u + 324 * v ^ 2 + 352 * v - 676 := by
  intro u v
  let r := Real.sqrt v
  have hv_nn : 0 ≤ v := mul_nonneg ha0 hb0
  have hr_nn : 0 ≤ r := Real.sqrt_nonneg v
  have hr_sq : r ^ 2 = v := Real.sq_sqrt hv_nn
  have hr_lo : 3 / 10 ≤ r := by
    have h3 : (3 / 10 : ℝ) ^ 2 ≤ r ^ 2 := by rw [hr_sq]; dsimp [v]; linarith only [hab]
    nlinarith only [h3, hr_nn]
  have hr_hi : r ≤ 1 := by
    have hv1 : v ≤ 1 := by dsimp [v]; nlinarith only [ha0, ha1, hb0, hb1]
    have h1 : r ^ 2 ≤ 1 ^ 2 := by rw [hr_sq]; linarith only [hv1]
    nlinarith only [h1, hr_nn]
  have hu_nn : 0 ≤ u := by dsimp [u]; linarith only [ha0, hb0]
  have hu_lo : 2 * r ≤ u := by
    have hsq : (2 * r) ^ 2 ≤ u ^ 2 := by
      calc (2 * r) ^ 2 = 4 * r ^ 2 := by ring
        _ = 4 * (a * b) := by rw [hr_sq]
        _ ≤ (a + b) ^ 2 := by nlinarith only [sq_nonneg (a - b)]
    nlinarith only [hsq, hr_nn, hu_nn]
  have hu_hi : u ≤ 1 + r ^ 2 := by
    rw [hr_sq]; dsimp [u, v]; nlinarith only [ha1, hb1]
  by_cases hr1 : r = 1
  · have hu2 : u = 2 := by rw [hr1] at hu_lo hu_hi; linarith only [hu_lo, hu_hi]
    have hv1 : v = 1 := by rw [← hr_sq, hr1]; norm_num
    rw [hu2, hv1]; norm_num
  · have h1mr_pos : 0 < (1 - r) ^ 2 :=
      sq_pos_of_pos (lt_of_le_of_ne (by linarith only [hr_hi]) (by intro h; exact hr1 (by linarith only [h])))
    let r1 := (r - 3 / 10) / (7 / 10)
    let r0 := 1 - r1
    let w1 := (u - 2 * r) / (1 - r) ^ 2
    let w0 := 1 - w1
    have hr1_nn : 0 ≤ r1 := by dsimp [r1]; linarith only [hr_lo]
    have hr0_nn : 0 ≤ r0 := by dsimp [r0, r1]; linarith only [hr_hi]
    have hw1_nn : 0 ≤ w1 := div_nonneg (by linarith only [hu_lo]) (le_of_lt h1mr_pos)
    have hw0_nn : 0 ≤ w0 := by
      dsimp [w0, w1]
      have : (u - 2 * r) / (1 - r) ^ 2 ≤ 1 := (div_le_one h1mr_pos).mpr (by linarith only [hu_hi])
      linarith only [this]
    have hr_sum : r0 + r1 = 1 := by dsimp [r0]; ring
    have hw_sum : w0 + w1 = 1 := by dsimp [w0]; ring
    have hr_eq : (3 * r0 + 10 * r1) / 10 = r := by dsimp [r0, r1]; ring
    have hu_eq : 2 * r + (1 - r) ^ 2 * w1 = u := by
      dsimp [w1]
      rw [mul_div_cancel₀ _ (ne_of_gt h1mr_pos)]
      ring
    have hres := subcase_2b_fast r0 r1 w0 w1 hr_sum hw_sum hr0_nn hr1_nn hw0_nn hw1_nn
    dsimp only at hres
    rw [hr_eq, hu_eq, hr_sq] at hres
    exact hres

private theorem general_11MC_upper_bound_wlog {a b p q : ℝ}
    (ha_hi : a ≤ 1) (hb_hi : b ≤ 1)
    (hab : 0 ≤ a + b) (hq : 0 ≤ q)
    (hp_lo : 2 * q ≤ p)
    (hp_hi : p ≤ 1 - a ^ 2 - b ^ 2 + (a * b - q) ^ 2)
    (hT : a ^ 2 + b ^ 2 + p ≤ 2) :
    let W := 1 + a ^ 2 + b ^ 2 + (a * b - q) ^ 2
    81 * ((1 + a ^ 2) * (1 + b ^ 2) * (W + p)) ≤ 125 * (W ^ 2 + p ^ 2 - 4 * q ^ 2) := by
  intro W
  let C := (1 + a ^ 2) * (1 + b ^ 2)
  let p_star := (81 / 250 : ℝ) * C
  have hq_le : q ≤ (1 - a) * (1 - b) := by
    have hgap : (1 - a ^ 2 - b ^ 2 + (a * b - q) ^ 2) - 2 * q =
        ((1 + a) * (1 + b) - q) * ((1 - a) * (1 - b) - q) := by ring
    have hprod : 0 ≤ ((1 + a) * (1 + b) - q) * ((1 - a) * (1 - b) - q) := by
      rw [← hgap]; linarith
    by_contra hlt
    push Not at hlt
    have h1 : (1 - a) * (1 - b) - q < 0 := by linarith
    have h2 : (1 + a) * (1 + b) - q ≤ 0 := by
      by_contra hpos
      push Not at hpos
      have : ((1 + a) * (1 + b) - q) * ((1 - a) * (1 - b) - q) < 0 :=
        mul_neg_of_pos_of_neg hpos h1
      linarith
    have hsum_q : 2 + 2 * a * b < 2 * q := by linarith
    have hsq : 0 ≤ (a + b) ^ 2 := sq_nonneg (a + b)
    nlinarith
  have hC_ge1 : 1 ≤ C := by dsimp [C]; nlinarith [sq_nonneg a, sq_nonneg b]
  -- Convex quadratic split at vertex p_star = (81/250) C:
  rcases le_or_gt (2 * q) p_star with hcase1 | hcase2
  · -- Case 1: 2*q <= p_star => F_B(p) >= F_B(p_star) > 0
    have hquad : 125 * (W ^ 2 + p ^ 2 - 4 * q ^ 2) - 81 * (C * (W + p)) =
        125 * (p - p_star) ^ 2 + (125 * W ^ 2 - 81 * C * W +
          125 * (p_star ^ 2 - 4 * q ^ 2) - 81 * C * p_star) := by
      dsimp [p_star]; ring
    have h4q2 : 4 * q ^ 2 ≤ p_star ^ 2 := by
      have : (2 * q) ^ 2 ≤ p_star ^ 2 := by nlinarith only [hq, hcase1]
      linarith only [this]
    have hW_lb : (89 / 98 : ℝ) * C ≤ W := by
      rcases le_or_gt (a * b) 0 with hab_neg | hab_pos
      · have : C ≤ W := by dsimp [C, W]; nlinarith only [hab_neg, hq, sq_nonneg q]
        linarith only [this, hC_ge1]
      · have ha0 : 0 ≤ a := by nlinarith only [hab, hab_pos]
        have hb0 : 0 ≤ b := by nlinarith only [hab, hab_pos]
        have hxa : a * (1 - a) ≤ (3 / 14 : ℝ) * (1 + a ^ 2) := by
          nlinarith only [sq_nonneg (17 * a - 7)]
        have hxb : b * (1 - b) ≤ (3 / 14 : ℝ) * (1 + b ^ 2) := by
          nlinarith only [sq_nonneg (17 * b - 7)]
        have habq : 2 * a * b * q ≤ 2 * (a * (1 - a)) * (b * (1 - b)) := by
          have : 2 * a * b * q ≤ 2 * a * b * ((1 - a) * (1 - b)) :=
            mul_le_mul_of_nonneg_left hq_le (by positivity)
          linarith only [this]
        have hprod : (a * (1 - a)) * (b * (1 - b)) ≤
            ((3 / 14 : ℝ) * (1 + a ^ 2)) * ((3 / 14 : ℝ) * (1 + b ^ 2)) :=
          mul_le_mul hxa hxb (mul_nonneg hb0 (by linarith only [hb_hi])) (by positivity)
        have hW_eq : W = C + q ^ 2 - 2 * a * b * q := by dsimp [C, W]; ring
        have h9_98 : 2 * a * b * q ≤ (9 / 98 : ℝ) * C := by dsimp [C]; linarith only [habq, hprod]
        linarith only [hW_eq, h9_98, hC_ge1, sq_nonneg q]
    have hmono : (125 * ((89 / 98 : ℝ) * C) ^ 2 - 81 * C * ((89 / 98 : ℝ) * C)) ≤
        125 * W ^ 2 - 81 * C * W := by
      have hdiff : (125 * W ^ 2 - 81 * C * W) -
          (125 * ((89 / 98 : ℝ) * C) ^ 2 - 81 * C * ((89 / 98 : ℝ) * C)) =
          (W - (89 / 98 : ℝ) * C) * (125 * (W + (89 / 98 : ℝ) * C) - 81 * C) := by ring
      have hfac1 : 0 ≤ W - (89 / 98 : ℝ) * C := by linarith only [hW_lb]
      have hfac2 : 0 ≤ 125 * (W + (89 / 98 : ℝ) * C) - 81 * C := by linarith only [hW_lb, hC_ge1]
      linarith only [hdiff, mul_nonneg hfac1 hfac2]
    have hfinal : 0 ≤ 125 * ((89 / 98 : ℝ) * C) ^ 2 - 81 * C * ((89 / 98 : ℝ) * C) -
        81 * C * p_star := by
      have hC2 : 0 ≤ C ^ 2 := sq_nonneg C
      have heq : 125 * ((89 / 98 : ℝ) * C) ^ 2 - 81 * C * ((89 / 98 : ℝ) * C) -
          81 * C * p_star = (3949453 / 1200500 : ℝ) * C ^ 2 := by dsimp [p_star]; ring
      rw [heq]; positivity
    linarith only [hquad, h4q2, hmono, hfinal, sq_nonneg (p - p_star)]
  · -- Case 2: p_star < 2*q <= p => F_B(p) >= F_B(2*q) >= 0
    have hge_2q : 125 * W ^ 2 - 81 * C * (W + 2 * q) ≤
        125 * (W ^ 2 + p ^ 2 - 4 * q ^ 2) - 81 * (C * (W + p)) := by
      have hdiff : (125 * (W ^ 2 + p ^ 2 - 4 * q ^ 2) - 81 * (C * (W + p))) -
          (125 * W ^ 2 - 81 * C * (W + 2 * q)) =
          (p - 2 * q) * (125 * (p + 2 * q) - 81 * C) := by ring
      have h1 : 0 ≤ p - 2 * q := by linarith
      have h2 : 0 ≤ 125 * (p + 2 * q) - 81 * C := by dsimp [p_star] at hcase2; linarith
      linarith [mul_nonneg h1 h2]
    suffices h2q : 0 ≤ 125 * W ^ 2 - 81 * C * (W + 2 * q) by linarith
    rcases le_or_gt (a * b) 0 with hab_neg | hab_pos
    · -- Subcase 2a-neg: a * b <= 0 => W >= C + q^2
      have hW_ge : C + q ^ 2 ≤ W := by dsimp [C, W]; nlinarith only [hab_neg, hq]
      have hmono : 125 * (C + q ^ 2) ^ 2 - 81 * C * (C + q ^ 2) ≤ 125 * W ^ 2 - 81 * C * W := by
        have hdiff : (125 * W ^ 2 - 81 * C * W) -
            (125 * (C + q ^ 2) ^ 2 - 81 * C * (C + q ^ 2)) =
            (W - (C + q ^ 2)) * (125 * (W + C + q ^ 2) - 81 * C) := by ring
        have h1 : 0 ≤ W - (C + q ^ 2) := by linarith only [hW_ge]
        have h2 : 0 ≤ 125 * (W + C + q ^ 2) - 81 * C := by linarith only [hW_ge, hC_ge1, sq_nonneg q]
        linarith only [hdiff, mul_nonneg h1 h2]
      have hsq_pos : 0 ≤ 125 * (C + q ^ 2) ^ 2 - 81 * C * (C + q ^ 2) - 162 * C * q := by
        have h1 : 125 * (C + q ^ 2) ^ 2 - 81 * C * (C + q ^ 2) - 162 * C * q =
            44 * C * (C - 1) + C * ((13 * q - 81 / 13) ^ 2 + 875 / 169) + 125 * q ^ 4 := by ring
        have hCm1 : 0 ≤ C - 1 := by linarith only [hC_ge1]
        have hC0 : 0 ≤ C := by linarith only [hC_ge1]
        rw [h1]; positivity
      linarith only [hmono, hsq_pos]
    · -- a * b > 0 and a + b >= 0 => a, b in [0, 1]
      have ha0 : 0 ≤ a := by nlinarith only [hab, hab_pos]
      have hb0 : 0 ≤ b := by nlinarith only [hab, hab_pos]
      have hq1 : q ≤ 1 := by nlinarith only [hq_le, ha0, ha_hi, hb0, hb_hi]
      rcases le_or_gt (a * b) (9 / 100) with hab_lo | hab_hi
      · -- Subcase 2a: 0 < a * b <= 9 / 100
        let t := a * b
        let c0 := C - (1 + t) ^ 2
        have hc0_nn : 0 ≤ c0 := by
          have : c0 = (a - b) ^ 2 := by dsimp [c0, C, t]; ring
          rw [this]; exact sq_nonneg _
        have hexp : 125 * W ^ 2 - 81 * C * (W + 2 * q) =
            (125 * ((1 + t) ^ 2 + q ^ 2 - 2 * t * q) ^ 2 -
              81 * (1 + t) ^ 2 * ((1 + t) ^ 2 + q ^ 2 - 2 * t * q) - 162 * (1 + t) ^ 2 * q) +
            c0 * (169 * q ^ 2 - 338 * q * t - 162 * q + 88 * t ^ 2 + 176 * t + 88) +
            44 * c0 ^ 2 := by
          dsimp [c0, C, W, t]; ring
        have hp0 := subcase_2a_c00 (le_of_lt hab_pos) hab_lo hq hq1
        have hp1 := subcase_2a_c01 (le_of_lt hab_pos) hab_lo hq hq1
        rw [hexp]; positivity
      · -- Subcase 2b: a * b > 9 / 100 => quartic convexity reduces q to q_max = (1-a)(1-b)
        let qmax := (1 - a) * (1 - b)
        let h := qmax - q
        have hh_nn : 0 ≤ h := by dsimp [h, qmax]; linarith
        let Wmax := 1 + a ^ 2 + b ^ 2 + (a * b - qmax) ^ 2
        let u := a + b
        let v := a * b
        let neg_dF := 838 * u ^ 3 - 1676 * u ^ 2 - 162 * u * v ^ 2 - 676 * u * v +
          1838 * u + 324 * v ^ 2 + 352 * v - 676
        have htaylor : (125 * W ^ 2 - 81 * C * (W + 2 * q)) -
            (125 * Wmax ^ 2 - 81 * C * (Wmax + 2 * qmax)) =
            neg_dF * h + 125 * h ^ 2 * (h - 2 * (qmax - a * b)) ^ 2 +
            h ^ 2 * (250 * Wmax - 81 * C) := by
          dsimp [W, Wmax, C, qmax, h, u, v, neg_dF]; ring
        have hdF_nn : 0 ≤ neg_dF := subcase_2b_deriv_nonneg ha0 ha_hi hb0 hb_hi (le_of_lt hab_hi)
        have hWmax_pos : 0 ≤ 250 * Wmax - 81 * C := by
          have hweq : 250 * Wmax - 81 * C =
              169 + 169 * a ^ 2 + 169 * b ^ 2 - 81 * a ^ 2 * b ^ 2 + 250 * (a * b - qmax) ^ 2 := by
            dsimp [Wmax, C]; ring
          rw [hweq]
          have hb2 : b ^ 2 ≤ 1 := by nlinarith only [hb0, hb_hi]
          have hab2 : a ^ 2 * b ^ 2 ≤ a ^ 2 := by nlinarith only [hb2, sq_nonneg a]
          linarith only [hab2, sq_nonneg a, sq_nonneg b, sq_nonneg (a * b - qmax)]
        -- Endpoint q = qmax is the pure (1,1,1) simplex boundary with c = a*b - qmax = a + b - 1!
        have hqmax_nn : 0 ≤ 125 * Wmax ^ 2 - 81 * C * (Wmax + 2 * qmax) := by
          let c := a + b - 1
          let p0 := (1 + a + b + c) / 4
          let p1 := (1 + a - b - c) / 4
          let p2 := (1 - a + b - c) / 4
          let p3 := (1 - a - b + c) / 4
          have hp0 : 0 ≤ p0 := by dsimp [p0, c]; linarith only [ha0, hb0]
          have hp1 : 0 ≤ p1 := by dsimp [p1, c]; linarith only [hb_hi]
          have hp2 : 0 ≤ p2 := by dsimp [p2, c]; linarith only [ha_hi]
          have hp3 : 0 ≤ p3 := by dsimp [p3, c]; linarith only [ha_hi, hb_hi]
          have hpsum : p0 + p1 + p2 + p3 = 1 := by dsimp [p0, p1, p2, p3]; ring
          have h111 := simplex_111_lower_bound hp0 hp1 hp2 hp3 hpsum
          have hid : 125 * Wmax ^ 2 - 81 * C * (Wmax + 2 * qmax) =
              16 * (125 * z2_111 p0 p1 p2 p3 -
                81 * (eA_111 p0 p1 p2 p3 * eB_111 p0 p1 p2 p3 * eC_111 p0 p1 p2 p3)) := by
            dsimp [Wmax, C, qmax, p0, p1, p2, p3, c, eA_111, eB_111, eC_111, z2_111]; ring
          rw [hid]; linarith only [h111]
        have hdiff_nn : 0 ≤ neg_dF * h + 125 * h ^ 2 * (h - 2 * (qmax - a * b)) ^ 2 +
            h ^ 2 * (250 * Wmax - 81 * C) := by positivity
        linarith only [htaylor, hqmax_nn, hdiff_nn]

/-- **Complete Sharp Two-Sided Bounds for ALL `(1, 1, M_C)`** (`0 ≤ GM_2^{(3)} ≤ (1/2) log(125/81)`):
For every `4 × 4` real skew-symmetric contraction `H = [[a Ω, diag(s₁, s₂)], [-diag(s₁, s₂), b Ω]]`
with `‖H‖_op ≤ 1` (arbitrary `M_C ≥ 1`, and by `S_3` symmetry arbitrary `(M_A, 1, 1)` and `(1, M_B, 1)`),
`(81 / 125) * Den ≤ Num ≤ Den`. -/
theorem general_11MC_sharp_bounds {a b s1 s2 : ℝ}
    (ha_lo : -1 ≤ a) (ha_hi : a ≤ 1) (hb_lo : -1 ≤ b) (hb_hi : b ≤ 1)
    (hPc : 0 ≤ 1 - a ^ 2 - b ^ 2 - (s1 ^ 2 + s2 ^ 2) + (a * b - s1 * s2) ^ 2)
    (hTc : a ^ 2 + b ^ 2 + (s1 ^ 2 + s2 ^ 2) ≤ 2) :
    let p := s1 ^ 2 + s2 ^ 2
    let q := s1 * s2
    let W := 1 + a ^ 2 + b ^ 2 + (a * b - q) ^ 2
    81 * ((1 + a ^ 2) * (1 + b ^ 2) * (W + p)) ≤ 125 * (W ^ 2 + (s1 ^ 2 - s2 ^ 2) ^ 2) ∧
    W ^ 2 + (s1 ^ 2 - s2 ^ 2) ^ 2 ≤ (1 + a ^ 2) * (1 + b ^ 2) * (W + p) := by
  intro p q W
  refine ⟨?_, general_11MC_nonnegative ha_lo ha_hi hb_lo hb_hi hPc hTc⟩
  have hsq_id : W ^ 2 + (s1 ^ 2 - s2 ^ 2) ^ 2 = W ^ 2 + p ^ 2 - 4 * q ^ 2 := by
    dsimp [p, q, W]; ring
  rw [hsq_id]
  have hp_abs : 2 * |q| ≤ p := by
    dsimp [p, q]
    rcases le_or_gt 0 (s1 * s2) with h | h
    · rw [abs_of_nonneg h]; nlinarith [sq_nonneg (s1 - s2)]
    · rw [abs_of_neg h]; nlinarith [sq_nonneg (s1 + s2)]
  suffices hpos_q : ∀ (a' b' q' : ℝ), -1 ≤ a' → a' ≤ 1 → -1 ≤ b' → b' ≤ 1 → 0 ≤ q' →
      2 * q' ≤ p → p ≤ 1 - a' ^ 2 - b' ^ 2 + (a' * b' - q') ^ 2 → a' ^ 2 + b' ^ 2 + p ≤ 2 →
      81 * ((1 + a' ^ 2) * (1 + b' ^ 2) * (1 + a' ^ 2 + b' ^ 2 + (a' * b' - q') ^ 2 + p)) ≤
      125 * ((1 + a' ^ 2 + b' ^ 2 + (a' * b' - q') ^ 2) ^ 2 + p ^ 2 - 4 * q' ^ 2) by
    rcases le_or_gt 0 q with hq | hq
    · exact hpos_q a b q ha_lo ha_hi hb_lo hb_hi hq
        (by rw [abs_of_nonneg hq] at hp_abs; exact hp_abs) (by linarith) hTc
    · have h1 := hpos_q a (-b) (-q) ha_lo ha_hi (by linarith) (by linarith) (by linarith)
        (by rw [abs_of_neg hq] at hp_abs; exact hp_abs)
        (by
          have he1 : (-b) ^ 2 = b ^ 2 := by ring
          have he2 : (a * (-b) - (-q)) ^ 2 = (a * b - q) ^ 2 := by ring
          linarith)
        (by
          have he1 : (-b) ^ 2 = b ^ 2 := by ring
          linarith)
      have heq1 : (a * (-b) - (-q)) ^ 2 = (a * b - q) ^ 2 := by ring
      have heq2 : (-b) ^ 2 = b ^ 2 := by ring
      have heq3 : (-q) ^ 2 = q ^ 2 := by ring
      simpa only [heq1, heq2, heq3] using h1
  intro a' b' q' ha'_lo ha'_hi hb'_lo hb'_hi hq' hp'_lo hp'_hi hT'
  rcases le_or_gt 0 (a' + b') with hab | hab
  · exact general_11MC_upper_bound_wlog ha'_hi hb'_hi hab hq' hp'_lo hp'_hi hT'
  · have h2 := general_11MC_upper_bound_wlog (a := -a') (b := -b') (p := p) (q := q')
      (by linarith) (by linarith) (by linarith) hq' hp'_lo
      (by
        have he1 : (-a') ^ 2 = a' ^ 2 := by ring
        have he2 : (-b') ^ 2 = b' ^ 2 := by ring
        have he3 : (-a') * (-b') = a' * b' := by ring
        linarith)
      (by
        have he1 : (-a') ^ 2 = a' ^ 2 := by ring
        have he2 : (-b') ^ 2 = b' ^ 2 := by ring
        linarith)
    have heq1 : (-a') ^ 2 = a' ^ 2 := by ring
    have heq2 : (-b') ^ 2 = b' ^ 2 := by ring
    have heq3 : (-a') * (-b') = a' * b' := by ring
    simpa only [heq1, heq2, heq3] using h2

end FermionicGeneralBounds

#print axioms FermionicGeneralBounds.schur_collapse_identity
#print axioms FermionicGeneralBounds.inv_skew_contraction_psd
#print axioms FermionicGeneralBounds.schur_block_contraction
#print axioms FermionicGeneralBounds.maximally_mixed_factor_bounds
#print axioms FermionicGeneralBounds.general_11MC_nonnegative
#print axioms FermionicGeneralBounds.general_11MC_sharp_bounds
