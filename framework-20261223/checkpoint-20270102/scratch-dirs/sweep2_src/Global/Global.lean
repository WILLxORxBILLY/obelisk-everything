import Orbit
import Mathlib.LinearAlgebra.Basis.VectorSpace
import Mathlib.Algebra.Field.ZMod
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Fintype.BigOperators
namespace Global
open Orbit Orbit.P
variable {X : Type} [Fintype X]
noncomputable local instance : Fintype P :=
  ⟨{a,b,c}, by intro x; cases x <;> simp⟩
def size (o : X → P) (p : P) := Fintype.card {x // o x = p}
theorem swapped (o : X → P) (u : P) (f : X → X)
    (law : ∀ x, o (f x) = T u (o x)) (inj : Function.Injective f)
    (p : P) : size o p = size o (T u p) := by
  let e : X ≃ X := Equiv.ofBijective f ⟨inj,Finite.surjective_of_injective inj⟩
  apply Fintype.card_congr
  apply Equiv.subtypeEquiv e
  intro x
  change o x = p ↔ o (f x) = T u p
  rw [law]
  have inv (y : P) : T u (T u y) = y := by cases u <;> cases y <;> rfl
  exact ⟨fun h => congrArg _ h, fun h => (inv _).symm.trans ((congrArg (T u) h).trans (inv _))⟩
theorem oddIndex (n : ℕ) (vol : Fintype.card X = 2^n) (o : X → P)
    (U : P → X → X) (law : ∀ u x, o (U u x) = T u (o x)) (u v : P) (ne : u ≠ v) :
    ¬(Function.Injective (U u) ∧ Function.Injective (U v)) := by
  rintro ⟨hu,hv⟩
  have eu := swapped o u (U u) (law u) hu
  have ev := swapped o v (U v) (law v) hv
  have total : Fintype.card X = size o a + size o b + size o c := by
    rw [← Fintype.card_congr (Equiv.sigmaFiberEquiv o),Fintype.card_sigma]
    change (∑ p ∈ ({a,b,c} : Finset P), size o p) = _
    simp [add_assoc]
  have eq : size o a = size o b ∧ size o b = size o c := by
    have i := eu a
    have j := eu b
    have l := ev a
    have m := ev b
    cases u <;> cases v <;> first | contradiction | (simp only [T] at i j l m; omega)
  have dv : 3 ∣ 2^n := ⟨size o c, by omega⟩
  exact (by decide : ¬ (3 ∣ 2)) (Nat.prime_three.dvd_of_dvd_pow dv)
theorem binary [AddCommGroup X] [Module (ZMod 2) X] (o : X → P)
    (U : P → X → X) (law : ∀ u x, o (U u x) = T u (o x)) (u v : P) (ne : u ≠ v) :
    ¬(Function.Injective (U u) ∧ Function.Injective (U v)) := by
  obtain ⟨n,h⟩ := VectorSpace.card_fintype (ZMod 2) X
  rw [ZMod.card] at h
  exact oddIndex n h o U law u v ne
#print axioms swapped
#print axioms oddIndex
#print axioms binary
end Global
