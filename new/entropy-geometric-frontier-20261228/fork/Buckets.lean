import Mathlib.Analysis.Real.Sqrt
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! Maximum number of perfectly distinguishable classical labels in
a coarsening compatible with the old squared transverse target.
All capacities are transverse radii in units of one over 294. -/
set_option autoImplicit false
namespace Buckets

/-- AM-GM using the weights 5/6, 6/5. -/
theorem weighted {a b t : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b)
    (h : t^2 ≤ a*b) : 60*t ≤ 25*a + 36*b := by
  by_contra! bad
  have c : 0 ≤ 25*a + 36*b := by linarith
  have d : (25*a+36*b)^2 < (60*t)^2 := by
    nlinarith [mul_pos (sub_pos.mpr bad) (show 0 < 60*t+(25*a+36*b) by linarith)]
  nlinarith [sq_nonneg (25*a-36*b)]

/-- One nonempty label class. Variables j,k,z count the majority,
minority and pivotal contexts, respectively. -/
theorem bucket (j k z : ℕ) (t : ℝ) (nz : 0 < j+k+z)
    (h : t^2 ≤ (2*(j:ℝ)+z)*(2*(k:ℝ)+z)) :
    60*t+50 ≤ 50*(j:ℝ)+122*k+110*z := by
  have b := weighted (a:=2*(j:ℝ)+z) (b:=2*(k:ℝ)+z)
    (by positivity) (by positivity) h
  by_cases many : 50 ≤ 50*k+49*z
  · have bound : 50 ≤ 50*(k:ℝ)+49*z := by exact_mod_cast many
    linarith
  have k0 : k = 0 := by omega
  subst k
  rcases (show z = 0 ∨ z = 1 by omega) with rfl|rfl
  · have j1 : 1 ≤ (j:ℝ) := by exact_mod_cast (show 1 ≤ j by omega)
    norm_num at h ⊢
    nlinarith
  · norm_num at h ⊢
    by_cases a : j = 0
    · subst j
      norm_num at h ⊢
      linarith [le_abs_self t]
    · have j1 : 1 ≤ (j:ℝ) := by exact_mod_cast (show 1 ≤ j by omega)
      by_contra! bad
      have c : 0 ≤ 50*(j:ℝ)+60 := by linarith
      have d : (50*(j:ℝ)+60)^2 < (60*t)^2 := by
        have e : 50*(j:ℝ)+60 < 60*t := by linarith
        nlinarith [mul_pos (sub_pos.mpr e) (show 0 < 60*t+(50*(j:ℝ)+60) by linarith)]
      nlinarith [sq_nonneg ((j:ℝ)-1)]

open Finset

theorem labels_bound {ι : Type*} (I : Finset ι) (j k z : ι → ℕ)
    (t : ι → ℝ) (nj : ∑ i ∈ I, j i = 269) (nk : ∑ i ∈ I, k i = 17)
    (nz : ∑ i ∈ I, z i = 8) (hne : ∀ i ∈ I, 0 < j i + k i + z i)
    (h : ∀ i ∈ I, (t i)^2 ≤ (2*(j i:ℝ)+z i)*(2*(k i:ℝ)+z i))
    (target : 28*Real.sqrt 3 ≤ ∑ i ∈ I, t i) : I.card ≤ 269 := by
  have hj : ∑ i ∈ I, (j i:ℝ) = 269 := by exact_mod_cast nj
  have hk : ∑ i ∈ I, (k i:ℝ) = 17 := by exact_mod_cast nk
  have hz : ∑ i ∈ I, (z i:ℝ) = 8 := by exact_mod_cast nz
  have hh := sum_le_sum (s:=I) (fun i hi => bucket (j i) (k i) (z i) (t i) (hne i hi) (h i hi))
  simp only [sum_add_distrib, ← mul_sum, sum_const, nsmul_eq_mul, hj, hk, hz] at hh
  by_contra! bad
  have hl : 270 ≤ (I.card:ℝ) := by exact_mod_cast (show 270 ≤ I.card by omega)
  have q := Real.sq_sqrt (show (0:ℝ) ≤ 3 by norm_num)
  have q0 := Real.sqrt_nonneg 3
  have low : (242:ℝ)/5 < 28 * Real.sqrt 3 := by nlinarith
  linarith

/-- Nine opposite pairs, eight majority-majority-minority triples,
244 majority singletons and eight pivotal singletons. The remaining
transverse length per triple can be chosen within its capacity. -/
theorem labels_attained :
    9 + 8*2 + 244 = (269:ℕ) ∧ 9 + 8 = (17:ℕ) ∧
    9 + 8 + 244 + 8 = (269:ℕ) ∧ 2*9 + 3*8 = (42:ℕ) ∧
    ∃ t : ℝ, 0 ≤ t ∧ t^2 ≤ 4*2 ∧ 9*2 + 8*t + 8 = 28*Real.sqrt 3 := by
  have q := Real.sq_sqrt (show (0:ℝ) ≤ 3 by norm_num)
  have q0 := Real.sqrt_nonneg 3
  have low : (4849:ℝ)/100 < 28 * Real.sqrt 3 := by nlinarith
  refine ⟨rfl,rfl,rfl,rfl,(28*Real.sqrt 3-26)/8, ?_, ?_, ?_⟩ <;> nlinarith

#print axioms weighted
#print axioms bucket
#print axioms labels_bound
#print axioms labels_attained
end Buckets
