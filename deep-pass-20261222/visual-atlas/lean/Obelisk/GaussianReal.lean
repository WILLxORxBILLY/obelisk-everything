/-
  A form of the lower bound for three parties without copies, as a statement about real matrices. Agent-written. Lean 4.15.0 with Mathlib v4.15.0.
  G is the covariance of a pure state of A, B and C: real, antisymmetric, and G² = -1. G_xy is its block between the parties x and y. |M|² is the sum of the squares of the entries of M.
  D is the part of G inside the parties, and F = G - D is the part between them. All matrices have one row for each Majorana operator.
  Proved here: det (DᵀD + ½FᵀF) is at most the product of det ½(1 + G_xxᵀ G_xx) for x = A, B and C.
  Proved here: the product over det (DᵀD + ½FᵀF) is at least e to the power (|G_AC G_CB|² + |G_CB G_BA|² + |G_CA G_AB|²)/4.
  The two are equal exactly if the three matrices G_AC G_CB, G_CB G_BA and G_CA G_AB are 0.
  Proved here too: the matrix 1 - H² of GaussianCloud.lean is made of |N| copies of DᵀD + ½FᵀF, if the copies of B and of C are rotated.
  So det (1 - H²) is the |N|-th power of det (DᵀD + ½FᵀF). This needs three parties: with four the two numbers differ.
  Not in this file: what this determinant says about the state. GaussianLink.lean writes it with the determinants of GaussianSharp.lean.
  The proof in short. Put M = DᵀD + ½FᵀF. Since G² = -1, its diagonal blocks are ½(1 + G_xxᵀ G_xx), and the block between x and y is -½ G_xw G_wy, where w is the third party.
  Give the blocks of F the signs of the cyclic order A → B → C → A, and call the result E. It is symmetric, and 1 - M = ½ E². So M lies between 0 and 1.
  Then Fischer's inequality with a remainder (GaussianCloud.lean) gives the bound. M is positive definite, for 6M is the Gram matrix of √2 + 2D - F.
-/
import Mathlib
import Obelisk.GaussianCloud

set_option linter.unusedSectionVars false

open Matrix Kronecker

namespace Obelisk

variable {m n l p N : Type*} [Fintype m] [Fintype n] [Fintype l] [Fintype p] [Fintype N]
  [DecidableEq m] [DecidableEq n] [DecidableEq l] [DecidableEq p] [DecidableEq N]

-- Part A. The matrix DᵀD + ½FᵀF.

/-- the part of G inside the parties: the entry at i and j if both belong to the same party, and 0 otherwise -/
def inside (f : n → p) (G : Matrix n n ℝ) : Matrix n n ℝ := of fun i j => if f i = f j then G i j else 0

/-- **The matrix of this file,** DᵀD + ½FᵀF. D is the part of G inside the parties, and F = G - D is the rest. -/
noncomputable def pairSum (f : n → p) (G : Matrix n n ℝ) : Matrix n n ℝ :=
  (inside f G)ᵀ * inside f G + (1 / 2 : ℝ) • ((G - inside f G)ᵀ * (G - inside f G))

variable {f : n → p} {G : Matrix n n ℝ}

/-- its entries: a sum over the operators k in the middle -/
theorem pairSum_apply (hG : Gᵀ = -G) (i j : n) :
    pairSum f G i j = ∑ k, (if f k = f i then (if f k = f j then -1 else 0) else (if f k = f j then 0 else -(1 / 2))) * (G i k * G k j) := by
  have g : ∀ k, G k i = -G i k := fun k => congrFun (congrFun hG i) k
  simp only [pairSum, inside, add_apply, smul_apply, mul_apply, transpose_apply, sub_apply, of_apply, smul_eq_mul]
  rw [Finset.mul_sum, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [g k]
  split_ifs <;> ring

/-- what G² = -1 says for the entries -/
theorem pure_apply (pure : G * G = -1) (i j : n) : ∑ k, G i k * G k j = -(1 : Matrix n n ℝ) i j := by
  have := congrFun (congrFun pure i) j
  rwa [mul_apply] at this

/-- its blocks on the diagonal are ½(1 + G_xxᵀ G_xx) -/
theorem pairSum_diagonal (hG : Gᵀ = -G) (pure : G * G = -1) (x : p) (i j : {i // f i = x}) :
    pairSum f G i j = ((1 / 2 : ℝ) • (1 + (block f G x x)ᵀ * block f G x x)) i j := by
  have t : (block f G x x)ᵀ = -block f G x x := by ext i j; exact congrFun (congrFun hG i.1) j.1
  have o : (1 : Matrix {i // f i = x} {i // f i = x} ℝ) i j = -∑ k, G i k * G k j := by
    rw [pure_apply pure, neg_neg]; simp [one_apply, Subtype.ext_iff]
  rw [smul_apply, add_apply, t, Matrix.neg_mul, neg_apply, block_mul_apply, o, pairSum_apply hG, smul_eq_mul, ← neg_add, ← Finset.sum_add_distrib, ← Finset.sum_neg_distrib, Finset.mul_sum]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [i.2, j.2]
  split_ifs <;> ring

/-- its blocks beside the diagonal are -½ ∑ G_xw G_wy, where w runs over the other parties -/
theorem pairSum_beside (hG : Gᵀ = -G) {i j : n} (h : f i ≠ f j) :
    pairSum f G i j = -(1 / 2) * ∑ w ∈ {f i, f j}ᶜ, ∑ k, if f k = w then G i k * G k j else 0 := by
  rw [Finset.sum_comm, pairSum_apply hG, Finset.mul_sum]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [Finset.sum_ite_eq]
  simp only [Finset.mem_compl, Finset.mem_insert, Finset.mem_singleton, not_or]
  by_cases h1 : f k = f i <;> by_cases h2 : f k = f j
  · exact absurd (h1.symm.trans h2) h
  · simp [h1, h2, h]
  · simp [h1, h2, h.symm]
  · simp [h1, h2]

/-- it is positive semidefinite -/
theorem pairSum_posSemidef (f : n → p) (G : Matrix n n ℝ) : (pairSum f G).PosSemidef := by
  have a := gram_posSemidef (inside f G)ᵀ
  have b := gram_posSemidef (G - inside f G)ᵀ
  rw [transpose_transpose] at a b
  exact a.add (smul_posSemidef b (by norm_num))

/-- the determinant of its block on the party x -/
theorem pairSum_block_det (hG : Gᵀ = -G) (pure : G * G = -1) (x : p) :
    det ((pairSum f G).toSquareBlock f x) = det ((1 / 2 : ℝ) • (1 + (block f G x x)ᵀ * block f G x x)) := by
  congr 1; ext i j; exact pairSum_diagonal hG pure x i j

/-- the sum of the squares of its entries beside the diagonal blocks -/
theorem pairSum_squares (hG : Gᵀ = -G) : ∑ i, ∑ j, (if f i = f j then 0 else pairSum f G i j ^ 2)
    = 1 / 4 * ∑ x, ∑ y ∈ {x}ᶜ, squares (∑ w ∈ {x, y}ᶜ, block f G x w * block f G w y) := by
  have e : ∑ i, ∑ j, (if f i = f j then 0 else pairSum f G i j ^ 2)
      = ∑ i, ∑ j, if f i = f j then 0 else 1 / 4 * (∑ w ∈ {f i, f j}ᶜ, ∑ k, if f k = w then G i k * G k j else 0) ^ 2 := by
    refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
    by_cases h : f i = f j
    · simp [h]
    · rw [if_neg h, if_neg h, pairSum_beside hG h]; ring
  rw [e, sum_parties, Finset.mul_sum]
  refine Finset.sum_congr rfl fun x _ => ?_
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun y _ => ?_
  simp_rw [squares_eq, Matrix.sum_apply, block_mul_apply]
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [i.2, j.2]

/-- the part inside the parties is antisymmetric too -/
theorem inside_transpose (hG : Gᵀ = -G) : (inside f G)ᵀ = -inside f G := by
  ext i j
  have g : G j i = -G i j := congrFun (congrFun hG i) j
  simp only [inside, transpose_apply, of_apply, neg_apply, g, eq_comm (a := f j)]
  split_ifs <;> simp

/-- **A Gram matrix.** With t² = 2 and L = 2D - F: 6(DᵀD + ½FᵀF) is (t + L)ᵀ(t + L) -/
theorem pairSum_gram (hG : Gᵀ = -G) (pure : G * G = -1) {t : ℝ} (ht : t * t = 2) :
    (t • 1 + ((2 : ℝ) • inside f G - (G - inside f G)))ᵀ * (t • 1 + ((2 : ℝ) • inside f G - (G - inside f G))) = (6 : ℝ) • pairSum f G := by
  have tD := inside_transpose (f := f) hG
  rw [pairSum]
  generalize inside f G = D at *
  simp only [transpose_add, transpose_sub, transpose_smul, transpose_one, tD, hG, Matrix.add_mul, Matrix.mul_add, Matrix.sub_mul, Matrix.mul_sub, Matrix.smul_mul, Matrix.mul_smul,
    Matrix.neg_mul, Matrix.mul_neg, Matrix.one_mul, Matrix.mul_one, pure, smul_add, smul_sub, smul_neg, smul_smul, ht]
  module

/-- so it is positive definite -/
theorem pairSum_posDef (hG : Gᵀ = -G) (pure : G * G = -1) : (pairSum f G).PosDef := by
  apply posDef_of_det (pairSum_posSemidef f G)
  intro z
  have t2 : √2 * √2 = (2 : ℝ) := Real.mul_self_sqrt (by norm_num)
  have t0 : 0 < √2 := Real.sqrt_pos.2 (by norm_num)
  have d := congrArg det (pairSum_gram (f := f) hG pure t2)
  rw [det_mul, det_transpose, det_smul _ (6 : ℝ), z, mul_zero] at d
  have e : √2 • 1 + ((2 : ℝ) • inside f G - (G - inside f G)) = √2 • (1 - (-(√2)⁻¹) • ((2 : ℝ) • inside f G - (G - inside f G))) := by
    rw [smul_sub, smul_smul, mul_neg, mul_inv_cancel₀ t0.ne']; module
  have p := det_one_sub_pos (X := (-(√2)⁻¹) • ((2 : ℝ) • inside f G - (G - inside f G))) (by
    rw [transpose_smul, transpose_sub, transpose_sub, transpose_smul, inside_transpose hG, hG]; module)
  rw [e, det_smul] at d
  exact (mul_pos (pow_pos t0 _) p).ne' (mul_self_eq_zero.1 d)

-- Part B. Three parties.

/-- the signs of the cyclic order A → B → C → A -/
def cyc : Matrix (Fin 3) (Fin 3) ℝ := !![0, 1, -1; -1, 0, 1; 1, -1, 0]

/-- **For three parties the matrix is at most 1.** 1 minus it is ½ E Eᵀ, where E is the part of G between the parties with the signs of the cyclic order. -/
theorem pairSum_le_one {f : n → Fin 3} (hG : Gᵀ = -G) (pure : G * G = -1) :
    1 - pairSum f G = (1 / 2 : ℝ) • ((of fun i j => cyc (f i) (f j) * G i j) * (of fun i j => cyc (f i) (f j) * G i j)ᵀ) := by
  ext i j
  have g : ∀ k, G j k = -G k j := fun k => congrFun (congrFun hG k) j
  rw [sub_apply, pairSum_apply hG, smul_apply, mul_apply, smul_eq_mul, Finset.mul_sum]
  simp only [transpose_apply, of_apply, g]
  by_cases h : f i = f j
  · rw [show (1 : Matrix n n ℝ) i j = -∑ k, G i k * G k j by rw [pure_apply pure, neg_neg], ← Finset.sum_neg_distrib, ← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [h]
    generalize f j = y
    generalize f k = w
    fin_cases y <;> fin_cases w <;> simp [cyc] <;> ring
  · rw [one_apply_ne fun e => h (by rw [e]), zero_sub, ← Finset.sum_neg_distrib]
    refine Finset.sum_congr rfl fun k _ => ?_
    generalize f i = x at *
    generalize f j = y at *
    generalize f k = w
    fin_cases x <;> fin_cases y <;> fin_cases w <;> first | exact absurd rfl h | (simp [cyc]; try ring)

/-- the three ways from one party through a second one to the third, each in both directions -/
theorem three_ways {G : Matrix ((m ⊕ n) ⊕ l) ((m ⊕ n) ⊕ l) ℝ} (hG : Gᵀ = -G) :
    ∑ x, ∑ y ∈ {x}ᶜ, squares (∑ w ∈ {x, y}ᶜ, block party G x w * block party G w y)
      = 2 * (squares (G.submatrix inA inC * G.submatrix inC inB) + squares (G.submatrix inC inB * G.submatrix inB inA) + squares (G.submatrix inC inA * G.submatrix inA inB)) := by
  have c0 : ({0}ᶜ : Finset (Fin 3)) = {1, 2} := by decide
  have c1 : ({1}ᶜ : Finset (Fin 3)) = {0, 2} := by decide
  have c2 : ({2}ᶜ : Finset (Fin 3)) = {0, 1} := by decide
  have c01 : ({0, 1}ᶜ : Finset (Fin 3)) = {2} := by decide
  have c02 : ({0, 2}ᶜ : Finset (Fin 3)) = {1} := by decide
  have c12 : ({1, 2}ᶜ : Finset (Fin 3)) = {0} := by decide
  have c10 : ({1, 0}ᶜ : Finset (Fin 3)) = {2} := by decide
  have c20 : ({2, 0}ᶜ : Finset (Fin 3)) = {1} := by decide
  have c21 : ({2, 1}ᶜ : Finset (Fin 3)) = {0} := by decide
  rw [Fin.sum_univ_three, c0, c1, c2, Finset.sum_pair (by decide), Finset.sum_pair (by decide), Finset.sum_pair (by decide), c01, c02, c12, c10, c20, c21]
  simp only [Finset.sum_singleton]
  rw [block_squares_equiv fiberA fiberC fiberB, block_squares_equiv fiberA fiberB fiberC, block_squares_equiv fiberB fiberC fiberA,
    block_squares_equiv fiberB fiberA fiberC, block_squares_equiv fiberC fiberB fiberA, block_squares_equiv fiberC fiberA fiberB]
  change squares (G.submatrix inA inC * G.submatrix inC inB) + squares (G.submatrix inA inB * G.submatrix inB inC)
    + (squares (G.submatrix inB inC * G.submatrix inC inA) + squares (G.submatrix inB inA * G.submatrix inA inC))
    + (squares (G.submatrix inC inB * G.submatrix inB inA) + squares (G.submatrix inC inA * G.submatrix inA inB)) = _
  rw [squares_back hG inA inB inC, squares_back hG inB inC inA, squares_back hG inB inA inC]
  ring

/-- the factors of the three parties in the notation of GaussianSharp.lean -/
theorem three_factors (G : Matrix ((m ⊕ n) ⊕ l) ((m ⊕ n) ⊕ l) ℝ) : ∏ x, det ((1 / 2 : ℝ) • (1 + (block party G x x)ᵀ * block party G x x))
    = det ((1 / 2 : ℝ) • (1 + (G.submatrix inA inA)ᵀ * G.submatrix inA inA)) * det ((1 / 2 : ℝ) • (1 + (G.submatrix inB inB)ᵀ * G.submatrix inB inB))
      * det ((1 / 2 : ℝ) • (1 + (G.submatrix inC inC)ᵀ * G.submatrix inC inC)) := by
  rw [Fin.prod_univ_three, block_det_equiv fiberA, block_det_equiv fiberB, block_det_equiv fiberC]; rfl

/-- the bound, for the matrix of the definition above -/
theorem pairSum_bound {G : Matrix ((m ⊕ n) ⊕ l) ((m ⊕ n) ⊕ l) ℝ} (hG : Gᵀ = -G) (pure : G * G = -1) :
    Real.exp ((squares (G.submatrix inA inC * G.submatrix inC inB) + squares (G.submatrix inC inB * G.submatrix inB inA)
          + squares (G.submatrix inC inA * G.submatrix inA inB)) / 4) * det (pairSum party G)
      ≤ det ((1 / 2 : ℝ) • (1 + (G.submatrix inA inA)ᵀ * G.submatrix inA inA)) * det ((1 / 2 : ℝ) • (1 + (G.submatrix inB inB)ᵀ * G.submatrix inB inB))
          * det ((1 / 2 : ℝ) • (1 + (G.submatrix inC inC)ᵀ * G.submatrix inC inC)) := by
  rw [← three_factors]
  by_cases h : det (pairSum party G) = 0
  · rw [h, mul_zero]
    exact Finset.prod_nonneg fun x _ => (cloud_block_pos party G x).le
  · have one : (1 - pairSum party G).PosSemidef := by
      rw [pairSum_le_one hG pure]; exact smul_posSemidef (gram_posSemidef _) (by norm_num)
    have a := fischer_parties (posDef_of_det (pairSum_posSemidef party G) h) one party
    simp_rw [pairSum_block_det hG pure] at a
    rw [pairSum_squares hG, three_ways hG] at a
    convert a using 3
    ring

/-- a matrix with no entries between two groups: its determinant is the product over the groups -/
theorem det_of_groups {M : Matrix n n ℝ} (h : ∀ i j, f i ≠ f j → M i j = 0) : det M = ∏ x, det (M.toSquareBlock f x) := by
  letI : LinearOrder p := LinearOrder.lift' (Fintype.equivFin p) (Fintype.equivFin p).injective
  have t : BlockTriangular M f := fun i j ij => h i j ij.ne'
  rw [t.det_fintype]

/-- the case of equality, for the matrix of the definition above -/
theorem pairSum_equal {G : Matrix ((m ⊕ n) ⊕ l) ((m ⊕ n) ⊕ l) ℝ} (hG : Gᵀ = -G) (pure : G * G = -1) :
    det (pairSum party G) = det ((1 / 2 : ℝ) • (1 + (G.submatrix inA inA)ᵀ * G.submatrix inA inA)) * det ((1 / 2 : ℝ) • (1 + (G.submatrix inB inB)ᵀ * G.submatrix inB inB))
          * det ((1 / 2 : ℝ) • (1 + (G.submatrix inC inC)ᵀ * G.submatrix inC inC))
      ↔ G.submatrix inA inC * G.submatrix inC inB = (0 : Matrix m n ℝ) ∧ G.submatrix inC inB * G.submatrix inB inA = (0 : Matrix l m ℝ)
        ∧ G.submatrix inC inA * G.submatrix inA inB = (0 : Matrix l n ℝ) := by
  have n1 := squares_nonneg (G.submatrix inA inC * G.submatrix inC inB : Matrix m n ℝ)
  have n2 := squares_nonneg (G.submatrix inC inB * G.submatrix inB inA : Matrix l m ℝ)
  have n3 := squares_nonneg (G.submatrix inC inA * G.submatrix inA inB : Matrix l n ℝ)
  constructor
  · intro h
    have a := pairSum_bound hG pure
    rw [← h] at a
    have pos : 0 < det (pairSum party G) := by rw [h, ← three_factors]; exact Finset.prod_pos fun x _ => cloud_block_pos party G x
    have b : Real.exp _ ≤ 1 := le_of_mul_le_mul_right (by rwa [one_mul]) pos
    rw [Real.exp_le_one_iff] at b
    exact ⟨squares_zero (by linarith), squares_zero (by linarith), squares_zero (by linarith)⟩
  · rintro ⟨z1, z2, z3⟩
    have e := pairSum_squares (f := party) hG
    rw [three_ways hG, z1, z2, z3] at e
    have z : ∑ i, ∑ j, (if party i = party j then 0 else pairSum party G i j ^ 2) = 0 := by rw [e]; simp [squares]
    have n0 : ∀ i j, 0 ≤ if party i = party j then 0 else pairSum party G i j ^ 2 := fun i j => by split_ifs; exacts [le_rfl, sq_nonneg _]
    rw [← three_factors, det_of_groups (f := party) fun i j ij => ?_]
    · exact Finset.prod_congr rfl fun x _ => pairSum_block_det hG pure x
    · have a := (Finset.sum_eq_zero_iff_of_nonneg fun j _ => n0 i j).1
        ((Finset.sum_eq_zero_iff_of_nonneg fun i _ => Finset.sum_nonneg fun j _ => n0 i j).1 z i (Finset.mem_univ _)) j (Finset.mem_univ _)
      rw [if_neg ij] at a
      exact pow_eq_zero_iff two_ne_zero |>.1 a

-- Part C. The same number as in GaussianCloud.lean.

/-- the rotations of the copies: nothing for A, and a third of a full turn for B and for C, in opposite directions -/
noncomputable def spin (γ : Fin 3 → Matrix N N ℝ) : Fin 3 → Matrix N N ℝ :=
  ![1, (1 / 2 : ℝ) • ((γ 0 - γ 2) * (γ 2 - γ 1)), (1 / 2 : ℝ) • ((γ 0 - γ 1) * (γ 1 - γ 2))]

/-- they are orthogonal, and between two parties they give ½ (γ x - γ w)(γ w - γ y), with w the third party -/
theorem spin_mul {γ : Fin 3 → Matrix N N ℝ} (hγ : Anticommuting γ) :
    (∀ x, (spin γ x)ᵀ * spin γ x = 1) ∧ ∀ x y w, x ≠ y → w ≠ x → w ≠ y → (spin γ x)ᵀ * spin γ y = (1 / 2 : ℝ) • ((γ x - γ w) * (γ w - γ y)) := by
  have s0 := hγ.sq 0
  have s1 := hγ.sq 1
  have s2 := hγ.sq 2
  have h10 := hγ.anti 1 0 (by decide)
  have h20 := hγ.anti 2 0 (by decide)
  have h21 := hγ.anti 2 1 (by decide)
  have t0 := hγ.symm 0
  have t1 := hγ.symm 1
  have t2 := hγ.symm 2
  have e0 : spin γ 0 = 1 := rfl
  have e1 : spin γ 1 = (1 / 2 : ℝ) • ((γ 0 - γ 2) * (γ 2 - γ 1)) := rfl
  have e2 : spin γ 2 = (1 / 2 : ℝ) • ((γ 0 - γ 1) * (γ 1 - γ 2)) := rfl
  have q0 : ∀ Z, γ 0 * (γ 0 * Z) = Z := fun Z => by rw [← Matrix.mul_assoc, s0, Matrix.one_mul]
  have q1 : ∀ Z, γ 1 * (γ 1 * Z) = Z := fun Z => by rw [← Matrix.mul_assoc, s1, Matrix.one_mul]
  have q2 : ∀ Z, γ 2 * (γ 2 * Z) = Z := fun Z => by rw [← Matrix.mul_assoc, s2, Matrix.one_mul]
  have p10 : ∀ Z, γ 1 * (γ 0 * Z) = -(γ 0 * (γ 1 * Z)) := fun Z => by rw [← Matrix.mul_assoc, h10, Matrix.neg_mul, Matrix.mul_assoc]
  have p20 : ∀ Z, γ 2 * (γ 0 * Z) = -(γ 0 * (γ 2 * Z)) := fun Z => by rw [← Matrix.mul_assoc, h20, Matrix.neg_mul, Matrix.mul_assoc]
  have p21 : ∀ Z, γ 2 * (γ 1 * Z) = -(γ 1 * (γ 2 * Z)) := fun Z => by rw [← Matrix.mul_assoc, h21, Matrix.neg_mul, Matrix.mul_assoc]
  constructor
  · intro x
    fin_cases x
    · show (spin γ 0)ᵀ * spin γ 0 = 1
      rw [e0, transpose_one, Matrix.one_mul]
    · show (spin γ 1)ᵀ * spin γ 1 = 1
      rw [e1]
      simp only [transpose_smul, transpose_mul, transpose_sub, t0, t1, t2, Matrix.smul_mul, Matrix.mul_smul, Matrix.sub_mul, Matrix.mul_sub, Matrix.mul_assoc,
        s0, s1, s2, h10, h20, h21, q0, q1, q2, p10, p20, p21, Matrix.mul_neg, Matrix.neg_mul, Matrix.mul_one, Matrix.one_mul, transpose_neg, transpose_one]
      module
    · show (spin γ 2)ᵀ * spin γ 2 = 1
      rw [e2]
      simp only [transpose_smul, transpose_mul, transpose_sub, t0, t1, t2, Matrix.smul_mul, Matrix.mul_smul, Matrix.sub_mul, Matrix.mul_sub, Matrix.mul_assoc,
        s0, s1, s2, h10, h20, h21, q0, q1, q2, p10, p20, p21, Matrix.mul_neg, Matrix.neg_mul, Matrix.mul_one, Matrix.one_mul, transpose_neg, transpose_one]
      module
  · intro x y w xy wx wy
    fin_cases x <;> fin_cases y <;> fin_cases w <;> first
      | exact absurd rfl xy
      | exact absurd rfl wx
      | exact absurd rfl wy
      | (simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, e0, e1, e2, transpose_smul, transpose_mul, transpose_sub, t0, t1, t2, Matrix.smul_mul, Matrix.mul_smul, Matrix.sub_mul, Matrix.mul_sub,
          Matrix.mul_assoc, s0, s1, s2, h10, h20, h21, q0, q1, q2, p10, p20, p21, Matrix.mul_neg, Matrix.neg_mul, Matrix.mul_one, Matrix.one_mul, transpose_neg, transpose_one]
         try module)

/-- **For three parties M = 1 - H² is |N| copies of DᵀD + ½FᵀF,** if the copies of each party are rotated -/
theorem cloud_copies {f : n → Fin 3} {γ : Fin 3 → Matrix N N ℝ} (hγ : Anticommuting γ) (hG : Gᵀ = -G) (pure : G * G = -1) :
    1 - halfCommutator γ f G * halfCommutator γ f G
      = (blockDiagonal fun i => spin γ (f i))ᵀ * ((1 : Matrix N N ℝ) ⊗ₖ pairSum f G) * blockDiagonal fun i => spin γ (f i) := by
  obtain ⟨u1, u2⟩ := spin_mul hγ
  ext ⟨a, i⟩ ⟨b, j⟩
  have r : ((blockDiagonal fun i => spin γ (f i))ᵀ * ((1 : Matrix N N ℝ) ⊗ₖ pairSum f G) * blockDiagonal fun i => spin γ (f i)) (a, i) (b, j)
      = ((spin γ (f i))ᵀ * spin γ (f j)) a b * pairSum f G i j := by
    rw [blockDiagonal_transpose, mul_apply, Fintype.sum_prod_type]
    simp only [mul_apply, Fintype.sum_prod_type, blockDiagonal_apply, kroneckerMap_apply, one_apply, transpose_apply]
    simp [Finset.sum_mul]
    exact Finset.sum_congr rfl fun x _ => by ring
  rw [r]
  by_cases h : f i = f j
  · have d := cloud_diagonal hγ hG pure (f j) a b ⟨i, h⟩ ⟨j, rfl⟩
    rw [d, ← pairSum_diagonal hG pure (f j) ⟨i, h⟩ ⟨j, rfl⟩, h, u1]
  · have o : (1 : Matrix (N × n) (N × n) ℝ) (a, i) (b, j) = 0 := one_apply_ne fun q => h (congrArg (fun s : N × n => f s.2) q)
    rw [sub_apply, o, square_apply, zero_sub, pairSum_beside hG h, Finset.mul_sum, Finset.mul_sum, ← Finset.sum_neg_distrib]
    symm
    have v : ∀ w ∉ ({f i, f j}ᶜ : Finset (Fin 3)), -(1 / 4 * (∑ k, if f k = w then G i k * G k j else 0) * ((γ (f i) - γ w) * (γ w - γ (f j))) a b) = 0 := by
      intro w hw
      rw [Finset.mem_compl, not_not, Finset.mem_insert, Finset.mem_singleton] at hw
      rcases hw with rfl | rfl <;> simp
    rw [← Finset.sum_subset (Finset.subset_univ _) fun w _ hw => v w hw]
    refine Finset.sum_congr rfl fun w hw => ?_
    simp only [Finset.mem_compl, Finset.mem_insert, Finset.mem_singleton, not_or] at hw
    rw [u2 (f i) (f j) w h hw.1 hw.2, smul_apply, smul_eq_mul]
    ring

/-- **So for three parties no copies are needed:** det (1 - H²) is the |N|-th power of det (DᵀD + ½FᵀF), for every choice of the matrices γ -/
theorem cloud_det_copies {f : n → Fin 3} {γ : Fin 3 → Matrix N N ℝ} (hγ : Anticommuting γ) (hG : Gᵀ = -G) (pure : G * G = -1) :
    det (1 - halfCommutator γ f G * halfCommutator γ f G) = det (pairSum f G) ^ Fintype.card N := by
  have o : det (blockDiagonal fun i => spin γ (f i)) * det (blockDiagonal fun i => spin γ (f i)) = 1 := by
    have : (blockDiagonal fun i => spin γ (f i))ᵀ * (blockDiagonal fun i => spin γ (f i)) = 1 := by
      rw [blockDiagonal_transpose, ← blockDiagonal_mul]; simp_rw [(spin_mul hγ).1]; exact blockDiagonal_one
    have d := congrArg det this
    rwa [det_mul, det_transpose, det_one] at d
  rw [cloud_copies hγ hG pure, det_mul, det_mul, det_transpose, det_kronecker, det_one, one_pow, one_mul, mul_right_comm, o, one_mul]

-- Part D. The theorems.

/-- **The lower bound for three parties, without copies.** G is the covariance of a pure state of A, B and C. D is the part of G inside the parties, and F is the rest.
Then the product of det ½(1 + G_xxᵀ G_xx) for A, B and C is at least det (DᵀD + ½FᵀF) times e to the power (|G_AC G_CB|² + |G_CB G_BA|² + |G_CA G_AB|²)/4. -/
theorem gaussian_real (G : Matrix ((m ⊕ n) ⊕ l) ((m ⊕ n) ⊕ l) ℝ) (hG : Gᵀ = -G) (pure : G * G = -1)
    (D F : Matrix ((m ⊕ n) ⊕ l) ((m ⊕ n) ⊕ l) ℝ) (hD : ∀ i j, D i j = if party i = party j then G i j else 0) (hF : F = G - D) :
    Real.exp ((squares (G.submatrix inA inC * G.submatrix inC inB) + squares (G.submatrix inC inB * G.submatrix inB inA)
          + squares (G.submatrix inC inA * G.submatrix inA inB)) / 4) * det (Dᵀ * D + (1 / 2 : ℝ) • (Fᵀ * F))
      ≤ det ((1 / 2 : ℝ) • (1 + (G.submatrix inA inA)ᵀ * G.submatrix inA inA)) * det ((1 / 2 : ℝ) • (1 + (G.submatrix inB inB)ᵀ * G.submatrix inB inB))
          * det ((1 / 2 : ℝ) • (1 + (G.submatrix inC inC)ᵀ * G.submatrix inC inC)) := by
  obtain rfl : D = inside party G := by ext i j; exact hD i j
  subst hF
  exact pairSum_bound hG pure

/-- **The sign and the case of equality.** det (DᵀD + ½FᵀF) is positive. It is at most the product of det ½(1 + G_xxᵀ G_xx) for A, B and C.
The two are equal exactly if G_AC G_CB, G_CB G_BA and G_CA G_AB are all 0. -/
theorem gaussian_real_equal (G : Matrix ((m ⊕ n) ⊕ l) ((m ⊕ n) ⊕ l) ℝ) (hG : Gᵀ = -G) (pure : G * G = -1)
    (D F : Matrix ((m ⊕ n) ⊕ l) ((m ⊕ n) ⊕ l) ℝ) (hD : ∀ i j, D i j = if party i = party j then G i j else 0) (hF : F = G - D) :
    0 < det (Dᵀ * D + (1 / 2 : ℝ) • (Fᵀ * F)) ∧
    det (Dᵀ * D + (1 / 2 : ℝ) • (Fᵀ * F))
      ≤ det ((1 / 2 : ℝ) • (1 + (G.submatrix inA inA)ᵀ * G.submatrix inA inA)) * det ((1 / 2 : ℝ) • (1 + (G.submatrix inB inB)ᵀ * G.submatrix inB inB))
          * det ((1 / 2 : ℝ) • (1 + (G.submatrix inC inC)ᵀ * G.submatrix inC inC)) ∧
    (det (Dᵀ * D + (1 / 2 : ℝ) • (Fᵀ * F))
      = det ((1 / 2 : ℝ) • (1 + (G.submatrix inA inA)ᵀ * G.submatrix inA inA)) * det ((1 / 2 : ℝ) • (1 + (G.submatrix inB inB)ᵀ * G.submatrix inB inB))
          * det ((1 / 2 : ℝ) • (1 + (G.submatrix inC inC)ᵀ * G.submatrix inC inC))
      ↔ G.submatrix inA inC * G.submatrix inC inB = (0 : Matrix m n ℝ) ∧ G.submatrix inC inB * G.submatrix inB inA = (0 : Matrix l m ℝ)
        ∧ G.submatrix inC inA * G.submatrix inA inB = (0 : Matrix l n ℝ)) := by
  obtain rfl : D = inside party G := by ext i j; exact hD i j
  subst hF
  have pos := (pairSum_posDef (f := party) hG pure).det_pos
  refine ⟨pos, le_trans (le_mul_of_one_le_left pos.le (Real.one_le_exp ?_)) (pairSum_bound hG pure), pairSum_equal hG pure⟩
  have n1 := squares_nonneg (G.submatrix inA inC * G.submatrix inC inB : Matrix m n ℝ)
  have n2 := squares_nonneg (G.submatrix inC inB * G.submatrix inB inA : Matrix l m ℝ)
  have n3 := squares_nonneg (G.submatrix inC inA * G.submatrix inA inB : Matrix l n ℝ)
  linarith

/-- **For three parties no copies are needed.** f i is the party of the operator i, and the matrices γ x are anticommuting involutions of any size |N|.
H has the entries ½ (γ x - γ y) a b · G i j, where x and y are the parties of i and j.
Then det (1 - H²) is det (DᵀD + ½FᵀF) to the power |N|. So it does not depend on the choice of the matrices γ x. -/
theorem gaussian_copies (G : Matrix n n ℝ) (hG : Gᵀ = -G) (pure : G * G = -1) (f : n → Fin 3)
    (D F : Matrix n n ℝ) (hD : ∀ i j, D i j = if f i = f j then G i j else 0) (hF : F = G - D)
    (γ : Fin 3 → Matrix N N ℝ) (hγ : Anticommuting γ) (H : Matrix (N × n) (N × n) ℝ) (hH : ∀ a i b j, H (a, i) (b, j) = 1 / 2 * (γ (f i) - γ (f j)) a b * G i j) :
    det (1 - H * H) = det (Dᵀ * D + (1 / 2 : ℝ) • (Fᵀ * F)) ^ Fintype.card N := by
  obtain rfl : D = inside f G := by ext i j; exact hD i j
  subst hF
  obtain rfl : H = halfCommutator γ f G := by ext ⟨a, i⟩ ⟨b, j⟩; exact hH a i b j
  exact cloud_det_copies hγ hG pure

end Obelisk

#print axioms Obelisk.gaussian_real
#print axioms Obelisk.gaussian_real_equal
#print axioms Obelisk.gaussian_copies
