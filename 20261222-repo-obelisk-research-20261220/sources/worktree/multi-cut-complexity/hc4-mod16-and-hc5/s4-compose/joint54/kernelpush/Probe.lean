import Obelisk
import Mathlib.Algebra.Field.ZMod
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
namespace Push
open Module
abbrev K := ZMod 2
abbrev B (n : Nat) := Fin n → K
#print axioms Obelisk.recovery_iff_constant_on_fibres
theorem budget {a b : Nat} (Y F : B a →ₗ[K] B b)
    (V : Submodule K (B b)) (h : V ≤ LinearMap.range Y ⊔ (LinearMap.ker Y).map F) :
    finrank K V ≤ a := by
  have eq := LinearMap.finrank_range_add_finrank_ker Y
  have hsum := Submodule.finrank_sup_add_finrank_inf_eq
    (LinearMap.range Y) ((LinearMap.ker Y).map F)
  have e : finrank K (B a) = a := by simp [B]
  exact le_trans (Submodule.finrank_mono h)
    ((Nat.le_add_right _ _).trans (hsum.le.trans ((Nat.add_le_add_left
      (Submodule.finrank_map_le F (LinearMap.ker Y)) _).trans (eq.trans e).le)))

-- U is the whole observed column span, augmented by the six raw affine columns.
theorem cutoff (Y F : B 28 →ₗ[K] B 32) (P : B 32 →ₗ[K] B 26)
    (U : Submodule K (B 32))
    (h : U ≤ LinearMap.range Y ⊔ (LinearMap.ker Y).map F)
    (contains : LinearMap.ker P ≤ U) : finrank K (U.map P) ≤ 22 := by
  have cap := budget Y F U h
  let T := P.comp U.subtype
  have ra : LinearMap.range T = U.map P := by
    rw [LinearMap.range_comp, Submodule.range_subtype]
  have kb : LinearMap.ker P ≤ (LinearMap.ker T).map U.subtype := by
    intro x hx
    exact ⟨⟨x,contains hx⟩,LinearMap.mem_ker.mpr (LinearMap.mem_ker.mp hx),rfl⟩
  have l := le_trans (Submodule.finrank_mono kb) (Submodule.finrank_map_le U.subtype (LinearMap.ker T))
  have t := LinearMap.finrank_range_add_finrank_ker T
  rw [ra] at t
  have z := LinearMap.finrank_range_add_finrank_ker P
  have w := Submodule.finrank_le (LinearMap.range P)
  simp only [B,finrank_pi,Fintype.card_fin] at z w
  have m : 6 ≤ finrank K (LinearMap.ker P) :=
    (show ∀ a b : Nat, a + b = 32 → a ≤ 26 → 6 ≤ b from by intros; omega) _ _ z w
  exact (show ∀ a b c : Nat, a + b = c → c ≤ 28 → 6 ≤ b → a ≤ 22 from by intros; omega)
    _ _ _ t cap (m.trans l)

theorem columns (Y F : B 28 →ₗ[K] B 32) (x e r : B 28) (q : B 32)
    (h : Y x = Y e) (hq : q = Y r + F (x - e)) :
    q ∈ LinearMap.range Y ⊔ (LinearMap.ker Y).map F := by
  exact Submodule.mem_sup.mpr ⟨Y r,⟨r,rfl⟩,F (x-e),
    ⟨x-e,LinearMap.mem_ker.mpr (by rw [map_sub,h,sub_self]),rfl⟩,hq.symm⟩

theorem witness : ∃ Y : B 28 →ₗ[K] B 32, ∃ x, Y x ≠ 0 ∧
    finrank K (LinearMap.range Y ⊔ (LinearMap.ker Y).map Y : Submodule K (B 32)) ≤ 28 := by
  let Y : B 28 →ₗ[K] B 32 := LinearMap.pi fun _ => LinearMap.proj 0
  refine ⟨Y, fun _ => 1,fun h => ?_, budget Y Y _ le_rfl⟩
  exact one_ne_zero (congrFun h 0 : (1 : K) = 0)
#print axioms budget
#print axioms cutoff
#print axioms columns
#print axioms witness
end Push
namespace Push
open Module
theorem eight (P : B 8 →ₗ[K] B 7) : 1 ≤ finrank K (LinearMap.ker P) := by
  have z := LinearMap.finrank_range_add_finrank_ker P
  have w := Submodule.finrank_le (LinearMap.range P)
  simp only [B,finrank_pi,Fintype.card_fin] at z w
  exact (show ∀ a b : Nat, a + b = 8 → a ≤ 7 → 1 ≤ b from by intros; omega) _ _ z w
#print axioms eight
end Push
