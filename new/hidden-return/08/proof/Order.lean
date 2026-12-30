import OneWait
namespace Period
open OneWait

-- Elapsed is one precisely at restart. A period also closes the input stream.
theorem lower (length b P hits : Nat) (reset : Nat → Prop)
    (restart : ∀ i, reset i ↔ i % length = 0) (back : reset P)
    (frequency : P = b * hits) : Nat.lcm length b ∣ P :=
  Nat.lcm_dvd (Nat.dvd_of_mod_eq_zero ((restart P).mp back)) ⟨hits,frequency⟩

theorem first (length b : Nat) (hl : 0 < length) (hb : 0 < b) :
    0 < Nat.lcm length b ∧ length ∣ Nat.lcm length b ∧ b ∣ Nat.lcm length b :=
  ⟨Nat.lcm_pos hl hb,Nat.dvd_lcm_left _ _,Nat.dvd_lcm_right _ _⟩

-- Each atom has a possibly different covering test of the same small mass.
theorem bounded (w : Nat → Rat) (hit : Nat → Nat → Bool) (n : Nat)
    (pos : ∀ i, i < n → 0 ≤ w i) (i a : Nat) (lt : i < n) (yes : hit a i) :
    w i ≤ total w (fun j => if hit a j then 1 else 0) n := by
  induction n with
  | zero => omega
  | succ n ih =>
    rw [total]
    have hn := pos n (by omega)
    have pre : ∀ k, k ≤ n → 0 ≤ total w (fun j => if hit a j then 1 else 0) k := by
      intro k; induction k with
      | zero => simp [total]
      | succ k h =>
        intro le
        have := pos k (by omega)
        have := h (by omega)
        rw [total]
        split <;> grind
    by_cases h : i = n
    · subst i
      have := pre n (by omega)
      rw [ite_eq_left yes]; grind
    · have u := ih (fun k hk => pos k (by omega)) (by omega)
      split <;> grind

theorem count (w : Nat → Rat) (hit : Nat → Nat → Bool) (n : Nat)
    (pos : ∀ i, i < n → 0 ≤ w i) (mass : total w (fun _ => 1) n = 1)
    (q : Rat) (covers : ∀ i, i < n → ∃ a, hit a i)
    (pair : ∀ a, total w (fun j => if hit a j then 1 else 0) n = q*q) :
    1 ≤ (n:Rat)*q*q := by
  have ub : ∀ i, i < n → w i ≤ q*q := by
    intro i h
    obtain ⟨a,yes⟩ := covers i h
    rw [← pair a]
    exact bounded w hit n pos i a h yes
  have h : ∀ m, m ≤ n → total w (fun _ => 1) m ≤ (m:Rat)*q*q := by
    intro m; induction m with
    | zero => simp [total]
    | succ m ih =>
      intro le
      have a := ub m (by omega)
      have b := ih (by omega)
      rw [total]
      grind
  rw [← mass]
  exact h n (by omega)

#print axioms lower
#print axioms first
#print axioms bounded
#print axioms count
end Period
