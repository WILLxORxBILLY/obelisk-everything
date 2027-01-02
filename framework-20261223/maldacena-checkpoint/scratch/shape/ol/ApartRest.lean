import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic
/-! Finitely many things. p i is where thing i is, v i how it came, w i how it goes on after the act. Ways of any length, also none (a thing that stands). Asked of the act: what is at one place has the same sum of ways before and after. Number is kept, since things are only renamed. -/
namespace ApartRest
open Finset
variable {ι E : Type*} [Fintype ι] [NormedAddCommGroup E] [InnerProductSpace ℝ E]
/-- how fast the heap spreads: half the growth of the sum of all squared distances -/
noncomputable def pace (p v : ι → E) : ℝ := (Fintype.card ι : ℝ) * ∑ i, (inner (p i) (v i) : ℝ) - (inner (∑ i, p i) (∑ i, v i) : ℝ)
theorem act_keeps [DecidableEq E] (p v w : ι → E) (h : ∀ x, ∑ i ∈ univ.filter (fun i => p i = x), v i = ∑ i ∈ univ.filter (fun i => p i = x), w i) : ∑ i, (inner (p i) (v i) : ℝ) = ∑ i, (inner (p i) (w i) : ℝ) ∧ ∑ i, v i = ∑ i, w i := by
  have g : ∀ u : ι → E, ∑ i, (inner (p i) (u i) : ℝ) = ∑ x ∈ univ.image p, (inner (x) (∑ i ∈ univ.filter (fun i => p i = x), u i) : ℝ) := fun u => by
    rw [← sum_fiberwise_of_maps_to (s := univ) (t := univ.image p) (g := p) (fun i _ => mem_image_of_mem p (mem_univ i))]
    refine sum_congr rfl fun x _ => ?_
    rw [inner_sum]; refine sum_congr rfl fun i hi => ?_; rw [(mem_filter.1 hi).2]
  have g' : ∀ u : ι → E, ∑ i, u i = ∑ x ∈ univ.image p, ∑ i ∈ univ.filter (fun i => p i = x), u i := fun u =>
    (sum_fiberwise_of_maps_to (s := univ) (t := univ.image p) (g := p) (fun i _ => mem_image_of_mem p (mem_univ i)) u).symm
  exact ⟨by rw [g v, g w]; exact sum_congr rfl fun x _ => by rw [h x], by rw [g' v, g' w]; exact sum_congr rfl fun x _ => h x⟩
theorem pairs (w : ι → E) : ∑ i, ∑ j, ‖w i - w j‖ ^ 2 = 2 * ((Fintype.card ι : ℝ) * ∑ i, ‖w i‖ ^ 2 - ‖∑ i, w i‖ ^ 2) := by
  have : ∀ i j, ‖w i - w j‖ ^ 2 = ‖w i‖ ^ 2 - 2 * (inner (w i) (w j) : ℝ) + ‖w j‖ ^ 2 := fun i j => norm_sub_sq_real _ _
  simp_rw [this, sum_add_distrib, sum_sub_distrib, ← mul_sum, ← inner_sum, ← sum_inner]
  rw [real_inner_self_eq_norm_sq]; simp only [sum_const, card_univ, nsmul_eq_mul, ← mul_sum]; ring
/-- **The pace never falls.** One beat adds half the sum of all squared differences of the ways after the act. So it stays only when all go the same way, or all stand. No word on lengths: things may stand, start and stop. -/
theorem pace_grows [DecidableEq E] (p v w : ι → E) (h : ∀ x, ∑ i ∈ univ.filter (fun i => p i = x), v i = ∑ i ∈ univ.filter (fun i => p i = x), w i) :
    pace (fun i => p i + w i) w - pace p v = (∑ i, ∑ j, ‖w i - w j‖ ^ 2) / 2 := by
  obtain ⟨a, b⟩ := act_keeps p v w h
  unfold pace; rw [pairs, a, b]
  simp_rw [inner_add_left, sum_add_distrib, inner_add_left, real_inner_self_eq_norm_sq]; ring
omit [InnerProductSpace ℝ E] in
theorem stays_iff (w : ι → E) : (∑ i, ∑ j, ‖w i - w j‖ ^ 2) = 0 ↔ ∀ i j, w i = w j := by
  rw [sum_eq_zero_iff_of_nonneg fun i _ => sum_nonneg fun j _ => by positivity]
  constructor
  · intro h i j; have := (sum_eq_zero_iff_of_nonneg fun j _ => by positivity).1 (h i (mem_univ i)) j (mem_univ j)
    exact sub_eq_zero.1 (norm_eq_zero.1 (pow_eq_zero_iff (two_ne_zero)|>.1 this))
  · intro h i _; exact sum_eq_zero fun j _ => by rw [h i j, sub_self, norm_zero]; norm_num
end ApartRest
#print axioms ApartRest.pace_grows
#print axioms ApartRest.stays_iff
