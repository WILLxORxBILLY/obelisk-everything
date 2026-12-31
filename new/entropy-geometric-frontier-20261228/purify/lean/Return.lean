import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Module

/-! Bounds on a specified common Gram return. No channel hypothesis. -/
namespace JointReturn
noncomputable section
open scoped RealInnerProductSpace
open Real Finset
set_option autoImplicit false
variable {H E : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
  [NormedAddCommGroup E] [InnerProductSpace ℝ E] {ι : Type*} [Fintype ι]

/-- Old vector with two signed components. The new family may have many columns. -/
theorem signed_overlap (x y : H) (u v : ι → H) :
    (∑ i, (⟪x,u i⟫ + ⟪y,v i⟫)^2) ≤
      (‖x‖ * √(∑ i, ‖u i‖^2) + ‖y‖ * √(∑ i, ‖v i‖^2))^2 := by
  have a : ∀ i, (⟪x,u i⟫ + ⟪y,v i⟫)^2 ≤
      ‖x‖^2 * ‖u i‖^2 + ‖y‖^2 * ‖v i‖^2 + 2*‖x‖*‖y‖*(‖u i‖*‖v i‖) := by
    intro i
    have z := (abs_add_le (⟪x,u i⟫) (⟪y,v i⟫)).trans
      (add_le_add (abs_real_inner_le_norm x (u i)) (abs_real_inner_le_norm y (v i)))
    have w := pow_le_pow_left₀ (abs_nonneg _) z 2
    rw [sq_abs] at w
    exact w.trans_eq (by ring)
  apply (sum_le_sum (s := univ) (fun i _ => a i)).trans
  rw [sum_add_distrib, sum_add_distrib, ← mul_sum, ← mul_sum, ← mul_sum]
  have h := mul_le_mul_of_nonneg_left (Real.sum_mul_le_sqrt_mul_sqrt univ
      (fun i => ‖u i‖) (fun i => ‖v i‖)) (show 0 ≤ 2*‖x‖*‖y‖ by positivity)
  apply (add_le_add le_rfl h).trans_eq
  rw [add_sq, mul_pow ‖x‖, mul_pow ‖y‖, sq_sqrt (by positivity), sq_sqrt (by positivity)]
  ring

def binary (p q : ℝ) := (1 + p*q + √((1-p^2)*(1-q^2))) / 2

/-- A directional reading is calibrated by Gram data at the two signs.
    The two coherent components already occupy orthogonal slots. -/
structure Split (H ι : Type*) [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    [Fintype ι] (p q f : ℝ) where
  x : H
  y : H
  u : ι → H
  v : ι → H
  xp : ‖x‖^2 = (1+p)/2
  yp : ‖y‖^2 = (1-p)/2
  uq : ∑ i, ‖u i‖^2 = (1+q)/2
  vq : ∑ i, ‖v i‖^2 = (1-q)/2
  joint : f = ∑ i, (⟪x,u i⟫ + ⟪y,v i⟫)^2

theorem Split.bound {p q f : ℝ} (s : Split H ι p q f) : f ≤ binary p q := by
  rw [s.joint]
  refine (signed_overlap s.x s.y s.u s.v).trans_eq ?_
  have h : (4*‖s.x‖*‖s.y‖*√(∑ i, ‖s.u i‖^2)*√(∑ i, ‖s.v i‖^2))^2 =
      (1-p^2)*(1-q^2) := by
    simp only [mul_pow, sq_sqrt (show 0 ≤ ∑ i, ‖s.u i‖^2 by positivity),
      sq_sqrt (show 0 ≤ ∑ i, ‖s.v i‖^2 by positivity)]
    rw [s.xp, s.yp, s.uq, s.vq]
    ring
  unfold binary
  rw [← h, sqrt_sq (by positivity), add_sq, mul_pow ‖s.x‖, mul_pow ‖s.y‖,
    sq_sqrt (by positivity), sq_sqrt (by positivity), s.xp, s.yp, s.uq, s.vq]
  ring

def lifted (a b : E) :=
  (1 + ⟪a,b⟫ + √(1-‖a‖^2)*√(1-‖b‖^2))/2

private theorem align {r s t u w : ℝ} (hr : 0 ≤ r) (hs : 0 ≤ s) (hu : 0 ≤ u)
    (hw : 0 ≤ w) (hn : 0 < u ∨ 0 < w) (h₁ : w*r = u*t) (h₂ : u*s = w*t) :
    √(r*s) = t := by
  have ht : 0 ≤ t := by
    rcases hn with a|a
    · exact nonneg_of_mul_nonneg_right (h₁ ▸ mul_nonneg hw hr : 0 ≤ u*t) a
    · exact nonneg_of_mul_nonneg_right (h₂ ▸ mul_nonneg hu hs : 0 ≤ w*t) a
  rw [sqrt_eq_iff_mul_self_eq (mul_nonneg hr hs) ht]
  rcases hn with a|a
  · apply mul_left_cancel₀ a.ne'
    calc
      _ = (u*s)*r := by ring
      _ = (w*r)*t := by rw [h₂]; ring
      _ = _ := by rw [h₁]; ring
  · apply mul_left_cancel₀ a.ne'
    calc
      _ = (w*r)*s := by ring
      _ = (u*s)*t := by rw [h₁]; ring
      _ = _ := by rw [h₂]; ring

theorem exposed [Nontrivial E] (a b : E) (ha : ‖a‖^2 ≤ 1) (hb : ‖b‖^2 ≤ 1) :
    ∃ n : E, ‖n‖ = 1 ∧ binary ⟪n,a⟫ ⟪n,b⟫ = lifted a b := by
  let u := √(1-‖a‖^2)
  let w := √(1-‖b‖^2)
  have hu : u^2 = 1-‖a‖^2 := sq_sqrt (by linarith)
  have hw : w^2 = 1-‖b‖^2 := sq_sqrt (by linarith)
  have hpu : 0 ≤ u := sqrt_nonneg _
  have hpw : 0 ≤ w := sqrt_nonneg _
  by_cases h : 0 < u ∨ 0 < w
  · let d := w • a - u • b
    obtain ⟨n, hnorm, e⟩ : ∃ n : E, ‖n‖ = 1 ∧ d = ⟪n,d⟫ • n := by
      obtain ⟨v, hv⟩ := exists_ne (0:E)
      by_cases hd : d = 0
      · refine ⟨‖v‖⁻¹ • v, ?_, by simp [hd]⟩
        rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg (by positivity),
          inv_mul_cancel₀ (norm_ne_zero_iff.mpr hv)]
      · have nz := norm_ne_zero_iff.mpr hd
        refine ⟨‖d‖⁻¹ • d, ?_, ?_⟩
        · rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg (by positivity), inv_mul_cancel₀ nz]
        · rw [real_inner_smul_left, real_inner_self_eq_norm_sq, smul_smul,
            show ‖d‖⁻¹ * ‖d‖^2 * ‖d‖⁻¹ = 1 by field_simp, one_smul]
    have dir (z : E) (hz : ‖z‖^2 ≤ 1) : 0 ≤ 1-⟪n,z⟫^2 := by
      have l := abs_real_inner_le_norm n z
      rw [hnorm,one_mul] at l
      have k := pow_le_pow_left₀ (abs_nonneg _) l 2
      rw [sq_abs] at k
      linarith
    have e₁ := congrArg (fun z => ⟪z,a⟫) e
    have e₂ := congrArg (fun z => ⟪z,b⟫) e
    simp only [d, inner_sub_left, inner_sub_right, real_inner_smul_left,
      real_inner_smul_right, real_inner_self_eq_norm_sq, real_inner_comm a b] at e₁ e₂
    have r := align (dir a ha) (dir b hb) hpu hpw h (t := ⟪a,b⟫-⟪n,a⟫*⟪n,b⟫+u*w)
      (by nlinarith only [e₁, congrArg (fun v => w*v) hu])
      (by nlinarith only [e₂, congrArg (fun v => u*v) hw])
    refine ⟨n,hnorm,?_⟩
    unfold binary lifted
    rw [r]
    unfold u w
    ring
  · push Not at h
    have na : ‖a‖ = 1 := by nlinarith [h.1, norm_nonneg a]
    refine ⟨a,na,?_⟩
    unfold binary lifted
    rw [real_inner_self_eq_norm_sq, na]
    norm_num

theorem gram [Nontrivial E] (a b : E) (ha : ‖a‖^2 ≤ 1) (hb : ‖b‖^2 ≤ 1) (f : ℝ)
    (test : ∀ n : E, ‖n‖ = 1 → Split H ι ⟪n,a⟫ ⟪n,b⟫ f) : f ≤ lifted a b := by
  obtain ⟨n,hn,e⟩ := exposed a b ha hb
  rw [← e]
  exact (test n hn).bound

variable {J : Type*} [Fintype J]

/-- Gain in squared mean length at one old record. -/
def gain (p : J → ℝ) (a : J → E) (b : E) : ℝ := ∑ j, p j * ‖a j-b‖^2

theorem variance (p : J → ℝ) (a : J → E) (b : E)
    (unit : ∑ j, p j = 1) (mix : ∑ j, p j • a j = b) :
    gain p a b = ∑ j, p j * ‖a j‖^2 - ‖b‖^2 := by
  have h := congrArg (fun z => ⟪b,z⟫) mix
  simp only [inner_sum, real_inner_smul_right, real_inner_self_eq_norm_sq] at h
  unfold gain
  calc
    _ = ∑ j, (p j * ‖a j‖^2 + p j * ‖b‖^2 - 2 * (p j * ⟪b,a j⟫)) := by
      refine sum_congr rfl (fun j _ => ?_)
      rw [← real_inner_self_eq_norm_sq (a j-b), inner_sub_left, inner_sub_right,
        inner_sub_right, real_inner_self_eq_norm_sq, real_inner_self_eq_norm_sq,
        real_inner_comm b (a j)]
      ring
    _ = _ := by
      rw [sum_sub_distrib, sum_add_distrib, ← sum_mul, ← mul_sum, unit, h]
      ring

/-- No quantum dynamics assumed. For each attained child the splits at every
direction certify a common score f j. The mean of the children is b. -/
theorem free [Nontrivial E] (p f : J → ℝ) (a : J → E) (b : E)
    (hp : ∀ j, 0 ≤ p j) (unit : ∑ j, p j = 1) (mix : ∑ j, p j • a j = b)
    (ha : ∀ j, ‖a j‖^2 ≤ 1) (hb : ‖b‖^2 ≤ 1)
    (test : ∀ j, 0 < p j → ∀ n : E, ‖n‖ = 1 → Split H ι ⟪n,b⟫ ⟪n,a j⟫ (f j)) :
    (∑ j, p j * f j) ≤ (1 + ‖b‖^2 + √(1-‖b‖^2)*√(1-‖b‖^2-gain p a b))/2 := by
  have h := congrArg (fun z => ⟪b,z⟫) mix
  simp only [inner_sum, real_inner_smul_right, real_inner_self_eq_norm_sq] at h
  have k : ∑ j, p j * √(1-‖a j‖^2) ≤ √(1-‖b‖^2-gain p a b) := by
    have c := Real.sum_mul_le_sqrt_mul_sqrt univ
      (fun j => √(p j)) (fun j => √(p j) * √(1-‖a j‖^2))
    simp only [mul_pow, ← mul_assoc (√_) (√_) (√_), ← pow_two,
      sq_sqrt (hp _), sq_sqrt (sub_nonneg.mpr (ha _)), unit, sqrt_one, one_mul] at c
    rw [variance p a b unit mix]
    have m : (∑ j, p j * (1-‖a j‖^2)) = 1-‖b‖^2-((∑ j, p j * ‖a j‖^2) - ‖b‖^2) := by
      simp_rw [mul_sub, mul_one]
      rw [sum_sub_distrib, unit]
      ring
    rw [← m]
    exact c
  have z (j : J) : 2 * (p j * f j) ≤
      p j + p j * ⟪b,a j⟫ + √(1-‖b‖^2)*(p j * √(1-‖a j‖^2)) := by
    rcases (hp j).eq_or_lt with e | e
    · simp [← e]
    have d := mul_le_mul_of_nonneg_left (gram b (a j) hb (ha j) (f j) (test j e)) (hp j)
    unfold lifted at d
    linarith
  have res := sum_le_sum (s := univ) (fun i _ => z i)
  rw [← mul_sum, sum_add_distrib, sum_add_distrib, ← mul_sum, unit, h] at res
  linarith [mul_le_mul_of_nonneg_left k (sqrt_nonneg (1-‖b‖^2))]

/-- A sharp, derivative-free inversion of the transverse leakage inequality. -/
def leak (p q v : ℝ) := v / (4 * (1 + √(4*p*q - v)))

theorem transverse {p q x v f : ℝ} (sum : p + q = 1)
    (hx : 0 ≤ x) (hp : x ≤ p) (hq : x ≤ q)
    (tilt : v ≤ 4*x*(√(p-x)+√(q-x))^2)
    (old : f ≤ (√(p*(p-x))+√(q*(q-x)))^2) :
    leak p q v ≤ x ∧
      f ≤ (√(p*(p-leak p q v))+√(q*(q-leak p q v)))^2 := by
  let z := √(p-x)*√(q-x) - x
  have d : (√(p-x)+√(q-x))^2 = 1+2*z := by
    rw [add_sq, sq_sqrt (sub_nonneg.mpr hp), sq_sqrt (sub_nonneg.mpr hq)]
    unfold z
    linarith
  have c : 4*x*(1+2*z) = 4*p*q-(2*z)^2 := by
    have b : (z+x)^2 = (p-x)*(q-x) := by
      unfold z
      rw [sub_add_cancel, mul_pow, sq_sqrt (sub_nonneg.mpr hp), sq_sqrt (sub_nonneg.mpr hq)]
    nlinarith only [b, congrArg (fun y => y*x) sum]
  rw [d] at tilt
  have cap : 2*z ≤ √(4*p*q-v) := le_sqrt_of_sq_le (by linarith)
  have lb : leak p q v ≤ x := by
    unfold leak
    rw [div_le_iff₀ (by positivity)]
    nlinarith only [tilt, mul_le_mul_of_nonneg_left cap hx]
  refine ⟨lb, old.trans (pow_le_pow_left₀ (by positivity) ?_ 2)⟩
  exact add_le_add
    (sqrt_le_sqrt (mul_le_mul_of_nonneg_left (sub_le_sub_left lb _) (hx.trans hp)))
    (sqrt_le_sqrt (mul_le_mul_of_nonneg_left (sub_le_sub_left lb _) (hx.trans hq)))

/-- The matching blocks are a,d. The off-diagonal columns b,c can already
    absorb branch-dependent isometric sign swaps. Column norms include weights.
    Just the aggregate off-diagonal intensities have to coincide. -/
theorem four_blocks (X Y : H) (a b c d : ι → H) (p q x v : ℝ)
    (sum : p+q = 1) (xp : ‖X‖^2 = p) (yq : ‖Y‖^2 = q)
    (aa : ∑ i, ‖a i‖^2 = p-x) (bb : ∑ i, ‖b i‖^2 = x)
    (cc : ∑ i, ‖c i‖^2 = x) (dd : ∑ i, ‖d i‖^2 = q-x)
    (hv : 0 ≤ v) (signal : √v ≤ 2 * ∑ i, (⟪a i,b i⟫ + ⟪c i,d i⟫)) :
    leak p q v ≤ x ∧
      (∑ i, (⟪X,a i⟫ + ⟪Y,d i⟫)^2) ≤
        (√(p*(p-leak p q v))+√(q*(q-leak p q v)))^2 := by
  have hx : 0 ≤ x := bb ▸ (show 0 ≤ ∑ i, ‖b i‖^2 by positivity)
  have hpx : 0 ≤ p-x := by rw [← aa]; positivity
  have hqx : 0 ≤ q-x := by rw [← dd]; positivity
  apply transverse sum hx (sub_nonneg.mp hpx) (sub_nonneg.mp hqx)
  · have cs (u w : ι → H) : ∑ i, ⟪u i,w i⟫ ≤
        √(∑ i, ‖u i‖^2)*√(∑ i, ‖w i‖^2) := by
      exact (sum_le_sum (s := univ) (fun i _ => real_inner_le_norm (u i) (w i))).trans
        (Real.sum_mul_le_sqrt_mul_sqrt univ (fun i => ‖u i‖) (fun i => ‖w i‖))
    have t := add_le_add (cs a b) (cs c d)
    rw [aa,bb,cc,dd] at t
    rw [sum_add_distrib] at signal
    have e : √v ≤ 2 * √x * (√(p-x)+√(q-x)) := by linarith
    have l := pow_le_pow_left₀ (sqrt_nonneg _) e 2
    rw [mul_pow, mul_pow, sq_sqrt hx] at l
    linarith [sq_sqrt hv]
  · refine (signed_overlap X Y a d).trans_eq ?_
    rw [aa, dd, sqrt_mul (show 0 ≤ p by linarith), sqrt_mul (show 0 ≤ q by linarith),
      ← xp, ← yq, sqrt_sq (norm_nonneg _), sqrt_sq (norm_nonneg _)]

#print axioms JointReturn.signed_overlap
#print axioms JointReturn.exposed
#print axioms JointReturn.free
#print axioms JointReturn.four_blocks

end
end JointReturn
