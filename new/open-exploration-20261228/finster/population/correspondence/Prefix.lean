import Mathlib
namespace Prefix

theorem pole {n d s : ℝ} (b : d ≤ 68/25)
    (h1 : (n-1)^2*s ≤ d+s) : n*(n-2)*s ≤ 68/25 := by
  linarith
theorem sameCenter (c N x y z : ℝ) :
    c*N^2 + (x+y+z)^2 =
      c*N^2 + x^2 + y^2 + z^2 + 2*(x*y+x*z+y*z) := by ring
theorem balance (n m : ℤ) :
    (2*m+1)*n - m*(m+1) ≤ n^2 := by
  rcases le_or_gt n m with h|h
  · nlinarith [mul_nonneg (sub_nonneg.mpr h) (sub_nonneg.mpr (show n ≤ m + 1 by omega))]
  · nlinarith [mul_nonneg (sub_nonneg.mpr (show m + 1 ≤ n by omega)) (sub_nonneg.mpr h.le)]
theorem matching : (16:ℕ)*29^2 < 24^3 := by norm_num
def collision (a b : Fin 3) : Nat := if a=b then 1 else 0
def short (a b c : Fin 3) := 3*collision a b + 9*collision a c + 3*collision b c
def total (a b c d : Fin 3) := short a b c+21*collision a d+7*collision b d+21*collision c d
theorem prefixFace : ∀ a b c d : Fin 3, 21 ≤ 4 * short a b c + 3 * total a b c d := by decide
theorem longFloor : ∀ a b c d : Fin 3, 3 ≤ total a b c d := by decide

#print axioms pole
#print axioms sameCenter
#print axioms balance
#print axioms matching
#print axioms prefixFace
#print axioms longFloor
end Prefix
