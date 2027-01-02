import Std

namespace ProgramPrice
def states : Nat := 2*(256*348364800)^2

theorem widths :
    states = 15906640216593530880000 ∧
    2^73 < states ∧ states < 2^74 ∧
    2^36 * 2^36 < states ∧ states < 2^37 * 2^37 := by
  unfold states
  decide

theorem active (k : Nat) (indep : 256^2 ≤ k*k) : 256 ≤ k := by
  by_cases h : k ≤ 255
  · have h' := Nat.mul_le_mul h h
    omega
  · omega

-- A shared vector overlap for two programs more generally than a ray model.
-- pre preserves the functional and projective effects are transferred to
-- pre. A single nonzero overlap forces the same measurement matrix elements.
theorem programming {X Y P S : Type}
    (pre : X → P → Y) (inner : Y → Y → S) (matrix : X → X → S)
    (scale : P → P → S → S) (meter : Y → Y)
    (self : ∀ x y, inner (meter x) y = inner x (meter y))
    (factor : ∀ x y i j, inner (pre x i) (pre y j) = scale i j (matrix x y))
    (i j : P) (A B : X → X)
    (left : ∀ x, meter (pre x i) = pre (A x) i)
    (right : ∀ y, meter (pre y j) = pre (B y) j)
    (nonzero : Function.Injective (scale i j))
    (sep : ∀ a b, (∀ x, matrix x a = matrix x b) → a=b)
    (symm : ∀ x y, matrix (A x) y = matrix x (A y)) :
    A=B := by
  funext y
  apply sep
  intro x
  have h := self (pre x i) (pre y j)
  rw [left,right,factor,factor,symm] at h
  exact nonzero h

#print axioms widths
#print axioms active
#print axioms programming
end ProgramPrice
