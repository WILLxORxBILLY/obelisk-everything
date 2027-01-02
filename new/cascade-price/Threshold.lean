import Std
set_option maxHeartbeats 8000000

/- Four actors, ordered along the native comparison path. -/
namespace PathGate
abbrev V := BitVec 4
def t (a b : V) : V :=
  let u := (a <<< 1) ^^^ (a >>> 1)
  let z := u &&& b
  if z[0] ^^ z[1] ^^ z[2] ^^ z[3] then b ^^^ a else b

def go (x y : V) (w : List V) := w.foldl (fun b a => t (if a == 0 then x else a) b) y
def flip : List V := [2,4,0,8,4,0,4,0,8,4,2]
def shift : List V := [4,0,8,4,0,4,0,2,4,8,4,2,0,4,0,4,0,8,4,2]
def plane (x : V) : Bool := x == 1 || x == 2 || x == 3

theorem restore (x y : V) : t x (t x y) = y := by
  revert x y
  decide +kernel

theorem conditional_swap (x y : V) (hx : plane x) (hy : plane y) :
    go x y flip = if x == 1 then t 3 y else y := by
  revert x y
  decide +kernel

theorem controlled_cycle (x : V) (hx : plane x) (y : V) :
    go x y shift = if x == 1 then t 1 (t 2 y) else y := by
  revert x y
  decide +kernel
end PathGate

namespace Obstruction
/- An affine table cannot realize the four rows obtained by restricting the flip. -/
theorem cross (f : Bool → Bool → Fin 3)
    (aff : f false false + f true true = f false true + f true false)
    (p : f false false = 1) (q : f false true = 0)
    (r : f true false = 0) (s : f true true = 1) : False := by
  rw [p,q,r,s] at aff
  revert aff
  decide

/- Entanglement-assisted bit bound vs balanced optimum after clearing denominators. -/
theorem gap (n : Nat) (large : n ≥ 9) : 2*(n+1) < 3*(n-1) := by omega
end Obstruction

#print axioms PathGate.restore
#print axioms PathGate.conditional_swap
#print axioms PathGate.controlled_cycle
#print axioms Obstruction.cross
#print axioms Obstruction.gap
