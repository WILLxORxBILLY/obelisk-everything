import Flow
import ObeliskV6.Analysis.FoldBit

namespace Reverse
open Real Set Balance Pooled
open ObeliskV6.Analysis.FoldBit ObeliskV6.Analysis.Information.UnreadEntropy
noncomputable section

theorem contract {a x y : ℝ} (ha : 0 ≤ a) (hb : a ≤ 1)
    (hx : 0 ≤ x) (h : x ≤ y) (hy : y ≤ 1) :
    loss (a*x) (a*y) ≤ a^2 * loss x y := by
  let K := fun r => F (a*r) - a^2 * F r
  have derivK (r : ℝ) (hr : r ∈ Ioo (0:ℝ) 1) :
      HasDerivAt K (G (a*r)*a - a^2*G r) r := by
    have p := mul_nonneg ha hr.1.le
    have q : a*r ≤ r := mul_le_of_le_one_left hr.1.le hb
    have d : HasDerivAt (fun t => a*t) a r := by simpa using (hasDerivAt_id r).const_mul a
    exact ((hasDerivAt_F (by linarith) (q.trans_lt hr.2)).comp r d).sub
      ((hasDerivAt_F (by linarith [hr.1]) hr.2).const_mul (a^2))
  have mono : MonotoneOn K (Icc 0 1) := by
    apply monotoneOn_of_deriv_nonneg (convex_Icc 0 1)
    · exact ((F_continuous.comp (continuous_const.mul continuous_id)).sub
        (continuous_const.mul F_continuous)).continuousOn
    · rw [interior_Icc]; intro r hr
      exact (derivK r hr).differentiableAt.differentiableWithinAt
    · rw [interior_Icc]; intro r hr
      rw [(derivK r hr).deriv]
      have e := G_chord (mul_nonneg ha hr.1.le) (mul_le_of_le_one_left hr.1.le hb) hr.2
      have p : a*G r ≤ G (a*r) := le_of_mul_le_mul_left (by linarith only [e]) hr.1
      linarith only [mul_le_mul_of_nonneg_left p ha]
  have m := mono ⟨hx,h.trans hy⟩ ⟨hx.trans h,hy⟩ h
  unfold K F at m
  unfold loss
  linarith only [m]

private theorem slope {r : ℝ} (hr : 0 ≤ r) (hr' : r < 1) :
    G r + (1 - 2*log 2)*r ≤ 0 := by
  let D := fun t => G t + (1 - 2*log 2)*t
  have d (t : ℝ) (ht : t ∈ Icc (0:ℝ) r) : HasDerivAt D (1 - 1/(1-t^2)) t := by
    have g := hasDerivAt_G (by linarith [ht.1]) (ht.2.trans_lt hr')
    exact (g.add ((hasDerivAt_id t).const_mul (1-2*log 2))).congr_deriv (by ring)
  have anti : AntitoneOn D (Icc 0 r) := by
    apply antitoneOn_of_deriv_nonpos (convex_Icc 0 r)
    · intro t ht; exact (d t ht).continuousAt.continuousWithinAt
    · intro t ht; exact (d t (interior_subset ht)).differentiableAt.differentiableWithinAt
    · intro t ht
      have a := interior_subset ht
      rw [(d t a).deriv,sub_nonpos,le_div_iff₀ (by nlinarith [a.1,a.2] : 0 < 1-t^2)]
      nlinarith
  simpa [D,G_zero] using anti ⟨le_rfl,hr⟩ ⟨hr,le_rfl⟩ hr

theorem floor_loss {x y : ℝ} (hx : 0 ≤ x) (h : x ≤ y) (hy : y ≤ 1) :
    (y^2-x^2)/2 ≤ loss x y := by
  let K := fun t => F t + (1/2 - log 2)*t^2
  have d (r : ℝ) (hr : r ∈ Ioo (0:ℝ) 1) :
      HasDerivAt K (G r + (1 - 2*log 2)*r) r := by
    exact ((hasDerivAt_F (by linarith [hr.1]) hr.2).add
      ((hasDerivAt_pow 2 r).const_mul (1/2-log 2))).congr_deriv (by norm_num; ring)
  have anti : AntitoneOn K (Icc 0 1) := by
    apply antitoneOn_of_deriv_nonpos (convex_Icc 0 1)
    · exact (F_continuous.add (by fun_prop)).continuousOn
    · rw [interior_Icc]; intro r hr
      exact (d r hr).differentiableAt.differentiableWithinAt
    · rw [interior_Icc]; intro r hr
      rw [(d r hr).deriv]
      exact slope hr.1.le hr.2
  have m := anti ⟨hx,h.trans hy⟩ ⟨hx.trans h,hy⟩ h
  unfold K F at m
  unfold loss
  linarith only [m]

theorem fold_sandwich {a x y : ℝ} (ha : 0 ≤ a) (hb : a ≤ 1)
    (hx : 0 ≤ x) (h : x ≤ y) (hy : y ≤ 1) :
    a^2*((y^2-x^2)/2) ≤ loss (a*x) (a*y) ∧ loss (a*x) (a*y) ≤ a^2 * loss x y := by
  refine ⟨?_,contract ha hb hx h hy⟩
  have l := floor_loss (mul_nonneg ha hx) (mul_le_mul_of_nonneg_left h ha)
    ((mul_le_of_le_one_left (hx.trans h) hb).trans hy)
  linarith only [l]

theorem coherence (s : Ball) :
    4 * Complex.normSq (rho s 0 1) = s.r^2 - |s.z|^2 := by
  simp [rho,Complex.normSq_apply,s.norm]
  ring


theorem deficit (v w : Raw) :
    (1 - read v w)*log 2 = loss 0 (|dot v w|/3) := by
  have pos : log 2 ≠ 0 := (log_pos (by norm_num : (1:ℝ)<2)).ne'
  rw [formula,sub_mul,one_mul,div_mul_cancel₀ _ pos]
  unfold ObeliskV6.Analysis.Information.FormEntropy.shannon loss
  rw [add_zero,show (1:ℝ)/2 = 2⁻¹ by norm_num,binEntropy_two_inv]
  rcases abs_cases (dot v w) with ⟨h,_⟩|⟨h,_⟩
  · rw [h,← binEntropy_one_sub ((1+dot v w/3)/2)]
    congr 2
    ring
  · rw [h,neg_div,← sub_eq_add_neg]

theorem rates {v w : Raw} (hv : legal v) (hw : legal w) {a b t : ℝ}
    (ha : 0 ≤ a) (hb : 0 ≤ b) (ht : 0 ≤ t) :
    let D := (1 - read (scale (exp (-a*t)) v) (scale (exp (-b*t)) w))*log 2
    let E := exp (-2*(a+b)*t)
    E * (dot v w ^ 2 / 18) ≤ D ∧ D ≤ E * ((1 - read v w)*log 2) := by
  dsimp only
  rw [deficit,deficit,pair_rate,abs_mul,abs_of_pos (exp_pos _),mul_div_assoc]
  have h := fold_sandwich (exp_pos (-(a+b)*t)).le
    (exp_le_one_iff.mpr (mul_nonpos_of_nonpos_of_nonneg (by linarith) ht))
    le_rfl (by positivity : 0 ≤ |dot v w|/3) (by linarith [bound3 hv hw])
  rw [mul_zero,zero_pow (by decide : 2 ≠ 0),sub_zero,div_pow,sq_abs,
      sq (exp _),← exp_add,show -(a+b)*t + -(a+b)*t = -2*(a+b)*t by ring,
      show dot v w ^ 2 / 3 ^ 2 / 2 = dot v w ^ 2 / 18 by ring] at h
  exact h

end
end Reverse
#print axioms Reverse.fold_sandwich
#print axioms Reverse.coherence
#print axioms Reverse.rates
