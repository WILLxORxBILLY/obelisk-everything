import Std

/- Codes 1,2,4 represent q,x,z. The only positive basis pair is q,x.
   0 selects controller, 1 target, 2 sum. -/
namespace Probe
def paired (a b : Nat) : Bool :=
  (a % 2 * (b / 2 % 2) + b % 2 * (a / 2 % 2)) % 2 == 1

def act (s p : Fin 3) (a b : Nat) : Nat :=
  if a == b then a else
  match (if paired a b then p else s).val with
  | 0 => a
  | 1 => b
  | _ => a ^^^ b

def left (s p : Fin 3) (y : Nat) := act s p 1 (act s p 2 y)
def right (s p : Fin 3) (y : Nat) := act s p (act s p 1 2) (act s p 1 y)

theorem oneTest : ∀ s p : Fin 3,
    (left s p 5 = right s p 5 ∧ left s p 5 ≠ 1 ∧ left s p 5 ≠ 5) ↔
    (s = 1 ∧ p = 2) := by decide

theorem twoTests : ∀ s p : Fin 3,
    (left s p 4 = right s p 4 ∧ left s p 5 = right s p 5) ↔
    ((s = 0 ∧ p = 0) ∨ (s = 1 ∧ p = 1) ∨ (s = 1 ∧ p = 2)) := by decide

#print axioms oneTest
#print axioms twoTests
end Probe

namespace Probe
-- In the paired basis (1,2),(4,8), choose q=1, x=2, y=7, t=11.
def bit4 (a b : Nat) : Bool := paired a b != paired (a / 4) (b / 4)
def readout (s p : Fin 3) := bit4 11 (act s p 1 (act s p 2 7))
theorem setup : bit4 1 2 && bit4 1 7 && bit4 1 11 && bit4 2 7 &&
    bit4 2 11 && bit4 7 11 := by decide
-- All arguments of act here lie below 8, so the high plane contributes zero.
theorem oneBit : ∀ s p : Fin 3, readout s p = false ↔ (s = 1 ∧ p = 2) := by decide
#print axioms setup
#print axioms oneBit
end Probe
