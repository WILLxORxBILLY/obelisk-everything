/-
CoherentSource.lean -- what decides whether two enacted contacts commute, and which sources can carry the coherent phase bit. Lean 4.15.0 core only. No `sorry`. Imports WhatComesOut.
Agent-written, Jan 1, 2027 (Maldacena session). Step 232, for the joint handoff 20f037ea1 (lane claude/obelisk-framework-walkthrough, checkpoint ff000d232).
The two coherent-contact proofs (32e210f9) lift a contact x, y to u = (a x + b y)/sqrt 2 and show: two such lifts on four independent parents commute up to a scalar just when the four cross comparisons are all alike (all silent: they commute; all other: they anticommute; mixed: no scalar relation).
1. `cross_sum` (any world): what x, y make, against what z, w make, is the sum of the four cross comparisons. So `other_forces_mixed`: if the two made things are other, the cross comparisons are not all alike, whatever the parents.
2. On the world of two pairs and one link (all 15 things; step 224), `same_made_three_classes`: the same two made things 1 and 4 come from independent parents whose cross comparisons are all silent, all other, or mixed. So what two contacts made does not decide how their lifts compose: the parents do.
3. `pairs_alone_no_chart`: in the world of two pairs alone (six things), no three independent things are other to each other. So every chart of independent things that are all other has at most two marks, one contact: by the cover theorem no coherent phase bit. `linked_chart4`, `linked_chart6`: one link (two links) gives a chart of four (six).
-/
import WhatComesOut
namespace CoherentSource
open WhatComesOut
variable {U : Type} {E : U → U → Bool}
/-- **What two contacts make, compared, is the sum of the four cross comparisons.** -/
theorem cross_sum (F : Frame E) {x y z w c d : U} (hc : Sum E x y c) (hd : Sum E z w d) :
    E c d = xor (xor (E x z) (E x w)) (xor (E y z) (E y w)) := by
  rw [hc d, F.sym x d, F.sym y d, hd x, hd y, F.sym z x, F.sym w x, F.sym z y, F.sym w y]
/-- all four alike -/
def Alike4 (a b c d : Bool) : Prop := a = b ∧ b = c ∧ c = d
/-- **If the two made things are other, the cross comparisons are mixed.** -/
theorem other_forces_mixed (F : Frame E) {x y z w c d : U} (hc : Sum E x y c) (hd : Sum E z w d) (o : E c d = true) :
    ¬ Alike4 (E x z) (E x w) (E y z) (E y w) := fun ⟨h1, h2, h3⟩ => by
  rw [cross_sum F hc hd, h1, h2, h3] at o; cases k : E y w <;> rw [k] at o <;> cases o
/-! ## The concrete worlds: things are vectors of bits, pairs (bits 0, 1), (2, 3), (4, 5) -/
/-- the usual form on m pairs -/
def Bm (m : Nat) (u v : Nat) : Bool := (List.range m).foldl (fun acc i => xor acc (xor (u.testBit (2*i) && v.testBit (2*i+1)) (u.testBit (2*i+1) && v.testBit (2*i)))) false
/-- no nonempty part of the list adds up to nothing -/
def indep : List Nat → Bool
  | [] => true
  | v :: l => indep l && (subsums l).all (fun s => s != v)
where subsums : List Nat → List Nat
  | [] => [0]
  | v :: l => subsums l ++ (subsums l).map (· ^^^ v)
def pairwiseOther (m : Nat) : List Nat → Bool
  | [] => true
  | v :: l => l.all (fun w => Bm m v w) && pairwiseOther m l
/-- a contact x, y with made thing e: x + y = e and x other to y -/
def contact (m e x y : Nat) : Bool := (x ^^^ y == e) && Bm m x y
def cross (m x y z w : Nat) : List Bool := [Bm m x z, Bm m x w, Bm m y z, Bm m y w]
/-- **Same made things, three classes.** -/
theorem same_made_three_classes :
    (contact 2 1 2 3 && contact 2 4 8 12 && indep [2, 3, 8, 12] && cross 2 2 3 8 12 == [false, false, false, false]) = true ∧
    (contact 2 1 2 3 && contact 2 4 13 9 && indep [2, 3, 13, 9] && cross 2 2 3 13 9 == [true, true, true, true]) = true ∧
    (contact 2 1 2 3 && contact 2 4 15 11 && indep [2, 3, 15, 11] && cross 2 2 3 15 11 == [true, true, false, false]) = true ∧
    Bm 2 1 4 = false := by decide
/-- the six things that two pairs make alone, and the fifteen with one link -/
def alone : List Nat := [1, 2, 3, 4, 8, 12]
def closed (m : Nat) (W : List Nat) : Bool := W.all fun u => W.all fun v => !Bm m u v || W.contains (u ^^^ v)
/-- **Pairs alone: a world, and no three independent things in it are other to each other.** (1, 2 and 3 are, but 3 = 1 + 2.) -/
theorem pairs_alone_no_chart : closed 2 alone = true ∧
    (alone.all fun a => alone.all fun b => alone.all fun c => !(indep [a, b, c] && Bm 2 a b && Bm 2 a c && Bm 2 b c)) = true := by decide
/-- **One link: a chart of four.** -/
theorem linked_chart4 : (indep [1, 2, 7, 11] && pairwiseOther 2 [1, 2, 7, 11]) = true := by decide
/-- **Two links, three pairs: a chart of six.** -/
theorem linked_chart6 : (indep [1, 2, 7, 11, 31, 47] && pairwiseOther 3 [1, 2, 7, 11, 31, 47]) = true := by decide
#print axioms cross_sum
#print axioms other_forces_mixed
#print axioms same_made_three_classes
#print axioms pairs_alone_no_chart
#print axioms linked_chart4
#print axioms linked_chart6
end CoherentSource
