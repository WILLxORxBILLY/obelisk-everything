import Obelisk
namespace RecursiveRenewal

def record (_ : Bool) : Unit := ()
def target (b : Bool) := b

theorem collision : ¬ (∃ d : {y // ∃ x, record x = y} → Bool,
    ∀ x, d ⟨record x,x,rfl⟩ = target x) := by
  intro h
  have e := (Obelisk.recovery_iff_constant_on_fibres record target).mp h false true rfl
  contradiction

theorem minimum (extra : Bool → Bool) :
    (∃ d : {y // ∃ x, (record x,extra x) = y} → Bool,
      ∀ x, d ⟨(record x,extra x),x,rfl⟩ = target x) ↔ extra false ≠ extra true := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h e
    have f := h false true (Prod.ext rfl e)
    contradiction
  · intro h x y e
    have a := (Prod.mk.inj e).2
    cases x <;> cases y
    · rfl
    · exact False.elim (h a)
    · exact False.elim (h a.symm)
    · rfl

theorem attain : ∃ d : {y // ∃ x, (record x,x) = y} → Bool,
    ∀ x, d ⟨(record x,x),x,rfl⟩ = target x :=
  (minimum id).mpr (by decide)

theorem union (e s t : Bool → Prop) :
    ObeliskSearch.Hit e (ObeliskSearch.Join s t) ↔
    ObeliskSearch.Hit e s ∨ ObeliskSearch.Hit e t :=
  ObeliskSearch.hit_join e s t
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms collision
#print axioms minimum
#print axioms attain
#print axioms union
end RecursiveRenewal
