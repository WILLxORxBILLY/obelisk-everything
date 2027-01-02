import Mathlib.Analysis.Complex.AbsMax
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

set_option autoImplicit false
open Set Filter Metric Topology
noncomputable section
namespace Horizon

theorem persistent (f : ℝ × ℂ → ℂ) (zero : f (0,0) = 0)
    (localData : ∀ᶠ p in 𝓝 ((0:ℝ),(0:ℂ)), ContinuousAt f p ∧
      DifferentiableAt ℂ (fun z => f (p.1,z)) p.2 ∧
      (0 ≤ p.1 → f p = 0 → p.1 = 0 ∧ p.2 = 0)) : False := by
  obtain ⟨r,hr,all⟩ := nhds_basis_closedBall.mem_iff.mp localData
  have inside (t : ℝ) (z : ℂ) (ht : ‖t‖ ≤ r) (hz : ‖z‖ ≤ r) :=
    @all (t,z) (by simpa [mem_closedBall,Prod.dist_eq] using And.intro ht hz)
  have h0 : ‖(0:ℝ)‖ ≤ r := by simpa using hr.le
  have lower : ∀ᶠ t in 𝓝 (0:ℝ), ∀ z ∈ sphere (0:ℂ) r, ‖f (t,0)‖ < ‖f (t,z)‖ := by
    apply (isCompact_sphere _ _).eventually_forall_of_forall_eventually
    intro z hz
    have nr : ‖z‖ = r := by simpa using hz
    have data := inside 0 z h0 nr.le
    have nz : f (0,z) ≠ 0 := by
      intro h
      have e : z = 0 := (data.2.2 le_rfl h).2
      simp [e] at nr; exact hr.ne nr
    have hcenter : ContinuousAt (fun w : ℝ × ℂ => f (w.1,0)) (0,z) :=
      (localData.self_of_nhds.1).comp (f := fun w : ℝ × ℂ => (w.1,(0:ℂ))) (x := (0,z)) (continuous_fst.prodMk continuous_const).continuousAt
    exact hcenter.norm.eventually_lt data.1.norm (by simp [zero,nz])
  obtain ⟨t,ht,hb,hd⟩ := ((show ∀ᶠ t in 𝓝[>] (0:ℝ), 0 < t from self_mem_nhdsWithin).and
    ((lower.and (ball_mem_nhds (0:ℝ) hr)).filter_mono nhdsWithin_le_nhds)).exists
  have ht' : ‖t‖ ≤ r := by simpa using hd.le
  let g : ℂ → ℂ := fun z => f (t,z)
  have reg (z : ℂ) (hz : z ∈ closure (ball 0 r)) : DifferentiableAt ℂ g z ∧ g z ≠ 0 := by
    have sz := closure_ball_subset_closedBall hz
    have d := inside t z ht' (by simpa using sz)
    exact ⟨d.2.1,fun h => ht.ne' (d.2.2 ht.le h).1⟩
  have inv : DifferentiableOn ℂ g⁻¹ (closure (ball 0 r)) :=
    fun z hz => ((reg z hz).1.inv (reg z hz).2).differentiableWithinAt
  obtain ⟨z,hz,h⟩ := Complex.exists_mem_frontier_isMaxOn_norm isBounded_ball
    ⟨0,mem_ball_self hr⟩ inv.diffContOnCl
  rw [frontier_ball _ hr.ne'] at hz
  have n := subset_closure (mem_ball_self (x := (0:ℂ)) hr)
  have hi : ‖(g 0)⁻¹‖ ≤ ‖(g z)⁻¹‖ := h n
  rw [norm_inv,norm_inv] at hi
  exact (inv_strictAnti₀ (norm_pos_iff.mpr (reg 0 n).2) (hb z hz)).not_ge hi

/-- Work on a two-coordinate slice. The translated disks raise the
height strictly away from the contact point, in every complex direction. -/
def height (w : ℂ × ℂ) := w.1.re + ‖w.2‖^2

def shift (w : ℂ × ℂ) (t : ℝ) (z : ℂ) : ℂ × ℂ :=
  (w.1 + (t:ℂ) - 2 * (starRingEnd ℂ w.2) * z, w.2 + z)

theorem gains (w : ℂ × ℂ) (t : ℝ) (z : ℂ) :
    height (shift w t z) = height w + t + ‖z‖^2 := by
  simp [height,shift,Complex.sq_norm,Complex.normSq_apply]
  ring

def Slice {X : Type*} (K : Set X) (q : X → ℂ × ℂ) (x : X) : Prop :=
  ∃ f : ℂ × ℂ → ℂ, f (q x) = 0 ∧ ∀ᶠ w in 𝓝 (q x), DifferentiableAt ℂ f w ∧
    (f w = 0 → ∃ y ∈ K, q y = w)

theorem escape {X : Type*} [TopologicalSpace X] {K : Set X} (hc : IsCompact K)
    (q : X → ℂ × ℂ) (cont : ContinuousOn q K) (slice : ∀ x ∈ K, Slice K q x) :
    ¬ K.Nonempty := by
  intro ne
  have ct : Continuous height := (Complex.continuous_re.comp continuous_fst).add
    (continuous_snd.norm.pow 2)
  obtain ⟨x,hx,peak⟩ := hc.exists_isMaxOn ne (ct.comp_continuousOn cont)
  obtain ⟨f,hf,good⟩ := slice x hx
  let move : ℝ × ℂ → ℂ × ℂ := fun p => shift (q x) p.1 p.2
  have root : move (0,0) = q x := by simp [move,shift]
  have cm : Continuous move := by unfold move shift; fun_prop
  apply persistent (f ∘ move) (by rw [Function.comp_apply,root,hf])
  have lim : Tendsto move (𝓝 (0,0)) (𝓝 (q x)) := root ▸ cm.continuousAt (x := (0,0))
  filter_upwards [lim.eventually good] with p hp
  have line : DifferentiableAt ℂ (fun z => move (p.1,z)) p.2 := by
    dsimp only [move,shift]
    fun_prop
  refine ⟨hp.1.continuousAt.comp cm.continuousAt,hp.1.comp p.2 line,?_⟩
  intro ht he
  obtain ⟨y,hy,ey⟩ := hp.2 he
  have h : height (q y) ≤ height (q x) := peak hy
  rw [ey,show move p = shift (q x) p.1 p.2 from rfl,gains] at h
  exact ⟨by nlinarith [sq_nonneg ‖p.2‖], norm_eq_zero.mp
    (by nlinarith [norm_nonneg p.2])⟩

structure Strata (X S : Type*) [TopologicalSpace X] where
  dim : S → ℕ
  part : S → Set X
  cover : ∀ x, ∃ i, x ∈ part i
  proper : ∀ i, IsCompact (closure (part i))
  drop : ∀ i, ∀ x ∈ closure (part i), x ∉ part i → ∃ j, dim j < dim i ∧ x ∈ part j

variable {X S : Type*} [TopologicalSpace X] (a : Strata X S)

theorem detect (Z : Set X) (closed : IsClosed Z)
    (curves : ∀ i, a.dim i ≤ 1 → ∀ x ∈ a.part i, x ∉ Z)
    (planes : ∀ i, 2 ≤ a.dim i → ∃ q : X → ℂ × ℂ, ContinuousOn q (a.part i) ∧
      ∀ x ∈ a.part i ∩ Z, Slice (a.part i ∩ Z) q x) : ∀ x, x ∉ Z := by
  have empty (m : ℕ) : ∀ i, a.dim i = m → ¬ (a.part i ∩ Z).Nonempty := by
    induction m using Nat.strong_induction_on with
    | ind m ih =>
      intro i dim
      by_cases low : a.dim i ≤ 1
      · rintro ⟨x,hx,hz⟩
        exact curves i low x hx hz
      have eq : a.part i ∩ Z = closure (a.part i) ∩ Z := by
        refine Set.Subset.antisymm (fun _ hx => ⟨subset_closure hx.1,hx.2⟩) ?_
        intro x hx
        refine ⟨?_,hx.2⟩
        by_contra bad
        obtain ⟨j,lt,p⟩ := a.drop i x hx.1 bad
        exact ih (a.dim j) (by omega) j rfl ⟨x,p,hx.2⟩
      have hc : IsCompact (a.part i ∩ Z) := eq.symm ▸ (a.proper i).inter_right closed
      obtain ⟨q,c,s⟩ := planes i (by omega)
      exact escape hc q (c.mono inter_subset_left) s
  intro x hx
  obtain ⟨i,hi⟩ := a.cover x
  exact empty _ i rfl ⟨x,hi,hx⟩

#print axioms persistent
#print axioms gains
#print axioms escape
#print axioms detect
end Horizon

namespace Horizon
variable {X : Type} [TopologicalSpace X]

structure Patch (P Z : Set X) where
  m : ℕ
  coord : X → (ℂ × ℂ) × (Fin m → ℂ)
  cont : ContinuousOn coord P
  openImage : IsOpen (coord '' P)
  equation : ∀ x ∈ P, ∃ f : ((ℂ × ℂ) × (Fin m → ℂ)) → ℂ,
    ∀ᶠ u in 𝓝 (coord x), DifferentiableAt ℂ f u ∧
      ∀ y ∈ P, coord y = u → (y ∈ Z ↔ f u = 0)

theorem planes {P Z : Set X} (p : Patch P Z) :
    ∃ q : X → ℂ × ℂ, ContinuousOn q P ∧ ∀ x ∈ P ∩ Z, Slice (P ∩ Z) q x := by
  refine ⟨fun x => (p.coord x).1, p.cont.fst, ?_⟩
  intro x hx
  obtain ⟨f,h⟩ := p.equation x hx.1
  let j := fun w : ℂ × ℂ => (w,(p.coord x).2)
  have dj : Differentiable ℂ j := differentiable_id.prodMk (differentiable_const _)
  refine ⟨f ∘ j, (h.self_of_nhds.2 x hx.1 rfl).mp hx.2, ?_⟩
  have lim : Tendsto j (𝓝 (p.coord x).1) (𝓝 (p.coord x)) := dj.continuous.continuousAt
  filter_upwards [lim.eventually h,lim.eventually
    (p.openImage.eventually_mem (mem_image_of_mem _ hx.1))] with w hw hy
  obtain ⟨y,py,ey⟩ := hy
  exact ⟨hw.1.comp w (dj w),fun eq => ⟨y,⟨py,(hw.2 y py ey).mpr eq⟩,congrArg Prod.fst ey⟩⟩

#print axioms planes
end Horizon
