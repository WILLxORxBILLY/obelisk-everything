import Std
namespace S4
def third (a b c d : Int) := a - 3*b + 3*c - d
theorem filter (a b c d e f g h : Int) :
  (a-b-c+d-e+f+g-h) = third a b c d + 2*third b c d e +
  2*third c d e f + 2*third d e f g + third e f g h := by
  unfold third
  omega
theorem budget (a b c d e f g h L : Int)
    (u : third a b c d ≤ L) (v : third b c d e ≤ L) (w : third c d e f ≤ L)
    (x : third d e f g ≤ L) (y : third e f g h ≤ L) :
    a-b-c+d-e+f+g-h ≤ 8*L := by
  rw [filter]
  omega
def moment (mask k : Nat) := (List.range 8).foldl
  (fun acc i => acc + if mask.testBit i then i^k else 0) 0
def designs := (List.range 256).filter fun m =>
  moment m 0 == 4 && moment m 1 == 14 && moment m 2 == 70
theorem unique : designs = [105,150] := by decide +kernel
theorem noCubic : moment 105 3 ≠ 392 ∧ moment 150 3 ≠ 392 := by decide +kernel
theorem denominator (s z x : Nat) (h : s = z+x) (hz : z = 4*256) (hx : x = 4*256) :
    s = 2048 ∧ z = 8*128 ∧ x = 8*128 := by omega
end S4
#print axioms S4.filter
#print axioms S4.budget
#print axioms S4.unique
#print axioms S4.noCubic
#print axioms S4.denominator
