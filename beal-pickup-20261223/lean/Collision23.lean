import Init
set_option maxRecDepth 4000
/-!
Section 23: collisions at p = 7 found by the joint search (HiGHS), lengths 38, 45, 52 and 54.  Power
means 1..6 equal, the seventh differs.  Kernel evaluation.
-/
namespace Collision23
def S (L : List Int) (j : Nat) : Int := (L.map fun x => x ^ j).sum
def A0 : List Int := [0,7,7,21,28,35,35]
def B0 : List Int := [-2,1,1,1,1,4,4,4,5,5,5,7,8,8,12,13,14,19,19,19,24,25,25,28,30,30,33,33,33,34,34,34,34,34,34,34,37,38]
theorem len0 : A0.length = 7 ∧ B0.length = 38 := ⟨rfl, rfl⟩
theorem six_0 : (List.range 6).all (fun j => 38 * S A0 (j + 1) == 7 * S B0 (j + 1)) = true := by
  decide +kernel
theorem seventh_0 : (38 * S A0 7 == 7 * S B0 7) = false := by
  decide +kernel
def A1 : List Int := [0,7,14,14,21,28,28]
def B1 : List Int := [-2,-1,1,1,2,2,3,3,3,7,8,12,13,13,13,13,13,13,13,13,13,13,14,16,16,17,18,18,22,22,22,24,26,27,27,28,28,28,28,28,28,28,28,29,29]
theorem len1 : A1.length = 7 ∧ B1.length = 45 := ⟨rfl, rfl⟩
theorem six_1 : (List.range 6).all (fun j => 45 * S A1 (j + 1) == 7 * S B1 (j + 1)) = true := by
  decide +kernel
theorem seventh_1 : (45 * S A1 7 == 7 * S B1 7) = false := by
  decide +kernel
def A2 : List Int := [0,7,14,14,14,21,28]
def B2 : List Int := [-2,-1,1,1,1,1,3,3,3,3,3,11,11,11,11,11,13,13,13,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,14,15,15,15,18,20,20,24,25,26,26,26,26,26,26,27,28,31]
theorem len2 : A2.length = 7 ∧ B2.length = 52 := ⟨rfl, rfl⟩
theorem six_2 : (List.range 6).all (fun j => 52 * S A2 (j + 1) == 7 * S B2 (j + 1)) = true := by
  decide +kernel
theorem seventh_2 : (52 * S A2 7 == 7 * S B2 7) = false := by
  decide +kernel
def A3 : List Int := [0,7,7,21,21,35,35]
def B3 : List Int := [-1,1,1,1,1,1,1,2,2,2,2,4,5,5,7,7,8,8,10,11,13,14,16,16,16,16,16,16,17,17,19,20,20,20,28,28,28,28,28,28,31,34,35,35,35,35,35,35,35,35,35,35,37,38]
theorem len3 : A3.length = 7 ∧ B3.length = 54 := ⟨rfl, rfl⟩
theorem six_3 : (List.range 6).all (fun j => 54 * S A3 (j + 1) == 7 * S B3 (j + 1)) = true := by
  decide +kernel
theorem seventh_3 : (54 * S A3 7 == 7 * S B3 7) = false := by
  decide +kernel
end Collision23
#print axioms Collision23.six_0
#print axioms Collision23.six_1
#print axioms Collision23.six_2
#print axioms Collision23.six_3
