import Mathlib
namespace JointBudget
theorem ratio (b d s : ℝ) (h : d+s+1 ≤ b) (hd : 0 ≤ d) (hs : 0 ≤ s) :
    b/(b-d) ≤ 1+d/(s+1) := by
  have ha : 0 < b-d := by linarith
  rw [show 1+d/(s+1)=(s+1+d)/(s+1) by field_simp]
  rw [div_le_div_iff₀ ha (by linarith)]
  nlinarith [mul_le_mul_of_nonneg_right h hd]

theorem endpoint (p q r u : ℝ) :
    (p+u-r)^2 + (p+u)*(q-(p+u)) =
    (p-r)^2+p*(q-p)+u*(q-2*r) := by ring

theorem mean_step (a b l : ℝ) (h : l*a+(1-l)*b=0) (x : ℝ) :
    l*(x+a)^2+(1-l)*(x+b)^2 = x^2+l*a^2+(1-l)*b^2 := by
  linear_combination 2*x*h

theorem marked (t a m l : ℝ) (h : m+l=16) :
    (1-l*t)*a*(1-16*t) = a*(1-l*t)*((1-l*t)-m*t) := by
  rw [show m=16-l by linarith]
  ring

theorem one (t a : ℝ) :
    a*(1-15*t)*(1-16*t)=a*(1-15*t)*(1-(15+1)*t) := by ring

theorem obstruction (n e : ℝ) (hn : 0 < n) (h : n*e ≤ 4)
    (x : ℝ) (hx : x < 68/100*e) : x < 68/25/n := by
  rw [lt_div_iff₀ hn]
  nlinarith [mul_lt_mul_of_pos_right hx hn]
#print axioms ratio
#print axioms endpoint
#print axioms mean_step
#print axioms marked
#print axioms one
#print axioms obstruction
end JointBudget
