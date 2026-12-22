import Obelisk
open Obelisk
namespace RadiusCheck
def observed (_ : Bool) : Nat := 9
def count (b : Bool) := if b then 161 else 160
def recovers {Z : Type} (f : Bool → Z) :=
  ∃ d : {z // ∃ x, f x = z} → Nat, ∀ x, d ⟨f x,x,rfl⟩ = count x
theorem pairRepair {Z : Type} (sensor : Bool → Z) :
    ¬recovers observed ∧
    (recovers (fun x => (observed x,sensor x)) ↔ sensor false ≠ sensor true) ∧
    recovers (fun x => (observed x,x)) := by
  unfold recovers
  rw [recovery_iff_constant_on_fibres,recovery_iff_constant_on_fibres,
      recovery_iff_constant_on_fibres]
  refine ⟨fun h => (by decide : count false ≠ count true) (h false true rfl),⟨?_,?_⟩,?_⟩
  · exact fun h e => (by decide : count false ≠ count true) (h false true (Prod.ext rfl e))
  · intro ne x y e
    have l := congrArg Prod.snd e
    cases x <;> cases y <;> first | rfl | exact (ne l).elim | exact (ne l.symm).elim
  · exact fun _ _ e => congrArg count (congrArg Prod.snd e)
end RadiusCheck
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms RadiusCheck.pairRepair
#check FormOverlap.minimum_overlap
#check Obelisk.One.Axiom.fourth
#check ObeliskSearch.memory_iff
