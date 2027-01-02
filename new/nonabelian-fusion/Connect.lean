import Analytic
import Support
import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Topology.Homotopy.Contractible
import Mathlib.Topology.Connected.Clopen
import Mathlib.Tactic.Linarith

set_option autoImplicit false
namespace Connect

noncomputable def fiber (V : Type) [NormedAddCommGroup V] [InnerProductSpace ℝ V] :
    Analytic.Fiber ℝ V where
  norm x := ‖x‖
  dot x y := inner ℝ x y
  scale a x := a • x
  nonneg := norm_nonneg
  self x := by rw [real_inner_self_eq_norm_sq, sq]
  cs := real_inner_le_norm
  symm x y := real_inner_comm y x
  linear a x y := real_inner_smul_left x y a
  separate x y h := by
    rw [real_inner_self_eq_norm_sq, real_inner_self_eq_norm_sq] at h
    have e : ‖x-y‖ ^ 2 = 0 := by linarith [norm_sub_sq_real x y, sq_nonneg ‖x-y‖]
    exact sub_eq_zero.mp (norm_eq_zero.mp (sq_eq_zero_iff.mp e))

-- Curvature inputs combined directly with the real Hodge norms.
theorem lastArrow {U V W : Type} [NormedAddCommGroup U] [InnerProductSpace ℝ U]
    [NormedAddCommGroup V] [InnerProductSpace ℝ V]
    [NormedAddCommGroup W] [InnerProductSpace ℝ W]
    (B : U → U → V) (C : U → V → W)
    (i₂ : ∀ u w, B u w = B w u) (i₃ : ∀ u w v, C u (B w v) = C w (B u v))
    (u : U) (b : V) (c : W) (hu : ‖u‖=1) (hb : ‖b‖=1) (hc : ‖c‖=1)
    (g : V → U) (h : W → V)
    (adB : ∀ y x, inner ℝ (g y) x = inner ℝ y (B u x))
    (adC : ∀ y x, inner ℝ (h y) x = inner ℝ y (C u x))
    (μ : ℝ) (pos : 0 < μ)
    (bound : ∀ w y, ‖C w y‖ ≤ μ * ‖w‖ * ‖y‖)
    (attained : C u b = μ • c)
    (J : ℝ) (jet : 0 ≤ J)
    (levi : ‖h c‖^2 + (‖B u u‖^2 - 2) + (‖C u b‖^2 - ‖g b‖^2) + J ≤ 0) :
    ∀ w y, ‖C w y‖ ≤ ‖w‖ * ‖y‖ := by
  have m := Analytic.extremal (fiber U) (fiber V) (fiber W) B C i₂ i₃ u b c hu hb hc g h
    adB adC μ pos bound attained (-‖h c‖^2) (‖C u b‖^2 - ‖g b‖^2) (‖B u u‖^2 - 2) J
    (by simp [fiber])
    (by simp [fiber])
    (by simp [fiber]) jet (by simpa using levi)
  have one : μ ≤ 1 := by nlinarith
  intro w y
  exact (bound w y).trans (mul_le_mul_of_nonneg_right
    (mul_le_of_le_one_left (norm_nonneg w) one) (norm_nonneg y))

variable {G X E : Type} [DecidableEq E] [TopologicalSpace X]
    (c : Support.Atlas G X E)
    (patch : ∀ x, IsOpen {y | c.chart x y}) (self : ∀ x, c.chart x x)
include patch self

-- Reachability is clopen on the fixed subtype. This uses no path choices.
theorem chains (A : G → Prop) [PreconnectedSpace {x // c.Fixed A x}] :
    c.Connected A := by
  intro x y hx hy
  let D := {z : {z // c.Fixed A z} | c.Chain (c.Fixed A) x z.val}
  have ball (u : X) : IsOpen {z : {z // c.Fixed A z} | c.chart u z.val} :=
    (patch u).preimage continuous_subtype_val
  have op : IsOpen D := by
    apply isOpen_iff_forall_mem_open.mpr
    intro u hu
    exact ⟨_,fun v hv => Support.Atlas.Chain.step hu v.property (.inl hv),ball u.val,self u.val⟩
  have cl : IsClosed D := by
    apply isOpen_compl_iff.mp
    apply isOpen_iff_forall_mem_open.mpr
    intro u hu
    exact ⟨_,fun v hv h => hu (Support.Atlas.Chain.step h u.property (.inr hv)),ball u.val,self u.val⟩
  have eq := IsClopen.eq_univ (s := D) ⟨cl,op⟩ ⟨⟨x,hx⟩,Support.Atlas.Chain.start hx⟩
  change (⟨y,hy⟩ : {z // c.Fixed A z}) ∈ D
  rw [eq]
  exact Set.mem_univ _

-- A subgroup and the full set of its supporting unit rotations have
-- exactly the same fixed set, even if the subgroup has smaller rank.
theorem saturation (A : G → Prop) (x : X) (hx : c.Fixed A x)
    [ContractibleSpace {y // c.Fixed A y}]
    [ContractibleSpace {y // c.Fixed (c.Units x A) y}] :
    ∀ y, c.Fixed A y ↔ c.Fixed (c.Units x A) y := by
  have ca := chains c patch self A
  have cu := chains c patch self (c.Units x A)
  have fx : c.Fixed (c.Units x A) x := fun _ hr => hr.1
  intro y
  constructor
  · rintro hy r ⟨hf,e,⟨k,hk,hn⟩,hχ⟩
    refine (c.persist hf (ca x y hx hy) ?_).1
    intro z hz f h
    have fe : f = e := by
      by_contra he
      simp [hχ,Support.unitVector,he] at h
    subst f
    exact c.present _ _ _ (hz k hk) (by rw [← c.intrinsic ca hx hz hk]; exact hn)
  · intro hy h ha
    refine (c.persist (hx h ha) (cu x y fx hy) ?_).1
    intro z hz e he
    obtain ⟨r,hf,hχ⟩ := c.unitAt x e (c.present _ _ _ (hx h ha) he)
    have hr : c.Units x A r := ⟨hf,e,⟨h,ha,he⟩,hχ⟩
    apply c.present _ _ _ (hz r hr)
    rw [← c.intrinsic cu fx hz hr, hχ]
    simp [Support.unitVector]

#print axioms fiber
#print axioms lastArrow
#print axioms chains
#print axioms saturation
end Connect
