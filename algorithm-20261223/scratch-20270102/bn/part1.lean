
/-! ## 42. The Sharp Coherent Envelope's counting core (descent-3e80-ports, section 5): even subsets of k + 1
    components that are pairwise related by renamings fixing one component number at most C(k, ⌊k/2⌋). -/
section Envelope
/-- Binomial coefficients by Pascal's rule. -/
def bnm : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _ + 1 => 0
  | n + 1, k + 1 => bnm n k + bnm n (k + 1)
theorem bnm_zero_right (n : Nat) : bnm n 0 = 1 := by cases n <;> rfl
theorem bnm_succ (n k : Nat) : bnm (n + 1) (k + 1) = bnm n k + bnm n (k + 1) := rfl
theorem bnm_big : ∀ n k, n < k → bnm n k = 0
  | 0, k + 1, _ => rfl
  | n + 1, k + 1, h => by rw [bnm_succ, bnm_big n k (by omega), bnm_big n (k + 1) (by omega)]
  | _, 0, h => absurd h (Nat.not_lt_zero _)
theorem bnm_one : ∀ n, bnm n 1 = n
  | 0 => rfl
  | n + 1 => by rw [bnm_succ, bnm_zero_right, bnm_one n]; omega
/-- Absorption: (k + 1) C(n + 1, k + 1) = (n + 1) C(n, k). -/
theorem bnm_absorb : ∀ n k, (k + 1) * bnm (n + 1) (k + 1) = (n + 1) * bnm n k
  | 0, k => by
    rw [bnm_succ]; cases k
    · rfl
    · simp [bnm]
  | n + 1, 0 => by rw [bnm_one, bnm_zero_right]; omega
  | n + 1, k + 1 => by
    have h1 := bnm_absorb n k; have h2 := bnm_absorb n (k + 1)
    have e : bnm (n + 2) (k + 2) = bnm (n + 1) (k + 1) + bnm (n + 1) (k + 2) := rfl
    have e2 : bnm (n + 1) (k + 1) = bnm n k + bnm n (k + 1) := rfl
    rw [e]
    generalize bnm (n + 1) (k + 1) = X at h1 e2 ⊢
    generalize bnm (n + 1) (k + 2) = W at h2 ⊢
    generalize bnm n k = Y at h1 e2
    generalize bnm n (k + 1) = Z at h2 e2
    subst e2
    rw [Nat.mul_add, Nat.add_mul, Nat.add_mul] at *
    have : n * (Y + Z) = n * Y + n * Z := Nat.mul_add n Y Z
    rw [Nat.add_mul] at h1 h2
    simp only [Nat.one_mul, Nat.mul_add, Nat.add_mul] at *
    omega
/-- (j + 1) C(m, j + 1) + j C(m, j) = m C(m, j). -/
theorem bnm_step : ∀ m j, (j + 1) * bnm m (j + 1) + j * bnm m j = m * bnm m j
  | 0, j => by cases j <;> simp [bnm]
  | n + 1, 0 => by rw [bnm_one, bnm_zero_right]; omega
  | n + 1, j + 1 => by
    have a1 := bnm_absorb n (j + 1); have a2 := bnm_absorb n j
    have e : bnm (n + 1) (j + 1) = bnm n j + bnm n (j + 1) := rfl
    rw [a1, a2, e, Nat.mul_add]; omega
theorem bnm_up (m j : Nat) (h : 2 * j + 1 ≤ m) : bnm m j ≤ bnm m (j + 1) := by
  have s := bnm_step m j
  have hm : (2 * j + 1) * bnm m j ≤ m * bnm m j := Nat.mul_le_mul_right _ h
  have : (j + 1) * bnm m j ≤ (j + 1) * bnm m (j + 1) := by
    have e : (2 * j + 1) * bnm m j = (j + 1) * bnm m j + j * bnm m j := by
      rw [← Nat.add_mul]; congr 1; omega
    omega
  exact Nat.le_of_mul_le_mul_left this (by omega)
theorem bnm_down (m j : Nat) (h : m ≤ 2 * j + 1) : bnm m (j + 1) ≤ bnm m j := by
  have s := bnm_step m j
  have hm : m * bnm m j ≤ (2 * j + 1) * bnm m j := Nat.mul_le_mul_right _ h
  have : (j + 1) * bnm m (j + 1) ≤ (j + 1) * bnm m j := by
    have e : (2 * j + 1) * bnm m j = (j + 1) * bnm m j + j * bnm m j := by
      rw [← Nat.add_mul]; congr 1; omega
    omega
  exact Nat.le_of_mul_le_mul_left this (by omega)
/-- The middle binomial coefficient is the largest. -/
theorem bnm_mid (m j : Nat) : bnm m j ≤ bnm m (m / 2) := by
  rcases Nat.lt_or_ge j (m / 2) with h | h
  · -- climb from j to m/2
    have : ∀ d, j + d ≤ m / 2 → bnm m j ≤ bnm m (j + d) := by
      intro d; induction d with
      | zero => intro _; exact Nat.le_refl _
      | succ d ih => intro hd; exact Nat.le_trans (ih (by omega)) (bnm_up m (j + d) (by omega))
    have := this (m / 2 - j) (by omega)
    rwa [show j + (m / 2 - j) = m / 2 by omega] at this
  · have : ∀ d, m / 2 + d ≤ j → bnm m (m / 2 + d) ≤ bnm m (m / 2) := by
      intro d; induction d with
      | zero => intro _; exact Nat.le_refl _
      | succ d ih => intro hd; exact Nat.le_trans (bnm_down m (m / 2 + d) (by omega)) (ih (by omega))
    have := this (j - m / 2) (by omega)
    rwa [show m / 2 + (j - m / 2) = j by omega] at this
end Envelope
