import Flow
import Geometry
import Mathlib.Geometry.Manifold.Riemannian.PathELength
import Mathlib.Analysis.Calculus.MeanValue

set_option autoImplicit false
open Function Set Filter Topology Manifold MeasureTheory
open scoped Manifold ENNReal Topology
namespace Transport

variable {B : Type} [NormedAddCommGroup B] [NormedSpace ℝ B]

theorem affine {f : ℝ → B} {l r t : ℝ} (h₀ : 0 ∈ Ioo l r) (ht : t ∈ Ioo l r)
    (b : B) (hf : ∀ u ∈ Ioo l r, HasDerivAt f b u) :
    f t = f 0 + t • b := by
  let g := fun u : ℝ => f u - u • b
  have h (u) (hu : u ∈ Ioo l r) : HasDerivAt g 0 u := by
    simpa [g,Pi.sub_def] using (hf u hu).sub ((hasDerivAt_id' u).smul_const b)
  have le := Convex.norm_image_sub_le_of_norm_deriv_le
    (fun u hu => (h u hu).differentiableAt)
    (fun u hu => show ‖deriv g u‖ ≤ 0 by rw [(h u hu).deriv,norm_zero])
    (convex_Ioo l r) h₀ ht
  rw [zero_mul] at le
  replace le := sub_eq_zero.mp (norm_eq_zero.mp (le_antisymm le (norm_nonneg _)))
  simp only [g,zero_smul,sub_zero] at le
  exact sub_eq_iff_eq_add.mp le

variable {V : Type} [NormedAddCommGroup V] [NormedSpace ℝ V]
  {A : Type} [TopologicalSpace A] {J : ModelWithCorners ℝ V A}
  {D : Type} [MetricSpace D] [ChartedSpace A D]
  [∀ x : D, ENorm (TangentSpace J x)] [∀ x : D, ENormSMulClass ℝ (TangentSpace J x)]

theorem integrate (metric : ∀ x y : D, riemannianEDist J x y = edist x y)
    {t C : ℝ} (ht : t ∈ Icc (0:ℝ) 1) (hc : 0 ≤ C)
    (γ : ℝ → D) (smooth : ContMDiffOn 𝓘(ℝ, ℝ) J 1 γ (Icc 0 t))
    (speed : ∀ u ∈ Icc 0 t, ‖mfderiv 𝓘(ℝ, ℝ) J γ u 1‖ₑ ≤ ENNReal.ofReal C) :
    dist (γ t) (γ 0) ≤ C := by
  rw [dist_comm,← ENNReal.ofReal_le_ofReal_iff hc,← edist_dist,← metric]
  apply (riemannianEDist_le_pathELength smooth rfl rfl ht.1).trans
  rw [pathELength_eq_lintegral_mfderiv_Icc]
  calc
    _ ≤ ∫⁻ _ in Icc 0 t, ENNReal.ofReal C :=
        setLIntegral_mono' measurableSet_Icc speed
    _ ≤ _ := by
      rw [setLIntegral_const,Real.volume_Icc,sub_zero]
      simpa using mul_le_mul_right (ENNReal.ofReal_le_ofReal ht.2) (ENNReal.ofReal C)

variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
  {H : Type} [TopologicalSpace H] {I : ModelWithCorners ℝ E H}
  {M : Type} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I 1 M]
  [T2Space M] [BoundarylessManifold I M]
  {v : (x : M) → TangentSpace I x}
open LiftFlow

-- M is the product of the circle bundle with the space of directions.
-- The last coordinate is frozen. The first projected coordinate moves
-- with that velocity. No assumption of global integral curves is made.
theorem flow [ProperSpace D]
    (hv : CMDiff 1 (fun x ↦ (⟨x,v x⟩ : TangentBundle I M)))
    (π : M → D) (a b : M → B)
    (metric : ∀ x y : D, riemannianEDist J x y = edist x y)
    (proper : ∀ (K : Set D), IsCompact K → ∀ w, IsCompact {x | π x ∈ K ∧ b x = w})
    (jets : ∀ (γ : ℝ → M) (l r : ℝ), IsMIntegralCurveOn γ v (Ioo l r) →
      ∀ u ∈ Ioo l r, HasDerivAt (b ∘ γ) 0 u ∧ HasDerivAt (a ∘ γ) (b (γ u)) u ∧
        ContMDiffAt 𝓘(ℝ, ℝ) J 1 (π ∘ γ) u ∧
        ‖mfderiv 𝓘(ℝ, ℝ) J (π ∘ γ) u 1‖ₑ ≤ ENNReal.ofReal ‖b (γ u)‖) :
    ∃ F : M → M, Continuous F ∧ (∀ x y, Travel v x 1 y ↔ F x = y) ∧
      ∀ x, a (F x) = a x + b x := by
  have lin (x : M) (t : ℝ) (ht : t ∈ Icc (0:ℝ) 1) (y : M) (p : Travel v x t y) :
      (dist (π y) (π x) ≤ ‖b x‖ ∧ b y = b x) ∧ a y = a x + t • b x := by
    obtain ⟨l,r,γ,h₀,ht',rfl,rfl,hγ⟩ := p
    have K := jets γ l r hγ
    have const (u) (hu : u ∈ Ioo l r) : b (γ u) = b (γ 0) := by
      simpa using affine (f := b ∘ γ) h₀ hu 0 (fun w hw => (K w hw).1)
    have sub := Icc_subset_Ioo h₀.1 ht'.2
    refine ⟨⟨integrate metric ht (norm_nonneg _) (π ∘ γ) ?_ ?_,const t ht'⟩,?_⟩
    · exact fun u hu => (K u (sub hu)).2.2.1.contMDiffWithinAt
    · intro u hu
      exact (const u (sub hu)) ▸ (K u (sub hu)).2.2.2
    · apply affine (f := a ∘ γ) h₀ ht'
      intro w hw
      rw [← const w hw]
      exact (K w hw).2.1
  obtain ⟨F,hF,U⟩ := boundedLift hv π b (fun x => ‖b x‖) proper
      (fun x t ht y p => (lin x t ht y p).1)
  refine ⟨F,hF,U,fun x => ?_⟩
  simpa using (lin x 1 ⟨zero_le_one,le_rfl⟩ (F x) ((U x _).mpr rfl)).2

-- Descent through the phase quotient from the local hypotheses of flow.
-- The resulting homotopy also preserves every homogeneous zero condition.
def Radial {G : Type} (act : G → D → D) (Z : Set D) (R : C(unitInterval × D,D)) : Prop :=
  (∀ g t x, act g (R (t,x)) = R (t,act g x)) ∧ (∀ x, R (0,x) = x) ∧
  (∀ x, R (1,x) ∈ Z) ∧ (∀ x ∈ Z, R (1,x) = x)

theorem fromLocal {G C : Type} [TopologicalSpace C] [ProperSpace D]
    (actD : G → D → D)
    (hv : CMDiff 1 (fun x ↦ (⟨x,v x⟩ : TangentBundle I M)))
    (π : C(M,D)) (a b : M → B)
    (Z : Set D) (zero : ∀ m, π m ∈ Z ↔ a m = 0)
    (proj : C(C,D)) (onto : Surjective proj) (op : IsOpenMap proj)
    (start : C(unitInterval × C,M))
    (over : ∀ t c, π (start (t,c)) = proj c)
    (radial : ∀ t c, b (start (t,c)) = -((t : ℝ) • a (start (t,c))))
    (still : ∀ m, b m = 0 → v m = 0)
    (sym : ∀ k : D → D, (k = id ∨ ∃ g, k = actD g) → ∀ t c d,
       proj d = k (proj c) → ∃ L : M → M,
       L (start (t,c)) = start (t,d) ∧ (∀ m, π (L m) = k (π m)) ∧
       ∀ (γ : ℝ → M) (l r : ℝ), IsMIntegralCurveOn γ v (Ioo l r) →
          IsMIntegralCurveOn (L ∘ γ) v (Ioo l r))
    (metric : ∀ x y : D, riemannianEDist J x y = edist x y)
    (proper : ∀ (K : Set D), IsCompact K → ∀ w, IsCompact {x | π x ∈ K ∧ b x = w})
    (jets : ∀ (γ : ℝ → M) (l r : ℝ), IsMIntegralCurveOn γ v (Ioo l r) →
      ∀ u ∈ Ioo l r, HasDerivAt (b ∘ γ) 0 u ∧ HasDerivAt (a ∘ γ) (b (γ u)) u ∧
        ContMDiffAt 𝓘(ℝ, ℝ) J 1 (π ∘ γ) u ∧
        ‖mfderiv 𝓘(ℝ, ℝ) J (π ∘ γ) u 1‖ₑ ≤ ENNReal.ofReal ‖b (γ u)‖)
    : ∃ R : C(unitInterval × D,D), Radial actD Z R ∧
        ∀ S : Set D, (∀ m n (t : unitInterval), a n = a m + -((t : ℝ) • a m) →
          π m ∈ S → π n ∈ S) → ∀ t x, x ∈ S → R (t,x) ∈ S := by
  have sol := flow hv π a b metric proper jets
  obtain ⟨F,hF,U,move⟩ := sol
  have rest (m : M) (hm : b m = 0) : F m = m :=
    (U m m).mp ⟨-1,2,fun _ => m,⟨by norm_num,by norm_num⟩,⟨by norm_num,by norm_num⟩,
      rfl,rfl,(isMIntegralCurve_const (still m hm)).isMIntegralCurveOn _⟩
  let f : C(unitInterval × C,D) := ⟨fun w => π (F (start w)),
    π.continuous.comp (hF.comp start.continuous)⟩
  have cov (k : D → D) (ok : k = id ∨ ∃ g, k = actD g) (t : unitInterval) (c d : C)
      (h : proj d = k (proj c)) : f (t,d) = k (f (t,c)) := by
    obtain ⟨L,source,target,lift⟩ := sym k ok t c d h
    obtain ⟨l,r,γ,h₀,h₁,hc,hend,curve⟩ := (U (start (t,c)) _).mpr rfl
    have eq := (U (start (t,d)) (L (F (start (t,c))))).mp
      ⟨l,r,L ∘ γ,h₀,h₁,(congrArg L hc).trans source,congrArg L hend,lift γ l r curve⟩
    change π (F (start (t,d))) = k (π (F (start (t,c))))
    rw [eq,target]
  let q : C(unitInterval × C,unitInterval × D) :=
    ⟨Prod.map id proj,continuous_id.prodMap proj.continuous⟩
  have quotient : IsQuotientMap (⇑q) :=
    (IsOpenMap.prodMap (show IsOpenMap (id : unitInterval → unitInterval) from fun s hs => by simpa) op).isQuotientMap q.continuous
      (surjective_id.prodMap onto)
  have fac : FactorsThrough (⇑f) (⇑q) := by
    rintro ⟨s,c⟩ ⟨t,d⟩ he
    change (s,proj c) = (t,proj d) at he
    obtain ⟨rfl,e⟩ := Prod.mk.inj he
    exact cov id (.inl rfl) s d c e
  let R := quotient.lift f fac
  have rep (t : unitInterval) (c : C) : R (t,proj c) = π (F (start (t,c))) :=
    DFunLike.congr_fun (quotient.lift_comp f fac) (t,c)
  refine ⟨R,⟨?_,?_,?_,?_⟩,?_⟩
  · intro g t x
    obtain ⟨c,rfl⟩ := onto x
    obtain ⟨d,h⟩ := onto (actD g (proj c))
    rw [← h,rep,rep]
    exact (cov _ (.inr ⟨g,rfl⟩) t c d h).symm
  · intro x
    obtain ⟨c,rfl⟩ := onto x
    rw [rep,rest _ (by simp [radial]),over]
  · intro x
    obtain ⟨c,rfl⟩ := onto x
    rw [rep,zero,move,radial]
    simp
  · intro x hx
    obtain ⟨c,rfl⟩ := onto x
    have hz := (zero (start (1,c))).mp (by rw [over]; exact hx)
    rw [rep,rest _ (by rw [radial,hz,smul_zero,neg_zero]),over]

  · intro S cone t x hx
    obtain ⟨c,rfl⟩ := onto x
    rw [rep]
    exact cone (start (t,c)) (F (start (t,c))) t (by rw [move,radial]) (by rw [over]; exact hx)

theorem contract {G Y : Type} [TopologicalSpace Y] [ConnectedSpace D]
    (actD : G → D → D) (actY : G → Y → Y)
    (i : C(Y,D)) (p : C(D,Y)) (retract : ∀ x, p (i x) = x)
    (ieq : ∀ g x, actD g (i x) = i (actY g x))
    (peq : ∀ g x, actY g (p x) = p (actD g x))
    (Z : Set D) [DiscreteTopology Z] (R : C(unitInterval × D,D))
    (h : Radial actD Z R) : ContractibleSpace {y : Y // ∀ g, actY g y = y} :=
  DiskGeometry.fixed_contractible actD actY i p retract ieq peq R h.1 h.2.1 Z h.2.2.1 h.2.2.2

#print axioms fromLocal
#print axioms affine
#print axioms integrate
#print axioms flow
#print axioms contract
end Transport
