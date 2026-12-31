import Mathlib.Tactic.Linarith
import Mathlib.Data.Rat.Defs
import Mathlib.Algebra.Order.BigOperators.Ring.Finset

set_option autoImplicit false
namespace GridPrice
open Finset

-- Detectable triples. Active private bits average to zero on a covered edge.
def bitSign (x : Bool) : ℤ := if x then -1 else 1
theorem edge (x y : Bool) :
    bitSign false + bitSign (x && y) = if x && y then 0 else 2 := by
  cases x <;> cases y <;> decide

-- A crossing frequency equation xy + a*x + b*y = c has at most three points.
theorem slope (a b c : Bool) :
    (if !c then 1 else 0 : ℕ) + (if a == c then 1 else 0) +
    (if b == c then 1 else 0) + (if (true ^^ a ^^ b) == c then 1 else 0) ≤ 3 := by
  decide +revert

-- Higher-to-lower degree switch, after normalizing child masses to halves.
theorem lowerStage {s t a b δ g : ℚ}
    (oc : s+t ≤ 2*δ) (l : a ≤ s+g*δ) (r : b ≤ t+g*δ) :
    a+b ≤ 2*((g+1)*δ) := by linarith

-- Sum of the seven nonconstant correlations is at most seven times their bound.
theorem seven {I : Type} (S : Finset I) (n : S.card = 7) (corr : I → ℚ)
    (price root : ℚ) (b : root ≤ 1/4)
    (h : 1 ≤ root + ∑ i ∈ S, corr i)
    (u : ∀ i ∈ S, corr i ≤ price) :
    3/28 ≤ price := by
  have t : ∑ i ∈ S, corr i ≤ ∑ _i ∈ S, price := sum_le_sum u
  rw [sum_const, n] at t
  norm_num at t
  linarith

theorem threshold : (1+7*(3/4 : ℚ)^7)/8 < 1/4 ∧ 1/4 < (1+7*(3/4 : ℚ)^6)/8 := by
  norm_num
#print axioms edge
#print axioms slope
#print axioms lowerStage
#print axioms seven
#print axioms threshold
end GridPrice
