import Obelisk
open ObeliskSearch
namespace Correlation
-- In the X,Z calibration bases, count the two possible perfect parity laws.
def weight (s t e : Bool) : Nat := if (t != e) = s then 1 else 0
def marg (s : Bool) : Nat × Nat :=
  (weight s true true + weight s true false, weight s true true + weight s false true)
def test (s : Bool) := weight s true true + weight s false false
theorem collision : marg true = marg false ∧ test true ≠ test false := by decide

theorem minRepair {R : Type} (r : Bool → R) :
    (∃ d : {y // ∃ b, r b = y} → Nat, ∀ b, d ⟨r b,b,rfl⟩ = test b) ↔ r true ≠ r false := by
  rw [Obelisk.recovery_iff_constant_on_fibres r test]
  constructor
  · exact fun h same => collision.2 (h _ _ same)
  · intro h x y e
    cases x <;> cases y <;> simp_all

theorem attain :
    ∃ d : {y // ∃ b : Bool, b = y} → Nat, ∀ b : Bool, d ⟨b,b,rfl⟩ = test b :=
  (minRepair id).mpr (by simp)

-- Reusable labels for a bank of independent parity questions.
theorem future {I : Type} (s t : I → Prop) :
    SameFuture pairs (select s) (select t) ↔ ∀ i, s i ↔ t i := by
  have irr : Irredundant (pairs (I := I)) := by
    intro i j ne
    exact ⟨(j,true),rfl,fun h => ne (Eq.symm h)⟩
  have hit (a : I → Prop) (i : I) : Hit (pairs i) (select a) ↔ a i := by
    constructor
    · rintro ⟨⟨j,_⟩,e,h,_⟩
      change j = i at e
      exact e ▸ h
    · exact fun h => ⟨(i,true),rfl,h,rfl⟩
  rw [memory_iff irr]
  simp only [hit]
end Correlation
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms ObeliskSearch.memory_iff
#print axioms Correlation.collision
#print axioms Correlation.minRepair
#print axioms Correlation.attain
#print axioms Correlation.future
