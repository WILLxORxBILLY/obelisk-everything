import Mathlib.Basic.Real.Basic
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Conjugating a phase on the coefficient plane

All matrices act on a separate real coefficient plane. A phase is read by
applying its matrix to (1,0). Only the signal is conjugated. The reference
and the choice of readout quadrature are held fixed.
-/

namespace OtherCharge
noncomputable section

abbrev Mat := Matrix (Fin 2) (Fin 2) ℝ

def X : Mat := !![0, 1; 1, 0]
def Z : Mat := !![1, 0; 0, -1]
def J : Mat := X * Z
def phase (u v : ℝ) : Mat := u • (1 : Mat) + v • J

theorem reflections : X * X = 1 ∧ Z * Z = 1 ∧ J * J = -1 ∧ X * J * X = -J := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> ext i j <;> fin_cases i <;> fin_cases j <;>
    simp [J, X, Z]

theorem phase_entries (u v : ℝ) : phase u v = !![u, -v; v, u] := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [phase, J, X, Z]

theorem flip_phase (u v : ℝ) : X * phase u v * X = phase u (-v) := by
  simp [phase_entries, X]

theorem composition (u v a b : ℝ) :
    phase u v * phase a b = phase (u*a - v*b) (u*b + v*a) := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [phase_entries] <;> ring

theorem inverse_pair (u v : ℝ) (h : u^2 + v^2 = 1) :
    phase u v * phase u (-v) = 1 ∧ phase u (-v) * phase u v = 1 := by
  have h₁ : phase 1 0 = 1 := by simp [phase]
  rw [composition, composition, show u*u - v*(-v) = 1 by nlinarith,
    show u*u - (-v)*v = 1 by nlinarith, show u*(-v) + v*u = 0 by ring,
    show u*v + (-v)*u = 0 by ring, h₁]
  exact ⟨rfl, rfl⟩

/-- Bright-port probability for balanced paths. The amplitude is the sum of
the signal (first column of M) and a fixed reference (r,s), divided by two. -/
def port (M : Mat) (r s : ℝ) : ℝ := ((M 0 0 + r)^2 + (M 1 0 + s)^2)/4

/-- Reference settings 1 and i measure the real and imaginary quadratures.
Conjugating the signal leaves the first probability fixed and complements the second. -/
theorem readout (u v : ℝ) (h : u^2 + v^2 = 1) :
    port (phase u v) 1 0 = (1+u)/2 ∧
    port (X * phase u v * X) 1 0 = (1+u)/2 ∧
    port (phase u v) 0 1 = (1+v)/2 ∧
    port (X * phase u v * X) 0 1 = (1-v)/2 := by
  rw [flip_phase]
  simp only [port, phase_entries, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.of_apply]
  refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith

#print axioms reflections
#print axioms phase_entries
#print axioms flip_phase
#print axioms composition
#print axioms inverse_pair
#print axioms readout

end
end OtherCharge
