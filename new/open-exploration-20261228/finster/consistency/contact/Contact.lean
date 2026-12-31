import Mathlib
namespace Contact
theorem shadow (r l y q : ℝ) (hr : 0 < r) (h : (r+1)*y ≤ l)
    (ht : ∀ a : ℝ, 0 ≤ a → (l+a)^2 ≤ (r+1)*(q+2*a*y+a^2)) :
    y^2+(l-y)^2/r ≤ q := by
  have g := ht ((l-(r+1)*y)/r) (div_nonneg (by linarith) hr.le)
  have hr0 := hr.ne'
  field_simp at g
  rw [add_div' _ _ _ hr0, div_le_iff₀ hr]
  apply le_of_mul_le_mul_left _ (show 0 < r*(r+1) by positivity)
  nlinarith only [g]
theorem balance (r l y z : ℝ) (hr : r ≠ 0) :
    r*(y^2+(l-y)^2/r+2*z*y) =
    (r+1)*y^2-2*(l-r*z)*y+l^2 := by field_simp; ring
theorem clipped (r l y z : ℝ) (hr : 0 ≤ r) (hy : 0 ≤ y) (h : l ≤ r*z) :
    l^2 ≤ (r+1)*y^2-2*(l-r*z)*y+l^2 := by
  nlinarith [mul_nonneg (show 0 ≤ r*z-l by linarith) hy, mul_nonneg hr (sq_nonneg y)]
theorem balanceGap (k w y : ℝ) :
    k*(k*y^2-2*w*y)+(w^2)=(k*y-w)^2 := by ring
theorem tail (x m z : ℝ) (h : m ≤ x+z) (hx : 0 ≤ x) : max 0 (m-z) ≤ x :=
  max_le hx (by linarith)
theorem compress (a b p q s : ℝ) :
    a*(p+q)^2+2*(p+q)*(b+s) =
    a*p^2+2*a*p*q+a*q^2+2*(p*b+p*s+q*b+q*s) := by ring
#print axioms shadow
#print axioms balance
#print axioms clipped
#print axioms balanceGap
#print axioms tail
#print axioms compress
end Contact
