import Mathlib
namespace JointFrame

noncomputable def h (t : ℝ) := 3/10 - t + 3/2*t^2
noncomputable def f (t : ℝ) := 3/2*t*(1-t)^2

theorem triangle (p q l : ℝ) (s : p+q+l=1) :
    p^2+q^2+l^2-1/5 = h l + (p-q)^2/2 ∧
    6*p*q*l = f l - 3/2*l*(p-q)^2 := by
  have hp : p = 1-q-l := by linarith
  rw [hp]
  unfold h f
  constructor <;> ring

theorem tangent (t q : ℝ) :
    2*q*h t+(1-3*q)*t^2 - (2*q*h q + (1-3*q)*q^2) = (t-q)^2 := by
  unfold h
  ring

theorem detect (t q : ℝ) :
    30*q^2*(1-q^2)*h t + 3*(1-q)*(1-3*q)*(5*q^2+3)*t^2 -
    4*q*(3-5*q)*f t =
    3*(q-t)^2*(3-3*q^2-2*q*(3-5*q)*t) := by
  unfold h f
  ring

theorem strict (q t : ℝ) (hq : 0 ≤ q) (hl : q ≤ 1/3) (ht : t ≤ 1) :
    0 < 3-3*q^2-2*q*(3-5*q)*t := by
  have h : 0 ≤ 2*q*(3-5*q)*(1-t) := by
    have : 0 ≤ 3-5*q := by linarith
    have : 0 ≤ 1-t := by linarith
    positivity
  nlinarith [sq_nonneg q]

theorem leaf (u : ℝ) :
    u^2+(1-u)^2/4-1/5=5/4*(u-1/5)^2 := by ring

theorem sweep (t : ℝ) (l : 28/100 ≤ t) (r : t ≤ 35/100) :
    0 < 6/10-t-5*t^3 := by
  have a : 0 ≤ (35/100-t)*(t^2+35/100*t+(35/100)^2) := by
    have : 0 ≤ 35/100-t := by linarith
    have : 0 ≤ t := by linarith
    positivity
  nlinarith

theorem clock (k : ℝ) (h : 0 < k) :
    6/k * (1/3 - 1/5) = 4/(5*k) := by
  field_simp
  ring

theorem energy (z r d b : ℝ) :
    b+8*((z+r)/2)+(5-2*b)*d - (4/5+b) =
    4*(z+d-1/5) + 4*r + (1-2*b)*d := by ring

theorem quartic (x z : ℝ) :
    x^3-z^3-3*z^2*(x-z)=(x+2*z)*(x-z)^2 := by ring

theorem touch (z : ℝ) :
    (1-z)*(1-2*z)*(1-3*z) - (192/1000-232/100*(z-1/5)) =
      (z-1/5)^2*(43/5-6*z) := by ring

theorem near (m a d : ℝ) (ha : 0 ≤ a) (hd : 0 ≤ d)
    (h : 192*m ≤ 4640*a + 5680*d) :
    m ≤ 42*(8*a+18/25*d) ∧
    30/4*(a+m/5) ≤ 64*(8*a+18/25*d) := by
  constructor <;> linarith
#print axioms triangle
#print axioms tangent
#print axioms detect
#print axioms strict
#print axioms leaf
#print axioms sweep
#print axioms clock
#print axioms energy
#print axioms quartic
#print axioms touch
#print axioms near
end JointFrame
