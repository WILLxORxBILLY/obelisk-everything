import ObeliskV6.Bridges.NullEnergy
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Tactic.Ring

/-!
# Null source and a proposed scalar step

The source identity uses the existing rational null forms. The second part
classifies real, homogeneous, linear two-step rules with a prescribed symmetric
sample and unit determinant. The choice of the rule class and the relation of
a frequency to a null form are extra inputs. The cosine area is a conditional
prediction in its given parameter, with no claim that it is a spacetime law.
-/

set_option autoImplicit false
noncomputable section
namespace GravitySource

open ObeliskV6.Bridges.EnergyOrientation
open ObeliskV6.Bridges.NullEnergy

/-- Coordinate action of the Hermitian matrix with zero diagonal and
upper-right entry x − i y. -/
def H (x y : ℚ) (v : ℂ × ℂ) : ℂ × ℂ :=
  (((x : ℂ) - Complex.I * y) * v.2, ((x : ℂ) + Complex.I * y) * v.1)

def scalar (p : ℚ) (v : ℂ × ℂ) : ℂ × ℂ :=
  ((p : ℂ) * v.1, (p : ℂ) * v.2)

theorem H_square (x y : ℚ) (v : ℂ × ℂ) :
    H x y (H x y v) = scalar (x*x + y*y) v := by
  have h : ((x : ℂ) - Complex.I * y) * ((x : ℂ) + Complex.I * y) =
      (x : ℂ)*x + (y : ℂ)*y := by
    calc
      _ = (x : ℂ)*x - Complex.I^2*((y : ℂ)*y) := by ring
      _ = _ := by rw [Complex.I_sq]; ring
  simp only [H, scalar, Rat.cast_add, Rat.cast_mul, ← mul_assoc]
  rw [h, mul_comm ((x : ℂ) + Complex.I * y) ((x : ℂ) - Complex.I * y), h]

theorem source_plus (F : F6) (v : ℂ × ℂ) :
    let T := H (F 0 + F 4) (F 1 - F 3)
    T (T v) = scalar (Pplus F) v :=
  H_square _ _ v

theorem source_minus (F : F6) (v : ℂ × ℂ) :
    let T := H (F 0 - F 4) (F 1 + F 3)
    T (T v) = scalar (Pminus F) v :=
  H_square _ _ v

/-- State (current, previous) is updated to (next, current). -/
def step (a b : ℝ) (X : ℝ × ℝ) : ℝ × ℝ := (a*X.1 + b*X.2, X.1)

def W (X Y : ℝ × ℝ) : ℝ := X.1 * Y.2 - X.2 * Y.1

theorem wronskian_step (a b : ℝ) (X Y : ℝ × ℝ) :
    W (step a b X) (step a b Y) = -b * W X Y := by
  simp only [step, W]
  ring

theorem unit_determinant (a b : ℝ) :
    (∀ X Y, W (step a b X) (step a b Y) = W X Y) ↔ -b = 1 := by
  constructor
  · intro h
    have t := h (1,0) (0,1)
    rw [wronskian_step] at t
    simpa [W] using t
  · intro h X Y
    rw [wronskian_step, h, one_mul]

/-- At symmetric data the previous and next samples both equal c times
the current sample. Requiring this and unit determinant fixes both parameters. -/
theorem step_unique (a b c : ℝ) :
    ((∀ X Y, W (step a b X) (step a b Y) = W X Y) ∧
      (∀ x : ℝ, (step a b (x, c*x)).1 = c*x)) ↔ a = 2*c ∧ b = -1 := by
  rw [unit_determinant]
  constructor
  · rintro ⟨hd, hm⟩
    have hb := neg_eq_iff_eq_neg.mp hd
    have h := hm 1
    simp only [step, hb, mul_one] at h
    refine ⟨?_, hb⟩
    calc
      a = (a + -1*c) + c := by ring
      _ = 2*c := by rw [h]; ring
  · rintro ⟨rfl, rfl⟩
    refine ⟨neg_neg _, fun x => ?_⟩
    simp only [step]
    ring

/-- Exchanging adjacent samples reverses a step. -/
theorem step_reversible (c : ℝ) (X : ℝ × ℝ) :
    step (2*c) (-1) (step (2*c) (-1) X).swap = X.swap := by
  simp only [step, Prod.swap, Prod.mk.injEq]
  exact ⟨by ring, by trivial⟩

theorem step_preserves (c : ℝ) (X Y : ℝ × ℝ) :
    W (step (2*c) (-1) X) (step (2*c) (-1) Y) = W X Y := by
  rw [wronskian_step, neg_neg, one_mul]

/-- Equally spaced cosine samples obey the selected step for c = cos θ. -/
theorem cosine_step (s θ : ℝ) :
    step (2*Real.cos θ) (-1) (Real.cos s, Real.cos (s-θ)) =
      (Real.cos (s+θ), Real.cos s) := by
  simp only [step, Real.cos_sub, Real.cos_add, Prod.mk.injEq]
  exact ⟨by ring, by trivial⟩

def area (ω s : ℝ) : ℝ := Real.cos (ω*s)^2

theorem area_derivatives (ω : ℝ) :
    area ω 0 = 1 ∧ deriv (area ω) 0 = 0 ∧ deriv (deriv (area ω)) 0 = -2*ω^2 := by
  have h (s : ℝ) : HasDerivAt (fun t => ω*t) ω s := by
    simpa only [mul_one] using (hasDerivAt_id' s).const_mul ω
  have rate : deriv (area ω) =
      fun s => 2*Real.cos (ω*s)*(-Real.sin (ω*s)*ω) := by
    funext s
    unfold area
    simpa using ((h s).cos.fun_pow 2).deriv
  have h2 := (((h 0).cos.const_mul 2).fun_mul ((h 0).sin.fun_neg.mul_const ω)).deriv
  rw [rate, h2]
  simp [area]
  ring

/-- Choosing ω² equal to either rational null form produces this area jet. -/
theorem area_sources (F : F6) :
    deriv (deriv (area (Real.sqrt (Pplus F : ℝ)))) 0 = -2*(Pplus F : ℝ) ∧
    deriv (deriv (area (Real.sqrt (Pminus F : ℝ)))) 0 = -2*(Pminus F : ℝ) := by
  have hp : 0 ≤ (Pplus F : ℝ) := by exact_mod_cast Pplus_nn F
  have hm : 0 ≤ (Pminus F : ℝ) := by exact_mod_cast Pminus_nn F
  rw [(area_derivatives _).2.2, (area_derivatives _).2.2, Real.sq_sqrt hp, Real.sq_sqrt hm]
  exact ⟨rfl, rfl⟩

#print axioms H_square
#print axioms source_plus
#print axioms source_minus
#print axioms wronskian_step
#print axioms unit_determinant
#print axioms step_unique
#print axioms step_reversible
#print axioms step_preserves
#print axioms cosine_step
#print axioms area_derivatives
#print axioms area_sources

end GravitySource
