theorem add_zero_ind (n : Nat) : n + 0 = n := by
  induction n with
  | zero => rfl
  | succ n ih => rfl

theorem add_zero_calc (n : Nat) : n + 0 = n := by
  calc
    n + 0 = n := rfl
