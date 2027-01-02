import FrameBase
open Matrix
namespace Frame
/-- **the sign of time is the sign of the squares.** Three words, other to each other, each with square e.
e = -1 (words that act) gives a sum of four squares. e = 1 (words that read) gives the light cone. -/
theorem sign_is_the_square {A : Type*} [Ring A] [Algebra ℝ A] (w : Fin 3 → A) (e t : ℝ) (x : Fin 3 → ℝ)
    (sq : ∀ k, w k * w k = e • (1 : A)) (an : ∀ j k, j ≠ k → w j * w k = -(w k * w j)) :
    (t • (1 : A) + ∑ k, x k • w k) * (t • (1 : A) - ∑ k, x k • w k) = (t ^ 2 - e * ∑ k, x k ^ 2) • (1 : A) := by
  simp only [Fin.sum_univ_three, mul_sub, add_mul, mul_add, smul_mul_smul_comm, mul_one, one_mul, sq,
    an 1 0 (by decide), an 2 0 (by decide), an 2 1 (by decide)]
  module
/-- **the place supplies the i:** keep one act of the second witness, R0. Then the first witness's three meanings, each done with it,
square to 1, are other to each other, and are silent to it. By `sign_is_the_square` they measure the light cone. -/
theorem place_supplies_the_i : R0 * R0 = -1 ∧ (∀ k : Fin 3, (![L0, L1, L2] k * R0) * (![L0, L1, L2] k * R0) = 1) ∧
    (∀ j k : Fin 3, j ≠ k → (![L0, L1, L2] j * R0) * (![L0, L1, L2] k * R0) = -((![L0, L1, L2] k * R0) * (![L0, L1, L2] j * R0))) := by
  have rr : R0 * R0 = -1 := by
    ext i j; fin_cases i <;> fin_cases j <;> simp [R0, Matrix.mul_apply, Fin.sum_univ_four, Matrix.one_apply]
  have ll : ∀ k : Fin 3, ![L0, L1, L2] k * ![L0, L1, L2] k = -1 := by
    intro k; fin_cases k <;> ext i j <;> fin_cases i <;> fin_cases j <;> simp [L0, L1, L2, Matrix.mul_apply, Fin.sum_univ_four, Matrix.one_apply]
  have lr : ∀ k : Fin 3, R0 * ![L0, L1, L2] k = ![L0, L1, L2] k * R0 := by
    intro k; fin_cases k <;> ext i j <;> fin_cases i <;> fin_cases j <;> simp [R0, L0, L1, L2, Matrix.mul_apply, Fin.sum_univ_four]
  have an : ∀ j k : Fin 3, j ≠ k → ![L0, L1, L2] j * ![L0, L1, L2] k = -(![L0, L1, L2] k * ![L0, L1, L2] j) := by
    intro a b h
    fin_cases a <;> fin_cases b <;> first | exact absurd rfl h | (ext i j; fin_cases i <;> fin_cases j <;> simp [L0, L1, L2, Matrix.mul_apply, Fin.sum_univ_four])
  have move : ∀ j k : Fin 3, (![L0, L1, L2] j * R0) * (![L0, L1, L2] k * R0) = -(![L0, L1, L2] j * ![L0, L1, L2] k) := by
    intro j k
    calc _ = ![L0, L1, L2] j * (R0 * ![L0, L1, L2] k) * R0 := by simp only [Matrix.mul_assoc]
      _ = (![L0, L1, L2] j * ![L0, L1, L2] k) * (R0 * R0) := by rw [lr]; simp only [Matrix.mul_assoc]
      _ = _ := by rw [rr, Matrix.mul_neg, Matrix.mul_one]
  exact ⟨rr, fun k => by rw [move, ll, neg_neg], fun j k h => by rw [move, move, an j k h]⟩
/-- **the i or the time, not both:** the kept act R0 leaves the fact P0 alone and undoes the fact P1 of the held translation -/
theorem i_or_time : R0 * P0 = P0 * R0 ∧ R0 * P1 = -(P1 * R0) := by
  constructor <;> ext i j <;> fin_cases i <;> fin_cases j <;> simp [R0, P0, P1, Matrix.mul_apply, Fin.sum_univ_four]
/-- both measures live on one place: acts add four squares, shares give the light cone -/
theorem two_measures (t : ℝ) (x : Fin 3 → ℝ) :
    (t • (1 : M) + ∑ k, x k • ![L0, L1, L2] k) * (t • (1 : M) - ∑ k, x k • ![L0, L1, L2] k) = (t ^ 2 + ∑ k, x k ^ 2) • (1 : M) ∧
    (t • (1 : M) + ∑ k, x k • (![L0, L1, L2] k * R0)) * (t • (1 : M) - ∑ k, x k • (![L0, L1, L2] k * R0)) = (t ^ 2 - ∑ k, x k ^ 2) • (1 : M) := by
  constructor
  · have := sign_is_the_square ![L0, L1, L2] (-1) t x (fun k => by
      fin_cases k <;> ext i j <;> fin_cases i <;> fin_cases j <;> simp [L0, L1, L2, Matrix.mul_apply, Fin.sum_univ_four, Matrix.one_apply])
      (fun a b h => by fin_cases a <;> fin_cases b <;> first | exact absurd rfl h | (ext i j; fin_cases i <;> fin_cases j <;> simp [L0, L1, L2, Matrix.mul_apply, Fin.sum_univ_four]))
    rw [this]; congr 1; ring
  · have := sign_is_the_square (fun k => ![L0, L1, L2] k * R0) 1 t x (fun k => by rw [one_smul]; exact place_supplies_the_i.2.1 k) place_supplies_the_i.2.2
    rw [this]; congr 1; ring
end Frame
