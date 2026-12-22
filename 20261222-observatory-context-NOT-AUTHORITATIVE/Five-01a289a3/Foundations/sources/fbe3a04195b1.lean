import Obelisk
#print axioms Obelisk.recovery_iff_constant_on_fibres
#check Obelisk.One.Axiom.fourth
#check Obelisk.BinarySign.compiled_action
#check FormOverlap.minimum_overlap
#check ObeliskSearch.memory_iff

def selectionRead (_ : Bool) : Unit := ()
def selectionTarget (b : Bool) := b

theorem selection_collision :
    ¬ (∃ decode : {y // ∃ x, selectionRead x = y} → Bool,
      ∀ x, decode ⟨selectionRead x, x, rfl⟩ = selectionTarget x) := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro h
  have bad := h true false rfl
  contradiction

theorem selection_repair (r : Bool → Bool) :
    (∃ decode : {y // ∃ x, r x = y} → Bool,
      ∀ x, decode ⟨r x, x, rfl⟩ = selectionTarget x) ↔ r true ≠ r false := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h e
    have bad := h true false e
    contradiction
  · intro h x y e
    cases x <;> cases y <;> simp_all [selectionTarget]
#print axioms selection_collision
#print axioms selection_repair
