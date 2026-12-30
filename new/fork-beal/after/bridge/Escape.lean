import Tail
namespace Passage.Promise.Escape
set_option autoImplicit false
open scoped Classical
variable {X : Type} {m : Nat} {A : X → Prop}

/-- Input (x,a,b) realizes a nested cut, with true rank either a or b. -/
def Cut (A : X → Prop) (E : X → Nat → Nat → Nat → Prop) (m : Nat) :=
  ∀ x a b, a < b → b ≤ m →
    (∃ i, E x a b i) ∧ ∀ i, E x a b i →
      i ≤ m ∧ i ≠ (if A x then b else a)

variable {E : X → Nat → Nat → Nat → Prop}
def Mark (E : X → Nat → Nat → Nat → Prop) (m : Nat) (x : X) :=
  ∃ a b, a < b ∧ b ≤ m ∧ E x a b b

theorem oneSided (ok : Cut A E m) (x : X) (yes : A x) : ¬ Mark E m x := by
  rintro ⟨a,b,lt,le,h⟩
  exact (ok x a b lt le).2 _ h |>.2 (by simp [yes])

theorem escape (ok : Cut A E m) (x : X) (no : ¬ A x) (miss : ¬ Mark E m x)
    (a b : Nat) (lt : a < b) (le : b ≤ m) :
    (∃ i, E x a b i) ∧ ∀ i, E x a b i → i ≤ m ∧ i ≠ a ∧ i ≠ b := by
  obtain ⟨live,safe⟩ := ok x a b lt le
  refine ⟨live,fun i e => ⟨(safe i e).1,?_,?_⟩⟩
  · simpa [no] using (safe i e).2
  · rintro rfl
    exact miss ⟨a,i,lt,le,e⟩

theorem disjoint (ok : Cut A E m) (x : X) (no : ¬ A x) (miss : ¬ Mark E m x)
    (pos : 0 < m) : ¬ ∃ i, ∀ b, 0 < b → b ≤ m → E x 0 b i := by
  rintro ⟨i,s⟩
  have hi := (escape ok x no miss 0 m pos le_rfl).2 i (s m pos le_rfl)
  have p := Nat.pos_of_ne_zero hi.2.1
  exact (escape ok x no miss 0 i p hi.1).2 i (s i p hi.1) |>.2.2 rfl

theorem third (ok : Cut A E 2) (x : X) (no : ¬ A x) (miss : ¬ Mark E 2 x)
    (a b i : Nat) (lt : a < b) (le : b ≤ 2) (e : E x a b i) : a+b+i=3 := by
  have h := (escape ok x no miss a b lt le).2 i e
  omega

#print axioms oneSided
#print axioms escape
#print axioms disjoint
#print axioms third
end Passage.Promise.Escape
