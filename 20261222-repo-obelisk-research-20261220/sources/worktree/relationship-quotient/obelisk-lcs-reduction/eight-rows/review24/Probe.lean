import Obelisk
import Obelisk.Readings.BinarySign
namespace ThreeOrder
-- An integer vector is indexed by the two computational bits.
abbrev V := Bool → Bool → Int
def A (v : V) : V := fun i j => if i then -v i j else v i j
def C (v : V) : V := fun i j => v (!i) j
def D (v : V) : V := fun i j => if j then -v i j else v i j
-- Numerator of B, with the common sqrt 2 omitted.
def N (v : V) : V := fun i j =>
  v false (!j) + (if i then -v true (!j) else v true (!j))
theorem collision (v : V) : A (N v) = N (C v) := by
  funext i j
  cases i <;> simp [A,N,C] <;> omega
theorem square (v : V) (i j : Bool) : N (N v) i j = 2 * v i j := by
  cases i <;> simp [N] <;> omega
theorem exchanges (v : V) (i j : Bool) :
    A (C v) i j = -(C (A v) i j) ∧ D (N v) i j = -(N (D v) i j) := by
  cases i <;> cases j <;> simp [A,C,D,N] <;> omega
theorem no_decoder :
    ¬ ∃ f : {y : Unit // ∃ _ : Bool, () = y} → Bool, ∀ b : Bool, f ⟨(),b,rfl⟩ = b := by
  intro h
  exact Bool.false_ne_true ((Obelisk.recovery_iff_constant_on_fibres (fun _ : Bool => ()) id).mp h false true rfl)
open Obelisk.BinarySign
theorem compiled (a b : Word 2) (v : Mask 2) (p : Fin 4) (h : a.mul b = b.mul a) :
    a.act (b.act v p).1 (b.act v p).2 = b.act (a.act v p).1 (a.act v p).2 := by
  rw [← compiled_action, ← compiled_action, h]
#print axioms collision
#print axioms square
#print axioms exchanges
#print axioms no_decoder
#print axioms compiled
#print axioms Obelisk.recovery_iff_constant_on_fibres
end ThreeOrder
