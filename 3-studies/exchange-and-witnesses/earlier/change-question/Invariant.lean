import Nine

/-! Transfer the exact invariants of the translation action back to
an arbitrary machine satisfying the nine-question certificate. -/
namespace ChangeQuestion.Word
open ObeliskV6.Cocycles.Z2xZ2 ObeliskV6.Bridges.RefinementTable
open Reconstruction Reconstruction.Ask Return
set_option autoImplicit false

variable {S V : Type} (M : Machine Ask S)
  (small : Echo.AtMostFour S) (h : observed M)
include small h

theorem recover_motion : ∀ q s, index M (M.step q s) = add (index M s) (charge q) := by
  obtain ⟨_,_,k⟩ := nine_questions M small h
  exact fun q s => (k q s).2

/-- The conditional necessity of a common intervention. -/
theorem same_question (q r : Ask) (s t : S) :
    add (index M (M.step q s)) (index M (M.step r t)) =
        add (index M s) (index M t) ↔ q = r := by
  rw [recover_motion M small h,recover_motion M small h]
  have eq (a b : G) : add (add a (charge q)) (add b (charge r)) = add a b ↔ q = r := by
    cases q <;> cases r <;> revert a b <;> decide +kernel
  exact eq _ _

theorem reach (s t : S) : s = t ∨ ∃ q, M.step q s = t := by
  have inj := (nine_questions M small h).1.1
  have all (a b : G) :
      a = b ∨ add a gX = b ∨ add a gZ = b ∨ add a gXZ = b := by
    revert a b; decide
  have via (q : Ask) (k : add (index M s) (charge q) = index M t) :
      ∃ r, M.step r s = t := ⟨q,inj ((recover_motion M small h q s).trans k)⟩
  rcases all (index M s) (index M t) with eq|a|b|c
  · exact .inl (inj eq)
  · exact .inr (via X a)
  · exact .inr (via Z b)
  · exact .inr (via Y c)

theorem one_state (f : S → V) (fix : ∀ q s, f (M.step q s) = f s)
    (s t : S) : f s = f t := by
  rcases reach M small h s t with e|⟨q,e⟩
  · rw [e]
  · exact (fix q s).symm.trans (congrArg f e)

/-- No restriction on the codomain of a proposed invariant. -/
theorem two_states (f : S → S → V) :
    (∀ q s t, f (M.step q s) (M.step q t) = f s t) ↔
    ∃ g : G → V, ∀ s t, f s t = g (add (index M s) (index M t)) := by
  constructor
  · intro fix
    obtain ⟨e,front,back,_⟩ := coordinates M small h
    refine ⟨fun d => f (e zero) (e d), fun s t => ?_⟩
    change f s t = f (e zero) (e (add (index M s) (index M t)))
    rcases reach M small h s (e zero) with eq|⟨q,eq⟩
    · have id0 (p : G) : add zero p = p := by revert p; decide
      rw [eq,front,id0,back]
    · have id0 (p : G) : add zero p = p := by revert p; decide
      have diff := (same_question M small h q q s t).mpr rfl
      rw [eq,front,id0] at diff
      rw [← fix q s t,eq,← diff,back]
  · rintro ⟨g,k⟩ q s t
    rw [k,k s t,(same_question M small h q q s t).mpr rfl]

end ChangeQuestion.Word
#print axioms ChangeQuestion.Word.recover_motion
#print axioms ChangeQuestion.Word.same_question
#print axioms ChangeQuestion.Word.reach
#print axioms ChangeQuestion.Word.one_state
#print axioms ChangeQuestion.Word.two_states
