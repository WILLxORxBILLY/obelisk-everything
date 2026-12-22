import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.NumberTheory.Real.Irrational

/-!
The signed collections have four integer entries in the order (a,b,s,t).
H, X and Z below are the integer formulas H, swap and second from
forcing/reduction/Records.lean. Addition here combines signed records before
reading. Availability of a transformation of a physical input is separate.
-/
namespace Obelisk.Bisection.Raw

abbrev Bag := Fin 4 → ℤ

def H (v : Bag) : Bag := ![-v 2-v 3, v 3-v 2, v 0+v 1, v 0-v 1]
def X (v : Bag) : Bag := ![v 1,v 0,v 2,-v 3]
def Z (v : Bag) : Bag := ![v 0,-v 1,v 3,v 2]

def MX (v : Bag) := v + H (X v)
def MZ (v : Bag) := v + H (Z v)
def backX (v : Bag) := v - H (X v)
def backZ (v : Bag) := v - H (Z v)

/-- These are literal identities on integer collections before normalization. -/
theorem inverseX (v : Bag) :
    backX (MX v) = v + v + v ∧ MX (backX v) = v + v + v := by
  constructor <;> funext j <;> fin_cases j <;> simp [MX, backX, X, H] <;> ring!

theorem inverseZ (v : Bag) :
    backZ (MZ v) = v + v + v ∧ MZ (backZ v) = v + v + v := by
  constructor <;> funext j <;> fin_cases j <;> simp [MZ, backZ, Z, H] <;> ring!

/-- In aligned complex coordinates the normalized biases in order X,Z,Y
are x/n, z/n, √2 y/n. The symbol y omits the factor √2. -/
def n (v : Bag) : ℤ := v 0 ^ 2 + v 1 ^ 2 + v 2 ^ 2 + v 3 ^ 2
def x (v : Bag) : ℤ := 2 * v 0 * v 1 + v 2 ^ 2 - v 3 ^ 2
def z (v : Bag) : ℤ := v 0 ^ 2 - v 1 ^ 2 + 2 * v 2 * v 3
def y (v : Bag) : ℤ := v 0 * (v 2 - v 3) - v 1 * (v 2 + v 3)

theorem sphere (v : Bag) : (x v)^2 + (z v)^2 + 2 * (y v)^2 = (n v)^2 := by
  unfold x z y n
  ring

theorem scoresX (v : Bag) :
    n (MX v) = 3 * n v ∧ x (MX v) = 3 * x v ∧
    z (MX v) = -z v - 4 * y v ∧ y (MX v) = 2 * z v - y v := by
  simp [n, x, z, y, MX, X, H]
  constructor <;> repeat' first | constructor | ring1

theorem scoresZ (v : Bag) :
    n (MZ v) = 3 * n v ∧ x (MZ v) = -x v + 4 * y v ∧
    z (MZ v) = 3 * z v ∧ y (MZ v) = -2 * x v - y v := by
  simp [n, x, z, y, MZ, Z, H]
  constructor <;> repeat' first | constructor | ring1

/-- No ratio of integers equals either transverse diagonal bias. -/
theorem no_half_square (p q : ℤ) : ((p : ℝ) / q)^2 ≠ 1 / 2 := by
  intro bad
  have h : (((2*p : ℤ) : ℝ) / q)^2 = (Real.sqrt 2)^2 := by
    rw [Real.sq_sqrt (by norm_num)]
    push_cast
    rw [mul_div_assoc]
    nlinarith
  rcases sq_eq_sq_iff_eq_or_eq_neg.mp h with h | h
  · exact irrational_sqrt_two.ne_rational (2*p) q h.symm
  · apply irrational_sqrt_two.ne_rational (-(2*p)) q
    rw [Int.cast_neg, neg_div, h, neg_neg]

/-- In particular the image of a certain Z under an X half-quarter turn,
which must have Z bias squared equal to 1/2, cannot be a finite bag. -/
theorem no_half_at_Z (v : Bag) : ((z v : ℝ) / n v)^2 ≠ 1 / 2 :=
  no_half_square (z v) (n v)

end Obelisk.Bisection.Raw
#print axioms Obelisk.Bisection.Raw.inverseX
#print axioms Obelisk.Bisection.Raw.inverseZ
#print axioms Obelisk.Bisection.Raw.sphere
#print axioms Obelisk.Bisection.Raw.scoresX
#print axioms Obelisk.Bisection.Raw.scoresZ
#print axioms Obelisk.Bisection.Raw.no_half_at_Z
