import Std

namespace WordOutput

-- Abstract cancellation after completeness has made the empty frame injective.
theorem diamond {H E : Type} (empty : H → E) (a b : H → H)
    (left right joint : H → E)
    (cancel : ∀ x y, empty x = empty y → x = y)
    (ha : ∀ x, left x = empty (a x))
    (hb : ∀ x, right x = empty (b x))
    (hab : ∀ x, joint x = left (b x))
    (hba : ∀ x, joint x = right (a x)) :
    ∀ x, a (b x) = b (a x) := by
  intro x
  apply cancel
  rw [← ha, ← hb, ← hab, ← hba]

-- Clear denominators for the strict dominance and commutator checks.
theorem weights : 5*5+11 = 6*6 ∧ 11 < 5*5 ∧
    5*(25-1)*54 = 5*(36*36) := by decide

#print axioms diamond
#print axioms weights
end WordOutput
