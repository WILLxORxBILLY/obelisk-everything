import Mathlib.Analysis.PSeries
import Mathlib.Algebra.BigOperators.Ring
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic
/-! # In how many dimensions do large things hang together? Lean 4.15.0, Mathlib. Agent-written, Dec 30, 2026. (CHAIN step 166)
A thing with m start items is a walk of m steps, and it reaches about √m (steps 156 and 164). So it is spread over about √m ^ k = m^(k/2) places in k dimensions.
1. `in_common`: put two things down, one of them at any of the places of a region, each as likely as any other. Then on the mean they have m · m' / (number of places) start items in common, each
   counted as often as it is held. With m = m' and m^(k/2) places that is m^(2 - k/2).
2. `again`: that a thing is back at a place after n steps goes like n^(-k/2). How often it goes over its own start items stays bounded just when these add up: for k = 3 and more.
3. `only_three`: 1. rises without bound and 2. stays bounded in three dimensions, and in no other number of dimensions. -/
open Filter Topology
namespace InCommon
/-- **1.** A x: how often the first thing holds the start item at x, and B the same for the second. The places are a finite group (a region that closes on itself). -/
theorem in_common {V : Type*} [Fintype V] [AddCommGroup V] (A B : V → ℝ) : ∑ y, ∑ x, A x * B (x - y) = (∑ x, A x) * ∑ x, B x := by
  rw [Finset.sum_comm, Finset.sum_mul]; refine Finset.sum_congr rfl fun x _ => ?_
  rw [← Finset.mul_sum]; congr 1; exact Fintype.sum_equiv (Equiv.subLeft x) _ _ fun y => rfl
/-- **2.** -/
theorem again (k : ℕ) : (Summable fun n : ℕ => 1 / (n : ℝ) ^ ((k : ℝ) / 2)) ↔ 3 ≤ k := by
  rw [Real.summable_one_div_nat_rpow, lt_div_iff₀ two_pos, one_mul]
  constructor
  · intro h; have : 2 < k := by exact_mod_cast h
    omega
  · intro h; have : 2 < k := by omega
    exact_mod_cast this
theorem rises (k : ℕ) : Tendsto (fun m : ℕ => (m : ℝ) ^ (2 - (k : ℝ) / 2)) atTop atTop ↔ k ≤ 3 := by
  constructor
  · intro h; by_contra q; push_neg at q
    have k4 : (4 : ℝ) ≤ k := by exact_mod_cast q
    obtain ⟨N, hN⟩ := eventually_atTop.1 (h.eventually_gt_atTop 1)
    have a := hN (max N 1) (le_max_left _ _)
    have b : (1 : ℝ) ≤ (max N 1 : ℕ) := by exact_mod_cast le_max_right N 1
    exact absurd a (not_lt.2 (Real.rpow_le_one_of_one_le_of_nonpos b (by linarith)))
  · intro h
    have k3 : (k : ℝ) ≤ 3 := by exact_mod_cast h
    exact (tendsto_rpow_atTop (by linarith : 0 < 2 - (k : ℝ) / 2)).comp tendsto_natCast_atTop_atTop
/-- **3. Only three.** -/
theorem only_three (k : ℕ) : ((Summable fun n : ℕ => 1 / (n : ℝ) ^ ((k : ℝ) / 2)) ∧ Tendsto (fun m : ℕ => (m : ℝ) ^ (2 - (k : ℝ) / 2)) atTop atTop) ↔ k = 3 := by
  rw [again, rises]; omega
end InCommon
#print axioms InCommon.in_common
#print axioms InCommon.only_three
