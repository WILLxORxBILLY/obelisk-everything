import Mathlib
/- Scalar controls for Report 27. -/
namespace Descent
theorem odd_even (m : ℝ) (hm : m=1 ∨ m= -1 ∨ m=1/3 ∨ m= -1/3) :
    4 * max 0 m * (1+m) = 8/9 + 28/9 * (if |m| = 1 then (1:ℝ) else 0) +
      8/3*m + 4/3*(if |m| = 1 then m else 0) ∧
    m^3 = m/9 + 8/9*(if |m| = 1 then m else 0) := by
  rcases hm with rfl|rfl|rfl|rfl <;> norm_num [max_def]

def price (s : ℚ) := s/64 + (1+s)/16/8
theorem same_cov :
    ((1:ℚ) + 9/9)/10 = (1+1)/10 ∧
    (1 + 9/81:ℚ)/10 = 1/9 ∧
    price ((8+3*4*(1/3)*(1+1/3))/10) - price (8/10) = 1/80 ∧
    price (4/3) - price (6/5) = 1/320 ∧
    ((60+60+12)*120:ℚ)/10^5 = 99/625 := by norm_num [price]

theorem descent (v w : ℝ) :
    (3*(6/5+v/75)+1)/128 - (3*(6/5+w/75)+1)/128 = (v-w)/3200 := by ring

theorem scale (x y c : ℝ) (hx : x ≠ 0) (hy : y ≠ 0) :
    x^2*y^2 * ((1+3*c/(x*y))^2 - (3/x^2-1)*(3/y^2-1)) =
    3*(x^2+y^2)+6*c*x*y-9+9*c^2 := by field_simp; ring

theorem stability (x y m n : ℝ) (a : |x*y| ≤ 3) (b : |m| ≤ 1) (c : |n| ≤ 1) :
    |(x*y+3*m)^2-(x*y+3*n)^2| ≤ 36*|m-n| := by
  rw [show (x*y+3*m)^2-(x*y+3*n)^2 = (2*(x*y)+3*m+3*n)*(3*(m-n)) by ring,
      abs_mul, abs_mul 3, abs_of_pos (by norm_num : (0:ℝ)<3)]
  have h : |2*(x*y)+3*m+3*n| ≤ 12 := by
    rw [abs_le] at *
    constructor <;> linarith
  nlinarith [mul_le_mul_of_nonneg_right h (abs_nonneg (m-n))]

theorem cubic (x : ℝ) (hx : x=1 ∨ x= -1 ∨ x=1/3 ∨ x= -1/3) :
    9/16*(1-x)*(x^2-1/9) = if x= -1 then 1 else 0 := by
  rcases hx with rfl|rfl|rfl|rfl <;> norm_num

#print axioms cubic
#print axioms odd_even
#print axioms same_cov
#print axioms descent
#print axioms scale
#print axioms stability
end Descent
