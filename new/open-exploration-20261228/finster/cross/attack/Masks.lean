import Mathlib

namespace Finster46

theorem split_identity (r p q : ℝ) :
  (r^2-1+p*q)^2 - ((r-1)*p + (r+1)*q)^2 =
    ((1+r)^2-p^2) * ((1-r)^2-q^2) := by ring

theorem pair_norm (d e u v g h w z : ℝ)
    (ha : g^2=d^2-u^2) (hb : h^2=e^2-v^2)
    (hd : 0 ≤ d) (he : 0 ≤ e) (hw : d ≤ w) (hz : e ≤ z) :
    d*e + u*v + g*h ≤ 2*w*z := by
  have hc : u*v + g*h ≤ d*e := by
    have hh : (u*v+g*h)^2 + (u*h-g*v)^2 = (d*e)^2 := by
      calc
        _ = (g^2+u^2)*(h^2+v^2) := by ring
        _ = _ := by rw [ha,hb]; ring
    nlinarith [sq_nonneg (u*h-g*v),mul_nonneg hd he]
  linarith [mul_le_mul hw hz he (hd.trans hw)]

theorem three_prices (Q M H w D g : ℝ)
   (h1 : H ≤ M) (h2 : M ≤ Q) (h3 : 2*M - Q ≤ D)
   (h4 : 4*M ≤ 3*Q+g) (h5 : D+g ≤ 2*w) (h6 : 0 ≤ g) :
   0.14*H+0.86*max 0 (max ((H-w)/2) (H-2*w)) ≤ 0.86*Q - 0.72*M := by
  rcases max_choice ((H-w)/2) (H-2*w) with e | e <;> rw [e] <;>
    (rcases max_choice (0:ℝ) _ with f | f <;> rw [f] <;> linarith)

theorem odd (c u v : ℝ) :
 c*(1-c^2)*(u+v*c^2) =
  (4*u/7+4*v/21)*c +(-4*u/7+4*v/77)*((7*c^3-3*c)/4)
   -(8*v/33)*((33*c^5-30*c^3+5*c)/8) := by ring

theorem even (t s c : ℝ) :
 ((t*s+c)^2+(t*s-c)^2)*0.07 - 0.94*(t*s)^2 =
   0.14*c^2 - 0.8*(t*s)^2 := by ring

theorem decline (x : ℝ) (h : 1 ≤ x) :
  47/50 < max (0.14*(1+4*x^2/9))
   (max (0.57*(1+4*x^2/9) - 0.43*(x-1)^2) (1+4*x^2/9-1.72*(x-1)^2)) := by
  by_cases lo : x ≤ 1.4
  · apply lt_max_of_lt_right
    apply lt_max_of_lt_right
    nlinarith [mul_nonneg (sub_nonneg.mpr h) (sub_nonneg.mpr lo)]
  by_cases hi : x ≤ 3.59
  · apply lt_max_of_lt_right
    apply lt_max_of_lt_left
    nlinarith [mul_nonneg (sub_nonneg.mpr (le_of_not_ge lo)) (sub_nonneg.mpr hi)]
  apply lt_max_of_lt_left
  nlinarith

#print axioms split_identity
#print axioms pair_norm
#print axioms three_prices
#print axioms odd
#print axioms even
#print axioms decline

end Finster46
