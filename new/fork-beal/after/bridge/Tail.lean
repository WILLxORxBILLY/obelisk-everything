import Pull
/- Highest coordinate first. No acceptance test is required at a failed fix. -/
namespace Passage.Promise.Tail
set_option autoImplicit false
open scoped Classical
variable {X : Type}

noncomputable def rank (A : X → Prop) : List X → Nat
  | [] => 0
  | x :: xs => if A x then xs.length+1 else rank A xs

def Omits (A : X → Prop) (E : List X → Nat → Prop) (m : Nat) :=
  ∀ xs : List X, xs.length = m →
    (∃ i, E xs i) ∧ (∀ i, E xs i → i ≤ m ∧ i ≠ rank A xs)

def Hard (A : X → Prop) (E : List X → Nat → Prop) (m : Nat) (x : X) :=
  ¬ A x ∧ ∀ xs : List X, xs.length = m → ¬ E (x :: xs) (m+1)

theorem below {A : X → Prop} {E : List X → Nat → Prop} {m : Nat}
    (ok : Omits A E (m+1)) (x : X) (bad : Hard A E m x) :
    Omits A (fun xs => E (x :: xs)) m := by
  intro xs h
  obtain ⟨ex,b⟩ := ok (x :: xs) (by simp [h])
  refine ⟨ex,?_⟩
  intro i hi
  have ub := (b i hi).1
  have lo : i ≠ m+1 := fun eq => bad.2 xs h (eq ▸ hi)
  exact ⟨by omega,by simpa [rank,bad.1] using (b i hi).2⟩

theorem high {A : X → Prop} {E : List X → Nat → Prop} {m : Nat}
    (ok : Omits A E (m+1)) (x : X) (xs : List X)
    (h : xs.length = m) (e : E (x::xs) (m+1)) : ¬ A x := by
  intro a
  exact (ok _ (by simp [h] : (x::xs).length = m+1)).2 _ e |>.2
    (by simp [rank,a,h])

/-- A common sequence of at most m failed coordinates works for all x.
    The remaining lower coordinates are existential and may depend on x. -/
theorem advice (A : X → Prop) (m : Nat) (E : List X → Nat → Prop)
    (ok : Omits A E (m+1)) :
    ∃ t : List X, t.length ≤ m ∧ (∀ y ∈ t, ¬ A y) ∧
      ∀ x, ¬ A x ↔ ∃ xs : List X, xs.length + t.length = m ∧
        E (t ++ x :: xs) (m+1-t.length) := by
  induction m generalizing E with
  | zero =>
    refine ⟨[],by simp,by simp,?_⟩
    intro x
    constructor
    · intro hx
      obtain ⟨⟨i,hi⟩,b⟩ := ok [x] rfl
      have p := b i hi
      simp [rank,hx] at p
      have : i = 1 := by omega
      exact ⟨[],rfl,by subst i; exact hi⟩
    · rintro ⟨xs,h,e⟩
      exact high ok x xs h e
  | succ m ih =>
    by_cases miss : ∃ x, Hard A E (m+1) x
    · obtain ⟨a,ha⟩ := miss
      obtain ⟨t,len,neg,eq⟩ := ih _ (below ok a ha)
      refine ⟨a::t,by simp [len],?_,?_⟩
      · intro y hy
        rcases List.mem_cons.mp hy with rfl | h
        · exact ha.1
        exact neg y h
      intro x
      simpa only [List.length_cons,List.cons_append,Nat.add_succ,
        Nat.succ.injEq,Nat.succ_sub_succ_eq_sub] using eq x
    · refine ⟨[],by simp,by simp,?_⟩
      intro x
      constructor
      · intro neg
        by_contra no
        apply miss
        exact ⟨x,neg,fun xs h hx => no ⟨xs,h,hx⟩⟩
      · rintro ⟨xs,h,e⟩
        exact high ok x xs h e

#print axioms below
#print axioms high
#print axioms advice
end Passage.Promise.Tail
