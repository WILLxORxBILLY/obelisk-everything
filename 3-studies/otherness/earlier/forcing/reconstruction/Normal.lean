import Mathlib.Analysis.InnerProductSpace.Symmetric
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.Tactic.Module
import Mathlib.Tactic.Linarith

/-!
# Real anticommuting involutions in arbitrary dimension

Use the positive eigenspace of U as the multiplicity space. The product
carries its ordinary linear structure. The orthogonality formula below
uses the sum inner product explicitly, avoiding any product norm convention.
All endomorphisms in the commutant statement are algebraic linear maps.
-/
namespace Reconstruction
noncomputable section

structure Pair (E : Type*) [NormedAddCommGroup E] [InnerProductSpace ℝ E] where
  U : Module.End ℝ E
  V : Module.End ℝ E
  uu : ∀ x, U (U x) = x
  vv : ∀ x, V (V x) = x
  anti : ∀ x, U (V x) = -V (U x)

namespace Pair
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] (P : Pair E)

def K : Submodule ℝ E := LinearMap.ker (P.U - LinearMap.id)

theorem fixed (p : P.K) : P.U p = p :=
  sub_eq_zero.mp (show P.U p - (p : E) = 0 from p.property)

def plus (x : E) : P.K :=
  ⟨(1 / 2 : ℝ) • (x + P.U x), by
    change P.U _ - _ = 0
    rw [map_smul,map_add,P.uu,add_comm,LinearMap.id_apply,sub_self]⟩

theorem first (p q : P.K) : P.plus (p + P.V q) = p := by
  apply Subtype.ext
  change (1 / 2 : ℝ) • ((p : E) + P.V q + P.U (p + P.V q)) = p
  rw [map_add,P.anti,P.fixed,P.fixed]
  module

theorem decompose (x : E) : (P.plus x : E) + P.V (P.plus (P.V x)) = x := by
  change (1 / 2 : ℝ) • (x + P.U x) + P.V ((1 / 2 : ℝ) • (P.V x + P.U (P.V x))) = x
  rw [P.anti,map_smul,map_add,map_neg,P.vv,P.vv]
  module

/-- Coordinates of x are the positive parts of x and Vx. -/
def normal : (P.K × P.K) ≃ₗ[ℝ] E where
  toFun z := z.1 + P.V z.2
  invFun x := (P.plus x, P.plus (P.V x))
  map_add' := by
    rintro ⟨p,q⟩ ⟨r,s⟩
    change ((p : E) + r) + P.V ((q : E) + s) = (p + P.V q) + (r + P.V s)
    rw [map_add,add_add_add_comm]
  map_smul' := by
    rintro a ⟨p,q⟩
    change a • (p : E) + P.V (a • (q : E)) = a • ((p : E) + P.V q)
    rw [map_smul,smul_add]
  left_inv := by
    rintro ⟨p,q⟩
    change (P.plus (p + P.V q), P.plus (P.V (p + P.V q))) = (p,q)
    rw [P.first,map_add,P.vv,add_comm (P.V p),P.first]
  right_inv := P.decompose

theorem normal_apply (p q : P.K) : P.normal (p,q) = p + P.V q := rfl

theorem dimension [FiniteDimensional ℝ E] :
    Module.finrank ℝ E = 2 * Module.finrank ℝ P.K := by
  rw [← P.normal.finrank_eq,Module.finrank_prod,two_mul]

theorem multiplicity_pos [FiniteDimensional ℝ E] [Nontrivial E] :
    0 < Module.finrank ℝ P.K := by
  have h : 0 < Module.finrank ℝ E := Module.finrank_pos
  rw [P.dimension] at h
  omega

theorem sign (p q : P.K) : P.U (P.normal (p,q)) = P.normal (p,-q) := by
  rw [P.normal_apply,map_add,P.anti,P.fixed,P.fixed,P.normal_apply]
  change _ = (p : E) + P.V (-(q : E))
  rw [map_neg]

theorem swap (p q : P.K) : P.V (P.normal (p,q)) = P.normal (q,p) := by
  rw [P.normal_apply,P.normal_apply,map_add,P.vv,add_comm]

theorem orthogonal (hu : P.U.IsSymmetric) (p q : P.K) :
    inner ℝ (p : E) (P.V q) = 0 := by
  have h := hu (p : E) (P.V q)
  rw [P.anti,P.fixed,P.fixed,inner_neg_right] at h
  linarith

theorem normal_inner (hu : P.U.IsSymmetric) (hv : P.V.IsSymmetric)
    (p q r s : P.K) :
    inner ℝ (P.normal (p,q)) (P.normal (r,s)) =
      inner ℝ (p : E) (r : E) + inner ℝ (q : E) (s : E) := by
  rw [P.normal_apply,P.normal_apply,inner_add_left,inner_add_right,inner_add_right,
    P.orthogonal hu,hv (q : E) (r : E),P.orthogonal hu,hv (q : E) (P.V s),P.vv,
    add_zero,zero_add]

/-- Extend any operator on the multiplicity space by using it on both factors. -/
def extend (B : Module.End ℝ P.K) : Module.End ℝ E :=
  P.normal.toLinearMap.comp ((B.prodMap B).comp P.normal.symm.toLinearMap)

theorem extend_apply (B : Module.End ℝ P.K) (p q : P.K) :
    P.extend B (P.normal (p,q)) = P.normal (B p,B q) := by
  change P.normal ((B.prodMap B) (P.normal.symm (P.normal (p,q)))) = _
  rw [P.normal.symm_apply_apply]
  rfl

theorem extend_injective : Function.Injective P.extend := by
  intro B C e
  apply LinearMap.ext
  intro p
  have h := congrArg (fun A : Module.End ℝ E => A (P.normal (p,p))) e
  change P.extend B (P.normal (p,p)) = P.extend C (P.normal (p,p)) at h
  rw [P.extend_apply,P.extend_apply] at h
  exact congrArg Prod.fst (P.normal.injective h)

theorem extend_commutes (B : Module.End ℝ P.K) :
    Commute (P.extend B) P.U ∧ Commute (P.extend B) P.V := by
  constructor
  · apply LinearMap.ext
    intro x
    obtain ⟨⟨p,q⟩,rfl⟩ := P.normal.surjective x
    change P.extend B (P.U _) = P.U (P.extend B _)
    rw [P.sign,P.extend_apply,P.extend_apply,P.sign,map_neg]
  · apply LinearMap.ext
    intro x
    obtain ⟨⟨p,q⟩,rfl⟩ := P.normal.surjective x
    change P.extend B (P.V _) = P.V (P.extend B _)
    rw [P.swap,P.extend_apply,P.extend_apply,P.swap]

/-- Full commutant. The same unconstrained B appears in each diagonal block. -/
theorem commutant (A : Module.End ℝ E) :
    (Commute A P.U ∧ Commute A P.V) ↔ ∃! B : Module.End ℝ P.K, A = P.extend B := by
  constructor
  · rintro ⟨hu,hv⟩
    have u (x : E) : A (P.U x) = P.U (A x) :=
      congrArg (fun W : Module.End ℝ E => W x) hu.eq
    have v (x : E) : A (P.V x) = P.V (A x) :=
      congrArg (fun W : Module.End ℝ E => W x) hv.eq
    let B : Module.End ℝ P.K := (A.comp P.K.subtype).codRestrict P.K (by
      intro p
      change P.U (A p) - A p = 0
      rw [← u,P.fixed,sub_self])
    have h : A = P.extend B := by
      apply LinearMap.ext
      intro x
      obtain ⟨⟨p,q⟩,rfl⟩ := P.normal.surjective x
      rw [P.extend_apply,P.normal_apply,map_add,v]
      rfl
    exact ⟨B,h,fun _ e => P.extend_injective (e.symm.trans h)⟩
  · rintro ⟨B,rfl,_⟩
    exact P.extend_commutes B

end Pair
end
end Reconstruction

#print axioms Reconstruction.Pair.normal
#print axioms Reconstruction.Pair.dimension
#print axioms Reconstruction.Pair.multiplicity_pos
#print axioms Reconstruction.Pair.sign
#print axioms Reconstruction.Pair.swap
#print axioms Reconstruction.Pair.normal_inner
#print axioms Reconstruction.Pair.commutant
