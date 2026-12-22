import Std
/- The cyclic labels below are coordinates on the classified table.
The minimality argument is in README.md and the independent exhaustive audit. -/
namespace Obelisk.MinimumNine
abbrev Slot := Fin 9
def go (i : Slot) : Slot := ⟨(i.val+1)%9, Nat.mod_lt _ (by decide)⟩
def back (i : Slot) : Slot := ⟨(i.val+8)%9, Nat.mod_lt _ (by decide)⟩
def live (i j : Slot) : Bool := decide (i ≠ j ∧ go i ≠ j ∧ back i ≠ j)
def row (x : Slot) := List.ofFn (live x)
def triple (i j k : Slot) := live i j &&
  (List.finRange 9).all fun p => (live i p ^^ live j p) == live k p
def third (i : Slot) := go (go (go i))
def reflect (i : Slot) : Slot := ⟨(9-i.val)%9, Nat.mod_lt _ (by decide)⟩
set_option maxRecDepth 8192
set_option maxHeartbeats 4000000

theorem separated : ∀ i j : Slot, row i = row j → i = j := by decide
theorem partners : ∀ i j k : Slot, triple i j k = true ↔
    (j = third i ∧ k = third (third i)) ∨ (k = third i ∧ j = third (third i)) := by
  decide
theorem silent_choice : ∀ i j : Slot, i ≠ j → live i j = false →
    ∀ k, k ≠ i → live j k = false → j ≠ k →
      (j = go i ∧ k = go j) ∨ (j = back i ∧ k = back j) := by decide

theorem no_fixed : ∀ i, third i ≠ i ∧ third (third (third i)) = i := by decide

theorem mirror : (∀ i j, live (reflect i) (reflect j) = live i j) ∧
    reflect 0 = 0 ∧ reflect (go 0) = back 0 ∧ reflect (back 0) = go 0 := by decide
theorem no_direction (f : Slot → Slot) (equiv : ∀ i, f (reflect i) = reflect (f i))
    (neighbor : f 0 = go 0 ∨ f 0 = back 0) : False := by
  have h := equiv 0
  rw [mirror.2.1] at h
  rcases neighbor with a|a <;> rw [a] at h <;> contradiction

/-- A triangle of mutually silent points creates duplicated rows when
each is silent exactly on the triangle, even if arbitrary extra points exist. -/
theorem duplicate {X : Type} (B : X → X → Bool)
    (sep : ∀ x y, (∀ z, B x z = B y z) → x = y)
    {x y z : X} (ne : x ≠ y)
    (p : ∀ w, B x w = false ↔ w = x ∨ w = y ∨ w = z)
    (q : ∀ w, B y w = false ↔ w = x ∨ w = y ∨ w = z) : False := by
  apply ne
  apply sep
  intro w
  have same := (p w).trans (q w).symm
  cases h : B x w <;> cases g : B y w <;> simp_all

end Obelisk.MinimumNine
#print axioms Obelisk.MinimumNine.partners
#print axioms Obelisk.MinimumNine.silent_choice
#print axioms Obelisk.MinimumNine.no_fixed
#print axioms Obelisk.MinimumNine.no_direction
#print axioms Obelisk.MinimumNine.duplicate
