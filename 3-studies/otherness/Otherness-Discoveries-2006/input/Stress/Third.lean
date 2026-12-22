import Mathlib.Logic.Equiv.Basic

/-! No finiteness, linear algebra, clock, and no operation on all pairs.
Only one unordered pair and a single output in the input type are used. -/
namespace Anonymous
open scoped Classical
set_option autoImplicit false
variable {S : Type*}

/-- Any bijection preserving the unordered input fixes the result. -/
def Record (a b z : S) : Prop :=
  ∀ g : Equiv.Perm S, (g a = a ∧ g b = b) ∨ (g a = b ∧ g b = a) → g z = z

def Third (a b z : S) : Prop :=
  z ≠ a ∧ z ≠ b ∧ ∀ t, t = a ∨ t = b ∨ t = z

theorem three {a b z : S} (ne : a ≠ b) :
    Record a b z ↔ Third a b z := by
  constructor
  · intro h
    have k := h (Equiv.swap a b) (Or.inr ⟨Equiv.swap_apply_left _ _,Equiv.swap_apply_right _ _⟩)
    have za : z ≠ a := by
      rintro rfl
      rw [Equiv.swap_apply_left] at k
      exact ne k.symm
    have zb : z ≠ b := by
      rintro rfl
      rw [Equiv.swap_apply_right] at k
      exact ne k
    refine ⟨za,zb,fun t => ?_⟩
    by_cases ha : t = a
    · exact Or.inl ha
    by_cases hb : t = b
    · exact Or.inr (Or.inl hb)
    have hh := h (Equiv.swap z t) (Or.inl
      ⟨Equiv.swap_apply_of_ne_of_ne za.symm (Ne.symm ha),
       Equiv.swap_apply_of_ne_of_ne zb.symm (Ne.symm hb)⟩)
    rw [Equiv.swap_apply_left] at hh
    exact Or.inr (Or.inr hh)
  · rintro ⟨za,zb,cover⟩ g pair
    rcases cover (g z) with h|h|h
    · rcases pair with ⟨u,_⟩|⟨_,v⟩
      · exact (za (g.injective (h.trans u.symm))).elim
      · exact (zb (g.injective (h.trans v.symm))).elim
    · rcases pair with ⟨_,v⟩|⟨u,_⟩
      · exact (zb (g.injective (h.trans v.symm))).elim
      · exact (za (g.injective (h.trans u.symm))).elim
    · exact h

theorem unique {a b z t : S} (h : a ≠ b) (hz : Record a b z) (ht : Record a b t) :
    t = z := by
  obtain ⟨ta,tb,_⟩ := (three h).mp ht
  exact (((three h).mp hz).2.2 t).resolve_left ta |>.resolve_left tb

/-- One observed agreement between reversed inputs suffices. -/
theorem reversal (f : S → S → S)
    (natural : ∀ g : Equiv.Perm S, ∀ x y, f (g x) (g y) = g (f x y))
    {a b : S} (ne : a ≠ b) (eq : f a b = f b a) : Third a b (f a b) := by
  apply (three ne).mp
  intro g pair
  rw [← natural]
  rcases pair with ⟨u,v⟩|⟨u,v⟩
  · rw [u,v]
  · rw [u,v,eq]

/-- Derived comparison identity with a third probe. -/
theorem answer {a b z : S} (ne : a ≠ b) (hz : Record a b z) (t : S) :
    (z ≠ t) ↔ ((a ≠ t) ↔ ¬ (b ≠ t)) := by
  obtain ⟨za,zb,H⟩ := (three ne).mp hz
  rcases H t with rfl|rfl|rfl
  · simp [ne.symm,za]
  · simp [ne,zb]
  · simp [za.symm,zb.symm]

/-- The three concrete comparison rows, in the order of their three probes. -/
abbrev Row := Bool × Bool × Bool
def add (x y : Row) : Row := (xor x.1 y.1,xor x.2.1 y.2.1,xor x.2.2 y.2.2)
def A : Row := (false,true,true)
def B : Row := (true,false,true)
def C : Row := (true,true,false)
def O : Row := (false,false,false)
def responses : List Row := [O,A,B,C]
theorem all_four :
    responses.Nodup ∧ add A B = C ∧ add A A = O ∧
    (responses.all fun x => responses.all fun y => responses.contains (add x y)) ∧
    (responses.all fun x => add x (add x A) = A) := by decide +kernel

#print axioms three
#print axioms unique
#print axioms reversal
#print axioms answer
#print axioms all_four
end Anonymous
