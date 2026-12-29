import Six
namespace Six
set_option maxRecDepth 8192
set_option maxHeartbeats 8000000

def u11 : W := [0,2,7,4,5,1,3,6,2,7,4,5]
def v11 : W := [4,5,0,7,1,6,2,3,4,5,6,7]
def five : List M := [112,69,137,10,12]

theorem five_and_order :
    twin five u11 v11 1 = true ∧
    (act 186 u11).1 = [7,7,4,5] ∧ (act 186 v11).1 = [4,5,7,7] ∧
    (act 1 u11).2 = 117 ∧ (act 1 v11).2 = 69 := by decide

#print axioms five_and_order
end Six
