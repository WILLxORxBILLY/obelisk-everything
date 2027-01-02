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

namespace Signed
-- indices 1..5, with negative indices denoting negative Majorana generators.
def rot (u v sign : Int) (x : Int) : Int :=
  if x == u then -sign*v else if x == -u then sign*v else
  if x == v then sign*u else if x == -v then -sign*u else x

def action (x : Fin 3) (s : Bool) (z : Int) (a : Nat) : Int :=
  match a with
  | 1 => rot 1 2 1 z
  | 2 => rot 2 3 1 z
  | 4 => rot 3 4 1 z
  | 8 => rot 4 5 1 z
  | _ => rot (if x == 1 then 2 else 1) (if x == 0 then 2 else 3)
             (if s then -1 else 1) z

def program : List Nat :=
 [0,4,2,8,4,0,4,2,1,0,4,8,4,0,1,2,2,2,4,0,4,8,2,2,2,4,0,1]

theorem clean : ∀ x : Fin 3, ∀ s : Bool,
    [1,2,3,4,5].map (fun z => program.foldl (action x s) z) =
    if x == 0 then [2,3,1,4,5] else [1,2,3,4,5] := by
  decide +kernel

theorem defect : [1,2,3,4,5].map (fun z =>
    [4,0,8,4,0,4,0,2,4,8,4,2,0,4,0,4,0,8,4,2].foldl (action 1 false) z)
    = [1,-2,-3,-4,-5] := by
  decide +kernel
end Signed
#print axioms Signed.clean
#print axioms Signed.defect
