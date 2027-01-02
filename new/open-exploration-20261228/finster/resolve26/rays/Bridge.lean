import Mathlib
namespace ChargedComparison

theorem tilted (h D e m s : ℝ)
    (hm : h ≤ m) (hg : h*(m-h) ≤ e) (hd : 6*e ≤ 5*h^2)
    (hn : 0 < h) (hs : 2*h*m-D-e ≤ s) :
    h^2-(43/50)*D-(6/5)*e ≤ (43/50)*s-(18/25)*m^2 := by
  have he : 0 ≤ e := le_trans (mul_nonneg hn.le (sub_nonneg.mpr hm)) hg
  have hu : 6*(m-h) ≤ 5*h := by
    apply le_of_mul_le_mul_left _ hn
    nlinarith
  nlinarith [mul_nonneg (sub_nonneg.mpr hm) (sub_nonneg.mpr hu)]

theorem comparison (x y o h k : ℝ) :
    (x*y+o)^2 - (h-x^2)*(k-y^2) =
    k*x^2+h*y^2+2*o*x*y-h*k+o^2 := by ring

theorem pulse (a b : ℝ) :
    (21/2-3*a-b/2)-134/15=(47-90*a-15*b)/30 := by ring

theorem threshold (c : ℝ) :
    7/50*(3/2:ℝ)^2+10*c-47/50 = 10*(c-1/16) := by ring

theorem curve (s : ℝ) :
    5/8*(1+s)+(1/9:ℝ)*(3/2)^2-(4/5+1/9)=(225*s-13)/360 := by ring

end ChargedComparison
