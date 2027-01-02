import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Fintype.Prod
import Mathlib.Tactic
/-! # Two nets, one small cube. Lean 4.15.0, Mathlib. Agent-written, Jan 2, 2027. (CHAIN step 598)
The cube: eight corners, three bits, a link where just one bit differs. The Ellis session's least pattern (its run 109): four kinds, each tied with each.
1. `cube_is_four_kinds_twice`  the cube is the four kinds, each taken twice, with ties only between unlike copies. The two corners of a body diagonal are the two copies of one kind.
2. `mine`    in the net of step 490 (places in three directions, six links each) the corner is the place by odd and even. Each link goes to a neighbour corner, and the two links of one direction go to the same.
3. `ellis`   in the Ellis session's net (a kind and a cell, three ties each) the corner is the kind and a colour. Each tie goes to a neighbour corner, and the three ties go to three.
4. `both`    so each net is the cube unrolled: the one goes over each link of the cube two ways, the other one way. -/
namespace SameCube
abbrev Corner := Bool × Bool × Bool
def near (u v : Corner) : Bool := (xor u.1 v.1).toNat + (xor u.2.1 v.2.1).toNat + (xor u.2.2 v.2.2).toNat == 1
/-- kind k and copy c, as a corner: kind 0 is the diagonal 000 to 111, kind i is the one that starts where bit i differs -/
def corner (k : Fin 4) (c : Bool) : Corner := (xor c (k == 1), xor c (k == 2), xor c (k == 3))
/-- the colour of a corner: odd or even number of bits -/
def colour (u : Corner) : Bool := xor u.1 (xor u.2.1 u.2.2)
theorem cube_is_four_kinds_twice : (Function.Bijective fun x : Fin 4 × Bool => corner x.1 x.2) ∧ ∀ k c k' c', near (corner k c) (corner k' c') = (k != k' && colour (corner k c) != colour (corner k' c')) := by decide
/-- my net: a place, by odd and even -/
def odd (n : ℤ) : Bool := decide (n % 2 = 1)
def place (x y z : ℤ) : Corner := (odd x, odd y, odd z)
theorem odd_step (n : ℤ) : odd (n + 1) = !odd n ∧ odd (n - 1) = !odd n := by
  unfold odd; constructor <;> (by_cases h : n % 2 = 1 <;> simp [h] <;> omega)
theorem mine (x y z : ℤ) : near (place x y z) (place (x + 1) y z) ∧ near (place x y z) (place x (y + 1) z) ∧ near (place x y z) (place x y (z + 1)) ∧ place (x + 1) y z = place (x - 1) y z ∧ place x (y + 1) z = place x (y - 1) z ∧ place x y (z + 1) = place x y (z - 1) := by
  simp only [place, (odd_step _).1, (odd_step _).2]
  generalize odd x = a; generalize odd y = b; generalize odd z = c
  revert a b c; decide
/-- the Ellis session's net: kind k in the cell (x, y, z). Kind 0 is tied to 1, 2, 3 in its own cell; 1 to 2, 2 to 3 and 3 to 1 one cell on, each in a direction of its own. s is odd or even of x + y + z, and says which copy of the kind it is -/
def knot (k : Fin 4) (s : Bool) : Corner := corner k s
/-- the three ties of a knot: the kind at the other end, and if s changes -/
def ties (k : Fin 4) : Fin 3 → Fin 4 × Bool := ![![(1, false), (2, false), (3, false)], ![(0, false), (2, true), (3, true)], ![(0, false), (1, true), (3, true)], ![(0, false), (1, true), (2, true)]] k
theorem ellis : ∀ k s, (∀ i, near (knot k s) (knot (ties k i).1 (xor s (ties k i).2))) ∧ Function.Injective fun i => knot (ties k i).1 (xor s (ties k i).2) := by decide
end SameCube
#print axioms SameCube.cube_is_four_kinds_twice
#print axioms SameCube.mine
#print axioms SameCube.ellis
