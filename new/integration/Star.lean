import Six
namespace Six
set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
def left270 : W := [4, 5, 0, 7, 4, 5, 7, 4, 5, 3, 7, 7, 4, 5, 4, 6, 5, 4, 6, 5, 4, 2, 6, 1, 6, 5, 4]
def right270 : W := [0, 7, 4, 5, 4, 5, 3, 7, 4, 5, 3, 7, 4, 6, 5, 4, 5, 4, 2, 6, 5, 4, 2, 1, 6]
def star270 : List M := [112, 112, 3, 3, 69, 69, 5, 5, 137, 137, 9, 9]
theorem fails270 : twin star270 left270 right270 1 = true := by decide
theorem outputs270 : (act 1 left270).2 = 35 ∧ (act 1 right270).2 = 19 := by decide
#print axioms fails270
#print axioms outputs270
end Six
