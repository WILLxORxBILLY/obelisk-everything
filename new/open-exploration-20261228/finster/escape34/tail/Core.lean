import Mathlib
namespace Tail34
theorem gap (r t s : ℝ)
    : ((r-s)^2-(1-t)^2)*((r+s)^2-(1+t)^2)
      = ((1+r)^2-(s+t)^2)*((r-1)^2-(t-s)^2) := by ring
theorem trim (x t : ℝ) (h : 20*(1-t) ≤ x) (ht : t ≤ 1) :
    399*(1-t)^2 ≤ x^2-(1-t)^2 := by
  nlinarith [mul_nonneg (show 0 ≤ x-20*(1-t) by linarith)
                        (show 0 ≤ x+20*(1-t) by linarith)]
theorem floor (a C : ℝ) (h : 118/125*a^2 ≤ C) (hc : 7/800 ≤ C) :
    7/188800 ≤ C-47/50*a^2 := by linarith
theorem response (F K D e : ℝ) (h : F ≤ e*(K+D)) :
    F-K ≤ e*D-(1-e)*K := by linarith
theorem transport (n F K H G t : ℝ)
    (h : (n-1)*F+G ≤ t*((n-1)*K+H)) :
    (n-1)*(F-t*K) ≤ t*H-G := by linarith
theorem sqrtgain (a b x : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hx : x^2 ≤ a*b) : 0 ≤ a+2*x+b := by
  by_contra! k
  nlinarith [sq_nonneg (a-b),mul_nonneg (show 0 ≤ -(a+b+2*x) by linarith)
    (show 0 ≤ -2*x+a+b by linarith)]
end Tail34
#print axioms Tail34.gap
#print axioms Tail34.trim
#print axioms Tail34.floor
#print axioms Tail34.response
#print axioms Tail34.transport
#print axioms Tail34.sqrtgain
