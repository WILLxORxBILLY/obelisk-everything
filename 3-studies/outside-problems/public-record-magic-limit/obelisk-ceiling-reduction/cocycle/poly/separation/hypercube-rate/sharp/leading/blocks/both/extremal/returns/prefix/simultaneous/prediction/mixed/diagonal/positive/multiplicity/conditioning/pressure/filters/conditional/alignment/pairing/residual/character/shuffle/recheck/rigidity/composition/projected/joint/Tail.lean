import Obelisk
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Analysis.SpecialFunctions.Log.Basic
open Finset
noncomputable section
namespace Joint
variable {ι : Type} [Fintype ι]
-- Conditional likelihood densities split as p+q and p-q. Reapplying
-- the same squared-response budget controls their average collision mass.
theorem posteriorGrowth (p q : ι → ℝ) (d : ℝ)
    (hq : ∑ i, (q i)^2 ≤ d * ∑ i, (p i)^2) :
    ∑ i, (((p i + q i)^2 + (p i - q i)^2)/2) ≤ (1+d) * ∑ i, (p i)^2 := by
  simp_rw [show ∀ x y : ℝ, ((x+y)^2+(x-y)^2)/2 = x^2+y^2 from fun x y => by ring]
  rw [sum_add_distrib,add_mul,one_mul]
  exact add_le_add le_rfl hq

-- High-order Walsh energy via last-coordinate influence.
theorem tail (val deg : ι → ℝ) (s : Finset ι) (L : ℝ)
    (hn : ∀ i, 0 ≤ deg i) (hs : ∀ i ∈ s, L ≤ deg i) :
    L * ∑ i ∈ s, (val i)^2 ≤ ∑ i, deg i*(val i)^2 := by
  rw [Finset.mul_sum]
  exact (sum_le_sum (fun i hi => mul_le_mul_of_nonneg_right (hs i hi) (sq_nonneg (val i)))).trans
    (sum_le_sum_of_subset_of_nonneg (subset_univ _) (fun i _ _ => mul_nonneg (hn i) (sq_nonneg _)))

theorem nonconstantMode (r l cost : ℝ) (hr : 1 < r) (h : (r-1)*l ≤ cost) :
    l ≤ cost/(r-1) := by
  apply (le_div_iff₀ (by linarith : 0 < r-1)).mpr
  rwa [mul_comm]

-- Gaussian pointer error charged against the bound on the final state.
theorem pointerBudget (x y : ι → ℝ) (cost : ℝ)
    (h : ∑ i, (x i)^2 ≤ cost) :
    ∑ i, (2*y i*x i-(y i)^2) ≤ cost := by
  apply le_trans _ h
  exact sum_le_sum fun i _ => by nlinarith [sq_nonneg (x i-y i)]

-- Aggregate the two estimates without assuming positivity of signed coefficients.
theorem splitBound [DecidableEq ι] (mass lo hi : ℝ) (s : Finset ι) (a b : ι → ℝ)
    (hm : mass = ∑ i, (a i-b i)^2)
    (hl : ∑ i ∈ s, (a i-b i)^2 ≤ lo)
    (hh : ∑ i ∈ sᶜ, ((a i)^2+(b i)^2) ≤ hi) :
    mass ≤ lo + 2*hi := by
  rw [hm, ← sum_add_sum_compl s]
  refine add_le_add hl (le_trans ?_ (mul_le_mul_of_nonneg_left hh (by norm_num : (0:ℝ) ≤ 2)))
  rw [Finset.mul_sum]
  exact sum_le_sum fun i _ => by nlinarith [sq_nonneg (a i+b i)]
end Joint
#print axioms Joint.posteriorGrowth
#print axioms Joint.tail
#print axioms Joint.nonconstantMode
#print axioms Joint.pointerBudget
#print axioms Joint.splitBound
