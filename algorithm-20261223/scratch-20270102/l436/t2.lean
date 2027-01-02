#check @Rat.mul_pos
#check @Rat.mul_self_pos
#check @Rat.lt_or_ge
example (x : Rat) (h : x ≠ 0) : 0 < x * x := by grind
example (x : Rat) (h : ¬ 0 < x) (h2 : x ≠ 0) : 0 < -x := by grind
