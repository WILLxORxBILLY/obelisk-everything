import Init
/-!
Section 19: the first collisions at p = 7 that are not symmetric, both of length 37 (class 2 mod 7,
where symmetric collisions are impossible up to 121).  Power means 1..6 are equal, the seventh differs.
Checked by kernel evaluation.
-/
namespace Collision37
def S (L : List Int) (j : Nat) : Int := (L.map fun x => x ^ j).sum
def A0 : List Int := [0,0,7,7,14,21,28]
def B0 : List Int := [-2,-2,-1,1,1,1,1,1,3,3,3,3,3,3,4,5,9,9,9,11,11,11,14,14,14,14,17,17,21,21,24,25,26,28,28,28,29]
theorem len0 : A0.length = 7 ∧ B0.length = 37 := ⟨rfl, rfl⟩
theorem six_means_equal_0 : (List.range 6).all (fun j => 37 * S A0 (j + 1) == 7 * S B0 (j + 1)) = true := by
  decide +kernel
theorem seventh_differs_0 : (37 * S A0 7 == 7 * S B0 7) = false := by
  decide +kernel
def A1 : List Int := [0,7,7,14,21,21,28]
def B1 : List Int := [-2,0,1,2,2,2,5,5,5,5,5,9,10,10,10,12,12,12,12,15,16,16,17,19,21,22,22,22,22,24,24,24,26,26,26,29,30]
theorem len1 : A1.length = 7 ∧ B1.length = 37 := ⟨rfl, rfl⟩
theorem six_means_equal_1 : (List.range 6).all (fun j => 37 * S A1 (j + 1) == 7 * S B1 (j + 1)) = true := by
  decide +kernel
theorem seventh_differs_1 : (37 * S A1 7 == 7 * S B1 7) = false := by
  decide +kernel
end Collision37
#print axioms Collision37.six_means_equal_0
#print axioms Collision37.six_means_equal_1
