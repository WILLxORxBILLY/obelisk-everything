import Mathlib
namespace Rival

theorem meanBounds (m u : ℝ) (hu : 0 ≤ u) (h : 0 ≤ 2.55*u - 2.01*m)
    (h₁ : -6*m+2*u ≤ 2.1*(2.55*u-2.01*m)) :
    -2*u ≤ m ∧ m ≤ 1.27*u ∧
    1.55*(2.55*u - 2.01*m) + 6*m - 2*u ≤ 5.7*u := by
  constructor
  · linarith
  constructor <;> linarith

theorem harmonic (s u : ℝ) (hu : 0 ≤ u) (hb : u ≤ 1/2500^2) :
    2*u ≤ 2.18*u + 0.1*s^2 - 6.8*u*s := by
  nlinarith [sq_nonneg (s-34*u)]

theorem slope (w x g : ℝ) :
    w/4*x^2-2*g*x + 5/8 = w/4*(x-4*g/w)^2+5/8-4*g^2/w ∨ w = 0 := by
  by_cases hw : w = 0
  · exact Or.inr hw
  left
  field_simp
  ring

theorem reuse (x y : ℝ) (h : |x| ≤ 1/10000) (a : y ≤ x^2) :
    y ≤ |x|/10000 := by
  nlinarith [mul_le_mul_of_nonneg_left h (abs_nonneg x), sq_abs x]

theorem cube (k p : ℝ) (hp : p ≤ 1) (hm : -1 ≤ p)
    (hk : k ≤ 0 ∨ 2 ≤ k) :
    k^2*p-k*p^2 ≤ k^2-k := by
  rcases hk with hi | hi
  · nlinarith [mul_nonneg (mul_nonneg (neg_nonneg.mpr hi) (sub_nonneg.mpr hp))
       (show 0 ≤ 1+p-k by linarith)]
  · nlinarith [mul_nonneg (mul_nonneg (show 0 ≤ k by linarith) (sub_nonneg.mpr hp))
       (show 0 ≤ k-1-p by linarith)]

theorem smallCube (k p : ℝ) (hk : 0 ≤ k) :
    k^2*p-k*p^2 ≤ k^3/4 := by
  nlinarith [mul_nonneg hk (sq_nonneg (2*p-k))]
end Rival

#print axioms Rival.meanBounds
#print axioms Rival.harmonic
#print axioms Rival.slope
#print axioms Rival.reuse
#print axioms Rival.cube
#print axioms Rival.smallCube
