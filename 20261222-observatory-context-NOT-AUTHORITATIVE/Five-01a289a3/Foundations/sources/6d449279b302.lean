import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Obelisk
import Obelisk.Readings.BinarySign

namespace FiveWalk
open Finset

/-- Sidon form stated at every nonzero translate a XOR b.
    The sum is the nonconstant Fourier coefficient of a squared sign,
    scaled by the square of the number of inputs. -/
theorem single_frequency {n : Nat} (S : Finset (BitVec n)) (c : BitVec n → Int)
    (outside : ∀ x, x ∉ S → c x = 0)
    (uniquePair : ∀ a ∈ S, ∀ b ∈ S, a ≠ b → ∀ x ∈ S,
      x ^^^ (a ^^^ b) ∈ S → x = a ∨ x = b)
    (square : ∀ d : BitVec n, d ≠ 0 → ∑ x ∈ S, c x * c (x ^^^ d) = 0)
    (a b : BitVec n) (ha : c a ≠ 0) (hb : c b ≠ 0) : a = b := by
  by_contra ne
  have ma : a ∈ S := Classical.byContradiction (fun h => ha (outside _ h))
  have mb : b ∈ S := Classical.byContradiction (fun h => hb (outside _ h))
  have ab : a ^^^ (a ^^^ b) = b := by simp [← BitVec.xor_assoc]
  have ba : b ^^^ (a ^^^ b) = a := by rw [BitVec.xor_comm a b]; simp [← BitVec.xor_assoc]
  have nz : a ^^^ b ≠ 0 := by
    intro h
    rw [h] at ab
    apply ne
    simpa using ab
  have sub : ({a,b} : Finset (BitVec n)) ⊆ S := by
    intro x hx
    simp only [Finset.mem_insert, Finset.mem_singleton] at hx
    rcases hx with rfl | rfl
    · exact ma
    · exact mb
  have eq := Finset.sum_subset (f := fun x => c x * c (x ^^^ (a ^^^ b))) sub (by
    intro x mx hx
    have off : x ^^^ (a ^^^ b) ∉ S := by
      intro h
      apply hx
      simpa using uniquePair a ma b mb ne x mx h
    rw [outside _ off, Int.mul_zero])
  rw [square _ nz, Finset.sum_pair ne, ab, ba, mul_comm (c b)] at eq
  have z : c a * c b = 0 := by omega
  exact (Int.mul_eq_zero.mp z).elim ha hb

theorem parity_collision :
    ¬ ∃ f : {y : Unit // ∃ _ : Bool, () = y} → Bool, ∀ b : Bool, f ⟨(),b,rfl⟩ = b := by
  intro h
  exact Bool.false_ne_true ((Obelisk.recovery_iff_constant_on_fibres (fun _ : Bool => ()) id).mp h false true rfl)

open Obelisk.BinarySign
theorem compose (a b : Word 30) (x : Mask 30) (p : Fin 4) :
    (a.mul b).act x p = a.act (b.act x p).1 (b.act x p).2 :=
  compiled_action a b x p
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms single_frequency
#print axioms parity_collision
#print axioms compose
end FiveWalk
