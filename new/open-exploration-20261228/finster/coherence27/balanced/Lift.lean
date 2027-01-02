import Mathlib

namespace SixFrames

theorem centered (a b c d : ℝ) :
  a^2+b^2+c^2+d^2 - (2/3)*(a*b+a*c+a*d+b*c+b*d+c*d) =
  ((a-b)^2+(a-c)^2+(a-d)^2+(b-c)^2+(b-d)^2+(c-d)^2)/3 := by ring

theorem plus (a b c d : ℝ) :
  a^2+b^2+c^2+d^2 + (2/3)*(a*b+a*c+a*d+b*c+b*d+c*d) =
    (2/3)*(a^2+b^2+c^2+d^2)+(a+b+c+d)^2/3 := by ring

theorem orthogonality (i j : ℝ) :
    (i+j)^2 = i^2 + j^2 + 2*i*j := by ring

theorem convex (t x y : ℝ) (h : 0 ≤ t) (ht : t ≤ 1) :
   (t*x + (1-t)*y)^2 ≤ t*x^2+(1-t)*y^2 := by
  nlinarith [mul_nonneg (mul_nonneg h (sub_nonneg.mpr ht)) (sq_nonneg (x-y))]

theorem parity (n : ℝ) : 6 ≤ (n*(n-1)+(6-n)*(5-n))/2 := by
  nlinarith [sq_nonneg (n-3)]

theorem falseControl : (47:ℚ)/50 + (2/5)*(254/75) = 1721/750 := by norm_num

theorem disjoint :
   (14:ℚ)/100 + 4 + 18/100*(3-1)^2 - (14/100+4/3) = 254/75 := by norm_num

#print axioms centered
#print axioms plus
#print axioms convex
#print axioms parity
#print axioms falseControl
end SixFrames
