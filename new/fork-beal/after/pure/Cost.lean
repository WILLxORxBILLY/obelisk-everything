import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.Image
set_option autoImplicit false
namespace TailTest
open Finset
/-- In a cell with translation by a tail point relative to one core point,
    that translation injects all core points into the tail. -/
theorem atMostTwice {X : Type} [DecidableEq X] (F : Finset X)
    (core : X → Prop) [DecidablePred core] (move : X → X)
    (inject : Function.Injective move)
    (shift : ∀ x ∈ F, core x → move x ∈ F ∧ ¬core (move x)) :
    F.card ≤ 2 * (F.filter (fun x => ¬core x)).card := by
  have h : (F.filter core).image move ⊆ F.filter (fun x => ¬core x) := by
    intro y hy
    obtain ⟨x,hx,rfl⟩ := mem_image.mp hy
    exact mem_filter.mpr (shift x (mem_filter.mp hx).1 (mem_filter.mp hx).2)
  have hh := card_le_card h
  rw [card_image_of_injective _ inject] at hh
  have e := card_filter_add_card_filter_not (s := F) core
  omega

theorem paid {s w n d count tail : ℕ}
    (cell : 2^(n-(s+w)) ≤ count) (bound : count ≤ 2*tail)
    (small : tail < 2^d) : n ≤ s+w+d := by
  by_contra h
  have a : d+1 ≤ n-(s+w) := by omega
  have b : 2^(d+1) ≤ (2:ℕ)^(n-(s+w)) := Nat.pow_le_pow_right (by decide) a
  rw [Nat.pow_succ] at b
  omega

theorem smallExample :
    32768 + 256*4*13 < (2:ℕ)^16 ∧
    256*4*13 < (2:ℕ)^14 ∧ 256*4*13 ≥ (2:ℕ)^13 ∧
    270 = 255 + 15 := by decide

#print axioms atMostTwice
#print axioms paid
#print axioms smallExample
end TailTest
