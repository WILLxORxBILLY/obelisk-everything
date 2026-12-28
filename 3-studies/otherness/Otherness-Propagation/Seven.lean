import Invariant
set_option autoImplicit false
namespace Otherness.Seven
/-! The high bit is the parity of the other six. Test every nonzero input
difference against every nonzero probe, with a fixed list of adjacent swaps. -/

def parity (n : Nat) : Nat :=
  (n ^^^ (n >>> 1) ^^^ (n >>> 2) ^^^ (n >>> 3) ^^^ (n >>> 4) ^^^
    (n >>> 5) ^^^ (n >>> 6)) % 2

def bits (x : Fin 64) := x.val + 64 * parity x.val

def swap (i x : Nat) : Nat :=
  if (x >>> i) % 2 = (x >>> (i+1)) % 2 then x else x ^^^ (3 <<< i)

def seen (q : Nat) : Nat → Nat → Bool
  | 0, _ => false
  | k+1, x => parity (q &&& x) == 1 || seen q k (swap ((30-k)%6) x)

set_option maxRecDepth 12000 in
set_option maxHeartbeats 6000000 in
theorem allDifferences : ∀ q x : Fin 64, q ≠ 0 → x ≠ 0 →
    seen (bits q) 31 (bits x) = true := by decide +kernel

def cycle (x : Nat) := x / 2 + 64 * (x%2)

def boundary (q x : Nat) : Nat → Nat
  | 0 => parity (q &&& x)
  | n+1 => boundary q (cycle x) n

theorem invisible : ∃ x : Fin 64, x ≠ 0 ∧ ∀ i : Fin 7, boundary 29 (bits x) i.val = 0 ∧
    cycle (cycle (cycle (cycle (cycle (cycle (cycle (bits x))))))) = bits x := by
  decide +kernel
end Otherness.Seven
