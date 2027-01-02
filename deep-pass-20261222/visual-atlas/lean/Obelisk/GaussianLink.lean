/-
  The link between the short proof and the older one, for three parties, as a statement about real matrices. Agent-written. Lean 4.15.0 with Mathlib v4.15.0.
  G is the covariance of a pure state of A, B and C. D is the part of G inside the parties, and F is the rest (GaussianReal.lean).
  Γ is the block of G on A and B, and O = (1 + Γ)(1 - Γ)⁻¹ (GaussianSharp.lean). X_A is the block of X that belongs to A, and |A| is the number of Majorana operators of A.
  Proved here: det (DᵀD + ½FᵀF) is the square of 2^(-|A| - |B|) · det (1 - Γ)² · det ½(1 + O_A O_Aᵀ). With Theorem 1 of GAUSSIAN.md this is Z².
  Proved here: let r be det (1 - Γ_A) · det (1 - Γ_B) over det (1 - Γ) · det ½(1 + O_A O_Aᵀ), the quotient in GaussianSharp.lean. Then the quotient in GaussianReal.lean is r².
  For the matrix 1 - H² of GaussianCloud.lean, with |N| copies and any choice of the matrices γ, the quotient is r to the power 2|N|.
  What follows: a second proof of the sharp bound of GaussianSharp.lean, and the same bound with 4 in place of 8 if A is maximally mixed.
  It also follows that the state is built from pairs exactly if G_AC G_CB, G_CB G_BA and G_CA G_AB are all 0.
  Not in this file: Theorem 1 (a) of GAUSSIAN.md, which writes r with the contraction Z and the purities.
  The proof in short. Put s = √2. Then 6(DᵀD + ½FᵀF) is the Gram matrix of s + 2D - F. Take the Schur complement S of this matrix on C.
  Call Γ' the mirror image of Γ: the blocks between A and B change their sign. In the same way O' is the mirror image of O.
  Then (s - 2Γ) S = 3(1 - Γ) Y (1 - Γ'), where Y = ½(1 - s/2) O + ½(1 + s/2) O'. And Y Oᵀ is a diagonal matrix plus a part of low rank, so det Y = det ½(1 + O_A O_Aᵀ).
  Last, det (s - 2Γ) and det (s + 2G_CC) differ only by a power of 6.
  For K Kᵀ and KᵀK have the same eigenvalues up to zeros, where K is the block of G between A, B on one side and C on the other.
-/
import Mathlib
import Obelisk.GaussianMixed

set_option linter.unusedSectionVars false

open Matrix

namespace Obelisk

variable {m n l k N : Type*} [Fintype m] [Fintype n] [Fintype l] [Fintype k] [Fintype N]
  [DecidableEq m] [DecidableEq n] [DecidableEq l] [DecidableEq k] [DecidableEq N]

-- Part A. An orthogonal matrix and its mirror image.

/-- **A mean of O and its mirror image.** O is a rotation, the columns of E are an orthonormal basis of a subspace, and τ is the reflection that fixes this subspace. With t² = ½ the determinant of
½(1 - t) O + ½(1 + t) τ O τ is det ½(1 + T Tᵀ), where T = Eᵀ O E is the block of O on the subspace. -/
theorem mean_det {O : Matrix k k ℝ} (hO : Oᵀ * O = 1) (dO : det O = 1) {E : Matrix k m ℝ} (hE : Eᵀ * E = 1) {τ : Matrix k k ℝ} (hτ : τ = (2 : ℝ) • (E * Eᵀ) - 1)
    {t : ℝ} (ht : t * t = 1 / 2) :
    det (((1 - t) / 2) • O + ((1 + t) / 2) • (τ * O * τ)) = det ((1 / 2 : ℝ) • (1 + (Eᵀ * O * E) * (Eᵀ * O * E)ᵀ)) := by
  have t0 : t ≠ 0 := fun h => by rw [h] at ht; norm_num at ht
  have hO' : O * Oᵀ = 1 := mul_eq_one_comm.1 hO
  obtain ⟨P, hP⟩ : ∃ P, P = E * Eᵀ := ⟨_, rfl⟩
  have pp : P * P = P := by
    calc P * P = E * (Eᵀ * E) * Eᵀ := by rw [hP]; simp only [Matrix.mul_assoc]
      _ = P := by rw [hE, Matrix.mul_one, hP]
  rw [← hP] at hτ
  -- times Oᵀ: a diagonal matrix A and a part of low rank, with F = O E
  obtain ⟨F, hF⟩ : ∃ F, F = O * E := ⟨_, rfl⟩
  obtain ⟨A, hA⟩ : ∃ A, A = 1 - (1 + t) • P := ⟨_, rfl⟩
  have ff : Fᵀ * F = 1 := by
    calc Fᵀ * F = Eᵀ * (Oᵀ * O) * E := by rw [hF, transpose_mul]; simp only [Matrix.mul_assoc]
      _ = 1 := by rw [hO, Matrix.mul_one, hE]
  have e1 : (((1 - t) / 2) • O + ((1 + t) / 2) • (τ * O * τ)) * Oᵀ = A + ((1 + t) • (τ * F)) * Fᵀ := by
    have : O * τ * Oᵀ = (2 : ℝ) • (F * Fᵀ) - 1 := by
      rw [hτ, Matrix.mul_sub, Matrix.sub_mul, Matrix.mul_one, hO', Matrix.mul_smul, Matrix.smul_mul, hF, hP, transpose_mul]; simp only [Matrix.mul_assoc]
    rw [Matrix.add_mul, Matrix.smul_mul, Matrix.smul_mul, hO', Matrix.mul_assoc τ, Matrix.mul_assoc τ, this, Matrix.mul_sub, Matrix.mul_one, Matrix.smul_mul, Matrix.mul_smul,
      Matrix.mul_assoc τ, hA]
    nth_rewrite 2 [hτ]
    module
  have dA : det A = (-t) ^ Fintype.card m := by
    rw [hA, hP, ← Matrix.smul_mul, det_one_sub_mul_comm, Matrix.mul_smul, hE, show (1 : Matrix m m ℝ) - (1 + t) • 1 = (-t) • 1 by module, det_smul, det_one, mul_one]
  have uA : IsUnit (det A) := by rw [dA]; exact isUnit_iff_ne_zero.2 (pow_ne_zero _ (neg_ne_zero.2 t0))
  have iA : A⁻¹ = 1 + (-(1 + t) / t) • P := by
    apply inv_eq_right_inv
    rw [hA]
    simp only [Matrix.sub_mul, Matrix.mul_add, Matrix.one_mul, Matrix.mul_one, Matrix.smul_mul, Matrix.mul_smul, pp, smul_smul]
    have : (-(1 + t) / t) - ((1 + t) + (1 + t) * (-(1 + t) / t)) = 0 := by field_simp; ring
    calc _ = (1 : Matrix k k ℝ) + ((-(1 + t) / t) - ((1 + t) + (1 + t) * (-(1 + t) / t))) • P := by module
      _ = 1 := by rw [this, zero_smul, add_zero]
  have e2 : 1 + Fᵀ * A⁻¹ * ((1 + t) • (τ * F)) = (-t) • (1 + (Eᵀ * O * E)ᵀ * (Eᵀ * O * E)) := by
    have a : (1 + (-(1 + t) / t) • P) * τ = (2 + -(1 + t) / t) • P - 1 := by
      rw [hτ]
      simp only [Matrix.mul_sub, Matrix.add_mul, Matrix.one_mul, Matrix.mul_one, Matrix.smul_mul, Matrix.mul_smul, pp]
      module
    have g : Fᵀ * P * F = (Eᵀ * O * E)ᵀ * (Eᵀ * O * E) := by rw [hF, hP]; simp only [transpose_mul, transpose_transpose, Matrix.mul_assoc]
    have c : (1 + t) * (2 + -(1 + t) / t) = -t := by field_simp; linear_combination (2 : ℝ) * ht
    have b : Fᵀ * (1 + (-(1 + t) / t) • P) * ((1 + t) • (τ * F)) = (1 + t) • (Fᵀ * ((1 + (-(1 + t) / t) • P) * τ) * F) := by
      rw [Matrix.mul_smul]; simp only [Matrix.mul_assoc]
    rw [iA, b, a, Matrix.mul_sub, Matrix.sub_mul, Matrix.mul_one, ff, Matrix.mul_smul, Matrix.smul_mul, g, smul_sub, smul_smul, c]
    module
  have s : t ^ Fintype.card m * t ^ Fintype.card m = (1 / 2) ^ Fintype.card m := by rw [← mul_pow, ht]
  calc _ = det ((((1 - t) / 2) • O + ((1 + t) / 2) • (τ * O * τ)) * Oᵀ) := by rw [det_mul, det_transpose, dO, mul_one]
    _ = (-t) ^ Fintype.card m * ((-t) ^ Fintype.card m * det (1 + (Eᵀ * O * E)ᵀ * (Eᵀ * O * E))) := by rw [e1, det_add_mul _ _ uA, e2, dA, det_smul]
    _ = det ((1 / 2 : ℝ) • (1 + (Eᵀ * O * E)ᵀ * (Eᵀ * O * E))) := by
        rw [det_smul, ← mul_assoc, ← mul_pow, neg_mul_neg, mul_pow, s]
    _ = _ := factor_comm _

-- Part B. The determinant of DᵀD + ½FᵀF.

/-- Sylvester's identity: K Kᵀ and KᵀK have the same eigenvalues, up to zeros -/
theorem swap_det (K : Matrix k l ℝ) {x : ℝ} (hx : x ≠ 0) (y : ℝ) :
    x ^ Fintype.card l * det (x • 1 - y • (K * Kᵀ)) = x ^ Fintype.card k * det (x • 1 - y • (Kᵀ * K)) := by
  have e1 : x • 1 - y • (K * Kᵀ) = x • (1 - ((y / x) • K) * Kᵀ) := by
    rw [smul_sub, Matrix.smul_mul, smul_smul, mul_div_cancel₀ _ hx]
  have e2 : x • 1 - y • (Kᵀ * K) = x • (1 - Kᵀ * ((y / x) • K)) := by
    rw [smul_sub, Matrix.mul_smul, smul_smul, mul_div_cancel₀ _ hx]
  rw [e1, e2, det_smul, det_smul, det_one_sub_mul_comm]
  ring

/-- for an antisymmetric X and s² = 2 the square of det (s + 2X) is det (2 + 4 XᵀX) -/
theorem shifted_det {X : Matrix k k ℝ} (hX : Xᵀ = -X) {s : ℝ} (hs : s * s = 2) :
    det (s • 1 + (2 : ℝ) • X) ^ 2 = det ((2 : ℝ) • 1 + (4 : ℝ) • (Xᵀ * X)) := by
  have e : (s • 1 + (2 : ℝ) • X)ᵀ * (s • 1 + (2 : ℝ) • X) = (2 : ℝ) • 1 + (4 : ℝ) • (Xᵀ * X) := by
    rw [transpose_add, transpose_smul, transpose_smul, transpose_one, hX]
    simp only [Matrix.add_mul, Matrix.mul_add, Matrix.smul_mul, Matrix.mul_smul, Matrix.one_mul, Matrix.mul_one, Matrix.neg_mul, smul_add, smul_neg, smul_smul, hs]
    module
  rw [← e, det_mul, det_transpose, sq]

/-- and det (s + 2X) is not 0 -/
theorem shifted_ne {X : Matrix k k ℝ} (hX : Xᵀ = -X) {s : ℝ} (hs : s * s = 2) : det (s • 1 + (2 : ℝ) • X) ≠ 0 := by
  have a := shifted_det hX hs
  have b : 0 < det ((2 : ℝ) • 1 + (4 : ℝ) • (Xᵀ * X)) := by
    have g := gram_posSemidef Xᵀ
    rw [transpose_transpose] at g
    exact ((smul_posDef (PosDef.one (n := k) (R := ℝ)) (show (0 : ℝ) < 2 by norm_num)).add_posSemidef (smul_posSemidef g (by norm_num))).det_pos
  intro z
  rw [z] at a
  norm_num at a
  exact b.ne a

/-- the mirror image of Γ: the blocks between A and B change their sign -/
theorem mirror_blocks (Γ : Matrix (m ⊕ n) (m ⊕ n) ℝ) : mirror m n * Γ * mirror m n = fromBlocks Γ.toBlocks₁₁ (-Γ.toBlocks₁₂) (-Γ.toBlocks₂₁) Γ.toBlocks₂₂ := by
  conv_lhs => rw [← fromBlocks_toBlocks Γ]
  simp [mirror, fromBlocks_multiply]

/-- s + 2D - F as a block matrix, with the mirror image of Γ -/
theorem shifted_blocks (Γ : Matrix (m ⊕ n) (m ⊕ n) ℝ) (K : Matrix (m ⊕ n) l ℝ) (Z : Matrix l l ℝ) (s : ℝ) :
    s • 1 + ((2 : ℝ) • inside party (fromBlocks Γ K (-Kᵀ) Z) - (fromBlocks Γ K (-Kᵀ) Z - inside party (fromBlocks Γ K (-Kᵀ) Z)))
      = fromBlocks (s • 1 + (1 / 2 : ℝ) • Γ + (3 / 2 : ℝ) • (mirror m n * Γ * mirror m n)) (-K) Kᵀ (s • 1 + (2 : ℝ) • Z) := by
  rw [mirror_blocks]
  have pA : ∀ i, party (Sum.inl (Sum.inl i) : (m ⊕ n) ⊕ l) = 0 := fun _ => rfl
  have pB : ∀ i, party (Sum.inl (Sum.inr i) : (m ⊕ n) ⊕ l) = 1 := fun _ => rfl
  have pC : ∀ i, party (Sum.inr i : (m ⊕ n) ⊕ l) = 2 := fun _ => rfl
  ext i j
  rcases i with (i | i) | i <;> rcases j with (j | j) | j <;>
    simp [inside, pA, pB, pC, one_apply, toBlocks₁₁, toBlocks₁₂, toBlocks₂₁, toBlocks₂₂] <;> ring

/-- det O = 1 for O = (1 + Γ)(1 - Γ)⁻¹ -/
theorem cayley_det {Γ : Matrix k k ℝ} (hΓ : Γᵀ = -Γ) : det ((1 + Γ) * (1 - Γ)⁻¹) = 1 := by
  have p := det_one_sub_pos hΓ
  have t : det (1 + Γ) = det (1 - Γ) := by rw [← det_transpose, transpose_add, transpose_one, hΓ, ← sub_eq_add_neg]
  rw [det_mul, det_nonsing_inv, Ring.inverse_eq_inv', t, mul_inv_cancel₀ p.ne']

/-- **The determinant of DᵀD + ½FᵀF.** Γ is the covariance of A and B, and O = (1 + Γ)(1 - Γ)⁻¹.
The determinant is the square of 2^(-|A| - |B|) · det (1 - Γ)² · det ½(1 + O_A O_Aᵀ). -/
theorem pairSum_det {Γ : Matrix (m ⊕ n) (m ⊕ n) ℝ} {K : Matrix (m ⊕ n) l ℝ} {Z : Matrix l l ℝ} (hΓ : Γᵀ = -Γ) (hZ : Zᵀ = -Z)
    (pure : fromBlocks Γ K (-Kᵀ) Z * fromBlocks Γ K (-Kᵀ) Z = -1) {O : Matrix (m ⊕ n) (m ⊕ n) ℝ} (hO : O = (1 + Γ) * (1 - Γ)⁻¹) :
    det (pairSum party (fromBlocks Γ K (-Kᵀ) Z))
      = ((1 / 2) ^ Fintype.card (m ⊕ n) * det (1 - Γ) ^ 2 * det ((1 / 2 : ℝ) • (1 + O.toBlocks₁₁ * O.toBlocks₁₁ᵀ))) ^ 2 := by
  obtain ⟨t, ht⟩ : ∃ t : ℝ, t * t = 1 / 2 := ⟨√(1 / 2), Real.mul_self_sqrt (by norm_num)⟩
  have hs : (2 * t) * (2 * t) = 2 := by linear_combination 4 * ht
  have hG : (fromBlocks Γ K (-Kᵀ) Z)ᵀ = -fromBlocks Γ K (-Kᵀ) Z := by rw [fromBlocks_transpose, fromBlocks_neg, hΓ, hZ]; simp
  obtain ⟨kk, gz⟩ := pure_gram hΓ pure
  have kk' : 1 - Zᵀ * Z = Kᵀ * K := by
    rw [fromBlocks_multiply, ← fromBlocks_one, fromBlocks_neg, fromBlocks_inj] at pure
    rw [hZ, Matrix.neg_mul, sub_neg_eq_add, eq_sub_of_add_eq' pure.2.2.2, Matrix.neg_mul]; abel
  have gram := congrArg det (pairSum_gram (f := party) hG pure hs)
  rw [det_mul, det_transpose, det_smul, shifted_blocks] at gram
  -- the Schur complement on C
  have nZ := shifted_ne hZ hs
  have uZ : IsUnit (det ((2 * t) • 1 + (2 : ℝ) • Z)) := isUnit_iff_ne_zero.2 nZ
  letI i := ((isUnit_iff_isUnit_det _).2 uZ).invertible
  rw [det_fromBlocks₂₂, invOf_eq_nonsing_inv, Matrix.neg_mul, Matrix.neg_mul, sub_neg_eq_add] at gram
  obtain ⟨U, hU⟩ : ∃ U, U = (2 * t) • 1 + (1 / 2 : ℝ) • Γ + (3 / 2 : ℝ) • (mirror m n * Γ * mirror m n) + K * ((2 * t) • 1 + (2 : ℝ) • Z)⁻¹ * Kᵀ := ⟨_, rfl⟩
  rw [← hU] at gram
  clear i
  -- times s - 2Γ it is a mean of O and its mirror image
  have tau : mirror m n * mirror m n = 1 := mirror_sq
  have o1 : (1 - Γ) * O = 1 + Γ := by
    have u := (isUnit_iff_isUnit_det _).1 (isUnit_one_sub hΓ)
    have g : (1 - Γ) * (1 + Γ) = (1 + Γ) * (1 - Γ) := by noncomm_ring
    rw [hO, ← Matrix.mul_assoc, g, Matrix.mul_assoc, mul_nonsing_inv _ u, Matrix.mul_one]
  have o2 : O * (1 - Γ) = 1 + Γ := by
    have u := (isUnit_iff_isUnit_det _).1 (isUnit_one_sub hΓ)
    rw [hO, Matrix.mul_assoc, nonsing_inv_mul _ u, Matrix.mul_one]
  have c : ((2 * t) • 1 + (2 : ℝ) • -Γ) * K = K * ((2 * t) • 1 + (2 : ℝ) • Z) := by
    simp only [Matrix.add_mul, Matrix.mul_add, Matrix.smul_mul, Matrix.mul_smul, Matrix.one_mul, Matrix.mul_one, Matrix.neg_mul, eq_neg_of_add_eq_zero_left gz, neg_neg]
  have main : ((2 * t) • 1 + (2 : ℝ) • -Γ) * U
      = (3 : ℝ) • ((1 - Γ) * (((1 - t) / 2) • O + ((1 + t) / 2) • (mirror m n * O * mirror m n)) * (1 - mirror m n * Γ * mirror m n)) := by
    have l : ((2 * t) • 1 + (2 : ℝ) • -Γ) * (K * ((2 * t) • 1 + (2 : ℝ) • Z)⁻¹ * Kᵀ) = 1 + Γ * Γ := by
      calc _ = (((2 * t) • 1 + (2 : ℝ) • -Γ) * K) * ((2 * t) • 1 + (2 : ℝ) • Z)⁻¹ * Kᵀ := by simp only [Matrix.mul_assoc]
        _ = _ := by rw [c, Matrix.mul_assoc K, mul_nonsing_inv _ uZ, Matrix.mul_one, ← kk, hΓ, Matrix.neg_mul, sub_neg_eq_add]
    have r : mirror m n * O * mirror m n * (1 - mirror m n * Γ * mirror m n) = 1 + mirror m n * Γ * mirror m n := by
      calc _ = mirror m n * (O * (1 - Γ)) * mirror m n + mirror m n * O * (1 - mirror m n * mirror m n) * Γ * mirror m n := by noncomm_ring
        _ = mirror m n * (1 + Γ) * mirror m n := by rw [tau, o2, sub_self]; simp
        _ = _ := by rw [Matrix.mul_add, Matrix.add_mul, Matrix.mul_one, tau]
    have r' : (1 - Γ) * (((1 - t) / 2) • O + ((1 + t) / 2) • (mirror m n * O * mirror m n)) * (1 - mirror m n * Γ * mirror m n)
        = ((1 - t) / 2) • ((1 + Γ) * (1 - mirror m n * Γ * mirror m n)) + ((1 + t) / 2) • ((1 - Γ) * (1 + mirror m n * Γ * mirror m n)) := by
      rw [Matrix.mul_add, Matrix.add_mul, Matrix.mul_smul, Matrix.mul_smul, Matrix.smul_mul, Matrix.smul_mul, o1, Matrix.mul_assoc (1 - Γ), r]
    rw [hU, Matrix.mul_add, l, r']
    generalize mirror m n * Γ * mirror m n = Γ'
    simp only [Matrix.add_mul, Matrix.mul_add, Matrix.sub_mul, Matrix.mul_sub, Matrix.smul_mul, Matrix.mul_smul, Matrix.one_mul, Matrix.mul_one, Matrix.neg_mul, smul_add, smul_neg, smul_smul, hs]
    module
  have dm : det (1 - mirror m n * Γ * mirror m n) = det (1 - Γ) := by
    have e : 1 - mirror m n * Γ * mirror m n = mirror m n * (1 - Γ) * mirror m n := by rw [Matrix.mul_sub, Matrix.sub_mul, Matrix.mul_one, tau]
    have d := congrArg det tau
    rw [det_mul, det_one] at d
    rw [e, det_mul, det_mul, mul_right_comm, d, one_mul]
  have oo : Oᵀ * O = 1 := by rw [hO]; exact cayley_orthogonal hΓ
  have od : det O = 1 := by rw [hO]; exact cayley_det hΓ
  have dX := mean_det oo od partyA_orthonormal (τ := mirror m n) (by
    ext i j
    rcases i with i | i <;> rcases j with j | j <;> simp [mirror, partyA, mul_apply, one_apply]
    split_ifs <;> norm_num) ht
  rw [partyA_block] at dX
  have e1 := congrArg det main
  rw [det_mul, det_smul, det_mul, det_mul, dX, dm] at e1
  -- the two sides of the cut have the same eigenvalues
  have e2 : 6 ^ Fintype.card l * det ((2 * t) • 1 + (2 : ℝ) • -Γ) ^ 2 = 6 ^ Fintype.card (m ⊕ n) * det ((2 * t) • 1 + (2 : ℝ) • Z) ^ 2 := by
    rw [shifted_det (by rw [transpose_neg, hΓ]) hs, shifted_det hZ hs, transpose_neg, neg_mul_neg]
    have a1 : (2 : ℝ) • 1 + (4 : ℝ) • (Γᵀ * Γ) = (6 : ℝ) • 1 - (4 : ℝ) • (K * Kᵀ) := by rw [← kk]; module
    have a2 : (2 : ℝ) • 1 + (4 : ℝ) • (Zᵀ * Z) = (6 : ℝ) • 1 - (4 : ℝ) • (Kᵀ * K) := by rw [← kk']; module
    rw [a1, a2]
    exact swap_det K (by norm_num) 4
  have nΓ := shifted_ne (X := -Γ) (by rw [transpose_neg, hΓ]) hs
  rw [Fintype.card_sum (α := m ⊕ n), pow_add] at gram
  have p6 : ∀ r : ℕ, (0 : ℝ) < 6 ^ r := fun r => by positivity
  have h3 : ((3 : ℝ) ^ Fintype.card (m ⊕ n)) = 6 ^ Fintype.card (m ⊕ n) * (1 / 2) ^ Fintype.card (m ⊕ n) := by rw [← mul_pow]; norm_num
  rw [h3] at e1
  have pl := p6 (Fintype.card l)
  have pv := p6 (Fintype.card (m ⊕ n))
  generalize (6 : ℝ) ^ Fintype.card l = x at *
  generalize (6 : ℝ) ^ Fintype.card (m ⊕ n) = y at *
  generalize (1 / 2 : ℝ) ^ Fintype.card (m ⊕ n) = h at *
  generalize det (pairSum party (fromBlocks Γ K (-Kᵀ) Z)) = r at *
  generalize det ((1 / 2 : ℝ) • (1 + O.toBlocks₁₁ * O.toBlocks₁₁ᵀ)) = q at *
  generalize det (1 - Γ) = g at *
  generalize det ((2 * t) • 1 + (2 : ℝ) • -Γ) = d at *
  generalize det ((2 * t) • 1 + (2 : ℝ) • Z) = e at *
  generalize det U = u at *
  have nn : x * y ^ 2 * d ^ 2 ≠ 0 := by positivity
  refine mul_left_cancel₀ nn ?_
  calc x * y ^ 2 * d ^ 2 * r = y * d ^ 2 * (y * x * r) := by ring
    _ = y * d ^ 2 * (e * u * (e * u)) := by rw [gram]
    _ = (y * e ^ 2) * (d * u) ^ 2 := by ring
    _ = (x * d ^ 2) * (y * h * (g * q * g)) ^ 2 := by rw [e1, e2]
    _ = _ := by ring

-- Part C. The link.

/-- **The determinant in the notation of GaussianSharp.lean.** G is the covariance of a pure state of A, B and C, Γ is its block on A and B, and O = (1 + Γ)(1 - Γ)⁻¹.
D is the part of G inside the parties, and F is the rest. |A| and |B| are the numbers of Majorana operators of A and of B.
Then det (DᵀD + ½FᵀF) is the square of 2^(-|A| - |B|) · det (1 - Γ)² · det ½(1 + O_A O_Aᵀ). By Theorem 1 of GAUSSIAN.md that product is Z, so the determinant is Z². -/
theorem gaussian_real_det (G : Matrix ((m ⊕ n) ⊕ l) ((m ⊕ n) ⊕ l) ℝ) (hG : Gᵀ = -G) (pure : G * G = -1)
    (D F : Matrix ((m ⊕ n) ⊕ l) ((m ⊕ n) ⊕ l) ℝ) (hD : ∀ i j, D i j = if party i = party j then G i j else 0) (hF : F = G - D)
    (Γ : Matrix (m ⊕ n) (m ⊕ n) ℝ) (hΓ : Γ = G.toBlocks₁₁) (O : Matrix (m ⊕ n) (m ⊕ n) ℝ) (hO : O = (1 + Γ) * (1 - Γ)⁻¹) :
    det (Dᵀ * D + (1 / 2 : ℝ) • (Fᵀ * F)) = ((1 / 2) ^ Fintype.card (m ⊕ n) * det (1 - Γ) ^ 2 * det ((1 / 2 : ℝ) • (1 + O.toBlocks₁₁ * O.toBlocks₁₁ᵀ))) ^ 2 := by
  obtain rfl : D = inside party G := by ext i j; exact hD i j
  subst hF hΓ
  obtain ⟨Γ, K, K', Z, rfl⟩ : ∃ Γ K K' Z, G = fromBlocks Γ K K' Z := ⟨_, _, _, _, (fromBlocks_toBlocks G).symm⟩
  rw [fromBlocks_transpose, fromBlocks_neg, fromBlocks_inj] at hG
  have hK' : K' = -Kᵀ := by rw [← transpose_transpose K', hG.2.1, transpose_neg]
  subst hK'
  exact pairSum_det hG.1 hG.2.2.2 pure hO

/-- for an antisymmetric X: det ½(1 + XᵀX) is 2^(-k) det (1 - X)², with k the size of X -/
theorem half_gram_det {X : Matrix k k ℝ} (hX : Xᵀ = -X) : det ((1 / 2 : ℝ) • (1 + Xᵀ * X)) = (1 / 2) ^ Fintype.card k * det (1 - X) ^ 2 := by
  rw [one_add_gram hX, det_smul, det_mul, det_transpose, sq]

/-- a pure state: the factor of C and that of A and B together are the same number -/
theorem purity {Γ : Matrix k k ℝ} {K : Matrix k l ℝ} {Z : Matrix l l ℝ} (hΓ : Γᵀ = -Γ) (hZ : Zᵀ = -Z)
    (pure : fromBlocks Γ K (-Kᵀ) Z * fromBlocks Γ K (-Kᵀ) Z = -1) :
    (1 / 2) ^ Fintype.card l * det (1 - Z) ^ 2 = (1 / 2) ^ Fintype.card k * det (1 - Γ) ^ 2 := by
  have kk := (pure_gram hΓ pure).1
  have kk' : 1 - Zᵀ * Z = Kᵀ * K := by
    rw [fromBlocks_multiply, ← fromBlocks_one, fromBlocks_neg, fromBlocks_inj] at pure
    rw [hZ, Matrix.neg_mul, sub_neg_eq_add, eq_sub_of_add_eq' pure.2.2.2, Matrix.neg_mul]; abel
  rw [← half_gram_det hΓ, ← half_gram_det hZ]
  have e1 : (1 / 2 : ℝ) • (1 + Γᵀ * Γ) = 1 - ((1 / 2 : ℝ) • K) * Kᵀ := by rw [Matrix.smul_mul, ← kk]; module
  have e2 : (1 / 2 : ℝ) • (1 + Zᵀ * Z) = 1 - Kᵀ * ((1 / 2 : ℝ) • K) := by rw [Matrix.mul_smul, ← kk']; module
  rw [e1, e2, det_one_sub_mul_comm]

/-- **The link.** Let r be the quotient of the two sides of `gaussian_sharp_pure`, without the exponential: r = det (1 - Γ_A) · det (1 - Γ_B) / (det (1 - Γ) · det ½(1 + O_A O_Aᵀ)).
Then r² is the quotient of the two sides in `gaussian_real`: the product of det ½(1 + G_xxᵀ G_xx) for A, B and C over det (DᵀD + ½FᵀF). -/
theorem gaussian_link (G : Matrix ((m ⊕ n) ⊕ l) ((m ⊕ n) ⊕ l) ℝ) (hG : Gᵀ = -G) (pure : G * G = -1)
    (D F : Matrix ((m ⊕ n) ⊕ l) ((m ⊕ n) ⊕ l) ℝ) (hD : ∀ i j, D i j = if party i = party j then G i j else 0) (hF : F = G - D)
    (Γ : Matrix (m ⊕ n) (m ⊕ n) ℝ) (hΓ : Γ = G.toBlocks₁₁) (O : Matrix (m ⊕ n) (m ⊕ n) ℝ) (hO : O = (1 + Γ) * (1 - Γ)⁻¹) :
    det (Dᵀ * D + (1 / 2 : ℝ) • (Fᵀ * F)) * (det (1 - Γ.toBlocks₁₁) * det (1 - Γ.toBlocks₂₂)) ^ 2
      = (det ((1 / 2 : ℝ) • (1 + (G.submatrix inA inA)ᵀ * G.submatrix inA inA)) * det ((1 / 2 : ℝ) • (1 + (G.submatrix inB inB)ᵀ * G.submatrix inB inB))
          * det ((1 / 2 : ℝ) • (1 + (G.submatrix inC inC)ᵀ * G.submatrix inC inC)))
        * (det (1 - Γ) * det ((1 / 2 : ℝ) • (1 + O.toBlocks₁₁ * O.toBlocks₁₁ᵀ))) ^ 2 := by
  rw [gaussian_real_det G hG pure D F hD hF Γ hΓ O hO]
  clear hD hF hO
  subst hΓ
  obtain ⟨Γ, K, K', Z, rfl⟩ : ∃ Γ K K' Z, G = fromBlocks Γ K K' Z := ⟨_, _, _, _, (fromBlocks_toBlocks G).symm⟩
  rw [fromBlocks_transpose, fromBlocks_neg, fromBlocks_inj] at hG
  have hK' : K' = -Kᵀ := by rw [← transpose_transpose K', hG.2.1, transpose_neg]
  subst hK'
  rw [toBlocks_fromBlocks₁₁]
  have t := hG.1
  rw [← fromBlocks_toBlocks Γ, fromBlocks_transpose, fromBlocks_neg, fromBlocks_inj] at t
  have p := purity hG.1 hG.2.2.2 pure
  have sA : (fromBlocks Γ K (-Kᵀ) Z).submatrix inA inA = Γ.toBlocks₁₁ := rfl
  have sB : (fromBlocks Γ K (-Kᵀ) Z).submatrix inB inB = Γ.toBlocks₂₂ := rfl
  have sC : (fromBlocks Γ K (-Kᵀ) Z).submatrix inC inC = Z := rfl
  rw [sA, sB, sC, half_gram_det t.1, half_gram_det t.2.2.2, half_gram_det hG.2.2.2, p, Fintype.card_sum, pow_add]
  ring

/-- **The same link with |N| copies,** for every choice of anticommuting involutions γ x of size |N| and the matrix H of GaussianCloud.lean.
The product over the parties, to the power |N|, over det (1 - H²) is r to the power 2|N|, with the r of `gaussian_link`. For matrices γ x of size 4 this is r⁸. -/
theorem gaussian_link_copies (G : Matrix ((m ⊕ n) ⊕ l) ((m ⊕ n) ⊕ l) ℝ) (hG : Gᵀ = -G) (pure : G * G = -1)
    (Γ : Matrix (m ⊕ n) (m ⊕ n) ℝ) (hΓ : Γ = G.toBlocks₁₁) (O : Matrix (m ⊕ n) (m ⊕ n) ℝ) (hO : O = (1 + Γ) * (1 - Γ)⁻¹)
    (γ : Fin 3 → Matrix N N ℝ) (hγ : Anticommuting γ)
    (H : Matrix (N × ((m ⊕ n) ⊕ l)) (N × ((m ⊕ n) ⊕ l)) ℝ) (hH : ∀ a i b j, H (a, i) (b, j) = 1 / 2 * (γ (party i) - γ (party j)) a b * G i j) :
    det (1 - H * H) * (det (1 - Γ.toBlocks₁₁) * det (1 - Γ.toBlocks₂₂)) ^ (2 * Fintype.card N)
      = (det ((1 / 2 : ℝ) • (1 + (G.submatrix inA inA)ᵀ * G.submatrix inA inA)) * det ((1 / 2 : ℝ) • (1 + (G.submatrix inB inB)ᵀ * G.submatrix inB inB))
          * det ((1 / 2 : ℝ) • (1 + (G.submatrix inC inC)ᵀ * G.submatrix inC inC))) ^ Fintype.card N
        * (det (1 - Γ) * det ((1 / 2 : ℝ) • (1 + O.toBlocks₁₁ * O.toBlocks₁₁ᵀ))) ^ (2 * Fintype.card N) := by
  rw [gaussian_copies G hG pure party _ _ (fun _ _ => rfl) rfl γ hγ H hH, pow_mul, pow_mul, ← mul_pow, ← mul_pow,
    gaussian_link G hG pure _ _ (fun _ _ => rfl) rfl Γ hΓ O hO]

-- Part D. What follows.

/-- the factor of a party is positive -/
theorem factor_pos (Y : Matrix k k ℝ) : 0 < det ((1 / 2 : ℝ) • (1 + Yᵀ * Y)) := (factor_posDef Y).det_pos

/-- the numbers in `gaussian_sharp_pure` are positive -/
theorem sharp_pos {Γ : Matrix (m ⊕ n) (m ⊕ n) ℝ} (hΓ : Γᵀ = -Γ) (O : Matrix (m ⊕ n) (m ⊕ n) ℝ) :
    0 < det (1 - Γ.toBlocks₁₁) * det (1 - Γ.toBlocks₂₂) ∧ 0 < det (1 - Γ) * det ((1 / 2 : ℝ) • (1 + O.toBlocks₁₁ * O.toBlocks₁₁ᵀ)) := by
  have t := hΓ
  rw [← fromBlocks_toBlocks Γ, fromBlocks_transpose, fromBlocks_neg, fromBlocks_inj] at t
  refine ⟨mul_pos (det_one_sub_pos t.1) (det_one_sub_pos t.2.2.2), mul_pos (det_one_sub_pos hΓ) ?_⟩
  rw [← factor_comm]; exact factor_pos _

/-- a bound for det (DᵀD + ½FᵀF) with the exponent x gives the bound of `gaussian_sharp_pure` with the exponent x/2 -/
theorem sharp_of_real (G : Matrix ((m ⊕ n) ⊕ l) ((m ⊕ n) ⊕ l) ℝ) (hG : Gᵀ = -G) (pure : G * G = -1)
    (Γ : Matrix (m ⊕ n) (m ⊕ n) ℝ) (hΓ : Γ = G.toBlocks₁₁) (O : Matrix (m ⊕ n) (m ⊕ n) ℝ) (hO : O = (1 + Γ) * (1 - Γ)⁻¹) {x : ℝ}
    (h : Real.exp x * det (pairSum party G) ≤ det ((1 / 2 : ℝ) • (1 + (G.submatrix inA inA)ᵀ * G.submatrix inA inA))
      * det ((1 / 2 : ℝ) • (1 + (G.submatrix inB inB)ᵀ * G.submatrix inB inB)) * det ((1 / 2 : ℝ) • (1 + (G.submatrix inC inC)ᵀ * G.submatrix inC inC))) :
    det (1 - Γ) * det ((1 / 2 : ℝ) • (1 + O.toBlocks₁₁ * O.toBlocks₁₁ᵀ)) * Real.exp (x / 2) ≤ det (1 - Γ.toBlocks₁₁) * det (1 - Γ.toBlocks₂₂) := by
  have k := gaussian_link G hG pure _ _ (fun _ _ => rfl) rfl Γ hΓ O hO
  change det (pairSum party G) * _ = _ at k
  have tΓ : Γᵀ = -Γ := by rw [hΓ]; ext i j; exact congrFun (congrFun hG (Sum.inl i)) (Sum.inl j)
  obtain ⟨p1, p2⟩ := sharp_pos tΓ O
  have p3 := mul_pos (mul_pos (factor_pos (G.submatrix inA inA : Matrix m m ℝ)) (factor_pos (G.submatrix inB inB : Matrix n n ℝ))) (factor_pos (G.submatrix inC inC : Matrix l l ℝ))
  have ex : Real.exp (x / 2) ^ 2 = Real.exp x := by rw [← Real.exp_nat_mul]; congr 1; push_cast; ring
  refine (pow_le_pow_iff_left₀ (mul_pos p2 (Real.exp_pos _)).le p1.le two_ne_zero).1 (le_of_mul_le_mul_left ?_ p3)
  rw [mul_pow, ex]
  generalize det (1 - Γ.toBlocks₁₁) * det (1 - Γ.toBlocks₂₂) = u at *
  generalize det (1 - Γ) * det ((1 / 2 : ℝ) • (1 + O.toBlocks₁₁ * O.toBlocks₁₁ᵀ)) = v at *
  calc _ = Real.exp x * (det (pairSum party G) * u ^ 2) := by rw [k]; ring
    _ = Real.exp x * det (pairSum party G) * u ^ 2 := by ring
    _ ≤ _ := mul_le_mul_of_nonneg_right h (sq_nonneg _)

/-- **The sharp bound of GaussianSharp.lean once more,** by the short proof: the statement is that of `gaussian_sharp_pure` -/
theorem gaussian_sharp_again (G : Matrix ((m ⊕ n) ⊕ l) ((m ⊕ n) ⊕ l) ℝ) (hG : Gᵀ = -G) (pure : G * G = -1)
    (Γ : Matrix (m ⊕ n) (m ⊕ n) ℝ) (hΓ : Γ = G.toBlocks₁₁) (O : Matrix (m ⊕ n) (m ⊕ n) ℝ) (hO : O = (1 + Γ) * (1 - Γ)⁻¹) :
    det (1 - Γ) * det ((1 / 2 : ℝ) • (1 + O.toBlocks₁₁ * O.toBlocks₁₁ᵀ))
        * Real.exp ((squares (G.submatrix inA inC * G.submatrix inC inB) + squares (G.submatrix inC inB * G.submatrix inB inA)
          + squares (G.submatrix inC inA * G.submatrix inA inB)) / 8)
      ≤ det (1 - Γ.toBlocks₁₁) * det (1 - Γ.toBlocks₂₂) := by
  have a := sharp_of_real G hG pure Γ hΓ O hO (gaussian_real G hG pure _ _ (fun _ _ => rfl) rfl)
  convert a using 3
  ring

/-- **One party maximally mixed:** then 4 can take the place of 8. With Theorem 1 of GAUSSIAN.md it says 8 GM₂ ≥ |G_AC G_CB|² + |G_CB G_BA|² + |G_CA G_AB|². -/
theorem gaussian_sharp_mixed (G : Matrix ((m ⊕ n) ⊕ l) ((m ⊕ n) ⊕ l) ℝ) (hG : Gᵀ = -G) (pure : G * G = -1) (mixed : G.submatrix inA inA = (0 : Matrix m m ℝ))
    (Γ : Matrix (m ⊕ n) (m ⊕ n) ℝ) (hΓ : Γ = G.toBlocks₁₁) (O : Matrix (m ⊕ n) (m ⊕ n) ℝ) (hO : O = (1 + Γ) * (1 - Γ)⁻¹) :
    det (1 - Γ) * det ((1 / 2 : ℝ) • (1 + O.toBlocks₁₁ * O.toBlocks₁₁ᵀ))
        * Real.exp ((squares (G.submatrix inA inC * G.submatrix inC inB) + squares (G.submatrix inC inB * G.submatrix inB inA)
          + squares (G.submatrix inC inA * G.submatrix inA inB)) / 4)
      ≤ det (1 - Γ.toBlocks₁₁) * det (1 - Γ.toBlocks₂₂) := by
  have a := sharp_of_real G hG pure Γ hΓ O hO (gaussian_real_mixed_sharp G hG pure mixed _ _ (fun _ _ => rfl) rfl)
  convert a using 3
  ring

/-- **Built from pairs.** A pure state of A, B and C is built from pairs exactly if the three matrices G_AC G_CB, G_CB G_BA and G_CA G_AB are all 0 -/
theorem pairs_iff_products (G : Matrix ((m ⊕ n) ⊕ l) ((m ⊕ n) ⊕ l) ℝ) (hG : Gᵀ = -G) (pure : G * G = -1) :
    BuiltFromPairs G ↔ G.submatrix inA inC * G.submatrix inC inB = (0 : Matrix m n ℝ) ∧ G.submatrix inC inB * G.submatrix inB inA = (0 : Matrix l m ℝ)
      ∧ G.submatrix inC inA * G.submatrix inA inB = (0 : Matrix l n ℝ) := by
  have k := gaussian_link G hG pure _ _ (fun _ _ => rfl) rfl _ rfl _ rfl
  rw [← (gaussian_sign_pure G hG pure _ rfl _ rfl).2, ← (gaussian_real_equal G hG pure _ _ (fun _ _ => rfl) rfl).2.2]
  have tΓ : G.toBlocks₁₁ᵀ = -G.toBlocks₁₁ := by ext i j; exact congrFun (congrFun hG (Sum.inl i)) (Sum.inl j)
  obtain ⟨p1, p2⟩ := sharp_pos tΓ ((1 + G.toBlocks₁₁) * (1 - G.toBlocks₁₁)⁻¹)
  have p3 := mul_pos (mul_pos (factor_pos (G.submatrix inA inA : Matrix m m ℝ)) (factor_pos (G.submatrix inB inB : Matrix n n ℝ))) (factor_pos (G.submatrix inC inC : Matrix l l ℝ))
  constructor
  · intro h
    rw [h] at k
    exact mul_right_cancel₀ (pow_pos p1 2).ne' k
  · intro h
    rw [h] at k
    exact ((pow_left_inj₀ p1.le p2.le two_ne_zero).1 (mul_left_cancel₀ p3.ne' k)).symm

end Obelisk

#print axioms Obelisk.gaussian_real_det
#print axioms Obelisk.gaussian_link
#print axioms Obelisk.gaussian_link_copies
#print axioms Obelisk.gaussian_sharp_again
#print axioms Obelisk.gaussian_sharp_mixed
#print axioms Obelisk.pairs_iff_products
