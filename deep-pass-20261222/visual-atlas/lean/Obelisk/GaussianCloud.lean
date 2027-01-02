/-
  A lower bound for pure fermionic Gaussian states of any number of parties, as a statement about real matrices. Agent-written. Lean 4.15.0 with Mathlib v4.15.0.
  It is the proof of Theorem 2 (a) in GAUSSIAN.md, with one change: in place of an integral it takes off one party at a time. It holds for any finite number of parties.
  G is the covariance of a pure state: real, antisymmetric, and G² = -1. G_xy is its block between the parties x and y. |M|² is the sum of the squares of the entries of M.
  Each party x has a symmetric matrix γ_x of size |N|, with γ_x² = 1 and γ_x γ_y = -γ_y γ_x. H has the blocks ½(γ_x - γ_y) ⊗ G_xy, and M = 1 - H².
  Proved here: det M is at most the product over the parties x of det ½(1 + G_xxᵀ G_xx) to the power |N|.
  Proved here: the product over det M is at least e to the power |N|/16 · R. R is the sum of |G_xw G_wy|² over all x, y and w, plus the sum of |∑_w G_xw G_wy|² over all x and y.
  In these sums x, y and w are always different parties. The two sides are equal exactly if G_xw G_wy = 0 for all three different parties x, w and y.
  Proved here too: for three parties R is 4(|G_AC G_CB|² + |G_CB G_BA|² + |G_CA G_AB|²). And matrices γ_x as above exist for every finite set of parties.
  Not in this file: what det M says about the state. For three parties GaussianLink.lean writes it with the determinants of GaussianSharp.lean.
  The proof in short. 2(1 - H) and 2(1 + H) are Gram matrices, so M lies between 0 and 1. It is the covariance of ordinary Gaussian random numbers, in one group for each party.
  The diagonal blocks of M are 1 ⊗ ½(1 + G_xxᵀ G_xx). The others are -¼ ∑_w (γ_x - γ_w)(γ_w - γ_y) ⊗ G_xw G_wy.
  Fischer's inequality says that det M is at most the product of the determinants of the diagonal blocks.
  Since M is at most 1, it can keep the squares of all entries beside them: take off one party at a time.
-/
import Mathlib
import Obelisk.GaussianSharp

set_option linter.unusedSectionVars false

open Matrix Kronecker

namespace Obelisk

variable {m n k l p N : Type*} [Fintype m] [Fintype n] [Fintype k] [Fintype l] [Fintype p] [Fintype N]
  [DecidableEq m] [DecidableEq n] [DecidableEq k] [DecidableEq l] [DecidableEq p] [DecidableEq N]

-- Part A. Fischer's inequality with a remainder, for any number of groups.

/-- a block of a positive definite matrix is positive definite -/
theorem posDef_block {M : Matrix m m ℝ} (hM : M.PosDef) {e : k → m} (he : Function.Injective e) : (M.submatrix e e).PosDef := by
  refine ⟨(hM.posSemidef.submatrix e).1, fun v hv => ?_⟩
  have z : ∀ i ∉ Set.range e, Function.extend e v 0 i = 0 := fun i hi => by
    rw [Function.extend_apply' _ _ _ (by simpa using hi)]; rfl
  have w : Function.extend e v 0 ≠ 0 := fun h => hv (by funext i; simpa [he.extend_apply] using congrFun h (e i))
  have a := hM.2 _ w
  convert a using 1
  simp only [dotProduct, mulVec, star_trivial]
  refine Fintype.sum_of_injective e he _ _ (fun i hi => by rw [z i hi, zero_mul]) fun i => ?_
  rw [he.extend_apply]
  congr 1
  exact Fintype.sum_of_injective e he _ _ (fun j hj => by rw [z j hj, mul_zero]) fun j => by rw [he.extend_apply]; rfl

/-- if A is positive definite and below B, then the inverse of B is below the inverse of A -/
theorem inv_antitone {A B : Matrix m m ℝ} (hA : A.PosDef) (hB : B.PosDef) (h : (B - A).PosSemidef) : (A⁻¹ - B⁻¹).PosSemidef := by
  have uA : IsUnit A.det := isUnit_iff_ne_zero.2 hA.det_pos.ne'
  have uB : IsUnit B.det := isUnit_iff_ne_zero.2 hB.det_pos.ne'
  have tA : A⁻¹ᵀ = A⁻¹ := by have := hA.inv.1; rwa [IsHermitian, conjTranspose_eq_transpose_of_trivial] at this
  have tB : B⁻¹ᵀ = B⁻¹ := by have := hB.inv.1; rwa [IsHermitian, conjTranspose_eq_transpose_of_trivial] at this
  have e : A⁻¹ - B⁻¹ = (A⁻¹ - B⁻¹) * A * (A⁻¹ - B⁻¹)ᵀ + B⁻¹ * (B - A) * B⁻¹ᵀ := by
    rw [transpose_sub, tA, tB]
    simp only [Matrix.sub_mul, Matrix.mul_sub, nonsing_inv_mul _ uA, nonsing_inv_mul _ uB, Matrix.one_mul, Matrix.mul_assoc, mul_nonsing_inv _ uA,
      mul_nonsing_inv _ uB, Matrix.mul_one]
    abel
  rw [e]
  exact (sandwich hA.posSemidef _).add (sandwich h _)

/-- **Two groups.** For M between 0 and 1 the squares of the entries of the block off the diagonal are kept. -/
theorem fischer_two {M : Matrix (m ⊕ n) (m ⊕ n) ℝ} (hM : M.PosDef) (h1 : (1 - M).PosSemidef) :
    Real.exp (∑ i, ∑ j, M (Sum.inl i) (Sum.inr j) ^ 2) * det M ≤ det M.toBlocks₁₁ * det M.toBlocks₂₂ := by
  have d1 : M.toBlocks₁₁.PosDef := posDef_block hM Sum.inl_injective
  have d2 : M.toBlocks₂₂.PosDef := posDef_block hM Sum.inr_injective
  have q1 : (1 - M.toBlocks₁₁).PosSemidef := by
    have := h1.submatrix Sum.inl
    rwa [show (1 - M).submatrix Sum.inl Sum.inl = 1 - M.toBlocks₁₁ by ext i j; simp [toBlocks₁₁, one_apply]] at this
  have q2 : (1 - M.toBlocks₂₂).PosSemidef := by
    have := h1.submatrix Sum.inr
    rwa [show (1 - M).submatrix Sum.inr Sum.inr = 1 - M.toBlocks₂₂ by ext i j; simp [toBlocks₂₂, one_apply]] at this
  have t : M.toBlocks₂₁ = M.toBlocks₁₂ᵀ := by ext i j; exact (hM.1.apply (Sum.inr i) (Sum.inl j)).symm
  have e : M = fromBlocks M.toBlocks₁₁ M.toBlocks₁₂ M.toBlocks₁₂ᵀ M.toBlocks₂₂ := by rw [← t, fromBlocks_toBlocks]
  letI := d1.isUnit.invertible
  have s : (M.toBlocks₂₂ - M.toBlocks₁₂ᵀ * M.toBlocks₁₁⁻¹ * M.toBlocks₁₂).PosSemidef := by
    have := PosSemidef.fromBlocks₁₁ M.toBlocks₁₂ M.toBlocks₂₂ d1
    rw [conjTranspose_eq_transpose_of_trivial, ← e] at this
    exact this.1 hM.posSemidef
  have pD : (M.toBlocks₁₂ᵀ * M.toBlocks₁₁⁻¹ * M.toBlocks₁₂).PosSemidef := by
    have := sandwich d1.inv.posSemidef M.toBlocks₁₂ᵀ; rwa [transpose_transpose] at this
  -- the trace of the Schur term is at least the sum of the squares
  have tr : ∑ i, ∑ j, M (Sum.inl i) (Sum.inr j) ^ 2 ≤ trace (M.toBlocks₁₂ᵀ * M.toBlocks₁₁⁻¹ * M.toBlocks₁₂) := by
    have a := inv_antitone d1 PosDef.one q1
    rw [inv_one] at a
    have b := trace_nonneg_of_psd (sandwich a M.toBlocks₁₂ᵀ)
    rw [transpose_transpose, Matrix.mul_sub, Matrix.sub_mul, trace_sub, Matrix.mul_one] at b
    have c : ∑ i, ∑ j, M (Sum.inl i) (Sum.inr j) ^ 2 = trace (M.toBlocks₁₂ᵀ * M.toBlocks₁₂) := by
      have := squares_eq M.toBlocks₁₂
      rw [squares] at this
      rw [this, Finset.sum_comm]; rfl
    linarith
  have f : det M = det M.toBlocks₁₁ * det (M.toBlocks₂₂ - M.toBlocks₁₂ᵀ * M.toBlocks₁₁⁻¹ * M.toBlocks₁₂) := by
    conv_lhs => rw [e]
    rw [det_fromBlocks₁₁, invOf_eq_nonsing_inv]
  have g := det_sub_le d2 q2 pD s
  rw [f]
  calc _ = det M.toBlocks₁₁ * (det (M.toBlocks₂₂ - M.toBlocks₁₂ᵀ * M.toBlocks₁₁⁻¹ * M.toBlocks₁₂) * Real.exp (∑ i, ∑ j, M (Sum.inl i) (Sum.inr j) ^ 2)) := by ring
    _ ≤ det M.toBlocks₁₁ * (det (M.toBlocks₂₂ - M.toBlocks₁₂ᵀ * M.toBlocks₁₁⁻¹ * M.toBlocks₁₂)
          * Real.exp (trace (M.toBlocks₁₂ᵀ * M.toBlocks₁₁⁻¹ * M.toBlocks₁₂))) := by
        have := d1.det_pos.le
        have := det_nonneg_of_psd s
        gcongr
    _ ≤ _ := mul_le_mul_of_nonneg_left g d1.det_pos.le

/-- **Fischer's inequality with a remainder, for any number of groups.** M lies between 0 and 1, and g i is the group of the index i.
The squares of all entries between two different groups are kept. -/
theorem fischer_parties {M : Matrix m m ℝ} (hM : M.PosDef) (h1 : (1 - M).PosSemidef) (g : m → p) :
    Real.exp (1 / 2 * ∑ i, ∑ j, if g i = g j then 0 else M i j ^ 2) * det M ≤ ∏ x, det (M.toSquareBlock g x) := by
  -- take off one group at a time: the claim for the indices whose group lies in s
  have claim : ∀ s : Finset p, Real.exp (1 / 2 * ∑ i : {i // g i ∈ s}, ∑ j : {i // g i ∈ s}, if g i = g j then 0 else M i j ^ 2)
      * det (M.submatrix (fun i : {i // g i ∈ s} => i.1) fun i : {i // g i ∈ s} => i.1) ≤ ∏ x ∈ s, det (M.toSquareBlock g x) := by
    intro s
    induction s using Finset.induction_on with
    | empty =>
      haveI : IsEmpty {i // g i ∈ (∅ : Finset p)} := ⟨fun i => Finset.not_mem_empty _ i.2⟩
      simp
    | insert ha ih =>
      rename_i a s
      -- the indices of the group a first, then those of s
      let e : {i // g i = a} ⊕ {i // g i ∈ s} ≃ {i // g i ∈ insert a s} :=
        ((subtypeOrEquiv (fun i => g i = a) (fun i => g i ∈ s) (by
          rw [Pi.disjoint_iff]; intro i; rw [Prop.disjoint_iff]; rintro ⟨rfl, h⟩; exact ha h)).symm).trans
          (Equiv.subtypeEquivRight fun i => by rw [Finset.mem_insert])
      let E : {i // g i = a} ⊕ {i // g i ∈ s} → m := Sum.elim (fun i => i.1) fun i => i.1
      have eE : (fun i => (e i).1) = E := by funext i; rcases i with i | i <;> rfl
      have iE : Function.Injective E := by rw [← eE]; exact Subtype.val_injective.comp e.injective
      have d : det (M.submatrix (fun i : {i // g i ∈ insert a s} => i.1) fun i : {i // g i ∈ insert a s} => i.1) = det (M.submatrix E E) := by
        rw [← det_submatrix_equiv_self e, ← eE]; rfl
      have f := fischer_two (posDef_block hM iE) (by
        have := h1.submatrix E
        rwa [show (1 - M).submatrix E E = 1 - M.submatrix E E by rw [← submatrix_one _ iE]; rfl] at this)
      change Real.exp (∑ i : {i // g i = a}, ∑ j : {i // g i ∈ s}, M i j ^ 2) * det (M.submatrix E E)
        ≤ det (M.toSquareBlock g a) * det (M.submatrix (fun i : {i // g i ∈ s} => i.1) fun i : {i // g i ∈ s} => i.1) at f
      -- the four parts of the sum
      have e1 : ∀ i, (e (Sum.inl i)).1 = i.1 := fun _ => rfl
      have e2 : ∀ i, (e (Sum.inr i)).1 = i.1 := fun _ => rfl
      have z1 : ∀ i j : {i // g i = a}, (if g i = g j then 0 else M i j ^ 2) = 0 := fun i j => if_pos (i.2.trans j.2.symm)
      have z2 : ∀ (i : {i // g i = a}) (j : {i // g i ∈ s}), (if g i = g j then 0 else M i j ^ 2) = M i j ^ 2 :=
        fun i j => if_neg fun h => ha (by rw [← i.2, h]; exact j.2)
      have z3 : ∀ (i : {i // g i ∈ s}) (j : {i // g i = a}), (if g i = g j then 0 else M i j ^ 2) = M j i ^ 2 :=
        fun i j => by rw [if_neg fun h => ha (by rw [← j.2, ← h]; exact i.2), ← hM.1.apply i.1 j.1]; rfl
      have c : ∑ i : {i // g i ∈ s}, ∑ j : {i // g i = a}, M j i ^ 2 = ∑ i : {i // g i = a}, ∑ j : {i // g i ∈ s}, M i j ^ 2 := Finset.sum_comm
      rw [Finset.prod_insert ha, d, ← Equiv.sum_comp e]
      simp_rw [← Equiv.sum_comp e, Fintype.sum_sum_type, e1, e2, z1, z2, z3, Finset.sum_add_distrib, Finset.sum_const_zero]
      rw [c]
      generalize ∑ i : {i // g i = a}, ∑ j : {i // g i ∈ s}, M i j ^ 2 = u at *
      generalize ∑ i : {i // g i ∈ s}, ∑ j : {i // g i ∈ s}, (if g i = g j then 0 else M i j ^ 2) = v at *
      generalize det (M.submatrix (fun i : {i // g i ∈ s} => i.1) fun i : {i // g i ∈ s} => i.1) = ds at *
      have pa : 0 ≤ det (M.toSquareBlock g a) := (posDef_block hM Subtype.val_injective : (M.toSquareBlock g a).PosDef).det_pos.le
      calc _ = Real.exp (1 / 2 * v) * (Real.exp u * det (M.submatrix E E)) := by rw [← mul_assoc, ← Real.exp_add]; congr 2; ring
        _ ≤ Real.exp (1 / 2 * v) * (det (M.toSquareBlock g a) * ds) := mul_le_mul_of_nonneg_left f (Real.exp_pos _).le
        _ = det (M.toSquareBlock g a) * (Real.exp (1 / 2 * v) * ds) := by ring
        _ ≤ _ := mul_le_mul_of_nonneg_left ih pa
  have c := claim Finset.univ
  let e : m ≃ {i // g i ∈ (Finset.univ : Finset p)} := (Equiv.subtypeUnivEquiv fun i => Finset.mem_univ _).symm
  rw [← det_submatrix_equiv_self e, submatrix_submatrix, ← Equiv.sum_comp e] at c
  simp_rw [← Equiv.sum_comp e] at c
  exact c

-- Part B. The matrix H, and M = 1 - H².

/-- **Anticommuting involutions:** each γ x is symmetric with square 1, and two different ones anticommute -/
structure Anticommuting (γ : p → Matrix N N ℝ) : Prop where
  symm : ∀ x, (γ x)ᵀ = γ x
  sq : ∀ x, γ x * γ x = 1
  anti : ∀ x y, x ≠ y → γ x * γ y = -(γ y * γ x)

/-- **The matrix H.** f i is the party of the Majorana operator i, and γ x is the matrix of the party x. The entry of H at (a, i) and (b, j) is
½ (γ x - γ y) a b · G i j with x = f i and y = f j. So only correlations between different parties enter. -/
noncomputable def halfCommutator (γ : p → Matrix N N ℝ) (f : n → p) (G : Matrix n n ℝ) : Matrix (N × n) (N × n) ℝ :=
  of fun s t => 1 / 2 * (γ (f s.2) s.1 t.1 - γ (f t.2) s.1 t.1) * G s.2 t.2

/-- the block of G between the parties x and y -/
def block (f : n → p) (G : Matrix n n ℝ) (x y : p) : Matrix {i // f i = x} {i // f i = y} ℝ := G.submatrix (fun i => i.1) fun j => j.1

variable {γ : p → Matrix N N ℝ} {f : n → p} {G : Matrix n n ℝ}

/-- H is half the commutator of J and 1 ⊗ G, where J has the matrices γ (f i) on its diagonal -/
theorem halfCommutator_eq : halfCommutator γ f G
    = (1 / 2 : ℝ) • (blockDiagonal (fun i => γ (f i)) * ((1 : Matrix N N ℝ) ⊗ₖ G) - ((1 : Matrix N N ℝ) ⊗ₖ G) * blockDiagonal (fun i => γ (f i))) := by
  ext ⟨a, i⟩ ⟨b, j⟩
  simp only [halfCommutator, of_apply, smul_apply, sub_apply, mul_apply, Fintype.sum_prod_type, blockDiagonal_apply, kroneckerMap_apply, one_apply, smul_eq_mul]
  simp
  ring

/-- H is symmetric -/
theorem halfCommutator_transpose (hγ : Anticommuting γ) (hG : Gᵀ = -G) : (halfCommutator γ f G)ᵀ = halfCommutator γ f G := by
  ext ⟨a, i⟩ ⟨b, j⟩
  have g : G j i = -G i j := congrFun (congrFun hG i) j
  have s : ∀ x, γ x b a = γ x a b := fun x => congrFun (congrFun (hγ.symm x) a) b
  simp only [halfCommutator, transpose_apply, of_apply, g, s]
  ring

/-- 2(1 - H) and 2(1 + H) are Gram matrices: those of J - 1 ⊗ G and of J + 1 ⊗ G -/
theorem halfCommutator_gram (hγ : Anticommuting γ) (hG : Gᵀ = -G) (pure : G * G = -1) :
    (blockDiagonal (fun i => γ (f i)) - (1 : Matrix N N ℝ) ⊗ₖ G)ᵀ * (blockDiagonal (fun i => γ (f i)) - (1 : Matrix N N ℝ) ⊗ₖ G)
        = (2 : ℝ) • (1 - halfCommutator γ f G) ∧
    (blockDiagonal (fun i => γ (f i)) + (1 : Matrix N N ℝ) ⊗ₖ G)ᵀ * (blockDiagonal (fun i => γ (f i)) + (1 : Matrix N N ℝ) ⊗ₖ G)
        = (2 : ℝ) • (1 + halfCommutator γ f G) := by
  have j1 : (blockDiagonal (fun i => γ (f i)))ᵀ = blockDiagonal (fun i => γ (f i)) := by rw [blockDiagonal_transpose]; simp_rw [hγ.symm]
  have j2 : blockDiagonal (fun i => γ (f i)) * blockDiagonal (fun i => γ (f i)) = 1 := by
    rw [← blockDiagonal_mul]; simp_rw [hγ.sq]; exact blockDiagonal_one
  have g1 : ((1 : Matrix N N ℝ) ⊗ₖ G)ᵀ = -((1 : Matrix N N ℝ) ⊗ₖ G) := by
    rw [← kroneckerMap_transpose, transpose_one, hG]; ext ⟨a, i⟩ ⟨b, j⟩; simp
  have g2 : ((1 : Matrix N N ℝ) ⊗ₖ G) * ((1 : Matrix N N ℝ) ⊗ₖ G) = -1 := by
    rw [← mul_kronecker_mul, pure, Matrix.one_mul]; ext ⟨a, i⟩ ⟨b, j⟩; by_cases h : a = b <;> by_cases h' : i = j <;> simp [one_apply, h, h']
  rw [halfCommutator_eq, transpose_sub, transpose_add, j1, g1]
  generalize blockDiagonal (fun i => γ (f i)) = J at *
  generalize (1 : Matrix N N ℝ) ⊗ₖ G = K at *
  constructor
  · simp only [Matrix.sub_mul, Matrix.mul_sub, Matrix.neg_mul, j2, g2]; module
  · simp only [Matrix.add_mul, Matrix.mul_add, Matrix.neg_mul, j2, g2]; module

/-- **M = 1 - H² lies between 0 and 1.** -/
theorem cloud_between (hγ : Anticommuting γ) (hG : Gᵀ = -G) (pure : G * G = -1) :
    (1 - halfCommutator γ f G * halfCommutator γ f G).PosSemidef ∧ (1 - (1 - halfCommutator γ f G * halfCommutator γ f G)).PosSemidef := by
  have t := halfCommutator_transpose (f := f) hγ hG
  obtain ⟨g1, g2⟩ := halfCommutator_gram (f := f) hγ hG pure
  have p1 : (1 - halfCommutator γ f G).PosSemidef := by
    have := smul_posSemidef (gram_posSemidef (blockDiagonal (fun i => γ (f i)) - (1 : Matrix N N ℝ) ⊗ₖ G)ᵀ) (show (0 : ℝ) ≤ 1 / 2 by norm_num)
    rwa [transpose_transpose, g1, smul_smul, show (1 / 2 : ℝ) * 2 = 1 by norm_num, one_smul] at this
  have p2 : (1 + halfCommutator γ f G).PosSemidef := by
    have := smul_posSemidef (gram_posSemidef (blockDiagonal (fun i => γ (f i)) + (1 : Matrix N N ℝ) ⊗ₖ G)ᵀ) (show (0 : ℝ) ≤ 1 / 2 by norm_num)
    rwa [transpose_transpose, g2, smul_smul, show (1 / 2 : ℝ) * 2 = 1 by norm_num, one_smul] at this
  generalize halfCommutator γ f G = H at *
  constructor
  · have e : 1 - H * H = (1 / 2 : ℝ) • ((1 + H) * (1 - H) * (1 + H)ᵀ + (1 - H) * (1 + H) * (1 - H)ᵀ) := by
      rw [transpose_add, transpose_sub, transpose_one, t]
      have : (1 + H) * (1 - H) * (1 + H) + (1 - H) * (1 + H) * (1 - H) = (2 : ℝ) • (1 - H * H) := by rw [two_smul]; noncomm_ring
      rw [this, smul_smul]; norm_num
    rw [e]
    exact smul_posSemidef ((sandwich p1 _).add (sandwich p2 _)) (by norm_num)
  · rw [sub_sub_cancel]
    have := gram_posSemidef H
    rwa [t] at this

-- Part C. The blocks of M.

/-- the entries of a product of two blocks of G -/
theorem block_mul_apply (w x y : p) (i : {i // f i = x}) (j : {i // f i = y}) :
    (block f G x w * block f G w y) i j = ∑ k, if f k = w then G i k * G k j else 0 := by
  rw [mul_apply, ← Finset.sum_filter]
  exact (Finset.sum_subtype (Finset.univ.filter fun k => f k = w) (by simp) fun k => G i k * G k j).symm

/-- the entries of H², as a sum over the party w in the middle -/
theorem square_apply (a b : N) (i j : n) : (halfCommutator γ f G * halfCommutator γ f G) (a, i) (b, j)
    = ∑ w, 1 / 4 * (∑ k, if f k = w then G i k * G k j else 0) * ((γ (f i) - γ w) * (γ w - γ (f j))) a b := by
  have e : ∀ w, 1 / 4 * (∑ k, if f k = w then G i k * G k j else 0) * ((γ (f i) - γ w) * (γ w - γ (f j))) a b
      = ∑ k, if f k = w then 1 / 4 * (G i k * G k j) * ((γ (f i) - γ w) * (γ w - γ (f j))) a b else 0 := by
    intro w
    rw [Finset.mul_sum, Finset.sum_mul]
    exact Finset.sum_congr rfl fun k _ => by split_ifs <;> simp
  simp_rw [e]
  rw [Finset.sum_comm, mul_apply, Fintype.sum_prod_type, Finset.sum_comm]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [Finset.sum_ite_eq, if_pos (Finset.mem_univ _), mul_apply, Finset.mul_sum]
  refine Finset.sum_congr rfl fun c _ => ?_
  simp only [halfCommutator, of_apply, sub_apply]
  ring

/-- two anticommuting involutions: (γ x - γ y)² = 2 -/
theorem Anticommuting.sub_mul_sub (hγ : Anticommuting γ) {x y : p} (h : x ≠ y) : (γ x - γ y) * (γ y - γ x) = (-2 : ℝ) • (1 : Matrix N N ℝ) := by
  have a := hγ.anti x y h
  simp only [Matrix.sub_mul, Matrix.mul_sub, hγ.sq, a]
  module

/-- **The diagonal blocks of M.** For two operators i and j of the same party x the entry of M is that of 1 ⊗ ½(1 + G_xxᵀ G_xx). -/
theorem cloud_diagonal (hγ : Anticommuting γ) (hG : Gᵀ = -G) (pure : G * G = -1) (x : p) (a b : N) (i j : {i // f i = x}) :
    (1 - halfCommutator γ f G * halfCommutator γ f G) (a, i.1) (b, j.1)
      = (1 : Matrix N N ℝ) a b * ((1 / 2 : ℝ) • (1 + (block f G x x)ᵀ * block f G x x)) i j := by
  have all : ∑ w, (∑ k, if f k = w then G i k * G k j else 0) = -(1 : Matrix n n ℝ) i j := by
    rw [Finset.sum_comm]
    have := congrFun (congrFun pure i) j
    rw [mul_apply] at this
    simpa using this
  have t : (block f G x x)ᵀ = -block f G x x := by
    ext i j; exact congrFun (congrFun hG i.1) j.1
  have d : ((block f G x x)ᵀ * block f G x x) i j = -∑ k, if f k = x then G i k * G k j else 0 := by
    rw [t, Matrix.neg_mul, neg_apply, block_mul_apply]
  have e : ∀ w, 1 / 4 * (∑ k, if f k = w then G i k * G k j else 0) * ((γ (f i) - γ w) * (γ w - γ (f j))) a b
      = (if w = x then 1 / 2 * ∑ k, if f k = w then G i k * G k j else 0 else 0) * (1 : Matrix N N ℝ) a b
        - 1 / 2 * (∑ k, if f k = w then G i k * G k j else 0) * (1 : Matrix N N ℝ) a b := by
    intro w
    rw [i.2, j.2]
    by_cases h : w = x
    · subst h; simp
    · rw [hγ.sub_mul_sub (Ne.symm h), if_neg h, smul_apply, smul_eq_mul]; ring
  rw [sub_apply, square_apply]
  simp_rw [e]
  rw [Finset.sum_sub_distrib, ← Finset.sum_mul, ← Finset.sum_mul, ← Finset.mul_sum, all, Finset.sum_ite_eq', if_pos (Finset.mem_univ _), smul_apply, add_apply, d]
  have o : (1 : Matrix (N × n) (N × n) ℝ) (a, i.1) (b, j.1) = (1 : Matrix N N ℝ) a b * (1 : Matrix {i // f i = x} {i // f i = x} ℝ) i j := by
    by_cases h : a = b <;> simp [one_apply, h, Subtype.ext_iff]
  have o' : (1 : Matrix n n ℝ) i.1 j.1 = (1 : Matrix {i // f i = x} {i // f i = x} ℝ) i j := by
    simp [one_apply, Subtype.ext_iff]
  rw [o, o', smul_eq_mul]
  ring

/-- γ x anticommutes with every sum of the others -/
theorem Anticommuting.anti_sum (hγ : Anticommuting γ) (c : p → ℝ) {x : p} {s : Finset p} (h : x ∉ s) :
    γ x * ∑ w ∈ s, c w • γ w = -((∑ w ∈ s, c w • γ w) * γ x) := by
  rw [Finset.mul_sum, Finset.sum_mul, ← Finset.sum_neg_distrib]
  refine Finset.sum_congr rfl fun w hw => ?_
  rw [Matrix.mul_smul, Matrix.smul_mul, hγ.anti x w (fun e => h (e ▸ hw)), smul_neg]

/-- the square of a sum of the γ x is a number: the sum of the squares of the coefficients -/
theorem Anticommuting.sum_sq (hγ : Anticommuting γ) (c : p → ℝ) (s : Finset p) :
    (∑ w ∈ s, c w • γ w) * ∑ w ∈ s, c w • γ w = (∑ w ∈ s, c w ^ 2) • (1 : Matrix N N ℝ) := by
  induction s using Finset.induction_on with
  | empty => simp
  | insert ha ih =>
    rename_i a s
    have e := hγ.anti_sum c ha
    rw [Finset.sum_insert ha, Finset.sum_insert ha]
    generalize ∑ w ∈ s, c w • γ w = v at *
    rw [Matrix.add_mul, Matrix.mul_add, Matrix.mul_add, ih, Matrix.smul_mul, Matrix.smul_mul, Matrix.mul_smul, Matrix.mul_smul, hγ.sq, e]
    module

/-- **The blocks of M beside the diagonal**, copy by copy: for x ≠ y and numbers c w the matrix ∑ ¼ c w (γ x - γ w)(γ w - γ y) is a multiple of an orthogonal matrix -/
theorem Anticommuting.path_gram (hγ : Anticommuting γ) (c : p → ℝ) {x y : p} (h : x ≠ y) :
    (∑ w, (1 / 4 * c w) • ((γ x - γ w) * (γ w - γ y)))ᵀ * ∑ w, (1 / 4 * c w) • ((γ x - γ w) * (γ w - γ y))
      = (1 / 8 * (∑ w ∈ {x, y}ᶜ, c w ^ 2 + (∑ w ∈ {x, y}ᶜ, c w) ^ 2)) • (1 : Matrix N N ℝ) := by
  have e1 : ∑ w, (1 / 4 * c w) • ((γ x - γ w) * (γ w - γ y)) = ∑ w ∈ {x, y}ᶜ, (1 / 4 * c w) • ((γ x - γ w) * (γ w - γ y)) := by
    refine (Finset.sum_subset (Finset.subset_univ _) fun w _ hw => ?_).symm
    rw [Finset.mem_compl, not_not, Finset.mem_insert, Finset.mem_singleton] at hw
    rcases hw with rfl | rfl <;> simp
  have e2 : ∑ w ∈ {x, y}ᶜ, (1 / 4 * c w) • ((γ x - γ w) * (γ w - γ y))
      = (1 / 4 : ℝ) • (γ x * (∑ w ∈ {x, y}ᶜ, c w • γ w) + (∑ w ∈ {x, y}ᶜ, c w • γ w) * γ y - (∑ w ∈ {x, y}ᶜ, c w) • (1 + γ x * γ y)) := by
    rw [Finset.mul_sum, Finset.sum_mul, Finset.sum_smul, ← Finset.sum_add_distrib, ← Finset.sum_sub_distrib, Finset.smul_sum]
    refine Finset.sum_congr rfl fun w _ => ?_
    simp only [Matrix.sub_mul, Matrix.mul_sub, Matrix.mul_smul, Matrix.smul_mul, hγ.sq]
    module
  have hx := hγ.anti_sum c (x := x) (s := {x, y}ᶜ) (by simp)
  have hy := hγ.anti_sum c (x := y) (s := {x, y}ᶜ) (by simp)
  have hv := hγ.sum_sq c {x, y}ᶜ
  have tv : (∑ w ∈ {x, y}ᶜ, c w • γ w)ᵀ = ∑ w ∈ {x, y}ᶜ, c w • γ w := by
    rw [transpose_sum]; exact Finset.sum_congr rfl fun w _ => by rw [transpose_smul, hγ.symm]
  rw [e1, e2]
  generalize ∑ w ∈ {x, y}ᶜ, c w • γ w = v at *
  generalize ∑ w ∈ {x, y}ᶜ, c w ^ 2 = q at *
  generalize ∑ w ∈ {x, y}ᶜ, c w = s at *
  have hxy := hγ.anti y x h.symm
  have sx := hγ.sq x
  have sy := hγ.sq y
  have a1 : ∀ Z, γ x * (v * Z) = -(v * (γ x * Z)) := fun Z => by rw [← Matrix.mul_assoc, hx, Matrix.neg_mul, Matrix.mul_assoc]
  have a2 : ∀ Z, γ y * (v * Z) = -(v * (γ y * Z)) := fun Z => by rw [← Matrix.mul_assoc, hy, Matrix.neg_mul, Matrix.mul_assoc]
  have a3 : ∀ Z, γ y * (γ x * Z) = -(γ x * (γ y * Z)) := fun Z => by rw [← Matrix.mul_assoc, hxy, Matrix.neg_mul, Matrix.mul_assoc]
  have a4 : ∀ Z, v * (v * Z) = q • Z := fun Z => by rw [← Matrix.mul_assoc, hv, Matrix.smul_mul, Matrix.one_mul]
  have a5 : ∀ Z, γ x * (γ x * Z) = Z := fun Z => by rw [← Matrix.mul_assoc, sx, Matrix.one_mul]
  have a6 : ∀ Z, γ y * (γ y * Z) = Z := fun Z => by rw [← Matrix.mul_assoc, sy, Matrix.one_mul]
  rw [transpose_smul, transpose_sub, transpose_add, transpose_smul, transpose_add, transpose_one, transpose_mul, transpose_mul, transpose_mul, tv, hγ.symm, hγ.symm]
  simp only [Matrix.smul_mul, Matrix.mul_smul, Matrix.sub_mul, Matrix.mul_sub, Matrix.add_mul, Matrix.mul_add, Matrix.mul_one, Matrix.one_mul, Matrix.mul_assoc,
    hx, hy, hxy, hv, sx, sy, a1, a2, a3, a4, a5, a6, Matrix.mul_neg, Matrix.neg_mul, neg_neg, smul_add, smul_sub, smul_neg, smul_smul]
  module

/-- the sum of the squares of the entries of M between the copies of two operators of different parties -/
theorem cloud_beside (hγ : Anticommuting γ) {i j : n} (h : f i ≠ f j) :
    ∑ a, ∑ b, (1 - halfCommutator γ f G * halfCommutator γ f G) (a, i) (b, j) ^ 2
      = Fintype.card N / 8 * (∑ w ∈ {f i, f j}ᶜ, (∑ k, if f k = w then G i k * G k j else 0) ^ 2
        + (∑ w ∈ {f i, f j}ᶜ, ∑ k, if f k = w then G i k * G k j else 0) ^ 2) := by
  have g := congrArg trace (hγ.path_gram (fun w => ∑ k, if f k = w then G i k * G k j else 0) h)
  have e : ∀ a b, (1 - halfCommutator γ f G * halfCommutator γ f G) (a, i) (b, j) ^ 2
      = (∑ w, (1 / 4 * ∑ k, if f k = w then G i k * G k j else 0) • ((γ (f i) - γ w) * (γ w - γ (f j)))) a b ^ 2 := by
    intro a b
    have o : (1 : Matrix (N × n) (N × n) ℝ) (a, i) (b, j) = 0 := one_apply_ne fun q => h (congrArg (fun s : N × n => f s.2) q)
    rw [sub_apply, o, square_apply, zero_sub, neg_sq, Matrix.sum_apply]
    simp_rw [smul_apply, smul_eq_mul]
  simp_rw [e]
  have q := squares_eq (∑ w, (1 / 4 * ∑ k, if f k = w then G i k * G k j else 0) • ((γ (f i) - γ w) * (γ w - γ (f j))))
  rw [Finset.sum_comm, ← q, squares, g, trace_smul, trace_one, smul_eq_mul]
  ring

/-- a sum over all pairs of operators of two different parties, sorted by the parties -/
theorem sum_parties (f : n → p) (T : n → n → ℝ) :
    ∑ i, ∑ j, (if f i = f j then 0 else T i j) = ∑ x, ∑ y ∈ {x}ᶜ, ∑ j : {j // f j = y}, ∑ i : {i // f i = x}, T i j := by
  rw [← Fintype.sum_fiberwise f]
  refine Finset.sum_congr rfl fun x _ => ?_
  rw [Finset.sum_comm, ← Fintype.sum_fiberwise f]
  have s : ∑ y ∈ {x}ᶜ, ∑ j : {j // f j = y}, ∑ i : {i // f i = x}, T i j = ∑ y ∈ {x}ᶜ, ∑ j : {j // f j = y}, ∑ i : {i // f i = x}, if f i = f j then 0 else T i j := by
    refine Finset.sum_congr rfl fun y hy => Finset.sum_congr rfl fun j _ => Finset.sum_congr rfl fun i _ => (if_neg ?_).symm
    rw [i.2, j.2]; exact fun e => by simp [e] at hy
  rw [s]
  refine (Finset.sum_subset (Finset.subset_univ _) fun y _ hy => ?_).symm
  have e : y = x := by simpa using hy
  subst e
  exact Finset.sum_eq_zero fun j _ => Finset.sum_eq_zero fun i _ => if_pos (i.2.trans j.2.symm)

/-- **The squares of all entries of M beside the diagonal blocks.** x and y run over the pairs of different parties, and w over the other parties. -/
theorem cloud_squares (hγ : Anticommuting γ) :
    ∑ s : N × n, ∑ t : N × n, (if f s.2 = f t.2 then 0 else (1 - halfCommutator γ f G * halfCommutator γ f G) s t ^ 2)
      = Fintype.card N / 8 * ∑ x, ∑ y ∈ {x}ᶜ, (∑ w ∈ {x, y}ᶜ, squares (block f G x w * block f G w y) + squares (∑ w ∈ {x, y}ᶜ, block f G x w * block f G w y)) := by
  have l : ∑ s : N × n, ∑ t : N × n, (if f s.2 = f t.2 then 0 else (1 - halfCommutator γ f G * halfCommutator γ f G) s t ^ 2)
      = ∑ i, ∑ j, if f i = f j then 0 else Fintype.card N / 8 * (∑ w ∈ {f i, f j}ᶜ, (∑ k, if f k = w then G i k * G k j else 0) ^ 2
        + (∑ w ∈ {f i, f j}ᶜ, ∑ k, if f k = w then G i k * G k j else 0) ^ 2) := by
    simp_rw [Fintype.sum_prod_type]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun i _ => ?_
    simp_rw [Finset.sum_comm (s := (Finset.univ : Finset N)) (t := (Finset.univ : Finset n))]
    refine Finset.sum_congr rfl fun j _ => ?_
    by_cases h : f i = f j
    · simp [h]
    · simp_rw [if_neg h]; exact cloud_beside hγ h
  rw [l, sum_parties, Finset.mul_sum]
  refine Finset.sum_congr rfl fun x _ => ?_
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun y _ => ?_
  simp_rw [squares_eq, Matrix.sum_apply, block_mul_apply]
  rw [Finset.sum_comm (s := ({x, y}ᶜ : Finset p)), ← Finset.sum_add_distrib, Finset.mul_sum]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [Finset.sum_comm (s := ({x, y}ᶜ : Finset p)), ← Finset.sum_add_distrib, Finset.mul_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [i.2, j.2]

-- Part D. The theorem.

/-- a positive semidefinite matrix whose determinant is not 0 is positive definite -/
theorem posDef_of_det {M : Matrix m m ℝ} (hM : M.PosSemidef) (h : det M ≠ 0) : M.PosDef := by
  refine ⟨hM.1, fun v hv => lt_of_le_of_ne (hM.2 v) fun z => ?_⟩
  exact h (exists_mulVec_eq_zero_iff.1 ⟨v, hv, (hM.dotProduct_mulVec_zero_iff v).1 z.symm⟩)

/-- the determinant of the block of M on the party x -/
theorem cloud_block_det (hγ : Anticommuting γ) (hG : Gᵀ = -G) (pure : G * G = -1) (x : p) :
    det ((1 - halfCommutator γ f G * halfCommutator γ f G).toSquareBlock (fun s => f s.2) x)
      = det ((1 / 2 : ℝ) • (1 + (block f G x x)ᵀ * block f G x x)) ^ Fintype.card N := by
  let e : N × {i // f i = x} ≃ {s : N × n // f s.2 = x} :=
    { toFun := fun s => ⟨(s.1, s.2.1), s.2.2⟩, invFun := fun s => (s.1.1, ⟨s.1.2, s.2⟩), left_inv := fun _ => rfl, right_inv := fun _ => rfl }
  have b : ((1 - halfCommutator γ f G * halfCommutator γ f G).toSquareBlock (fun s => f s.2) x).submatrix e e
      = (1 : Matrix N N ℝ) ⊗ₖ ((1 / 2 : ℝ) • (1 + (block f G x x)ᵀ * block f G x x)) := by
    ext ⟨a, i⟩ ⟨b, j⟩
    exact cloud_diagonal hγ hG pure x a b i j
  rw [← det_submatrix_equiv_self e, b, det_kronecker, det_one, one_pow, one_mul]

/-- the factor of each party is positive -/
theorem cloud_block_pos (f : n → p) (G : Matrix n n ℝ) (x : p) : 0 < det ((1 / 2 : ℝ) • (1 + (block f G x x)ᵀ * block f G x x)) := (factor_posDef _).det_pos

/-- the bound, for the H of the definition above -/
theorem cloud_bound (G : Matrix n n ℝ) (hG : Gᵀ = -G) (pure : G * G = -1) (f : n → p) (γ : p → Matrix N N ℝ) (hγ : Anticommuting γ) :
    Real.exp (Fintype.card N / 16 * ∑ x, ∑ y ∈ {x}ᶜ, (∑ w ∈ {x, y}ᶜ, squares (block f G x w * block f G w y)
        + squares (∑ w ∈ {x, y}ᶜ, block f G x w * block f G w y)))
      * det (1 - halfCommutator γ f G * halfCommutator γ f G)
      ≤ ∏ x, det ((1 / 2 : ℝ) • (1 + (block f G x x)ᵀ * block f G x x)) ^ Fintype.card N := by
  obtain ⟨p0, p1⟩ := cloud_between (f := f) hγ hG pure
  by_cases h : det (1 - halfCommutator γ f G * halfCommutator γ f G) = 0
  · rw [h, mul_zero]
    exact Finset.prod_nonneg fun x _ => pow_nonneg (cloud_block_pos f G x).le _
  · have a := fischer_parties (posDef_of_det p0 h) p1 fun s => f s.2
    simp_rw [cloud_block_det hγ hG pure] at a
    rw [cloud_squares hγ] at a
    convert a using 3
    ring

/-- a sum of squares is not negative -/
theorem squares_nonneg (M : Matrix m n ℝ) : 0 ≤ squares M := by
  rw [squares_eq]; exact Finset.sum_nonneg fun _ _ => Finset.sum_nonneg fun _ _ => sq_nonneg _

/-- and it is 0 only for M = 0 -/
theorem squares_zero {M : Matrix m n ℝ} (h : squares M = 0) : M = 0 := by
  rw [squares_eq] at h
  ext i j
  have a := (Finset.sum_eq_zero_iff_of_nonneg fun j _ => Finset.sum_nonneg fun i _ => sq_nonneg (M i j)).1 h j (Finset.mem_univ _)
  exact pow_eq_zero_iff two_ne_zero |>.1 ((Finset.sum_eq_zero_iff_of_nonneg fun i _ => sq_nonneg (M i j)).1 a i (Finset.mem_univ _))

/-- the case of equality, for the H of the definition above -/
theorem cloud_equal [Nonempty N] (G : Matrix n n ℝ) (hG : Gᵀ = -G) (pure : G * G = -1) (f : n → p) (γ : p → Matrix N N ℝ) (hγ : Anticommuting γ) :
    det (1 - halfCommutator γ f G * halfCommutator γ f G) = ∏ x, det ((1 / 2 : ℝ) • (1 + (block f G x x)ᵀ * block f G x x)) ^ Fintype.card N
      ↔ ∀ x w y, x ≠ w → w ≠ y → x ≠ y → block f G x w * block f G w y = 0 := by
  have pos : 0 < ∏ x, det ((1 / 2 : ℝ) • (1 + (block f G x x)ᵀ * block f G x x)) ^ Fintype.card N :=
    Finset.prod_pos fun x _ => pow_pos (cloud_block_pos f G x) _
  constructor
  · intro h x w y xw wy xy
    have a := cloud_bound G hG pure f γ hγ
    rw [h] at a
    have b : Real.exp _ ≤ 1 := le_of_mul_le_mul_right (by rwa [one_mul]) pos
    rw [Real.exp_le_one_iff] at b
    have c : (0 : ℝ) < Fintype.card N / 16 := by have := Fintype.card_pos (α := N); positivity
    have n1 : ∀ x y, 0 ≤ ∑ w ∈ {x, y}ᶜ, squares (block f G x w * block f G w y) := fun x y => Finset.sum_nonneg fun w _ => squares_nonneg _
    have n2 : ∀ x y, 0 ≤ squares (∑ w ∈ {x, y}ᶜ, block f G x w * block f G w y) := fun x y => squares_nonneg _
    have z := le_antisymm (nonpos_of_mul_nonpos_right b c) (Finset.sum_nonneg fun x _ => Finset.sum_nonneg fun y _ => add_nonneg (n1 x y) (n2 x y))
    have z1 := (Finset.sum_eq_zero_iff_of_nonneg fun x _ => Finset.sum_nonneg fun y _ => add_nonneg (n1 x y) (n2 x y)).1 z x (Finset.mem_univ _)
    have z2 := (Finset.sum_eq_zero_iff_of_nonneg fun y _ => add_nonneg (n1 x y) (n2 x y)).1 z1 y (by simpa using xy.symm)
    have z3 := (Finset.sum_eq_zero_iff_of_nonneg fun w _ => squares_nonneg _).1 ((add_eq_zero_iff_of_nonneg (n1 x y) (n2 x y)).1 z2).1 w (by simp [xw.symm, wy])
    exact squares_zero z3
  · intro h
    -- M has no entry between two parties
    have z : ∀ s t : N × n, f s.2 ≠ f t.2 → (1 - halfCommutator γ f G * halfCommutator γ f G) s t = 0 := by
      have e := cloud_squares (f := f) (G := G) hγ
      have r : ∑ x, ∑ y ∈ {x}ᶜ, (∑ w ∈ {x, y}ᶜ, squares (block f G x w * block f G w y) + squares (∑ w ∈ {x, y}ᶜ, block f G x w * block f G w y)) = 0 := by
        refine Finset.sum_eq_zero fun x _ => Finset.sum_eq_zero fun y hy => ?_
        have xy : x ≠ y := fun e => by simp [e] at hy
        have b : ∀ w ∈ ({x, y}ᶜ : Finset p), block f G x w * block f G w y = 0 := fun w hw => by
          simp only [Finset.mem_compl, Finset.mem_insert, Finset.mem_singleton, not_or] at hw
          exact h x w y (Ne.symm hw.1) hw.2 xy
        rw [Finset.sum_congr rfl fun w hw => by rw [b w hw], Finset.sum_eq_zero b]
        simp [squares]
      rw [r, mul_zero] at e
      intro s t st
      have n0 : ∀ s t : N × n, 0 ≤ if f s.2 = f t.2 then 0 else (1 - halfCommutator γ f G * halfCommutator γ f G) s t ^ 2 := fun s t => by
        split_ifs; exacts [le_rfl, sq_nonneg _]
      have a := (Finset.sum_eq_zero_iff_of_nonneg fun t _ => n0 s t).1
        ((Finset.sum_eq_zero_iff_of_nonneg fun s _ => Finset.sum_nonneg fun t _ => n0 s t).1 e s (Finset.mem_univ _)) t (Finset.mem_univ _)
      rw [if_neg st] at a
      exact pow_eq_zero_iff two_ne_zero |>.1 a
    letI : LinearOrder p := LinearOrder.lift' (Fintype.equivFin p) (Fintype.equivFin p).injective
    have t : BlockTriangular (1 - halfCommutator γ f G * halfCommutator γ f G) fun s : N × n => f s.2 := fun s t st => z s t st.ne'
    rw [t.det_fintype]
    exact Finset.prod_congr rfl fun x _ => by convert cloud_block_det hγ hG pure x

/-- **The bound, for any number of parties.** G is the covariance of a pure Gaussian state, and f i is the party of the Majorana operator i.
The matrices γ x are anticommuting involutions, one for each party. H has the entries ½ (γ x - γ y) a b · G i j, where x and y are the parties of i and j.
Then the product over the parties x of det ½(1 + G_xxᵀ G_xx) to the power |N| is at least det (1 - H²) times e to the power |N|/16 · R.
R runs over all pairs of different parties x and y: add the squares of the entries of G_xw G_wy for each third party w, and the squares of the entries of the sum of these products over w. -/
theorem gaussian_cloud (G : Matrix n n ℝ) (hG : Gᵀ = -G) (pure : G * G = -1) (f : n → p) (γ : p → Matrix N N ℝ) (hγ : Anticommuting γ)
    (H : Matrix (N × n) (N × n) ℝ) (hH : ∀ a i b j, H (a, i) (b, j) = 1 / 2 * (γ (f i) - γ (f j)) a b * G i j) :
    Real.exp (Fintype.card N / 16 * ∑ x, ∑ y ∈ {x}ᶜ, (∑ w ∈ {x, y}ᶜ, squares (block f G x w * block f G w y)
        + squares (∑ w ∈ {x, y}ᶜ, block f G x w * block f G w y))) * det (1 - H * H)
      ≤ ∏ x, det ((1 / 2 : ℝ) • (1 + (block f G x x)ᵀ * block f G x x)) ^ Fintype.card N := by
  obtain rfl : H = halfCommutator γ f G := by ext ⟨a, i⟩ ⟨b, j⟩; exact hH a i b j
  exact cloud_bound G hG pure f γ hγ

/-- **The sign and the case of equality, for any number of parties.** det (1 - H²) is at most the product over the parties x of det ½(1 + G_xxᵀ G_xx) to the power |N|.
The two are equal exactly if G_xw G_wy = 0 for all three different parties x, w and y.
In words: inside each party w, the directions that are correlated with x are orthogonal to those that are correlated with y. -/
theorem gaussian_cloud_equal [Nonempty N] (G : Matrix n n ℝ) (hG : Gᵀ = -G) (pure : G * G = -1) (f : n → p) (γ : p → Matrix N N ℝ) (hγ : Anticommuting γ)
    (H : Matrix (N × n) (N × n) ℝ) (hH : ∀ a i b j, H (a, i) (b, j) = 1 / 2 * (γ (f i) - γ (f j)) a b * G i j) :
    det (1 - H * H) ≤ ∏ x, det ((1 / 2 : ℝ) • (1 + (block f G x x)ᵀ * block f G x x)) ^ Fintype.card N ∧
    (det (1 - H * H) = ∏ x, det ((1 / 2 : ℝ) • (1 + (block f G x x)ᵀ * block f G x x)) ^ Fintype.card N
      ↔ ∀ x w y, x ≠ w → w ≠ y → x ≠ y → block f G x w * block f G w y = 0) := by
  obtain rfl : H = halfCommutator γ f G := by ext ⟨a, i⟩ ⟨b, j⟩; exact hH a i b j
  refine ⟨le_trans ?_ (cloud_bound G hG pure f γ hγ), cloud_equal G hG pure f γ hγ⟩
  refine le_mul_of_one_le_left (det_nonneg_of_psd (cloud_between hγ hG pure).1) (Real.one_le_exp (mul_nonneg (by positivity) ?_))
  exact Finset.sum_nonneg fun x _ => Finset.sum_nonneg fun y _ => add_nonneg (Finset.sum_nonneg fun w _ => squares_nonneg _) (squares_nonneg _)

/-- **Such matrices exist for every finite set of parties.** Each new party doubles the number of copies. -/
theorem exists_anticommuting (p : Type*) [Fintype p] [DecidableEq p] :
    ∃ (N : Type) (_ : Fintype N) (_ : DecidableEq N) (_ : Nonempty N) (γ : p → Matrix N N ℝ), Anticommuting γ := by
  have fin : ∀ q : ℕ, ∃ (N : Type) (_ : Fintype N) (_ : DecidableEq N) (_ : Nonempty N) (γ : Fin q → Matrix N N ℝ), Anticommuting γ := by
    intro q
    induction q with
    | zero => exact ⟨Unit, inferInstance, inferInstance, inferInstance, fun x => x.elim0, ⟨fun x => x.elim0, fun x => x.elim0, fun x => x.elim0⟩⟩
    | succ q ih =>
      obtain ⟨N, _, _, _, γ, h⟩ := ih
      refine ⟨N ⊕ N, inferInstance, inferInstance, inferInstance, Fin.cons (fromBlocks 1 0 0 (-1)) fun x => fromBlocks 0 (γ x) (γ x) 0, ⟨?_, ?_, ?_⟩⟩
      · intro x
        refine Fin.cases ?_ (fun x => ?_) x
        · rw [Fin.cons_zero, fromBlocks_transpose]; simp
        · rw [Fin.cons_succ, fromBlocks_transpose, h.symm]; simp
      · intro x
        refine Fin.cases ?_ (fun x => ?_) x
        · rw [Fin.cons_zero, fromBlocks_multiply, ← fromBlocks_one]; simp
        · rw [Fin.cons_succ, fromBlocks_multiply, ← fromBlocks_one]; simp [h.sq]
      · intro x y
        refine Fin.cases ?_ (fun x => ?_) x <;> refine Fin.cases ?_ (fun y => ?_) y
        · exact fun e => absurd rfl e
        · intro _; rw [Fin.cons_zero, Fin.cons_succ, fromBlocks_multiply, fromBlocks_multiply, fromBlocks_neg]; simp
        · intro _; rw [Fin.cons_zero, Fin.cons_succ, fromBlocks_multiply, fromBlocks_multiply, fromBlocks_neg]; simp
        · intro e; rw [Fin.cons_succ, Fin.cons_succ, fromBlocks_multiply, fromBlocks_multiply, fromBlocks_neg, h.anti x y fun c => e (by rw [c])]; simp
  obtain ⟨N, i1, i2, i3, γ, h⟩ := fin (Fintype.card p)
  exact ⟨N, i1, i2, i3, fun x => γ (Fintype.equivFin p x), ⟨fun x => h.symm _, fun x => h.sq _, fun x y e => h.anti _ _ fun c => e ((Fintype.equivFin p).injective c)⟩⟩

-- Part E. Three parties, in the notation of GaussianSharp.lean.

/-- the party of an operator of A, B and C: 0 for A, 1 for B and 2 for C -/
def party : (m ⊕ n) ⊕ l → Fin 3 := Sum.elim (Sum.elim (fun _ => 0) fun _ => 1) fun _ => 2

/-- the operators of A -/
def fiberA : m ≃ {i : (m ⊕ n) ⊕ l // party i = 0} where
  toFun i := ⟨inA i, rfl⟩
  invFun i := match i with
    | ⟨Sum.inl (Sum.inl i), _⟩ => i
    | ⟨Sum.inl (Sum.inr _), h⟩ => absurd h (by simp [party])
    | ⟨Sum.inr _, h⟩ => absurd h (by simp [party])
  left_inv _ := rfl
  right_inv i := match i with
    | ⟨Sum.inl (Sum.inl _), _⟩ => rfl
    | ⟨Sum.inl (Sum.inr _), h⟩ => absurd h (by simp [party])
    | ⟨Sum.inr _, h⟩ => absurd h (by simp [party])

/-- the operators of B -/
def fiberB : n ≃ {i : (m ⊕ n) ⊕ l // party i = 1} where
  toFun i := ⟨inB i, rfl⟩
  invFun i := match i with
    | ⟨Sum.inl (Sum.inr i), _⟩ => i
    | ⟨Sum.inl (Sum.inl _), h⟩ => absurd h (by simp [party])
    | ⟨Sum.inr _, h⟩ => absurd h (by simp [party])
  left_inv _ := rfl
  right_inv i := match i with
    | ⟨Sum.inl (Sum.inr _), _⟩ => rfl
    | ⟨Sum.inl (Sum.inl _), h⟩ => absurd h (by simp [party])
    | ⟨Sum.inr _, h⟩ => absurd h (by simp [party])

/-- the operators of C -/
def fiberC : l ≃ {i : (m ⊕ n) ⊕ l // party i = 2} where
  toFun i := ⟨inC i, rfl⟩
  invFun i := match i with
    | ⟨Sum.inr i, _⟩ => i
    | ⟨Sum.inl (Sum.inl _), h⟩ => absurd h (by simp [party])
    | ⟨Sum.inl (Sum.inr _), h⟩ => absurd h (by simp [party])
  left_inv _ := rfl
  right_inv i := match i with
    | ⟨Sum.inr _, _⟩ => rfl
    | ⟨Sum.inl (Sum.inl _), h⟩ => absurd h (by simp [party])
    | ⟨Sum.inl (Sum.inr _), h⟩ => absurd h (by simp [party])

/-- a sum of squares does not depend on the names of the rows and columns -/
theorem squares_equiv {a b : Type*} [Fintype a] [Fintype b] [DecidableEq a] [DecidableEq b] (M : Matrix m n ℝ) (e : a ≃ m) (e' : b ≃ n) :
    squares (M.submatrix e e') = squares M := by
  rw [squares_eq, squares_eq, ← Equiv.sum_comp e']
  exact Finset.sum_congr rfl fun j _ => Equiv.sum_comp e fun i => M i (e' j) ^ 2

/-- nor on the order of rows and columns -/
theorem squares_transpose (M : Matrix m n ℝ) : squares Mᵀ = squares M := by
  rw [squares_eq, squares_eq, Finset.sum_comm]; rfl

variable {f : n → p} {G : Matrix n n ℝ} {a b c : Type*} [Fintype a] [Fintype b] [Fintype c] [DecidableEq a] [DecidableEq b] [DecidableEq c]

/-- the same for a product of two blocks -/
theorem block_squares_equiv {x w y : p} (ex : a ≃ {i // f i = x}) (ew : c ≃ {i // f i = w}) (ey : b ≃ {i // f i = y}) :
    squares (block f G x w * block f G w y)
      = squares (G.submatrix (fun i => (ex i).1) (fun i => (ew i).1) * G.submatrix (fun i => (ew i).1) fun i => (ey i).1) := by
  rw [← squares_equiv _ ex ey, ← submatrix_mul_equiv _ _ ex ew ey]; rfl

/-- and for the factor of one party -/
theorem block_det_equiv {x : p} (e : a ≃ {i // f i = x}) : det ((1 / 2 : ℝ) • (1 + (block f G x x)ᵀ * block f G x x))
    = det ((1 / 2 : ℝ) • (1 + (G.submatrix (fun i => (e i).1) fun i => (e i).1)ᵀ * G.submatrix (fun i => (e i).1) fun i => (e i).1)) := by
  rw [← det_submatrix_equiv_self e]
  have h : ((1 / 2 : ℝ) • (1 + (block f G x x)ᵀ * block f G x x)).submatrix e e
      = (1 / 2 : ℝ) • ((1 : Matrix {i // f i = x} {i // f i = x} ℝ).submatrix e e + ((block f G x x)ᵀ * block f G x x).submatrix e e) := rfl
  rw [h, submatrix_one_equiv, ← submatrix_mul_equiv _ _ e e e]; rfl

/-- the way from one party through a second one to the third, and the way back -/
theorem squares_back (hG : Gᵀ = -G) (e₁ : a → n) (e₂ : c → n) (e₃ : b → n) :
    squares (G.submatrix e₁ e₂ * G.submatrix e₂ e₃) = squares (G.submatrix e₃ e₂ * G.submatrix e₂ e₁) := by
  rw [← squares_transpose, transpose_mul, transpose_submatrix, transpose_submatrix, hG]
  show squares (-G.submatrix e₃ e₂ * -G.submatrix e₂ e₁) = _
  rw [Matrix.neg_mul, Matrix.mul_neg, neg_neg]

/-- **The bound for three parties.** The product of det ½(1 + G_xxᵀ G_xx) to the power |N| for A, B and C is at least
det (1 - H²) times e to the power |N|/4 · (|G_AC G_CB|² + |G_CB G_BA|² + |G_CA G_AB|²). -/
theorem gaussian_cloud_three (G : Matrix ((m ⊕ n) ⊕ l) ((m ⊕ n) ⊕ l) ℝ) (hG : Gᵀ = -G) (pure : G * G = -1) (γ : Fin 3 → Matrix N N ℝ) (hγ : Anticommuting γ)
    (H : Matrix (N × ((m ⊕ n) ⊕ l)) (N × ((m ⊕ n) ⊕ l)) ℝ) (hH : ∀ a i b j, H (a, i) (b, j) = 1 / 2 * (γ (party i) - γ (party j)) a b * G i j) :
    Real.exp (Fintype.card N / 4 * (squares (G.submatrix inA inC * G.submatrix inC inB) + squares (G.submatrix inC inB * G.submatrix inB inA)
          + squares (G.submatrix inC inA * G.submatrix inA inB)))
      * det (1 - H * H)
      ≤ (det ((1 / 2 : ℝ) • (1 + (G.submatrix inA inA)ᵀ * G.submatrix inA inA)) * det ((1 / 2 : ℝ) • (1 + (G.submatrix inB inB)ᵀ * G.submatrix inB inB))
          * det ((1 / 2 : ℝ) • (1 + (G.submatrix inC inC)ᵀ * G.submatrix inC inC))) ^ Fintype.card N := by
  have q := gaussian_cloud G hG pure party γ hγ H hH
  have c0 : ({0}ᶜ : Finset (Fin 3)) = {1, 2} := by decide
  have c1 : ({1}ᶜ : Finset (Fin 3)) = {0, 2} := by decide
  have c2 : ({2}ᶜ : Finset (Fin 3)) = {0, 1} := by decide
  have c01 : ({0, 1}ᶜ : Finset (Fin 3)) = {2} := by decide
  have c02 : ({0, 2}ᶜ : Finset (Fin 3)) = {1} := by decide
  have c12 : ({1, 2}ᶜ : Finset (Fin 3)) = {0} := by decide
  have c10 : ({1, 0}ᶜ : Finset (Fin 3)) = {2} := by decide
  have c20 : ({2, 0}ᶜ : Finset (Fin 3)) = {1} := by decide
  have c21 : ({2, 1}ᶜ : Finset (Fin 3)) = {0} := by decide
  rw [Fin.prod_univ_three, Fin.sum_univ_three, c0, c1, c2, Finset.sum_pair (by decide), Finset.sum_pair (by decide), Finset.sum_pair (by decide),
    c01, c02, c12, c10, c20, c21] at q
  simp only [Finset.sum_singleton] at q
  rw [block_squares_equiv fiberA fiberC fiberB, block_squares_equiv fiberA fiberB fiberC, block_squares_equiv fiberB fiberC fiberA,
    block_squares_equiv fiberB fiberA fiberC, block_squares_equiv fiberC fiberB fiberA, block_squares_equiv fiberC fiberA fiberB,
    block_det_equiv fiberA, block_det_equiv fiberB, block_det_equiv fiberC] at q
  change Real.exp (Fintype.card N / 16 *
      ((squares (G.submatrix inA inC * G.submatrix inC inB) + squares (G.submatrix inA inC * G.submatrix inC inB)
          + (squares (G.submatrix inA inB * G.submatrix inB inC) + squares (G.submatrix inA inB * G.submatrix inB inC)))
        + (squares (G.submatrix inB inC * G.submatrix inC inA) + squares (G.submatrix inB inC * G.submatrix inC inA)
          + (squares (G.submatrix inB inA * G.submatrix inA inC) + squares (G.submatrix inB inA * G.submatrix inA inC)))
        + (squares (G.submatrix inC inB * G.submatrix inB inA) + squares (G.submatrix inC inB * G.submatrix inB inA)
          + (squares (G.submatrix inC inA * G.submatrix inA inB) + squares (G.submatrix inC inA * G.submatrix inA inB))))) * _
    ≤ det ((1 / 2 : ℝ) • (1 + (G.submatrix inA inA)ᵀ * G.submatrix inA inA)) ^ _ * det ((1 / 2 : ℝ) • (1 + (G.submatrix inB inB)ᵀ * G.submatrix inB inB)) ^ _
      * det ((1 / 2 : ℝ) • (1 + (G.submatrix inC inC)ᵀ * G.submatrix inC inC)) ^ _ at q
  rw [squares_back hG inA inB inC, squares_back hG inB inC inA, squares_back hG inB inA inC] at q
  rw [mul_pow, mul_pow]
  convert q using 3
  ring

end Obelisk

#print axioms Obelisk.fischer_parties
#print axioms Obelisk.gaussian_cloud
#print axioms Obelisk.gaussian_cloud_equal
#print axioms Obelisk.exists_anticommuting
#print axioms Obelisk.gaussian_cloud_three
