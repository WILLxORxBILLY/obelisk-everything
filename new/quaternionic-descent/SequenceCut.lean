import Std
namespace SequenceCut

-- The nine rephased entries of one native square cannot all be filled.
set_option maxRecDepth 3000 in
set_option maxHeartbeats 3000000 in
theorem noTable : ∀ a b c d e f g h i : Bool,
    (a ^^ b ^^ c) = false → (d ^^ e ^^ f) = false →
    (g ^^ h ^^ i) = false → (a ^^ d ^^ g) = false →
    (b ^^ e ^^ h) = false → (c ^^ f ^^ i) = true → False := by
  decide

-- Ordered incidence moments. The count m omits at least two of
-- every 9-point square. s scales the second factorial moment by 1050.
theorem missing (m s : Nat) (first : 30 ≤ m)
    (pairs : 4*m*m ≤ s+4*m) (second : s+18900 ≤ 700*m) :
    34 ≤ m := by
  by_cases h : 34 ≤ m
  · exact h
  have w : m=30 ∨ m=31 ∨ m=32 ∨ m=33 := by omega
  rcases w with h|h|h|h <;> subst m <;> omega

-- Transport across the actual, unobserved alternatives of a measurement.
-- If two maps agree on each prepared image, and agreement on those images
-- extends through their span, they agree everywhere.
theorem extend {V I : Type} (out : I → V → V) (A B L : V → V)
    (linear : (V → V) → Prop)
    (lhs : linear (B ∘ L)) (rhs : linear (L ∘ A))
    (span : ∀ f g : V → V, linear f → linear g →
      (∀ i x, f (out i x) = g (out i x)) → f=g)
    (sign : I → V → V)
    (before : ∀ i x, A (out i x) = sign i (out i x))
    (after : ∀ i x, B (L (out i x)) = L (sign i (out i x))) :
    B ∘ L = L ∘ A := by
  apply span _ _ lhs rhs
  intro i x
  simp only [Function.comp_apply, before, after]

#print axioms noTable
#print axioms missing
#print axioms extend
end SequenceCut
