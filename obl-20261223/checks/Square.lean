/- Agent-written, 2027-01-01. The actual fixtures, read with step 35 (DERIVATION step 36; contact/SQUARE.md).
1. In any ring: the order sign of two lifts needs no squares. If every cross pair of parents has z x = s (x z) with one
   s (central or not), then (z + w)(x + y) = s (x + y)(z + w) (orders_constant). If two elements square to -1 and anticommute, their
   product squares to -1 (quaternion): with the central -1, they generate the quaternion group.
2. On the actual charts, by `decide` on the bit patterns (the forms of Origin Report 57 and Blueprint 16; a grade is a bit
   vector, B(x, y) = x^T J y over F2): the rank-eight square 7, 39, 103, 71 by residents 64, 32 (square8); the held pair
   R = (3, 35) and the receipts (39, 103), (71, 7) have tables 0101 and 1010, of rank one, so one port (one_port8); one own
   turn of R, 3 by 35, gives the resident 32, and the tables become 1111, with silent lines (turn_to_1111); the rank-six
   square 7, 39, 55, 23 by 16, 32 (square6); R with (39, 55) and (23, 7) has table 1001, of rank two (two_ports6), and the
   fusion of the two lines, 48, is silent to all four parents (bare6); PairFold's (1, 2) and (4, 8) have table 1001 and
   the fusion 15 is silent to all four (pairfold). Independence of the four grades is checked in square_checks.py. -/
set_option autoImplicit false
open Lean.Grind
namespace Square

section Ring
variable {R : Type} [Ring R]
/-- **The order sign needs no squares.** -/
theorem orders_constant (x y z w s : R)
    (h1 : z * x = s * (x * z)) (h2 : w * x = s * (x * w)) (h3 : z * y = s * (y * z)) (h4 : w * y = s * (y * w)) :
    (z + w) * (x + y) = s * ((x + y) * (z + w)) := by
  rw [Semiring.right_distrib, Semiring.left_distrib, Semiring.left_distrib, h1, h2, h3, h4,
    Semiring.right_distrib, Semiring.left_distrib, Semiring.left_distrib,
    Semiring.left_distrib, Semiring.left_distrib, Semiring.left_distrib]
  grind
/-- **Two anticommuting square roots of -1**: their product squares to -1 too (the quaternion group, central -1). -/
theorem quaternion (U V : R) (hU : U * U = -1) (hV : V * V = -1) (a : U * V = -(V * U)) : (U * V) * (U * V) = -1 := by
  have : (U * V) * (U * V) = U * ((V * U) * V) := by simp only [Semiring.mul_assoc]
  rw [this]
  have e : V * U = -(U * V) := by rw [a]; grind
  rw [e]
  have : U * (-(U * V) * V) = -((U * U) * (V * V)) := by
    rw [show -(U * V) * V = -((U * V) * V) by grind, show U * (-((U * V) * V)) = -(U * ((U * V) * V)) by grind]
    simp only [Semiring.mul_assoc]
  rw [this, hU, hV]; grind
end Ring

/-! ## The actual charts -/
/-- B(x, y) = x^T J y over F2, for a form given by its rows as bit patterns -/
def Bv (J : List Nat) (x y : Nat) : Bool :=
  let acc := (List.range J.length).foldl (fun a i => if x.testBit i then a ^^^ J.getD i 0 else a) 0
  (List.range J.length).foldl (fun b i => if (acc &&& y).testBit i then !b else b) false
def J8 : List Nat := [22, 41, 73, 134, 97, 146, 148, 104]
def J6 : List Nat := [36, 20, 11, 4, 2, 1]
def JC : List Nat := (List.range 8).map fun i => (List.range 8).foldl (fun a j => if (i ^^^ j) = 1 ∨ (i ^^^ j) = 2 ∨ (i ^^^ j) = 4 then a ||| (1 <<< j) else a) 0
def tbl (J : List Nat) (p q r s : Nat) : Bool × Bool × Bool × Bool := (Bv J p r, Bv J p s, Bv J q r, Bv J q s)
def det (m : Bool × Bool × Bool × Bool) : Bool := (m.1 && m.2.2.2) != (m.2.1 && m.2.2.1)

/-- The rank-eight square: from the hit (7, 39), residents 64, 32, 64, 32 act (each other to its target), through 103 and
71 back to 39; the two residents are silent. -/
theorem square8 : Bv J8 7 39 = true ∧ Bv J8 64 39 = true ∧ 39 ^^^ 64 = 103 ∧ Bv J8 32 103 = true ∧ 103 ^^^ 32 = 71 ∧
    Bv J8 64 71 = true ∧ 71 ^^^ 64 = 7 ∧ Bv J8 32 7 = true ∧ 7 ^^^ 32 = 39 ∧ Bv J8 32 64 = false := by decide
/-- **One port.** R = (3, 35) with (39, 103) and with (71, 7): tables 0101 and 1010, nonzero with determinant 0 (rank one). -/
theorem one_port8 : Bv J8 3 35 = true ∧ tbl J8 39 103 3 35 = (false, true, false, true) ∧ det (tbl J8 39 103 3 35) = false ∧
    tbl J8 71 7 3 35 = (true, false, true, false) ∧ det (tbl J8 71 7 3 35) = false := by decide
/-- **One own turn gives 1111.** R's fusion is the resident 32 (3 xor 35); turning 3 by 35 gives it. With R as (35, 32),
the tables with (103, 39) and (7, 71) are 1111; R's line is then 3, silent to the other line 64. -/
theorem turn_to_1111 : 3 ^^^ 35 = 32 ∧ Bv J8 35 3 = true ∧ tbl J8 103 39 35 32 = (true, true, true, true) ∧
    tbl J8 7 71 32 3 = (true, true, true, true) ∧ 35 ^^^ 32 = 3 ∧ 103 ^^^ 39 = 64 ∧ Bv J8 3 64 = false := by decide
/-- The rank-six square: from the hit (7, 39), residents 16, 32, 16, 32 act, through 55 and 23; they are silent. -/
theorem square6 : Bv J6 7 39 = true ∧ Bv J6 16 39 = true ∧ 39 ^^^ 16 = 55 ∧ Bv J6 32 55 = true ∧ 55 ^^^ 32 = 23 ∧
    Bv J6 16 23 = true ∧ 23 ^^^ 16 = 7 ∧ Bv J6 32 7 = true ∧ Bv J6 16 32 = false := by decide
/-- **Two ports at rank six.** R with (39, 55) and with (23, 7): table 1001, determinant 1 (rank two). -/
theorem two_ports6 : Bv J6 3 35 = true ∧ tbl J6 39 55 3 35 = (true, false, false, true) ∧ det (tbl J6 39 55 3 35) = true ∧
    tbl J6 23 7 3 35 = (true, false, false, true) ∧ det (tbl J6 23 7 3 35) = true := by decide
/-- **A bare port at rank six.** The fusion of the two lines, 48 = 16 xor 32, is silent to all four parents. -/
theorem bare6 : (39 ^^^ 55) ^^^ (3 ^^^ 35) = 48 ∧ Bv J6 48 39 = false ∧ Bv J6 48 55 = false ∧ Bv J6 48 3 = false ∧
    Bv J6 48 35 = false ∧ (23 ^^^ 7) ^^^ 32 = 48 ∧ Bv J6 48 23 = false ∧ Bv J6 48 7 = false := by decide
/-- **PairFold.** (1, 2) and (4, 8): pairs other, table 1001 (rank two), and 15 silent to all four. -/
theorem pairfold : Bv JC 1 2 = true ∧ Bv JC 4 8 = true ∧ tbl JC 1 2 4 8 = (true, false, false, true) ∧
    det (tbl JC 1 2 4 8) = true ∧ Bv JC 15 1 = false ∧ Bv JC 15 2 = false ∧ Bv JC 15 4 = false ∧ Bv JC 15 8 = false := by
  decide
end Square
#print axioms Square.orders_constant
#print axioms Square.quaternion
#print axioms Square.square8
#print axioms Square.one_port8
#print axioms Square.turn_to_1111
#print axioms Square.square6
#print axioms Square.two_ports6
#print axioms Square.bare6
#print axioms Square.pairfold
