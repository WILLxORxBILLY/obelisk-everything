import Mathlib
namespace Star231
theorem angular (f g t d s l₀ l₁ θ ψ : ℝ)
    (hf : f ≥ 0) (hs : f ≥ s)
    (ha : g ≥ -(d*f)) (hb : g ≥ -t)
    (hl : l₁ ≥ θ) (ht : θ ≥ 0) (hp : ψ ≥ 0)
    (h : l₀ ≥ ψ + θ*d) :
    l₀*f+l₁*g ≥ ψ*s-(l₁-θ)*t := by
  nlinarith [mul_nonneg (sub_nonneg.mpr h) hf,
    mul_le_mul_of_nonneg_left ha ht, mul_le_mul_of_nonneg_left hb (sub_nonneg.mpr hl),
    mul_le_mul_of_nonneg_left hs hp]
theorem lower (h R u : ℝ) (hh : 0 ≤ h) (hR : 1 ≤ R)
    (hu : u^2 ≤ (R^2-1)*h*(1-h)) :
    (1-R)/2 ≤ h-u := by
  have H : 0 ≤ (h+(R-1)/2)^2 - u^2 := by
    nlinarith [sq_nonneg (R*h-(R-1)/2)]
  nlinarith
theorem split (a x z : ℝ) (h : 1 < a) (hz : z^2=x) :
    (1+z)^2 ≤ a + a*x/(a-1) := by
  have h0 : 0 < a-1 := by linarith
  rw [← sub_le_iff_le_add']
  apply (le_div_iff₀ h0).mpr
  rw [←hz]
  nlinarith [sq_nonneg (a-1-z)]
theorem coupon (c e T B u b d f y F : ℝ)
    (hB : 0 ≤ B) (h1 : b ≥ 0) (h2 : d ≥ 0) (h3 : f ≥ 0)
    (hs : b+d+f ≤ 1) (h4 : d*c+f ≥ y)
    (h : 0 ≤ F) (U : c*(u+B-T/2) ≤ F) (E : u+B-86*T/100 ≤ F) (S : e*u ≤ F) :
    y*B + (b*e+d*c+f)*u - (d*c/2+86*f/100)*T ≤ F := by
  nlinarith [mul_le_mul_of_nonneg_left U h2,mul_le_mul_of_nonneg_left E h3,
    mul_le_mul_of_nonneg_left S h1,mul_le_mul_of_nonneg_right hs h,
    mul_le_mul_of_nonneg_right h4 hB]
end Star231
#print axioms Star231.angular
#print axioms Star231.lower
#print axioms Star231.split
#print axioms Star231.coupon
