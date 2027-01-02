import Mathlib
/-! Large multipliers.  With the best `x` the penalty at pair products `p`, `u = Z/p` is `P₂S²/4 + (P₂ + P₃S/2) s + P₃²(s² - 4Z)/(4P₂)`, `s = p + u`.
It is convex in `s`, so it is largest at one of the two ends of the range of `s`. -/
namespace FinsterBig

/-- the best `x`, for any sign of `P₃`, any size of `P₃` -/
theorem best_x {P2 P3 S p u x : ℝ} (h2 : 0 < P2) :
    P2*(p+u+S^2/4-x^2) + P3*((p+u)*(S/2) - x*(p-u)) ≤ P2*S^2/4 + (P2+P3*(S/2))*(p+u) + P3^2*((p+u)^2 - 4*(p*u))/(4*P2) := by
  have k : P3^2*((p+u)^2 - 4*(p*u))/(4*P2) = (P3*(p-u))^2/(4*P2) := by ring
  have h : 0 ≤ (2*P2*x + P3*(p-u))^2/(4*P2) := by positivity
  have e : (2*P2*x + P3*(p-u))^2/(4*P2) = P2*x^2 + P3*x*(p-u) + (P3*(p-u))^2/(4*P2) := by field_simp; ring
  rw [k]; nlinarith

/-- convex in `s`: the ends decide -/
theorem ends {c k z s lo hi : ℝ} (hk : 0 ≤ k) (h1 : lo ≤ s) (h2 : s ≤ hi) :
    c*s + k*(s^2 - z) ≤ max (c*lo + k*(lo^2 - z)) (c*hi + k*(hi^2 - z)) := by
  rcases le_total 0 (c + k*(s+hi)) with h | h
  · refine le_trans ?_ (le_max_right _ _)
    nlinarith [mul_nonneg (sub_nonneg.2 h2) h]
  · refine le_trans ?_ (le_max_left _ _)
    have : c + k*(s+lo) ≤ 0 := by nlinarith [mul_nonneg hk (sub_nonneg.2 (h1.trans h2))]
    nlinarith [mul_nonneg (sub_nonneg.2 h1) (neg_nonneg.2 this)]

/-- the range of `s = p + u` when `pu = Z = T₁T₂` and both lie in `[T₂, T₁]` -/
theorem range {p u T1 T2 : ℝ} (h : p*u = T1*T2) (hp : 0 ≤ p) (hu : 0 ≤ u) (ht : 0 ≤ T2) (p1 : p ≤ T1) (u1 : u ≤ T1) :
    4*(p*u) ≤ (p+u)^2 ∧ p+u ≤ T1+T2 := by
  refine ⟨by nlinarith [sq_nonneg (p-u)], ?_⟩
  rcases eq_or_lt_of_le (hp.trans p1) with h0 | h0
  · have : p = 0 := le_antisymm (h0 ▸ p1) hp
    have : u = 0 := le_antisymm (h0 ▸ u1) hu
    by_contra c; push_neg at c
    nlinarith
  · have := mul_nonneg (sub_nonneg.2 p1) (sub_nonneg.2 u1)
    have : T1*(p+u) ≤ T1*(T1+T2) := by nlinarith
    exact le_of_mul_le_mul_left this h0
end FinsterBig
#print axioms FinsterBig.best_x
#print axioms FinsterBig.ends
#print axioms FinsterBig.range
