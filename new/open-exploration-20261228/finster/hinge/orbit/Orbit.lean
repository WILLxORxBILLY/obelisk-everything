import Mathlib
namespace Contact

theorem block (m n h k d : ℝ) (a : d ≤ m*n) :
    ((m-n)/2)^2 + (43/100)*(h^2+k^2) ≤
      86/100*((m^2+n^2+h^2+k^2)/2)-72/100*((m+n)/2)^2-14/100*d := by
  nlinarith

theorem negative (s : ℝ) (hs : 0 < s) :
    2+50/43+2/25 < 1+43/100*s^2+2/s := by
  have h : 3-9*s/8 ≤ 2/s := by
    rw [le_div_iff₀ hs]
    nlinarith [sq_nonneg (3*s-4)]
  nlinarith [sq_nonneg (172*s-225)]

theorem reserve (a b : ℝ) :
    -(50/43)*b^2 ≤ (86/100)*a^2-2*a*b := by
  nlinarith [sq_nonneg (43*a-50*b)]

theorem determinant (u v p q g : ℝ)
    (hv : 0 < v) (hu : 0 < u) (h : 0 ≤ 2*u^2*v^2-v^2*p^2-u^2*q^2-2*u*v*g) :
    2*(u*v-g) ≥ v/u*p^2+u/v*q^2 := by
  field_simp
  linarith

theorem octet (a b c : ℝ)
    (h : (a-1)*(b-1)*(c-1) - (a-1) - (b-1) - (c-1) - 2 = 0)
    (z : c = 0) : a*b=0 := by
  subst c
  nlinarith

theorem alternative (a : ℝ) (h : 5/2*a^2 - (1+a/2)^2/(3/2) = 1)
    (ha : 0 ≤ a) : a = 1 := by
  have h1 : (a-1)*(7*a+5)=0 := by nlinarith
  rcases mul_eq_zero.mp h1 with h2|h2 <;> linarith
end Contact
#print axioms Contact.block
#print axioms Contact.negative
#print axioms Contact.reserve
#print axioms Contact.determinant
#print axioms Contact.octet
#print axioms Contact.alternative
