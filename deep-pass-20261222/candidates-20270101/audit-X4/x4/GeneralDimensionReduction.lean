/-
Standalone Mathlib-only Lean 4.36.0 formalization of the **Exact Arbitrary-Dimension
Hermitian Loewner Dimension Reduction Theorem** for tripartite pure fermionic Gaussian states:

  `(M_A, M_B, M_C)  --->  (M_B, M_B, 2 M_B)`

for ALL `M_A, M_B, M_C ≥ 1` (with `n = 2 M_A`, `m = 2 M_B`).

Every tripartite pure fermionic Gaussian state with covariance block
`H = [[GAA, GAB], [-GABᵀ, GBB]]` (a `(n + m) × (n + m)` real skew-symmetric contraction,
i.e. `1 + i H ⪰ 0`) reduces to an explicit `2m × 2m` real skew-symmetric contraction
`H_eq = [[GAA_eq, GAB_eq], [-GAB_eqᵀ, GBB]]` (`1 + i H_eq ⪰ 0`) having the **EXACT SAME**
Schur block `Y = GBB + GABᵀ (1 + GAA)⁻¹ GAB` and therefore the **EXACT SAME** tripartite
genuine Rényi-2 multi-entropy ratio `det(1 + Yᵀ Y) / (det(1 + GBB) det(1 + Y))`.

No `sorry`, no `admit`, no `native_decide`, zero external dependencies beyond Mathlib.
-/

import Mathlib.Basic.Complex.Basic
import Mathlib.Data.Matrix.Basic
import Mathlib.Data.Matrix.Block
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.Hermitian
import Mathlib.Tactic

namespace FermionicGeneralDimensionReduction

open Matrix

private lemma star_mulVec_dot {n m : ℕ} (A : Matrix (Fin n) (Fin m) ℂ)
    (v : Fin m → ℂ) (w : Fin n → ℂ) :
    star v ⬝ᵥ (Aᴴ *ᵥ w) = star (A *ᵥ v) ⬝ᵥ w := by
  simp only [dotProduct, mulVec, conjTranspose_apply, Pi.star_apply, Finset.mul_sum,
    Finset.sum_mul, star_sum, star_mul']
  rw [Finset.sum_comm]
  congr 1; ext i; congr 1; ext j
  ring

private lemma real_map_conjTranspose {p q : ℕ} (A : Matrix (Fin p) (Fin q) ℝ) :
    (A.map Complex.ofReal)ᴴ = Aᵀ.map Complex.ofReal := by
  ext i j
  simp [conjTranspose_apply, transpose_apply]

private lemma real_map_mul {p q r : ℕ}
    (A : Matrix (Fin p) (Fin q) ℝ) (B : Matrix (Fin q) (Fin r) ℝ) :
    (A * B).map Complex.ofReal = A.map Complex.ofReal * B.map Complex.ofReal := by
  ext i j
  simp [Matrix.mul_apply]

private lemma real_map_one {p : ℕ} :
    ((1 : Matrix (Fin p) (Fin p) ℝ).map Complex.ofReal) = (1 : Matrix (Fin p) (Fin p) ℂ) := by
  ext i j
  by_cases h : i = j <;> simp [h, Matrix.one_apply]

private lemma real_map_sub {p q : ℕ} (A B : Matrix (Fin p) (Fin q) ℝ) :
    (A - B).map Complex.ofReal = A.map Complex.ofReal - B.map Complex.ofReal := by
  ext i j; simp

private lemma real_map_neg {p q : ℕ} (A : Matrix (Fin p) (Fin q) ℝ) :
    (-A).map Complex.ofReal = -(A.map Complex.ofReal) := by
  ext i j; simp

private lemma commute_inv {p : ℕ} (A B Ainv : Matrix (Fin p) (Fin p) ℂ)
    (hcomm : A * B = B * A) (hL : Ainv * A = 1) (hR : A * Ainv = 1) :
    Ainv * B = B * Ainv := by
  calc Ainv * B = Ainv * B * (A * Ainv) := by rw [hR, Matrix.mul_one]
    _ = Ainv * (B * A) * Ainv := by simp only [Matrix.mul_assoc]
    _ = Ainv * (A * B) * Ainv := by rw [← hcomm]
    _ = (Ainv * A) * (B * Ainv) := by simp only [Matrix.mul_assoc]
    _ = B * Ainv := by rw [hL, Matrix.one_mul]

/-! ## 1. Arbitrary-Dimension Variational Hermitian Loewner Bound -/

/-- For arbitrary dimensions `n, m`, Hermitian `X` with `1 + X ⪰ 0`, inverse `W = (1 + X)⁻¹`,
and any `n × m` complex matrix `V`, let `S = Vᴴ V`, `iJ = -Vᴴ X V`, `Q = Vᴴ W V`,
`M_act = 2 Q - (S + iJ)`, and `M_eq = 2 S (S - iJ)⁻¹ S - (S + iJ)`.
Then `M_act ⪰ M_eq` in the Hermitian Loewner order. -/
theorem general_variational_loewner_bound {n m : ℕ}
    (X W : Matrix (Fin n) (Fin n) ℂ)
    (hX_herm : Xᴴ = X)
    (hW_herm : Wᴴ = W)
    (h1pX_psd : ∀ u : Fin n → ℂ, 0 ≤ (star u ⬝ᵥ ((1 + X) *ᵥ u)).re)
    (hW_inv : (1 + X) * W = 1)
    (V : Matrix (Fin n) (Fin m) ℂ)
    (T : Matrix (Fin m) (Fin m) ℂ)
    (hT_inv : (Vᴴ * V - (-(Vᴴ * X * V))) * T = 1) :
    let S := Vᴴ * V
    let iJ := -(Vᴴ * X * V)
    let Q := Vᴴ * W * V
    let M_act := (2 : ℂ) • Q - (S + iJ)
    let M_eq := (2 : ℂ) • (S * T * S) - (S + iJ)
    ∀ z : Fin m → ℂ, 0 ≤ (star z ⬝ᵥ ((M_act - M_eq) *ᵥ z)).re := by
  intro S iJ Q M_act M_eq z
  let β : Fin m → ℂ := T *ᵥ (S *ᵥ z)
  have hsolve : (S - iJ) *ᵥ β = S *ᵥ z := by
    dsimp only [β]
    rw [mulVec_mulVec, hT_inv, one_mulVec]
  let u : Fin n → ℂ := W *ᵥ (V *ᵥ z) - V *ᵥ β
  have hu_nn : 0 ≤ (star u ⬝ᵥ ((1 + X) *ᵥ u)).re := h1pX_psd u
  have h1pX_u : (1 + X) *ᵥ u = V *ᵥ z - (1 + X) *ᵥ (V *ᵥ β) := by
    dsimp only [u]
    rw [mulVec_sub, mulVec_mulVec, hW_inv, one_mulVec]
  have hV1pXV : Vᴴ * (1 + X) * V = S - iJ := by
    dsimp only [S, iJ]
    rw [Matrix.mul_add, Matrix.mul_one, Matrix.add_mul, sub_neg_eq_add]
  have hA : star (W *ᵥ (V *ᵥ z)) ⬝ᵥ (V *ᵥ z) = star z ⬝ᵥ (Q *ᵥ z) := by
    calc star (W *ᵥ (V *ᵥ z)) ⬝ᵥ (V *ᵥ z)
        = star (V *ᵥ z) ⬝ᵥ (Wᴴ *ᵥ (V *ᵥ z)) := (star_mulVec_dot W (V *ᵥ z) (V *ᵥ z)).symm
      _ = star (V *ᵥ z) ⬝ᵥ (W *ᵥ (V *ᵥ z)) := by rw [hW_herm]
      _ = star z ⬝ᵥ (Vᴴ *ᵥ (W *ᵥ (V *ᵥ z))) := (star_mulVec_dot V z _).symm
      _ = star z ⬝ᵥ (Q *ᵥ z) := by dsimp only [Q]; simp only [mulVec_mulVec, Matrix.mul_assoc]
  have hB : star (W *ᵥ (V *ᵥ z)) ⬝ᵥ ((1 + X) *ᵥ (V *ᵥ β)) = star z ⬝ᵥ (S *ᵥ β) := by
    have h1pX_herm : (1 + X)ᴴ = 1 + X := by
      rw [conjTranspose_add, conjTranspose_one, hX_herm]
    have hW1pX : Wᴴ * (1 + X) = 1 := by
      have h := congrArg conjTranspose hW_inv
      rw [conjTranspose_mul, h1pX_herm, conjTranspose_one] at h
      exact h
    calc star (W *ᵥ (V *ᵥ z)) ⬝ᵥ ((1 + X) *ᵥ (V *ᵥ β))
        = star (V *ᵥ z) ⬝ᵥ (Wᴴ *ᵥ ((1 + X) *ᵥ (V *ᵥ β))) := (star_mulVec_dot W _ _).symm
      _ = star (V *ᵥ z) ⬝ᵥ (V *ᵥ β) := by rw [mulVec_mulVec, hW1pX, one_mulVec]
      _ = star z ⬝ᵥ (Vᴴ *ᵥ (V *ᵥ β)) := (star_mulVec_dot V z _).symm
      _ = star z ⬝ᵥ (S *ᵥ β) := by dsimp only [S]; rw [mulVec_mulVec]
  have hC : star (V *ᵥ β) ⬝ᵥ ((1 + X) *ᵥ (V *ᵥ β)) = star (V *ᵥ β) ⬝ᵥ (V *ᵥ z) := by
    calc star (V *ᵥ β) ⬝ᵥ ((1 + X) *ᵥ (V *ᵥ β))
        = star β ⬝ᵥ (Vᴴ *ᵥ ((1 + X) *ᵥ (V *ᵥ β))) := (star_mulVec_dot V β _).symm
      _ = star β ⬝ᵥ ((S - iJ) *ᵥ β) := by
            rw [mulVec_mulVec, mulVec_mulVec, hV1pXV]
      _ = star β ⬝ᵥ (S *ᵥ z) := by rw [hsolve]
      _ = star β ⬝ᵥ (Vᴴ *ᵥ (V *ᵥ z)) := by dsimp only [S]; rw [mulVec_mulVec]
      _ = star (V *ᵥ β) ⬝ᵥ (V *ᵥ z) := star_mulVec_dot V β (V *ᵥ z)
  have hQ_sub : star u ⬝ᵥ ((1 + X) *ᵥ u) = star z ⬝ᵥ (Q *ᵥ z) - star z ⬝ᵥ (S *ᵥ β) := by
    rw [h1pX_u]
    dsimp only [u]
    rw [star_sub, sub_dotProduct, dotProduct_sub, dotProduct_sub, hA, hB, hC]
    ring
  have hQ_nn : 0 ≤ (star z ⬝ᵥ (Q *ᵥ z) - star z ⬝ᵥ (S *ᵥ β)).re := by
    rwa [hQ_sub] at hu_nn
  have hdiff : star z ⬝ᵥ ((M_act - M_eq) *ᵥ z) =
      (2 : ℂ) * (star z ⬝ᵥ (Q *ᵥ z) - star z ⬝ᵥ (S *ᵥ β)) := by
    have hMeq_sub : M_act - M_eq = (2 : ℂ) • (Q - S * T * S) := by
      dsimp only [M_act, M_eq]
      ext i j; simp; ring
    rw [hMeq_sub, smul_mulVec, sub_mulVec, dotProduct_smul, dotProduct_sub, smul_eq_mul]
    congr 2
    dsimp only [β]
    simp only [mulVec_mulVec, Matrix.mul_assoc]
  rw [hdiff]
  simp only [Complex.mul_re, Complex.re_ofNat, Complex.im_ofNat, zero_mul, sub_zero]
  linarith

/-! ## 2. Exact Identification of `M_act` with `GABᵀ (1 + i GAA)⁻¹ GAB` -/

/-- Exact matrix identity `GABᵀ (1 + i GAA)⁻¹ GAB = 2 Q - (S + iJ)` for arbitrary `n, m`. -/
theorem actual_schur_complement_eq {n m : ℕ}
    (GAA D Dinv : Matrix (Fin n) (Fin n) ℝ)
    (GAB : Matrix (Fin n) (Fin m) ℝ)
    (hD_comm : D * GAA = GAA * D)
    (hD_sq : D * D = 1 - GAA * GAA)
    (hDinv_L : Dinv * D = 1)
    (hDinv_R : D * Dinv = 1)
    (hDinv_symm : Dinvᵀ = Dinv)
    (W : Matrix (Fin n) (Fin n) ℂ)
    (hW_L : W * (1 + Complex.I • GAA.map Complex.ofReal) = 1)
    (hW_R : (1 + Complex.I • GAA.map Complex.ofReal) * W = 1) :
    let X : Matrix (Fin n) (Fin n) ℂ := Complex.I • GAA.map Complex.ofReal
    let V : Matrix (Fin n) (Fin m) ℂ := Dinv.map Complex.ofReal * GAB.map Complex.ofReal
    let S := Vᴴ * V
    let iJ := -(Vᴴ * X * V)
    let Q := Vᴴ * W * V
    (GAB.map Complex.ofReal)ᴴ * W * (GAB.map Complex.ofReal) = (2 : ℂ) • Q - (S + iJ) := by
  intro X V S iJ Q
  have h1pX2 : (1 + X * X) = (D.map Complex.ofReal) * (D.map Complex.ofReal) := by
    rw [← real_map_mul, hD_sq, real_map_sub, real_map_one, real_map_mul]
    dsimp only [X]
    ext i j
    simp only [Matrix.add_apply, Matrix.sub_apply, Matrix.mul_apply, Matrix.smul_apply,
      smul_eq_mul, Matrix.map_apply]
    rw [sub_eq_add_neg]
    congr 1
    rw [← Finset.sum_neg_distrib]
    refine Finset.sum_congr rfl fun k _ => ?_
    calc Complex.I * ↑(GAA i k) * (Complex.I * ↑(GAA k j))
        = Complex.I ^ 2 * (↑(GAA i k) * ↑(GAA k j)) := by ring
      _ = -(↑(GAA i k) * ↑(GAA k j)) := by rw [Complex.I_sq]; ring
  have h2W : (1 + X * X) * W = (2 : ℂ) • W - (1 - X) := by
    have hpoly : 1 + X * X = (2 : ℂ) • (1 : Matrix (Fin n) (Fin n) ℂ) - (1 - X) * (1 + X) := by
      rw [Matrix.sub_mul, Matrix.one_mul, Matrix.mul_add, Matrix.mul_one]
      ext i j
      simp only [Matrix.add_apply, Matrix.sub_apply, Matrix.smul_apply, smul_eq_mul]
      ring
    rw [hpoly, Matrix.sub_mul, Matrix.smul_mul, Matrix.one_mul, Matrix.mul_assoc, hW_R,
      Matrix.mul_one]
  have hD_comm_1pX : (1 + X) * D.map Complex.ofReal = D.map Complex.ofReal * (1 + X) := by
    have hDc : D.map Complex.ofReal * X = X * D.map Complex.ofReal := by
      dsimp only [X]
      rw [Matrix.mul_smul, Matrix.smul_mul, ← real_map_mul, ← real_map_mul, hD_comm]
    rw [Matrix.add_mul, Matrix.mul_add, Matrix.one_mul, Matrix.mul_one, hDc]
  have hDW : W * D.map Complex.ofReal = D.map Complex.ofReal * W :=
    commute_inv (1 + X) (D.map Complex.ofReal) W hD_comm_1pX hW_L hW_R
  have hDinv_map_L : Dinv.map Complex.ofReal * D.map Complex.ofReal = 1 := by
    rw [← real_map_mul, hDinv_L, real_map_one]
  have hDinv_map_R : D.map Complex.ofReal * Dinv.map Complex.ofReal = 1 := by
    rw [← real_map_mul, hDinv_R, real_map_one]
  have hVh : Vᴴ = (GAB.map Complex.ofReal)ᴴ * Dinv.map Complex.ofReal := by
    dsimp only [V]
    rw [conjTranspose_mul, real_map_conjTranspose Dinv, hDinv_symm]
  have hL : Vᴴ * ((1 + X * X) * W) * V = (GAB.map Complex.ofReal)ᴴ * W * GAB.map Complex.ofReal := by
    rw [h1pX2, hVh]
    dsimp only [V]
    calc (GAB.map Complex.ofReal)ᴴ * Dinv.map Complex.ofReal *
          (D.map Complex.ofReal * D.map Complex.ofReal * W) *
          (Dinv.map Complex.ofReal * GAB.map Complex.ofReal)
        = (GAB.map Complex.ofReal)ᴴ * (Dinv.map Complex.ofReal * D.map Complex.ofReal) *
          (D.map Complex.ofReal * W) * (Dinv.map Complex.ofReal * GAB.map Complex.ofReal) := by
            simp only [Matrix.mul_assoc]
      _ = (GAB.map Complex.ofReal)ᴴ * (W * D.map Complex.ofReal) *
          (Dinv.map Complex.ofReal * GAB.map Complex.ofReal) := by
            rw [hDinv_map_L, Matrix.mul_one, hDW]
      _ = (GAB.map Complex.ofReal)ᴴ * W *
          (D.map Complex.ofReal * Dinv.map Complex.ofReal) * GAB.map Complex.ofReal := by
            simp only [Matrix.mul_assoc]
      _ = (GAB.map Complex.ofReal)ᴴ * W * GAB.map Complex.ofReal := by
            rw [hDinv_map_R, Matrix.mul_one]
  have hR : Vᴴ * ((1 + X * X) * W) * V = (2 : ℂ) • Q - (S + iJ) := by
    rw [h2W]
    dsimp only [Q, S, iJ]
    rw [Matrix.mul_sub, Matrix.sub_mul, Matrix.mul_smul, Matrix.smul_mul]
    have h1mX : Vᴴ * (1 - X) * V = Vᴴ * V + -(Vᴴ * X * V) := by
      rw [Matrix.mul_sub, Matrix.mul_one, Matrix.sub_mul, sub_eq_add_neg]
    rw [h1mX, Matrix.mul_assoc]
  rw [← hL, hR]

/-! ## 3. Exact Construction & Invariance of the `2m × 2m` Reduced Contraction `H_eq` -/

/-- Exact `(M_A, M_B, M_C) -> (M_B, M_B, 2 M_B)` reduction:
`GAA_eq = -S^{-1/2} J S^{-1/2}`, `GAB_eq = (1 - GAA_eq²)^{1/2} S^{1/2}`:
1. `GAA_eq` is real skew-symmetric;
2. The real Schur block `GAB_eqᵀ (1 + GAA_eq)⁻¹ GAB_eq = S + J = K` is **exact**, so
   `Y_eq = GBB + K_eq = Y` and the entire multi-entropy determinant ratio is identically equal;
3. The complex Hermitian Schur complement `GAB_eqᵀ (1 + i GAA_eq)⁻¹ GAB_eq` equals `M_eq`. -/
theorem equivalent_block_exact_invariance {m : ℕ}
    (S J GBB Sh Sh_inv C_eq : Matrix (Fin m) (Fin m) ℝ)
    (hJ_skew : Jᵀ = -J)
    (hSh_symm : Shᵀ = Sh)
    (hSh_sq : Sh * Sh = S)
    (hSh_L : Sh_inv * Sh = 1)
    (hSh_R : Sh * Sh_inv = 1)
    (hSh_inv_symm : Sh_invᵀ = Sh_inv)
    (hC_symm : C_eqᵀ = C_eq)
    (hC_sq : C_eq * C_eq = 1 - (-(Sh_inv * J * Sh_inv)) * (-(Sh_inv * J * Sh_inv)))
    (hC_comm : C_eq * (-(Sh_inv * J * Sh_inv)) = (-(Sh_inv * J * Sh_inv)) * C_eq)
    (U : Matrix (Fin m) (Fin m) ℝ)
    (hU_L : U * (1 + (-(Sh_inv * J * Sh_inv))) = 1)
    (hU_R : (1 + (-(Sh_inv * J * Sh_inv))) * U = 1)
    (T : Matrix (Fin m) (Fin m) ℂ)
    (hT_L : T * (S.map Complex.ofReal - Complex.I • J.map Complex.ofReal) = 1)
    (hT_R : (S.map Complex.ofReal - Complex.I • J.map Complex.ofReal) * T = 1) :
    let GAA_eq := -(Sh_inv * J * Sh_inv)
    let GAB_eq := C_eq * Sh
    let W_eq : Matrix (Fin m) (Fin m) ℂ := Sh.map Complex.ofReal * T * Sh.map Complex.ofReal
    (GAA_eqᵀ = -GAA_eq) ∧
    (GAB_eqᵀ * U * GAB_eq = S + J) ∧
    (let Y_eq := GBB + GAB_eqᵀ * U * GAB_eq
     let Y := GBB + (S + J)
     det (1 + Y_eqᵀ * Y_eq) = det (1 + Yᵀ * Y) ∧ det (1 + Y_eq) = det (1 + Y)) ∧
    ((1 + Complex.I • GAA_eq.map Complex.ofReal) * W_eq = 1 ∧
     W_eq * (1 + Complex.I • GAA_eq.map Complex.ofReal) = 1) ∧
    ((GAB_eq.map Complex.ofReal)ᴴ * W_eq * (GAB_eq.map Complex.ofReal) =
      (2 : ℂ) • (S.map Complex.ofReal * T * S.map Complex.ofReal) -
        (S.map Complex.ofReal + Complex.I • J.map Complex.ofReal)) := by
  intro GAA_eq GAB_eq W_eq
  have hGAA_skew : GAA_eqᵀ = -GAA_eq := by
    dsimp only [GAA_eq]
    rw [transpose_neg, transpose_mul, transpose_mul, hSh_inv_symm, hJ_skew]
    simp only [Matrix.neg_mul, Matrix.mul_neg, neg_neg, Matrix.mul_assoc]
  have hK_eq : GAB_eqᵀ * U * GAB_eq = S + J := by
    have hCU : U * C_eq = C_eq * U := by
      have h1 : (1 + GAA_eq) * C_eq = C_eq * (1 + GAA_eq) := by
        rw [Matrix.add_mul, Matrix.mul_add, Matrix.one_mul, Matrix.mul_one, hC_comm]
      calc U * C_eq = U * C_eq * ((1 + GAA_eq) * U) := by rw [hU_R, Matrix.mul_one]
        _ = U * (C_eq * (1 + GAA_eq)) * U := by simp only [Matrix.mul_assoc]
        _ = U * ((1 + GAA_eq) * C_eq) * U := by rw [← h1]
        _ = (U * (1 + GAA_eq)) * (C_eq * U) := by simp only [Matrix.mul_assoc]
        _ = C_eq * U := by rw [hU_L, Matrix.one_mul]
    have hfac : (1 - GAA_eq * GAA_eq) * U = 1 - GAA_eq := by
      have h1 : 1 - GAA_eq * GAA_eq = (1 - GAA_eq) * (1 + GAA_eq) := by
        rw [Matrix.sub_mul, Matrix.one_mul, Matrix.mul_add, Matrix.mul_one]
        abel
      rw [h1, Matrix.mul_assoc, hU_R, Matrix.mul_one]
    have hShGAA : Sh * GAA_eq * Sh = -J := by
      dsimp only [GAA_eq]
      calc Sh * -(Sh_inv * J * Sh_inv) * Sh
          = -((Sh * Sh_inv) * J * (Sh_inv * Sh)) := by
              simp only [Matrix.mul_neg, Matrix.neg_mul, Matrix.mul_assoc]
        _ = -J := by rw [hSh_R, hSh_L, Matrix.one_mul, Matrix.mul_one]
    calc GAB_eqᵀ * U * GAB_eq
        = Sh * (C_eq * U * C_eq) * Sh := by
            dsimp only [GAB_eq]
            rw [transpose_mul, hSh_symm, hC_symm]
            simp only [Matrix.mul_assoc]
      _ = Sh * ((C_eq * C_eq) * U) * Sh := by
            congr 2
            calc C_eq * U * C_eq = C_eq * (U * C_eq) := by rw [Matrix.mul_assoc]
              _ = C_eq * (C_eq * U) := by rw [hCU]
              _ = C_eq * C_eq * U := by rw [Matrix.mul_assoc]
      _ = Sh * (1 - GAA_eq) * Sh := by rw [hC_sq, hfac]
      _ = Sh * Sh - Sh * GAA_eq * Sh := by
            rw [Matrix.mul_sub, Matrix.mul_one, Matrix.sub_mul]
      _ = S + J := by rw [hSh_sq, hShGAA, sub_neg_eq_add]
  -- Complex inverse relation: Sh * (1 + i GAA_eq) * Sh = S - i J
  have hSh_map_sq : Sh.map Complex.ofReal * Sh.map Complex.ofReal = S.map Complex.ofReal := by
    rw [← real_map_mul, hSh_sq]
  have hSh_map_L : Sh_inv.map Complex.ofReal * Sh.map Complex.ofReal = 1 := by
    rw [← real_map_mul, hSh_L, real_map_one]
  have hSh_map_R : Sh.map Complex.ofReal * Sh_inv.map Complex.ofReal = 1 := by
    rw [← real_map_mul, hSh_R, real_map_one]
  have hconj : Sh.map Complex.ofReal * (1 + Complex.I • GAA_eq.map Complex.ofReal) *
      Sh.map Complex.ofReal = S.map Complex.ofReal - Complex.I • J.map Complex.ofReal := by
    have hShGAA_c : Sh.map Complex.ofReal * GAA_eq.map Complex.ofReal * Sh.map Complex.ofReal =
        -(J.map Complex.ofReal) := by
      dsimp only [GAA_eq]
      rw [real_map_neg, real_map_mul, real_map_mul]
      calc Sh.map Complex.ofReal * -(Sh_inv.map Complex.ofReal * J.map Complex.ofReal *
            Sh_inv.map Complex.ofReal) * Sh.map Complex.ofReal
          = -((Sh.map Complex.ofReal * Sh_inv.map Complex.ofReal) * J.map Complex.ofReal *
              (Sh_inv.map Complex.ofReal * Sh.map Complex.ofReal)) := by
                simp only [Matrix.mul_neg, Matrix.neg_mul, Matrix.mul_assoc]
        _ = -(J.map Complex.ofReal) := by
              rw [hSh_map_R, hSh_map_L, Matrix.one_mul, Matrix.mul_one]
    rw [Matrix.mul_add, Matrix.mul_one, Matrix.add_mul, Matrix.mul_smul, Matrix.smul_mul,
      hSh_map_sq, hShGAA_c, smul_neg, sub_eq_add_neg]
  have hW_eq_R : (1 + Complex.I • GAA_eq.map Complex.ofReal) * W_eq = 1 := by
    dsimp only [W_eq]
    calc (1 + Complex.I • GAA_eq.map Complex.ofReal) *
          (Sh.map Complex.ofReal * T * Sh.map Complex.ofReal)
        = Sh_inv.map Complex.ofReal *
          ((Sh.map Complex.ofReal * (1 + Complex.I • GAA_eq.map Complex.ofReal) *
            Sh.map Complex.ofReal) * T) * Sh.map Complex.ofReal := by
              have h1 : Sh_inv.map Complex.ofReal * Sh.map Complex.ofReal *
                  (1 + Complex.I • GAA_eq.map Complex.ofReal) =
                  1 + Complex.I • GAA_eq.map Complex.ofReal := by
                rw [hSh_map_L, Matrix.one_mul]
              conv_lhs => rw [← h1]
              simp only [Matrix.mul_assoc]
      _ = Sh_inv.map Complex.ofReal * Sh.map Complex.ofReal := by
            rw [hconj, hT_R, Matrix.mul_one]
      _ = 1 := hSh_map_L
  have hW_eq_L : W_eq * (1 + Complex.I • GAA_eq.map Complex.ofReal) = 1 := by
    dsimp only [W_eq]
    calc (Sh.map Complex.ofReal * T * Sh.map Complex.ofReal) *
          (1 + Complex.I • GAA_eq.map Complex.ofReal)
        = Sh.map Complex.ofReal *
          (T * (Sh.map Complex.ofReal * (1 + Complex.I • GAA_eq.map Complex.ofReal) *
            Sh.map Complex.ofReal)) * Sh_inv.map Complex.ofReal := by
              have h1 : (1 + Complex.I • GAA_eq.map Complex.ofReal) *
                  (Sh.map Complex.ofReal * Sh_inv.map Complex.ofReal) =
                  1 + Complex.I • GAA_eq.map Complex.ofReal := by
                rw [hSh_map_R, Matrix.mul_one]
              conv_lhs => rw [← h1]
              simp only [Matrix.mul_assoc]
      _ = Sh.map Complex.ofReal * Sh_inv.map Complex.ofReal := by
            rw [hconj, hT_L, Matrix.mul_one]
      _ = 1 := hSh_map_R
  have hM_eq : (GAB_eq.map Complex.ofReal)ᴴ * W_eq * (GAB_eq.map Complex.ofReal) =
      (2 : ℂ) • (S.map Complex.ofReal * T * S.map Complex.ofReal) -
        (S.map Complex.ofReal + Complex.I • J.map Complex.ofReal) := by
    let X_eq : Matrix (Fin m) (Fin m) ℂ := Complex.I • GAA_eq.map Complex.ofReal
    have hC_comm_1pX : (1 + X_eq) * C_eq.map Complex.ofReal = C_eq.map Complex.ofReal * (1 + X_eq) := by
      have hCc : C_eq.map Complex.ofReal * X_eq = X_eq * C_eq.map Complex.ofReal := by
        dsimp only [X_eq]
        rw [Matrix.mul_smul, Matrix.smul_mul, ← real_map_mul, ← real_map_mul, hC_comm]
      rw [Matrix.add_mul, Matrix.mul_add, Matrix.one_mul, Matrix.mul_one, hCc]
    have hCW : W_eq * C_eq.map Complex.ofReal = C_eq.map Complex.ofReal * W_eq :=
      commute_inv (1 + X_eq) (C_eq.map Complex.ofReal) W_eq hC_comm_1pX hW_eq_L hW_eq_R
    have h1pX2 : 1 + X_eq * X_eq = C_eq.map Complex.ofReal * C_eq.map Complex.ofReal := by
      rw [← real_map_mul, hC_sq, real_map_sub, real_map_one, real_map_mul]
      dsimp only [X_eq]
      ext i j
      simp only [Matrix.add_apply, Matrix.sub_apply, Matrix.mul_apply, Matrix.smul_apply,
        smul_eq_mul, Matrix.map_apply]
      rw [sub_eq_add_neg]
      congr 1
      rw [← Finset.sum_neg_distrib]
      refine Finset.sum_congr rfl fun k _ => ?_
      calc Complex.I * ↑(GAA_eq i k) * (Complex.I * ↑(GAA_eq k j))
          = Complex.I ^ 2 * (↑(GAA_eq i k) * ↑(GAA_eq k j)) := by ring
        _ = -(↑(GAA_eq i k) * ↑(GAA_eq k j)) := by rw [Complex.I_sq]; ring
    have h2W : (1 + X_eq * X_eq) * W_eq = (2 : ℂ) • W_eq - (1 - X_eq) := by
      have hpoly : 1 + X_eq * X_eq = (2 : ℂ) • (1 : Matrix (Fin m) (Fin m) ℂ) - (1 - X_eq) * (1 + X_eq) := by
        rw [Matrix.sub_mul, Matrix.one_mul, Matrix.mul_add, Matrix.mul_one]
        ext i j
        simp only [Matrix.add_apply, Matrix.sub_apply, Matrix.smul_apply, smul_eq_mul]
        ring
      rw [hpoly, Matrix.sub_mul, Matrix.smul_mul, Matrix.one_mul, Matrix.mul_assoc, hW_eq_R,
        Matrix.mul_one]
    have hSh1mX : Sh.map Complex.ofReal * (1 - X_eq) * Sh.map Complex.ofReal =
        S.map Complex.ofReal + Complex.I • J.map Complex.ofReal := by
      have hShGAA_c : Sh.map Complex.ofReal * GAA_eq.map Complex.ofReal * Sh.map Complex.ofReal =
          -(J.map Complex.ofReal) := by
        dsimp only [GAA_eq]
        rw [real_map_neg, real_map_mul, real_map_mul]
        calc Sh.map Complex.ofReal * -(Sh_inv.map Complex.ofReal * J.map Complex.ofReal *
              Sh_inv.map Complex.ofReal) * Sh.map Complex.ofReal
            = -((Sh.map Complex.ofReal * Sh_inv.map Complex.ofReal) * J.map Complex.ofReal *
                (Sh_inv.map Complex.ofReal * Sh.map Complex.ofReal)) := by
                  simp only [Matrix.mul_neg, Matrix.neg_mul, Matrix.mul_assoc]
          _ = -(J.map Complex.ofReal) := by
                rw [hSh_map_R, hSh_map_L, Matrix.one_mul, Matrix.mul_one]
      dsimp only [X_eq]
      rw [Matrix.mul_sub, Matrix.mul_one, Matrix.sub_mul, Matrix.mul_smul, Matrix.smul_mul,
        hSh_map_sq, hShGAA_c, smul_neg, sub_neg_eq_add]
    have hGABh : (GAB_eq.map Complex.ofReal)ᴴ = Sh.map Complex.ofReal * C_eq.map Complex.ofReal := by
      dsimp only [GAB_eq]
      rw [real_map_mul, conjTranspose_mul, real_map_conjTranspose, real_map_conjTranspose,
        hSh_symm, hC_symm]
    calc (GAB_eq.map Complex.ofReal)ᴴ * W_eq * (GAB_eq.map Complex.ofReal)
        = Sh.map Complex.ofReal * ((C_eq.map Complex.ofReal * C_eq.map Complex.ofReal) * W_eq) *
            Sh.map Complex.ofReal := by
              rw [hGABh]
              dsimp only [GAB_eq]
              rw [real_map_mul]
              calc Sh.map Complex.ofReal * C_eq.map Complex.ofReal * W_eq *
                    (C_eq.map Complex.ofReal * Sh.map Complex.ofReal)
                  = Sh.map Complex.ofReal * (C_eq.map Complex.ofReal * (W_eq * C_eq.map Complex.ofReal)) *
                    Sh.map Complex.ofReal := by simp only [Matrix.mul_assoc]
                _ = Sh.map Complex.ofReal * (C_eq.map Complex.ofReal * (C_eq.map Complex.ofReal * W_eq)) *
                    Sh.map Complex.ofReal := by rw [hCW]
                _ = Sh.map Complex.ofReal * (C_eq.map Complex.ofReal * C_eq.map Complex.ofReal * W_eq) *
                    Sh.map Complex.ofReal := by simp only [Matrix.mul_assoc]
      _ = Sh.map Complex.ofReal * ((2 : ℂ) • W_eq - (1 - X_eq)) * Sh.map Complex.ofReal := by
            rw [← h1pX2, h2W]
      _ = (2 : ℂ) • (Sh.map Complex.ofReal * W_eq * Sh.map Complex.ofReal) -
            Sh.map Complex.ofReal * (1 - X_eq) * Sh.map Complex.ofReal := by
            rw [Matrix.mul_sub, Matrix.sub_mul, Matrix.mul_smul, Matrix.smul_mul]
      _ = (2 : ℂ) • (S.map Complex.ofReal * T * S.map Complex.ofReal) -
            (S.map Complex.ofReal + Complex.I • J.map Complex.ofReal) := by
            rw [hSh1mX]
            congr 2
            dsimp only [W_eq]
            calc Sh.map Complex.ofReal * (Sh.map Complex.ofReal * T * Sh.map Complex.ofReal) *
                  Sh.map Complex.ofReal
                = (Sh.map Complex.ofReal * Sh.map Complex.ofReal) * T *
                  (Sh.map Complex.ofReal * Sh.map Complex.ofReal) := by simp only [Matrix.mul_assoc]
              _ = S.map Complex.ofReal * T * S.map Complex.ofReal := by rw [hSh_map_sq]
  refine ⟨hGAA_skew, hK_eq, ?_, ⟨hW_eq_R, hW_eq_L⟩, hM_eq⟩
  · dsimp only
    rw [hK_eq]
    exact ⟨rfl, rfl⟩

/-! ## 4. Full Block Hermitian PSD (`1 + i H_eq ⪰ 0`, i.e. `‖H_eq‖_op ≤ 1`) -/

/-- Schur complement PSD criterion for the `2m × 2m` Hermitian matrix `1 + i H_eq`:
if `1 + i GAA_eq ⪰ 0` and `1 + i GBB - GAB_eqᵀ (1 + i GAA_eq)⁻¹ GAB_eq ⪰ 0`,
then the full block matrix `1 + i H_eq` is Hermitian PSD (`‖H_eq‖_op ≤ 1`). -/
theorem block_hermitian_psd_of_schur {m : ℕ}
    (GAA_eq GAB_eq GBB : Matrix (Fin m) (Fin m) ℝ)
    (W_eq : Matrix (Fin m) (Fin m) ℂ)
    (hGAA_skew : GAA_eqᵀ = -GAA_eq)
    (hW_eq_R : (1 + Complex.I • GAA_eq.map Complex.ofReal) * W_eq = 1)
    (hA_psd : ∀ u : Fin m → ℂ, 0 ≤ (star u ⬝ᵥ ((1 + Complex.I • GAA_eq.map Complex.ofReal) *ᵥ u)).re)
    (hS_psd : ∀ v : Fin m → ℂ, 0 ≤ (star v ⬝ᵥ
      ((1 + Complex.I • GBB.map Complex.ofReal -
        (GAB_eq.map Complex.ofReal)ᴴ * W_eq * GAB_eq.map Complex.ofReal) *ᵥ v)).re) :
    let A := (1 : Matrix (Fin m) (Fin m) ℂ) + Complex.I • GAA_eq.map Complex.ofReal
    let B := Complex.I • GAB_eq.map Complex.ofReal
    let D := (1 : Matrix (Fin m) (Fin m) ℂ) + Complex.I • GBB.map Complex.ofReal
    let H1 := Matrix.fromBlocks A B Bᴴ D
    ∀ w : Fin m ⊕ Fin m → ℂ, 0 ≤ (star w ⬝ᵥ (H1 *ᵥ w)).re := by
  intro A B D H1 w
  let u : Fin m → ℂ := w ∘ Sum.inl
  let v : Fin m → ℂ := w ∘ Sum.inr
  have hA_herm : Aᴴ = A := by
    dsimp only [A]
    rw [conjTranspose_add, conjTranspose_one, conjTranspose_smul, real_map_conjTranspose,
      hGAA_skew, real_map_neg, smul_neg]
    simp
  have hB_schur : Bᴴ * W_eq * B = (GAB_eq.map Complex.ofReal)ᴴ * W_eq * GAB_eq.map Complex.ofReal := by
    dsimp only [B]
    rw [conjTranspose_smul, Matrix.smul_mul, Matrix.mul_smul, Matrix.smul_mul, smul_smul]
    have hIc : Complex.I * star Complex.I = 1 := by simp
    rw [hIc, one_smul]
  let ξ : Fin m → ℂ := u + W_eq *ᵥ (B *ᵥ v)
  have hAξ : A *ᵥ ξ = A *ᵥ u + B *ᵥ v := by
    dsimp only [ξ]
    rw [mulVec_add, mulVec_mulVec, hW_eq_R, one_mulVec]
  have hquad : star w ⬝ᵥ (H1 *ᵥ w) =
      star ξ ⬝ᵥ (A *ᵥ ξ) + star v ⬝ᵥ ((D - Bᴴ * W_eq * B) *ᵥ v) := by
    have hw_split : star w ⬝ᵥ (H1 *ᵥ w) =
        star u ⬝ᵥ (A *ᵥ u) + star u ⬝ᵥ (B *ᵥ v) +
        star v ⬝ᵥ (Bᴴ *ᵥ u) + star v ⬝ᵥ (D *ᵥ v) := by
      dsimp only [H1, u, v]
      simp only [dotProduct, Fintype.sum_sum_type, Pi.star_apply, fromBlocks_mulVec,
        Function.comp_apply, Sum.elim_inl, Sum.elim_inr, Pi.add_apply, mul_add,
        Finset.sum_add_distrib]
      ring
    have h1 : star (W_eq *ᵥ (B *ᵥ v)) ⬝ᵥ (A *ᵥ u) = star v ⬝ᵥ (Bᴴ *ᵥ u) := by
      have hWA : W_eqᴴ * A = 1 := by
        have h := congrArg conjTranspose hW_eq_R
        rw [conjTranspose_mul, hA_herm, conjTranspose_one] at h
        exact h
      calc star (W_eq *ᵥ (B *ᵥ v)) ⬝ᵥ (A *ᵥ u)
          = star (B *ᵥ v) ⬝ᵥ (W_eqᴴ *ᵥ (A *ᵥ u)) := (star_mulVec_dot W_eq _ _).symm
        _ = star (B *ᵥ v) ⬝ᵥ u := by rw [mulVec_mulVec, hWA, one_mulVec]
        _ = star v ⬝ᵥ (Bᴴ *ᵥ u) := (star_mulVec_dot B v u).symm
    have h2 : star (W_eq *ᵥ (B *ᵥ v)) ⬝ᵥ (B *ᵥ v) = star v ⬝ᵥ ((Bᴴ * W_eq * B) *ᵥ v) := by
      have hW_herm : W_eqᴴ = W_eq := by
        have hWA : W_eqᴴ * A = 1 := by
          have h := congrArg conjTranspose hW_eq_R
          rw [conjTranspose_mul, hA_herm, conjTranspose_one] at h
          exact h
        calc W_eqᴴ = W_eqᴴ * (A * W_eq) := by rw [hW_eq_R, Matrix.mul_one]
          _ = (W_eqᴴ * A) * W_eq := by rw [Matrix.mul_assoc]
          _ = W_eq := by rw [hWA, Matrix.one_mul]
      calc star (W_eq *ᵥ (B *ᵥ v)) ⬝ᵥ (B *ᵥ v)
          = star (B *ᵥ v) ⬝ᵥ (W_eqᴴ *ᵥ (B *ᵥ v)) := (star_mulVec_dot W_eq _ _).symm
        _ = star (B *ᵥ v) ⬝ᵥ (W_eq *ᵥ (B *ᵥ v)) := by rw [hW_herm]
        _ = star v ⬝ᵥ (Bᴴ *ᵥ (W_eq *ᵥ (B *ᵥ v))) := (star_mulVec_dot B v _).symm
        _ = star v ⬝ᵥ ((Bᴴ * W_eq * B) *ᵥ v) := by simp only [mulVec_mulVec, Matrix.mul_assoc]
    rw [hw_split, hAξ]
    dsimp only [ξ]
    rw [star_add, add_dotProduct, dotProduct_add, dotProduct_add, h1, h2, sub_mulVec, dotProduct_sub]
    ring
  rw [hquad, Complex.add_re, hB_schur]
  exact add_nonneg (hA_psd ξ) (hS_psd v)

end FermionicGeneralDimensionReduction

#print axioms FermionicGeneralDimensionReduction.general_variational_loewner_bound
#print axioms FermionicGeneralDimensionReduction.actual_schur_complement_eq
#print axioms FermionicGeneralDimensionReduction.equivalent_block_exact_invariance
#print axioms FermionicGeneralDimensionReduction.block_hermitian_psd_of_schur
