import Obelisk
import Obelisk.Readings.Continuations
namespace Law
-- An equality on two determining sets fixes the entire identity relation.
theorem guards {X : Type} (low high : X → Prop) (bank : (X → Bool) → Prop)
    (detL : ∀ p, bank p → (∀ x, low x → p x = false) → ∀ x, p x = false)
    (detH : ∀ p, bank p → (∀ x, high x → p x = false) → ∀ x, p x = false)
    (f p q : X → Bool) (hp : bank p) (hq : bank q)
    (lo : ∀ x, low x → f x = false) (hi : ∀ x, high x → f x = true) :
    (∀ x, p x = (f x && q x)) ↔ (∀ x, p x = false) ∧ (∀ x, q x = false) := by
  constructor
  · intro h
    have a := detL p hp (fun x hx => by rw [h x, lo x hx]; simp)
    exact ⟨a,detH q hq (fun x hx => by simpa [hi x hx] using (h x).symm.trans (a x))⟩
  · intro h x
    simp [h.1 x,h.2 x]
theorem repair {X Y Z : Type} (r : X → Y) (t : X → Z)
    (h : ∀ x y, r x = r y → t x = t y) :
    ∃ d : {y // ∃ x, r x = y} → Z, ∀ x, d ⟨r x,x,rfl⟩ = t x :=
  (Obelisk.recovery_iff_constant_on_fibres r t).mpr h
#print axioms guards
#print axioms repair
end Law
