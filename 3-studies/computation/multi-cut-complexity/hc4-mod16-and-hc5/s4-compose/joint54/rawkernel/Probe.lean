import Obelisk
import Mathlib.Algebra.Field.ZMod
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
namespace RawKernel
open Module
abbrev K := ZMod 2
abbrev B (n : Nat) := Fin n → K
#print axioms Obelisk.recovery_iff_constant_on_fibres

-- Coefficient records must determine every projected target first reading.
theorem transfer {n m r : Nat} (Y : B n →ₗ[K] B m)
    (X : B r →ₗ[K] B n) (f : B m →ₗ[K] K) (hf : ∀ y, f (Y y) = 0) :
    ∀ x, f ((Y.comp X) x) = 0 := fun x => hf (X x)

-- Restrict to an arbitrary selected subspace of coefficient tests.
theorem pressure {n d r : Nat} (P : B n →ₗ[K] B d) (J : B n →ₗ[K] B r)
    (h : ∀ x, P x = 0 → J x = 0) :
    n ≤ d + finrank K ↥(LinearMap.ker P ⊓ LinearMap.ker J) := by
  have e : LinearMap.ker P ⊓ LinearMap.ker J = LinearMap.ker P :=
    inf_eq_left.mpr (fun x hx => LinearMap.mem_ker.mpr (h x (LinearMap.mem_ker.mp hx)))
  rw [e]
  have eq := LinearMap.finrank_range_add_finrank_ker P
  have sub := Submodule.finrank_le (LinearMap.range P)
  simp only [B, finrank_pi, Fintype.card_fin] at eq sub
  exact (show ∀ a b c e : Nat, a + b = c → a ≤ e → c ≤ e + b from by intros; omega) _ _ _ _ eq sub

theorem requireTwoDimensions (P : B 9 →ₗ[K] B 7) (J : B 9 →ₗ[K] B 33)
    (h : ∀ x, P x = 0 → J x = 0) :
    2 ≤ finrank K ↥(LinearMap.ker P ⊓ LinearMap.ker J) := by
  have a := pressure P J h
  omega

-- The upper sheet has label x. The same x enters every column and every test.
theorem sheets (l u m x : K) :
    l * (m + x) + u * x = l * m + (l + u) * x := by
  rw [mul_add,add_mul,add_assoc]

theorem obstruction {α : Type} (f : α → K) (L : List α)
    (h : ∀ a ∈ L, f a = 0) (e : (L.map f).sum = 1) : False := by
  have t : (L.map f).sum = 0 := by
    clear e
    induction L with
    | nil => rfl
    | cons a l ih =>
      simp only [List.map_cons,List.sum_cons,h a (by simp),zero_add]
      exact ih (fun y hy => h y (by simp [hy]))
  exact zero_ne_one (t.symm.trans e)

-- Nonzero, actually realizable coefficient and target channels.
def head1 : B 2 →ₗ[K] B 1 := LinearMap.pi fun _ => LinearMap.proj 0
theorem inhabited : (∃ x, head1 x ≠ 0) ∧ (∀ x, head1 x = 0 → head1 x = 0) := by
  refine ⟨⟨fun _ => 1, fun h => ?_⟩,fun _ h => h⟩
  exact one_ne_zero (congrFun h 0 : (1 : K) = 0)

#print axioms transfer
#print axioms pressure
#print axioms requireTwoDimensions
#print axioms sheets
#print axioms obstruction
#print axioms inhabited
end RawKernel
