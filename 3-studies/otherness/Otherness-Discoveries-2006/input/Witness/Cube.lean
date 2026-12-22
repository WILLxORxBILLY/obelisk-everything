import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-! The eight sign patterns of three balanced, pairwise orthogonal rows.
The triple product sum is the sole remaining parameter in their counts. -/
set_option autoImplicit false
namespace Cube

private theorem selector {r s : ℤ} (hr : r = 1 ∨ r = -1) (hs : s = 1 ∨ s = -1) :
    1 + s * r = if r = s then 2 else 0 := by
  rcases hr with rfl | rfl <;> rcases hs with rfl | rfl <;> decide

variable {W : Type} [Fintype W]
variable (x y z : W → ℤ)
variable (hx : ∀ t, x t = 1 ∨ x t = -1) (hy : ∀ t, y t = 1 ∨ y t = -1)
    (hz : ∀ t, z t = 1 ∨ z t = -1)
variable (mx : (∑ t, x t) = 0) (my : (∑ t, y t) = 0) (mz : (∑ t, z t) = 0)
    (mxy : (∑ t, x t * y t) = 0) (mxz : (∑ t, x t * z t) = 0)
    (myz : (∑ t, y t * z t) = 0)

include hx hy hz mx my mz mxy mxz myz

/-- Cube Pattern Theorem. The count on each parity class of the cube
is determined by the signed triple sum, with no sampling assumption. -/
theorem pattern (s u v : ℤ) (hs : s = 1 ∨ s = -1) (hu : u = 1 ∨ u = -1)
    (hv : v = 1 ∨ v = -1) :
    8 * ((Finset.univ.filter fun t => x t = s ∧ y t = u ∧ z t = v).card : ℤ) =
      (Fintype.card W : ℤ) + s * u * v * (∑ t, x t * y t * z t) := by
  rw [Finset.natCast_card_filter, Finset.mul_sum]
  calc
    _ = ∑ t, (1 + s * x t) * (1 + u * y t) * (1 + v * z t) := by
      refine Finset.sum_congr rfl fun t _ => ?_
      rw [selector (hx t) hs, selector (hy t) hu, selector (hz t) hv]
      by_cases ex : x t = s <;> by_cases ey : y t = u <;> by_cases ez : z t = v <;>
        norm_num [ex,ey,ez]
    _ = ∑ t, (1 + s * x t + u * y t + v * z t +
        s * u * (x t * y t) + s * v * (x t * z t) + u * v * (y t * z t) +
        s * u * v * (x t * y t * z t)) := by
      refine Finset.sum_congr rfl fun t _ => ?_
      ring
    _ = _ := by
      simp only [Finset.sum_add_distrib, ← Finset.mul_sum, mx,my,mz,mxy,mxz,myz]
      simp

theorem negative (bias : (∑ t, x t * y t * z t) < 0) :
    ∃ t, x t = -1 ∧ y t = -1 ∧ z t = -1 := by
  have count := pattern x y z hx hy hz mx my mz mxy mxz myz (-1) (-1) (-1)
    (Or.inr rfl) (Or.inr rfl) (Or.inr rfl)
  norm_num only [neg_mul, one_mul, neg_neg] at count
  have pos : 0 < (Finset.univ.filter fun t =>
      x t = -1 ∧ y t = -1 ∧ z t = -1).card := by omega
  obtain ⟨t,ht⟩ := Finset.card_pos.mp pos
  exact ⟨t,(Finset.mem_filter.mp ht).2⟩

end Cube
#print axioms Cube.pattern
#print axioms Cube.negative
