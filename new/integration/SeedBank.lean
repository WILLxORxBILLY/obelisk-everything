import Six
namespace Six
theorem seed_failure : twin rows [0,1,2,3,6,4,7,3,4,5,7,1,3,4,5,6,2,0,4,5,6,7] [0,1,2,3,6,4,7,3,7,4,5,1,3,6,2,4,5,0,6,7,4,5] 1 = true := by
  set_option maxRecDepth 8192 in
    set_option maxHeartbeats 4000000 in
      decide
#print axioms seed_failure
end Six
