import SameAndOther
open SameAndOther
/-- what 0 and 1 make is 2; the only other thing that sees it is 4; 4 is not like 2, and nobody makes it -/
example : (∀ w, w ≠ 2 → fiveD 2 w = true → w = 4) ∧ (∃ k, fiveD 4 k ≠ fiveD 2 k) ∧ ∀ u v, fiveD u v = true → ¬ ∀ w, fiveD 4 w = !(fiveD u w || fiveD v w) := by decide
