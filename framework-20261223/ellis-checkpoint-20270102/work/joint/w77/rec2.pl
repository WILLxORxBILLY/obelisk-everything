s{theorem count_is}{theorem find_cons (n : ℕ) (a : ℕ × ℤ) (l : List (ℕ × ℤ)) : find n (a :: l) = bif Nat.beq n a.1 then a.2 else find n l := by
  show (Bool.rec (motive := fun _ => ℤ) (find n l) a.2 (Nat.beq n a.1) : ℤ) = _
  cases Nat.beq n a.1 <;> rfl
theorem count_is};
s{      rw \[List\.map_cons, List\.lookup_cons\]\n      show \(Bool\.rec.*?\n      rw \[ht\]}{      rw [List.map_cons, List.lookup_cons, find_cons, ht]}s;
