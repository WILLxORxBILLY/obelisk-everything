import Std

/- Exact polynomial identities for the short rational bound in README.md.
   Rat coefficients. The identities are in charts with p and q in [0,1]. -/
namespace Finster.Orbit

def gap (a b u v : Rat) : Rat :=
  let f := (a+b)/2
  let g := (a*a+b*b-1)/4
  let j := (4*a*a*a + 4*b*b*b - 3*a - 3*b)/32
  let h := 6 + (71/4)*f + 16*(f*f+g) + 20*(f*f*f+3*f*g+2*j)/6
  18 * (4*(u*u+v*v)-4-(u+v)*(u+v)/2-h-2*(u-v)*(u-v))

def row (p a b c d : Rat) : Rat :=
  a*(1-p)*(1-p)*(1-p) + b*3*p*(1-p)*(1-p) + c*3*p*p*(1-p) + d*p*p*p

set_option maxHeartbeats 1500000
theorem lowLow (p q : Rat) :
    gap (p-1) (q-1) 1 1 =
    row p (row q 0 12 36 27) (row q 12 28 51 36)
          (row q 36 51 68 42) (row q 27 36 42 0) := by
  unfold gap row
  grind

theorem lowHigh (p q : Rat) :
    gap (p-1) q 1 (1+2*q) =
    row p (row q 27 90 156 180) (row q 36 93 148 156)
          (row q 42 88 127 114) (row q 0 30 48 9) := by
  unfold gap row
  grind

theorem highHigh (p q : Rat) :
    gap p q (1+2*p) (1+2*q) =
    row p (row q 0 30 48 9) (row q 30 68 89 48)
          (row q 48 89 108 60) (row q 9 48 60 0) := by
  unfold gap row
  grind

theorem rowNonnegative (p a b c d : Rat)
    (hp : 0 ≤ p) (hp' : p ≤ 1) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hc : 0 ≤ c) (hd : 0 ≤ d) : 0 ≤ row p a b c d := by
  have ht : 0 ≤ 1-p := by grind
  unfold row
  have h3 : (0:Rat) ≤ 3 := by decide
  exact Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg
    (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg ha ht) ht) ht)
    (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg hb h3) hp) ht) ht))
    (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg hc h3) hp) hp) ht))
    (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg hd hp) hp) hp)

theorem nonnegative (p q : Rat) (hp : 0 ≤ p) (hp' : p ≤ 1)
    (hq : 0 ≤ q) (hq' : q ≤ 1) :
    0 ≤ gap (p-1) (q-1) 1 1 ∧
    0 ≤ gap (p-1) q 1 (1+2*q) ∧ 0 ≤ gap p q (1+2*p) (1+2*q) := by
  rw [lowLow, lowHigh, highHigh]
  refine ⟨?_, ?_, ?_⟩
  all_goals apply rowNonnegative p _ _ _ _ hp hp'
  all_goals apply rowNonnegative q _ _ _ _ hq hq' <;> decide

#print axioms nonnegative
end Finster.Orbit
