import Std
namespace Reverse

variable {X Y : Type} (F : X → Y) (l : X → Bool) (add : X → X → X)
def covers : Prop := ∀ a b, F a = F b → l a = l b

-- A parity can be recovered from the answer exactly when it cancels on
-- all same-answer differences. This needs only additivity of this one parity.
theorem cancelled (linear : ∀ a b, l (add a b) = (l a ^^ l b)) :
    covers F l ↔ ∀ a b, F a = F b → l (add a b) = false := by
  constructor
  · intro h a b eq
    rw [linear, h a b eq]
    cases l b <;> rfl
  · intro h a b eq
    have z := h a b eq
    rw [linear] at z
    cases ha : l a <;> cases hb : l b <;> simp_all

-- One full eight-element fibre forces at least eight distinct
-- supplementary values regardless of the encoding convention.
variable {S I : Type} (r : X → S)
theorem fibre (pair : ∀ x y, F x = F y → r x = r y → x = y)
    (f : I → X) (distinct : ∀ i j, f i = f j → i = j)
    (common : ∀ i j, F (f i) = F (f j)) : ∀ i j, r (f i) = r (f j) → i = j := by
  intro a b eq
  exact distinct a b (pair _ _ (common a b) eq)
end Reverse
#print axioms Reverse.cancelled
#print axioms Reverse.fibre
