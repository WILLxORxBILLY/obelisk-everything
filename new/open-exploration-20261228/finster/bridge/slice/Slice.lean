import Mathlib

namespace Slice

theorem signedDefect (a b x y p u : ℝ) :
    (a+b)*(p*y+u*x)-(x+y)*(p*b+u*a) = (p-u)*(a*y-b*x) := by ring

theorem phaseBound (a b x y : ℝ) (ha : |x| ≤ a) (hb : |y| ≤ b) :
    |a*y-b*x| ≤ a*b-x*y := by
  obtain ⟨a₁,a₂⟩ := abs_le.mp ha
  obtain ⟨b₁,b₂⟩ := abs_le.mp hb
  rw [abs_le]
  constructor
  · nlinarith [mul_nonneg (show 0 ≤ a-x by linarith) (show 0 ≤ b+y by linarith)]
  · nlinarith [mul_nonneg (show 0 ≤ a+x by linarith) (show 0 ≤ b-y by linarith)]

theorem missingTerm (A B p q : ℝ) :
    (A+p)*(-B+q) - (A+p)*(-B-q) - (A-p)*(-B+q) + (A-p)*(-B-q) = 4*p*q := by ring

theorem price (h u v : ℝ) (hh : h ≤ 1) (hu : 0 ≤ u) :
    (13-h+u)^2+(7-u)^2-36+480*v ≥ (13-h)^2+13+10*u+480*v := by
  nlinarith [mul_nonneg hu (show 0 ≤ 1-h by linarith), sq_nonneg u]

theorem corner :
    let val := fun p : ℚ =>
      (1-3*(21/40))*(p+1/625/p)+9/4*((p+1/625/p)^2-4/625)
    val (1/25) > max (val (361/10000)) (val (441/10000)) + 1/20000 := by
  norm_num [max_def]

theorem dichotomy (a b c d : ℝ) (h : a^2+b^2+c^2+d^2 = 1)
    (hp : 2*a*b ≤ c^2+d^2) : (a+b)^2 ≤ 1 := by nlinarith

theorem joint (u v : ℝ) (h : u+v ≤ 3/2) :
    ((120*u-45)+(120*v-45))/2 ≤ 45 := by linarith

#print axioms signedDefect
#print axioms phaseBound
#print axioms missingTerm
#print axioms price
#print axioms corner
#print axioms dichotomy
#print axioms joint

end Slice
