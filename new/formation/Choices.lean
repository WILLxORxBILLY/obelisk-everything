import Frontier
open WhatIsCounted Suffix Bridge Preservation Projection Frontier
namespace Choices
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
variable (seed : Nat → P n) {S : Nat → Prop} {h : List Act}
local notation "ok" => positive D seed

-- A witness for each subset of the previously unperformed children.
-- Its list order is only for the existence proof.
def chosen (h : List Act) (f : Act → Bool) := (openActs h).filter f
def extended (h : List Act) (f : Act → Bool) := h ++ chosen h f

theorem mem (f : Act → Bool) (q : Act) :
    q ∈ extended h f ↔ q ∈ h ∨ q ∈ openActs h ∧ f q = true := by
  simp only [extended,chosen,List.mem_append,List.mem_filter]

include sym diag
theorem possible (r : Allowed S ok h) (f : Act → Bool) :
    Allowed S ok (extended h f) ∧ holds D seed S h = holds D seed S (extended h f) := by
  exact any_word D sym diag seed r _ (fun q m =>
    ((exact_set h q).mp (List.mem_filter.mp m).1).1)

theorem indistinguishable (r : Allowed S ok h) (f g : Act → Bool) :
    domain D seed S (extended h f) = domain D seed S (extended h g) := by
  exact all_words _ _ _ ((possible D sym diag seed r f).2.symm.trans
    (possible D sym diag seed r g).2)

theorem distinct (r : Allowed S ok h) (f g : Act → Bool) :
    Past.SameFuture S ok (extended h f) (extended h g) ↔
      ∀ q ∈ openActs h, f q = g q := by
  rw [future D sym diag seed (possible D sym diag seed r f).1 (possible D sym diag seed r g).1]
  constructor
  · intro e q m
    have k := e q
    have u := (exact_set h q).mp m
    simp only [mem,u.2,m,true_and,false_or] at k
    exact Bool.eq_iff_iff.mpr k
  · intro eq q
    rw [mem,mem]
    by_cases m : q ∈ openActs h
    · rw [eq _ m]
    · simp [m]

-- One retained act licenses both parent calls, yet at first formation
-- it has already enacted neither of them. The two old labels are distinct
-- even if the answer available to a selection function is identical.
theorem first {p : Act} (r : Allowed S ok (h ++ [p])) (e : p ∉ h) :
    left p ∈ openActs (h ++ [p]) ∧ right p ∈ openActs (h ++ [p]) ∧
    left p ≠ right p := by
  have m : p ∈ h ++ [p] := by simp
  refine ⟨(exact_set _ _).mpr ⟨⟨p,m,.inl rfl⟩,fresh D seed r e (.inl rfl)⟩,
    (exact_set _ _).mpr ⟨⟨p,m,.inr rfl⟩,fresh D seed r e (.inr rfl)⟩,
    separate D sym diag seed (Past.old_ready r m).2.2⟩
end Choices
#print axioms Choices.mem
#print axioms Choices.possible
#print axioms Choices.indistinguishable
#print axioms Choices.distinct
#print axioms Choices.first
