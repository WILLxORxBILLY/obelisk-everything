import Calibration
namespace Witness
open Calibration

def correction (r a x : D) : D :=
  if !pair a r && pair r x then add a r else 0

def step (a x : D) : D :=
  let y := if pair a x then add x a else x
  add (add (add y (correction 1 a x)) (correction 4 a x)) (correction 5 a x)

-- Cycle 1,4,5 and apply the dual cycle to 2,10,8.
def cycle (x : D) : D :=
  let l : List D := [0,4,10,14,5,1,15,11,2,6,8,12,7,3,13,9]
  l[x.val]?.getD 0

theorem witness : pair 1 2 = true ∧ pair 8 1 = false ∧ pair 8 2 = false ∧
    step 1 2 = 7 ∧ pair 8 (step 1 2) = true := by decide

theorem reversible : ∀ a x : D, a ≠ 0 → step a (step a x) = x ∧
    pair a (step a x) = pair a x ∧ step a a = a ∧ (x ≠ 0 → step a x ≠ 0) := by
  decide +kernel

theorem noPreferred : ∀ a x : D, cycle (cycle (cycle a)) = a ∧
    (a ≠ 0 → cycle a ≠ a) ∧ pair (cycle a) (cycle x) = pair a x ∧
    step (cycle a) (cycle x) = cycle (step a x) := by
  decide +kernel

theorem positive : ∀ a b x : D, pair a b = true →
    pair a (step b (step a x)) = pair b x := by
  decide +kernel
#print axioms witness
#print axioms reversible
#print axioms noPreferred
#print axioms positive
end Witness
