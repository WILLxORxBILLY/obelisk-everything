import Std
namespace Guard
def rows : List Nat := [0,15,1,14,6,8,3,13,0,13,9,4,6,10,11,7]
def parity (x : Nat) : Nat :=
  (x+x/2+x/4+x/8)%2
def slice (u b : Nat) : List Nat :=
  (List.range 16).filter fun x => parity (u &&& x) == b
def test (u b : Nat) : Bool :=
  let s := slice u b
  s.length == 8 && (List.range 15).all fun j =>
    let k := (s.filter fun x => parity (rows[x]! &&& (j+1)) == 1).length
    2 ≤ k && k ≤ 6
set_option maxRecDepth 10000 in
set_option maxHeartbeats 3000000 in
theorem protected_slices :
    (List.range 15).all (fun j => test (j+1) 0 && test (j+1) 1) = true := by
  decide +kernel

def actors : List Nat := [2,3,4,6,12,15]
theorem palette :
    (List.range 16).all (fun j => actors.any fun x => actors.any fun y => (x ^^^ y) == j) = true := by
  decide +kernel
theorem shortfall : 8^2+15*2^2 < 16*8 ∧ 1+5*4/2 < 13 := by decide +kernel

#print axioms protected_slices
#print axioms palette
#print axioms shortfall
end Guard
