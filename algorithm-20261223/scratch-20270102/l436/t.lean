example (a b : Int) : (a + b) * (a - b) = a * a - b * b := by grind
example {α : Type} [Lean.Grind.CommRing α] (a b : α) : (a + b) * (a + b) = a * a + 2 * a * b + b * b := by grind
example (x : Rat) (h : x * 2 = 4) : x = 2 := by grind
#check @Lean.Grind.Field
example {α : Type} [Lean.Grind.Field α] (d l : α) (hd : d ≠ 0) (h : l * d = 0) : l = 0 := by grind
#print axioms Rat
