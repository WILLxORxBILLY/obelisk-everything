import Mathlib
namespace Anchor
theorem ranks :
    16 * 17 / 2 + (16*16-30) = 362 ∧
    16 * 17 / 2 + (Nat.choose 18 3 - (Nat.choose 6 3)^2) - 36 = 516 := by
  decide
theorem phantom (n : ℝ) : 814/100+(n-1)*14/100-n*47/50 = 8-4*n/5 := by ring
theorem bind {ι : Type} [Fintype ι] {E F : Type}
    [AddCommGroup E] [Module ℝ E] [AddCommGroup F] [Module ℝ F]
    (T : E →ₗ[ℝ] F) (a : ι → ℝ) (v : ι → E) (x : E)
    (h : x = ∑ i, a i • v i) (z : ∀ i, T (v i) = 0) : T x = 0 := by
  simp [h,z]
theorem count (n : ℕ) (h : n > 16) : (16 : ℝ) < (n : ℝ) := by exact_mod_cast h
#print axioms ranks
#print axioms phantom
#print axioms bind
#print axioms count
end Anchor
