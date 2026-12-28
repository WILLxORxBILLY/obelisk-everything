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

theorem align {a b x y : S} (h : a ≠ b) (k : x ≠ y) :
    ∃ g : Equiv.Perm S, g a = x ∧ g b = y := by
  let e := Equiv.swap a x
  have ea : e a = x := Equiv.swap_apply_left _ _
  have xb : x ≠ e b := fun eq => h (e.injective (ea.trans eq))
  refine ⟨e.trans (Equiv.swap (e b) y), ?_, ?_⟩
  · change Equiv.swap (e b) y (e a) = x
    rw [ea,Equiv.swap_apply_of_ne_of_ne xb k]
  · exact Equiv.swap_apply_left _ _

/-- The diagonal is forced as well. No reversible update was stipulated. -/
theorem rule (f : S → S → S)
    (natural : ∀ g : Equiv.Perm S, ∀ x y, f (g x) (g y) = g (f x y))
    {a b : S} (ne : a ≠ b) (eq : f a b = f b a) :
    (∀ x y : S, x ≠ y → Third x y (f x y)) ∧
    (∀ x : S, f x x = x) ∧ (∀ x y : S, f x (f x y) = y) := by
  have distinct : ∀ x y : S, x ≠ y → Third x y (f x y) := by
    intro x y xy
    obtain ⟨g,ga,gb⟩ := align ne xy
    apply reversal f natural xy
    rw [← ga,← gb,natural,natural,eq]
  have diag : ∀ x : S, f x x = x := by
    intro x
    by_contra hx
    let z := f x (f x x)
    have h := distinct x (f x x) (Ne.symm hx)
    have e : Equiv.swap (f x x) z x = x :=
      Equiv.swap_apply_of_ne_of_ne (Ne.symm hx) h.1.symm
    have h' := natural (Equiv.swap (f x x) z) x x
    rw [e,Equiv.swap_apply_left] at h'
    exact h.2.1 h'.symm
  refine ⟨distinct,diag,?_⟩
  intro x y
  by_cases h : x = y
  · subst y
    rw [diag,diag]
  obtain ⟨za,zb,C⟩ := distinct x y h
  have h' := distinct x (f x y) za.symm
  rcases C (f x (f x y)) with u | u | u
  · exact (h'.1 u).elim
  · exact u
  · exact (h'.2.1 u).elim

/-- Derived comparison identity with a third probe. -/
theorem answer {a b z : S} (ne : a ≠ b) (hz : Record a b z) (t : S) :
    (z ≠ t) ↔ ((a ≠ t) ↔ ¬ (b ≠ t)) := by
  obtain ⟨za,zb,H⟩ := (three ne).mp hz
  rcases H t with rfl|rfl|rfl
  · simp [ne.symm,za]
  · simp [ne,zb]
  · simp [za.symm,zb.symm]

/-- Distinguish the two inequality answers at the same probe. -/
def Diff (a b t : S) : Prop := ((a ≠ t) ↔ ¬ (b ≠ t))

theorem support {a b : S} (ne : a ≠ b) (t : S) :
    Diff a b t ↔ t = a ∨ t = b := by
  by_cases u : t = a
  · subst t
    simp [Diff,ne.symm]
  by_cases v : t = b
  · subst t
    simp [Diff,ne]
  simp [Diff,u,v,Ne.symm u,Ne.symm v]

/-- The exact record of a change retains the unordered pair. -/
theorem recover {a b x y : S} (ne : a ≠ b) :
    (∀ t, Diff x y t ↔ Diff a b t) ↔
      ((x = a ∧ y = b) ∨ (x = b ∧ y = a)) := by
  constructor
  · intro h
    have xy : x ≠ y := by
      intro e
      subst y
      have k := (h a).mpr ((support ne a).mpr (Or.inl rfl))
      simp [Diff] at k
    have u := (support ne x).mp ((h x).mp ((support xy x).mpr (Or.inl rfl)))
    have v := (support ne y).mp ((h y).mp ((support xy y).mpr (Or.inr rfl)))
    rcases u with u | u <;> rcases v with v | v
    · exact False.elim (xy (u.trans v.symm))
    · exact Or.inl ⟨u,v⟩
    · exact Or.inr ⟨u,v⟩
    · exact False.elim (xy (u.trans v.symm))
  · rintro (⟨rfl,rfl⟩|⟨rfl,rfl⟩) t
    · exact Iff.rfl
    · rw [support ne.symm,support ne,or_comm]

/-- No symmetry postulate on a response rule is used here. -/
theorem represented {a b z : S} (ne : a ≠ b) :
    (∀ t, (z ≠ t) ↔ Diff a b t) ↔ Third a b z := by
  constructor
  · intro h
    refine ⟨(h a).mpr ((support ne a).mpr (Or.inl rfl)),
      (h b).mpr ((support ne b).mpr (Or.inr rfl)),fun t => ?_⟩
    by_cases e : t = z
    · exact Or.inr (Or.inr e)
    exact or_assoc.mp (Or.inl ((support ne t).mp ((h t).mp (Ne.symm e))))
  · intro u t
    exact answer ne ((three ne).mpr u) t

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
#print axioms align
#print axioms rule
#print axioms answer
#print axioms support
#print axioms recover
#print axioms represented
#print axioms all_four
end Anonymous
