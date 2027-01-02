/-
  A lower bound for three parties from one matrix, as a statement about real matrices. Agent-written. Lean 4.15.0 with Mathlib v4.15.0.
  G is the covariance of a pure state of A, B and C: real, antisymmetric, and G² = -1. G_xy is its block between the parties x and y. All matrices have one row for each Majorana operator.
  D is the part of G inside the parties, and L = 3D - G. M is the matrix of GaussianReal.lean, and the number of a party x is det ½(1 + G_xxᵀ G_xx).
  Proved here: let 0 ≤ s ≤ 1 and α = (1 - s)/3, and let k be the number of eigenvalues of LᵀL that are at most s², each counted as often as it occurs.
  Then det M is at most ((1 + 4α³ + 3α⁴)/(1 + α²)³)^k times the product of the numbers of A, B and C. For s = 0 the base is 108/125, and k is the dimension of the kernel of L.
  Not in this file: what this determinant says about the state (GaussianLink.lean), that there are states for which this is an equality, and infinitely many modes.
  The proof in short. 6M = 2 + LᵀL, and G keeps lengths. So for a vector u with |Lu| ≤ s|u| the form of M is small and that of ½(1 + DᵀD) is large. This second matrix, K, has no entries between two parties,
  and inside the parties it is M. A determinant is at most e to the power (trace - size). Use this for S M with a matrix S that is made for the vectors u: S = K⁻¹ + b H Hᵀ + d Y Yᵀ.
  The columns of Y span the same space as the vectors u, and are orthonormal for K. Those of H are a basis, orthonormal for K, for the span of their parts in the three parties. There are 3k of them at most.
-/
import Mathlib
import Obelisk.GaussianReal

set_option linter.unusedSectionVars false

open Matrix

namespace Obelisk

variable {n k p : Type*} [Fintype n] [Fintype k] [Fintype p] [DecidableEq n] [DecidableEq k] [DecidableEq p]

-- Part A. One inequality for two positive semidefinite matrices, and the spectral theorem for real matrices.

/-- two positive semidefinite matrices: the product of the determinants is at most e to the power (trace of the product - size) -/
theorem det_mul_le_exp_trace {S M : Matrix n n ℝ} (hS : S.PosSemidef) (hM : M.PosSemidef) : det S * det M ≤ Real.exp (trace (S * M) - Fintype.card n) := by
  obtain ⟨B, rfl⟩ := posSemidef_iff_eq_transpose_mul_self.1 hS
  have := det_le_exp (hM.mul_mul_conjTranspose_same B)
  rw [det_mul, det_mul, trace_sub, trace_one, trace_mul_cycle] at this
  rw [det_mul]
  linarith [this]

/-- a real symmetric matrix that is positive semidefinite is O diag(c) Oᵀ, with O orthogonal and c ≥ 0 -/
theorem real_spectral {C : Matrix k k ℝ} (hC : C.PosSemidef) :
    ∃ (O : Matrix k k ℝ) (c : k → ℝ), O * Oᵀ = 1 ∧ (∀ j, 0 ≤ c j) ∧ Oᵀ * C * O = diagonal c ∧ C = O * diagonal c * Oᵀ := by
  have u : star (hC.1.eigenvectorUnitary : Matrix k k ℝ) * (hC.1.eigenvectorUnitary : Matrix k k ℝ) = 1 := (Matrix.mem_unitaryGroup_iff').1 hC.1.eigenvectorUnitary.2
  have v : (hC.1.eigenvectorUnitary : Matrix k k ℝ) * star (hC.1.eigenvectorUnitary : Matrix k k ℝ) = 1 := (Matrix.mem_unitaryGroup_iff).1 hC.1.eigenvectorUnitary.2
  have s := hC.1.spectral_theorem
  rw [star_eq_conjTranspose, conjTranspose_eq_transpose_of_trivial] at u v s
  have d : diagonal (RCLike.ofReal ∘ hC.1.eigenvalues) = (diagonal hC.1.eigenvalues : Matrix k k ℝ) := by congr 1
  rw [d] at s
  refine ⟨hC.1.eigenvectorUnitary, hC.1.eigenvalues, v, hC.eigenvalues_nonneg, ?_, s⟩
  generalize (hC.1.eigenvectorUnitary : Matrix k k ℝ) = O at *
  generalize hC.1.eigenvalues = c at *
  rw [s]
  calc Oᵀ * (O * diagonal c * Oᵀ) * O = (Oᵀ * O) * diagonal c * (Oᵀ * O) := by simp only [Matrix.mul_assoc]
    _ = diagonal c := by rw [u, Matrix.one_mul, Matrix.mul_one]

-- Part B. A basis for the span of the parts of some vectors in the parties.

/-- the projection onto the party x: a diagonal matrix with the entries 1 and 0 -/
def proj (f : n → p) (x : p) : Matrix n n ℝ := diagonal fun i => if f i = x then 1 else 0


theorem proj_transpose (f : n → p) (x : p) : (proj f x)ᵀ = proj f x := diagonal_transpose _

theorem proj_sum (f : n → p) : ∑ x, proj f x = 1 := by
  ext i j
  rw [Matrix.sum_apply]
  by_cases h : i = j
  · subst h; simp [proj]
  · simp [proj, h]

theorem proj_mul (f : n → p) (x y : p) : proj f x * proj f y = if x = y then proj f x else 0 := by
  rw [proj, proj, diagonal_mul_diagonal]
  by_cases h : x = y
  · subst h; rw [if_pos rfl]; exact congrArg diagonal (funext fun i => by split_ifs <;> simp)
  · rw [if_neg h, ← diagonal_zero]
    refine congrArg diagonal (funext fun i => ?_)
    by_cases a : f i = x
    · simp [a, h]
    · simp [a]

/-- a matrix without entries between two parties commutes with the projections -/
theorem proj_comm {f : n → p} {K : Matrix n n ℝ} (hb : ∀ i j, f i ≠ f j → K i j = 0) (x : p) : proj f x * K = K * proj f x := by
  ext i j
  rw [proj, diagonal_mul, mul_diagonal]
  by_cases h : f i = f j
  · rw [h, mul_comm]
  · rw [hb i j h]; ring

/-- **A basis.** K is positive definite and has no entries between two parties. Y has k columns. Then Y = H R, where each column of H lies in one party, and the columns of H are
orthonormal for K or 0. The list e says which are not 0. There are as many columns as parties times k. -/
theorem graded_basis {f : n → p} {K : Matrix n n ℝ} (hK : K.PosDef) (hb : ∀ i j, f i ≠ f j → K i j = 0) (Y : Matrix n k ℝ) :
    ∃ (H : Matrix n (p × k) ℝ) (R : Matrix (p × k) k ℝ) (e : p × k → ℝ), (∀ i z, f i ≠ z.1 → H i z = 0) ∧ Hᵀ * K * H = diagonal e ∧ (∀ z, e z * e z = e z) ∧ (∀ z, 0 ≤ e z ∧ e z ≤ 1)
      ∧ Y = H * R ∧ diagonal e * R = R ∧ H * diagonal e = H ∧ Rᵀ * R = Yᵀ * K * Y := by
  have hC : ∀ x, ((proj f x * Y)ᵀ * K * (proj f x * Y)).PosSemidef := fun x => by
    have := hK.posSemidef.conjTranspose_mul_mul_same (proj f x * Y)
    rwa [conjTranspose_eq_transpose_of_trivial] at this
  choose O c o pos d s using fun x => real_spectral (hC x)
  have sq : ∀ x j, √(c x j) * √(c x j) = c x j := fun x j => Real.mul_self_sqrt (pos x j)
  let t : p → k → ℝ := fun x j => (√(c x j))⁻¹
  let Hx : p → Matrix n k ℝ := fun x => proj f x * Y * O x * diagonal (t x)
  let Rx : p → Matrix k k ℝ := fun x => diagonal (fun j => √(c x j)) * (O x)ᵀ
  let e : p × k → ℝ := fun z => t z.1 z.2 * c z.1 z.2 * t z.1 z.2
  have e01 : ∀ x j, (c x j = 0 ∧ t x j * c x j * t x j = 0) ∨ (√(c x j) ≠ 0 ∧ t x j * c x j * t x j = 1) := fun x j => by
    by_cases h : c x j = 0
    · left; exact ⟨h, by rw [h]; ring⟩
    · right
      have h' : √(c x j) ≠ 0 := fun z => h (by rw [← sq x j, z, mul_zero])
      refine ⟨h', ?_⟩
      show (√(c x j))⁻¹ * c x j * (√(c x j))⁻¹ = 1
      nth_rewrite 2 [← sq x j]
      field_simp
  -- a column of the basis that belongs to the number 0 is 0
  have null : ∀ x, proj f x * Y * O x * diagonal (fun j => t x j * √(c x j)) = proj f x * Y * O x := fun x => by
    ext i j
    rw [mul_diagonal]
    rcases e01 x j with ⟨h, -⟩ | ⟨h, -⟩
    · have v : (fun i => (proj f x * Y * O x) i j) = 0 := by
        by_contra ne
        have a := hK.2 _ ne
        have b : star (fun i => (proj f x * Y * O x) i j) ⬝ᵥ K *ᵥ (fun i => (proj f x * Y * O x) i j) = ((proj f x * Y * O x)ᵀ * K * (proj f x * Y * O x)) j j := by
          generalize proj f x * Y * O x = W
          rw [Matrix.mul_assoc, star_trivial]; rfl
        rw [b, transpose_mul, show (O x)ᵀ * (proj f x * Y)ᵀ * K * (proj f x * Y * O x) = (O x)ᵀ * ((proj f x * Y)ᵀ * K * (proj f x * Y)) * O x by simp only [Matrix.mul_assoc], d, diagonal_apply_eq, h] at a
        exact lt_irrefl _ a
      rw [congrFun v i]; simp
    · rw [show t x j * √(c x j) = 1 from inv_mul_cancel₀ h, mul_one]
  have HR : ∀ x, Hx x * Rx x = proj f x * Y := fun x => by
    show proj f x * Y * O x * diagonal (t x) * (diagonal (fun j => √(c x j)) * (O x)ᵀ) = _
    rw [← Matrix.mul_assoc, Matrix.mul_assoc (proj f x * Y * O x), diagonal_mul_diagonal, null, Matrix.mul_assoc, o, Matrix.mul_one]
  have RR : ∀ x, (Rx x)ᵀ * Rx x = Yᵀ * (K * proj f x) * Y := fun x => by
    show (diagonal (fun j => √(c x j)) * (O x)ᵀ)ᵀ * (diagonal (fun j => √(c x j)) * (O x)ᵀ) = _
    rw [transpose_mul, transpose_transpose, diagonal_transpose, Matrix.mul_assoc, ← Matrix.mul_assoc (diagonal _), diagonal_mul_diagonal]
    simp only [sq]
    rw [← Matrix.mul_assoc, ← s x, transpose_mul, proj_transpose]
    calc Yᵀ * proj f x * K * (proj f x * Y) = Yᵀ * ((proj f x * K) * proj f x) * Y := by simp only [Matrix.mul_assoc]
      _ = _ := by rw [proj_comm hb, Matrix.mul_assoc K, proj_mul, if_pos rfl]
  refine ⟨of fun i z => Hx z.1 i z.2, of fun z j => Rx z.1 z.2 j, e, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro i z h
    show (proj f z.1 * Y * O z.1 * diagonal (t z.1)) i z.2 = 0
    rw [Matrix.mul_assoc, Matrix.mul_assoc, proj, diagonal_mul, if_neg h, zero_mul]
  · ext ⟨x, j⟩ ⟨y, l⟩
    show ((Hx x)ᵀ * K * Hx y) j l = _
    have a : (Hx x)ᵀ * K * Hx y = diagonal (t x) * ((O x)ᵀ * (Yᵀ * ((proj f x * K) * proj f y) * Y) * O y) * diagonal (t y) := by
      show (proj f x * Y * O x * diagonal (t x))ᵀ * K * (proj f y * Y * O y * diagonal (t y)) = _
      simp only [transpose_mul, diagonal_transpose, proj_transpose, Matrix.mul_assoc]
    rw [a, proj_comm hb, Matrix.mul_assoc K, proj_mul]
    by_cases h : x = y
    · subst h
      have b : Yᵀ * (K * proj f x) * Y = (proj f x * Y)ᵀ * K * (proj f x * Y) := by
        rw [transpose_mul, proj_transpose]
        calc Yᵀ * (K * proj f x) * Y = Yᵀ * ((proj f x * K) * proj f x) * Y := by rw [proj_comm hb, Matrix.mul_assoc K, proj_mul, if_pos rfl]
          _ = _ := by simp only [Matrix.mul_assoc]
      rw [if_pos rfl, b, d, diagonal_mul_diagonal, diagonal_mul_diagonal]
      by_cases g : j = l
      · subst g; rw [diagonal_apply_eq, diagonal_apply_eq]
      · rw [diagonal_apply_ne _ g, diagonal_apply_ne _ (by simp [g])]
    · rw [if_neg h, Matrix.mul_zero, Matrix.mul_zero, Matrix.zero_mul, Matrix.mul_zero, Matrix.zero_mul, Matrix.mul_zero, Matrix.zero_mul, zero_apply, diagonal_apply_ne _ (by simp [h])]
  · rintro ⟨x, j⟩
    show t x j * c x j * t x j * (t x j * c x j * t x j) = t x j * c x j * t x j
    rcases e01 x j with ⟨-, h⟩ | ⟨-, h⟩ <;> rw [h] <;> ring
  · rintro ⟨x, j⟩
    show 0 ≤ t x j * c x j * t x j ∧ t x j * c x j * t x j ≤ 1
    rcases e01 x j with ⟨-, h⟩ | ⟨-, h⟩ <;> rw [h] <;> norm_num
  · ext i j
    rw [mul_apply, Fintype.sum_prod_type]
    have a : ∀ x, ∑ l, Hx x i l * Rx x l j = (proj f x * Y) i j := fun x => by rw [← HR x, mul_apply]
    show Y i j = ∑ x, ∑ l, Hx x i l * Rx x l j
    simp_rw [a]
    rw [← Matrix.sum_apply, ← Matrix.sum_mul, proj_sum, Matrix.one_mul]
  · ext ⟨x, j⟩ l
    rw [diagonal_mul]
    show t x j * c x j * t x j * (diagonal (fun j => √(c x j)) * (O x)ᵀ) j l = (diagonal (fun j => √(c x j)) * (O x)ᵀ) j l
    rw [diagonal_mul]
    rcases e01 x j with ⟨h, h'⟩ | ⟨-, h⟩
    · rw [h', h]; simp
    · rw [h, one_mul]
  · ext i ⟨x, j⟩
    rw [mul_diagonal]
    show (proj f x * Y * O x * diagonal (t x)) i j * (t x j * c x j * t x j) = (proj f x * Y * O x * diagonal (t x)) i j
    rw [mul_diagonal]
    rcases e01 x j with ⟨h, h'⟩ | ⟨-, h⟩
    · rw [h', show t x j = 0 by show (√(c x j))⁻¹ = 0; rw [h]; simp]; ring
    · rw [h, mul_one]
  · ext i j
    rw [mul_apply, Fintype.sum_prod_type]
    have a : ∀ x, ∑ l, Rx x l i * Rx x l j = (Yᵀ * (K * proj f x) * Y) i j := fun x => by rw [← RR x, mul_apply]; rfl
    show ∑ x, ∑ l, Rx x l i * Rx x l j = _
    simp_rw [a]
    rw [← Matrix.sum_apply, ← Matrix.sum_mul, ← Matrix.mul_sum, ← Matrix.mul_sum, proj_sum, Matrix.mul_one]

-- Part C. A bound for a determinant.

/-- the inverse of a matrix without entries between two parties has none either -/
theorem inv_beside {f : n → p} {K : Matrix n n ℝ} (hK : K.PosDef) (hb : ∀ i j, f i ≠ f j → K i j = 0) {i j : n} (h : f i ≠ f j) : K⁻¹ i j = 0 := by
  have u : IsUnit (det K) := hK.det_pos.ne'.isUnit
  have c : K⁻¹ * proj f (f j) = proj f (f j) * K⁻¹ := by
    calc K⁻¹ * proj f (f j) = K⁻¹ * (proj f (f j) * K) * K⁻¹ := by rw [Matrix.mul_assoc, Matrix.mul_assoc, mul_nonsing_inv _ u, Matrix.mul_one]
      _ = K⁻¹ * (K * proj f (f j)) * K⁻¹ := by rw [proj_comm hb]
      _ = proj f (f j) * K⁻¹ := by rw [← Matrix.mul_assoc K⁻¹ K, nonsing_inv_mul _ u, Matrix.one_mul]
  have e := congrFun (congrFun c i) j
  rw [proj, mul_diagonal, diagonal_mul, if_pos rfl, if_neg h, mul_one, zero_mul] at e
  exact e

/-- two traces are equal if the first factor has no entries between two parties and the second factors agree inside the parties -/
theorem trace_same {f : n → p} {A K M : Matrix n n ℝ} (ha : ∀ i j, f i ≠ f j → A i j = 0) (same : ∀ i j, f i = f j → M i j = K i j) : trace (A * M) = trace (A * K) := by
  simp only [trace, diag_apply, mul_apply]
  refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
  by_cases h : f i = f j
  · rw [same j i h.symm]
  · rw [ha i j h, zero_mul, zero_mul]

/-- a determinant in the small space: E is the diagonal matrix of the list e of numbers 0 and 1, and R has orthonormal columns in the range of E -/
theorem small_det {q : Type*} [Fintype q] [DecidableEq q] {R : Matrix q k ℝ} {e : q → ℝ} (ee : ∀ z, e z * e z = e z) (eR : diagonal e * R = R) (RR : Rᵀ * R = 1) {b : ℝ} (bpos : 0 < 1 + b) (d : ℝ) :
    det (1 + b • diagonal e + d • (R * Rᵀ)) * det (1 + b • diagonal (fun z => 1 - e z)) = (1 + b) ^ Fintype.card q * (1 + d / (1 + b)) ^ Fintype.card k := by
  have Re : Rᵀ * diagonal e = Rᵀ := by have := congrArg transpose eR; rwa [transpose_mul, diagonal_transpose] at this
  have E0 : diagonal e * diagonal (fun z => 1 - e z) = 0 := by
    rw [diagonal_mul_diagonal, ← diagonal_zero]
    exact congrArg diagonal (funext fun z => by rw [mul_sub, mul_one, ee, sub_self])
  have R0 : Rᵀ * diagonal (fun z => 1 - e z) = 0 := by rw [← Re, Matrix.mul_assoc, E0, Matrix.mul_zero]
  have E1 : diagonal e + diagonal (fun z => 1 - e z) = 1 := by
    rw [diagonal_add, ← diagonal_one]; exact congrArg diagonal (funext fun z => by ring)
  have a : (1 + b • diagonal e + d • (R * Rᵀ)) * (1 + b • diagonal (fun z => 1 - e z)) = (1 + b) • (1 + R * ((d / (1 + b)) • Rᵀ)) := by
    rw [Matrix.mul_add, Matrix.mul_one, Matrix.mul_smul, Matrix.add_mul, Matrix.add_mul, Matrix.one_mul, Matrix.smul_mul, Matrix.smul_mul, E0, Matrix.mul_assoc, R0, Matrix.mul_zero, smul_zero, smul_zero,
      add_zero, add_zero, smul_add, Matrix.mul_smul, smul_smul, mul_div_cancel₀ _ bpos.ne', add_smul, one_smul, ← E1, smul_add]
    abel
  rw [← det_mul, a, det_smul, det_one_add_mul_comm, Matrix.smul_mul, RR, ← one_smul ℝ (1 : Matrix k k ℝ), smul_smul, ← add_smul, det_smul, det_one, mul_one, mul_one]

/-- the exponential in the other direction: a product of numbers 1 + b (1 - e) -/
theorem small_exp {q : Type*} [Fintype q] [DecidableEq q] {e : q → ℝ} (e01 : ∀ z, 0 ≤ e z ∧ e z ≤ 1) {b : ℝ} (bpos : 0 < 1 + b) (bneg : b ≤ 0) :
    0 < det (1 + b • diagonal (fun z => 1 - e z)) ∧ det (1 + b • diagonal (fun z => 1 - e z)) ≤ Real.exp (b * ∑ z, (1 - e z)) := by
  have a : (1 : Matrix q q ℝ) + b • diagonal (fun z => 1 - e z) = diagonal (fun z => 1 + b * (1 - e z)) := by
    rw [← diagonal_one, ← diagonal_smul, diagonal_add]; rfl
  have q : ∀ z, 0 < 1 + b * (1 - e z) := fun z => by nlinarith [(e01 z).1, (e01 z).2]
  rw [a, det_diagonal, Finset.mul_sum, Real.exp_sum]
  refine ⟨Finset.prod_pos fun z _ => q z, Finset.prod_le_prod (fun z _ => (q z).le) fun z _ => ?_⟩
  rw [add_comm]; exact Real.add_one_le_exp _

/-- **The test matrix.** With the basis H of graded_basis put S = K⁻¹ + b H Hᵀ + d Y Yᵀ. It is positive semidefinite if -1 < b ≤ 0 ≤ d. Its trace against M, and its determinant -/
theorem test_matrix {f : n → p} {K M : Matrix n n ℝ} (hK : K.PosDef) (hb : ∀ i j, f i ≠ f j → K i j = 0) (same : ∀ i j, f i = f j → M i j = K i j)
    {Y : Matrix n k ℝ} {H : Matrix n (p × k) ℝ} {R : Matrix (p × k) k ℝ} {e : p × k → ℝ} (sup : ∀ i z, f i ≠ z.1 → H i z = 0) (g : Hᵀ * K * H = diagonal e) (YH : Y = H * R)
    (eR : diagonal e * R = R) (He : H * diagonal e = H) {b d : ℝ} (bpos : 0 < 1 + b) (bneg : b ≤ 0) (dpos : 0 ≤ d) :
    (K⁻¹ + b • (H * Hᵀ) + d • (Y * Yᵀ)).PosSemidef
      ∧ trace ((K⁻¹ + b • (H * Hᵀ) + d • (Y * Yᵀ)) * M) - Fintype.card n = b * ∑ z, e z + d * trace (Yᵀ * M * Y)
      ∧ det (K⁻¹ + b • (H * Hᵀ) + d • (Y * Yᵀ)) * det K = det (1 + b • diagonal e + d • (R * Rᵀ)) := by
  have u : IsUnit (det K) := hK.det_pos.ne'.isUnit
  have Kt : Kᵀ = K := by have := hK.1; rwa [IsHermitian, conjTranspose_eq_transpose_of_trivial] at this
  refine ⟨?_, ?_, ?_⟩
  · have TKT : H * Hᵀ * K * (H * Hᵀ) = H * Hᵀ := by
      calc H * Hᵀ * K * (H * Hᵀ) = H * (Hᵀ * K * H) * Hᵀ := by simp only [Matrix.mul_assoc]
        _ = H * Hᵀ := by rw [g, He]
    have hQ : (K⁻¹ - H * Hᵀ).PosSemidef := by
      have a := hK.posSemidef.inv.mul_mul_conjTranspose_same (1 - H * Hᵀ * K)
      rw [conjTranspose_eq_transpose_of_trivial] at a
      convert a using 1
      rw [transpose_sub, transpose_one, transpose_mul, Kt, transpose_mul, transpose_transpose, Matrix.sub_mul, Matrix.one_mul, Matrix.mul_assoc _ K, mul_nonsing_inv _ u, Matrix.mul_one,
        Matrix.mul_sub, Matrix.mul_one, Matrix.sub_mul, ← Matrix.mul_assoc K⁻¹, nonsing_inv_mul _ u, Matrix.one_mul, ← Matrix.mul_assoc (H * Hᵀ), TKT]
      abel
    have a := (((smul_posSemidef hK.posSemidef.inv bpos.le).add (smul_posSemidef hQ (neg_nonneg.2 bneg))).add (smul_posSemidef (gram_posSemidef Y) dpos))
    convert a using 1
    module
  · have t1 : trace (K⁻¹ * M) = Fintype.card n := by
      rw [trace_same (f := f) (A := K⁻¹) (fun i j h => inv_beside hK hb h) same, nonsing_inv_mul _ u, trace_one]
    have t2 : trace (Hᵀ * M * H) = ∑ z, e z := by
      rw [← trace_diagonal, ← g]
      simp only [trace, diag_apply, mul_apply, transpose_apply]
      refine Finset.sum_congr rfl fun z _ => Finset.sum_congr rfl fun j _ => ?_
      by_cases h : f j = z.1
      · congr 1
        refine Finset.sum_congr rfl fun i _ => ?_
        by_cases h' : f i = z.1
        · rw [same i j (h'.trans h.symm)]
        · rw [sup i z h', zero_mul, zero_mul]
      · rw [sup j z h, mul_zero, mul_zero]
    have c1 : trace (H * Hᵀ * M) = trace (Hᵀ * M * H) := by rw [trace_mul_cycle, trace_mul_cycle]
    have c2 : trace (Y * Yᵀ * M) = trace (Yᵀ * M * Y) := by rw [trace_mul_cycle, trace_mul_cycle]
    rw [Matrix.add_mul, Matrix.add_mul, trace_add, trace_add, t1, Matrix.smul_mul, Matrix.smul_mul, trace_smul, trace_smul, c1, c2, t2, smul_eq_mul, smul_eq_mul]
    ring
  · have Re : Rᵀ * diagonal e = Rᵀ := by have := congrArg transpose eR; rwa [transpose_mul, diagonal_transpose] at this
    have a : (K⁻¹ + b • (H * Hᵀ) + d • (Y * Yᵀ)) * K = 1 + H * ((b • 1 + d • (R * Rᵀ)) * (Hᵀ * K)) := by
      rw [YH, Matrix.add_mul, Matrix.add_mul, nonsing_inv_mul _ u, transpose_mul]
      simp only [Matrix.smul_mul, Matrix.add_mul, Matrix.mul_add, Matrix.mul_smul, Matrix.one_mul, Matrix.mul_assoc]
      abel
    rw [← det_mul, a, det_one_add_mul_comm, Matrix.mul_assoc, g, Matrix.add_mul, Matrix.smul_mul, Matrix.smul_mul, Matrix.one_mul, Matrix.mul_assoc, Re, ← add_assoc]

/-- **The bound.** K and M agree inside the parties, and K has no entries between two parties. Y has k columns, orthonormal for K, on which M is small: its trace there is at most ν k.
Then det M is at most (ν ((3 - ν)/2)²) ^ k times det K. For ν = 1 this is Fischer's inequality. -/
theorem det_bound {f : n → Fin 3} {K M : Matrix n n ℝ} (hK : K.PosDef) (hb : ∀ i j, f i ≠ f j → K i j = 0) (hM : M.PosSemidef) (same : ∀ i j, f i = f j → M i j = K i j)
    (Y : Matrix n k ℝ) (hY : Yᵀ * K * Y = 1) {ν : ℝ} (h0 : 0 < ν) (h1 : ν ≤ 1) (ht : trace (Yᵀ * M * Y) ≤ ν * Fintype.card k) :
    det M ≤ (ν * ((3 - ν) / 2) ^ 2) ^ Fintype.card k * det K := by
  obtain ⟨H, R, e, sup, g, ee, e01, YH, eR, He, RR⟩ := graded_basis hK hb Y
  rw [hY] at RR
  obtain ⟨β, hβ⟩ : ∃ β, β = (3 - ν) / 2 := ⟨_, rfl⟩
  have β1 : 1 ≤ β := by rw [hβ]; linarith
  have β0 : 0 < β := by linarith
  obtain ⟨b, hb'⟩ : ∃ b, b = β⁻¹ - 1 := ⟨_, rfl⟩
  obtain ⟨d, hd⟩ : ∃ d, d = ν⁻¹ - β⁻¹ := ⟨_, rfl⟩
  have b1 : 1 + b = β⁻¹ := by rw [hb']; ring
  have bpos : 0 < 1 + b := by rw [b1]; positivity
  have bneg : b ≤ 0 := by rw [hb']; linarith [inv_le_one_of_one_le₀ β1]
  have dpos : 0 ≤ d := by rw [hd]; linarith [inv_le_one_of_one_le₀ β1, (one_le_inv₀ h0).2 h1]
  obtain ⟨hS, tr, d1⟩ := test_matrix hK hb same sup g YH eR He bpos bneg dpos
  have a1 := det_mul_le_exp_trace hS hM
  rw [tr] at a1
  have a2 := small_exp e01 bpos bneg
  have a3 := small_det ee eR RR bpos d
  rw [← d1, Fintype.card_prod, Fintype.card_fin] at a3
  have sum : b * ∑ z, e z + d * trace (Yᵀ * M * Y) + b * ∑ z, (1 - e z) ≤ 0 := by
    have a : ∑ z, (1 - e z) = 3 * Fintype.card k - ∑ z, e z := by
      rw [Finset.sum_sub_distrib, Finset.sum_const, Finset.card_univ, Fintype.card_prod, Fintype.card_fin, nsmul_eq_mul, mul_one]; push_cast; ring
    have c := mul_le_mul_of_nonneg_left ht dpos
    have z : d * ν + 3 * b = 0 := by
      have x : β⁻¹ * (3 - ν) = 2 := by rw [show 3 - ν = 2 * β by rw [hβ]; ring, mul_left_comm, inv_mul_cancel₀ β0.ne', mul_one]
      have y := inv_mul_cancel₀ h0.ne'
      rw [hd, hb']; linarith
    have w : d * (ν * Fintype.card k) + 3 * b * Fintype.card k = 0 := by
      calc d * (ν * Fintype.card k) + 3 * b * Fintype.card k = (d * ν + 3 * b) * Fintype.card k := by ring
        _ = 0 := by rw [z, zero_mul]
    rw [a]; linarith
  generalize det (K⁻¹ + b • (H * Hᵀ) + d • (Y * Yᵀ)) = s at *
  generalize det (1 + b • diagonal (fun z => 1 - e z)) = t at *
  have x := mul_le_mul a1 a2.2 a2.1.le (Real.exp_pos _).le
  rw [← Real.exp_add] at x
  have v := mul_le_mul_of_nonneg_left (x.trans (Real.exp_le_one_iff.2 sum)) hK.det_pos.le
  have all : (1 + b) ^ (3 * Fintype.card k) * (1 + d / (1 + b)) ^ Fintype.card k * det M ≤ det K := by
    rw [← a3]
    calc s * det K * t * det M = det K * (s * det M * t) := by ring
      _ ≤ det K := by rwa [mul_one] at v
  have c : (1 + b) ^ (3 * Fintype.card k) * (1 + d / (1 + b)) ^ Fintype.card k = ((ν * ((3 - ν) / 2) ^ 2) ^ Fintype.card k)⁻¹ := by
    rw [pow_mul, ← mul_pow, ← inv_pow, ← hβ]
    congr 1
    rw [b1, hd]; field_simp; ring
  rw [c, inv_mul_le_iff₀ (by rw [← hβ]; positivity)] at all
  exact all

-- Part D. The matrix of a pure Gaussian state.

/-- **The matrix of this file:** three times the part of G inside the parties, minus G -/
def threeMinus (f : n → p) (G : Matrix n n ℝ) : Matrix n n ℝ := (3 : ℝ) • inside f G - G

/-- ½(1 + DᵀD), where D is the part of G inside the parties -/
noncomputable def own (f : n → p) (G : Matrix n n ℝ) : Matrix n n ℝ := (1 / 2 : ℝ) • (1 + (inside f G)ᵀ * inside f G)

variable {f : n → p} {G : Matrix n n ℝ}

theorem threeMinus_transpose (hG : Gᵀ = -G) : (threeMinus f G)ᵀ = -threeMinus f G := by
  rw [threeMinus, transpose_sub, transpose_smul, inside_transpose hG, hG]; module

/-- **Six times the matrix of GaussianReal.lean is 2 + LᵀL,** where L is the matrix of this file -/
theorem six_pairSum (hG : Gᵀ = -G) (pure : G * G = -1) : (6 : ℝ) • pairSum f G = (2 : ℝ) • 1 + (threeMinus f G)ᵀ * threeMinus f G := by
  have tD := inside_transpose (f := f) hG
  rw [pairSum, threeMinus]
  generalize inside f G = D at *
  simp only [transpose_add, transpose_sub, transpose_smul, tD, hG, Matrix.sub_mul, Matrix.mul_sub, Matrix.smul_mul, Matrix.mul_smul, Matrix.neg_mul, Matrix.mul_neg, pure, smul_add, smul_sub, smul_neg, smul_smul]
  module

/-- its entries between two parties are 0 -/
theorem own_beside {i j : n} (h : f i ≠ f j) : own f G i j = 0 := by
  rw [own, smul_apply, add_apply, one_apply_ne fun e => h (by rw [e]), zero_add, mul_apply, Finset.sum_eq_zero, smul_zero]
  intro l _
  simp only [inside, transpose_apply, of_apply]
  by_cases a : f l = f i
  · rw [if_neg fun b => h (a.symm.trans b), mul_zero]
  · rw [if_neg a, zero_mul]

/-- inside the parties it is the matrix of GaussianReal.lean -/
theorem own_same (hG : Gᵀ = -G) (pure : G * G = -1) {i j : n} (h : f i = f j) : pairSum f G i j = own f G i j := by
  have g : ∀ l, G l i = -G i l := fun l => congrFun (congrFun hG i) l
  have o : (1 : Matrix n n ℝ) i j = -∑ l, G i l * G l j := by rw [pure_apply pure, neg_neg]
  rw [own, smul_apply, add_apply, mul_apply, o, pairSum_apply hG, smul_eq_mul, ← Finset.sum_neg_distrib, ← Finset.sum_add_distrib, Finset.mul_sum]
  refine Finset.sum_congr rfl fun l _ => ?_
  simp only [inside, transpose_apply, of_apply, g, h]
  split_ifs <;> ring

/-- its determinant is the product of the determinants of the parties -/
theorem own_det (hG : Gᵀ = -G) (pure : G * G = -1) : det (own f G) = ∏ x, det ((1 / 2 : ℝ) • (1 + (block f G x x)ᵀ * block f G x x)) := by
  rw [det_of_groups (f := f) fun i j h => own_beside h]
  refine Finset.prod_congr rfl fun x _ => ?_
  congr 1; ext i j
  rw [← pairSum_diagonal hG pure x i j, own_same hG pure (i.2.trans j.2.symm)]; rfl

/-- the first form: ½(1 + |DU|²) -/
theorem form_own (U : Matrix n k ℝ) : Uᵀ * own f G * U = (1 / 2 : ℝ) • (Uᵀ * U + (inside f G * U)ᵀ * (inside f G * U)) := by
  rw [own, transpose_mul, Matrix.mul_smul, Matrix.smul_mul, Matrix.mul_add, Matrix.add_mul, Matrix.mul_one]; simp only [Matrix.mul_assoc]

/-- the second form: (2 + |LU|²)/6 -/
theorem form_pairSum (hG : Gᵀ = -G) (pure : G * G = -1) (U : Matrix n k ℝ) :
    Uᵀ * pairSum f G * U = (1 / 6 : ℝ) • ((2 : ℝ) • (Uᵀ * U) + (threeMinus f G * U)ᵀ * (threeMinus f G * U)) := by
  have a : Uᵀ * ((6 : ℝ) • pairSum f G) * U = (2 : ℝ) • (Uᵀ * U) + (threeMinus f G * U)ᵀ * (threeMinus f G * U) := by
    rw [six_pairSum hG pure, transpose_mul]
    simp only [Matrix.mul_add, Matrix.add_mul, Matrix.mul_smul, Matrix.smul_mul, Matrix.mul_one, Matrix.mul_assoc]
  rw [← a, Matrix.mul_smul, Matrix.smul_mul, smul_smul]; norm_num

/-- G keeps the length of every vector -/
theorem keeps (hG : Gᵀ = -G) (pure : G * G = -1) (U : Matrix n k ℝ) : (G * U)ᵀ * (G * U) = Uᵀ * U := by
  rw [transpose_mul, hG, Matrix.mul_assoc, ← Matrix.mul_assoc (-G), Matrix.neg_mul, pure, neg_neg, Matrix.one_mul]

/-- 3 D U = G U + L U -/
theorem inside_mul (U : Matrix n k ℝ) : inside f G * U = (1 / 3 : ℝ) • (G * U + threeMinus f G * U) := by
  rw [threeMinus, Matrix.sub_mul, Matrix.smul_mul, add_sub_cancel, smul_smul]; norm_num

/-- the numbers on the diagonal of a positive semidefinite matrix are not negative -/
theorem entry_nonneg {A : Matrix k k ℝ} (h : A.PosSemidef) (i : k) : 0 ≤ A i i := by
  have := h.2 (Pi.single i 1)
  simpa using this

/-- G U and L U as vectors: if |L U x| ≤ s |x| for all x, with 0 ≤ s ≤ 1, then |D U x| ≥ (1 - s)/3 |x|, for D U = (G U + L U)/3 and G keeps lengths -/
theorem inside_long (hG : Gᵀ = -G) (pure : G * G = -1) {U : Matrix n k ℝ} (hU : Uᵀ * U = 1) {s : ℝ} (h0 : 0 ≤ s) (h1 : s ≤ 1)
    (small : ((s ^ 2) • (1 : Matrix k k ℝ) - (threeMinus f G * U)ᵀ * (threeMinus f G * U)).PosSemidef) :
    ((inside f G * U)ᵀ * (inside f G * U) - (((1 - s) / 3) ^ 2) • (1 : Matrix k k ℝ)).PosSemidef := by
  have g := keeps hG pure U
  rw [hU] at g
  rw [inside_mul]
  generalize G * U = V at *
  generalize threeMinus f G * U = W at *
  rcases h0.eq_or_lt with z | pos
  · -- s = 0: then L U = 0
    have w0 : W = 0 := by
      ext i j
      have a := entry_nonneg small j
      have b : ∑ i, W i j * W i j ≤ 0 := by rw [← z] at a; simpa [Matrix.mul_apply] using a
      have c := (Finset.sum_eq_zero_iff_of_nonneg fun i _ => mul_self_nonneg (W i j)).1 (le_antisymm b (Finset.sum_nonneg fun i _ => mul_self_nonneg _)) i (Finset.mem_univ i)
      simpa using c
    have e : ((1 / 3 : ℝ) • (V + W))ᵀ * ((1 / 3 : ℝ) • (V + W)) - (((1 - s) / 3) ^ 2) • (1 : Matrix k k ℝ) = 0 := by
      rw [w0, add_zero, transpose_smul, Matrix.smul_mul, Matrix.mul_smul, g, ← z]; module
    rw [e]; exact PosSemidef.zero
  · -- |√s V + W/√s|² ≥ 0 bounds the mixed term
    have q : √s * √s = s := Real.mul_self_sqrt h0
    have q0 : √s ≠ 0 := (Real.sqrt_pos.2 pos).ne'
    have a := gram_posSemidef (√s • V + (√s)⁻¹ • W)ᵀ
    rw [transpose_transpose] at a
    have e : ((1 / 3 : ℝ) • (V + W))ᵀ * ((1 / 3 : ℝ) • (V + W)) - (((1 - s) / 3) ^ 2) • (1 : Matrix k k ℝ)
        = (1 / 9 : ℝ) • ((√s • V + (√s)⁻¹ • W)ᵀ * (√s • V + (√s)⁻¹ • W)) + ((1 - s) / (9 * s)) • ((s ^ 2) • (1 : Matrix k k ℝ) - Wᵀ * W) := by
      have c1 : √s * (√s)⁻¹ = 1 := mul_inv_cancel₀ q0
      have c2 : (√s)⁻¹ * √s = 1 := inv_mul_cancel₀ q0
      have c3 : (√s)⁻¹ * (√s)⁻¹ = s⁻¹ := by rw [← mul_inv, q]
      simp only [transpose_add, transpose_smul, Matrix.add_mul, Matrix.mul_add, Matrix.smul_mul, Matrix.mul_smul, smul_smul, smul_add, q, c1, c2, c3, g]
      match_scalars <;> field_simp <;> ring
    rw [e]
    exact (smul_posSemidef a (by norm_num)).add (smul_posSemidef small (div_nonneg (by linarith) (by positivity)))

/-- **The cost of small singular values.** G is the covariance of a pure state of three parties, D its part inside the parties, and L = 3D - G. The k columns of U are orthonormal,
and |L ζ| ≤ s |ζ| for every ζ in their span, with 0 ≤ s ≤ 1. Put α = (1 - s)/3. Then the determinant is at most ((1 + 4α³ + 3α⁴)/(1 + α²)³) ^ k times that of the parties. -/
theorem twist_bound {f : n → Fin 3} (hG : Gᵀ = -G) (pure : G * G = -1) (U : Matrix n k ℝ) (hU : Uᵀ * U = 1) {s α : ℝ} (h0 : 0 ≤ s) (h1 : s ≤ 1) (hα : α = (1 - s) / 3)
    (small : ((s ^ 2) • (1 : Matrix k k ℝ) - (threeMinus f G * U)ᵀ * (threeMinus f G * U)).PosSemidef) :
    det (pairSum f G) ≤ ((1 + 4 * α ^ 3 + 3 * α ^ 4) / (1 + α ^ 2) ^ 3) ^ Fintype.card k * ∏ x, det ((1 / 2 : ℝ) • (1 + (block f G x x)ᵀ * block f G x x)) := by
  have α0 : 0 ≤ α := by rw [hα]; linarith
  have α1 : 3 * α ≤ 1 := by rw [hα]; linarith
  have pos : 0 < 1 + α ^ 2 := by positivity
  have top : 0 < 1 - 2 * α + 3 * α ^ 2 := by nlinarith [sq_nonneg (3 * α - 1)]
  -- the form of K in an orthonormal basis of the span in which it is diagonal
  have hK : (Uᵀ * own f G * U).PosSemidef := by
    have := (factor_posDef (inside f G)).posSemidef.conjTranspose_mul_mul_same U
    rwa [conjTranspose_eq_transpose_of_trivial] at this
  obtain ⟨O, c, o, -, d, -⟩ := real_spectral hK
  have o' : Oᵀ * O = 1 := mul_eq_one_comm.1 o
  have big : ∀ j, (1 + α ^ 2) / 2 ≤ c j := fun j => by
    have a := inside_long hG pure hU h0 h1 small
    rw [← hα] at a
    have b := entry_nonneg (a.conjTranspose_mul_mul_same O) j
    have e : Oᴴ * ((inside f G * U)ᵀ * (inside f G * U) - α ^ 2 • 1) * O = (2 : ℝ) • diagonal c - (1 + α ^ 2) • 1 := by
      rw [conjTranspose_eq_transpose_of_trivial, ← d, form_own, hU]
      simp only [Matrix.mul_sub, Matrix.sub_mul, Matrix.mul_smul, Matrix.smul_mul, Matrix.mul_add, Matrix.add_mul, Matrix.mul_one, o']
      module
    rw [e, sub_apply, smul_apply, smul_apply, diagonal_apply_eq, one_apply_eq, smul_eq_mul, smul_eq_mul] at b
    linarith
  have cpos : ∀ j, 0 < c j := fun j => lt_of_lt_of_le (by positivity) (big j)
  have low : ∀ j, (Oᵀ * (Uᵀ * pairSum f G * U) * O) j j ≤ (1 - 2 * α + 3 * α ^ 2) / 2 := fun j => by
    have b := entry_nonneg (small.conjTranspose_mul_mul_same O) j
    have e : Oᴴ * ((s ^ 2) • 1 - (threeMinus f G * U)ᵀ * (threeMinus f G * U)) * O = (s ^ 2 + 2) • 1 - (6 : ℝ) • (Oᵀ * (Uᵀ * pairSum f G * U) * O) := by
      rw [conjTranspose_eq_transpose_of_trivial, form_pairSum hG pure, hU]
      simp only [Matrix.mul_sub, Matrix.sub_mul, Matrix.mul_smul, Matrix.smul_mul, Matrix.mul_add, Matrix.add_mul, Matrix.mul_one, o', smul_smul]
      module
    rw [e, sub_apply, smul_apply, smul_apply, one_apply_eq, smul_eq_mul, smul_eq_mul] at b
    have : s = 1 - 3 * α := by rw [hα]; ring
    rw [this] at b
    nlinarith [b]
  -- the columns that are orthonormal for K
  have Y1 : (U * O * diagonal fun j => (√(c j))⁻¹)ᵀ * own f G * (U * O * diagonal fun j => (√(c j))⁻¹) = 1 := by
    have e : (U * O * diagonal fun j => (√(c j))⁻¹)ᵀ * own f G * (U * O * diagonal fun j => (√(c j))⁻¹) = diagonal (fun j => (√(c j))⁻¹) * (Oᵀ * (Uᵀ * own f G * U) * O) * diagonal (fun j => (√(c j))⁻¹) := by
      simp only [transpose_mul, diagonal_transpose, Matrix.mul_assoc]
    rw [e, d, diagonal_mul_diagonal, diagonal_mul_diagonal, ← diagonal_one]
    refine congrArg diagonal (funext fun j => ?_)
    have a := Real.mul_self_sqrt (cpos j).le
    have b := (Real.sqrt_pos.2 (cpos j)).ne'
    nth_rewrite 2 [← a]
    field_simp
  have Y2 : trace ((U * O * diagonal fun j => (√(c j))⁻¹)ᵀ * pairSum f G * (U * O * diagonal fun j => (√(c j))⁻¹)) ≤ (1 - 2 * α + 3 * α ^ 2) / (1 + α ^ 2) * Fintype.card k := by
    have e : (U * O * diagonal fun j => (√(c j))⁻¹)ᵀ * pairSum f G * (U * O * diagonal fun j => (√(c j))⁻¹)
        = diagonal (fun j => (√(c j))⁻¹) * (Oᵀ * (Uᵀ * pairSum f G * U) * O) * diagonal (fun j => (√(c j))⁻¹) := by
      simp only [transpose_mul, diagonal_transpose, Matrix.mul_assoc]
    rw [e, trace]
    have all : ∀ j, (diagonal (fun j => (√(c j))⁻¹) * (Oᵀ * (Uᵀ * pairSum f G * U) * O) * diagonal (fun j => (√(c j))⁻¹)).diag j ≤ (1 - 2 * α + 3 * α ^ 2) / (1 + α ^ 2) := fun j => by
      rw [diag_apply, mul_diagonal, diagonal_mul]
      have a : (√(c j))⁻¹ * (Oᵀ * (Uᵀ * pairSum f G * U) * O) j j * (√(c j))⁻¹ = (Oᵀ * (Uᵀ * pairSum f G * U) * O) j j / c j := by
        rw [mul_right_comm, ← mul_inv, Real.mul_self_sqrt (cpos j).le, inv_mul_eq_div]
      rw [a, div_le_div_iff₀ (cpos j) pos]
      nlinarith [mul_le_mul_of_nonneg_right (low j) pos.le, mul_le_mul_of_nonneg_left (big j) top.le]
    calc ∑ j, _ ≤ ∑ _j : k, (1 - 2 * α + 3 * α ^ 2) / (1 + α ^ 2) := Finset.sum_le_sum fun j _ => all j
      _ = _ := by rw [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, mul_comm]
  have := det_bound (factor_posDef _) (fun i j h => own_beside h) (pairSum_posSemidef f G) (fun i j h => own_same hG pure h) _ Y1 (div_pos top pos) ((div_le_one pos).2 (by nlinarith)) Y2
  rw [← own_det hG pure]
  convert this using 3
  field_simp; ring

/-- **The same with the number of small singular values.** s² bounds k eigenvalues of LᵀL, each counted as often as it occurs -/
theorem twist_count {f : n → Fin 3} (hG : Gᵀ = -G) (pure : G * G = -1) {s α : ℝ} (h0 : 0 ≤ s) (h1 : s ≤ 1) (hα : α = (1 - s) / 3) (h : ((threeMinus f G)ᵀ * threeMinus f G).IsHermitian) :
    det (pairSum f G) ≤ ((1 + 4 * α ^ 3 + 3 * α ^ 4) / (1 + α ^ 2) ^ 3) ^ Fintype.card {j // h.eigenvalues j ≤ s ^ 2} * ∏ x, det ((1 / 2 : ℝ) • (1 + (block f G x x)ᵀ * block f G x x)) := by
  have u : (h.eigenvectorUnitary : Matrix n n ℝ)ᵀ * (h.eigenvectorUnitary : Matrix n n ℝ) = 1 := by
    have := (Matrix.mem_unitaryGroup_iff').1 h.eigenvectorUnitary.2
    rwa [star_eq_conjTranspose, conjTranspose_eq_transpose_of_trivial] at this
  have d : (h.eigenvectorUnitary : Matrix n n ℝ)ᵀ * ((threeMinus f G)ᵀ * threeMinus f G) * (h.eigenvectorUnitary : Matrix n n ℝ) = diagonal h.eigenvalues := by
    have := h.star_mul_self_mul_eq_diagonal
    rw [star_eq_conjTranspose, conjTranspose_eq_transpose_of_trivial] at this
    exact this
  generalize (h.eigenvectorUnitary : Matrix n n ℝ) = O at *
  refine twist_bound hG pure (O.submatrix id (fun j : {j // h.eigenvalues j ≤ s ^ 2} => j.1)) ?_ h0 h1 hα ?_
  · have t : (O.submatrix id (fun j : {j // h.eigenvalues j ≤ s ^ 2} => j.1))ᵀ * O.submatrix id (fun j : {j // h.eigenvalues j ≤ s ^ 2} => j.1) = (Oᵀ * O).submatrix (fun j => j.1) (fun j => j.1) := rfl
    rw [t, u, submatrix_one _ Subtype.val_injective]
  · have e : (s ^ 2) • (1 : Matrix {j // h.eigenvalues j ≤ s ^ 2} {j // h.eigenvalues j ≤ s ^ 2} ℝ) - (threeMinus f G * O.submatrix id (fun j : {j // h.eigenvalues j ≤ s ^ 2} => j.1))ᵀ
        * (threeMinus f G * O.submatrix id (fun j : {j // h.eigenvalues j ≤ s ^ 2} => j.1)) = diagonal (fun j => s ^ 2 - h.eigenvalues j.1) := by
      have t : (threeMinus f G * O.submatrix id (fun j : {j // h.eigenvalues j ≤ s ^ 2} => j.1))ᵀ * (threeMinus f G * O.submatrix id (fun j : {j // h.eigenvalues j ≤ s ^ 2} => j.1))
          = (Oᵀ * ((threeMinus f G)ᵀ * threeMinus f G) * O).submatrix (fun j : {j // h.eigenvalues j ≤ s ^ 2} => j.1) (fun j => j.1) := by
        rw [transpose_mul, Matrix.mul_assoc, ← Matrix.mul_assoc (threeMinus f G)ᵀ, ← Matrix.mul_assoc]; rfl
      rw [t, d]
      ext i j
      by_cases a : i = j
      · subst a; simp
      · simp [a, Subtype.ext_iff.not.1 a]
    rw [e, posSemidef_diagonal_iff]
    exact fun j => sub_nonneg.2 j.2

/-- **The cost of a kernel.** If k orthonormal vectors lie in the kernel of L = 3D - G, then the determinant is at most (108/125) ^ k times that of the parties. -/
theorem twist_kernel {f : n → Fin 3} (hG : Gᵀ = -G) (pure : G * G = -1) (U : Matrix n k ℝ) (hU : Uᵀ * U = 1) (ker : threeMinus f G * U = 0) :
    det (pairSum f G) ≤ (108 / 125) ^ Fintype.card k * ∏ x, det ((1 / 2 : ℝ) • (1 + (block f G x x)ᵀ * block f G x x)) := by
  have := twist_bound hG pure U hU (s := 0) (α := 1 / 3) le_rfl zero_le_one (by norm_num) (by rw [ker]; simpa using PosSemidef.zero)
  norm_num at this ⊢
  exact this

end Obelisk

#print axioms Obelisk.graded_basis
#print axioms Obelisk.det_bound
#print axioms Obelisk.twist_bound
#print axioms Obelisk.twist_count
#print axioms Obelisk.twist_kernel
