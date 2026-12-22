import Obelisk
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Group.Defs
import Mathlib.Data.Fintype.Card
open Obelisk Finset
namespace Force17
#print axioms Obelisk.recovery_iff_constant_on_fibres
def diff (a b : Bool) : ℕ := if a = b then 0 else 1
def bit (a : Bool) : ℕ := if a then 1 else 0
theorem localLaw (q a b c : Bool) :
    diff (q ^^ BinarySign.crossing a b) (q ^^ BinarySign.crossing a c) =
    bit a * diff b c := by
  simp only [BinarySign.crossing_eq_and]
  cases q <;> cases a <;> cases b <;> cases c <;> decide
#print axioms localLaw

variable {X Y : Type} [Fintype X] [Fintype Y] [AddCommGroup Y]
def count (B : Y → Bool) (t : Y) := ∑ y, diff (B y) (B (y+t))
def circuit (A Q : X → Bool) (B : Y → Bool) (g : X → Y) (x : X) (y : Y) :=
  Q x ^^ BinarySign.crossing (A x) (B (y+g x))

theorem factor (A Q : X → Bool) (B : Y → Bool) (g : X → Y) (t : Y) :
    (∑ x, count (circuit A Q B g x) t) = (∑ x, bit (A x)) * count B t := by
  rw [sum_mul]
  apply sum_congr rfl
  intro x _
  unfold count circuit
  simp only [localLaw, add_right_comm _ t (g x)]
  rw [← mul_sum]
  congr 1
  exact Fintype.sum_equiv (⟨fun y => y + g x, fun y => y - g x, fun y => add_sub_cancel_right y (g x), fun y => sub_add_cancel y (g x)⟩ : Y ≃ Y)
    (fun y => diff (B (y + g x)) (B (y + g x + t))) (fun y => diff (B y) (B (y+t)))
    (fun _ => rfl)
#print axioms factor

theorem signed (c a b : Bool) : diff (a ^^ c) b =
    if c then 1 - diff a b else diff a b := by
  cases c <;> cases a <;> cases b <;> decide
#print axioms signed
theorem obstruction {A R : Type} (record : A → R) (f : A → Bool)
    (x y : A) (eq : record x = record y) (ne : f x ≠ f y) :
    ¬ ∃ d : {r // ∃ z, record z = r} → Bool, ∀ z, d ⟨record z,z,rfl⟩ = f z :=
  fun hd => ne ((recovery_iff_constant_on_fibres record f).mp hd x y eq)
#print axioms obstruction
end Force17

namespace Force17
theorem pivot (z f₀ f₁ g : Bool)
    (ok : f₀ = f₁ → g = f₀) :
    (if z then f₁ else f₀) =
      (z ^^ BinarySign.crossing (!(f₀ ^^ f₁)) (z ^^ g)) ∨
      (f₀ = true ∧ f₁ = false) := by
  rw [BinarySign.crossing_eq_and]
  cases z <;> cases f₀ <;> cases f₁ <;> cases g <;> simp_all
#print axioms pivot
theorem forcedG (f₀ f₁ g : Bool)
    (ok : ∀ z : Bool, (if z then f₁ else f₀) =
      (z ^^ BinarySign.crossing (!(f₀ ^^ f₁)) (z ^^ g))) :
    f₀ = f₁ → g = f₀ := by
  specialize ok false
  rw [BinarySign.crossing_eq_and] at ok
  cases f₀ <;> cases f₁ <;> cases g <;> simp_all
#print axioms forcedG
theorem late (k : ℕ) (deg : 28 ≤ k+1) (budget : k ≤ 29) :
    k = 27 ∨ k = 28 ∨ k = 29 := by omega
#print axioms late
end Force17
