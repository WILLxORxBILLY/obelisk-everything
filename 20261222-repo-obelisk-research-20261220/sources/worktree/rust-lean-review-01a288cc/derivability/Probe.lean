import Obelisk
import Mathlib.Data.Fintype.Card
namespace Exact
open Obelisk.BinarySign
set_option maxRecDepth 4000
set_option maxHeartbeats 16000000
-- Row j contains old code and output word indices on I, iI, Z.
def tab : Array (Nat × Nat × Nat × Nat) := #[
  (0,0,1,4),
  (2,0,1,4),
  (2,0,1,6),
  (0,0,1,6),
  (1,0,1,8),
  (3,0,1,8),
  (3,0,1,10),
  (1,0,1,10),
  (0,1,2,5),
  (2,1,2,5),
  (2,1,2,7),
  (0,1,2,7),
  (1,1,2,9),
  (3,1,2,9),
  (3,1,2,11),
  (1,1,2,11),
  (0,2,3,4),
  (2,2,3,4),
  (2,2,3,6),
  (0,2,3,6),
  (1,2,3,8),
  (3,2,3,8),
  (3,2,3,10),
  (1,2,3,10),
  (0,3,0,5),
  (2,3,0,5),
  (2,3,0,7),
  (0,3,0,7),
  (1,3,0,9),
  (3,3,0,9),
  (3,3,0,11),
  (1,3,0,11),
  (10,4,5,0),
  (14,4,5,0),
  (14,4,5,2),
  (10,4,5,2),
  (11,4,5,12),
  (15,4,5,12),
  (15,4,5,14),
  (11,4,5,14),
  (10,5,6,1),
  (14,5,6,1),
  (14,5,6,3),
  (10,5,6,3),
  (11,5,6,13),
  (15,5,6,13),
  (15,5,6,15),
  (11,5,6,15),
  (10,6,7,0),
  (14,6,7,0),
  (14,6,7,2),
  (10,6,7,2),
  (11,6,7,12),
  (15,6,7,12),
  (15,6,7,14),
  (11,6,7,14),
  (10,7,4,1),
  (14,7,4,1),
  (14,7,4,3),
  (10,7,4,3),
  (11,7,4,13),
  (15,7,4,13),
  (15,7,4,15),
  (11,7,4,15),
  (8,8,9,0),
  (12,8,9,0),
  (12,8,9,2),
  (8,8,9,2),
  (9,8,9,12),
  (13,8,9,12),
  (13,8,9,14),
  (9,8,9,14),
  (8,9,10,1),
  (12,9,10,1),
  (12,9,10,3),
  (8,9,10,3),
  (9,9,10,13),
  (13,9,10,13),
  (13,9,10,15),
  (9,9,10,15),
  (8,10,11,0),
  (12,10,11,0),
  (12,10,11,2),
  (8,10,11,2),
  (9,10,11,12),
  (13,10,11,12),
  (13,10,11,14),
  (9,10,11,14),
  (8,11,8,1),
  (12,11,8,1),
  (12,11,8,3),
  (8,11,8,3),
  (9,11,8,13),
  (13,11,8,13),
  (13,11,8,15),
  (9,11,8,15),
  (4,12,13,4),
  (6,12,13,4),
  (6,12,13,6),
  (4,12,13,6),
  (5,12,13,8),
  (7,12,13,8),
  (7,12,13,10),
  (5,12,13,10),
  (4,13,14,5),
  (6,13,14,5),
  (6,13,14,7),
  (4,13,14,7),
  (5,13,14,9),
  (7,13,14,9),
  (7,13,14,11),
  (5,13,14,11),
  (4,14,15,4),
  (6,14,15,4),
  (6,14,15,6),
  (4,14,15,6),
  (5,14,15,8),
  (7,14,15,8),
  (7,14,15,10),
  (5,14,15,10),
  (4,15,12,5),
  (6,15,12,5),
  (6,15,12,7),
  (4,15,12,7),
  (5,15,12,9),
  (7,15,12,9),
  (7,15,12,11),
  (5,15,12,11)]
def inverse : Array Nat := #[0,24,8,16,3,27,11,19,4,28,12,20,7,31,15,23,1,25,9,17,2,26,10,18,5,29,13,21,6,30,14,22,96,120,104,112,99,123,107,115,100,124,108,116,103,127,111,119,97,121,105,113,98,122,106,114,101,125,109,117,102,126,110,118,64,88,72,80,67,91,75,83,68,92,76,84,71,95,79,87,32,56,40,48,35,59,43,51,36,60,44,52,39,63,47,55,65,89,73,81,66,90,74,82,69,93,77,85,70,94,78,86,33,57,41,49,34,58,42,50,37,61,45,53,38,62,46,54]
def old (j : Fin 128) := (tab[j.val]!).1
def sign (i : Nat) := (i / 2) % 2
def obs (j : Fin 128) :=
  let v := (tab[j.val]!).2
  sign v.1 + 2 * sign v.2.1 + 4 * sign v.2.2
def key (j : Fin 128) := 8 * old j + obs j
def zeroRows : Array Nat := #[0,24,8,16,3,27,11,19]
def slot (j : Fin 8) : Fin 128 := Fin.ofNat 128 (zeroRows[j.val]!)
def idRow : Fin 128 := 0
def minusRow : Fin 128 := 19
theorem collision : old idRow = old minusRow ∧
    sign (tab[idRow.val]!).2.1 ≠ sign (tab[minusRow.val]!).2.1 := by decide +kernel

theorem sign_unrecoverable :
    ¬ ∃ dec : {y // ∃ j, old j = y} → Nat,
      ∀ j, dec ⟨old j,j,rfl⟩ = sign (tab[j.val]!).2.1 := by
  rw [Obelisk.recovery_iff_constant_on_fibres old (fun j => sign (tab[j.val]!).2.1)]
  exact fun h => collision.2 (h idRow minusRow collision.1)

theorem decode : ∀ j : Fin 128, inverse[key j]! = j.val := by decide +kernel
theorem three : ∀ j : Fin 128, obs j < 8 := by decide +kernel
theorem fibre : ∀ j : Fin 8, old (slot j) = 0 ∧ obs (slot j) = j.val := by decide +kernel

theorem lower_bound {R : Type} [Fintype R] (aux : Fin 128 → R)
    (enough : ∀ x y, old x = old y → aux x = aux y → obs x = obs y) :
    8 ≤ Fintype.card R := by
  have inj : Function.Injective (fun j : Fin 8 => aux (slot j)) := by
    intro j k eq
    apply Fin.ext
    rw [← (fibre j).2,← (fibre k).2]
    exact enough _ _ ((fibre j).1.trans (fibre k).1.symm) eq
  simpa using Fintype.card_le_of_injective _ inj

-- Interpret the two outputs on the identity word using the registered word algebra.
def scalar (p : Fin 4) : Word 1 := ⟨fun _ => false,fun _ => false,p⟩
theorem scalar_read :
    sign (tab[idRow.val]!).2.1 = sign ((scalar 0).mul (scalar 0)).p.val ∧
    sign (tab[minusRow.val]!).2.1 = sign ((scalar 2).mul (scalar 0)).p.val := by decide +kernel

open Obelisk.One
theorem port_loss {P R : Type} {H : Op P} (h : Axiom H) (a b e : P)
    (ab : a ≠ b) (ae : a ≠ e) (be : b ≠ e) (r : P → R)
    (same : r (s H a b e) = r (s H a e b)) :
    ¬ ∃ dec : {y // ∃ x, r x = y} → P, ∀ x, dec ⟨r x,x,rfl⟩ = x := by
  rw [Obelisk.recovery_iff_constant_on_fibres r (fun x => x)]
  exact fun k => (h.fourth a b e ab ae be).2.2.2.2.2.2 (k _ _ same)

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.One.Axiom.fourth
#print axioms Obelisk.BinarySign.compiled_action
#print axioms collision
#print axioms sign_unrecoverable
#print axioms decode
#print axioms three
#print axioms fibre
#print axioms lower_bound
#print axioms scalar_read
#print axioms port_loss
end Exact
