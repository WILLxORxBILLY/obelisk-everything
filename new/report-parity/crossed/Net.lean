import Future

/-!
For a complete alphabet of transpositions, injective lifts satisfying
F19 on unsigned letters depend only on word length and the permutation
of the sites. Words run in chronological order. The site and state
types need not be finite, and the actions need not be surjective.
-/
namespace Net
open Future
set_option autoImplicit false

structure Edge (I : Type) where
  i : I
  j : I
  ne : i ≠ j

variable {I X : Type} [DecidableEq I]

def rev (a : Edge I) : Edge I := ⟨a.j,a.i,a.ne.symm⟩

def swap (a : Edge I) (r : I) : I :=
  if r = a.i then a.j else if r = a.j then a.i else r

theorem inv (a : Edge I) (r : I) : swap a (swap a r) = r := by
  have := a.ne
  unfold swap
  grind

theorem inj (a : Edge I) : Function.Injective (swap a) := by
  intro x y h
  rw [← inv a x,← inv a y,h]

theorem reverse (a : Edge I) (r : I) : swap (rev a) r = swap a r := by
  have := a.ne
  unfold swap rev
  grind

def act (a b : Edge I) : Edge I :=
  ⟨swap a b.i,swap a b.j,fun e => b.ne (inj a e)⟩

theorem twice (a b : Edge I) : act a (act a b) = b := by
  simp [act,inv]

theorem crossed (a b : Edge I) (r : I) :
    swap a (swap b r) = swap (act a b) (swap a r) := by
  have eq (u v : I) : swap a u = swap a v ↔ u = v := ⟨fun h => inj a h,congrArg _⟩
  change swap a (swap b r) =
    if swap a r = swap a b.i then swap a b.j else
      if swap a r = swap a b.j then swap a b.i else swap a r
  simp only [eq]
  by_cases h : r = b.i <;> by_cases k : r = b.j <;> simp [swap,h,k,b.ne.symm]

structure Action (I X : Type) [DecidableEq I] where
  step : Edge I → X → X
  symm : ∀ a x, step (rev a) x = step a x
  inj : ∀ a, Function.Injective (step a)
  cross : ∀ a b x, step a (step b x) = step (act a b) (step a x)

namespace Action
variable (A : Action I X)

theorem central (a b : Edge I) (x : X) :
    A.step a (A.step a (A.step b x)) = A.step b (A.step a (A.step a x)) := by
  rw [A.cross a b,A.cross a (act a b),twice]

theorem conjugate (a b : Edge I) (x : X) :
    A.step (act a b) (A.step (act a b) x) = A.step b (A.step b x) := by
  apply A.inj a
  rw [A.cross a (act a b),A.cross a (act a b),twice,A.central]

private theorem pivot (i j k : I) (ij : i ≠ j) (ik : i ≠ k) (x : X) :
    A.step ⟨i,j,ij⟩ (A.step ⟨i,j,ij⟩ x) = A.step ⟨i,k,ik⟩ (A.step ⟨i,k,ik⟩ x) := by
  by_cases e : j = k
  · subst k
    rfl
  have h := A.conjugate ⟨j,k,e⟩ ⟨i,j,ij⟩ x
  simpa [act,swap,ij,ik] using h.symm

/-- One common central square, derived without inverse actions. -/
theorem square (a b : Edge I) (x : X) :
    A.step a (A.step a x) = A.step b (A.step b x) := by
  by_cases e : a.i = b.i
  · obtain ⟨i,j,ij⟩ := a
    obtain ⟨k,l,kl⟩ := b
    change i = k at e
    subst k
    exact A.pivot i j l ij kl x
  · rw [A.pivot a.i a.j b.i a.ne e x,A.pivot b.i b.j a.i b.ne (Ne.symm e) x]
    exact ((congrArg (A.step (rev ⟨a.i,b.i,e⟩)) (A.symm ⟨a.i,b.i,e⟩ x)).trans
      (A.symm _ _)).symm

private theorem collision (a b : Edge I) (r : I) (ha : swap a r ≠ r)
    (hb : swap b r ≠ r) (hc : swap (act a b) r ≠ r) : b = a ∨ b = rev a := by
  have m : swap b (swap a r) ≠ swap a r := by
    intro h
    have p := crossed a b (swap a r)
    rw [h,inv] at p
    exact hc p.symm
  obtain ⟨i,j,ij⟩ := a
  obtain ⟨k,l,kl⟩ := b
  simp only [swap,rev,Edge.mk.injEq] at *
  grind

/-- Either the touching letter meets its twin, or an F19 move puts a
letter fixing r first and a letter moving r second. -/
private theorem slide (a b : Edge I) (r : I) (ha : swap a r ≠ r) :
    (b = a ∨ b = rev a) ∨
      ∃ c d : Edge I, swap c r = r ∧ swap d r ≠ r ∧
        (∀ i, swap b (swap a i) = swap d (swap c i)) ∧
        ∀ x, A.step b (A.step a x) = A.step d (A.step c x) := by
  by_cases hb : swap b r = r
  · refine .inr ⟨b,act b a,hb,?_,crossed b a,A.cross b a⟩
    have h := crossed b a r
    rw [hb] at h
    intro eq
    exact ha (Net.inj b ((h.trans eq).trans hb.symm))
  by_cases hc : swap (act a b) r = r
  · refine .inr ⟨act a b,a,hc,ha,?_,?_⟩
    · intro i
      rw [crossed a (act a b),twice]
    · intro x
      rw [A.cross a (act a b),twice]
  exact .inl (collision a b r ha hb hc)

/-- A closed path of a single moved site suffices to extract a double. -/
theorem extract (r : I) (a : Edge I) (w : List (Edge I))
    (ha : swap a r ≠ r) (back : run swap w (swap a r) = r) :
    ∃ t : List (Edge I), t.length + 2 = (a :: w).length ∧
      (∀ i, run swap (a :: w) i = run swap t i) ∧
      ∀ d x, run A.step (a :: w) x = run A.step t (A.step d (A.step d x)) := by
  induction w generalizing a with
  | nil => exact (ha back).elim
  | cons b w ih =>
    change run swap w (swap b (swap a r)) = r at back
    rcases A.slide a b r ha with eq | ⟨c,d,hc,hd,p,q⟩
    · have e : ∀ i, swap b i = swap a i := by
        rcases eq with rfl|rfl
        · exact fun _ => rfl
        · exact Net.reverse _
      have s : ∀ x, A.step b x = A.step a x := by
        rcases eq with rfl|rfl
        · exact fun _ => rfl
        · exact A.symm _
      refine ⟨w,rfl,?_,?_⟩
      · intro i
        change run swap w (swap b (swap a i)) = _
        rw [e,inv]
      · intro d x
        change run A.step w (A.step b (A.step a x)) = _
        rw [s,A.square a d]
    · rw [p,hc] at back
      obtain ⟨t,len,perm,step⟩ := ih d hd back
      refine ⟨c :: t,congrArg Nat.succ len,?_,?_⟩
      · intro i
        change run swap w (swap b (swap a i)) = run swap t (swap c i)
        rw [p]
        exact perm (swap c i)
      · intro e x
        change run A.step w (A.step b (A.step a x)) =
          run A.step t (A.step c (A.step e (A.step e x)))
        rw [q,← A.central]
        exact step e (A.step c x)

private theorem shorten (a : Edge I) (w : List (Edge I))
    (h : ∀ i, run swap (a :: w) i = i) :
    ∃ t : List (Edge I), t.length + 2 = (a :: w).length ∧
      (∀ i, run swap t i = i) ∧
      ∀ d x, run A.step (a :: w) x = run A.step t (A.step d (A.step d x)) := by
  have ne : swap a a.i ≠ a.i := by simp [swap,a.ne.symm]
  obtain ⟨t,len,p,s⟩ := A.extract a.i a w ne (h a.i)
  exact ⟨t,len,fun i => (p i).symm.trans (h i),s⟩

/-- Compare loops by shortening both by the same double. -/
theorem loops (u v : List (Edge I)) (len : u.length = v.length)
    (hu : ∀ i, run swap u i = i) (hv : ∀ i, run swap v i = i)
    (x : X) : run A.step u x = run A.step v x := by
  match u,v with
  | [],[] => rfl
  | [],_::_ | _::_,[] => simp at len
  | a::u,b::v =>
    obtain ⟨s,ls,ps,qs⟩ := A.shorten a u hu
    obtain ⟨t,lt,pt,qt⟩ := A.shorten b v hv
    rw [qs a,qt a]
    exact loops s t (by omega) ps pt _
termination_by u.length
decreasing_by omega

theorem word_injective (w : List (Edge I)) : Function.Injective (run A.step w) := by
  induction w with
  | nil => exact fun _ _ e => e
  | cons a w ih => exact fun _ _ e => A.inj a (ih e)

theorem undo (w : List (Edge I)) (i : I) : run swap w.reverse (run swap w i) = i := by
  induction w generalizing i with
  | nil => rfl
  | cons a w ih =>
    rw [List.reverse_cons,run_append]
    change swap a (run swap w.reverse (run swap w (swap a i))) = i
    rw [ih,inv]

/-- The permutation and length suffice for every such action. -/
theorem agree (u v : List (Edge I)) (len : u.length = v.length)
    (same : ∀ i, run swap u i = run swap v i) (x : X) :
    run A.step u x = run A.step v x := by
  apply A.word_injective v.reverse
  rw [← run_append,← run_append]
  exact A.loops _ _ (by simp [len]) (fun i => by rw [run_append,same,undo])
    (fun i => by rw [run_append,undo]) x

#print axioms central
#print axioms conjugate
#print axioms square
#print axioms extract
#print axioms loops
#print axioms word_injective
#print axioms undo
#print axioms agree
end Action

/-- The ordinary site action sees the permutation. -/
def sites (I : Type) [DecidableEq I] : Action I I where
  step := swap
  symm := reverse
  inj := inj
  cross := crossed

/-- An injective action ignoring all labels can still see the length. -/
def count (I : Type) [DecidableEq I] : Action I Nat where
  step _ := Nat.succ
  symm _ _ := rfl
  inj _ := fun _ _ e => Nat.succ.inj e
  cross _ _ _ := rfl

theorem counts (w : List (Edge I)) (k : Nat) :
    run (count I).step w k = k + w.length := by
  induction w generalizing k with
  | nil => rfl
  | cons a w ih =>
    change run (count I).step w (k+1) = _
    rw [ih,List.length_cons]
    omega

/-- These two invariants are jointly exact across the class of actions.
A particular action may identify further words. -/
theorem universal (u v : List (Edge I)) :
    (∀ (X : Type) (A : Action I X) (x : X), run A.step u x = run A.step v x) ↔
      u.length = v.length ∧ ∀ i, run swap u i = run swap v i := by
  constructor
  · intro h
    refine ⟨?_,h I (sites I)⟩
    have e := h Nat (count I) 0
    simpa only [counts,Nat.zero_add] using e
  · rintro ⟨len,same⟩ X A x
    exact A.agree u v len same x

#print axioms counts
#print axioms universal
end Net
