import Mathlib.LinearAlgebra.Eigenspace.Basic

/- Linear fixed-node descent on a flat chart. The inputs are a two-channel
   ribbon relation and the projective intertwining law on overlaps.
   The chart construction and the CVHS are external geometric data. -/
set_option autoImplicit false
namespace RootChart
open Module
variable {K V W I : Type*} [Field K]
  [AddCommGroup V] [Module K V] [AddCommGroup W] [Module K W]

def cut (g : End K V) (a b : K) : End K V :=
  (a-b)⁻¹ • (g - b • LinearMap.id)

theorem cut_apply (g : End K V) (a b : K) (v : V) :
    cut g a b v = (a-b)⁻¹ • (g v - b • v) := rfl

theorem cut_fixes {g : End K V} {a b : K} (h : a ≠ b) {v : V}
    (hv : g v = a • v) : cut g a b v = v := by
  rw [cut_apply, hv, ← sub_smul, inv_smul_smul₀ (sub_ne_zero.mpr h)]

theorem cut_kills {g : End K V} {a b : K} {v : V}
    (hv : g v = b • v) : cut g a b v = 0 := by
  rw [cut_apply, hv, sub_self, smul_zero]

theorem spectral {g : End K V} {a b : K} (h : a ≠ b)
    (rel : ∀ x, g (g x - b • x) = a • (g x - b • x)) :
    (∀ x, cut g a b (cut g a b x) = cut g a b x) ∧
    LinearMap.range (cut g a b) = End.eigenspace g a := by
  have eig (x : V) : g (cut g a b x) = a • cut g a b x := by
    rw [cut_apply, map_smul, rel, smul_comm]
  refine ⟨fun x => cut_fixes h (eig x), ?_⟩
  ext v
  rw [End.mem_eigenspace_iff]
  constructor
  · rintro ⟨x,rfl⟩
    exact eig x
  · intro hv
    exact ⟨v, cut_fixes h hv⟩

-- A unit on the normal chart, or a change of marking lift, may
-- rescale the representative and both eigenvalues simultaneously.
theorem cut_natural (T : V →ₗ[K] W) (g : End K V) (f : End K W)
    (a b c : K) (hc : c ≠ 0) (inter : ∀ v, f (T v) = c • T (g v)) (v : V) :
    cut f (c*a) (c*b) (T v) = T (cut g a b v) := by
  rw [cut_apply, cut_apply, inter, ← mul_sub, mul_smul, ← smul_sub,
    mul_inv_rev, mul_smul, inv_smul_smul₀ hc, map_smul, map_sub, map_smul]

def joint (g : I → End K V) (a : I → K) : Submodule K V :=
  ⨅ i, End.eigenspace (g i) (a i)

theorem mem_joint (g : I → End K V) (a : I → K) (x : V) :
    x ∈ joint g a ↔ ∀ i, g i x = a i • x := by
  simp only [joint, Submodule.mem_iInf, End.mem_eigenspace_iff]

theorem joint_descent (T : V ≃ₗ[K] W) (g : I → End K V) (f : I → End K W)
    (a c : I → K) (hc : ∀ i, c i ≠ 0)
    (inter : ∀ i x, f i (T x) = c i • T (g i x)) (x : V) :
    T x ∈ joint f (fun i => c i * a i) ↔ x ∈ joint g a := by
  rw [mem_joint, mem_joint]
  apply forall_congr'
  intro i
  rw [inter, mul_smul, ← map_smul T (a i)]
  constructor
  · intro h
    have e := congrArg (fun w : W => (c i)⁻¹ • w) h
    rw [inv_smul_smul₀ (hc i), inv_smul_smul₀ (hc i)] at e
    exact T.injective e
  · intro h
    rw [h]

-- Instantiate P with any graded projection or a covariant operator
-- intertwining the fixed rotations.
theorem joint_stable (P : V →ₗ[K] W) (g : I → End K V) (f : I → End K W)
    (a : I → K) (inter : ∀ i x, f i (P x) = P (g i x))
    {x : V} (hx : x ∈ joint g a) : P x ∈ joint f a := by
  rw [mem_joint] at hx ⊢
  intro i
  rw [inter, hx, map_smul]

-- On Hom between pieces of a *single* fixed character, residual
-- scalar inertia acts trivially. No global splitting of the gerbe.
theorem hom_inertia (T : V →ₗ[K] W) (c : K) (hc : c ≠ 0) (v : V) :
    c • T (c⁻¹ • v) = T v := by
  rw [map_smul, smul_inv_smul₀ hc]

#print axioms spectral
#print axioms cut_natural
#print axioms joint_descent
#print axioms joint_stable
#print axioms hom_inertia
end RootChart
