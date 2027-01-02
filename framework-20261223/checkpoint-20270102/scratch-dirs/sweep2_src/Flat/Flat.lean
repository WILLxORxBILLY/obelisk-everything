import Overlap

/-! The Blank Cone Theorem. If a single history and its entire future
have no observed comparisons, a coarsest compatible partition exists
exactly when each ordered question pair has at most one observed value
over all histories. This remains true if the cone carries observations
that have no opposite anywhere. -/
namespace ChangeQuestion.Flat
open Merge Return Record Conflict Boundary Overlap
set_option autoImplicit false

variable {Q : Type} (E : Data Q) {u v : List Q} {d : Nat}

def Flat (E : Data Q) := ∀ p q, ¬ Opposite E p q

def Blank (E : Data Q) (v : List Q) := ∀ w i j b, ¬ E (v ++ w) i j b

def Quiet (E : Data Q) (v : List Q) := ∀ w z, ¬ Opposite E z (v ++ w)

theorem blank_quiet (h : Blank E v) : Quiet E v := by
  rintro w z ⟨i,j,⟨_,a⟩|⟨_,a⟩⟩ <;> exact h _ _ _ _ a

theorem bounded_blank (h : Depth E d) : ∃ v, Blank E v := by
  by_cases e : Nonempty Q
  · obtain ⟨i⟩ := e
    refine ⟨List.replicate (d+1) i,?_⟩
    intro w j k b t
    have le := h _ _ _ _ t
    rw [List.length_append,List.length_replicate] at le
    omega
  · exact ⟨[],fun _ i _ _ _ => e ⟨i⟩⟩

theorem opposite_reverse (h : Opposite E u v) : Opposite E v u := by
  obtain ⟨i,j,⟨a,b⟩|⟨a,b⟩⟩ := h
  · exact ⟨i,j,.inr ⟨b,a⟩⟩
  · exact ⟨i,j,.inl ⟨b,a⟩⟩

theorem local_consistency {S : Type} {M : Machine Q S} {s : S} (h : Reads E M s) :
    ∀ w i j, E w i j true → ¬ E w i j false := by
  intro w i j a b
  exact Bool.noConfusion ((h _ _ _ _ a).symm.trans (h _ _ _ _ b))

/-- The realizing instrument may depend on u. -/
theorem bridge (ok : ∀ w i j, E w i j true → ¬ E w i j false)
    (h : Quiet E v) (u : List Q) : Can E u v := by
  apply Classical.byContradiction
  intro ng
  have a : Apart E u v := ng
  by_cases l : List.IsPrefix u v
  · obtain ⟨r,rfl⟩ := l
    obtain ⟨w,n,k,e⟩ := (nested_apart E ok u r).mp a
    cases n with
    | zero => omega
    | succ n =>
      apply h (power r n ++ w) (u ++ w)
      simpa only [power_succ,List.append_assoc] using e
  by_cases g : List.IsPrefix v u
  · obtain ⟨r,rfl⟩ := g
    obtain ⟨w,n,_,e⟩ := (nested_apart E ok v r).mp (apart_reverse E a)
    exact h w _ (opposite_reverse E e)
  obtain ⟨w,e⟩ := (incomparable_apart E ok l g).mp a
  exact h w _ e

theorem all_together : Fits E (fun _ _ => True) ↔ Flat E := by
  rw [criterion]
  constructor
  · rintro no p q ⟨i,j,⟨a,b⟩|⟨a,b⟩⟩
    · exact no ⟨p,q,i,j,.base trivial,a,b⟩
    · exact no ⟨q,p,i,j,.base trivial,b,a⟩
  · rintro flat ⟨p,q,i,j,_,a,b⟩
    exact flat p q ⟨i,j,.inl ⟨a,b⟩⟩

/-- The one-future condition can be tested directly on ordered pairs. -/
theorem by_pair :
    Flat E ↔ ∀ p q i j a b, E p i j a → E q i j b → a = b := by
  constructor
  · intro flat p q i j a b f g
    cases a <;> cases b
    · rfl
    · exact (flat p q ⟨i,j,.inr ⟨f,g⟩⟩).elim
    · exact (flat p q ⟨i,j,.inl ⟨f,g⟩⟩).elim
    · rfl
  · rintro common p q ⟨i,j,⟨a,b⟩|⟨a,b⟩⟩ <;>
      exact Bool.noConfusion (common p q i j _ _ a b)

theorem quiet_iff (h : Quiet E v) : Greatest E ↔ Flat E := by
  constructor
  · rintro ⟨S,M,s,r,f⟩
    have ready (p : List Q) := (f p v).mpr (bridge E (local_consistency E r) h p)
    apply (all_together E).mp
    exact ⟨_,M,s,r,fun p q _ => same_trans M (ready p) (same_symm M (ready q))⟩
  · intro flat
    obtain ⟨S,M,s,r,h⟩ := (all_together E).mpr flat
    exact ⟨_,M,s,r,fun p q => ⟨fun e => ⟨_,M,s,r,e⟩,fun _ => h p q trivial⟩⟩

theorem blank_iff (h : Blank E v) : Greatest E ↔ Flat E :=
  quiet_iff E (blank_quiet E h)

theorem bounded_iff (bound : Depth E d) : Greatest E ↔ Flat E := by
  obtain ⟨v,h⟩ := bounded_blank E bound
  exact blank_iff E h

/-- A nontrivial coarsest partition requires opposite evidence arbitrarily
far below every prefix. The two observations need not lie in the same cone. -/
theorem everywhere (g : Greatest E) (n : ¬ Flat E) (v : List Q) :
    ∃ w z, Opposite E z (v ++ w) := by
  apply Classical.byContradiction
  intro no
  exact n ((quiet_iff E (v := v) (fun w z h => no ⟨w,z,h⟩)).mp g)

/-- Identity of all possible merger families with and without the extra
requirement of immediate repetition, when the diagonal data allow it. -/
theorem repeat_mergers (diag : ∀ p i, ¬ E p i i true) (H : Links Q) :
    Fits E H ↔
    ∃ (S : Type) (M : Machine Q S) (s : S), Reads E M s ∧
      (∀ u v, H u v → Same M (go M s u) (go M s v)) ∧
      ∀ i p, M.answer i (M.step i p) = M.answer i p := by
  rw [criterion,Conflict.repeatable]
  exact ⟨fun f => ⟨f,diag⟩,And.left⟩

/-- The very same compatible pairs can be merged under immediate repetition. -/
theorem repeat_pair (diag : ∀ p i, ¬ E p i i true) (u v : List Q) :
    Can E u v ↔
    ∃ (S : Type) (M : Machine Q S) (s : S), Reads E M s ∧
      Same M (go M s u) (go M s v) ∧ ∀ i p, M.answer i (M.step i p) = M.answer i p := by
  constructor
  · rintro ⟨S,M,s,r,same⟩
    have fits : Fits E (Pair u v) := by
      refine ⟨_,M,s,r,?_⟩
      rintro _ _ ⟨rfl,rfl⟩
      exact same
    obtain ⟨T,N,t,o,f,d⟩ := (repeat_mergers E diag _).mp fits
    exact ⟨T,N,t,o,f u v ⟨rfl,rfl⟩,d⟩
  · rintro ⟨S,M,s,r,f,_⟩
    exact ⟨S,M,s,r,f⟩

theorem repeat_greatest (diag : ∀ p i, ¬ E p i i true) :
    Greatest E ↔
    ∃ (S : Type) (M : Machine Q S) (s : S), Reads E M s ∧
      (∀ u v, Same M (go M s u) (go M s v) ↔ Can E u v) ∧
      ∀ i p, M.answer i (M.step i p) = M.answer i p := by
  constructor
  · rintro ⟨S,M,s,r,f⟩
    have fits : Fits E (Can E) := ⟨_,M,s,r,fun u v => (f u v).mpr⟩
    obtain ⟨T,N,t,o,h,d⟩ := (repeat_mergers E diag _).mp fits
    exact ⟨T,N,t,o,fun u v => ⟨fun e => ⟨_,N,t,o,e⟩,h u v⟩,d⟩
  · rintro ⟨S,M,s,r,f,_⟩
    exact ⟨_,M,s,r,f⟩

end ChangeQuestion.Flat
#print axioms ChangeQuestion.Flat.blank_quiet
#print axioms ChangeQuestion.Flat.bounded_blank
#print axioms ChangeQuestion.Flat.opposite_reverse
#print axioms ChangeQuestion.Flat.local_consistency
#print axioms ChangeQuestion.Flat.bridge
#print axioms ChangeQuestion.Flat.all_together
#print axioms ChangeQuestion.Flat.by_pair
#print axioms ChangeQuestion.Flat.quiet_iff
#print axioms ChangeQuestion.Flat.blank_iff
#print axioms ChangeQuestion.Flat.bounded_iff
#print axioms ChangeQuestion.Flat.everywhere
#print axioms ChangeQuestion.Flat.repeat_mergers
#print axioms ChangeQuestion.Flat.repeat_pair
#print axioms ChangeQuestion.Flat.repeat_greatest
