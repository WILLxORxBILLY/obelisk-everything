section WireForms3
/-- The converse: the parity of shared incidence is bilinear, alternating on even vectors and unchanged by every
    renaming of two endpoints, so both laws survive. -/
theorem dot_form_ok (n : Nat) :
    (∀ u v w : Nat → Bool, xs (List.range n) (fun k => vplus u v k && w k) =
      xor (xs (List.range n) (fun k => u k && w k)) (xs (List.range n) (fun k => v k && w k))) ∧
    (∀ u : Nat → Bool, EvenIn n u → xs (List.range n) (fun k => u k && u k) = false) ∧
    (∀ a b (u v : Nat → Bool), a < n → b < n →
      xs (List.range n) (fun k => swapv a b u k && swapv a b v k) = xs (List.range n) (fun k => u k && v k)) := by
  refine ⟨fun u v w => ?_, fun u hu => ?_, fun a b u v ha hb => ?_⟩
  · rw [← xs_xor]; apply xs_congr; intro k; simp only [vplus]; cases u k <;> cases v k <;> cases w k <;> rfl
  · rw [← hu.2]; apply xs_congr; intro k; cases u k <;> rfl
  · let τ := fun k : Nat => if k = a then b else if k = b then a else k
    have hτ : ∀ k ∈ List.range n, τ k ∈ List.range n := fun k hk => by
      rw [List.mem_range] at hk ⊢; simp only [τ]; split <;> (try split) <;> omega
    have hinv : ∀ k ∈ List.range n, τ (τ k) = k := fun k _ => by
      simp only [τ]; by_cases h1 : k = a <;> by_cases h2 : k = b <;> simp [h1, h2] <;> (try split) <;> (try split) <;> omega
    exact xs_invol (List.range n) (List.nodup_range n) τ hτ hinv (fun k => u k && v k)
end WireForms3
