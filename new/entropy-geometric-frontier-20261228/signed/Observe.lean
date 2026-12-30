import Repair
import Mathlib.Tactic.Positivity

set_option autoImplicit false
namespace Observe
open Finset
variable {I : Type*} [Fintype I]

theorem conditional (p m : I → ℝ) (b : ℝ)
    (av : ∑ i, p i*m i = (∑ i, p i)*b) :
    (∑ i, p i)*(1-b^2) - (∑ i, p i*(1-m i^2)) =
    ∑ i, p i*(m i-b)^2 := by
  have aux (i : I) : p i*(m i-b)^2 =
      p i*(1-b^2) - p i*(1-m i^2) - p i*m i*(2*b) + p i*(2*b^2) := by ring
  simp_rw [aux]
  rw [sum_add_distrib, sum_sub_distrib, sum_sub_distrib, ← sum_mul, ← sum_mul, ← sum_mul, av]
  ring

theorem noLoss (p m : I → ℝ) (b : ℝ) (hp : ∀ i, 0 < p i)
    (ex : ∑ i, p i*(m i-b)^2 = 0) (j : I) : m j = b := by
  have hn : ∀ i ∈ univ, 0 ≤ p i*(m i-b)^2 := fun i _ => mul_nonneg (hp i).le (sq_nonneg _)
  have h := (mul_eq_zero.mp ((sum_eq_zero_iff_of_nonneg hn).mp ex j (mem_univ j))).resolve_left
    (hp j).ne'
  nlinarith

theorem cross (t R : ℝ) :
    64*R - 3*(t+R)^2 + 3*t^2 = (64-3*(t+(t+R)))*R := by ring

theorem unique (t R : ℝ) (h : t ≤ 1) (k : t+R ≤ 1)
    (e : 64*R-3*(t+R)^2+3*t^2 = 0) : R = 0 := by
  rw [cross] at e
  exact (mul_eq_zero.mp e).resolve_left (by linarith)

theorem clock (p m x : ℝ) (hp : 0 < p) :
    (m+p*x)/(1+p)-m = p*(x-m)/(1+p) := by field_simp; ring

theorem recover (p m x n : ℝ) (hp : 0 < p) (h : x ≠ m)
    (e : n = (m+p*x)/(1+p)) : x ≠ n ∧ (n-m)/(x-n)=p := by
  have k := (eq_div_iff (by linarith : 1+p ≠ 0)).mp e
  have d : x ≠ n := by
    intro he
    subst x
    exact h (by nlinarith)
  exact ⟨d, (div_eq_iff (sub_ne_zero.mpr d)).mpr (by nlinarith)⟩

theorem roots (u q w : ℝ) (e : q = 16*u^2) (lo : u < 0)
    (a : w = -4*u) : 3*w - 5*w = 8*u ∧ w^2 = q ∧ 0 < w := by
  subst w
  exact ⟨by ring,by linarith,by linarith⟩

#print axioms conditional
#print axioms noLoss
#print axioms cross
#print axioms unique
#print axioms clock
#print axioms recover
#print axioms roots
end Observe
