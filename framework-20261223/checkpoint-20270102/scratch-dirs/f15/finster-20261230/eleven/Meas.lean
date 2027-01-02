import Mathlib
/-! From fixed trace to average trace, for finite weighted sets.
`L i j ≥ 0` is the Lagrangian of the pair, `t i` the trace of point `i` (in units of the fixed value).  A point with trace `t > 0` is `t` times a point of trace 1, and `L` has degree 2 in each point:
so the bound for trace 1 reads `V (∑ c t²)² ≤ ∑ c c' L` for weights on points of positive trace. -/
open Finset
namespace FinsterAll

theorem average_trace {ι : Type*} [Fintype ι] {c t : ι → ℝ} {L : ι → ι → ℝ} {V : ℝ} (hV : 0 ≤ V)
    (hc : ∀ i, 0 ≤ c i) (h1 : ∑ i, c i = 1) (ht : ∑ i, c i * t i = 1) (hL : ∀ i j, 0 ≤ L i j)
    (bound : V * (∑ i ∈ univ.filter (fun i => 0 < t i), c i * t i ^ 2)^2
      ≤ ∑ i ∈ univ.filter (fun i => 0 < t i), ∑ j ∈ univ.filter (fun i => 0 < t i), c i * c j * L i j) :
    V ≤ ∑ i, ∑ j, c i * c j * L i j := by
  set P := univ.filter (fun i => 0 < t i) with hP
  have a : 1 ≤ ∑ i ∈ P, c i * t i := by
    rw [← ht, ← Finset.sum_filter_add_sum_filter_not univ (fun i => 0 < t i)]
    have : ∑ i ∈ univ.filter (fun i => ¬ 0 < t i), c i * t i ≤ 0 :=
      Finset.sum_nonpos (fun i hi => mul_nonpos_of_nonneg_of_nonpos (hc i) (not_lt.1 (Finset.mem_filter.1 hi).2))
    linarith
  have b : ∑ i ∈ P, c i ≤ 1 := by
    rw [← h1]; exact Finset.sum_le_sum_of_subset_of_nonneg (Finset.filter_subset _ _) (fun i _ _ => hc i)
  have q : 1 ≤ ∑ i ∈ P, c i * t i ^ 2 := by
    have s : 0 ≤ ∑ i ∈ P, c i * (t i - 1)^2 := Finset.sum_nonneg (fun i _ => mul_nonneg (hc i) (sq_nonneg _))
    have e : ∑ i ∈ P, c i * (t i - 1)^2 = ∑ i ∈ P, c i * t i ^ 2 - 2 * ∑ i ∈ P, c i * t i + ∑ i ∈ P, c i := by
      rw [Finset.mul_sum, ← Finset.sum_sub_distrib, ← Finset.sum_add_distrib]
      exact Finset.sum_congr rfl (fun i _ => by ring)
    linarith
  have r : V ≤ V * (∑ i ∈ P, c i * t i ^ 2)^2 := by nlinarith [mul_le_mul_of_nonneg_left (show (1:ℝ) ≤ (∑ i ∈ P, c i * t i ^ 2)^2 by nlinarith) hV]
  have u : ∑ i ∈ P, ∑ j ∈ P, c i * c j * L i j ≤ ∑ i, ∑ j, c i * c j * L i j := by
    have n : ∀ i j, 0 ≤ c i * c j * L i j := fun i j => mul_nonneg (mul_nonneg (hc i) (hc j)) (hL i j)
    calc ∑ i ∈ P, ∑ j ∈ P, c i * c j * L i j ≤ ∑ i ∈ P, ∑ j, c i * c j * L i j :=
          Finset.sum_le_sum (fun i _ => Finset.sum_le_sum_of_subset_of_nonneg (Finset.filter_subset _ _) (fun j _ _ => n i j))
      _ ≤ _ := Finset.sum_le_sum_of_subset_of_nonneg (Finset.filter_subset _ _) (fun i _ _ => Finset.sum_nonneg (fun j _ => n i j))
  linarith

/-- With the size constraint `T ≤ T0` of Finster's principle, a bound on `S + κ T` at the value reached by a set with `T = T0` is a bound on `S` alone. -/
theorem constrained {S T S0 T0 κ : ℝ} (hκ : 0 ≤ κ) (h : S0 + κ*T0 ≤ S + κ*T) (hT : T ≤ T0) : S0 ≤ S := by
  nlinarith [mul_le_mul_of_nonneg_left hT hκ]
end FinsterAll
#print axioms FinsterAll.average_trace
#print axioms FinsterAll.constrained
