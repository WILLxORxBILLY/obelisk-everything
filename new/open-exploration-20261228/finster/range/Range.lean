/- Scalar consequences for the range proof in README.md, Lean 4.36.0.
The variables s and t are the trace-four costs and d is E tr(x²) - 8.
The projection theorems assume the symmetric-square and spectral bounds
proved on paper. The second also assumes the audited support inequality. -/
import Std
open Lean.Grind Std
namespace TenWordRange
variable {K : Type} [Field K]

theorem cube_cost (q : K) :
    16*(1-q)^2 + 25*q^2 = 16-32*q+41*q^2 ∧
    144*(1-q)^2 + 2*720*q*(1-q) + 6580*q^2 = 144+1152*q+5284*q^2 := by
  constructor <;> grind

variable [LE K] [LT K] [IsLinearOrder K] [LawfulOrderLT K] [OrderedRing K]
theorem cube_improves (q : K) (hq : 0 < q) (hq' : 2*q ≤ 1) :
    16 - 32*q + 41*q^2 < 16 ∧ 144 < 144 + 1152*q + 5284*q^2 ∧
    144 + 1152*q + 5284*q^2 ≤ 144 + 3794*q := by
  have h := OrderedRing.mul_nonneg (show 0 ≤ q by grind) (show 0 ≤ 1-2*q by grind)
  have h' := OrderedRing.mul_pos hq hq
  grind

/-- x is the nonnegative square root of one coordinate xᵢ in the note.
The three lower bounds on z follow by discarding clipped terms. -/
theorem coordinate_secant (x w z : K) (hw : 1 ≤ w) (hx : 0 ≤ x)
    (h₀ : 0 ≤ z) (h₁ : (1+x)^2-w^2 ≤ z) (h₂ : 2*(1+x^2-w^2) ≤ z) :
    (w+1)*(x^2-(w-1)^2) ≤ w*z := by
  have hw' : 0 ≤ w := by grind
  by_cases small : x ≤ w-1
  · have := OrderedRing.mul_nonneg (show 0 ≤ w+1 by grind)
      (OrderedRing.mul_nonneg (show 0 ≤ w-1-x by grind) (show 0 ≤ w-1+x by grind))
    have := OrderedRing.mul_nonneg hw' h₀
    grind
  by_cases large : w+1 ≤ x
  · have := OrderedRing.mul_nonneg (show 0 ≤ w-1 by grind)
      (OrderedRing.mul_nonneg (show 0 ≤ x-w-1 by grind) (show 0 ≤ x+w+1 by grind))
    have := OrderedRing.mul_nonneg hw' (show 0 ≤ z-2*(1+x^2-w^2) by grind)
    grind
  · have := OrderedRing.mul_nonneg (show 0 ≤ x-w+1 by grind) (show 0 ≤ w+1-x by grind)
    have := OrderedRing.mul_nonneg hw' (show 0 ≤ z-((1+x)^2-w^2) by grind)
    grind

theorem dirac_secant (w F : K) (hw : 1 ≤ w) (hmax : w ≤ 3)
    (h : (w+1)*(2*(w^2+1)-5*(w-1)^2) ≤ w*F) :
    9 ≤ F + w^2 := by
  have h₁ := OrderedRing.mul_nonneg (show 0 ≤ w-1 by grind) (show 0 ≤ 3-w by grind)
  have h₂ := OrderedRing.mul_nonneg h₁ (show 0 ≤ 2*w+1 by grind)
  by_cases h₃ : 0 < 9-F-w^2
  · have h₄ := OrderedRing.mul_pos (show 0 < w by grind) h₃
    grind
  · grind

theorem projection_dual (s t d k : K) (h : (24+d)^2 ≤ 20*s+25*t)
    (b : t ≤ 4*s+2*d^2) (hd : 0 ≤ d) (hk : 1 ≤ 8*k) (hk' : 2*k ≤ 1)
    (r : (49-44*k)*d ≤ 48*(1+4*k)) :
    24+96*k ≤ 5*s+5*k*t := by
  have h₁ := OrderedRing.mul_nonneg (show 0 ≤ 1+4*k by grind)
    (show 0 ≤ 20*s+25*t-(24+d)^2 by grind)
  have h₂ := OrderedRing.mul_nonneg (show 0 ≤ 5-4*k by grind)
    (show 0 ≤ 4*s+2*d^2-t by grind)
  have h₃ := OrderedRing.mul_nonneg hd (show 0 ≤ 48*(1+4*k)-(49-44*k)*d by grind)
  grind

theorem radius_bound (a k d f : K) (ha : 0 < a)
    (hk' : 2*k ≤ 1)
    (h : a*(24+d)^2 ≤ f)
    (r : (49-44*k)^2*f ≤ a*(24*(49-44*k)+48*(1+4*k))^2) :
    (49-44*k)*d ≤ 48*(1+4*k) := by
  have hu : 0 < 49-44*k := by grind
  have h₁ := OrderedRing.mul_nonneg (show 0 ≤ (49-44*k)^2 by
    have := OrderedRing.mul_pos hu hu
    grind) (show 0 ≤ f-a*(24+d)^2 by grind)
  by_cases h₂ : 0 < (49-44*k)*d-48*(1+4*k)
  · have h₃ := OrderedRing.mul_pos ha (OrderedRing.mul_pos h₂
      (show 0 < 48*(49-44*k)+(49-44*k)*d+48*(1+4*k) by grind))
    grind
  · grind
theorem trial_upper (s t k d a L : K) (ha : 0 < a) (ht : a*t ≤ L)
    (hk' : 2*k ≤ 1) (h : (24+d)^2 ≤ 20*s+25*t)
    (v : 5*s+5*k*t ≤ 24+96*k) :
    a*(24+d)^2 ≤ a*(96+384*k)+(25-20*k)*L := by
  have h₁ := OrderedRing.mul_nonneg (show 0 ≤ a by grind)
      (show 0 ≤ (96+384*k)+(25-20*k)*t-(24+d)^2 by grind)
  have h₂ := OrderedRing.mul_nonneg (show 0 ≤ 25-20*k by grind)
      (show 0 ≤ L-a*t by grind)
  grind

theorem projection_direct (s t d k : K) (h : (24+d)^2 ≤ 20*s+25*t)
    (b : t ≤ 4*s+2*d^2) (hd : 0 ≤ d) (hk : 1 < 8*k) (hk' : 2*k ≤ 1)
    (hs : 0 ≤ s) (hr : 0 ≤ 1904*k^2+5272*k-2401) :
    24+96*k ≤ 5*s+5*k*t := by
  by_cases v : 5*s+5*k*t ≤ 24+96*k
  · have ha : 0 < 5*k := by grind
    have u := trial_upper s t k d (5*k) (24+96*k) ha (by grind) hk' h v
    apply projection_dual s t d k h b hd (by grind) hk'
    apply radius_bound _ k d _ ha hk' u
    have := OrderedRing.mul_nonneg (show 0 ≤ 5-4*k by grind) hr
    grind
  · grind

theorem projection_from_support (s t d k : K) (h : (24+d)^2 ≤ 20*s+25*t)
    (b : t ≤ 4*s+2*d^2) (hd : 0 ≤ d) (hk : 1 < 8*k) (hk' : 2*k ≤ 1)
    (hs : 272 ≤ 40*s+5*t) (hr : 0 ≤ 44144*k^2+10072*k-3841) :
    24+96*k ≤ 5*s+5*k*t := by
  by_cases v : 5*s+5*k*t ≤ 24+96*k
  · have ha : 0 < 5*(8*k-1) := by grind
    have u := trial_upper s t k d _ (768*k-80) ha (by grind) hk' h v
    apply projection_dual s t d k h b hd (by grind) hk'
    apply radius_bound _ k d _ ha hk' u
    have := OrderedRing.mul_nonneg (show 0 ≤ 5-4*k by grind) hr
    grind
  · grind

#print axioms cube_cost
#print axioms cube_improves
#print axioms coordinate_secant
#print axioms dirac_secant
#print axioms projection_direct
#print axioms projection_from_support
end TenWordRange
