import Counterexample
open ObeliskV6.Bridges.QuaternionFourClass
namespace TripleAudit
set_option maxHeartbeats 80000000
set_option maxRecDepth 8000
def L := List.finRange 16
def visible (x : G) := x.val % 4
def test (m : G → G → G) (p : G → Nat) (allPairs : Bool) (x y z : G) : Bool :=
  p x == 1 && p y == 2 && p z == 3 &&
  m x x != 0 && m x x == m y y && m x x == m z z &&
  (if allPairs then m x y != m y x && m x z != m z x && m y z != m z y
   else m x y != m y x || m x z != m z x || m y z != m z y) &&
  m (m x y) z != 0 && m (m x z) y != 0 &&
  m (m y x) z != 0 && m (m y z) x != 0 &&
  m (m z x) y != 0 && m (m z y) x != 0
def words (m : G → G → G) (x y z : G) : List G :=
  let w := [0,x,y,z,m x y,m x z,m y z,m (m x y) z]
  w ++ w.map (m (m x x))
def triples (m : G → G → G) (p : G → Nat) (strict : Bool) :=
  L.flatMap fun x => L.flatMap fun y =>
    (L.filter (fun z => test m p strict x y z)).map fun z => words m x y z
def result (m : G → G → G) (p : G → Nat) (strict : Bool) (n : Nat) : Prop :=
  (triples m p strict).length = n ∧
  (triples m p strict).all (fun w => L.all fun g => w.contains g) = true
theorem strong : result gmul visible true 32 := by unfold result; decide +kernel
theorem weak : result gmul visible false 32 := by unfold result; decide +kernel
theorem rivalStrong : result RoundTripAudit.mul RoundTripAudit.vis true 0 := by unfold result; decide +kernel
theorem rivalWeak : result RoundTripAudit.mul RoundTripAudit.vis false 8 := by unfold result; decide +kernel
#print axioms strong
#print axioms weak
#print axioms rivalStrong
#print axioms rivalWeak
end TripleAudit
