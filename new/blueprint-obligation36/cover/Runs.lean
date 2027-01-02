import Std

namespace EqualRuns
variable {S A : Type}

/-- One addressed turn per index. Equal receipts require the touched old
    value in the split realization to be the shared old value. -/
structure Blind (T : A → S → S) (x : S) (side : Nat → Bool) (op : Nat → A) where
  joined : Nat → S
  split : Nat → Bool → S
  start : ∀ i, split 0 i = x
  hit : ∀ n, split n (side n) = joined n
  execute : ∀ n, joined (n+1) = T (op n) (joined n)
  copy : ∀ n i, split (n+1) i = if i = side n then T (op n) (split n i) else split n i

variable {T : A → S → S} {x : S} {side : Nat → Bool} {op : Nat → A}

theorem Blind.after (r : Blind T x side op) (n : Nat) :
    r.split (n+1) (side n) = r.joined (n+1) := by
  rw [r.copy,ite_eq_left rfl,r.hit,r.execute]

theorem Blind.away (r : Blind T x side op) (n : Nat) :
    ∀ i, i ≠ side n → r.split (n+1) i = x := by
  induction n with
  | zero =>
    intro i h
    rw [r.copy,ite_eq_right h,r.start]
  | succ j ih =>
    intro i h
    rw [r.copy,ite_eq_right h]
    by_cases k : i = side j
    · have h' : side (j+1) ≠ side j := by
        intro eq
        exact h (k.trans eq.symm)
      rw [k,r.after,←r.hit]
      exact ih _ h'
    · exact ih _ k

theorem Blind.switch (r : Blind T x side op) (n : Nat) (h : side n ≠ side (n+1)) :
    r.joined (n+1) = x := by
  rw [←r.hit]
  exact r.away _ _ (Ne.symm h)

theorem Blind.singleton (r : Blind T x side op) (n : Nat)
    (l : side n ≠ side (n+1)) (h : side (n+1) ≠ side (n+2)) :
    T (op (n+1)) x = x := by
  have e := r.switch (n+1) h
  rwa [r.execute,r.switch n l] at e

/-- Every required middle actor occurs as a one-command run. -/
theorem exposed (cover : ∃ u, T u x ≠ x)
    (triples : ∀ u, ∃ n, side n ≠ side (n+1) ∧ side (n+1) ≠ side (n+2) ∧ op (n+1) = u) :
    ¬ Nonempty (Blind T x side op) := by
  rintro ⟨r⟩
  obtain ⟨u,h⟩ := cover
  obtain ⟨n,left,right,eq⟩ := triples u
  exact h (eq ▸ r.singleton n left right)

def Four (T : A → S → S) : Prop := ∀ a x, T a (T a (T a (T a x))) = x

/-- A same-side pair u,v lies in a return u v^4 u^3.
    A different-side pair lies across two closed blocks u^4 and v^4. -/
theorem loops (h : Four T) (u v : A) (z : S) :
    T u (T u (T u (T v (T v (T v (T v (T u z))))))) = z ∧
    T v (T v (T v (T v (T u (T u (T u (T u z))))))) = z := by
  constructor
  · rw [h v,h u]
  · rw [h u,h v]

#print axioms Blind.after
#print axioms Blind.away
#print axioms Blind.switch
#print axioms Blind.singleton
#print axioms exposed
#print axioms loops
end EqualRuns
