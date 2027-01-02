import Mathlib
namespace Boost

theorem split (P A G X N : ℝ)
    (h : 4*P = X + 8*(27/100)*(1-(7/54)*(1+A)+N) - 4*(27/100)^2*G) :
    4*P + (7/50)*A^2 = 47/50 + (7/50)*(A-1)^2 +
      4*(27/100)^2*(5*(1-2*(7/54))^2-G) + X + 8*(27/100)*N := by
  rw [h]
  ring

theorem square (a R h : ℝ) (hr : 0 < R) :
    4*R*a^2 = 4*R*(a-(27/100)*h/R)^2 + 8*(27/100)*a*h -
      4*(27/100)^2*h^2/R := by
  field_simp
  ring

theorem denom (D L p : ℝ) (hd : D = 1+L) :
    (D+p)^2-4*p = 4*L + (p-(1-L))^2 := by rw [hd]; ring

theorem increment (D L p : ℝ) (hd : D = 1+L) :
    2*L*(D+p)*D-2*L*((D+p)^2-4*p) = 2*L*p*(D+2*(1-L)-p) := by
  rw [hd]
  ring

theorem word (L C : ℝ) (h : L = 1-C) (hl : 0 < L) (_hd : 0 < 1+L) :
    10*L/(1+L)-5 + C*(1+L+2*C)/(1+L) + 14*(7/54)^2*C/L =
    C*((-3+C)/(1+L)+14*(7/54)^2/L) := by
  field_simp
  rw [h]
  ring

theorem sixth (a b : ℝ) :
    ((a+b)^6+(a-b)^6)/2 = (a^2+b^2)^3 + 12*a^2*b^2*(a^2+b^2) := by ring

theorem sixth_max : (5^6+5*3^6+10 : ℝ)/(16*5^3) = 241/25 := by norm_num

#print axioms split
#print axioms square
#print axioms denom
#print axioms increment
#print axioms word
#print axioms sixth
#print axioms sixth_max

theorem variance (a s t d : ℝ) :
    (2*a+(s-t)/2)^2 + 2*(a+1)^2*s + 2*(a-1)^2*t - 4*(1+d) =
    4*(a^2-1-d) + 2*((a+1)^2+a)*s + 2*((a-1)^2-a)*t + ((s-t)/2)^2 := by ring

theorem negpair (z : ℝ) (h : 0 < z) :
    0 < z^2-(z+1)+(z+2)/z := by
  field_simp
  by_cases w : z ≤ 1
  · nlinarith [show 0 ≤ z^3 by positivity, mul_nonneg h.le (sub_nonneg.mpr w)]
  · nlinarith [mul_nonneg (sq_nonneg z) (sub_nonneg.mpr (not_le.mp w).le)]

#print axioms variance
#print axioms negpair

end Boost
