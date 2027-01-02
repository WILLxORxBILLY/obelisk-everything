import Std

set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 12000
namespace Unordered54

abbrev Arrow := Nat × Nat
def bit (x i : Nat) : Nat := (x / 2^i) % 2
def link (x y i j : Nat) := bit x i * bit y j + bit x j * bit y i
def test (u v x y : Nat) := (link x y 0 1 + u * link x y 0 2 + v * link x y 1 2) % 2
def run (u v : Nat) (z : List Nat) : List Arrow → Option (List Nat)
  | [] => some z
  | (i,j)::w =>
    if i < 3 && j < 3 && test u v z[i]! z[j]! == 1 then
      run u v (z.set j (z[j]! ^^^ z[i]!)) w
    else none
def result (u v : Nat) (w : List Arrow) : Bool :=
  run u v [1,2,4] (w.flatMap fun e => [e, e.swap]) == some [1,3,4]
theorem both : result 1 1 [(1,2),(0,1),(2,1),(2,0)] = true := by decide +kernel
theorem right : result 0 1 [(0,1),(0,2),(1,0),(2,0),(2,1)] = true := by decide +kernel
theorem left : result 1 0 [(0,2),(1,2),(1,0),(2,1)] = true := by decide +kernel
variable {X : Type} {Y : Type} {Z : Type}
theorem same_answer (q : X → Z) (readout : Y → Z)
    (x y : X) (e : Y) (hx : readout e = q x) (hy : readout e = q y) :
    q x = q y := hx.symm.trans hy
#print axioms both
#print axioms right
#print axioms left
#print axioms same_answer
end Unordered54
