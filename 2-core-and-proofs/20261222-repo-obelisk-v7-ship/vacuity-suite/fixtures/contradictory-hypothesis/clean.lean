-- Consistent bounds, and a hypothesis that is not negated.
theorem ordered_bounds (A err : Rat) (h1 : A <= err) (h2 : err <= A + 1) : A = A := by
  rfl

lemma keeps_hyp (P : Prop) (h : P) : P :=
  h
