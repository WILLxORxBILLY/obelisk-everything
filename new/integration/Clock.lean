import Star
namespace Six
set_option maxRecDepth 16384
set_option maxHeartbeats 20000000
def loopA : W := [4, 5, 0, 7, 4, 5, 7, 4, 5, 3, 7, 7, 4, 5, 4, 6, 5, 4, 6, 5, 4, 2, 6, 1, 6, 5, 4, 6, 1, 2, 4, 4, 6, 2, 4, 4, 4, 4, 6, 4, 7, 3, 4, 4, 7, 3, 4, 4, 4, 4, 7, 0]
def loopB : W := [0, 7, 4, 5, 4, 5, 3, 7, 4, 5, 3, 7, 4, 6, 5, 4, 5, 4, 2, 6, 5, 4, 2, 1, 6, 4, 4, 6, 1, 6, 2, 4, 4, 6, 4, 4, 6, 4, 4, 4, 7, 7, 3, 4, 4, 7, 4, 4, 7, 0, 4, 4]
theorem clock : loopA.length = 52 ∧ loopB.length = 52 ∧
    twin star270 loopA loopB 1 = true := by decide
#print axioms clock
end Six
