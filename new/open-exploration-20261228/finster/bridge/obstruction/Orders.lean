import Mathlib
namespace Bridge
theorem drop (c v l : ℝ) (hc : l ≤ c) (hl : 0 ≤ l) (ht : c ≤ 1)
    (hv : 0 ≤ v) (h : v ≤ 1) :
    2*(c+v)^2*(c-l) ≤ (1+c)*(c-l)*(1+v)^2 := by
  have a : 0 ≤ 1+2*c+2*v-v^2 := by nlinarith
  linear_combination mul_nonneg (mul_nonneg (sub_nonneg.mpr ht) a) (sub_nonneg.mpr hc)

theorem diff (l b : ℝ) :
    b*(1+l)^2*5*(1+3*l)+4*(1-5*l^2)-(4/5+b)*5*(1-l)^2*(1+3*l)
    = 4*l*(5*b*(1+3*l)-3*l^2-1) := by ring

theorem mark (l : ℝ) :
    (1+l)*(1+5*l)^2-2*(1+l)^2 = (1+l)*(25*l^2+8*l-1) := by ring

theorem minimum (s : ℝ) (hs : s^2=5) :
    let l := (7-2*s)/29
    7/50*(1+l)^2*5*(1+3*l)+4*(1-5*l^2) =
      (379-3*s)/400*5*(1-l)^2*(1+3*l) := by
  dsimp
  ring_nf
  simp only [show s^4 = 25 by linear_combination (s^2+5)*hs,
    show s^3 = 5*s by linear_combination s*hs, hs]
  ring

theorem deficit (l : ℝ) (hl : 0 < l) (hu : l < 1/5) :
    l^2*5*(1+3*l)*(1+5*l) - (1+l)*(1+3*l) +
      (1-5*l^2)*(1+2*l+5*l^2) < 0 := by
  have a : 0 < 2*l*(1-5*l)*(5*l^2+4*l+1) := by
    have : 0 < 1-5*l := by linarith
    positivity
  linear_combination a

theorem split :
    let d : ℚ := (5+1/4500)/4500
    let u := (6+d)*d
    19/240*(43/50*(25/2*d+d*d)+18/25*13/2*d) +
    343/1560*(7/20*u+u*u) + 729/1040*(7/20*d+43/50*(224/25+d)*d)
       < 41/5000 := by norm_num

#print axioms drop
#print axioms diff
#print axioms mark
#print axioms minimum
#print axioms deficit
#print axioms split
end Bridge
