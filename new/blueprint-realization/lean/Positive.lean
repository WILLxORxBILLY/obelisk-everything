import Init
/-!
If nonnegative preparation and response matrices reproduce the two separate
bits, their positive supports cover exactly the following cells by rectangles.
The support argument works for any ordered nonnegative coefficients for which
a finite sum is positive iff a summand is and products preserve positivity.
-/
namespace Positive

-- Rows 00 01 10 11, columns X0 X1 Y0 Y1.
def present (i j : Fin 4) : Bool :=
  if j.val < 2 then i.val / 2 == j.val else i.val % 2 == j.val - 2

def mark (i : Fin 4) : Fin 4 := if i.val == 0 then 0 else if i.val == 1 then 3 else if i.val == 2 then 2 else 1

theorem diagonal : ∀ i, present i (mark i) = true := by decide
theorem conflict : ∀ i j, present i (mark j) = true →
    present j (mark i) = true → i = j := by decide

def Cover (A B : Fin 4 → Fin 3 → Prop) :=
  ∀ i j, present i j = true ↔ ∃ r, A i r ∧ B j r

theorem at_least_four (A B : Fin 4 → Fin 3 → Prop) : ¬ Cover A B := by
  intro h
  have marked (i : Fin 4) := (h i (mark i)).mp (diagonal i)
  have unique {i j : Fin 4} {r} (a : A i r ∧ B (mark i) r)
      (b : A j r ∧ B (mark j) r) : i = j :=
    conflict i j ((h _ _).mpr ⟨r, a.1, b.2⟩) ((h _ _).mpr ⟨r, b.1, a.2⟩)
  obtain ⟨s, hs⟩ := marked 0
  obtain ⟨t, ht⟩ := marked 1
  obtain ⟨u, hu⟩ := marked 2
  obtain ⟨v, hv⟩ := marked 3
  have rep : ∀ a b c d : Fin 3, a=b ∨ a=c ∨ a=d ∨ b=c ∨ b=d ∨ c=d := by decide
  rcases rep s t u v with e|e|e|e|e|e
  · subst t; exact (by decide : (0:Fin 4) ≠ 1) (unique hs ht)
  · subst u; exact (by decide : (0:Fin 4) ≠ 2) (unique hs hu)
  · subst v; exact (by decide : (0:Fin 4) ≠ 3) (unique hs hv)
  · subst u; exact (by decide : (1:Fin 4) ≠ 2) (unique ht hu)
  · subst v; exact (by decide : (1:Fin 4) ≠ 3) (unique ht hv)
  · subst v; exact (by decide : (2:Fin 4) ≠ 3) (unique hu hv)

theorem four : ∀ i j, present i j = true ↔
    ∃ r : Fin 4, i = r ∧ present r j = true := by
  intro i j
  constructor
  · intro h; exact ⟨i,rfl,h⟩
  · rintro ⟨_,rfl,h⟩; exact h

#print axioms at_least_four
#print axioms four
end Positive
