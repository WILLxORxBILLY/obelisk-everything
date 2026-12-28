import Init
/-!
Section 17: with two more equal means the first symmetric collision moves out.  A has length 7, B has
length 146 (146 = 6 mod 7); their power means 1..9 are equal and the tenth differs.  Kernel evaluation.
-/
namespace Collision146
def A : List Int := [-35, -21, -21, 0, 21, 21, 35]
def B : List Int := [-37, -37, -37, -37, -37, -37, -36, -36, -36, -35, -34, -34, -34, -32, -32, -32, -32, -31, -30, -30, -30, -30, -30, -30, -28, -26, -25, -24, -24, -24, -24, -24, -24, -24, -24, -23, -22, -22, -22, -21, -21, -21, -21, -20, -20, -20, -19, -19, -19, -18, -18, -18, -18, -18, -16, -16, -14, -13, -13, -12, -11, -11, -11, -11, -10, -10, -10, -10, -10, -9, -7, -7, 0, 0, 7, 7, 9, 10, 10, 10, 10, 10, 11, 11, 11, 11, 12, 13, 13, 14, 16, 16, 18, 18, 18, 18, 18, 19, 19, 19, 20, 20, 20, 21, 21, 21, 21, 22, 22, 22, 23, 24, 24, 24, 24, 24, 24, 24, 24, 25, 26, 28, 30, 30, 30, 30, 30, 30, 31, 32, 32, 32, 32, 34, 34, 34, 35, 36, 36, 36, 37, 37, 37, 37, 37, 37]
def S (L : List Int) (j : Nat) : Int := (L.map fun x => x ^ j).sum
theorem lengths : A.length = 7 ∧ B.length = 146 := ⟨rfl, rfl⟩
theorem nine_means_equal : (List.range 9).all (fun i => 146 * S A (i + 1) == 7 * S B (i + 1)) = true := by
  decide +kernel
theorem tenth_mean_differs : (146 * S A 10 == 7 * S B 10) = false := by
  decide +kernel
end Collision146
#print axioms Collision146.nine_means_equal
#print axioms Collision146.tenth_mean_differs
