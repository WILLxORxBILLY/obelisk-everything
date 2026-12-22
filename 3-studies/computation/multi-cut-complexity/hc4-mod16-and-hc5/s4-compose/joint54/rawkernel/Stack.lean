import Obelisk
import Mathlib.Algebra.Field.ZMod
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
namespace Shared
open Module
abbrev K := ZMod 2
abbrev B (n : Nat) := Fin n → K
-- Include the constant as the 33rd raw direction. The same lift X is used
-- for every word, including any linear combination of the chosen tests.
theorem five {R : Type} [AddCommGroup R] [Module K R] [FiniteDimensional K R]
    (X : B 33 →ₗ[K] B 28) (Y : B 28 →ₗ[K] B 32)
    (Q : B 33 →ₗ[K] R)
    (h : ∀ x, X x = 0 → Q x = 0) :
    5 + finrank K ((LinearMap.ker (Y.comp X)).map Q) ≤
      finrank K (LinearMap.ker (Y.comp X)) := by
  let D := LinearMap.ker (Y.comp X)
  have sub : LinearMap.ker X ≤ D ⊓ LinearMap.ker Q := by
    intro x hx
    have e := LinearMap.mem_ker.mp hx
    exact ⟨LinearMap.mem_ker.mpr (by rw [LinearMap.comp_apply,e,map_zero]),
      LinearMap.mem_ker.mpr (h x e)⟩
  have eq := LinearMap.finrank_range_add_finrank_ker X
  have cap := Submodule.finrank_le (LinearMap.range X)
  simp only [B,finrank_pi,Fintype.card_fin] at eq cap
  have le : 5 ≤ finrank K (LinearMap.ker X) :=
    (show ∀ a b : Nat, a + b = 33 → a ≤ 28 → 5 ≤ b from by intros; omega) _ _ eq cap
  have m := le_trans le (Submodule.finrank_mono sub)
  rw [add_comm]
  let T := Q.comp D.subtype
  have a : LinearMap.range T = D.map Q := by
    rw [LinearMap.range_comp, Submodule.range_subtype]
  have b : D ⊓ LinearMap.ker Q ≤ (LinearMap.ker T).map D.subtype := by
    intro x hx
    exact ⟨⟨x,hx.1⟩,LinearMap.mem_ker.mpr (LinearMap.mem_ker.mp hx.2),rfl⟩
  have v := le_trans (le_trans m (Submodule.finrank_mono b))
    (Submodule.finrank_map_le D.subtype (LinearMap.ker T))
  have e := LinearMap.finrank_range_add_finrank_ker T
  rw [a] at e
  exact (Nat.add_le_add_left v _).trans_eq e

theorem zeroTest : 5 + finrank K ((LinearMap.ker
    ((0 : B 28 →ₗ[K] B 32).comp (0 : B 33 →ₗ[K] B 28))).map (0 : B 33 →ₗ[K] B 2))
    ≤ finrank K (LinearMap.ker ((0 : B 28 →ₗ[K] B 32).comp (0 : B 33 →ₗ[K] B 28))) :=
  five 0 0 0 (by intro x _; rfl)
#print axioms five
#print axioms zeroTest
end Shared
