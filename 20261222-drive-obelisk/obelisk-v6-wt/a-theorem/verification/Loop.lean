import Std

/-!
# A Theorem — the loop test

The first entry changes under C. The second changes under M exactly when
the first entry differs from the mark a. F changes the second entry alone.
We assume neither finiteness nor reversibility of s.
-/

namespace LoopTest

open Classical
variable {B : Type u} (s : B → B) (a : B)

def C (p : B × B) : B × B := (s p.1, p.2)

noncomputable def M (p : B × B) : B × B :=
  (p.1, if p.1 = a then p.2 else s p.2)

def F (p : B × B) : B × B := (p.1, s p.2)

/-- The exchange law is equivalent to a nontrivial flip after one loop. -/
theorem law_iff_loop :
    (∀ x y, s x = y ↔ x ≠ y) ↔
    ((C s ∘ M s a) ∘ (C s ∘ M s a) = F s ∧ F s ≠ id) := by
  constructor
  · intro law
    have moves (x : B) : s x ≠ x := fun e => (law x x).mp e rfl
    have twice (x : B) : s (s x) = x := (law (s x) x).mpr (moves x)
    constructor
    · funext ⟨x,t⟩
      by_cases e : x = a
      · subst x
        simp [C, M, F, moves, twice]
      · simp [C, M, F, e, (law x a).mpr e]
        exact (law a x).mpr (Ne.symm e)
    · intro eq
      exact moves a (congrArg Prod.snd (congrFun eq (a,a)))
  · rintro ⟨loop, nontrivial⟩
    -- The first entry returns, so s is an involution.
    have twice (x : B) : s (s x) = x :=
      congrArg Prod.fst (congrFun loop (x,a))
    -- For a moving second entry, exactly one of x and s x must equal a.
    have moved : ∃ t, s t ≠ t := by
      apply Classical.byContradiction
      intro h
      apply nontrivial
      funext ⟨x,t⟩
      have fixed : s t = t := Classical.byContradiction fun ne => h ⟨t,ne⟩
      simp [F, fixed]
    obtain ⟨t,ne⟩ := moved
    have hit (x : B) : s x = a ↔ x ≠ a := by
      have eq := congrArg Prod.snd (congrFun loop (x,t))
      by_cases hx : x = a <;> by_cases hs : s x = a
      · subst x
        simp [C, M, F, hs, Ne.symm ne] at eq
      · exact iff_of_false hs (fun h => h hx)
      · exact iff_of_true hs hx
      · simp [C, M, F, hx, hs, twice, Ne.symm ne] at eq
    have other (x : B) (hx : x ≠ a) : s a = x :=
      (congrArg s ((hit x).mpr hx)).symm.trans (twice x)
    intro x y
    by_cases hx : x = a <;> by_cases hy : y = a
    · subst x
      subst y
      exact hit a
    · subst x
      exact iff_of_true (other y hy) (Ne.symm hy)
    · subst y
      exact hit x
    · have same : x = y := (other x hx).symm.trans (other y hy)
      rw [(hit x).mpr hx, same]
      simp [Ne.symm hy]

#print axioms law_iff_loop

end LoopTest
