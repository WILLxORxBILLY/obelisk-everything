import Gate
namespace Landscape
open Gate Receipt
set_option maxHeartbeats 80000000
set_option maxRecDepth 20000
-- Twice the real potential. Evaluate the 36 linear and pair XOR masks.
def weights (g : Bool) : List Int :=
  if g then [0,4,2,-10,-6,9,4,2,-2,9,11,5,0,4,0,-2,5,-5,7,0,2,-1,1,2,-6,2,0,-2,-2,5,0,7,-5,2,-9,-2]
  else [-4,5,5,-5,-5,5,5,5,0,5,1,-3,0,0,0,-18,3,0,0,5,-4,8,4,2,2,2,2,4,-18,3,5,0,0,-4,-16,4]
def masks : List Nat :=
  [1,2,3,4,5,6,8,9,10,12,16,17,18,20,24,32,33,34,36,40,48,64,65,66,68,72,80,96,128,129,130,132,136,144,160,192]
def energy (g : Bool) (z : V × V) : Int :=
  ((masks.zip (weights g)).map (fun (m,c) =>
    if dot z.1 (BitVec.ofNat 4 m) ^^ dot z.2 (BitVec.ofNat 4 (m/16))
    then c else 0)).sum
def verify (g : Bool) (z : V × V) : Nat → Bool
 | 0 => (menu g z.1 z.2).isEmpty &&
        ([1,2,4,8,15] : List V).all (fun a => decide (energy g z ≤ energy g (step a z.1 z.2)))
 | n+1 =>
   let here := energy g z
   let choices := menu g z.1 z.2
   !choices.isEmpty && ([1,2,4,8,15] : List V).all (fun a =>
     let t := step a z.1 z.2
     if choices.contains a then (here == energy g t + 2) && verify g t n
     else decide (here ≤ energy g t))
theorem allContacts (g : Bool) : verify g (0,14) 9 = true := by
  cases g <;> decide
#print axioms allContacts
end Landscape
