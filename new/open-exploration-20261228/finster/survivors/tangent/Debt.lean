import Mathlib
namespace Debt
theorem cross (y : ℝ) (h : (768/1000 : ℝ)^2 ≤ 884/1000*y) :
    18432/27625 ≤ y := by linarith
theorem slopes (y t a b : ℝ) (h : 18432/27625 ≤ y) (ht : 0 ≤ t)
 (ha : a = 9/125+8/3*(y-163/250)+5148/3125*t)
 (hb : b = 4/3*(y-163/250)+858/3125*t) :
  1682/82875 ≤ b ∧ 9/125 ≤ a-2*b ∧ 2539/265200 ≤ (a+2*b)/16 := by
  constructor
  · linarith
  constructor <;> linarith
theorem loss (a b : ℝ) :
    (2*(a-b)+6*b)/32 = (a+2*b)/16 := by ring
theorem price (k : ℝ) :
    5*k^2/2 - 23*k/4 + 835/128 = 2059/640 + 5/2*(k-23/20)^2 := by ring
#print axioms cross
#print axioms slopes
#print axioms loss
#print axioms price
end Debt
