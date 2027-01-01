import Mathlib
namespace Cone
theorem center (a b u r : ℝ) (hr : r ≠ 0) :
    -a*b-2*a*u+r*u^2 = -(a*b+a^2/r)+r*(u-a/r)^2 := by
  field_simp
  ring
theorem gain (a b r k : ℝ) (hr : 0 < r) (hk : r ≤ k) :
    a*b+a^2/k ≤ a*b+a^2/r :=
  add_le_add (le_refl _) (div_le_div_of_nonneg_left (sq_nonneg _) hr hk)
theorem support (x y u v : ℝ) :
    (x*u+y*v)^2 ≤ (x^2+y^2)*(u^2+v^2) := by
  nlinarith [sq_nonneg (x*v-y*u)]
theorem cancel (p s β r : ℝ) (hs : 0 < s)
    (hh : p^2 > s*(β+(p^2/s-r))) : r > β := by
  have h : s*(p^2/s)=p^2 := by field_simp
  apply lt_of_mul_lt_mul_left _ hs.le
  linarith
#print axioms center
#print axioms gain
#print axioms support
#print axioms cancel
end Cone
