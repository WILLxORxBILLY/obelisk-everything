import Mathlib.Analysis.Complex.AbsMax
import Mathlib.Analysis.Complex.RemovableSingularity
import Mathlib.Tactic.Linarith

/- Holomorphic maps of a punctured disk with small circle oscillation.
   The zeroth Laurent coefficient prevents escape from a flag chart. -/
set_option autoImplicit false
noncomputable section
open Filter Set Metric Complex Real Topology
open scoped Interval
namespace RootExtension
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [CompleteSpace E]

def avg (f : ℂ → E) (r : ℝ) :=
  (2 * π * I : ℂ)⁻¹ • ∮ z in C(0, r), (z - 0)⁻¹ • f z

theorem avg_close {f : ℂ → E} {r : ℝ} (hr : 0 < r) (u : E)
    (reg : ContinuousOn f (sphere 0 r))
    (small : ∀ z ∈ sphere (0:ℂ) r, ‖f z - u‖ ≤ 1/4) :
    ‖avg f r - u‖ ≤ 1/4 := by
  have nz (z : ℂ) (hz : z ∈ sphere (0:ℂ) r) : z-0 ≠ 0 := by
    have h := mem_sphere.mp hz
    rw [dist_eq_norm] at h
    exact norm_pos_iff.mp (h.symm ▸ hr)
  have ci : ContinuousOn (fun z : ℂ => (z-0)⁻¹) (sphere 0 r) :=
    (continuous_id.continuousOn.sub continuousOn_const).inv₀ nz
  have h := circleIntegral.norm_two_pi_i_inv_smul_integral_le_of_norm_le_const
    (f := fun z : ℂ => (z-0)⁻¹ • f z - (z-0)⁻¹ • u) (c := 0) (C := r⁻¹ * (1/4))
    hr.le (by
      intro z hz
      have h1 := mem_sphere.mp hz
      rw [dist_eq_norm] at h1
      rw [← smul_sub,norm_smul,norm_inv,h1]
      exact mul_le_mul_of_nonneg_left (small z hz) (by positivity))
  rw [circleIntegral.integral_sub (f := fun z : ℂ => (z-0)⁻¹ • f z)
      (g := fun z : ℂ => (z-0)⁻¹ • u) ((ci.smul reg).circleIntegrable hr.le)
      ((ci.smul continuousOn_const).circleIntegrable hr.le),
    circleIntegral.integral_smul_const (fun z : ℂ => (z-0)⁻¹),
    circleIntegral.integral_sub_inv_of_mem_ball (mem_ball_self hr),
    smul_sub,inv_smul_smul₀ two_pi_I_ne_zero,mul_inv_cancel_left₀ hr.ne'] at h
  exact h

theorem annulus {f : ℂ → E} {r R : ℝ} (hr : 0 < r) (le : r ≤ R)
    (reg : ∀ z, r ≤ ‖z‖ → ‖z‖ ≤ R → DifferentiableAt ℂ f z)
    (outer : ∀ z, ‖z‖ = R → ‖f z‖ ≤ 1/4)
    (inner : ∀ x y, ‖x‖ = r → ‖y‖ = r → ‖f x - f y‖ ≤ 1/4)
    (x : ℂ) (hx : ‖x‖ = r) : ‖f x‖ ≤ 1/2 := by
  have eq : avg f R = avg f r := by
    unfold avg
    congr 1
    apply circleIntegral_sub_center_inv_smul_eq_of_differentiable_on_annulus_off_countable
      hr le countable_empty
    · intro z hz
      have t : ‖z‖ ≤ R ∧ r ≤ ‖z‖ := by simpa using hz
      exact (reg z t.2 t.1).continuousAt.continuousWithinAt
    · intro z hz
      have t : ‖z‖ < R ∧ r < ‖z‖ := by simpa using hz.1
      exact reg z t.2.le t.1.le
  have o : ‖avg f R - 0‖ ≤ 1/4 := avg_close (hr.trans_le le) 0
    (by intro z hz; have n : ‖z‖ = R := by simpa using hz
        exact (reg z (le.trans_eq n.symm) n.le).continuousAt.continuousWithinAt)
    (by intro z hz; rw [sub_zero]; exact outer z (by simpa using hz))
  have i : ‖avg f r - f x‖ ≤ 1/4 := avg_close hr (f x)
    (by intro z hz; have n : ‖z‖ = r := by simpa using hz
        exact (reg z n.ge (n.le.trans le)).continuousAt.continuousWithinAt)
    (by intro z hz; exact inner z x (by simpa using hz) hx)
  rw [eq,sub_zero] at o
  rw [norm_sub_rev] at i
  linarith [
    show ‖f x‖ ≤ ‖f x - avg f r‖ + ‖avg f r‖ by
      simpa using norm_add_le (f x - avg f r) (avg f r)]

/-- h is a continuous cutoff height on the punctured disk. In the
application it is the chart norm truncated at two, and two off the
chart. f only needs to represent the flag inside the unit subball. -/
structure Tail (E : Type*) [NormedAddCommGroup E] [NormedSpace ℂ E] where
  R : ℝ
  pos : 0 < R
  h : ℂ → ℝ
  f : ℂ → E
  cont : ∀ z, z ≠ 0 → ‖z‖ ≤ R → ContinuousAt h z
  chart : ∀ z, z ≠ 0 → ‖z‖ ≤ R → h z ≤ 1 →
    DifferentiableAt ℂ f z ∧ ‖f z‖ = h z
  start : ∀ z, ‖z‖ = R → h z ≤ 1/4
  osc : ∀ z w, 0 < ‖z‖ → ‖z‖ ≤ R → ‖z‖ = ‖w‖ → h z ≤ 1 → h w ≤ 1 →
    ‖f z - f w‖ ≤ 1/4

variable (a : Tail E)

theorem trapped (y : ℂ) (ny : y ≠ 0) (hy : ‖y‖ ≤ a.R) : a.h y < 1 := by
  by_contra! bad
  let good := interior {z | a.h z < 1}
  let K := closedBall (0:ℂ) a.R ∩ goodᶜ
  have compact : IsCompact K := (isCompact_closedBall _ _).inter_right isOpen_interior.isClosed_compl
  have mem : y ∈ K := ⟨by simpa using hy,fun h => bad.not_gt (interior_subset h)⟩
  obtain ⟨x,hx,far⟩ := compact.exists_isMaxOn ⟨y,mem⟩ continuous_norm.continuousOn
  have pos : 0 < ‖x‖ := (norm_pos_iff.mpr ny).trans_le (far mem)
  have inside : ‖x‖ ≤ a.R := by simpa using hx.1
  have touch : 1 ≤ a.h x := by
    by_contra! miss
    exact hx.2 (mem_interior_iff_mem_nhds.mpr
      ((a.cont x (norm_pos_iff.mp pos) inside).eventually (gt_mem_nhds miss)))
  have below (z : ℂ) (lo : ‖x‖ ≤ ‖z‖) (hi : ‖z‖ ≤ a.R) : a.h z ≤ 1 := by
    by_contra! high
    have lt : ‖z‖ < a.R := hi.lt_of_ne fun eq => by linarith [a.start z eq]
    have mx : IsLocalMax (norm ∘ (id : ℂ → ℂ)) z := by
      filter_upwards [(a.cont z (norm_pos_iff.mp (pos.trans_le lo)) hi).eventually
        (lt_mem_nhds high), continuous_norm.continuousAt.eventually (gt_mem_nhds lt)] with w hw room
      have reg : w ∈ K := ⟨by simpa using (show ‖w‖ < a.R from room).le,
        fun h => (show 1 < a.h w from hw).not_ge (le_of_lt (interior_subset h))⟩
      exact le_trans (far reg) lo
    have e := Complex.eventually_eq_of_isLocalMax_norm (Eventually.of_forall
      (fun _ => differentiableAt_id)) mx
    obtain ⟨w,ew,nw⟩ := ((e.filter_mono nhdsWithin_le_nhds).and
      (show ∀ᶠ w in 𝓝[≠] z, w ≠ z from self_mem_nhdsWithin)).exists
    exact nw ew
  have valid (z : ℂ) (lo : ‖x‖ ≤ ‖z‖) (hi : ‖z‖ ≤ a.R) :=
    a.chart z (norm_pos_iff.mp (pos.trans_le lo)) hi (below z lo hi)
  have est := annulus (f := a.f) pos inside (fun z l h => (valid z l h).1)
    (fun z hz => (valid z (inside.trans_eq hz.symm) hz.le).2.le.trans (a.start z hz))
    (fun z w hz hw => a.osc z w (pos.trans_eq hz.symm) (hz.le.trans inside)
      (hz.trans hw.symm) (below z hz.ge (hz.le.trans inside))
      (below w hw.ge (hw.le.trans inside))) x rfl
  linarith [(valid x le_rfl inside).2]

theorem extend :
    ∃ g : ℂ → E, AnalyticAt ℂ g 0 ∧ ‖g 0‖ ≤ 1 ∧
      ∀ z, z ≠ 0 → ‖z‖ < a.R → g z = a.f z ∧ a.h z < 1 := by
  let U := ball (0:ℂ) a.R
  have zero : U ∈ 𝓝 (0:ℂ) := ball_mem_nhds _ a.pos
  have chart (z : ℂ) (h : z ∈ U \ {0}) :
      DifferentiableAt ℂ a.f z ∧ ‖a.f z‖ ≤ 1 := by
    have r : ‖z‖ ≤ a.R := by simpa using (mem_ball.mp h.1).le
    have bound := (trapped a z h.2 r).le
    have e := a.chart z h.2 r bound
    exact ⟨e.1,e.2.le.trans bound⟩
  have reg := Complex.differentiableOn_update_limUnder_of_bddAbove (f := a.f) zero
    (fun z h => (chart z h).1.differentiableWithinAt)
    ⟨1,by rintro _ ⟨z,h,rfl⟩; exact (chart z h).2⟩
  refine ⟨_,reg.analyticAt zero,?_,?_⟩
  · have lim := (reg.differentiableAt zero).continuousAt.tendsto
    apply le_of_tendsto (lim.norm.mono_left (nhdsWithin_le_nhds (s := {0}ᶜ)))
    filter_upwards [mem_nhdsWithin_of_mem_nhds zero,self_mem_nhdsWithin] with z hz ne
    change z ≠ 0 at ne
    rw [Function.update_of_ne ne]
    exact (chart z ⟨hz,ne⟩).2
  · intro z ne hz
    exact ⟨Function.update_of_ne ne _ _,trapped a z ne hz.le⟩

#print axioms avg_close
#print axioms annulus
#print axioms trapped
#print axioms extend
end RootExtension

namespace RootExtension
variable {E Y : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [CompleteSpace E]
  [MetricSpace Y]

/-- A holomorphic chart with two continuous cutoffs. In a ball of
radius two, truncate the height at two, and taper the coordinate to zero
outside radius 3/2. Only the closed unit ball must retain the coordinates. -/
structure Window (E : Type*) [NormedAddCommGroup E] [NormedSpace ℂ E]
    (F : ℂ → Y) (B : ℝ) (p : Y) where
  ht : Y → ℝ
  co : Y → E
  inv : E → Y
  center : ht p = 0
  cont : Continuous ht
  coord : Continuous co
  recover : ∀ y, ht y ≤ 1 → inv (co y) = y
  back : ContinuousOn inv (closedBall 0 1)
  localChart : ∀ z : ℂ, 0 < ‖z‖ → ‖z‖ ≤ B → ht (F z) ≤ 1 →
    DifferentiableAt ℂ (co ∘ F) z ∧ ‖co (F z)‖ = ht (F z)

theorem shrink {F : ℂ → Y} {K : Set Y} {B : ℝ} (pos : 0 < B)
    (compact : IsCompact K) (image : ∀ z : ℂ, 0 < ‖z‖ → ‖z‖ ≤ B → F z ∈ K)
    (cont : ∀ z : ℂ, 0 < ‖z‖ → ‖z‖ ≤ B → ContinuousAt F z)
    (small : ∀ δ : ℝ, 0 < δ → ∃ r : ℝ, 0 < r ∧ ∀ z w : ℂ, 0 < ‖z‖ →
      ‖z‖ ≤ r → ‖z‖ = ‖w‖ → dist (F z) (F w) < δ)
    (charts : ∀ p ∈ K, Window E F B p) :
    ∃ (p : Y) (_ : p ∈ K) (g : ℂ → E) (back : E → Y),
      AnalyticAt ℂ g 0 ∧ ‖g 0‖ ≤ 1 ∧ ContinuousOn back (closedBall 0 1) ∧
      (∀ᶠ z in 𝓝[≠] (0:ℂ), ‖g z‖ ≤ 1 ∧ back (g z) = F z) ∧
      Tendsto F (𝓝[≠] (0:ℂ)) (𝓝 p) := by
  have inner (b : ℝ) (h : 0 < b) : ∀ᶠ z in 𝓝[≠] (0:ℂ), 0 < ‖z‖ ∧ ‖z‖ < b := by
    filter_upwards [self_mem_nhdsWithin,mem_nhdsWithin_of_mem_nhds (ball_mem_nhds _ h)]
      with z nz hz
    exact ⟨norm_pos_iff.mpr nz,by simpa using hz⟩
  have maps : ∀ᶠ z in 𝓝[≠] (0:ℂ), F z ∈ K :=
    (inner _ pos).mono fun z hz => image z hz.1 hz.2.le
  obtain ⟨p,hp,cl⟩ := compact.exists_mapClusterPt (le_principal_iff.mpr (mem_map.mpr maps))
  let W := charts p hp
  obtain ⟨a,ha,h⟩ := Metric.uniformContinuousOn_iff.mp
    (compact.uniformContinuousOn_of_continuous W.cont.continuousOn) (1/8) (by norm_num)
  obtain ⟨b,hb,c⟩ := Metric.uniformContinuousOn_iff.mp
    (compact.uniformContinuousOn_of_continuous W.coord.continuousOn) (1/4) (by norm_num)
  obtain ⟨r,hr,osc⟩ := small (min a b) (lt_min ha hb)
  have often : ∃ᶠ z in 𝓝[≠] (0:ℂ), W.ht (F z) < 1/8 :=
    cl.frequently (W.cont.continuousAt.eventually (gt_mem_nhds (by rw [W.center]; norm_num)))
  obtain ⟨x,hx,nx,lx⟩ := (often.and_eventually (inner _ (lt_min pos hr))).exists
  obtain ⟨lB,lr⟩ := lt_min_iff.mp lx
  have dist' (z w : ℂ) (nz : 0 < ‖z‖) (le : ‖z‖ ≤ ‖x‖) (e : ‖z‖ = ‖w‖) :=
    lt_min_iff.mp (osc z w nz (le.trans lr.le) e)
  let t : Tail E := {
    R := ‖x‖
    pos := nx
    h := W.ht ∘ F
    f := W.co ∘ F
    cont := fun z nz le => W.cont.continuousAt.comp (cont z (norm_pos_iff.mpr nz) (le.trans lB.le))
    chart := fun z nz le => W.localChart z (norm_pos_iff.mpr nz) (le.trans lB.le)
    start := by
      intro z hz
      have nz := nx.trans_eq hz.symm
      have d := h _ (image z nz (hz.le.trans lB.le)) _ (image x nx lB.le)
        (dist' z x nz hz.le hz).1
      rw [Real.dist_eq] at d
      exact (sub_lt_iff_lt_add.mp (abs_lt.mp d).2).le.trans (by linarith)
    osc := by
      intro z w nz le eq _ _
      have sz := le.trans lB.le
      have d := c _ (image z nz sz) _ (image w (nz.trans_eq eq) (eq.ge.trans sz))
        (dist' z w nz le eq).2
      rw [dist_eq_norm] at d
      exact d.le }
  obtain ⟨g,hg,g0,ok⟩ := extend t
  have eq : ∀ᶠ z in 𝓝[≠] (0:ℂ), ‖g z‖ ≤ 1 ∧ W.inv (g z) = F z := by
    filter_upwards [inner _ nx] with z hz
    obtain ⟨e,ht⟩ := ok z (norm_pos_iff.mp hz.1) hz.2
    rw [e]
    exact ⟨(W.localChart z hz.1 (hz.2.trans lB).le ht.le).2.le.trans ht.le,W.recover _ ht.le⟩
  have lim : Tendsto F (𝓝[≠] (0:ℂ)) (𝓝 (W.inv (g 0))) := by
    have gl : Tendsto g (𝓝[≠] (0:ℂ)) (𝓝[closedBall 0 1] g 0) :=
      tendsto_nhdsWithin_iff.mpr ⟨hg.continuousAt.tendsto.mono_left nhdsWithin_le_nhds,
        eq.mono fun _ h => by simpa using h.1⟩
    exact ((W.back (g 0) (by simpa using g0)).tendsto.comp gl).congr' (eq.mono fun _ h => h.2)
  refine ⟨_,compact.isClosed.mem_of_tendsto lim maps,g,W.inv,hg,g0,W.back,eq,lim⟩
#print axioms shrink
end RootExtension
