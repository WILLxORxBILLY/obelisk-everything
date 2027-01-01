import Mathlib.Analysis.InnerProductSpace.Symmetric
import Mathlib.Analysis.InnerProductSpace.Projection
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Analysis.InnerProductSpace.Adjoint
import Mathlib.Tactic
/-! # The bend is the news. Lean 4.15.0, Mathlib. Agent-written, Jan 1, 2027. (CHAIN step 358)
E: numbers at the links of a net. M: what the gaps do when the lengths change, a symmetric map (BendNewsScan.py, part 1). News c: a number c a at each link; told is the sum of c a times the gap at a. Balanced: c does no work in any change of lengths that the gaps do not notice, as when a point is moved.
1. `least_is_news`      of all gaps g that tell t the one with the least squares is t / |c|^2 times c, and it is the only one. By run 81 it is the mean of all ways. So the bend has the pattern of the news,
   `flat_without_news`  and where no news speaks there is no bend.
2. `lengths_iff`        there are lengths with just these gaps if and only if the news is balanced.
3. `many_news`          the same for any number of news at once: the least way lies in the span of the news; if all are balanced, it comes from lengths.
5. `one_geometry`       in any number of directions, if a bend is read only by the work that it does when lengths change, and that is balanced, there is one geometry that does the same work, up to changes that no work notices.
4. `answer_iff`         in any number of directions, with H what the sizes times gaps do: there are lengths that answer the news if and only if it is balanced. -/
namespace BendNews
open scoped InnerProductSpace
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
def Balanced (M : E →ₗ[ℝ] E) (c : E) : Prop := ∀ m, M m = 0 → ⟪c, m⟫_ℝ = 0
omit [FiniteDimensional ℝ E] in
theorem least_is_news (c g : E) (t : ℝ) (hc : c ≠ 0) (told : ⟪c, g⟫_ℝ = t) : ‖(t / ‖c‖ ^ 2) • c‖ ≤ ‖g‖ ∧ (‖g‖ = ‖(t / ‖c‖ ^ 2) • c‖ → g = (t / ‖c‖ ^ 2) • c) := by
  have n : ‖c‖ ^ 2 ≠ 0 := pow_ne_zero 2 (norm_ne_zero_iff.2 hc)
  set w := (t / ‖c‖ ^ 2) • c with hw
  have o : ⟪w, g - w⟫_ℝ = 0 := by
    rw [hw, inner_smul_left, inner_sub_right, inner_smul_right, told, real_inner_self_eq_norm_sq]; simp only [conj_trivial]; field_simp
  have p : ‖g‖ ^ 2 = ‖w‖ ^ 2 + ‖g - w‖ ^ 2 := by
    have := norm_add_sq_real w (g - w); rw [o] at this; rw [add_sub_cancel] at this; linarith
  refine ⟨?_, fun h => ?_⟩
  · nlinarith [norm_nonneg g, norm_nonneg w, sq_nonneg ‖g - w‖, sq_nonneg (‖g‖ - ‖w‖)]
  · have z : ‖g - w‖ ^ 2 = 0 := by rw [h] at p; linarith
    exact sub_eq_zero.1 (norm_eq_zero.1 (pow_eq_zero_iff (two_ne_zero)|>.1 z))
theorem flat_without_news {I : Type*} [Fintype I] (c : EuclideanSpace ℝ I) (t : ℝ) (a : I) (silent : c a = 0) : ((t / ‖c‖ ^ 2) • c) a = 0 := by simp [silent]
theorem comes_iff (M : E →ₗ[ℝ] E) (sym : M.IsSymmetric) (c : E) : (∃ l, M l = c) ↔ Balanced M c := by
  constructor
  · rintro ⟨l, rfl⟩ m hm; rw [sym l m, hm, inner_zero_right]
  · intro b
    have : c ∈ (LinearMap.range M)ᗮᗮ := by
      rw [Submodule.mem_orthogonal]; intro u hu; rw [Submodule.mem_orthogonal] at hu
      have z : M u = 0 := by
        have := hu (M (M u)) ⟨_, rfl⟩; rw [sym (M u) u] at this; exact inner_self_eq_zero.1 this
      rw [real_inner_comm]; exact b u z
    rw [Submodule.orthogonal_orthogonal] at this; exact this
/-- **There are lengths with the gaps of the mean if and only if the news is balanced** -/
theorem lengths_iff (M : E →ₗ[ℝ] E) (sym : M.IsSymmetric) (c : E) (t : ℝ) (hc : c ≠ 0) (ht : t ≠ 0) : (∃ l, M l = (t / ‖c‖ ^ 2) • c) ↔ Balanced M c := by
  have n : t / ‖c‖ ^ 2 ≠ 0 := div_ne_zero ht (pow_ne_zero 2 (norm_ne_zero_iff.2 hc))
  rw [← comes_iff M sym]; constructor
  · rintro ⟨l, h⟩; exact ⟨(t / ‖c‖ ^ 2)⁻¹ • l, by rw [map_smul, h, smul_smul, inv_mul_cancel₀ n, one_smul]⟩
  · rintro ⟨l, h⟩; exact ⟨(t / ‖c‖ ^ 2) • l, by rw [map_smul, h]⟩
/-- **Any number of news** C: the span of the news. g: the least of all gaps that tell the same as g -/
theorem many_news (M : E →ₗ[ℝ] E) (sym : M.IsSymmetric) (C : Submodule ℝ E) (balanced : ∀ c ∈ C, Balanced M c) (g : E) (least : ∀ g', (∀ c ∈ C, ⟪c, g'⟫_ℝ = ⟪c, g⟫_ℝ) → ‖g‖ ≤ ‖g'‖) : g ∈ C ∧ ∃ l, M l = g := by
  set w : E := (orthogonalProjection C g : E) with hw
  have o : ∀ c ∈ C, ⟪c, g - w⟫_ℝ = 0 := fun c hc => by rw [real_inner_comm]; exact orthogonalProjection_inner_eq_zero g c hc
  have tells : ∀ c ∈ C, ⟪c, w⟫_ℝ = ⟪c, g⟫_ℝ := fun c hc => by have := o c hc; rw [inner_sub_right] at this; linarith
  have hwC : w ∈ C := (orthogonalProjection C g).2
  have p : ‖g‖ ^ 2 = ‖w‖ ^ 2 + ‖g - w‖ ^ 2 := by have := norm_add_sq_real w (g - w); rw [o w hwC] at this; rw [add_sub_cancel] at this; linarith
  have z : ‖g - w‖ ^ 2 = 0 := by nlinarith [least w tells, norm_nonneg g, norm_nonneg w, sq_nonneg ‖g - w‖]
  have e : g = w := sub_eq_zero.1 (norm_eq_zero.1 (pow_eq_zero_iff (two_ne_zero)|>.1 z))
  have m : g ∈ C := by rw [e]; exact hwC
  exact ⟨m, (comes_iff M sym g).2 (balanced g m)⟩
/-- **In any number of directions.** G: gaps by lengths; A: sizes by lengths; H = A* G, symmetric. News as the work that it does when lengths change -/
theorem answer_iff {F : Type*} [NormedAddCommGroup F] [InnerProductSpace ℝ F] [FiniteDimensional ℝ F] (G A : E →ₗ[ℝ] F) (sym : (LinearMap.adjoint A ∘ₗ G).IsSymmetric) (τ : E) : (∃ l, ∀ h, ⟪A h, G l⟫_ℝ = ⟪h, τ⟫_ℝ) ↔ Balanced (LinearMap.adjoint A ∘ₗ G) τ := by
  rw [← comes_iff _ sym]
  refine exists_congr fun l => ⟨fun h => ?_, fun h k => ?_⟩
  · refine ext_inner_left ℝ fun k => ?_; rw [LinearMap.comp_apply, LinearMap.adjoint_inner_right]; exact h k
  · rw [← h, LinearMap.comp_apply, LinearMap.adjoint_inner_right]
/-- **Read by work, there is one geometry.** g: any bend at all, from lengths or not. If the work that it does is balanced, there are lengths whose gaps do the same work in every change of lengths, and any two such differ by a change that no work notices -/
theorem one_geometry {F : Type*} [NormedAddCommGroup F] [InnerProductSpace ℝ F] [FiniteDimensional ℝ F] (G A : E →ₗ[ℝ] F) (sym : (LinearMap.adjoint A ∘ₗ G).IsSymmetric) (g : F) (b : Balanced (LinearMap.adjoint A ∘ₗ G) (LinearMap.adjoint A g)) :
    ∃ l, (∀ h, ⟪A h, G l⟫_ℝ = ⟪A h, g⟫_ℝ) ∧ ∀ l', (∀ h, ⟪A h, G l'⟫_ℝ = ⟪A h, g⟫_ℝ) → (LinearMap.adjoint A ∘ₗ G) (l' - l) = 0 := by
  obtain ⟨l, hl⟩ := (answer_iff G A sym (LinearMap.adjoint A g)).2 b
  refine ⟨l, fun h => by rw [hl, LinearMap.adjoint_inner_right], fun l' hl' => ?_⟩
  refine ext_inner_left ℝ fun k => ?_
  rw [inner_zero_right, map_sub, inner_sub_right, LinearMap.comp_apply, LinearMap.comp_apply, LinearMap.adjoint_inner_right, LinearMap.adjoint_inner_right, hl', hl, LinearMap.adjoint_inner_right, sub_self]
end BendNews
#print axioms BendNews.least_is_news
#print axioms BendNews.flat_without_news
#print axioms BendNews.lengths_iff
#print axioms BendNews.many_news
#print axioms BendNews.answer_iff
#print axioms BendNews.one_geometry
