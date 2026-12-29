import Projection
open Preservation
open WhatIsCounted Bridge Projection Exhibits Cert_Retained

namespace Choice
def rev : List Act := [(b,a)]
abbrev values := holds modelD anchor start
abbrev futures := domain modelD anchor start
abbrev names := Past.SameFuture start act

theorem actual_rev : Allowed start act rev := by
  have r : ready start act [] (b,a) :=
    ⟨Nat.lt_succ_self _,Nat.zero_lt_succ _,by unfold act positive; decide⟩
  exact (runs_cons _ _ _).mpr ⟨r,Past.nilRuns _⟩

theorem same_information :
    values h = values rev ∧ futures h = futures rev := by
  have eq : values h = values rev := by
    funext x; apply propext
    change holds _ _ _ ([] ++ [(a,b)]) x ↔ holds _ _ _ ([] ++ [(b,a)]) x
    rw [added,added]
    exact or_congr Iff.rfl (iff_of_eq (congrArg (· = x) agrees.2.2.2.symm))
  exact ⟨eq,all_words _ _ _ eq⟩

-- A profile-labelled choice is adequate here if at least one realization
-- of that label is permitted and preserves the exact construction state.
def works (t : List Act) (q : P 2 × P 2) :=
  ∃ z : Act, label modelD anchor z = q ∧ Allowed start act (t ++ [z]) ∧ names t (t ++ [z])

theorem singleton {z : Act} (r : Allowed start act [z]) (q) :
    works [z] q ↔ label modelD anchor z = q := by
  constructor
  · rintro ⟨w,e,l,s⟩
    have g := (after_one _ modelD_valid.1 modelD_valid.2 anchor r w).mp ⟨l,s⟩
    exact g ▸ e
  · intro e
    exact ⟨z,e,(after_one _ modelD_valid.1 modelD_valid.2 anchor r z).mpr rfl⟩

theorem incompatible : ¬ ∃ q, works h q ∧ works rev q := by
  rintro ⟨q,l,r⟩
  have g := ((singleton actual.1 q).mp l).trans ((singleton actual_rev q).mp r).symm
  have f := congrArg (fun z => z.1 0) g
  exact Bool.noConfusion f

theorem no_selector {R : Type} (record : List Act → R) (eq : record h = record rev)
    (select : R → P 2 × P 2) :
    ¬ (works h (select (record h)) ∧ works rev (select (record rev))) := by
  rw [eq]
  exact fun g => incompatible ⟨_,g⟩

-- The weaker goal alone admits both orders. The original positive pair
-- can be requested again or in reverse with no change of profile future.
theorem both (z : Act) (m : z = (a,b) ∨ z = (b,a)) :
    Allowed start act (h ++ [z]) ∧ futures h = futures (h ++ [z]) := by
  have r : ready start act h z := by
    rcases m with rfl|rfl
    · exact Past.old_ready actual.1 (by simp [h])
    · exact ⟨Nat.lt_succ_self _,Nat.zero_lt_succ _,by unfold act positive; decide⟩
  refine ⟨(Past.next_iff actual.1 z).mpr r,all_words _ _ _ ?_⟩
  funext x; apply propext
  rw [added]
  refine ⟨Or.inl,?_⟩
  rintro (e|e)
  · exact e
  · refine ⟨p,by simp [present,h],?_⟩
    rcases m with rfl|rfl
    · exact e
    · exact agrees.2.2.2.symm.trans e
end Choice
#print axioms Choice.actual_rev
#print axioms Choice.same_information
#print axioms Choice.singleton
#print axioms Choice.incompatible
#print axioms Choice.no_selector
#print axioms Choice.both
