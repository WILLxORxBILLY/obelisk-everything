import ObeliskV6.Bridges.DistinctionGroup
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Fintype.Prod
import Mathlib.Tactic.NormNum

/-!
The four projective directions modulo three, named as in v6.
A column divisible by three in both entries gets no label.
On unimodular integer frames all four columns get distinct labels.
-/
namespace Forcing.Universal.Residue

open ObeliskV6.Bridges.DistinctionGroup (Name onIs onBoth toG)
open ObeliskV6.Cocycles.Z2xZ2 (add)

abbrev F := ZMod 3
abbrev V := F × F

def colour (u : V) : Option Name :=
  if u.2 = 0 then (if u.1 = 0 then none else some .isNot)
  else if u.1 = 0 then some .is
  else if u.1 = u.2 then some .both
  else some .neither

theorem projective : ∀ u : V, colour (-u) = colour u := by decide +kernel

theorem names :
    colour (0,1) = some .is ∧ colour (1,0) = some .isNot ∧
    colour (1,1) = some .both ∧ colour (-1,1) = some .neither := by decide +kernel

/-- The candidates −1, 2 and 1/2 from the three ways of choosing the fixed pair. -/
theorem fourth :
    colour (-1,1) = some .neither ∧ colour (2,1) = some .neither ∧
    colour (1,2) = some .neither := by decide +kernel

/-- Reciprocal on every column, including the exchange of zero and infinity. -/
theorem reciprocal :
    ∀ u : V, colour (u.2,u.1) = (colour u).map onIs := by decide +kernel

/-- Negation on every column. -/
theorem negative :
    ∀ u : V, colour (-u.1,u.2) = (colour u).map onBoth := by decide +kernel

def det (u v : V) := u.1*v.2 - u.2*v.1

def complete (a b c d : Option Name) : Prop :=
  a ≠ none ∧ b ≠ none ∧ c ≠ none ∧ d ≠ none ∧
  a ≠ b ∧ a ≠ c ∧ a ≠ d ∧ b ≠ c ∧ b ≠ d ∧ c ≠ d

theorem frame : ∀ u v : V, det u v ≠ 0 ↔
    complete (colour u) (colour v) (colour (u+v)) (colour (u-v)) := by
  unfold complete
  decide +kernel

def reduce (u : ℤ × ℤ) : V := (u.1,u.2)
def label (u : ℤ × ℤ) := colour (reduce u)

theorem integer_frame (u v : ℤ × ℤ) :
    complete (label u) (label v) (label (u+v)) (label (u-v)) ↔
    ((u.1*v.2-u.2*v.1 : ℤ) : F) ≠ 0 := by
  have ha : reduce (u+v) = reduce u + reduce v := by simp [reduce]
  have hs : reduce (u-v) = reduce u - reduce v := by simp [reduce]
  unfold label
  rw [ha, hs, ← frame]
  simp [det, reduce]

theorem unimodular (u v : ℤ × ℤ) (h : u.1*v.2-u.2*v.1 = 1 ∨ u.1*v.2-u.2*v.1 = -1) :
    complete (label u) (label v) (label (u+v)) (label (u-v)) := by
  rw [integer_frame]
  rcases h with h | h <;> rw [h] <;> norm_num

/-- A Bézout certificate for a primitive column ensures it receives a label. -/
theorem primitive (u : ℤ × ℤ) (hu : ∃ a b : ℤ, a*u.1 + b*u.2 = 1) :
    label u ≠ none := by
  obtain ⟨a,b,h⟩ := hu
  have d : u.1 * (a : ℤ) - u.2 * (-b) = 1 := by
    rw [mul_neg, sub_neg_eq_add, mul_comm u.1, mul_comm u.2, h]
  exact (unimodular u (-b,a) (.inl d)).1

/-- The two lifts of any primitive rational port (opposite columns) agree. -/
theorem label_neg (u : ℤ × ℤ) : label (-u) = label u := by
  unfold label
  rw [show reduce (-u) = -reduce u by simp [reduce], projective]

theorem label_reciprocal (p q : ℤ) : label (q,p) = (label (p,q)).map onIs :=
  reciprocal (reduce (p,q))

theorem label_negative (p q : ℤ) : label (-p,q) = (label (p,q)).map onBoth := by
  simpa [label, reduce] using negative (reduce (p,q))

/-- Whenever a diamond is complete, its fourth charge is the fusion of
the other three. This uses exactly the name-to-charge assignment of v6. -/
theorem fusion : ∀ a b c d : Name,
    complete (some a) (some b) (some c) (some d) →
    add (add (toG a) (toG b)) (toG c) = toG d := by
  intro a b c d
  cases a <;> cases b <;> cases c <;> cases d <;> unfold complete <;> decide

#print axioms primitive
#print axioms label_neg
#print axioms label_reciprocal
#print axioms label_negative
#print axioms fusion
#print axioms projective
#print axioms names
#print axioms fourth
#print axioms reciprocal
#print axioms negative
#print axioms frame
#print axioms integer_frame
#print axioms unimodular

end Forcing.Universal.Residue
