import Std

namespace UnaryOscillator

inductive Symbol where
  | A | B
  deriving DecidableEq

abbrev State := Nat × Nat

def emit : State → Symbol
  | (_, 0) => .B
  | (_, _ + 1) => .A

def step : State → State
  | (n, 0) => (n + 1, n + 1)
  | (n, k + 1) => (n, k)

def advance : Nat → State → State
  | 0, s => s
  | t + 1, s => advance t (step s)

def observe (s : State) (t : Nat) : Symbol :=
  emit (advance t s)

theorem advance_add (a b : Nat) (s : State) :
    advance (a + b) s = advance b (advance a s) := by
  induction a generalizing s with
  | zero => simp [advance]
  | succ a ih => simpa [Nat.succ_add, advance] using ih (step s)

theorem advance_countdown (n k t : Nat) (h : t ≤ k) :
    advance t (n, k) = (n, k - t) := by
  induction t generalizing k with
  | zero => simp [advance]
  | succ t ih =>
      cases k with
      | zero => omega
      | succ k =>
          simpa [advance, step, Nat.succ_sub_succ_eq_sub] using
            ih k (by omega)

theorem diagonal_reachable (n : Nat) :
    ∃ t, advance t (0, 0) = (n, n) := by
  induction n with
  | zero => exact ⟨0, rfl⟩
  | succ n ih =>
      obtain ⟨t, ht⟩ := ih
      have h := advance_countdown n n n (Nat.le_refl n)
      refine ⟨(t + n) + 1, ?_⟩
      rw [advance_add, advance_add, ht, h, Nat.sub_self]
      rfl

theorem first_B (n : Nat) : observe (n, n) n = .B := by
  rw [observe, advance_countdown n n n (Nat.le_refl n), Nat.sub_self]
  rfl

theorem before_first_B (n t : Nat) (h : t < n) :
    observe (n, n) t = .A := by
  rw [observe, advance_countdown n n t (Nat.le_of_lt h)]
  have hp : 0 < n - t := by omega
  cases hz : n - t with
  | zero => omega
  | succ k => rfl

theorem diagonal_distinguishable (n m : Nat) (h : n ≠ m) :
    ∃ t, (observe (n, n) t = .B) ≠ (observe (m, m) t = .B) := by
  rcases Nat.lt_or_gt_of_ne h with hnm | hmn
  · refine ⟨n, ?_⟩
    simp [first_B n, before_first_B m n hnm]
  · refine ⟨m, ?_⟩
    simp [first_B m, before_first_B n m hmn]

end UnaryOscillator
