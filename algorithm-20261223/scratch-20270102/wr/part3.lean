section Wires3
theorem rt_pos (D j : Nat) (hD3 : D % 3 ≠ 0) (h0 : 0 < j) (h1 : j < D) : ∀ t, 0 < rt D j t
  | 0 => by show 0 < j % D; rw [Nat.mod_eq_of_lt h1]; exact h0
  | t + 1 => by
    have ih := rt_pos D j hD3 h0 h1 t
    have hlt := rt_lt D j t (by omega)
    apply Nat.pos_of_ne_zero; intro h
    have := cancel_mul_mod D (rt D j t) 3 (Or.inr rfl) hD3 h
    rw [Nat.mod_eq_of_lt hlt] at this; omega
/-- The Single Orbit Theorem for the actual four-wire reports: the selected tests identify every nonzero grid row from
    their wire bins exactly when they miss at most one digit position. -/
theorem wire_single_orbit (n M D : Nat) (hn3 : 3 ≤ n) (hodd : n % 2 = 1) (hM : 3 ^ n = M + 1) (hD : M = 2 * D)
    (S : List Nat) (hS : ∀ t ∈ S, t < n) :
    (∀ j j', 0 < j → j < D → 0 < j' → j' < D → (∀ t ∈ S, wires D (rt D j t) = wires D (rt D j' t)) → j = j') ↔
      AtMostOneMissed n S := by
  obtain ⟨hM4, hD12⟩ := facts_n n M D hn3 hodd hM hD
  have hD2 : D % 2 = 1 := by omega
  have hD3 : D % 3 ≠ 0 := by
    have : 3 ^ n % 3 = 0 := by
      rw [show n = (n - 1) + 1 by omega, Nat.pow_succ, Nat.mul_mod_left]
    omega
  rw [← single_orbit n M D hn3 hodd hM hD S hS]
  have key : ∀ j j', 0 < j → j < D → 0 < j' → j' < D → ∀ t,
      (wires D (rt D j t) = wires D (rt D j' t) ↔ cell D (rt D j t) = cell D (rt D j' t)) := by
    intro j j' h0 h1 h0' h1' t
    exact wires_iff_cell D _ _ hD2 hD3 (rt_pos D j hD3 h0 h1 t) (rt_lt D j t (by omega))
      (rt_pos D j' hD3 h0' h1' t) (rt_lt D j' t (by omega))
  constructor
  · intro h j j' h0 h1 h0' h1' hc
    exact h j j' h0 h1 h0' h1' (fun t ht => (key j j' h0 h1 h0' h1' t).mpr (hc t ht))
  · intro h j j' h0 h1 h0' h1' hw
    exact h j j' h0 h1 h0' h1' (fun t ht => (key j j' h0 h1 h0' h1' t).mp (hw t ht))
end Wires3
