import Terms

/-! Add any chosen set of old questions as new objects.
No assumption that any question already has a representative. -/
set_option autoImplicit false
open Recursive Recursive.Term
namespace Presence
variable {A I : Type} (D : A → A → Bool) (q : I → Term A)

def old : Term A → Term (A ⊕ I)
  | atom a => atom (.inl a)
  | diff s t => diff (old s) (old t)

def meaning : (A ⊕ I) → Term A
  | .inl a => atom a
  | .inr i => q i

def erase : Term (A ⊕ I) → Term A
  | atom x => meaning q x
  | diff s t => diff (erase s) (erase t)

def extend (x y : A ⊕ I) := pair D (meaning q x) (meaning q y)

theorem undo (s : Term A) : erase q (old s) = s := by
  induction s with
  | atom => rfl
  | diff s t hs ht => simp [old,erase,hs,ht]

theorem valid (sy : Sym D) (di : Diag D) :
    Sym (extend D q) ∧ Diag (extend D q) ∧
    ∀ a b, extend D q (.inl a) (.inl b) = D a b :=
  ⟨fun _ _ => symmetric sy _ _, fun _ => alternating sy di _, fun _ _ => rfl⟩

theorem readings (s t : Term (A ⊕ I)) :
    pair (extend D q) s t = pair D (erase q s) (erase q t) := by
  induction s with
  | atom x =>
    induction t with
    | atom => rfl
    | diff t u ht hu => rw [right,ht,hu,erase.eq_2, right]
  | diff s t hs ht => rw [left,hs,ht,erase,left]

theorem reflects (s t : Term (A ⊕ I)) :
    Same (extend D q) s t ↔ Same D (erase q s) (erase q t) := by
  constructor
  · intro h a
    have e := h (.inl a)
    rw [readings,readings] at e
    exact e
  · intro h a
    rw [readings,readings]
    exact (complete _ _).mp h _

theorem conservative (s t : Term A) :
    Same (extend D q) (old s) (old t) ↔ Same D s t := by
  rw [reflects,undo,undo]

def present (s : Term A) := ∃ a, Same D s (atom a)

theorem exactPresence (s : Term A) :
    present (extend D q) (old s) ↔ present D s ∨ ∃ i, Same D s (q i) := by
  unfold present
  simp only [reflects,undo]
  constructor
  · rintro ⟨a|i,h⟩
    · exact .inl ⟨a,h⟩
    · exact .inr ⟨i,h⟩
  · rintro (⟨a,h⟩|⟨i,h⟩)
    · exact ⟨.inl a,h⟩
    · exact ⟨.inr i,h⟩

/-- Even the new-to-new entries are forced if each new name
realizes its recipe on every probe of the larger table. -/
theorem forced (E : A ⊕ I → A ⊕ I → Bool) (sy : Sym E)
    (base : ∀ a b, E (.inl a) (.inl b) = D a b)
    (rep : ∀ i, Same E (atom (.inr i)) (old (q i))) : E = extend D q := by
  have pre (s t : Term A) : pair E (old s) (old t) = pair D s t := by
    induction s with
    | atom x =>
      induction t with
      | atom y => exact base x y
      | diff t u ht hu => rw [old.eq_2,right,ht,hu,right]
    | diff s t hs ht => rw [old,left,hs,ht,left]
  have all (x : A ⊕ I) : Same E (atom x) (old (meaning q x)) := by
    cases x with
    | inl a => exact fun _ => rfl
    | inr i => exact rep i
  funext x y
  exact (consistent sy (all x) (all y)).trans (pre _ _)

end Presence
#print axioms Presence.valid
#print axioms Presence.conservative
#print axioms Presence.exactPresence
#print axioms Presence.forced
