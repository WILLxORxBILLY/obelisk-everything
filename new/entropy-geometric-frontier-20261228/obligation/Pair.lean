import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Data.Fintype.Card
import Mathlib.Tactic.Ring

/-! Lemmas for the singleton and pair obstruction. -/
set_option autoImplicit false
namespace PairTest

/-- A,B are the scalar products with the background mask, D is its
    squared norm, P is the cross inner product and X,Y are diagonals. -/
theorem offDiagonal (A B D P X Y : ℝ) :
    2 * (D + A + B + P) =
    4 * D + (X + Y + 2*P) - (D + X - 2*A) - (D + Y - 2*B) := by ring

/-- All nonzero translations change at most two diagonal positions. -/
theorem multiplicity (a : ℕ) (low : 0 < a) (high : a < 8)
    (pairs : 2*a*(8-a) ≤ 7*2) : a = 1 ∨ a = 7 := by
  have h : 8-a+a=8 := by omega
  by_contra e
  have x : 2 ≤ a := by omega
  have y : 2 ≤ 8-a := by omega
  nlinarith [Nat.mul_le_mul_left (8-a) x, Nat.mul_le_mul_left a y,
    show 0 ≤ (a:ℤ) - 2 by omega,
    show 0 ≤ ((8-a:ℕ):ℤ) - 2 by omega]

/-- Nonzero changes of two summands would give a rectangle of bits with
    two different neighbours of the same corner value. -/
theorem binaryRectangle (a b c d : ℤ)
    (ha : a=0 ∨ a=1) (hb : b=0 ∨ b=1) (hc : c=0 ∨ c=1) (hd : d=0 ∨ d=1)
    (sum : a + d = b + c) : a = b ∨ a = c := by omega

/-- Taking a positive part recovers a removed event from two answers. -/
theorem removed (b i j : ℤ) (hi : 0 ≤ i) (hj : 0 ≤ j)
    (disjoint : i = 0 ∨ j = 0) : max 0 ((b-j)-(b-i)) = i := by omega

/-- A class of three simultaneous shifts on a clock slice is impossible
    if its translated answers vary through only one two-valued split. -/
theorem slice {A B T : Type} [Fintype A] [Fintype B]
    (y : B → T → ℤ) (shift : A → B) (background : T → ℤ)
    (present : ∀ a, ∃ t, y (shift a) t ≠ background t)
    (apart : ∀ a b t, y (shift a) t ≠ background t →
      y (shift b) t ≠ background t → a=b) : Fintype.card A ≤ Fintype.card B := by
  apply Fintype.card_le_of_injective shift
  intro i j eq
  obtain ⟨t,h⟩ := present i
  exact apart i j t h (by rw [← eq]; exact h)

#print axioms offDiagonal
#print axioms multiplicity
#print axioms binaryRectangle
#print axioms removed
#print axioms slice
end PairTest
