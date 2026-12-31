import Std

/- A position i may use the destination of position j. Only the successor
   of the final position visits the marked dart. Positions of the same
   junction may be interspersed in this linear order. -/
namespace Order
abbrev Menu := Nat → Nat → Prop
def avoids (R : Menu) (N i : Nat) : Nat → Prop
 | 0 => True
 | n+1 => ∃ j, R i j ∧ j+1 < N ∧ avoids R N (j+1) n

def upper (R : Menu) (N : Nat) := ∀ i j, i < N → j < N → R i j → i ≤ j

theorem cost {R : Menu} {N : Nat} (ok : upper R N) {i n : Nat}
    (b : i < N) (p : avoids R N i n) : i+n < N := by
  induction n generalizing i with
  | zero => exact b
  | succ k ih =>
    obtain ⟨j,r,t,q⟩ := p
    have h := ih t q
    have x := ok i j b (by omega) r
    omega

theorem trap {R : Menu} {N : Nat} (diag : ∀ i, i < N → R i i)
    {i j : Nat} (b : i < N) (r : R i j) (h : j < i) (n : Nat) :
    ∀ t, j < t → t ≤ i → avoids R N t n := by
  induction n with
  | zero => exact fun _ _ _ => True.intro
  | succ k ih =>
    intro t l u
    by_cases e : t = i
    · subst t
      exact ⟨j,r,by omega,ih _ (by omega) (by omega)⟩
    · exact ⟨t,diag _ (by omega),by omega,ih _ (by omega) (by omega)⟩

theorem exactMenu (R : Menu) (N : Nat) (diag : ∀ i, i < N → R i i) :
    (∀ i, i < N → ¬ avoids R N i N) ↔ upper R N := by
  constructor
  · intro no i j b _ r
    apply Classical.byContradiction
    intro h
    exact no i b (trap diag b r (by omega) N i (by omega) (by omega))
  · intro ok i b p
    have := cost ok b p
    omega

-- Any second bijective routing in this upper menu has to be identical.
theorem rigid {R : Menu} {N : Nat} (ok : upper R N)
    (g : Nat → Nat) (allowed : ∀ i, i < N → g i < N ∧ R i (g i))
    (onto : ∀ j, j < N → ∃ i, i < N ∧ g i = j) :
    ∀ i, i < N → g i = i := by
  intro i
  induction i using Nat.strongRecOn with
  | ind i ih =>
    intro hi
    obtain ⟨j,hj,e⟩ := onto i hi
    have h := ok j (g j) hj (allowed j hj).1 (allowed j hj).2
    have : j = i := by
      apply Classical.byContradiction
      intro hne
      have := ih j (by omega) hj
      omega
    rw [this] at e
    exact e

-- A repeated unpaid complete-state return witnesses all finite delays.
theorem bounce {A : Type} (r : A → A → Prop) (x y : A)
    (u : r x y) (v : r y x) :
    ∃ w : Nat → A, w 0 = x ∧ ∀ i, r (w i) (w (i+1)) := by
  refine ⟨fun i => if i%2 = 0 then x else y,rfl,?_⟩
  intro i
  by_cases h : i%2 = 0
  · simp only [if_pos h, if_neg (show (i+1)%2 ≠ 0 by omega)]
    exact u
  · simp only [if_neg h, if_pos (show (i+1)%2 = 0 by omega)]
    exact v

#print axioms cost
#print axioms trap
#print axioms exactMenu
#print axioms rigid
#print axioms bounce
end Order
