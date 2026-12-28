#check List.reverse_nil
example (xs : List Nat) : [].reverse ++ xs = xs := by simp only [List.reverse_nil, List.nil_append]
