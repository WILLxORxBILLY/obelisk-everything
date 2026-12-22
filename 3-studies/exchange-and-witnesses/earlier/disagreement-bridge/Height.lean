import Pooled

/-!
At *one* interior height, the yes/no cone question on the entire Bloch ball
already forces the three pooling weights. The collision goes strictly across
the cut, including when the smaller of two weights is zero.
-/
namespace Pooled
open Forcing Obelisk
noncomputable section

def coneAt (h : Height) (s : Ball) : Prop := InCone (point s.r h)

theorem coneAt_iff (h : Height) (s : Ball) :
    coneAt h s ↔ s.r ≤ 1 - h.val := by
  rw [coneAt, boundary]
  constructor <;> intro e <;> linarith

/-- The smaller weight uses radius u above the cut, the larger weight
uses radius v below the cut. The rate sees exactly the same weighted square. -/
theorem straddle {a b d : ℝ} (ha : 0 ≤ a) (hab : a < b)
    (hd : 0 < d) (hd' : d < 1) :
    ∃ u v : Height, d < u.val ∧ v.val < d ∧ a * u.val^2 = b * v.val^2 := by
  have hb := lt_of_le_of_lt ha hab
  let r := Real.sqrt (a/b)
  have hr : 0 ≤ r := Real.sqrt_nonneg _
  have hr2 : r^2 = a/b := Real.sq_sqrt (div_nonneg ha hb.le)
  have hr1 : r < 1 := by
    have h : a/b < 1 := (div_lt_one hb).mpr hab
    nlinarith
  let t := (1+r)/2
  have ht : 0 < t := by unfold t; linarith
  have ht1 : t < 1 := by unfold t; linarith
  have hrt : r < t := by unfold t; linarith
  let u := min 1 (d/t)
  have hdu : d < u := lt_min hd' ((lt_div_iff₀ ht).mpr (by nlinarith))
  have hu := lt_trans hd hdu
  have hv : r*u < d := by
    have h := (le_div_iff₀ ht).mp (show u ≤ d/t from min_le_right _ _)
    nlinarith [mul_lt_mul_of_pos_right hrt hu]
  refine ⟨⟨u,hu.le,min_le_left _ _⟩, ⟨r*u,mul_nonneg hr hu.le,(hv.trans hd').le⟩, hdu, hv, ?_⟩
  change a * u^2 = b * (r*u)^2
  rw [mul_pow, hr2, ← mul_assoc, mul_div_cancel₀ _ hb.ne']

private theorem axis_equal {a b d : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hd : 0 < d) (hd' : d < 1)
    (compatible : ∀ u v : Height, a * u.val^2 = b * v.val^2 →
      (u.val ≤ d ↔ v.val ≤ d)) : a = b := by
  rcases lt_trichotomy a b with ab | eq | ba
  · obtain ⟨u,v,hu,hv,e⟩ := straddle ha ab hd hd'
    exact False.elim (hu.not_ge ((compatible u v e).mpr hv.le))
  · exact eq
  · obtain ⟨u,v,hu,hv,e⟩ := straddle hb ba hd hd'
    exact False.elim (hu.not_ge ((compatible v u e.symm).mp hv.le))

private def axisX (u : Height) : Ball := ⟨u.val,0,0,u.val,u.property.1,u.property.2,by ring⟩
private def axisY (u : Height) : Ball := ⟨0,u.val,0,u.val,u.property.1,u.property.2,by ring⟩
private def axisZ (u : Height) : Ball := ⟨0,0,u.val,u.val,u.property.1,u.property.2,by ring⟩

/-- One fixed, nontrivial yes/no question suffices. The decoder can be arbitrary. -/
theorem single_height (w : Weights) (h : Height) (h0 : 0 < h.val) (h1 : h.val < 1) :
    Recovers (rate w) (coneAt h) ↔ w = fair := by
  rw [Recovers, recovery_iff_constant_on_fibres]
  constructor
  · intro recov
    have transfer (s t : Ball) (e : rate w s = rate w t) :
        s.r ≤ 1 - h.val ↔ t.r ≤ 1 - h.val := by
      rw [← coneAt_iff, ← coneAt_iff]
      exact Iff.of_eq (recov s t e)
    have hd : 0 < 1-h.val := by linarith
    have hd' : 1-h.val < 1 := by linarith
    have ab : w.a = w.b := by
      apply axis_equal w.ha w.hb hd hd'
      intro u v e
      apply transfer (axisX u) (axisY v)
      simp only [axisX,axisY,rate,comparePair,other]
      linear_combination -1/2 * e
    have ac : w.a = w.c := by
      apply axis_equal w.ha w.hc hd hd'
      intro u v e
      apply transfer (axisX u) (axisZ v)
      simp only [axisX,axisZ,rate,comparePair,other]
      linear_combination -1/2 * e
    have ht := w.total
    have ea : w.a = 1/3 := by linarith
    have eb : w.b = 1/3 := by linarith
    have ec : w.c = 1/3 := by linarith
    cases w
    simp only at ea eb ec
    simp [fair, ea, eb, ec]
  · rintro rfl s t e
    have he : s.r = t.r := by
      have hr := radius s
      rw [e, radius t] at hr
      simpa only [Real.sqrt_sq s.lo, Real.sqrt_sq t.lo] using congrArg Real.sqrt hr.symm
    rw [coneAt,coneAt,he]

theorem single_height_split (w : Weights) (h : Height) (h0 : 0 < h.val) (h1 : h.val < 1) :
    Function.Surjective (differs (r := rate w) (coneAt h)) ↔ w ≠ fair := by
  rw [split_iff, single_height w h h0 h1]

end
end Pooled
#print axioms Pooled.coneAt_iff
#print axioms Pooled.straddle
#print axioms Pooled.single_height
#print axioms Pooled.single_height_split
