import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.LinearAlgebra.Eigenspace.Basic
import Mathlib.Topology.Connected.Clopen
import Mathlib.Tactic.Module

/- Theorem O, §1. Linear algebra on a flat chart or its simply connected
   continuation. The group, generation by root rotations, flat transports
   and existence of the Hodge decomposition are geometric inputs.
   No hypothesis identifies the grading under gluing. -/
set_option autoImplicit false
namespace Hodge

open Module
variable {G V I J : Type*} [Group G] [AddCommGroup V] [Module ℂ V]

section Lifts
variable (ρ σ : G →* (V ≃ₗ[ℂ] V))

-- Equality of projective lifts only needs to be tested on generators.
def DiffersBy (g : G) (z : ℂ) := ∀ v : V, σ g v = z • ρ g v

theorem product {g k : G} {z w : ℂ} (hg : DiffersBy ρ σ g z) (hk : DiffersBy ρ σ k w) :
    DiffersBy ρ σ (g*k) (z*w) := by
  intro v
  rw [map_mul, map_mul, mul_apply_eq_comp, mul_apply_eq_comp,
    hg, hk, map_smul, mul_smul]

theorem inverse {g : G} {z : ℂ} (hg : DiffersBy ρ σ g z) (hz : z ≠ 0) :
    DiffersBy ρ σ g⁻¹ z⁻¹ := by
  intro v
  apply (σ g).injective
  rw [← mul_apply_eq_comp, ← map_mul, mul_inv_cancel, map_one, hg,
    map_smul, ← mul_apply_eq_comp, ← map_mul, mul_inv_cancel, map_one,
    smul_inv_smul₀ hz]

variable [Nontrivial V]

theorem scalar_unique {g : G} {z w : ℂ}
    (hz : DiffersBy ρ σ g z) (hw : DiffersBy ρ σ g w) : z = w := by
  obtain ⟨v,hv⟩ := exists_ne (0 : V)
  exact (smul_left_inj ((map_ne_zero_iff (ρ g) (ρ g).injective).mpr hv)).mp
    ((hz v).symm.trans (hw v))

theorem scalar_fifth {g : G} {z : ℂ} (hg : DiffersBy ρ σ g z) (order : g^5 = 1) :
    z^5 = 1 := by
  have powers (n : ℕ) : DiffersBy ρ σ (g^n) (z^n) := by
    induction n with
    | zero => intro v; simp
    | succ n ih => rw [pow_succ, pow_succ]; exact product ρ σ ih hg
  have h := powers 5
  rw [order] at h
  exact scalar_unique ρ σ h (by intro v; simp)

theorem unitary_twist (S : Set G) (gen : Subgroup.closure S = ⊤)
    (order : ∀ g ∈ S, g^5 = 1)
    (agree : ∀ g ∈ S, ∃ z, DiffersBy ρ σ g z) :
    ∃ χ : G →* ℂ, ∀ g, χ g ^ 5 = 1 ∧ ‖χ g‖ = 1 ∧ DiffersBy ρ σ g (χ g) := by
  have all (g : G) : ∃ z, z^5 = 1 ∧ DiffersBy ρ σ g z := by
    have mem : g ∈ Subgroup.closure S := by rw [gen]; trivial
    induction mem using Subgroup.closure_induction with
    | mem x hx =>
      obtain ⟨z, hz⟩ := agree x hx
      exact ⟨z, scalar_fifth ρ σ hz (order x hx), hz⟩
    | one => exact ⟨1, one_pow _, by intro v; simp⟩
    | mul _ _ _ _ ih ik =>
      obtain ⟨z, hz, h⟩ := ih
      obtain ⟨w, hw, k⟩ := ik
      exact ⟨z*w, by rw [mul_pow, hz, hw, one_mul], product ρ σ h k⟩
    | inv _ _ ih =>
      obtain ⟨z, hz, h⟩ := ih
      exact ⟨z⁻¹, by rw [inv_pow, hz, inv_one], inverse ρ σ h (by rintro rfl; simp at hz)⟩
  choose c hc he using all
  let χ : G →* ℂ := {
    toFun := c
    map_one' := scalar_unique ρ σ (he 1) (by intro v; simp)
    map_mul' := fun g k => scalar_unique ρ σ (he _) (product ρ σ (he g) (he k)) }
  refine ⟨χ, fun g => ⟨hc g, ?_, he g⟩⟩
  change ‖c g‖ = 1
  apply (pow_left_inj₀ (norm_nonneg _) zero_le_one (show 5 ≠ 0 by decide)).mp
  rw [← norm_pow, hc, norm_one, one_pow]

end Lifts

-- Only simultaneous homogeneity of the form is needed to transfer it.
theorem transfer (ρ σ : G →* (V ≃ₗ[ℂ] V)) (χ : G →* ℂ)
    (lift : ∀ g, ‖χ g‖ = 1 ∧ DiffersBy ρ σ g (χ g))
    (H : V → V → ℂ) (scale : ∀ z : ℂ, ∀ x y, H (z • x) (z • y) = ↑(‖z‖^2) * H x y)
    (flat : ∀ g x y, H (ρ g x) (ρ g y) = H x y)
    (X : Type*) (A : G → X → X) (P : X → J → End ℂ V)
    (transport : ∀ g x j v, P (A g x) j (ρ g v) = ρ g (P x j v)) :
    (∀ g x y, H (σ g x) (σ g y) = H x y) ∧
    (∀ g x j v, P (A g x) j (σ g v) = σ g (P x j v)) := by
  constructor
  · intro g x y
    rw [(lift g).2, (lift g).2, scale, (lift g).1, one_pow, Complex.ofReal_one,
      one_mul, flat]
  · intro g x j v
    rw [(lift g).2, (lift g).2, map_smul, transport]

#print axioms unitary_twist
#print axioms transfer

-- A finite splitting into Hodge types on a fiber, specified by its projections.
structure Splitting (J V : Type*) [Fintype J] [AddCommGroup V] [Module ℂ V] where
  proj : J → End ℂ V
  total : ∀ v, ∑ j, proj j v = v
  disjoint : ∀ i j, i ≠ j → ∀ v, proj i (proj j v) = 0

namespace Splitting
variable [Fintype J] (P : Splitting J V)

theorem idem (j : J) (v : V) : P.proj j (P.proj j v) = P.proj j v := by
  calc
    _ = ∑ i, P.proj i (P.proj j v) := by
      symm
      apply Finset.sum_eq_single j
      · exact fun i _ hij => P.disjoint i j hij _
      · intro h; exact False.elim (h (Finset.mem_univ _))
    _ = _ := P.total _

-- The grading restricts even when the fixed-node eigenspace is not a line.
def joint (g : I → End ℂ V) (a : I → ℂ) : Submodule ℂ V :=
  ⨅ i, End.eigenspace (g i) (a i)

theorem criterion (g : I → End ℂ V) (a : I → ℂ) (v : V) :
    v ∈ joint g a ↔ ∀ i, g i v = a i • v := by
  simp only [joint, Submodule.mem_iInf, End.mem_eigenspace_iff]

variable (g : I → End ℂ V) (a : I → ℂ)
  (invariant : ∀ i j v, g i (P.proj j v) = P.proj j (g i v))

include invariant in
theorem stable (j : J) (v : V) (hv : v ∈ joint g a) : P.proj j v ∈ joint g a := by
  rw [criterion] at hv ⊢
  intro i
  rw [invariant, hv, map_smul]

def onJoint (hinv : ∀ i j v, g i (P.proj j v) = P.proj j (g i v)) :
    Splitting J (joint g a) where
  proj j := (P.proj j).restrict (P.stable g a hinv j)
  total v := by
    apply Subtype.ext
    rw [Submodule.coe_sum]
    exact P.total _
  disjoint i j hij v := by apply Subtype.ext; exact P.disjoint i j hij _

include invariant in
theorem restrict_apply (j : J) (v : joint g a) :
    ((P.onJoint g a invariant).proj j v : V) = P.proj j v := rfl

-- Multiplicity one forces one type on the entire channel.
include invariant in
theorem one_type {x : V} (hx : x ∈ joint g a) (ne : x ≠ 0)
    (line : ∀ y ∈ joint g a, ∃ z : ℂ, y = z • x) :
    ∃! j, ∀ y ∈ joint g a, P.proj j y = y := by
  have some_j : ∃ j, P.proj j x ≠ 0 := by
    by_contra! h
    apply ne
    exact (P.total x).symm.trans (Finset.sum_eq_zero (fun i _ => h i))
  obtain ⟨j,hj⟩ := some_j
  obtain ⟨z,hz⟩ := line _ (P.stable g a invariant j x hx)
  have nz : z ≠ 0 := by rintro rfl; simp [hz] at hj
  have fixed : P.proj j x = x := by
    have e := P.idem j x
    rw [hz, map_smul] at e
    exact (smul_right_injective _ nz) e
  refine ⟨j, ?_, ?_⟩
  · intro y hy
    obtain ⟨c, rfl⟩ := line y hy
    rw [map_smul, fixed]
  · intro k hk
    by_contra h
    have e := P.disjoint k j h x
    rw [fixed, hk _ hx] at e
    exact ne e

end Splitting

-- Orthogonality uses the original, possibly indefinite, polarization.
theorem orthogonal (H : V → V → ℂ)
    (scale : ∀ a b : ℂ, ∀ x y, H (a • x) (b • y) = star a * b * H x y)
    (g : I → End ℂ V) (flat : ∀ i x y, H (g i x) (g i y) = H x y)
    (a b : I → ℂ) (ha : ∀ i, ‖a i‖ = 1) (hne : a ≠ b)
    (x y : V) (hx : x ∈ Splitting.joint g a) (hy : y ∈ Splitting.joint g b) :
    H x y = 0 := by
  rw [Splitting.criterion] at hx hy
  by_contra n
  apply hne
  funext i
  have h := flat i x y
  rw [hx, hy, scale] at h
  have u : star (a i) * a i = 1 := by
    change (starRingEnd ℂ) (a i) * a i = 1
    rw [Complex.conj_mul', ha, Complex.ofReal_one, one_pow]
  have e : star (a i) * b i = 1 := mul_right_cancel₀ n (h.trans (one_mul _).symm)
  exact mul_left_cancel₀ (left_ne_zero_of_mul (u.symm ▸ one_ne_zero)) (u.trans e.symm)

#print axioms Splitting.idem
#print axioms Splitting.restrict_apply
#print axioms Splitting.one_type
#print axioms orthogonal

-- On a connected flat chart, the type of a fixed rank-one channel is constant.
theorem constant_type {X : Type*} [TopologicalSpace X] [PreconnectedSpace X]
    [TopologicalSpace V] [T2Space V] [Fintype J]
    (base : X) (P : X → Splitting J V)
    (continuous : ∀ j v, Continuous fun t => (P t).proj j v)
    (g : I → End ℂ V) (a : I → ℂ)
    (invariant : ∀ t i j v, g i ((P t).proj j v) = (P t).proj j (g i v))
    {x : V} (hx : x ∈ Splitting.joint g a) (ne : x ≠ 0)
    (line : ∀ y ∈ Splitting.joint g a, ∃ z : ℂ, y = z • x) :
    ∃! j, ∀ t y, y ∈ Splitting.joint g a → (P t).proj j y = y := by
  have one (t : X) := (P t).one_type g a (invariant t) hx ne line
  obtain ⟨j, hj, unique⟩ := one base
  let s := {t : X | (P t).proj j x = x}
  have compl : sᶜ = {t : X | (P t).proj j x = 0} := by
    ext t
    change (¬ (P t).proj j x = x) ↔ (P t).proj j x = 0
    obtain ⟨k,hk,_⟩ := one t
    constructor
    · intro hn
      have diff : j ≠ k := by rintro rfl; exact hn (hk _ hx)
      have e := (P t).disjoint j k diff x
      rw [hk x hx] at e
      exact e
    · intro hz he
      exact ne (he.symm.trans hz)
  have cl : IsClopen s := by
    refine ⟨isClosed_eq (continuous j x) continuous_const, isClosed_compl_iff.mp ?_⟩
    rw [compl]
    exact isClosed_eq (continuous j x) continuous_const
  have all : s = Set.univ := cl.eq_univ ⟨base, hj x hx⟩
  refine ⟨j, ?_, fun k h => unique k (h base)⟩
  intro t y hy
  have fixed : (P t).proj j x = x := show t ∈ s from all.symm ▸ Set.mem_univ t
  obtain ⟨c,rfl⟩ := line y hy
  rw [map_smul, fixed]

-- Alternate skein-model comparison. P and Q project onto neighboring
-- vacuum channels. The cup contraction gives t = (quantum dimension)⁻².
section Braiding
variable (P Q : End ℂ V)
def crossing (z : ℂ) (x : V) := x + (z - 1) • P x

theorem braid_coefficient (t z : ℂ) (pp : ∀ x, P (P x) = P x)
    (qq : ∀ x, Q (Q x) = Q x)
    (pqp : ∀ x, P (Q (P x)) = t • P x) (qpq : ∀ x, Q (P (Q x)) = t • Q x)
    (diff : P ≠ Q) (two : z^2 ≠ 1)
    (braid : ∀ x, crossing P z (crossing Q z (crossing P z x)) =
      crossing Q z (crossing P z (crossing Q z x))) :
    z + (z - 1)^2 * t = 0 := by
  have unit : z - 1 ≠ 0 := by
    intro h
    exact two (by rw [sub_eq_zero.mp h, one_pow])
  have some_x : ∃ x, P x ≠ Q x := by
    by_contra! h
    exact diff (LinearMap.ext h)
  obtain ⟨x,hx⟩ := some_x
  have zero : ((z - 1) * (z + (z - 1)^2 * t)) • (P x - Q x) = 0 := by
    have e := sub_eq_zero.mpr (braid x)
    rw [← e]
    simp only [crossing, map_add, map_smul, pp, qq, pqp, qpq]
    module
  exact (mul_eq_zero.mp ((smul_eq_zero.mp zero).resolve_right
    (sub_ne_zero.mpr hx))).resolve_left unit

-- Balancing fixes the square of the ratio. The braid equation fixes its sign.
theorem ratio_unique (t z w : ℂ) (generic : 1 - 2*t ≠ 0)
    (sq : z^2 = w^2) (hz : z + (z - 1)^2 * t = 0)
    (hw : w + (w - 1)^2 * t = 0) : z = w := by
  have e : (1 - 2*t) * (z - w) = 0 := by
    calc
      _ = (z + (z - 1)^2 * t) - (w + (w - 1)^2 * t) - (z^2 - w^2)*t := by ring
      _ = 0 := by rw [hz, hw, sq, sub_self, sub_self, zero_mul, sub_self]
  exact sub_eq_zero.mp ((mul_eq_zero.mp e).resolve_left generic)

end Braiding
#print axioms constant_type
#print axioms braid_coefficient
#print axioms ratio_unique

-- In a P-diagonal frame, the (1,1) entry of PQP = tP fixes Q₁₁.
-- The first row of Q² = Q suffices to determine the remaining entries
-- up to the scale of the vacuum basis vector.
def FirstRow (t b c d : ℂ) : Prop :=
  t*t + b*c = t ∧ t*b + b*d = b

theorem projector_entries {t b c d : ℂ} (ht : t ≠ 0) (h1 : t ≠ 1)
    (h : FirstRow t b c d) : b*c = t*(1-t) ∧ b ≠ 0 ∧ c ≠ 0 ∧ d = 1-t := by
  have e : b*c = t*(1-t) := by
    calc
      _ = (t*t + b*c) - t*t := by ring
      _ = t*(1-t) := by rw [h.1]; ring
  have nz : b*c ≠ 0 := by rw [e]; exact mul_ne_zero ht (sub_ne_zero.mpr h1.symm)
  have hb := left_ne_zero_of_mul nz
  refine ⟨e, hb, right_ne_zero_of_mul nz, mul_left_cancel₀ hb ?_⟩
  calc
    _ = (t*b + b*d) - t*b := by ring
    _ = b*(1-t) := by rw [h.2]; ring

theorem diagonal_change {t b c d b' c' d' : ℂ} (ht : t ≠ 0) (h1 : t ≠ 1)
    (h : FirstRow t b c d) (h' : FirstRow t b' c' d') :
    ∃ k : ℂ, k ≠ 0 ∧ ∀ x y : ℂ,
      k * (t*x + b*y) = t*(k*x) + b'*y ∧ c*x + d*y = c'*(k*x) + d'*y := by
  obtain ⟨e, hb, _, hd⟩ := projector_entries ht h1 h
  obtain ⟨e', hb', _, hd'⟩ := projector_entries ht h1 h'
  let k := b'/b
  have kb : k*b = b' := div_mul_cancel₀ _ hb
  have kc : c'*k = c := by
    apply mul_right_cancel₀ hb
    rw [mul_assoc, kb, mul_comm c', mul_comm c, e', e]
  refine ⟨k, div_ne_zero hb' hb, fun x y => ?_⟩
  rw [mul_add, ← mul_assoc k b, kb, ← mul_assoc c' k, kc, hd, hd', mul_left_comm k t]
  exact ⟨rfl,rfl⟩

#print axioms projector_entries
#print axioms diagonal_change
end Hodge
