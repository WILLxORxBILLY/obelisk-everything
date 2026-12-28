import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Tactic
open Real Set MeasureTheory intervalIntegral
namespace Turn
noncomputable section

/-- The phase variable is s in radians. v is dw/ds and R is Ric(d/ds,d/ds). -/
def variation (v w : ℝ → ℝ) (s : ℝ) := 2*(v s/w s)^2

theorem phase_integral (w v R : ℝ → ℝ) (b : ℝ)
    (hw : ∀ s, HasDerivAt w (v s) s)
    (hv : ∀ s, HasDerivAt v ((R s/2-1/4)*w s) s)
    (pos : ∀ s, 0 < w s) (cw : w b = w 0) (cv : v b = v 0)
    (hR : Continuous R) :
    (∫ s in (0:ℝ)..b, R s) = b/2 + ∫ s in (0:ℝ)..b, variation v w s := by
  have h : Continuous (variation v w) :=
    continuous_const.mul (((continuous_iff_continuousAt.mpr (fun x => (hv x).continuousAt)).div
      (continuous_iff_continuousAt.mpr (fun x => (hw x).continuousAt)) (fun x => (pos x).ne')).pow 2)
  have h1 : Continuous (fun s : ℝ => 1/2 + variation v w s) := continuous_const.add h
  have h2 : ∀ s ∈ uIcc 0 b, HasDerivAt (fun x => 2*(v x/w x))
      (R s - (1/2 + variation v w s)) s := by
    intro s _
    have hn := (pos s).ne'
    convert ((hv s).div (hw s) hn).const_mul 2 using 1
    · unfold variation
      field_simp
      ring
  have eq := integral_eq_sub_of_hasDerivAt h2
    ((hR.intervalIntegrable _ _).sub (h1.intervalIntegrable _ _))
  rw [integral_sub (hR.intervalIntegrable _ _) (h1.intervalIntegrable _ _),
      integral_add (intervalIntegrable_const) (h.intervalIntegrable _ _),
      intervalIntegral.integral_const, smul_eq_mul, cv, cw] at eq
  linarith

theorem phase_floor (w v R : ℝ → ℝ)
    (hw : ∀ s, HasDerivAt w (v s) s)
    (hv : ∀ s, HasDerivAt v ((R s/2-1/4)*w s) s)
    (pos : ∀ s, 0 < w s) (cw : w (2*π) = w 0) (cv : v (2*π) = v 0)
    (hR : Continuous R) :
    2*π^2 ≤ 2*π*∫ s in (0:ℝ)..2*π, R s := by
  rw [phase_integral w v R _ hw hv pos cw cv hR]
  have h : 0 ≤ ∫ s in (0:ℝ)..2*π, variation v w s := by
    apply integral_nonneg (by positivity : (0:ℝ) ≤ 2*π)
    intro s _
    unfold variation
    positivity
  nlinarith [mul_nonneg pi_pos.le h]

/-- The smooth periodicity argument for a shorter phase period. -/
theorem same_potential {w v u z : ℝ → ℝ} {r s : ℝ}
    (hw : HasDerivAt w (v s) s) (hv : HasDerivAt v (r*w s) s)
    (hu : HasDerivAt u (z s) s) (hz : HasDerivAt z (r*u s) s) :
    HasDerivAt (fun t => v t*u t - w t*z t) 0 s := by
  convert (hv.mul hu).sub (hw.mul hz) using 1
  ring

/-- Sector integral using a cosine test function centered in one period. -/
def sector (w v : ℝ → ℝ) (L s : ℝ) :=
  2*v s*cos ((s-L/2)/2) + w s*sin ((s-L/2)/2)

theorem sector_identity (w v R : ℝ → ℝ) (L : ℝ)
    (hw : ∀ s, HasDerivAt w (v s) s)
    (hv : ∀ s, HasDerivAt v ((R s/2-1/4)*w s) s)
    (cw : w L = w 0) (cv : v L = v 0)
    (hR : Continuous R) :
    (∫ s in (0:ℝ)..L, R s * w s * cos ((s-L/2)/2)) = 2*w 0*sin (L/4) := by
  have wcont : Continuous w := continuous_iff_continuousAt.mpr fun s => (hw s).continuousAt
  have dh : ∀ s ∈ uIcc 0 L, HasDerivAt (sector w v L) (R s * w s * cos ((s-L/2)/2)) s := by
    intro s _
    have h := ((hasDerivAt_id' s).sub_const (L/2)).div_const 2
    convert (((hv s).const_mul 2).mul h.cos).add ((hw s).mul h.sin) using 1
    · rfl
    · ring
  rw [integral_eq_sub_of_hasDerivAt dh (Continuous.intervalIntegrable (by fun_prop) _ _)]
  unfold sector
  rw [cw,cv,show (L-L/2)/2=L/4 by ring,show (0-L/2)/2= -(L/4) by ring, cos_neg,sin_neg]
  ring

/-- Polar contact and swept area density for Y=(x,y), Y'=(u,v).
Z=(v,-u)/W and Z'=(-q y, q x)/W. -/
theorem polar_contact (x y u v W q : ℝ) (hw : 0 < W) (h : x*v-y*u=W) :
    x*(v/W) + y*(-u/W) = 1 ∧ u*(v/W) + v*(-u/W) = 0 ∧
    (v/W)*(q*x/W) - (-u/W)*(-q*y/W) = q/W := by
  refine ⟨?_,?_,?_⟩
  · field_simp
    linarith
  · ring
  · field_simp
    linear_combination q*h

/-- Three eigenlines in a two-dimensional real space force a scalar.
Choose the first two as basis. The third has both coefficients nonzero. -/
theorem three_lines (a b x y r : ℝ) (hx : x ≠ 0) (hy : y ≠ 0)
    (h1 : a*x = r*x) (h2 : b*y = r*y) (hd : a*b = 1) (ha : a < 0) :
    a = -1 ∧ b = -1 := by
  have ah := mul_right_cancel₀ hx h1
  have bh := mul_right_cancel₀ hy h2
  rw [show b = a from bh.trans ah.symm] at hd ⊢
  constructor <;> nlinarith

#print axioms phase_integral
#print axioms phase_floor
#print axioms same_potential
#print axioms sector_identity
#print axioms polar_contact
#print axioms three_lines
end
end Turn
