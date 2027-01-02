import Charts
import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv

/- Analytic lifts of a change of local equation of a named divisor.
All germs are at the indicated point, so no global logarithm is used. -/
set_option autoImplicit false
noncomputable section
open Filter Topology
namespace Kummer

variable {X Y : Type} [NormedAddCommGroup X] [NormedSpace ℂ X]
    [NormedAddCommGroup Y] [NormedSpace ℂ Y]
    {x : X} {y : Y} {u v w a b c : X → ℂ}

structure Branch (x : X) (u a : X → ℂ) : Prop where
  ana : AnalyticAt ℂ a x
  nz : a x ≠ 0
  root : ∀ᶠ z in 𝓝 x, a z ^ 5 = u z

/-- Rotate the slit away from the center by dividing by the value there.
This works even if the original unit is negative real at x. -/
theorem liftAt (hu : AnalyticAt ℂ u x) (hn : u x ≠ 0) {r : ℂ} (hr : r ^ 5 = u x) :
    ∃ a : X → ℂ, Branch x u a ∧ a x = r := by
  have hr0 : r ≠ 0 := fun h => hn (by simp [← hr,h])
  let a (z : X) := r * Complex.exp (Complex.log (u z / u x) / 5)
  have atx : a x = r := by simp [a, div_self hn]
  refine ⟨a, ⟨?_, atx ▸ hr0, ?_⟩, atx⟩
  · have al : AnalyticAt ℂ Complex.log (u x / u x) := by
      rw [Complex.analyticAt_iff_eventually_differentiableAt,div_self hn]
      filter_upwards [Complex.isOpen_slitPlane.eventually_mem Complex.one_mem_slitPlane] with t ht
      exact differentiableAt_id.clog ht
    have hq : AnalyticAt ℂ (fun z => u z / u x) x := hu.div_const
    exact analyticAt_const.mul ((al.comp (f := fun z => u z / u x) hq).div_const.cexp)
  · filter_upwards [hu.continuousAt.eventually_ne hn] with z hz
    dsimp only [a]
    rw [mul_pow,hr,← Complex.exp_nat_mul]
    norm_num
    rw [mul_div_cancel₀ _ (by norm_num : (5 : ℂ) ≠ 0), Complex.exp_log (div_ne_zero hz hn),
        mul_div_cancel₀ _ hn]

theorem lift (hu : AnalyticAt ℂ u x) (hn : u x ≠ 0) :
    ∃ a : X → ℂ, Branch x u a := by
  obtain ⟨_,hr⟩ := RootModel.root (u x)
  obtain ⟨a,ha,_⟩ := liftAt hu hn hr
  exact ⟨a,ha⟩

namespace Branch

theorem value (ha : Branch x u a) : a x ^ 5 = u x := ha.root.self_of_nhds

theorem one (x : X) : Branch x 1 1 :=
  ⟨analyticAt_const, one_ne_zero, Eventually.of_forall fun _ => one_pow _⟩

theorem pull {f : Y → X} (ha : Branch (f y) u a) (hf : AnalyticAt ℂ f y) :
    Branch y (u ∘ f) (a ∘ f) :=
  ⟨ha.ana.comp hf,ha.nz,hf.continuousAt.eventually ha.root⟩

theorem mul (ha : Branch x u a) (hb : Branch x v b) :
    Branch x (u * v) (a * b) := by
  refine ⟨ha.ana.mul hb.ana, mul_ne_zero ha.nz hb.nz, ?_⟩
  filter_upwards [ha.root,hb.root] with z hz hz'
  simp [mul_pow,hz,hz']

theorem inv (ha : Branch x u a) : Branch x u⁻¹ a⁻¹ := by
  refine ⟨ha.ana.inv ha.nz, inv_ne_zero ha.nz, ?_⟩
  filter_upwards [ha.root] with z hz
  simp [inv_pow,hz]

theorem change (ha : Branch x u a) (h : u =ᶠ[𝓝 x] v) : Branch x v a := by
  refine ⟨ha.ana,ha.nz,?_⟩
  filter_upwards [ha.root,h] with z hz hh
  exact hz.trans hh

theorem rotate (ha : Branch x u a) {r : ℂ} (hr : r ^ 5 = 1) :
    Branch x u (fun z => r * a z) := by
  have hn : r ≠ 0 := fun h => by simp [h] at hr
  refine ⟨analyticAt_const.mul ha.ana, mul_ne_zero hn ha.nz, ?_⟩
  filter_upwards [ha.root] with z hz
  simp [mul_pow,hz,hr]

/-- The nonzero derivative of the fifth-power map away from zero
is exploited algebraically here via its divided difference. -/
theorem unique (ha : Branch x u a) (hb : Branch x u b) (he : a x = b x) :
    a =ᶠ[𝓝 x] b := by
  let p (z : X) := a z ^ 4 + a z ^ 3 * b z + a z ^ 2 * b z ^ 2 + a z * b z ^ 3 + b z ^ 4
  have cp : ContinuousAt p x := by
    have ca := ha.ana.continuousAt
    have cb := hb.ana.continuousAt
    unfold p
    fun_prop
  have pn : p x ≠ 0 := by
    have : p x = 5 * b x ^ 4 := by unfold p; rw [he]; ring
    rw [this]
    exact mul_ne_zero (by norm_num) (pow_ne_zero 4 hb.nz)
  filter_upwards [cp.eventually_ne pn,ha.root,hb.root] with z n h k
  have h0 : (a z - b z) * p z = 0 := calc
    _ = a z ^ 5 - b z ^ 5 := by unfold p; ring
    _ = 0 := by rw [h,k,sub_self]
  exact sub_eq_zero.mp ((mul_eq_zero.mp h0).resolve_right n)

theorem torsor (ha : Branch x u a) (hb : Branch x u b) :
    ∃! r : ℂ, r ^ 5 = 1 ∧ (fun z => r * a z) =ᶠ[𝓝 x] b := by
  have h : (b x / a x)^5 = 1 := by
    rw [div_pow,hb.value,← ha.value,div_self (pow_ne_zero 5 ha.nz)]
  refine ⟨_, ⟨h, (ha.rotate h).unique hb (div_mul_cancel₀ _ ha.nz)⟩, ?_⟩
  exact fun _ hr => (eq_div_iff ha.nz).mpr hr.2.self_of_nhds

theorem normal (ha : Branch x u a) {s : X → ℂ} {ds : X →L[ℂ] ℂ}
    (hs : HasFDerivAt s ds x) (zero : s x = 0) :
    HasFDerivAt (a * s) (a x • ds) x := by
  have h := ha.ana.differentiableAt.hasFDerivAt.mul hs
  rw [zero] at h
  convert h using 1
  ext v
  simp

theorem squares (ha : Branch x u a) {s t t' : X → ℂ}
    (hs : (fun z => s z ^ 5) =ᶠ[𝓝 x] t) (ht : u * t =ᶠ[𝓝 x] t') :
    (fun z => (a z * s z)^5) =ᶠ[𝓝 x] t' := by
  filter_upwards [ha.root,hs,ht] with z h k m
  simpa only [mul_pow,h,k,Pi.mul_apply] using m

end Branch

/-- Product of arbitrary local choices compared with the direct choice.
The sign convention is a_ij a_jk = d_ijk a_ik. -/
theorem triangle (ha : Branch x u a) (hb : Branch x v b) (hc : Branch x w c)
    (h : u * v =ᶠ[𝓝 x] w) :
    ∃! r : ℂ, r ^ 5 = 1 ∧ (fun z => r * c z) =ᶠ[𝓝 x] a * b :=
  hc.torsor ((ha.mul hb).change h)

omit [NormedSpace ℂ X] in
theorem tetrahedron {ab bc abc : X → ℂ} {p q r t : ℂ}
    (habc : abc x ≠ 0)
    (hp : (fun z => p * ab z) =ᶠ[𝓝 x] a * b)
    (hq : (fun z => q * abc z) =ᶠ[𝓝 x] ab * c)
    (hr : (fun z => r * bc z) =ᶠ[𝓝 x] b * c)
    (ht : (fun z => t * abc z) =ᶠ[𝓝 x] a * bc) :
    p * q = r * t := by
  have ep : p * ab x = a x * b x := hp.self_of_nhds
  have eq : q * abc x = ab x * c x := hq.self_of_nhds
  have er : r * bc x = b x * c x := hr.self_of_nhds
  have et : t * abc x = a x * bc x := ht.self_of_nhds
  apply mul_right_cancel₀ habc
  rw [mul_assoc,eq,← mul_assoc,ep,mul_assoc,← er,mul_assoc r t,et,mul_left_comm]

variable {E : Type} {U : Set X} {s t p A B D : E → X → ℂ}

abbrev Ambient (E X : Type) := (E → ℂ) × X

/-- The simultaneous fifth-root space over the chosen part of the overlap. -/
def graph (U : Set X) (s : E → X → ℂ) : Set (Ambient E X) :=
  {z | z.2 ∈ U ∧ ∀ e, (z.1 e)^5 = s e z.2}

def turn (A : E → X → ℂ) (z : Ambient E X) : Ambient E X :=
  (fun e => A e z.2 * z.1 e, z.2)

structure Sheet (U : Set X) (s t A : E → X → ℂ) : Prop where
  ana : ∀ z ∈ U, ∀ e, AnalyticAt ℂ (A e) z
  nz : ∀ z ∈ U, ∀ e, A e z ≠ 0
  eqn : ∀ z ∈ U, ∀ e, A e z ^ 5 * s e z = t e z

/-- Select *all* root changes on a single open neighborhood, with prescribed
values. The t and s equations may vanish together at the center. -/
theorem overlapAt [Finite E] {r : E → ℂ}
    (hu : ∀ e, AnalyticAt ℂ (D e) x) (hn : ∀ e, D e x ≠ 0)
    (h : ∀ e, D e * s e =ᶠ[𝓝 x] t e) (hr : ∀ e, r e ^ 5 = D e x) :
    ∃ A : E → X → ℂ, (∀ e, Branch x (D e) (A e) ∧ A e x = r e) ∧
      ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ Sheet U s t A ∧
        ∀ z ∈ U, ∀ e, A e z ^ 5 = D e z := by
  choose A hA using fun e => liftAt (hu e) (hn e) (hr e)
  have all : ∀ᶠ z in 𝓝 x, ∀ e, AnalyticAt ℂ (A e) z ∧ A e z ≠ 0 ∧
      A e z ^ 5 = D e z ∧ A e z ^ 5 * s e z = t e z := by
    refine eventually_all.mpr fun e => ?_
    have b := (hA e).1
    filter_upwards [b.ana.eventually_analyticAt, b.ana.continuousAt.eventually_ne b.nz,
        b.root,h e] with z h1 h2 h3 h4
    exact ⟨h1,h2,h3,by rw [h3]; exact h4⟩
  obtain ⟨U,sub,op,m⟩ := mem_nhds_iff.mp all
  exact ⟨A,hA,U,op,m,⟨fun _ hz e => (sub hz e).1,fun _ hz e => (sub hz e).2.1,
    fun _ hz e => (sub hz e).2.2.2⟩, fun _ hz e => (sub hz e).2.2.1⟩

theorem overlap [Finite E] (hu : ∀ e, AnalyticAt ℂ (D e) x) (hn : ∀ e, D e x ≠ 0)
    (h : ∀ e, D e * s e =ᶠ[𝓝 x] t e) :
    ∃ A : E → X → ℂ, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ Sheet U s t A ∧
      ∀ z ∈ U, ∀ e, A e z ^ 5 = D e z := by
  choose r hr using fun e => RootModel.root (D e x)
  obtain ⟨A,_,k⟩ := overlapAt hu hn h hr
  exact ⟨A,k⟩

namespace Sheet
theorem unit (U : Set X) (s : E → X → ℂ) : Sheet U s s 1 :=
  ⟨fun _ _ _ => analyticAt_const,fun _ _ _ => one_ne_zero,by simp⟩

theorem inv (ha : Sheet U s t A) : Sheet U t s A⁻¹ := by
  refine ⟨fun z hz e => (ha.ana z hz e).inv (ha.nz z hz e),
    fun z hz e => inv_ne_zero (ha.nz z hz e), ?_⟩
  intro z hz e
  simp only [Pi.inv_apply,inv_pow,← ha.eqn z hz e,inv_mul_cancel_left₀ (pow_ne_zero 5 (ha.nz z hz e))]

theorem mul (ha : Sheet U s t A) (hb : Sheet U t p B) :
    Sheet U s p (B * A) := by
  refine ⟨fun z hz e => (hb.ana z hz e).mul (ha.ana z hz e),
    fun z hz e => mul_ne_zero (hb.nz z hz e) (ha.nz z hz e), ?_⟩
  intro z hz e
  simp only [Pi.mul_apply,mul_pow,mul_assoc,ha.eqn z hz e,hb.eqn z hz e]

theorem maps (ha : Sheet U s t A) : Set.MapsTo (turn A) (graph U s) (graph U t) := by
  intro z hz
  refine ⟨hz.1,fun e => ?_⟩
  simp only [turn,mul_pow,hz.2 e,ha.eqn z.2 hz.1 e]

theorem cancel (ha : Sheet U s t A) {z : Ambient E X} (hz : z.2 ∈ U) :
    turn A⁻¹ (turn A z) = z := by
  refine Prod.ext (funext fun e => ?_) rfl
  exact inv_mul_cancel_left₀ (ha.nz _ hz e) _

theorem analytic [Fintype E] (ha : Sheet U s t A) {z : Ambient E X} (hz : z.2 ∈ U) :
    AnalyticAt ℂ (turn A) z := by
  have h (i : E) : AnalyticAt ℂ (fun q : Ambient E X => A i q.2 * q.1 i) z := by
    have hp : AnalyticAt ℂ (fun a : E → ℂ => a i) z.1 :=
      (ContinuousLinearMap.proj (R := ℂ) (φ := fun _ : E => ℂ) i).analyticAt z.1
    exact ((ha.ana z.2 hz i).comp (f := Prod.snd) analyticAt_snd).mul
      (hp.comp (f := Prod.fst) analyticAt_fst)
  exact (AnalyticAt.pi h).prod analyticAt_snd

/-- Both maps on the root spaces are restrictions of ambient analytic maps. -/
def homeo [Fintype E] (ha : Sheet U s t A) : graph U s ≃ₜ graph U t where
  toFun z := ⟨turn A z.1,ha.maps z.2⟩
  invFun z := ⟨turn A⁻¹ z.1,ha.inv.maps z.2⟩
  left_inv z := Subtype.ext (ha.cancel (z := z.1) z.2.1)
  right_inv z := Subtype.ext (by simpa only [inv_inv] using ha.inv.cancel (z := z.1) z.2.1)
  continuous_toFun := by
    apply Continuous.subtype_mk
    apply continuous_iff_continuousAt.mpr
    intro z
    exact (ha.analytic (z := z.1) z.2.1).continuousAt.comp continuous_subtype_val.continuousAt
  continuous_invFun := by
    apply Continuous.subtype_mk
    apply continuous_iff_continuousAt.mpr
    intro z
    exact (ha.inv.analytic (z := z.1) z.2.1).continuousAt.comp continuous_subtype_val.continuousAt
end Sheet

omit [NormedSpace ℂ X] [NormedAddCommGroup X] in
theorem compose (A B : E → X → ℂ) (z : Ambient E X) :
    turn B (turn A z) = turn (B * A) z := by
  refine Prod.ext (funext fun e => ?_) rfl
  exact (mul_assoc _ _ _).symm

theorem equivariant {F : Type} (A : E → (F → ℂ) → ℂ) (z : RootModel.Space E F)
    (ω : ℂ) (m : RootModel.Rot E) :
    turn A (RootModel.act ω m z) = RootModel.act ω m (turn A z) := by
  refine Prod.ext (funext fun e => ?_) rfl
  exact mul_left_comm _ _ _


/-- Chart-coordinate change on the base, with target equations already
pulled back. This only needs a homeomorphism *between the open sets*. -/
def rebase {V : Set Y} {r : E → Y → ℂ} (f : U ≃ₜ V)
    (h : ∀ q : U, ∀ e, t e q.1 = r e (f q).1) : graph U t ≃ₜ graph V r where
  toFun z := ⟨(z.1.1,(f ⟨z.1.2,z.2.1⟩).1), (f _).2,
    fun e => (z.2.2 e).trans (h ⟨z.1.2,z.2.1⟩ e)⟩
  invFun z := ⟨(z.1.1,(f.symm ⟨z.1.2,z.2.1⟩).1), (f.symm _).2, by
    intro e
    rw [h, f.apply_symm_apply]
    exact z.2.2 e⟩
  left_inv z := by simp
  right_inv z := by simp
  continuous_toFun := by
    apply Continuous.subtype_mk
    apply Continuous.prodMk continuous_subtype_val.fst
    exact (continuous_subtype_val.comp f.continuous).comp
      (continuous_subtype_val.snd.subtype_mk _)
  continuous_invFun := by
    apply Continuous.subtype_mk
    apply Continuous.prodMk continuous_subtype_val.fst
    exact (continuous_subtype_val.comp f.symm.continuous).comp
      (continuous_subtype_val.snd.subtype_mk _)

namespace Coordinates
open RootModel
variable {F : Type}

/-- Coarse chart coordinates with one named divisor per e. -/
def eqn (e : E) (z : Space E F) := z.1 e

def includeRoots (z : Space E F) : Ambient E (Space E F) := (z.1,coarse z)
def omitCoarse (z : Ambient E (Space E F)) : Space E F := (z.1,z.2.2)

theorem commutes (z : Space E F) (m : Rot E) {ω : ℂ} (h : IsPrimitiveRoot ω 5) :
    includeRoots (act ω m z) =
      ((act ω m z).1, (includeRoots z).2) := by
  simp only [includeRoots,coarse_act h]

theorem reconstruct {U : Set (Space E F)} {z : Ambient E (Space E F)}
    (hz : z ∈ graph U eqn) :
    includeRoots (omitCoarse z) = z := by
  exact Prod.ext rfl (Prod.ext (funext hz.2) rfl)

/-- Eliminating the redundant coarse coordinates on the simultaneous
fifth-root graph gives exactly the previously used local model. -/
def uniform (U : Set (Space E F)) :
    (coarse ⁻¹' U : Set (Space E F)) ≃ₜ graph U eqn where
  toFun z := ⟨includeRoots z.1,z.2,fun _ => rfl⟩
  invFun z := ⟨omitCoarse z.1,by
    change (includeRoots (omitCoarse z.1)).2 ∈ U
    rw [reconstruct z.2]
    exact z.2.1⟩
  left_inv _ := rfl
  right_inv z := Subtype.ext (reconstruct z.2)
  continuous_toFun := by
    apply Continuous.subtype_mk
    unfold includeRoots coarse
    fun_prop
  continuous_invFun := by
    apply Continuous.subtype_mk
    unfold omitCoarse
    fun_prop

/-- Actual transition between the two earlier local models.
The q-th target equation is read at the changed coarse point. -/
def transition [Fintype E] [Fintype F] {U V : Set (Space E F)} {r A : E → Space E F → ℂ}
    (f : U ≃ₜ V) (h : ∀ q : U, ∀ e, r e q.1 = eqn e (f q).1)
    (ha : Sheet U eqn r A) :
    (coarse ⁻¹' U : Set (Space E F)) ≃ₜ (coarse ⁻¹' V : Set (Space E F)) :=
  (uniform U).trans (ha.homeo.trans ((rebase f h).trans (uniform V).symm))

theorem formula [Fintype E] [Fintype F] {U V : Set (Space E F)} {r A : E → Space E F → ℂ}
    (f : U ≃ₜ V) (h : ∀ q : U, ∀ e, r e q.1 = eqn e (f q).1)
    (ha : Sheet U eqn r A) (z : (coarse ⁻¹' U : Set (Space E F))) :
    (transition f h ha z).1 =
      ((fun e => A e (coarse z.1) * z.1.1 e), (f ⟨coarse z.1,z.2⟩).1.2) := rfl

theorem downstairs [Fintype E] [Fintype F] {U V : Set (Space E F)} {r A : E → Space E F → ℂ}
    (f : U ≃ₜ V) (h : ∀ q : U, ∀ e, r e q.1 = eqn e (f q).1)
    (ha : Sheet U eqn r A) (z : (coarse ⁻¹' U : Set (Space E F))) :
    coarse (transition f h ha z).1 = (f ⟨coarse z.1,z.2⟩).1 := by
  refine Prod.ext (funext fun e => ?_) rfl
  change (A e (coarse z.1) * z.1.1 e)^5 = eqn e (f ⟨coarse z.1,z.2⟩).1
  rw [mul_pow]
  exact (ha.eqn _ z.2 e).trans (h ⟨coarse z.1,z.2⟩ e)


/-- The ordinary-coordinate part of the coarse transition is denoted by f.
This gives an ambient formula on which analyticity can be checked. -/
def liftMap (A : E → Space E F → ℂ) (f : Space E F → F → ℂ) (z : Space E F) :
    Space E F := (fun e => A e (coarse z) * z.1 e, f (coarse z))

theorem rotates (A : E → Space E F → ℂ) (f : Space E F → F → ℂ)
    (z : Space E F) (m : Rot E) {ω : ℂ} (h : IsPrimitiveRoot ω 5) :
    liftMap A f (act ω m z) = act ω m (liftMap A f z) := by
  unfold liftMap
  rw [coarse_act h]
  exact Prod.ext (funext fun _ => mul_left_comm _ _ _) rfl

variable [Fintype E] [Fintype F] {z : Space E F}
    {A : E → Space E F → ℂ} {f : Space E F → F → ℂ}

theorem eqnAnalytic (i : E) : AnalyticAt ℂ (eqn i) z := by
  have hp : AnalyticAt ℂ (fun a : E → ℂ => a i) z.1 :=
    (ContinuousLinearMap.proj (R := ℂ) (φ := fun _ : E => ℂ) i).analyticAt z.1
  exact hp.comp (f := Prod.fst) analyticAt_fst

theorem coarseAnalytic (z : Space E F) : AnalyticAt ℂ coarse z :=
  (AnalyticAt.pi fun i => (eqnAnalytic (z := z) i).pow 5).prod analyticAt_snd

theorem analytic (hA : ∀ e, AnalyticAt ℂ (A e) (coarse z))
    (hf : AnalyticAt ℂ f (coarse z)) : AnalyticAt ℂ (liftMap A f) z := by
  have h := coarseAnalytic z
  exact (AnalyticAt.pi fun i => ((hA i).comp h).mul (eqnAnalytic i)).prod (hf.comp h)

theorem realizes {U V : Set (Space E F)} {r : E → Space E F → ℂ}
    (g : U ≃ₜ V) (h : ∀ q : U, ∀ e, r e q.1 = eqn e (g q).1)
    (ha : Sheet U eqn r A) (hf : ∀ q : U, f q.1 = (g q).1.2)
    (q : (coarse ⁻¹' U : Set (Space E F))) :
    (transition g h ha q).1 = liftMap A f q.1 := by
  rw [formula]
  exact Prod.ext rfl (hf ⟨coarse q.1,q.2⟩).symm

/-- Only the value of the chosen root survives in the normal derivative. -/
theorem normal (f : Space E F → F → ℂ) (i : E)
    (hA : AnalyticAt ℂ (A i) (coarse z)) (h0 : z.1 i = 0) :
    HasFDerivAt (fun q => (liftMap A f q).1 i)
      (A i (coarse z) • fderiv ℂ (eqn i) z) z := by
  have h := (hA.comp (coarseAnalytic z)).differentiableAt.hasFDerivAt.mul
    (eqnAnalytic (z := z) i).differentiableAt.hasFDerivAt
  rw [show eqn i z = 0 from h0] at h
  change HasFDerivAt ((A i ∘ coarse) * eqn i) ((A i ∘ coarse) z • fderiv ℂ (eqn i) z) z
  convert h using 1
  apply ContinuousLinearMap.ext; intro v
  simp

end Coordinates

namespace Inactive
variable {I : Type} {d a' : I → X → ℂ}

abbrev Mu := {z : ℂ // z^5 = 1}

/-- Temporarily adjoining roots of a unit creates a free factor.
This homeomorphism deals first with an arbitrary set of unit equations 1. -/
def split (U : Set X) (s : E → X → ℂ) (I : Type) :
    graph U (Sum.elim s (1 : I → X → ℂ)) ≃ₜ graph U s × (I → Mu) where
  toFun z := (⟨(fun e => z.1.1 (Sum.inl e),z.1.2),z.2.1,fun e => z.2.2 (Sum.inl e)⟩,
      fun i => ⟨z.1.1 (Sum.inr i), z.2.2 (Sum.inr i)⟩)
  invFun z := ⟨(Sum.elim z.1.1.1 (fun i => (z.2 i).1),z.1.1.2),z.1.2.1,by
    rintro (e|i)
    · exact z.1.2.2 e
    · exact (z.2 i).2⟩
  left_inv z := by
    refine Subtype.ext (Prod.ext (funext fun i => ?_) rfl)
    cases i <;> rfl
  right_inv _ := rfl
  continuous_toFun := by
    apply Continuous.prodMk
    · apply Continuous.subtype_mk
      fun_prop
    · apply continuous_pi
      intro i
      apply Continuous.subtype_mk
      fun_prop
  continuous_invFun := by
    apply Continuous.subtype_mk
    apply Continuous.prodMk
    · apply continuous_pi
      rintro (e|i) <;> simp only [Sum.elim_inl,Sum.elim_inr] <;> fun_prop
    · fun_prop

theorem enlarged (s : E → X → ℂ) (h : Sheet U 1 d a') :
    Sheet U (Sum.elim s 1) (Sum.elim s d) (Sum.elim 1 a') := by
  constructor
  · rintro z hz (e|i)
    · exact analyticAt_const
    · exact h.ana z hz i
  · rintro z hz (e|i)
    · exact one_ne_zero
    · exact h.nz z hz i
  · rintro z hz (e|i)
    · simp
    · exact h.eqn z hz i

/-- Arbitrary analytic units admit this reduction locally by overlap. -/
def forget [Fintype E] [Fintype I] (s : E → X → ℂ) (h : Sheet U 1 d a') :
    graph U (Sum.elim s d) ≃ₜ graph U s × (I → Mu) :=
  (enlarged s h).homeo.symm.trans (split U s I)

theorem localProduct [Fintype E] [Fintype I] (s : E → X → ℂ)
    (hd : ∀ i, AnalyticAt ℂ (d i) x) (hn : ∀ i, d i x ≠ 0) :
    ∃ U : Set X, IsOpen U ∧ x ∈ U ∧
      Nonempty (graph U (Sum.elim s d) ≃ₜ graph U s × (I → Mu)) := by
  obtain ⟨_,U,op,m,h,_⟩ := overlap (s := 1) (t := d) hd hn
      (fun i => Eventually.of_forall fun z => mul_one _)
  exact ⟨U,op,m,⟨forget s h⟩⟩

end Inactive
end Kummer

#print axioms Kummer.liftAt
#print axioms Kummer.lift
#print axioms Kummer.Branch.pull
#print axioms Kummer.Branch.mul
#print axioms Kummer.Branch.inv
#print axioms Kummer.Branch.unique
#print axioms Kummer.Branch.torsor
#print axioms Kummer.Branch.normal
#print axioms Kummer.Branch.squares
#print axioms Kummer.triangle
#print axioms Kummer.tetrahedron
#print axioms Kummer.overlapAt
#print axioms Kummer.overlap
#print axioms Kummer.Sheet.unit
#print axioms Kummer.Sheet.inv
#print axioms Kummer.Sheet.mul
#print axioms Kummer.Sheet.cancel
#print axioms Kummer.Sheet.analytic
#print axioms Kummer.Sheet.homeo
#print axioms Kummer.compose
#print axioms Kummer.equivariant
#print axioms Kummer.rebase
#print axioms Kummer.Coordinates.uniform
#print axioms Kummer.Coordinates.transition
#print axioms Kummer.Coordinates.downstairs
#print axioms Kummer.Coordinates.rotates
#print axioms Kummer.Coordinates.analytic
#print axioms Kummer.Coordinates.realizes
#print axioms Kummer.Coordinates.normal
#print axioms Kummer.Inactive.localProduct
