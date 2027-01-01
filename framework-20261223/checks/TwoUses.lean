/-
TwoUses.lean -- the barrier for two or more uses of x. Lean 4.15.0 core only. No `sorry`. Imports ActsBill.
Agent-written, Jan 1, 2027 (Maldacena session). Step 260: step 240's open item, a comparing that uses x two or more times.
`few_answers`: a comparing whose two trees use x u times in all depends on at most (turns + 2 - u) of x's answers (with
`ActsBill.factor`). So with two uses it depends on at most as many answers as it has turns. A function of n answers has degree
at most n, so the degree bound (products at least degree - 1) and the bound by flats (at least n minus the largest flat on which
it is plain) never show more than turns - 1 products: no countermodel to "products at most turns" can be shown that way.
The upper bounds (2 turns, 4 turns - 1) are built and checked in `TwoUsesScan.py`.
-/
import ActsBill
namespace TwoUses
open WhatComesOut PaidStep ActsBill
variable {U : Type}
/-- **Answers used = turns + 2 - uses of x**, for the two trees of a comparing. -/
theorem answers_used (a b : Act U) : (fixeds a ++ fixeds b).length + (xs a + xs b) = turns a + turns b + 2 := by
  have := leaves a; have := leaves b; simp only [List.length_append]; omega
/-- **Two uses or more: at most as many answers as turns.** -/
theorem few_answers (a b : Act U) (h : 2 ≤ xs a + xs b) : (fixeds a ++ fixeds b).length ≤ turns a + turns b := by
  have := answers_used a b; omega
/-- and in general, u uses: at most turns + 2 - u -/
theorem answers_le (a b : Act U) (u : Nat) (h : u ≤ xs a + xs b) : (fixeds a ++ fixeds b).length + u ≤ turns a + turns b + 2 := by
  have := answers_used a b; omega
#print axioms answers_used
#print axioms few_answers
#print axioms answers_le
end TwoUses
