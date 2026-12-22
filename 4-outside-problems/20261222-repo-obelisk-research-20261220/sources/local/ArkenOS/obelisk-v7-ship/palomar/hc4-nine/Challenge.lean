module

public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.Fintype.BigOperators
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Group.Hom.Basic
public import Mathlib.Algebra.Group.Prod
public import Mathlib.Algebra.Group.Pi.Basic

/-!
# Multiplicative complexity of the directed four-vertex cycle polynomial

Inputs are the twelve arcs in lexicographic order, with loops removed. Addition is
XOR and multiplication is AND. Each gate multiplies two affine expressions in the
inputs and earlier products. Only products are counted. A two-bit readout may use
any Boolean decoder. The nine-gate example is a separate polynomial.
-/

@[expose] public section
noncomputable section

namespace SinkTwo
abbrev K := ZMod 2
abbrev Pair := K × K
abbrev X (n : ℕ) := Fin n → K
abbrev V (n s : ℕ) := X n × X s
abbrev L (s : ℕ) := Fin s → Pair
variable {n s : ℕ}

/-- Binary dot product. -/
def dot (x y : X n) := ∑ i, x i*y i

/-- Linear operand rows on the concatenated input and wire vector, with constants separate.
    The run field supplies a forward evaluation, uniqueness follows from triangularity. -/
structure Dag (n s : ℕ) where
  row : Fin s → V n s →+ Pair
  d : L s
  p : X n
  b : X s
  e : K
  tri : ∀ i x y z, (∀ j : Fin s, j < i → y j = z j) → row i (x,y) = row i (x,z)
  run : X n → X s
  ok : ∀ x i, run x i = (row i (x,run x)+d i).1 * (row i (x,run x)+d i).2

/-- Linear output with an optional additional input mask t. -/
def Dag.base (D : Dag n s) (t : X n) (w : V n s) := dot (t+D.p) w.1 + dot D.b w.2
end SinkTwo

open SinkTwo
namespace Nine.Target
abbrev E := X 12
/-- A mask selects the arcs in a square-free monomial. -/
def lit (m : ℕ) (x : E) := ∏ j : Fin 12, if m.testBit j.val then x j else 1
/-- Sum of the monomials in a mask list. -/
def poly (ms : List ℕ) (x : E) := (ms.map (fun m => lit m x)).sum
/-- The six directed Hamiltonian cycles, with vertex zero chosen as start. -/
def cycles : List ℕ := [785,2145,674,1290,1108,2188]
/-- Parity of the number of present directed Hamiltonian cycles. -/
def hc4 := poly cycles
/-- Three quadratic terms, an affine subspace indicator and one more product. -/
def sample (x : E) : K :=
  x 9 * x 7 + x 3 * x 11 + x 6 * x 10 +
  (x 2 + x 9 + 1) * (x 4 + x 7 + 1) * (x 0 + x 3 + 1) *
  (x 8 + x 11 + 1) * (x 1 + x 6 + 1) * (x 5 + x 10 + 1) +
  (x 2 + x 9) * (x 8 + x 11)
end Nine.Target

open SinkTwo Nine.Target
namespace Hamiltonian

/-- A scalar affine output cannot compute the cycle sum with at most eight products. -/
theorem noEight {s : ℕ} (hs : s ≤ 8) (D : Dag 12 s)
    (hc : ∀ x, D.e + D.base 0 (x, D.run x) = hc4 x) : False := by
  sorry

/-- Even unrestricted decoding of two affine outputs needs at least eight products. -/
theorem noSevenTwo {s : ℕ} (hs : s ≤ 7) (D : Dag 12 s) (out : V 12 s →+ Pair)
    (bias : Pair) (f : Pair → K)
    (h : ∀ x, f (out (x, D.run x) + bias) = hc4 x) : False := by
  sorry

/-- A working nine-product circuit for `sample`, which is not the cycle sum. -/
theorem nine_gate_witness :
    ∃ D : Dag 12 9,
      (∀ x, D.e + D.base 0 (x, D.run x) = sample x) ∧ ∃ x, sample x ≠ hc4 x := by
  sorry

/-- A fifteen-product realization of the target itself. -/
theorem hc4_upper : ∃ D : Dag 12 15, ∀ x, D.e + D.base 0 (x,D.run x) = hc4 x :=
  by sorry

end Hamiltonian
