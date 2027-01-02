import Mathlib
namespace Payments

theorem rowPay (s X Y Z k H D : ℝ) (hd : 0 < D)
    (hy : 0 ≤ Y - 104/5*2*k/7) (hk : 0 ≤ k)
    (hx : X ≤ s) (hz : 7*Z ≤ D*(6*s+X))
    (hc : (104/5)*D*H ≤ 7*Z*(Y-104/5*2*k/7)) :
    104/5*(H+2*X*k) ≤ (6*s+X)*Y := by
  apply le_of_mul_le_mul_left _ hd
  linarith [mul_le_mul_of_nonneg_right hz hy,
    mul_nonneg (mul_nonneg hd.le hk) (sub_nonneg.mpr hx)]

theorem diagonal (g q a h l : ℝ)
    (_hg : 0 ≤ g) (hq : 0 ≤ q) (hc : h^2 ≤ g*l)
    (hd : q*g ≤ 2) (hl : 0 ≤ l) :
    a^2 + h^2 - 2*l ≤ a^2 + (1-q)*h^2 := by
  linarith [mul_le_mul_of_nonneg_left hc hq,mul_le_mul_of_nonneg_right hd hl]

theorem margin (t : ℝ) (ht : 0 ≤ t) :
    0 < 673/1000 - 4364/1000*t + 7258/1000*t^2 + 284/100*t^3 +
        38/100*t^4 + 17/1000*t^5 := by
  nlinarith [sq_nonneg (14516*t-4364),pow_nonneg ht 3,pow_nonneg ht 4,pow_nonneg ht 5]

end Payments
#print axioms Payments.rowPay
#print axioms Payments.diagonal
#print axioms Payments.margin
