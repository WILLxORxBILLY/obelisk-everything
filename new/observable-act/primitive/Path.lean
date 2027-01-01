import Std
namespace History
-- The address is the current vertex decoded from the single grade. No log is passed to the decoder.
variable {α : Type}
inductive Walk (α : Type) : List α → List α → Prop where
 | nil : Walk α [] []
 | wait {h t} : Walk α h t → Walk α h t
 | forward {h t} (a : α) : Walk α h t → Walk α (h ++ [a]) (t ++ [a])
 | backward {h t} (a : α) : Walk α (h ++ [a]) t → Walk α h (t ++ [a])
theorem compulsory {h t : List α} (p : Walk α h t) : h.Sublist t := by
  induction p with
  | nil => exact List.Sublist.refl _
  | wait _ ih => exact ih
  | forward a _ ih => exact ih.append (List.Sublist.refl _)
  | @backward h t a _ ih =>
    have u : h.Sublist (h ++ [a]) := List.sublist_append_left _ _
    exact (u.trans ih).trans (List.sublist_append_left _ _)
theorem price {h t : List α} (p : Walk α h t) : ∃ n : Nat, t.length = h.length + 2*n := by
  induction p with
  | nil => exact ⟨0,rfl⟩
  | wait _ ih => exact ih
  | forward a _ ih =>
    obtain ⟨n,e⟩ := ih
    exact ⟨n, by simp; omega⟩
  | backward a _ ih =>
    obtain ⟨n,e⟩ := ih
    exact ⟨n+1, by simp at *; omega⟩
#print axioms compulsory
#print axioms price
end History
