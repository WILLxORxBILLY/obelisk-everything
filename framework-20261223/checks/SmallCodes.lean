/-! # Which questions each region recovers: [[4,2,2]], [[5,1,3]], and two glued pentagons

Agent-written, Dec 26, 2026. Lean 4.15.0 core only. Every statement is checked by the kernel
(`decide +kernel`); no `sorry`, no compiled evaluation.

A word on `n` cells is a pair of bit masks (x, z). `B` is the comparison (symplectic form).
`fibres` is Obelisk's test written out: worlds are the words on the lost region, the record is how a
world compares with each check, the question is how it compares with `l`. The question must be
constant on every fibre. `rep` is operator reconstruction: some product of `l` with checks lives on
the kept region. -/
namespace SmallCodes
abbrev W := Nat × Nat

def par (n : Nat) : Bool := (List.range 10).foldl (fun b i => b ^^ n.testBit i) false
def B (a b : W) : Bool := par (a.1 &&& b.2) ^^ par (a.2 &&& b.1)
def mul (a b : W) : W := (a.1 ^^^ b.1, a.2 ^^^ b.2)
def span : List W → List W
  | [] => [(0, 0)]
  | g :: gs => let s := span gs; s ++ s.map (mul g)
/-- all submasks of a mask, bit by bit -/
def subs (m n : Nat) : List Nat :=
  (List.range n).foldl (fun l i => if m.testBit i then l ++ l.map (· ||| (1 <<< i)) else l) [0]
/-- all words on the region with mask `m` -/
def words (m n : Nat) : List W := (subs m n).flatMap fun x => (subs m n).map fun z => (x, z)
def size (m n : Nat) : Nat := ((List.range n).filter m.testBit).length

/-- the record: how `e` compares with each check, packed as a number -/
def syn (chk : List W) (e : W) : Nat := chk.foldl (fun r s => 2 * r + (B s e).toNat) 0

/-- **The recovery test.** For each value of the record, no two worlds with that value give different
answers to `l`. -/
def fibres (chk : List W) (n A : Nat) (l : W) : Bool :=
  let lost := words ((2 ^ n - 1) ^^^ A) n
  let yes := lost.filter (fun e => B l e)
  let no := lost.filter (fun e => !B l e)
  let ry := (yes.map (syn chk)).eraseDups
  let rn := (no.map (syn chk)).eraseDups
  ry.all fun r => !rn.contains r

/-- **Reconstruction.** Some product of `l` with checks lives on `A`. -/
def rep (chk : List W) (n A : Nat) (l : W) : Bool :=
  (span chk).any fun s => let m := mul l s; ((m.1 ||| m.2) &&& ((2 ^ n - 1) ^^^ A)) == 0

/-! ## [[5,1,3]] -/
def chk5 : List W := [(9, 6), (18, 12), (5, 24), (10, 17)]
def X5 : W := (31, 0)
def Z5 : W := (0, 31)

theorem five_checks : (chk5.all fun s => chk5.all fun t => !B s t) = true ∧
    (chk5.all fun s => !B s X5 && !B s Z5) = true ∧ B X5 Z5 = true := by decide +kernel

/-- On all 32 regions the two tests agree, and both say yes exactly when at least 3 cells are kept. -/
theorem five_recovery : ((List.range 32).all fun A => [X5, Z5, mul X5 Z5].all fun l =>
    (fibres chk5 5 A l == rep chk5 5 A l) && (rep chk5 5 A l == decide (3 ≤ size A 5))) = true := by
  decide +kernel

/-! ## [[4,2,2]] -/
def chk4 : List W := [(15, 0), (0, 15)]
def log4 : List W := (span [(3, 0), (0, 5), (5, 0), (0, 3)])

theorem four_recovery : ((List.range 16).all fun A => log4.all fun l =>
    fibres chk4 4 A l == rep chk4 4 A l) = true := by decide +kernel

/-- Every pair of cells recovers exactly four of the sixteen questions, and those four are silent to
each other: a pair recovers two classical bits and no pair that is other. -/
theorem four_pairs_are_classical : ((List.range 16).all fun A => size A 4 != 2 ||
    (let g := log4.filter (rep chk4 4 A);
     g.length == 4 && g.all fun a => g.all fun b => !B a b)) = true := by decide +kernel

/-! ## Two pentagons glued on one leg: 8 cells, 2 questions-pairs -/
def chk8 : List W := [(9, 6), (15, 9), (68, 51), (212, 83), (240, 144), (170, 17)]
def L1 : W := (11, 3)
def M1 : W := (12, 1)
def L2 : W := (244, 3)
def M2 : W := (106, 1)
def tile1 : List W := [L1, M1, mul L1 M1]
def tile2 : List W := [L2, M2, mul L2 M2]

theorem eight_checks : (chk8.all fun s => chk8.all fun t => !B s t) = true ∧
    (chk8.all fun s => [L1, M1, L2, M2].all fun l => !B s l) = true ∧
    B L1 M1 = true ∧ B L2 M2 = true ∧ B L1 L2 = false ∧ B L1 M2 = false ∧ B M1 L2 = false ∧
    B M1 M2 = false := by decide +kernel

def inA (A : Nat) : Nat := size (A &&& 15) 4
def inB (A : Nat) : Nat := size (A >>> 4) 4
/-- the wedge read off the picture: a pentagon is inside when 3 of its 5 legs are, and a pentagon that
is inside lends its shared leg to the other -/
def wedge1 (A : Nat) : Bool := decide (3 ≤ inA A) || (decide (3 ≤ inB A) && decide (2 ≤ inA A))
def wedge2 (A : Nat) : Bool := decide (3 ≤ inB A) || (decide (3 ≤ inA A) && decide (2 ≤ inB A))

/-- On all 256 regions, a pentagon's question pair is recoverable exactly when the picture says the
pentagon is in the wedge; and no single question of a pentagon is recoverable without the others. -/
theorem eight_wedge : ((List.range 256).all fun A =>
    (tile1.all fun l => rep chk8 8 A l == wedge1 A) &&
    (tile2.all fun l => rep chk8 8 A l == wedge2 A)) = true := by decide +kernel

/-- With two legs kept on each pentagon, neither pentagon's question is recoverable, but four joint
questions are, and they are silent to each other. -/
theorem eight_joint : ((List.range 256).all fun A => inA A != 2 || inB A != 2 ||
    (let g := (span [L1, M1, L2, M2]).filter (rep chk8 8 A);
     g.length == 4 && (g.all fun a => g.all fun b => !B a b) &&
     !(tile1 ++ tile2).any (rep chk8 8 A))) = true := by decide +kernel

end SmallCodes
#print axioms SmallCodes.five_recovery
#print axioms SmallCodes.four_recovery
#print axioms SmallCodes.four_pairs_are_classical
#print axioms SmallCodes.eight_wedge
#print axioms SmallCodes.eight_joint
