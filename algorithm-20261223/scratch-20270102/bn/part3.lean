section Envelope3
/-- Rank zero: with no fixed component, a family pairwise related by renamings has one common weight j, and at most
    C(k + 1, j) members; j is even when the members are even subsets. -/
theorem envelope_bound0 (k : Nat) (F : List (Nat → Bool)) (hnd : F.Nodup) (T0 : Nat → Bool) (h0 : T0 ∈ F)
    (hsupp : ∀ T ∈ F, ∀ z, k + 1 ≤ z → T z = false)
    (hrel : ∀ T ∈ F, ∀ T' ∈ F, ∃ π ρ : Nat → Nat,
      (∀ x ∈ List.range (k + 1), π x ∈ List.range (k + 1) ∧ ρ x ∈ List.range (k + 1) ∧ ρ (π x) = x ∧ π (ρ x) = x) ∧
      ∀ x ∈ List.range (k + 1), T' x = T (π x)) :
    F.length ≤ bnm (k + 1) ((List.range (k + 1)).filter T0).length := by
  have same : ∀ T ∈ F, ((List.range (k + 1)).filter T).length = ((List.range (k + 1)).filter T0).length := by
    intro T hT
    obtain ⟨π, ρ, hb, ht⟩ := hrel T0 h0 T hT
    rw [List.filter_congr (fun x hx => ht x hx)]
    exact count_rename _ (List.nodup_range _) π ρ hb T0
  have := nodup_length_le F ((allAssign (List.range (k + 1))).filter
      (fun u => decide (((List.range (k + 1)).filter u).length = ((List.range (k + 1)).filter T0).length))) hnd
    (fun T hT => List.mem_filter.mpr ⟨allAssign_mem_of _ _ (fun z hz => hsupp T hT z (by
      have : ¬ z < k + 1 := fun h => hz (List.mem_range.mpr h)
      omega)), by simp [same T hT]⟩)
  rwa [count_weight _ (List.nodup_range _), List.length_range] at this
end Envelope3
