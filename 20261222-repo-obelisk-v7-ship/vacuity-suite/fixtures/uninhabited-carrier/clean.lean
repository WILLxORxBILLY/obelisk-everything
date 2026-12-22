structure WitnessedCarrier (a : Type) where
  val : a

instance : Inhabited (WitnessedCarrier Nat) where
  default := { val := 0 }

theorem use_witnessed (x : WitnessedCarrier Nat) : x = x := by
  rfl
