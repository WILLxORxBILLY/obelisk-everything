-- contradictory-hypothesis: rational pair plus a boolean pair.
theorem bad_bound (A err : Rat) (P : Prop) (h1 : A <= err) (h2 : err < A) (h : P) (h' : Not P) : A = A := by
  rfl
