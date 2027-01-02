import Hodge
import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

set_option autoImplicit false
noncomputable section
namespace Skein
open Hodge Module
def loop (ω : ℂ) := 1 + ω^2 + ω^3

theorem golden {ω : ℂ} (root : IsPrimitiveRoot ω 5) :
    loop ω ^ 2 = loop ω + 1 := by
  have fifth := root.pow_eq_one
  have cyc : 1 + ω + ω^2 + ω^3 + ω^4 = 0 := by
    apply mul_left_cancel₀ (sub_ne_zero.mpr (root.ne_one (by decide)))
    linear_combination fifth
  unfold loop
  linear_combination cyc + (ω+2) * fifth

theorem loop_ne {ω : ℂ} (root : IsPrimitiveRoot ω 5) :
    loop ω ≠ 0 ∧ loop ω ≠ 1 := by
  have g := golden root
  constructor <;> intro h <;> rw [h] at g <;> norm_num at g

theorem ratio {ω z : ℂ} (root : IsPrimitiveRoot ω 5)
    (bal : z^2 * ω = 1) (braid : z + (z-1)^2 * (loop ω)⁻¹^2 = 0) :
    z = -(ω^2) := by
  have d := (loop_ne root).1
  have fifth := root.pow_eq_one
  have nz : ω ≠ 0 := root.ne_zero (by decide)
  have gen : 1 - 2 * (loop ω)⁻¹^2 ≠ 0 := by
    intro e
    field_simp at e
    apply (loop_ne root).2
    linear_combination e - golden root
  refine ratio_unique _ _ _ gen (mul_right_cancel₀ nz ?_) braid ?_
  · linear_combination bal - fifth
  · field_simp
    have g := golden root
    unfold loop at *
    linear_combination -ω^2 * g - fifth

-- A cup with the idle strand to its right or left, and the dual caps.
-- The two scaled identities are the ordinary loop relations. Mixed
-- compositions are the two snake identities, in compatible duality bases.
variable {U V : Type} [AddCommGroup U] [Module ℂ U] [AddCommGroup V] [Module ℂ V]

def test (δ : ℂ) (u : U →ₗ[ℂ] V) (c : V →ₗ[ℂ] U) : End ℂ V :=
  δ⁻¹ • u.comp c

theorem idempotent {δ : ℂ} (d : δ ≠ 0) (u : U →ₗ[ℂ] V) (c : V →ₗ[ℂ] U)
    (circle : ∀ x, c (u x) = δ • x) (y : V) :
    test δ u c (test δ u c y) = test δ u c y := by
  change δ⁻¹ • u (c (δ⁻¹ • u (c y))) = δ⁻¹ • u (c y)
  rw [map_smul,circle,inv_smul_smul₀ d]

theorem compress {δ : ℂ} (u v : U →ₗ[ℂ] V) (c e : V →ₗ[ℂ] U)
    (left : ∀ x, c (v x) = x) (right : ∀ x, e (u x) = x)
    (y : V) : test δ u c (test δ v e (test δ u c y)) = δ⁻¹^2 • test δ u c y := by
  change δ⁻¹ • u (c (δ⁻¹ • v (e (δ⁻¹ • u (c y))))) = δ⁻¹^2 • (δ⁻¹ • u (c y))
  simp only [map_smul,left,right,pow_two,mul_smul]

theorem exchange {ω z : ℂ} (root : IsPrimitiveRoot ω 5)
    (u v : U →ₗ[ℂ] V) (c e : V →ₗ[ℂ] U)
    (cu : ∀ x, c (u x) = loop ω • x) (ev : ∀ x, e (v x) = loop ω • x)
    (left : ∀ x, c (v x) = x) (right : ∀ x, e (u x) = x)
    (distinct : test (loop ω) u c ≠ test (loop ω) v e)
    (bal : z^2 * ω = 1)
    (braid : let P := test (loop ω) u c
             let Q := test (loop ω) v e
             ∀ x, crossing P z (crossing Q z (crossing P z x)) =
               crossing Q z (crossing P z (crossing Q z x))) : z = -(ω^2) := by
  have d := (loop_ne root).1
  have two : z^2 ≠ 1 := by
    intro eq
    rw [eq,one_mul] at bal
    exact root.ne_one (by decide) bal
  exact ratio root bal (braid_coefficient _ _ _ _
    (idempotent d u c cu) (idempotent d v e ev)
    (compress u v c e left right) (compress v u e c right left) distinct two braid)
#print axioms golden
#print axioms loop_ne
#print axioms ratio
#print axioms idempotent
#print axioms compress
#print axioms exchange
end Skein
