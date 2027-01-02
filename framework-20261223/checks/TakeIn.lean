import Mathlib.Algebra.BigOperators.Ring
import Mathlib.Data.Real.Basic
import Mathlib.Tactic
/-! # Can new places come in? Lean 4.15.0, Mathlib. Agent-written, Jan 2, 2027. (CHAIN step 426)
A thing is a start thing or made of two. Each start thing weighs one.
1. `taken_in`      the past of [x, y] holds the start things of x and those of y. So with each act more start things come into a past, and none is made.
2. `no_weight_made`  the weight of the start things in the past of [x, y] is that of the two pasts together, for any weight on start things.
3. `at_least`      a thing of depth n has at least n + 1 start things in its past, each counted as often as it went in.
4. `squares_add`   two steps drawn apart, one of them with the mean nothing: the mean square of their sum is the sum of the mean squares. So if a way is put together from two such ways, its mean square length is twice as large. -/
open Finset BigOperators
namespace TakeIn
inductive Th (I : Type*) | leaf : I → Th I | act : Th I → Th I → Th I
variable {I : Type*}
def starts : Th I → List I | .leaf i => [i] | .act x y => starts x ++ starts y
def depth : Th I → ℕ | .leaf _ => 0 | .act x y => max (depth x) (depth y) + 1
theorem taken_in (x y : Th I) : (starts (.act x y)).length = (starts x).length + (starts y).length := List.length_append _ _
theorem no_weight_made (w : I → ℝ) (x y : Th I) : ((starts (.act x y)).map w).sum = ((starts x).map w).sum + ((starts y).map w).sum := by rw [starts, List.map_append, List.sum_append]
theorem one_at_least : ∀ x : Th I, 1 ≤ (starts x).length
  | .leaf _ => le_refl _
  | .act x y => by rw [taken_in]; have := one_at_least x; omega
theorem at_least : ∀ x : Th I, depth x + 1 ≤ (starts x).length
  | .leaf _ => le_refl _
  | .act x y => by
      rw [taken_in, depth]; have a := at_least x; have b := at_least y; have c := one_at_least x; have d := one_at_least y; omega
theorem squares_add {V : Type*} [Fintype V] (p q s : V → ℝ) (hp : ∑ v, p v = 1) (hq : ∑ v, q v = 1) (mq : ∑ v, q v * s v = 0) :
    ∑ u, ∑ v, p u * q v * (s u + s v) ^ 2 = ∑ u, p u * s u ^ 2 + ∑ v, q v * s v ^ 2 := by
  have e : ∀ u v, p u * q v * (s u + s v) ^ 2 = (p u * s u ^ 2) * q v + 2 * (p u * s u) * (q v * s v) + p u * (q v * s v ^ 2) := fun u v => by ring
  simp only [e, sum_add_distrib, ← mul_sum, hq, mq, mul_zero, sum_const_zero, mul_one, add_zero, ← sum_mul, hp, one_mul]
end TakeIn
#print axioms TakeIn.taken_in
#print axioms TakeIn.no_weight_made
#print axioms TakeIn.at_least
#print axioms TakeIn.squares_add
