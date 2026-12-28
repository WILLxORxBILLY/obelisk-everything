/-
BothLaws.lean -- F22's result does not depend on step 79's fork. Lean 4.15.0 core only. No `sorry`.
`every` and `noCopy` both end with the same things present: whatever a turn would make already has its meaning there.
-/
namespace BothLaws
variable {V : Type} [DecidableEq V] (add : V → V → V) (B : V → V → Bool)
def turn (a x : V) : V := if B a x then add x a else x
def noCopy (R : List V) (u v : V) : Bool := B u v && !(R.contains (add v u))
/-- when `noCopy` has nothing left to fire, the record is closed under every turn: the premise `closed` of
`TraceReading.under_a_law_that_performs_everything`, with X = "some item present has this meaning" -/
theorem stopped_is_closed (R : List V) (stop : ∀ u, u ∈ R → ∀ v, v ∈ R → noCopy add B R u v = false) :
    ∀ a, a ∈ R → ∀ y, y ∈ R → turn add B a y ∈ R := by
  intro a ha y hy
  have s := stop a ha y hy
  unfold turn; unfold noCopy at s
  cases k : B a y
  · simpa using hy
  · rw [k] at s
    simpa using s
#print axioms stopped_is_closed
end BothLaws
