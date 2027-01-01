import Mathlib
namespace Birth

theorem weight (d q v b : ℝ) (h : 2+b ≠ 0) :
    2*(q+d/2)^2 + b*(d+q+v)^2 =
    (2+b)*(q+d/2 + b/(2+b)*(d/2+v))^2 + 2*b/(2+b)*(d/2+v)^2 := by
  field_simp
  ring

theorem hinge (u v h : ℝ) (hu : 0 ≤ u) (hl : 0 ≤ h) (hv : h ≤ 1) (hs : u ≥ v) :
    u ≥ h*v := by
  nlinarith

theorem square (p t : ℝ) (hp : 0 ≤ p) :
    -(9/250:ℝ)*(max t 0)^2 ≤ 40*p^2 - 12/5*p*t := by
  rcases le_total t 0 with h|h
  · rw [max_eq_right h]
    nlinarith [mul_nonpos_of_nonneg_of_nonpos hp h]
  · rw [max_eq_left h]
    nlinarith [sq_nonneg (p-3/100*t)]

theorem polar (coll h m g v A t q : ℝ)
    (hs : -(9/250:ℝ)*v ≤ 40*coll - 12/5*(m+t))
    (hb : 9*v ≤ 250*A*h + 40*g + q*t^2)
    (ht : q*t = 300) :
    6*t/5 ≤ 40*coll + A*h - 12/5*m + 4/25*g := by
  have hh : q*t^2=300*t := by rw [sq,←mul_assoc,ht]
  linarith

theorem bernstein (l m r x : ℝ) (hx : 0 ≤ x) (hy : x ≤ 1)
  (hl : 0 ≤ l) (hc : 0 ≤ 4*m-l-r) (hr : 0 ≤ r) :
    0 ≤ (1-x)^2*l + x*(1-x)*(4*m-l-r) + x^2*r := by
  have h : 0 ≤ 1-x := by linarith
  positivity

theorem opposite (z hp hn p : ℝ) (hz : -1 ≤ z) (hs : z ≤ 0)
    (h : hn+p+max 0 hp ≤ 0) :
    (1+z)*hp+(1-z)*(hn+p) ≤ 0 := by
  have e : 0 ≤ 1+z := by linarith
  have b : 0 ≤ 1-z := by linarith
  have i := mul_le_mul_of_nonneg_left (le_max_right 0 hp) e
  have j := mul_le_mul_of_nonneg_right (show 1+z ≤ 1-z by linarith) (le_max_left 0 hp)
  have k := mul_nonpos_of_nonneg_of_nonpos b h
  linarith

theorem inactive (s : ℝ) (hs : s ≤ -75/67) :
    115/134 ≤ -(6/5)*(325/804+s) := by linarith

theorem price (x : ℝ) : 5/288*(9/5)*(x^2/4)*(9/10) = 9/1280*x^2 := by ring

#print axioms weight
#print axioms hinge
#print axioms square
#print axioms polar
#print axioms bernstein
#print axioms opposite
#print axioms inactive
#print axioms price
end Birth
