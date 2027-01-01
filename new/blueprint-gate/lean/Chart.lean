import Std

namespace Gate
set_option maxRecDepth 6000
set_option maxHeartbeats 3000000

abbrev G := BitVec 8

def par (x : G) := x[0] ^^ x[1] ^^ x[2] ^^ x[3] ^^ x[4] ^^ x[5] ^^ x[6] ^^ x[7]

-- The published row masks, indexed from the low bit.
def B (x y : G) :=
  (x[0] && par (22 &&& y)) ^^ (x[1] && par (41 &&& y)) ^^
  (x[2] && par (73 &&& y)) ^^ (x[3] && par (134 &&& y)) ^^
  (x[4] && par (97 &&& y)) ^^ (x[5] && par (146 &&& y)) ^^
  (x[6] && par (148 &&& y)) ^^ (x[7] && par (104 &&& y))

def q (x : G) :=
  par x ^^ (x[0] && (x[1] ^^ x[2] ^^ x[4])) ^^
  (x[1] && (x[3] ^^ x[5])) ^^ (x[2] && (x[3] ^^ x[6])) ^^
  (x[3] && x[7]) ^^ (x[4] && (x[5] ^^ x[6])) ^^
  (x[5] && x[7]) ^^ (x[6] && x[7])

theorem shuffle (a b c d : Bool) : ((a ^^ b) ^^ (c ^^ d)) = ((a ^^ c) ^^ (b ^^ d)) := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem linear (x y z : G) : B (x ^^^ y) z = (B x z ^^ B y z) := by
  simp only [B, BitVec.getElem_xor, Bool.and_xor_distrib_right]
  have step (a b c d e : Bool) (h : a = (b ^^ c)) :
      (a ^^ (d ^^ e)) = (b ^^ d ^^ (c ^^ e)) := by rw [h, shuffle]
  repeat apply step
  rfl

theorem alternating (x : G) : B x x = false := by
  revert x
  decide +kernel

inductive Axis | a | b | c | d | e deriving DecidableEq, Repr
open Axis

def H : Axis → G
 | a => 36
 | b => 96
 | c => 67
 | d => 99
 | e => 100

theorem crossH (i j : Axis) : B (H i) (H j) = (i != j) := by
  cases i <;> cases j <;> decide

theorem flipsH (i : Axis) : ∀ x : G, B x (H i) = true → q (x ^^^ H i) = !q x := by
  cases i <;> decide +kernel

end Gate
#print axioms Gate.linear
#print axioms Gate.alternating
#print axioms Gate.crossH
#print axioms Gate.flipsH
