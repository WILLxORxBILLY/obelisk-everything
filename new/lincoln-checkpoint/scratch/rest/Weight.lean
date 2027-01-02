/- A countermodel to check against step 374's `one_weight`, as relayed: "start from any pull f(w); ask that news is balanced in every
act of two things that keeps number and sum of ways; then f is one number". Lean 4.15.0, core only.
f(w) = 1 + w (ways w in one direction) is balanced in every such act, since the sum of the ways is kept, and it is not one number.
So "f is one number" also needs f(w) = f(-w) (the law alike for a way and its opposite), or an act that rules out the part b·w. -/
def f (w : Int) : Int := 1 + w
theorem balanced_in_every_act (w1 w2 v1 v2 : Int) (keeps : w1 + w2 = v1 + v2) : f w1 + f w2 = f v1 + f v2 := by
  simp only [f]; omega
theorem not_one_number : f 1 ≠ f 0 := by decide
theorem opposite_kills_it (g : Int → Int) (both : ∀ w, g w = g (-w)) (bal : ∀ w1 w2 v1 v2 : Int, w1 + w2 = v1 + v2 → g w1 + g w2 = g v1 + g v2) :
    g 1 = g 0 := by
  have h := bal 1 (-1) 0 0 (by decide); rw [← both 1] at h; omega
#print axioms balanced_in_every_act
#print axioms opposite_kills_it
