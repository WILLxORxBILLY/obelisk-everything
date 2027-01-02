/-
  Theorem 2 of GAUSSIAN.md as a statement about real matrices: the sign, a remainder, and the case of equality. Agent-written. Lean 4.15.0 with Mathlib v4.15.0.
  Γ is the covariance of A and B: real, antisymmetric, and ΓᵀΓ is at most 1. O is (1 + Γ)(1 - Γ)⁻¹. X_A is the block of X that belongs to A.
  The claim is det (1 - Γ) · det ½(1 + O_A O_Aᵀ) ≤ det (1 - Γ_A) · det (1 - Γ_B). By Theorem 1 of the note, which is not in this file, this says Z ≤ E_A E_B E_C.
  The proof in short. Take u in A and w = (1 - Γ)⁻¹ u, with the parts w_A and w_B. Then u - (1 - Γ)w_A = (1 - Γ)w_B, and (O u)_B = 2 w_B.
  So the squared distance from u to the subspace (1 - Γ)A is at most |w_B|² + |Γ w_B|² ≤ 2|w_B|² = ½|(O u)_B|².
  This orders two positive matrices on A, and their determinants give det ½(1 + O_A O_Aᵀ) · det (1 + ΓᵀΓ)_A ≤ (det (1 - Γ_A))².
  The same holds for B, with the same first factor. Fischer's inequality for 1 + ΓᵀΓ = (1 - Γ)ᵀ(1 - Γ) finishes the proof.
-/
import Mathlib
import Obelisk.Gaussian

set_option linter.unusedSectionVars false

open Matrix

namespace Obelisk

variable {m n k l : Type*} [Fintype m] [Fintype n] [Fintype k] [Fintype l] [DecidableEq m] [DecidableEq n] [DecidableEq k] [DecidableEq l]

-- Part A. Determinants of positive matrices.

/-- the determinant of a positive semidefinite matrix is not negative -/
theorem det_nonneg_of_psd {A : Matrix m m ℝ} (hA : A.PosSemidef) : 0 ≤ det A := by
  obtain ⟨R, rfl⟩ := posSemidef_iff_eq_transpose_mul_self.1 hA
  rw [conjTranspose_eq_transpose_of_trivial, det_mul, det_transpose]
  exact mul_self_nonneg _

/-- **The determinant is monotone:** if A is positive semidefinite and below B, then det A is at most det B -/
theorem det_mono {A B : Matrix m m ℝ} (hA : A.PosSemidef) (h : (B - A).PosSemidef) : det A ≤ det B := by
  have hB : B.PosSemidef := by simpa using hA.add h
  obtain ⟨R, hR⟩ := posSemidef_iff_eq_transpose_mul_self.1 hA
  rw [conjTranspose_eq_transpose_of_trivial] at hR
  by_cases u : IsUnit R.det
  · have k := det_le_det_add (C := Rᵀ) (by rwa [det_transpose]) h
    rwa [transpose_transpose, ← hR, add_sub_cancel] at k
  · have z : det A = 0 := by
      rw [hR, det_mul, show R.det = 0 by simpa [isUnit_iff_ne_zero] using u, mul_zero]
    rw [z]; exact det_nonneg_of_psd hB

/-- **Fischer's inequality**, for 1 + P: the determinant is at most the product of the determinants of the two diagonal blocks -/
theorem fischer {P : Matrix (m ⊕ n) (m ⊕ n) ℝ} (hP : P.PosSemidef) : det (1 + P) ≤ det (1 + P.toBlocks₁₁) * det (1 + P.toBlocks₂₂) := by
  have p1 : P.toBlocks₁₁.PosSemidef := hP.submatrix Sum.inl
  have d1 : (1 + P.toBlocks₁₁).PosDef := PosDef.one.add_posSemidef p1
  have t : P.toBlocks₂₁ = P.toBlocks₁₂ᴴ := by
    ext i j; exact (hP.1.apply (Sum.inr i) (Sum.inl j)).symm
  have e : 1 + P = fromBlocks (1 + P.toBlocks₁₁) P.toBlocks₁₂ P.toBlocks₁₂ᴴ (1 + P.toBlocks₂₂) := by
    conv_lhs => rw [← fromBlocks_toBlocks P, ← fromBlocks_one, fromBlocks_add]
    rw [t, zero_add, zero_add]
  letI := d1.isUnit.invertible
  have s : (1 + P.toBlocks₂₂ - P.toBlocks₁₂ᴴ * (1 + P.toBlocks₁₁)⁻¹ * P.toBlocks₁₂).PosSemidef := by
    rw [← PosSemidef.fromBlocks₁₁ _ _ d1, ← e]
    exact PosSemidef.one.add hP
  rw [e, det_fromBlocks₁₁, invOf_eq_nonsing_inv]
  apply mul_le_mul_of_nonneg_left _ d1.det_pos.le
  apply det_mono s
  rw [sub_sub_cancel]
  exact d1.inv.posSemidef.conjTranspose_mul_mul_same _

-- Part B. One subspace. V has orthonormal columns; they are a basis of the subspace.

/-- for antisymmetric Γ: 1 + ΓᵀΓ is (1 - Γ)ᵀ(1 - Γ) -/
theorem one_add_gram {Γ : Matrix n n ℝ} (hΓ : Γᵀ = -Γ) : 1 + Γᵀ * Γ = (1 - Γ)ᵀ * (1 - Γ) := by
  rw [transpose_sub, transpose_one, hΓ]; noncomm_ring

/-- O = (1 + Γ)(1 - Γ)⁻¹ is 2(1 - Γ)⁻¹ - 1 -/
theorem cayley_eq {Γ : Matrix n n ℝ} (hΓ : Γᵀ = -Γ) : (1 + Γ) * (1 - Γ)⁻¹ = (2 : ℝ) • (1 - Γ)⁻¹ - 1 := by
  have u := (isUnit_iff_isUnit_det _).1 (isUnit_one_sub hΓ)
  have h : 1 + Γ = (2 : ℝ) • (1 : Matrix n n ℝ) - (1 - Γ) := by rw [two_smul]; abel
  rw [h, sub_mul, mul_nonsing_inv _ u, smul_mul_assoc, one_mul]

/-- O is orthogonal -/
theorem cayley_orthogonal {Γ : Matrix n n ℝ} (hΓ : Γᵀ = -Γ) : ((1 + Γ) * (1 - Γ)⁻¹)ᵀ * ((1 + Γ) * (1 - Γ)⁻¹) = 1 := by
  have u := (isUnit_iff_isUnit_det _).1 (isUnit_one_sub hΓ)
  have r : (1 - Γ) * (1 - Γ)⁻¹ = 1 := mul_nonsing_inv _ u
  have t : (1 + Γ)ᵀ * (1 + Γ) = (1 - Γ)ᵀ * (1 - Γ) := by
    rw [transpose_add, transpose_sub, transpose_one, hΓ]; noncomm_ring
  calc ((1 + Γ) * (1 - Γ)⁻¹)ᵀ * ((1 + Γ) * (1 - Γ)⁻¹) = (1 - Γ)⁻¹ᵀ * ((1 + Γ)ᵀ * (1 + Γ)) * (1 - Γ)⁻¹ := by
        rw [transpose_mul]; simp only [Matrix.mul_assoc]
    _ = ((1 - Γ) * (1 - Γ)⁻¹)ᵀ * ((1 - Γ) * (1 - Γ)⁻¹) := by rw [t, transpose_mul]; simp only [Matrix.mul_assoc]
    _ = 1 := by rw [r, transpose_one, mul_one]

/-- the projection onto the range of y V, seen from V: it is 1 - Wᵀ(yᵀy)W and a positive part. Here y M = 1, and W is the part of M V outside the subspace. -/
theorem projection_identity {y M : Matrix n n ℝ} (h : y * M = 1) {V : Matrix n k ℝ} (hV : Vᵀ * V = 1)
    {W : Matrix n k ℝ} (hW : W = M * V - V * (Vᵀ * M * V)) (hJ : IsUnit (det (Vᵀ * (yᵀ * y) * V))) :
    (Vᵀ * y * V) * (Vᵀ * (yᵀ * y) * V)⁻¹ * (Vᵀ * y * V)ᵀ
      = 1 - Wᵀ * (yᵀ * y) * W + (Vᵀ * (yᵀ * y) * W)ᵀ * (Vᵀ * (yᵀ * y) * V)⁻¹ * (Vᵀ * (yᵀ * y) * W) := by
  have split : M * V = V * (Vᵀ * M * V) + W := by rw [hW]; abel
  generalize Vᵀ * M * V = C at *
  -- K is the symmetric matrix yᵀy, J its block, B the part between V and W
  have a1 : Vᵀ * (yᵀ * y) * (M * V) = (Vᵀ * y * V)ᵀ := by
    calc Vᵀ * (yᵀ * y) * (M * V) = Vᵀ * yᵀ * (y * M) * V := by simp only [Matrix.mul_assoc]
      _ = (Vᵀ * y * V)ᵀ := by rw [h, Matrix.mul_one, transpose_mul, transpose_mul, transpose_transpose, Matrix.mul_assoc]
  have a2 : (M * V)ᵀ * (yᵀ * y) * (M * V) = 1 := by
    calc (M * V)ᵀ * (yᵀ * y) * (M * V) = Vᵀ * ((y * M)ᵀ * (y * M)) * V := by
          rw [transpose_mul, transpose_mul]; simp only [Matrix.mul_assoc]
      _ = 1 := by rw [h, transpose_one, Matrix.mul_one, Matrix.mul_one, hV]
  have tK : (yᵀ * y)ᵀ = yᵀ * y := by rw [transpose_mul, transpose_transpose]
  generalize yᵀ * y = K at *
  rw [split] at a1 a2
  have tJ : (Vᵀ * K * V)ᵀ = Vᵀ * K * V := by rw [transpose_mul, transpose_mul, transpose_transpose, tK, Matrix.mul_assoc]
  have b1 : (Vᵀ * y * V)ᵀ = Vᵀ * K * V * C + Vᵀ * K * W := by
    rw [← a1]; simp only [Matrix.mul_add, Matrix.mul_assoc]
  have b2 : Vᵀ * y * V = Cᵀ * (Vᵀ * K * V) + (Vᵀ * K * W)ᵀ := by
    rw [← transpose_transpose (Vᵀ * y * V), b1, transpose_add, transpose_mul, tJ]
  have b3 : Cᵀ * (Vᵀ * K * V) * C + Cᵀ * (Vᵀ * K * W) + (Vᵀ * K * W)ᵀ * C + Wᵀ * K * W = 1 := by
    rw [← a2]
    simp only [transpose_add, transpose_mul, transpose_transpose, tK, Matrix.mul_add, Matrix.add_mul, Matrix.mul_assoc]
    abel
  rw [b1, b2]
  generalize Vᵀ * K * W = B at *
  generalize Vᵀ * K * V = J at *
  have r : J * J⁻¹ = 1 := mul_nonsing_inv _ hJ
  have l : J⁻¹ * J = 1 := nonsing_inv_mul _ hJ
  have c : (Cᵀ * J + Bᵀ) * J⁻¹ * (J * C + B) = Cᵀ * J * C + Cᵀ * B + Bᵀ * C + Bᵀ * J⁻¹ * B := by
    have c1 : (Cᵀ * J + Bᵀ) * J⁻¹ = Cᵀ + Bᵀ * J⁻¹ := by rw [Matrix.add_mul, Matrix.mul_assoc, r, Matrix.mul_one]
    rw [c1, Matrix.add_mul, Matrix.mul_add, Matrix.mul_add, ← Matrix.mul_assoc (Bᵀ * J⁻¹) J C, Matrix.mul_assoc Bᵀ J⁻¹ J, l, Matrix.mul_one,
      ← Matrix.mul_assoc Cᵀ J C]
    abel
  rw [c, ← b3]
  abel

/-- the block of 1 + ΓᵀΓ on a subspace is positive definite -/
theorem block_posDef (Γ : Matrix n n ℝ) (V : Matrix n k ℝ) : (1 + Vᵀ * (Γᵀ * Γ) * V).PosDef := by
  have := PosDef.one.add_posSemidef (gram_posSemidef (Vᵀ * Γᵀ))
  rwa [transpose_mul, transpose_transpose, transpose_transpose, Matrix.mul_assoc Vᵀ, ← Matrix.mul_assoc Γᵀ, ← Matrix.mul_assoc Vᵀ] at this

/-- the identity behind the local bound: both terms on the right are positive. W is the part of (1 - Γ)⁻¹ V outside the subspace. -/
theorem subspace_identity {Γ : Matrix n n ℝ} (hΓ : Γᵀ = -Γ) {V : Matrix n k ℝ} (hV : Vᵀ * V = 1)
    {O : Matrix n n ℝ} (hO : O = (1 + Γ) * (1 - Γ)⁻¹) {W : Matrix n k ℝ} (hW : W = (1 - Γ)⁻¹ * V - V * (Vᵀ * (1 - Γ)⁻¹ * V)) :
    (1 - Vᵀ * Γ * V) * (1 + Vᵀ * (Γᵀ * Γ) * V)⁻¹ * (1 - Vᵀ * Γ * V)ᵀ - (1 / 2 : ℝ) • (1 + (Vᵀ * O * V)ᵀ * (Vᵀ * O * V))
      = Wᵀ * (1 - Γᵀ * Γ) * W + (Vᵀ * (Γᵀ * Γ) * W)ᵀ * (1 + Vᵀ * (Γᵀ * Γ) * V)⁻¹ * (Vᵀ * (Γᵀ * Γ) * W) := by
  have u := (isUnit_iff_isUnit_det _).1 (isUnit_one_sub hΓ)
  have vw : Vᵀ * W = 0 := by
    rw [hW, Matrix.mul_sub, ← Matrix.mul_assoc Vᵀ V, hV, Matrix.one_mul, Matrix.mul_assoc, sub_self]
  have wv : Wᵀ * V = 0 := by rw [← transpose_transpose V, ← transpose_mul, vw, transpose_zero]
  have g := (one_add_gram hΓ).symm
  have j1 : Vᵀ * ((1 - Γ)ᵀ * (1 - Γ)) * V = 1 + Vᵀ * (Γᵀ * Γ) * V := by
    rw [g, Matrix.mul_add, Matrix.add_mul, Matrix.mul_one, hV]
  have j2 : Vᵀ * (1 - Γ) * V = 1 - Vᵀ * Γ * V := by rw [Matrix.mul_sub, Matrix.sub_mul, Matrix.mul_one, hV]
  have j3 : Vᵀ * ((1 - Γ)ᵀ * (1 - Γ)) * W = Vᵀ * (Γᵀ * Γ) * W := by rw [g, Matrix.mul_add, Matrix.add_mul, Matrix.mul_one, vw, zero_add]
  have p := projection_identity (mul_nonsing_inv _ u) hV hW (by rw [j1]; exact isUnit_iff_ne_zero.2 (block_posDef Γ V).det_pos.ne')
  rw [j1, j2, j3] at p
  -- O V = V T + 2 W, and O is orthogonal
  have orth := cayley_orthogonal hΓ
  rw [← hO] at orth
  rw [cayley_eq hΓ] at hO
  have t : O * V = V * (Vᵀ * O * V) + (2 : ℝ) • W := by
    rw [hO, hW]
    simp only [Matrix.sub_mul, Matrix.mul_sub, Matrix.smul_mul, Matrix.mul_smul, Matrix.mul_one, Matrix.one_mul, hV, smul_sub]
    abel
  have s : (Vᵀ * O * V)ᵀ * (Vᵀ * O * V) = 1 - (4 : ℝ) • (Wᵀ * W) := by
    have a : (O * V)ᵀ * (O * V) = 1 := by
      rw [transpose_mul, Matrix.mul_assoc, ← Matrix.mul_assoc Oᵀ, orth, Matrix.one_mul, hV]
    rw [t] at a
    generalize Vᵀ * O * V = T at *
    have b : (V * T + (2 : ℝ) • W)ᵀ * (V * T + (2 : ℝ) • W) = Tᵀ * (Vᵀ * V) * T + (2 : ℝ) • (Tᵀ * (Vᵀ * W)) + (2 : ℝ) • ((Wᵀ * V) * T) + (4 : ℝ) • (Wᵀ * W) := by
      simp only [transpose_add, transpose_mul, transpose_smul, Matrix.add_mul, Matrix.mul_add, Matrix.smul_mul, Matrix.mul_smul, Matrix.mul_assoc]
      module
    rw [b, hV, vw, wv] at a
    simp only [Matrix.mul_one, Matrix.mul_zero, Matrix.zero_mul, smul_zero, add_zero] at a
    exact eq_sub_of_add_eq a
  rw [p, s, g]
  simp only [Matrix.mul_sub, Matrix.sub_mul, Matrix.mul_add, Matrix.add_mul, Matrix.mul_one]
  module

/-- **The local bound, for matrices.** On every subspace ½(1 + TᵀT) is at most y J⁻¹ yᵀ, where T, y and J are the blocks of O, 1 - Γ and 1 + ΓᵀΓ. -/
theorem subspace_order {Γ : Matrix n n ℝ} (hΓ : Γᵀ = -Γ) (hc : (1 - Γᵀ * Γ).PosSemidef) {V : Matrix n k ℝ} (hV : Vᵀ * V = 1)
    {O : Matrix n n ℝ} (hO : O = (1 + Γ) * (1 - Γ)⁻¹) :
    ((1 - Vᵀ * Γ * V) * (1 + Vᵀ * (Γᵀ * Γ) * V)⁻¹ * (1 - Vᵀ * Γ * V)ᵀ - (1 / 2 : ℝ) • (1 + (Vᵀ * O * V)ᵀ * (Vᵀ * O * V))).PosSemidef := by
  rw [subspace_identity hΓ hV hO rfl]
  apply PosSemidef.add
  · have := sandwich hc (((1 - Γ)⁻¹ * V - V * (Vᵀ * (1 - Γ)⁻¹ * V))ᵀ)
    rwa [transpose_transpose] at this
  · have := sandwich (block_posDef Γ V).inv.posSemidef ((Vᵀ * (Γᵀ * Γ) * ((1 - Γ)⁻¹ * V - V * (Vᵀ * (1 - Γ)⁻¹ * V)))ᵀ)
    rwa [transpose_transpose] at this

/-- **The local bound, for determinants.** So det ½(1 + TᵀT) · det J is at most (det y)². -/
theorem subspace_bound {Γ : Matrix n n ℝ} (hΓ : Γᵀ = -Γ) (hc : (1 - Γᵀ * Γ).PosSemidef) {V : Matrix n k ℝ} (hV : Vᵀ * V = 1)
    {O : Matrix n n ℝ} (hO : O = (1 + Γ) * (1 - Γ)⁻¹) :
    det ((1 / 2 : ℝ) • (1 + (Vᵀ * O * V)ᵀ * (Vᵀ * O * V))) * det (1 + Vᵀ * (Γᵀ * Γ) * V) ≤ det (1 - Vᵀ * Γ * V) ^ 2 := by
  have pJ := block_posDef Γ V
  have q : ((1 / 2 : ℝ) • (1 + (Vᵀ * O * V)ᵀ * (Vᵀ * O * V))).PosSemidef := by
    have := gram_posSemidef (Vᵀ * O * V)ᵀ
    rw [transpose_transpose] at this
    exact smul_posSemidef (PosSemidef.one.add this) (by norm_num)
  have d := det_mono q (subspace_order hΓ hc hV hO)
  rw [det_mul, det_mul, det_transpose, det_nonsing_inv, Ring.inverse_eq_inv'] at d
  calc _ ≤ (1 - Vᵀ * Γ * V).det * (1 + Vᵀ * (Γᵀ * Γ) * V).det⁻¹ * (1 - Vᵀ * Γ * V).det * det (1 + Vᵀ * (Γᵀ * Γ) * V) :=
        mul_le_mul_of_nonneg_right d pJ.det_pos.le
    _ = det (1 - Vᵀ * Γ * V) ^ 2 := by field_simp [pJ.det_pos.ne']; ring

-- Part C. Two parties: the sign.

/-- the columns of 1 that belong to the first party A -/
def partyA (m n : Type*) [DecidableEq m] [DecidableEq n] : Matrix (m ⊕ n) m ℝ := (1 : Matrix (m ⊕ n) (m ⊕ n) ℝ).submatrix id Sum.inl

/-- the columns of 1 that belong to the second party B -/
def partyB (m n : Type*) [DecidableEq m] [DecidableEq n] : Matrix (m ⊕ n) n ℝ := (1 : Matrix (m ⊕ n) (m ⊕ n) ℝ).submatrix id Sum.inr

/-- they cut out the A block -/
theorem partyA_block (X : Matrix (m ⊕ n) (m ⊕ n) ℝ) : (partyA m n)ᵀ * X * partyA m n = X.toBlocks₁₁ := by
  ext i j
  simp [partyA, Matrix.mul_apply, toBlocks₁₁, one_apply]

/-- they cut out the B block -/
theorem partyB_block (X : Matrix (m ⊕ n) (m ⊕ n) ℝ) : (partyB m n)ᵀ * X * partyB m n = X.toBlocks₂₂ := by
  ext i j
  simp [partyB, Matrix.mul_apply, toBlocks₂₂, one_apply]

/-- they are orthonormal -/
theorem partyA_orthonormal : (partyA m n)ᵀ * partyA m n = 1 := by
  have := partyA_block (1 : Matrix (m ⊕ n) (m ⊕ n) ℝ)
  rw [Matrix.mul_one] at this
  rw [this]; ext i j; simp [toBlocks₁₁, one_apply]

/-- they are orthonormal -/
theorem partyB_orthonormal : (partyB m n)ᵀ * partyB m n = 1 := by
  have := partyB_block (1 : Matrix (m ⊕ n) (m ⊕ n) ℝ)
  rw [Matrix.mul_one] at this
  rw [this]; ext i j; simp [toBlocks₂₂, one_apply]

/-- for an orthogonal O the two factors det ½(1 + O_A O_Aᵀ) and det ½(1 + O_Bᵀ O_B) are equal -/
theorem factor_eq {O : Matrix (m ⊕ n) (m ⊕ n) ℝ} (h : Oᵀ * O = 1) :
    det ((1 / 2 : ℝ) • (1 + O.toBlocks₂₂ᵀ * O.toBlocks₂₂)) = det ((1 / 2 : ℝ) • (1 + O.toBlocks₁₁ * O.toBlocks₁₁ᵀ)) := by
  have h' : O * Oᵀ = 1 := mul_eq_one_comm.1 h
  rw [← fromBlocks_toBlocks O, fromBlocks_transpose, fromBlocks_multiply, ← fromBlocks_one, fromBlocks_inj] at h h'
  obtain ⟨-, -, -, h1⟩ := h
  obtain ⟨h2, -, -, -⟩ := h'
  have e1 : (1 / 2 : ℝ) • (1 + O.toBlocks₂₂ᵀ * O.toBlocks₂₂) = 1 - ((1 / 2 : ℝ) • O.toBlocks₁₂ᵀ) * O.toBlocks₁₂ := by
    rw [eq_sub_of_add_eq' h1, Matrix.smul_mul]; module
  have e2 : (1 / 2 : ℝ) • (1 + O.toBlocks₁₁ * O.toBlocks₁₁ᵀ) = 1 - O.toBlocks₁₂ * ((1 / 2 : ℝ) • O.toBlocks₁₂ᵀ) := by
    rw [eq_sub_of_add_eq h2, Matrix.mul_smul]; module
  rw [e1, e2, det_one_sub_mul_comm]

/-- det ½(1 + Tᵀ T) = det ½(1 + T Tᵀ) -/
theorem factor_comm (T : Matrix m m ℝ) : det ((1 / 2 : ℝ) • (1 + Tᵀ * T)) = det ((1 / 2 : ℝ) • (1 + T * Tᵀ)) := by
  rw [det_smul, det_smul, det_one_add_mul_comm]

/-- **The strong form.** With q = det ½(1 + O_A O_Aᵀ) and J = 1 + ΓᵀΓ: q² · det J_A · det J_B is at most (det (1 - Γ_A) · det (1 - Γ_B))². -/
theorem gaussian_sign_strong {Γ : Matrix (m ⊕ n) (m ⊕ n) ℝ} (hΓ : Γᵀ = -Γ) (hc : (1 - Γᵀ * Γ).PosSemidef)
    {O : Matrix (m ⊕ n) (m ⊕ n) ℝ} (hO : O = (1 + Γ) * (1 - Γ)⁻¹) :
    det ((1 / 2 : ℝ) • (1 + O.toBlocks₁₁ * O.toBlocks₁₁ᵀ)) ^ 2 * (det (1 + (Γᵀ * Γ).toBlocks₁₁) * det (1 + (Γᵀ * Γ).toBlocks₂₂))
      ≤ (det (1 - Γ.toBlocks₁₁) * det (1 - Γ.toBlocks₂₂)) ^ 2 := by
  have a := subspace_bound hΓ hc partyA_orthonormal hO
  have b := subspace_bound hΓ hc partyB_orthonormal hO
  rw [partyA_block, partyA_block, partyA_block, factor_comm] at a
  rw [partyB_block, partyB_block, partyB_block, factor_eq (by rw [hO]; exact cayley_orthogonal hΓ)] at b
  have pa : 0 ≤ det ((1 / 2 : ℝ) • (1 + O.toBlocks₁₁ * O.toBlocks₁₁ᵀ)) :=
    det_nonneg_of_psd (smul_posSemidef (PosSemidef.one.add (gram_posSemidef _)) (by norm_num))
  have pb : 0 ≤ det (1 + (Γᵀ * Γ).toBlocks₂₂) := by
    have := (block_posDef Γ (partyB m n)).det_pos.le
    rwa [partyB_block] at this
  calc _ = (det ((1 / 2 : ℝ) • (1 + O.toBlocks₁₁ * O.toBlocks₁₁ᵀ)) * det (1 + (Γᵀ * Γ).toBlocks₁₁))
          * (det ((1 / 2 : ℝ) • (1 + O.toBlocks₁₁ * O.toBlocks₁₁ᵀ)) * det (1 + (Γᵀ * Γ).toBlocks₂₂)) := by ring
    _ ≤ det (1 - Γ.toBlocks₁₁) ^ 2 * det (1 - Γ.toBlocks₂₂) ^ 2 := mul_le_mul a b (mul_nonneg pa pb) (sq_nonneg _)
    _ = _ := by ring

/-- det (1 - X) is positive for an antisymmetric X -/
theorem det_one_sub_pos {X : Matrix m m ℝ} (hX : Xᵀ = -X) : 0 < det (1 - X) := by
  have := det_one_add_pos (N := -X) (by rw [transpose_neg, hX, neg_neg, neg_add_cancel, smul_zero]; exact PosSemidef.zero)
  rwa [← sub_eq_add_neg] at this

/-- **Theorem 2, the sign.** det (1 - Γ) · det ½(1 + O_A O_Aᵀ) is at most det (1 - Γ_A) · det (1 - Γ_B). With Theorem 1 this is Z ≤ E_A E_B E_C. -/
theorem gaussian_sign (Γ : Matrix (m ⊕ n) (m ⊕ n) ℝ) (hΓ : Γᵀ = -Γ) (hc : (1 - Γᵀ * Γ).PosSemidef)
    (O : Matrix (m ⊕ n) (m ⊕ n) ℝ) (hO : O = (1 + Γ) * (1 - Γ)⁻¹) :
    det (1 - Γ) * det ((1 / 2 : ℝ) • (1 + O.toBlocks₁₁ * O.toBlocks₁₁ᵀ)) ≤ det (1 - Γ.toBlocks₁₁) * det (1 - Γ.toBlocks₂₂) := by
  have s := gaussian_sign_strong hΓ hc hO
  have f := fischer (gram_posSemidef Γᵀ)
  rw [transpose_transpose, one_add_gram hΓ, det_mul, det_transpose] at f
  have t := hΓ
  rw [← fromBlocks_toBlocks Γ, fromBlocks_transpose, fromBlocks_neg, fromBlocks_inj] at t
  have pA := det_one_sub_pos t.1
  have pB := det_one_sub_pos t.2.2.2
  refine abs_le_of_sq_le_sq' ?_ (mul_pos pA pB).le |>.2
  calc _ = det ((1 / 2 : ℝ) • (1 + O.toBlocks₁₁ * O.toBlocks₁₁ᵀ)) ^ 2 * (det (1 - Γ) * det (1 - Γ)) := by ring
    _ ≤ _ := mul_le_mul_of_nonneg_left f (sq_nonneg _)
    _ ≤ _ := s

-- Part D. The remainder.

/-- the trace of a positive semidefinite matrix is the sum of its eigenvalues -/
theorem trace_eq_sum {A : Matrix m m ℝ} (hA : A.PosSemidef) : trace A = ∑ i, hA.1.eigenvalues i := by
  have u : star (hA.1.eigenvectorUnitary : Matrix m m ℝ) * (hA.1.eigenvectorUnitary : Matrix m m ℝ) = 1 :=
    (Matrix.mem_unitaryGroup_iff').1 hA.1.eigenvectorUnitary.2
  conv_lhs => rw [hA.1.spectral_theorem]
  rw [Matrix.trace_mul_cycle, u, Matrix.one_mul, trace_diagonal]
  rfl

/-- it is not negative -/
theorem trace_nonneg_of_psd {A : Matrix m m ℝ} (hA : A.PosSemidef) : 0 ≤ trace A := by
  rw [trace_eq_sum hA]; exact Finset.sum_nonneg fun i _ => hA.eigenvalues_nonneg i

/-- a positive semidefinite matrix with trace 0 is 0 -/
theorem eq_zero_of_trace {A : Matrix m m ℝ} (hA : A.PosSemidef) (h : trace A = 0) : A = 0 := by
  apply eq_zero_of_det_one_add hA
  rw [trace_eq_sum hA] at h
  have z := (Finset.sum_eq_zero_iff_of_nonneg fun i _ => hA.eigenvalues_nonneg i).1 h
  rw [det_one_add_eq hA]
  exact Finset.prod_eq_one fun i hi => by rw [z i hi, add_zero]

/-- the trace of a product of two positive semidefinite matrices is not negative -/
theorem trace_mul_nonneg {A B : Matrix m m ℝ} (hA : A.PosSemidef) (hB : B.PosSemidef) : 0 ≤ trace (A * B) := by
  obtain ⟨R, rfl⟩ := posSemidef_iff_eq_transpose_mul_self.1 hA
  rw [conjTranspose_eq_transpose_of_trivial, Matrix.mul_assoc, trace_mul_comm]
  exact trace_nonneg_of_psd (sandwich hB R)

/-- for a positive semidefinite A: det A is at most e to the power tr (A - 1) -/
theorem det_le_exp {A : Matrix m m ℝ} (hA : A.PosSemidef) : det A ≤ Real.exp (trace (A - 1)) := by
  have e : trace (A - 1) = ∑ i, (hA.1.eigenvalues i - 1) := by
    rw [trace_sub, trace_eq_sum hA, trace_one, Finset.sum_sub_distrib]; simp
  rw [e, Real.exp_sum, hA.1.det_eq_prod_eigenvalues]
  apply Finset.prod_le_prod
  · intro i _; exact hA.eigenvalues_nonneg i
  · intro i _; simpa using Real.add_one_le_exp (hA.1.eigenvalues i - 1)

/-- if 0 ≤ Δ ≤ S ≤ 1, then det (S - Δ) is at most det S times e to the power -tr Δ -/
theorem det_sub_le {S Δ : Matrix m m ℝ} (hS : S.PosDef) (h1 : (1 - S).PosSemidef) (hΔ : Δ.PosSemidef) (h : (S - Δ).PosSemidef) :
    det (S - Δ) * Real.exp (trace Δ) ≤ det S := by
  set C := hS.posSemidef.sqrt with hC
  have tC : Cᵀ = C := by
    have := hS.posSemidef.posSemidef_sqrt.1
    rwa [IsHermitian, conjTranspose_eq_transpose_of_trivial] at this
  have cc : C * C = S := hS.posSemidef.sqrt_mul_self
  have uC : IsUnit C.det := by
    rw [isUnit_iff_ne_zero]; intro z
    have := hS.det_pos
    rw [← cc, det_mul, z, mul_zero] at this
    exact lt_irrefl _ this
  have l : C⁻¹ * C = 1 := nonsing_inv_mul _ uC
  have r : C * C⁻¹ = 1 := mul_nonsing_inv _ uC
  have tI : C⁻¹ᵀ = C⁻¹ := by rw [transpose_nonsing_inv, tC]
  -- S - Δ = C (1 - Z) C
  set Z := C⁻¹ * Δ * C⁻¹ with hZ
  have pZ : Z.PosSemidef := by have := sandwich hΔ C⁻¹; rwa [tI] at this
  have a : C * Z * C = Δ := by
    calc C * Z * C = (C * C⁻¹) * Δ * (C⁻¹ * C) := by rw [hZ]; simp only [Matrix.mul_assoc]
      _ = Δ := by rw [r, l, Matrix.one_mul, Matrix.mul_one]
  have e1 : S - Δ = C * (1 - Z) * C := by rw [Matrix.mul_sub, Matrix.sub_mul, Matrix.mul_one, cc, a]
  have e2 : (1 - Z).PosSemidef := by
    have b := sandwich h C⁻¹
    have c : C⁻¹ * (S - Δ) * C⁻¹ᵀ = 1 - Z := by
      rw [e1, tI]
      calc C⁻¹ * (C * (1 - Z) * C) * C⁻¹ = (C⁻¹ * C) * (1 - Z) * (C * C⁻¹) := by simp only [Matrix.mul_assoc]
        _ = 1 - Z := by rw [l, r, Matrix.one_mul, Matrix.mul_one]
    rwa [c] at b
  have t : trace Δ ≤ trace Z := by
    have b := trace_mul_nonneg pZ h1
    have c : trace (Z * S) = trace Δ := by rw [← cc, ← Matrix.mul_assoc, trace_mul_comm, ← Matrix.mul_assoc, a]
    rw [Matrix.mul_sub, Matrix.mul_one, trace_sub, c] at b
    linarith
  have d := det_le_exp e2
  rw [show (1 - Z - 1 : Matrix m m ℝ) = -Z by abel, trace_neg] at d
  have p := hS.det_pos
  have f : det (S - Δ) = det S * det (1 - Z) := by rw [e1, det_mul, det_mul, ← cc, det_mul]; ring
  rw [f]
  calc det S * det (1 - Z) * Real.exp (trace Δ) ≤ det S * Real.exp (-trace Z) * Real.exp (trace Δ) := by
        gcongr
    _ = det S * Real.exp (trace Δ - trace Z) := by rw [mul_assoc, ← Real.exp_add]; ring_nf
    _ ≤ det S * 1 := by
        gcongr
        exact Real.exp_le_one_iff.2 (by linarith)
    _ = det S := mul_one _

/-- the projection onto the range of A, seen from V, is at most 1 -/
theorem projection_le_one {V A : Matrix n k ℝ} (hV : Vᵀ * V = 1) (hA : IsUnit (det (Aᵀ * A))) :
    (1 - (Vᵀ * A) * (Aᵀ * A)⁻¹ * (Vᵀ * A)ᵀ).PosSemidef := by
  have tJ : ((Aᵀ * A)⁻¹)ᵀ = (Aᵀ * A)⁻¹ := by rw [transpose_nonsing_inv, transpose_mul, transpose_transpose]
  have g := gram_posSemidef (V - A * ((Aᵀ * A)⁻¹ * (Vᵀ * A)ᵀ))ᵀ
  have e : (V - A * ((Aᵀ * A)⁻¹ * (Vᵀ * A)ᵀ))ᵀ * (V - A * ((Aᵀ * A)⁻¹ * (Vᵀ * A)ᵀ)) = 1 - (Vᵀ * A) * (Aᵀ * A)⁻¹ * (Vᵀ * A)ᵀ := by
    have r : Aᵀ * A * (Aᵀ * A)⁻¹ = 1 := mul_nonsing_inv _ hA
    have c1 : (A * ((Aᵀ * A)⁻¹ * (Vᵀ * A)ᵀ))ᵀ = Vᵀ * A * (Aᵀ * A)⁻¹ * Aᵀ := by
      rw [transpose_mul, transpose_mul, tJ, transpose_transpose]
    have c2 : Vᵀ * A * (Aᵀ * A)⁻¹ * Aᵀ * (A * ((Aᵀ * A)⁻¹ * (Vᵀ * A)ᵀ)) = Vᵀ * A * (Aᵀ * A)⁻¹ * (Vᵀ * A)ᵀ := by
      calc _ = Vᵀ * A * (Aᵀ * A)⁻¹ * ((Aᵀ * A * (Aᵀ * A)⁻¹) * (Vᵀ * A)ᵀ) := by simp only [Matrix.mul_assoc]
        _ = _ := by rw [r, Matrix.one_mul]
    have c3 : Vᵀ * (A * ((Aᵀ * A)⁻¹ * (Vᵀ * A)ᵀ)) = Vᵀ * A * (Aᵀ * A)⁻¹ * (Vᵀ * A)ᵀ := by simp only [Matrix.mul_assoc]
    have c4 : Vᵀ * A * (Aᵀ * A)⁻¹ * Aᵀ * V = Vᵀ * A * (Aᵀ * A)⁻¹ * (Vᵀ * A)ᵀ := by
      rw [transpose_mul, transpose_transpose]; simp only [Matrix.mul_assoc]
    rw [transpose_sub, c1, Matrix.sub_mul, Matrix.mul_sub, Matrix.mul_sub, c2, c3, c4, hV]
    abel
  rwa [transpose_transpose, e] at g

/-- a multiple r A with r positive is positive definite if A is -/
theorem smul_posDef {A : Matrix m m ℝ} (hA : A.PosDef) {r : ℝ} (hr : 0 < r) : (r • A).PosDef := by
  refine ⟨(smul_posSemidef hA.posSemidef hr.le).1, fun v hv => ?_⟩
  rw [smul_mulVec_assoc, dotProduct_smul, smul_eq_mul]
  exact mul_pos hr (hA.2 v hv)

/-- the factor ½(1 + Tᵀ T) is positive definite -/
theorem factor_posDef (T : Matrix k k ℝ) : ((1 / 2 : ℝ) • (1 + Tᵀ * T)).PosDef := by
  have a := gram_posSemidef Tᵀ
  rw [transpose_transpose] at a
  exact smul_posDef (PosDef.one.add_posSemidef a) (by norm_num)

/-- **The local bound with its remainder.** W is the part of (1 - Γ)⁻¹ V outside the subspace. -/
theorem subspace_remainder {Γ : Matrix n n ℝ} (hΓ : Γᵀ = -Γ) (hc : (1 - Γᵀ * Γ).PosSemidef) {V : Matrix n k ℝ} (hV : Vᵀ * V = 1)
    {O : Matrix n n ℝ} (hO : O = (1 + Γ) * (1 - Γ)⁻¹) {W : Matrix n k ℝ} (hW : W = (1 - Γ)⁻¹ * V - V * (Vᵀ * (1 - Γ)⁻¹ * V)) :
    det ((1 / 2 : ℝ) • (1 + (Vᵀ * O * V)ᵀ * (Vᵀ * O * V))) * det (1 + Vᵀ * (Γᵀ * Γ) * V) * Real.exp (trace (Wᵀ * (1 - Γᵀ * Γ) * W))
      ≤ det (1 - Vᵀ * Γ * V) ^ 2 := by
  have pJ := block_posDef Γ V
  have e := subspace_identity hΓ hV hO hW
  have q := factor_posDef (Vᵀ * O * V)
  have p1 : (Wᵀ * (1 - Γᵀ * Γ) * W).PosSemidef := by have := sandwich hc Wᵀ; rwa [transpose_transpose] at this
  have p2 : ((Vᵀ * (Γᵀ * Γ) * W)ᵀ * (1 + Vᵀ * (Γᵀ * Γ) * V)⁻¹ * (Vᵀ * (Γᵀ * Γ) * W)).PosSemidef := by
    have := sandwich pJ.inv.posSemidef (Vᵀ * (Γᵀ * Γ) * W)ᵀ; rwa [transpose_transpose] at this
  have h1 : (1 - (1 - Vᵀ * Γ * V) * (1 + Vᵀ * (Γᵀ * Γ) * V)⁻¹ * (1 - Vᵀ * Γ * V)ᵀ).PosSemidef := by
    have a1 : Vᵀ * ((1 - Γ) * V) = 1 - Vᵀ * Γ * V := by rw [Matrix.sub_mul, Matrix.mul_sub, Matrix.one_mul, hV, Matrix.mul_assoc]
    have a2 : ((1 - Γ) * V)ᵀ * ((1 - Γ) * V) = 1 + Vᵀ * (Γᵀ * Γ) * V := by
      calc ((1 - Γ) * V)ᵀ * ((1 - Γ) * V) = Vᵀ * ((1 - Γ)ᵀ * (1 - Γ)) * V := by rw [transpose_mul]; simp only [Matrix.mul_assoc]
        _ = _ := by rw [← one_add_gram hΓ, Matrix.mul_add, Matrix.add_mul, Matrix.mul_one, hV]
    have := projection_le_one (A := (1 - Γ) * V) hV (by rw [a2]; exact isUnit_iff_ne_zero.2 pJ.det_pos.ne')
    rwa [a1, a2] at this
  generalize (1 / 2 : ℝ) • (1 + (Vᵀ * O * V)ᵀ * (Vᵀ * O * V)) = Q at *
  generalize hD1 : Wᵀ * (1 - Γᵀ * Γ) * W = D1 at *
  generalize (Vᵀ * (Γᵀ * Γ) * W)ᵀ * (1 + Vᵀ * (Γᵀ * Γ) * V)⁻¹ * (Vᵀ * (Γᵀ * Γ) * W) = D2 at *
  generalize hS : (1 - Vᵀ * Γ * V) * (1 + Vᵀ * (Γᵀ * Γ) * V)⁻¹ * (1 - Vᵀ * Γ * V)ᵀ = S at *
  have s1 : S = Q + (D1 + D2) := by rw [← e]; abel
  have s2 : S - (D1 + D2) = Q := by rw [s1]; abel
  have pS : S.PosDef := by rw [s1]; exact q.add_posSemidef (p1.add p2)
  have d := det_sub_le pS h1 (p1.add p2) (by rw [s2]; exact q.posSemidef)
  rw [s2, trace_add] at d
  have t := trace_nonneg_of_psd p2
  have d' : Q.det * Real.exp (trace D1) ≤ S.det := by
    refine le_trans (mul_le_mul_of_nonneg_left ?_ q.det_pos.le) d
    exact Real.exp_le_exp.2 (by linarith)
  have f : S.det * det (1 + Vᵀ * (Γᵀ * Γ) * V) = det (1 - Vᵀ * Γ * V) ^ 2 := by
    rw [← hS, det_mul, det_mul, det_transpose, det_nonsing_inv, Ring.inverse_eq_inv']
    field_simp [pJ.det_pos.ne']; ring
  calc _ = (Q.det * Real.exp (trace D1)) * det (1 + Vᵀ * (Γᵀ * Γ) * V) := by ring
    _ ≤ S.det * det (1 + Vᵀ * (Γᵀ * Γ) * V) := mul_le_mul_of_nonneg_right d' pJ.det_pos.le
    _ = _ := f

/-- the part of X between A and B: the two blocks off the diagonal -/
def between (X : Matrix (m ⊕ n) (m ⊕ n) ℝ) : Matrix (m ⊕ n) (m ⊕ n) ℝ := fromBlocks 0 X.toBlocks₁₂ X.toBlocks₂₁ 0

/-- on A it is what X has outside the block of A -/
theorem between_partyA (X : Matrix (m ⊕ n) (m ⊕ n) ℝ) :
    between X * partyA m n = X * partyA m n - partyA m n * ((partyA m n)ᵀ * X * partyA m n) := by
  rw [partyA_block]
  ext i j
  rcases i with i | i <;> simp [between, partyA, Matrix.mul_apply, one_apply, toBlocks₁₁, toBlocks₂₁, toBlocks₁₂]

/-- on B it is what X has outside the block of B -/
theorem between_partyB (X : Matrix (m ⊕ n) (m ⊕ n) ℝ) :
    between X * partyB m n = X * partyB m n - partyB m n * ((partyB m n)ᵀ * X * partyB m n) := by
  rw [partyB_block]
  ext i j
  rcases i with i | i <;> simp [between, partyB, Matrix.mul_apply, one_apply, toBlocks₂₂, toBlocks₂₁, toBlocks₁₂]

/-- the traces of the two blocks add up to the trace -/
theorem trace_parts (X : Matrix (m ⊕ n) (m ⊕ n) ℝ) : trace ((partyA m n)ᵀ * X * partyA m n) + trace ((partyB m n)ᵀ * X * partyB m n) = trace X := by
  rw [partyA_block, partyB_block]
  simp [trace, toBlocks₁₁, toBlocks₂₂]

/-- Vᵀ(LᵀD L)V = (L V)ᵀD(L V) -/
theorem move_in (L D : Matrix n n ℝ) (V : Matrix n k ℝ) : Vᵀ * (Lᵀ * D * L) * V = (L * V)ᵀ * D * (L * V) := by
  rw [transpose_mul]; simp only [Matrix.mul_assoc]

/-- **A remainder.** Left side over right side is at most e to the power -½ tr Lᵀ(1 - ΓᵀΓ)L, where L is the part of (1 - Γ)⁻¹ between A and B. -/
theorem gaussian_sign_remainder (Γ : Matrix (m ⊕ n) (m ⊕ n) ℝ) (hΓ : Γᵀ = -Γ) (hc : (1 - Γᵀ * Γ).PosSemidef)
    (O : Matrix (m ⊕ n) (m ⊕ n) ℝ) (hO : O = (1 + Γ) * (1 - Γ)⁻¹) :
    det (1 - Γ) * det ((1 / 2 : ℝ) • (1 + O.toBlocks₁₁ * O.toBlocks₁₁ᵀ))
        * Real.exp (trace ((between (1 - Γ)⁻¹)ᵀ * (1 - Γᵀ * Γ) * between (1 - Γ)⁻¹) / 2)
      ≤ det (1 - Γ.toBlocks₁₁) * det (1 - Γ.toBlocks₂₂) := by
  have a := subspace_remainder hΓ hc partyA_orthonormal hO rfl
  have b := subspace_remainder hΓ hc partyB_orthonormal hO rfl
  have s := trace_parts ((between (1 - Γ)⁻¹)ᵀ * (1 - Γᵀ * Γ) * between (1 - Γ)⁻¹)
  rw [move_in, move_in] at s
  rw [← between_partyA, partyA_block, partyA_block, partyA_block, factor_comm] at a
  rw [← between_partyB, partyB_block, partyB_block, partyB_block, factor_eq (by rw [hO]; exact cayley_orthogonal hΓ)] at b
  have f := fischer (gram_posSemidef Γᵀ)
  rw [transpose_transpose, one_add_gram hΓ, det_mul, det_transpose] at f
  have t := hΓ
  rw [← fromBlocks_toBlocks Γ, fromBlocks_transpose, fromBlocks_neg, fromBlocks_inj] at t
  have pA := det_one_sub_pos t.1
  have pB := det_one_sub_pos t.2.2.2
  have jB : 0 ≤ det (1 + (Γᵀ * Γ).toBlocks₂₂) := by
    have := (block_posDef Γ (partyB m n)).det_pos.le; rwa [partyB_block] at this
  have q : 0 ≤ det ((1 / 2 : ℝ) • (1 + O.toBlocks₁₁ * O.toBlocks₁₁ᵀ)) := by
    rw [← factor_comm]; exact (factor_posDef _).det_pos.le
  rw [← s]
  generalize trace ((between (1 - Γ)⁻¹ * partyA m n)ᵀ * (1 - Γᵀ * Γ) * (between (1 - Γ)⁻¹ * partyA m n)) = ta at *
  generalize trace ((between (1 - Γ)⁻¹ * partyB m n)ᵀ * (1 - Γᵀ * Γ) * (between (1 - Γ)⁻¹ * partyB m n)) = tb at *
  generalize det ((1 / 2 : ℝ) • (1 + O.toBlocks₁₁ * O.toBlocks₁₁ᵀ)) = q' at *
  refine abs_le_of_sq_le_sq' ?_ (mul_pos pA pB).le |>.2
  have ex : Real.exp ((ta + tb) / 2) ^ 2 = Real.exp ta * Real.exp tb := by rw [← Real.exp_nat_mul, ← Real.exp_add]; congr 1; push_cast; ring
  calc _ = q' ^ 2 * (Real.exp ((ta + tb) / 2) ^ 2) * (det (1 - Γ) * det (1 - Γ)) := by ring
    _ ≤ q' ^ 2 * (Real.exp ((ta + tb) / 2) ^ 2) * (det (1 + (Γᵀ * Γ).toBlocks₁₁) * det (1 + (Γᵀ * Γ).toBlocks₂₂)) :=
        mul_le_mul_of_nonneg_left f (by positivity)
    _ = (q' * det (1 + (Γᵀ * Γ).toBlocks₁₁) * Real.exp ta) * (q' * det (1 + (Γᵀ * Γ).toBlocks₂₂) * Real.exp tb) := by rw [ex]; ring
    _ ≤ det (1 - Γ.toBlocks₁₁) ^ 2 * det (1 - Γ.toBlocks₂₂) ^ 2 := mul_le_mul a b (by positivity) (sq_nonneg _)
    _ = _ := by ring

-- Part E. The case of equality.

/-- 1 on A and -1 on B -/
def mirror (m n : Type*) [DecidableEq m] [DecidableEq n] : Matrix (m ⊕ n) (m ⊕ n) ℝ := fromBlocks 1 0 0 (-1)

/-- its square is 1 -/
theorem mirror_sq : mirror m n * mirror m n = 1 := by
  rw [mirror, fromBlocks_multiply, ← fromBlocks_one]; simp

/-- the part between A and B is half the difference of X and its mirror image -/
theorem two_between (X : Matrix (m ⊕ n) (m ⊕ n) ℝ) : (2 : ℝ) • between X = X - mirror m n * X * mirror m n := by
  conv_rhs => rw [← fromBlocks_toBlocks X]
  rw [mirror, between, fromBlocks_multiply, fromBlocks_multiply, sub_eq_add_neg, fromBlocks_neg, fromBlocks_add, fromBlocks_smul]
  simp [two_smul]

/-- if (1 - Γ) M = 1, then 1 - Γ times the part of M between A and B is the part of Γ between them times the mirror image of M -/
theorem between_inv {Γ M : Matrix (m ⊕ n) (m ⊕ n) ℝ} (h : (1 - Γ) * M = 1) :
    (1 - Γ) * between M = between Γ * (mirror m n * M * mirror m n) := by
  have f := mirror_sq (m := m) (n := n)
  have g : Γ * M = M - 1 := by rw [Matrix.sub_mul, Matrix.one_mul] at h; rw [← h]; abel
  have e : (2 : ℝ) • ((1 - Γ) * between M) = (2 : ℝ) • (between Γ * (mirror m n * M * mirror m n)) := by
    rw [← Matrix.mul_smul, two_between, ← Matrix.smul_mul, two_between, Matrix.mul_sub, h]
    have a : mirror m n * Γ * mirror m n * (mirror m n * M * mirror m n) = mirror m n * M * mirror m n - 1 := by
      calc _ = mirror m n * Γ * (mirror m n * mirror m n) * M * mirror m n := by simp only [Matrix.mul_assoc]
        _ = mirror m n * (Γ * M) * mirror m n := by rw [f, Matrix.mul_one]; simp only [Matrix.mul_assoc]
        _ = _ := by rw [g, Matrix.mul_sub, Matrix.sub_mul, Matrix.mul_one, f]
    rw [Matrix.sub_mul Γ, a, Matrix.sub_mul, Matrix.one_mul]
    abel
  exact smul_right_injective _ (two_ne_zero (α := ℝ)) e

/-- 1 - ΓᵀΓ is zero on the part of (1 - Γ)⁻¹ between A and B exactly if it is zero on the part of Γ between them -/
theorem between_zero_iff {Γ : Matrix (m ⊕ n) (m ⊕ n) ℝ} (hΓ : Γᵀ = -Γ) :
    (1 - Γᵀ * Γ) * between (1 - Γ)⁻¹ = 0 ↔ (1 - Γᵀ * Γ) * between Γ = 0 := by
  have u := (isUnit_iff_isUnit_det _).1 (isUnit_one_sub hΓ)
  have r : (1 - Γ) * (1 - Γ)⁻¹ = 1 := mul_nonsing_inv _ u
  have l : (1 - Γ)⁻¹ * (1 - Γ) = 1 := nonsing_inv_mul _ u
  have b := between_inv r
  have f := mirror_sq (m := m) (n := n)
  have c : (1 - Γᵀ * Γ) * (1 - Γ) = (1 - Γ) * (1 - Γᵀ * Γ) := by rw [hΓ]; noncomm_ring
  have k : (1 - Γ) * ((1 - Γᵀ * Γ) * between (1 - Γ)⁻¹) = (1 - Γᵀ * Γ) * between Γ * (mirror m n * (1 - Γ)⁻¹ * mirror m n) := by
    calc _ = (1 - Γ) * (1 - Γᵀ * Γ) * between (1 - Γ)⁻¹ := by rw [Matrix.mul_assoc]
      _ = (1 - Γᵀ * Γ) * ((1 - Γ) * between (1 - Γ)⁻¹) := by rw [← c, Matrix.mul_assoc]
      _ = _ := by rw [b, ← Matrix.mul_assoc]
  constructor
  · intro h
    rw [h, Matrix.mul_zero] at k
    have a : (mirror m n * (1 - Γ)⁻¹ * mirror m n) * (mirror m n * (1 - Γ) * mirror m n) = 1 := by
      calc _ = mirror m n * (1 - Γ)⁻¹ * (mirror m n * mirror m n) * (1 - Γ) * mirror m n := by simp only [Matrix.mul_assoc]
        _ = mirror m n * ((1 - Γ)⁻¹ * (1 - Γ)) * mirror m n := by rw [f, Matrix.mul_one]; simp only [Matrix.mul_assoc]
        _ = 1 := by rw [l, Matrix.mul_one, f]
    calc (1 - Γᵀ * Γ) * between Γ
        = (1 - Γᵀ * Γ) * between Γ * ((mirror m n * (1 - Γ)⁻¹ * mirror m n) * (mirror m n * (1 - Γ) * mirror m n)) := by rw [a, Matrix.mul_one]
      _ = 0 := by rw [← Matrix.mul_assoc, ← k, Matrix.zero_mul]
  · intro h
    rw [h, Matrix.zero_mul] at k
    calc (1 - Γᵀ * Γ) * between (1 - Γ)⁻¹ = (1 - Γ)⁻¹ * (1 - Γ) * ((1 - Γᵀ * Γ) * between (1 - Γ)⁻¹) := by rw [l, Matrix.one_mul]
      _ = 0 := by rw [Matrix.mul_assoc, k, Matrix.mul_zero]

/-- then ΓᵀΓ has no part between A and B -/
theorem gram_between_zero {Γ : Matrix (m ⊕ n) (m ⊕ n) ℝ} (hΓ : Γᵀ = -Γ) (h : (1 - Γᵀ * Γ) * between Γ = 0) : (Γᵀ * Γ).toBlocks₁₂ = 0 := by
  -- D is the symmetric matrix 1 - ΓᵀΓ with blocks a, b, bᵀ, d; the blocks of Γ are x, c, -cᵀ, w
  have tD : (1 - Γᵀ * Γ)ᵀ = 1 - Γᵀ * Γ := by rw [transpose_sub, transpose_one, transpose_mul, transpose_transpose]
  have e : 1 - Γᵀ * Γ = 1 + Γ * Γ := by rw [hΓ]; noncomm_ring
  have b1 : (1 - Γᵀ * Γ).toBlocks₁₂ = -(Γᵀ * Γ).toBlocks₁₂ := by ext i j; simp [toBlocks₁₂, one_apply]
  have b2 : (1 - Γᵀ * Γ).toBlocks₁₂ = Γ.toBlocks₁₁ * Γ.toBlocks₁₂ + Γ.toBlocks₁₂ * Γ.toBlocks₂₂ := by
    rw [e]; ext i j; simp [toBlocks₁₂, toBlocks₁₁, toBlocks₂₂, one_apply, Matrix.mul_apply]
  have t := hΓ
  have tD' := tD
  rw [← fromBlocks_toBlocks (1 - Γᵀ * Γ), fromBlocks_transpose, fromBlocks_inj] at tD'
  rw [← fromBlocks_toBlocks Γ, fromBlocks_transpose, fromBlocks_neg, fromBlocks_inj] at t
  rw [← fromBlocks_toBlocks (1 - Γᵀ * Γ), between, fromBlocks_multiply, ← fromBlocks_zero, fromBlocks_inj] at h
  obtain ⟨h1, -, -, h4⟩ := h
  rw [Matrix.mul_zero, zero_add] at h1
  rw [Matrix.mul_zero, add_zero] at h4
  rw [← neg_eq_zero, ← b1]
  have d2 := tD'.2.2.1
  generalize (1 - Γᵀ * Γ).toBlocks₁₂ = b at *
  generalize (1 - Γᵀ * Γ).toBlocks₂₁ = b' at *
  generalize Γ.toBlocks₁₂ = c at *
  generalize Γ.toBlocks₂₁ = c' at *
  generalize Γ.toBlocks₁₁ = x at *
  generalize Γ.toBlocks₂₂ = w at *
  have z : c * b' = 0 := by
    have y : (c * b')ᵀ = 0 := by rw [transpose_mul, ← d2, transpose_transpose, t.2.2.1, Matrix.mul_neg, h1, neg_zero]
    rw [← transpose_transpose (c * b'), y, transpose_zero]
  have g := gram_posSemidef bᵀ
  rw [transpose_transpose] at g
  have tr : trace (bᵀ * b) = 0 := by
    conv_lhs => rw [d2, b2]
    rw [Matrix.mul_add, trace_add, ← Matrix.mul_assoc, ← Matrix.mul_assoc, h4, Matrix.zero_mul, trace_zero, add_zero, trace_mul_comm,
      ← Matrix.mul_assoc, z, Matrix.zero_mul, trace_zero]
  have q := eq_zero_of_gram (M := bᵀ) (by rw [transpose_transpose]; exact eq_zero_of_trace g tr)
  rw [← transpose_transpose b, q, transpose_zero]

/-- the local bound is an equality if 1 - ΓᵀΓ is zero on W, the part of (1 - Γ)⁻¹ V outside the subspace -/
theorem subspace_equal {Γ : Matrix n n ℝ} (hΓ : Γᵀ = -Γ) {V : Matrix n k ℝ} (hV : Vᵀ * V = 1)
    {O : Matrix n n ℝ} (hO : O = (1 + Γ) * (1 - Γ)⁻¹) {W : Matrix n k ℝ} (hW : W = (1 - Γ)⁻¹ * V - V * (Vᵀ * (1 - Γ)⁻¹ * V))
    (h : (1 - Γᵀ * Γ) * W = 0) :
    det ((1 / 2 : ℝ) • (1 + (Vᵀ * O * V)ᵀ * (Vᵀ * O * V))) * det (1 + Vᵀ * (Γᵀ * Γ) * V) = det (1 - Vᵀ * Γ * V) ^ 2 := by
  have pJ := block_posDef Γ V
  have e := subspace_identity hΓ hV hO hW
  have vw : Vᵀ * W = 0 := by rw [hW, Matrix.mul_sub, ← Matrix.mul_assoc Vᵀ V, hV, Matrix.one_mul, Matrix.mul_assoc, sub_self]
  have b : Vᵀ * (Γᵀ * Γ) * W = 0 := by
    have : Γᵀ * Γ * W = W - (1 - Γᵀ * Γ) * W := by rw [Matrix.sub_mul, Matrix.one_mul]; abel
    rw [Matrix.mul_assoc, this, h, sub_zero, vw]
  rw [Matrix.mul_assoc Wᵀ, h, b, Matrix.mul_zero, Matrix.mul_zero, add_zero, sub_eq_zero] at e
  rw [← e, det_mul, det_mul, det_transpose, det_nonsing_inv, Ring.inverse_eq_inv']
  field_simp [pJ.det_pos.ne']; ring

/-- **Theorem 2, equality.** The two sides are equal exactly if 1 - ΓᵀΓ is zero on the part of Γ between A and B. -/
theorem gaussian_sign_zero (Γ : Matrix (m ⊕ n) (m ⊕ n) ℝ) (hΓ : Γᵀ = -Γ) (hc : (1 - Γᵀ * Γ).PosSemidef)
    (O : Matrix (m ⊕ n) (m ⊕ n) ℝ) (hO : O = (1 + Γ) * (1 - Γ)⁻¹) :
    det (1 - Γ) * det ((1 / 2 : ℝ) • (1 + O.toBlocks₁₁ * O.toBlocks₁₁ᵀ)) = det (1 - Γ.toBlocks₁₁) * det (1 - Γ.toBlocks₂₂)
      ↔ (1 - Γᵀ * Γ) * between Γ = 0 := by
  have t := hΓ
  rw [← fromBlocks_toBlocks Γ, fromBlocks_transpose, fromBlocks_neg, fromBlocks_inj] at t
  have pA := det_one_sub_pos t.1
  have pB := det_one_sub_pos t.2.2.2
  have pq : 0 < det ((1 / 2 : ℝ) • (1 + O.toBlocks₁₁ * O.toBlocks₁₁ᵀ)) := by rw [← factor_comm]; exact (factor_posDef _).det_pos
  have py := det_one_sub_pos hΓ
  rw [← between_zero_iff hΓ]
  constructor
  · intro e
    have r := gaussian_sign_remainder Γ hΓ hc O hO
    rw [← e] at r
    have p : ((between (1 - Γ)⁻¹)ᵀ * (1 - Γᵀ * Γ) * between (1 - Γ)⁻¹).PosSemidef := by
      have := sandwich hc (between (1 - Γ)⁻¹)ᵀ; rwa [transpose_transpose] at this
    have x : Real.exp (trace ((between (1 - Γ)⁻¹)ᵀ * (1 - Γᵀ * Γ) * between (1 - Γ)⁻¹) / 2) ≤ 1 := by
      by_contra h
      have := mul_lt_mul_of_pos_left (not_le.1 h) (mul_pos py pq)
      linarith
    have tr := Real.exp_le_one_iff.1 x
    have z := eq_zero_of_trace p (le_antisymm (by linarith) (trace_nonneg_of_psd p))
    have := mul_zero_of_sandwich hc (B := (between (1 - Γ)⁻¹)ᵀ) (by rwa [transpose_transpose])
    rwa [transpose_transpose] at this
  · intro h
    have g := gram_between_zero hΓ ((between_zero_iff hΓ).1 h)
    have a := subspace_equal hΓ partyA_orthonormal hO rfl (by rw [← between_partyA, ← Matrix.mul_assoc, h, Matrix.zero_mul])
    have b := subspace_equal hΓ partyB_orthonormal hO rfl (by rw [← between_partyB, ← Matrix.mul_assoc, h, Matrix.zero_mul])
    rw [partyA_block, partyA_block, partyA_block, factor_comm] at a
    rw [partyB_block, partyB_block, partyB_block, factor_eq (by rw [hO]; exact cayley_orthogonal hΓ)] at b
    have f : det (1 - Γ) * det (1 - Γ) = det (1 + (Γᵀ * Γ).toBlocks₁₁) * det (1 + (Γᵀ * Γ).toBlocks₂₂) := by
      have x := one_add_gram hΓ
      have y := congrArg det x
      rw [det_mul, det_transpose] at y
      rw [← y]
      conv_lhs => rw [← fromBlocks_toBlocks (Γᵀ * Γ), g, ← fromBlocks_one, fromBlocks_add, zero_add, det_fromBlocks_zero₁₂]
    refine (pow_left_inj₀ (mul_pos py pq).le (mul_pos pA pB).le two_ne_zero).1 ?_
    calc _ = (det (1 - Γ) * det (1 - Γ)) * det ((1 / 2 : ℝ) • (1 + O.toBlocks₁₁ * O.toBlocks₁₁ᵀ)) ^ 2 := by ring
      _ = (det ((1 / 2 : ℝ) • (1 + O.toBlocks₁₁ * O.toBlocks₁₁ᵀ)) * det (1 + (Γᵀ * Γ).toBlocks₁₁))
          * (det ((1 / 2 : ℝ) • (1 + O.toBlocks₁₁ * O.toBlocks₁₁ᵀ)) * det (1 + (Γᵀ * Γ).toBlocks₂₂)) := by rw [f]; ring
      _ = _ := by rw [a, b]; ring

-- Part F. Equality in the words of the note: the state is built from pairs.

/-- p is an orthogonal projection: symmetric, and p p = p -/
def Proj (p : Matrix m m ℝ) : Prop := pᵀ = p ∧ p * p = p

/-- the projection onto the range of c: it fixes c, and it is c times something -/
theorem range_projection (c : Matrix m n ℝ) : ∃ (p : Matrix m m ℝ) (r : Matrix n m ℝ), Proj p ∧ p * c = c ∧ p = c * r := by
  have hG := gram_posSemidef c
  set U : Matrix m m ℝ := (hG.1.eigenvectorUnitary : Matrix m m ℝ) with hU
  have u : star U * U = 1 := (Matrix.mem_unitaryGroup_iff').1 hG.1.eigenvectorUnitary.2
  have tU : (star U)ᵀ = U := by rw [star_eq_conjTranspose, conjTranspose_eq_transpose_of_trivial, transpose_transpose]
  have tU' : Uᵀ = star U := by rw [star_eq_conjTranspose, conjTranspose_eq_transpose_of_trivial]
  set d := hG.1.eigenvalues with hd
  have s : c * cᵀ = U * diagonal d * star U := hG.1.spectral_theorem
  let f : m → ℝ := fun i => if d i = 0 then 0 else 1
  let g : m → ℝ := fun i => if d i = 0 then 0 else (d i)⁻¹
  have m1 : ∀ a b : m → ℝ, (U * diagonal a * star U) * (U * diagonal b * star U) = U * diagonal (fun i => a i * b i) * star U := by
    intro a b
    calc _ = U * diagonal a * (star U * U) * diagonal b * star U := by simp only [Matrix.mul_assoc]
      _ = _ := by rw [u, Matrix.mul_one, Matrix.mul_assoc U, diagonal_mul_diagonal]
  have e1 : (fun i => d i * g i) = f := by funext i; by_cases h : d i = 0 <;> simp [f, g, h]
  have e2 : (fun i => f i * d i) = d := by funext i; by_cases h : d i = 0 <;> simp [f, h]
  have e3 : (fun i => f i * f i) = f := by funext i; by_cases h : d i = 0 <;> simp [f, h]
  have p1 : U * diagonal f * star U = c * (cᵀ * (U * diagonal g * star U)) := by
    rw [← Matrix.mul_assoc c, s, m1, e1]
  have p2 : (U * diagonal f * star U) * (c * cᵀ) = c * cᵀ := by
    rw [s, m1, e2]
  have p3 : Proj (U * diagonal f * star U) := by
    constructor
    · rw [transpose_mul, transpose_mul, tU, tU', diagonal_transpose, Matrix.mul_assoc]
    · rw [m1, e3]
  refine ⟨U * diagonal f * star U, cᵀ * (U * diagonal g * star U), p3, ?_, p1⟩
  generalize U * diagonal f * star U = p at *
  have z : (1 - p) * c = 0 := by
    apply eq_zero_of_gram
    rw [transpose_mul, Matrix.mul_assoc, ← Matrix.mul_assoc c, ← Matrix.mul_assoc, Matrix.sub_mul, p2, Matrix.one_mul, sub_self, Matrix.zero_mul]
  rw [Matrix.sub_mul, Matrix.one_mul, sub_eq_zero] at z
  exact z.symm

/-- an antisymmetric matrix that maps the range of c into itself commutes with the projection onto that range -/
theorem commute_range {x : Matrix m m ℝ} (hx : xᵀ = -x) {c : Matrix m n ℝ} {y : Matrix n n ℝ} (h : x * c = c * y)
    {p : Matrix m m ℝ} {r : Matrix n m ℝ} (hp : Proj p) (h1 : p * c = c) (h2 : p = c * r) : x * p = p * x := by
  have a : p * (x * p) = x * p := by
    have : x * p = c * (y * r) := by
      conv_lhs => rw [h2]
      rw [← Matrix.mul_assoc, h, Matrix.mul_assoc]
    rw [this, ← Matrix.mul_assoc, h1]
  have b := congrArg transpose a
  rw [transpose_mul, transpose_mul, hp.1, hx, Matrix.mul_neg, Matrix.neg_mul, neg_inj, Matrix.mul_assoc, a] at b
  exact b

/-- this says: Γ has a block with Γ² = -1 on a part p of A and a part q of B, and no part between A and B outside that block -/
theorem pairs_AB {Γ : Matrix (m ⊕ n) (m ⊕ n) ℝ} (hΓ : Γᵀ = -Γ) :
    (1 - Γᵀ * Γ) * between Γ = 0 ↔ ∃ (p : Matrix m m ℝ) (q : Matrix n n ℝ), Proj p ∧ Proj q ∧
      Γ * fromBlocks p 0 0 q = fromBlocks p 0 0 q * Γ ∧ Γ * Γ * fromBlocks p 0 0 q = -fromBlocks p 0 0 q ∧
      between Γ * fromBlocks p 0 0 q = between Γ := by
  have sq : 1 - Γᵀ * Γ = 1 + Γ * Γ := by rw [hΓ]; noncomm_ring
  constructor
  · intro h
    have g := gram_between_zero hΓ h
    rw [hΓ] at g
    rw [sq] at h
    obtain ⟨x, c, c', w, rfl⟩ : ∃ x c c' w, Γ = fromBlocks x c c' w := ⟨_, _, _, _, (fromBlocks_toBlocks Γ).symm⟩
    rw [fromBlocks_transpose, fromBlocks_neg, fromBlocks_inj] at hΓ
    obtain ⟨hx, hc, -, hw⟩ := hΓ
    have hc' : c' = -cᵀ := by rw [← transpose_transpose c', hc, transpose_neg]
    subst hc'
    have g1 : x * c = c * (-w) := by
      rw [fromBlocks_neg, fromBlocks_multiply, toBlocks_fromBlocks₁₂] at g
      rw [Matrix.mul_neg, ← sub_eq_zero, sub_neg_eq_add, ← neg_eq_zero, neg_add, ← Matrix.neg_mul, ← Matrix.neg_mul, g]
    have g2 : w * cᵀ = cᵀ * (-x) := by
      have := congrArg transpose g1
      rw [transpose_mul, transpose_mul, hx, transpose_neg, hw, neg_neg] at this
      exact this.symm
    obtain ⟨p, r, hp, p1, p2⟩ := range_projection c
    obtain ⟨q, s, hq, q1, q2⟩ := range_projection cᵀ
    have cq : c * q = c := by
      have := congrArg transpose q1
      rwa [transpose_mul, transpose_transpose, hq.1] at this
    have cp : cᵀ * p = cᵀ := by
      have := congrArg transpose p1
      rwa [transpose_mul, hp.1] at this
    have xp := commute_range hx g1 hp p1 p2
    have wq := commute_range hw g2 hq q1 q2
    refine ⟨p, q, hp, hq, ?_, ?_, ?_⟩
    · simp [fromBlocks_multiply, xp, wq, cq, p1, cp, q1]
    · have e : fromBlocks p 0 0 q = between (fromBlocks x c (-cᵀ) w) * fromBlocks 0 (-s) r 0 := by
        rw [p2, q2]; simp [between, fromBlocks_multiply]
      have z : (1 + fromBlocks x c (-cᵀ) w * fromBlocks x c (-cᵀ) w) * fromBlocks p 0 0 q = 0 := by
        rw [e, ← Matrix.mul_assoc, h, Matrix.zero_mul]
      rw [Matrix.add_mul, Matrix.one_mul] at z
      exact eq_neg_of_add_eq_zero_right z
    · simp [between, fromBlocks_multiply, cq, cp]
  · rintro ⟨p, q, hp, hq, -, h2, h3⟩
    have tE : (fromBlocks p 0 0 q)ᵀ = fromBlocks p 0 0 q := by rw [fromBlocks_transpose, hp.1, hq.1]; simp
    have tN : (between Γ)ᵀ = -between Γ := by
      have t := hΓ
      rw [← fromBlocks_toBlocks Γ, fromBlocks_transpose, fromBlocks_neg, fromBlocks_inj] at t
      rw [between, fromBlocks_transpose, fromBlocks_neg, t.2.1, t.2.2.1]; simp
    have e : fromBlocks p 0 0 q * between Γ = between Γ := by
      have := congrArg transpose h3
      rwa [transpose_mul, tE, tN, Matrix.mul_neg, neg_inj] at this
    rw [sq, ← e, ← Matrix.mul_assoc, Matrix.add_mul, Matrix.one_mul, h2, add_neg_cancel, Matrix.zero_mul]

/-- the matrix with p on A, q on B, r on C, and 0 between the parties -/
def parts (p : Matrix m m ℝ) (q : Matrix n n ℝ) (r : Matrix l l ℝ) : Matrix ((m ⊕ n) ⊕ l) ((m ⊕ n) ⊕ l) ℝ :=
  fromBlocks (fromBlocks p 0 0 q) 0 0 r

/-- **Built from pairs:** each party splits into two orthogonal parts, and G is a direct sum of a block on A and B, a block on A and C, and a block on B and C -/
def BuiltFromPairs (G : Matrix ((m ⊕ n) ⊕ l) ((m ⊕ n) ⊕ l) ℝ) : Prop :=
  ∃ (p : Matrix m m ℝ) (q : Matrix n n ℝ) (r : Matrix l l ℝ), Proj p ∧ Proj q ∧ Proj r ∧
    G * parts p q 0 = parts p q 0 * G ∧ G * parts (1 - p) 0 r = parts (1 - p) 0 r * G ∧ G * parts 0 (1 - q) (1 - r) = parts 0 (1 - q) (1 - r) * G

/-- a block matrix commutes with a block diagonal one exactly if the four pairs of blocks agree -/
theorem commute_blocks {a : Matrix k k ℝ} {b : Matrix k l ℝ} {c : Matrix l k ℝ} {d : Matrix l l ℝ} {e : Matrix k k ℝ} {r : Matrix l l ℝ} :
    fromBlocks a b c d * fromBlocks e 0 0 r = fromBlocks e 0 0 r * fromBlocks a b c d ↔ a * e = e * a ∧ b * r = e * b ∧ c * e = r * c ∧ d * r = r * d := by
  rw [fromBlocks_multiply, fromBlocks_multiply, fromBlocks_inj]; simp

/-- the three parts add up to everything -/
theorem parts_sum (p : Matrix m m ℝ) (q : Matrix n n ℝ) (r : Matrix l l ℝ) :
    parts 0 (1 - q) (1 - r) = 1 - parts p q 0 - parts (1 - p) 0 r := by
  ext i j
  rcases i with (i | i) | i <;> rcases j with (j | j) | j <;> simp [parts, one_apply]

/-- inside a pure state 1 - ΓᵀΓ is K Kᵀ, where K is the block between A ⊕ B and C -/
theorem pure_gram {Γ : Matrix k k ℝ} {K : Matrix k l ℝ} {Z : Matrix l l ℝ} (hΓ : Γᵀ = -Γ)
    (pure : fromBlocks Γ K (-Kᵀ) Z * fromBlocks Γ K (-Kᵀ) Z = -1) : 1 - Γᵀ * Γ = K * Kᵀ ∧ Γ * K + K * Z = 0 := by
  rw [fromBlocks_multiply, ← fromBlocks_one, fromBlocks_neg, fromBlocks_inj] at pure
  obtain ⟨h1, h2, -, -⟩ := pure
  constructor
  · rw [hΓ, Matrix.neg_mul, sub_neg_eq_add, eq_sub_of_add_eq h1, Matrix.mul_neg]; abel
  · simpa using h2

/-- for a pure state the criterion for equality says that the state is built from pairs -/
theorem pairs_iff (G : Matrix ((m ⊕ n) ⊕ l) ((m ⊕ n) ⊕ l) ℝ) (hG : Gᵀ = -G) (pure : G * G = -1) :
    (1 - G.toBlocks₁₁ᵀ * G.toBlocks₁₁) * between G.toBlocks₁₁ = 0 ↔ BuiltFromPairs G := by
  obtain ⟨Γ, K, K', Z, rfl⟩ : ∃ Γ K K' Z, G = fromBlocks Γ K K' Z := ⟨_, _, _, _, (fromBlocks_toBlocks G).symm⟩
  rw [fromBlocks_transpose, fromBlocks_neg, fromBlocks_inj] at hG
  obtain ⟨hΓ, hK, -, hZ⟩ := hG
  have hK' : K' = -Kᵀ := by rw [← transpose_transpose K', hK, transpose_neg]
  subst hK'
  rw [toBlocks_fromBlocks₁₁]
  obtain ⟨kk, gz⟩ := pure_gram hΓ pure
  constructor
  · intro h
    have g := gram_between_zero hΓ h
    obtain ⟨p, q, hp, hq, h1, h2, h3⟩ := (pairs_AB hΓ).1 h
    have tE : (fromBlocks p 0 0 q)ᵀ = fromBlocks p 0 0 q := by rw [fromBlocks_transpose, hp.1, hq.1]; simp
    -- C has no part in the block of A and B
    have ek : fromBlocks p 0 0 q * K = 0 := by
      apply eq_zero_of_gram
      rw [transpose_mul, tE, Matrix.mul_assoc, ← Matrix.mul_assoc K, ← kk, hΓ, Matrix.neg_mul, sub_neg_eq_add, Matrix.add_mul, Matrix.one_mul, h2,
        add_neg_cancel, Matrix.mul_zero]
    have ke : Kᵀ * fromBlocks p 0 0 q = 0 := by rw [← tE, ← transpose_mul, ek, transpose_zero]
    obtain ⟨x, c, c', w, rfl⟩ : ∃ x c c' w, Γ = fromBlocks x c c' w := ⟨_, _, _, _, (fromBlocks_toBlocks Γ).symm⟩
    obtain ⟨K1, K2, rfl⟩ : ∃ K1 K2, K = fromRows K1 K2 := ⟨_, _, (fromRows_toRows K).symm⟩
    have hx : xᵀ = -x := by rw [fromBlocks_transpose, fromBlocks_neg, fromBlocks_inj] at hΓ; exact hΓ.1
    have ek' := ek
    rw [fromBlocks_mul_fromRows, ← fromRows_zero] at ek'
    obtain ⟨e1, e2⟩ := fromRows_inj ek'
    rw [Matrix.zero_mul, add_zero] at e1
    rw [Matrix.zero_mul, zero_add] at e2
    have gz' := gz
    rw [fromBlocks_mul_fromRows, fromRows_mul, ← fromRows_zero] at gz'
    have h1' := h1
    have h3' := h3
    rw [fromBlocks_multiply, fromBlocks_multiply, fromBlocks_inj] at h1'
    rw [between, toBlocks_fromBlocks₁₂, toBlocks_fromBlocks₂₁, fromBlocks_multiply, fromBlocks_inj] at h3'
    simp only [Matrix.mul_zero, Matrix.zero_mul, add_zero, zero_add] at h1' h3'
    obtain ⟨xp, pc, -, -⟩ := h1'
    obtain ⟨-, cq, cp, -⟩ := h3'
    rw [cq] at pc
    -- the parts of C that are joined to A and to B are orthogonal
    have k12 : K2 * K1ᵀ = 0 := by
      have a : (fromRows K1 K2 * (fromRows K1 K2)ᵀ).toBlocks₁₂ = 0 := by
        rw [← kk]; ext i j
        have := congrFun (congrFun g i) j
        simp only [toBlocks₁₂, of_apply, zero_apply] at this ⊢
        rw [sub_apply, this]; simp
      rw [transpose_fromRows, fromRows_mul_fromCols, toBlocks_fromBlocks₁₂] at a
      rw [← transpose_transpose (K2 * K1ᵀ), transpose_mul, transpose_transpose, a, transpose_zero]
    have zk : Z * K1ᵀ = K1ᵀ * (-x) := by
      have a : x * K1 + c * K2 + K1 * Z = 0 := by
        ext i j; simpa using congrFun (congrFun gz' (Sum.inl i)) j
      rw [← cq, Matrix.mul_assoc, e2, Matrix.mul_zero, add_zero] at a
      have b := congrArg transpose (eq_neg_of_add_eq_zero_right a)
      rw [transpose_mul, hZ, transpose_neg, transpose_mul, hx, Matrix.neg_mul, Matrix.mul_neg, neg_neg] at b
      rw [Matrix.mul_neg, ← b, neg_neg]
    obtain ⟨r, s, hr, r1, r2⟩ := range_projection K1ᵀ
    have zr := commute_range hZ zk hr r1 r2
    have k1r : K1 * r = K1 := by
      have := congrArg transpose r1
      rwa [transpose_mul, transpose_transpose, hr.1] at this
    have k2r : K2 * r = 0 := by rw [r2, ← Matrix.mul_assoc, k12, Matrix.zero_mul]
    have rk2 : r * K2ᵀ = 0 := by rw [← hr.1, ← transpose_mul, k2r, transpose_zero]
    have k1p : K1ᵀ * p = 0 := by rw [← hp.1, ← transpose_mul, e1, transpose_zero]
    have c1 : fromBlocks (fromBlocks x c c' w) (fromRows K1 K2) (-(fromRows K1 K2)ᵀ) Z * parts p q 0
        = parts p q 0 * fromBlocks (fromBlocks x c c' w) (fromRows K1 K2) (-(fromRows K1 K2)ᵀ) Z := by
      rw [parts, commute_blocks]
      exact ⟨h1, by rw [ek, Matrix.mul_zero], by rw [Matrix.neg_mul, ke, neg_zero, Matrix.zero_mul], by rw [Matrix.mul_zero, Matrix.zero_mul]⟩
    have c2 : fromBlocks (fromBlocks x c c' w) (fromRows K1 K2) (-(fromRows K1 K2)ᵀ) Z * parts (1 - p) 0 r
        = parts (1 - p) 0 r * fromBlocks (fromBlocks x c c' w) (fromRows K1 K2) (-(fromRows K1 K2)ᵀ) Z := by
      rw [parts, commute_blocks, commute_blocks]
      refine ⟨⟨?_, ?_, ?_, ?_⟩, ?_, ?_, zr⟩
      · rw [Matrix.mul_sub, Matrix.sub_mul, xp, Matrix.mul_one, Matrix.one_mul]
      · rw [Matrix.mul_zero, Matrix.sub_mul, Matrix.one_mul, ← pc, sub_self]
      · rw [Matrix.zero_mul, Matrix.mul_sub, Matrix.mul_one, cp, sub_self]
      · rw [Matrix.mul_zero, Matrix.zero_mul]
      · rw [fromBlocks_mul_fromRows, fromRows_mul, k1r, k2r]
        simp [Matrix.sub_mul, e1]
      · rw [transpose_fromRows, Matrix.neg_mul, fromCols_mul_fromBlocks, Matrix.mul_neg, mul_fromCols, r1, rk2]
        simp [Matrix.mul_sub, k1p]
    refine ⟨p, q, r, hp, hq, hr, c1, c2, ?_⟩
    rw [parts_sum p q r, Matrix.mul_sub, Matrix.mul_sub, Matrix.sub_mul, Matrix.sub_mul, c1, c2, Matrix.mul_one, Matrix.one_mul]
  · rintro ⟨p, q, r, hp, hq, -, c1, c2, -⟩
    rw [parts, commute_blocks] at c1 c2
    obtain ⟨h1, -, ke, -⟩ := c1
    obtain ⟨f1, -, -, -⟩ := c2
    rw [Matrix.neg_mul, Matrix.zero_mul, neg_eq_zero] at ke
    refine (pairs_AB hΓ).2 ⟨p, q, hp, hq, h1, ?_, ?_⟩
    · have a : (1 - Γᵀ * Γ) * fromBlocks p 0 0 q = 0 := by rw [kk, Matrix.mul_assoc, ke, Matrix.mul_zero]
      rw [hΓ, Matrix.neg_mul, sub_neg_eq_add, Matrix.add_mul, Matrix.one_mul] at a
      exact eq_neg_of_add_eq_zero_right a
    · obtain ⟨x, c, c', w, rfl⟩ : ∃ x c c' w, Γ = fromBlocks x c c' w := ⟨_, _, _, _, (fromBlocks_toBlocks Γ).symm⟩
      rw [commute_blocks] at h1 f1
      have pc : p * c = c := by
        have := f1.2.1; rw [Matrix.mul_zero, Matrix.sub_mul, Matrix.one_mul] at this; exact (sub_eq_zero.1 this.symm).symm
      have cp : c' * p = c' := by
        have := f1.2.2.1; rw [Matrix.zero_mul, Matrix.mul_sub, Matrix.mul_one] at this; exact (sub_eq_zero.1 this).symm
      have cq : c * q = c := by rw [h1.2.1, pc]
      rw [between, toBlocks_fromBlocks₁₂, toBlocks_fromBlocks₂₁, fromBlocks_multiply]
      simp [cq, cp]

/-- **Theorem 2 for the whole state.** G is the covariance of a pure state of A, B and C. The bound holds, with equality exactly if the state is built from pairs. -/
theorem gaussian_sign_pure (G : Matrix ((m ⊕ n) ⊕ l) ((m ⊕ n) ⊕ l) ℝ) (hG : Gᵀ = -G) (pure : G * G = -1)
    (Γ : Matrix (m ⊕ n) (m ⊕ n) ℝ) (hΓ : Γ = G.toBlocks₁₁) (O : Matrix (m ⊕ n) (m ⊕ n) ℝ) (hO : O = (1 + Γ) * (1 - Γ)⁻¹) :
    det (1 - Γ) * det ((1 / 2 : ℝ) • (1 + O.toBlocks₁₁ * O.toBlocks₁₁ᵀ)) ≤ det (1 - Γ.toBlocks₁₁) * det (1 - Γ.toBlocks₂₂) ∧
    (det (1 - Γ) * det ((1 / 2 : ℝ) • (1 + O.toBlocks₁₁ * O.toBlocks₁₁ᵀ)) = det (1 - Γ.toBlocks₁₁) * det (1 - Γ.toBlocks₂₂) ↔ BuiltFromPairs G) := by
  have p := pairs_iff G hG pure
  rw [← hΓ] at p
  have a : Γᵀ = -Γ ∧ (1 - Γᵀ * Γ).PosSemidef := by
    subst hΓ
    obtain ⟨Γ, K, K', Z, rfl⟩ : ∃ Γ K K' Z, G = fromBlocks Γ K K' Z := ⟨_, _, _, _, (fromBlocks_toBlocks G).symm⟩
    rw [fromBlocks_transpose, fromBlocks_neg, fromBlocks_inj] at hG
    have hK' : K' = -Kᵀ := by rw [← transpose_transpose K', hG.2.1, transpose_neg]
    subst hK'
    rw [toBlocks_fromBlocks₁₁]
    exact ⟨hG.1, by rw [(pure_gram hG.1 pure).1]; exact gram_posSemidef K⟩
  exact ⟨gaussian_sign Γ a.1 a.2 O hO, (gaussian_sign_zero Γ a.1 a.2 O hO).trans p⟩

end Obelisk

#print axioms Obelisk.gaussian_sign
#print axioms Obelisk.gaussian_sign_zero
#print axioms Obelisk.gaussian_sign_pure
