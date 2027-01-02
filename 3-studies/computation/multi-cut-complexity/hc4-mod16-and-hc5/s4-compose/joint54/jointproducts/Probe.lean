import Obelisk
import Mathlib.Algebra.Field.ZMod
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
open Module
namespace Products
abbrev K := ZMod 2
abbrev B (n : Nat) := Fin n → K
variable {n d t : Nat}
-- Y is the common bank, X the lift after subtracting a constant record.
theorem stack (Y : B 28 →ₗ[K] B 32) (X : B n →ₗ[K] B 28)
    (Q : B n →ₗ[K] B t) (kills : ∀ x, Y (X x) = 0)
    (same : ∀ x, X x = 0 → Q x = 0) :
    finrank K (LinearMap.range Q) + finrank K (LinearMap.range Y) ≤ 28 := by
  have le : LinearMap.range X ≤ LinearMap.ker Y := by
    rintro _ ⟨x,rfl⟩
    exact kills x
  have sub : LinearMap.ker X ≤ LinearMap.ker Q := fun x hx => same x hx
  have a := Submodule.finrank_mono le
  have b := Submodule.finrank_mono sub
  have c := LinearMap.finrank_range_add_finrank_ker X
  have e := LinearMap.finrank_range_add_finrank_ker Q
  have f := LinearMap.finrank_range_add_finrank_ker Y
  simp only [B, finrank_pi, Fintype.card_fin] at *
  omega
theorem test (Y : B 28 →ₗ[K] B 32) (X : B n →ₗ[K] B 28)
    (S : B n →ₗ[K] B 32) (h : ∀ x, S x = Y (X x))
    (f : B 32 →ₗ[K] K) (kills : ∀ c, f (Y c) = 0) :
    ∀ x, f (S x) = 0 := by
  intro x
  rw [h,kills]
theorem witness : ∃ X : B 6 →ₗ[K] B 28, ∀ x, (0 : B 28 →ₗ[K] B 32) (X x) = 0 :=
  ⟨0, by simp⟩
#print axioms stack
#print axioms test
#print axioms witness
#print axioms Obelisk.recovery_iff_constant_on_fibres
end Products

namespace Products
variable {s n : Nat}
-- The paired term descends to the bank precisely on the chosen combinations.
theorem descend (Y : B 28 →ₗ[K] B 32) (g : B 28 →ₗ[K] K)
    (kills : ∀ w, Y w = 0 → g w = 0)
    (v u : B 28) (eq : Y v = Y u) : g v = g u := by
  apply sub_eq_zero.mp
  rw [← map_sub]
  apply kills
  rw [map_sub,eq,sub_self]

-- A single separating functional may mix every observation.
theorem separate (Y : B 28 →ₗ[K] B 32) (S : B n →ₗ[K] B 32)
    (X : B n →ₗ[K] B 28) (x : B n) (h : Y (X x) = 0)
    (lift : ∀ y, Y (X y) = S y)
    (g : Fin s → B 28 →ₗ[K] B 28 →ₗ[K] K)
    (r : Fin s → B 28 →ₗ[K] B 32 →ₗ[K] K)
    (transfer : ∀ i k, Y k = 0 → ∀ c, g i k c = r i k (Y c))
    (q : B s) (dirs : Fin s → B n)
    (readout : ∀ i, q i = g i (X x) (X (dirs i)))
    (sep : B s →ₗ[K] K)
    (null : ∀ k, Y k = 0 → sep (fun i => r i k (S (dirs i))) = 0)
    (hit : sep q ≠ 0) : False := by
  have e : q = fun i => r i (X x) (S (dirs i)) := by
    funext i
    rw [readout i,transfer i _ h,lift]
  exact hit (e.symm ▸ null (X x) h : sep q = 0)
theorem inhabited : ∃ (q : B 1) (sep : B 1 →ₗ[K] K), sep q ≠ 0 ∧ sep 0 = 0 :=
  ⟨fun _ => 1, LinearMap.proj 0, one_ne_zero, map_zero _⟩
#print axioms descend
#print axioms separate
#print axioms inhabited
end Products
