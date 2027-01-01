import Std

/- Arithmetic part of the four-generator extension theorem.
   p is the first moment. a b c are shell averages.
   Hypotheses are unnormalized shell probabilities and leakage bounds. -/
namespace Shadow46

theorem fourCuts (p a b c h : Rat)
    (s2 : 0 ≤ 1 - 2*a + c)
    (s3 : 0 ≤ 1 - 2*p + 2*b - c)
    (s4 : 0 ≤ 1 - 4*p + 6*a - 4*b + c)
    (ha : a ≤ h) (hb : -b ≤ h) (hc : c ≤ h) (hd : -c ≤ h) :
    4*p - 1 ≤ 11*h ∧ 3*p - 1 ≤ 4*h ∧ 8*p - 3 ≤ 7*h ∧ 2*p - 1 ≤ h := by
  grind

theorem half (a b c h : Rat)
    (s3 : 0 ≤ 2*b - c)
    (s4 : 0 ≤ -1 + 6*a - 4*b + c)
    (ha : a ≤ h) (hd : -c ≤ h) :
    1 ≤ 7*h := by
  grind

theorem minimumForgetting (p : Rat) (s4 : 0 ≤ 1 - 4*p) :
    4*p ≤ 1 := by
  grind

#print axioms fourCuts
#print axioms half
#print axioms minimumForgetting
end Shadow46
