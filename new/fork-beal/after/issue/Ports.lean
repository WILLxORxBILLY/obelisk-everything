import Init

/- Report 13. Rectangle test for both the value and the movement receipt.
   See PORTS.md for the affine extension, elimination and uniform compiler.
   Independently checked fixed words from Blueprint 12, Rails.lean. -/
namespace IssuedPorts
set_option autoImplicit false
set_option maxRecDepth 5000
set_option maxHeartbeats 4000000

variable {V : Type} (f : V → V → V)
def small (a b c d : V) : Prop :=
  (a=b ∨ a=c ∨ b=c) ∧ (a=b ∨ a=d ∨ b=d) ∧
  (a=c ∨ a=d ∨ c=d) ∧ (b=c ∨ b=d ∨ c=d)

/-- A full actor by recipient rectangle. The equal/unequal comparisons at
    the bottom are the changes to the recipient on the actual instructions. -/
theorem rectangle (undo : ∀ a x, f a (f a x) = x) (i j x y : V)
    (s : small (f i x) (f i y) (f j x) (f j y)) :
    ((f i x = f j x ∧ f i y = f j y) ∨ (f i x = f j y ∧ f i y = f j x)) ∧
    ((f i x ≠ x ↔ f i y ≠ y) ↔ (f j x ≠ x ↔ f j y ≠ y)) ∨
    (x = y ∧ f i x = f i y ∧ f j x = f j y ∧
      ((f i x ≠ x ↔ f i y ≠ y) ↔ (f j x ≠ x ↔ f j y ≠ y))) := by
  unfold small at s
  have a := undo i x
  have b := undo i y
  have c := undo j x
  have d := undo j y
  grind

/-- A pair that is legal to repeat leaves no evidence of the repetition
    on the target slot. This says nothing about retaining a separate log. -/
theorem erased (undo : ∀ a x, f a (f a x) = x) (a x : V) {R : Type} (r : V → R) :
    r (f a (f a x)) = r x := by rw [undo]

/- Adjacent hyperbolic pairs in four bits. -/
def pair (a b : Nat) : Bool :=
  ((a.testBit 0 && b.testBit 1) ^^ (a.testBit 1 && b.testBit 0)) ^^
  ((a.testBit 2 && b.testBit 3) ^^ (a.testBit 3 && b.testBit 2))
def turn (a b : Nat) : Nat := if pair a b then a ^^^ b else b
def signal (x : Bool) : Nat := if x then 2 else 1
def run (actors : List Nat) (start : Nat) := actors.foldl (fun v a => turn a v) start
def inv (x : Nat) := [x,3,5,x,5,x]
def mul (x y : Nat) := [3,x,5,y,5,8,5,x,5,y,3,8,5]
def levels (actors : Nat → Nat → List Nat) : List Nat :=
  let words := [actors 1 1, actors 1 2, actors 2 1, actors 2 2]
  (List.range ((actors 1 1).length + 1)).map fun k =>
    (words.map fun w => run (w.take k) 1).eraseDups.length

theorem unary (b : Bool) :
    let w := inv (signal b)
    run w 1 = signal (!b) ∧ run w.reverse (signal (!b)) = 1 := by
  cases b <;> decide
theorem binary (b c : Bool) :
    let w := mul (signal b) (signal c)
    run w 1 = signal (b && c) ∧ run w.reverse (signal (b && c)) = 1 := by
  cases b <;> cases c <;> decide
theorem probe (b : Bool) :
    let a := signal b
    (turn a 1 ≠ 1 ↔ b = true) ∧ turn a (turn a 1) = 1 := by
  cases b <;> decide
theorem peaks :
    (levels (fun x _ => inv x)).foldl max 0 = 2 ∧
    (levels mul).foldl max 0 = 3 := by decide
#print axioms rectangle
#print axioms erased
#print axioms unary
#print axioms binary
#print axioms probe
#print axioms peaks
end IssuedPorts

namespace IssuedPorts
/-- One potentially nonempty branch per actually occupied projected cell.
    The choice of which cell has zero successful mass is not algorithmic. -/
inductive Survive : Nat → Nat → Prop where
  | leaf : Survive 0 1
  | prune {d : Nat} : Survive d 0
  | fork {d i j k : Nat} (a : Survive d i) (b : Survive d j) (c : Survive d k) :
      Survive (d+1) (i+j+k)

theorem residual {d count : Nat} (r : Survive d count) : count ≤ 3 ^ d := by
  induction r with
  | leaf => simp
  | prune => exact Nat.zero_le _
  | @fork d i j k _ _ _ a b c =>
    rw [Nat.pow_succ]
    omega

/-- A half-dense support cannot vanish into all depth-three frontiers
    if a single two-valued class covers it. We scale every mass by 64. -/
theorem positive {all seen missing : Nat} (nonempty : 0 < all)
    (dense : 32*all ≤ seen+missing) (small : missing ≤ 3^3*all) : 0 < seen := by
  omega

/-- Once the union of affine leaves has room for at most half the required
    acceptances, the remaining ones must be carried by the cover. -/
theorem cover {capacity leaves K left : Nat} (few : 2*leaves ≤ capacity)
    (total : capacity ≤ leaves + left) {d block : Nat}
    (tail : left ≤ K * (3^d * block)) : capacity ≤ 2 * (K * (3^d * block)) := by
  omega
#print axioms residual
#print axioms positive
#print axioms cover
end IssuedPorts
