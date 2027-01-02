section Wires2
theorem cancel_mul_mod (D b c : Nat) (hc : c = 2 ∨ c = 3) (hD : D % c ≠ 0) (h : (c * b) % D = 0) : b % D = 0 := by
  have e := Nat.div_add_mod (c * b) D
  rw [h, Nat.add_zero] at e
  generalize c * b / D = k at e
  have hk : k % c = 0 := by
    have m := congrArg (· % c) e
    simp only at m
    rw [Nat.mul_mod, Nat.mul_mod_right] at m
    rcases hc with rfl | rfl
    · have : D % 2 = 1 := by omega
      rw [this] at m; omega
    · have h3 : D % 3 = 1 ∨ D % 3 = 2 := by omega
      rcases h3 with h3 | h3 <;> rw [h3] at m <;> omega
  have : k = c * (k / c) := by have := Nat.div_add_mod k c; omega
  rw [this, Nat.mul_left_comm] at e
  have hb : b = D * (k / c) := by
    rcases hc with rfl | rfl <;> omega
  rw [hb, Nat.mul_mod_right]
theorem rho_pos (D a : Nat) (hD2 : D % 2 = 1) (hD3 : D % 3 ≠ 0) (h0 : 0 < a) (h1 : a < D) : 0 < 18 * a % D := by
  apply Nat.pos_of_ne_zero; intro h
  have s1 : (9 * a) % D = 0 := cancel_mul_mod D (9 * a) 2 (Or.inl rfl) (by omega) (by rw [← Nat.mul_assoc]; exact h)
  have s2 : (3 * a) % D = 0 := cancel_mul_mod D (3 * a) 3 (Or.inr rfl) hD3 (by rw [← Nat.mul_assoc]; exact s1)
  have s3 : a % D = 0 := cancel_mul_mod D a 3 (Or.inr rfl) hD3 s2
  rw [Nat.mod_eq_of_lt h1] at s3; omega
/-- The four wires and the cell determine each other on the nonzero grid points of a modulus coprime to 18. -/
theorem wires_iff_cell (D a a' : Nat) (hD2 : D % 2 = 1) (hD3 : D % 3 ≠ 0) (h0 : 0 < a) (h1 : a < D)
    (h0' : 0 < a') (h1' : a' < D) : wires D a = wires D a' ↔ 18 * a / D = 18 * a' / D := by
  have hDp : 0 < D := by omega
  have fa := wires_of_q D a (18 * a / D) (18 * a % D) (by have := Nat.div_add_mod (18 * a) D; rw [Nat.mul_comm (18 * a / D) D]; omega)
    (rho_pos D a hD2 hD3 h0 h1) (Nat.mod_lt _ hDp) ((Nat.div_lt_iff_lt_mul hDp).mpr (by omega)) h1
  have fa' := wires_of_q D a' (18 * a' / D) (18 * a' % D) (by have := Nat.div_add_mod (18 * a') D; rw [Nat.mul_comm (18 * a' / D) D]; omega)
    (rho_pos D a' hD2 hD3 h0' h1') (Nat.mod_lt _ hDp) ((Nat.div_lt_iff_lt_mul hDp).mpr (by omega)) h1'
  rw [fa, fa']
  have hq : 18 * a / D < 18 := (Nat.div_lt_iff_lt_mul hDp).mpr (by omega)
  have hq' : 18 * a' / D < 18 := (Nat.div_lt_iff_lt_mul hDp).mpr (by omega)
  generalize 18 * a / D = q at hq ⊢
  generalize 18 * a' / D = q' at hq' ⊢
  constructor
  · intro e
    simp only [Prod.mk.injEq] at e
    obtain ⟨e1, e2, _, _⟩ := e
    split at e2 <;> split at e2 <;> omega
  · intro e; rw [e]
end Wires2
