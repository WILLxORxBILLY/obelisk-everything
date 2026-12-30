import CarrierCost
import Mathlib.Tactic.IntervalCases
set_option autoImplicit false
namespace Dispatch

theorem signed_mix (m : ℝ) (h : 0 ≤ m) (x y : ℝ) :
    (1+m)*((2*m*x+(1-m)*y)/(1+m))-m*x = m*x+(1-m)*y ∧
    (1+m)*x-m*y = x+m*(x-y) := by
  constructor
  · rw [mul_div_cancel₀ _ (show 1+m ≠ 0 by linarith)]
    ring
  · ring

theorem price {I : Type*} [Fintype I] (c f : I → ℝ) (m : ℝ)
    (h : ∀ i, |f i| ≤ 1) (e : ∑ i, c i*f i = 1+2*m) :
    1+2*m ≤ ∑ i, |c i| := by
  rw [← e]
  apply Finset.sum_le_sum
  intro i _
  apply le_trans (le_abs_self _)
  rw [abs_mul]
  exact mul_le_of_le_one_right (abs_nonneg _) (h i)

theorem atom (m x : ℝ) (h : 0 < m) (hx : x ≤ 1) :
    x < 2*m - (-1) := by linarith

theorem excess (m a : ℝ) (h : 0 ≤ a) :
    4*m*(1-m) ≤ 4*m^2 - 4*(2*m^2) + (2+2*(2*m-1+4*a)) := by linarith

theorem turn (m s x y : ℝ) (h : m^2+s^2=1) :
    (m*x+s*y)^2+(-s*x+m*y)^2=x^2+y^2 := by
  linear_combination (x^2+y^2)*h

theorem innovation (d s x y : ℝ) :
    x^2+y^2 - ((d*x+s*y)^2+(s*x-d*y)^2) =
    (1-(d^2+s^2))*(x^2+y^2) := by ring

theorem rational_column :
    (15/17:ℚ)^2+(8/17)^2=1 ∧
    (29/35:ℚ)^2+(8/35)^2+(8/35)^2+(16/35)^2=1 ∧
    (6/7:ℚ)^2+(2/7)^2+(3/7)^2=1 := by norm_num

theorem div_pair (x y : ℕ) (h : (x^2+y^2)%3=0) :
    x%3=0 ∧ y%3=0 := by
  have a : (x%3)^2%3 = x^2%3 := Nat.pow_mod x 2 3 |>.symm
  have b : (y%3)^2%3 = y^2%3 := Nat.pow_mod y 2 3 |>.symm
  rw [Nat.add_mod, ← a, ← b] at h
  have c : x%3 < 3 := Nat.mod_lt _ (by decide)
  have d : y%3 < 3 := Nat.mod_lt _ (by decide)
  generalize x%3 = u at h c ⊢
  generalize y%3 = v at h d ⊢
  interval_cases u <;> interval_cases v <;> norm_num at *

theorem div_six (x y z : ℕ) (h : x^2+y^2=6*z^2) :
    x%3=0 ∧ y%3=0 ∧ z%3=0 := by
  have a := div_pair x y (by omega)
  have hx : 3 ∣ x := Nat.dvd_of_mod_eq_zero a.1
  have hy : 3 ∣ y := Nat.dvd_of_mod_eq_zero a.2
  refine ⟨a.1,a.2,?_⟩
  obtain ⟨i,rfl⟩ := hx
  obtain ⟨j,rfl⟩ := hy
  have k : 9*(i^2+j^2)=6*z^2 := by rw [← h]; ring
  exact (div_pair z 0 (by simp; omega)).1

#print axioms signed_mix
#print axioms price
#print axioms atom
#print axioms excess
#print axioms turn
#print axioms innovation
#print axioms rational_column
#print axioms div_pair
#print axioms div_six
end Dispatch
