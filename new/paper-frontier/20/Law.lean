import Std
namespace Flux
set_option autoImplicit false
set_option maxRecDepth 100000
set_option maxHeartbeats 80000000

def parity (x : Nat) : Nat :=
  let x := x ^^^ (x >>> 8)
  let y := x ^^^ (x >>> 4)
  let z := y ^^^ (y >>> 2)
  (z ^^^ (z >>> 1)) % 2
def act (gamma : List Nat) (h : Nat) (t : Nat × Nat) (i : Nat) : Nat × Nat :=
  let z := t.1 &&& gamma[i]!
  if ((h >>> i) % 2) = parity z then t
  else (t.1 ^^^ (1 <<< i), t.2 ^^^ parity (z >>> (i+1)))


def word := [1, 5, 4, 3, 1, 3, 4, 7, 3, 1, 2, 8, 7, 3, 1, 4, 9, 8, 7, 3, 1, 2, 6, 10, 9, 8, 7, 3, 1, 2, 4, 1, 3, 5, 4, 2, 1, 2, 4, 5, 7, 3, 1, 2, 6, 8, 7, 3, 1, 2, 4, 1, 3, 7, 9, 10, 8, 9, 7, 3, 1, 4, 2, 1, 3, 7, 8, 6, 2, 1, 3, 7, 3, 1, 4, 2, 1, 3, 7, 8, 9, 10, 6, 2, 1, 3, 7, 8, 9, 4, 1, 3, 7, 8, 2, 1, 3, 7, 2, 5, 1, 4, 3, 2, 1, 2, 3, 4, 1, 5, 2]
def gamma := [16, 28, 98, 130, 3, 68, 36, 264, 640, 1280, 512]
def probes : List Nat := [16, 3, 31, 113, 157, 53, 85, 405, 789, 1045, 1557]
def starts := [16,32,38,96]
def rotate (i : Nat) := word.drop i ++ word.take i
def response (y i : Nat) := (rotate i).foldl (act gamma y) (0,0)
def code (y : Nat) := starts.foldr (fun i z => (response y i).2 + 2*z) 0
theorem decoder :
    probes.map code = [0,2,9,1,3,14,8,5,13,4,12] ∧
    (probes.map code).Nodup ∧
    (starts.all fun i => probes.all fun h => (response h i).1 == 0) = true := by
  decide +kernel
#print axioms decoder
theorem columns : word.length = 111 ∧
    (List.range 11).map (fun i => (response (1 <<< i) 0).1) =
      [0,0,1388,1388,0,1388,1388,0,1388,0,1388] := by decide +kernel
#print axioms columns
end Flux
