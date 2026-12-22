import Rec
namespace GraphTurn
-- One transition consumes one crossing. r is the codimension of the polar radical.
inductive Trace : Nat → Nat → Nat → Prop
| done : Trace 0 0 0
| ordinary {d r r' k} : r' ≤ r → Trace d r' k → Trace (d+1) r (k+1)
| double {d r r' k} : r'+8 ≤ r → Trace d r' k → Trace (d+2) r (k+1)

theorem amortized {d r k : Nat} (p : Trace d r k) : 8*d ≤ 8*k+r := by
  induction p <;> omega

theorem seven {d r k : Nat} (p : Trace d r k) (h : r ≤ d) : 7*d ≤ 8*k := by
  have := amortized p
  omega

-- Across the three candidate pivot forms, each value must have a different witness.
def on (i : Fin 3) (s t : Bool) : Bool :=
  if i.val = 0 then s else if i.val = 1 then t else s ^^ t
def active (i : Fin 3) (b s t : Bool) := on i s t ^^ b

theorem disappears (i : Fin 3) (s t : Bool) : active i (on i s t) s t = false := by
  simp [active]
theorem restored (i : Fin 3) (b : Bool) : ∃ s t, active i b s t = true := by
  fin_cases i <;> cases b <;> decide

-- Polar reciprocity with two independent choices in one group forces
-- the other witness into the kernel of this group's form.
theorem orthogonal {P Q R : α → Bool} {a b c : Bool}
    (ne : P ≠ Q)
    (h : ∀ x, (a && P x) = (b && R x))
    (g : ∀ x, (a && Q x) = (c && R x))
    (p : ∃ x, P x = true) (q : ∃ x, Q x = true) : a = false := by
  obtain ⟨x,hx⟩ := p
  obtain ⟨y,hy⟩ := q
  cases a
  · rfl
  · cases b
    · have := h x
      simp_all
    · cases c
      · have := g y
        simp_all
      · apply False.elim
        apply ne
        funext z
        simpa using (h z).trans (g z).symm
#print axioms seven
#print axioms restored
#print axioms orthogonal
end GraphTurn
