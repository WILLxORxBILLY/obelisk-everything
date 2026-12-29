import Init
set_option maxRecDepth 4000
/-!
Section 23: collisions at p = 7 found by the joint search (HiGHS).  Power means 1..6 equal, the seventh
differs.  Kernel evaluation.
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
def A4 : List Int := [0,14,14,14,28,35,42]
def B4 : List Int := [-2,-2,1,1,2,4,7,11,11,11,13,14,14,14,14,15,16,16,16,16,16,18,19,19,22,25,28,30,34,34,34,34,34,34,39,40,40,40,43,43,43]
theorem len4 : A4.length = 7 ∧ B4.length = 41 := ⟨rfl, rfl⟩
theorem six_4 : (List.range 6).all (fun j => 41 * S A4 (j + 1) == 7 * S B4 (j + 1)) = true := by
  decide +kernel
theorem seventh_4 : (41 * S A4 7 == 7 * S B4 7) = false := by
  decide +kernel
def A5 : List Int := [0,14,14,28,35,35,42]
def B5 : List Int := [-4,1,4,5,5,5,7,14,14,15,19,19,22,22,25,25,27,30,31,33,36,37,37,37,37,38,38,40,40,41,44]
theorem len5 : A5.length = 7 ∧ B5.length = 31 := ⟨rfl, rfl⟩
theorem six_5 : (List.range 6).all (fun j => 31 * S A5 (j + 1) == 7 * S B5 (j + 1)) = true := by
  decide +kernel
theorem seventh_5 : (31 * S A5 7 == 7 * S B5 7) = false := by
  decide +kernel
def A6 : List Int := [0,0,14,14,35,42,49]
def B6 : List Int := [-5,-2,1,1,1,1,1,1,1,3,3,3,7,7,8,13,13,13,15,16,19,20,20,26,28,31,36,37,38,41,43,43,43,43,43,46,46,49,49,49,51]
theorem len6 : A6.length = 7 ∧ B6.length = 41 := ⟨rfl, rfl⟩
theorem six_6 : (List.range 6).all (fun j => 41 * S A6 (j + 1) == 7 * S B6 (j + 1)) = true := by
  decide +kernel
theorem seventh_6 : (41 * S A6 7 == 7 * S B6 7) = false := by
  decide +kernel
end Collision23
#print axioms Collision23.six_0
#print axioms Collision23.six_1
#print axioms Collision23.six_2
#print axioms Collision23.six_3
#print axioms Collision23.six_4
#print axioms Collision23.six_5
#print axioms Collision23.six_6
