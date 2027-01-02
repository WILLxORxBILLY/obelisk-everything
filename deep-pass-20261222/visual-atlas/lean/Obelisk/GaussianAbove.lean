/-
  The same sum of squares bounds GM₂ of fermionic Gaussian states from above. It is formula (6a) of the older proof of Theorem 2, in README.md. Part (d) of Theorem 2 in GAUSSIAN.md has a better number. Agent-written. Lean 4.15.0 with Mathlib v4.15.0.
  G is the covariance of a pure state of A, B and C. G_AB is its block between A and B. |M|² is the sum of the squares of the entries of M.
  Proved here: in the inequality of Theorem 2 the right side over the left side is at most e to the power 2(|G_CB G_BA|² + |G_CA G_AB|²) + (9/2) log(9/8) |G_AC G_CB|².
  Not in this file: Theorem 1, which turns the two sides into Z and the purities. With it the bound says 4 GM₂ ≤ 4|G_CB G_BA|² + 4|G_CA G_AB|² + 9 log(9/8) |G_AC G_CB|².
  Not in this file: the mean over the three orders of the parties. It needs that GM₂ is the same for each order, which is a part of Theorem 1.
  The proof in short. J = 1 + ΓᵀΓ lies between 1 and 2, with Γ the covariance of A and B.
  Each local bound of GaussianLow.lean is the identity S - Q = D₁ + D₂. Here D₂ has at most the trace of D₁, and Q is at least 1/2. So log det S - log det Q is at most 4 tr D₁.
  Fischer's inequality loses at most 9 log(9/8) |J_AB|². For J between 1 and 2 the matrix J_BA J_A⁻¹ J_AB is at most J_B/9 (Wielandt), and -log(1 - t) ≤ 9 log(9/8) t for t between 0 and 1/9.
-/
import Mathlib
import Obelisk.GaussianSharp

set_option linter.unusedSectionVars false

open Matrix

namespace Obelisk

variable {m n k l : Type*} [Fintype m] [Fintype n] [Fintype k] [Fintype l] [DecidableEq m] [DecidableEq n] [DecidableEq k] [DecidableEq l]

-- Part A. Determinants from above.

/-- a positive definite S is C² with C symmetric and invertible -/
theorem root_facts {S : Matrix m m ℝ} (hS : S.PosDef) : ∃ C : Matrix m m ℝ, Cᵀ = C ∧ C * C = S ∧ IsUnit C.det := by
  refine ⟨hS.posSemidef.sqrt, ?_, hS.posSemidef.sqrt_mul_self, ?_⟩
  · have := hS.posSemidef.posSemidef_sqrt.1
    rwa [IsHermitian, conjTranspose_eq_transpose_of_trivial] at this
  · rw [isUnit_iff_ne_zero]; intro z
    have := hS.det_pos
    rw [← hS.posSemidef.sqrt_mul_self, det_mul, z, mul_zero] at this
    exact lt_irrefl _ this

/-- the change of a determinant seen from S: with Z = C⁻¹ Δ C⁻¹, det (S + r Δ) = det S · det (1 + r Z), and tr (Z S) = tr Δ -/
theorem seen_from {S Δ : Matrix m m ℝ} (hS : S.PosDef) (hΔ : Δ.PosSemidef) :
    ∃ Z : Matrix m m ℝ, Z.PosSemidef ∧ trace (Z * S) = trace Δ ∧ (∀ r : ℝ, det (S + r • Δ) = det S * det (1 + r • Z))
      ∧ ∀ r : ℝ, (S + r • Δ).PosSemidef → (1 + r • Z).PosSemidef := by
  obtain ⟨C, tC, cc, uC⟩ := root_facts hS
  have l : C⁻¹ * C = 1 := nonsing_inv_mul _ uC
  have r : C * C⁻¹ = 1 := mul_nonsing_inv _ uC
  have tI : C⁻¹ᵀ = C⁻¹ := by rw [transpose_nonsing_inv, tC]
  have a : C * (C⁻¹ * Δ * C⁻¹) * C = Δ := by
    calc C * (C⁻¹ * Δ * C⁻¹) * C = (C * C⁻¹) * Δ * (C⁻¹ * C) := by simp only [Matrix.mul_assoc]
      _ = Δ := by rw [r, l, Matrix.one_mul, Matrix.mul_one]
  have e : ∀ t : ℝ, S + t • Δ = C * (1 + t • (C⁻¹ * Δ * C⁻¹)) * C := by
    intro t
    rw [Matrix.mul_add, Matrix.add_mul, Matrix.mul_one, cc, Matrix.mul_smul, Matrix.smul_mul, a]
  refine ⟨C⁻¹ * Δ * C⁻¹, ?_, ?_, ?_, ?_⟩
  · have := sandwich hΔ C⁻¹; rwa [tI] at this
  · rw [← cc, ← Matrix.mul_assoc, trace_mul_comm, ← Matrix.mul_assoc, a]
  · intro t; rw [e, det_mul, det_mul, ← cc, det_mul]; ring
  · intro t h
    have b := sandwich h C⁻¹
    have c : C⁻¹ * (S + t • Δ) * C⁻¹ᵀ = 1 + t • (C⁻¹ * Δ * C⁻¹) := by
      rw [e, tI]
      generalize 1 + t • (C⁻¹ * Δ * C⁻¹) = X
      calc C⁻¹ * (C * X * C) * C⁻¹ = (C⁻¹ * C) * X * (C * C⁻¹) := by simp only [Matrix.mul_assoc]
        _ = X := by rw [l, r, Matrix.one_mul, Matrix.mul_one]
    rwa [c] at b

/-- if Q is at least 1/2 and Δ is positive, then det (Q + Δ) is at most det Q times e to the power 2 tr Δ -/
theorem det_add_le {Q Δ : Matrix m m ℝ} (hQ : Q.PosDef) (h : (Q - (1 / 2 : ℝ) • (1 : Matrix m m ℝ)).PosSemidef) (hΔ : Δ.PosSemidef) :
    det (Q + Δ) ≤ det Q * Real.exp (2 * trace Δ) := by
  obtain ⟨Z, pZ, tZ, dZ, -⟩ := seen_from hQ hΔ
  have d := dZ 1
  rw [one_smul, one_smul] at d
  rw [d]
  refine mul_le_mul_of_nonneg_left ((det_le_exp (PosSemidef.one.add pZ)).trans (Real.exp_le_exp.2 ?_)) hQ.det_pos.le
  have t := trace_mul_nonneg pZ h
  rw [Matrix.mul_sub, trace_sub, tZ, Matrix.mul_smul, Matrix.mul_one, trace_smul, smul_eq_mul] at t
  rw [add_sub_cancel_left]
  linarith

/-- the chord: e to the power -9 log(9/8) t is at most 1 - t for t between 0 and 1/9 -/
theorem chord {t : ℝ} (h0 : 0 ≤ t) (h1 : t ≤ 1 / 9) : Real.exp (-(9 * Real.log (9 / 8) * t)) ≤ 1 - t := by
  have c := convexOn_exp.2 (Set.mem_univ (-Real.log (9 / 8))) (Set.mem_univ (0 : ℝ)) (show 0 ≤ 9 * t by linarith) (show 0 ≤ 1 - 9 * t by linarith) (by ring)
  have e : Real.exp (-Real.log (9 / 8)) = 8 / 9 := by rw [Real.exp_neg, Real.exp_log (by norm_num)]; norm_num
  simp only [smul_eq_mul, mul_zero, add_zero, Real.exp_zero, mul_one, e] at c
  calc Real.exp (-(9 * Real.log (9 / 8) * t)) = Real.exp (9 * t * -Real.log (9 / 8)) := by congr 1; ring
    _ ≤ 9 * t * (8 / 9) + (1 - 9 * t) := c
    _ = 1 - t := by ring

/-- if Z lies between 0 and 1/9, then det (1 - Z) is at least e to the power -9 log(9/8) tr Z -/
theorem det_one_sub_ge {Z : Matrix m m ℝ} (hZ : Z.PosSemidef) (h : ((1 / 9 : ℝ) • (1 : Matrix m m ℝ) - Z).PosSemidef) :
    Real.exp (-(9 * Real.log (9 / 8) * trace Z)) ≤ det (1 - Z) := by
  have e : det (1 - Z) = ∏ i, (1 - hZ.1.eigenvalues i) := by
    have u : star (hZ.1.eigenvectorUnitary : Matrix m m ℝ) * (hZ.1.eigenvectorUnitary : Matrix m m ℝ) = 1 :=
      (Matrix.mem_unitaryGroup_iff').1 hZ.1.eigenvectorUnitary.2
    have u' : (hZ.1.eigenvectorUnitary : Matrix m m ℝ) * star (hZ.1.eigenvectorUnitary : Matrix m m ℝ) = 1 :=
      (Matrix.mem_unitaryGroup_iff).1 hZ.1.eigenvectorUnitary.2
    have s := hZ.1.spectral_theorem
    generalize (hZ.1.eigenvectorUnitary : Matrix m m ℝ) = U at *
    have a : 1 - Z = U * (1 - diagonal (RCLike.ofReal ∘ hZ.1.eigenvalues)) * star U := by
      rw [Matrix.mul_sub, Matrix.sub_mul, Matrix.mul_one, u', ← s]
    rw [a, det_mul_right_comm, u', Matrix.one_mul, ← diagonal_one, diagonal_sub, det_diagonal]
    rfl
  have le : ∀ i, hZ.1.eigenvalues i ≤ 1 / 9 := by
    intro i
    have b := h.2 (hZ.1.eigenvectorBasis i)
    have c : hZ.1.eigenvalues i = star (hZ.1.eigenvectorBasis i : m → ℝ) ⬝ᵥ Z *ᵥ (hZ.1.eigenvectorBasis i : m → ℝ) := hZ.1.eigenvalues_eq i
    have o : star (hZ.1.eigenvectorBasis i : m → ℝ) ⬝ᵥ (hZ.1.eigenvectorBasis i : m → ℝ) = 1 := by
      have := hZ.1.eigenvectorBasis.orthonormal.1 i
      have q := real_inner_self_eq_norm_sq (hZ.1.eigenvectorBasis i)
      rw [this] at q
      simpa [PiLp.inner_apply, dotProduct, mul_comm] using q
    rw [sub_mulVec, dotProduct_sub, smul_mulVec_assoc, one_mulVec, dotProduct_smul, o, smul_eq_mul, mul_one] at b
    linarith
  rw [e, trace_eq_sum hZ, Finset.mul_sum, ← Finset.sum_neg_distrib, Real.exp_sum]
  exact Finset.prod_le_prod (fun i _ => (Real.exp_pos _).le) fun i _ => chord (hZ.eigenvalues_nonneg i) (le i)

-- Part B. Fischer's inequality from above.

/-- if J is at least 1, then its inverse is at most 1 -/
theorem inv_le_one {J : Matrix k k ℝ} (hJ : J.PosDef) (h : (J - 1).PosSemidef) : (1 - J⁻¹).PosSemidef := by
  have u : IsUnit J.det := isUnit_iff_ne_zero.2 hJ.det_pos.ne'
  have l : J⁻¹ * J = 1 := nonsing_inv_mul _ u
  have t : J⁻¹ᵀ = J⁻¹ := by
    have := hJ.1; rw [IsHermitian, conjTranspose_eq_transpose_of_trivial] at this
    rw [transpose_nonsing_inv, this]
  have a := sandwich h J⁻¹
  have b := gram_posSemidef (1 - J⁻¹)
  have e : 1 - J⁻¹ = J⁻¹ * (J - 1) * J⁻¹ᵀ + (1 - J⁻¹) * (1 - J⁻¹)ᵀ := by
    rw [transpose_sub, transpose_one, t]
    simp only [Matrix.sub_mul, Matrix.mul_sub, Matrix.one_mul, Matrix.mul_one, l]
    abel
  rw [e]; exact a.add b

/-- **Wielandt's inequality.** For P between 0 and 1 let J = 1 + P. Then J_BA J_A⁻¹ J_AB is at most J_B / 9. The mirror image of J is at least half of J, and the blocks of the difference say it. -/
theorem wielandt {P : Matrix (m ⊕ n) (m ⊕ n) ℝ} (hP : P.PosSemidef) (h1 : (1 - P).PosSemidef) :
    (1 + P.toBlocks₂₂ - (9 : ℝ) • (P.toBlocks₁₂ᵀ * (1 + P.toBlocks₁₁)⁻¹ * P.toBlocks₁₂)).PosSemidef := by
  have d1 : (1 + P.toBlocks₁₁).PosDef := PosDef.one.add_posSemidef (hP.submatrix Sum.inl)
  have t : P.toBlocks₂₁ = P.toBlocks₁₂ᵀ := by ext i j; exact (hP.1.apply (Sum.inr i) (Sum.inl j)).symm
  have a := h1.add (smul_posSemidef (sandwich hP (mirror m n)) (show (0 : ℝ) ≤ 2 by norm_num))
  rw [mirror_transpose] at a
  have e : 1 - P + (2 : ℝ) • (mirror m n * P * mirror m n)
      = fromBlocks (1 + P.toBlocks₁₁) ((-3 : ℝ) • P.toBlocks₁₂) ((-3 : ℝ) • P.toBlocks₁₂)ᵀ (1 + P.toBlocks₂₂) := by
    conv_lhs => rw [← fromBlocks_toBlocks P, t]
    rw [mirror, fromBlocks_multiply, fromBlocks_multiply, ← fromBlocks_one, fromBlocks_smul, sub_eq_add_neg, fromBlocks_neg, fromBlocks_add, fromBlocks_add]
    simp only [Matrix.one_mul, Matrix.mul_one, Matrix.zero_mul, Matrix.mul_zero, Matrix.neg_mul, Matrix.mul_neg, neg_neg, neg_zero, zero_add, add_zero, smul_neg, transpose_smul]
    rw [fromBlocks_inj]
    refine ⟨?_, ?_, ?_, ?_⟩
    · module
    · module
    · module
    · module
  rw [e] at a
  letI := d1.isUnit.invertible
  have b := (PosSemidef.fromBlocks₁₁ ((-3 : ℝ) • P.toBlocks₁₂) (1 + P.toBlocks₂₂) d1).1 (by rwa [conjTranspose_eq_transpose_of_trivial])
  rw [conjTranspose_eq_transpose_of_trivial, transpose_smul, Matrix.smul_mul, Matrix.smul_mul, Matrix.mul_smul, smul_smul] at b
  convert b using 2
  norm_num

/-- **Fischer's inequality from above**, for P between 0 and 1: what it loses is at most 9 log(9/8) times the squares of the entries of the block off the diagonal -/
theorem fischer_above {P : Matrix (m ⊕ n) (m ⊕ n) ℝ} (hP : P.PosSemidef) (h1 : (1 - P).PosSemidef) :
    det (1 + P.toBlocks₁₁) * det (1 + P.toBlocks₂₂) ≤ det (1 + P) * Real.exp (9 * Real.log (9 / 8) * trace (P.toBlocks₁₂ᵀ * P.toBlocks₁₂)) := by
  have p1 : P.toBlocks₁₁.PosSemidef := hP.submatrix Sum.inl
  have p2 : P.toBlocks₂₂.PosSemidef := hP.submatrix Sum.inr
  have d1 : (1 + P.toBlocks₁₁).PosDef := PosDef.one.add_posSemidef p1
  have d2 : (1 + P.toBlocks₂₂).PosDef := PosDef.one.add_posSemidef p2
  have w := wielandt hP h1
  have t : P.toBlocks₂₁ = P.toBlocks₁₂ᵀ := by ext i j; exact (hP.1.apply (Sum.inr i) (Sum.inl j)).symm
  have e : 1 + P = fromBlocks (1 + P.toBlocks₁₁) P.toBlocks₁₂ P.toBlocks₁₂ᵀ (1 + P.toBlocks₂₂) := by
    conv_lhs => rw [← fromBlocks_toBlocks P, ← fromBlocks_one, fromBlocks_add]
    rw [t, zero_add, zero_add]
  letI := d1.isUnit.invertible
  have pD : (P.toBlocks₁₂ᵀ * (1 + P.toBlocks₁₁)⁻¹ * P.toBlocks₁₂).PosSemidef := by
    have := sandwich d1.inv.posSemidef P.toBlocks₁₂ᵀ; rwa [transpose_transpose] at this
  have tr : trace (P.toBlocks₁₂ᵀ * (1 + P.toBlocks₁₁)⁻¹ * P.toBlocks₁₂) ≤ trace (P.toBlocks₁₂ᵀ * P.toBlocks₁₂) := by
    have a := trace_nonneg_of_psd (sandwich (inv_le_one d1 (by rwa [add_sub_cancel_left])) P.toBlocks₁₂ᵀ)
    rw [transpose_transpose, Matrix.mul_sub, Matrix.sub_mul, trace_sub, Matrix.mul_one] at a
    linarith
  rw [e, det_fromBlocks₁₁, invOf_eq_nonsing_inv]
  generalize P.toBlocks₁₂ᵀ * (1 + P.toBlocks₁₁)⁻¹ * P.toBlocks₁₂ = D at *
  generalize trace (P.toBlocks₁₂ᵀ * P.toBlocks₁₂) = x at *
  obtain ⟨Z, pZ, tZ, dZ, qZ⟩ := seen_from d2 pD
  have a := dZ (-1)
  have b := qZ (-9) (by convert w using 1; module)
  have c := det_one_sub_ge pZ (by convert smul_posSemidef b (show (0 : ℝ) ≤ 1 / 9 by norm_num) using 1; module)
  have tz : trace Z ≤ trace D := by
    have y := trace_mul_nonneg pZ p2
    rw [Matrix.mul_add, Matrix.mul_one, trace_add] at tZ
    linarith
  have n1 : 0 ≤ 9 * Real.log (9 / 8) := by have := Real.log_nonneg (show (1 : ℝ) ≤ 9 / 8 by norm_num); linarith
  rw [show 1 + P.toBlocks₂₂ - D = 1 + P.toBlocks₂₂ + (-1 : ℝ) • D by module, a, show (1 : Matrix n n ℝ) + (-1 : ℝ) • Z = 1 - Z by module]
  generalize 9 * Real.log (9 / 8) = c9 at *
  have f : 1 ≤ det (1 - Z) * Real.exp (c9 * x) := by
    calc (1 : ℝ) = Real.exp (-(c9 * trace Z)) * Real.exp (c9 * trace Z) := by rw [← Real.exp_add]; simp
      _ ≤ det (1 - Z) * Real.exp (c9 * x) := by
          refine mul_le_mul c (Real.exp_le_exp.2 (mul_le_mul_of_nonneg_left (tz.trans tr) n1)) (Real.exp_pos _).le ((Real.exp_pos _).le.trans c)
  calc det (1 + P.toBlocks₁₁) * det (1 + P.toBlocks₂₂) = det (1 + P.toBlocks₁₁) * det (1 + P.toBlocks₂₂) * 1 := (mul_one _).symm
    _ ≤ det (1 + P.toBlocks₁₁) * det (1 + P.toBlocks₂₂) * (det (1 - Z) * Real.exp (c9 * x)) := mul_le_mul_of_nonneg_left f (mul_pos d1.det_pos d2.det_pos).le
    _ = _ := by ring

-- Part C. The local bound from above.

/-- if XᵀX is at most J, then X J⁻¹ Xᵀ is at most 1 -/
theorem contraction_flip {J : Matrix k k ℝ} (hJ : J.PosDef) {X : Matrix n k ℝ} (h : (J - Xᵀ * X).PosSemidef) : (1 - X * J⁻¹ * Xᵀ).PosSemidef := by
  letI := hJ.isUnit.invertible
  letI : Invertible (1 : Matrix n n ℝ) := invertibleOne
  have a : (fromBlocks (1 : Matrix n n ℝ) X Xᵀ J).PosSemidef := by
    have := (PosSemidef.fromBlocks₁₁ X J (PosDef.one (n := n) (R := ℝ))).2
    rw [conjTranspose_eq_transpose_of_trivial, inv_one, Matrix.mul_one] at this
    exact this h
  have := (PosSemidef.fromBlocks₂₂ (1 : Matrix n n ℝ) X hJ).1 (by rwa [conjTranspose_eq_transpose_of_trivial])
  rwa [conjTranspose_eq_transpose_of_trivial] at this

/-- **The local bound from above.** W is the part of (1 - Γ)⁻¹ V outside the subspace, as in GaussianLow.lean. -/
theorem subspace_above {Γ : Matrix n n ℝ} (hΓ : Γᵀ = -Γ) (hc : (1 - Γᵀ * Γ).PosSemidef) {V : Matrix n k ℝ} (hV : Vᵀ * V = 1)
    {O : Matrix n n ℝ} (hO : O = (1 + Γ) * (1 - Γ)⁻¹) {W : Matrix n k ℝ} (hW : W = (1 - Γ)⁻¹ * V - V * (Vᵀ * (1 - Γ)⁻¹ * V)) :
    det (1 - Vᵀ * Γ * V) ^ 2
      ≤ det ((1 / 2 : ℝ) • (1 + (Vᵀ * O * V)ᵀ * (Vᵀ * O * V))) * det (1 + Vᵀ * (Γᵀ * Γ) * V) * Real.exp (4 * trace (Wᵀ * (1 - Γᵀ * Γ) * W)) := by
  have pJ := block_posDef Γ V
  have e := subspace_identity hΓ hV hO hW
  have q := factor_posDef (Vᵀ * O * V)
  have half : ((1 / 2 : ℝ) • (1 + (Vᵀ * O * V)ᵀ * (Vᵀ * O * V)) - (1 / 2 : ℝ) • (1 : Matrix k k ℝ)).PosSemidef := by
    have a := gram_posSemidef (Vᵀ * O * V)ᵀ
    rw [transpose_transpose] at a
    convert smul_posSemidef a (show (0 : ℝ) ≤ 1 / 2 by norm_num) using 1
    module
  have p1 : (Wᵀ * (1 - Γᵀ * Γ) * W).PosSemidef := by have := sandwich hc Wᵀ; rwa [transpose_transpose] at this
  have p2 : ((Vᵀ * (Γᵀ * Γ) * W)ᵀ * (1 + Vᵀ * (Γᵀ * Γ) * V)⁻¹ * (Vᵀ * (Γᵀ * Γ) * W)).PosSemidef := by
    have := sandwich pJ.inv.posSemidef (Vᵀ * (Γᵀ * Γ) * W)ᵀ; rwa [transpose_transpose] at this
  have vw : Vᵀ * W = 0 := by
    rw [hW, Matrix.mul_sub, ← Matrix.mul_assoc Vᵀ V, hV, Matrix.one_mul, Matrix.mul_assoc, sub_self]
  -- the second term has at most the trace of the first
  have c4 : trace ((Vᵀ * (Γᵀ * Γ) * W)ᵀ * (1 + Vᵀ * (Γᵀ * Γ) * V)⁻¹ * (Vᵀ * (Γᵀ * Γ) * W)) ≤ trace (Wᵀ * (1 - Γᵀ * Γ) * W) := by
    have pg : (Vᵀ * (Γᵀ * Γ) * V).PosSemidef := by
      have a := sandwich (gram_posSemidef Γᵀ) Vᵀ
      rwa [transpose_transpose, transpose_transpose] at a
    obtain ⟨R, hR⟩ := posSemidef_iff_eq_transpose_mul_self.1 hc
    rw [conjTranspose_eq_transpose_of_trivial] at hR
    have g : Γᵀ * Γ = 1 - Rᵀ * R := by rw [← hR]; abel
    have c1 : Vᵀ * (Γᵀ * Γ) * W = -((R * V)ᵀ * (R * W)) := by
      rw [g, Matrix.mul_sub, Matrix.sub_mul, Matrix.mul_one, vw, zero_sub, transpose_mul]; simp only [Matrix.mul_assoc]
    have c2 : (1 + Vᵀ * (Γᵀ * Γ) * V - (R * V)ᵀ * (R * V)).PosSemidef := by
      have b : (R * V)ᵀ * (R * V) = 1 - Vᵀ * (Γᵀ * Γ) * V := by
        calc _ = Vᵀ * (Rᵀ * R) * V := by rw [transpose_mul]; simp only [Matrix.mul_assoc]
          _ = _ := by rw [← hR, Matrix.mul_sub, Matrix.sub_mul, Matrix.mul_one, hV]
      rw [b]
      convert smul_posSemidef pg (show (0 : ℝ) ≤ 2 by norm_num) using 1
      module
    have c3 := trace_nonneg_of_psd (sandwich (contraction_flip pJ c2) (R * W)ᵀ)
    have b : (R * W)ᵀ * (1 - R * V * (1 + Vᵀ * (Γᵀ * Γ) * V)⁻¹ * (R * V)ᵀ) * (R * W)ᵀᵀ
        = Wᵀ * (1 - Γᵀ * Γ) * W - (Vᵀ * (Γᵀ * Γ) * W)ᵀ * (1 + Vᵀ * (Γᵀ * Γ) * V)⁻¹ * (Vᵀ * (Γᵀ * Γ) * W) := by
      rw [c1, hR]
      simp only [transpose_neg, Matrix.neg_mul, Matrix.mul_neg, neg_neg, transpose_mul, transpose_transpose, Matrix.mul_sub, Matrix.sub_mul, Matrix.mul_one, Matrix.mul_assoc]
    rw [b, trace_sub] at c3
    linarith
  generalize (1 / 2 : ℝ) • (1 + (Vᵀ * O * V)ᵀ * (Vᵀ * O * V)) = Q at *
  generalize Wᵀ * (1 - Γᵀ * Γ) * W = D1 at *
  generalize (Vᵀ * (Γᵀ * Γ) * W)ᵀ * (1 + Vᵀ * (Γᵀ * Γ) * V)⁻¹ * (Vᵀ * (Γᵀ * Γ) * W) = D2 at *
  generalize hS : (1 - Vᵀ * Γ * V) * (1 + Vᵀ * (Γᵀ * Γ) * V)⁻¹ * (1 - Vᵀ * Γ * V)ᵀ = S at *
  have s1 : Q + (D1 + D2) = S := by rw [← e]; abel
  have d := det_add_le q half (p1.add p2)
  rw [s1, trace_add] at d
  have f : S.det * det (1 + Vᵀ * (Γᵀ * Γ) * V) = det (1 - Vᵀ * Γ * V) ^ 2 := by
    rw [← hS, det_mul, det_mul, det_transpose, det_nonsing_inv, Ring.inverse_eq_inv']
    field_simp [pJ.det_pos.ne']; ring
  rw [← f]
  calc S.det * det (1 + Vᵀ * (Γᵀ * Γ) * V) ≤ (Q.det * Real.exp (4 * trace D1)) * det (1 + Vᵀ * (Γᵀ * Γ) * V) := by
        refine mul_le_mul_of_nonneg_right (d.trans (mul_le_mul_of_nonneg_left (Real.exp_le_exp.2 ?_) q.det_pos.le)) pJ.det_pos.le
        linarith
    _ = _ := by ring

-- Part D. From (1 - Γ)⁻¹ back to Γ.

/-- the trace in the local bounds is at most the same trace for Γ itself -/
theorem between_trace_above {Γ : Matrix (m ⊕ n) (m ⊕ n) ℝ} (hΓ : Γᵀ = -Γ) (hc : (1 - Γᵀ * Γ).PosSemidef) :
    trace ((between (1 - Γ)⁻¹)ᵀ * (1 - Γᵀ * Γ) * between (1 - Γ)⁻¹) ≤ trace ((between Γ)ᵀ * (1 - Γᵀ * Γ) * between Γ) := by
  have u := (isUnit_iff_isUnit_det _).1 (isUnit_one_sub hΓ)
  have b := between_inv (mul_nonsing_inv _ u)
  have l : (1 - Γ)⁻¹ * (1 - Γ) = 1 := nonsing_inv_mul _ u
  have r : (1 - Γ) * (1 - Γ)⁻¹ = 1 := mul_nonsing_inv _ u
  have b' : between (1 - Γ)⁻¹ = (1 - Γ)⁻¹ * between Γ * (mirror m n * (1 - Γ)⁻¹ * mirror m n) := by
    rw [Matrix.mul_assoc, ← b, ← Matrix.mul_assoc, l, Matrix.one_mul]
  have f := mirror_sq (m := m) (n := n)
  have tm := mirror_transpose (m := m) (n := n)
  -- N Nᵀ is at most 1, because (1 - Γ)(1 - Γ)ᵀ = 1 + Γ Γᵀ
  have g : (1 - (1 - Γ)⁻¹ * ((1 - Γ)⁻¹)ᵀ).PosSemidef := by
    have a : (1 - Γ)⁻¹ * ((1 - Γ) * (1 - Γ)ᵀ) * ((1 - Γ)⁻¹)ᵀ = 1 := by
      calc _ = ((1 - Γ)⁻¹ * (1 - Γ)) * ((1 - Γ)⁻¹ * (1 - Γ))ᵀ := by rw [transpose_mul]; simp only [Matrix.mul_assoc]
        _ = 1 := by rw [l, transpose_one, Matrix.mul_one]
    have y : (1 - Γ) * (1 - Γ)ᵀ = 1 + Γ * Γᵀ := by rw [transpose_sub, transpose_one, hΓ]; noncomm_ring
    have e : 1 - (1 - Γ)⁻¹ * ((1 - Γ)⁻¹)ᵀ = ((1 - Γ)⁻¹ * Γ) * ((1 - Γ)⁻¹ * Γ)ᵀ := by
      rw [y, Matrix.mul_add, Matrix.add_mul, Matrix.mul_one] at a
      have c : ((1 - Γ)⁻¹ * Γ) * ((1 - Γ)⁻¹ * Γ)ᵀ = (1 - Γ)⁻¹ * (Γ * Γᵀ) * ((1 - Γ)⁻¹)ᵀ := by rw [transpose_mul]; simp only [Matrix.mul_assoc]
      rw [c]; exact (eq_sub_of_add_eq' a).symm
    rw [e]; exact gram_posSemidef _
  -- Nᵀ D N is at most D, because (1 - Γ)ᵀ D (1 - Γ) = D + Γᵀ D Γ
  have w : (1 - Γᵀ * Γ - ((1 - Γ)⁻¹)ᵀ * (1 - Γᵀ * Γ) * (1 - Γ)⁻¹).PosSemidef := by
    have a : ((1 - Γ)⁻¹)ᵀ * ((1 - Γ)ᵀ * (1 - Γᵀ * Γ) * (1 - Γ)) * (1 - Γ)⁻¹ = 1 - Γᵀ * Γ := by
      calc _ = ((1 - Γ) * (1 - Γ)⁻¹)ᵀ * (1 - Γᵀ * Γ) * ((1 - Γ) * (1 - Γ)⁻¹) := by rw [transpose_mul]; simp only [Matrix.mul_assoc]
        _ = _ := by rw [r, transpose_one, Matrix.mul_one, Matrix.one_mul]
    have y : (1 - Γ)ᵀ * (1 - Γᵀ * Γ) * (1 - Γ) = (1 - Γᵀ * Γ) + Γᵀ * (1 - Γᵀ * Γ) * Γ := by
      rw [transpose_sub, transpose_one, hΓ]; noncomm_ring
    have e : 1 - Γᵀ * Γ - ((1 - Γ)⁻¹)ᵀ * (1 - Γᵀ * Γ) * (1 - Γ)⁻¹ = (Γ * (1 - Γ)⁻¹)ᵀ * (1 - Γᵀ * Γ) * (Γ * (1 - Γ)⁻¹) := by
      rw [y, Matrix.mul_add, Matrix.add_mul] at a
      have c : (Γ * (1 - Γ)⁻¹)ᵀ * (1 - Γᵀ * Γ) * (Γ * (1 - Γ)⁻¹) = ((1 - Γ)⁻¹)ᵀ * (Γᵀ * (1 - Γᵀ * Γ) * Γ) * (1 - Γ)⁻¹ := by
        rw [transpose_mul]; simp only [Matrix.mul_assoc]
      rw [c]; exact (eq_sub_of_add_eq' a).symm
    rw [e]
    have := sandwich hc (Γ * (1 - Γ)⁻¹)ᵀ; rwa [transpose_transpose] at this
  rw [b']
  generalize (1 - Γ)⁻¹ = N at *
  generalize 1 - Γᵀ * Γ = D at *
  generalize between Γ = B at *
  generalize mirror m n = s at *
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
  have h1 : trace ((Bᵀ * (Nᵀ * D * N) * B) * (s * (N * Nᵀ) * s)) ≤ trace (Bᵀ * (Nᵀ * D * N) * B) := by
    have a := trace_mul_nonneg pQ (sandwich g s)
    rw [tm, Matrix.mul_sub, Matrix.sub_mul, Matrix.mul_one, f, Matrix.mul_sub, trace_sub, Matrix.mul_one] at a
    linarith
  have h2 : trace (Bᵀ * (Nᵀ * D * N) * B) ≤ trace (Bᵀ * D * B) := by
    have a := trace_nonneg_of_psd (sandwich w Bᵀ)
    rw [transpose_transpose, Matrix.mul_sub, Matrix.sub_mul, trace_sub] at a
    linarith
  rw [e1]
  exact h1.trans h2

-- Part E. The bound.

/-- **The bound from above for A and B.** In Theorem 2 the right side is at most the left side times e to the power (9 log(9/8) |(ΓᵀΓ)_AB|² + 4 tr Bᵀ(1 - ΓᵀΓ)B)/2, with B the part of Γ between A and B. -/
theorem gaussian_above (Γ : Matrix (m ⊕ n) (m ⊕ n) ℝ) (hΓ : Γᵀ = -Γ) (hc : (1 - Γᵀ * Γ).PosSemidef)
    (O : Matrix (m ⊕ n) (m ⊕ n) ℝ) (hO : O = (1 + Γ) * (1 - Γ)⁻¹) :
    det (1 - Γ.toBlocks₁₁) * det (1 - Γ.toBlocks₂₂)
      ≤ det (1 - Γ) * det ((1 / 2 : ℝ) • (1 + O.toBlocks₁₁ * O.toBlocks₁₁ᵀ))
        * Real.exp ((9 * Real.log (9 / 8) * trace (((Γᵀ * Γ).toBlocks₁₂)ᵀ * (Γᵀ * Γ).toBlocks₁₂) + 4 * trace ((between Γ)ᵀ * (1 - Γᵀ * Γ) * between Γ)) / 2) := by
  have a := subspace_above hΓ hc partyA_orthonormal hO rfl
  have b := subspace_above hΓ hc partyB_orthonormal hO rfl
  have s := trace_parts ((between (1 - Γ)⁻¹)ᵀ * (1 - Γᵀ * Γ) * between (1 - Γ)⁻¹)
  rw [move_in, move_in] at s
  rw [← between_partyA, partyA_block, partyA_block, partyA_block, factor_comm] at a
  rw [← between_partyB, partyB_block, partyB_block, partyB_block, factor_eq (by rw [hO]; exact cayley_orthogonal hΓ)] at b
  have f := fischer_above (P := Γᵀ * Γ) (by have := gram_posSemidef Γᵀ; rwa [transpose_transpose] at this) hc
  rw [one_add_gram hΓ, det_mul, det_transpose] at f
  have z := between_trace_above hΓ hc
  have jA : 0 ≤ det (1 + (Γᵀ * Γ).toBlocks₁₁) := by
    have := (block_posDef Γ (partyA m n)).det_pos.le; rwa [partyA_block] at this
  have jB : 0 ≤ det (1 + (Γᵀ * Γ).toBlocks₂₂) := by
    have := (block_posDef Γ (partyB m n)).det_pos.le; rwa [partyB_block] at this
  have q : 0 ≤ det ((1 / 2 : ℝ) • (1 + O.toBlocks₁₁ * O.toBlocks₁₁ᵀ)) := by
    rw [← factor_comm]; exact (factor_posDef _).det_pos.le
  have pΓ := det_one_sub_pos hΓ
  rw [← s] at z
  generalize trace ((between (1 - Γ)⁻¹ * partyA m n)ᵀ * (1 - Γᵀ * Γ) * (between (1 - Γ)⁻¹ * partyA m n)) = ta at *
  generalize trace ((between (1 - Γ)⁻¹ * partyB m n)ᵀ * (1 - Γᵀ * Γ) * (between (1 - Γ)⁻¹ * partyB m n)) = tb at *
  generalize trace (((Γᵀ * Γ).toBlocks₁₂)ᵀ * (Γᵀ * Γ).toBlocks₁₂) = x at *
  generalize trace ((between Γ)ᵀ * (1 - Γᵀ * Γ) * between Γ) = y at *
  generalize det ((1 / 2 : ℝ) • (1 + O.toBlocks₁₁ * O.toBlocks₁₁ᵀ)) = q' at *
  generalize 9 * Real.log (9 / 8) = c9 at *
  refine abs_le_of_sq_le_sq' ?_ (mul_nonneg (mul_nonneg pΓ.le q) (Real.exp_pos _).le) |>.2
  have ex : Real.exp ((c9 * x + 4 * y) / 2) ^ 2 = Real.exp (c9 * x) * Real.exp (4 * y) := by
    rw [← Real.exp_nat_mul, ← Real.exp_add]; congr 1; push_cast; ring
  have ey : Real.exp (4 * ta) * Real.exp (4 * tb) ≤ Real.exp (4 * y) := by
    rw [← Real.exp_add]; exact Real.exp_le_exp.2 (by linarith)
  calc (det (1 - Γ.toBlocks₁₁) * det (1 - Γ.toBlocks₂₂)) ^ 2 = det (1 - Γ.toBlocks₁₁) ^ 2 * det (1 - Γ.toBlocks₂₂) ^ 2 := by ring
    _ ≤ (q' * det (1 + (Γᵀ * Γ).toBlocks₁₁) * Real.exp (4 * ta)) * (q' * det (1 + (Γᵀ * Γ).toBlocks₂₂) * Real.exp (4 * tb)) :=
        mul_le_mul a b (sq_nonneg _) (by positivity)
    _ = q' ^ 2 * (det (1 + (Γᵀ * Γ).toBlocks₁₁) * det (1 + (Γᵀ * Γ).toBlocks₂₂)) * (Real.exp (4 * ta) * Real.exp (4 * tb)) := by ring
    _ ≤ q' ^ 2 * (det (1 - Γ) * det (1 - Γ) * Real.exp (c9 * x)) * Real.exp (4 * y) := by gcongr
    _ = _ := by rw [mul_pow, mul_pow, ex]; ring

/-- for a pure state G each trace of the bound is a sum of squares: one product through C, and one through B and one through A -/
theorem pure_squares_apart (G : Matrix ((m ⊕ n) ⊕ l) ((m ⊕ n) ⊕ l) ℝ) (hG : Gᵀ = -G) (pure : G * G = -1)
    (Γ : Matrix (m ⊕ n) (m ⊕ n) ℝ) (hΓ : Γ = G.toBlocks₁₁) :
    trace (((Γᵀ * Γ).toBlocks₁₂)ᵀ * (Γᵀ * Γ).toBlocks₁₂) = squares (G.submatrix inA inC * G.submatrix inC inB)
      ∧ trace ((between Γ)ᵀ * (1 - Γᵀ * Γ) * between Γ) = squares (G.submatrix inC inB * G.submatrix inB inA) + squares (G.submatrix inC inA * G.submatrix inA inB) := by
  have both := pure_squares G hG pure Γ hΓ
  suffices h : trace (((Γᵀ * Γ).toBlocks₁₂)ᵀ * (Γᵀ * Γ).toBlocks₁₂) = squares (G.submatrix inA inC * G.submatrix inC inB) from ⟨h, by rw [h] at both; linarith⟩
  have kk : (Γᵀ * Γ).toBlocks₁₂ = G.submatrix inA inC * G.submatrix inC inB := by
    subst hΓ
    ext i j
    have p := congrFun (congrFun pure (inA i)) (inB j)
    have t : ∀ a b, G a b = -G b a := fun a b => by have := congrFun (congrFun hG b) a; simpa using this
    simp only [Matrix.mul_apply, Matrix.neg_apply, Fintype.sum_sum_type, inA, inB, inC, toBlocks₁₂, toBlocks₁₁, of_apply, submatrix_apply, transpose_apply, one_apply] at p ⊢
    simp only [Sum.inl.injEq, reduceCtorEq, if_false, neg_zero] at p
    have q : ∀ x : m ⊕ n, G (Sum.inl x) (Sum.inl (Sum.inl i)) * G (Sum.inl x) (Sum.inl (Sum.inr j)) = -(G (Sum.inl (Sum.inl i)) (Sum.inl x) * G (Sum.inl x) (Sum.inl (Sum.inr j))) := by
      intro x; rw [t (Sum.inl x) (Sum.inl (Sum.inl i))]; ring
    simp only [q, Finset.sum_neg_distrib]
    linarith
  rw [kk]; rfl

/-- **The bound from above for a pure state.** With Theorem 1 it says 4 GM₂ ≤ 9 log(9/8) |G_AC G_CB|² + 4 |G_CB G_BA|² + 4 |G_CA G_AB|². -/
theorem gaussian_above_pure (G : Matrix ((m ⊕ n) ⊕ l) ((m ⊕ n) ⊕ l) ℝ) (hG : Gᵀ = -G) (pure : G * G = -1)
    (Γ : Matrix (m ⊕ n) (m ⊕ n) ℝ) (hΓ : Γ = G.toBlocks₁₁) (O : Matrix (m ⊕ n) (m ⊕ n) ℝ) (hO : O = (1 + Γ) * (1 - Γ)⁻¹) :
    det (1 - Γ.toBlocks₁₁) * det (1 - Γ.toBlocks₂₂)
      ≤ det (1 - Γ) * det ((1 / 2 : ℝ) • (1 + O.toBlocks₁₁ * O.toBlocks₁₁ᵀ))
        * Real.exp ((9 * Real.log (9 / 8) * squares (G.submatrix inA inC * G.submatrix inC inB)
          + 4 * (squares (G.submatrix inC inB * G.submatrix inB inA) + squares (G.submatrix inC inA * G.submatrix inA inB))) / 2) := by
  have a : Γᵀ = -Γ ∧ (1 - Γᵀ * Γ).PosSemidef := by
    subst hΓ
    obtain ⟨Γ, K, K', Z, rfl⟩ : ∃ Γ K K' Z, G = fromBlocks Γ K K' Z := ⟨_, _, _, _, (fromBlocks_toBlocks G).symm⟩
    rw [fromBlocks_transpose, fromBlocks_neg, fromBlocks_inj] at hG
    have hK' : K' = -Kᵀ := by rw [← transpose_transpose K', hG.2.1, transpose_neg]
    subst hK'
    rw [toBlocks_fromBlocks₁₁]
    exact ⟨hG.1, by rw [(pure_gram hG.1 pure).1]; exact gram_posSemidef K⟩
  obtain ⟨e1, e2⟩ := pure_squares_apart G hG pure Γ hΓ
  rw [← e1, ← e2]
  exact gaussian_above Γ a.1 a.2 O hO

end Obelisk

#print axioms Obelisk.wielandt
#print axioms Obelisk.fischer_above
#print axioms Obelisk.gaussian_above
#print axioms Obelisk.gaussian_above_pure
