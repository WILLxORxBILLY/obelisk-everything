import Mathlib
namespace TwentyRows
theorem proper (a b : ℝ) (ha : 3 ≤ a) (hb : 14/25 ≤ b) (hu : b ≤ 57/100) :
    0 < (47/50-b)/(4*a) ∧ (47/50-b)/(4*a) < 1/20 := by
  have h : 0 < 4*a := by linarith
  constructor
  · exact div_pos (by linarith) h
  · apply (div_lt_iff₀ h).mpr
    linarith

theorem off (a : ℝ) (ha : 3 ≤ a) (x : ℝ) (h : -1 ≤ x) (k : x ≤ 1/3) :
    (1+a*x)^2 ≤ (a-1)^2 := by
  have m : 0 ≤ a := by linarith
  nlinarith [mul_nonneg (show 0 ≤ (a-1)-(1+a*x) by nlinarith)
    (show 0 ≤ (a-1)+(1+a*x) by nlinarith)]

theorem union_bound (u d : ℝ) (h : 0 ≤ u) (hd : 0 ≤ d)
    (h2 : d^2 ≤ 72*u^2/500^2) :
    (1-u^2)/50 + d ≤ 59/2500 := by
  by_cases hu : u = 0
  · subst u
    nlinarith
  have he : d ≤ u^2/50+9/2500 := by
    nlinarith [sq_nonneg (u^2/50-9/2500)]
  linarith

theorem price (a b : ℝ) (ha : 0 ≤ a) (hb : 0 < b) (ht : a+b=1) :
    47/50 < 47/50*a^2 + 2*(9409/10000)*a*b + 103/100*b^2 := by
  nlinarith [mul_nonneg ha hb.le, sq_pos_of_pos hb, congrArg (fun x : ℝ => x^2) ht]
end TwentyRows

#print axioms TwentyRows.proper
#print axioms TwentyRows.off
#print axioms TwentyRows.union_bound
#print axioms TwentyRows.price
