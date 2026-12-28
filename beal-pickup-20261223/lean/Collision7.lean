import Init
/-!
B16 at p = 7: the first known collision.  A has length 7, B has length 39 (not a multiple of 7),
and their power means 1..7 are equal: 39 * (sum of a^j over A) = 7 * (sum of b^j over B), j = 1..7.
The eighth power means differ.  Checked by kernel evaluation.
-/
namespace Collision7

def A : List Int := [-14, -7, -7, 0, 7, 7, 14]
def B : List Int := [-16, -14, -14, -12, -12, -12, -9, -9, -8, -8, -8, -8, -8, -6, -6, -2,
  0, 0, 0, 0, 0, 0, 0, 2, 6, 6, 8, 8, 8, 8, 8, 9, 9, 12, 12, 12, 14, 14, 16]

def S (L : List Int) (j : Nat) : Int := (L.map fun x => x ^ j).sum

theorem lengths : A.length = 7 ∧ B.length = 39 := by decide

theorem seven_means_equal :
    (List.range 7).all (fun i => 39 * S A (i + 1) == 7 * S B (i + 1)) = true := by
  decide +kernel

theorem eighth_mean_differs : (39 * S A 8 == 7 * S B 8) = false := by
  decide +kernel

end Collision7
#print axioms Collision7.seven_means_equal
#print axioms Collision7.eighth_mean_differs
