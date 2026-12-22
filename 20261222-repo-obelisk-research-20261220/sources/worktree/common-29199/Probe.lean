import Mathlib.Algebra.Group.Hom.Defs
import Mathlib.Tactic.Abel
import Obelisk
import ObeliskV6.Bridges.PortTransport
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
open Obelisk.ExteriorField ObeliskV6.Bridges.PortTransport
namespace Common
theorem positive_does_not_force_change :
    Nonempty Unit ∧ ¬ ∃ f : Unit → Unit, ∀ x, f x ≠ x := by
  exact ⟨⟨()⟩, fun ⟨f,h⟩ => h () (Subsingleton.elim _ _)⟩

theorem occupiedMax (x y k : ℕ) : k < max x y ↔ k < x ∨ k < y := by omega

theorem joinForced (f : ℕ → ℕ → ℕ) (idle : ∀ x, f x 0 = x)
    (sym : ∀ x y, f x y = f y x) (same : ∀ x, f x x = x)
    (mono : ∀ x y z, y ≤ z → f x y ≤ f x z) (x y : ℕ) :
    f x y = max x y := by
  have aux : ∀ a b, b ≤ a → f a b = a := by
    intro a b h
    have i := mono a 0 b (Nat.zero_le b)
    have j := mono a b a h
    rw [idle] at i
    rw [same] at j
    exact le_antisymm j i
  rcases le_total x y with h|h
  · rw [sym, aux y x h, max_eq_right h]
  · rw [aux x y h, max_eq_left h]

theorem shell (n : ℕ) : (n+1)^2 = n^2 + (2*n+1) := by ring

theorem defect (i a b : ℚ) (h : 2*i+1 ≠ 0) :
    let m := (a + 2*i*b)/(2*i+1)
    (a-m)^2+2*i*(b-m)^2 = 2*i*(2*i+1)*(m-b)^2 := by
  dsimp
  field_simp
  ring

theorem block {X Y : Type} [AddCommGroup X] [AddCommGroup Y]
    (E : X →+ Y) (C : Y →+ X) (T : Y →+ Y) (x : X) :
    C (T (T (E x))) - C (T (E (C (T (E x))))) =
      C (T (T (E x) - E (C (T (E x))))) := by simp

theorem cross {X : Type} [AddCommGroup X] (P T : X →+ X)
    (x : X) :
    P (T x) - T (P x) = P (T (x-P x)) - (T (P x) - P (T (P x))) := by
  rw [map_sub,map_sub]
  abel

theorem turn (x y : ℚ) :
    triangleHol (α:=ℚ) ⟨1,0⟩ ⟨0,1⟩ ⟨1,1⟩ ⟨x,y⟩ = ⟨-y,x⟩ := by
  simp [triangleHol, transport, smulP, addP, bracket, Port.mk.injEq]; ring
#print axioms positive_does_not_force_change
#print axioms occupiedMax
#print axioms joinForced
#print axioms shell
#print axioms defect
#print axioms block
#print axioms cross
#print axioms turn
#print axioms Obelisk.recovery_iff_constant_on_fibres
end Common
