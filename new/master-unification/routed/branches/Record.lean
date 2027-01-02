import Std
set_option autoImplicit false

namespace SignedRecord

/- Boolean true represents a minus sign in a real monomial implementation.
   Retain the signed basis change. The theorem is independent of dimension. -/
variable {X : Type}

def changed (a : X → X) (s : X → Bool) (i : X) : Prop :=
  a i ≠ i ∨ s i = true

theorem no_fixed (a c : X → X) (s t : X → Bool)
    (comm : ∀ j, a (c j) = c (a j))
    (anti : ∀ j, (t j ^^ s (c j)) = !(s j ^^ t (a j)))
    (safe : ∀ j, changed a s (c j) ↔ changed a s j) (i : X) : a i ≠ i := by
  intro h
  have k := comm i
  rw [h] at k
  have hs := safe i
  simp only [changed, h, k, ne_eq, not_true_eq_false, false_or] at hs
  have u := anti i
  rw [h] at u
  cases x : s (c i) <;> cases y : s i <;> cases z : t i <;> simp [x,y,z] at hs u

theorem no_phase_log (a c : X → X) (s t : X → Bool)
    (anti : ∀ j, (t j ^^ s (c j)) = !(s j ^^ t (a j)))
    (cs : ∀ j, s (c j) = s j)
    (atg : ∀ j, t (a j) = t j) (i : X) : False := by
  have h := anti i
  rw [cs, atg] at h
  cases x : s i <;> cases y : t i <;> simp [x,y] at h

theorem no_diagonal_fixed (a c : X → X) (s t : X → Bool)
    (aa : ∀ j, a (a j) = j)
    (ss : ∀ j, s (a j) = s j)
    (tt : ∀ j, t (c j) = t j)
    (anti : ∀ j, (t j ^^ s (c j)) = !(s j ^^ t (a j)))
    (i : X) : a (c i) ≠ i := by
  intro h
  have eq : c i = a i := by
    calc
      _ = a (a (c i)) := (aa _).symm
      _ = a i := congrArg a h
  have tc := tt i
  rw [eq] at tc
  have u := anti i
  rw [eq, ss, tc] at u
  cases x : s i <;> cases y : t i <;> simp [x,y] at u

#print axioms no_fixed
#print axioms no_phase_log
#print axioms no_diagonal_fixed
end SignedRecord
