import Mathlib

/- Scalar controls for the two quantitative transfers in Report 39. -/
namespace Split

-- Expand the true rooted projection with a non-Gram cosine in the scalar rows.
theorem projected_square (t r p a : ℝ) :
 (t+r)^2 + p*t =
 -2*a*(t+p/2) - a^2 - p^2/4 - (2*a+p)*r + (t+r+p/2+a)^2 := by
 ring

-- A variance, rather than first moment, loss suffices for the row mean.
theorem mean_square (h e : ℝ) :
 9/50*(h-e)^2 ≤ 9/50*(21/20*h^2 + 21*e^2) := by
 nlinarith [sq_nonneg (h+20*e)]

-- Difference of the upper cubic from the chord joining its endpoints.
theorem upper_chord (v k t a h z l m : ℝ) :
 let V := fun x : ℝ => v + k*(x-l) + (t+a-h-3*l*z)*(x-l)^2 - z*(x-l)^3
 (1-l)*V m = (1-m)*V l + (m-l)*V 1
   + (1-l)*(1-m)*(m-l)*(h+z*(1+m+l)-t-a) := by
 dsimp
 ring

theorem bootstrap (r : ℝ) :
 (4002:ℝ)/100000 + 1/1000 + 1668/1000*r - 1300*r^2 < 42/1000 := by
 nlinarith [sq_nonneg (2600*r-1668/1000)]

theorem charge (b e : ℝ) :
 107/100*b*e + (175/1000+756/1000)*e^2 + (1/100000)*(b+e)^2 ≤
 7/5000*b^2 + (4/25)*1300*e^2 := by
 nlinarith [sq_nonneg (278*b-107002*e), sq_nonneg e]

theorem no_damping (b : ℝ) :
 b^2/1000 ≤ (7/5000:ℝ)*b^2 := by nlinarith [sq_nonneg b]

theorem split_absorption (h d t : ℝ) (hh : 2 ≤ h) (hd : 0 ≤ d) (ht : 0 ≤ t) :
 -25*t^2 ≤ h^2*(d^2-(max 0 (d-12*t))^2)-10*h*t*d := by
 rcases le_total (d-12*t) 0 with h'|h'
 · rw [max_eq_left h']
   nlinarith [sq_nonneg (h*d-5*t)]
 · rw [max_eq_right h']
   have h₁ : 0 ≤ h*t := mul_nonneg (by linarith) ht
   have h₂ : 0 ≤ 12*h-10 := by linarith
   have h₃ : 0 ≤ h*t*h*(d-12*t) := mul_nonneg (mul_nonneg h₁ (by linarith)) h'
   have h₄ : 0 ≤ h*t*d*(12*h-10) := mul_nonneg (mul_nonneg h₁ hd) h₂
   nlinarith [sq_nonneg t]

theorem shifted_square (x y e : ℝ) (hx : 0 ≤ x) (hy : x-e ≤ y) :
 x^2 - 2*x*e ≤ y^2 := by
 nlinarith [mul_le_mul_of_nonneg_left hy hx, sq_nonneg (x-y)]

theorem cost_identity (x y b : ℝ) :
 86/100*(x^2+y^2-b) - 72/100*((x+y)/2)^2 =
 (x^2+y^2-b)/2 - 36/100*b + 18/100*(x-y)^2 := by ring

theorem pair_charge (x y : ℝ) :
 (40+(5/2)^2*1300*12^2)*(x+y)^2 ≤ (4700000/2)*(x^2+y^2) := by
 nlinarith [sq_nonneg (x-y), sq_nonneg x, sq_nonneg y]

#print axioms projected_square
#print axioms mean_square
#print axioms upper_chord
#print axioms bootstrap
#print axioms charge
#print axioms no_damping
#print axioms split_absorption
#print axioms shifted_square
#print axioms cost_identity
#print axioms pair_charge

theorem damped_discrepancy (r d v : ℝ) :
 d^2 - v^2 = (1-r^2)*d^2 + (r*d-v)*(r*d+v) := by ring

theorem near_incidence (p w b : ℝ) (hb : b ≤ w) :
 -100*p^2 + (max 0 (10*p-w))^2 ≤ b^2 - 20*p*b := by
 rcases le_total (10*p-w) 0 with h|h
 · rw [max_eq_left h]
   nlinarith [sq_nonneg (10*p-b)]
 · rw [max_eq_right h]
   nlinarith [mul_nonneg (show 0 ≤ w-b by linarith)
     (show 0 ≤ 20*p-w-b by linarith)]

theorem remainder (x y : ℝ) :
 (15/8+36/100*(37/4))*(x^2+y^2)+3*(667/100)*x*y ≤
 (31/2)*(x^2+y^2) := by
 nlinarith [sq_nonneg x, sq_nonneg y, sq_nonneg (x-y)]

#print axioms damped_discrepancy
#print axioms near_incidence
#print axioms remainder
end Split
