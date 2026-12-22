import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Conditional radial reconstruction

The acceleration laws and the tangential screen formula are hypotheses.
In the pointwise equations, vp and rpp denote v′ and r″ along an affinely
parametrized outgoing ray. In the calculus step fv is the derivative with
respect to v at a fixed positive radius. No metric ansatz, geodesic equation
or identification of a probe with spacetime is derived here.
-/

set_option autoImplicit false
noncomputable section
namespace GravityRadial

/-- Matching the radial and optical accelerations cancels the common
nonzero squared rate. -/
theorem radial_rate (r lam γ L vp rpp fv : ℝ)
    (hr : 0 < r) (hl : 0 < lam) (hv : vp ≠ 0)
    (hgeo : rpp = fv * vp^2 / 2)
    (hopt : rpp = -(γ^2) * (L * vp^2 / (4 * Real.pi * r^2 * lam)) * r) :
    fv = -2 * (γ^2 / (4 * Real.pi * lam)) * L / r := by
  apply mul_right_cancel₀ (div_ne_zero (pow_ne_zero 2 hv) (two_ne_zero : (2 : ℝ) ≠ 0))
  calc
    fv * (vp^2 / 2) = fv * vp^2 / 2 := by ring
    _ = rpp := hgeo.symm
    _ = _ := by
      rw [hopt]
      field_simp [hr.ne', hl.ne', Real.pi_ne_zero]

/-- With r and G held fixed, the derivative and initial data determine f. -/
theorem fixed_radius (r G v₀ : ℝ) (f E L : ℝ → ℝ)
    (hr : 0 < r)
    (hf : ∀ v, HasDerivAt f (-2 * G * L v / r) v)
    (hE : ∀ v, HasDerivAt E (L v) v)
    (hf₀ : f v₀ = 1) (hE₀ : E v₀ = 0) (v : ℝ) :
    f v = 1 - 2 * G * E v / r := by
  let U := fun s => f s + (2 * G / r) * E s
  have hu (s : ℝ) : HasDerivAt U 0 s := by
    have h := (hf s).fun_add ((hE s).const_mul (2 * G / r))
    rw [show -2 * G * L s / r + 2 * G / r * L s = 0 by
      field_simp [hr.ne']
      ring] at h
    exact h
  have h := is_const_of_deriv_eq_zero (f := U)
    (fun s => (hu s).differentiableAt) (fun s => (hu s).deriv) v v₀
  simp only [U, hf₀, hE₀, mul_zero, add_zero] at h
  rw [← h]
  ring

/-- The pointwise hypotheses must be available at each v for this radius.
This is a family of local ray data, not the derivative of f along one ray. -/
theorem radial_solution (r lam γ v₀ : ℝ) (f E L fv vp rpp : ℝ → ℝ)
    (hr : 0 < r) (hl : 0 < lam) (hv : ∀ v, vp v ≠ 0)
    (hgeo : ∀ v, rpp v = fv v * (vp v)^2 / 2)
    (hopt : ∀ v, rpp v =
      -(γ^2) * (L v * (vp v)^2 / (4 * Real.pi * r^2 * lam)) * r)
    (hf : ∀ v, HasDerivAt f (fv v) v)
    (hE : ∀ v, HasDerivAt E (L v) v)
    (hf₀ : f v₀ = 1) (hE₀ : E v₀ = 0) (v : ℝ) :
    f v = 1 - 2 * (γ^2 / (4 * Real.pi * lam)) * E v / r := by
  apply fixed_radius r (γ^2 / (4 * Real.pi * lam)) v₀ f E L hr _ hE hf₀ hE₀
  intro s
  rw [← radial_rate r lam γ (L s) (vp s) (rpp s) (fv s) hr hl (hv s) (hgeo s) (hopt s)]
  exact hf s

/-- Substituting the specified nonradial acceleration into the tangential
optical entry separates a flux term from the accumulated-energy term. -/
theorem tangential (r G L vp E ell rpp K₂₂ : ℝ) (hr : 0 < r)
    (hgeo : rpp = -G * L * vp^2 / r + (1 - 3 * G * E / r) * ell^2 / r^3)
    (hopt : K₂₂ = ell^2 / r^4 - rpp / r) :
    K₂₂ = G * L * vp^2 / r^2 + 3 * G * E * ell^2 / r^5 := by
  rw [hopt, hgeo]
  field_simp [hr.ne']
  ring

#print axioms radial_rate
#print axioms fixed_radius
#print axioms radial_solution
#print axioms tangential

end GravityRadial
