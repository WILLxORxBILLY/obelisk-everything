import Incidence
/- Analytic plumbing from homogeneous differences, including triples
where the denominator vanishes. -/
set_option autoImplicit false
open Filter Topology Set
noncomputable section
namespace Stable

def ratio (a b : ℂ) : P :=
  (a * starRingEnd ℂ b / ((‖a‖ + ‖b‖ : ℝ) : ℂ)^2, ‖b‖ / (‖a‖ + ‖b‖))

theorem scale (a b : ℂ) (hb : b ≠ 0) : ratio a b = pack (a/b) := by
  have b0 := norm_pos_iff.mpr hb
  have s : starRingEnd ℂ b * b = (‖b‖ : ℂ)^2 := by
    rw [← Complex.normSq_eq_conj_mul_self,Complex.normSq_eq_norm_sq,Complex.ofReal_pow]
  have bn : (‖b‖ : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr b0.ne'
  have n : (‖a‖:ℂ) + (‖b‖:ℂ) ≠ 0 := by exact_mod_cast (by positivity : ‖a‖ + ‖b‖ ≠ 0)
  have u : 1 + (‖a‖:ℂ) / (‖b‖:ℂ) ≠ 0 := by
    rw [one_add_div bn,add_comm]; exact div_ne_zero n bn
  apply Prod.ext
  · simp only [ratio,pack,norm_div,Complex.ofReal_add,Complex.ofReal_div,Complex.ofReal_one]
    rw [one_add_div bn,add_comm (‖b‖ : ℂ)]
    field_simp
    linear_combination a * s
  · simp only [ratio,pack,norm_div]
    rw [one_add_div b0.ne',add_comm,inv_div]

theorem finiteRatio (a b : ℂ) (h : 0 < (ratio a b).2) : b ≠ 0 := by
  rintro rfl
  simp [ratio] at h

variable {X I : Type} [NormedAddCommGroup X] [NormedSpace ℂ X]
  {a b : X → ℂ} {x : X}
theorem chartCont (ha : AnalyticAt ℂ a x) (hb : AnalyticAt ℂ b x)
    (h : a x ≠ 0 ∨ b x ≠ 0) : ContinuousAt (fun y => ratio (a y) (b y)) x := by
  have n : ‖a x‖ + ‖b x‖ ≠ 0 := by cases h <;> positivity
  have s := ha.continuousAt.norm.add hb.continuousAt.norm
  have v : ContinuousAt (fun t : ℂ => starRingEnd ℂ t) (b x) := Complex.continuous_conj.continuousAt
  exact ((ha.continuousAt.mul (v.comp hb.continuousAt)).div
    ((Complex.continuous_ofReal.continuousAt.comp s).pow 2)
    (pow_ne_zero 2 (Complex.ofReal_ne_zero.mpr n))).prodMk (hb.continuousAt.norm.div s n)

theorem chartAna (ha : AnalyticAt ℂ a x) (hb : AnalyticAt ℂ b x)
    (h : 0 < (ratio (a x) (b x)).2) :
    AnalyticAt ℂ (fun y => read (ratio (a y) (b y))) x := by
  have n := finiteRatio _ _ h
  apply (ha.div hb n).congr
  filter_upwards [hb.continuousAt.eventually_ne n] with y hy
  simp [scale _ _ hy,unpack]

abbrev Data (I X : Type) := I → I → I → X → ℂ
def family (A B : Data I X) (y : X) : Ambient I :=
  fun a i k => ratio (A a i k y) (B a i k y)

structure Recipe (A B : Data I X) (U : Set X) : Prop where
  op : IsOpen U
  regular : ∀ y ∈ U, ∀ a i k, AnalyticAt ℂ (A a i k) y ∧ AnalyticAt ℂ (B a i k) y ∧
    (A a i k y ≠ 0 ∨ B a i k y ≠ 0)
  smooth : ∀ y ∈ U, ∃ᶠ t in 𝓝 y, ∃ z : Conf I, ∀ a i k, B a i k t ≠ 0 ∧
    A a i k t / B a i k t = delta z a i / delta z a k

namespace Recipe
variable {A B : Data I X} {U : Set X}
theorem cont (p : Recipe A B U) (hx : x ∈ U) : ContinuousAt (family A B) x := by
  apply continuousAt_pi.mpr; intro a
  apply continuousAt_pi.mpr; intro i
  apply continuousAt_pi.mpr; intro k
  obtain ⟨ha,hb,h⟩ := p.regular _ hx a i k
  exact chartCont ha hb h

theorem inside (p : Recipe A B U) (hx : x ∈ U) : family A B x ∈ base I := by
  apply mem_closure_iff_frequently.mpr
  apply (p.cont hx).tendsto.frequently
  refine (p.smooth _ hx).mono ?_
  rintro y ⟨z,hz⟩
  refine ⟨z,?_⟩
  funext a i k
  obtain ⟨n,e⟩ := hz a i k
  simp only [embed,family,scale _ _ n,e]

theorem plot (p : Recipe A B U) (hx : x ∈ U) : Plot (family A B) x := by
  refine ⟨(p.op.eventually_mem hx).mono fun _ hy => p.inside hy,p.cont hx,?_⟩
  intro a i k h
  obtain ⟨ha,hb,_⟩ := p.regular _ hx a i k
  exact chartAna ha hb h

/-- Verification of chart inversion is required only for configurations
with distinct marks. Both identities at the boundary follow by continuity. -/
structure Readout (A B : Data I X) (U : Set X) (q : Ambient I → X) (W : Set (Ambient I)) :
    Prop extends Recipe A B U where
  openW : IsOpen W
  cq : ∀ w ∈ W, ContinuousAt q w
  left : ∀ t ∈ U, ∀ z : Conf I, embed z = family A B t → q (embed z) = t
  right : ∀ z : Conf I, embed z ∈ W → q (embed z) ∈ U → family A B (q (embed z)) = embed z

namespace Readout
variable {q : Ambient I → X} {W : Set (Ambient I)}
theorem onBase (p : Readout A B U q W) {w : Ambient I} (hw : w ∈ base I) (m : w ∈ W)
    (u : q w ∈ U) : family A B (q w) = w := by
  apply tendsto_nhds_unique_of_frequently_eq ((p.cont u).comp (p.cq _ m)) tendsto_id
  apply ((mem_closure_iff_frequently.mp hw).and_eventually
    ((p.openW.eventually_mem m).and ((p.cq _ m).eventually (p.op.eventually_mem u)))).mono
  rintro _ ⟨⟨z,rfl⟩,hz,h⟩
  exact p.right z hz h

theorem onParams (p : Readout A B U q W) (hx : x ∈ U) (m : family A B x ∈ W) :
    q (family A B x) = x := by
  apply tendsto_nhds_unique_of_frequently_eq ((p.cq _ m).comp (p.cont hx)) tendsto_id
  apply ((p.smooth _ hx).and_eventually (p.op.eventually_mem hx)).mono
  rintro t ⟨⟨z,hz⟩,ht⟩
  have e : embed z = family A B t := by
    funext a i k
    obtain ⟨n,f⟩ := hz a i k
    simp only [embed,family,scale _ _ n,f]
  exact (congrArg q e.symm).trans (p.left _ ht _ e)

def chart (p : Readout A B U q W) :
    (U ∩ family A B ⁻¹' W : Set X) ≃ₜ (base I ∩ (W ∩ q ⁻¹' U) : Set (Ambient I)) where
  toFun t := ⟨family A B t, p.inside t.property.1,t.property.2,
    by change q (family A B t) ∈ U; rw [p.onParams t.property.1 t.property.2]; exact t.property.1⟩
  invFun w := ⟨q w,w.property.2.2,
    by change family A B (q w) ∈ W
       rw [p.onBase w.property.1 w.property.2.1 w.property.2.2]; exact w.property.2.1⟩
  left_inv t := Subtype.ext (p.onParams t.property.1 t.property.2)
  right_inv w := Subtype.ext (p.onBase w.property.1 w.property.2.1 w.property.2.2)
  continuous_toFun := by
    apply Continuous.subtype_mk
    exact continuous_iff_continuousAt.mpr fun t => (p.cont t.property.1).comp
      (f := Subtype.val) continuous_subtype_val.continuousAt
  continuous_invFun := by
    apply Continuous.subtype_mk
    exact continuous_iff_continuousAt.mpr fun w => (p.cq _ w.property.2.1).comp
      (f := Subtype.val) continuous_subtype_val.continuousAt
end Readout
end Recipe
#print axioms scale
#print axioms Recipe.plot
#print axioms Recipe.Readout.onBase
#print axioms Recipe.Readout.onParams
#print axioms Recipe.Readout.chart
end Stable
