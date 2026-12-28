import Obelisk
import Mathlib.Algebra.Field.ZMod
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
open Module
namespace Coupled
abbrev K := ZMod 2
abbrev B (n : Nat) := Fin n → K
#print axioms Obelisk.recovery_iff_constant_on_fibres

theorem allSizes {d k t c : ℕ} (F : Submodule K (B d)) (U : Submodule K (B k))
    (A : Fin t → Fin t → B d →ₗ[K] B k)
    (M : (Fin t → B d) →ₗ[K] (Fin t → B k))
    (hm : ∀ x i, M x i = ∑ j, A i j (x j))
    (hs : ∀ i j x, x ∈ F → A i j x ∈ U)
    (gap : finrank K U + c ≤ finrank K F) :
    finrank K (LinearMap.range M) + t*c ≤ t*d := by
  let E : (Fin t → F) →ₗ[K] (Fin t → B d) :=
    LinearMap.pi fun j => F.subtype.comp (LinearMap.proj j)
  let I : (Fin t → U) →ₗ[K] (Fin t → B k) :=
    LinearMap.pi fun j => U.subtype.comp (LinearMap.proj j)
  have inj : Function.Injective E := fun _ _ eq =>
    funext fun j => Subtype.ext (congrFun eq j)
  let N := M.comp E
  have sub : LinearMap.range N ≤ LinearMap.range I := by
    rintro _ ⟨x,rfl⟩
    have h (i : Fin t) : M (E x) i ∈ U := by
      rw [hm]
      exact U.sum_mem (fun j _ => hs i j _ (x j).property)
    exact ⟨fun i => ⟨_,h i⟩,rfl⟩
  have s := (Submodule.finrank_mono sub).trans (LinearMap.finrank_range_le I)
  have ker : (LinearMap.ker N).map E ≤ LinearMap.ker M := by
    rintro _ ⟨x,hx,rfl⟩
    exact LinearMap.mem_ker.mpr (LinearMap.mem_ker.mp hx)
  have q := Submodule.finrank_mono ker
  rw [← (Submodule.equivMapOfInjective E inj _).finrank_eq] at q
  have r := LinearMap.finrank_range_add_finrank_ker N
  have w := LinearMap.finrank_range_add_finrank_ker M
  have dimF : finrank K (Fin t → F) = t * finrank K F := by simp [finrank_pi_fintype]
  have dimU : finrank K (Fin t → U) = t * finrank K U := by simp [finrank_pi_fintype]
  have dimD : finrank K (Fin t → B d) = t * d := by simp [finrank_pi_fintype,B]
  rw [dimU] at s
  rw [dimF] at r
  rw [dimD] at w
  have p := Nat.mul_le_mul_left t gap
  rw [Nat.mul_add] at p
  omega
#print axioms allSizes
end Coupled

namespace Coupled
open Module
theorem cut (t d h u r : ℕ) (pos : 0 < t) (eq : r + t*h = t*d)
    (bound : r + t*u ≤ t*d) : u ≤ h :=
  Nat.le_of_mul_le_mul_left (by omega : t*u ≤ t*h) pos
theorem tight {X Z : Type} [AddCommGroup X] [Module K X] [FiniteDimensional K X]
    [AddCommGroup Z] [Module K Z] [FiniteDimensional K Z]
    (M : X →ₗ[K] Z) (F : Submodule K X) (U : Submodule K Z)
    (hs : F.map M ≤ U)
    (eq : finrank K F = finrank K U + finrank K (LinearMap.ker M)) :
    U.comap M = F := by
  have inc : F ≤ U.comap M := Submodule.map_le_iff_le_comap.mp hs
  let V := U.comap M
  have small : LinearMap.range (M.comp V.subtype) ≤ U := by
    rintro _ ⟨x,rfl⟩
    exact x.property
  have sub : (LinearMap.ker (M.comp V.subtype)).map V.subtype ≤ LinearMap.ker M := by
    rintro _ ⟨x,hx,rfl⟩
    exact LinearMap.mem_ker.mpr (LinearMap.mem_ker.mp hx)
  have a := Submodule.finrank_mono sub
  rw [← (Submodule.equivMapOfInjective V.subtype V.subtype_injective _).finrank_eq] at a
  have b := Nat.add_le_add (Submodule.finrank_mono small) a
  rw [LinearMap.finrank_range_add_finrank_ker, ← eq] at b
  exact (Submodule.eq_of_le_of_finrank_le inc b).symm

theorem exampleGap : ∃ F : Submodule K (B 4), ∃ U : Submodule K (B 1),
    finrank K U + 4 = finrank K F ∧ ∀ x ∈ F, (0 : B 4 →ₗ[K] B 1) x ∈ U := by
  exact ⟨⊤,⊥,by simp [B],by simp⟩
#print axioms cut
#print axioms tight
#print axioms exampleGap
end Coupled
namespace Coupled

theorem collision (a b c d : Bool)
    (even : (a ^^ b ^^ c ^^ d) = false)
    (distinct : (a && b || a && c || a && d || b && c || b && d || c && d) = true →
      (a && b && c && d) = true) : a = b ∧ b = c ∧ c = d := by
  revert a b c d
  decide +kernel

theorem noEight {n : ℕ} (E : B 7 →ₗ[K] B n) (T : Submodule K (B n))
    (sub : T ≤ LinearMap.range E) (high : 8 ≤ finrank K T) : False := by
  have h := high.trans ((Submodule.finrank_mono sub).trans (LinearMap.finrank_range_le E))
  simp [B] at h

theorem repair {X R Z : Type} (s : X → R) (q : X → Z) (x y : X)
    (eq : s x = s y) (neq : q x ≠ q y) :
    ¬ ∃ f : {r // ∃ u, s u = r} → Z, ∀ u, f ⟨s u,u,rfl⟩ = q u := by
  intro g
  exact neq ((Obelisk.recovery_iff_constant_on_fibres s q).mp g x y eq)
#print axioms collision
#print axioms noEight
#print axioms repair
end Coupled
