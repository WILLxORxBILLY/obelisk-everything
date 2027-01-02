import Std
namespace ReturnTrials

-- Left endpoint clean bound, right endpoint tag bound, scaled by 256.
def ok (j : Nat) : Bool :=
  let a := 256^2 + j^2
  let b := 256^2 + (j+1)^2
  let v := 64*b^2 + (7*b+512*(j+1))^2
  let w := 128*b^2
  (20*(256^2)^47*v^26 < a^47*w^26 : Bool)

set_option maxRecDepth 8192 in
set_option maxHeartbeats 1600000 in
theorem grid : (List.range 256).all ok = true := by decide +kernel

theorem sealed : 20*15^47 < 16^47 ∧ 16^46 < 20*15^46 := by decide +kernel
theorem common : 128^24 < 20*113^24 := by decide +kernel

-- Interior attack at t = 1/15. h = 225/226. f = 403/452.
theorem interior : 226^47*(2*452^2)^25 <
    20*225^47*(452^2+403^2)^25 := by decide +kernel

theorem adjacent : 226^55*(2*452^2)^25 <
    20*225^55*(452^2+403^2)^25 := by decide +kernel

#print axioms adjacent
#print axioms grid
#print axioms sealed
#print axioms common
#print axioms interior
end ReturnTrials
