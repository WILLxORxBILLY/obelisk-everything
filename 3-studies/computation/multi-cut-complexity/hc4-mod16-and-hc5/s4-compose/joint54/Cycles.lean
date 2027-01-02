import Obelisk
namespace Cycle54
def match2 (a b : Bool) := (true ^^ (a && b))
def match3 (a b c d e f : Bool) :=
  true ^^ (a && b) ^^ (c && d) ^^ (e && f) ^^ (a && c && e) ^^ (b && d && f)
theorem noPair (a b : Bool) : match2 a b = true → (a && b) = false := by
  decide +revert +kernel
#print axioms noPair
theorem noTriangle (a b c d e f : Bool) :
    match2 a b = true → match2 c d = true → match2 e f = true →
    match3 a b c d e f = true → (a && c && e) = false ∧ (b && d && f) = false := by
  decide +revert +kernel
#print axioms noTriangle
theorem path : match2 true false = true ∧ match2 false true = true ∧
    match3 true false true false false true = true := by decide +kernel
#print axioms path
theorem triangle : match3 true false true false true false = false := by decide +kernel
#print axioms triangle
def nz (x i : Nat) := (x >>> (2*i)) % 4 != 0
def good (x : Nat) : Bool :=
  let a := nz x 0
  let b := nz x 1
  let c := nz x 4
  let d := nz x 5
  let e := nz x 3
  let f := nz x 2
  match2 a b && match2 c d && match2 e f && match3 a b c d e f
def count (k : Nat) : Nat := ((List.range 64).filter fun x => good (64*k+x)).length
set_option maxRecDepth 10000
set_option maxHeartbeats 8000000
theorem bucket0 : count 0 = 28 := by decide +kernel
#print axioms bucket0
theorem bucket1 : count 1 = 7 := by decide +kernel
#print axioms bucket1
theorem bucket2 : count 2 = 7 := by decide +kernel
#print axioms bucket2
theorem bucket3 : count 3 = 7 := by decide +kernel
#print axioms bucket3
theorem bucket4 : count 4 = 28 := by decide +kernel
#print axioms bucket4
theorem bucket5 : count 5 = 4 := by decide +kernel
#print axioms bucket5
theorem bucket6 : count 6 = 4 := by decide +kernel
#print axioms bucket6
theorem bucket7 : count 7 = 4 := by decide +kernel
#print axioms bucket7
theorem bucket8 : count 8 = 28 := by decide +kernel
#print axioms bucket8
theorem bucket9 : count 9 = 4 := by decide +kernel
#print axioms bucket9
theorem bucket10 : count 10 = 4 := by decide +kernel
#print axioms bucket10
theorem bucket11 : count 11 = 4 := by decide +kernel
#print axioms bucket11
theorem bucket12 : count 12 = 28 := by decide +kernel
#print axioms bucket12
theorem bucket13 : count 13 = 4 := by decide +kernel
#print axioms bucket13
theorem bucket14 : count 14 = 4 := by decide +kernel
#print axioms bucket14
theorem bucket15 : count 15 = 4 := by decide +kernel
#print axioms bucket15
theorem bucket16 : count 16 = 19 := by decide +kernel
#print axioms bucket16
theorem bucket17 : count 17 = 7 := by decide +kernel
#print axioms bucket17
theorem bucket18 : count 18 = 7 := by decide +kernel
#print axioms bucket18
theorem bucket19 : count 19 = 7 := by decide +kernel
#print axioms bucket19
theorem bucket20 : count 20 = 0 := by decide +kernel
#print axioms bucket20
theorem bucket21 : count 21 = 0 := by decide +kernel
#print axioms bucket21
theorem bucket22 : count 22 = 0 := by decide +kernel
#print axioms bucket22
theorem bucket23 : count 23 = 0 := by decide +kernel
#print axioms bucket23
theorem bucket24 : count 24 = 0 := by decide +kernel
#print axioms bucket24
theorem bucket25 : count 25 = 0 := by decide +kernel
#print axioms bucket25
theorem bucket26 : count 26 = 0 := by decide +kernel
#print axioms bucket26
theorem bucket27 : count 27 = 0 := by decide +kernel
#print axioms bucket27
theorem bucket28 : count 28 = 0 := by decide +kernel
#print axioms bucket28
theorem bucket29 : count 29 = 0 := by decide +kernel
#print axioms bucket29
theorem bucket30 : count 30 = 0 := by decide +kernel
#print axioms bucket30
theorem bucket31 : count 31 = 0 := by decide +kernel
#print axioms bucket31
theorem bucket32 : count 32 = 19 := by decide +kernel
#print axioms bucket32
theorem bucket33 : count 33 = 7 := by decide +kernel
#print axioms bucket33
theorem bucket34 : count 34 = 7 := by decide +kernel
#print axioms bucket34
theorem bucket35 : count 35 = 7 := by decide +kernel
#print axioms bucket35
theorem bucket36 : count 36 = 0 := by decide +kernel
#print axioms bucket36
theorem bucket37 : count 37 = 0 := by decide +kernel
#print axioms bucket37
theorem bucket38 : count 38 = 0 := by decide +kernel
#print axioms bucket38
theorem bucket39 : count 39 = 0 := by decide +kernel
#print axioms bucket39
theorem bucket40 : count 40 = 0 := by decide +kernel
#print axioms bucket40
theorem bucket41 : count 41 = 0 := by decide +kernel
#print axioms bucket41
theorem bucket42 : count 42 = 0 := by decide +kernel
#print axioms bucket42
theorem bucket43 : count 43 = 0 := by decide +kernel
#print axioms bucket43
theorem bucket44 : count 44 = 0 := by decide +kernel
#print axioms bucket44
theorem bucket45 : count 45 = 0 := by decide +kernel
#print axioms bucket45
theorem bucket46 : count 46 = 0 := by decide +kernel
#print axioms bucket46
theorem bucket47 : count 47 = 0 := by decide +kernel
#print axioms bucket47
theorem bucket48 : count 48 = 19 := by decide +kernel
#print axioms bucket48
theorem bucket49 : count 49 = 7 := by decide +kernel
#print axioms bucket49
theorem bucket50 : count 50 = 7 := by decide +kernel
#print axioms bucket50
theorem bucket51 : count 51 = 7 := by decide +kernel
#print axioms bucket51
theorem bucket52 : count 52 = 0 := by decide +kernel
#print axioms bucket52
theorem bucket53 : count 53 = 0 := by decide +kernel
#print axioms bucket53
theorem bucket54 : count 54 = 0 := by decide +kernel
#print axioms bucket54
theorem bucket55 : count 55 = 0 := by decide +kernel
#print axioms bucket55
theorem bucket56 : count 56 = 0 := by decide +kernel
#print axioms bucket56
theorem bucket57 : count 57 = 0 := by decide +kernel
#print axioms bucket57
theorem bucket58 : count 58 = 0 := by decide +kernel
#print axioms bucket58
theorem bucket59 : count 59 = 0 := by decide +kernel
#print axioms bucket59
theorem bucket60 : count 60 = 0 := by decide +kernel
#print axioms bucket60
theorem bucket61 : count 61 = 0 := by decide +kernel
#print axioms bucket61
theorem bucket62 : count 62 = 0 := by decide +kernel
#print axioms bucket62
theorem bucket63 : count 63 = 0 := by decide +kernel
#print axioms bucket63
theorem bucketTotal : (28 + 7 + 7 + 7 + 28 + 4 + 4 + 4 + 28 + 4 + 4 + 4 + 28 + 4 + 4 + 4 + 19 + 7 + 7 + 7 + 0 + 0 + 0 + 0 + 0 + 0 + 0 + 0 + 0 + 0 + 0 + 0 + 19 + 7 + 7 + 7 + 0 + 0 + 0 + 0 + 0 + 0 + 0 + 0 + 0 + 0 + 0 + 0 + 19 + 7 + 7 + 7 + 0 + 0 + 0 + 0 + 0 + 0 + 0 + 0 + 0 + 0 + 0 + 0) = 289 := by decide +kernel
#print axioms bucketTotal
end Cycle54
