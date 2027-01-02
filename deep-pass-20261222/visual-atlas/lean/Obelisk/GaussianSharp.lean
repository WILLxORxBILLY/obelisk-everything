/-
  A sharp lower bound for GM₂ of fermionic Gaussian states, as a statement about real matrices. It adds to Theorem 2 of GAUSSIAN.md. Agent-written. Lean 4.15.0 with Mathlib v4.15.0.
  G is the covariance of a pure state of A, B and C. G_AB is its block between A and B. |M|² is the sum of the squares of the entries of M.
  Proved here: in the inequality of Theorem 2 the right side over the left side is at least e to the power (|G_AC G_CB|² + |G_CB G_BA|² + |G_CA G_AB|²)/8.
  Proved here too: no smaller number can take the place of 8, not even if A and B have one mode each and C has two.
  Not in this file: Theorem 1, which turns the two sides into Z and the purities. With it the bound says 16 GM₂ ≥ |G_AB G_BC|² + |G_BC G_CA|² + |G_CA G_AB|².
  The proof keeps what the proof of Theorem 2 throws away. Γ is the covariance of A and B.
  Fischer's inequality keeps a quarter of the squares of the entries of (ΓᵀΓ)_AB, because 1 + ΓᵀΓ is at most 2.
  The two local bounds keep the trace of Lᵀ(1 - ΓᵀΓ)L, where L is the part of (1 - Γ)⁻¹ between A and B. This is at least a quarter of the same trace for Γ itself.
-/
import Mathlib
import Obelisk.GaussianLow

set_option linter.unusedSectionVars false

open Matrix

namespace Obelisk

variable {m n k l : Type*} [Fintype m] [Fintype n] [Fintype k] [Fintype l] [DecidableEq m] [DecidableEq n] [DecidableEq k] [DecidableEq l]

-- Part A. Fischer's inequality with a remainder.

/-- if J is positive definite and at most 2, then its inverse is at least 1/2 -/
theorem inv_ge_half {J : Matrix k k ℝ} (hJ : J.PosDef) (h : ((2 : ℝ) • (1 : Matrix k k ℝ) - J).PosSemidef) :
    (J⁻¹ - (1 / 2 : ℝ) • (1 : Matrix k k ℝ)).PosSemidef := by
  have u : IsUnit J.det := isUnit_iff_ne_zero.2 hJ.det_pos.ne'
  have l : J⁻¹ * J = 1 := nonsing_inv_mul _ u
  have r : J * J⁻¹ = 1 := mul_nonsing_inv _ u
  have t : Jᵀ = J := by have := hJ.1; rwa [IsHermitian, conjTranspose_eq_transpose_of_trivial] at this
  have e : J⁻¹ - (1 / 2 : ℝ) • (1 : Matrix k k ℝ) = (1 - (1 / 2 : ℝ) • J) * J⁻¹ * (1 - (1 / 2 : ℝ) • J)ᵀ + (1 / 4 : ℝ) • ((2 : ℝ) • (1 : Matrix k k ℝ) - J) := by
    rw [transpose_sub, transpose_smul, transpose_one, t]
    simp only [Matrix.sub_mul, Matrix.mul_sub, Matrix.smul_mul, Matrix.mul_smul, Matrix.one_mul, Matrix.mul_one, l, r]
    module
  rw [e]
  exact (sandwich hJ.inv.posSemidef _).add (smul_posSemidef h (by norm_num))

/-- **Fischer's inequality with a remainder**, for P between 0 and 1: the squares of the entries of the block off the diagonal are kept -/
theorem fischer_remainder {P : Matrix (m ⊕ n) (m ⊕ n) ℝ} (hP : P.PosSemidef) (h1 : (1 - P).PosSemidef) :
    det (1 + P) * Real.exp (trace (P.toBlocks₁₂ᵀ * P.toBlocks₁₂) / 4) ≤ det (1 + P.toBlocks₁₁) * det (1 + P.toBlocks₂₂) := by
  have p1 : P.toBlocks₁₁.PosSemidef := hP.submatrix Sum.inl
  have p2 : P.toBlocks₂₂.PosSemidef := hP.submatrix Sum.inr
  have d1 : (1 + P.toBlocks₁₁).PosDef := PosDef.one.add_posSemidef p1
  have d2 : (1 + P.toBlocks₂₂).PosDef := PosDef.one.add_posSemidef p2
  have q1 : (1 - P.toBlocks₁₁).PosSemidef := by
    have := h1.submatrix Sum.inl
    have e : (1 - P).submatrix Sum.inl Sum.inl = 1 - P.toBlocks₁₁ := by ext i j; simp [toBlocks₁₁, one_apply]
    rwa [e] at this
  have q2 : (1 - P.toBlocks₂₂).PosSemidef := by
    have := h1.submatrix Sum.inr
    have e : (1 - P).submatrix Sum.inr Sum.inr = 1 - P.toBlocks₂₂ := by ext i j; simp [toBlocks₂₂, one_apply]
    rwa [e] at this
  have t : P.toBlocks₂₁ = P.toBlocks₁₂ᵀ := by
    ext i j; exact (hP.1.apply (Sum.inr i) (Sum.inl j)).symm
  have e : 1 + P = fromBlocks (1 + P.toBlocks₁₁) P.toBlocks₁₂ P.toBlocks₁₂ᵀ (1 + P.toBlocks₂₂) := by
    conv_lhs => rw [← fromBlocks_toBlocks P, ← fromBlocks_one, fromBlocks_add]
    rw [t, zero_add, zero_add]
  letI := d1.isUnit.invertible
  have s : (1 + P.toBlocks₂₂ - P.toBlocks₁₂ᵀ * (1 + P.toBlocks₁₁)⁻¹ * P.toBlocks₁₂).PosSemidef := by
    have := PosSemidef.fromBlocks₁₁ P.toBlocks₁₂ (1 + P.toBlocks₂₂) d1
    rw [conjTranspose_eq_transpose_of_trivial, ← e] at this
    exact this.1 (PosSemidef.one.add hP)
  have pD : (P.toBlocks₁₂ᵀ * (1 + P.toBlocks₁₁)⁻¹ * P.toBlocks₁₂).PosSemidef := by
    have := sandwich d1.inv.posSemidef P.toBlocks₁₂ᵀ; rwa [transpose_transpose] at this
  -- the trace of the Schur term is at least half the sum of the squares
  have tr : trace (P.toBlocks₁₂ᵀ * P.toBlocks₁₂) / 2 ≤ trace (P.toBlocks₁₂ᵀ * (1 + P.toBlocks₁₁)⁻¹ * P.toBlocks₁₂) := by
    have a := sandwich (inv_ge_half d1 (by convert q1 using 1; module)) P.toBlocks₁₂ᵀ
    have b := trace_nonneg_of_psd a
    rw [transpose_transpose, Matrix.mul_sub, Matrix.sub_mul, trace_sub, Matrix.mul_smul, Matrix.smul_mul, trace_smul, Matrix.mul_one, smul_eq_mul] at b
    linarith
  rw [e, det_fromBlocks₁₁, invOf_eq_nonsing_inv]
  generalize P.toBlocks₁₂ᵀ * (1 + P.toBlocks₁₁)⁻¹ * P.toBlocks₁₂ = D at *
  -- half of everything is at most 1, so the lemma for S ≤ 1 applies
  have k := det_sub_le (S := (1 / 2 : ℝ) • (1 + P.toBlocks₂₂)) (Δ := (1 / 2 : ℝ) • D) (smul_posDef d2 (by norm_num))
    (by convert smul_posSemidef q2 (r := 1 / 2) (by norm_num) using 1; module) (smul_posSemidef pD (by norm_num))
    (by rw [← smul_sub]; exact smul_posSemidef s (by norm_num))
  rw [← smul_sub, det_smul, det_smul, trace_smul, smul_eq_mul, mul_assoc] at k
  have k' := le_of_mul_le_mul_left k (by positivity)
  rw [mul_assoc]
  apply mul_le_mul_of_nonneg_left _ d1.det_pos.le
  refine le_trans (mul_le_mul_of_nonneg_left ?_ (det_nonneg_of_psd s)) k'
  exact Real.exp_le_exp.2 (by linarith)

-- Part B. From (1 - Γ)⁻¹ to Γ.

/-- with N = (1 - Γ)⁻¹ and D = 1 - ΓᵀΓ: N Nᵀ = ½ + ½ N D Nᵀ -/
theorem resolvent_gram {Γ : Matrix k k ℝ} (hΓ : Γᵀ = -Γ) :
    (1 - Γ)⁻¹ * ((1 - Γ)⁻¹)ᵀ = (1 / 2 : ℝ) • (1 : Matrix k k ℝ) + (1 / 2 : ℝ) • ((1 - Γ)⁻¹ * (1 - Γᵀ * Γ) * ((1 - Γ)⁻¹)ᵀ) := by
  have u := (isUnit_iff_isUnit_det _).1 (isUnit_one_sub hΓ)
  have l : (1 - Γ)⁻¹ * (1 - Γ) = 1 := nonsing_inv_mul _ u
  have y : (1 - Γ) * (1 - Γ)ᵀ = (2 : ℝ) • (1 : Matrix k k ℝ) - (1 - Γᵀ * Γ) := by
    rw [transpose_sub, transpose_one, hΓ, two_smul]; noncomm_ring
  have a : (1 - Γ)⁻¹ * ((1 - Γ) * (1 - Γ)ᵀ) * ((1 - Γ)⁻¹)ᵀ = 1 := by
    calc _ = ((1 - Γ)⁻¹ * (1 - Γ)) * ((1 - Γ)⁻¹ * (1 - Γ))ᵀ := by rw [transpose_mul]; simp only [Matrix.mul_assoc]
      _ = 1 := by rw [l, transpose_one, Matrix.mul_one]
  rw [y, Matrix.mul_sub, Matrix.sub_mul, Matrix.mul_smul, Matrix.smul_mul, Matrix.mul_one] at a
  generalize (1 - Γ)⁻¹ * ((1 - Γ)⁻¹)ᵀ = X at *
  generalize (1 - Γ)⁻¹ * (1 - Γᵀ * Γ) * ((1 - Γ)⁻¹)ᵀ = Y at *
  rw [← a]; module

/-- and Nᵀ D N = ½ D + ½ (D N)ᵀ(D N) -/
theorem resolvent_weight {Γ : Matrix k k ℝ} (hΓ : Γᵀ = -Γ) :
    ((1 - Γ)⁻¹)ᵀ * (1 - Γᵀ * Γ) * (1 - Γ)⁻¹ = (1 / 2 : ℝ) • (1 - Γᵀ * Γ) + (1 / 2 : ℝ) • (((1 - Γᵀ * Γ) * (1 - Γ)⁻¹)ᵀ * ((1 - Γᵀ * Γ) * (1 - Γ)⁻¹)) := by
  have u := (isUnit_iff_isUnit_det _).1 (isUnit_one_sub hΓ)
  have r : (1 - Γ) * (1 - Γ)⁻¹ = 1 := mul_nonsing_inv _ u
  have tD : (1 - Γᵀ * Γ)ᵀ = 1 - Γᵀ * Γ := by rw [transpose_sub, transpose_one, transpose_mul, transpose_transpose]
  have y : (1 - Γ)ᵀ * (1 - Γᵀ * Γ) * (1 - Γ) = (2 : ℝ) • (1 - Γᵀ * Γ) - (1 - Γᵀ * Γ) * (1 - Γᵀ * Γ) := by
    rw [transpose_sub, transpose_one, hΓ, two_smul]; noncomm_ring
  have a : ((1 - Γ)⁻¹)ᵀ * ((1 - Γ)ᵀ * (1 - Γᵀ * Γ) * (1 - Γ)) * (1 - Γ)⁻¹ = 1 - Γᵀ * Γ := by
    calc _ = ((1 - Γ) * (1 - Γ)⁻¹)ᵀ * (1 - Γᵀ * Γ) * ((1 - Γ) * (1 - Γ)⁻¹) := by rw [transpose_mul]; simp only [Matrix.mul_assoc]
      _ = _ := by rw [r, transpose_one, Matrix.mul_one, Matrix.one_mul]
  rw [y, Matrix.mul_sub, Matrix.sub_mul, Matrix.mul_smul, Matrix.smul_mul] at a
  have b : ((1 - Γᵀ * Γ) * (1 - Γ)⁻¹)ᵀ * ((1 - Γᵀ * Γ) * (1 - Γ)⁻¹) = ((1 - Γ)⁻¹)ᵀ * ((1 - Γᵀ * Γ) * (1 - Γᵀ * Γ)) * (1 - Γ)⁻¹ := by
    rw [transpose_mul, tD]; simp only [Matrix.mul_assoc]
  rw [b]
  generalize ((1 - Γ)⁻¹)ᵀ * (1 - Γᵀ * Γ) * (1 - Γ)⁻¹ = X at *
  generalize ((1 - Γ)⁻¹)ᵀ * ((1 - Γᵀ * Γ) * (1 - Γᵀ * Γ)) * (1 - Γ)⁻¹ = Y at *
  rw [← a]; module

/-- the mirror matrix is symmetric -/
theorem mirror_transpose : (mirror m n)ᵀ = mirror m n := by
  rw [mirror, fromBlocks_transpose]; simp

/-- the trace that the local bounds keep is at least a quarter of the same trace for Γ itself -/
theorem between_trace {Γ : Matrix (m ⊕ n) (m ⊕ n) ℝ} (hΓ : Γᵀ = -Γ) (hc : (1 - Γᵀ * Γ).PosSemidef) :
    trace ((between Γ)ᵀ * (1 - Γᵀ * Γ) * between Γ) / 4 ≤ trace ((between (1 - Γ)⁻¹)ᵀ * (1 - Γᵀ * Γ) * between (1 - Γ)⁻¹) := by
  have u := (isUnit_iff_isUnit_det _).1 (isUnit_one_sub hΓ)
  have b := between_inv (mul_nonsing_inv _ u)
  have l : (1 - Γ)⁻¹ * (1 - Γ) = 1 := nonsing_inv_mul _ u
  have b' : between (1 - Γ)⁻¹ = (1 - Γ)⁻¹ * between Γ * (mirror m n * (1 - Γ)⁻¹ * mirror m n) := by
    rw [Matrix.mul_assoc, ← b, ← Matrix.mul_assoc, l, Matrix.one_mul]
  have g := resolvent_gram hΓ
  have w := resolvent_weight hΓ
  have f := mirror_sq (m := m) (n := n)
  have tm := mirror_transpose (m := m) (n := n)
  have p1 := sandwich hc (1 - Γ)⁻¹
  have p2 := gram_posSemidef ((1 - Γᵀ * Γ) * (1 - Γ)⁻¹)ᵀ
  rw [transpose_transpose] at p2
  rw [b']
  generalize (1 - Γ)⁻¹ = N at *
  generalize 1 - Γᵀ * Γ = D at *
  generalize between Γ = B at *
  generalize mirror m n = s at *
  -- Q is Bᵀ(Nᵀ D N)B, and R Rᵀ is the mirror image of N Nᵀ
  have e1 : trace ((N * B * (s * N * s))ᵀ * D * (N * B * (s * N * s))) = trace ((Bᵀ * (Nᵀ * D * N) * B) * (s * (N * Nᵀ) * s)) := by
    have a1 : (N * B * (s * N * s))ᵀ * D * (N * B * (s * N * s)) = (s * N * s)ᵀ * ((Bᵀ * (Nᵀ * D * N) * B) * (s * N * s)) := by
      rw [transpose_mul (N * B), transpose_mul N B]; simp only [Matrix.mul_assoc]
    have a2 : (s * N * s) * (s * N * s)ᵀ = s * (N * Nᵀ) * s := by
      calc _ = s * N * (s * s) * Nᵀ * s := by rw [transpose_mul, transpose_mul, tm]; simp only [Matrix.mul_assoc]
        _ = _ := by rw [f, Matrix.mul_one]; simp only [Matrix.mul_assoc]
    rw [a1, trace_mul_comm, Matrix.mul_assoc, a2]
  have pQ : (Bᵀ * (Nᵀ * D * N) * B).PosSemidef := by
    have a := sandwich (sandwich hc Nᵀ) Bᵀ
    rwa [transpose_transpose, transpose_transpose] at a
  have h1 : trace (Bᵀ * (Nᵀ * D * N) * B) / 2 ≤ trace ((Bᵀ * (Nᵀ * D * N) * B) * (s * (N * Nᵀ) * s)) := by
    have a := trace_mul_nonneg pQ (sandwich p1 s)
    rw [tm] at a
    have c : s * (N * Nᵀ) * s = (1 / 2 : ℝ) • 1 + (1 / 2 : ℝ) • (s * (N * D * Nᵀ) * s) := by
      rw [g, Matrix.mul_add, Matrix.add_mul, Matrix.mul_smul, Matrix.smul_mul, Matrix.mul_one, f, Matrix.mul_smul, Matrix.smul_mul]
    rw [c, Matrix.mul_add, trace_add, Matrix.mul_smul, Matrix.mul_smul, trace_smul, trace_smul, Matrix.mul_one, smul_eq_mul, smul_eq_mul]
    linarith
  have h2 : trace (Bᵀ * D * B) / 2 ≤ trace (Bᵀ * (Nᵀ * D * N) * B) := by
    have a := trace_nonneg_of_psd (sandwich p2 Bᵀ)
    rw [transpose_transpose] at a
    rw [w, Matrix.mul_add, Matrix.add_mul, trace_add, Matrix.mul_smul, Matrix.smul_mul, Matrix.mul_smul, Matrix.smul_mul, trace_smul, trace_smul,
      smul_eq_mul, smul_eq_mul]
    linarith
  rw [e1]
  linarith

-- Part C. The bound for A and B.

/-- the strong form of Theorem 2 with the remainder of the local bounds: q² · det J_A · det J_B · e^tr ≤ (det (1 - Γ_A) · det (1 - Γ_B))² -/
theorem gaussian_sign_full {Γ : Matrix (m ⊕ n) (m ⊕ n) ℝ} (hΓ : Γᵀ = -Γ) (hc : (1 - Γᵀ * Γ).PosSemidef)
    {O : Matrix (m ⊕ n) (m ⊕ n) ℝ} (hO : O = (1 + Γ) * (1 - Γ)⁻¹) :
    det ((1 / 2 : ℝ) • (1 + O.toBlocks₁₁ * O.toBlocks₁₁ᵀ)) ^ 2 * (det (1 + (Γᵀ * Γ).toBlocks₁₁) * det (1 + (Γᵀ * Γ).toBlocks₂₂))
        * Real.exp (trace ((between (1 - Γ)⁻¹)ᵀ * (1 - Γᵀ * Γ) * between (1 - Γ)⁻¹))
      ≤ (det (1 - Γ.toBlocks₁₁) * det (1 - Γ.toBlocks₂₂)) ^ 2 := by
  have a := subspace_remainder hΓ hc partyA_orthonormal hO rfl
  have b := subspace_remainder hΓ hc partyB_orthonormal hO rfl
  have s := trace_parts ((between (1 - Γ)⁻¹)ᵀ * (1 - Γᵀ * Γ) * between (1 - Γ)⁻¹)
  rw [move_in, move_in] at s
  rw [← between_partyA, partyA_block, partyA_block, partyA_block, factor_comm] at a
  rw [← between_partyB, partyB_block, partyB_block, partyB_block, factor_eq (by rw [hO]; exact cayley_orthogonal hΓ)] at b
  have jB : 0 ≤ det (1 + (Γᵀ * Γ).toBlocks₂₂) := by
    have := (block_posDef Γ (partyB m n)).det_pos.le; rwa [partyB_block] at this
  have q : 0 ≤ det ((1 / 2 : ℝ) • (1 + O.toBlocks₁₁ * O.toBlocks₁₁ᵀ)) := by
    rw [← factor_comm]; exact (factor_posDef _).det_pos.le
  rw [← s, Real.exp_add]
  generalize det ((1 / 2 : ℝ) • (1 + O.toBlocks₁₁ * O.toBlocks₁₁ᵀ)) = q' at *
  calc _ = (q' * det (1 + (Γᵀ * Γ).toBlocks₁₁) * Real.exp _) * (q' * det (1 + (Γᵀ * Γ).toBlocks₂₂) * Real.exp _) := by ring
    _ ≤ det (1 - Γ.toBlocks₁₁) ^ 2 * det (1 - Γ.toBlocks₂₂) ^ 2 := mul_le_mul a b (by positivity) (sq_nonneg _)
    _ = _ := by ring

/-- **The sharp bound for A and B.** In Theorem 2 the right side over the left side is at least e to the power (|(ΓᵀΓ)_AB|² + tr Bᵀ(1 - ΓᵀΓ)B)/8, with B the part of Γ between A and B. -/
theorem gaussian_sharp (Γ : Matrix (m ⊕ n) (m ⊕ n) ℝ) (hΓ : Γᵀ = -Γ) (hc : (1 - Γᵀ * Γ).PosSemidef)
    (O : Matrix (m ⊕ n) (m ⊕ n) ℝ) (hO : O = (1 + Γ) * (1 - Γ)⁻¹) :
    det (1 - Γ) * det ((1 / 2 : ℝ) • (1 + O.toBlocks₁₁ * O.toBlocks₁₁ᵀ))
        * Real.exp ((trace (((Γᵀ * Γ).toBlocks₁₂)ᵀ * (Γᵀ * Γ).toBlocks₁₂) + trace ((between Γ)ᵀ * (1 - Γᵀ * Γ) * between Γ)) / 8)
      ≤ det (1 - Γ.toBlocks₁₁) * det (1 - Γ.toBlocks₂₂) := by
  have s := gaussian_sign_full hΓ hc hO
  have f := fischer_remainder (P := Γᵀ * Γ) (by have := gram_posSemidef Γᵀ; rwa [transpose_transpose] at this) hc
  rw [one_add_gram hΓ, det_mul, det_transpose] at f
  have b := between_trace hΓ hc
  have t := hΓ
  rw [← fromBlocks_toBlocks Γ, fromBlocks_transpose, fromBlocks_neg, fromBlocks_inj] at t
  have pA := det_one_sub_pos t.1
  have pB := det_one_sub_pos t.2.2.2
  refine abs_le_of_sq_le_sq' ?_ (mul_pos pA pB).le |>.2
  generalize trace (((Γᵀ * Γ).toBlocks₁₂)ᵀ * (Γᵀ * Γ).toBlocks₁₂) = x at *
  generalize trace ((between Γ)ᵀ * (1 - Γᵀ * Γ) * between Γ) = y at *
  generalize trace ((between (1 - Γ)⁻¹)ᵀ * (1 - Γᵀ * Γ) * between (1 - Γ)⁻¹) = z at *
  have ex : Real.exp ((x + y) / 8) ^ 2 = Real.exp (x / 4) * Real.exp (y / 4) := by
    rw [← Real.exp_nat_mul, ← Real.exp_add]; congr 1; push_cast; ring
  have ey : Real.exp (y / 4) ≤ Real.exp z := Real.exp_le_exp.2 b
  generalize det ((1 / 2 : ℝ) • (1 + O.toBlocks₁₁ * O.toBlocks₁₁ᵀ)) = q at *
  have jA : 0 ≤ det (1 + (Γᵀ * Γ).toBlocks₁₁) := by
    have := (block_posDef Γ (partyA m n)).det_pos.le; rwa [partyA_block] at this
  have jB : 0 ≤ det (1 + (Γᵀ * Γ).toBlocks₂₂) := by
    have := (block_posDef Γ (partyB m n)).det_pos.le; rwa [partyB_block] at this
  calc _ = q ^ 2 * (det (1 - Γ) * det (1 - Γ) * Real.exp (x / 4)) * Real.exp (y / 4) := by rw [mul_pow, mul_pow, ex]; ring
    _ ≤ q ^ 2 * (det (1 + (Γᵀ * Γ).toBlocks₁₁) * det (1 + (Γᵀ * Γ).toBlocks₂₂)) * Real.exp z := by gcongr
    _ ≤ _ := s

-- Part D. The bound for the whole state.

/-- the sum of the squares of the entries of M -/
def squares (M : Matrix k l ℝ) : ℝ := trace (Mᵀ * M)

/-- so it is, entry by entry -/
theorem squares_eq (M : Matrix k l ℝ) : squares M = ∑ j, ∑ i, M i j ^ 2 := by
  simp [squares, trace, Matrix.mul_apply, sq]

/-- the place of an operator of A among the operators of A, B and C -/
def inA (i : m) : (m ⊕ n) ⊕ l := Sum.inl (Sum.inl i)

/-- the place of an operator of B -/
def inB (i : n) : (m ⊕ n) ⊕ l := Sum.inl (Sum.inr i)

/-- the place of an operator of C -/
def inC (i : l) : (m ⊕ n) ⊕ l := Sum.inr i

/-- the trace of a block matrix is the sum of the traces of its two diagonal blocks -/
theorem trace_blocks (a : Matrix m m ℝ) (b : Matrix m n ℝ) (c : Matrix n m ℝ) (d : Matrix n n ℝ) : trace (fromBlocks a b c d) = trace a + trace d := by
  simp [trace]

/-- for a pure state G the two traces of the sharp bound are three sums of squares -/
theorem pure_squares (G : Matrix ((m ⊕ n) ⊕ l) ((m ⊕ n) ⊕ l) ℝ) (hG : Gᵀ = -G) (pure : G * G = -1)
    (Γ : Matrix (m ⊕ n) (m ⊕ n) ℝ) (hΓ : Γ = G.toBlocks₁₁) :
    trace (((Γᵀ * Γ).toBlocks₁₂)ᵀ * (Γᵀ * Γ).toBlocks₁₂) + trace ((between Γ)ᵀ * (1 - Γᵀ * Γ) * between Γ)
      = squares (G.submatrix inA inC * G.submatrix inC inB) + squares (G.submatrix inC inB * G.submatrix inB inA)
        + squares (G.submatrix inC inA * G.submatrix inA inB) := by
  subst hΓ
  obtain ⟨Γ, K, K', Z, rfl⟩ : ∃ Γ K K' Z, G = fromBlocks Γ K K' Z := ⟨_, _, _, _, (fromBlocks_toBlocks G).symm⟩
  rw [fromBlocks_transpose, fromBlocks_neg, fromBlocks_inj] at hG
  have hK' : K' = -Kᵀ := by rw [← transpose_transpose K', hG.2.1, transpose_neg]
  subst hK'
  rw [toBlocks_fromBlocks₁₁]
  have kk := (pure_gram hG.1 pure).1
  obtain ⟨x, c, c', w, rfl⟩ : ∃ x c c' w, Γ = fromBlocks x c c' w := ⟨_, _, _, _, (fromBlocks_toBlocks Γ).symm⟩
  obtain ⟨K1, K2, rfl⟩ : ∃ K1 K2, K = fromRows K1 K2 := ⟨_, _, (fromRows_toRows K).symm⟩
  have s1 : (fromBlocks (fromBlocks x c c' w) (fromRows K1 K2) (-(fromRows K1 K2)ᵀ) Z).submatrix inA inC = K1 := by ext i j; rfl
  have s2 : (fromBlocks (fromBlocks x c c' w) (fromRows K1 K2) (-(fromRows K1 K2)ᵀ) Z).submatrix inC inB = -K2ᵀ := by ext i j; rfl
  have s3 : (fromBlocks (fromBlocks x c c' w) (fromRows K1 K2) (-(fromRows K1 K2)ᵀ) Z).submatrix inB inA = c' := by ext i j; rfl
  have s4 : (fromBlocks (fromBlocks x c c' w) (fromRows K1 K2) (-(fromRows K1 K2)ᵀ) Z).submatrix inC inA = -K1ᵀ := by ext i j; rfl
  have s5 : (fromBlocks (fromBlocks x c c' w) (fromRows K1 K2) (-(fromRows K1 K2)ᵀ) Z).submatrix inA inB = c := by ext i j; rfl
  rw [s1, s2, s3, s4, s5]
  have neg : ∀ M : Matrix l m ℝ, squares (-M) = squares M := by intro M; simp [squares]
  have neg' : ∀ M : Matrix l n ℝ, squares (-M) = squares M := by intro M; simp [squares]
  have e1 : ((fromBlocks x c c' w)ᵀ * fromBlocks x c c' w).toBlocks₁₂ = K1 * -K2ᵀ := by
    have a : ((fromBlocks x c c' w)ᵀ * fromBlocks x c c' w).toBlocks₁₂ = -(1 - (fromBlocks x c c' w)ᵀ * fromBlocks x c c' w).toBlocks₁₂ := by
      ext i j; simp [toBlocks₁₂, one_apply]
    rw [a, kk, transpose_fromRows, fromRows_mul_fromCols, toBlocks_fromBlocks₁₂, Matrix.mul_neg]
  have e2 : trace ((between (fromBlocks x c c' w))ᵀ * (1 - (fromBlocks x c c' w)ᵀ * fromBlocks x c c' w) * between (fromBlocks x c c' w))
      = squares (K2ᵀ * c') + squares (K1ᵀ * c) := by
    have a : (fromRows K1 K2)ᵀ * between (fromBlocks x c c' w) = fromCols (K2ᵀ * c') (K1ᵀ * c) := by
      rw [between, toBlocks_fromBlocks₁₂, toBlocks_fromBlocks₂₁, transpose_fromRows, fromCols_mul_fromBlocks]; simp
    rw [kk, show (between (fromBlocks x c c' w))ᵀ * (fromRows K1 K2 * (fromRows K1 K2)ᵀ) * between (fromBlocks x c c' w)
        = ((fromRows K1 K2)ᵀ * between (fromBlocks x c c' w))ᵀ * ((fromRows K1 K2)ᵀ * between (fromBlocks x c c' w)) by
      rw [transpose_mul, transpose_transpose]; simp only [Matrix.mul_assoc], a, transpose_fromCols, fromRows_mul_fromCols, trace_blocks]
    rfl
  rw [e1, e2, Matrix.neg_mul, Matrix.neg_mul, neg, neg', ← add_assoc]
  rfl

/-- **The sharp bound for a pure state.** With Theorem 1 it says 16 GM₂ ≥ |G_AC G_CB|² + |G_CB G_BA|² + |G_CA G_AB|². -/
theorem gaussian_sharp_pure (G : Matrix ((m ⊕ n) ⊕ l) ((m ⊕ n) ⊕ l) ℝ) (hG : Gᵀ = -G) (pure : G * G = -1)
    (Γ : Matrix (m ⊕ n) (m ⊕ n) ℝ) (hΓ : Γ = G.toBlocks₁₁) (O : Matrix (m ⊕ n) (m ⊕ n) ℝ) (hO : O = (1 + Γ) * (1 - Γ)⁻¹) :
    det (1 - Γ) * det ((1 / 2 : ℝ) • (1 + O.toBlocks₁₁ * O.toBlocks₁₁ᵀ))
        * Real.exp ((squares (G.submatrix inA inC * G.submatrix inC inB) + squares (G.submatrix inC inB * G.submatrix inB inA)
          + squares (G.submatrix inC inA * G.submatrix inA inB)) / 8)
      ≤ det (1 - Γ.toBlocks₁₁) * det (1 - Γ.toBlocks₂₂) := by
  have a : Γᵀ = -Γ ∧ (1 - Γᵀ * Γ).PosSemidef := by
    subst hΓ
    obtain ⟨Γ, K, K', Z, rfl⟩ : ∃ Γ K K' Z, G = fromBlocks Γ K K' Z := ⟨_, _, _, _, (fromBlocks_toBlocks G).symm⟩
    rw [fromBlocks_transpose, fromBlocks_neg, fromBlocks_inj] at hG
    have hK' : K' = -Kᵀ := by rw [← transpose_transpose K', hG.2.1, transpose_neg]
    subst hK'
    rw [toBlocks_fromBlocks₁₁]
    exact ⟨hG.1, by rw [(pure_gram hG.1 pure).1]; exact gram_posSemidef K⟩
  rw [← pure_squares G hG pure Γ hΓ]
  exact gaussian_sharp Γ a.1 a.2 O hO

-- Part E. The constant is the best possible.

/-- the quarter turn of a plane -/
def quarterTurn : Matrix (Fin 2) (Fin 2) ℝ := !![0, 1; -1, 0]

/-- the mirror image of a plane -/
def planeMirror : Matrix (Fin 2) (Fin 2) ℝ := !![1, 0; 0, -1]

/-- the four facts about them that are used -/
theorem plane_facts : quarterTurnᵀ = -quarterTurn ∧ quarterTurn * quarterTurn = -1 ∧ planeMirrorᵀ = planeMirror ∧ planeMirror * planeMirror = 1 ∧
    quarterTurn * planeMirror = -(planeMirror * quarterTurn) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> ext i j <;> fin_cases i <;> fin_cases j <;> simp [quarterTurn, planeMirror, Matrix.mul_apply, Fin.sum_univ_two]

/-- a family of covariances of A and B with one mode each -/
def sharpFamily (a u : ℝ) : Matrix (Fin 2 ⊕ Fin 2) (Fin 2 ⊕ Fin 2) ℝ :=
  fromBlocks (a • quarterTurn) (u • planeMirror) (-(u • planeMirror)) (a • quarterTurn)

/-- it is antisymmetric -/
theorem sharpFamily_anti (a u : ℝ) : (sharpFamily a u)ᵀ = -sharpFamily a u := by
  obtain ⟨h1, -, h3, -, -⟩ := plane_facts
  rw [sharpFamily, fromBlocks_transpose, fromBlocks_neg, transpose_smul, transpose_neg, transpose_smul, h1, h3, smul_neg, neg_neg]

/-- its square is -(a² + u²) -/
theorem sharpFamily_sq (a u : ℝ) : sharpFamily a u * sharpFamily a u = -((a ^ 2 + u ^ 2) • (1 : Matrix (Fin 2 ⊕ Fin 2) (Fin 2 ⊕ Fin 2) ℝ)) := by
  obtain ⟨-, h2, -, h4, h5⟩ := plane_facts
  rw [sharpFamily, fromBlocks_multiply, ← fromBlocks_one, fromBlocks_smul, fromBlocks_neg, fromBlocks_inj]
  simp only [Matrix.smul_mul, Matrix.mul_smul, Matrix.neg_mul, Matrix.mul_neg, h2, h4, h5]
  refine ⟨?_, ?_, ?_, ?_⟩ <;> module

/-- the same states made pure, with two modes in C -/
noncomputable def sharpPure (a u : ℝ) : Matrix ((Fin 2 ⊕ Fin 2) ⊕ (Fin 2 ⊕ Fin 2)) ((Fin 2 ⊕ Fin 2) ⊕ (Fin 2 ⊕ Fin 2)) ℝ :=
  fromBlocks (sharpFamily a u) (√(1 - (a ^ 2 + u ^ 2)) • 1) (-(√(1 - (a ^ 2 + u ^ 2)) • 1)) (-sharpFamily a u)

/-- it is antisymmetric -/
theorem sharpPure_anti (a u : ℝ) : (sharpPure a u)ᵀ = -sharpPure a u := by
  simp [sharpPure, fromBlocks_transpose, fromBlocks_neg, sharpFamily_anti]

/-- and its square is -1 -/
theorem sharpPure_sq {a u : ℝ} (h : a ^ 2 + u ^ 2 ≤ 1) : sharpPure a u * sharpPure a u = -1 := by
  have s : √(1 - (a ^ 2 + u ^ 2)) * √(1 - (a ^ 2 + u ^ 2)) = 1 - (a ^ 2 + u ^ 2) := Real.mul_self_sqrt (by linarith)
  have e : (-1 : Matrix ((Fin 2 ⊕ Fin 2) ⊕ (Fin 2 ⊕ Fin 2)) ((Fin 2 ⊕ Fin 2) ⊕ (Fin 2 ⊕ Fin 2)) ℝ) = fromBlocks (-1) 0 0 (-1) := by
    rw [← fromBlocks_one, fromBlocks_neg]; simp
  rw [sharpPure, e, fromBlocks_multiply, fromBlocks_inj]
  simp only [Matrix.smul_mul, Matrix.mul_smul, Matrix.neg_mul, Matrix.mul_neg, Matrix.mul_one, Matrix.one_mul, smul_neg, smul_smul, s, sharpFamily_sq]
  refine ⟨?_, ?_, ?_, ?_⟩ <;> module

/-- the two traces of the sharp bound on the family -/
theorem sharpFamily_traces (a u : ℝ) : trace ((((sharpFamily a u)ᵀ * sharpFamily a u).toBlocks₁₂)ᵀ * ((sharpFamily a u)ᵀ * sharpFamily a u).toBlocks₁₂)
    + trace ((between (sharpFamily a u))ᵀ * (1 - (sharpFamily a u)ᵀ * sharpFamily a u) * between (sharpFamily a u)) = 4 * u ^ 2 * (1 - (a ^ 2 + u ^ 2)) := by
  obtain ⟨-, -, h3, h4, -⟩ := plane_facts
  have g : (sharpFamily a u)ᵀ * sharpFamily a u = (a ^ 2 + u ^ 2) • (1 : Matrix (Fin 2 ⊕ Fin 2) (Fin 2 ⊕ Fin 2) ℝ) := by
    rw [sharpFamily_anti, Matrix.neg_mul, sharpFamily_sq, neg_neg]
  have z : ((a ^ 2 + u ^ 2) • (1 : Matrix (Fin 2 ⊕ Fin 2) (Fin 2 ⊕ Fin 2) ℝ)).toBlocks₁₂ = 0 := by ext i j; simp [toBlocks₁₂]
  have d : (1 : Matrix (Fin 2 ⊕ Fin 2) (Fin 2 ⊕ Fin 2) ℝ) - (a ^ 2 + u ^ 2) • 1 = (1 - (a ^ 2 + u ^ 2)) • 1 := by module
  have b : trace ((between (sharpFamily a u))ᵀ * between (sharpFamily a u)) = 4 * u ^ 2 := by
    rw [between, sharpFamily, toBlocks_fromBlocks₁₂, toBlocks_fromBlocks₂₁, fromBlocks_transpose, fromBlocks_multiply, trace_blocks]
    simp only [transpose_neg, transpose_smul, h3, Matrix.smul_mul, Matrix.mul_smul, Matrix.neg_mul, Matrix.mul_neg, h4, transpose_zero, Matrix.zero_mul,
      Matrix.mul_zero, trace_add, trace_neg, trace_smul, trace_one, Fintype.card_fin, smul_eq_mul, trace_zero]
    push_cast; ring
  rw [g, z, d, Matrix.mul_zero, trace_zero, zero_add, Matrix.mul_smul, Matrix.smul_mul, Matrix.mul_one, trace_smul, b, smul_eq_mul]; ring

/-- the left side of the bound on the family, without the exponential -/
theorem sharpFamily_left (a u : ℝ) {O : Matrix (Fin 2 ⊕ Fin 2) (Fin 2 ⊕ Fin 2) ℝ} (hO : O = (1 + sharpFamily a u) * (1 - sharpFamily a u)⁻¹) :
    det (1 - sharpFamily a u) * det ((1 / 2 : ℝ) • (1 + O.toBlocks₁₁ * O.toBlocks₁₁ᵀ))
      = ((1 + (a ^ 2 + u ^ 2) ^ 2 + 2 * a ^ 2) / (1 + (a ^ 2 + u ^ 2))) ^ 2 := by
  obtain ⟨h1, h2, -, -, -⟩ := plane_facts
  have p : 0 < 1 + (a ^ 2 + u ^ 2) := by positivity
  have g : (sharpFamily a u)ᵀ * sharpFamily a u = (a ^ 2 + u ^ 2) • (1 : Matrix (Fin 2 ⊕ Fin 2) (Fin 2 ⊕ Fin 2) ℝ) := by
    rw [sharpFamily_anti, Matrix.neg_mul, sharpFamily_sq, neg_neg]
  have d : det (1 - sharpFamily a u) = (1 + (a ^ 2 + u ^ 2)) ^ 2 := by
    have x := congrArg det (one_add_gram (sharpFamily_anti a u))
    rw [g, show (1 : Matrix (Fin 2 ⊕ Fin 2) (Fin 2 ⊕ Fin 2) ℝ) + (a ^ 2 + u ^ 2) • 1 = (1 + (a ^ 2 + u ^ 2)) • 1 by module, det_smul, det_one, mul_one, det_mul,
      det_transpose] at x
    have y := det_one_sub_pos (sharpFamily_anti a u)
    refine (pow_left_inj₀ y.le (by positivity) two_ne_zero).1 ?_
    rw [sq, ← x]; simp; ring
  have i : (1 - sharpFamily a u)⁻¹ = (1 + (a ^ 2 + u ^ 2))⁻¹ • (1 + sharpFamily a u) := by
    apply inv_eq_right_inv
    have e : (1 - sharpFamily a u) * (1 + sharpFamily a u) = (1 + (a ^ 2 + u ^ 2)) • 1 := by
      have : (1 - sharpFamily a u) * (1 + sharpFamily a u) = 1 - sharpFamily a u * sharpFamily a u := by noncomm_ring
      rw [this, sharpFamily_sq]; module
    rw [Matrix.mul_smul, e, smul_smul, inv_mul_cancel₀ p.ne', one_smul]
  have e : O = (1 + (a ^ 2 + u ^ 2))⁻¹ • ((1 - (a ^ 2 + u ^ 2)) • (1 : Matrix (Fin 2 ⊕ Fin 2) (Fin 2 ⊕ Fin 2) ℝ) + (2 : ℝ) • sharpFamily a u) := by
    rw [hO, i, Matrix.mul_smul]; congr 1
    have : (1 + sharpFamily a u) * (1 + sharpFamily a u) = 1 + (2 : ℝ) • sharpFamily a u + sharpFamily a u * sharpFamily a u := by rw [two_smul]; noncomm_ring
    rw [this, sharpFamily_sq]; module
  have o : O.toBlocks₁₁ = (1 + (a ^ 2 + u ^ 2))⁻¹ • ((1 - (a ^ 2 + u ^ 2)) • (1 : Matrix (Fin 2) (Fin 2) ℝ) + (2 * a) • quarterTurn) := by
    rw [e, sharpFamily]; ext i j; simp [toBlocks₁₁, one_apply, mul_assoc]
  have q : (1 / 2 : ℝ) • (1 + O.toBlocks₁₁ * O.toBlocks₁₁ᵀ)
      = ((1 + (a ^ 2 + u ^ 2) ^ 2 + 2 * a ^ 2) / (1 + (a ^ 2 + u ^ 2)) ^ 2) • (1 : Matrix (Fin 2) (Fin 2) ℝ) := by
    have c : O.toBlocks₁₁ * O.toBlocks₁₁ᵀ = ((1 + (a ^ 2 + u ^ 2))⁻¹ ^ 2 * ((1 - (a ^ 2 + u ^ 2)) ^ 2 + (2 * a) ^ 2)) • (1 : Matrix (Fin 2) (Fin 2) ℝ) := by
      rw [o, transpose_smul, transpose_add, transpose_smul, transpose_smul, transpose_one, h1]
      simp only [Matrix.smul_mul, Matrix.mul_smul, Matrix.add_mul, Matrix.mul_add, Matrix.mul_neg, h2, Matrix.mul_one, Matrix.one_mul]
      module
    rw [c, show (1 : Matrix (Fin 2) (Fin 2) ℝ) + ((1 + (a ^ 2 + u ^ 2))⁻¹ ^ 2 * ((1 - (a ^ 2 + u ^ 2)) ^ 2 + (2 * a) ^ 2)) • 1
      = (1 + (1 + (a ^ 2 + u ^ 2))⁻¹ ^ 2 * ((1 - (a ^ 2 + u ^ 2)) ^ 2 + (2 * a) ^ 2)) • 1 by module, smul_smul]
    congr 1
    field_simp; ring
  rw [d, q, det_smul, det_one, mul_one, Fintype.card_fin]
  field_simp; ring

/-- **The constant is the best possible.** If the bound holds with c in place of 8 for all pure states with one mode in A, one in B and two in C, then c is at least 8. -/
theorem gaussian_sharp_best (c : ℝ) (hc : 0 < c)
    (h : ∀ (G : Matrix ((Fin 2 ⊕ Fin 2) ⊕ (Fin 2 ⊕ Fin 2)) ((Fin 2 ⊕ Fin 2) ⊕ (Fin 2 ⊕ Fin 2)) ℝ) (Γ O : Matrix (Fin 2 ⊕ Fin 2) (Fin 2 ⊕ Fin 2) ℝ),
      Gᵀ = -G → G * G = -1 → Γ = G.toBlocks₁₁ → O = (1 + Γ) * (1 - Γ)⁻¹ →
      det (1 - Γ) * det ((1 / 2 : ℝ) • (1 + O.toBlocks₁₁ * O.toBlocks₁₁ᵀ))
        * Real.exp ((squares (G.submatrix inA inC * G.submatrix inC inB) + squares (G.submatrix inC inB * G.submatrix inB inA)
          + squares (G.submatrix inC inA * G.submatrix inA inB)) / c)
      ≤ det (1 - Γ.toBlocks₁₁) * det (1 - Γ.toBlocks₂₂)) : 8 ≤ c := by
  by_contra hlt
  push_neg at hlt
  -- the member of the family with a = 1 - d and u = d, for a small d
  obtain ⟨d, hd⟩ : ∃ d, d = (8 - c) / 32 := ⟨_, rfl⟩
  have d0 : 0 < d := by rw [hd]; linarith
  have d1 : d < 1 / 4 := by rw [hd]; linarith
  have r1 : (1 - d) ^ 2 + d ^ 2 < 1 := by nlinarith
  have k := h (sharpPure (1 - d) d) (sharpFamily (1 - d) d) _ (sharpPure_anti _ _) (sharpPure_sq r1.le) (by rw [sharpPure, toBlocks_fromBlocks₁₁]) rfl
  rw [← pure_squares _ (sharpPure_anti _ _) (sharpPure_sq r1.le) (sharpFamily (1 - d) d) (by rw [sharpPure, toBlocks_fromBlocks₁₁]), sharpFamily_traces,
    sharpFamily_left _ _ rfl] at k
  have e1 : det (1 - (sharpFamily (1 - d) d).toBlocks₁₁) = 1 + (1 - d) ^ 2 := by
    rw [sharpFamily, toBlocks_fromBlocks₁₁, quarterTurn, det_fin_two]; simp; ring
  have e2 : det (1 - (sharpFamily (1 - d) d).toBlocks₂₂) = 1 + (1 - d) ^ 2 := by
    rw [sharpFamily, toBlocks_fromBlocks₂₂, quarterTurn, det_fin_two]; simp; ring
  rw [e1, e2] at k
  -- numbers only: with w = 1 + ρ⁴ + 2(1 - d)² and ρ² = (1 - d)² + d² the bound gives 2 w ≤ c, and w is close to 4
  obtain ⟨g, hg⟩ : ∃ g, g = d ^ 2 * (1 - ((1 - d) ^ 2 + d ^ 2)) := ⟨_, rfl⟩
  have g0 : 0 < g := by rw [hg]; exact mul_pos (by positivity) (by linarith)
  have w4 : 4 - 8 * d ≤ 1 + ((1 - d) ^ 2 + d ^ 2) ^ 2 + 2 * (1 - d) ^ 2 := by nlinarith [sq_nonneg d, mul_pos d0 d0, mul_pos (mul_pos d0 d0) d0, sq_nonneg (d ^ 2)]
  have ws : (1 + (1 - d) ^ 2) * (1 + ((1 - d) ^ 2 + d ^ 2)) = (1 + ((1 - d) ^ 2 + d ^ 2) ^ 2 + 2 * (1 - d) ^ 2) + g := by rw [hg]; ring
  have s0 : 0 < 1 + ((1 - d) ^ 2 + d ^ 2) := by positivity
  have w0 : 0 < 1 + ((1 - d) ^ 2 + d ^ 2) ^ 2 + 2 * (1 - d) ^ 2 := by positivity
  rw [show 4 * d ^ 2 * (1 - ((1 - d) ^ 2 + d ^ 2)) / c = 2 * g / c + 2 * g / c by rw [hg]; ring, Real.exp_add] at k
  generalize 1 + ((1 - d) ^ 2 + d ^ 2) ^ 2 + 2 * (1 - d) ^ 2 = w at *
  generalize 1 + ((1 - d) ^ 2 + d ^ 2) = t at *
  generalize 1 + (1 - d) ^ 2 = b at *
  have x0 : 0 < 2 * g / c := by positivity
  have ex := Real.add_one_le_exp (2 * g / c)
  have b0 : 0 ≤ b := by nlinarith
  have k1 : w / t * (2 * g / c + 1) ≤ b := by
    refine abs_le_of_sq_le_sq' ?_ b0 |>.2
    calc (w / t * (2 * g / c + 1)) ^ 2 = (w / t) ^ 2 * ((2 * g / c + 1) * (2 * g / c + 1)) := by ring
      _ ≤ (w / t) ^ 2 * (Real.exp (2 * g / c) * Real.exp (2 * g / c)) := by gcongr
      _ ≤ b ^ 2 := by rw [sq b]; exact k
  have k2 : w * (2 * g / c + 1) ≤ b * t := by
    rw [div_mul_eq_mul_div, div_le_iff₀ s0] at k1; exact k1
  have k3 : w * (2 * g / c) ≤ g := by linarith
  have k4 : 2 * w ≤ c := by
    rw [mul_div_assoc', div_le_iff₀ hc] at k3
    have : g * (2 * w) ≤ g * c := by linarith
    exact le_of_mul_le_mul_left this g0
  linarith

end Obelisk

#print axioms Obelisk.gaussian_sharp
#print axioms Obelisk.gaussian_sharp_pure
#print axioms Obelisk.gaussian_sharp_best
