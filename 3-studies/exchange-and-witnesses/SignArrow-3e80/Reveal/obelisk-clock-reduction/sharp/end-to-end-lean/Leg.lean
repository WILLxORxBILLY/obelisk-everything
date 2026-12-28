import Lim
import Phase
open Module LinearMap Filter Topology ConfinementClock ConfinementClock.Device
open scoped InnerProductSpace ComplexConjugate
noncomputable section
namespace Motion
variable {E F H : Type} [NormedAddCommGroup E] [InnerProductSpace ℂ E] [FiniteDimensional ℂ E]
  [NormedAddCommGroup F] [InnerProductSpace ℂ F] [FiniteDimensional ℂ F]
  [NormedAddCommGroup H] [InnerProductSpace ℂ H] [FiniteDimensional ℂ H]
structure Leg (E F H : Type) [NormedAddCommGroup E] [InnerProductSpace ℂ E]
    [NormedAddCommGroup F] [InnerProductSpace ℂ F] [NormedAddCommGroup H] [InnerProductSpace ℂ H] [FiniteDimensional ℂ E] [FiniteDimensional ℂ F] [FiniteDimensional ℂ H] where
  A : Phase → E →ₗ[ℂ] F
  C : Phase → E →ₗ[ℂ] H
  law : ∀ z w x y, ⟪A z x,A w y⟫_ℂ = ⟪x,y⟫_ℂ +
    (conj z.val * w.val - 1) * ⟪C z x,C w y⟫_ℂ
  cont : ∀ z (w : ℕ → Phase), Tendsto (fun n => (w n).val) atTop (𝓝 z.val) → Lim (fun n => C (w n)) (C z)
variable (a : Leg E F H) (b : Leg F E H)
lemma Leg.iso (z : Phase) (x y) : ⟪a.A z x,a.A z y⟫_ℂ = ⟪x,y⟫_ℂ := by
  rw [a.law,z.property,sub_self,zero_mul,add_zero]
def round (z w : Phase) : TP.Uni E :=
  ⟨(b.A w).comp (a.A z),fun x y => (b.iso w _ _).trans (a.iso z x y)⟩
def gram (c : E →ₗ[ℂ] H) : Op E := (adjoint c).comp c
lemma gramPos (c : E →ₗ[ℂ] H) : TP.Uni.Positive (gram c) := by
  constructor
  · rw [star_eq_adjoint,gram,adjoint_comp,adjoint_adjoint]
  · intro x
    refine ⟨‖c x‖^2,sq_nonneg _,?_,?_⟩
    · rw [gram,comp_apply,adjoint_inner_right,inner_self_eq_norm_sq_to_K,Complex.ofReal_pow];rfl
    · intro h
      have e : c x = 0 := norm_eq_zero.mp (sq_eq_zero_iff.mp h)
      rw [gram,comp_apply,e,map_zero]
lemma gramZero (c : E →ₗ[ℂ] H) (x) : gram c x = 0 ↔ c x = 0 := by
  constructor
  · intro h
    apply (inner_self_eq_zero (𝕜 := ℂ)).mp
    rw [← adjoint_inner_right,show adjoint c (c x) = 0 from h,inner_zero_right]
  · intro h;rw [gram,comp_apply,h,map_zero]
include b in
lemma Leg.onto (z w : Phase) : Function.Surjective (a.A z) := by
  intro y
  obtain ⟨x,hx⟩ := LinearMap.surjective_of_injective (round b a w z).inj y
  exact ⟨b.A w x,hx⟩
def Leg.grad (z : Phase) := (a.A z).comp (gram (a.C z))
include b in
lemma Leg.diff (z w : Phase) : a.A w - a.A z =
    (conj z.val * w.val - 1) • (a.A z).comp ((adjoint (a.C z)).comp (a.C w)) := by
  apply LinearMap.ext
  intro y
  apply sub_eq_zero.mp
  suffices ∀ v, ⟪v,(a.A w - a.A z) y -
      ((conj z.val * w.val - 1) • (a.A z).comp ((adjoint (a.C z)).comp (a.C w))) y⟫_ℂ = 0 from
    (inner_self_eq_zero (𝕜 := ℂ)).mp (this _)
  intro v
  obtain ⟨x,rfl⟩ := a.onto b z z v
  rw [LinearMap.sub_apply,LinearMap.smul_apply,comp_apply,comp_apply,inner_sub_right,inner_sub_right,
    inner_smul_right,a.iso,a.iso,a.law,adjoint_inner_right,add_sub_cancel_left,sub_self]
include b in
lemma Leg.move (z : Phase) : ∃ (w : ℕ → Phase) (s : ℕ → ℂ),
    Lim (fun n => a.A (w n)) (a.A z) ∧
    Lim (fun n => s n • (a.A (w n) - a.A z)) (a.grad z) := by
  obtain ⟨w,t,h⟩ := drift z
  let δ := fun n => conj z.val * (w n).val - 1
  have dt : Tendsto δ atTop (𝓝 0) := by
    simpa [z.property] using (t.const_mul (conj z.val)).sub_const 1
  have j := ((a.cont z w t).post (adjoint (a.C z))).post (a.A z)
  refine ⟨w,fun n => (δ n)⁻¹,?_,?_⟩
  · have q := (dt.smul (show Tendsto _ _ _ from j)).add_const (toContinuousLinearMap (a.A z))
    rw [zero_smul,zero_add] at q
    apply q.congr'
    filter_upwards with n
    rw [← map_smul,← map_add]
    exact congrArg (fun v => toContinuousLinearMap v) (sub_eq_iff_eq_add.mp (a.diff b z (w n))).symm
  · unfold Lim
    simp only [fun n => a.diff b z (w n),smul_smul,δ,inv_mul_cancel₀ (h _),one_smul]
    exact j
#print axioms Leg.move
