import Obelisk
import Mathlib.Tactic

/-- Three probability masses summing to one have a member at least one third. -/
theorem three_classes (a b c : ℝ) (h : a + b + c = 1) : 1 / 3 ≤ max a (max b c) := by
  have h1 := le_max_left a (max b c)
  have h2 := (le_max_left b c).trans (le_max_right a (max b c))
  have h3 := (le_max_right b c).trans (le_max_right a (max b c))
  linarith

/-- The three product states yield the stated weighted bound when their
individual expectations satisfy the supplied estimates. -/
theorem mixture_bound (a b c t : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) (_hc : 0 ≤ c)
    (_ht : 0 ≤ t) (ht1 : t ≤ 1) (h : a + b + c = 1) :
    t / 3 ≤ (a + b + t * c) / 3 := by
  nlinarith [mul_nonneg ha (sub_nonneg.mpr ht1), mul_nonneg hb (sub_nonneg.mpr ht1)]

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms three_classes
#print axioms mixture_bound

/-- Optimized mixing of three supplied certificates. -/
theorem optimized_mixture (a b c t : ℝ) (_ha : 0 ≤ a) (_hb : 0 ≤ b)
    (_hc : 0 ≤ c) (ht : 0 ≤ t) (h : a + b + c = 1) :
    t / (1 + 2*t) ≤ max a (max b (t*c)) := by
  let z := max a (max b (t*c))
  have h1 : a ≤ z := le_max_left _ _
  have h2 : b ≤ z := (le_max_left b (t*c)).trans (le_max_right _ _)
  have h3 : t*c ≤ z := (le_max_right b (t*c)).trans (le_max_right _ _)
  apply (div_le_iff₀ (by linarith)).2
  nlinarith [mul_nonneg ht (sub_nonneg.mpr h1), mul_nonneg ht (sub_nonneg.mpr h2)]
#print axioms optimized_mixture
