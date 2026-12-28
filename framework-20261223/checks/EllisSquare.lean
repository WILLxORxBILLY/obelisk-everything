/-! # The square of nine words. Lean 4.15.0, core only. Agent-written, Dec 28, 2026.
A signed word on two planes = (minus?, x bits, z bits). The product takes a minus when a z passes an x on the same plane. -/
namespace Square
abbrev W := Bool × Nat × Nat
def par (n : Nat) : Bool := xor (n.testBit 0) (n.testBit 1)
def mul (a b : W) : W := (xor (xor a.1 b.1) (par (Nat.land a.2.2 b.2.1)), Nat.xor a.2.1 b.2.1, Nat.xor a.2.2 b.2.2)
def one : W := (false, 0, 0)
def minus : W := (true, 0, 0)
/-- rows: XI IX XX / IZ ZI ZZ / XZ ZX and both. Plane 1 = bit 0, plane 2 = bit 1. -/
def sq : List (List W) := [[(false,1,0), (false,2,0), (false,3,0)], [(false,0,2), (false,0,1), (false,0,3)], [(false,1,2), (false,2,1), (true,3,3)]]
def at' (i j : Nat) : W := (sq.getD i []).getD j one
def silent (a b : W) : Bool := mul a b == mul b a
/-- **1. The words.** Each of the nine squares to one, the three in a row or a column are silent to each other, and the products are one in all rows and columns but the last column, where it is minus one. -/
theorem the_words : ([0,1,2].all fun i => [0,1,2].all fun j => mul (at' i j) (at' i j) == one && [0,1,2].all fun k => silent (at' i j) (at' i k) && silent (at' i j) (at' k j)) = true ∧
    ([0,1,2].map fun i => mul (mul (at' i 0) (at' i 1)) (at' i 2)) = [one, one, one] ∧ ([0,1,2].map fun j => mul (mul (at' 0 j) (at' 1 j)) (at' 2 j)) = [one, one, minus] := by decide +kernel
/-- a fixed table: a sign for each of the nine -/
def v (t i j : Nat) : Int := if t.testBit (3 * i + j) then -1 else 1
def number (t : Nat) : Int := ([0,1,2].foldl (fun s i => s + v t i 0 * v t i 1 * v t i 2) 0) + v t 0 0 * v t 1 0 * v t 2 0 + v t 0 1 * v t 1 1 * v t 2 1 - v t 0 2 * v t 1 2 * v t 2 2
/-- **2. Fixed tables.** With any fixed table of signs the number (rows plus columns, the last column taken off) is at most 4, and 4 is reached. For the words it is 1 + 1 + 1 + 1 + 1 - (-1) = 6. -/
theorem tables_give_four : ((List.range 512).all fun t => decide (number t ≤ 4)) = true ∧ number 0 = 4 := by decide +kernel
end Square
#print axioms Square.the_words
#print axioms Square.tables_give_four
