import Four
set_option autoImplicit false
namespace Otherness.Turns

/-! A label stores four bits. The implicit fifth bit makes the parity even. -/
def parity (x : Fin 16) := (x.val % 2 + x.val / 2 % 2 + x.val / 4 % 2 + x.val / 8) % 2
def rotate (x : Fin 16) : Fin 16 := Fin.ofNat 16 (2 * x.val + parity x)
def dot (q x : Fin 16) := (parity (q &&& x) + parity q * parity x) % 2
def word (q x : Fin 16) :=
  dot q x + 2 * dot q (rotate x) + 4 * dot q (rotate (rotate x)) +
    8 * dot q (rotate (rotate (rotate x)))

set_option maxHeartbeats 3000000 in
theorem preserves : ∀ x y : Fin 16, dot (rotate x) (rotate y) = dot x y ∧
    rotate (rotate (rotate (rotate (rotate x)))) = x ∧ (rotate x = x → x = 0) ∧
    dot x x = 0 ∧ (x ≠ 0 → ∃ q : Fin 16, dot q x = 1) := by decide +kernel

set_option maxHeartbeats 5000000 in
theorem readFour : ∀ q : Fin 16, q ≠ 0 → ∀ x y : Fin 16, word q x = word q y → x = y :=
  by decide +kernel
end Otherness.Turns
