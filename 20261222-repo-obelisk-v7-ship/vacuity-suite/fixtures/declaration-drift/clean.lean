theorem drift_clean (n : Nat) : n = n := by
  induction n with
  | zero => rfl
  | succ n ih => rfl
