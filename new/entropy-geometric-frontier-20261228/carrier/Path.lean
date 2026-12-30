import CarrierCost
namespace PathCost
open Finset
set_option autoImplicit false

theorem marginal (m : ℝ) :
    (m-m*(2*m^2-1))/2=m*(1-m^2) := by ring

theorem exactTV (p u q : ℝ)
    (lo : (1-p)*u ≤ q) (hi : q ≤ p*u) :
    |p*u-q|+|(1-p)*u-q|=(2*p-1)*u := by
  rw [abs_of_nonneg (by linarith : 0 ≤ p*u-q),
      abs_of_nonpos (by linarith : (1-p)*u-q ≤ 0)]
  ring

theorem separation {I : Type*} [Fintype I] (p q x : I → ℝ)
    (hp : ∀ i, 0 ≤ p i) (hx : ∀ i, x i ≤ 1) :
    ∑ i, p i * x i ≤ (∑ i, max (p i-q i) 0) + ∑ i, q i * max (x i) 0 := by
  rw [← sum_add_distrib]
  apply sum_le_sum
  intro i _
  have a : max (x i) 0 ≤ 1 := max_le (hx i) (by norm_num)
  have b : (p i-q i)*max (x i) 0 ≤ max (p i-q i) 0 := by
    apply le_trans (mul_le_mul_of_nonneg_right (le_max_left (p i-q i) 0)
      (le_max_right (x i) 0))
    exact mul_le_of_le_one_right (le_max_right _ _) a
  nlinarith [mul_le_mul_of_nonneg_left (le_max_left (x i) 0) (hp i)]

theorem tangent (x d : ℝ) :
    x*(1-d^2)^2 - (1-x^2)*(d*(1-d^2)+(1+d^2)*(x-d)) =
      (x-d)^2*((1+d^2)*x+2*d) := by ring

theorem mass_tangent (x d : ℝ) :
    (1-d^2)^2 - (1-x^2)*((1-d^2)+2*d*(x-d)) =
      (x-d)^2*(1+d^2+2*d*x) := by ring

#print axioms marginal
#print axioms exactTV
#print axioms separation
#print axioms tangent
#print axioms mass_tangent
end PathCost
