import Std

/-! Finite certificate for a length-fifteen binary CSS pair. Masks use coordinate
zero as the least significant bit. Logical columns are images of the input basis. -/
namespace Witness15
set_option autoImplicit false
set_option maxRecDepth 20000
set_option maxHeartbeats 0

def hx : List Nat := [16511,8343,4316,2233,1227,754,430]
def hz : List Nat := [16511,8910,5097,2874,1437]
def lx : List Nat := [16395,8330,4239]
def lz : List Nat := [101,57,46]
def sites := List.range 15
def unit (i : Nat) := 2^i
def weight (w : Nat) := (sites.filter (fun i => w.testBit i)).length
def dot (x z : Nat) := weight (x &&& z) % 2
def perp (w : Nat) (b : List Nat) := b.all (fun a => dot w a == 0)
def span : List Nat → List Nat
  | [] => [0]
  | a :: b => let s := span b; s ++ s.map (fun v => v ^^^ a)
def label (w : Nat) (b : List Nat) := ((b.zipIdx).map (fun (a,i) => (dot w a)*2^i)).sum

/-- The two normalizer bases extend the two stabilizer bases by paired logicals. -/
theorem cssBases : (hx.all (fun x => perp x hz) && lx.all (fun x => perp x hz) &&
    lz.all (fun z => perp z hx) && ((span hx).eraseDups.length == 128) &&
    ((span hz).eraseDups.length == 32) && (lx.map (label · lz) == [1,2,4])) = true := by decide

/-- Masks formed by at most three distinct sites, including the identity. -/
def small : List Nat := 0 :: (sites.flatMap fun i => unit i :: ((List.range i).flatMap fun j =>
    (unit i ||| unit j) :: ((List.range j).map fun k => unit i ||| unit j ||| unit k)))

/-- Every commuting small error lies in the corresponding stabilizer, and the two
    indicated normalizer words of weight four are not stabilizers. -/
theorem distances : (small.length == 576 &&
    (small.all (fun w => !(perp w hz) || (span hx).contains w)) &&
    (small.all (fun w => !(perp w hx) || (span hz).contains w)) &&
    (weight 16395 == 4) && perp 16395 hz && !((span hx).contains 16395) &&
    (weight 16397 == 4) && perp 16397 hx && !((span hz).contains 16397)) = true := by decide

def gates : List (Nat × Nat × List Nat) := [
  (0,1,[3,14,6,0,5,4,2,11,13,9,10,7,12,8,1]),
  (0,2,[14,3,5,1,6,2,4,8,7,9,10,13,12,11,0]),
  (1,0,[2,14,0,4,3,6,5,7,8,13,10,12,11,9,1]),
  (1,2,[4,5,3,2,0,1,14,7,8,12,10,13,9,11,6]),
  (2,0,[6,4,5,14,1,2,0,7,10,13,8,11,12,9,3]),
  (2,1,[4,6,14,5,0,3,1,7,13,10,9,11,12,8,2])]
def move (p : List Nat) (w : Nat) := ((p.zipIdx).map (fun (dest,i) => if w.testBit i then unit dest else 0)).sum
def cols (i j : Nat) := (List.range 3).map (fun a => if a == j then unit a ^^^ unit i else unit a)
def certified (g : Nat × Nat × List Nat) :=
  let (i,j,p) := g
  (p.length == 15) && sites.all (fun a => p.contains a) && hx.all (fun w => (span hx).contains (move p w)) &&
  hz.all (fun w => (span hz).contains (move p w)) &&
  (lx.map (fun w => label (move p w) lz) == cols i j) &&
  (lz.map (fun w => label (move p w) lx) == cols j i)

/-- Each ordered pair is present, with the elementary X action and its inverse transpose on Z. -/
theorem allGates : gates.map (fun (i,j,_) => (i,j)) =
    [(0,1),(0,2),(1,0),(1,2),(2,0),(2,1)] ∧ gates.all certified = true := by decide

#print axioms cssBases
#print axioms distances
#print axioms allGates

def otherX : List Nat := [16511,8325,4295,2278,1206,670,394]
def otherZ : List Nat := [16511,8871,5108,2845,1486]
def fours (b : List Nat) (w : Nat) := ((span b).map (fun a => a ^^^ w)).filter (fun u => weight u == 4)
def disjoint44 (xs zs : List Nat) (a b : Nat) :=
  let z4 := fours zs b
  ((fours xs a).map (fun u => (z4.filter (fun v => u &&& v == 0)).length)).sum

/-- An explicit coefficient of the mixed logical Pauli enumerator distinguishes
    the two codes, although ordinary weights do not. -/
theorem mixedCounts : disjoint44 hx hz 16395 57 = 12 ∧ disjoint44 hx hz 16395 46 = 12 ∧
    disjoint44 otherX otherZ 16395 602 = 14 ∧ disjoint44 otherX otherZ 16395 301 = 15 := by decide

theorem otherPairing : let xs := [16395,4233,2191]; let zs := [929,602,301];
    (otherX.all (fun w => perp w otherZ) && xs.all (fun w => perp w otherZ) &&
     zs.all (fun w => perp w otherX) && (xs.map (label · zs) == [1,2,4]) &&
     ((span otherX).eraseDups.length == 128) && ((span otherZ).eraseDups.length == 32)) = true := by decide
#print axioms mixedCounts
#print axioms otherPairing
end Witness15


#print axioms Witness15.cssBases
#print axioms Witness15.distances
#print axioms Witness15.allGates
#print axioms Witness15.mixedCounts
#print axioms Witness15.otherPairing
