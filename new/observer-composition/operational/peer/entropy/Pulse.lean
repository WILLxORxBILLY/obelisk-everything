import Witness
set_option autoImplicit false
set_option maxRecDepth 20000
set_option maxHeartbeats 2000000

namespace Window
def leafNine (i : ℕ) := inverse (Nat.xor (pack (windows 9 winner ⟨i % 512, Nat.mod_lt i (by decide)⟩)) 1)

def evenOrOdd (r : ℕ) : ℕ → ℕ
  | 0 => 0
  | j+1 => evenOrOdd r j + (winner (leafNine (2*j+r) + 10)).val

theorem even_count : evenOrOdd 0 256 = 129 := by decide +kernel
theorem odd_count : evenOrOdd 1 256 = 127 := by decide +kernel

#print axioms even_count
#print axioms odd_count
end Window
