structure VacuousCarrier (a : Type) where
  val : a

theorem use_vacuous (x : VacuousCarrier Nat) : x = x := by
  rfl
