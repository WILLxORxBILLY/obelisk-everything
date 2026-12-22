import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.Dimension.StrongRankCondition
import Mathlib.LinearAlgebra.Dimension.Finite
namespace ClockPair
open Module
variable {F H : Type} [Field F] [AddCommGroup H] [Module F H]
-- The clock sign Z evaluates the two sheets. X transports the first to the second.
theorem lower [Module.Finite F H] (two : (2:F) ≠ 0)
    (X Z : H →ₗ[F] H) (v : H) (nz : v ≠ 0) (zv : Z v = v)
    (flip : ∀ w, Z (X w) = -X (Z w)) (rev : ∀ w, X (X w) = w) :
    2 ≤ finrank F H := by
  let T : (F × F) →ₗ[F] H :=
    { toFun := fun p => p.1 • v + p.2 • X v
      map_add' := by
        intro a b
        simp [add_smul,add_add_add_comm]
      map_smul' := by
        intro a b
        simp [smul_add,mul_smul] }
  have nx : X v ≠ 0 := by
    intro h
    have e := rev v
    rw [h,map_zero] at e
    exact nz e.symm
  have inj : Function.Injective T := by
    intro p q h
    have e := (map_sub T p q).trans (sub_eq_zero.mpr h)
    change (p-q).1 • v + (p-q).2 • X v = 0 at e
    have f := congrArg Z e
    rw [map_add,map_smul,map_smul,flip,zv,smul_neg,map_zero] at f
    have g : (2:F) • ((p-q).1 • v) = 0 := by
      rw [two_smul]
      have k := congrArg₂ (· + ·) e f
      rw [add_add_add_comm,add_neg_cancel,add_zero,add_zero] at k
      exact k
    have first := (smul_eq_zero.mp ((smul_eq_zero.mp g).resolve_left two)).resolve_right nz
    rw [first,zero_smul,zero_add] at e
    have second := (smul_eq_zero.mp e).resolve_right nx
    exact sub_eq_zero.mp (Prod.ext first second)
  have r := LinearMap.finrank_le_finrank_of_injective inj
  simpa using r
def X2 (F : Type) [Field F] : (F × F) →ₗ[F] (F × F) :=
  { toFun := fun p => (p.2,p.1)
    map_add' := by intros; rfl
    map_smul' := by intros; rfl }
def Z2 (F : Type) [Field F] : (F × F) →ₗ[F] (F × F) :=
  { toFun := fun p => (p.1,-p.2)
    map_add' := by intros; simp [add_comm]
    map_smul' := by intros; simp }
theorem attain (F : Type) [Field F] :
    finrank F (F × F) = 2 ∧
    (∀ w, Z2 F (X2 F w) = -X2 F (Z2 F w)) ∧
    (∀ w, X2 F (X2 F w) = w) ∧ (∀ w, Z2 F (Z2 F w) = w) ∧
    Z2 F (1,0) = (1,0) ∧ ((1,0) : F × F) ≠ 0 := by
  simp [X2,Z2]
#print axioms lower
#print axioms attain
end ClockPair
