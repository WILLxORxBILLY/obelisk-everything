import Mathlib.LinearAlgebra.Matrix.ToLin
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.FiniteDimensional.Basic
import Mathlib.Data.Matrix.Block
import Mathlib.Data.Matrix.Basis
set_option autoImplicit false
namespace Otherness.Carrier
open Module
variable {K V I J : Type} [Field K] [AddCommGroup V] [Module K V]
variable [DecidableEq I] [DecidableEq J]

/-- One diagonal matrix unit in one sector. -/
def unitAt (K : Type) [Field K] (p : I × J) (i : I) : Matrix J J K :=
  if i = p.1 then Matrix.single p.2 p.2 1 else 0

theorem unitAt_ne (p : I × J) : unitAt K p ≠ 0 := by
  intro h
  have ht := congrArg (fun f : I → Matrix J J K => f p.1 p.2 p.2) h
  simp [unitAt] at ht

variable [Fintype J]

theorem unitAt_square (p : I × J) : unitAt K p * unitAt K p = unitAt K p := by
  funext i
  by_cases hi : i = p.1
  · simp [unitAt, hi, Matrix.single_mul_single_same]
  · simp [unitAt, hi]

theorem unitAt_disjoint {p q : I × J} (h : p ≠ q) : unitAt K p * unitAt K q = 0 := by
  funext i
  by_cases hi : i = p.1
  · by_cases hj : i = q.1
    · have hn : p.2 ≠ q.2 := fun he => h (Prod.ext (hi.symm.trans hj) he)
      simp [unitAt, hi, hi.symm.trans hj, Matrix.single_mul_single_of_ne _ _ _ _ hn]

    · simp [unitAt, hj]
  · simp [unitAt, hi]

variable [Fintype I]

/-- A faithful action of a product of full matrix algebras needs at least
one dimension per matrix diagonal entry in every sector. -/
theorem lower [FiniteDimensional K V] (ρ : (I → Matrix J J K) →ₐ[K] Module.End K V)
    (faithful : Function.Injective ρ) :
    Fintype.card I * Fintype.card J ≤ finrank K V := by
  have witness (p : I × J) : ∃ x : V, ρ (unitAt K p) x ≠ 0 := by
    by_contra! h
    apply unitAt_ne (K := K) p
    apply faithful
    rw [map_zero]
    exact LinearMap.ext h
  choose x hx using witness
  let v := fun p => ρ (unitAt K p) (x p)
  have proj (p : I × J) : ρ (unitAt K p) (v p) = v p := by
    unfold v
    rw [← mul_apply_eq_comp, ← map_mul, unitAt_square]
  have kill {p q : I × J} (h : p ≠ q) : ρ (unitAt K p) (v q) = 0 := by
    unfold v
    rw [← mul_apply_eq_comp, ← map_mul, unitAt_disjoint h, map_zero]
    rfl
  have li : LinearIndependent K v := by
    rw [Fintype.linearIndependent_iff]
    intro g hg p
    have hv := congrArg (fun z => ρ (unitAt K p) z) hg
    simp only [map_sum, map_zero, map_smul] at hv
    rw [Finset.sum_eq_single p, proj p] at hv
    · exact (smul_eq_zero.mp hv).resolve_right (hx p)
    · intro q _ h
      rw [kill h.symm, smul_zero]
    · simp
  rw [← Fintype.card_prod, ← finrank_span_eq_card li]
  exact Submodule.finrank_le _

/-- The block diagonal representation attains this bound. -/
theorem attain (K I J : Type) [Field K] [Fintype I] [Fintype J] [DecidableEq I]
    [DecidableEq J] :
    ∃ ρ : (I → Matrix J J K) →ₐ[K] Module.End K (J × I → K), Function.Injective ρ ∧
      finrank K (J × I → K) = Fintype.card I * Fintype.card J := by
  let diag : (I → Matrix J J K) →ₐ[K] Matrix (J × I) (J × I) K :=
    AlgHom.mk' (Matrix.blockDiagonalRingHom J I K) (fun c M => Matrix.blockDiagonal_smul c M)
  refine ⟨Matrix.toLinAlgEquiv'.toAlgHom.comp diag, ?_, ?_⟩
  · intro x y h
    exact Matrix.blockDiagonal_injective (Matrix.toLinAlgEquiv'.injective h)
  · rw [Module.finrank_pi, Fintype.card_prod, Nat.mul_comm]
end Otherness.Carrier

#print axioms Otherness.Carrier.unitAt_ne
#print axioms Otherness.Carrier.unitAt_square
#print axioms Otherness.Carrier.unitAt_disjoint
#print axioms Otherness.Carrier.lower
#print axioms Otherness.Carrier.attain

