import Std

namespace Tracial

-- Scale spectra, their sums and the half-size threshold by a common n.
-- In the small-remainder case use r=t n, b=B n, v=q_(k+1) n.
-- The same calculation uses r=α n, b=Z n and v=μ n in the other case.
theorem remainder (r v b n a : Int) (hr : 0 ≤ r) (hb : 0 ≤ b)
    (small : 2*r ≤ n) (spectrum : v*n ≤ r*r+2*b*n)
    (total : a ≤ v*r-b*n) : a*n ≤ r*r*r := by
  have h := Int.mul_le_mul_of_nonneg_right spectrum hr
  have hn : 0 ≤ n := by omega
  have u := Int.mul_le_mul_of_nonneg_right total hn
  have z := Int.mul_le_mul_of_nonneg_right small (Int.mul_nonneg hb hn)
  grind

-- k d retained dimensions, r residual levels, b spectral loss,
-- f total deficiency and e squared distance, all on the same scale.
theorem original (e f r b gamma c m : Int)
    (deficit : b ≤ f) (residue : r ≤ 16*f)
    (align : m-r-2*b ≤ c) (joint : 2*c-m ≤ gamma)
    (polar : e ≤ 2*(m-gamma)) : e ≤ 8*f+4*r ∧ e ≤ 72*f := by omega

theorem nearest (h f : Int) (hp : 0 ≤ h) (hn : h ≤ 8)
    (spectral : h*(256-h*h) ≤ 256*f) : 3*h ≤ 4*f := by
  have u := Int.mul_le_mul_of_nonneg_right hn hp
  have w : h*h ≤ 64 := by omega
  have a := Int.mul_le_mul_of_nonneg_left w hp
  grind

theorem roundCost (f e h : Int) (near : 3*h ≤ 4*f) :
    (e ≤ 8*f+4*h → 3*e ≤ 40*f) ∧
    (e ≤ 8*(f+h) → 3*e ≤ 56*f) := by omega

#print axioms remainder
#print axioms original
#print axioms nearest
#print axioms roundCost
end Tracial
