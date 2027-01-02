import Mathlib

namespace Leak

noncomputable def quartic (x : ℝ) := 3*(x+1)^2*(x+5)*(x+21)/1024

theorem lower (x : ℝ) (h : -5 ≤ x) : (max x 0)^2 ≤ quartic x := by
  rcases le_total x 0 with h1|h1
  · rw [max_eq_right h1]
    simp only [ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow]
    unfold quartic
    have h2 : 0 ≤ x+5 := by linarith
    have h3 : 0 ≤ x+21 := by linarith
    positivity
  · rw [max_eq_left h1]
    have eq : quartic x - x^2 = (x-3)^2*(3*x^2+102*x+35)/1024 := by
      unfold quartic
      ring
    apply sub_nonneg.mp
    rw [eq]
    positivity

theorem angular (d b : ℝ) (hd : 0 ≤ d) :
    519/280 * (9/80*d + 8.4*b) ≤ 2027/9375*d + 1557/100*b := by
  linarith

theorem opposite (d1 d b : ℝ) (hd : d1 ≤ d) (hb : 0 ≤ b) :
    (461/1250 + 0.08)*d1 ≤ 461/1250*d+11516/625*b+
    (2/100)*(4*(2*d1-d)-16*b) := by
  linarith

theorem ratio (a b u v : ℝ) (h : a^2 ≤ u) (k : b^2 ≤ v) :
    (a+b)^2 ≤ (1+(1:ℝ)/1000000)*u+(1+1000000)*v := by
  nlinarith [sq_nonneg (a-1000000*b)]

theorem low (x : ℝ) : 20*(461/1250)*x/9 = 922/1125*x := by ring
theorem high (x : ℝ) : 20*(2027/9375)*x/12.25 = 32432/91875*x := by ring

end Leak
#print axioms Leak.lower
#print axioms Leak.angular
#print axioms Leak.opposite
#print axioms Leak.ratio
#print axioms Leak.low
#print axioms Leak.high
