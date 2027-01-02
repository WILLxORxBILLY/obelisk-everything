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


def word := [2, 5, 4, 9, 3, 1, 9, 8, 4, 3, 9, 6, 1, 6, 9, 3, 4, 8, 9, 1, 3, 9, 4, 0, 8, 3, 9, 1, 4, 6, 9, 1, 3, 8, 0, 5, 9, 3, 4, 8, 0, 9, 1, 3, 8, 9, 3, 4, 9, 1, 6, 10, 5, 0, 7, 8, 3, 9, 1, 4, 9, 3, 8, 0, 5, 10, 2, 5, 0, 8, 3, 9, 4, 1, 9, 3, 8, 0, 5, 10, 5, 0, 8, 3, 9, 4, 1, 9, 3, 8, 7, 0, 5, 10, 6, 1, 9, 4, 3, 9, 8, 3, 1, 9, 0, 8, 4, 3, 9, 5, 0, 8, 3, 1, 9, 6, 4, 1, 9, 3, 8, 0, 10, 7, 5, 10, 0, 5, 2, 10, 8, 3, 9, 0, 8, 3, 1, 9, 6, 4, 1, 9, 3, 8, 5, 0, 5, 8, 3, 9, 1, 4, 6, 9, 1, 3, 8, 0, 9, 3, 8, 10, 2, 5, 0, 10, 5, 7, 10]
def gamma := [288, 576, 1152, 768, 512, 1025, 2, 1028, 9, 26, 164]
def probes := [288, 1025, 1889, 1315, 995, 871, 1255, 1007, 751, 1279, 1791]
def starts := [0, 4, 157, 159]
def rotate (i : Nat) := word.drop i ++ word.take i
def response (y i : Nat) := (rotate i).foldl (act gamma y) (0,0)
def code (y : Nat) := starts.foldr (fun i z => (response y i).2 + 2*z) 0
theorem decoder :
    probes.map code = [12, 8, 4, 0, 6, 14, 2, 5, 1, 11, 10] ∧
    (probes.map code).Nodup ∧
    (starts.all fun i => probes.all fun h => (response h i).1 == 0) = true := by
  decide +kernel
#print axioms decoder
theorem columns : word.length = 169 ∧
    (List.range 11).map (fun i => (response (1 <<< i) 0).1) =
      [1181, 0, 1181, 1181, 1181, 0, 0, 1181, 0, 0, 1181] := by decide +kernel
#print axioms columns
end Flux
namespace Flux
def region := [0, 4, 132, 1028, 1060, 1061, 1317, 1325, 1837, 1839, 1853, 1855, 1343, 1335, 1079, 1078, 1046, 22, 18, 150]
theorem compulsory : 0 ∈ region ∧ 1181 ∉ region ∧
    (region.all fun x => (List.range 11).all fun i =>
       i == 6 || region.contains (act gamma 4 (x,0) i).1) = true := by
  decide +kernel
#print axioms compulsory
end Flux
