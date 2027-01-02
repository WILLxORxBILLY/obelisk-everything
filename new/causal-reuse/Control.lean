import Std
namespace Reuse

def pick (a b c d x t : Bool) : Bool :=
  if a != c then (if a then b else d)
  else if t == b then
    if a == t then a else if a then d else x
  else if b then a else x

theorem correct (a b c d x t : Bool) (h : (a && b) = false)
    (k : (c && d) = false) (z : a = c → (x && t) = false) :
    pick a b c d x t = false := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases x <;> cases t <;>
    simp_all [pick]

theorem matchSector (a c k l r : Bool) :
    (xor (xor (xor (xor a c) k) l) (xor (xor k l) r) = r) ↔ a = c := by
  cases a <;> cases c <;> cases k <;> cases l <;> cases r <;> decide

theorem cap (x y : Nat) (hx : x ≤ 14) (hy : y ≤ 14) :
    x+y+6 ≤ 34 := by omega

theorem recycled (u v w q : Bool) (h : xor u v = true) (j : xor w q = false) :
    xor (xor u v) (xor w q) = true := by simp [h,j]

#print axioms correct
#print axioms matchSector
#print axioms cap
#print axioms recycled
end Reuse
