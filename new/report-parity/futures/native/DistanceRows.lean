import DistanceCert

/-! Direct check of the one switched pair, independent of the lower bound. -/
namespace DistanceRows
open Cert_Distance ObeliskDictionary ObeliskDictionary.SignedWord
set_option autoImplicit false

abbrev W := SignedWord 3
abbrev E := Nat × Nat
def bank := (List.range 6).flatMap fun i =>
  ((List.range 6).filter (· != i)).map (fun j => (i,j))

def undirected (x : E) : E :=
  if x.1 < x.2 then x else x.swap

def switched (x a : E) : Bool :=
  let u := undirected x
  let v := undirected a
  (u == (0,2) && v == (1,2)) || (u == (1,2) && v == (0,2))

-- Use ordered endpoints as independent names for the 30 signed words.
def base (x a : E) : E :=
  let (i,j) := x
  let (k,l) := a
  if (i == k && j == l) || (i == l && j == k) then x
  else if j == k then (i,l)
  else if i == l then (j,k)
  else if i == k then (l,j)
  else if j == l then (k,i)
  else x

def step (x a : E) : E :=
  let y := base x a
  if switched x a then y.swap else y

def stars := [one 3,alg_e01,alg_e02,alg_e03,alg_e04,alg_e05]
def word (x : E) :=
  mul (inv (stars.getD x.1 (one 3))) (stars.getD x.2 (one 3))

def checkPair (x a : E) : Bool :=
  let u := mul (word x) (word a)
  let v := mul (word a) (word x)
  let w := if eqWord u v then word x else if switched x a then v else u
  eqWord (word (step x a)) w

theorem routed : bank.all (fun x => bank.all (checkPair x)) = true := by decide +kernel

theorem distinct : bank.all (fun x => bank.all fun y =>
    eqWord (word x) (word y) == (x == y)) = true := by decide +kernel

theorem permutations : bank.all (fun a =>
    (bank.map fun x => step x a).all (fun v => bank.contains v) &&
    decide (bank.map fun x => step x a).Nodup) = true := by decide +kernel

def fail (x y a : E) := step (step x y) a != step (step x a) (step y a)
def count (x : E) := (bank.map fun y => (bank.filter (fail x y)).length).sum

theorem signed_count : bank.length = 30 ∧ (bank.map count).sum = 608 := by decide +kernel

def moved (a : E) := (bank.filter fun x => step (step x a) a != x).length

theorem obstruction :
    moved (0,1) = 16 ∧ moved (1,0) = 16 ∧ moved (0,2) = 12 ∧ moved (2,0) = 12 := by
  decide +kernel

#print axioms routed
#print axioms distinct
#print axioms permutations
#print axioms signed_count
#print axioms obstruction
end DistanceRows
