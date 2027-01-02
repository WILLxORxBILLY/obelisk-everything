import Whole
namespace Cancel
open Whole
open Finite (Item)
def xy : Item := .made Finite.X Finite.Y
def yx : Item := .made Finite.Y Finite.X
/-- one new thing always changes the whole, but two new things of one meaning, made at once, do not: they cancel -/
theorem two_at_once_cancel : whole ([Finite.X, Finite.Y] ++ [xy]) ≠ whole [Finite.X, Finite.Y] ∧ whole ([Finite.X, Finite.Y] ++ [xy, yx]) = whole [Finite.X, Finite.Y] := by decide
/-- the whole does come back to an earlier value, one new thing at a time -/
theorem comes_back : whole [Finite.X, Finite.Y] = whole [Finite.X, Finite.Y, xy, yx] := by decide
#print axioms two_at_once_cancel
end Cancel
