/-
  One party maximally mixed: a better lower bound for three parties, as a statement about real matrices. Agent-written. Lean 4.15.0 with Mathlib v4.15.0.
  It is Proposition 4 (c) of GAUSSIAN.md. G is the covariance of a pure state of A, B and C. D is the part of G inside the parties and F the rest, as in GaussianReal.lean.
  A is maximally mixed: G_AA = 0. Put P = G_AB G_ABᵀ and X = P - P², two matrices on A.
  Proved here: det (1 + X/2) · det (DᵀD + ½FᵀF) is at most det (1 - X/2) times the product of det ½(1 + G_xxᵀ G_xx) for x = A, B and C.
  Proved here: so that product over det (DᵀD + ½FᵀF) is at least e to the power tr X.
  Proved here too: tr X is (|G_AC G_CB|² + |G_CB G_BA|² + |G_CA G_AB|²)/2. So the exponent is twice as large as in GaussianReal.lean.
  The last two theorems say the same for the matrix 1 - H² of GaussianCloud.lean, with |N| copies.
  Not in this file: that no larger number can take the place of 1/2.
  The proof in short. M = DᵀD + ½FᵀF is 1 - H², where H has the blocks G_xy/√2 with the signs of the cyclic order, and no copies.
  The first step takes off A: a Schur complement, and that the block M_BC on B and C is at most 1, give det M ≤ det M_BC · det ½(1 - X/2).
  The second step compares M_BC with a larger matrix. Its diagonal blocks are 1 - H_BA H_AB and 1 - H_CA H_AC in place of M_B and M_C, and the other two blocks are the same.
  Then det M_BC / (det M_B · det M_C) does not fall. For the larger matrix Sylvester's identity gives this quotient: it is 1 / det (1 + X/2).
-/
import Mathlib
import Obelisk.GaussianReal

set_option linter.unusedSectionVars false

open Matrix Kronecker

namespace Obelisk

variable {m n l a b c N : Type*} [Fintype m] [Fintype n] [Fintype l] [Fintype a] [Fintype b] [Fintype c] [Fintype N]
  [DecidableEq m] [DecidableEq n] [DecidableEq l] [DecidableEq a] [DecidableEq b] [DecidableEq c] [DecidableEq N]

-- Part A. Two steps for real block matrices.

/-- what Fischer's inequality loses does not grow if one diagonal block grows: det M / (det A · det C) is at most the same quotient with a larger A' in place of A -/
theorem quotient_mono {A A' : Matrix a a ℝ} {C : Matrix c c ℝ} {E : Matrix a c ℝ} (h : (fromBlocks A E Eᵀ C).PosDef) (hA : (A' - A).PosSemidef) :
    det (fromBlocks A E Eᵀ C) * det A' ≤ det A * det (fromBlocks A' E Eᵀ C) := by
  have d : A.PosDef := by have := posDef_block h (e := Sum.inl) Sum.inl_injective; exact this
  have d' : A'.PosDef := by have := d.add_posSemidef hA; rwa [add_sub_cancel] at this
  letI := d.isUnit.invertible
  letI := d'.isUnit.invertible
  have s : (C - Eᵀ * A⁻¹ * E).PosSemidef := by
    have := PosSemidef.fromBlocks₁₁ E C d
    rw [conjTranspose_eq_transpose_of_trivial] at this
    exact this.1 h.posSemidef
  have g : ((C - Eᵀ * A'⁻¹ * E) - (C - Eᵀ * A⁻¹ * E)).PosSemidef := by
    have := sandwich (inv_antitone d d' hA) Eᵀ
    rw [transpose_transpose, Matrix.mul_sub, Matrix.sub_mul] at this
    convert this using 1
    abel
  rw [det_fromBlocks₁₁, det_fromBlocks₁₁, invOf_eq_nonsing_inv, invOf_eq_nonsing_inv]
  calc _ = det A * det A' * det (C - Eᵀ * A⁻¹ * E) := by ring
    _ ≤ det A * det A' * det (C - Eᵀ * A'⁻¹ * E) := mul_le_mul_of_nonneg_left (det_mono s g) (mul_pos d.det_pos d'.det_pos).le
    _ = _ := by ring

/-- the same if both diagonal blocks grow -/
theorem quotient_mono_both {A A' : Matrix a a ℝ} {C C' : Matrix c c ℝ} {E : Matrix a c ℝ} (h : (fromBlocks A E Eᵀ C).PosDef) (hA : (A' - A).PosSemidef)
    (hC : (C' - C).PosSemidef) : det (fromBlocks A E Eᵀ C) * (det A' * det C') ≤ (det A * det C) * det (fromBlocks A' E Eᵀ C') := by
  have d : A.PosDef := by have := posDef_block h (e := Sum.inl) Sum.inl_injective; exact this
  have dC : C.PosDef := by have := posDef_block h (e := Sum.inr) Sum.inr_injective; exact this
  have dC' : C'.PosDef := by have := dC.add_posSemidef hC; rwa [add_sub_cancel] at this
  have swap : ∀ (A : Matrix a a ℝ) (C : Matrix c c ℝ), det (fromBlocks C Eᵀ Eᵀᵀ A) = det (fromBlocks A E Eᵀ C) := by
    intro A C
    rw [← det_submatrix_equiv_self (Equiv.sumComm a c), Equiv.sumComm_apply, fromBlocks_submatrix_sum_swap_sum_swap, transpose_transpose]
  -- the matrix with A' in place of A is positive definite too
  have h' : (fromBlocks A' E Eᵀ C).PosDef := by
    have p : (fromBlocks (A' - A) 0 0 (0 : Matrix c c ℝ)).PosSemidef := by
      have := sandwich hA (fromRows 1 0 : Matrix (a ⊕ c) a ℝ)
      rw [transpose_fromRows, fromRows_mul, fromRows_mul_fromCols] at this
      simpa using this
    have := h.add_posSemidef p
    rw [fromBlocks_add] at this
    simpa using this
  have h'' : (fromBlocks C Eᵀ Eᵀᵀ A').PosDef := by
    have := posDef_block h' (e := Sum.swap) Sum.swap_leftInverse.injective
    rwa [fromBlocks_submatrix_sum_swap_sum_swap, ← transpose_transpose E] at this
  have q1 := quotient_mono h hA
  have q2 := quotient_mono h'' hC
  rw [swap, swap] at q2
  calc _ = det (fromBlocks A E Eᵀ C) * det A' * det C' := by ring
    _ ≤ det A * det (fromBlocks A' E Eᵀ C) * det C' := mul_le_mul_of_nonneg_right q1 dC'.det_pos.le
    _ = det A * (det (fromBlocks A' E Eᵀ C) * det C') := by ring
    _ ≤ det A * (det C * det (fromBlocks A' E Eᵀ C')) := mul_le_mul_of_nonneg_left q2 d.det_pos.le
    _ = _ := by ring

/-- **The two steps together.** The matrix H has the blocks r₁, r₂ and s above its diagonal, and 0 on it. The rows of r₁ and r₂ together are orthogonal with the square length ½. -/
theorem mixed_core {r₁ : Matrix a b ℝ} {r₂ : Matrix a c ℝ} {s : Matrix b c ℝ} {H : Matrix (a ⊕ (b ⊕ c)) (a ⊕ (b ⊕ c)) ℝ}
    (hH : H = fromBlocks 0 (fromCols r₁ r₂) (fromCols r₁ r₂)ᵀ (fromBlocks 0 s sᵀ 0)) (hM : (1 - H * H).PosDef)
    (half : r₁ * r₁ᵀ + r₂ * r₂ᵀ = (1 / 2 : ℝ) • (1 : Matrix a a ℝ)) :
    det (1 - H * H) * (det (1 - r₁ * r₁ᵀ) * det (1 - r₂ * r₂ᵀ))
      ≤ det ((1 / 2 : ℝ) • (1 : Matrix a a ℝ) - ((r₂ * sᵀ) * (r₂ * sᵀ)ᵀ + (r₁ * s) * (r₁ * s)ᵀ))
        * (det (1 - r₁ᵀ * r₁ - s * sᵀ) * det (1 - r₂ᵀ * r₂ - sᵀ * s)) * det ((1 / 2 : ℝ) • (1 : Matrix a a ℝ)) := by
  have rr : fromCols r₁ r₂ * (fromCols r₁ r₂)ᵀ = (1 / 2 : ℝ) • (1 : Matrix a a ℝ) := by rw [transpose_fromCols, fromCols_mul_fromRows, half]
  have re : fromCols r₁ r₂ * fromBlocks 0 s sᵀ 0 = fromCols (r₂ * sᵀ) (r₁ * s) := by rw [fromCols_mul_fromBlocks]; simp
  have te : (fromBlocks 0 s sᵀ 0 : Matrix (b ⊕ c) (b ⊕ c) ℝ)ᵀ = fromBlocks 0 s sᵀ 0 := by rw [fromBlocks_transpose]; simp
  have ee : (fromBlocks 0 s sᵀ 0 : Matrix (b ⊕ c) (b ⊕ c) ℝ) * fromBlocks 0 s sᵀ 0 = fromBlocks (s * sᵀ) 0 0 (sᵀ * s) := by rw [fromBlocks_multiply]; simp
  have rtr : (fromCols r₁ r₂)ᵀ * fromCols r₁ r₂ = fromBlocks (r₁ᵀ * r₁) (r₁ᵀ * r₂) (r₁ᵀ * r₂)ᵀ (r₂ᵀ * r₂) := by
    rw [transpose_fromCols, fromRows_mul_fromCols, transpose_mul, transpose_transpose]
  have yy : fromCols (r₂ * sᵀ) (r₁ * s) * (fromCols (r₂ * sᵀ) (r₁ * s))ᵀ = (r₂ * sᵀ) * (r₂ * sᵀ)ᵀ + (r₁ * s) * (r₁ * s)ᵀ := by
    rw [transpose_fromCols, fromCols_mul_fromRows]
  -- the blocks of M, with D the block on b and c
  obtain ⟨D, hD⟩ : ∃ D, D = 1 - ((fromCols r₁ r₂)ᵀ * fromCols r₁ r₂ + fromBlocks 0 s sᵀ 0 * fromBlocks 0 s sᵀ 0) := ⟨_, rfl⟩
  have eM : 1 - H * H = fromBlocks ((1 / 2 : ℝ) • (1 : Matrix a a ℝ)) (-fromCols (r₂ * sᵀ) (r₁ * s)) (-fromCols (r₂ * sᵀ) (r₁ * s))ᵀ D := by
    have er : fromBlocks 0 s sᵀ 0 * (fromCols r₁ r₂)ᵀ = (fromCols (r₂ * sᵀ) (r₁ * s))ᵀ := by rw [← re, transpose_mul, te]
    rw [hH, fromBlocks_multiply, rr, hD, re, er, ← fromBlocks_one, sub_eq_add_neg, fromBlocks_neg, fromBlocks_add]
    simp only [Matrix.zero_mul, Matrix.mul_zero, zero_add, add_zero, transpose_neg]
    rw [fromBlocks_inj]
    exact ⟨by module, rfl, rfl, by abel⟩
  have hD' : D = fromBlocks (1 - r₁ᵀ * r₁ - s * sᵀ) (-(r₁ᵀ * r₂)) (-(r₁ᵀ * r₂))ᵀ (1 - r₂ᵀ * r₂ - sᵀ * s) := by
    rw [hD, rtr, ee, ← fromBlocks_one, fromBlocks_add, sub_eq_add_neg, fromBlocks_neg, fromBlocks_add, fromBlocks_inj]
    exact ⟨by abel, by simp, by simp, by abel⟩
  rw [eM] at hM
  have pD : D.PosDef := by have := posDef_block hM (e := Sum.inr) Sum.inr_injective; exact this
  -- the first step: the Schur complement on a
  have step1 : det (1 - H * H) ≤ det D * det ((1 / 2 : ℝ) • (1 : Matrix a a ℝ) - ((r₂ * sᵀ) * (r₂ * sᵀ)ᵀ + (r₁ * s) * (r₁ * s)ᵀ)) := by
    letI := pD.isUnit.invertible
    have q : ((1 / 2 : ℝ) • (1 : Matrix a a ℝ) - -fromCols (r₂ * sᵀ) (r₁ * s) * D⁻¹ * (-fromCols (r₂ * sᵀ) (r₁ * s))ᵀ).PosSemidef := by
      have := PosSemidef.fromBlocks₂₂ ((1 / 2 : ℝ) • (1 : Matrix a a ℝ)) (-fromCols (r₂ * sᵀ) (r₁ * s)) pD
      rw [conjTranspose_eq_transpose_of_trivial] at this
      exact this.1 hM.posSemidef
    have i : (D⁻¹ - 1).PosSemidef := by
      have := inv_antitone pD PosDef.one (by
        rw [hD, sub_sub_cancel]
        have g1 := gram_posSemidef (fromCols r₁ r₂)ᵀ
        have g2 := gram_posSemidef (fromBlocks 0 s sᵀ 0 : Matrix (b ⊕ c) (b ⊕ c) ℝ)
        rw [transpose_transpose] at g1
        rw [te] at g2
        exact g1.add g2)
      rwa [inv_one] at this
    rw [eM, det_fromBlocks₂₂, invOf_eq_nonsing_inv]
    refine mul_le_mul_of_nonneg_left (det_mono q ?_) pD.det_pos.le
    have := sandwich i (fromCols (r₂ * sᵀ) (r₁ * s))
    rw [Matrix.mul_sub, Matrix.sub_mul, Matrix.mul_one, yy] at this
    convert this using 1
    rw [transpose_neg, Matrix.neg_mul, Matrix.neg_mul, Matrix.mul_neg, neg_neg]
    abel
  -- the second step: larger blocks on b and on c
  have step2 : det D * (det (1 - r₁ * r₁ᵀ) * det (1 - r₂ * r₂ᵀ))
      ≤ (det (1 - r₁ᵀ * r₁ - s * sᵀ) * det (1 - r₂ᵀ * r₂ - sᵀ * s)) * det ((1 / 2 : ℝ) • (1 : Matrix a a ℝ)) := by
    rw [hD'] at pD ⊢
    have k := quotient_mono_both (A' := 1 - r₁ᵀ * r₁) (C' := 1 - r₂ᵀ * r₂) pD (by rw [sub_sub_cancel]; exact gram_posSemidef s)
      (by rw [sub_sub_cancel]; have := gram_posSemidef sᵀ; rwa [transpose_transpose] at this)
    have e : fromBlocks (1 - r₁ᵀ * r₁) (-(r₁ᵀ * r₂)) (-(r₁ᵀ * r₂))ᵀ (1 - r₂ᵀ * r₂) = 1 - (fromCols r₁ r₂)ᵀ * fromCols r₁ r₂ := by
      rw [rtr, ← fromBlocks_one, sub_eq_add_neg (fromBlocks _ _ _ _), fromBlocks_neg, fromBlocks_add, fromBlocks_inj]
      exact ⟨by abel, by simp, by simp, by abel⟩
    rw [e, det_one_sub_mul_comm (fromCols r₁ r₂)ᵀ, rr, det_one_sub_mul_comm r₁ᵀ, det_one_sub_mul_comm r₂ᵀ] at k
    convert k using 3
    module
  have n : 0 ≤ det (1 - r₁ * r₁ᵀ) * det (1 - r₂ * r₂ᵀ) := by
    have h := smul_posSemidef (PosSemidef.one (n := a) (R := ℝ)) (show (0 : ℝ) ≤ 1 / 2 by norm_num)
    have h1 := h.add (gram_posSemidef r₂)
    have h2 := h.add (gram_posSemidef r₁)
    rw [show (1 / 2 : ℝ) • (1 : Matrix a a ℝ) + r₂ * r₂ᵀ = 1 - r₁ * r₁ᵀ by rw [eq_sub_of_add_eq' half]; module] at h1
    rw [show (1 / 2 : ℝ) • (1 : Matrix a a ℝ) + r₁ * r₁ᵀ = 1 - r₂ * r₂ᵀ by rw [eq_sub_of_add_eq half]; module] at h2
    exact mul_nonneg (det_nonneg_of_psd h1) (det_nonneg_of_psd h2)
  have y : 0 < det ((1 / 2 : ℝ) • (1 : Matrix a a ℝ) - ((r₂ * sᵀ) * (r₂ * sᵀ)ᵀ + (r₁ * s) * (r₁ * s)ᵀ)) :=
    (mul_pos_iff_of_pos_left pD.det_pos).1 (lt_of_lt_of_le (by rw [eM]; exact hM.det_pos) step1)
  calc _ ≤ det D * det ((1 / 2 : ℝ) • (1 : Matrix a a ℝ) - ((r₂ * sᵀ) * (r₂ * sᵀ)ᵀ + (r₁ * s) * (r₁ * s)ᵀ)) * (det (1 - r₁ * r₁ᵀ) * det (1 - r₂ * r₂ᵀ)) :=
        mul_le_mul_of_nonneg_right step1 n
    _ = det ((1 / 2 : ℝ) • (1 : Matrix a a ℝ) - ((r₂ * sᵀ) * (r₂ * sᵀ)ᵀ + (r₁ * s) * (r₁ * s)ᵀ)) * (det D * (det (1 - r₁ * r₁ᵀ) * det (1 - r₂ * r₂ᵀ))) := by ring
    _ ≤ det ((1 / 2 : ℝ) • (1 : Matrix a a ℝ) - ((r₂ * sᵀ) * (r₂ * sᵀ)ᵀ + (r₁ * s) * (r₁ * s)ᵀ))
        * ((det (1 - r₁ᵀ * r₁ - s * sᵀ) * det (1 - r₂ᵀ * r₂ - sᵀ * s)) * det ((1 / 2 : ℝ) • (1 : Matrix a a ℝ))) := mul_le_mul_of_nonneg_left step2 y.le
    _ = _ := by ring

-- Part B. An inequality for determinants.

/-- the scalar inequality (1 - t) e^(2t) ≤ 1 + t for t between 0 and 1 -/
theorem one_sub_mul_exp_le {t : ℝ} (h0 : 0 ≤ t) (h1 : t ≤ 1) : (1 - t) * Real.exp (2 * t) ≤ 1 + t := by
  rcases h1.eq_or_lt with rfl | h1
  · norm_num
  · have s := Real.hasSum_log_sub_log_of_abs_lt_one (show |t| < 1 by rwa [abs_of_nonneg h0])
    have a := sum_le_hasSum {0} (fun k _ => by positivity) s
    simp only [Finset.sum_singleton, CharP.cast_eq_zero, mul_zero, zero_add, div_one, mul_one, pow_one] at a
    have p : 0 < 1 - t := by linarith
    rw [← Real.log_div (by linarith) p.ne', Real.le_log_iff_exp_le (by positivity), le_div_iff₀ p] at a
    linarith

/-- det (1 + r Y) is the product of the numbers 1 + r d, where d runs over the eigenvalues of Y -/
theorem det_one_add_smul {Y : Matrix a a ℝ} (hY : Y.IsHermitian) (r : ℝ) : det (1 + r • Y) = ∏ i, (1 + r * hY.eigenvalues i) := by
  have u : star (hY.eigenvectorUnitary : Matrix a a ℝ) * (hY.eigenvectorUnitary : Matrix a a ℝ) = 1 := (Matrix.mem_unitaryGroup_iff').1 hY.eigenvectorUnitary.2
  have u' : (hY.eigenvectorUnitary : Matrix a a ℝ) * star (hY.eigenvectorUnitary : Matrix a a ℝ) = 1 := (Matrix.mem_unitaryGroup_iff).1 hY.eigenvectorUnitary.2
  have s := hY.spectral_theorem
  generalize (hY.eigenvectorUnitary : Matrix a a ℝ) = U at *
  have e : 1 + r • Y = U * (1 + r • diagonal (RCLike.ofReal ∘ hY.eigenvalues)) * star U := by
    rw [Matrix.mul_add, Matrix.add_mul, Matrix.mul_one, u', Matrix.mul_smul, Matrix.smul_mul, ← s]
  rw [e, det_mul_right_comm, u', Matrix.one_mul, ← diagonal_one, ← diagonal_smul, diagonal_add, det_diagonal]
  rfl

/-- for Y between 0 and 1: det (1 - Y) e^(2 tr Y) ≤ det (1 + Y) -/
theorem det_one_sub_mul_exp_le {Y : Matrix a a ℝ} (hY : Y.PosSemidef) (h1 : (1 - Y).PosSemidef) : det (1 - Y) * Real.exp (2 * trace Y) ≤ det (1 + Y) := by
  have le : ∀ i, hY.1.eigenvalues i ≤ 1 := by
    intro i
    have b := h1.2 (hY.1.eigenvectorBasis i)
    have c : hY.1.eigenvalues i = star (hY.1.eigenvectorBasis i : a → ℝ) ⬝ᵥ Y *ᵥ (hY.1.eigenvectorBasis i : a → ℝ) := hY.1.eigenvalues_eq i
    have o : star (hY.1.eigenvectorBasis i : a → ℝ) ⬝ᵥ (hY.1.eigenvectorBasis i : a → ℝ) = 1 := by
      have := hY.1.eigenvectorBasis.orthonormal.1 i
      have q := real_inner_self_eq_norm_sq (hY.1.eigenvectorBasis i)
      rw [this] at q
      simpa [PiLp.inner_apply, dotProduct, mul_comm] using q
    rw [sub_mulVec, dotProduct_sub, one_mulVec, o] at b
    linarith
  have d1 := det_one_add_smul hY.1 (-1)
  have d2 := det_one_add_smul hY.1 1
  rw [show (1 : Matrix a a ℝ) + (-1 : ℝ) • Y = 1 - Y by module] at d1
  rw [one_smul] at d2
  rw [d1, d2, trace_eq_sum hY, Finset.mul_sum, Real.exp_sum, ← Finset.prod_mul_distrib]
  refine Finset.prod_le_prod (fun i _ => mul_nonneg (by linarith [le i]) (Real.exp_pos _).le) fun i _ => ?_
  have := one_sub_mul_exp_le (hY.eigenvalues_nonneg i) (le i)
  linarith

-- Part C. The blocks of a pure state.

/-- a product of two matrices, sorted by the party in the middle -/
theorem mul_parties (G : Matrix ((m ⊕ n) ⊕ l) ((m ⊕ n) ⊕ l) ℝ) (e₁ : a → (m ⊕ n) ⊕ l) (e₂ : b → (m ⊕ n) ⊕ l) :
    G.submatrix e₁ inA * G.submatrix inA e₂ + G.submatrix e₁ inB * G.submatrix inB e₂ + G.submatrix e₁ inC * G.submatrix inC e₂ = (G * G).submatrix e₁ e₂ := by
  ext i j
  simp only [add_apply, mul_apply, submatrix_apply, Fintype.sum_sum_type]
  rfl

/-- the block from y to x is minus the transpose of the block from x to y -/
theorem flip_block {G : Matrix c c ℝ} (hG : Gᵀ = -G) (e₁ : a → c) (e₂ : b → c) : G.submatrix e₂ e₁ = -(G.submatrix e₁ e₂)ᵀ := by
  rw [transpose_submatrix, hG]; ext i j; simp

/-- what G² = -1 says for the blocks of a pure state -/
theorem pure_blocks {G : Matrix ((m ⊕ n) ⊕ l) ((m ⊕ n) ⊕ l) ℝ} (hG : Gᵀ = -G) (pure : G * G = -1) :
    (G.submatrix inA inA)ᵀ * G.submatrix inA inA + G.submatrix inA inB * (G.submatrix inA inB)ᵀ + G.submatrix inA inC * (G.submatrix inA inC)ᵀ = 1 ∧
    (G.submatrix inA inB)ᵀ * G.submatrix inA inB + (G.submatrix inB inB)ᵀ * G.submatrix inB inB + G.submatrix inB inC * (G.submatrix inB inC)ᵀ = 1 ∧
    (G.submatrix inA inC)ᵀ * G.submatrix inA inC + (G.submatrix inB inC)ᵀ * G.submatrix inB inC + (G.submatrix inC inC)ᵀ * G.submatrix inC inC = 1 ∧
    G.submatrix inA inA * G.submatrix inA inB + G.submatrix inA inB * G.submatrix inB inB = G.submatrix inA inC * (G.submatrix inB inC)ᵀ := by
  have a1 := mul_parties G inA inA
  have a2 := mul_parties G inB inB
  have a3 := mul_parties G inC inC
  have a4 := mul_parties G inA inB
  have oA : (-1 : Matrix ((m ⊕ n) ⊕ l) ((m ⊕ n) ⊕ l) ℝ).submatrix inA inA = -1 := by ext i j; simp [inA, one_apply]
  have oB : (-1 : Matrix ((m ⊕ n) ⊕ l) ((m ⊕ n) ⊕ l) ℝ).submatrix inB inB = -1 := by ext i j; simp [inB, one_apply]
  have oC : (-1 : Matrix ((m ⊕ n) ⊕ l) ((m ⊕ n) ⊕ l) ℝ).submatrix inC inC = -1 := by ext i j; simp [inC, one_apply]
  have oAB : (-1 : Matrix ((m ⊕ n) ⊕ l) ((m ⊕ n) ⊕ l) ℝ).submatrix inA inB = 0 := by ext i j; simp [inA, inB, one_apply]
  rw [pure, oA, flip_block hG inA inB, flip_block hG inA inC] at a1
  rw [pure, oB, flip_block hG inA inB, flip_block hG inB inC] at a2
  rw [pure, oC, flip_block hG inA inC, flip_block hG inB inC] at a3
  rw [pure, oAB, flip_block hG inB inC] at a4
  have tA : (G.submatrix inA inA)ᵀ = -(G.submatrix inA inA : Matrix m m ℝ) := (neg_eq_iff_eq_neg.2 (flip_block hG inA inA)).symm
  have tB : (G.submatrix inB inB)ᵀ = -(G.submatrix inB inB : Matrix n n ℝ) := (neg_eq_iff_eq_neg.2 (flip_block hG inB inB)).symm
  have tC : (G.submatrix inC inC)ᵀ = -(G.submatrix inC inC : Matrix l l ℝ) := (neg_eq_iff_eq_neg.2 (flip_block hG inC inC)).symm
  rw [tA, tB, tC]
  simp only [Matrix.neg_mul, Matrix.mul_neg] at a1 a2 a3 a4 ⊢
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [← neg_inj, ← a1]; abel
  · rw [← neg_inj, ← a2]; abel
  · rw [← neg_inj, ← a3]; abel
  · rw [← sub_eq_zero, ← a4]; abel

/-- for a maximally mixed A the two ways from A through one party to the other give P - P², where P is G_AB G_ABᵀ -/
theorem mixed_products {G : Matrix ((m ⊕ n) ⊕ l) ((m ⊕ n) ⊕ l) ℝ} (hG : Gᵀ = -G) (pure : G * G = -1) (mixed : G.submatrix inA inA = (0 : Matrix m m ℝ))
    {P : Matrix m m ℝ} (hP : P = G.submatrix inA inB * (G.submatrix inA inB)ᵀ) :
    G.submatrix inA inC * (G.submatrix inB inC)ᵀ * (G.submatrix inA inC * (G.submatrix inB inC)ᵀ)ᵀ
      + G.submatrix inA inB * G.submatrix inB inC * (G.submatrix inA inB * G.submatrix inB inC)ᵀ = P - P * P := by
  obtain ⟨-, f2, -, f4⟩ := pure_blocks hG pure
  rw [mixed, Matrix.zero_mul, zero_add] at f4
  have w : (G.submatrix inB inB)ᵀ * G.submatrix inB inB = G.submatrix inB inB * (G.submatrix inB inB)ᵀ := by
    have tB : (G.submatrix inB inB)ᵀ = -(G.submatrix inB inB : Matrix n n ℝ) := (neg_eq_iff_eq_neg.2 (flip_block hG inB inB)).symm
    rw [tB, Matrix.neg_mul, Matrix.mul_neg]
  rw [w] at f2
  rw [← f4, hP]
  have : G.submatrix inA inB * (G.submatrix inB inB * (G.submatrix inB inB)ᵀ + G.submatrix inB inC * (G.submatrix inB inC)ᵀ) * (G.submatrix inA inB)ᵀ
    = G.submatrix inA inB * (1 - (G.submatrix inA inB)ᵀ * G.submatrix inA inB) * (G.submatrix inA inB)ᵀ := by rw [← f2]; congr 2; abel
  simp only [Matrix.mul_add, Matrix.add_mul, Matrix.mul_sub, Matrix.sub_mul, Matrix.mul_one] at this
  simp only [transpose_mul, Matrix.mul_assoc] at this ⊢
  exact this

/-- and 1 - X/2 is positive definite for X = P - P²: it is 7/8 + (1/2 - P)²/2 -/
theorem one_sub_half_posDef {P X : Matrix m m ℝ} (tP : Pᵀ = P) (hX : X = P - P * P) : (1 - (1 / 2 : ℝ) • X).PosDef := by
  have a := (smul_posDef (PosDef.one (n := m) (R := ℝ)) (show (0 : ℝ) < 7 / 8 by norm_num)).add_posSemidef
    (smul_posSemidef (gram_posSemidef ((1 / 2 : ℝ) • (1 : Matrix m m ℝ) - P)) (show (0 : ℝ) ≤ 1 / 2 by norm_num))
  convert a using 1
  rw [transpose_sub, transpose_smul, transpose_one, tP, hX]
  simp only [Matrix.sub_mul, Matrix.mul_sub, Matrix.smul_mul, Matrix.mul_smul, Matrix.one_mul, Matrix.mul_one]
  module

/-- the sum of the squares of the entries of M is the trace of M Mᵀ too -/
theorem squares_gram (M : Matrix a b ℝ) : squares M = trace (M * Mᵀ) := by rw [squares, trace_mul_comm]

/-- for one maximally mixed party the three sums of squares of GaussianSharp.lean add up to 2 tr (P - P²) -/
theorem mixed_squares {G : Matrix ((m ⊕ n) ⊕ l) ((m ⊕ n) ⊕ l) ℝ} (hG : Gᵀ = -G) (pure : G * G = -1) (mixed : G.submatrix inA inA = (0 : Matrix m m ℝ))
    {P : Matrix m m ℝ} (hP : P = G.submatrix inA inB * (G.submatrix inA inB)ᵀ) :
    squares (G.submatrix inA inC * G.submatrix inC inB) + squares (G.submatrix inC inB * G.submatrix inB inA) + squares (G.submatrix inC inA * G.submatrix inA inB)
      = 2 * trace (P - P * P) := by
  have x := congrArg trace (mixed_products hG pure mixed hP)
  obtain ⟨f1, -, -, -⟩ := pure_blocks hG pure
  rw [mixed, Matrix.transpose_zero, Matrix.zero_mul, zero_add, ← hP] at f1
  have y : trace (G.submatrix inC inA * G.submatrix inA inB * (G.submatrix inC inA * G.submatrix inA inB)ᵀ) = trace (P - P * P) := by
    have e : G.submatrix inC inA * G.submatrix inA inB * (G.submatrix inC inA * G.submatrix inA inB)ᵀ = (G.submatrix inA inC)ᵀ * (P * G.submatrix inA inC) := by
      rw [flip_block hG inA inC, hP, transpose_mul, transpose_neg, transpose_transpose]
      simp only [Matrix.neg_mul, Matrix.mul_neg, neg_neg, Matrix.mul_assoc]
    rw [e, trace_mul_comm, Matrix.mul_assoc, eq_sub_of_add_eq' f1, Matrix.mul_sub, Matrix.mul_one]
  rw [trace_add] at x
  rw [squares_back hG inC inB inA, squares_gram, squares_gram, squares_gram, y, flip_block hG inB inC, Matrix.mul_neg, transpose_neg, Matrix.neg_mul, Matrix.mul_neg, neg_neg, x]
  ring

-- Part D. One party maximally mixed.

/-- F with the signs of the cyclic order, in the order A, B, C -/
theorem sorted_cyc {G : Matrix ((m ⊕ n) ⊕ l) ((m ⊕ n) ⊕ l) ℝ} (hG : Gᵀ = -G) (t : ℝ) :
    (t • of fun i j => cyc (party i) (party j) * G i j).submatrix (Equiv.sumAssoc m n l).symm (Equiv.sumAssoc m n l).symm
      = fromBlocks 0 (fromCols (t • G.submatrix inA inB) (-(t • G.submatrix inA inC))) (fromCols (t • G.submatrix inA inB) (-(t • G.submatrix inA inC)))ᵀ
          (fromBlocks 0 (t • G.submatrix inB inC) (t • G.submatrix inB inC)ᵀ 0) := by
  have g : ∀ i j, G i j = -G j i := fun i j => congrFun (congrFun hG j) i
  have pA : ∀ i, party (Sum.inl (Sum.inl i) : (m ⊕ n) ⊕ l) = 0 := fun _ => rfl
  have pB : ∀ i, party (Sum.inl (Sum.inr i) : (m ⊕ n) ⊕ l) = 1 := fun _ => rfl
  have pC : ∀ i, party (Sum.inr i : (m ⊕ n) ⊕ l) = 2 := fun _ => rfl
  ext u v
  rcases u with i | i | i <;> rcases v with j | j | j <;> simp [pA, pB, pC, cyc, inA, inB, inC]
  · rw [g]; simp
  · rw [g]; simp
  · rw [g]; simp

/-- **One party maximally mixed.** G is the covariance of a pure state of A, B and C, with G_AA = 0. D is the part of G inside the parties, and F is the rest. Put P = G_AB G_ABᵀ and X = P - P².
Then det (1 + X/2) · det (DᵀD + ½FᵀF) is at most det (1 - X/2) times the product of det ½(1 + G_xxᵀ G_xx) for A, B and C. -/
theorem gaussian_real_mixed (G : Matrix ((m ⊕ n) ⊕ l) ((m ⊕ n) ⊕ l) ℝ) (hG : Gᵀ = -G) (pure : G * G = -1) (mixed : G.submatrix inA inA = (0 : Matrix m m ℝ))
    (D F : Matrix ((m ⊕ n) ⊕ l) ((m ⊕ n) ⊕ l) ℝ) (hD : ∀ i j, D i j = if party i = party j then G i j else 0) (hF : F = G - D)
    (P : Matrix m m ℝ) (hP : P = G.submatrix inA inB * (G.submatrix inA inB)ᵀ) (X : Matrix m m ℝ) (hX : X = P - P * P) :
    det (1 + (1 / 2 : ℝ) • X) * det (Dᵀ * D + (1 / 2 : ℝ) • (Fᵀ * F))
      ≤ det (1 - (1 / 2 : ℝ) • X)
        * (det ((1 / 2 : ℝ) • (1 + (G.submatrix inA inA)ᵀ * G.submatrix inA inA)) * det ((1 / 2 : ℝ) • (1 + (G.submatrix inB inB)ᵀ * G.submatrix inB inB))
          * det ((1 / 2 : ℝ) • (1 + (G.submatrix inC inC)ᵀ * G.submatrix inC inC))) := by
  obtain rfl : D = inside party G := by ext i j; exact hD i j
  subst hF
  change det (1 + (1 / 2 : ℝ) • X) * det (pairSum party G) ≤ _
  have x1 := mixed_products hG pure mixed hP
  rw [← hX] at x1
  obtain ⟨f1, f2, f3, -⟩ := pure_blocks hG pure
  rw [mixed] at f1 ⊢
  rw [Matrix.transpose_zero, Matrix.zero_mul, zero_add, ← hP] at f1
  -- M = 1 - H² with H = E/√2
  obtain ⟨t, ht⟩ : ∃ t : ℝ, t * t = 1 / 2 := ⟨√(1 / 2), Real.mul_self_sqrt (by norm_num)⟩
  obtain ⟨E, hE⟩ : ∃ E : Matrix ((m ⊕ n) ⊕ l) ((m ⊕ n) ⊕ l) ℝ, E = of fun i j => cyc (party i) (party j) * G i j := ⟨_, rfl⟩
  have eM : pairSum party G = 1 - (t • E) * (t • E) := by
    have tE : Eᵀ = E := by
      rw [hE]; ext i j
      have g : G j i = -G i j := congrFun (congrFun hG i) j
      simp only [transpose_apply, of_apply, g]
      generalize party i = x
      generalize party j = y
      fin_cases x <;> fin_cases y <;> simp [cyc]
    have o := pairSum_le_one (f := party) hG pure
    rw [← hE, tE] at o
    rw [Matrix.smul_mul, Matrix.mul_smul, smul_smul, ht, ← o, sub_sub_cancel]
  have sM : (pairSum party G).submatrix (Equiv.sumAssoc m n l).symm (Equiv.sumAssoc m n l).symm
      = 1 - (t • E).submatrix (Equiv.sumAssoc m n l).symm (Equiv.sumAssoc m n l).symm * (t • E).submatrix (Equiv.sumAssoc m n l).symm (Equiv.sumAssoc m n l).symm := by
    rw [eM, submatrix_mul_equiv, ← submatrix_one_equiv (Equiv.sumAssoc m n l).symm]; rfl
  have sE := sorted_cyc hG t
  rw [← hE] at sE
  have core := mixed_core sE (by rw [← sM]; exact posDef_block (pairSum_posDef hG pure) (Equiv.injective _)) (by
    simp only [transpose_neg, transpose_smul, Matrix.neg_mul, Matrix.mul_neg, smul_neg, neg_neg, Matrix.smul_mul, Matrix.mul_smul, smul_smul, ht]
    rw [← smul_add, ← hP, f1])
  rw [← sM, det_submatrix_equiv_self] at core
  simp only [transpose_neg, transpose_smul, transpose_mul, transpose_transpose, Matrix.neg_mul, Matrix.mul_neg, smul_neg, neg_neg, Matrix.smul_mul, Matrix.mul_smul, smul_smul, ht] at core
  simp only [transpose_mul, transpose_transpose] at x1
  generalize G.submatrix inA inB = K₁ at *
  generalize G.submatrix inA inC = K₂ at *
  generalize G.submatrix inB inC = L at *
  generalize G.submatrix inB inB = W at *
  generalize G.submatrix inC inC = T at *
  -- the determinants of the two steps in terms of P and X
  rw [← smul_add, x1, ← hP, eq_sub_of_add_eq' f1,
    show (1 : Matrix m m ℝ) - (1 / 2 : ℝ) • (1 - P) = (1 / 2 : ℝ) • (1 + P) by module,
    show (1 / 2 : ℝ) • (1 : Matrix m m ℝ) - (1 / 2 * (1 / 2) : ℝ) • X = (1 / 2 : ℝ) • (1 - (1 / 2 : ℝ) • X) by module,
    show (1 : Matrix n n ℝ) - (1 / 2 : ℝ) • (K₁ᵀ * K₁) - (1 / 2 : ℝ) • (L * Lᵀ) = (1 / 2 : ℝ) • (1 + Wᵀ * W) by rw [← f2]; module,
    show (1 : Matrix l l ℝ) - (1 / 2 : ℝ) • (K₂ᵀ * K₂) - (1 / 2 : ℝ) • (Lᵀ * L) = (1 / 2 : ℝ) • (1 + Tᵀ * T) by rw [← f3]; module] at core
  -- (1 - P/2) · ½(1 + P) = ½(1 + X/2), and the powers of ½ cancel
  have uv : det (1 - (1 / 2 : ℝ) • P) * det ((1 / 2 : ℝ) • (1 + P)) = (1 / 2 : ℝ) ^ Fintype.card m * det (1 + (1 / 2 : ℝ) • X) := by
    rw [← det_mul, ← det_smul, hX]
    congr 1
    simp only [Matrix.sub_mul, Matrix.mul_smul, Matrix.mul_add, Matrix.mul_one, Matrix.one_mul, Matrix.smul_mul]
    module
  rw [uv, det_smul (1 - (1 / 2 : ℝ) • X)] at core
  rw [Matrix.mul_zero, add_zero]
  have hp : 0 < (1 / 2 : ℝ) ^ Fintype.card m := by positivity
  refine le_of_mul_le_mul_left ?_ hp
  calc _ = det (pairSum party G) * ((1 / 2 : ℝ) ^ Fintype.card m * det (1 + (1 / 2 : ℝ) • X)) := by ring
    _ ≤ _ := core
    _ = _ := by ring

/-- **The exponent for one maximally mixed party.** The product of det ½(1 + G_xxᵀ G_xx) for A, B and C is at least
det (DᵀD + ½FᵀF) times e to the power tr (P - P²), with P = G_AB G_ABᵀ. -/
theorem gaussian_real_mixed_exp (G : Matrix ((m ⊕ n) ⊕ l) ((m ⊕ n) ⊕ l) ℝ) (hG : Gᵀ = -G) (pure : G * G = -1) (mixed : G.submatrix inA inA = (0 : Matrix m m ℝ))
    (D F : Matrix ((m ⊕ n) ⊕ l) ((m ⊕ n) ⊕ l) ℝ) (hD : ∀ i j, D i j = if party i = party j then G i j else 0) (hF : F = G - D)
    (P : Matrix m m ℝ) (hP : P = G.submatrix inA inB * (G.submatrix inA inB)ᵀ) :
    Real.exp (trace (P - P * P)) * det (Dᵀ * D + (1 / 2 : ℝ) • (Fᵀ * F))
      ≤ det ((1 / 2 : ℝ) • (1 + (G.submatrix inA inA)ᵀ * G.submatrix inA inA)) * det ((1 / 2 : ℝ) • (1 + (G.submatrix inB inB)ᵀ * G.submatrix inB inB))
          * det ((1 / 2 : ℝ) • (1 + (G.submatrix inC inC)ᵀ * G.submatrix inC inC)) := by
  have a := gaussian_real_mixed G hG pure mixed D F hD hF P hP _ rfl
  have pos := (gaussian_real_equal G hG pure D F hD hF).1
  have tP : Pᵀ = P := by rw [hP, transpose_mul, transpose_transpose]
  have p0 : (P - P * P).PosSemidef := by rw [← mixed_products hG pure mixed hP]; exact (gram_posSemidef _).add (gram_posSemidef _)
  have p1 := one_sub_half_posDef tP rfl
  have e := det_one_sub_mul_exp_le (smul_posSemidef p0 (show (0 : ℝ) ≤ 1 / 2 by norm_num)) p1.posSemidef
  rw [trace_smul, smul_eq_mul, show 2 * (1 / 2 * trace (P - P * P)) = trace (P - P * P) by ring] at e
  refine le_of_mul_le_mul_left ?_ p1.det_pos
  calc _ = det (1 - (1 / 2 : ℝ) • (P - P * P)) * Real.exp (trace (P - P * P)) * det (Dᵀ * D + (1 / 2 : ℝ) • (Fᵀ * F)) := by ring
    _ ≤ det (1 + (1 / 2 : ℝ) • (P - P * P)) * det (Dᵀ * D + (1 / 2 : ℝ) • (Fᵀ * F)) := mul_le_mul_of_nonneg_right e pos.le
    _ ≤ _ := a

/-- **The same with the sums of squares.** For one maximally mixed party 2 can take the place of 4 in `gaussian_real`. -/
theorem gaussian_real_mixed_sharp (G : Matrix ((m ⊕ n) ⊕ l) ((m ⊕ n) ⊕ l) ℝ) (hG : Gᵀ = -G) (pure : G * G = -1) (mixed : G.submatrix inA inA = (0 : Matrix m m ℝ))
    (D F : Matrix ((m ⊕ n) ⊕ l) ((m ⊕ n) ⊕ l) ℝ) (hD : ∀ i j, D i j = if party i = party j then G i j else 0) (hF : F = G - D) :
    Real.exp ((squares (G.submatrix inA inC * G.submatrix inC inB) + squares (G.submatrix inC inB * G.submatrix inB inA)
          + squares (G.submatrix inC inA * G.submatrix inA inB)) / 2) * det (Dᵀ * D + (1 / 2 : ℝ) • (Fᵀ * F))
      ≤ det ((1 / 2 : ℝ) • (1 + (G.submatrix inA inA)ᵀ * G.submatrix inA inA)) * det ((1 / 2 : ℝ) • (1 + (G.submatrix inB inB)ᵀ * G.submatrix inB inB))
          * det ((1 / 2 : ℝ) • (1 + (G.submatrix inC inC)ᵀ * G.submatrix inC inC)) := by
  rw [mixed_squares hG pure mixed rfl]
  convert gaussian_real_mixed_exp G hG pure mixed D F hD hF _ rfl using 3
  ring

-- Part E. The same with |N| copies, for the matrix H of GaussianCloud.lean.

/-- **One party maximally mixed, with copies.** The matrices γ x are anticommuting involutions of size |N|, one for each party.
H has the entries ½ (γ x - γ y) a b · G i j, where x and y are the parties of i and j.
For G_AA = 0, P = G_AB G_ABᵀ and X = P - P² the number det (1 + X/2)^|N| · det (1 - H²) is at most det (1 - X/2)^|N| times the product over the parties. -/
theorem gaussian_mixed (G : Matrix ((m ⊕ n) ⊕ l) ((m ⊕ n) ⊕ l) ℝ) (hG : Gᵀ = -G) (pure : G * G = -1) (mixed : G.submatrix inA inA = (0 : Matrix m m ℝ))
    (γ : Fin 3 → Matrix N N ℝ) (hγ : Anticommuting γ)
    (H : Matrix (N × ((m ⊕ n) ⊕ l)) (N × ((m ⊕ n) ⊕ l)) ℝ) (hH : ∀ a i b j, H (a, i) (b, j) = 1 / 2 * (γ (party i) - γ (party j)) a b * G i j)
    (P : Matrix m m ℝ) (hP : P = G.submatrix inA inB * (G.submatrix inA inB)ᵀ) (X : Matrix m m ℝ) (hX : X = P - P * P) :
    det (1 + (1 / 2 : ℝ) • X) ^ Fintype.card N * det (1 - H * H)
      ≤ det (1 - (1 / 2 : ℝ) • X) ^ Fintype.card N
        * (det ((1 / 2 : ℝ) • (1 + (G.submatrix inA inA)ᵀ * G.submatrix inA inA)) * det ((1 / 2 : ℝ) • (1 + (G.submatrix inB inB)ᵀ * G.submatrix inB inB))
          * det ((1 / 2 : ℝ) • (1 + (G.submatrix inC inC)ᵀ * G.submatrix inC inC))) ^ Fintype.card N := by
  rw [gaussian_copies G hG pure party _ _ (fun _ _ => rfl) rfl γ hγ H hH, ← mul_pow, ← mul_pow]
  refine pow_le_pow_left₀ (mul_nonneg (det_nonneg_of_psd ?_) (pairSum_posDef (f := party) hG pure).det_pos.le)
    (gaussian_real_mixed G hG pure mixed _ _ (fun _ _ => rfl) rfl P hP X hX) _
  have p0 : X.PosSemidef := by rw [hX, ← mixed_products hG pure mixed hP]; exact (gram_posSemidef _).add (gram_posSemidef _)
  exact PosSemidef.one.add (smul_posSemidef p0 (by norm_num))

/-- **And its exponent:** the product over the parties, to the power |N|, is at least det (1 - H²) times e to the power |N| tr (P - P²), with P = G_AB G_ABᵀ -/
theorem gaussian_mixed_exp (G : Matrix ((m ⊕ n) ⊕ l) ((m ⊕ n) ⊕ l) ℝ) (hG : Gᵀ = -G) (pure : G * G = -1) (mixed : G.submatrix inA inA = (0 : Matrix m m ℝ))
    (γ : Fin 3 → Matrix N N ℝ) (hγ : Anticommuting γ)
    (H : Matrix (N × ((m ⊕ n) ⊕ l)) (N × ((m ⊕ n) ⊕ l)) ℝ) (hH : ∀ a i b j, H (a, i) (b, j) = 1 / 2 * (γ (party i) - γ (party j)) a b * G i j)
    (P : Matrix m m ℝ) (hP : P = G.submatrix inA inB * (G.submatrix inA inB)ᵀ) :
    Real.exp (Fintype.card N * trace (P - P * P)) * det (1 - H * H)
      ≤ (det ((1 / 2 : ℝ) • (1 + (G.submatrix inA inA)ᵀ * G.submatrix inA inA)) * det ((1 / 2 : ℝ) • (1 + (G.submatrix inB inB)ᵀ * G.submatrix inB inB))
          * det ((1 / 2 : ℝ) • (1 + (G.submatrix inC inC)ᵀ * G.submatrix inC inC))) ^ Fintype.card N := by
  rw [gaussian_copies G hG pure party _ _ (fun _ _ => rfl) rfl γ hγ H hH, Real.exp_nat_mul, ← mul_pow]
  exact pow_le_pow_left₀ (mul_pos (Real.exp_pos _) (pairSum_posDef (f := party) hG pure).det_pos).le
    (gaussian_real_mixed_exp G hG pure mixed _ _ (fun _ _ => rfl) rfl P hP) _

end Obelisk

#print axioms Obelisk.gaussian_real_mixed
#print axioms Obelisk.gaussian_real_mixed_exp
#print axioms Obelisk.gaussian_real_mixed_sharp
#print axioms Obelisk.gaussian_mixed
#print axioms Obelisk.gaussian_mixed_exp
