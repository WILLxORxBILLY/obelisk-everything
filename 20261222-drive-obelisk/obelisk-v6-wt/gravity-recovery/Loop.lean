import ObeliskV6.Bridges.NullEnergy
import Mathlib.Basic.Complex.Basic
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.Ring

/-!
# Quadratic term of a four-factor loop

This is a formal calculation through degree two. The factor order is
exp(−itH(q)) exp(−itH(Jq)) exp(itH(q)) exp(itH(Jq)), where J(x,y) = (−y,x).
No convergence, geometric realization or transport law is assumed or derived.
The polynomial identity x² + y² is a squared norm for real inputs.
-/

set_option autoImplicit false
noncomputable section
namespace GravityLoop

open ObeliskV6.Bridges.EnergyOrientation ObeliskV6.Bridges.NullEnergy
open Complex (I)

abbrev M := Matrix (Fin 2) (Fin 2) ℂ
def H (x y : ℂ) : M := !![0, x - I*y; x + I*y, 0]
def Z : M := !![1, 0; 0, -1]

def comm {R : Type*} [Ring R] (A B : R) : R := A*B - B*A

theorem rotated_commutator (x y : ℂ) :
    comm (H x y) (H (-y) x) = (2*I*(x*x + y*y)) • Z := by
  apply Matrix.ext
  intro i j
  fin_cases i <;> fin_cases j <;>
    simp [comm, H, Z] <;> ring

theorem plus_commutator (F : F6) :
    let x : ℂ := ↑(F 0 + F 4)
    let y : ℂ := ↑(F 1 - F 3)
    comm (H x y) (H (-y) x) = (2*I*(Pplus F : ℂ)) • Z := by
  dsimp only
  rw [rotated_commutator]
  simp only [Pplus, Rat.cast_add, Rat.cast_mul]

theorem minus_commutator (F : F6) :
    let x : ℂ := ↑(F 0 - F 4)
    let y : ℂ := ↑(F 1 + F 3)
    comm (H x y) (H (-y) x) = (2*I*(Pminus F : ℂ)) • Z := by
  dsimp only
  rw [rotated_commutator]
  simp only [Pminus, Rat.cast_add, Rat.cast_mul]

/-- Store constant, linear and twice the quadratic coefficient. This
convention avoids division in the noncommutative ring computation. -/
structure Jet (R : Type*) where
  val : R
  d1 : R
  d2 : R

section Formal
variable {R : Type*} [Ring R]

def prod (u v : Jet R) : Jet R :=
  ⟨u.val*v.val, u.d1*v.val + u.val*v.d1,
   u.d2*v.val + u.d1*v.d1 + u.d1*v.d1 + u.val*v.d2⟩

/-- Formal exponential through degree two. -/
def expJet (A : R) : Jet R := ⟨1, A, A*A⟩

def four (A B : R) : Jet R :=
  prod (prod (prod (expJet (-A)) (expJet (-B))) (expJet A)) (expJet B)

theorem four_formula (A B : R) :
    four A B = ⟨1, 0, comm A B + comm A B⟩ := by
  simp only [four, prod, expJet, comm]
  congr 1 <;> noncomm_ring

end Formal

def loop (A B : M) : Jet M := four (I • A) (I • B)

def quadratic (u : Jet M) : M := (2 : ℂ)⁻¹ • u.d2

theorem loop_formula (A B : M) :
    loop A B = ⟨1, 0, -(comm A B) + -(comm A B)⟩ := by
  have h : comm (I • A) (I • B) = -(comm A B) := by
    simp only [comm, smul_mul_assoc, mul_smul_comm, smul_smul,
      Complex.I_mul_I, neg_one_smul, neg_sub]
    abel
  rw [loop, four_formula, h]

theorem loop_quadratic (A B : M) :
    quadratic (loop A B) = -(comm A B) := by
  rw [loop_formula]
  simp only [quadratic, ← two_smul ℂ, smul_smul, inv_mul_cancel₀ (two_ne_zero : (2 : ℂ) ≠ 0),
    one_smul]

theorem rotated_quadratic (x y : ℂ) :
    quadratic (loop (H x y) (H (-y) x)) = -((2*I*(x*x + y*y)) • Z) := by
  rw [loop_quadratic, rotated_commutator]

theorem plus_quadratic (F : F6) :
    let x : ℂ := ↑(F 0 + F 4)
    let y : ℂ := ↑(F 1 - F 3)
    quadratic (loop (H x y) (H (-y) x)) = -((2*I*(Pplus F : ℂ)) • Z) := by
  dsimp only
  rw [loop_quadratic, plus_commutator]

theorem minus_quadratic (F : F6) :
    let x : ℂ := ↑(F 0 - F 4)
    let y : ℂ := ↑(F 1 + F 3)
    quadratic (loop (H x y) (H (-y) x)) = -((2*I*(Pminus F : ℂ)) • Z) := by
  dsimp only
  rw [loop_quadratic, minus_commutator]

#print axioms rotated_commutator
#print axioms plus_commutator
#print axioms minus_commutator
#print axioms four_formula
#print axioms loop_formula
#print axioms loop_quadratic
#print axioms rotated_quadratic
#print axioms plus_quadratic
#print axioms minus_quadratic

end GravityLoop
