import ObeliskV6.Bridges.Games.ThreeCellBoundaries

/-!
Finite certificates over the actual Obelisk list at b52ee00.
Boundary numbers are one-based, including in the adaptive strategy.
A word is the six-bit number used by Games.ThreeCellBoundaries.
The exact lower bounds are separate arguments. The search over nine
fixed questions is reproduced in hidden_line.py.
-/
namespace HiddenLine
open ObeliskV6.Bridges.Games.ThreeCellBoundaries
set_option maxRecDepth 12000
set_option maxHeartbeats 6000000

def masks : List (List Nat) := boundaries.map (fun x => x.1)
def candidates : List Nat := ((List.range 64).drop 1).filter (fun x => !q3 x)
def ids : List Nat := (List.range 30).map (· + 1)
def test (i x : Nat) : Bool := (masks[i-1]?.getD []).contains x
def six (x : Nat) := ids.filter fun i => test i x
def side : List Nat := [1,5,6,9,10,13,14,15,16,17,18,19,20,21,22]
def common (i j : Nat) : Nat :=
  ((masks[i-1]?.getD []).filter fun x => test j x).length

theorem exactList : candidates = [1,2,3,4,5,6,7,8,10,12,14,16,17,20,21,24,27,28,31,32,33,34,35,40,42,45,47,48,49,54,55,56,59,61,62] := by decide +kernel

def verifySix (x : Nat) : Bool :=
  let g := six x
  g.length == 6 && (g.filter (side.contains ·)).length == 3 &&
  g.all fun i => g.all fun j =>
    (common i j == 4) == (side.contains i != side.contains j)

theorem hidden_line :
    candidates.length = 35 ∧ candidates.all verifySix = true ∧
    (candidates.map six).eraseDups.length = 35 := by decide +kernel

def outside (x : Nat) := ids.filter fun i => !(test i x)
def fibres (x : Nat) : Bool :=
  let g := six x
  let h := outside x
  (h.all fun i => (g.filter fun j => common i j == 4).length == 1) &&
  (g.all fun j => (h.filter fun i => common i j == 4).length == 4)

theorem six_fibres : candidates.all fibres = true := by decide +kernel

def ten : List Nat := [19,17,16,15,13,10,9,6,5,1]
def signature (x : Nat) := ten.filter (fun i => test i x)
def classes (k : Nat) := (candidates.filter fun x => (signature x).length == k).length
theorem ten_edges :
    ten.length = 10 ∧ (candidates.map signature).eraseDups.length = 35 ∧
    (classes 1, classes 2, classes 3) = (10, 15, 10) := by decide +kernel

inductive Plan where
| answer (x : Nat)
| ask (i : Nat) (yes no : Plan)
def plan : Plan := (.ask 1 (.ask 2 (.ask 3 (.answer 1) (.ask 7 (.answer 2) (.answer 3))) (.ask 3 (.ask 7 (.answer 4) (.answer 5)) (.ask 7 (.answer 6) (.answer 7)))) (.ask 23 (.ask 5 (.ask 2 (.answer 32) (.ask 3 (.answer 16) (.answer 48))) (.ask 9 (.ask 7 (.answer 8) (.answer 40)) (.ask 11 (.answer 24) (.answer 56)))) (.ask 6 (.ask 24 (.ask 2 (.answer 34) (.ask 3 (.answer 20) (.answer 54))) (.ask 2 (.answer 35) (.ask 3 (.answer 21) (.answer 55)))) (.ask 25 (.ask 16 (.ask 3 (.answer 17) (.ask 7 (.answer 10) (.answer 27))) (.ask 4 (.answer 49) (.ask 8 (.answer 42) (.answer 59)))) (.ask 10 (.ask 7 (.ask 15 (.answer 12) (.answer 14)) (.ask 2 (.answer 33) (.ask 17 (.answer 45) (.answer 47)))) (.ask 11 (.ask 15 (.answer 28) (.answer 31)) (.ask 17 (.answer 61) (.answer 62))))))))

def run (x : Nat) : Plan → Nat
 | .answer z => z
 | .ask i y n => if test i x then run x y else run x n

def depth : Plan → Nat
 | .answer _ => 0
 | .ask _ y n => 1 + max (depth y) (depth n)

def legal : Plan → Bool
 | .answer x => candidates.contains x
 | .ask i y n => ids.contains i && legal y && legal n

theorem eight_questions :
    legal plan = true ∧ depth plan = 8 ∧
    (candidates.all fun x => run x plan == x) = true := by decide +kernel

theorem two_families :
    ids.all (fun i => (masks[i-1]?.getD []).length == 8 &&
      ids.all fun j => i == j || side.contains i != side.contains j ||
        common i j == 2) = true := by decide +kernel

#print axioms hidden_line
#print axioms six_fibres
#print axioms ten_edges
#print axioms eight_questions
#print axioms two_families
end HiddenLine


namespace HiddenLine
open ObeliskV6.Bridges.Games.ThreeCellBoundaries
set_option maxRecDepth 12000
set_option maxHeartbeats 6000000

/-- By defect_iff_entangled these are precisely the boundaries where
    all classical strategies fail to win all seven questions. -/
def bad := ids.filter (fun i => entangled3 (masks[i-1]?.getD []))
def isolatedFromBad (x : Nat) : Bool := !(bad.any fun j => test j x)
def recovered := candidates.filter isolatedFromBad
def partners (x : Nat) := recovered.filter fun y => !((six x).any fun i => test i y)
def defectiveNeighbors (i : Nat) := bad.filter fun j => common i j == 4

theorem tetrahedron :
    bad = [12,14,18,20,21,22,26,28,29,30] ∧
    bad.map defectiveNeighbors =
      [[14,18,20],[12,26,29],[12,28,29],[12,26,28],[26,28,29],
       [30],[14,20,21],[18,20,21],[14,18,21],[22]] ∧
    recovered = [1,2,4,8,16,32] ∧
    recovered.map partners = [[8],[16],[32],[1],[2],[4]] ∧
    (side.filter (fun i => !(bad.contains i))).reverse = ten := by decide +kernel

#print axioms tetrahedron
end HiddenLine

namespace HiddenLine
/- The moving case of the one-sign calculation for conjugation U.
   j denotes the signed operator W_v. The last hypothesis expresses a
   lift sending x to either j x or its negative. The two equations for
   negation are the ordinary laws for signed matrix multiplication. -/
theorem one_sign {G : Type} (mul : G → G → G) (neg U : G → G)
    (prod : ∀ a b, U (mul a b) = mul (U a) (U b))
    (signed : ∀ a, U (neg a) = neg (U a))
    (twice : ∀ a, neg (neg a) = a)
    (left : ∀ a b, mul (neg a) b = neg (mul a b))
    (right : ∀ a b, mul a (neg b) = neg (mul a b))
    (j x : G) (sq : mul j (mul j x) = neg x)
    (moves : U x = mul j x ∨ U x = neg (mul j x)) :
    (U j = j → U (U x) = neg x) ∧
    (U j = neg j → U (U x) = x) := by
  constructor <;> intro h <;> cases moves with
  | inl ha => rw [ha, prod, h, ha]; simp only [left, sq, twice]
  | inr ha => rw [ha, signed, prod, h, ha]; simp only [left, right, sq, twice]

theorem fixed_sign {G : Type} (neg U : G → G)
    (signed : ∀ a, U (neg a) = neg (U a)) (twice : ∀ a, neg (neg a) = a)
    (x : G) (fix : U x = x ∨ U x = neg x) : U (U x) = x := by
  cases fix with
  | inl h => rw [h,h]
  | inr h => rw [h, signed, h, twice]

#print axioms one_sign
#print axioms fixed_sign
end HiddenLine

namespace HiddenLine
open ObeliskV6.Bridges.Games.ThreeCellBoundaries
set_option maxRecDepth 12000
set_option maxHeartbeats 8000000

def polar (x y : Nat) := xor (xor (q3 x) (q3 y)) (q3 (x ^^^ y))
def swaps := (List.range 64).filter q3
def away (v : Nat) := swaps.filter (fun w => w != v && !polar v w)
def survivors (v : Nat) := (List.range 64).filter fun a =>
    (away v).all (fun w => !polar a w)

/-- The finite annihilator step in the locality argument. -/
theorem disjoint_exchange :
    swaps.length = 28 ∧ swaps.all (fun v =>
      (away v).length == 15 && survivors v == [0,v]) = true := by
  decide +kernel
#print axioms disjoint_exchange
end HiddenLine
