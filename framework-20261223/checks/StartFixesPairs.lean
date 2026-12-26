/-! # Step 56: the firing rule never adds a direction; the start fixes how many pairs there are
Framework session, Dec 26. Lean 4.15.0 core.

Under Billy's decisions (steps 51–54), a performed comparison of x and y adds an item with profile
x + y, and only when B(x, y) = 1. That is `.obl`'s `produce(x, y) = B(x, y)(x + y)`.
* `reach_in_span` (every frame): everything the process ever reaches lies in the XOR span of its start.
  The start lies in what is reached, so the two spans are equal: the frame the process lives in, and so
  the number of other pairs, is fixed by the start and never by the process.
* `first_pair_world`: from step 1's one supplied other pair, the reachable meanings are exactly the
  three nonzero profiles of that pair, for ever.
* `five_fill_two_pairs`: on two pairs, a mutually other start of five meets every one of the
  15 nonzero meanings after one round of firing.
-/
namespace StartFixesPairs

section AllFrames
variable {V : Type} (add : V → V → V) (zero : V) (B : V → V → Bool) (start : V → Prop)

/-- what firing reaches: the start, and x + y for every reached pair with B(x, y) = 1 -/
inductive Reach : V → Prop
  | base {v} : start v → Reach v
  | fire {x y} : Reach x → Reach y → B x y = true → Reach (add x y)

/-- the XOR span of the start -/
inductive InSpan : V → Prop
  | base {v} : start v → InSpan v
  | zero : InSpan zero
  | sum {x y} : InSpan x → InSpan y → InSpan (add x y)

theorem reach_in_span : ∀ v, Reach add B start v → InSpan add zero start v := by
  intro v h
  induction h with
  | base hs => exact InSpan.base hs
  | fire _ _ _ ih1 ih2 => exact InSpan.sum ih1 ih2

theorem start_in_reach : ∀ v, start v → Reach add B start v := fun _ hs => Reach.base hs
end AllFrames

/-! Finite frames: profiles as bit masks; two pairs = ports (0,1) and (2,3). -/
def bit (w i : Nat) : Nat := (w >>> i) % 2
def B2 (x y : Nat) : Bool :=
  (bit x 0 * bit y 1 + bit x 1 * bit y 0 + bit x 2 * bit y 3 + bit x 3 * bit y 2) % 2 == 1
/-- one round of firing on a finite set of meanings -/
def round (S : List Nat) : List Nat :=
  (S ++ S.flatMap fun x => (S.filter fun y => B2 x y).map fun y => x ^^^ y).eraseDups
def rounds : Nat → List Nat → List Nat
  | 0, S => S
  | n + 1, S => rounds n (round S)
def sameSet (S T : List Nat) : Bool := S.all T.contains && T.all S.contains

/-- step 1's supplied pair {a, b} (masks 1, 2): ten rounds later the world is still {a, b, a + b} -/
theorem first_pair_world : sameSet (rounds 10 [1, 2]) [1, 2, 3] = true := by decide
/-- a mutually other five on two pairs: X₁, Z₁, Y₁X₂, Y₁Z₂, Y₁Y₂ -/
def five : List Nat := [1, 2, 7, 11, 15]
theorem five_mutually_other : five.all (fun x => five.all fun y => x == y || B2 x y) = true := by decide
theorem five_fill_two_pairs : sameSet (round five) ((List.range 16).drop 1) = true := by decide
/-- and from the first pair alone, nothing outside it ever appears, at any round count up to 10 -/
theorem first_pair_closed_rounds : (List.range 11).all (fun n => (rounds n [1, 2]).all (· < 4)) = true := by decide
end StartFixesPairs
#print axioms StartFixesPairs.reach_in_span
#print axioms StartFixesPairs.first_pair_world
#print axioms StartFixesPairs.five_fill_two_pairs
