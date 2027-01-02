import Mathlib
namespace Profiles

theorem transfer (p g h k j A a b : ℝ)
    (hp : 0 ≤ p) (hg : g ≤ h) (hb : 2/5 ≤ b) (hc : p*h ≤ 1/5)
    (hk : j-(h^2-g^2)/2 ≤ k) (hw : p*(a+b*h) ≤ p^2*j + A) :
    p*(a+b*g) + p*(h-g)/5 ≤ p^2*k + A := by
  have he : 1/5 ≤ b - p*(g+h)/2 := by nlinarith
  linarith [mul_le_mul_of_nonneg_left he (mul_nonneg hp (sub_nonneg.mpr hg)),
    mul_le_mul_of_nonneg_left hk (sq_nonneg p)]

theorem block (u v a b : ℝ) :
    2*((u+v)/2)^2 - (u^2+v^2-(a+b)/2)
      = (a+b)/2 - (u-v)^2/2 := by ring

theorem combine (G k n t : ℝ) (h : 0 ≤ G) (hh : G ≤ 1)
    (h1 : 11/10 + 2/5*G + t ≤ k+2/25*n)
    (h2 : 8/5 + 4/5*G + t ≤ k+4/25*n) :
    3/10 + 2/25*(1+G)*(10-n) + G*(1-G)/10+t ≤ k-G^2/2 := by
  linarith [mul_le_mul_of_nonneg_left h1 (sub_nonneg.mpr hh),
    mul_le_mul_of_nonneg_left h2 h]

theorem endpoint (s d : ℝ) (ha : 3/2*s+d/2 ≥ 17/10)
    (hb : s-d/2 ≥ 3/10) : s ≥ 4/5 ∧ (s=4/5 → d=1) := by
  constructor
  · linarith
  · intro hs; linarith

theorem mix (s d b : ℝ) (hs : 4/5 ≤ s) (ht : 17/10 ≤ 3/2*s+d/2)
    (hb : 0 ≤ b) (hu : b ≤ 1/3) : 4/5+b ≤ s+b*d := by
  linarith [mul_le_mul_of_nonneg_left hs (show 0 ≤ 1-3*b by linarith),
    mul_le_mul_of_nonneg_left ht hb]

end Profiles
#print axioms Profiles.transfer
#print axioms Profiles.block
#print axioms Profiles.combine
#print axioms Profiles.endpoint
#print axioms Profiles.mix
