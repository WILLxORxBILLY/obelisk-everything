import Obelisk
import Mathlib.Algebra.Field.ZMod
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas

namespace Repair2709
open Module
abbrev K := ZMod 2
abbrev B (n : Nat) := Fin n → K

-- The seven coordinates are p and each of its six affine multiples.
theorem fullBank (P : B 11 →ₗ[K] B 7) :
    4 ≤ finrank K (LinearMap.ker P) := by
  have eq := LinearMap.finrank_range_add_finrank_ker P
  have h := Submodule.finrank_le (LinearMap.range P)
  simp only [B, finrank_pi, Fintype.card_fin] at h eq
  exact (show ∀ a b : Nat, a + b = 11 → a ≤ 7 → 4 ≤ b from by intros; omega) _ _ eq h

theorem transported (P : B 11 →ₗ[K] B 7) (J : B 11 →ₗ[K] B 64)
    (hJ : Function.Injective J) :
    4 ≤ finrank K ((LinearMap.ker P).map J) := by
  rw [← (Submodule.equivMapOfInjective J hJ (LinearMap.ker P)).finrank_eq]
  exact fullBank P

theorem cap {d : Nat} (L : B 32 →ₗ[K] B d) (R : B d →ₗ[K] B 32) :
    finrank K (LinearMap.range (R.comp L)) ≤ d := by
  have h := LinearMap.finrank_range_le R
  simp only [B, finrank_pi, Fintype.card_fin] at h
  exact le_trans (Submodule.finrank_mono (LinearMap.range_comp_le_range _ _)) h

theorem simultaneous (P : B 11 →ₗ[K] B 7) (J : B 11 →ₗ[K] B 64)
    (hJ : Function.Injective J) (test : B 64 → B 33)
    (Q : B 64 → B 32 →ₗ[K] B 32)
    (vanish : ∀ x, P x = 0 → test (J x) = 0)
    (fac : ∀ x, P x = 0 → ∃ (L : B 32 →ₗ[K] B 28) (R : B 28 →ₗ[K] B 32),
      Q (J x) = R.comp L) :
    ∃ D : Submodule K (B 64), 4 ≤ finrank K D ∧
      ∀ f ∈ D, test f = 0 ∧ finrank K (LinearMap.range (Q f)) ≤ 28 := by
  refine ⟨_,transported P J hJ,?_⟩
  rintro _ ⟨x,hx,rfl⟩
  have e := LinearMap.mem_ker.mp hx
  obtain ⟨L,R,h⟩ := fac x e
  exact ⟨vanish x e, by rw [h]; exact cap L R⟩

theorem concrete : ∃ P : B 11 →ₗ[K] B 7, 4 ≤ finrank K (LinearMap.ker P) :=
  ⟨0,fullBank 0⟩

-- Only for delta mass on the quotient.
theorem delta (p₀ p₁ toggle₀ a₀ : Bool) (outside : (p₀ ^^ p₁) = false) :
   ((p₀ && a₀) ^^ (p₁ && !a₀)) =
    ((p₀ && toggle₀) ^^ (p₁ && !toggle₀)) := by
  revert outside
  cases p₀ <;> cases p₁ <;> cases toggle₀ <;> cases a₀ <;> decide
#print axioms Obelisk.BinarySign.crossing_eq_and
#print axioms fullBank
#print axioms transported
#print axioms cap
#print axioms simultaneous
#print axioms concrete
#print axioms delta
end Repair2709
