import Std
#check Nat.pow_lt_pow_right
#check Nat.pow_right_injective
#check Nat.pow_right_inj
#check Nat.pow_le_pow_right
#check Nat.pow_succ
#check Nat.le_of_lt_succ
#check Nat.pow_pos
#check Nat.mul_pow
#check Nat.pow_add
example (a b c d : Int) : a*c+2*b*d-(a*d+b*c+b*d)=(a-b)*(c-d) := by
  grind
