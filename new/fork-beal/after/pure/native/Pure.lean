import Init

set_option autoImplicit false
namespace DisclosedWindow

def majority (x y z : Bool) : Bool :=
  x ^^ ((x ^^ y) && (x ^^ z))

theorem votes (x y z : Bool) :
    majority x y z = ((x && y) || (x && z) || (y && z)) := by
  cases x <;> cases y <;> cases z <;> rfl

theorem goodTwo (x y z right : Bool)
    (h : (x = right ∧ y = right) ∨ (x = right ∧ z = right) ∨
      (y = right ∧ z = right)) : majority x y z = right := by
  cases x <;> cases y <;> cases z <;> cases right <;> first | rfl | contradiction | simp at h

variable {X Y : Type}

def Distinct (p : X → Y) (a b c : X) : Prop :=
  p a ≠ p b ∧ p a ≠ p c ∧ p b ≠ p c

def Reliable (p : X → Y) (a b c : X) : Prop :=
  ∀ fault : Y, ∀ correct : Bool, ∀ f : X → Bool,
    (∀ x, p x ≠ fault → f x = correct) → majority (f a) (f b) (f c) = correct

theorem robust (p : X → Y) (a b c : X) (h : Distinct p a b c) :
    Reliable p a b c := by
  intro fault correct f promise
  apply goodTwo
  rcases h with ⟨ab,ac,bc⟩
  by_cases ea : p a = fault
  · exact Or.inr (Or.inr ⟨promise b (fun e => ab (ea.trans e.symm)),
      promise c (fun e => ac (ea.trans e.symm))⟩)
  by_cases eb : p b = fault
  · exact Or.inr (Or.inl ⟨promise a ea, promise c (fun e => bc (eb.trans e.symm))⟩)
  exact Or.inl ⟨promise a ea,promise b eb⟩

theorem criterion [DecidableEq Y] (p : X → Y) (a b c : X) :
    Reliable p a b c ↔ Distinct p a b c := by
  refine ⟨?_,robust p a b c⟩
  intro h
  have test (t : Y) :=
    h t true (fun x => if p x = t then false else true) (by intro x hx; simp [hx])
  refine ⟨?_,?_,?_⟩
  · intro eq
    have := test (p b)
    simp [votes,eq] at this
  · intro eq
    have := test (p c)
    simp [votes,eq] at this
  · intro eq
    have := test (p c)
    simp [votes,eq] at this

def answer (a b c : Bool) := !(a && b && c)

theorem project (a b c : Bool) :
    majority (answer a b c) (answer a b (!c)) (answer a (!b) c) = true := by
  cases a <;> cases b <;> cases c <;> rfl

theorem rotation (a b d : Bool) :
    majority (answer a b d) (answer a b d) (answer a (!b) d) = answer a b d := by
  cases a <;> cases b <;> cases d <;> rfl

theorem leak (a b c d : Bool) :
    ((answer a b c || (a && b && c && d)) && !(answer a b c)) =
    (a && b && c && d) := by
  cases a <;> cases b <;> cases c <;> cases d <;> rfl

#print axioms votes
#print axioms goodTwo
#print axioms robust
#print axioms criterion
#print axioms project
#print axioms rotation
#print axioms leak
end DisclosedWindow
