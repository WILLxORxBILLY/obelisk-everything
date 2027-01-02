import Std
namespace Sector

theorem grow (k r t u : Nat) (p : 0 < k) (q : k ≤ 5)
    (c : 4*k < 5*r) (d : 4*k < 5*t)
    (sum : r+t ≤ 2*u) (hit : r+t = 2*u → u = 8) :
    k+1 ≤ u := by
  have hr : k ≤ r := by omega
  have ht : k ≤ t := by omega
  omega

theorem stay (k r t u : Nat) (p : 6 ≤ k)
    (c : 4*k < 5*r) (d : 4*k < 5*t)
    (sum : r+t ≤ 2*u) (hit : r+t = 2*u → u = 8) :
    6 ≤ u := by omega

theorem reserve (s z : Nat) (hs : 13 ≤ s) (hd : s ≤ 16)
    (t : z = 16 ∨ 3*(16-z) < 4*(16-s)) :
    s ≤ z := by omega

theorem saturated (s r t v w k m : Nat)
    (p : s ≤ r+t) (q : s ≤ v+w) (d : k+m ≤ s)
    (a : r+v ≤ 2*k) (b : t+w ≤ 2*m)
    (a1 : r+v = 2*k → k = 8) (b1 : t+w = 2*m → m = 8) :
    k = 8 ∧ m = 8 ∧ s = 16 := by omega

theorem split (r t v w : Nat)
    (a : 24 < 5*r) (b : 24 < 5*t)
    (c : 24 < 5*v) (d : 24 < 5*w)
    (x : 3*(16-(r+t)) < 16) (y : 3*(16-(v+w)) < 16)
    (p : r+v < 12) (q : t+w < 12) :
    (r = 5 ∧ t = 6 ∧ v = 6 ∧ w = 5) ∨
    (r = 6 ∧ t = 5 ∧ v = 5 ∧ w = 6) := by omega

theorem transient (e u x : Rat)
    (reserve : u + 5*(1-e) ≤ 4) (hu : 0 ≤ u)
    (low : 1-e ≤ x+u) :
    1 ≤ 5*e ∧ 2-6*e ≤ x := by grind

theorem root (e m f : Rat) (b : 2-6*e ≤ m)
    (h : 6*f^2 ≤ 6-m) : 3*f^2 ≤ 2+3*e := by grind

theorem qplane (a b g u : Rat) :
    (g*u*(a^2+b^2)-a*b*(g^2+u^2))^2 = (u*a-b*g)^2*(g*a-u*b)^2 := by
  grind

theorem transientGram (e : Rat) :
    25*(6/5)*((6-(2-6*e))/5) = 36*(2/3+e) := by grind

theorem bank : 8*(5+6) ≤ 15*6 ∧ 8*(4+4) ≤ 15*5 := by decide +kernel

#print axioms grow
#print axioms stay
#print axioms reserve
#print axioms saturated
#print axioms split
#print axioms transient
#print axioms root
#print axioms qplane
#print axioms transientGram
#print axioms bank
end Sector

namespace Sector

theorem tail (t e : Rat) (ht : 0 < t) (small : t ≤ 1/128)
    (he : 32*t ≤ 1/4-e) :
    16*t^2 < 1-4*(1+e)/5 ∧ 1-e-2*t^2 > 3/4 := by
  have z := Rat.mul_nonneg (show 0 ≤ t by grind) (show 0 ≤ 1/128-t by grind)
  grind

theorem noStall (t e : Rat) (ht : 0 < t) (small : t ≤ 1/128)
    (he : 32*t ≤ 1/5-e) : 5*(1-e-2*t^2)>4 := by
  have z := Rat.mul_nonneg (show 0 ≤ t by grind) (show 0 ≤ 1/128-t by grind)
  grind

theorem transientRobust (e u x b : Rat)
    (reserve : u + 5*(1-e-2*b) ≤ 4)
    (low : 1-e ≤ x+u+6*b) : 2-6*e-16*b ≤ x := by grind

theorem rescue (u : Rat) (ht : 0 < u) (h : u ≤ 1/4) :
    u/2 + 4*u^2 < 4*u := by
  have := Rat.mul_nonneg (show 0 ≤ u by grind) (show 0 ≤ 1/4-u by grind)
  grind

#print axioms tail
#print axioms noStall
#print axioms transientRobust
#print axioms rescue
end Sector
