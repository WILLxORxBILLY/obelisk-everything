import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Obelisk.Recovery
import Mathlib.Algebra.Field.ZMod
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.Quotient.Basic
import Mathlib.FieldTheory.Finiteness
import Mathlib.Tactic.Abel

/-! All inputs are permitted. The response can be nonlinear.
The shifted experiment asks for the response after any one XOR shift.
The unshifted experiment can instead impose a linear encoder. -/
noncomputable section
set_option autoImplicit false
namespace Otherness.Invariant
open Module

abbrev F := ZMod 2
variable {V Y M : Type} [AddCommGroup V] [Module F V] (g : V → Y)

def recovers {A : Type} (m : V → M) (a : V → A) :=
  ∃ d : Set.range m → A, ∀ x, d ⟨m x,x,rfl⟩ = a x

omit [AddCommGroup V] [Module F V] in
theorem fibres {A : Type} (m : V → M) (a : V → A) :
    recovers m a ↔ ∀ x y, m x = m y → a x = a y :=
  Obelisk.recovery_iff_constant_on_fibres m a

def periods : Submodule F V where
  carrier := {v | ∀ x, g (x + v) = g x}
  zero_mem' := by intro x; rw [add_zero]
  add_mem' := by
    intro v w hv hw x
    rw [← add_assoc, hw, hv]
  smul_mem' := by
    intro r v hv
    have e : r = 0 ∨ r = 1 := by revert r; decide +kernel
    rcases e with rfl|rfl
    · intro x; rw [zero_smul,add_zero]
    · rw [one_smul]; exact hv

def required (v : V) : Prop := ∃ x, g (x + v) ≠ g x

theorem hidden (v : V) : v ∈ periods g ↔ ¬ required g v := by
  change (∀ x, g (x + v) = g x) ↔ ¬ ∃ x, g (x + v) ≠ g x
  simp

def future (x t : V) := g (x+t)
abbrev key : V →ₗ[F] V ⧸ periods g := (periods g).mkQ

theorem exact (x y : V) :
    key g x = key g y ↔ future g x = future g y := by
  change (Submodule.Quotient.mk x : V ⧸ periods g) = Submodule.Quotient.mk y ↔ _
  rw [Submodule.Quotient.eq]
  change (∀ z, g (z + (x-y)) = g z) ↔ _
  constructor
  · intro h; funext t
    specialize h (y+t)
    rw [show y+t+(x-y) = x+t by abel] at h
    exact h
  · intro h z
    have e := congrFun h (z-y)
    unfold future at e
    rwa [show x+(z-y) = z+(x-y) by abel,show y+(z-y) = z by abel] at e

theorem universal (m : V → M) :
    recovers m (future g) ↔ recovers m (key g) := by
  rw [fibres,fibres]
  simp only [exact]

theorem sufficient : recovers (key g) (future g) :=
  (fibres _ _).mpr fun x y => (exact g x y).mp

theorem linear [AddCommGroup M] [Module F M] (m : V →ₗ[F] M) :
    recovers m g ↔ LinearMap.ker m ≤ periods g := by
  rw [fibres]
  constructor
  · intro h v hv x
    exact h (x+v) x (by rw [map_add, LinearMap.mem_ker.mp hv, add_zero])
  · intro h x y e
    have a : x-y ∈ LinearMap.ker m := by
      rw [LinearMap.mem_ker,map_sub,e,sub_self]
    have b : ∀ z, g (z+(x-y)) = g z := h a
    specialize b y
    rwa [show y+(x-y)=x by abel] at b

theorem linear_shift [AddCommGroup M] [Module F M] (m : V →ₗ[F] M) :
    recovers m g ↔ recovers m (future g) := by
  rw [fibres,fibres]
  constructor
  · intro h x y e; funext t
    exact h (x+t) (y+t) (by rw [map_add,map_add,e])
  · intro h x y e
    simpa only [future,add_zero] using congrFun (h x y e) 0

omit [Module F V] in
theorem equality_probe (m : V → M) :
    recovers m (future (fun v : V => v = 0)) ↔ Function.Injective m := by
  rw [fibres]
  constructor
  · intro h x y e
    have a := congrFun (h x y e) (-y)
    simpa only [future,add_neg_cancel,eq_iff_iff,iff_true,← sub_eq_add_neg,sub_eq_zero] using a
  · intro h x y e; rw [h e]

variable [FiniteDimensional F V]

theorem size :
    Nat.card (V ⧸ periods g) = 2 ^ (finrank F V - finrank F (periods g)) := by
  have h := Submodule.finrank_quotient_add_finrank (periods g)
  have eq : finrank F (V ⧸ periods g) = finrank F V - finrank F (periods g) := by omega
  rw [Module.natCard_eq_pow_finrank (K := F),eq,Nat.card_eq_fintype_card,ZMod.card]

theorem lower (m : V → M) (ok : recovers m (future g)) :
    2 ^ (finrank F V - finrank F (periods g)) ≤ Nat.card (Set.range m) := by
  let : Finite V := Module.finite_of_finite F
  obtain ⟨d,h⟩ := (universal g m).mp ok
  have onto : Function.Surjective d := by
    intro z
    obtain ⟨x,rfl⟩ := Submodule.Quotient.mk_surjective _ z
    exact ⟨⟨m x,x,rfl⟩, h x⟩
  rw [← size]
  exact Nat.card_le_card_of_surjective d onto

theorem attained : recovers (key g) g ∧ recovers (key g) (future g) ∧
    Function.Surjective (key g) ∧
    Nat.card (V ⧸ periods g) = 2 ^ (finrank F V - finrank F (periods g)) :=
  ⟨(linear_shift g (key g)).mpr (sufficient g), sufficient g,
    Submodule.Quotient.mk_surjective _,size g⟩

end Otherness.Invariant
