import SignedPrice

namespace Transfer
open Eight
set_option maxRecDepth 40000
set_option maxHeartbeats 50000000

-- Orientation zero on the 15 incomplete visits. Both on the 44 complete visits.
abbrev Demand := Route × Bool
def distinctDemands : List Demand := coincident.flatMap fun w =>
  if w.length == 9 then [(w,false),(w,true)] else [(w,false)]

-- X and W alone vary. A and every other held operand are fixed.
-- The disturbances are chosen only after all nine responses.
def exposed (b : Bool) (d : Demand) : W × W :=
  let x₀ := twist (target b) d.2
  let w := mul x₀ (actor b 0)
  let x := (service b x₀ d.1).1
  if d.1.length == 9 then (twist x x.2, twist w d.2) else (x,w)

theorem familySize : distinctDemands.length = 103 ∧ distinctDemands.Nodup := by
  decide +kernel

theorem collision (b : Bool) :
    distinctDemands.all (fun d => exposed b d == (target b,witness b)) = true := by
  cases b <;> decide +kernel

theorem jointBound (b : Bool) {m : Nat} (storage : Demand → Fin m)
    (recover : W × W → Fin m → Demand)
    (h : ∀ d ∈ distinctDemands, recover (exposed b d) (storage d) = d) : 103 ≤ m := by
  have sufficient : ∀ d ∈ distinctDemands, recover (target b,witness b) (storage d) = d := by
    intro d hd
    have eq : exposed b d = (target b,witness b) := by
      simpa using (List.all_eq_true.mp (collision b)) d hd
    rw [← eq, h d hd]
  have bound := price distinctDemands familySize.2 storage (recover (target b, witness b)) sufficient
  rwa [familySize.1] at bound

theorem delayedSample (x a : W) :
    (mul (mul x a) (inv a)).2 = x.2 := by
  rw [inverseRight]
end Transfer
#print axioms Transfer.familySize
#print axioms Transfer.collision
#print axioms Transfer.jointBound
#print axioms Transfer.delayedSample
