/- Agent-written, 2027-01-01. The actual fixtures, read with step 35 (DERIVATION step 36; contact/SQUARE.md).
1. In any ring: the order sign of two lifts needs no squares. If every cross pair of parents has z x = s (x z) with one s,
   then (z + w)(x + y) = s (x + y)(z + w) (orders_constant). Two anticommuting square roots of -1 have a product that
   squares to -1 (quaternion).
2. On the actual charts, by `decide` on the bit patterns (a grade is a bit vector; B(x, y) = x^T J y over F2): J8 and J6 of
   Origin Report 57; J8 is Blueprint 16's cube chart, entry for entry (cube_is_J8).
   - The squares 7, 39, 103, 71 (rank eight, residents 32, 64) and 7, 39, 55, 23 (rank six, residents 32, 16) (square8,
     square6).
   - Report 20's constructed silent second pair (r, h) ((36, 96) at rank eight, (10, 48) at rank six; h = x + z, r the
     witness projected off (x, y)): table 0000 with the start (7, 39) (start_silent) and tables of rank one with the three
     later receipts (one_port), both by construction; the middle receipt, a step-35 meeting image of the start, reaches
     1111 by one own turn of (r, h), 96 by 36 giving 68, 48 by 10 giving 58 (middle_1111). With real turns, where the turn
     by 36 is live, the lift after it is nilpotent (96 is even: RealTurns.lean silent_pair_needs_i, own_turn_real;
     realturn_checks.py line 4); the route needs the phase i; with the shared i-wire its lift is real where 36 is even
     (SparePair.lean silent_lift_real), and the 36-odd case is open.
   - The held pair R = (3, 35) of Report 58, an actual hit: tables of rank one with (39, 103) and (71, 7) (R_one_port); one own turn of R
     gives 1111 with each, but not the same turn: 3 by 35 gives (35, 32), line 3, with (39, 103); 35 by 3 gives (3, 32),
     line 35, with (71, 7); each line is silent to the other contact's line 64 (R_turns).
   - PairFold's (1, 2) and (4, 8): table 1001, of rank two; the fusion 15 is silent to all four (pairfold).
   Independence of the four grades is checked in square_checks.py. -/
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
/-- **Two anticommuting square roots of -1**: their product squares to -1 too. -/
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
def Bv (J : List Nat) (x y : Nat) : Bool :=
  let acc := (List.range J.length).foldl (fun a i => if x.testBit i then a ^^^ J.getD i 0 else a) 0
  (List.range J.length).foldl (fun b i => if (acc &&& y).testBit i then !b else b) false
def J8 : List Nat := [22, 41, 73, 134, 97, 146, 148, 104]
def J6 : List Nat := [36, 20, 11, 4, 2, 1]
def JC : List Nat := (List.range 8).map fun i => (List.range 8).foldl (fun a j => if (i ^^^ j) = 1 ∨ (i ^^^ j) = 2 ∨ (i ^^^ j) = 4 then a ||| (1 <<< j) else a) 0
def tbl (J : List Nat) (p q r s : Nat) : Bool × Bool × Bool × Bool := (Bv J p r, Bv J p s, Bv J q r, Bv J q s)
def det (m : Bool × Bool × Bool × Bool) : Bool := (m.1 && m.2.2.2) != (m.2.1 && m.2.2.1)
def rankOne (m : Bool × Bool × Bool × Bool) : Bool := m != (false, false, false, false) && !det m

/-- Blueprint 16's cube chart is J8. -/
theorem cube_is_J8 : JC = J8 := by decide
/-- The rank-eight square: residents 32, 64, 32, 64 act in turn from 7, each other to its target; they are silent. -/
theorem square8 : Bv J8 32 7 = true ∧ 7 ^^^ 32 = 39 ∧ Bv J8 64 39 = true ∧ 39 ^^^ 64 = 103 ∧ Bv J8 32 103 = true ∧
    103 ^^^ 32 = 71 ∧ Bv J8 64 71 = true ∧ 71 ^^^ 64 = 7 ∧ Bv J8 7 39 = true ∧ Bv J8 32 64 = false := by decide
/-- The rank-six square: residents 32, 16, 32, 16 from 7; they are silent. -/
theorem square6 : Bv J6 32 7 = true ∧ 7 ^^^ 32 = 39 ∧ Bv J6 16 39 = true ∧ 39 ^^^ 16 = 55 ∧ Bv J6 32 55 = true ∧
    55 ^^^ 32 = 23 ∧ Bv J6 16 23 = true ∧ 23 ^^^ 16 = 7 ∧ Bv J6 7 39 = true ∧ Bv J6 32 16 = false := by decide
/-- **Silence at the start, by construction.** Report 20's pairs are pairs, and the hit (7, 39) is silent to them. -/
theorem start_silent : Bv J8 36 96 = true ∧ tbl J8 7 39 36 96 = (false, false, false, false) ∧
    Bv J6 10 48 = true ∧ tbl J6 7 39 10 48 = (false, false, false, false) := by decide
/-- **One port with each later receipt**, at both ranks (by construction: h is silent to every receipt). -/
theorem one_port : rankOne (tbl J8 39 103 36 96) = true ∧ rankOne (tbl J8 103 71 36 96) = true ∧
    rankOne (tbl J8 71 7 36 96) = true ∧ rankOne (tbl J6 39 55 10 48) = true ∧ rankOne (tbl J6 55 23 10 48) = true ∧
    rankOne (tbl J6 23 7 10 48) = true := by decide
/-- **One own turn of Report 20's pair** (96 by 36 gives 68; 48 by 10 gives 58) makes the middle receipt's table 1111. -/
theorem middle_1111 : Bv J8 36 96 = true ∧ 96 ^^^ 36 = 68 ∧ tbl J8 103 71 36 68 = (true, true, true, true) ∧
    Bv J6 10 48 = true ∧ 48 ^^^ 10 = 58 ∧ tbl J6 55 23 10 58 = (true, true, true, true) := by decide
/-- **R has one port with (39, 103) and with (71, 7).** -/
theorem R_one_port : Bv J8 3 35 = true ∧ rankOne (tbl J8 39 103 3 35) = true ∧ rankOne (tbl J8 71 7 3 35) = true := by decide
/-- **One own turn of R gives 1111 with each, not the same turn.** 3 by 35 gives (35, 32), line 3, with (103, 39); 35 by 3
gives (3, 32), line 35, with (7, 71); each line is silent to 64. The first turn does not serve the second receipt. -/
theorem R_turns : 3 ^^^ 35 = 32 ∧ Bv J8 35 3 = true ∧ tbl J8 103 39 35 32 = (true, true, true, true) ∧ 35 ^^^ 32 = 3 ∧
    Bv J8 3 64 = false ∧ tbl J8 7 71 3 32 = (true, true, true, true) ∧ 3 ^^^ 32 = 35 ∧ Bv J8 35 64 = false ∧
    tbl J8 7 71 35 32 ≠ (true, true, true, true) := by decide
/-- **PairFold.** (1, 2) and (4, 8): pairs, table 1001 (rank two), and 15 silent to all four. -/
theorem pairfold : Bv JC 1 2 = true ∧ Bv JC 4 8 = true ∧ tbl JC 1 2 4 8 = (true, false, false, true) ∧
    det (tbl JC 1 2 4 8) = true ∧ Bv JC 15 1 = false ∧ Bv JC 15 2 = false ∧ Bv JC 15 4 = false ∧ Bv JC 15 8 = false := by
  decide
end Square
#print axioms Square.orders_constant
#print axioms Square.quaternion
#print axioms Square.cube_is_J8
#print axioms Square.square8
#print axioms Square.square6
#print axioms Square.start_silent
#print axioms Square.one_port
#print axioms Square.middle_1111
#print axioms Square.R_one_port
#print axioms Square.R_turns
#print axioms Square.pairfold
