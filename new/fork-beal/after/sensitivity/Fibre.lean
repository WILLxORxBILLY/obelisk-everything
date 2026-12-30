import Masked

namespace Passage.Promise.Fibre
set_option autoImplicit false
open scoped Classical
variable {T P : Type} {m d : Nat}

/-- A tag describes a possible upper rank. Only tags with a justified
    rank are required for the mark. E retains the certificate argument. -/
def Sound (A : Prop) (rank : T → Nat) (m : Nat) (E : T → Nat → P → Prop) :=
  ∀ t, (∃ j p, E t j p) ∧ ∀ j p, E t j p →
    j ≤ m ∧ j ≠ (if A then rank t else 0)

def Mark (rank : T → Nat) (E : T → Nat → P → Prop) :=
  ∃ t p, E t (rank t) p

variable {A : Prop} {r : T → Nat} {E : T → Nat → P → Prop}

theorem negative (ok : Sound A r m E) (h : Mark r E) : ¬ A := by
  rintro a
  obtain ⟨t,p,e⟩ := h
  exact (ok t).2 _ p e |>.2 (by simp [a])

theorem avoid (ok : Sound A r m E) (dead : ¬ A) (miss : ¬ Mark r E)
    (t : T) (j : Nat) (p : P) (e : E t j p) :
    1 ≤ j ∧ j ≤ m ∧ j ≠ r t := by
  have h := (ok t).2 j p e
  simp [dead] at h
  refine ⟨by omega,h.1,?_⟩
  rintro rfl
  exact miss ⟨t,p,e⟩

theorem two (ok : Sound A r 2 E) (dead : ¬ A) (miss : ¬ Mark r E)
    (t : T) (lo : 1 ≤ r t) (hi : r t ≤ 2) (j : Nat) :
    (∃ p, E t j p) ↔ j + r t = 3 := by
  constructor
  · rintro ⟨p,e⟩
    have h := avoid ok dead miss t j p e
    omega
  · intro h
    obtain ⟨i,p,e⟩ := (ok t).1
    have b := avoid ok dead miss t i p e
    have : j = i := by omega
    exact ⟨p,this.symm ▸ e⟩

def nilWord (d : Nat) : Word d := fun _ => false

/-- The accepting certificate at the origin is held fixed throughout
    the sign cube. The selected embedding may depend on its output. -/
theorem point (ok : Sound A r m E) (dead : ¬ A) (miss : ¬ Mark r E)
    (t : T) (one : r t = 1)
    (faces : ∀ i, 2 ≤ i → i ≤ m → ∃ f : Word d → T, f (nilWord d) = t ∧
      ∀ a, a ≠ nilWord d → r (f a) = i) :
    ∃ i p, ∃ f : Word d → T, 2 ≤ i ∧ i ≤ m ∧ f (nilWord d) = t ∧
      ∀ a, (E (f a) i p ↔ a = nilWord d) ∧ ((∃ q, E (f a) i q) ↔ a = nilWord d) := by
  obtain ⟨i,p,e⟩ := (ok t).1
  have b := avoid ok dead miss t i p e
  have lo : 2 ≤ i := by omega
  obtain ⟨f,h,l⟩ := faces i lo b.2.1
  refine ⟨i,p,f,lo,b.2.1,h,?_⟩
  intro a
  by_cases z : a = nilWord d
  · subst a
    rw [h]
    exact ⟨⟨fun _ => rfl,fun _ => e⟩,⟨fun _ => rfl,fun _ => ⟨p,e⟩⟩⟩
  have no (q : P) (v : E (f a) i q) : False :=
    (avoid ok dead miss (f a) i q v).2.2 (l a z).symm
  exact ⟨⟨fun v => (no p v).elim,fun h => (z h).elim⟩,
    ⟨fun ⟨q,v⟩ => (no q v).elim,fun h => (z h).elim⟩⟩

/-- No dependence of the positive ranks on a choice of certificate. -/
theorem unanimity {t : T} (s : ∃ j p, E t j p)
    (left : ∀ j p, E t j p → j = 1) (right : ∀ j p, E t j p → j = 2) : False := by
  obtain ⟨j,p,h⟩ := s
  have := left j p h
  have := right j p h
  omega

#print axioms negative
#print axioms avoid
#print axioms two
#print axioms point
#print axioms unanimity
end Passage.Promise.Fibre
