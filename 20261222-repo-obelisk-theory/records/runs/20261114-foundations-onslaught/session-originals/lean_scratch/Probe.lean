import Mathlib

/-- probe: a (+,-,-,+) square has zero row and column sums -/
theorem probe (a b : ℝ) : (a - b) + (b - a) = 0 := by ring
#print axioms probe
