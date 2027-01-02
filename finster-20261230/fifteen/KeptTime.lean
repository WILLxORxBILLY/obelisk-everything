import Mathlib
/-! Lincoln's test: the kept J as time. `J` commutes with the words `a i`, all square to -1, and each two of the `a i` swap with a minus. -/
open Finset
namespace KeptTime
variable {R : Type*} [Ring R] [Algebra ℝ R] {n : ℕ}

theorem space_square (a : Fin n → R) (s : ∀ i, a i * a i = -1) (o : ∀ i j, i ≠ j → a i * a j = -(a j * a i)) (x : Fin n → ℝ) :
    (∑ i, x i • a i) * (∑ i, x i • a i) = (-(∑ i, x i ^ 2)) • (1 : R) := by
  have h2 : (2 : ℝ) • ((∑ i, x i • a i) * (∑ i, x i • a i)) = (2 : ℝ) • ((-(∑ i, x i ^ 2)) • (1 : R)) := by
    have e : (∑ i, x i • a i) * (∑ i, x i • a i) = ∑ i, ∑ j, (x i * x j) • (a i * a j) := by
      rw [sum_mul_sum]; exact sum_congr rfl fun i _ => sum_congr rfl fun j _ => by rw [smul_mul_smul_comm]
    have f : (∑ i, x i • a i) * (∑ i, x i • a i) = ∑ i, ∑ j, (x i * x j) • (a j * a i) := by
      rw [e, sum_comm]; exact sum_congr rfl fun i _ => sum_congr rfl fun j _ => by rw [mul_comm (x j)]
    rw [two_smul]; nth_rewrite 1 [e]; rw [f, ← sum_add_distrib]
    have g : ∀ i, ∑ j, (x i * x j) • (a i * a j) + ∑ j, (x i * x j) • (a j * a i) = (-(2 * x i ^ 2)) • (1 : R) := by
      intro i; rw [← sum_add_distrib, sum_eq_single i]
      · rw [s, ← smul_add, ← neg_add, smul_neg, neg_smul]; congr 1
        rw [← two_smul ℝ (1 : R), smul_smul]; congr 1; ring
      · intro j _ hj; rw [← smul_add, o i j hj.symm, neg_add_cancel, smul_zero]
      · simp
    rw [sum_congr rfl fun i _ => g i, ← sum_smul, smul_smul]; congr 1
    rw [mul_neg, mul_sum, ← sum_neg_distrib]
  exact smul_right_injective R (two_ne_zero) h2

/-- **The form is t² - x² - ..., with the kept J as time, for any number of space words.** Up to the sign of the whole. -/
theorem kept_time (J : R) (a : Fin n → R) (hJ : J * J = -1) (c : ∀ i, J * a i = a i * J) (s : ∀ i, a i * a i = -1)
    (o : ∀ i j, i ≠ j → a i * a j = -(a j * a i)) (t : ℝ) (x : Fin n → ℝ) :
    (t • J + ∑ i, x i • a i) * (t • J - ∑ i, x i • a i) = (-(t ^ 2 - ∑ i, x i ^ 2)) • (1 : R) := by
  have cv : (t • J) * (∑ i, x i • a i) = (∑ i, x i • a i) * (t • J) := by
    rw [mul_sum, sum_mul]; exact sum_congr rfl fun i _ => by rw [smul_mul_smul_comm, smul_mul_smul_comm, c, mul_comm]
  have tt : (t • J) * (t • J) = (-(t ^ 2)) • (1 : R) := by rw [smul_mul_smul_comm, hJ, smul_neg, neg_smul, sq]
  rw [add_mul, mul_sub, mul_sub, cv, tt, space_square a s o, sub_add_sub_cancel, ← sub_smul]; congr 1; ring
end KeptTime
#print axioms KeptTime.kept_time
