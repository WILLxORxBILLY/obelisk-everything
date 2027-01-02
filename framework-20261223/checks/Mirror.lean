import Mathlib.LinearAlgebra.Matrix.SchurComplement
import Mathlib.LinearAlgebra.SymplecticGroup
import Mathlib.Data.Matrix.ColumnRowPartitioned
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Topology.Instances.Matrix
import Mathlib.Tactic
/-! # A net and its mirror. Lean 4.15.0, Mathlib. Agent-written, Jan 2, 2027. (CHAIN step 494)
A net is cut in two halves, each the mirror of the other. The links that are cut go from a point to its own mirror point; `cross` says which points have one. The round of all ways in a net with table A has the number det (1 + A) (step 490).
P is 1 + the table of the left half, and Q is the turned-over (1 + the table) of the right half. Then `number P Q` is the number of the whole net. `number P P` is the one of the left half and its mirror, and `number Q Q` the one of the right half and its mirror.
1. `pairs`        the determinant of X Yᵀ as a sum over all ways to pick columns, times n!.
2. `never_above`  det (X Yᵀ)² is at most det (X Xᵀ) det (Y Yᵀ).
3. `mirror`       number P Q ² is at most number P P · number Q Q: one of the two halves with its mirror is at least as good as the whole.
4. `at_the_mirror`  and in a half with its mirror the two ways across each square that is cut go out against each other. -/
open Finset Matrix
namespace Mirror
variable {n m : Type*} [Fintype n] [DecidableEq n] [Fintype m] [DecidableEq m]
omit [DecidableEq m] in
theorem one_side (X Y : Matrix n m ℝ) : (X * Yᵀ).det = ∑ f : n → m, (∏ i, Y i (f i)) * (X.submatrix id f).det := by
  simp only [det_apply', mul_apply, transpose_apply, submatrix_apply, id]
  simp only [prod_univ_sum, mul_sum, Fintype.piFinset_univ]
  rw [sum_comm]
  refine sum_congr rfl fun f _ => sum_congr rfl fun s _ => ?_
  rw [prod_mul_distrib]; ring
omit [DecidableEq m] in
theorem pairs (X Y : Matrix n m ℝ) : ∑ f : n → m, (X.submatrix id f).det * (Y.submatrix id f).det = (Fintype.card (Equiv.Perm n) : ℝ) * (X * Yᵀ).det := by
  have h : ∀ s : Equiv.Perm n, ∑ f : n → m, (X.submatrix id f).det * ((Equiv.Perm.sign s : ℤ) * ∏ i, Y (s i) (f i)) = (X * Yᵀ).det := fun s => by
    rw [one_side, ← Equiv.sum_comp (Equiv.arrowCongr s.symm (Equiv.refl m))]
    refine sum_congr rfl fun f _ => ?_
    have a : X.submatrix id ((Equiv.arrowCongr s.symm (Equiv.refl m)) f) = (X.submatrix id f).submatrix id s := by ext i j; simp [Equiv.arrowCongr]
    have b : ∏ i, Y (s i) ((Equiv.arrowCongr s.symm (Equiv.refl m)) f i) = ∏ i, Y i (f i) := by
      rw [← Equiv.prod_comp s fun i => Y i (f i)]; simp [Equiv.arrowCongr]
    rw [a, b, det_permute']
    have q : ((Equiv.Perm.sign s : ℤ) : ℝ) * ((Equiv.Perm.sign s : ℤ) : ℝ) = 1 := by
      rcases Int.units_eq_one_or (Equiv.Perm.sign s) with e | e <;> simp [e]
    linear_combination ((X.submatrix id f).det * ∏ i, Y i (f i)) * q
  simp_rw [det_apply' (Y.submatrix id _), mul_sum]
  rw [sum_comm]
  simp only [submatrix_apply, id]
  rw [sum_congr rfl fun s _ => h s]; simp [card_univ]
omit [DecidableEq m] in
theorem never_above (X Y : Matrix n m ℝ) : (X * Yᵀ).det ^ 2 ≤ (X * Xᵀ).det * (Y * Yᵀ).det := by
  have c := sum_mul_sq_le_sq_mul_sq univ (fun f : n → m => (X.submatrix id f).det) fun f => (Y.submatrix id f).det
  simp only [pow_two ((Matrix.submatrix _ _ _).det)] at c
  rw [pairs, pairs, pairs] at c
  have p : (0 : ℝ) < Fintype.card (Equiv.Perm n) := by exact_mod_cast Fintype.card_pos
  have : (Fintype.card (Equiv.Perm n) : ℝ) ^ 2 * (X * Yᵀ).det ^ 2 ≤ (Fintype.card (Equiv.Perm n) : ℝ) ^ 2 * ((X * Xᵀ).det * (Y * Yᵀ).det) := by nlinarith [c]
  exact le_of_mul_le_mul_left this (by positivity)
/-- the net made of a left half, a right half and cut links of weight d -/
noncomputable def whole (d : n → ℝ) (P Q : Matrix n n ℝ) : ℝ := (fromBlocks P (diagonal d) (-diagonal d) Qᵀ).det
theorem whole_eq (s : n → ℝ) (hs : ∀ i, s i ≠ 0) (P Q : Matrix n n ℝ) :
    whole (fun i => s i * s i) P Q * (J n ℝ).det = (diagonal fun i => s i * s i).det * (fromCols (diagonal s) (Pᵀ * diagonal fun i => (s i)⁻¹) * (fromCols (diagonal s) (Qᵀ * diagonal fun i => (s i)⁻¹))ᵀ).det := by
  have inv : (diagonal fun i => s i * s i) * (diagonal fun i => (s i)⁻¹ * (s i)⁻¹) = 1 := by
    rw [diagonal_mul_diagonal, ← diagonal_one]; exact congrArg diagonal (funext fun i => by field_simp [hs i])
  have inv' : (diagonal fun i => (s i)⁻¹ * (s i)⁻¹) * (diagonal fun i => s i * s i) = 1 := by
    rw [diagonal_mul_diagonal, ← diagonal_one]; exact congrArg diagonal (funext fun i => by field_simp [hs i])
  letI : Invertible (diagonal fun i => s i * s i) := ⟨_, inv', inv⟩
  unfold whole
  rw [← det_mul, J, fromBlocks_multiply]
  simp only [mul_zero, mul_one, zero_add, mul_neg, add_zero, neg_neg]
  rw [det_fromBlocks₁₁]
  congr 1
  rw [show (⅟ (diagonal fun i => s i * s i) : Matrix n n ℝ) = diagonal fun i => (s i)⁻¹ * (s i)⁻¹ from rfl]
  rw [transpose_fromCols, fromCols_mul_fromRows, ← det_transpose]
  congr 1
  simp only [transpose_mul, transpose_transpose, diagonal_transpose, transpose_sub, transpose_neg, mul_neg, sub_neg_eq_add, diagonal_mul_diagonal]
  rw [Matrix.mul_assoc, Matrix.mul_assoc, ← Matrix.mul_assoc (diagonal _) (diagonal _) Q, diagonal_mul_diagonal]
  simp only [transpose_add, transpose_mul, transpose_transpose, diagonal_transpose, Matrix.mul_assoc]
theorem mirror_weights (s : n → ℝ) (hs : ∀ i, s i ≠ 0) (P Q : Matrix n n ℝ) : whole (fun i => s i * s i) P Q ^ 2 ≤ whole (fun i => s i * s i) P P * whole (fun i => s i * s i) Q Q := by
  have j : (J n ℝ).det * (J n ℝ).det = 1 := J_det_mul_J_det n ℝ
  have a := whole_eq s hs P Q; have b := whole_eq s hs P P; have c := whole_eq s hs Q Q
  have k := never_above (fromCols (diagonal s) (Pᵀ * diagonal fun i => (s i)⁻¹)) (fromCols (diagonal s) (Qᵀ * diagonal fun i => (s i)⁻¹))
  have l : whole (fun i => s i * s i) P Q ^ 2 = (whole (fun i => s i * s i) P Q * (J n ℝ).det) ^ 2 := by linear_combination (-whole (fun i => s i * s i) P Q ^ 2) * j
  have r : whole (fun i => s i * s i) P P * whole (fun i => s i * s i) Q Q = (whole (fun i => s i * s i) P P * (J n ℝ).det) * (whole (fun i => s i * s i) Q Q * (J n ℝ).det) := by
    linear_combination (-(whole (fun i => s i * s i) P P * whole (fun i => s i * s i) Q Q)) * j
  rw [l, r, a, b, c, mul_pow]
  calc _ ≤ (diagonal fun i => s i * s i).det ^ 2 * _ := mul_le_mul_of_nonneg_left k (sq_nonneg _)
    _ = _ := by ring
/-- the number of the round in a net of two halves, where only the points in `cross` have a link to their mirror point -/
noncomputable def number (cross : n → Prop) [DecidablePred cross] (P Q : Matrix n n ℝ) : ℝ := whole (fun i => if cross i then 1 else 0) P Q
theorem mirror (cross : n → Prop) [DecidablePred cross] (P Q : Matrix n n ℝ) : number cross P Q ^ 2 ≤ number cross P P * number cross Q Q := by
  let s : ℝ → n → ℝ := fun e i => if cross i then 1 else e
  have cont : ∀ P Q : Matrix n n ℝ, Continuous fun e => whole (fun i => s e i * s e i) P Q := fun P Q => by
    unfold whole
    refine Continuous.matrix_det (Continuous.matrix_fromBlocks continuous_const ?_ ?_ continuous_const)
    · refine Continuous.matrix_diagonal (continuous_pi fun i => ?_)
      by_cases h : cross i <;> simp only [s, h, if_true, if_false] <;> fun_prop
    · refine (Continuous.matrix_diagonal (continuous_pi fun i => ?_)).neg
      by_cases h : cross i <;> simp only [s, h, if_true, if_false] <;> fun_prop
  have at0 : ∀ P Q : Matrix n n ℝ, whole (fun i => s 0 i * s 0 i) P Q = number cross P Q := fun P Q => by
    unfold number; congr 1; ext i; by_cases h : cross i <;> simp [s, h]
  have cl : IsClosed {e : ℝ | whole (fun i => s e i * s e i) P Q ^ 2 ≤ whole (fun i => s e i * s e i) P P * whole (fun i => s e i * s e i) Q Q} :=
    isClosed_le ((cont P Q).pow 2) ((cont P P).mul (cont Q Q))
  have sub : Set.Ioi (0 : ℝ) ⊆ {e : ℝ | whole (fun i => s e i * s e i) P Q ^ 2 ≤ whole (fun i => s e i * s e i) P P * whole (fun i => s e i * s e i) Q Q} := fun e he =>
    mirror_weights (s e) (fun i => by by_cases h : cross i <;> simp [s, h, (ne_of_gt he : e ≠ 0)]) P Q
  have z : (0 : ℝ) ∈ closure (Set.Ioi (0 : ℝ)) := by rw [closure_Ioi]; exact Set.left_mem_Ici
  have := cl.closure_subset_iff.2 sub z
  simpa only [Set.mem_setOf_eq, at0] using this
/-- L is the table of a half, and its mirror has the table -L. The two ways from i to the mirror point of j, by j and by the mirror point of i, go out -/
theorem at_the_mirror (cross : n → Prop) [DecidablePred cross] (L : Matrix n n ℝ) {i j : n} (hi : cross i) (hj : cross j) :
    (L * (diagonal fun i => if cross i then (1 : ℝ) else 0)) i j + ((diagonal fun i => if cross i then (1 : ℝ) else 0) * (-L)) i j = 0 := by
  simp [mul_diagonal, diagonal_mul, hi, hj]
end Mirror
#print axioms Mirror.never_above
#print axioms Mirror.mirror
#print axioms Mirror.at_the_mirror
