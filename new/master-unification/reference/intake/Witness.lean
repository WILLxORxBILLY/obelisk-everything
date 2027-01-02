-- Rational component inequalities for the all-real argument in COST.md.
theorem cubic (a : Rat) (h0 : 0 ≤ a) (h1 : a ≤ 1) :
    37 * (a*a*a) ≤ 30*(a*a) + 5*(a*a*a*a) + 2*(a*a*a*a*a*a) := by
  have h : 0 ≤ a*a*(1-a)*(30-7*a-2*a*a-2*a*a*a) := by
    have bound (x : Rat) (le : x ≤ 1) : x*a ≤ 1 := by
      have y := Rat.mul_le_mul_of_nonneg_right le h0
      grind
    have h2 : a*a ≤ 1 := bound a h1
    have h3 : a*a*a ≤ 1 := bound (a*a) h2
    have k : 0 ≤ 30-7*a-2*a*a-2*a*a*a := by grind
    have l : 0 ≤ a*a*(1-a) := Rat.mul_nonneg (Rat.mul_nonneg h0 h0) (by grind)
    exact Rat.mul_nonneg l k
  grind

theorem endpoint :
    (1415:Rat)/1000 * (694/1000 - 1/4 - 1/48 - 1/240) < 3/5 ∧
    ((1415:Rat)/1000)^2 > 2 := by decide +kernel

theorem gap (c s f L : Rat)
    (hc : L - c ≤ 3*s/5) (hs : 37*s/60 ≤ f)
    (hp : 0 < s) : L < c+f ∧ L + s/60 ≤ c+f := by grind

#print axioms cubic
#print axioms endpoint
#print axioms gap
