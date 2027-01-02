s{  let P : Matrix ι ι ℝ := R \* A\n  have hP : ∀ x, R \*ᵥ \(A \*ᵥ x\) = P \*ᵥ x := fun x => by rw \[mulVec_mulVec\]}{  obtain ⟨P, hPd⟩ : ∃ P : Matrix ι ι ℝ, P = R * A := ⟨_, rfl⟩\n  have hP : ∀ x, R *ᵥ (A *ᵥ x) = P *ᵥ x := fun x => by rw [mulVec_mulVec, hPd]};
s{    show \(1 - P\) \* \(R \* A\)ᵀ = 0\n    rw \[transpose_mul, ← Matrix\.mul_assoc, k1, Matrix\.zero_mul\]}{    have e : Pᵀ = Aᵀ * Rᵀ := by rw [hPd, transpose_mul]\n    rw [e, ← Matrix.mul_assoc, k1, Matrix.zero_mul]};
s{have h := congrArg transpose sym; rw \[transpose_mul, transpose_transpose, ← sym\] at h; exact h\.symm}{have h := congrArg transpose sym; rw [transpose_mul, transpose_transpose, ← sym] at h; exact h.symm};
s{theorem left_over}{omit [DecidableEq ι] [DecidableEq κ] in\n/-- what is left over tells nothing of what was told: from "the mean of the ways that tell the same" -/\ntheorem left_over};
s{/-- what is left over tells nothing of what was told: from "the mean of the ways that tell the same" -/\nomit}{omit};
s{end mean\n}{/-- **2b. Two alike readings share what is told evenly, in the mean of all ways, for any number of pieces.** So the premise "the mean is a sum in t" of theorem 2 is met here exactly. -/
theorem two_alike (N : ℕ) (t : ℝ) : ∑ w ∈ univ.filter (fun w : Fin 2 × Fin N → Bool => reading w 0 + reading w 1 = t), (reading w 0 - t / 2) = 0 := by
  let swap : (Fin 2 × Fin N → Bool) ≃ (Fin 2 × Fin N → Bool) := Equiv.arrowCongr (Equiv.prodCongr (Equiv.swap 0 1) (Equiv.refl _)) (Equiv.refl _)
  have r0 : ∀ w, reading (swap w) 0 = reading w 1 := fun w => by simp [reading, swap, Equiv.arrowCongr]
  have r1 : ∀ w, reading (swap w) 1 = reading w 0 := fun w => by simp [reading, swap, Equiv.arrowCongr]
  have h : ∑ w ∈ univ.filter (fun w : Fin 2 × Fin N → Bool => reading w 0 + reading w 1 = t), (reading w 0 - t / 2) = ∑ w ∈ univ.filter (fun w : Fin 2 × Fin N → Bool => reading w 0 + reading w 1 = t), (reading w 1 - t / 2) := by
    refine sum_equiv swap (fun w => ?_) fun w _ => by rw [r1]
    simp only [mem_filter, mem_univ, true_and, r0, r1, add_comm]
  have s : ∑ w ∈ univ.filter (fun w : Fin 2 × Fin N → Bool => reading w 0 + reading w 1 = t), ((reading w 0 - t / 2) + (reading w 1 - t / 2)) = 0 := sum_eq_zero fun w hw => by have := (mem_filter.1 hw).2; linarith
  rw [sum_add_distrib, ← h] at s; linarith
end mean
};
s{#print axioms Ways\.mean_is_least\n}{#print axioms Ways.mean_is_least\n#print axioms Ways.two_alike\n};
