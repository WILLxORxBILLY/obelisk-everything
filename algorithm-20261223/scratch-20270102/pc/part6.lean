section PanelCost6
/-- The dictionary's example: for f(x, y) = x ∧ y, J_1(f) = 1 while J_2(f) = 0. -/
theorem and_curve : JwIs (rawV 1) 1 (fun u => u 0 && u 1) 1 ∧ JwIs (rawV 1) 2 (fun u => u 0 && u 1) 0 := by
  have h0 : (fun u : Nat → Bool => u 0) ∈ rawV 1 := raw_x 0
  have h1 : (fun u : Nat → Bool => u 1) ∈ rawV 1 := raw_y 0
  have low : ∀ k Q, Build k (rawV 1) Q → PCovers Q (fun u => u 0 && u 1) → 2 ≤ k + Q.length := fun k Q hB hc => by
    have := odd_cube_bound (rawV 1) Q (fun u => u 0 && u 1) id (cubeL 1) (cubeL_nodup 1) (raw_aff 1) rfl k hB hc
    rwa [cubeL_len] at this
  refine ⟨⟨⟨[fun u => u 0 && u 1], Nat.le_refl 1, ?_, fun x y e => by simpa using e⟩, fun k hk => ?_⟩,
    ⟨⟨[fun u => u 0, fun u => u 1], Nat.le_refl 2, ?_, fun x y e => ?_⟩, fun k hk => absurd hk (Nat.not_lt_zero _)⟩⟩
  · refine ⟨fun u => u 0, fun u => u 1, mem_aff _ _ h0, mem_aff _ _ h1, fun t ht => ?_⟩
    rw [List.mem_singleton] at ht; subst ht
    exact mem_aff _ _ (List.mem_append_right _ (List.mem_singleton_self _))
  · rintro ⟨Q, hl, hB, hc⟩; have := low k Q hB hc; omega
  · intro t ht
    rcases List.mem_cons.mp ht with h | h
    · rw [h]; exact mem_aff _ _ h0
    · rw [List.mem_singleton] at h; rw [h]; exact mem_aff _ _ h1
  · simp only [List.map_cons, List.map_nil, List.cons.injEq] at e; show (x 0 && x 1) = (y 0 && y 1); rw [e.1, e.2.1]
end PanelCost6
