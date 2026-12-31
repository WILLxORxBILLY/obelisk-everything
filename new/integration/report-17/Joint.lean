import Std

namespace Integration17

theorem clock (r : Nat) (h : 64*174 < 64*r) : 1050 ≤ 6*r := by omega

theorem forced (a b : Nat) (ha : 2 ≤ a) (hb : 3 ≤ b)
    (cross : a = 2 → 4 ≤ b) : 6 ≤ a+b := by omega

theorem adaptive (a b c d u : Bool)
    (live : ¬(a = b ∧ a = c ∧ a = d)) :
    (if a != b then u && (a ^^ b)
     else if a != c then u && (a ^^ c)
     else u && (a ^^ d)) = u := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases u <;> simp_all

theorem flip (a b c d : Bool) :
    let t := a ^^ b ^^ c ^^ d
    ((a ^^ t) ^^ (b ^^ t) ^^ (c ^^ t) ^^ (d ^^ t)) = t := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem callBound (x : Nat) (h : 28 ≤ 2^x) : 5 ≤ x := by
  by_cases k : x < 5
  · have g : 2^x ≤ 2^4 := Nat.pow_le_pow_right (by decide) (by omega)
    omega
  · omega

theorem commonFail (d0 d1 d2 d3 d4 d5 : Nat)
    (a : 28 ≤ d5) (b : d5 ≤ 2*d4) (c : d4 ≤ 2*d3)
    (d : d3 ≤ 2*d2) (e : d2 ≤ 2*d1) (f : d1 ≤ 2*d0) :
    56 ≤ d0+d1+d2+d3+d4+d5 := by omega

theorem cycle (q d k : Nat) (h : 2*(3*q-d) ≤ q) (hq : q = 2*k+1) :
    5*k+3 ≤ d := by omega

theorem sectorLoad (m a b c d : Nat) (ha : a ≤ m) (hb : b ≤ m)
    (hc : c ≤ m) (hd : d ≤ m) (h : 16 ≤ a+b+c+d) : 4 ≤ m := by omega

theorem scaledLoss (e x z g : Int) (bound : 6*e ≥ 3*x+2*g+z)
    (nonneg : 0 ≤ x) (signed : -x ≤ z) : 6*e ≥ 2*g := by omega

theorem price : [1,1,1,3,3,3,3,3,3,9,57,375,375,1191,25532].sum = 27560 := by decide
theorem baseline : [1,1,1,2,3,3,3,3,3,5,55,375,375,1191,25532].sum = 27553 := by decide

#print axioms adaptive
#print axioms commonFail
#print axioms cycle
#print axioms scaledLoss
end Integration17

namespace Integration17
theorem load (r s d : Nat) (hr : r ≤ d) (hs : s ≤ d) : r+s ≤ 2*d := by omega

theorem overlap (x y c : Nat) (hc : 8 < c)
    (hx : c ≤ x+4) (hy : c ≤ y+4) : c < x+y := by omega

theorem half (x y : Nat) (hx : 4 ≤ x) (hy : 4 ≤ y)
    (h : x+y ≤ 8) : x = 4 ∧ y = 4 := by omega

theorem joint (a x y z v t w : Nat) (m : a ≤ x) (r : 2*a ≤ y)
    (k : 4*a ≤ z+a/2) (f : 28*a ≤ w) (h : w ≤ 2*t) (l : t ≤ 2*v) :
    1+56*a-a/2 ≤ 1+x+y+z+v+t+w := by omega

theorem counts : 1+56*946-946/2 = 52504 ∧ 1+56*64-64/2 = 3553 := by decide
#print axioms joint
end Integration17
