import Mathlib.Analysis.Normed.Algebra.QuaternionExponential
import Mathlib.Analysis.SpecialFunctions.Exponential
import Mathlib.Analysis.Calculus.Deriv.Shift
import Mathlib.Analysis.Calculus.MeanValue

/-!
Real time and a generator are inputs. With those inputs the exponential gives
a solution, and an integrating factor proves uniqueness. Purity of K matters
only for the unit norm of the lift.
-/
namespace Obelisk.Dynamics
open NormedSpace

noncomputable section

/-- Exponential lift with the convention U' = K U. -/
def U (K : Quaternion ℝ) (t : ℝ) : Quaternion ℝ := exp (t • K)

@[simp] theorem U_zero (K : Quaternion ℝ) : U K 0 = 1 := by simp [U]

theorem U_add (K : Quaternion ℝ) (s t : ℝ) : U K (s+t) = U K s * U K t := by
  let +nondep : NormedAlgebra ℚ (Quaternion ℝ) := .restrictScalars ℚ ℝ (Quaternion ℝ)
  unfold U
  rw [add_smul, exp_add_of_commute (((Commute.refl K).smul_left s).smul_right t)]

@[simp] theorem U_cancel (K : Quaternion ℝ) (t : ℝ) : U K t * U K (-t) = 1 := by
  rw [← U_add, add_neg_cancel, U_zero]

@[simp] theorem U_cancel' (K : Quaternion ℝ) (t : ℝ) : U K (-t) * U K t = 1 := by
  rw [← U_add, neg_add_cancel, U_zero]

theorem U_norm (K : Quaternion ℝ) (hK : K.re = 0) (t : ℝ) :
    ‖U K t‖ = 1 := by
  rw [U, Quaternion.norm_exp, Quaternion.re_smul, hK, smul_zero, exp_zero, norm_one]

theorem U_deriv (K : Quaternion ℝ) (t : ℝ) :
    HasDerivAt (U K) (K * U K t) t :=
  hasDerivAt_exp_smul_const' K t

theorem U_deriv_right (K : Quaternion ℝ) (t : ℝ) :
    HasDerivAt (U K) (U K t * K) t :=
  hasDerivAt_exp_smul_const K t

theorem U_back_deriv (K : Quaternion ℝ) (t : ℝ) :
    HasDerivAt (fun u => U K (-u)) (-(U K (-t) * K)) t := by
  have h := (U_deriv_right K (0 - t)).comp_const_sub 0 t
  simpa only [zero_sub] using h

/-- Product-preserving action on the algebra. -/
def evolve (K : Quaternion ℝ) (t : ℝ) (x : Quaternion ℝ) : Quaternion ℝ :=
  U K t * x * U K (-t)

@[simp] theorem evolve_zero (K x : Quaternion ℝ) : evolve K 0 x = x := by
  simp [evolve]

theorem evolve_add (K x : Quaternion ℝ) (s t : ℝ) :
    evolve K (s+t) x = evolve K s (evolve K t x) := by
  simp only [evolve, neg_add_rev, U_add, mul_assoc]

theorem evolve_mul (K x y : Quaternion ℝ) (t : ℝ) :
    evolve K t (x*y) = evolve K t x * evolve K t y := by
  unfold evolve
  rw [mul_assoc (U K t * x) (U K (-t)), ← mul_assoc (U K (-t)),
    ← mul_assoc (U K (-t)), U_cancel', one_mul]
  simp only [mul_assoc]

theorem evolve_deriv (K x : Quaternion ℝ) (t : ℝ) :
    HasDerivAt (fun s => evolve K s x) (K * evolve K t x - evolve K t x * K) t := by
  have h := ((U_deriv K t).mul_const x).mul (U_back_deriv K t)
  exact h.congr_deriv (by simp only [evolve, mul_assoc, mul_neg, sub_eq_add_neg])

/-- Uniqueness of the exponential among solutions with the given velocity law. -/
theorem U_unique (K : Quaternion ℝ) (V : ℝ → Quaternion ℝ) (v₀ : V 0 = 1)
    (hv : ∀ t, HasDerivAt V (K * V t) t) : V = U K := by
  let f (t : ℝ) := U K (-t) * V t
  have hf (t : ℝ) : HasDerivAt f 0 t := by
    exact ((U_back_deriv K t).mul (hv t)).congr_deriv
      (by rw [neg_mul, mul_assoc, neg_add_cancel])
  funext t
  have he : U K (-t) * V t = 1 := by
    have h := is_const_of_deriv_eq_zero
      (fun u => (hf u).differentiableAt) (fun u => (hf u).deriv) t 0
    simpa only [f, v₀, neg_zero, U_zero, mul_one] using h
  have h := congrArg (U K t * ·) he
  simpa only [← mul_assoc, U_cancel, one_mul, mul_one] using h

/-- Only a derivative at time zero is needed for a one-parameter group. -/
theorem U_from_generator (K : Quaternion ℝ) (V : ℝ → Quaternion ℝ)
    (v₀ : V 0 = 1) (law : ∀ s t, V (s+t) = V s * V t)
    (h : HasDerivAt V K 0) : V = U K := by
  apply U_unique K V v₀
  intro t
  have hd : HasDerivAt V K (t-t) := by simpa only [sub_self] using h
  have eq : (fun s => V (s-t) * V t) = V := by
    funext s
    rw [← law, sub_add_cancel]
  have hv := (hd.comp_sub_const t t).mul_const (V t)
  rw [eq] at hv
  exact hv

/-- The commutator equation also has a unique solution for each initial value. -/
theorem evolve_unique (K x : Quaternion ℝ) (V : ℝ → Quaternion ℝ)
    (v₀ : V 0 = x) (hv : ∀ t, HasDerivAt V (K * V t - V t * K) t) :
    V = fun t => evolve K t x := by
  let f (t : ℝ) := U K (-t) * V t * U K t
  have hf (t : ℝ) : HasDerivAt f 0 t := by
    refine (((U_back_deriv K t).mul (hv t)).mul (U_deriv K t)).congr_deriv ?_
    simp only [Pi.mul_apply, add_mul, sub_mul, mul_sub, neg_mul, mul_assoc]
    abel
  funext t
  have he : evolve K (-t) (V t) = x := by
    have h := is_const_of_deriv_eq_zero
      (fun u => (hf u).differentiableAt) (fun u => (hf u).deriv) t 0
    simpa only [evolve, f, v₀, neg_neg, neg_zero, U_zero, one_mul, mul_one] using h
  rw [← he, ← evolve_add, add_neg_cancel, evolve_zero]

/-- An additive action with infinitesimal velocity [K,x] is conjugation by U,
even if differentiability was supplied only at zero. -/
theorem evolve_from_generator (K : Quaternion ℝ) (V : ℝ → Quaternion ℝ → Quaternion ℝ)
    (v₀ : ∀ x, V 0 x = x) (law : ∀ s t x, V (s+t) x = V s (V t x))
    (h : ∀ x, HasDerivAt (fun u => V u x) (K * x - x * K) 0) : V = evolve K := by
  have sol (x : Quaternion ℝ) : (fun t => V t x) = fun t => evolve K t x := by
    apply evolve_unique K x (fun t => V t x) (v₀ x)
    intro t
    have hd : HasDerivAt (fun s => V s (V t x)) (K * V t x - V t x * K) (t-t) := by
      simpa only [sub_self] using h (V t x)
    simpa only [← law, sub_add_cancel] using hd.comp_sub_const t t
  funext t x
  exact congrFun (sol x) t

end
end Obelisk.Dynamics

#print axioms Obelisk.Dynamics.U_norm
#print axioms Obelisk.Dynamics.U_add
#print axioms Obelisk.Dynamics.U_deriv
#print axioms Obelisk.Dynamics.evolve_add
#print axioms Obelisk.Dynamics.evolve_mul
#print axioms Obelisk.Dynamics.evolve_deriv
#print axioms Obelisk.Dynamics.U_unique
#print axioms Obelisk.Dynamics.U_from_generator
#print axioms Obelisk.Dynamics.evolve_unique
#print axioms Obelisk.Dynamics.evolve_from_generator

