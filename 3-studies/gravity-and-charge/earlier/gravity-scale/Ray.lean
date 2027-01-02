import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Algebra.Order.Floor.Ring
import Mathlib.Dynamics.Ergodic.MeasurePreserving
import Mathlib.MeasureTheory.Measure.Typeclasses.Finite
import Mathlib.Topology.Algebra.InfiniteSum.ENNReal
import Mathlib.Tactic.Linarith

/-! A finite positive measure invariant under integer shifts of y/u
away from u=0 is concentrated on u=0. -/

set_option autoImplicit false
open MeasureTheory
open scoped Function
namespace Ray

variable {α : Type*}

/-- Half-open strips of the affine coordinate on the region where u ≠ 0. -/
def strip (u y : α → ℝ) (n : ℤ) : Set α :=
  {z | u z ≠ 0 ∧ (n : ℝ) ≤ y z / u z ∧ y z / u z < (n : ℝ) + 1}

theorem disjoint_strips (u y : α → ℝ) : Pairwise (Disjoint on strip u y) := by
  intro i j hij
  apply Set.disjoint_left.mpr
  intro z hi hj
  have h₁ : ⌊y z / u z⌋ = i := Int.floor_eq_iff.mpr hi.2
  have h₂ : ⌊y z / u z⌋ = j := Int.floor_eq_iff.mpr hj.2
  exact hij (h₁.symm.trans h₂)

theorem strips_cover (u y : α → ℝ) : (⋃ n, strip u y n) = {z | u z ≠ 0} := by
  ext z
  rw [Set.mem_iUnion]
  exact ⟨fun ⟨_, h⟩ => h.1, fun hz =>
    ⟨⌊y z / u z⌋, hz, Int.floor_le _, Int.lt_floor_add_one _⟩⟩

variable [MeasurableSpace α] (μ : Measure α) [IsFiniteMeasure μ]

/-- Countably many disjoint strips with equal mass must have null union. -/
theorem off_ray_null (u y : α → ℝ)
    (hm : ∀ n, MeasurableSet (strip u y n))
    (heq : ∀ n, μ (strip u y n) = μ (strip u y 0)) :
    μ {z | u z ≠ 0} = 0 := by
  have ht : μ {z | u z ≠ 0} = ∑' _ : ℤ, μ (strip u y 0) := by
    rw [← strips_cover u y, measure_iUnion (disjoint_strips u y) hm]
    exact tsum_congr heq
  by_cases h : μ (strip u y 0) = 0
  · rw [ht, h, tsum_zero]
  · exact (measure_ne_top μ _ (ht.trans (ENNReal.tsum_const_eq_top_of_ne_zero h))).elim

/-- The two coordinate identities of an integer null rotation suffice to
transport the zero strip to each other strip in measure. -/
theorem rotation_support (u y : α → ℝ)
    (hm : ∀ n, MeasurableSet (strip u y n)) (R : ℤ → α → α)
    (hinv : ∀ n, MeasurePreserving (R n) μ μ)
    (hu : ∀ n z, u (R n z) = u z)
    (hy : ∀ n z, y (R n z) = y z + (n : ℝ) * u z) :
    μ {z | u z ≠ 0} = 0 := by
  apply off_ray_null μ u y hm
  intro n
  have hp : R n ⁻¹' strip u y n = strip u y 0 := by
    ext z
    simp only [Set.mem_preimage, strip, Set.mem_ofPred_eq, hu, hy, Int.cast_zero]
    by_cases h : u z = 0
    · simp [h]
    rw [add_div, mul_div_cancel_right₀ _ h]
    apply and_congr_right
    intro _
    constructor <;> rintro ⟨h₁, h₂⟩ <;> constructor <;> linarith
  rw [← (hinv n).measure_preimage (hm n).nullMeasurableSet, hp]

/-- At half the formation time at least three quarters remain outstanding. -/
theorem half_time (F : ℝ → ℝ) (h : F (1/2) ≤ (1/2 : ℝ)^2) :
    3/4 ≤ 1 - F (1/2) := by linarith

#print axioms off_ray_null
#print axioms rotation_support
#print axioms half_time
end Ray
