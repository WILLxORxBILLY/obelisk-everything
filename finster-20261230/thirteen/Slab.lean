import Mathlib
/-! One slab of the trace `t = tr(xy)`.  For fixed sizes the slack is `L - K ≥ c₀ + c₁t + (S² - t²)(a + bt)`, and a trace limit says `γ₀ + γ₁t ≥ 0`.
If at both ends of `[ta, tb]` the slack minus `μ` times the limit is at least `d ≥ 0`, and `d ≥ -k (tb-ta)²/4` where `k ≤ a + bt + b(ta+tb)` on the slab, then the slack is `≥ 0` on the whole slab. -/
namespace FinsterSlab

theorem slab {S a b ta tb t c0 c1 g0 g1 μ d k : ℝ} (hab : ta < tb) (h1 : ta ≤ t) (h2 : t ≤ tb) (hm : k ≤ a + b*t + b*(ta+tb)) (hμ : 0 ≤ μ) (hg : 0 ≤ g0 + g1*t)
    (h0 : 0 ≤ d) (hd : -k*((tb-ta)^2/4) ≤ d)
    (ha : d ≤ c0 + c1*ta + (S^2-ta^2)*(a+b*ta) - μ*(g0+g1*ta))
    (hb : d ≤ c0 + c1*tb + (S^2-tb^2)*(a+b*tb) - μ*(g0+g1*tb)) :
    0 ≤ c0 + c1*t + (S^2-t^2)*(a+b*t) := by
  have w : 0 < tb - ta := by linarith
  have u1 : 0 ≤ tb - t := by linarith
  have u2 : 0 ≤ t - ta := by linarith
  have key : (tb-ta)*(c0 + c1*t + (S^2-t^2)*(a+b*t)) = (tb-t)*(c0 + c1*ta + (S^2-ta^2)*(a+b*ta) - μ*(g0+g1*ta))
      + (t-ta)*(c0 + c1*tb + (S^2-tb^2)*(a+b*tb) - μ*(g0+g1*tb)) + (tb-ta)*(((t-ta)*(tb-t))*(a+b*t)) + (tb-ta)*(((t-ta)*(tb-t))*(b*(ta+tb))) + (tb-ta)*(μ*(g0+g1*t)) := by ring
  have pr : 0 ≤ (t-ta)*(tb-t) := mul_nonneg u2 u1
  have pq : (t-ta)*(tb-t) ≤ (tb-ta)^2/4 := by nlinarith [sq_nonneg (ta+tb-2*t)]
  have e1 := mul_le_mul_of_nonneg_left ha u1
  have e2 := mul_le_mul_of_nonneg_left hb u2
  have e4 := mul_nonneg hμ hg
  have e5 : 0 ≤ d + ((t-ta)*(tb-t))*(a+b*t + b*(ta+tb)) := by
    have q := mul_le_mul_of_nonneg_left hm pr
    rcases le_total 0 k with h | h
    · linarith [mul_nonneg pr h]
    · have := mul_le_mul_of_nonneg_right pq (neg_nonneg.2 h)
      nlinarith
  have tot : 0 ≤ (tb-ta)*(c0 + c1*t + (S^2-t^2)*(a+b*t)) := by
    rw [key]
    have z : 0 ≤ (tb-ta)*(d + ((t-ta)*(tb-t))*(a+b*t + b*(ta+tb)) + μ*(g0+g1*t)) := mul_nonneg w.le (by linarith)
    nlinarith
  exact nonneg_of_mul_nonneg_right tot w

/-- the two bounds on the mixed term are used one at a time: the slack is `base + (S²-t²)·min(m₀, m₁)`. -/
theorem both {x q m0 m1 : ℝ} (h0 : 0 ≤ x + q*m0) (h1 : 0 ≤ x + q*m1) : 0 ≤ x + q*min m0 m1 := by
  rcases min_choice m0 m1 with h | h <;> rw [h] <;> assumption

end FinsterSlab
#print axioms FinsterSlab.slab
#print axioms FinsterSlab.both
