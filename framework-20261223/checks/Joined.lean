import Mathlib.LinearAlgebra.Matrix.DotProduct
import Mathlib.Data.Matrix.Mul
import Mathlib.Data.Real.Basic
import Mathlib.Tactic
/-! # Light and charge in one run. Lean 4.15.0, Mathlib. Agent-written, Jan 2, 2027. (CHAIN step 550)
Things go by the round of all ways: v' - v = A (v' + v), A a real table with a minus across (step 490). G, R as in `Light`: which places a link joins, which links go round a square.
1. `carried`   how much is at a point changes only by what comes over its links, f i j, and what the one gets the other gives. So the round itself says what things carry.
2. `ends_stay` let links change by what goes round on squares, and by j, what things carry. If what ends at a place was the count there, it is the count there after the round.
3. `work`      what light has, the sum of all squares over 2, changes by minus what is carried times what is on the links, on the mean. So what light gives is what things get, if the angles of the links change by what is on them. -/
open Matrix
namespace Joined
variable {n P L S : Type*} [Fintype n] [Fintype P] [Fintype L] [Fintype S]
theorem carried (A : Matrix n n ℝ) (minus : Aᵀ = -A) {v v' : n → ℝ} (round : v' - v = A *ᵥ (v' + v)) :
    (∀ i, v' i ^ 2 - v i ^ 2 = ∑ j, (v' + v) i * A i j * (v' + v) j) ∧ ∀ i j, (v' + v) i * A i j * (v' + v) j = -((v' + v) j * A j i * (v' + v) i) := by
  refine ⟨fun i => ?_, fun i j => ?_⟩
  · have r := congrFun round i
    simp only [Pi.sub_apply, mulVec, dotProduct] at r
    calc v' i ^ 2 - v i ^ 2 = (v' + v) i * (v' i - v i) := by simp only [Pi.add_apply]; ring
      _ = ∑ j, (v' + v) i * A i j * (v' + v) j := by rw [r, Finset.mul_sum]; exact Finset.sum_congr rfl fun j _ => by ring
  · have h : A j i = -A i j := by have := congrFun (congrFun minus i) j; simpa using this
    rw [h]; ring
omit [Fintype P] in
theorem ends_stay (G : Matrix L P ℝ) (R : Matrix S L ℝ) (rg : R * G = 0) {l l' j : L → ℝ} {s s' : S → ℝ} {q q' : P → ℝ} (law : l' - l = Rᵀ *ᵥ (s' + s) - j) (count : q' - q = -(Gᵀ *ᵥ j)) (first : Gᵀ *ᵥ l = q) : Gᵀ *ᵥ l' = q' := by
  have gr : Gᵀ * Rᵀ = 0 := by rw [← transpose_mul, rg, transpose_zero]
  have h : Gᵀ *ᵥ l' - Gᵀ *ᵥ l = -(Gᵀ *ᵥ j) := by rw [← mulVec_sub, law, mulVec_sub, mulVec_mulVec, gr, zero_mulVec, zero_sub]
  rw [first, ← count] at h
  exact sub_left_injective h
theorem less {T : Type*} [Fintype T] (u v : T → ℝ) : (u - v) ⬝ᵥ (u + v) = u ⬝ᵥ u - v ⬝ᵥ v := by
  rw [sub_dotProduct, dotProduct_add, dotProduct_add, dotProduct_comm v u]; ring
theorem work (R : Matrix S L ℝ) {l l' j : L → ℝ} {s s' : S → ℝ} (a : l' - l = Rᵀ *ᵥ (s' + s) - j) (b : s' - s = -(R *ᵥ (l' + l))) : (l' ⬝ᵥ l' + s' ⬝ᵥ s') / 2 - (l ⬝ᵥ l + s ⬝ᵥ s) / 2 = -(j ⬝ᵥ (l' + l)) / 2 := by
  have x : (l' - l) ⬝ᵥ (l' + l) = (s' + s) ⬝ᵥ R *ᵥ (l' + l) - j ⬝ᵥ (l' + l) := by rw [a, sub_dotProduct, dotProduct_mulVec, ← mulVec_transpose]
  have y : (s' - s) ⬝ᵥ (s' + s) = -((s' + s) ⬝ᵥ R *ᵥ (l' + l)) := by rw [b, neg_dotProduct, dotProduct_comm]
  rw [less] at x y; linarith
end Joined
#print axioms Joined.carried
#print axioms Joined.ends_stay
#print axioms Joined.work
