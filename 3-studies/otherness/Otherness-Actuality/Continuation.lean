import Orientation
set_option autoImplicit false
noncomputable section
namespace Otherness.Actuality
open Otherness.Return
variable {V : Type} [AddCommGroup V] [DecidableEq V]

theorem recoverInsert (S A D : Finset V) {x : V} (h : A ∩ D = {x}) :
    total (S ∪ A ∪ D) + total (S ∪ {x}) = total (S ∪ A) + total (S ∪ D) := by
  have u : (S ∪ A) ∪ (S ∪ D) = S ∪ A ∪ D := by
    ext v
    simp only [Finset.mem_union]
    tauto
  have i : (S ∪ A) ∩ (S ∪ D) = S ∪ {x} := by
    rw [← h]
    ext v
    simp only [Finset.mem_union,Finset.mem_inter]
    tauto
  rw [← u, ← i]
  exact Finset.sum_union_inter

theorem memberTest (S : Finset V) {x : V} (nz : x ≠ 0) :
    total (S ∪ {x}) = total S ↔ x ∈ S := by
  have eq : S ∪ {x} = insert x S := by ext v; simp
  rw [eq]
  by_cases h : x ∈ S
  · simp [h]
  · simp [total,Finset.sum_insert h,h,nz]

theorem recoverMember {S T A D : Finset V} {x : V} (nz : x ≠ 0) (h : A ∩ D = {x})
    (now : total S = total T) (l : total (S ∪ A) = total (T ∪ A))
    (r : total (S ∪ D) = total (T ∪ D))
    (both : total (S ∪ A ∪ D) = total (T ∪ A ∪ D)) :
    x ∈ S ↔ x ∈ T := by
  have e := recoverInsert S A D h
  rw [l,r,both,← recoverInsert T A D h] at e
  rw [← memberTest S nz,← memberTest T nz,add_left_cancel e,now]

theorem twoEnough (menu : Finset V → Prop)
    (cover : ∀ x : V, x ≠ 0 → ∃ A D, menu A ∧ menu D ∧ A ∩ D = {x})
    {S T : Finset V} (s : 0 ∉ S) (t : 0 ∉ T) (now : total S = total T)
    (one : ∀ A, menu A → total (S ∪ A) = total (T ∪ A))
    (two : ∀ A D, menu A → menu D → total (S ∪ A ∪ D) = total (T ∪ A ∪ D)) :
    S = T := by
  ext x
  by_cases h : x = 0
  · subst x; simp [s,t]
  obtain ⟨A,D,ha,hd,i⟩ := cover x h
  exact recoverMember h i now (one A ha) (one D hd) (two A D ha hd)
end Otherness.Actuality
