import Mathlib
open Finset
namespace Cost
variable {E : Type} [DecidableEq E]

/-- Rank after quotient by the target line is r. "contains" records when
the unprojected span contains the target. If the span contains it,
a basis of size r(T)+1 suffices. -/
theorem peel (s : Finset E) (w : ℕ) (r : Finset E → ℕ) (contains : Finset E → Prop)
    (r0 : r ∅ = 0) (nonzero : ¬contains ∅) (short : s.card + 2 ≤ 2*w)
    (basis : ∀ T ⊆ s, contains T → w ≤ r T + 1) :
    ∃ T ⊆ s, ¬contains T ∧
      ∀ A ⊆ s \ T, A.card + 2*r T ≤ 2*r (T ∪ A) := by
  let f (T : Finset E) := (T.card : ℤ) - 2 * r T
  obtain ⟨T,h,top⟩ := exists_max_image s.powerset f (powerset_nonempty s)
  have sub := mem_powerset.mp h
  by_cases positive : f T > 0
  · refine ⟨T, sub, ?_, ?_⟩
    · intro ht
      have b := basis T sub ht
      have c := card_le_card sub
      unfold f at positive
      omega
    · intro A ha
      have ap : A ⊆ s := ha.trans sdiff_subset
      have dis : Disjoint T A := by
        apply disjoint_left.mpr
        exact fun _ h1 h2 => (mem_sdiff.mp (ha h2)).2 h1
      have m := top (T ∪ A) (mem_powerset.mpr (union_subset sub ap))
      unfold f at m
      rw [card_union_of_disjoint dis] at m
      omega
  · refine ⟨∅,empty_subset _,nonzero,?_⟩
    intro A ha
    have m := top A (mem_powerset.mpr (ha.trans sdiff_subset))
    rw [empty_union,r0]
    unfold f at m positive
    omega

#print axioms peel
end Cost
