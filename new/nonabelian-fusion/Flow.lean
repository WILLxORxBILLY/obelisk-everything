/-
The tangent coordinate argument below adapts Mathlib
Geometry/Manifold/IntegralCurve/ExistUnique.lean, copyright (c) 2023 Winston Yin,
Apache 2.0. Modifications give neighborhood solutions and continuous endpoints.
-/
import Mathlib.Geometry.Manifold.IntegralCurve.UniformTime
import Mathlib.Analysis.ODE.ExistUnique
import Mathlib.Tactic.Linarith
set_option autoImplicit false
open Function Set Filter
open scoped Manifold Topology ContDiff
namespace LiftFlow
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
  {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I 1 M]
  [T2Space M] [BoundarylessManifold I M]
  {v : (x : M) → TangentSpace I x}

def Travel (v : (x : M) → TangentSpace I x) (x : M) (t : ℝ) (y : M) : Prop :=
  ∃ a b : ℝ, ∃ γ : ℝ → M, 0 ∈ Ioo a b ∧ t ∈ Ioo a b ∧ γ 0 = x ∧ γ t = y ∧
    IsMIntegralCurveOn γ v (Ioo a b)

def Step (v : (x : M) → TangentSpace I x) (x : M) (t : ℝ) : Prop :=
  ∃ f : M → M, ContinuousAt f x ∧ ∀ᶠ y in 𝓝 x, Travel v y t (f y)

variable (hv : CMDiff 1 (fun x ↦ (⟨x,v x⟩ : TangentBundle I M)))
include hv

set_option backward.isDefEq.respectTransparency false in
omit [T2Space M] in
theorem neighborhood (x : M) :
    ∃ U ∈ 𝓝 x, ∃ d : ℝ, 0 < d ∧ ∀ y ∈ U, ∀ t ∈ Ioo (-d) d, Step v y t := by
  have hx : I.IsInteriorPoint x := BoundarylessManifold.isInteriorPoint
  have smooth := hv x
  rw [contMDiffAt_iff] at smooth
  have diff := (smooth.2.contDiffAt (range_mem_nhds_isInteriorPoint hx)).snd
  obtain ⟨ε,hε,a,r,L,K,hr,hpl⟩ := IsPicardLindelof.of_contDiffAt_one diff
  obtain ⟨α,ha,hc⟩ := (hpl 0).exists_forall_mem_closedBall_eq_hasDerivWithinAt_continuousOn
  let e := extChartAt I x
  let S := Metric.closedBall (e x) (r : ℝ) ×ˢ Icc (0-ε) (0+ε)
  have hS : S ∈ 𝓝 (e x, (0:ℝ)) := prod_mem_nhds
    (Metric.closedBall_mem_nhds _ hr) (Icc_mem_nhds (by linarith) (by linarith))
  have hzero : α (e x,0) = e x := (ha _ (Metric.mem_closedBall_self hr.le)).1
  have at0 : ContinuousAt α (e x, (0:ℝ)) := hc.continuousAt hS
  have good : interior S ∩ α ⁻¹' interior e.target ∈ 𝓝 (e x,(0:ℝ)) := by
    apply inter_mem (interior_mem_nhds.mpr hS)
    apply at0.preimage_mem_nhds
    rw [hzero]
    exact isOpen_interior.mem_nhds ((I.isInteriorPoint_iff).mp hx)
  rw [nhds_prod_eq] at good
  obtain ⟨s,hs,T,hT,hST⟩ := mem_prod_iff.mp good
  obtain ⟨d,hd,hdT⟩ := Metric.mem_nhds_iff.mp hT
  rw [Real.ball_eq_Ioo,zero_sub,zero_add] at hdT
  let U := interior (e.source ∩ e ⁻¹' s)
  have hU : U ∈ 𝓝 x := interior_mem_nhds.mpr (inter_mem (extChartAt_source_mem_nhds ..)
    ((continuousAt_extChartAt (I := I) x).preimage_mem_nhds hs))
  have data (y : M) (hy : y ∈ U) (t : ℝ) (ht : t ∈ Ioo (-d) d) :
      (e y,t) ∈ interior S ∧ α (e y,t) ∈ interior e.target :=
    hST ⟨(interior_subset hy).2,hdT ht⟩
  refine ⟨U,hU,d,hd,?_⟩
  intro y hy t ht
  refine ⟨fun z => e.symm (α (e z,t)), ?_, ?_⟩
  · have H1 : ContinuousAt α (e y,t) := hc.continuousAt
      (mem_interior_iff_mem_nhds.mp (data y hy t ht).1)
    have H2 : ContinuousAt e y := continuousAt_extChartAt' (interior_subset hy).1
    have H3 : ContinuousAt (fun z => (e z,t)) y := H2.prodMk_nhds continuousAt_const
    have H4 : ContinuousAt (fun z => α (e z,t)) y := H1.comp (f := fun z => (e z,t)) H3
    exact (continuousAt_extChartAt_symm'' (interior_subset (data y hy t ht).2)).comp (f := fun z => α (e z,t)) H4
  filter_upwards [isOpen_interior.mem_nhds hy] with z hz
  let f := fun u : ℝ => α (e z,u)
  have hz0 : f 0 = e z := (ha _ (interior_subset (data z hz t ht).1).1).1
  refine ⟨-d,d,e.symm ∘ f,⟨neg_lt_zero.mpr hd,hd⟩,ht,?_,rfl,?_⟩
  · exact (congrArg e.symm hz0).trans (e.left_inv (interior_subset hz).1)
  intro u hu
  let xₜ := (extChartAt I x).symm (f u)
  have hf3 : f u ∈ interior e.target := (data z hz u hu).2
  have hm := interior_subset (data z hz u hu).1
  have hti : Icc (0-ε) (0+ε) ∈ 𝓝 u := by
    have hh : S ∈ 𝓝 (e z,u) := mem_interior_iff_mem_nhds.mp (data z hz u hu).1
    have hg : ContinuousAt (fun w => (e z,w)) u := continuousAt_const.prodMk_nhds continuousAt_id
    exact mem_of_superset (hg.preimage_mem_nhds hh) (fun _ h => h.2)
  have h : HasDerivAt f (fderivWithin ℝ (extChartAt I x ∘ (extChartAt I xₜ).symm)
      (range I) (extChartAt I xₜ xₜ) (v xₜ)) u :=
    ((ha _ hm.1).2 u hm.2).hasDerivAt hti
  rw [← tangentCoordChange_def] at h
  have hf3' := mem_of_mem_of_subset hf3 interior_subset
  have hft1 := mem_preimage.mp <|
    mem_of_mem_of_subset hf3' (extChartAt I x).target_subset_preimage_source
  have hft2 := mem_extChartAt_source (I := I) xₜ
  -- express the derivative of the integral curve in the local chart
  apply HasMFDerivAt.hasMFDerivWithinAt
  refine ⟨(continuousAt_extChartAt_symm'' hf3').comp h.continuousAt,
    HasDerivWithinAt.hasFDerivWithinAt ?_⟩
  simp only [mfld_simps, hasDerivWithinAt_univ]
  change HasDerivAt ((extChartAt I xₜ ∘ (extChartAt I x).symm) ∘ f) (v xₜ) u
  -- express `v (γ u)` as `D⁻¹ D (v (γ u))`, where `D` is a change of coordinates, so we can use
  -- `HasFDerivAt.comp_hasDerivAt` on `h`
  rw [← tangentCoordChange_self (I := I) (x := xₜ) (z := xₜ) (v := v xₜ) hft2,
    ← tangentCoordChange_comp (x := x) ⟨⟨hft2, hft1⟩, hft2⟩]
  apply HasFDerivAt.comp_hasDerivAt _ _ h
  apply HasFDerivWithinAt.hasFDerivAt (s := range I) _ <|
    mem_nhds_iff.mpr ⟨interior (extChartAt I x).target,
      subset_trans interior_subset (extChartAt_target_subset_range ..),
      isOpen_interior, hf3⟩
  rw [← (extChartAt I x).right_inv hf3']
  exact hasFDerivWithinAt_tangentCoordChange ⟨hft1, hft2⟩

/-- A local endpoint may carry an additional regularity property.
We need continuity at the start and stability of that property under
composition. This lets the same continuation handle smooth endpoints. -/
def RegularStep (v : (x : M) → TangentSpace I x)
    (R : (M → M) → M → Prop) (x : M) (t : ℝ) : Prop :=
  ∃ f : M → M, ContinuousAt f x ∧ R f x ∧ ∀ᶠ y in 𝓝 x, Travel v y t (f y)

def SmallTime (v : (x : M) → TangentSpace I x) (R : (M → M) → M → Prop) : Prop :=
  ∀ x : M, ∃ U ∈ 𝓝 x, ∃ d : ℝ, 0 < d ∧ ∀ y ∈ U, ∀ t ∈ Ioo (-d) d, RegularStep v R y t

variable {R : (M → M) → M → Prop}

omit hv [CompleteSpace E] [T2Space M] [IsManifold I 1 M] [BoundarylessManifold I M] in
theorem uniform (small : SmallTime v R) {K : Set M} (compact : IsCompact K) :
    ∃ d : ℝ, 0 < d ∧ ∀ y ∈ K, ∀ t ∈ Ioo (-d) d, RegularStep v R y t := by
  refine compact.induction_on (p := fun A => ∃ d : ℝ, 0 < d ∧ ∀ y ∈ A, ∀ t ∈ Ioo (-d) d, RegularStep v R y t) ?_ ?_ ?_ ?_
  · exact ⟨1,one_pos,by simp⟩
  · intro _ _ sub large
    obtain ⟨d,hd,h⟩ := large
    exact ⟨d,hd,fun y hy => h y (sub hy)⟩
  · intro _ _ left right
    obtain ⟨d,hd,h⟩ := left
    obtain ⟨e,he,k⟩ := right
    refine ⟨min d e,lt_min hd he,?_⟩
    rintro y (hy|hy)
    · exact fun t ht => h y hy t (Ioo_subset_Ioo (neg_le_neg (min_le_left _ _)) (min_le_left _ _) ht)
    · exact fun t ht => k y hy t (Ioo_subset_Ioo (neg_le_neg (min_le_right _ _)) (min_le_right _ _) ht)
  · intro x _
    obtain ⟨U,hU,h⟩ := small x
    exact ⟨U,mem_nhdsWithin_of_mem_nhds hU,h⟩

omit [CompleteSpace E] in
theorem unique {x y z : M} {t : ℝ} (p : Travel v x t y) (q : Travel v x t z) :
    y = z := by
  obtain ⟨a,b,f,h₀,ht,hx,rfl,hf⟩ := p
  obtain ⟨c,d,g,k₀,kt,kx,rfl,hg⟩ := q
  have h : 0 ∈ Ioo (max a c) (min b d) := ⟨max_lt h₀.1 k₀.1,lt_min h₀.2 k₀.2⟩
  exact isMIntegralCurveOn_Ioo_eqOn_of_contMDiff_boundaryless h hv
    (hf.mono (Ioo_subset_Ioo (le_max_left _ _) (min_le_left _ _)))
    (hg.mono (Ioo_subset_Ioo (le_max_right _ _) (min_le_right _ _)))
    (hx.trans kx.symm) ⟨max_lt ht.1 kt.1,lt_min ht.2 kt.2⟩

omit [CompleteSpace E] in
theorem append {x y z : M} {s t : ℝ} (p : Travel v x s y) (q : Travel v y t z) :
    Travel v x (s+t) z := by
  classical
  obtain ⟨a,b,f,h₀,hs,hx,rfl,hf⟩ := p
  obtain ⟨c,d,g,k₀,kt,kg,rfl,hg⟩ := q
  let j := g ∘ (· - s)
  have hj : IsMIntegralCurveOn j v (Ioo (c+s) (d+s)) := by
    have h := (isMIntegralCurveOn_comp_sub (dt := s)).mpr hg
    have hsx : {u : ℝ | u - s ∈ Ioo c d} = Ioo (c+s) (d+s) := by
      ext u; simp [lt_sub_iff_add_lt,sub_lt_iff_lt_add]
    rw [hsx] at h
    exact h
  have k : s ∈ Ioo (c+s) (d+s) := by simpa using k₀
  have e : f s = j s := by simp [j,kg]
  have glue := isMIntegralCurveOn_piecewise hv hf hj ⟨hs,k⟩ e
  have ext : Ioo (min a (c+s)) (max b (d+s)) = Ioo a b ∪ Ioo (c+s) (d+s) := by
    ext r
    simp only [mem_Ioo,min_lt_iff,lt_max_iff,mem_union]
    grind
  have st : s+t ∈ Ioo (c+s) (d+s) := by
    rw [add_comm s t]
    exact ⟨add_lt_add_left kt.1 _,add_lt_add_left kt.2 _⟩
  refine ⟨min a (c+s),max b (d+s),_,by rw [ext]; exact .inl h₀,
    by rw [ext]; exact .inr st,?_,?_,ext.symm ▸ glue⟩
  · simpa only [piecewise,ite_eq_left h₀] using hx
  · have hj' := eqOn_piecewise_of_isMIntegralCurveOn_Ioo hv hf hj ⟨hs,k⟩ e st
    simpa [j] using hj'

-- Continuation only requires trapping individual trajectories in compact
-- sets. No uniform bound over the entire manifold is assumed.
def Trapped (v : (x : M) → TangentSpace I x) (x : M) : Prop :=
  ∃ K : Set M, IsCompact K ∧ ∀ t ∈ Icc (0:ℝ) 1, ∀ y, Travel v x t y → y ∈ K

omit [CompleteSpace E] in
theorem regular_one (small : SmallTime v R)
    (compose : ∀ f g x, R f x → R g (f x) → R (g ∘ f) x)
    {x : M} (trap : Trapped v x) : RegularStep v R x 1 := by
  obtain ⟨K,hK,htr⟩ := trap
  obtain ⟨d,hd,hdK⟩ := uniform small hK
  have start : RegularStep v R x 0 := by
    obtain ⟨U,hU,e,he,h⟩ := small x
    exact h x (mem_of_mem_nhds hU) 0 ⟨neg_lt_zero.mpr he,he⟩
  have step {t r : ℝ} (localStep : RegularStep v R x t) (ht : t ∈ Icc (0:ℝ) 1)
      (hr : r ∈ Ioo (-d) d) : RegularStep v R x (t+r) := by
    obtain ⟨f,hf,rf,h⟩ := localStep
    obtain ⟨g,hg,rg,k⟩ := hdK (f x) (htr t ht _ h.self_of_nhds) r hr
    refine ⟨g ∘ f,hg.comp hf,compose f g x rf rg,?_⟩
    filter_upwards [h,hf.eventually k] with y hy ky
    exact append hv hy ky
  have cover (n : ℕ) : ∀ t ∈ Icc (0:ℝ) 1, t ≤ n * (d/2) → RegularStep v R x t := by
    induction n with
    | zero =>
      rintro t ⟨h,_⟩ hl
      rw [Nat.cast_zero,zero_mul] at hl
      exact (le_antisymm hl h).symm ▸ start
    | succ n ih =>
      rintro t ⟨ht,ht'⟩ hl
      rw [Nat.cast_succ] at hl
      by_cases h : t ≤ d/2
      · simpa using step start ⟨le_rfl,zero_le_one⟩ (r := t) ⟨by linarith,by linarith⟩
      have hs : t-d/2 ∈ Icc (0:ℝ) 1 := ⟨by linarith,by linarith⟩
      have prior := ih _ hs (by linarith)
      simpa using step prior hs (r := d/2) ⟨by linarith,by linarith⟩
  obtain ⟨n,hn⟩ := exists_nat_gt (1/(d/2))
  exact cover n 1 ⟨zero_le_one,le_rfl⟩ ((div_lt_iff₀ (half_pos hd)).mp hn).le

theorem through_one {x : M} (trap : Trapped v x) : Step v x 1 := by
  have small : SmallTime v (fun _ _ => True) := by
    intro z
    obtain ⟨U,hU,d,hd,h⟩ := neighborhood hv z
    refine ⟨U,hU,d,hd,?_⟩
    intro y hy t ht
    obtain ⟨f,c,e⟩ := h y hy t ht
    exact ⟨f,c,trivial,e⟩
  obtain ⟨f,c,_,e⟩ := regular_one hv small (by simp) trap
  exact ⟨f,c,e⟩

theorem endpoint (trap : ∀ x, Trapped v x) :
    ∃ F : M → M, Continuous F ∧ ∀ x y, Travel v x 1 y ↔ F x = y := by
  choose f hc he using (fun x => through_one hv (trap x))
  let F := fun x => f x x
  have path (x) : Travel v x 1 (F x) := (he x).self_of_nhds
  refine ⟨F,continuous_iff_continuousAt.mpr ?_,?_⟩
  · intro x
    have eq : f x =ᶠ[𝓝 x] F := (he x).mono (fun y hy => unique hv hy (path y))
    exact (hc x).congr eq
  · intro x y
    exact ⟨unique hv (path x), fun h => h ▸ path x⟩

/-- Local smooth dependence suffices for global smooth dependence
at time one. Parameters are part of the state. The local smooth
dependence theorem itself is an additional input for this refinement. -/
theorem smoothEndpoint (trap : ∀ x, Trapped v x)
    (small : SmallTime v (fun f x => ContMDiffAt I I ∞ f x)) :
    ∃ F : M → M, ContMDiff I I ∞ F ∧ ∀ x y, Travel v x 1 y ↔ F x = y := by
  obtain ⟨F,_,h⟩ := endpoint hv trap
  refine ⟨F,?_,h⟩
  intro x
  obtain ⟨f,_,smooth,e⟩ := regular_one hv small
    (fun _ _ y hf hg => hg.comp y hf) (trap x)
  exact smooth.congr_of_eventuallyEq (e.mono fun y hy => (h y (f y)).mp hy)

#print axioms regular_one
#print axioms smoothEndpoint

-- For the augmented circle bundle, K × {b} with K over a compact
-- disk ball is compact. Speed bound C x is allowed to depend on x.
theorem boundedLift {D : Type*} [MetricSpace D] [ProperSpace D]
    {B : Type*} (π : M → D) (dir : M → B) (C : M → ℝ)
    (proper : ∀ (K : Set D), IsCompact K → ∀ b, IsCompact {x | π x ∈ K ∧ dir x = b})
    (speed : ∀ x t, t ∈ Icc (0:ℝ) 1 → ∀ y, Travel v x t y →
      dist (π y) (π x) ≤ C x ∧ dir y = dir x) :
    ∃ F : M → M, Continuous F ∧ ∀ x y, Travel v x 1 y ↔ F x = y := by
  apply endpoint hv
  intro x
  refine ⟨_,proper _ (isCompact_closedBall (π x) (C x)) (dir x),?_⟩
  intro t ht y p
  exact ⟨Metric.mem_closedBall.mpr (speed x t ht y p).1,(speed x t ht y p).2⟩

#print axioms neighborhood
#print axioms uniform
#print axioms unique
#print axioms append
#print axioms through_one
#print axioms endpoint
#print axioms boundedLift
end LiftFlow
