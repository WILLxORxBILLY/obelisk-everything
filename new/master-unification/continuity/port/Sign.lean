import Std

namespace SignedPort

theorem signAverage (u v : Rat) :
    (u+v)^2+(u-v)^2=2*(u^2+v^2) := by grind

theorem hole (a b : Rat) :
    ((a*a+2*b*b)*4-2*(2*b*b)) * b^4 =
    (a*a+b*b)*(2*b*b)^2 := by grind

theorem endPoints (b c l : Rat) (eq : 49*l+7*c=63*b) (s : Rat) :
    64*(l*(1-s)^2+c*s*(1-s)+b*s^2-b) =
    8*(8*s-1)*(s-1)*(l-c+b) := by grind

theorem meanBound (u v b : Rat) :
    (1-b)*u^2+b*(u+v)^2-(u+b*v)^2 = b*(1-b)*v^2 := by grind

theorem sectorSquare (a b r s : Rat)
    (h : 8*a*b = 7*b + a) :
    (8*a-7)*(8*a*r^2 + 56*b*s^2 - 7*(r+s)^2) =
    ((8*a-7)*r-7*s)^2 := by
  grind

theorem regularExclusion (d doubled omitted : Nat)
    (pos : 0 < d) (bounded : doubled*d ≤ omitted*d) :
    doubled ≤ omitted := by
  exact Nat.le_of_mul_le_mul_right bounded pos

theorem support (doubled single omitted : Nat)
    (total : doubled + single + omitted = 8) (h : doubled ≤ omitted) :
    2*doubled + single ≤ 8 := by omega

theorem partialSupport (k m : Nat) (lo : 1 ≤ k) (hi : k ≤ 7)
    (inOne : m ≤ 2*k ∨ m ≤ 2*(8-k)) : m ≤ 14 := by omega

#print axioms signAverage
#print axioms hole
#print axioms endPoints
#print axioms meanBound
#print axioms sectorSquare
#print axioms regularExclusion
#print axioms support
#print axioms partialSupport
end SignedPort
