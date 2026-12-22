import Obelisk
open ObeliskV6.Bridges.FourStates
namespace Lifecycle
-- A returned pair in the mixed sector flips both high bits.
theorem pivot (a b : Bool) :
    Bq (Bq (2*a.toNat,1+2*b.toNat)) = (2*(!a).toNat,1+2*(!b).toNat) ∧
    Bq (Bq (1+2*b.toNat,2*a.toNat)) = (1+2*(!b).toNat,2*(!a).toNat) := by
  cases a <;> cases b <;> decide
theorem shared (a b c : Bool) :
    ((a ^^ c) ^^ (b ^^ c)) = (a ^^ b) := by
  cases a <;> cases b <;> cases c <;> decide

variable {E X Y A : Type}
-- E indexes obstructions. The supplemental bit reports a split in each obstruction.
def ticket (s : E → Bool) (p : E × Bool) : E × Bool :=
  (p.1, p.2 && s p.1)
theorem compile (s : E → Bool) :
    (∃ d : {z // ∃ p, ticket s p = z} → Bool,
       ∀ p, d ⟨ticket s p, p, rfl⟩ = p.2) ↔ ∀ e, s e = true := by
  rw [Obelisk.recovery_iff_constant_on_fibres (ticket s) Prod.snd]
  constructor
  · intro h e
    cases hs : s e with
    | true => rfl
    | false =>
      have bad : false = true := h (e,false) (e,true) (by simp [ticket, hs])
      contradiction
  · rintro h ⟨e,b⟩ ⟨f,c⟩ he
    simp [ticket,h] at he
    exact he.2

def Works (r : X → Y) (ok : X → A → Prop) :=
  ∀ x, ∃ a, ∀ z, r z = r x → ok z a

-- One implication per obstruction, plus completeness on fibres.
theorem selection (r : X → Y) (ok : X → A → Prop) (F : E → X → Prop)
    (s : E → Bool)
    (split : ∀ e, s e = false ↔ ∃ x, ∀ z, F e z → r z = r x)
    (sound : ∀ e a, ¬ (∀ z, F e z → ok z a))
    (complete : ∀ x, (¬ ∃ a, ∀ z, r z = r x → ok z a) →
      ∃ e, ∀ z, F e z → r z = r x) :
    Works r ok ↔ (∃ d : {z // ∃ p, ticket s p = z} → Bool,
       ∀ p, d ⟨ticket s p, p, rfl⟩ = p.2) := by
  rw [compile]
  constructor
  · intro good e
    cases h : s e with
    | true => rfl
    | false =>
      obtain ⟨x,hx⟩ := (split e).mp h
      obtain ⟨a,ha⟩ := good x
      exact False.elim (sound e a (fun z hz => ha z (hx z hz)))
  · intro h x
    apply Classical.byContradiction
    intro bad
    obtain ⟨e,he⟩ := complete x bad
    have hh := (split e).mpr ⟨x,he⟩
    rw [h e] at hh
    contradiction
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Lifecycle.pivot
#print axioms Lifecycle.shared
#print axioms Lifecycle.compile
#print axioms Lifecycle.selection
end Lifecycle
