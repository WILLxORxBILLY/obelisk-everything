import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
Two overlapping flat complex rows give three unit phases summing to zero,
after dividing their coordinate products by the first. This file begins with
that normalized equation 1 + (x+iy) + (u+iv) = 0 in real coordinates.
-/
set_option autoImplicit false
namespace ThirdRoot

theorem forces {x y u v : ℝ} (ha : x^2 + y^2 = 1) (hb : u^2 + v^2 = 1)
    (hc : 1 + x + u = 0) (hd : y + v = 0) :
    x = -1/2 ∧ (2*y)^2 = 3 ∧ x^2 - y^2 + x + 1 = 0 ∧ 2*x*y + y = 0 := by
  have hu : u = -(1+x) := by linarith
  have hv : v = -y := by linarith
  rw [hu,hv] at hb
  have hx : x = -1/2 := by nlinarith
  rw [hx] at ha ⊢
  refine ⟨rfl, ?_, ?_, ?_⟩
  · nlinarith
  · nlinarith
  · ring

theorem no_gaussian {x y u v : ℚ} (ha : x^2 + y^2 = 1) (hb : u^2 + v^2 = 1)
    (hc : 1 + x + u = 0) (hd : y + v = 0) : False := by
  have h := forces (x := (x : ℝ)) (y := (y : ℝ)) (u := (u : ℝ)) (v := (v : ℝ))
    (by exact_mod_cast ha) (by exact_mod_cast hb) (by exact_mod_cast hc) (by exact_mod_cast hd)
  have hi : Irrational (Real.sqrt 3) := by
    simpa using Nat.prime_three.irrational_sqrt
  apply hi.ne_rat |2*y|
  rw [← h.2.1, Real.sqrt_sq_eq_abs]
  push_cast
  rfl

theorem attainable :
    (-1/2 : ℝ)^2 + (Real.sqrt 3/2)^2 = 1 ∧
    (-1/2 : ℝ)^2 + (-(Real.sqrt 3)/2)^2 = 1 ∧
    (1:ℝ) + (-1/2) + (-1/2) = 0 ∧
    Real.sqrt 3/2 + (-(Real.sqrt 3)/2) = 0 := by
  have hs := Real.sq_sqrt (show (0:ℝ) ≤ 3 by norm_num)
  refine ⟨?_, ?_, ?_, ?_⟩
  · nlinarith
  · nlinarith
  · norm_num
  · ring

end ThirdRoot
#print axioms ThirdRoot.forces
#print axioms ThirdRoot.no_gaussian
#print axioms ThirdRoot.attainable
