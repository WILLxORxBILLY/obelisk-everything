import Std

namespace Translate

-- x,y have the same ray. Affine generator signs transport that
-- equality from x,y to u,v when their displacements agree.
theorem transported (x y u v : Bool)
    (delta : xor x y = xor u v) (agree : x = y) : u = v := by
  cases x <;> cases y <;> cases u <;> cases v <;> simp_all

theorem displacement : (514 ^^^ 528 : Nat) = 18 ∧ (34 ^^^ 18 : Nat) = 48 := by
  decide +kernel

theorem component (a b : Int)
    (ha : -4096 ≤ a ∧ a ≤ 4096) (hb : -4096 ≤ b ∧ b ≤ 4096)
    (eq : a % 65521 = b % 65521) : a = b := by omega

#print axioms transported
#print axioms displacement
#print axioms component
end Translate
