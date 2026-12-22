import RawBoundary

/-! A fully reachable two-record machine passing even the six triangle
and six order comparisons. A single command can erase the just formed
order distinction. Values in each row are encoded as 4 visible + hidden. -/
namespace TwistStudy.Memory.React.Formation.Raw
open Return Joint Privilege Circuit
set_option maxHeartbeats 9000000
set_option synthInstance.maxSize 4096
variable {f : Rules} {x : X}
local notation "o" => start f x

def num (y : X) := 4*y.1.val+y.2.val
def slot (n : Nat) : X := (⟨n/4%4,by omega⟩,⟨n%4,by omega⟩)
def collapse (i : Key) (y : X) : X :=
  let rows : List (List Nat) := [
    [4,5,5,7,1,0,1,0,15,13,12,12,8,8,9,11],
    [9,10,10,8,12,15,15,13,0,3,0,2,6,4,6,7],
    [14,15,12,15,11,9,9,10,6,4,5,7,3,2,1,0]]
  slot ((rows[i.val]!).getD (num y) 0)
def route (y : X) : Path :=
  let ws : List Path := [[],[0,0],[1,2,0],[2,1,0],[0],[2,1,0,0],[1,1,0],[0,2,1,0],
    [0,1,0],[1],[1,0,0],[2,0],[1,0],[0,1],[2],[2,2,1,0]]
  ws[num y]!

attribute [local instance] allX
theorem local_tests :
    (∀ y : X, run collapse (0,0) (route y) = y) ∧
    (∀ i y, (collapse i y).1 = xor y.1 (key i) ∧ collapse i (collapse i y) ≠ y) ∧
    (∀ i j k, perm i j k → ∀ y, collapse i (collapse j (collapse k y)) ≠ y ∧
      collapse i (collapse j y) ≠ collapse j (collapse i y)) := by
  unfold perm
  decide +kernel

theorem loss :
    run collapse (0,0) [0,1,2] = (0,1) ∧ run collapse (0,0) [1,0,2] = (0,3) ∧
    run collapse (0,0) [2,0,1,2] = (3,3) ∧ run collapse (0,0) [2,1,0,2] = (3,3) ∧
    ¬Compose collapse (0,0) := by
  refine ⟨rfl,rfl,rfl,rfl,fun c => ?_⟩
  have test : Tests collapse (0,0) := by
    refine ⟨fun i y => (local_tests.2.1 i y.val).1,
      fun i y h => (local_tests.2.1 i y.val).2 (congrArg Subtype.val h),fun y => ?_,c⟩
    have a := local_tests.2.2 0 1 2 (by unfold perm; decide)
    have b := local_tests.2.2 1 0 2 (by unfold perm; decide)
    exact ⟨fun h => (a _).1 (congrArg Subtype.val h),fun h => (b _).1 (congrArg Subtype.val h),
      fun h => (a (collapse 2 y.val)).2 (congrArg Subtype.val h)⟩
  exact (by decide : (0,1) ≠ ((0,3) : X)) (inject test [2] (0,1) (0,3) rfl)

#print axioms local_tests
#print axioms loss
end TwistStudy.Memory.React.Formation.Raw
