import Horizon
import Fibers
import Charts
import Mathlib.Analysis.Complex.Liouville

/- Fifth powers on the moving coarse sphere. O(k) has transition
   f(z) = z^k g(1/z). We implement the nonpositive degree vanishing
   argument, including the equality case, by Liouville. -/
set_option autoImplicit false
open Filter Set Topology
noncomputable section
namespace GlobalDegree

structure Sphere (k : ℤ) where
  f : ℂ → ℂ
  g : ℂ → ℂ
  reg : Differentiable ℂ f
  other : Differentiable ℂ g
  glue : ∀ z : ℂ, z ≠ 0 → f z = z^k * g z⁻¹

namespace Sphere
variable {k : ℤ} (s : Sphere k)
def val : Option ℂ → ℂ
  | none => s.g 0
  | some z => s.f z

theorem nonpositive (hk : k ≤ 0) :
    ∀ z : ℂ, s.f z = (0 : ℂ)^(-k).toNat * s.g 0 := by
  have lim : Tendsto (Inv.inv : ℂ → ℂ) (cocompact ℂ) (𝓝 0) := by
    rw [← Metric.cobounded_eq_cocompact]
    exact tendsto_inv₀_cobounded
  have h := (lim.pow (-k).toNat).mul ((s.other 0).continuousAt.tendsto.comp lim)
  intro z
  apply s.reg.apply_eq_of_tendsto_cocompact
  apply h.congr'
  filter_upwards [(isCompact_singleton (x := (0:ℂ))).compl_mem_cocompact] with w hw
  have ne : w ≠ 0 := hw
  simp only [Function.comp_apply,s.glue w ne,← zpow_natCast,inv_zpow,← zpow_neg,
    Int.toNat_of_nonneg (neg_nonneg.mpr hk),neg_neg]

theorem rigid (hk : k ≤ 0) (live : ∃ x, s.val x ≠ 0) :
    k = 0 ∧ ∀ x, s.val x ≠ 0 := by
  have someLive : ∃ z : ℂ, s.f z ≠ 0 := by
    by_contra! all
    have zero : ∀ z : ℂ, s.g z = 0 := by
      have on : Set.EqOn s.g (fun _ => 0) ({0}ᶜ : Set ℂ) := by
        intro z hz
        have nz : z ≠ 0 := hz
        have e := s.glue z⁻¹ (inv_ne_zero nz)
        rw [all,inv_inv] at e
        exact (mul_eq_zero.mp e.symm).resolve_left (zpow_ne_zero _ (inv_ne_zero nz))
      exact fun z => on.closure s.other.continuous continuous_const (by simp)
    obtain ⟨x,h⟩ := live
    exact h (by cases x <;> simp [val,zero,all])
  obtain ⟨z,hz⟩ := someLive
  have eq : k = 0 := by
    by_contra ne
    have pos : (-k).toNat ≠ 0 := by omega
    exact hz (by rw [s.nonpositive hk,zero_pow pos,zero_mul])
  have c (w : ℂ) : s.f w = s.g 0 := by
    rw [s.nonpositive hk]; simp [eq]
  rw [c] at hz
  exact ⟨eq,fun x => by cases x <;> simp [val,c,hz]⟩
end Sphere

def south (z : ℂ) : Option ℂ := if z = 0 then none else some z⁻¹

theorem peak {h : Option ℂ → ℝ} (a : Continuous (h ∘ some)) (b : Continuous (h ∘ south)) :
    ∃ p, ∀ q, h q ≤ h p := by
  have k := isCompact_closedBall (0:ℂ) 1
  have ne : (Metric.closedBall (0:ℂ) 1).Nonempty :=
    ⟨0,Metric.mem_closedBall_self zero_le_one⟩
  obtain ⟨u,_,hu⟩ := k.exists_isMaxOn ne a.continuousOn
  obtain ⟨v,_,hv⟩ := k.exists_isMaxOn ne b.continuousOn
  have cover (q : Option ℂ) : h q ≤ max (h (some u)) (h (south v)) := by
    cases q with
    | none =>
      exact le_max_of_le_right (by simpa [south] using
        (show h (south 0) ≤ h (south v) from hv (Metric.mem_closedBall_self zero_le_one)))
    | some z =>
      by_cases hz : ‖z‖ ≤ 1
      · exact le_max_of_le_left (hu (by simpa using hz : z ∈ Metric.closedBall (0:ℂ) 1))
      · have big := lt_of_not_ge hz
        have nz := norm_pos_iff.mp (zero_lt_one.trans big)
        have inv : z⁻¹ ∈ Metric.closedBall (0:ℂ) 1 := by
          simpa using (inv_le_one_of_one_le₀ big.le)
        apply le_max_of_le_right
        simpa [south,nz] using (show h (south z⁻¹) ≤ h (south v) from hv inv)
  rcases le_total (h (some u)) (h (south v)) with e|e
  · exact ⟨south v,fun q => by simpa [max_eq_right e] using cover q⟩
  · exact ⟨some u,fun q => by simpa [max_eq_left e] using cover q⟩

/-- At a positive maximum M of the dual squared norm, the coefficient
must be constant. The period coordinate would then vanish identically. -/
theorem noPeak {M : ℝ} (pos : 0 < M) (a w : ℂ → ℂ)
    (hol : ∀ᶠ z in 𝓝 (0:ℂ), DifferentiableAt ℂ a z)
    (touch : ‖a 0‖^2 = M)
    (bound : ∀ᶠ z in 𝓝 (0:ℂ), ‖a z‖^2 ≤ M * (1-‖w z‖^2)^5)
    (active : ¬∀ᶠ z in 𝓝 (0:ℂ), w z = 0) : False := by
  have small (z : ℂ) : (1-‖w z‖^2)^5 ≤ 1 := by
    simpa using (show (1-‖w z‖^2)^5 ≤ (1:ℝ)^5 from
      (show Odd 5 by decide).strictMono_pow.monotone (sub_le_self _ (sq_nonneg _)))
  have mx : IsLocalMax (norm ∘ a) 0 := by
    filter_upwards [bound] with z hz
    show ‖a z‖ ≤ ‖a 0‖
    nlinarith [norm_nonneg (a 0),mul_le_mul_of_nonneg_left (small z) pos.le]
  apply active
  filter_upwards [bound,Complex.eventually_eq_of_isLocalMax_norm hol mx] with z h e
  rw [e,touch] at h
  by_contra nz
  have lt : (1-‖w z‖^2)^5 < 1 := by
    have r : 1-‖w z‖^2 < 1 := sub_lt_self _ (sq_pos_of_pos (norm_pos_iff.mpr nz))
    simpa using (show Odd 5 by decide).strictMono_pow r
  exact h.not_gt (by simpa using mul_lt_mul_of_pos_left lt pos)

/-- Local description of the metric of the fifth power of the dual
upper line in a parallel polarized frame, centered over every point. -/
structure DualMetric (l : ℤ) where
  size : Sphere (-l) → Option ℂ → ℝ
  left : ∀ s, Continuous (size s ∘ some)
  right : ∀ s, Continuous (size s ∘ south)
  definite : ∀ s p, s.val p ≠ 0 → 0 < size s p
  model : ∀ s p, ∃ (j : ℂ → Option ℂ) (a w : ℂ → ℂ),
    j 0 = p ∧ w 0 = 0 ∧ (¬∀ᶠ z in 𝓝 (0:ℂ), w z = 0) ∧
    ∀ᶠ z in 𝓝 (0:ℂ), DifferentiableAt ℂ a z ∧ ‖w z‖ < 1 ∧
      ‖a z‖^2 = size s (j z) * (1-‖w z‖^2)^5

theorem positive {l : ℤ} (m : DualMetric l) : 0 < l := by
  by_contra! bad
  let s : Sphere (-l) := {
    f := fun _ => 1
    g := fun z => z^(-l).toNat
    reg := differentiable_const _
    other := differentiable_id.pow _
    glue := by
      intro z hz
      rw [inv_pow,← zpow_natCast,Int.toNat_of_nonneg (by omega : 0 ≤ -l),
          mul_inv_cancel₀ (zpow_ne_zero _ hz)] }
  obtain ⟨p,h⟩ := peak (m.left s) (m.right s)
  have pos := (m.definite s (some 0) (show (1:ℂ) ≠ 0 from one_ne_zero)).trans_le (h (some 0))
  obtain ⟨j,a,w,j0,w0,act,loc⟩ := m.model s p
  refine noPeak pos a w (loc.mono fun _ e => e.1) ?_ ?_ act
  · simpa [w0,j0] using loc.self_of_nhds.2.2
  · filter_upwards [loc] with z e
    rw [e.2.2]
    exact mul_le_mul_of_nonneg_right (h _) (pow_nonneg (by
      nlinarith [e.2.1,norm_nonneg (w z)]) _)

structure Triangle where
  l : ℤ
  metric : DualMetric l
  -- Fifth power of the differential, with cotangent degree 2 and
  -- lower line degree minus l in this normalization.
  arrow : Sphere (2 - 2*l)
  active : ∃ z, arrow.val z ≠ 0

theorem triangle (p : Triangle) : p.l = 1 ∧ ∀ z, p.arrow.val z ≠ 0 := by
  have pos := positive p.metric
  obtain ⟨e,h⟩ := p.arrow.rigid (by omega) p.active
  exact ⟨by omega,h⟩

#print axioms Sphere.nonpositive
#print axioms Sphere.rigid
#print axioms peak
#print axioms noPeak
#print axioms positive
#print axioms triangle

/-- A fixed edge at an F-curve. The fifth conormal power has degree
one at an attachment and zero deeper in a fixed tail. The corresponding
one-vacuum contribution to E1 is respectively flat or a triangle top. -/
inductive Edge where
  | incident
  | internal (p : Triangle)

def Edge.normal : Edge → ℤ
  | .incident => 1
  | .internal _ => 0

def Edge.grade : Edge → ℤ
  | .incident => 0
  | .internal p => p.l

theorem compensation (e : Edge) : e.normal + e.grade = 1 := by
  cases e with
  | incident => rfl
  | internal p => simp [Edge.normal,Edge.grade,(triangle p).1]

/-- Degree of the fifth determinant power, computed by the conormal
sequence on the moving curve, then by the E1 summands and the top line. -/
def degree {k : ℕ} (p : Triangle) (edges : Fin k → Edge) : ℤ :=
  (2 + ∑ i, (edges i).normal) + (-p.l + ∑ i, (edges i).grade) - (k+1:ℤ)*p.l

theorem balanced {k : ℕ} (p : Triangle) (edges : Fin k → Edge) :
    degree p edges = 0 := by
  have e : (∑ i, (edges i).normal) + (∑ i, (edges i).grade) = (k:ℤ) := by
    rw [← Finset.sum_add_distrib]
    simp [compensation]
  unfold degree
  rw [(triangle p).1]
  linarith

variable {X : Type} (Z : Set X)
/-- Transition data from the fifth determinant power on a coarse test
sphere. No nonvanishing or generic invertibility on this curve assumed. -/
structure Test (k : ℕ) where
  moving : Triangle
  edges : Fin k → Edge
  point : Option ℂ → X
  det : Sphere (degree moving edges)
  zeros : ∀ z, point z ∈ Z ↔ det.val z = 0

variable {Z} {k : ℕ}
def Step (a b : X) (Z : Set X) (k : ℕ) : Prop :=
  ∃ (c : Test Z k) (x y : Option ℂ), c.point x = a ∧ c.point y = b

theorem spread {x y : X} (step : Step x y Z k) (good : x ∉ Z) : y ∉ Z := by
  obtain ⟨c,u,v,rfl,rfl⟩ := step
  have nz : c.det.val u ≠ 0 := mt (c.zeros u).mpr good
  have r := c.det.rigid (balanced c.moving c.edges).le ⟨u,nz⟩
  exact mt (c.zeros v).mp (r.2 v)

theorem chain {x y : X} (path : Relation.ReflTransGen (fun a b => Step a b Z k) x y)
    (good : x ∉ Z) : y ∉ Z := by
  induction path with
  | refl => exact good
  | tail _ step ih => exact spread step ih

open Fibers
/-- A chart at a comb with k+1 internal edges. The two geometric
comparisons are the axis derivative in a moving period coordinate
and the meaning of the vanishing determinant at this point. -/
structure Comb (Z : Set X) (k : ℕ) where
  x : X
  w : ↥(rootsOfUnity 5 ℂ)
  ne : w.val.val ≠ 1
  T : Base (k+1) →ₗ[ℂ] Fiber (k+1)
  equiv : ∀ g v, T (baseAct g v) = rotate g (T v)
  axisVal : ∀ i, ∃ (p : Triangle) (z : Option ℂ) (c : ℂ),
    p.arrow.val z = c * (T (axis i) (single i))^5
  atPoint : x ∈ Z ↔ ¬ (Function.Injective T ∧ LinearMap.range T = E (k+1) 1)

theorem seed (c : Comb Z k) : c.x ∉ Z := by
  apply mt c.atPoint.mp
  apply not_not.mpr
  apply differential c.w c.ne c.T c.equiv
  intro i hi
  obtain ⟨p,z,b,h⟩ := c.axisVal i
  exact (triangle p).2 z (by simp [h,hi])

/-- One comb, chains of moving curves, then two-dimensional slices.
The conclusion is global and works in any positive dimension. -/
theorem global {S : Type} [TopologicalSpace X] (a : Horizon.Strata X S)
    (closed : IsClosed Z) (c : Comb Z k)
    (network : ∀ i, a.dim i ≤ 1 → ∀ x ∈ a.part i,
      Relation.ReflTransGen (fun u v => Step u v Z k) c.x x)
    (affine : ∀ i, 2 ≤ a.dim i → Horizon.Patch (a.part i) Z) :
    ∀ x, x ∉ Z :=
  Horizon.detect a Z closed (fun i lo x hx => chain (network i lo x hx) (seed c))
    (fun i hi => Horizon.planes (affine i hi))

#print axioms compensation
#print axioms balanced
#print axioms spread
#print axioms chain
#print axioms seed
#print axioms global
end GlobalDegree
